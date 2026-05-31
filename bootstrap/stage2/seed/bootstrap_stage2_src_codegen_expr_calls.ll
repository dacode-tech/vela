; ModuleID = 'bootstrap/stage2/src/codegen/expr_calls.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_calls.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__vela_asm\00" }>
@.vstr.1 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_volatile_store\00" }>
@.vstr.2 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_volatile_load\00" }>
@.vstr.3 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_enable_stack\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"size_of\00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"align_of\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.int\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.int\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"push\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"set\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"get\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"has\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"delete\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remove\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"offset\00" }>
@.vstr.39 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ptr\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"off.i\00" }>
@.vstr.41 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ptr.off\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"set\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"get\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"has\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"delete\00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remove\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.50 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.52 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.54 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.int\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.63 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"unresolved function in call expression\00" }>
@.vstr.64 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.65 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.69 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.70 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.71 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.72 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.74 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.77 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.78 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.ld\00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.80 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.81 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.82 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.83 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.84 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.85 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.86 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.87 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.ld\00" }>
@.vstr.88 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.90 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.91 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i8\00" }>
@.vstr.92 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i1\00" }>
@.vstr.93 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.94 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.95 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.96 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.97 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.98 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.99 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.100 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.101 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.102 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.ld\00" }>
@.vstr.103 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.104 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.105 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.106 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.107 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.108 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.109 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.110 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.111 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.112 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.113 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.114 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.ld\00" }>
@.vstr.115 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.116 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.117 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.118 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.119 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.120 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.121 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.122 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @stackless_pre_stack_set(i64)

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

declare i64 @LLVMBuildBitCast(i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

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

declare i64 @vela_is_addressable(i64)

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @abi_is_typed()

declare i64 @abi_set_fn_ret(i64)

declare i64 @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @digit_str(i64)

declare i64 @vela_build_inline_asm_void(i64, i64, i64, i64, i64)

declare i64 @vela_build_inline_asm_i64(i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_asm_wrap_brace(i64, i64)

declare i64 @LLVMSetVolatile(i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @codegen_ffi_call(i64, i64, i64)

declare i64 @codegen_isolated_call(i64, i64, i64)

declare i64 @codegen_capabilities_trap_call(i64, i64, i64)

declare i64 @is_capabilities_trap_foreign_fn(i64)

declare i64 @codegen_size_of(i64, i64)

declare i64 @codegen_align_of(i64, i64)

declare i64 @lookup_sym_type(i64, i64)

declare i64 @lookup_sym_list_elem_type(i64, i64)

declare i64 @codegen_typed_list_push(i64, i64, i64, i64)

declare i64 @codegen_typed_list_len(i64, i64)

declare i64 @lookup_sym_map_val_type(i64, i64)

declare i64 @codegen_typed_map_set(i64, i64, i64, i64, i64)

declare i64 @codegen_typed_map_get(i64, i64, i64, i64)

declare i64 @codegen_typed_map_has(i64, i64, i64)

declare i64 @codegen_typed_map_delete(i64, i64, i64)

declare i64 @codegen_typed_map_len(i64, i64)

define i64 @codegen_call(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %e = alloca i64, align 8
  store i64 %1, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8, !tbaa !130
  %s.ptr = inttoptr i64 %e1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %func = load i64, ptr %field, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %func, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm72, %merge68
  %match.val = load i64, ptr %match.res, align 8, !dbg !134
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !134, !tbaa !130
  %s.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !134
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 70, !dbg !134
  %test_mode = load i64, ptr %field75, align 8, !dbg !134
  %cond76 = trunc i64 %test_mode to i1, !dbg !134
  br i1 %cond76, label %then77, label %else78, !dbg !134

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %func, 8
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !135
  %fn_name = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %fn_name, align 8, !dbg !135
    #dbg_declare(ptr %fn_name, !6, !DIExpression(), !136)
  %call2 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !135
  %cond = trunc i64 %call2 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

match.next:                                       ; preds = %entry
  br label %match.arm72, !dbg !134

then:                                             ; preds = %match.arm
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !130
  %e4 = load i64, ptr %e, align 8, !dbg !137, !tbaa !130
  %call5 = call i64 @codegen_inline_asm(i64 %ctx3, i64 %e4), !dbg !137
  ret i64 %call5, !dbg !137

else:                                             ; preds = %match.arm
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %call6 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !137
  %cond7 = trunc i64 %call6 to i1, !dbg !137
  br i1 %cond7, label %then8, label %else9, !dbg !137

then8:                                            ; preds = %merge
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !138, !tbaa !130
  %e12 = load i64, ptr %e, align 8, !dbg !138, !tbaa !130
  %call13 = call i64 @codegen_volatile_store(i64 %ctx11, i64 %e12), !dbg !138
  ret i64 %call13, !dbg !138

else9:                                            ; preds = %merge
  br label %merge10, !dbg !138

merge10:                                          ; preds = %else9
  %call14 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !138
  %cond15 = trunc i64 %call14 to i1, !dbg !138
  br i1 %cond15, label %then16, label %else17, !dbg !138

then16:                                           ; preds = %merge10
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !139, !tbaa !130
  %e20 = load i64, ptr %e, align 8, !dbg !139, !tbaa !130
  %call21 = call i64 @codegen_volatile_load(i64 %ctx19, i64 %e20), !dbg !139
  ret i64 %call21, !dbg !139

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !139

merge18:                                          ; preds = %else17
  %call22 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !139
  %cond23 = trunc i64 %call22 to i1, !dbg !139
  br i1 %cond23, label %then24, label %else25, !dbg !139

then24:                                           ; preds = %merge18
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !130
  %e28 = load i64, ptr %e, align 8, !dbg !140, !tbaa !130
  %call29 = call i64 @codegen_enable_stack(i64 %ctx27, i64 %e28), !dbg !140
  ret i64 %call29, !dbg !140

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !140

merge26:                                          ; preds = %else25
  %call30 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !140
  %cond31 = trunc i64 %call30 to i1, !dbg !140
  br i1 %cond31, label %then32, label %else33, !dbg !140

then32:                                           ; preds = %merge26
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !141, !tbaa !130
  %e36 = load i64, ptr %e, align 8, !dbg !141, !tbaa !130
  %call37 = call i64 @codegen_size_of(i64 %ctx35, i64 %e36), !dbg !141
  ret i64 %call37, !dbg !141

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !141

merge34:                                          ; preds = %else33
  %call38 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !141
  %cond39 = trunc i64 %call38 to i1, !dbg !141
  br i1 %cond39, label %then40, label %else41, !dbg !141

then40:                                           ; preds = %merge34
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !142, !tbaa !130
  %e44 = load i64, ptr %e, align 8, !dbg !142, !tbaa !130
  %call45 = call i64 @codegen_align_of(i64 %ctx43, i64 %e44), !dbg !142
  ret i64 %call45, !dbg !142

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !142

merge42:                                          ; preds = %else41
  %call46 = call i64 @is_capabilities_trap_foreign_fn(i64 %call), !dbg !142
  %cond47 = trunc i64 %call46 to i1, !dbg !142
  br i1 %cond47, label %then48, label %else49, !dbg !142

then48:                                           ; preds = %merge42
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !143, !tbaa !130
  %e52 = load i64, ptr %e, align 8, !dbg !143, !tbaa !130
  %call53 = call i64 @codegen_capabilities_trap_call(i64 %ctx51, i64 %call, i64 %e52), !dbg !143
  ret i64 %call53, !dbg !143

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !143

merge50:                                          ; preds = %else49
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !143, !tbaa !130
  %call55 = call i64 @CodegenCtx.is_isolated_foreign_fn(i64 %ctx54, i64 %call), !dbg !143
  %cond56 = trunc i64 %call55 to i1, !dbg !143
  br i1 %cond56, label %then57, label %else58, !dbg !143

then57:                                           ; preds = %merge50
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !144, !tbaa !130
  %e61 = load i64, ptr %e, align 8, !dbg !144, !tbaa !130
  %call62 = call i64 @codegen_isolated_call(i64 %ctx60, i64 %call, i64 %e61), !dbg !144
  ret i64 %call62, !dbg !144

else58:                                           ; preds = %merge50
  br label %merge59, !dbg !144

merge59:                                          ; preds = %else58
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !144, !tbaa !130
  %call64 = call i64 @CodegenCtx.is_foreign_fn(i64 %ctx63, i64 %call), !dbg !144
  %cond65 = trunc i64 %call64 to i1, !dbg !144
  br i1 %cond65, label %then66, label %else67, !dbg !144

then66:                                           ; preds = %merge59
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !134, !tbaa !130
  %e70 = load i64, ptr %e, align 8, !dbg !134, !tbaa !130
  %call71 = call i64 @codegen_ffi_call(i64 %ctx69, i64 %call, i64 %e70), !dbg !134
  ret i64 %call71, !dbg !134

else67:                                           ; preds = %merge59
  br label %merge68, !dbg !134

merge68:                                          ; preds = %else67
  store i64 0, ptr %match.res, align 8, !dbg !134
  br label %match.end, !dbg !134

match.arm72:                                      ; preds = %match.next
  br label %match.end, !dbg !134

then77:                                           ; preds = %match.end
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !130
  %e81 = load i64, ptr %e, align 8, !dbg !145, !tbaa !130
  %call82 = call i64 @try_rewrite_test_assert(i64 %ctx80, i64 %e81), !dbg !145
  %rewritten = alloca i64, align 8, !dbg !145
  store i64 %call82, ptr %rewritten, align 8, !dbg !145
    #dbg_declare(ptr %rewritten, !8, !DIExpression(), !146)
  %ne = icmp ne i64 %call82, -2, !dbg !145
  %ne.i64 = zext i1 %ne to i64, !dbg !145
  %cond83 = trunc i64 %ne.i64 to i1, !dbg !145
  br i1 %cond83, label %then84, label %else85, !dbg !145

else78:                                           ; preds = %match.end
  br label %merge79, !dbg !147

merge79:                                          ; preds = %else78, %merge86
  %ifval = phi i64 [ 0, %merge86 ], [ 0, %else78 ], !dbg !147
  %e87 = load i64, ptr %e, align 8, !dbg !147, !tbaa !130
  %s.ptr88 = inttoptr i64 %e87 to ptr, !dbg !147
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !147
  %func90 = load i64, ptr %field89, align 8, !dbg !147
  %match.res91 = alloca i64, align 8, !dbg !147
  store i64 0, ptr %match.res91, align 8, !dbg !147
  %tag92 = and i64 %func90, 255, !dbg !147
  %match.cmp95 = icmp eq i64 %tag92, 8, !dbg !147
  br i1 %match.cmp95, label %match.arm94, label %match.next96, !dbg !147

then84:                                           ; preds = %then77
  ret i64 %call82, !dbg !147

else85:                                           ; preds = %then77
  br label %merge86, !dbg !147

merge86:                                          ; preds = %else85
  br label %merge79, !dbg !147

match.end93:                                      ; preds = %match.arm1273, %match.end102
  %match.val1274 = load i64, ptr %match.res91, align 8, !dbg !148
  %callee = alloca i64, align 8, !dbg !149
  %ctx1275 = load i64, ptr %ctx, align 8, !dbg !149, !tbaa !130
  %e1276 = load i64, ptr %e, align 8, !dbg !149, !tbaa !130
  %s.ptr1277 = inttoptr i64 %e1276 to ptr, !dbg !149
  %field1278 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1277, i32 0, i32 0, !dbg !149
  %func1279 = load i64, ptr %field1278, align 8, !dbg !149
  %call1280 = call i64 @codegen_expr(i64 %ctx1275, i64 %func1279), !dbg !149
  store i64 %call1280, ptr %callee, align 8, !dbg !149, !tbaa !130
    #dbg_declare(ptr %callee, !114, !DIExpression(), !150)
  %callee1281 = load i64, ptr %callee, align 8, !dbg !149, !tbaa !130
  %eq1282 = icmp eq i64 %callee1281, 0, !dbg !149
  %eq.i641283 = zext i1 %eq1282 to i64, !dbg !149
  %cond1284 = trunc i64 %eq.i641283 to i1, !dbg !149
  br i1 %cond1284, label %then1285, label %else1286, !dbg !149

match.arm94:                                      ; preds = %merge79
  %payload97 = ashr i64 %func90, 8, !dbg !147
  %call98 = call i64 @FieldExpr.__field_get_field(i64 %payload97), !dbg !151
  %fe_field = alloca i64, align 8, !dbg !151
  store i64 %call98, ptr %fe_field, align 8, !dbg !151
    #dbg_declare(ptr %fe_field, !9, !DIExpression(), !152)
  %call99 = call i64 @FieldExpr.__field_get_x(i64 %payload97), !dbg !151
  %match.res100 = alloca i64, align 8, !dbg !151
  store i64 0, ptr %match.res100, align 8, !dbg !151
  %tag101 = and i64 %call99, 255, !dbg !151
  %match.cmp104 = icmp eq i64 %tag101, 0, !dbg !151
  br i1 %match.cmp104, label %match.arm103, label %match.next105, !dbg !151

match.next96:                                     ; preds = %merge79
  br label %match.arm1273, !dbg !148

match.end102:                                     ; No predecessors!
  %match.val1272 = load i64, ptr %match.res100, align 8, !dbg !148
  store i64 %match.val1272, ptr %match.res91, align 8, !dbg !148
  br label %match.end93, !dbg !148

match.arm103:                                     ; preds = %match.arm94
  %payload106 = ashr i64 %call99, 8, !dbg !151
  %call107 = call i64 @IdentExpr.__field_get_name(i64 %payload106), !dbg !153
  %id_name = alloca i64, align 8, !dbg !153
  store i64 %call107, ptr %id_name, align 8, !dbg !153
    #dbg_declare(ptr %id_name, !10, !DIExpression(), !154)
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !155, !tbaa !130
  %call109 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx108, i64 %call107, i64 %call98), !dbg !155
  %tag110 = alloca i64, align 8, !dbg !155
  store i64 %call109, ptr %tag110, align 8, !dbg !155
    #dbg_declare(ptr %tag110, !11, !DIExpression(), !156)
  %ne111 = icmp ne i64 %call109, -1, !dbg !155
  %ne.i64112 = zext i1 %ne111 to i64, !dbg !155
  %cond113 = trunc i64 %ne.i64112 to i1, !dbg !155
  br i1 %cond113, label %then114, label %else115, !dbg !155

match.next105:                                    ; preds = %match.arm94
  br label %match.arm1180, !dbg !157

then114:                                          ; preds = %match.arm103
  %e117 = load i64, ptr %e, align 8, !dbg !158, !tbaa !130
  %s.ptr118 = inttoptr i64 %e117 to ptr, !dbg !158
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 2, !dbg !158
  %args = load i64, ptr %field119, align 8, !dbg !158
  %args120 = alloca i64, align 8, !dbg !158
  store i64 %args, ptr %args120, align 8, !dbg !158
    #dbg_declare(ptr %args120, !12, !DIExpression(), !159)
  %call121 = call i64 @List.len(i64 %args), !dbg !160
  %arg_count = alloca i64, align 8, !dbg !160
  store i64 %call121, ptr %arg_count, align 8, !dbg !160
    #dbg_declare(ptr %arg_count, !13, !DIExpression(), !161)
  %call122 = call i64 @abi_is_typed(), !dbg !160
  %ne123 = icmp ne i64 %call122, 0, !dbg !160
  %ne.i64124 = zext i1 %ne123 to i64, !dbg !160
  %and.l = trunc i64 %ne.i64124 to i1, !dbg !160
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !160

else115:                                          ; preds = %match.arm103
  br label %merge116, !dbg !162

merge116:                                         ; preds = %else115
  %call240 = call i64 @vela_str_concat3(i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call98), !dbg !163
  %qualified = alloca i64, align 8, !dbg !163
  store i64 %call240, ptr %qualified, align 8, !dbg !163
    #dbg_declare(ptr %qualified, !28, !DIExpression(), !164)
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !165, !tbaa !130
  %s.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !165
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr242, i32 0, i32 1, !dbg !165
  %module = load i64, ptr %field243, align 8, !dbg !165
  %call244 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call240), !dbg !165
  %qfn = alloca i64, align 8, !dbg !165
  store i64 %call244, ptr %qfn, align 8, !dbg !165
    #dbg_declare(ptr %qfn, !29, !DIExpression(), !166)
  %ne245 = icmp ne i64 %call244, 0, !dbg !165
  %ne.i64246 = zext i1 %ne245 to i64, !dbg !165
  %cond247 = trunc i64 %ne.i64246 to i1, !dbg !165
  br i1 %cond247, label %then248, label %else249, !dbg !165

and.rhs:                                          ; preds = %then114
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !130
  %call126 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx125, i64 %call107), !dbg !160
  %ne127 = icmp ne i64 %call126, 0, !dbg !160
  %ne.i64128 = zext i1 %ne127 to i64, !dbg !160
  %and.r = trunc i64 %ne.i64128 to i1, !dbg !160
  br label %and.merge, !dbg !160

and.merge:                                        ; preds = %and.rhs, %then114
  %and = phi i64 [ 0, %then114 ], [ %ne.i64128, %and.rhs ], !dbg !160
  %cond129 = trunc i64 %and to i1, !dbg !160
  br i1 %cond129, label %then130, label %else131, !dbg !160

then130:                                          ; preds = %and.merge
  %call133 = call i64 @vela_str_concat3(i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call98), !dbg !167
  %ctor_name = alloca i64, align 8, !dbg !167
  store i64 %call133, ptr %ctor_name, align 8, !dbg !167
    #dbg_declare(ptr %ctor_name, !14, !DIExpression(), !168)
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !169, !tbaa !130
  %call135 = call i64 @get_or_declare_fn(i64 %ctx134, i64 %call133, i64 %call121), !dbg !169
  %ctor_fn = alloca i64, align 8, !dbg !169
  store i64 %call135, ptr %ctor_fn, align 8, !dbg !169
    #dbg_declare(ptr %ctor_fn, !15, !DIExpression(), !170)
  %eq = icmp eq i64 %call121, 0, !dbg !169
  %eq.i64 = zext i1 %eq to i64, !dbg !169
  %cond136 = trunc i64 %eq.i64 to i1, !dbg !169
  br i1 %cond136, label %then137, label %else138, !dbg !169

else131:                                          ; preds = %and.merge
  br label %merge132, !dbg !171

merge132:                                         ; preds = %else131
  %eq189 = icmp eq i64 %call121, 0, !dbg !171
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !171
  %cond191 = trunc i64 %eq.i64190 to i1, !dbg !171
  br i1 %cond191, label %then192, label %else193, !dbg !171

then137:                                          ; preds = %then130
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !172, !tbaa !130
  %s.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !172
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 13, !dbg !172
  %ty_ptr = load i64, ptr %field142, align 8, !dbg !172
  %call143 = call i64 @LLVMFunctionType(i64 %ty_ptr, i64 0, i64 0, i64 0), !dbg !172
  %ctor_ty = alloca i64, align 8, !dbg !172
  store i64 %call143, ptr %ctor_ty, align 8, !dbg !172
    #dbg_declare(ptr %ctor_ty, !16, !DIExpression(), !173)
  %no_args = alloca i64, align 8, !dbg !174
  %call144 = call i64 @List.new(), !dbg !174
  store i64 %call144, ptr %no_args, align 8, !dbg !174, !tbaa !130
    #dbg_declare(ptr %no_args, !17, !DIExpression(), !175)
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !176, !tbaa !130
  %s.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !176
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 2, !dbg !176
  %builder = load i64, ptr %field147, align 8, !dbg !176
  %no_args148 = load i64, ptr %no_args, align 8, !dbg !176, !tbaa !130
  %call149 = call i64 @vela_build_call(i64 %builder, i64 %call143, i64 %call135, i64 %no_args148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !176
  %ep = alloca i64, align 8, !dbg !176
  store i64 %call149, ptr %ep, align 8, !dbg !176
    #dbg_declare(ptr %ep, !18, !DIExpression(), !177)
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !178, !tbaa !130
  %s.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !178
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 2, !dbg !178
  %builder153 = load i64, ptr %field152, align 8, !dbg !178
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !178, !tbaa !130
  %call155 = call i64 @codegen_target_ty_size(i64 %ctx154), !dbg !178
  %call156 = call i64 @LLVMBuildPtrToInt(i64 %builder153, i64 %call149, i64 %call155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !178
  ret i64 %call156, !dbg !178

else138:                                          ; preds = %then130
  br label %merge139, !dbg !178

merge139:                                         ; preds = %else138
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !179, !tbaa !130
  %idx = call i64 @List.__index(i64 %args, i64 0), !dbg !179
  %call158 = call i64 @codegen_expr(i64 %ctx157, i64 %idx), !dbg !179
  %payload159 = alloca i64, align 8, !dbg !179
  store i64 %call158, ptr %payload159, align 8, !dbg !179
    #dbg_declare(ptr %payload159, !19, !DIExpression(), !180)
  %ctor_args = alloca i64, align 8, !dbg !181
  %call160 = call i64 @List.new(), !dbg !181
  store i64 %call160, ptr %ctor_args, align 8, !dbg !181, !tbaa !130
    #dbg_declare(ptr %ctor_args, !20, !DIExpression(), !182)
  %ctor_args161 = load i64, ptr %ctor_args, align 8, !dbg !181, !tbaa !130
  %call162 = call i64 @List.push(i64 %ctor_args161, i64 %call158), !dbg !181
  %param_types = alloca i64, align 8, !dbg !183
  %call163 = call i64 @List.new(), !dbg !183
  store i64 %call163, ptr %param_types, align 8, !dbg !183, !tbaa !130
    #dbg_declare(ptr %param_types, !21, !DIExpression(), !184)
  %param_types164 = load i64, ptr %param_types, align 8, !dbg !183, !tbaa !130
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !183, !tbaa !130
  %call166 = call i64 @codegen_target_ty_size(i64 %ctx165), !dbg !183
  %call167 = call i64 @List.push(i64 %param_types164, i64 %call166), !dbg !183
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !185, !tbaa !130
  %s.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !185
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 13, !dbg !185
  %ty_ptr171 = load i64, ptr %field170, align 8, !dbg !185
  %param_types172 = load i64, ptr %param_types, align 8, !dbg !185, !tbaa !130
  %call173 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr171, i64 %param_types172, i64 0), !dbg !185
  %ctor_ty174 = alloca i64, align 8, !dbg !185
  store i64 %call173, ptr %ctor_ty174, align 8, !dbg !185
    #dbg_declare(ptr %ctor_ty174, !22, !DIExpression(), !186)
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !187, !tbaa !130
  %s.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !187
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 2, !dbg !187
  %builder178 = load i64, ptr %field177, align 8, !dbg !187
  %ctor_args179 = load i64, ptr %ctor_args, align 8, !dbg !187, !tbaa !130
  %call180 = call i64 @vela_build_call(i64 %builder178, i64 %call173, i64 %call135, i64 %ctor_args179, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !187
  %ep181 = alloca i64, align 8, !dbg !187
  store i64 %call180, ptr %ep181, align 8, !dbg !187
    #dbg_declare(ptr %ep181, !23, !DIExpression(), !188)
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !171, !tbaa !130
  %s.ptr183 = inttoptr i64 %ctx182 to ptr, !dbg !171
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 2, !dbg !171
  %builder185 = load i64, ptr %field184, align 8, !dbg !171
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !171, !tbaa !130
  %call187 = call i64 @codegen_target_ty_size(i64 %ctx186), !dbg !171
  %call188 = call i64 @LLVMBuildPtrToInt(i64 %builder185, i64 %call180, i64 %call187, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !171
  ret i64 %call188, !dbg !171

then192:                                          ; preds = %merge132
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !130
  %call196 = call i64 @codegen_target_ty_size(i64 %ctx195), !dbg !189
  %call197 = call i64 @LLVMConstInt(i64 %call196, i64 %call109, i64 0), !dbg !189
  ret i64 %call197, !dbg !189

else193:                                          ; preds = %merge132
  br label %merge194, !dbg !189

merge194:                                         ; preds = %else193
  %payload198 = alloca i64, align 8, !dbg !190
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !190, !tbaa !130
  %idx200 = call i64 @List.__index(i64 %args, i64 0), !dbg !190
  %call201 = call i64 @codegen_expr(i64 %ctx199, i64 %idx200), !dbg !190
  store i64 %call201, ptr %payload198, align 8, !dbg !190, !tbaa !130
    #dbg_declare(ptr %payload198, !24, !DIExpression(), !191)
  %payload202 = load i64, ptr %payload198, align 8, !dbg !190, !tbaa !130
  %call203 = call i64 @LLVMTypeOf(i64 %payload202), !dbg !190
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !190, !tbaa !130
  %s.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !190
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 13, !dbg !190
  %ty_ptr207 = load i64, ptr %field206, align 8, !dbg !190
  %eq208 = icmp eq i64 %call203, %ty_ptr207, !dbg !190
  %eq.i64209 = zext i1 %eq208 to i64, !dbg !190
  %cond210 = trunc i64 %eq.i64209 to i1, !dbg !190
  br i1 %cond210, label %then211, label %else212, !dbg !190

then211:                                          ; preds = %merge194
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !130
  %s.ptr215 = inttoptr i64 %ctx214 to ptr, !dbg !192
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 2, !dbg !192
  %builder217 = load i64, ptr %field216, align 8, !dbg !192
  %payload218 = load i64, ptr %payload198, align 8, !dbg !192, !tbaa !130
  %ctx219 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !130
  %call220 = call i64 @codegen_target_ty_size(i64 %ctx219), !dbg !192
  %call221 = call i64 @LLVMBuildPtrToInt(i64 %builder217, i64 %payload218, i64 %call220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !192
  store i64 %call221, ptr %payload198, align 8, !dbg !192, !tbaa !130
  br label %merge213, !dbg !192

else212:                                          ; preds = %merge194
  br label %merge213, !dbg !192

merge213:                                         ; preds = %else212, %then211
  %ifval222 = phi i64 [ %call221, %then211 ], [ 0, %else212 ], !dbg !192
  %ctx223 = load i64, ptr %ctx, align 8, !dbg !193, !tbaa !130
  %call224 = call i64 @codegen_target_ty_size(i64 %ctx223), !dbg !193
  %call225 = call i64 @LLVMConstInt(i64 %call224, i64 %call109, i64 0), !dbg !193
  %tag_val = alloca i64, align 8, !dbg !193
  store i64 %call225, ptr %tag_val, align 8, !dbg !193
    #dbg_declare(ptr %tag_val, !25, !DIExpression(), !194)
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !195, !tbaa !130
  %call227 = call i64 @codegen_target_ty_size(i64 %ctx226), !dbg !195
  %call228 = call i64 @LLVMConstInt(i64 %call227, i64 8, i64 0), !dbg !195
  %eight = alloca i64, align 8, !dbg !195
  store i64 %call228, ptr %eight, align 8, !dbg !195
    #dbg_declare(ptr %eight, !26, !DIExpression(), !196)
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !130
  %s.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !197
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr230, i32 0, i32 2, !dbg !197
  %builder232 = load i64, ptr %field231, align 8, !dbg !197
  %payload233 = load i64, ptr %payload198, align 8, !dbg !197, !tbaa !130
  %call234 = call i64 @LLVMBuildShl(i64 %builder232, i64 %payload233, i64 %call228, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !197
  %shifted = alloca i64, align 8, !dbg !197
  store i64 %call234, ptr %shifted, align 8, !dbg !197
    #dbg_declare(ptr %shifted, !27, !DIExpression(), !198)
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !162, !tbaa !130
  %s.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !162
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 2, !dbg !162
  %builder238 = load i64, ptr %field237, align 8, !dbg !162
  %call239 = call i64 @LLVMBuildOr(i64 %builder238, i64 %call234, i64 %call225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !162
  ret i64 %call239, !dbg !162

then248:                                          ; preds = %merge116
  %call251 = call i64 @LLVMCountParams(i64 %call244), !dbg !199
  %q_params = alloca i64, align 8, !dbg !199
  store i64 %call251, ptr %q_params, align 8, !dbg !199
    #dbg_declare(ptr %q_params, !30, !DIExpression(), !200)
  %e252 = load i64, ptr %e, align 8, !dbg !201, !tbaa !130
  %s.ptr253 = inttoptr i64 %e252 to ptr, !dbg !201
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 2, !dbg !201
  %args255 = load i64, ptr %field254, align 8, !dbg !201
  %call256 = call i64 @List.len(i64 %args255), !dbg !201
  %q_args = alloca i64, align 8, !dbg !201
  store i64 %call256, ptr %q_args, align 8, !dbg !201
    #dbg_declare(ptr %q_args, !31, !DIExpression(), !202)
  %eq257 = icmp eq i64 %call251, 0, !dbg !201
  %eq.i64258 = zext i1 %eq257 to i64, !dbg !201
  %and.l259 = trunc i64 %eq.i64258 to i1, !dbg !201
  br i1 %and.l259, label %and.rhs260, label %and.merge261, !dbg !201

else249:                                          ; preds = %merge116
  br label %merge250, !dbg !203

merge250:                                         ; preds = %else249
  %call469 = call i64 @__expr_str_eq(i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !203
  %cond470 = trunc i64 %call469 to i1, !dbg !203
  br i1 %cond470, label %then471, label %else472, !dbg !203

and.rhs260:                                       ; preds = %then248
  %gt = icmp sgt i64 %call256, 0, !dbg !201
  %gt.i64 = zext i1 %gt to i64, !dbg !201
  %and.r262 = trunc i64 %gt.i64 to i1, !dbg !201
  br label %and.merge261, !dbg !201

and.merge261:                                     ; preds = %and.rhs260, %then248
  %and263 = phi i64 [ 0, %then248 ], [ %gt.i64, %and.rhs260 ], !dbg !201
  %cond264 = trunc i64 %and263 to i1, !dbg !201
  br i1 %cond264, label %then265, label %else266, !dbg !201

then265:                                          ; preds = %and.merge261
  %call268 = call i64 @byte_at(i64 %call98, i64 0), !dbg !204
  %first_ch = alloca i64, align 8, !dbg !204
  store i64 %call268, ptr %first_ch, align 8, !dbg !204
    #dbg_declare(ptr %first_ch, !32, !DIExpression(), !205)
  %ge = icmp sge i64 %call268, 65, !dbg !204
  %ge.i64 = zext i1 %ge to i64, !dbg !204
  %and.l269 = trunc i64 %ge.i64 to i1, !dbg !204
  br i1 %and.l269, label %and.rhs270, label %and.merge271, !dbg !204

else266:                                          ; preds = %and.merge261
  br label %merge267, !dbg !206

merge267:                                         ; preds = %else266, %merge277
  %ifval389 = phi i64 [ 0, %merge277 ], [ 0, %else266 ], !dbg !206
  %call390 = call i64 @abi_is_typed(), !dbg !206
  %ne391 = icmp ne i64 %call390, 0, !dbg !206
  %ne.i64392 = zext i1 %ne391 to i64, !dbg !206
  %and.l393 = trunc i64 %ne.i64392 to i1, !dbg !206
  br i1 %and.l393, label %and.rhs394, label %and.merge395, !dbg !206

and.rhs270:                                       ; preds = %then265
  %le = icmp sle i64 %call268, 90, !dbg !204
  %le.i64 = zext i1 %le to i64, !dbg !204
  %and.r272 = trunc i64 %le.i64 to i1, !dbg !204
  br label %and.merge271, !dbg !204

and.merge271:                                     ; preds = %and.rhs270, %then265
  %and273 = phi i64 [ 0, %then265 ], [ %le.i64, %and.rhs270 ], !dbg !204
  %cond274 = trunc i64 %and273 to i1, !dbg !204
  br i1 %cond274, label %then275, label %else276, !dbg !204

then275:                                          ; preds = %and.merge271
  %call278 = call i64 @abi_is_typed(), !dbg !204
  %ne279 = icmp ne i64 %call278, 0, !dbg !204
  %ne.i64280 = zext i1 %ne279 to i64, !dbg !204
  %and.l281 = trunc i64 %ne.i64280 to i1, !dbg !204
  br i1 %and.l281, label %and.rhs282, label %and.merge283, !dbg !204

else276:                                          ; preds = %and.merge271
  br label %merge277, !dbg !206

merge277:                                         ; preds = %else276
  br label %merge267, !dbg !206

and.rhs282:                                       ; preds = %then275
  %ctx284 = load i64, ptr %ctx, align 8, !dbg !204, !tbaa !130
  %call285 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx284, i64 %call107), !dbg !204
  %and.r286 = trunc i64 %call285 to i1, !dbg !204
  br label %and.merge283, !dbg !204

and.merge283:                                     ; preds = %and.rhs282, %then275
  %and287 = phi i64 [ 0, %then275 ], [ %call285, %and.rhs282 ], !dbg !204
  %cond288 = trunc i64 %and287 to i1, !dbg !204
  br i1 %cond288, label %then289, label %else290, !dbg !204

then289:                                          ; preds = %and.merge283
  %ctx292 = load i64, ptr %ctx, align 8, !dbg !207, !tbaa !130
  %e293 = load i64, ptr %e, align 8, !dbg !207, !tbaa !130
  %s.ptr294 = inttoptr i64 %e293 to ptr, !dbg !207
  %field295 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr294, i32 0, i32 2, !dbg !207
  %args296 = load i64, ptr %field295, align 8, !dbg !207
  %idx297 = call i64 @List.__index(i64 %args296, i64 0), !dbg !207
  %call298 = call i64 @codegen_expr(i64 %ctx292, i64 %idx297), !dbg !207
  %payload299 = alloca i64, align 8, !dbg !207
  store i64 %call298, ptr %payload299, align 8, !dbg !207
    #dbg_declare(ptr %payload299, !33, !DIExpression(), !208)
  %ctor_args300 = alloca i64, align 8, !dbg !209
  %call301 = call i64 @List.new(), !dbg !209
  store i64 %call301, ptr %ctor_args300, align 8, !dbg !209, !tbaa !130
    #dbg_declare(ptr %ctor_args300, !34, !DIExpression(), !210)
  %ctor_args302 = load i64, ptr %ctor_args300, align 8, !dbg !209, !tbaa !130
  %call303 = call i64 @List.push(i64 %ctor_args302, i64 %call298), !dbg !209
  %param_types304 = alloca i64, align 8, !dbg !211
  %call305 = call i64 @List.new(), !dbg !211
  store i64 %call305, ptr %param_types304, align 8, !dbg !211, !tbaa !130
    #dbg_declare(ptr %param_types304, !35, !DIExpression(), !212)
  %param_types306 = load i64, ptr %param_types304, align 8, !dbg !211, !tbaa !130
  %ctx307 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !130
  %call308 = call i64 @codegen_target_ty_size(i64 %ctx307), !dbg !211
  %call309 = call i64 @List.push(i64 %param_types306, i64 %call308), !dbg !211
  %ctx310 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !130
  %s.ptr311 = inttoptr i64 %ctx310 to ptr, !dbg !213
  %field312 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr311, i32 0, i32 13, !dbg !213
  %ty_ptr313 = load i64, ptr %field312, align 8, !dbg !213
  %param_types314 = load i64, ptr %param_types304, align 8, !dbg !213, !tbaa !130
  %call315 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr313, i64 %param_types314, i64 0), !dbg !213
  %ctor_ty316 = alloca i64, align 8, !dbg !213
  store i64 %call315, ptr %ctor_ty316, align 8, !dbg !213
    #dbg_declare(ptr %ctor_ty316, !36, !DIExpression(), !214)
  %ctx317 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !130
  %s.ptr318 = inttoptr i64 %ctx317 to ptr, !dbg !215
  %field319 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr318, i32 0, i32 2, !dbg !215
  %builder320 = load i64, ptr %field319, align 8, !dbg !215
  %ctor_args321 = load i64, ptr %ctor_args300, align 8, !dbg !215, !tbaa !130
  %call322 = call i64 @vela_build_call(i64 %builder320, i64 %call315, i64 %call244, i64 %ctor_args321, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !215
  %ep323 = alloca i64, align 8, !dbg !215
  store i64 %call322, ptr %ep323, align 8, !dbg !215
    #dbg_declare(ptr %ep323, !37, !DIExpression(), !216)
  %ctx324 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !130
  %s.ptr325 = inttoptr i64 %ctx324 to ptr, !dbg !217
  %field326 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr325, i32 0, i32 2, !dbg !217
  %builder327 = load i64, ptr %field326, align 8, !dbg !217
  %ctx328 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !130
  %call329 = call i64 @codegen_target_ty_size(i64 %ctx328), !dbg !217
  %call330 = call i64 @LLVMBuildPtrToInt(i64 %builder327, i64 %call322, i64 %call329, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !217
  ret i64 %call330, !dbg !217

else290:                                          ; preds = %and.merge283
  br label %merge291, !dbg !217

merge291:                                         ; preds = %else290
  %ctx331 = load i64, ptr %ctx, align 8, !dbg !218, !tbaa !130
  %call332 = call i64 @codegen_target_ty_size(i64 %ctx331), !dbg !218
  %call333 = call i64 @LLVMFunctionType(i64 %call332, i64 0, i64 0, i64 0), !dbg !218
  %ctor_ty334 = alloca i64, align 8, !dbg !218
  store i64 %call333, ptr %ctor_ty334, align 8, !dbg !218
    #dbg_declare(ptr %ctor_ty334, !38, !DIExpression(), !219)
  %no_args335 = alloca i64, align 8, !dbg !220
  %call336 = call i64 @List.new(), !dbg !220
  store i64 %call336, ptr %no_args335, align 8, !dbg !220, !tbaa !130
    #dbg_declare(ptr %no_args335, !39, !DIExpression(), !221)
  %ctx337 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !130
  %s.ptr338 = inttoptr i64 %ctx337 to ptr, !dbg !222
  %field339 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr338, i32 0, i32 2, !dbg !222
  %builder340 = load i64, ptr %field339, align 8, !dbg !222
  %no_args341 = load i64, ptr %no_args335, align 8, !dbg !222, !tbaa !130
  %call342 = call i64 @vela_build_call(i64 %builder340, i64 %call333, i64 %call244, i64 %no_args341, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !222
  %tag_val343 = alloca i64, align 8, !dbg !222
  store i64 %call342, ptr %tag_val343, align 8, !dbg !222
    #dbg_declare(ptr %tag_val343, !40, !DIExpression(), !223)
  %payload344 = alloca i64, align 8, !dbg !224
  %ctx345 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !130
  %e346 = load i64, ptr %e, align 8, !dbg !224, !tbaa !130
  %s.ptr347 = inttoptr i64 %e346 to ptr, !dbg !224
  %field348 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr347, i32 0, i32 2, !dbg !224
  %args349 = load i64, ptr %field348, align 8, !dbg !224
  %idx350 = call i64 @List.__index(i64 %args349, i64 0), !dbg !224
  %call351 = call i64 @codegen_expr(i64 %ctx345, i64 %idx350), !dbg !224
  store i64 %call351, ptr %payload344, align 8, !dbg !224, !tbaa !130
    #dbg_declare(ptr %payload344, !41, !DIExpression(), !225)
  %payload352 = load i64, ptr %payload344, align 8, !dbg !224, !tbaa !130
  %call353 = call i64 @LLVMTypeOf(i64 %payload352), !dbg !224
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !130
  %s.ptr355 = inttoptr i64 %ctx354 to ptr, !dbg !224
  %field356 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr355, i32 0, i32 13, !dbg !224
  %ty_ptr357 = load i64, ptr %field356, align 8, !dbg !224
  %eq358 = icmp eq i64 %call353, %ty_ptr357, !dbg !224
  %eq.i64359 = zext i1 %eq358 to i64, !dbg !224
  %cond360 = trunc i64 %eq.i64359 to i1, !dbg !224
  br i1 %cond360, label %then361, label %else362, !dbg !224

then361:                                          ; preds = %merge291
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !130
  %s.ptr365 = inttoptr i64 %ctx364 to ptr, !dbg !226
  %field366 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr365, i32 0, i32 2, !dbg !226
  %builder367 = load i64, ptr %field366, align 8, !dbg !226
  %payload368 = load i64, ptr %payload344, align 8, !dbg !226, !tbaa !130
  %ctx369 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !130
  %call370 = call i64 @codegen_target_ty_size(i64 %ctx369), !dbg !226
  %call371 = call i64 @LLVMBuildPtrToInt(i64 %builder367, i64 %payload368, i64 %call370, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !226
  store i64 %call371, ptr %payload344, align 8, !dbg !226, !tbaa !130
  br label %merge363, !dbg !226

else362:                                          ; preds = %merge291
  br label %merge363, !dbg !226

merge363:                                         ; preds = %else362, %then361
  %ifval372 = phi i64 [ %call371, %then361 ], [ 0, %else362 ], !dbg !226
  %ctx373 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !130
  %call374 = call i64 @codegen_target_ty_size(i64 %ctx373), !dbg !227
  %call375 = call i64 @LLVMConstInt(i64 %call374, i64 8, i64 0), !dbg !227
  %eight376 = alloca i64, align 8, !dbg !227
  store i64 %call375, ptr %eight376, align 8, !dbg !227
    #dbg_declare(ptr %eight376, !42, !DIExpression(), !228)
  %ctx377 = load i64, ptr %ctx, align 8, !dbg !229, !tbaa !130
  %s.ptr378 = inttoptr i64 %ctx377 to ptr, !dbg !229
  %field379 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr378, i32 0, i32 2, !dbg !229
  %builder380 = load i64, ptr %field379, align 8, !dbg !229
  %payload381 = load i64, ptr %payload344, align 8, !dbg !229, !tbaa !130
  %call382 = call i64 @LLVMBuildShl(i64 %builder380, i64 %payload381, i64 %call375, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !229
  %shifted383 = alloca i64, align 8, !dbg !229
  store i64 %call382, ptr %shifted383, align 8, !dbg !229
    #dbg_declare(ptr %shifted383, !43, !DIExpression(), !230)
  %ctx384 = load i64, ptr %ctx, align 8, !dbg !206, !tbaa !130
  %s.ptr385 = inttoptr i64 %ctx384 to ptr, !dbg !206
  %field386 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr385, i32 0, i32 2, !dbg !206
  %builder387 = load i64, ptr %field386, align 8, !dbg !206
  %call388 = call i64 @LLVMBuildOr(i64 %builder387, i64 %call382, i64 %call342, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !206
  ret i64 %call388, !dbg !206

and.rhs394:                                       ; preds = %merge267
  %eq396 = icmp eq i64 %call251, 1, !dbg !206
  %eq.i64397 = zext i1 %eq396 to i64, !dbg !206
  %and.r398 = trunc i64 %eq.i64397 to i1, !dbg !206
  br label %and.merge395, !dbg !206

and.merge395:                                     ; preds = %and.rhs394, %merge267
  %and399 = phi i64 [ 0, %merge267 ], [ %eq.i64397, %and.rhs394 ], !dbg !206
  %and.l400 = trunc i64 %and399 to i1, !dbg !206
  br i1 %and.l400, label %and.rhs401, label %and.merge402, !dbg !206

and.rhs401:                                       ; preds = %and.merge395
  %gt403 = icmp sgt i64 %call256, 0, !dbg !206
  %gt.i64404 = zext i1 %gt403 to i64, !dbg !206
  %and.r405 = trunc i64 %gt.i64404 to i1, !dbg !206
  br label %and.merge402, !dbg !206

and.merge402:                                     ; preds = %and.rhs401, %and.merge395
  %and406 = phi i64 [ 0, %and.merge395 ], [ %gt.i64404, %and.rhs401 ], !dbg !206
  %cond407 = trunc i64 %and406 to i1, !dbg !206
  br i1 %cond407, label %then408, label %else409, !dbg !206

then408:                                          ; preds = %and.merge402
  %call411 = call i64 @byte_at(i64 %call98, i64 0), !dbg !231
  %first_ch412 = alloca i64, align 8, !dbg !231
  store i64 %call411, ptr %first_ch412, align 8, !dbg !231
    #dbg_declare(ptr %first_ch412, !44, !DIExpression(), !232)
  %ge413 = icmp sge i64 %call411, 65, !dbg !231
  %ge.i64414 = zext i1 %ge413 to i64, !dbg !231
  %and.l415 = trunc i64 %ge.i64414 to i1, !dbg !231
  br i1 %and.l415, label %and.rhs416, label %and.merge417, !dbg !231

else409:                                          ; preds = %and.merge402
  br label %merge410, !dbg !233

merge410:                                         ; preds = %else409, %merge425
  %ifval465 = phi i64 [ 0, %merge425 ], [ 0, %else409 ], !dbg !233
  %ctx466 = load i64, ptr %ctx, align 8, !dbg !203, !tbaa !130
  %e467 = load i64, ptr %e, align 8, !dbg !203, !tbaa !130
  %call468 = call i64 @codegen_call_with_fn(i64 %ctx466, i64 %call244, i64 %call240, i64 %e467), !dbg !203
  ret i64 %call468, !dbg !203

and.rhs416:                                       ; preds = %then408
  %le418 = icmp sle i64 %call411, 90, !dbg !231
  %le.i64419 = zext i1 %le418 to i64, !dbg !231
  %and.r420 = trunc i64 %le.i64419 to i1, !dbg !231
  br label %and.merge417, !dbg !231

and.merge417:                                     ; preds = %and.rhs416, %then408
  %and421 = phi i64 [ 0, %then408 ], [ %le.i64419, %and.rhs416 ], !dbg !231
  %cond422 = trunc i64 %and421 to i1, !dbg !231
  br i1 %cond422, label %then423, label %else424, !dbg !231

then423:                                          ; preds = %and.merge417
  %ctx426 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !130
  %e427 = load i64, ptr %e, align 8, !dbg !234, !tbaa !130
  %s.ptr428 = inttoptr i64 %e427 to ptr, !dbg !234
  %field429 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr428, i32 0, i32 2, !dbg !234
  %args430 = load i64, ptr %field429, align 8, !dbg !234
  %idx431 = call i64 @List.__index(i64 %args430, i64 0), !dbg !234
  %call432 = call i64 @codegen_expr(i64 %ctx426, i64 %idx431), !dbg !234
  %payload433 = alloca i64, align 8, !dbg !234
  store i64 %call432, ptr %payload433, align 8, !dbg !234
    #dbg_declare(ptr %payload433, !45, !DIExpression(), !235)
  %ctor_args434 = alloca i64, align 8, !dbg !236
  %call435 = call i64 @List.new(), !dbg !236
  store i64 %call435, ptr %ctor_args434, align 8, !dbg !236, !tbaa !130
    #dbg_declare(ptr %ctor_args434, !46, !DIExpression(), !237)
  %ctor_args436 = load i64, ptr %ctor_args434, align 8, !dbg !236, !tbaa !130
  %call437 = call i64 @List.push(i64 %ctor_args436, i64 %call432), !dbg !236
  %param_types438 = alloca i64, align 8, !dbg !238
  %call439 = call i64 @List.new(), !dbg !238
  store i64 %call439, ptr %param_types438, align 8, !dbg !238, !tbaa !130
    #dbg_declare(ptr %param_types438, !47, !DIExpression(), !239)
  %param_types440 = load i64, ptr %param_types438, align 8, !dbg !238, !tbaa !130
  %ctx441 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !130
  %call442 = call i64 @codegen_target_ty_size(i64 %ctx441), !dbg !238
  %call443 = call i64 @List.push(i64 %param_types440, i64 %call442), !dbg !238
  %ctx444 = load i64, ptr %ctx, align 8, !dbg !240, !tbaa !130
  %s.ptr445 = inttoptr i64 %ctx444 to ptr, !dbg !240
  %field446 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr445, i32 0, i32 13, !dbg !240
  %ty_ptr447 = load i64, ptr %field446, align 8, !dbg !240
  %param_types448 = load i64, ptr %param_types438, align 8, !dbg !240, !tbaa !130
  %call449 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr447, i64 %param_types448, i64 0), !dbg !240
  %ctor_ty450 = alloca i64, align 8, !dbg !240
  store i64 %call449, ptr %ctor_ty450, align 8, !dbg !240
    #dbg_declare(ptr %ctor_ty450, !48, !DIExpression(), !241)
  %ctx451 = load i64, ptr %ctx, align 8, !dbg !242, !tbaa !130
  %s.ptr452 = inttoptr i64 %ctx451 to ptr, !dbg !242
  %field453 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr452, i32 0, i32 2, !dbg !242
  %builder454 = load i64, ptr %field453, align 8, !dbg !242
  %ctor_args455 = load i64, ptr %ctor_args434, align 8, !dbg !242, !tbaa !130
  %call456 = call i64 @vela_build_call(i64 %builder454, i64 %call449, i64 %call244, i64 %ctor_args455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !242
  %ep457 = alloca i64, align 8, !dbg !242
  store i64 %call456, ptr %ep457, align 8, !dbg !242
    #dbg_declare(ptr %ep457, !49, !DIExpression(), !243)
  %ctx458 = load i64, ptr %ctx, align 8, !dbg !233, !tbaa !130
  %s.ptr459 = inttoptr i64 %ctx458 to ptr, !dbg !233
  %field460 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr459, i32 0, i32 2, !dbg !233
  %builder461 = load i64, ptr %field460, align 8, !dbg !233
  %ctx462 = load i64, ptr %ctx, align 8, !dbg !233, !tbaa !130
  %call463 = call i64 @codegen_target_ty_size(i64 %ctx462), !dbg !233
  %call464 = call i64 @LLVMBuildPtrToInt(i64 %builder461, i64 %call456, i64 %call463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !233
  ret i64 %call464, !dbg !233

else424:                                          ; preds = %and.merge417
  br label %merge425, !dbg !233

merge425:                                         ; preds = %else424
  br label %merge410, !dbg !233

then471:                                          ; preds = %merge250
  %ctx474 = load i64, ptr %ctx, align 8, !dbg !244, !tbaa !130
  %e475 = load i64, ptr %e, align 8, !dbg !244, !tbaa !130
  %s.ptr476 = inttoptr i64 %e475 to ptr, !dbg !244
  %field477 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr476, i32 0, i32 2, !dbg !244
  %args478 = load i64, ptr %field477, align 8, !dbg !244
  %call479 = call i64 @List.len(i64 %args478), !dbg !244
  %call480 = call i64 @get_or_declare_fn(i64 %ctx474, i64 %call98, i64 %call479), !dbg !244
  %sfn = alloca i64, align 8, !dbg !244
  store i64 %call480, ptr %sfn, align 8, !dbg !244
    #dbg_declare(ptr %sfn, !50, !DIExpression(), !245)
  %ctx481 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !130
  %e482 = load i64, ptr %e, align 8, !dbg !246, !tbaa !130
  %call483 = call i64 @codegen_call_with_fn(i64 %ctx481, i64 %call480, i64 %call98, i64 %e482), !dbg !246
  ret i64 %call483, !dbg !246

else472:                                          ; preds = %merge250
  br label %merge473, !dbg !246

merge473:                                         ; preds = %else472
  %ctx484 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !130
  %call485 = call i64 @lookup_sym_type(i64 %ctx484, i64 %call107), !dbg !247
  %sym_type = alloca i64, align 8, !dbg !247
  store i64 %call485, ptr %sym_type, align 8, !dbg !247
    #dbg_declare(ptr %sym_type, !51, !DIExpression(), !248)
  %call486 = call i64 @__expr_str_eq(i64 %call485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !247
  %not.cmp = icmp eq i64 %call486, 0, !dbg !247
  %not = zext i1 %not.cmp to i64, !dbg !247
  %cond487 = trunc i64 %not to i1, !dbg !247
  br i1 %cond487, label %then488, label %else489, !dbg !247

then488:                                          ; preds = %merge473
  %call491 = call i64 @__expr_str_eq(i64 %call485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !247
  %cond492 = trunc i64 %call491 to i1, !dbg !247
  br i1 %cond492, label %then493, label %else494, !dbg !247

else489:                                          ; preds = %merge473
  br label %merge490, !dbg !249

merge490:                                         ; preds = %else489
  %call823 = call i64 @byte_at(i64 %call107, i64 0), !dbg !250
  %id_first = alloca i64, align 8, !dbg !250
  store i64 %call823, ptr %id_first, align 8, !dbg !250
    #dbg_declare(ptr %id_first, !73, !DIExpression(), !251)
  %lt = icmp slt i64 %call823, 65, !dbg !250
  %lt.i64 = zext i1 %lt to i64, !dbg !250
  %or.l824 = trunc i64 %lt.i64 to i1, !dbg !250
  br i1 %or.l824, label %or.merge826, label %or.rhs825, !dbg !250

then493:                                          ; preds = %then488
  %ctx496 = load i64, ptr %ctx, align 8, !dbg !252, !tbaa !130
  %e497 = load i64, ptr %e, align 8, !dbg !252, !tbaa !130
  %s.ptr498 = inttoptr i64 %e497 to ptr, !dbg !252
  %field499 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr498, i32 0, i32 2, !dbg !252
  %args500 = load i64, ptr %field499, align 8, !dbg !252
  %call501 = call i64 @List.len(i64 %args500), !dbg !252
  %add = add i64 %call501, 1, !dbg !252
  %call502 = call i64 @get_or_declare_fn(i64 %ctx496, i64 %call98, i64 %add), !dbg !252
  %smfn = alloca i64, align 8, !dbg !252
  store i64 %call502, ptr %smfn, align 8, !dbg !252
    #dbg_declare(ptr %smfn, !52, !DIExpression(), !253)
  %ctx503 = load i64, ptr %ctx, align 8, !dbg !254, !tbaa !130
  %e504 = load i64, ptr %e, align 8, !dbg !254, !tbaa !130
  %call505 = call i64 @codegen_method_call(i64 %ctx503, i64 %call502, i64 %call98, i64 %payload106, i64 %e504), !dbg !254
  ret i64 %call505, !dbg !254

else494:                                          ; preds = %then488
  br label %merge495, !dbg !254

merge495:                                         ; preds = %else494
  %call506 = call i64 @__expr_str_eq(i64 %call485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !254
  %cond507 = trunc i64 %call506 to i1, !dbg !254
  br i1 %cond507, label %then508, label %else509, !dbg !254

then508:                                          ; preds = %merge495
  %ctx511 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !130
  %call512 = call i64 @lookup_sym_list_elem_type(i64 %ctx511, i64 %call107), !dbg !255
  %tl_elem = alloca i64, align 8, !dbg !255
  store i64 %call512, ptr %tl_elem, align 8, !dbg !255
    #dbg_declare(ptr %tl_elem, !53, !DIExpression(), !256)
  %streq = call i64 @str_eq(i64 %call512, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !255
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !255
  %strne = zext i1 %strne.cmp to i64, !dbg !255
  %cond513 = trunc i64 %strne to i1, !dbg !255
  br i1 %cond513, label %then514, label %else515, !dbg !255

else509:                                          ; preds = %merge495
  br label %merge510, !dbg !257

merge510:                                         ; preds = %else509, %merge516
  %ifval568 = phi i64 [ %ifval567, %merge516 ], [ 0, %else509 ], !dbg !257
  %call569 = call i64 @__expr_str_eq(i64 %call485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !257
  %cond570 = trunc i64 %call569 to i1, !dbg !257
  br i1 %cond570, label %then571, label %else572, !dbg !257

then514:                                          ; preds = %then508
  %call517 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !255
  %and.l518 = trunc i64 %call517 to i1, !dbg !255
  br i1 %and.l518, label %and.rhs519, label %and.merge520, !dbg !255

else515:                                          ; preds = %then508
  br label %merge516, !dbg !257

merge516:                                         ; preds = %else515, %merge561
  %ifval567 = phi i64 [ 0, %merge561 ], [ 0, %else515 ], !dbg !257
  br label %merge510, !dbg !257

and.rhs519:                                       ; preds = %then514
  %e521 = load i64, ptr %e, align 8, !dbg !255, !tbaa !130
  %s.ptr522 = inttoptr i64 %e521 to ptr, !dbg !255
  %field523 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr522, i32 0, i32 2, !dbg !255
  %args524 = load i64, ptr %field523, align 8, !dbg !255
  %call525 = call i64 @List.len(i64 %args524), !dbg !255
  %eq526 = icmp eq i64 %call525, 1, !dbg !255
  %eq.i64527 = zext i1 %eq526 to i64, !dbg !255
  %and.r528 = trunc i64 %eq.i64527 to i1, !dbg !255
  br label %and.merge520, !dbg !255

and.merge520:                                     ; preds = %and.rhs519, %then514
  %and529 = phi i64 [ 0, %then514 ], [ %eq.i64527, %and.rhs519 ], !dbg !255
  %cond530 = trunc i64 %and529 to i1, !dbg !255
  br i1 %cond530, label %then531, label %else532, !dbg !255

then531:                                          ; preds = %and.merge520
  %ctx534 = load i64, ptr %ctx, align 8, !dbg !258, !tbaa !130
  %call535 = call i64 @codegen_ident(i64 %ctx534, i64 %payload106), !dbg !258
  %tl_recv = alloca i64, align 8, !dbg !258
  store i64 %call535, ptr %tl_recv, align 8, !dbg !258
    #dbg_declare(ptr %tl_recv, !54, !DIExpression(), !259)
  %ctx536 = load i64, ptr %ctx, align 8, !dbg !260, !tbaa !130
  %e537 = load i64, ptr %e, align 8, !dbg !260, !tbaa !130
  %s.ptr538 = inttoptr i64 %e537 to ptr, !dbg !260
  %field539 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr538, i32 0, i32 2, !dbg !260
  %args540 = load i64, ptr %field539, align 8, !dbg !260
  %idx541 = call i64 @List.__index(i64 %args540, i64 0), !dbg !260
  %call542 = call i64 @codegen_expr(i64 %ctx536, i64 %idx541), !dbg !260
  %tl_arg = alloca i64, align 8, !dbg !260
  store i64 %call542, ptr %tl_arg, align 8, !dbg !260
    #dbg_declare(ptr %tl_arg, !55, !DIExpression(), !261)
  %ctx543 = load i64, ptr %ctx, align 8, !dbg !262, !tbaa !130
  %call544 = call i64 @codegen_typed_list_push(i64 %ctx543, i64 %call535, i64 %call542, i64 %call512), !dbg !262
  ret i64 %call544, !dbg !262

else532:                                          ; preds = %and.merge520
  br label %merge533, !dbg !262

merge533:                                         ; preds = %else532
  %call545 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !262
  %and.l546 = trunc i64 %call545 to i1, !dbg !262
  br i1 %and.l546, label %and.rhs547, label %and.merge548, !dbg !262

and.rhs547:                                       ; preds = %merge533
  %e549 = load i64, ptr %e, align 8, !dbg !262, !tbaa !130
  %s.ptr550 = inttoptr i64 %e549 to ptr, !dbg !262
  %field551 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr550, i32 0, i32 2, !dbg !262
  %args552 = load i64, ptr %field551, align 8, !dbg !262
  %call553 = call i64 @List.len(i64 %args552), !dbg !262
  %eq554 = icmp eq i64 %call553, 0, !dbg !262
  %eq.i64555 = zext i1 %eq554 to i64, !dbg !262
  %and.r556 = trunc i64 %eq.i64555 to i1, !dbg !262
  br label %and.merge548, !dbg !262

and.merge548:                                     ; preds = %and.rhs547, %merge533
  %and557 = phi i64 [ 0, %merge533 ], [ %eq.i64555, %and.rhs547 ], !dbg !262
  %cond558 = trunc i64 %and557 to i1, !dbg !262
  br i1 %cond558, label %then559, label %else560, !dbg !262

then559:                                          ; preds = %and.merge548
  %ctx562 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !130
  %call563 = call i64 @codegen_ident(i64 %ctx562, i64 %payload106), !dbg !263
  %tl_recv564 = alloca i64, align 8, !dbg !263
  store i64 %call563, ptr %tl_recv564, align 8, !dbg !263
    #dbg_declare(ptr %tl_recv564, !56, !DIExpression(), !264)
  %ctx565 = load i64, ptr %ctx, align 8, !dbg !257, !tbaa !130
  %call566 = call i64 @codegen_typed_list_len(i64 %ctx565, i64 %call563), !dbg !257
  ret i64 %call566, !dbg !257

else560:                                          ; preds = %and.merge548
  br label %merge561, !dbg !257

merge561:                                         ; preds = %else560
  br label %merge516, !dbg !257

then571:                                          ; preds = %merge510
  %ctx574 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !130
  %call575 = call i64 @lookup_sym_map_val_type(i64 %ctx574, i64 %call107), !dbg !265
  %tm_vt = alloca i64, align 8, !dbg !265
  store i64 %call575, ptr %tm_vt, align 8, !dbg !265
    #dbg_declare(ptr %tm_vt, !57, !DIExpression(), !266)
  %streq576 = call i64 @str_eq(i64 %call575, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !265
  %strne.cmp577 = icmp eq i64 %streq576, 0, !dbg !265
  %strne578 = zext i1 %strne.cmp577 to i64, !dbg !265
  %cond579 = trunc i64 %strne578 to i1, !dbg !265
  br i1 %cond579, label %then580, label %else581, !dbg !265

else572:                                          ; preds = %merge510
  br label %merge573, !dbg !267

merge573:                                         ; preds = %else572, %merge582
  %ifval732 = phi i64 [ %ifval731, %merge582 ], [ 0, %else572 ], !dbg !267
  %call733 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !267
  %and.l734 = trunc i64 %call733 to i1, !dbg !267
  br i1 %and.l734, label %and.rhs735, label %and.merge736, !dbg !267

then580:                                          ; preds = %then571
  %call583 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !265
  %and.l584 = trunc i64 %call583 to i1, !dbg !265
  br i1 %and.l584, label %and.rhs585, label %and.merge586, !dbg !265

else581:                                          ; preds = %then571
  br label %merge582, !dbg !267

merge582:                                         ; preds = %else581, %merge725
  %ifval731 = phi i64 [ 0, %merge725 ], [ 0, %else581 ], !dbg !267
  br label %merge573, !dbg !267

and.rhs585:                                       ; preds = %then580
  %e587 = load i64, ptr %e, align 8, !dbg !265, !tbaa !130
  %s.ptr588 = inttoptr i64 %e587 to ptr, !dbg !265
  %field589 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr588, i32 0, i32 2, !dbg !265
  %args590 = load i64, ptr %field589, align 8, !dbg !265
  %call591 = call i64 @List.len(i64 %args590), !dbg !265
  %eq592 = icmp eq i64 %call591, 2, !dbg !265
  %eq.i64593 = zext i1 %eq592 to i64, !dbg !265
  %and.r594 = trunc i64 %eq.i64593 to i1, !dbg !265
  br label %and.merge586, !dbg !265

and.merge586:                                     ; preds = %and.rhs585, %then580
  %and595 = phi i64 [ 0, %then580 ], [ %eq.i64593, %and.rhs585 ], !dbg !265
  %cond596 = trunc i64 %and595 to i1, !dbg !265
  br i1 %cond596, label %then597, label %else598, !dbg !265

then597:                                          ; preds = %and.merge586
  %ctx600 = load i64, ptr %ctx, align 8, !dbg !268, !tbaa !130
  %call601 = call i64 @codegen_ident(i64 %ctx600, i64 %payload106), !dbg !268
  %tm_recv = alloca i64, align 8, !dbg !268
  store i64 %call601, ptr %tm_recv, align 8, !dbg !268
    #dbg_declare(ptr %tm_recv, !58, !DIExpression(), !269)
  %ctx602 = load i64, ptr %ctx, align 8, !dbg !270, !tbaa !130
  %e603 = load i64, ptr %e, align 8, !dbg !270, !tbaa !130
  %s.ptr604 = inttoptr i64 %e603 to ptr, !dbg !270
  %field605 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr604, i32 0, i32 2, !dbg !270
  %args606 = load i64, ptr %field605, align 8, !dbg !270
  %idx607 = call i64 @List.__index(i64 %args606, i64 0), !dbg !270
  %call608 = call i64 @codegen_expr(i64 %ctx602, i64 %idx607), !dbg !270
  %tm_key = alloca i64, align 8, !dbg !270
  store i64 %call608, ptr %tm_key, align 8, !dbg !270
    #dbg_declare(ptr %tm_key, !59, !DIExpression(), !271)
  %ctx609 = load i64, ptr %ctx, align 8, !dbg !272, !tbaa !130
  %e610 = load i64, ptr %e, align 8, !dbg !272, !tbaa !130
  %s.ptr611 = inttoptr i64 %e610 to ptr, !dbg !272
  %field612 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr611, i32 0, i32 2, !dbg !272
  %args613 = load i64, ptr %field612, align 8, !dbg !272
  %idx614 = call i64 @List.__index(i64 %args613, i64 1), !dbg !272
  %call615 = call i64 @codegen_expr(i64 %ctx609, i64 %idx614), !dbg !272
  %tm_val = alloca i64, align 8, !dbg !272
  store i64 %call615, ptr %tm_val, align 8, !dbg !272
    #dbg_declare(ptr %tm_val, !60, !DIExpression(), !273)
  %ctx616 = load i64, ptr %ctx, align 8, !dbg !274, !tbaa !130
  %call617 = call i64 @codegen_typed_map_set(i64 %ctx616, i64 %call601, i64 %call608, i64 %call615, i64 %call575), !dbg !274
  ret i64 %call617, !dbg !274

else598:                                          ; preds = %and.merge586
  br label %merge599, !dbg !274

merge599:                                         ; preds = %else598
  %call618 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !274
  %and.l619 = trunc i64 %call618 to i1, !dbg !274
  br i1 %and.l619, label %and.rhs620, label %and.merge621, !dbg !274

and.rhs620:                                       ; preds = %merge599
  %e622 = load i64, ptr %e, align 8, !dbg !274, !tbaa !130
  %s.ptr623 = inttoptr i64 %e622 to ptr, !dbg !274
  %field624 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr623, i32 0, i32 2, !dbg !274
  %args625 = load i64, ptr %field624, align 8, !dbg !274
  %call626 = call i64 @List.len(i64 %args625), !dbg !274
  %eq627 = icmp eq i64 %call626, 1, !dbg !274
  %eq.i64628 = zext i1 %eq627 to i64, !dbg !274
  %and.r629 = trunc i64 %eq.i64628 to i1, !dbg !274
  br label %and.merge621, !dbg !274

and.merge621:                                     ; preds = %and.rhs620, %merge599
  %and630 = phi i64 [ 0, %merge599 ], [ %eq.i64628, %and.rhs620 ], !dbg !274
  %cond631 = trunc i64 %and630 to i1, !dbg !274
  br i1 %cond631, label %then632, label %else633, !dbg !274

then632:                                          ; preds = %and.merge621
  %ctx635 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !130
  %call636 = call i64 @codegen_ident(i64 %ctx635, i64 %payload106), !dbg !275
  %tm_recv637 = alloca i64, align 8, !dbg !275
  store i64 %call636, ptr %tm_recv637, align 8, !dbg !275
    #dbg_declare(ptr %tm_recv637, !61, !DIExpression(), !276)
  %ctx638 = load i64, ptr %ctx, align 8, !dbg !277, !tbaa !130
  %e639 = load i64, ptr %e, align 8, !dbg !277, !tbaa !130
  %s.ptr640 = inttoptr i64 %e639 to ptr, !dbg !277
  %field641 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr640, i32 0, i32 2, !dbg !277
  %args642 = load i64, ptr %field641, align 8, !dbg !277
  %idx643 = call i64 @List.__index(i64 %args642, i64 0), !dbg !277
  %call644 = call i64 @codegen_expr(i64 %ctx638, i64 %idx643), !dbg !277
  %tm_key645 = alloca i64, align 8, !dbg !277
  store i64 %call644, ptr %tm_key645, align 8, !dbg !277
    #dbg_declare(ptr %tm_key645, !62, !DIExpression(), !278)
  %ctx646 = load i64, ptr %ctx, align 8, !dbg !279, !tbaa !130
  %call647 = call i64 @codegen_typed_map_get(i64 %ctx646, i64 %call636, i64 %call644, i64 %call575), !dbg !279
  ret i64 %call647, !dbg !279

else633:                                          ; preds = %and.merge621
  br label %merge634, !dbg !279

merge634:                                         ; preds = %else633
  %call648 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !279
  %and.l649 = trunc i64 %call648 to i1, !dbg !279
  br i1 %and.l649, label %and.rhs650, label %and.merge651, !dbg !279

and.rhs650:                                       ; preds = %merge634
  %e652 = load i64, ptr %e, align 8, !dbg !279, !tbaa !130
  %s.ptr653 = inttoptr i64 %e652 to ptr, !dbg !279
  %field654 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr653, i32 0, i32 2, !dbg !279
  %args655 = load i64, ptr %field654, align 8, !dbg !279
  %call656 = call i64 @List.len(i64 %args655), !dbg !279
  %eq657 = icmp eq i64 %call656, 1, !dbg !279
  %eq.i64658 = zext i1 %eq657 to i64, !dbg !279
  %and.r659 = trunc i64 %eq.i64658 to i1, !dbg !279
  br label %and.merge651, !dbg !279

and.merge651:                                     ; preds = %and.rhs650, %merge634
  %and660 = phi i64 [ 0, %merge634 ], [ %eq.i64658, %and.rhs650 ], !dbg !279
  %cond661 = trunc i64 %and660 to i1, !dbg !279
  br i1 %cond661, label %then662, label %else663, !dbg !279

then662:                                          ; preds = %and.merge651
  %ctx665 = load i64, ptr %ctx, align 8, !dbg !280, !tbaa !130
  %call666 = call i64 @codegen_ident(i64 %ctx665, i64 %payload106), !dbg !280
  %tm_recv667 = alloca i64, align 8, !dbg !280
  store i64 %call666, ptr %tm_recv667, align 8, !dbg !280
    #dbg_declare(ptr %tm_recv667, !63, !DIExpression(), !281)
  %ctx668 = load i64, ptr %ctx, align 8, !dbg !282, !tbaa !130
  %e669 = load i64, ptr %e, align 8, !dbg !282, !tbaa !130
  %s.ptr670 = inttoptr i64 %e669 to ptr, !dbg !282
  %field671 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr670, i32 0, i32 2, !dbg !282
  %args672 = load i64, ptr %field671, align 8, !dbg !282
  %idx673 = call i64 @List.__index(i64 %args672, i64 0), !dbg !282
  %call674 = call i64 @codegen_expr(i64 %ctx668, i64 %idx673), !dbg !282
  %tm_key675 = alloca i64, align 8, !dbg !282
  store i64 %call674, ptr %tm_key675, align 8, !dbg !282
    #dbg_declare(ptr %tm_key675, !64, !DIExpression(), !283)
  %ctx676 = load i64, ptr %ctx, align 8, !dbg !284, !tbaa !130
  %call677 = call i64 @codegen_typed_map_has(i64 %ctx676, i64 %call666, i64 %call674), !dbg !284
  ret i64 %call677, !dbg !284

else663:                                          ; preds = %and.merge651
  br label %merge664, !dbg !284

merge664:                                         ; preds = %else663
  %call678 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !284
  %or.l = trunc i64 %call678 to i1, !dbg !284
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !284

or.rhs:                                           ; preds = %merge664
  %call679 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !284
  br label %or.merge, !dbg !284

or.merge:                                         ; preds = %or.rhs, %merge664
  %or = phi i64 [ 1, %merge664 ], [ %call679, %or.rhs ], !dbg !284
  %and.l680 = trunc i64 %or to i1, !dbg !284
  br i1 %and.l680, label %and.rhs681, label %and.merge682, !dbg !284

and.rhs681:                                       ; preds = %or.merge
  %e683 = load i64, ptr %e, align 8, !dbg !284, !tbaa !130
  %s.ptr684 = inttoptr i64 %e683 to ptr, !dbg !284
  %field685 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr684, i32 0, i32 2, !dbg !284
  %args686 = load i64, ptr %field685, align 8, !dbg !284
  %call687 = call i64 @List.len(i64 %args686), !dbg !284
  %eq688 = icmp eq i64 %call687, 1, !dbg !284
  %eq.i64689 = zext i1 %eq688 to i64, !dbg !284
  %and.r690 = trunc i64 %eq.i64689 to i1, !dbg !284
  br label %and.merge682, !dbg !284

and.merge682:                                     ; preds = %and.rhs681, %or.merge
  %and691 = phi i64 [ 0, %or.merge ], [ %eq.i64689, %and.rhs681 ], !dbg !284
  %cond692 = trunc i64 %and691 to i1, !dbg !284
  br i1 %cond692, label %then693, label %else694, !dbg !284

then693:                                          ; preds = %and.merge682
  %ctx696 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !130
  %call697 = call i64 @codegen_ident(i64 %ctx696, i64 %payload106), !dbg !285
  %tm_recv698 = alloca i64, align 8, !dbg !285
  store i64 %call697, ptr %tm_recv698, align 8, !dbg !285
    #dbg_declare(ptr %tm_recv698, !65, !DIExpression(), !286)
  %ctx699 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !130
  %e700 = load i64, ptr %e, align 8, !dbg !287, !tbaa !130
  %s.ptr701 = inttoptr i64 %e700 to ptr, !dbg !287
  %field702 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr701, i32 0, i32 2, !dbg !287
  %args703 = load i64, ptr %field702, align 8, !dbg !287
  %idx704 = call i64 @List.__index(i64 %args703, i64 0), !dbg !287
  %call705 = call i64 @codegen_expr(i64 %ctx699, i64 %idx704), !dbg !287
  %tm_key706 = alloca i64, align 8, !dbg !287
  store i64 %call705, ptr %tm_key706, align 8, !dbg !287
    #dbg_declare(ptr %tm_key706, !66, !DIExpression(), !288)
  %ctx707 = load i64, ptr %ctx, align 8, !dbg !289, !tbaa !130
  %call708 = call i64 @codegen_typed_map_delete(i64 %ctx707, i64 %call697, i64 %call705), !dbg !289
  ret i64 %call708, !dbg !289

else694:                                          ; preds = %and.merge682
  br label %merge695, !dbg !289

merge695:                                         ; preds = %else694
  %call709 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !289
  %and.l710 = trunc i64 %call709 to i1, !dbg !289
  br i1 %and.l710, label %and.rhs711, label %and.merge712, !dbg !289

and.rhs711:                                       ; preds = %merge695
  %e713 = load i64, ptr %e, align 8, !dbg !289, !tbaa !130
  %s.ptr714 = inttoptr i64 %e713 to ptr, !dbg !289
  %field715 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr714, i32 0, i32 2, !dbg !289
  %args716 = load i64, ptr %field715, align 8, !dbg !289
  %call717 = call i64 @List.len(i64 %args716), !dbg !289
  %eq718 = icmp eq i64 %call717, 0, !dbg !289
  %eq.i64719 = zext i1 %eq718 to i64, !dbg !289
  %and.r720 = trunc i64 %eq.i64719 to i1, !dbg !289
  br label %and.merge712, !dbg !289

and.merge712:                                     ; preds = %and.rhs711, %merge695
  %and721 = phi i64 [ 0, %merge695 ], [ %eq.i64719, %and.rhs711 ], !dbg !289
  %cond722 = trunc i64 %and721 to i1, !dbg !289
  br i1 %cond722, label %then723, label %else724, !dbg !289

then723:                                          ; preds = %and.merge712
  %ctx726 = load i64, ptr %ctx, align 8, !dbg !290, !tbaa !130
  %call727 = call i64 @codegen_ident(i64 %ctx726, i64 %payload106), !dbg !290
  %tm_recv728 = alloca i64, align 8, !dbg !290
  store i64 %call727, ptr %tm_recv728, align 8, !dbg !290
    #dbg_declare(ptr %tm_recv728, !67, !DIExpression(), !291)
  %ctx729 = load i64, ptr %ctx, align 8, !dbg !267, !tbaa !130
  %call730 = call i64 @codegen_typed_map_len(i64 %ctx729, i64 %call727), !dbg !267
  ret i64 %call730, !dbg !267

else724:                                          ; preds = %and.merge712
  br label %merge725, !dbg !267

merge725:                                         ; preds = %else724
  br label %merge582, !dbg !267

and.rhs735:                                       ; preds = %merge573
  %e737 = load i64, ptr %e, align 8, !dbg !267, !tbaa !130
  %s.ptr738 = inttoptr i64 %e737 to ptr, !dbg !267
  %field739 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr738, i32 0, i32 2, !dbg !267
  %args740 = load i64, ptr %field739, align 8, !dbg !267
  %call741 = call i64 @List.len(i64 %args740), !dbg !267
  %eq742 = icmp eq i64 %call741, 1, !dbg !267
  %eq.i64743 = zext i1 %eq742 to i64, !dbg !267
  %and.r744 = trunc i64 %eq.i64743 to i1, !dbg !267
  br label %and.merge736, !dbg !267

and.merge736:                                     ; preds = %and.rhs735, %merge573
  %and745 = phi i64 [ 0, %merge573 ], [ %eq.i64743, %and.rhs735 ], !dbg !267
  %cond746 = trunc i64 %and745 to i1, !dbg !267
  br i1 %cond746, label %then747, label %else748, !dbg !267

then747:                                          ; preds = %and.merge736
  %call750 = call i64 @is_ptr_type(i64 %call485), !dbg !267
  %or.l751 = trunc i64 %call750 to i1, !dbg !267
  br i1 %or.l751, label %or.merge753, label %or.rhs752, !dbg !267

else748:                                          ; preds = %and.merge736
  br label %merge749, !dbg !292

merge749:                                         ; preds = %else748, %merge759
  %ifval796 = phi i64 [ 0, %merge759 ], [ 0, %else748 ], !dbg !292
  %call797 = call i64 @vela_str_concat3(i64 %call485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %call98), !dbg !293
  %method_name = alloca i64, align 8, !dbg !293
  store i64 %call797, ptr %method_name, align 8, !dbg !293
    #dbg_declare(ptr %method_name, !70, !DIExpression(), !294)
  %ctx798 = load i64, ptr %ctx, align 8, !dbg !295, !tbaa !130
  %s.ptr799 = inttoptr i64 %ctx798 to ptr, !dbg !295
  %field800 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr799, i32 0, i32 1, !dbg !295
  %module801 = load i64, ptr %field800, align 8, !dbg !295
  %call802 = call i64 @LLVMGetNamedFunction(i64 %module801, i64 %call797), !dbg !295
  %mfn = alloca i64, align 8, !dbg !295
  store i64 %call802, ptr %mfn, align 8, !dbg !295
    #dbg_declare(ptr %mfn, !71, !DIExpression(), !296)
  %ne803 = icmp ne i64 %call802, 0, !dbg !295
  %ne.i64804 = zext i1 %ne803 to i64, !dbg !295
  %cond805 = trunc i64 %ne.i64804 to i1, !dbg !295
  br i1 %cond805, label %then806, label %else807, !dbg !295

or.rhs752:                                        ; preds = %then747
  %call754 = call i64 @__expr_str_eq(i64 %call485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !267
  br label %or.merge753, !dbg !267

or.merge753:                                      ; preds = %or.rhs752, %then747
  %or755 = phi i64 [ 1, %then747 ], [ %call754, %or.rhs752 ], !dbg !267
  %cond756 = trunc i64 %or755 to i1, !dbg !267
  br i1 %cond756, label %then757, label %else758, !dbg !267

then757:                                          ; preds = %or.merge753
  %ptr_val = alloca i64, align 8, !dbg !297
  %ctx760 = load i64, ptr %ctx, align 8, !dbg !297, !tbaa !130
  %call761 = call i64 @codegen_ident(i64 %ctx760, i64 %payload106), !dbg !297
  store i64 %call761, ptr %ptr_val, align 8, !dbg !297, !tbaa !130
    #dbg_declare(ptr %ptr_val, !68, !DIExpression(), !298)
  %ptr_val762 = load i64, ptr %ptr_val, align 8, !dbg !297, !tbaa !130
  %call763 = call i64 @LLVMTypeOf(i64 %ptr_val762), !dbg !297
  %ctx764 = load i64, ptr %ctx, align 8, !dbg !297, !tbaa !130
  %s.ptr765 = inttoptr i64 %ctx764 to ptr, !dbg !297
  %field766 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr765, i32 0, i32 13, !dbg !297
  %ty_ptr767 = load i64, ptr %field766, align 8, !dbg !297
  %eq768 = icmp eq i64 %call763, %ty_ptr767, !dbg !297
  %eq.i64769 = zext i1 %eq768 to i64, !dbg !297
  %cond770 = trunc i64 %eq.i64769 to i1, !dbg !297
  br i1 %cond770, label %then771, label %else772, !dbg !297

else758:                                          ; preds = %or.merge753
  br label %merge759, !dbg !292

merge759:                                         ; preds = %else758
  br label %merge749, !dbg !292

then771:                                          ; preds = %then757
  %ctx774 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !130
  %s.ptr775 = inttoptr i64 %ctx774 to ptr, !dbg !299
  %field776 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr775, i32 0, i32 2, !dbg !299
  %builder777 = load i64, ptr %field776, align 8, !dbg !299
  %ptr_val778 = load i64, ptr %ptr_val, align 8, !dbg !299, !tbaa !130
  %ctx779 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !130
  %call780 = call i64 @codegen_target_ty_size(i64 %ctx779), !dbg !299
  %call781 = call i64 @LLVMBuildPtrToInt(i64 %builder777, i64 %ptr_val778, i64 %call780, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !299
  store i64 %call781, ptr %ptr_val, align 8, !dbg !299, !tbaa !130
  br label %merge773, !dbg !299

else772:                                          ; preds = %then757
  br label %merge773, !dbg !299

merge773:                                         ; preds = %else772, %then771
  %ifval782 = phi i64 [ %call781, %then771 ], [ 0, %else772 ], !dbg !299
  %ctx783 = load i64, ptr %ctx, align 8, !dbg !300, !tbaa !130
  %e784 = load i64, ptr %e, align 8, !dbg !300, !tbaa !130
  %s.ptr785 = inttoptr i64 %e784 to ptr, !dbg !300
  %field786 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr785, i32 0, i32 2, !dbg !300
  %args787 = load i64, ptr %field786, align 8, !dbg !300
  %idx788 = call i64 @List.__index(i64 %args787, i64 0), !dbg !300
  %call789 = call i64 @codegen_expr(i64 %ctx783, i64 %idx788), !dbg !300
  %offset_val = alloca i64, align 8, !dbg !300
  store i64 %call789, ptr %offset_val, align 8, !dbg !300
    #dbg_declare(ptr %offset_val, !69, !DIExpression(), !301)
  %ctx790 = load i64, ptr %ctx, align 8, !dbg !292, !tbaa !130
  %s.ptr791 = inttoptr i64 %ctx790 to ptr, !dbg !292
  %field792 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr791, i32 0, i32 2, !dbg !292
  %builder793 = load i64, ptr %field792, align 8, !dbg !292
  %ptr_val794 = load i64, ptr %ptr_val, align 8, !dbg !292, !tbaa !130
  %call795 = call i64 @LLVMBuildAdd(i64 %builder793, i64 %ptr_val794, i64 %call789, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !292
  ret i64 %call795, !dbg !292

then806:                                          ; preds = %merge749
  %ctx809 = load i64, ptr %ctx, align 8, !dbg !302, !tbaa !130
  %e810 = load i64, ptr %e, align 8, !dbg !302, !tbaa !130
  %call811 = call i64 @codegen_method_call(i64 %ctx809, i64 %call802, i64 %call797, i64 %payload106, i64 %e810), !dbg !302
  ret i64 %call811, !dbg !302

else807:                                          ; preds = %merge749
  br label %merge808, !dbg !302

merge808:                                         ; preds = %else807
  %ctx812 = load i64, ptr %ctx, align 8, !dbg !303, !tbaa !130
  %e813 = load i64, ptr %e, align 8, !dbg !303, !tbaa !130
  %s.ptr814 = inttoptr i64 %e813 to ptr, !dbg !303
  %field815 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr814, i32 0, i32 2, !dbg !303
  %args816 = load i64, ptr %field815, align 8, !dbg !303
  %call817 = call i64 @List.len(i64 %args816), !dbg !303
  %add818 = add i64 %call817, 1, !dbg !303
  %call819 = call i64 @auto_declare_fn(i64 %ctx812, i64 %call797, i64 %add818), !dbg !303
  %amfn = alloca i64, align 8, !dbg !303
  store i64 %call819, ptr %amfn, align 8, !dbg !303
    #dbg_declare(ptr %amfn, !72, !DIExpression(), !304)
  %ctx820 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !130
  %e821 = load i64, ptr %e, align 8, !dbg !249, !tbaa !130
  %call822 = call i64 @codegen_method_call(i64 %ctx820, i64 %call819, i64 %call797, i64 %payload106, i64 %e821), !dbg !249
  ret i64 %call822, !dbg !249

or.rhs825:                                        ; preds = %merge490
  %gt827 = icmp sgt i64 %call823, 90, !dbg !250
  %gt.i64828 = zext i1 %gt827 to i64, !dbg !250
  br label %or.merge826, !dbg !250

or.merge826:                                      ; preds = %or.rhs825, %merge490
  %or829 = phi i64 [ 1, %merge490 ], [ %gt.i64828, %or.rhs825 ], !dbg !250
  %cond830 = trunc i64 %or829 to i1, !dbg !250
  br i1 %cond830, label %then831, label %else832, !dbg !250

then831:                                          ; preds = %or.merge826
  %ctx834 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !130
  %call835 = call i64 @lookup_sym_map_val_type(i64 %ctx834, i64 %call107), !dbg !305
  %gm_vt = alloca i64, align 8, !dbg !305
  store i64 %call835, ptr %gm_vt, align 8, !dbg !305
    #dbg_declare(ptr %gm_vt, !74, !DIExpression(), !306)
  %streq836 = call i64 @str_eq(i64 %call835, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !305
  %strne.cmp837 = icmp eq i64 %streq836, 0, !dbg !305
  %strne838 = zext i1 %strne.cmp837 to i64, !dbg !305
  %cond839 = trunc i64 %strne838 to i1, !dbg !305
  br i1 %cond839, label %then840, label %else841, !dbg !305

else832:                                          ; preds = %or.merge826
  br label %merge833, !dbg !307

merge833:                                         ; preds = %else832, %merge1009
  %ifval1022 = phi i64 [ 0, %merge1009 ], [ 0, %else832 ], !dbg !307
  %e1023 = load i64, ptr %e, align 8, !dbg !308, !tbaa !130
  %s.ptr1024 = inttoptr i64 %e1023 to ptr, !dbg !308
  %field1025 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1024, i32 0, i32 2, !dbg !308
  %args1026 = load i64, ptr %field1025, align 8, !dbg !308
  %call1027 = call i64 @List.len(i64 %args1026), !dbg !308
  %q_args1028 = alloca i64, align 8, !dbg !308
  store i64 %call1027, ptr %q_args1028, align 8, !dbg !308
    #dbg_declare(ptr %q_args1028, !88, !DIExpression(), !309)
  %gt1029 = icmp sgt i64 %call1027, 0, !dbg !308
  %gt.i641030 = zext i1 %gt1029 to i64, !dbg !308
  %cond1031 = trunc i64 %gt.i641030 to i1, !dbg !308
  br i1 %cond1031, label %then1032, label %else1033, !dbg !308

then840:                                          ; preds = %then831
  %call843 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !305
  %and.l844 = trunc i64 %call843 to i1, !dbg !305
  br i1 %and.l844, label %and.rhs845, label %and.merge846, !dbg !305

else841:                                          ; preds = %then831
  br label %merge842, !dbg !310

merge842:                                         ; preds = %else841, %merge989
  %ifval995 = phi i64 [ 0, %merge989 ], [ 0, %else841 ], !dbg !310
  %ctx996 = load i64, ptr %ctx, align 8, !dbg !311, !tbaa !130
  %e997 = load i64, ptr %e, align 8, !dbg !311, !tbaa !130
  %s.ptr998 = inttoptr i64 %e997 to ptr, !dbg !311
  %field999 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr998, i32 0, i32 2, !dbg !311
  %args1000 = load i64, ptr %field999, align 8, !dbg !311
  %call1001 = call i64 @List.len(i64 %args1000), !dbg !311
  %call1002 = call i64 @guess_receiver_type(i64 %ctx996, i64 %call98, i64 %call1001), !dbg !311
  %guessed = alloca i64, align 8, !dbg !311
  store i64 %call1002, ptr %guessed, align 8, !dbg !311
    #dbg_declare(ptr %guessed, !85, !DIExpression(), !312)
  %call1003 = call i64 @__expr_str_eq(i64 %call1002, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !311
  %not.cmp1004 = icmp eq i64 %call1003, 0, !dbg !311
  %not1005 = zext i1 %not.cmp1004 to i64, !dbg !311
  %cond1006 = trunc i64 %not1005 to i1, !dbg !311
  br i1 %cond1006, label %then1007, label %else1008, !dbg !311

and.rhs845:                                       ; preds = %then840
  %e847 = load i64, ptr %e, align 8, !dbg !305, !tbaa !130
  %s.ptr848 = inttoptr i64 %e847 to ptr, !dbg !305
  %field849 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr848, i32 0, i32 2, !dbg !305
  %args850 = load i64, ptr %field849, align 8, !dbg !305
  %call851 = call i64 @List.len(i64 %args850), !dbg !305
  %eq852 = icmp eq i64 %call851, 2, !dbg !305
  %eq.i64853 = zext i1 %eq852 to i64, !dbg !305
  %and.r854 = trunc i64 %eq.i64853 to i1, !dbg !305
  br label %and.merge846, !dbg !305

and.merge846:                                     ; preds = %and.rhs845, %then840
  %and855 = phi i64 [ 0, %then840 ], [ %eq.i64853, %and.rhs845 ], !dbg !305
  %cond856 = trunc i64 %and855 to i1, !dbg !305
  br i1 %cond856, label %then857, label %else858, !dbg !305

then857:                                          ; preds = %and.merge846
  %ctx860 = load i64, ptr %ctx, align 8, !dbg !313, !tbaa !130
  %call861 = call i64 @codegen_ident(i64 %ctx860, i64 %payload106), !dbg !313
  %gm_recv = alloca i64, align 8, !dbg !313
  store i64 %call861, ptr %gm_recv, align 8, !dbg !313
    #dbg_declare(ptr %gm_recv, !75, !DIExpression(), !314)
  %ctx862 = load i64, ptr %ctx, align 8, !dbg !315, !tbaa !130
  %e863 = load i64, ptr %e, align 8, !dbg !315, !tbaa !130
  %s.ptr864 = inttoptr i64 %e863 to ptr, !dbg !315
  %field865 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr864, i32 0, i32 2, !dbg !315
  %args866 = load i64, ptr %field865, align 8, !dbg !315
  %idx867 = call i64 @List.__index(i64 %args866, i64 0), !dbg !315
  %call868 = call i64 @codegen_expr(i64 %ctx862, i64 %idx867), !dbg !315
  %gm_key = alloca i64, align 8, !dbg !315
  store i64 %call868, ptr %gm_key, align 8, !dbg !315
    #dbg_declare(ptr %gm_key, !76, !DIExpression(), !316)
  %ctx869 = load i64, ptr %ctx, align 8, !dbg !317, !tbaa !130
  %e870 = load i64, ptr %e, align 8, !dbg !317, !tbaa !130
  %s.ptr871 = inttoptr i64 %e870 to ptr, !dbg !317
  %field872 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr871, i32 0, i32 2, !dbg !317
  %args873 = load i64, ptr %field872, align 8, !dbg !317
  %idx874 = call i64 @List.__index(i64 %args873, i64 1), !dbg !317
  %call875 = call i64 @codegen_expr(i64 %ctx869, i64 %idx874), !dbg !317
  %gm_val = alloca i64, align 8, !dbg !317
  store i64 %call875, ptr %gm_val, align 8, !dbg !317
    #dbg_declare(ptr %gm_val, !77, !DIExpression(), !318)
  %ctx876 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !130
  %call877 = call i64 @codegen_typed_map_set(i64 %ctx876, i64 %call861, i64 %call868, i64 %call875, i64 %call835), !dbg !319
  ret i64 %call877, !dbg !319

else858:                                          ; preds = %and.merge846
  br label %merge859, !dbg !319

merge859:                                         ; preds = %else858
  %call878 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !319
  %and.l879 = trunc i64 %call878 to i1, !dbg !319
  br i1 %and.l879, label %and.rhs880, label %and.merge881, !dbg !319

and.rhs880:                                       ; preds = %merge859
  %e882 = load i64, ptr %e, align 8, !dbg !319, !tbaa !130
  %s.ptr883 = inttoptr i64 %e882 to ptr, !dbg !319
  %field884 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr883, i32 0, i32 2, !dbg !319
  %args885 = load i64, ptr %field884, align 8, !dbg !319
  %call886 = call i64 @List.len(i64 %args885), !dbg !319
  %eq887 = icmp eq i64 %call886, 1, !dbg !319
  %eq.i64888 = zext i1 %eq887 to i64, !dbg !319
  %and.r889 = trunc i64 %eq.i64888 to i1, !dbg !319
  br label %and.merge881, !dbg !319

and.merge881:                                     ; preds = %and.rhs880, %merge859
  %and890 = phi i64 [ 0, %merge859 ], [ %eq.i64888, %and.rhs880 ], !dbg !319
  %cond891 = trunc i64 %and890 to i1, !dbg !319
  br i1 %cond891, label %then892, label %else893, !dbg !319

then892:                                          ; preds = %and.merge881
  %ctx895 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !130
  %call896 = call i64 @codegen_ident(i64 %ctx895, i64 %payload106), !dbg !320
  %gm_recv897 = alloca i64, align 8, !dbg !320
  store i64 %call896, ptr %gm_recv897, align 8, !dbg !320
    #dbg_declare(ptr %gm_recv897, !78, !DIExpression(), !321)
  %ctx898 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !130
  %e899 = load i64, ptr %e, align 8, !dbg !322, !tbaa !130
  %s.ptr900 = inttoptr i64 %e899 to ptr, !dbg !322
  %field901 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr900, i32 0, i32 2, !dbg !322
  %args902 = load i64, ptr %field901, align 8, !dbg !322
  %idx903 = call i64 @List.__index(i64 %args902, i64 0), !dbg !322
  %call904 = call i64 @codegen_expr(i64 %ctx898, i64 %idx903), !dbg !322
  %gm_key905 = alloca i64, align 8, !dbg !322
  store i64 %call904, ptr %gm_key905, align 8, !dbg !322
    #dbg_declare(ptr %gm_key905, !79, !DIExpression(), !323)
  %ctx906 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !130
  %call907 = call i64 @codegen_typed_map_get(i64 %ctx906, i64 %call896, i64 %call904, i64 %call835), !dbg !324
  ret i64 %call907, !dbg !324

else893:                                          ; preds = %and.merge881
  br label %merge894, !dbg !324

merge894:                                         ; preds = %else893
  %call908 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !324
  %and.l909 = trunc i64 %call908 to i1, !dbg !324
  br i1 %and.l909, label %and.rhs910, label %and.merge911, !dbg !324

and.rhs910:                                       ; preds = %merge894
  %e912 = load i64, ptr %e, align 8, !dbg !324, !tbaa !130
  %s.ptr913 = inttoptr i64 %e912 to ptr, !dbg !324
  %field914 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr913, i32 0, i32 2, !dbg !324
  %args915 = load i64, ptr %field914, align 8, !dbg !324
  %call916 = call i64 @List.len(i64 %args915), !dbg !324
  %eq917 = icmp eq i64 %call916, 1, !dbg !324
  %eq.i64918 = zext i1 %eq917 to i64, !dbg !324
  %and.r919 = trunc i64 %eq.i64918 to i1, !dbg !324
  br label %and.merge911, !dbg !324

and.merge911:                                     ; preds = %and.rhs910, %merge894
  %and920 = phi i64 [ 0, %merge894 ], [ %eq.i64918, %and.rhs910 ], !dbg !324
  %cond921 = trunc i64 %and920 to i1, !dbg !324
  br i1 %cond921, label %then922, label %else923, !dbg !324

then922:                                          ; preds = %and.merge911
  %ctx925 = load i64, ptr %ctx, align 8, !dbg !325, !tbaa !130
  %call926 = call i64 @codegen_ident(i64 %ctx925, i64 %payload106), !dbg !325
  %gm_recv927 = alloca i64, align 8, !dbg !325
  store i64 %call926, ptr %gm_recv927, align 8, !dbg !325
    #dbg_declare(ptr %gm_recv927, !80, !DIExpression(), !326)
  %ctx928 = load i64, ptr %ctx, align 8, !dbg !327, !tbaa !130
  %e929 = load i64, ptr %e, align 8, !dbg !327, !tbaa !130
  %s.ptr930 = inttoptr i64 %e929 to ptr, !dbg !327
  %field931 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr930, i32 0, i32 2, !dbg !327
  %args932 = load i64, ptr %field931, align 8, !dbg !327
  %idx933 = call i64 @List.__index(i64 %args932, i64 0), !dbg !327
  %call934 = call i64 @codegen_expr(i64 %ctx928, i64 %idx933), !dbg !327
  %gm_key935 = alloca i64, align 8, !dbg !327
  store i64 %call934, ptr %gm_key935, align 8, !dbg !327
    #dbg_declare(ptr %gm_key935, !81, !DIExpression(), !328)
  %ctx936 = load i64, ptr %ctx, align 8, !dbg !329, !tbaa !130
  %call937 = call i64 @codegen_typed_map_has(i64 %ctx936, i64 %call926, i64 %call934), !dbg !329
  ret i64 %call937, !dbg !329

else923:                                          ; preds = %and.merge911
  br label %merge924, !dbg !329

merge924:                                         ; preds = %else923
  %call938 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !329
  %or.l939 = trunc i64 %call938 to i1, !dbg !329
  br i1 %or.l939, label %or.merge941, label %or.rhs940, !dbg !329

or.rhs940:                                        ; preds = %merge924
  %call942 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !329
  br label %or.merge941, !dbg !329

or.merge941:                                      ; preds = %or.rhs940, %merge924
  %or943 = phi i64 [ 1, %merge924 ], [ %call942, %or.rhs940 ], !dbg !329
  %and.l944 = trunc i64 %or943 to i1, !dbg !329
  br i1 %and.l944, label %and.rhs945, label %and.merge946, !dbg !329

and.rhs945:                                       ; preds = %or.merge941
  %e947 = load i64, ptr %e, align 8, !dbg !329, !tbaa !130
  %s.ptr948 = inttoptr i64 %e947 to ptr, !dbg !329
  %field949 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr948, i32 0, i32 2, !dbg !329
  %args950 = load i64, ptr %field949, align 8, !dbg !329
  %call951 = call i64 @List.len(i64 %args950), !dbg !329
  %eq952 = icmp eq i64 %call951, 1, !dbg !329
  %eq.i64953 = zext i1 %eq952 to i64, !dbg !329
  %and.r954 = trunc i64 %eq.i64953 to i1, !dbg !329
  br label %and.merge946, !dbg !329

and.merge946:                                     ; preds = %and.rhs945, %or.merge941
  %and955 = phi i64 [ 0, %or.merge941 ], [ %eq.i64953, %and.rhs945 ], !dbg !329
  %cond956 = trunc i64 %and955 to i1, !dbg !329
  br i1 %cond956, label %then957, label %else958, !dbg !329

then957:                                          ; preds = %and.merge946
  %ctx960 = load i64, ptr %ctx, align 8, !dbg !330, !tbaa !130
  %call961 = call i64 @codegen_ident(i64 %ctx960, i64 %payload106), !dbg !330
  %gm_recv962 = alloca i64, align 8, !dbg !330
  store i64 %call961, ptr %gm_recv962, align 8, !dbg !330
    #dbg_declare(ptr %gm_recv962, !82, !DIExpression(), !331)
  %ctx963 = load i64, ptr %ctx, align 8, !dbg !332, !tbaa !130
  %e964 = load i64, ptr %e, align 8, !dbg !332, !tbaa !130
  %s.ptr965 = inttoptr i64 %e964 to ptr, !dbg !332
  %field966 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr965, i32 0, i32 2, !dbg !332
  %args967 = load i64, ptr %field966, align 8, !dbg !332
  %idx968 = call i64 @List.__index(i64 %args967, i64 0), !dbg !332
  %call969 = call i64 @codegen_expr(i64 %ctx963, i64 %idx968), !dbg !332
  %gm_key970 = alloca i64, align 8, !dbg !332
  store i64 %call969, ptr %gm_key970, align 8, !dbg !332
    #dbg_declare(ptr %gm_key970, !83, !DIExpression(), !333)
  %ctx971 = load i64, ptr %ctx, align 8, !dbg !334, !tbaa !130
  %call972 = call i64 @codegen_typed_map_delete(i64 %ctx971, i64 %call961, i64 %call969), !dbg !334
  ret i64 %call972, !dbg !334

else958:                                          ; preds = %and.merge946
  br label %merge959, !dbg !334

merge959:                                         ; preds = %else958
  %call973 = call i64 @__expr_str_eq(i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !334
  %and.l974 = trunc i64 %call973 to i1, !dbg !334
  br i1 %and.l974, label %and.rhs975, label %and.merge976, !dbg !334

and.rhs975:                                       ; preds = %merge959
  %e977 = load i64, ptr %e, align 8, !dbg !334, !tbaa !130
  %s.ptr978 = inttoptr i64 %e977 to ptr, !dbg !334
  %field979 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr978, i32 0, i32 2, !dbg !334
  %args980 = load i64, ptr %field979, align 8, !dbg !334
  %call981 = call i64 @List.len(i64 %args980), !dbg !334
  %eq982 = icmp eq i64 %call981, 0, !dbg !334
  %eq.i64983 = zext i1 %eq982 to i64, !dbg !334
  %and.r984 = trunc i64 %eq.i64983 to i1, !dbg !334
  br label %and.merge976, !dbg !334

and.merge976:                                     ; preds = %and.rhs975, %merge959
  %and985 = phi i64 [ 0, %merge959 ], [ %eq.i64983, %and.rhs975 ], !dbg !334
  %cond986 = trunc i64 %and985 to i1, !dbg !334
  br i1 %cond986, label %then987, label %else988, !dbg !334

then987:                                          ; preds = %and.merge976
  %ctx990 = load i64, ptr %ctx, align 8, !dbg !335, !tbaa !130
  %call991 = call i64 @codegen_ident(i64 %ctx990, i64 %payload106), !dbg !335
  %gm_recv992 = alloca i64, align 8, !dbg !335
  store i64 %call991, ptr %gm_recv992, align 8, !dbg !335
    #dbg_declare(ptr %gm_recv992, !84, !DIExpression(), !336)
  %ctx993 = load i64, ptr %ctx, align 8, !dbg !310, !tbaa !130
  %call994 = call i64 @codegen_typed_map_len(i64 %ctx993, i64 %call991), !dbg !310
  ret i64 %call994, !dbg !310

else988:                                          ; preds = %and.merge976
  br label %merge989, !dbg !310

merge989:                                         ; preds = %else988
  br label %merge842, !dbg !310

then1007:                                         ; preds = %merge842
  %call1010 = call i64 @vela_str_concat3(i64 %call1002, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %call98), !dbg !337
  %g_method = alloca i64, align 8, !dbg !337
  store i64 %call1010, ptr %g_method, align 8, !dbg !337
    #dbg_declare(ptr %g_method, !86, !DIExpression(), !338)
  %ctx1011 = load i64, ptr %ctx, align 8, !dbg !339, !tbaa !130
  %e1012 = load i64, ptr %e, align 8, !dbg !339, !tbaa !130
  %s.ptr1013 = inttoptr i64 %e1012 to ptr, !dbg !339
  %field1014 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1013, i32 0, i32 2, !dbg !339
  %args1015 = load i64, ptr %field1014, align 8, !dbg !339
  %call1016 = call i64 @List.len(i64 %args1015), !dbg !339
  %add1017 = add i64 %call1016, 1, !dbg !339
  %call1018 = call i64 @resolve_guessed_method(i64 %ctx1011, i64 %call1002, i64 %call98, i64 %add1017), !dbg !339
  %gmfn = alloca i64, align 8, !dbg !339
  store i64 %call1018, ptr %gmfn, align 8, !dbg !339
    #dbg_declare(ptr %gmfn, !87, !DIExpression(), !340)
  %ctx1019 = load i64, ptr %ctx, align 8, !dbg !307, !tbaa !130
  %e1020 = load i64, ptr %e, align 8, !dbg !307, !tbaa !130
  %call1021 = call i64 @codegen_method_call(i64 %ctx1019, i64 %call1018, i64 %call1010, i64 %payload106, i64 %e1020), !dbg !307
  ret i64 %call1021, !dbg !307

else1008:                                         ; preds = %merge842
  br label %merge1009, !dbg !307

merge1009:                                        ; preds = %else1008
  br label %merge833, !dbg !307

then1032:                                         ; preds = %merge833
  %call1035 = call i64 @byte_at(i64 %call98, i64 0), !dbg !341
  %first_ch1036 = alloca i64, align 8, !dbg !341
  store i64 %call1035, ptr %first_ch1036, align 8, !dbg !341
    #dbg_declare(ptr %first_ch1036, !89, !DIExpression(), !342)
  %ge1037 = icmp sge i64 %call1035, 65, !dbg !341
  %ge.i641038 = zext i1 %ge1037 to i64, !dbg !341
  %and.l1039 = trunc i64 %ge.i641038 to i1, !dbg !341
  br i1 %and.l1039, label %and.rhs1040, label %and.merge1041, !dbg !341

else1033:                                         ; preds = %merge833
  br label %merge1034, !dbg !343

merge1034:                                        ; preds = %else1033, %merge1049
  %ifval1169 = phi i64 [ 0, %merge1049 ], [ 0, %else1033 ], !dbg !343
  %ctx1170 = load i64, ptr %ctx, align 8, !dbg !344, !tbaa !130
  %e1171 = load i64, ptr %e, align 8, !dbg !344, !tbaa !130
  %s.ptr1172 = inttoptr i64 %e1171 to ptr, !dbg !344
  %field1173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1172, i32 0, i32 2, !dbg !344
  %args1174 = load i64, ptr %field1173, align 8, !dbg !344
  %call1175 = call i64 @List.len(i64 %args1174), !dbg !344
  %call1176 = call i64 @auto_declare_fn(i64 %ctx1170, i64 %call240, i64 %call1175), !dbg !344
  %aqfn = alloca i64, align 8, !dbg !344
  store i64 %call1176, ptr %aqfn, align 8, !dbg !344
    #dbg_declare(ptr %aqfn, !103, !DIExpression(), !345)
  %ctx1177 = load i64, ptr %ctx, align 8, !dbg !157, !tbaa !130
  %e1178 = load i64, ptr %e, align 8, !dbg !157, !tbaa !130
  %call1179 = call i64 @codegen_call_with_fn(i64 %ctx1177, i64 %call1176, i64 %call240, i64 %e1178), !dbg !157
  ret i64 %call1179, !dbg !157

and.rhs1040:                                      ; preds = %then1032
  %le1042 = icmp sle i64 %call1035, 90, !dbg !341
  %le.i641043 = zext i1 %le1042 to i64, !dbg !341
  %and.r1044 = trunc i64 %le.i641043 to i1, !dbg !341
  br label %and.merge1041, !dbg !341

and.merge1041:                                    ; preds = %and.rhs1040, %then1032
  %and1045 = phi i64 [ 0, %then1032 ], [ %le.i641043, %and.rhs1040 ], !dbg !341
  %cond1046 = trunc i64 %and1045 to i1, !dbg !341
  br i1 %cond1046, label %then1047, label %else1048, !dbg !341

then1047:                                         ; preds = %and.merge1041
  %call1050 = call i64 @abi_is_typed(), !dbg !341
  %ne1051 = icmp ne i64 %call1050, 0, !dbg !341
  %ne.i641052 = zext i1 %ne1051 to i64, !dbg !341
  %and.l1053 = trunc i64 %ne.i641052 to i1, !dbg !341
  br i1 %and.l1053, label %and.rhs1054, label %and.merge1055, !dbg !341

else1048:                                         ; preds = %and.merge1041
  br label %merge1049, !dbg !343

merge1049:                                        ; preds = %else1048
  br label %merge1034, !dbg !343

and.rhs1054:                                      ; preds = %then1047
  %ctx1056 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !130
  %call1057 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx1056, i64 %call107), !dbg !341
  %ne1058 = icmp ne i64 %call1057, 0, !dbg !341
  %ne.i641059 = zext i1 %ne1058 to i64, !dbg !341
  %and.r1060 = trunc i64 %ne.i641059 to i1, !dbg !341
  br label %and.merge1055, !dbg !341

and.merge1055:                                    ; preds = %and.rhs1054, %then1047
  %and1061 = phi i64 [ 0, %then1047 ], [ %ne.i641059, %and.rhs1054 ], !dbg !341
  %cond1062 = trunc i64 %and1061 to i1, !dbg !341
  br i1 %cond1062, label %then1063, label %else1064, !dbg !341

then1063:                                         ; preds = %and.merge1055
  %ctx1066 = load i64, ptr %ctx, align 8, !dbg !346, !tbaa !130
  %call1067 = call i64 @get_or_declare_fn(i64 %ctx1066, i64 %call240, i64 %call1027), !dbg !346
  %ctor_fn1068 = alloca i64, align 8, !dbg !346
  store i64 %call1067, ptr %ctor_fn1068, align 8, !dbg !346
    #dbg_declare(ptr %ctor_fn1068, !90, !DIExpression(), !347)
  %ctx1069 = load i64, ptr %ctx, align 8, !dbg !348, !tbaa !130
  %e1070 = load i64, ptr %e, align 8, !dbg !348, !tbaa !130
  %s.ptr1071 = inttoptr i64 %e1070 to ptr, !dbg !348
  %field1072 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1071, i32 0, i32 2, !dbg !348
  %args1073 = load i64, ptr %field1072, align 8, !dbg !348
  %idx1074 = call i64 @List.__index(i64 %args1073, i64 0), !dbg !348
  %call1075 = call i64 @codegen_expr(i64 %ctx1069, i64 %idx1074), !dbg !348
  %payload1076 = alloca i64, align 8, !dbg !348
  store i64 %call1075, ptr %payload1076, align 8, !dbg !348
    #dbg_declare(ptr %payload1076, !91, !DIExpression(), !349)
  %ctor_args1077 = alloca i64, align 8, !dbg !350
  %call1078 = call i64 @List.new(), !dbg !350
  store i64 %call1078, ptr %ctor_args1077, align 8, !dbg !350, !tbaa !130
    #dbg_declare(ptr %ctor_args1077, !92, !DIExpression(), !351)
  %ctor_args1079 = load i64, ptr %ctor_args1077, align 8, !dbg !350, !tbaa !130
  %call1080 = call i64 @List.push(i64 %ctor_args1079, i64 %call1075), !dbg !350
  %param_types1081 = alloca i64, align 8, !dbg !352
  %call1082 = call i64 @List.new(), !dbg !352
  store i64 %call1082, ptr %param_types1081, align 8, !dbg !352, !tbaa !130
    #dbg_declare(ptr %param_types1081, !93, !DIExpression(), !353)
  %param_types1083 = load i64, ptr %param_types1081, align 8, !dbg !352, !tbaa !130
  %ctx1084 = load i64, ptr %ctx, align 8, !dbg !352, !tbaa !130
  %call1085 = call i64 @codegen_target_ty_size(i64 %ctx1084), !dbg !352
  %call1086 = call i64 @List.push(i64 %param_types1083, i64 %call1085), !dbg !352
  %ctx1087 = load i64, ptr %ctx, align 8, !dbg !354, !tbaa !130
  %s.ptr1088 = inttoptr i64 %ctx1087 to ptr, !dbg !354
  %field1089 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1088, i32 0, i32 13, !dbg !354
  %ty_ptr1090 = load i64, ptr %field1089, align 8, !dbg !354
  %param_types1091 = load i64, ptr %param_types1081, align 8, !dbg !354, !tbaa !130
  %call1092 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr1090, i64 %param_types1091, i64 0), !dbg !354
  %ctor_ty1093 = alloca i64, align 8, !dbg !354
  store i64 %call1092, ptr %ctor_ty1093, align 8, !dbg !354
    #dbg_declare(ptr %ctor_ty1093, !94, !DIExpression(), !355)
  %ctx1094 = load i64, ptr %ctx, align 8, !dbg !356, !tbaa !130
  %s.ptr1095 = inttoptr i64 %ctx1094 to ptr, !dbg !356
  %field1096 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1095, i32 0, i32 2, !dbg !356
  %builder1097 = load i64, ptr %field1096, align 8, !dbg !356
  %ctor_args1098 = load i64, ptr %ctor_args1077, align 8, !dbg !356, !tbaa !130
  %call1099 = call i64 @vela_build_call(i64 %builder1097, i64 %call1092, i64 %call1067, i64 %ctor_args1098, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !356
  %ep1100 = alloca i64, align 8, !dbg !356
  store i64 %call1099, ptr %ep1100, align 8, !dbg !356
    #dbg_declare(ptr %ep1100, !95, !DIExpression(), !357)
  %ctx1101 = load i64, ptr %ctx, align 8, !dbg !358, !tbaa !130
  %s.ptr1102 = inttoptr i64 %ctx1101 to ptr, !dbg !358
  %field1103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1102, i32 0, i32 2, !dbg !358
  %builder1104 = load i64, ptr %field1103, align 8, !dbg !358
  %ctx1105 = load i64, ptr %ctx, align 8, !dbg !358, !tbaa !130
  %call1106 = call i64 @codegen_target_ty_size(i64 %ctx1105), !dbg !358
  %call1107 = call i64 @LLVMBuildPtrToInt(i64 %builder1104, i64 %call1099, i64 %call1106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !358
  ret i64 %call1107, !dbg !358

else1064:                                         ; preds = %and.merge1055
  br label %merge1065, !dbg !358

merge1065:                                        ; preds = %else1064
  %ctx1108 = load i64, ptr %ctx, align 8, !dbg !359, !tbaa !130
  %call1109 = call i64 @auto_declare_fn(i64 %ctx1108, i64 %call240, i64 0), !dbg !359
  %ctor_fn1110 = alloca i64, align 8, !dbg !359
  store i64 %call1109, ptr %ctor_fn1110, align 8, !dbg !359
    #dbg_declare(ptr %ctor_fn1110, !96, !DIExpression(), !360)
  %ctx1111 = load i64, ptr %ctx, align 8, !dbg !361, !tbaa !130
  %call1112 = call i64 @codegen_target_ty_size(i64 %ctx1111), !dbg !361
  %call1113 = call i64 @LLVMFunctionType(i64 %call1112, i64 0, i64 0, i64 0), !dbg !361
  %ctor_ty1114 = alloca i64, align 8, !dbg !361
  store i64 %call1113, ptr %ctor_ty1114, align 8, !dbg !361
    #dbg_declare(ptr %ctor_ty1114, !97, !DIExpression(), !362)
  %no_args1115 = alloca i64, align 8, !dbg !363
  %call1116 = call i64 @List.new(), !dbg !363
  store i64 %call1116, ptr %no_args1115, align 8, !dbg !363, !tbaa !130
    #dbg_declare(ptr %no_args1115, !98, !DIExpression(), !364)
  %ctx1117 = load i64, ptr %ctx, align 8, !dbg !365, !tbaa !130
  %s.ptr1118 = inttoptr i64 %ctx1117 to ptr, !dbg !365
  %field1119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1118, i32 0, i32 2, !dbg !365
  %builder1120 = load i64, ptr %field1119, align 8, !dbg !365
  %no_args1121 = load i64, ptr %no_args1115, align 8, !dbg !365, !tbaa !130
  %call1122 = call i64 @vela_build_call(i64 %builder1120, i64 %call1113, i64 %call1109, i64 %no_args1121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !365
  %tag_val1123 = alloca i64, align 8, !dbg !365
  store i64 %call1122, ptr %tag_val1123, align 8, !dbg !365
    #dbg_declare(ptr %tag_val1123, !99, !DIExpression(), !366)
  %payload1124 = alloca i64, align 8, !dbg !367
  %ctx1125 = load i64, ptr %ctx, align 8, !dbg !367, !tbaa !130
  %e1126 = load i64, ptr %e, align 8, !dbg !367, !tbaa !130
  %s.ptr1127 = inttoptr i64 %e1126 to ptr, !dbg !367
  %field1128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1127, i32 0, i32 2, !dbg !367
  %args1129 = load i64, ptr %field1128, align 8, !dbg !367
  %idx1130 = call i64 @List.__index(i64 %args1129, i64 0), !dbg !367
  %call1131 = call i64 @codegen_expr(i64 %ctx1125, i64 %idx1130), !dbg !367
  store i64 %call1131, ptr %payload1124, align 8, !dbg !367, !tbaa !130
    #dbg_declare(ptr %payload1124, !100, !DIExpression(), !368)
  %payload1132 = load i64, ptr %payload1124, align 8, !dbg !367, !tbaa !130
  %call1133 = call i64 @LLVMTypeOf(i64 %payload1132), !dbg !367
  %ctx1134 = load i64, ptr %ctx, align 8, !dbg !367, !tbaa !130
  %s.ptr1135 = inttoptr i64 %ctx1134 to ptr, !dbg !367
  %field1136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1135, i32 0, i32 13, !dbg !367
  %ty_ptr1137 = load i64, ptr %field1136, align 8, !dbg !367
  %eq1138 = icmp eq i64 %call1133, %ty_ptr1137, !dbg !367
  %eq.i641139 = zext i1 %eq1138 to i64, !dbg !367
  %cond1140 = trunc i64 %eq.i641139 to i1, !dbg !367
  br i1 %cond1140, label %then1141, label %else1142, !dbg !367

then1141:                                         ; preds = %merge1065
  %ctx1144 = load i64, ptr %ctx, align 8, !dbg !369, !tbaa !130
  %s.ptr1145 = inttoptr i64 %ctx1144 to ptr, !dbg !369
  %field1146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1145, i32 0, i32 2, !dbg !369
  %builder1147 = load i64, ptr %field1146, align 8, !dbg !369
  %payload1148 = load i64, ptr %payload1124, align 8, !dbg !369, !tbaa !130
  %ctx1149 = load i64, ptr %ctx, align 8, !dbg !369, !tbaa !130
  %call1150 = call i64 @codegen_target_ty_size(i64 %ctx1149), !dbg !369
  %call1151 = call i64 @LLVMBuildPtrToInt(i64 %builder1147, i64 %payload1148, i64 %call1150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !369
  store i64 %call1151, ptr %payload1124, align 8, !dbg !369, !tbaa !130
  br label %merge1143, !dbg !369

else1142:                                         ; preds = %merge1065
  br label %merge1143, !dbg !369

merge1143:                                        ; preds = %else1142, %then1141
  %ifval1152 = phi i64 [ %call1151, %then1141 ], [ 0, %else1142 ], !dbg !369
  %ctx1153 = load i64, ptr %ctx, align 8, !dbg !370, !tbaa !130
  %call1154 = call i64 @codegen_target_ty_size(i64 %ctx1153), !dbg !370
  %call1155 = call i64 @LLVMConstInt(i64 %call1154, i64 8, i64 0), !dbg !370
  %eight1156 = alloca i64, align 8, !dbg !370
  store i64 %call1155, ptr %eight1156, align 8, !dbg !370
    #dbg_declare(ptr %eight1156, !101, !DIExpression(), !371)
  %ctx1157 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !130
  %s.ptr1158 = inttoptr i64 %ctx1157 to ptr, !dbg !372
  %field1159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1158, i32 0, i32 2, !dbg !372
  %builder1160 = load i64, ptr %field1159, align 8, !dbg !372
  %payload1161 = load i64, ptr %payload1124, align 8, !dbg !372, !tbaa !130
  %call1162 = call i64 @LLVMBuildShl(i64 %builder1160, i64 %payload1161, i64 %call1155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !372
  %shifted1163 = alloca i64, align 8, !dbg !372
  store i64 %call1162, ptr %shifted1163, align 8, !dbg !372
    #dbg_declare(ptr %shifted1163, !102, !DIExpression(), !373)
  %ctx1164 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !130
  %s.ptr1165 = inttoptr i64 %ctx1164 to ptr, !dbg !343
  %field1166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1165, i32 0, i32 2, !dbg !343
  %builder1167 = load i64, ptr %field1166, align 8, !dbg !343
  %call1168 = call i64 @LLVMBuildOr(i64 %builder1167, i64 %call1162, i64 %call1122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !343
  ret i64 %call1168, !dbg !343

match.arm1180:                                    ; preds = %match.next105
  %call1181 = call i64 @FieldExpr.__field_get_x(i64 %payload97), !dbg !374
  %chain_recv = alloca i64, align 8, !dbg !374
  store i64 %call1181, ptr %chain_recv, align 8, !dbg !374
    #dbg_declare(ptr %chain_recv, !104, !DIExpression(), !375)
  %ctx1182 = load i64, ptr %ctx, align 8, !dbg !374, !tbaa !130
  %call1183 = call i64 @expr_is_string(i64 %ctx1182, i64 %call1181), !dbg !374
  %cond1184 = trunc i64 %call1183 to i1, !dbg !374
  br i1 %cond1184, label %then1185, label %else1186, !dbg !374

then1185:                                         ; preds = %match.arm1180
  %ctx1188 = load i64, ptr %ctx, align 8, !dbg !376, !tbaa !130
  %e1189 = load i64, ptr %e, align 8, !dbg !376, !tbaa !130
  %s.ptr1190 = inttoptr i64 %e1189 to ptr, !dbg !376
  %field1191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1190, i32 0, i32 2, !dbg !376
  %args1192 = load i64, ptr %field1191, align 8, !dbg !376
  %call1193 = call i64 @List.len(i64 %args1192), !dbg !376
  %add1194 = add i64 %call1193, 1, !dbg !376
  %call1195 = call i64 @get_or_declare_fn(i64 %ctx1188, i64 %call98, i64 %add1194), !dbg !376
  %str_fn = alloca i64, align 8, !dbg !376
  store i64 %call1195, ptr %str_fn, align 8, !dbg !376
    #dbg_declare(ptr %str_fn, !105, !DIExpression(), !377)
  %ctx1196 = load i64, ptr %ctx, align 8, !dbg !378, !tbaa !130
  %e1197 = load i64, ptr %e, align 8, !dbg !378, !tbaa !130
  %call1198 = call i64 @codegen_method_call_expr(i64 %ctx1196, i64 %call1195, i64 %call98, i64 %call1181, i64 %e1197), !dbg !378
  ret i64 %call1198, !dbg !378

else1186:                                         ; preds = %match.arm1180
  br label %merge1187, !dbg !378

merge1187:                                        ; preds = %else1186
  %ctx1199 = load i64, ptr %ctx, align 8, !dbg !379, !tbaa !130
  %call1200 = call i64 @infer_field_expr_type(i64 %ctx1199, i64 %call1181), !dbg !379
  %chain_type = alloca i64, align 8, !dbg !379
  store i64 %call1200, ptr %chain_type, align 8, !dbg !379
    #dbg_declare(ptr %chain_type, !106, !DIExpression(), !380)
  %call1201 = call i64 @__expr_str_eq(i64 %call1200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !379
  %not.cmp1202 = icmp eq i64 %call1201, 0, !dbg !379
  %not1203 = zext i1 %not.cmp1202 to i64, !dbg !379
  %cond1204 = trunc i64 %not1203 to i1, !dbg !379
  br i1 %cond1204, label %then1205, label %else1206, !dbg !379

then1205:                                         ; preds = %merge1187
  %call1208 = call i64 @__expr_str_eq(i64 %call1200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !379
  %cond1209 = trunc i64 %call1208 to i1, !dbg !379
  br i1 %cond1209, label %then1210, label %else1211, !dbg !379

else1206:                                         ; preds = %merge1187
  br label %merge1207, !dbg !381

merge1207:                                        ; preds = %else1206
  %ctx1236 = load i64, ptr %ctx, align 8, !dbg !382, !tbaa !130
  %e1237 = load i64, ptr %e, align 8, !dbg !382, !tbaa !130
  %s.ptr1238 = inttoptr i64 %e1237 to ptr, !dbg !382
  %field1239 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1238, i32 0, i32 2, !dbg !382
  %args1240 = load i64, ptr %field1239, align 8, !dbg !382
  %call1241 = call i64 @List.len(i64 %args1240), !dbg !382
  %call1242 = call i64 @guess_receiver_type(i64 %ctx1236, i64 %call98, i64 %call1241), !dbg !382
  %chain_guess = alloca i64, align 8, !dbg !382
  store i64 %call1242, ptr %chain_guess, align 8, !dbg !382
    #dbg_declare(ptr %chain_guess, !110, !DIExpression(), !383)
  %call1243 = call i64 @__expr_str_eq(i64 %call1242, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !382
  %not.cmp1244 = icmp eq i64 %call1243, 0, !dbg !382
  %not1245 = zext i1 %not.cmp1244 to i64, !dbg !382
  %cond1246 = trunc i64 %not1245 to i1, !dbg !382
  br i1 %cond1246, label %then1247, label %else1248, !dbg !382

then1210:                                         ; preds = %then1205
  %ctx1213 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !130
  %e1214 = load i64, ptr %e, align 8, !dbg !384, !tbaa !130
  %s.ptr1215 = inttoptr i64 %e1214 to ptr, !dbg !384
  %field1216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1215, i32 0, i32 2, !dbg !384
  %args1217 = load i64, ptr %field1216, align 8, !dbg !384
  %call1218 = call i64 @List.len(i64 %args1217), !dbg !384
  %add1219 = add i64 %call1218, 1, !dbg !384
  %call1220 = call i64 @get_or_declare_fn(i64 %ctx1213, i64 %call98, i64 %add1219), !dbg !384
  %cstr_fn = alloca i64, align 8, !dbg !384
  store i64 %call1220, ptr %cstr_fn, align 8, !dbg !384
    #dbg_declare(ptr %cstr_fn, !107, !DIExpression(), !385)
  %ctx1221 = load i64, ptr %ctx, align 8, !dbg !386, !tbaa !130
  %e1222 = load i64, ptr %e, align 8, !dbg !386, !tbaa !130
  %call1223 = call i64 @codegen_method_call_expr(i64 %ctx1221, i64 %call1220, i64 %call98, i64 %call1181, i64 %e1222), !dbg !386
  ret i64 %call1223, !dbg !386

else1211:                                         ; preds = %then1205
  br label %merge1212, !dbg !386

merge1212:                                        ; preds = %else1211
  %call1224 = call i64 @vela_str_concat3(i64 %call1200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %call98), !dbg !387
  %ct_method = alloca i64, align 8, !dbg !387
  store i64 %call1224, ptr %ct_method, align 8, !dbg !387
    #dbg_declare(ptr %ct_method, !108, !DIExpression(), !388)
  %ctx1225 = load i64, ptr %ctx, align 8, !dbg !389, !tbaa !130
  %e1226 = load i64, ptr %e, align 8, !dbg !389, !tbaa !130
  %s.ptr1227 = inttoptr i64 %e1226 to ptr, !dbg !389
  %field1228 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1227, i32 0, i32 2, !dbg !389
  %args1229 = load i64, ptr %field1228, align 8, !dbg !389
  %call1230 = call i64 @List.len(i64 %args1229), !dbg !389
  %add1231 = add i64 %call1230, 1, !dbg !389
  %call1232 = call i64 @get_or_declare_fn(i64 %ctx1225, i64 %call1224, i64 %add1231), !dbg !389
  %ct_fn = alloca i64, align 8, !dbg !389
  store i64 %call1232, ptr %ct_fn, align 8, !dbg !389
    #dbg_declare(ptr %ct_fn, !109, !DIExpression(), !390)
  %ctx1233 = load i64, ptr %ctx, align 8, !dbg !381, !tbaa !130
  %e1234 = load i64, ptr %e, align 8, !dbg !381, !tbaa !130
  %call1235 = call i64 @codegen_method_call_expr(i64 %ctx1233, i64 %call1232, i64 %call1224, i64 %call1181, i64 %e1234), !dbg !381
  ret i64 %call1235, !dbg !381

then1247:                                         ; preds = %merge1207
  %call1250 = call i64 @vela_str_concat3(i64 %call1242, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 %call98), !dbg !391
  %chain_method = alloca i64, align 8, !dbg !391
  store i64 %call1250, ptr %chain_method, align 8, !dbg !391
    #dbg_declare(ptr %chain_method, !111, !DIExpression(), !392)
  %ctx1251 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !130
  %e1252 = load i64, ptr %e, align 8, !dbg !393, !tbaa !130
  %s.ptr1253 = inttoptr i64 %e1252 to ptr, !dbg !393
  %field1254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1253, i32 0, i32 2, !dbg !393
  %args1255 = load i64, ptr %field1254, align 8, !dbg !393
  %call1256 = call i64 @List.len(i64 %args1255), !dbg !393
  %add1257 = add i64 %call1256, 1, !dbg !393
  %call1258 = call i64 @resolve_guessed_method(i64 %ctx1251, i64 %call1242, i64 %call98, i64 %add1257), !dbg !393
  %chain_mfn = alloca i64, align 8, !dbg !393
  store i64 %call1258, ptr %chain_mfn, align 8, !dbg !393
    #dbg_declare(ptr %chain_mfn, !112, !DIExpression(), !394)
  %ctx1259 = load i64, ptr %ctx, align 8, !dbg !395, !tbaa !130
  %e1260 = load i64, ptr %e, align 8, !dbg !395, !tbaa !130
  %call1261 = call i64 @codegen_method_call_expr(i64 %ctx1259, i64 %call1258, i64 %call1250, i64 %call1181, i64 %e1260), !dbg !395
  ret i64 %call1261, !dbg !395

else1248:                                         ; preds = %merge1207
  br label %merge1249, !dbg !395

merge1249:                                        ; preds = %else1248
  %ctx1262 = load i64, ptr %ctx, align 8, !dbg !396, !tbaa !130
  %e1263 = load i64, ptr %e, align 8, !dbg !396, !tbaa !130
  %s.ptr1264 = inttoptr i64 %e1263 to ptr, !dbg !396
  %field1265 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1264, i32 0, i32 2, !dbg !396
  %args1266 = load i64, ptr %field1265, align 8, !dbg !396
  %call1267 = call i64 @List.len(i64 %args1266), !dbg !396
  %call1268 = call i64 @auto_declare_fn(i64 %ctx1262, i64 %call98, i64 %call1267), !dbg !396
  %chain_fn = alloca i64, align 8, !dbg !396
  store i64 %call1268, ptr %chain_fn, align 8, !dbg !396
    #dbg_declare(ptr %chain_fn, !113, !DIExpression(), !397)
  %ctx1269 = load i64, ptr %ctx, align 8, !dbg !148, !tbaa !130
  %e1270 = load i64, ptr %e, align 8, !dbg !148, !tbaa !130
  %call1271 = call i64 @codegen_call_with_fn(i64 %ctx1269, i64 %call1268, i64 %call98, i64 %e1270), !dbg !148
  ret i64 %call1271, !dbg !148

match.arm1273:                                    ; preds = %match.next96
  br label %match.end93, !dbg !148

then1285:                                         ; preds = %match.end93
  %e1288 = load i64, ptr %e, align 8, !dbg !149, !tbaa !130
  %s.ptr1289 = inttoptr i64 %e1288 to ptr, !dbg !149
  %field1290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1289, i32 0, i32 0, !dbg !149
  %func1291 = load i64, ptr %field1290, align 8, !dbg !149
  %match.res1292 = alloca i64, align 8, !dbg !149
  store i64 0, ptr %match.res1292, align 8, !dbg !149
  %tag1293 = and i64 %func1291, 255, !dbg !149
  %match.cmp1296 = icmp eq i64 %tag1293, 0, !dbg !149
  br i1 %match.cmp1296, label %match.arm1295, label %match.next1297, !dbg !149

else1286:                                         ; preds = %match.end93
  br label %merge1287, !dbg !398

merge1287:                                        ; preds = %else1286, %match.end1294
  %ifval1315 = phi i64 [ %match.val1314, %match.end1294 ], [ 0, %else1286 ], !dbg !398
  %e1316 = load i64, ptr %e, align 8, !dbg !399, !tbaa !130
  %s.ptr1317 = inttoptr i64 %e1316 to ptr, !dbg !399
  %field1318 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1317, i32 0, i32 2, !dbg !399
  %args1319 = load i64, ptr %field1318, align 8, !dbg !399
  %args1320 = alloca i64, align 8, !dbg !399
  store i64 %args1319, ptr %args1320, align 8, !dbg !399
    #dbg_declare(ptr %args1320, !116, !DIExpression(), !400)
  %call1321 = call i64 @List.len(i64 %args1319), !dbg !401
  %arg_count1322 = alloca i64, align 8, !dbg !401
  store i64 %call1321, ptr %arg_count1322, align 8, !dbg !401
    #dbg_declare(ptr %arg_count1322, !117, !DIExpression(), !402)
  %arg_vals = alloca i64, align 8, !dbg !403
  %call1323 = call i64 @List.new(), !dbg !403
  store i64 %call1323, ptr %arg_vals, align 8, !dbg !403, !tbaa !130
    #dbg_declare(ptr %arg_vals, !118, !DIExpression(), !404)
  %ai = alloca i64, align 8, !dbg !405
  store i64 0, ptr %ai, align 8, !dbg !405
  br label %for.cond, !dbg !405

match.end1294:                                    ; preds = %match.arm1295
  %match.val1314 = load i64, ptr %match.res1292, align 8, !dbg !398
  br label %merge1287, !dbg !398

match.arm1295:                                    ; preds = %then1285
  %payload1298 = ashr i64 %func1291, 8, !dbg !149
  %call1299 = call i64 @IdentExpr.__field_get_name(i64 %payload1298), !dbg !406
  %fn_name1300 = alloca i64, align 8, !dbg !406
  store i64 %call1299, ptr %fn_name1300, align 8, !dbg !406
    #dbg_declare(ptr %fn_name1300, !115, !DIExpression(), !407)
  %ctx1301 = load i64, ptr %ctx, align 8, !dbg !408, !tbaa !130
  %e1302 = load i64, ptr %e, align 8, !dbg !408, !tbaa !130
  %s.ptr1303 = inttoptr i64 %e1302 to ptr, !dbg !408
  %field1304 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1303, i32 0, i32 2, !dbg !408
  %args1305 = load i64, ptr %field1304, align 8, !dbg !408
  %call1306 = call i64 @List.len(i64 %args1305), !dbg !408
  %call1307 = call i64 @auto_declare_fn(i64 %ctx1301, i64 %call1299, i64 %call1306), !dbg !408
  store i64 %call1307, ptr %callee, align 8, !dbg !408, !tbaa !130
  store i64 %call1307, ptr %match.res1292, align 8, !dbg !408
  br label %match.end1294, !dbg !408

match.next1297:                                   ; preds = %then1285
  br label %match.arm1308, !dbg !408

match.arm1308:                                    ; preds = %match.next1297
  %ctx1309 = load i64, ptr %ctx, align 8, !dbg !408, !tbaa !130
  %call1310 = call i64 @CodegenCtx.error(i64 %ctx1309, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !408
  %ctx1311 = load i64, ptr %ctx, align 8, !dbg !398, !tbaa !130
  %call1312 = call i64 @codegen_target_ty_size(i64 %ctx1311), !dbg !398
  %call1313 = call i64 @LLVMConstInt(i64 %call1312, i64 0, i64 0), !dbg !398
  ret i64 %call1313, !dbg !398

for.cond:                                         ; preds = %for.inc, %merge1287
  %i = load i64, ptr %ai, align 8, !dbg !405
  %cmp = icmp slt i64 %i, %call1321, !dbg !405
  br i1 %cmp, label %for.body, label %for.end, !dbg !405

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !409
  %ctx1324 = load i64, ptr %ctx, align 8, !dbg !409, !tbaa !130
  %ai1325 = load i64, ptr %ai, align 8, !dbg !409, !tbaa !130
  %idx1326 = call i64 @List.__index(i64 %args1319, i64 %ai1325), !dbg !409
  %call1327 = call i64 @codegen_expr(i64 %ctx1324, i64 %idx1326), !dbg !409
  store i64 %call1327, ptr %arg_val, align 8, !dbg !409, !tbaa !130
    #dbg_declare(ptr %arg_val, !119, !DIExpression(), !410)
  %arg_val1328 = load i64, ptr %arg_val, align 8, !dbg !409, !tbaa !130
  %eq1329 = icmp eq i64 %arg_val1328, 0, !dbg !409
  %eq.i641330 = zext i1 %eq1329 to i64, !dbg !409
  %cond1331 = trunc i64 %eq.i641330 to i1, !dbg !409
  br i1 %cond1331, label %then1332, label %else1333, !dbg !409

for.inc:                                          ; preds = %merge1334
  %i.cur = load i64, ptr %ai, align 8, !dbg !411
  %i.next = add i64 %i.cur, 1, !dbg !411
  store i64 %i.next, ptr %ai, align 8, !dbg !411
  br label %for.cond, !dbg !411

for.end:                                          ; preds = %for.cond
  %call1342 = call i64 @abi_is_typed(), !dbg !411
  %ne1343 = icmp ne i64 %call1342, 0, !dbg !411
  %ne.i641344 = zext i1 %ne1343 to i64, !dbg !411
  %cond1345 = trunc i64 %ne.i641344 to i1, !dbg !411
  br i1 %cond1345, label %then1346, label %else1347, !dbg !411

then1332:                                         ; preds = %for.body
  %ctx1335 = load i64, ptr %ctx, align 8, !dbg !411, !tbaa !130
  %call1336 = call i64 @codegen_target_ty_size(i64 %ctx1335), !dbg !411
  %call1337 = call i64 @LLVMConstInt(i64 %call1336, i64 0, i64 0), !dbg !411
  store i64 %call1337, ptr %arg_val, align 8, !dbg !411, !tbaa !130
  br label %merge1334, !dbg !411

else1333:                                         ; preds = %for.body
  br label %merge1334, !dbg !411

merge1334:                                        ; preds = %else1333, %then1332
  %ifval1338 = phi i64 [ %call1337, %then1332 ], [ 0, %else1333 ], !dbg !411
  %arg_vals1339 = load i64, ptr %arg_vals, align 8, !dbg !411, !tbaa !130
  %arg_val1340 = load i64, ptr %arg_val, align 8, !dbg !411, !tbaa !130
  %call1341 = call i64 @List.push(i64 %arg_vals1339, i64 %arg_val1340), !dbg !411
  br label %for.inc, !dbg !411

then1346:                                         ; preds = %for.end
  %callee_name = alloca i64, align 8, !dbg !412
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %callee_name, align 8, !dbg !412, !tbaa !130
    #dbg_declare(ptr %callee_name, !120, !DIExpression(), !413)
  %e1349 = load i64, ptr %e, align 8, !dbg !412, !tbaa !130
  %s.ptr1350 = inttoptr i64 %e1349 to ptr, !dbg !412
  %field1351 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr1350, i32 0, i32 0, !dbg !412
  %func1352 = load i64, ptr %field1351, align 8, !dbg !412
  %match.res1353 = alloca i64, align 8, !dbg !412
  store i64 0, ptr %match.res1353, align 8, !dbg !412
  %tag1354 = and i64 %func1352, 255, !dbg !412
  %match.cmp1357 = icmp eq i64 %tag1354, 0, !dbg !412
  br i1 %match.cmp1357, label %match.arm1356, label %match.next1358, !dbg !412

else1347:                                         ; preds = %for.end
  br label %merge1348, !dbg !414

merge1348:                                        ; preds = %else1347, %merge1510
  %ifval1524 = phi i64 [ %ifval1523, %merge1510 ], [ 0, %else1347 ], !dbg !414
  %ctx1525 = load i64, ptr %ctx, align 8, !dbg !415, !tbaa !130
  %call1526 = call i64 @codegen_target_ty_size(i64 %ctx1525), !dbg !415
  %ctx1527 = load i64, ptr %ctx, align 8, !dbg !415, !tbaa !130
  %call1528 = call i64 @codegen_target_ty_size(i64 %ctx1527), !dbg !415
  %call1529 = call i64 @vela_make_fn_type_i64(i64 %call1526, i64 %call1528, i64 %call1321, i64 0), !dbg !415
  %fn_ty = alloca i64, align 8, !dbg !415
  store i64 %call1529, ptr %fn_ty, align 8, !dbg !415
    #dbg_declare(ptr %fn_ty, !129, !DIExpression(), !416)
  %ctx1530 = load i64, ptr %ctx, align 8, !dbg !417, !tbaa !130
  %s.ptr1531 = inttoptr i64 %ctx1530 to ptr, !dbg !417
  %field1532 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1531, i32 0, i32 2, !dbg !417
  %builder1533 = load i64, ptr %field1532, align 8, !dbg !417
  %callee1534 = load i64, ptr %callee, align 8, !dbg !417, !tbaa !130
  %arg_vals1535 = load i64, ptr %arg_vals, align 8, !dbg !417, !tbaa !130
  %call1536 = call i64 @vela_build_call(i64 %builder1533, i64 %call1529, i64 %callee1534, i64 %arg_vals1535, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !417
  ret i64 %call1536, !dbg !417

match.end1355:                                    ; preds = %match.arm1361, %match.arm1356
  %match.val1362 = load i64, ptr %match.res1353, align 8, !dbg !418
  %callee_name1363 = load i64, ptr %callee_name, align 8, !dbg !418, !tbaa !130
  %call1364 = call i64 @__expr_str_eq(i64 %callee_name1363, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !418
  %not.cmp1365 = icmp eq i64 %call1364, 0, !dbg !418
  %not1366 = zext i1 %not.cmp1365 to i64, !dbg !418
  %cond1367 = trunc i64 %not1366 to i1, !dbg !418
  br i1 %cond1367, label %then1368, label %else1369, !dbg !418

match.arm1356:                                    ; preds = %then1346
  %payload1359 = ashr i64 %func1352, 8, !dbg !412
  %call1360 = call i64 @IdentExpr.__field_get_name(i64 %payload1359), !dbg !418
  store i64 %call1360, ptr %callee_name, align 8, !dbg !418, !tbaa !130
  store i64 %call1360, ptr %match.res1353, align 8, !dbg !418
  br label %match.end1355, !dbg !418

match.next1358:                                   ; preds = %then1346
  br label %match.arm1361, !dbg !418

match.arm1361:                                    ; preds = %match.next1358
  br label %match.end1355, !dbg !418

then1368:                                         ; preds = %match.end1355
  %ctx1371 = load i64, ptr %ctx, align 8, !dbg !419, !tbaa !130
  %callee_name1372 = load i64, ptr %callee_name, align 8, !dbg !419, !tbaa !130
  %call1373 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1371, i64 %callee_name1372), !dbg !419
  %typed_fn_ty = alloca i64, align 8, !dbg !419
  store i64 %call1373, ptr %typed_fn_ty, align 8, !dbg !419
    #dbg_declare(ptr %typed_fn_ty, !121, !DIExpression(), !420)
  %ne1374 = icmp ne i64 %call1373, 0, !dbg !419
  %ne.i641375 = zext i1 %ne1374 to i64, !dbg !419
  %cond1376 = trunc i64 %ne.i641375 to i1, !dbg !419
  br i1 %cond1376, label %then1377, label %else1378, !dbg !419

else1369:                                         ; preds = %match.end1355
  br label %merge1370, !dbg !421

merge1370:                                        ; preds = %else1369, %merge1379
  %ifval1503 = phi i64 [ 0, %merge1379 ], [ 0, %else1369 ], !dbg !421
  %callee1504 = load i64, ptr %callee, align 8, !dbg !421, !tbaa !130
  %ne1505 = icmp ne i64 %callee1504, 0, !dbg !421
  %ne.i641506 = zext i1 %ne1505 to i64, !dbg !421
  %cond1507 = trunc i64 %ne.i641506 to i1, !dbg !421
  br i1 %cond1507, label %then1508, label %else1509, !dbg !421

then1377:                                         ; preds = %then1368
  %typed_args = alloca i64, align 8, !dbg !422
  %call1380 = call i64 @List.new(), !dbg !422
  store i64 %call1380, ptr %typed_args, align 8, !dbg !422, !tbaa !130
    #dbg_declare(ptr %typed_args, !122, !DIExpression(), !423)
  %ti = alloca i64, align 8, !dbg !424
  store i64 0, ptr %ti, align 8, !dbg !424
  br label %for.cond1381, !dbg !424

else1378:                                         ; preds = %then1368
  br label %merge1379, !dbg !421

merge1379:                                        ; preds = %else1378
  br label %merge1370, !dbg !421

for.cond1381:                                     ; preds = %for.inc1383, %then1377
  %i1385 = load i64, ptr %ti, align 8, !dbg !424
  %cmp1386 = icmp slt i64 %i1385, %call1321, !dbg !424
  br i1 %cmp1386, label %for.body1382, label %for.end1384, !dbg !424

for.body1382:                                     ; preds = %for.cond1381
  %ti1387 = load i64, ptr %ti, align 8, !dbg !424, !tbaa !130
  %ge1388 = icmp sge i64 %ti1387, 10, !dbg !424
  %ge.i641389 = zext i1 %ge1388 to i64, !dbg !424
  %cond1390 = trunc i64 %ge.i641389 to i1, !dbg !424
  br i1 %cond1390, label %then1391, label %else1392, !dbg !424

for.inc1383:                                      ; preds = %merge1393
  %i.cur1453 = load i64, ptr %ti, align 8, !dbg !425
  %i.next1454 = add i64 %i.cur1453, 1, !dbg !425
  store i64 %i.next1454, ptr %ti, align 8, !dbg !425
  br label %for.cond1381, !dbg !425

for.end1384:                                      ; preds = %for.cond1381
  %ctx1455 = load i64, ptr %ctx, align 8, !dbg !426, !tbaa !130
  %callee_name1456 = load i64, ptr %callee_name, align 8, !dbg !426, !tbaa !130
  %call1457 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx1455, i64 %callee_name1456), !dbg !426
  %ret_type = alloca i64, align 8, !dbg !426
  store i64 %call1457, ptr %ret_type, align 8, !dbg !426
    #dbg_declare(ptr %ret_type, !125, !DIExpression(), !427)
  %call_name = alloca i64, align 8, !dbg !428
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !428, !tbaa !130
    #dbg_declare(ptr %call_name, !126, !DIExpression(), !429)
  %streq1458 = call i64 @str_eq(i64 %call1457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !428
  %or.l1459 = trunc i64 %streq1458 to i1, !dbg !428
  br i1 %or.l1459, label %or.merge1461, label %or.rhs1460, !dbg !428

then1391:                                         ; preds = %for.body1382
  %typed_args1394 = load i64, ptr %typed_args, align 8, !dbg !424, !tbaa !130
  %arg_vals1395 = load i64, ptr %arg_vals, align 8, !dbg !424, !tbaa !130
  %ti1396 = load i64, ptr %ti, align 8, !dbg !424, !tbaa !130
  %idx1397 = call i64 @List.__index(i64 %arg_vals1395, i64 %ti1396), !dbg !424
  %call1398 = call i64 @List.push(i64 %typed_args1394, i64 %idx1397), !dbg !424
  br label %merge1393, !dbg !424

else1392:                                         ; preds = %for.body1382
  %callee_name1399 = load i64, ptr %callee_name, align 8, !dbg !430, !tbaa !130
  %ti1400 = load i64, ptr %ti, align 8, !dbg !430, !tbaa !130
  %call1401 = call i64 @digit_str(i64 %ti1400), !dbg !430
  %call1402 = call i64 @vela_str_concat3(i64 %callee_name1399, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 %call1401), !dbg !430
  %pkey = alloca i64, align 8, !dbg !430
  store i64 %call1402, ptr %pkey, align 8, !dbg !430
    #dbg_declare(ptr %pkey, !123, !DIExpression(), !431)
  %ctx1403 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %call1404 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx1403, i64 %call1402), !dbg !425
  %ptype = alloca i64, align 8, !dbg !425
  store i64 %call1404, ptr %ptype, align 8, !dbg !425
    #dbg_declare(ptr %ptype, !124, !DIExpression(), !432)
  %streq1405 = call i64 @str_eq(i64 %call1404, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !425
  %strne.cmp1406 = icmp eq i64 %streq1405, 0, !dbg !425
  %strne1407 = zext i1 %strne.cmp1406 to i64, !dbg !425
  %cond1408 = trunc i64 %strne1407 to i1, !dbg !425
  br i1 %cond1408, label %then1409, label %else1410, !dbg !425

merge1393:                                        ; preds = %merge1411, %then1391
  %ifval1452 = phi i64 [ %call1398, %then1391 ], [ %ifval1451, %merge1411 ], !dbg !425
  br label %for.inc1383, !dbg !425

then1409:                                         ; preds = %else1392
  %typed_args1412 = load i64, ptr %typed_args, align 8, !dbg !425, !tbaa !130
  %ctx1413 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1414 = inttoptr i64 %ctx1413 to ptr, !dbg !425
  %field1415 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1414, i32 0, i32 2, !dbg !425
  %builder1416 = load i64, ptr %field1415, align 8, !dbg !425
  %arg_vals1417 = load i64, ptr %arg_vals, align 8, !dbg !425, !tbaa !130
  %ti1418 = load i64, ptr %ti, align 8, !dbg !425, !tbaa !130
  %idx1419 = call i64 @List.__index(i64 %arg_vals1417, i64 %ti1418), !dbg !425
  %ctx1420 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1421 = inttoptr i64 %ctx1420 to ptr, !dbg !425
  %field1422 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1421, i32 0, i32 6, !dbg !425
  %ty_i1 = load i64, ptr %field1422, align 8, !dbg !425
  %ctx1423 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1424 = inttoptr i64 %ctx1423 to ptr, !dbg !425
  %field1425 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1424, i32 0, i32 7, !dbg !425
  %ty_i8 = load i64, ptr %field1425, align 8, !dbg !425
  %ctx1426 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1427 = inttoptr i64 %ctx1426 to ptr, !dbg !425
  %field1428 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1427, i32 0, i32 8, !dbg !425
  %ty_i16 = load i64, ptr %field1428, align 8, !dbg !425
  %ctx1429 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1430 = inttoptr i64 %ctx1429 to ptr, !dbg !425
  %field1431 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1430, i32 0, i32 9, !dbg !425
  %ty_i32 = load i64, ptr %field1431, align 8, !dbg !425
  %ctx1432 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1433 = inttoptr i64 %ctx1432 to ptr, !dbg !425
  %field1434 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1433, i32 0, i32 10, !dbg !425
  %ty_i64 = load i64, ptr %field1434, align 8, !dbg !425
  %ctx1435 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1436 = inttoptr i64 %ctx1435 to ptr, !dbg !425
  %field1437 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1436, i32 0, i32 12, !dbg !425
  %ty_f64 = load i64, ptr %field1437, align 8, !dbg !425
  %ctx1438 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %s.ptr1439 = inttoptr i64 %ctx1438 to ptr, !dbg !425
  %field1440 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1439, i32 0, i32 13, !dbg !425
  %ty_ptr1441 = load i64, ptr %field1440, align 8, !dbg !425
  %ctx1442 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !130
  %call1443 = call i64 @codegen_target_ptr_bits(i64 %ctx1442), !dbg !425
  %call1444 = call i64 @i64_to_typed_arg(i64 %builder1416, i64 %idx1419, i64 %call1404, i64 %ty_i1, i64 %ty_i8, i64 %ty_i16, i64 %ty_i32, i64 %ty_i64, i64 %ty_f64, i64 %ty_ptr1441, i64 %call1443), !dbg !425
  %call1445 = call i64 @List.push(i64 %typed_args1412, i64 %call1444), !dbg !425
  br label %merge1411, !dbg !425

else1410:                                         ; preds = %else1392
  %typed_args1446 = load i64, ptr %typed_args, align 8, !dbg !425, !tbaa !130
  %arg_vals1447 = load i64, ptr %arg_vals, align 8, !dbg !425, !tbaa !130
  %ti1448 = load i64, ptr %ti, align 8, !dbg !425, !tbaa !130
  %idx1449 = call i64 @List.__index(i64 %arg_vals1447, i64 %ti1448), !dbg !425
  %call1450 = call i64 @List.push(i64 %typed_args1446, i64 %idx1449), !dbg !425
  br label %merge1411, !dbg !425

merge1411:                                        ; preds = %else1410, %then1409
  %ifval1451 = phi i64 [ %call1445, %then1409 ], [ %call1450, %else1410 ], !dbg !425
  br label %merge1393, !dbg !425

or.rhs1460:                                       ; preds = %for.end1384
  %streq1462 = call i64 @str_eq(i64 %call1457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !428
  br label %or.merge1461, !dbg !428

or.merge1461:                                     ; preds = %or.rhs1460, %for.end1384
  %or1463 = phi i64 [ 1, %for.end1384 ], [ %streq1462, %or.rhs1460 ], !dbg !428
  %cond1464 = trunc i64 %or1463 to i1, !dbg !428
  br i1 %cond1464, label %then1465, label %else1466, !dbg !428

then1465:                                         ; preds = %or.merge1461
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !433, !tbaa !130
  br label %merge1467, !dbg !433

else1466:                                         ; preds = %or.merge1461
  br label %merge1467, !dbg !433

merge1467:                                        ; preds = %else1466, %then1465
  %ifval1468 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), %then1465 ], [ 0, %else1466 ], !dbg !433
  %ctx1469 = load i64, ptr %ctx, align 8, !dbg !434, !tbaa !130
  %s.ptr1470 = inttoptr i64 %ctx1469 to ptr, !dbg !434
  %field1471 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1470, i32 0, i32 2, !dbg !434
  %builder1472 = load i64, ptr %field1471, align 8, !dbg !434
  %callee1473 = load i64, ptr %callee, align 8, !dbg !434, !tbaa !130
  %typed_args1474 = load i64, ptr %typed_args, align 8, !dbg !434, !tbaa !130
  %call_name1475 = load i64, ptr %call_name, align 8, !dbg !434, !tbaa !130
  %call1476 = call i64 @vela_build_call(i64 %builder1472, i64 %call1373, i64 %callee1473, i64 %typed_args1474, i64 %call_name1475), !dbg !434
  %raw = alloca i64, align 8, !dbg !434
  store i64 %call1476, ptr %raw, align 8, !dbg !434
    #dbg_declare(ptr %raw, !127, !DIExpression(), !435)
  %streq1477 = call i64 @str_eq(i64 %call1457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !434
  %or.l1478 = trunc i64 %streq1477 to i1, !dbg !434
  br i1 %or.l1478, label %or.merge1480, label %or.rhs1479, !dbg !434

or.rhs1479:                                       ; preds = %merge1467
  %streq1481 = call i64 @str_eq(i64 %call1457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !434
  br label %or.merge1480, !dbg !434

or.merge1480:                                     ; preds = %or.rhs1479, %merge1467
  %or1482 = phi i64 [ 1, %merge1467 ], [ %streq1481, %or.rhs1479 ], !dbg !434
  %cond1483 = trunc i64 %or1482 to i1, !dbg !434
  br i1 %cond1483, label %then1484, label %else1485, !dbg !434

then1484:                                         ; preds = %or.merge1480
  %ctx1487 = load i64, ptr %ctx, align 8, !dbg !436, !tbaa !130
  %call1488 = call i64 @codegen_target_ty_size(i64 %ctx1487), !dbg !436
  %call1489 = call i64 @LLVMConstInt(i64 %call1488, i64 0, i64 0), !dbg !436
  ret i64 %call1489, !dbg !436

else1485:                                         ; preds = %or.merge1480
  br label %merge1486, !dbg !436

merge1486:                                        ; preds = %else1485
  %ctx1490 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !130
  %s.ptr1491 = inttoptr i64 %ctx1490 to ptr, !dbg !421
  %field1492 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1491, i32 0, i32 2, !dbg !421
  %builder1493 = load i64, ptr %field1492, align 8, !dbg !421
  %ctx1494 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !130
  %call1495 = call i64 @codegen_target_ty_size(i64 %ctx1494), !dbg !421
  %ctx1496 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !130
  %s.ptr1497 = inttoptr i64 %ctx1496 to ptr, !dbg !421
  %field1498 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1497, i32 0, i32 13, !dbg !421
  %ty_ptr1499 = load i64, ptr %field1498, align 8, !dbg !421
  %ctx1500 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !130
  %call1501 = call i64 @codegen_target_ptr_bits(i64 %ctx1500), !dbg !421
  %call1502 = call i64 @typed_result_to_i64(i64 %builder1493, i64 %call1476, i64 %call1457, i64 %call1495, i64 %ty_ptr1499, i64 %call1501), !dbg !421
  ret i64 %call1502, !dbg !421

then1508:                                         ; preds = %merge1370
  %callee1511 = load i64, ptr %callee, align 8, !dbg !437, !tbaa !130
  %call1512 = call i64 @LLVMGlobalGetValueType(i64 %callee1511), !dbg !437
  %actual_fn_ty = alloca i64, align 8, !dbg !437
  store i64 %call1512, ptr %actual_fn_ty, align 8, !dbg !437
    #dbg_declare(ptr %actual_fn_ty, !128, !DIExpression(), !438)
  %ne1513 = icmp ne i64 %call1512, 0, !dbg !437
  %ne.i641514 = zext i1 %ne1513 to i64, !dbg !437
  %cond1515 = trunc i64 %ne.i641514 to i1, !dbg !437
  br i1 %cond1515, label %then1516, label %else1517, !dbg !437

else1509:                                         ; preds = %merge1370
  br label %merge1510, !dbg !414

merge1510:                                        ; preds = %else1509, %merge1518
  %ifval1523 = phi i64 [ 0, %merge1518 ], [ 0, %else1509 ], !dbg !414
  br label %merge1348, !dbg !414

then1516:                                         ; preds = %then1508
  %ctx1519 = load i64, ptr %ctx, align 8, !dbg !414, !tbaa !130
  %callee1520 = load i64, ptr %callee, align 8, !dbg !414, !tbaa !130
  %arg_vals1521 = load i64, ptr %arg_vals, align 8, !dbg !414, !tbaa !130
  %ref = load ptr, ptr %arg_vals, align 8, !dbg !414, !tbaa !439
  %call1522 = call i64 @call_with_actual_fn_type(i64 %ctx1519, i64 %callee1520, i64 %call1512, ptr %ref, i64 %call1321), !dbg !414
  ret i64 %call1522, !dbg !414

else1517:                                         ; preds = %then1508
  br label %merge1518, !dbg !414

merge1518:                                        ; preds = %else1517
  br label %merge1510, !dbg !414
}

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @codegen_inline_asm(i64, i64)

declare i64 @codegen_volatile_store(i64, i64)

declare i64 @codegen_volatile_load(i64, i64)

declare i64 @codegen_enable_stack(i64, i64)

declare i64 @CodegenCtx.is_isolated_foreign_fn(i64, i64)

declare i64 @CodegenCtx.is_foreign_fn(i64, i64)

declare i64 @try_rewrite_test_assert(i64, i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @codegen_expr(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.enum_type_has_payload(i64, i64)

define i64 @codegen_call_with_fn(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !441 {
entry:
  %ctx = alloca i64, align 8, !dbg !417
  store i64 %0, ptr %ctx, align 8, !dbg !417
  %fn_val = alloca i64, align 8, !dbg !417
  store i64 %1, ptr %fn_val, align 8, !dbg !417
  %fn_name = alloca i64, align 8, !dbg !417
  store i64 %2, ptr %fn_name, align 8, !dbg !417
  %e = alloca i64, align 8, !dbg !417
  store i64 %3, ptr %e, align 8, !dbg !417
  %e1 = load i64, ptr %e, align 8, !dbg !457, !tbaa !130
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !457
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !457
  %args = load i64, ptr %field, align 8, !dbg !457
  %args2 = alloca i64, align 8, !dbg !457
  store i64 %args, ptr %args2, align 8, !dbg !457
    #dbg_declare(ptr %args2, !443, !DIExpression(), !458)
  %call = call i64 @List.len(i64 %args), !dbg !459
  %arg_count = alloca i64, align 8, !dbg !459
  store i64 %call, ptr %arg_count, align 8, !dbg !459
    #dbg_declare(ptr %arg_count, !444, !DIExpression(), !460)
  %arg_vals = alloca i64, align 8, !dbg !461
  %call3 = call i64 @List.new(), !dbg !461
  store i64 %call3, ptr %arg_vals, align 8, !dbg !461, !tbaa !130
    #dbg_declare(ptr %arg_vals, !445, !DIExpression(), !462)
  %ai = alloca i64, align 8, !dbg !463
  store i64 0, ptr %ai, align 8, !dbg !463
  br label %for.cond, !dbg !463

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ai, align 8, !dbg !463
  %cmp = icmp slt i64 %i, %call, !dbg !463
  br i1 %cmp, label %for.body, label %for.end, !dbg !463

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !464
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !464, !tbaa !130
  %ai5 = load i64, ptr %ai, align 8, !dbg !464, !tbaa !130
  %idx = call i64 @List.__index(i64 %args, i64 %ai5), !dbg !464
  %call6 = call i64 @codegen_expr(i64 %ctx4, i64 %idx), !dbg !464
  store i64 %call6, ptr %arg_val, align 8, !dbg !464, !tbaa !130
    #dbg_declare(ptr %arg_val, !446, !DIExpression(), !465)
  %arg_val7 = load i64, ptr %arg_val, align 8, !dbg !464, !tbaa !130
  %eq = icmp eq i64 %arg_val7, 0, !dbg !464
  %eq.i64 = zext i1 %eq to i64, !dbg !464
  %cond = trunc i64 %eq.i64 to i1, !dbg !464
  br i1 %cond, label %then, label %else, !dbg !464

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ai, align 8, !dbg !466
  %i.next = add i64 %i.cur, 1, !dbg !466
  store i64 %i.next, ptr %ai, align 8, !dbg !466
  br label %for.cond, !dbg !466

for.end:                                          ; preds = %for.cond
  %call14 = call i64 @abi_is_typed(), !dbg !466
  %ne = icmp ne i64 %call14, 0, !dbg !466
  %ne.i64 = zext i1 %ne to i64, !dbg !466
  %and.l = trunc i64 %ne.i64 to i1, !dbg !466
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !466

then:                                             ; preds = %for.body
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !466, !tbaa !130
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !466
  %call10 = call i64 @LLVMConstInt(i64 %call9, i64 0, i64 0), !dbg !466
  store i64 %call10, ptr %arg_val, align 8, !dbg !466, !tbaa !130
  br label %merge, !dbg !466

else:                                             ; preds = %for.body
  br label %merge, !dbg !466

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !466
  %arg_vals11 = load i64, ptr %arg_vals, align 8, !dbg !466, !tbaa !130
  %arg_val12 = load i64, ptr %arg_val, align 8, !dbg !466, !tbaa !130
  %call13 = call i64 @List.push(i64 %arg_vals11, i64 %arg_val12), !dbg !466
  br label %for.inc, !dbg !466

and.rhs:                                          ; preds = %for.end
  %fn_name15 = load i64, ptr %fn_name, align 8, !dbg !466, !tbaa !130
  %streq = call i64 @str_eq(i64 %fn_name15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !466
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !466
  %strne = zext i1 %strne.cmp to i64, !dbg !466
  %and.r = trunc i64 %strne to i1, !dbg !466
  br label %and.merge, !dbg !466

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !466
  %cond16 = trunc i64 %and to i1, !dbg !466
  br i1 %cond16, label %then17, label %else18, !dbg !466

then17:                                           ; preds = %and.merge
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !467, !tbaa !130
  %fn_name21 = load i64, ptr %fn_name, align 8, !dbg !467, !tbaa !130
  %call22 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx20, i64 %fn_name21), !dbg !467
  %typed_fn_ty = alloca i64, align 8, !dbg !467
  store i64 %call22, ptr %typed_fn_ty, align 8, !dbg !467
    #dbg_declare(ptr %typed_fn_ty, !447, !DIExpression(), !468)
  %ne23 = icmp ne i64 %call22, 0, !dbg !467
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !467
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !467
  br i1 %cond25, label %then26, label %else27, !dbg !467

else18:                                           ; preds = %and.merge
  br label %merge19, !dbg !469

merge19:                                          ; preds = %else18, %merge229
  %ifval243 = phi i64 [ %ifval242, %merge229 ], [ 0, %else18 ], !dbg !469
  %ctx244 = load i64, ptr %ctx, align 8, !dbg !470, !tbaa !130
  %call245 = call i64 @codegen_target_ty_size(i64 %ctx244), !dbg !470
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !470, !tbaa !130
  %call247 = call i64 @codegen_target_ty_size(i64 %ctx246), !dbg !470
  %call248 = call i64 @vela_make_fn_type_i64(i64 %call245, i64 %call247, i64 %call, i64 0), !dbg !470
  %fn_ty = alloca i64, align 8, !dbg !470
  store i64 %call248, ptr %fn_ty, align 8, !dbg !470
    #dbg_declare(ptr %fn_ty, !456, !DIExpression(), !471)
  %ctx249 = load i64, ptr %ctx, align 8, !dbg !472, !tbaa !130
  %s.ptr250 = inttoptr i64 %ctx249 to ptr, !dbg !472
  %field251 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr250, i32 0, i32 2, !dbg !472
  %builder252 = load i64, ptr %field251, align 8, !dbg !472
  %fn_val253 = load i64, ptr %fn_val, align 8, !dbg !472, !tbaa !130
  %arg_vals254 = load i64, ptr %arg_vals, align 8, !dbg !472, !tbaa !130
  %call255 = call i64 @vela_build_call(i64 %builder252, i64 %call248, i64 %fn_val253, i64 %arg_vals254, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !472
  ret i64 %call255, !dbg !472

then26:                                           ; preds = %then17
  %typed_args = alloca i64, align 8, !dbg !473
  %call29 = call i64 @List.new(), !dbg !473
  store i64 %call29, ptr %typed_args, align 8, !dbg !473, !tbaa !130
    #dbg_declare(ptr %typed_args, !448, !DIExpression(), !474)
  %ti = alloca i64, align 8, !dbg !475
  store i64 0, ptr %ti, align 8, !dbg !475
  br label %for.cond30, !dbg !475

else27:                                           ; preds = %then17
  br label %merge28, !dbg !476

merge28:                                          ; preds = %else27
  %fn_val223 = load i64, ptr %fn_val, align 8, !dbg !476, !tbaa !130
  %ne224 = icmp ne i64 %fn_val223, 0, !dbg !476
  %ne.i64225 = zext i1 %ne224 to i64, !dbg !476
  %cond226 = trunc i64 %ne.i64225 to i1, !dbg !476
  br i1 %cond226, label %then227, label %else228, !dbg !476

for.cond30:                                       ; preds = %for.inc32, %then26
  %i34 = load i64, ptr %ti, align 8, !dbg !475
  %cmp35 = icmp slt i64 %i34, %call, !dbg !475
  br i1 %cmp35, label %for.body31, label %for.end33, !dbg !475

for.body31:                                       ; preds = %for.cond30
  %ti36 = load i64, ptr %ti, align 8, !dbg !475, !tbaa !130
  %ge = icmp sge i64 %ti36, 10, !dbg !475
  %ge.i64 = zext i1 %ge to i64, !dbg !475
  %cond37 = trunc i64 %ge.i64 to i1, !dbg !475
  br i1 %cond37, label %then38, label %else39, !dbg !475

for.inc32:                                        ; preds = %merge40
  %i.cur177 = load i64, ptr %ti, align 8, !dbg !477
  %i.next178 = add i64 %i.cur177, 1, !dbg !477
  store i64 %i.next178, ptr %ti, align 8, !dbg !477
  br label %for.cond30, !dbg !477

for.end33:                                        ; preds = %for.cond30
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !478, !tbaa !130
  %fn_name180 = load i64, ptr %fn_name, align 8, !dbg !478, !tbaa !130
  %call181 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx179, i64 %fn_name180), !dbg !478
  %ret_type = alloca i64, align 8, !dbg !478
  store i64 %call181, ptr %ret_type, align 8, !dbg !478
    #dbg_declare(ptr %ret_type, !452, !DIExpression(), !479)
  %call_name = alloca i64, align 8, !dbg !480
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !480, !tbaa !130
    #dbg_declare(ptr %call_name, !453, !DIExpression(), !481)
  %streq182 = call i64 @str_eq(i64 %call181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !480
  %or.l = trunc i64 %streq182 to i1, !dbg !480
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !480

then38:                                           ; preds = %for.body31
  %typed_args41 = load i64, ptr %typed_args, align 8, !dbg !475, !tbaa !130
  %arg_vals42 = load i64, ptr %arg_vals, align 8, !dbg !475, !tbaa !130
  %ti43 = load i64, ptr %ti, align 8, !dbg !475, !tbaa !130
  %idx44 = call i64 @List.__index(i64 %arg_vals42, i64 %ti43), !dbg !475
  %call45 = call i64 @List.push(i64 %typed_args41, i64 %idx44), !dbg !475
  br label %merge40, !dbg !475

else39:                                           ; preds = %for.body31
  %fn_name46 = load i64, ptr %fn_name, align 8, !dbg !482, !tbaa !130
  %ti47 = load i64, ptr %ti, align 8, !dbg !482, !tbaa !130
  %call48 = call i64 @digit_str(i64 %ti47), !dbg !482
  %call49 = call i64 @vela_str_concat3(i64 %fn_name46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 %call48), !dbg !482
  %pkey = alloca i64, align 8, !dbg !482
  store i64 %call49, ptr %pkey, align 8, !dbg !482
    #dbg_declare(ptr %pkey, !449, !DIExpression(), !483)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %call51 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx50, i64 %call49), !dbg !484
  %ptype = alloca i64, align 8, !dbg !484
  store i64 %call51, ptr %ptype, align 8, !dbg !484
    #dbg_declare(ptr %ptype, !450, !DIExpression(), !485)
  %streq52 = call i64 @str_eq(i64 %call51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !484
  %strne.cmp53 = icmp eq i64 %streq52, 0, !dbg !484
  %strne54 = zext i1 %strne.cmp53 to i64, !dbg !484
  %cond55 = trunc i64 %strne54 to i1, !dbg !484
  br i1 %cond55, label %then56, label %else57, !dbg !484

merge40:                                          ; preds = %merge58, %then38
  %ifval176 = phi i64 [ %call45, %then38 ], [ %ifval175, %merge58 ], !dbg !477
  br label %for.inc32, !dbg !477

then56:                                           ; preds = %else39
  %typed_args59 = load i64, ptr %typed_args, align 8, !dbg !484, !tbaa !130
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !484
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 2, !dbg !484
  %builder = load i64, ptr %field62, align 8, !dbg !484
  %arg_vals63 = load i64, ptr %arg_vals, align 8, !dbg !484, !tbaa !130
  %ti64 = load i64, ptr %ti, align 8, !dbg !484, !tbaa !130
  %idx65 = call i64 @List.__index(i64 %arg_vals63, i64 %ti64), !dbg !484
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !484
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 6, !dbg !484
  %ty_i1 = load i64, ptr %field68, align 8, !dbg !484
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !484
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 7, !dbg !484
  %ty_i8 = load i64, ptr %field71, align 8, !dbg !484
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !484
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 8, !dbg !484
  %ty_i16 = load i64, ptr %field74, align 8, !dbg !484
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !484
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 9, !dbg !484
  %ty_i32 = load i64, ptr %field77, align 8, !dbg !484
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !484
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 10, !dbg !484
  %ty_i64 = load i64, ptr %field80, align 8, !dbg !484
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !484
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 12, !dbg !484
  %ty_f64 = load i64, ptr %field83, align 8, !dbg !484
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %s.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !484
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 13, !dbg !484
  %ty_ptr = load i64, ptr %field86, align 8, !dbg !484
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !130
  %call88 = call i64 @codegen_target_ptr_bits(i64 %ctx87), !dbg !484
  %call89 = call i64 @i64_to_typed_arg(i64 %builder, i64 %idx65, i64 %call51, i64 %ty_i1, i64 %ty_i8, i64 %ty_i16, i64 %ty_i32, i64 %ty_i64, i64 %ty_f64, i64 %ty_ptr, i64 %call88), !dbg !484
  %call90 = call i64 @List.push(i64 %typed_args59, i64 %call89), !dbg !484
  br label %merge58, !dbg !484

else57:                                           ; preds = %else39
  %ti91 = load i64, ptr %ti, align 8, !dbg !477, !tbaa !130
  %call92 = call i64 @vela_fn_type_get_param_type(i64 %call22, i64 %ti91), !dbg !477
  %param_ty = alloca i64, align 8, !dbg !477
  store i64 %call92, ptr %param_ty, align 8, !dbg !477
    #dbg_declare(ptr %param_ty, !451, !DIExpression(), !486)
  %ne93 = icmp ne i64 %call92, 0, !dbg !477
  %ne.i6494 = zext i1 %ne93 to i64, !dbg !477
  %and.l95 = trunc i64 %ne.i6494 to i1, !dbg !477
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !477

merge58:                                          ; preds = %merge109, %then56
  %ifval175 = phi i64 [ %call90, %then56 ], [ %ifval174, %merge109 ], !dbg !477
  br label %merge40, !dbg !477

and.rhs96:                                        ; preds = %else57
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !130
  %s.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !477
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 13, !dbg !477
  %ty_ptr101 = load i64, ptr %field100, align 8, !dbg !477
  %eq102 = icmp eq i64 %call92, %ty_ptr101, !dbg !477
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !477
  %and.r104 = trunc i64 %eq.i64103 to i1, !dbg !477
  br label %and.merge97, !dbg !477

and.merge97:                                      ; preds = %and.rhs96, %else57
  %and105 = phi i64 [ 0, %else57 ], [ %eq.i64103, %and.rhs96 ], !dbg !477
  %cond106 = trunc i64 %and105 to i1, !dbg !477
  br i1 %cond106, label %then107, label %else108, !dbg !477

then107:                                          ; preds = %and.merge97
  %arg_vals110 = load i64, ptr %arg_vals, align 8, !dbg !477, !tbaa !130
  %ti111 = load i64, ptr %ti, align 8, !dbg !477, !tbaa !130
  %idx112 = call i64 @List.__index(i64 %arg_vals110, i64 %ti111), !dbg !477
  %call113 = call i64 @LLVMTypeOf(i64 %idx112), !dbg !477
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !130
  %s.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !477
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 13, !dbg !477
  %ty_ptr117 = load i64, ptr %field116, align 8, !dbg !477
  %eq118 = icmp eq i64 %call113, %ty_ptr117, !dbg !477
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !477
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !477
  br i1 %cond120, label %then121, label %else122, !dbg !477

else108:                                          ; preds = %and.merge97
  %typed_args169 = load i64, ptr %typed_args, align 8, !dbg !477, !tbaa !130
  %arg_vals170 = load i64, ptr %arg_vals, align 8, !dbg !477, !tbaa !130
  %ti171 = load i64, ptr %ti, align 8, !dbg !477, !tbaa !130
  %idx172 = call i64 @List.__index(i64 %arg_vals170, i64 %ti171), !dbg !477
  %call173 = call i64 @List.push(i64 %typed_args169, i64 %idx172), !dbg !477
  br label %merge109, !dbg !477

merge109:                                         ; preds = %else108, %merge123
  %ifval174 = phi i64 [ %ifval168, %merge123 ], [ %call173, %else108 ], !dbg !477
  br label %merge58, !dbg !477

then121:                                          ; preds = %then107
  %arg_vals124 = load i64, ptr %arg_vals, align 8, !dbg !477, !tbaa !130
  %ti125 = load i64, ptr %ti, align 8, !dbg !477, !tbaa !130
  %idx126 = call i64 @List.__index(i64 %arg_vals124, i64 %ti125), !dbg !477
  %call127 = call i64 @vela_is_addressable(i64 %idx126), !dbg !477
  %ne128 = icmp ne i64 %call127, 0, !dbg !477
  %ne.i64129 = zext i1 %ne128 to i64, !dbg !477
  %cond130 = trunc i64 %ne.i64129 to i1, !dbg !477
  br i1 %cond130, label %then131, label %else132, !dbg !477

else122:                                          ; preds = %then107
  %typed_args154 = load i64, ptr %typed_args, align 8, !dbg !477, !tbaa !130
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !130
  %s.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !477
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 2, !dbg !477
  %builder158 = load i64, ptr %field157, align 8, !dbg !477
  %arg_vals159 = load i64, ptr %arg_vals, align 8, !dbg !477, !tbaa !130
  %ti160 = load i64, ptr %ti, align 8, !dbg !477, !tbaa !130
  %idx161 = call i64 @List.__index(i64 %arg_vals159, i64 %ti160), !dbg !477
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !130
  %s.ptr163 = inttoptr i64 %ctx162 to ptr, !dbg !477
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 13, !dbg !477
  %ty_ptr165 = load i64, ptr %field164, align 8, !dbg !477
  %call166 = call i64 @LLVMBuildIntToPtr(i64 %builder158, i64 %idx161, i64 %ty_ptr165, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !477
  %call167 = call i64 @List.push(i64 %typed_args154, i64 %call166), !dbg !477
  br label %merge123, !dbg !477

merge123:                                         ; preds = %else122, %merge133
  %ifval168 = phi i64 [ %ifval153, %merge133 ], [ %call167, %else122 ], !dbg !477
  br label %merge109, !dbg !477

then131:                                          ; preds = %then121
  %typed_args134 = load i64, ptr %typed_args, align 8, !dbg !477, !tbaa !130
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !130
  %s.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !477
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 2, !dbg !477
  %builder138 = load i64, ptr %field137, align 8, !dbg !477
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !130
  %s.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !477
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 13, !dbg !477
  %ty_ptr142 = load i64, ptr %field141, align 8, !dbg !477
  %arg_vals143 = load i64, ptr %arg_vals, align 8, !dbg !477, !tbaa !130
  %ti144 = load i64, ptr %ti, align 8, !dbg !477, !tbaa !130
  %idx145 = call i64 @List.__index(i64 %arg_vals143, i64 %ti144), !dbg !477
  %call146 = call i64 @LLVMBuildLoad2(i64 %builder138, i64 %ty_ptr142, i64 %idx145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !477
  %call147 = call i64 @List.push(i64 %typed_args134, i64 %call146), !dbg !477
  br label %merge133, !dbg !477

else132:                                          ; preds = %then121
  %typed_args148 = load i64, ptr %typed_args, align 8, !dbg !477, !tbaa !130
  %arg_vals149 = load i64, ptr %arg_vals, align 8, !dbg !477, !tbaa !130
  %ti150 = load i64, ptr %ti, align 8, !dbg !477, !tbaa !130
  %idx151 = call i64 @List.__index(i64 %arg_vals149, i64 %ti150), !dbg !477
  %call152 = call i64 @List.push(i64 %typed_args148, i64 %idx151), !dbg !477
  br label %merge133, !dbg !477

merge133:                                         ; preds = %else132, %then131
  %ifval153 = phi i64 [ %call147, %then131 ], [ %call152, %else132 ], !dbg !477
  br label %merge123, !dbg !477

or.rhs:                                           ; preds = %for.end33
  %streq183 = call i64 @str_eq(i64 %call181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !480
  br label %or.merge, !dbg !480

or.merge:                                         ; preds = %or.rhs, %for.end33
  %or = phi i64 [ 1, %for.end33 ], [ %streq183, %or.rhs ], !dbg !480
  %cond184 = trunc i64 %or to i1, !dbg !480
  br i1 %cond184, label %then185, label %else186, !dbg !480

then185:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !487, !tbaa !130
  br label %merge187, !dbg !487

else186:                                          ; preds = %or.merge
  br label %merge187, !dbg !487

merge187:                                         ; preds = %else186, %then185
  %ifval188 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), %then185 ], [ 0, %else186 ], !dbg !487
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !488, !tbaa !130
  %s.ptr190 = inttoptr i64 %ctx189 to ptr, !dbg !488
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 2, !dbg !488
  %builder192 = load i64, ptr %field191, align 8, !dbg !488
  %fn_val193 = load i64, ptr %fn_val, align 8, !dbg !488, !tbaa !130
  %typed_args194 = load i64, ptr %typed_args, align 8, !dbg !488, !tbaa !130
  %call_name195 = load i64, ptr %call_name, align 8, !dbg !488, !tbaa !130
  %call196 = call i64 @vela_build_call(i64 %builder192, i64 %call22, i64 %fn_val193, i64 %typed_args194, i64 %call_name195), !dbg !488
  %raw = alloca i64, align 8, !dbg !488
  store i64 %call196, ptr %raw, align 8, !dbg !488
    #dbg_declare(ptr %raw, !454, !DIExpression(), !489)
  %streq197 = call i64 @str_eq(i64 %call181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !488
  %or.l198 = trunc i64 %streq197 to i1, !dbg !488
  br i1 %or.l198, label %or.merge200, label %or.rhs199, !dbg !488

or.rhs199:                                        ; preds = %merge187
  %streq201 = call i64 @str_eq(i64 %call181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !488
  br label %or.merge200, !dbg !488

or.merge200:                                      ; preds = %or.rhs199, %merge187
  %or202 = phi i64 [ 1, %merge187 ], [ %streq201, %or.rhs199 ], !dbg !488
  %cond203 = trunc i64 %or202 to i1, !dbg !488
  br i1 %cond203, label %then204, label %else205, !dbg !488

then204:                                          ; preds = %or.merge200
  %ctx207 = load i64, ptr %ctx, align 8, !dbg !490, !tbaa !130
  %call208 = call i64 @codegen_target_ty_size(i64 %ctx207), !dbg !490
  %call209 = call i64 @LLVMConstInt(i64 %call208, i64 0, i64 0), !dbg !490
  ret i64 %call209, !dbg !490

else205:                                          ; preds = %or.merge200
  br label %merge206, !dbg !490

merge206:                                         ; preds = %else205
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !130
  %s.ptr211 = inttoptr i64 %ctx210 to ptr, !dbg !476
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 2, !dbg !476
  %builder213 = load i64, ptr %field212, align 8, !dbg !476
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !130
  %call215 = call i64 @codegen_target_ty_size(i64 %ctx214), !dbg !476
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !130
  %s.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !476
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr217, i32 0, i32 13, !dbg !476
  %ty_ptr219 = load i64, ptr %field218, align 8, !dbg !476
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !130
  %call221 = call i64 @codegen_target_ptr_bits(i64 %ctx220), !dbg !476
  %call222 = call i64 @typed_result_to_i64(i64 %builder213, i64 %call196, i64 %call181, i64 %call215, i64 %ty_ptr219, i64 %call221), !dbg !476
  ret i64 %call222, !dbg !476

then227:                                          ; preds = %merge28
  %fn_val230 = load i64, ptr %fn_val, align 8, !dbg !491, !tbaa !130
  %call231 = call i64 @LLVMGlobalGetValueType(i64 %fn_val230), !dbg !491
  %actual_fn_ty = alloca i64, align 8, !dbg !491
  store i64 %call231, ptr %actual_fn_ty, align 8, !dbg !491
    #dbg_declare(ptr %actual_fn_ty, !455, !DIExpression(), !492)
  %ne232 = icmp ne i64 %call231, 0, !dbg !491
  %ne.i64233 = zext i1 %ne232 to i64, !dbg !491
  %cond234 = trunc i64 %ne.i64233 to i1, !dbg !491
  br i1 %cond234, label %then235, label %else236, !dbg !491

else228:                                          ; preds = %merge28
  br label %merge229, !dbg !469

merge229:                                         ; preds = %else228, %merge237
  %ifval242 = phi i64 [ 0, %merge237 ], [ 0, %else228 ], !dbg !469
  br label %merge19, !dbg !469

then235:                                          ; preds = %then227
  %ctx238 = load i64, ptr %ctx, align 8, !dbg !469, !tbaa !130
  %fn_val239 = load i64, ptr %fn_val, align 8, !dbg !469, !tbaa !130
  %arg_vals240 = load i64, ptr %arg_vals, align 8, !dbg !469, !tbaa !130
  %ref = load ptr, ptr %arg_vals, align 8, !dbg !469, !tbaa !439
  %call241 = call i64 @call_with_actual_fn_type(i64 %ctx238, i64 %fn_val239, i64 %call231, ptr %ref, i64 %call), !dbg !469
  ret i64 %call241, !dbg !469

else236:                                          ; preds = %then227
  br label %merge237, !dbg !469

merge237:                                         ; preds = %else236
  br label %merge229, !dbg !469
}

define i64 @codegen_method_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !493 {
entry:
  %ctx = alloca i64, align 8, !dbg !511
  store i64 %0, ptr %ctx, align 8, !dbg !511
  %fn_val = alloca i64, align 8, !dbg !511
  store i64 %1, ptr %fn_val, align 8, !dbg !511
  %fn_name = alloca i64, align 8, !dbg !511
  store i64 %2, ptr %fn_name, align 8, !dbg !511
  %recv_id = alloca i64, align 8, !dbg !511
  store i64 %3, ptr %recv_id, align 8, !dbg !511
  %e = alloca i64, align 8, !dbg !511
  store i64 %4, ptr %e, align 8, !dbg !511
  %arg_vals = alloca i64, align 8, !dbg !519
  %call = call i64 @List.new(), !dbg !519
  store i64 %call, ptr %arg_vals, align 8, !dbg !519, !tbaa !130
    #dbg_declare(ptr %arg_vals, !495, !DIExpression(), !520)
  %recv_val = alloca i64, align 8, !dbg !521
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !521, !tbaa !130
  %recv_id2 = load i64, ptr %recv_id, align 8, !dbg !521, !tbaa !130
  %call3 = call i64 @codegen_ident(i64 %ctx1, i64 %recv_id2), !dbg !521
  store i64 %call3, ptr %recv_val, align 8, !dbg !521, !tbaa !130
    #dbg_declare(ptr %recv_val, !496, !DIExpression(), !522)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !521, !tbaa !130
  %eq = icmp eq i64 %recv_val4, 0, !dbg !521
  %eq.i64 = zext i1 %eq to i64, !dbg !521
  %cond = trunc i64 %eq.i64 to i1, !dbg !521
  br i1 %cond, label %then, label %else, !dbg !521

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !523, !tbaa !130
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !523
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !523
  store i64 %call7, ptr %recv_val, align 8, !dbg !523, !tbaa !130
  br label %merge, !dbg !523

else:                                             ; preds = %entry
  br label %merge, !dbg !523

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !523
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !523, !tbaa !130
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !523, !tbaa !130
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !523
  %e11 = load i64, ptr %e, align 8, !dbg !524, !tbaa !130
  %s.ptr = inttoptr i64 %e11 to ptr, !dbg !524
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !524
  %args = load i64, ptr %field, align 8, !dbg !524
  %args12 = alloca i64, align 8, !dbg !524
  store i64 %args, ptr %args12, align 8, !dbg !524
    #dbg_declare(ptr %args12, !497, !DIExpression(), !525)
  %call13 = call i64 @List.len(i64 %args), !dbg !526
  %arg_count = alloca i64, align 8, !dbg !526
  store i64 %call13, ptr %arg_count, align 8, !dbg !526
    #dbg_declare(ptr %arg_count, !498, !DIExpression(), !527)
  %ai = alloca i64, align 8, !dbg !528
  store i64 0, ptr %ai, align 8, !dbg !528
  br label %for.cond, !dbg !528

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !528
  %cmp = icmp slt i64 %i, %call13, !dbg !528
  br i1 %cmp, label %for.body, label %for.end, !dbg !528

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !529
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !529, !tbaa !130
  %ai15 = load i64, ptr %ai, align 8, !dbg !529, !tbaa !130
  %idx = call i64 @List.__index(i64 %args, i64 %ai15), !dbg !529
  %call16 = call i64 @codegen_expr(i64 %ctx14, i64 %idx), !dbg !529
  store i64 %call16, ptr %arg_val, align 8, !dbg !529, !tbaa !130
    #dbg_declare(ptr %arg_val, !499, !DIExpression(), !530)
  %arg_val17 = load i64, ptr %arg_val, align 8, !dbg !529, !tbaa !130
  %eq18 = icmp eq i64 %arg_val17, 0, !dbg !529
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !529
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !529
  br i1 %cond20, label %then21, label %else22, !dbg !529

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %ai, align 8, !dbg !531
  %i.next = add i64 %i.cur, 1, !dbg !531
  store i64 %i.next, ptr %ai, align 8, !dbg !531
  br label %for.cond, !dbg !531

for.end:                                          ; preds = %for.cond
  %add = add i64 %call13, 1, !dbg !532
  %total = alloca i64, align 8, !dbg !532
  store i64 %add, ptr %total, align 8, !dbg !532
    #dbg_declare(ptr %total, !500, !DIExpression(), !533)
  %call31 = call i64 @abi_is_typed(), !dbg !532
  %ne = icmp ne i64 %call31, 0, !dbg !532
  %ne.i64 = zext i1 %ne to i64, !dbg !532
  %and.l = trunc i64 %ne.i64 to i1, !dbg !532
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !532

then21:                                           ; preds = %for.body
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !531, !tbaa !130
  %call25 = call i64 @codegen_target_ty_size(i64 %ctx24), !dbg !531
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !531
  store i64 %call26, ptr %arg_val, align 8, !dbg !531, !tbaa !130
  br label %merge23, !dbg !531

else22:                                           ; preds = %for.body
  br label %merge23, !dbg !531

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !531
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !531, !tbaa !130
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !531, !tbaa !130
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !531
  br label %for.inc, !dbg !531

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load i64, ptr %fn_name, align 8, !dbg !532, !tbaa !130
  %streq = call i64 @str_eq(i64 %fn_name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !532
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !532
  %strne = zext i1 %strne.cmp to i64, !dbg !532
  %and.r = trunc i64 %strne to i1, !dbg !532
  br label %and.merge, !dbg !532

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !532
  %cond33 = trunc i64 %and to i1, !dbg !532
  br i1 %cond33, label %then34, label %else35, !dbg !532

then34:                                           ; preds = %and.merge
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !534, !tbaa !130
  %fn_name38 = load i64, ptr %fn_name, align 8, !dbg !534, !tbaa !130
  %call39 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx37, i64 %fn_name38), !dbg !534
  %typed_fn_ty = alloca i64, align 8, !dbg !534
  store i64 %call39, ptr %typed_fn_ty, align 8, !dbg !534
    #dbg_declare(ptr %typed_fn_ty, !501, !DIExpression(), !535)
  %ne40 = icmp ne i64 %call39, 0, !dbg !534
  %ne.i6441 = zext i1 %ne40 to i64, !dbg !534
  %cond42 = trunc i64 %ne.i6441 to i1, !dbg !534
  br i1 %cond42, label %then43, label %else44, !dbg !534

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !536

merge36:                                          ; preds = %else35, %merge246
  %ifval260 = phi i64 [ %ifval259, %merge246 ], [ 0, %else35 ], !dbg !536
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !537, !tbaa !130
  %call262 = call i64 @codegen_target_ty_size(i64 %ctx261), !dbg !537
  %ctx263 = load i64, ptr %ctx, align 8, !dbg !537, !tbaa !130
  %call264 = call i64 @codegen_target_ty_size(i64 %ctx263), !dbg !537
  %call265 = call i64 @vela_make_fn_type_i64(i64 %call262, i64 %call264, i64 %add, i64 0), !dbg !537
  %fn_ty = alloca i64, align 8, !dbg !537
  store i64 %call265, ptr %fn_ty, align 8, !dbg !537
    #dbg_declare(ptr %fn_ty, !510, !DIExpression(), !538)
  %ctx266 = load i64, ptr %ctx, align 8, !dbg !539, !tbaa !130
  %s.ptr267 = inttoptr i64 %ctx266 to ptr, !dbg !539
  %field268 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr267, i32 0, i32 2, !dbg !539
  %builder269 = load i64, ptr %field268, align 8, !dbg !539
  %fn_val270 = load i64, ptr %fn_val, align 8, !dbg !539, !tbaa !130
  %arg_vals271 = load i64, ptr %arg_vals, align 8, !dbg !539, !tbaa !130
  %call272 = call i64 @vela_build_call(i64 %builder269, i64 %call265, i64 %fn_val270, i64 %arg_vals271, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !539
  ret i64 %call272, !dbg !539

then43:                                           ; preds = %then34
  %typed_args = alloca i64, align 8, !dbg !540
  %call46 = call i64 @List.new(), !dbg !540
  store i64 %call46, ptr %typed_args, align 8, !dbg !540, !tbaa !130
    #dbg_declare(ptr %typed_args, !502, !DIExpression(), !541)
  %ti = alloca i64, align 8, !dbg !542
  store i64 0, ptr %ti, align 8, !dbg !542
  br label %for.cond47, !dbg !542

else44:                                           ; preds = %then34
  br label %merge45, !dbg !543

merge45:                                          ; preds = %else44
  %fn_val240 = load i64, ptr %fn_val, align 8, !dbg !543, !tbaa !130
  %ne241 = icmp ne i64 %fn_val240, 0, !dbg !543
  %ne.i64242 = zext i1 %ne241 to i64, !dbg !543
  %cond243 = trunc i64 %ne.i64242 to i1, !dbg !543
  br i1 %cond243, label %then244, label %else245, !dbg !543

for.cond47:                                       ; preds = %for.inc49, %then43
  %i51 = load i64, ptr %ti, align 8, !dbg !542
  %cmp52 = icmp slt i64 %i51, %add, !dbg !542
  br i1 %cmp52, label %for.body48, label %for.end50, !dbg !542

for.body48:                                       ; preds = %for.cond47
  %ti53 = load i64, ptr %ti, align 8, !dbg !542, !tbaa !130
  %ge = icmp sge i64 %ti53, 10, !dbg !542
  %ge.i64 = zext i1 %ge to i64, !dbg !542
  %cond54 = trunc i64 %ge.i64 to i1, !dbg !542
  br i1 %cond54, label %then55, label %else56, !dbg !542

for.inc49:                                        ; preds = %merge57
  %i.cur194 = load i64, ptr %ti, align 8, !dbg !544
  %i.next195 = add i64 %i.cur194, 1, !dbg !544
  store i64 %i.next195, ptr %ti, align 8, !dbg !544
  br label %for.cond47, !dbg !544

for.end50:                                        ; preds = %for.cond47
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !545, !tbaa !130
  %fn_name197 = load i64, ptr %fn_name, align 8, !dbg !545, !tbaa !130
  %call198 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx196, i64 %fn_name197), !dbg !545
  %ret_type = alloca i64, align 8, !dbg !545
  store i64 %call198, ptr %ret_type, align 8, !dbg !545
    #dbg_declare(ptr %ret_type, !506, !DIExpression(), !546)
  %call_name = alloca i64, align 8, !dbg !547
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !547, !tbaa !130
    #dbg_declare(ptr %call_name, !507, !DIExpression(), !548)
  %streq199 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !547
  %or.l = trunc i64 %streq199 to i1, !dbg !547
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !547

then55:                                           ; preds = %for.body48
  %typed_args58 = load i64, ptr %typed_args, align 8, !dbg !542, !tbaa !130
  %arg_vals59 = load i64, ptr %arg_vals, align 8, !dbg !542, !tbaa !130
  %ti60 = load i64, ptr %ti, align 8, !dbg !542, !tbaa !130
  %idx61 = call i64 @List.__index(i64 %arg_vals59, i64 %ti60), !dbg !542
  %call62 = call i64 @List.push(i64 %typed_args58, i64 %idx61), !dbg !542
  br label %merge57, !dbg !542

else56:                                           ; preds = %for.body48
  %fn_name63 = load i64, ptr %fn_name, align 8, !dbg !549, !tbaa !130
  %ti64 = load i64, ptr %ti, align 8, !dbg !549, !tbaa !130
  %call65 = call i64 @digit_str(i64 %ti64), !dbg !549
  %call66 = call i64 @vela_str_concat3(i64 %fn_name63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), i64 %call65), !dbg !549
  %pkey = alloca i64, align 8, !dbg !549
  store i64 %call66, ptr %pkey, align 8, !dbg !549
    #dbg_declare(ptr %pkey, !503, !DIExpression(), !550)
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %call68 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx67, i64 %call66), !dbg !551
  %ptype = alloca i64, align 8, !dbg !551
  store i64 %call68, ptr %ptype, align 8, !dbg !551
    #dbg_declare(ptr %ptype, !504, !DIExpression(), !552)
  %streq69 = call i64 @str_eq(i64 %call68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !551
  %strne.cmp70 = icmp eq i64 %streq69, 0, !dbg !551
  %strne71 = zext i1 %strne.cmp70 to i64, !dbg !551
  %cond72 = trunc i64 %strne71 to i1, !dbg !551
  br i1 %cond72, label %then73, label %else74, !dbg !551

merge57:                                          ; preds = %merge75, %then55
  %ifval193 = phi i64 [ %call62, %then55 ], [ %ifval192, %merge75 ], !dbg !544
  br label %for.inc49, !dbg !544

then73:                                           ; preds = %else56
  %typed_args76 = load i64, ptr %typed_args, align 8, !dbg !551, !tbaa !130
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !551
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !551
  %builder = load i64, ptr %field79, align 8, !dbg !551
  %arg_vals80 = load i64, ptr %arg_vals, align 8, !dbg !551, !tbaa !130
  %ti81 = load i64, ptr %ti, align 8, !dbg !551, !tbaa !130
  %idx82 = call i64 @List.__index(i64 %arg_vals80, i64 %ti81), !dbg !551
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !551
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 6, !dbg !551
  %ty_i1 = load i64, ptr %field85, align 8, !dbg !551
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !551
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 7, !dbg !551
  %ty_i8 = load i64, ptr %field88, align 8, !dbg !551
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !551
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 8, !dbg !551
  %ty_i16 = load i64, ptr %field91, align 8, !dbg !551
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !551
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 9, !dbg !551
  %ty_i32 = load i64, ptr %field94, align 8, !dbg !551
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !551
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 10, !dbg !551
  %ty_i64 = load i64, ptr %field97, align 8, !dbg !551
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !551
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 12, !dbg !551
  %ty_f64 = load i64, ptr %field100, align 8, !dbg !551
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %s.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !551
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 13, !dbg !551
  %ty_ptr = load i64, ptr %field103, align 8, !dbg !551
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !130
  %call105 = call i64 @codegen_target_ptr_bits(i64 %ctx104), !dbg !551
  %call106 = call i64 @i64_to_typed_arg(i64 %builder, i64 %idx82, i64 %call68, i64 %ty_i1, i64 %ty_i8, i64 %ty_i16, i64 %ty_i32, i64 %ty_i64, i64 %ty_f64, i64 %ty_ptr, i64 %call105), !dbg !551
  %call107 = call i64 @List.push(i64 %typed_args76, i64 %call106), !dbg !551
  br label %merge75, !dbg !551

else74:                                           ; preds = %else56
  %ti108 = load i64, ptr %ti, align 8, !dbg !544, !tbaa !130
  %call109 = call i64 @vela_fn_type_get_param_type(i64 %call39, i64 %ti108), !dbg !544
  %param_ty = alloca i64, align 8, !dbg !544
  store i64 %call109, ptr %param_ty, align 8, !dbg !544
    #dbg_declare(ptr %param_ty, !505, !DIExpression(), !553)
  %ne110 = icmp ne i64 %call109, 0, !dbg !544
  %ne.i64111 = zext i1 %ne110 to i64, !dbg !544
  %and.l112 = trunc i64 %ne.i64111 to i1, !dbg !544
  br i1 %and.l112, label %and.rhs113, label %and.merge114, !dbg !544

merge75:                                          ; preds = %merge126, %then73
  %ifval192 = phi i64 [ %call107, %then73 ], [ %ifval191, %merge126 ], !dbg !544
  br label %merge57, !dbg !544

and.rhs113:                                       ; preds = %else74
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !544, !tbaa !130
  %s.ptr116 = inttoptr i64 %ctx115 to ptr, !dbg !544
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 13, !dbg !544
  %ty_ptr118 = load i64, ptr %field117, align 8, !dbg !544
  %eq119 = icmp eq i64 %call109, %ty_ptr118, !dbg !544
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !544
  %and.r121 = trunc i64 %eq.i64120 to i1, !dbg !544
  br label %and.merge114, !dbg !544

and.merge114:                                     ; preds = %and.rhs113, %else74
  %and122 = phi i64 [ 0, %else74 ], [ %eq.i64120, %and.rhs113 ], !dbg !544
  %cond123 = trunc i64 %and122 to i1, !dbg !544
  br i1 %cond123, label %then124, label %else125, !dbg !544

then124:                                          ; preds = %and.merge114
  %arg_vals127 = load i64, ptr %arg_vals, align 8, !dbg !544, !tbaa !130
  %ti128 = load i64, ptr %ti, align 8, !dbg !544, !tbaa !130
  %idx129 = call i64 @List.__index(i64 %arg_vals127, i64 %ti128), !dbg !544
  %call130 = call i64 @LLVMTypeOf(i64 %idx129), !dbg !544
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !544, !tbaa !130
  %s.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !544
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 13, !dbg !544
  %ty_ptr134 = load i64, ptr %field133, align 8, !dbg !544
  %eq135 = icmp eq i64 %call130, %ty_ptr134, !dbg !544
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !544
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !544
  br i1 %cond137, label %then138, label %else139, !dbg !544

else125:                                          ; preds = %and.merge114
  %typed_args186 = load i64, ptr %typed_args, align 8, !dbg !544, !tbaa !130
  %arg_vals187 = load i64, ptr %arg_vals, align 8, !dbg !544, !tbaa !130
  %ti188 = load i64, ptr %ti, align 8, !dbg !544, !tbaa !130
  %idx189 = call i64 @List.__index(i64 %arg_vals187, i64 %ti188), !dbg !544
  %call190 = call i64 @List.push(i64 %typed_args186, i64 %idx189), !dbg !544
  br label %merge126, !dbg !544

merge126:                                         ; preds = %else125, %merge140
  %ifval191 = phi i64 [ %ifval185, %merge140 ], [ %call190, %else125 ], !dbg !544
  br label %merge75, !dbg !544

then138:                                          ; preds = %then124
  %arg_vals141 = load i64, ptr %arg_vals, align 8, !dbg !544, !tbaa !130
  %ti142 = load i64, ptr %ti, align 8, !dbg !544, !tbaa !130
  %idx143 = call i64 @List.__index(i64 %arg_vals141, i64 %ti142), !dbg !544
  %call144 = call i64 @vela_is_addressable(i64 %idx143), !dbg !544
  %ne145 = icmp ne i64 %call144, 0, !dbg !544
  %ne.i64146 = zext i1 %ne145 to i64, !dbg !544
  %cond147 = trunc i64 %ne.i64146 to i1, !dbg !544
  br i1 %cond147, label %then148, label %else149, !dbg !544

else139:                                          ; preds = %then124
  %typed_args171 = load i64, ptr %typed_args, align 8, !dbg !544, !tbaa !130
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !544, !tbaa !130
  %s.ptr173 = inttoptr i64 %ctx172 to ptr, !dbg !544
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 2, !dbg !544
  %builder175 = load i64, ptr %field174, align 8, !dbg !544
  %arg_vals176 = load i64, ptr %arg_vals, align 8, !dbg !544, !tbaa !130
  %ti177 = load i64, ptr %ti, align 8, !dbg !544, !tbaa !130
  %idx178 = call i64 @List.__index(i64 %arg_vals176, i64 %ti177), !dbg !544
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !544, !tbaa !130
  %s.ptr180 = inttoptr i64 %ctx179 to ptr, !dbg !544
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 13, !dbg !544
  %ty_ptr182 = load i64, ptr %field181, align 8, !dbg !544
  %call183 = call i64 @LLVMBuildIntToPtr(i64 %builder175, i64 %idx178, i64 %ty_ptr182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !544
  %call184 = call i64 @List.push(i64 %typed_args171, i64 %call183), !dbg !544
  br label %merge140, !dbg !544

merge140:                                         ; preds = %else139, %merge150
  %ifval185 = phi i64 [ %ifval170, %merge150 ], [ %call184, %else139 ], !dbg !544
  br label %merge126, !dbg !544

then148:                                          ; preds = %then138
  %typed_args151 = load i64, ptr %typed_args, align 8, !dbg !544, !tbaa !130
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !544, !tbaa !130
  %s.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !544
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 2, !dbg !544
  %builder155 = load i64, ptr %field154, align 8, !dbg !544
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !544, !tbaa !130
  %s.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !544
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 13, !dbg !544
  %ty_ptr159 = load i64, ptr %field158, align 8, !dbg !544
  %arg_vals160 = load i64, ptr %arg_vals, align 8, !dbg !544, !tbaa !130
  %ti161 = load i64, ptr %ti, align 8, !dbg !544, !tbaa !130
  %idx162 = call i64 @List.__index(i64 %arg_vals160, i64 %ti161), !dbg !544
  %call163 = call i64 @LLVMBuildLoad2(i64 %builder155, i64 %ty_ptr159, i64 %idx162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !544
  %call164 = call i64 @List.push(i64 %typed_args151, i64 %call163), !dbg !544
  br label %merge150, !dbg !544

else149:                                          ; preds = %then138
  %typed_args165 = load i64, ptr %typed_args, align 8, !dbg !544, !tbaa !130
  %arg_vals166 = load i64, ptr %arg_vals, align 8, !dbg !544, !tbaa !130
  %ti167 = load i64, ptr %ti, align 8, !dbg !544, !tbaa !130
  %idx168 = call i64 @List.__index(i64 %arg_vals166, i64 %ti167), !dbg !544
  %call169 = call i64 @List.push(i64 %typed_args165, i64 %idx168), !dbg !544
  br label %merge150, !dbg !544

merge150:                                         ; preds = %else149, %then148
  %ifval170 = phi i64 [ %call164, %then148 ], [ %call169, %else149 ], !dbg !544
  br label %merge140, !dbg !544

or.rhs:                                           ; preds = %for.end50
  %streq200 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !547
  br label %or.merge, !dbg !547

or.merge:                                         ; preds = %or.rhs, %for.end50
  %or = phi i64 [ 1, %for.end50 ], [ %streq200, %or.rhs ], !dbg !547
  %cond201 = trunc i64 %or to i1, !dbg !547
  br i1 %cond201, label %then202, label %else203, !dbg !547

then202:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !554, !tbaa !130
  br label %merge204, !dbg !554

else203:                                          ; preds = %or.merge
  br label %merge204, !dbg !554

merge204:                                         ; preds = %else203, %then202
  %ifval205 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), %then202 ], [ 0, %else203 ], !dbg !554
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !555, !tbaa !130
  %s.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !555
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 2, !dbg !555
  %builder209 = load i64, ptr %field208, align 8, !dbg !555
  %fn_val210 = load i64, ptr %fn_val, align 8, !dbg !555, !tbaa !130
  %typed_args211 = load i64, ptr %typed_args, align 8, !dbg !555, !tbaa !130
  %call_name212 = load i64, ptr %call_name, align 8, !dbg !555, !tbaa !130
  %call213 = call i64 @vela_build_call(i64 %builder209, i64 %call39, i64 %fn_val210, i64 %typed_args211, i64 %call_name212), !dbg !555
  %raw = alloca i64, align 8, !dbg !555
  store i64 %call213, ptr %raw, align 8, !dbg !555
    #dbg_declare(ptr %raw, !508, !DIExpression(), !556)
  %streq214 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !555
  %or.l215 = trunc i64 %streq214 to i1, !dbg !555
  br i1 %or.l215, label %or.merge217, label %or.rhs216, !dbg !555

or.rhs216:                                        ; preds = %merge204
  %streq218 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !555
  br label %or.merge217, !dbg !555

or.merge217:                                      ; preds = %or.rhs216, %merge204
  %or219 = phi i64 [ 1, %merge204 ], [ %streq218, %or.rhs216 ], !dbg !555
  %cond220 = trunc i64 %or219 to i1, !dbg !555
  br i1 %cond220, label %then221, label %else222, !dbg !555

then221:                                          ; preds = %or.merge217
  %ctx224 = load i64, ptr %ctx, align 8, !dbg !557, !tbaa !130
  %call225 = call i64 @codegen_target_ty_size(i64 %ctx224), !dbg !557
  %call226 = call i64 @LLVMConstInt(i64 %call225, i64 0, i64 0), !dbg !557
  ret i64 %call226, !dbg !557

else222:                                          ; preds = %or.merge217
  br label %merge223, !dbg !557

merge223:                                         ; preds = %else222
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !543, !tbaa !130
  %s.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !543
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr228, i32 0, i32 2, !dbg !543
  %builder230 = load i64, ptr %field229, align 8, !dbg !543
  %ctx231 = load i64, ptr %ctx, align 8, !dbg !543, !tbaa !130
  %call232 = call i64 @codegen_target_ty_size(i64 %ctx231), !dbg !543
  %ctx233 = load i64, ptr %ctx, align 8, !dbg !543, !tbaa !130
  %s.ptr234 = inttoptr i64 %ctx233 to ptr, !dbg !543
  %field235 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr234, i32 0, i32 13, !dbg !543
  %ty_ptr236 = load i64, ptr %field235, align 8, !dbg !543
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !543, !tbaa !130
  %call238 = call i64 @codegen_target_ptr_bits(i64 %ctx237), !dbg !543
  %call239 = call i64 @typed_result_to_i64(i64 %builder230, i64 %call213, i64 %call198, i64 %call232, i64 %ty_ptr236, i64 %call238), !dbg !543
  ret i64 %call239, !dbg !543

then244:                                          ; preds = %merge45
  %fn_val247 = load i64, ptr %fn_val, align 8, !dbg !558, !tbaa !130
  %call248 = call i64 @LLVMGlobalGetValueType(i64 %fn_val247), !dbg !558
  %actual_fn_ty = alloca i64, align 8, !dbg !558
  store i64 %call248, ptr %actual_fn_ty, align 8, !dbg !558
    #dbg_declare(ptr %actual_fn_ty, !509, !DIExpression(), !559)
  %ne249 = icmp ne i64 %call248, 0, !dbg !558
  %ne.i64250 = zext i1 %ne249 to i64, !dbg !558
  %cond251 = trunc i64 %ne.i64250 to i1, !dbg !558
  br i1 %cond251, label %then252, label %else253, !dbg !558

else245:                                          ; preds = %merge45
  br label %merge246, !dbg !536

merge246:                                         ; preds = %else245, %merge254
  %ifval259 = phi i64 [ 0, %merge254 ], [ 0, %else245 ], !dbg !536
  br label %merge36, !dbg !536

then252:                                          ; preds = %then244
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !536, !tbaa !130
  %fn_val256 = load i64, ptr %fn_val, align 8, !dbg !536, !tbaa !130
  %arg_vals257 = load i64, ptr %arg_vals, align 8, !dbg !536, !tbaa !130
  %ref = load ptr, ptr %arg_vals, align 8, !dbg !536, !tbaa !439
  %call258 = call i64 @call_with_actual_fn_type(i64 %ctx255, i64 %fn_val256, i64 %call248, ptr %ref, i64 %add), !dbg !536
  ret i64 %call258, !dbg !536

else253:                                          ; preds = %then244
  br label %merge254, !dbg !536

merge254:                                         ; preds = %else253
  br label %merge246, !dbg !536
}

declare i64 @str_eq(i64, i64)

declare i64 @codegen_ident(i64, i64)

declare i64 @is_ptr_type(i64)

declare i64 @auto_declare_fn(i64, i64, i64)

declare i64 @guess_receiver_type(i64, i64, i64)

declare i64 @resolve_guessed_method(i64, i64, i64, i64)

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_method_call_expr(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !560 {
entry:
  %ctx = alloca i64, align 8, !dbg !539
  store i64 %0, ptr %ctx, align 8, !dbg !539
  %fn_val = alloca i64, align 8, !dbg !539
  store i64 %1, ptr %fn_val, align 8, !dbg !539
  %fn_name = alloca i64, align 8, !dbg !539
  store i64 %2, ptr %fn_name, align 8, !dbg !539
  %recv_expr = alloca i64, align 8, !dbg !539
  store i64 %3, ptr %recv_expr, align 8, !dbg !539
  %e = alloca i64, align 8, !dbg !539
  store i64 %4, ptr %e, align 8, !dbg !539
  %arg_vals = alloca i64, align 8, !dbg !578
  %call = call i64 @List.new(), !dbg !578
  store i64 %call, ptr %arg_vals, align 8, !dbg !578, !tbaa !130
    #dbg_declare(ptr %arg_vals, !562, !DIExpression(), !579)
  %recv_val = alloca i64, align 8, !dbg !580
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !580, !tbaa !130
  %recv_expr2 = load i64, ptr %recv_expr, align 8, !dbg !580, !tbaa !130
  %call3 = call i64 @codegen_expr(i64 %ctx1, i64 %recv_expr2), !dbg !580
  store i64 %call3, ptr %recv_val, align 8, !dbg !580, !tbaa !130
    #dbg_declare(ptr %recv_val, !563, !DIExpression(), !581)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !580, !tbaa !130
  %eq = icmp eq i64 %recv_val4, 0, !dbg !580
  %eq.i64 = zext i1 %eq to i64, !dbg !580
  %cond = trunc i64 %eq.i64 to i1, !dbg !580
  br i1 %cond, label %then, label %else, !dbg !580

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !582, !tbaa !130
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !582
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !582
  store i64 %call7, ptr %recv_val, align 8, !dbg !582, !tbaa !130
  br label %merge, !dbg !582

else:                                             ; preds = %entry
  br label %merge, !dbg !582

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !582
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !582, !tbaa !130
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !582, !tbaa !130
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !582
  %e11 = load i64, ptr %e, align 8, !dbg !583, !tbaa !130
  %s.ptr = inttoptr i64 %e11 to ptr, !dbg !583
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !583
  %args = load i64, ptr %field, align 8, !dbg !583
  %args12 = alloca i64, align 8, !dbg !583
  store i64 %args, ptr %args12, align 8, !dbg !583
    #dbg_declare(ptr %args12, !564, !DIExpression(), !584)
  %call13 = call i64 @List.len(i64 %args), !dbg !585
  %arg_count = alloca i64, align 8, !dbg !585
  store i64 %call13, ptr %arg_count, align 8, !dbg !585
    #dbg_declare(ptr %arg_count, !565, !DIExpression(), !586)
  %ai = alloca i64, align 8, !dbg !587
  store i64 0, ptr %ai, align 8, !dbg !587
  br label %for.cond, !dbg !587

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !587
  %cmp = icmp slt i64 %i, %call13, !dbg !587
  br i1 %cmp, label %for.body, label %for.end, !dbg !587

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !588
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !588, !tbaa !130
  %ai15 = load i64, ptr %ai, align 8, !dbg !588, !tbaa !130
  %idx = call i64 @List.__index(i64 %args, i64 %ai15), !dbg !588
  %call16 = call i64 @codegen_expr(i64 %ctx14, i64 %idx), !dbg !588
  store i64 %call16, ptr %arg_val, align 8, !dbg !588, !tbaa !130
    #dbg_declare(ptr %arg_val, !566, !DIExpression(), !589)
  %arg_val17 = load i64, ptr %arg_val, align 8, !dbg !588, !tbaa !130
  %eq18 = icmp eq i64 %arg_val17, 0, !dbg !588
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !588
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !588
  br i1 %cond20, label %then21, label %else22, !dbg !588

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %ai, align 8, !dbg !590
  %i.next = add i64 %i.cur, 1, !dbg !590
  store i64 %i.next, ptr %ai, align 8, !dbg !590
  br label %for.cond, !dbg !590

for.end:                                          ; preds = %for.cond
  %add = add i64 %call13, 1, !dbg !591
  %total = alloca i64, align 8, !dbg !591
  store i64 %add, ptr %total, align 8, !dbg !591
    #dbg_declare(ptr %total, !567, !DIExpression(), !592)
  %call31 = call i64 @abi_is_typed(), !dbg !591
  %ne = icmp ne i64 %call31, 0, !dbg !591
  %ne.i64 = zext i1 %ne to i64, !dbg !591
  %and.l = trunc i64 %ne.i64 to i1, !dbg !591
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !591

then21:                                           ; preds = %for.body
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !590, !tbaa !130
  %call25 = call i64 @codegen_target_ty_size(i64 %ctx24), !dbg !590
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !590
  store i64 %call26, ptr %arg_val, align 8, !dbg !590, !tbaa !130
  br label %merge23, !dbg !590

else22:                                           ; preds = %for.body
  br label %merge23, !dbg !590

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !590
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !590, !tbaa !130
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !590, !tbaa !130
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !590
  br label %for.inc, !dbg !590

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load i64, ptr %fn_name, align 8, !dbg !591, !tbaa !130
  %streq = call i64 @str_eq(i64 %fn_name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !591
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !591
  %strne = zext i1 %strne.cmp to i64, !dbg !591
  %and.r = trunc i64 %strne to i1, !dbg !591
  br label %and.merge, !dbg !591

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !591
  %cond33 = trunc i64 %and to i1, !dbg !591
  br i1 %cond33, label %then34, label %else35, !dbg !591

then34:                                           ; preds = %and.merge
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !593, !tbaa !130
  %fn_name38 = load i64, ptr %fn_name, align 8, !dbg !593, !tbaa !130
  %call39 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx37, i64 %fn_name38), !dbg !593
  %typed_fn_ty = alloca i64, align 8, !dbg !593
  store i64 %call39, ptr %typed_fn_ty, align 8, !dbg !593
    #dbg_declare(ptr %typed_fn_ty, !568, !DIExpression(), !594)
  %ne40 = icmp ne i64 %call39, 0, !dbg !593
  %ne.i6441 = zext i1 %ne40 to i64, !dbg !593
  %cond42 = trunc i64 %ne.i6441 to i1, !dbg !593
  br i1 %cond42, label %then43, label %else44, !dbg !593

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !595

merge36:                                          ; preds = %else35, %merge246
  %ifval260 = phi i64 [ %ifval259, %merge246 ], [ 0, %else35 ], !dbg !595
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !596, !tbaa !130
  %call262 = call i64 @codegen_target_ty_size(i64 %ctx261), !dbg !596
  %ctx263 = load i64, ptr %ctx, align 8, !dbg !596, !tbaa !130
  %call264 = call i64 @codegen_target_ty_size(i64 %ctx263), !dbg !596
  %call265 = call i64 @vela_make_fn_type_i64(i64 %call262, i64 %call264, i64 %add, i64 0), !dbg !596
  %fn_ty = alloca i64, align 8, !dbg !596
  store i64 %call265, ptr %fn_ty, align 8, !dbg !596
    #dbg_declare(ptr %fn_ty, !577, !DIExpression(), !597)
  %ctx266 = load i64, ptr %ctx, align 8, !dbg !598, !tbaa !130
  %s.ptr267 = inttoptr i64 %ctx266 to ptr, !dbg !598
  %field268 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr267, i32 0, i32 2, !dbg !598
  %builder269 = load i64, ptr %field268, align 8, !dbg !598
  %fn_val270 = load i64, ptr %fn_val, align 8, !dbg !598, !tbaa !130
  %arg_vals271 = load i64, ptr %arg_vals, align 8, !dbg !598, !tbaa !130
  %call272 = call i64 @vela_build_call(i64 %builder269, i64 %call265, i64 %fn_val270, i64 %arg_vals271, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !598
  ret i64 %call272, !dbg !598

then43:                                           ; preds = %then34
  %typed_args = alloca i64, align 8, !dbg !599
  %call46 = call i64 @List.new(), !dbg !599
  store i64 %call46, ptr %typed_args, align 8, !dbg !599, !tbaa !130
    #dbg_declare(ptr %typed_args, !569, !DIExpression(), !600)
  %ti = alloca i64, align 8, !dbg !601
  store i64 0, ptr %ti, align 8, !dbg !601
  br label %for.cond47, !dbg !601

else44:                                           ; preds = %then34
  br label %merge45, !dbg !602

merge45:                                          ; preds = %else44
  %fn_val240 = load i64, ptr %fn_val, align 8, !dbg !602, !tbaa !130
  %ne241 = icmp ne i64 %fn_val240, 0, !dbg !602
  %ne.i64242 = zext i1 %ne241 to i64, !dbg !602
  %cond243 = trunc i64 %ne.i64242 to i1, !dbg !602
  br i1 %cond243, label %then244, label %else245, !dbg !602

for.cond47:                                       ; preds = %for.inc49, %then43
  %i51 = load i64, ptr %ti, align 8, !dbg !601
  %cmp52 = icmp slt i64 %i51, %add, !dbg !601
  br i1 %cmp52, label %for.body48, label %for.end50, !dbg !601

for.body48:                                       ; preds = %for.cond47
  %ti53 = load i64, ptr %ti, align 8, !dbg !601, !tbaa !130
  %ge = icmp sge i64 %ti53, 10, !dbg !601
  %ge.i64 = zext i1 %ge to i64, !dbg !601
  %cond54 = trunc i64 %ge.i64 to i1, !dbg !601
  br i1 %cond54, label %then55, label %else56, !dbg !601

for.inc49:                                        ; preds = %merge57
  %i.cur194 = load i64, ptr %ti, align 8, !dbg !603
  %i.next195 = add i64 %i.cur194, 1, !dbg !603
  store i64 %i.next195, ptr %ti, align 8, !dbg !603
  br label %for.cond47, !dbg !603

for.end50:                                        ; preds = %for.cond47
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !604, !tbaa !130
  %fn_name197 = load i64, ptr %fn_name, align 8, !dbg !604, !tbaa !130
  %call198 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx196, i64 %fn_name197), !dbg !604
  %ret_type = alloca i64, align 8, !dbg !604
  store i64 %call198, ptr %ret_type, align 8, !dbg !604
    #dbg_declare(ptr %ret_type, !573, !DIExpression(), !605)
  %call_name = alloca i64, align 8, !dbg !606
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !606, !tbaa !130
    #dbg_declare(ptr %call_name, !574, !DIExpression(), !607)
  %streq199 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !606
  %or.l = trunc i64 %streq199 to i1, !dbg !606
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !606

then55:                                           ; preds = %for.body48
  %typed_args58 = load i64, ptr %typed_args, align 8, !dbg !601, !tbaa !130
  %arg_vals59 = load i64, ptr %arg_vals, align 8, !dbg !601, !tbaa !130
  %ti60 = load i64, ptr %ti, align 8, !dbg !601, !tbaa !130
  %idx61 = call i64 @List.__index(i64 %arg_vals59, i64 %ti60), !dbg !601
  %call62 = call i64 @List.push(i64 %typed_args58, i64 %idx61), !dbg !601
  br label %merge57, !dbg !601

else56:                                           ; preds = %for.body48
  %fn_name63 = load i64, ptr %fn_name, align 8, !dbg !608, !tbaa !130
  %ti64 = load i64, ptr %ti, align 8, !dbg !608, !tbaa !130
  %call65 = call i64 @digit_str(i64 %ti64), !dbg !608
  %call66 = call i64 @vela_str_concat3(i64 %fn_name63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), i64 %call65), !dbg !608
  %pkey = alloca i64, align 8, !dbg !608
  store i64 %call66, ptr %pkey, align 8, !dbg !608
    #dbg_declare(ptr %pkey, !570, !DIExpression(), !609)
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %call68 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx67, i64 %call66), !dbg !610
  %ptype = alloca i64, align 8, !dbg !610
  store i64 %call68, ptr %ptype, align 8, !dbg !610
    #dbg_declare(ptr %ptype, !571, !DIExpression(), !611)
  %streq69 = call i64 @str_eq(i64 %call68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !610
  %strne.cmp70 = icmp eq i64 %streq69, 0, !dbg !610
  %strne71 = zext i1 %strne.cmp70 to i64, !dbg !610
  %cond72 = trunc i64 %strne71 to i1, !dbg !610
  br i1 %cond72, label %then73, label %else74, !dbg !610

merge57:                                          ; preds = %merge75, %then55
  %ifval193 = phi i64 [ %call62, %then55 ], [ %ifval192, %merge75 ], !dbg !603
  br label %for.inc49, !dbg !603

then73:                                           ; preds = %else56
  %typed_args76 = load i64, ptr %typed_args, align 8, !dbg !610, !tbaa !130
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !610
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !610
  %builder = load i64, ptr %field79, align 8, !dbg !610
  %arg_vals80 = load i64, ptr %arg_vals, align 8, !dbg !610, !tbaa !130
  %ti81 = load i64, ptr %ti, align 8, !dbg !610, !tbaa !130
  %idx82 = call i64 @List.__index(i64 %arg_vals80, i64 %ti81), !dbg !610
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !610
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 6, !dbg !610
  %ty_i1 = load i64, ptr %field85, align 8, !dbg !610
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !610
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 7, !dbg !610
  %ty_i8 = load i64, ptr %field88, align 8, !dbg !610
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !610
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 8, !dbg !610
  %ty_i16 = load i64, ptr %field91, align 8, !dbg !610
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !610
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 9, !dbg !610
  %ty_i32 = load i64, ptr %field94, align 8, !dbg !610
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !610
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 10, !dbg !610
  %ty_i64 = load i64, ptr %field97, align 8, !dbg !610
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !610
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 12, !dbg !610
  %ty_f64 = load i64, ptr %field100, align 8, !dbg !610
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %s.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !610
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 13, !dbg !610
  %ty_ptr = load i64, ptr %field103, align 8, !dbg !610
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !130
  %call105 = call i64 @codegen_target_ptr_bits(i64 %ctx104), !dbg !610
  %call106 = call i64 @i64_to_typed_arg(i64 %builder, i64 %idx82, i64 %call68, i64 %ty_i1, i64 %ty_i8, i64 %ty_i16, i64 %ty_i32, i64 %ty_i64, i64 %ty_f64, i64 %ty_ptr, i64 %call105), !dbg !610
  %call107 = call i64 @List.push(i64 %typed_args76, i64 %call106), !dbg !610
  br label %merge75, !dbg !610

else74:                                           ; preds = %else56
  %ti108 = load i64, ptr %ti, align 8, !dbg !603, !tbaa !130
  %call109 = call i64 @vela_fn_type_get_param_type(i64 %call39, i64 %ti108), !dbg !603
  %param_ty = alloca i64, align 8, !dbg !603
  store i64 %call109, ptr %param_ty, align 8, !dbg !603
    #dbg_declare(ptr %param_ty, !572, !DIExpression(), !612)
  %ne110 = icmp ne i64 %call109, 0, !dbg !603
  %ne.i64111 = zext i1 %ne110 to i64, !dbg !603
  %and.l112 = trunc i64 %ne.i64111 to i1, !dbg !603
  br i1 %and.l112, label %and.rhs113, label %and.merge114, !dbg !603

merge75:                                          ; preds = %merge126, %then73
  %ifval192 = phi i64 [ %call107, %then73 ], [ %ifval191, %merge126 ], !dbg !603
  br label %merge57, !dbg !603

and.rhs113:                                       ; preds = %else74
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !603, !tbaa !130
  %s.ptr116 = inttoptr i64 %ctx115 to ptr, !dbg !603
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 13, !dbg !603
  %ty_ptr118 = load i64, ptr %field117, align 8, !dbg !603
  %eq119 = icmp eq i64 %call109, %ty_ptr118, !dbg !603
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !603
  %and.r121 = trunc i64 %eq.i64120 to i1, !dbg !603
  br label %and.merge114, !dbg !603

and.merge114:                                     ; preds = %and.rhs113, %else74
  %and122 = phi i64 [ 0, %else74 ], [ %eq.i64120, %and.rhs113 ], !dbg !603
  %cond123 = trunc i64 %and122 to i1, !dbg !603
  br i1 %cond123, label %then124, label %else125, !dbg !603

then124:                                          ; preds = %and.merge114
  %arg_vals127 = load i64, ptr %arg_vals, align 8, !dbg !603, !tbaa !130
  %ti128 = load i64, ptr %ti, align 8, !dbg !603, !tbaa !130
  %idx129 = call i64 @List.__index(i64 %arg_vals127, i64 %ti128), !dbg !603
  %call130 = call i64 @LLVMTypeOf(i64 %idx129), !dbg !603
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !603, !tbaa !130
  %s.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !603
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 13, !dbg !603
  %ty_ptr134 = load i64, ptr %field133, align 8, !dbg !603
  %eq135 = icmp eq i64 %call130, %ty_ptr134, !dbg !603
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !603
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !603
  br i1 %cond137, label %then138, label %else139, !dbg !603

else125:                                          ; preds = %and.merge114
  %typed_args186 = load i64, ptr %typed_args, align 8, !dbg !603, !tbaa !130
  %arg_vals187 = load i64, ptr %arg_vals, align 8, !dbg !603, !tbaa !130
  %ti188 = load i64, ptr %ti, align 8, !dbg !603, !tbaa !130
  %idx189 = call i64 @List.__index(i64 %arg_vals187, i64 %ti188), !dbg !603
  %call190 = call i64 @List.push(i64 %typed_args186, i64 %idx189), !dbg !603
  br label %merge126, !dbg !603

merge126:                                         ; preds = %else125, %merge140
  %ifval191 = phi i64 [ %ifval185, %merge140 ], [ %call190, %else125 ], !dbg !603
  br label %merge75, !dbg !603

then138:                                          ; preds = %then124
  %arg_vals141 = load i64, ptr %arg_vals, align 8, !dbg !603, !tbaa !130
  %ti142 = load i64, ptr %ti, align 8, !dbg !603, !tbaa !130
  %idx143 = call i64 @List.__index(i64 %arg_vals141, i64 %ti142), !dbg !603
  %call144 = call i64 @vela_is_addressable(i64 %idx143), !dbg !603
  %ne145 = icmp ne i64 %call144, 0, !dbg !603
  %ne.i64146 = zext i1 %ne145 to i64, !dbg !603
  %cond147 = trunc i64 %ne.i64146 to i1, !dbg !603
  br i1 %cond147, label %then148, label %else149, !dbg !603

else139:                                          ; preds = %then124
  %typed_args171 = load i64, ptr %typed_args, align 8, !dbg !603, !tbaa !130
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !603, !tbaa !130
  %s.ptr173 = inttoptr i64 %ctx172 to ptr, !dbg !603
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 2, !dbg !603
  %builder175 = load i64, ptr %field174, align 8, !dbg !603
  %arg_vals176 = load i64, ptr %arg_vals, align 8, !dbg !603, !tbaa !130
  %ti177 = load i64, ptr %ti, align 8, !dbg !603, !tbaa !130
  %idx178 = call i64 @List.__index(i64 %arg_vals176, i64 %ti177), !dbg !603
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !603, !tbaa !130
  %s.ptr180 = inttoptr i64 %ctx179 to ptr, !dbg !603
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 13, !dbg !603
  %ty_ptr182 = load i64, ptr %field181, align 8, !dbg !603
  %call183 = call i64 @LLVMBuildIntToPtr(i64 %builder175, i64 %idx178, i64 %ty_ptr182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !603
  %call184 = call i64 @List.push(i64 %typed_args171, i64 %call183), !dbg !603
  br label %merge140, !dbg !603

merge140:                                         ; preds = %else139, %merge150
  %ifval185 = phi i64 [ %ifval170, %merge150 ], [ %call184, %else139 ], !dbg !603
  br label %merge126, !dbg !603

then148:                                          ; preds = %then138
  %typed_args151 = load i64, ptr %typed_args, align 8, !dbg !603, !tbaa !130
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !603, !tbaa !130
  %s.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !603
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 2, !dbg !603
  %builder155 = load i64, ptr %field154, align 8, !dbg !603
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !603, !tbaa !130
  %s.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !603
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 13, !dbg !603
  %ty_ptr159 = load i64, ptr %field158, align 8, !dbg !603
  %arg_vals160 = load i64, ptr %arg_vals, align 8, !dbg !603, !tbaa !130
  %ti161 = load i64, ptr %ti, align 8, !dbg !603, !tbaa !130
  %idx162 = call i64 @List.__index(i64 %arg_vals160, i64 %ti161), !dbg !603
  %call163 = call i64 @LLVMBuildLoad2(i64 %builder155, i64 %ty_ptr159, i64 %idx162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !603
  %call164 = call i64 @List.push(i64 %typed_args151, i64 %call163), !dbg !603
  br label %merge150, !dbg !603

else149:                                          ; preds = %then138
  %typed_args165 = load i64, ptr %typed_args, align 8, !dbg !603, !tbaa !130
  %arg_vals166 = load i64, ptr %arg_vals, align 8, !dbg !603, !tbaa !130
  %ti167 = load i64, ptr %ti, align 8, !dbg !603, !tbaa !130
  %idx168 = call i64 @List.__index(i64 %arg_vals166, i64 %ti167), !dbg !603
  %call169 = call i64 @List.push(i64 %typed_args165, i64 %idx168), !dbg !603
  br label %merge150, !dbg !603

merge150:                                         ; preds = %else149, %then148
  %ifval170 = phi i64 [ %call164, %then148 ], [ %call169, %else149 ], !dbg !603
  br label %merge140, !dbg !603

or.rhs:                                           ; preds = %for.end50
  %streq200 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !606
  br label %or.merge, !dbg !606

or.merge:                                         ; preds = %or.rhs, %for.end50
  %or = phi i64 [ 1, %for.end50 ], [ %streq200, %or.rhs ], !dbg !606
  %cond201 = trunc i64 %or to i1, !dbg !606
  br i1 %cond201, label %then202, label %else203, !dbg !606

then202:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !613, !tbaa !130
  br label %merge204, !dbg !613

else203:                                          ; preds = %or.merge
  br label %merge204, !dbg !613

merge204:                                         ; preds = %else203, %then202
  %ifval205 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), %then202 ], [ 0, %else203 ], !dbg !613
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !614, !tbaa !130
  %s.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !614
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 2, !dbg !614
  %builder209 = load i64, ptr %field208, align 8, !dbg !614
  %fn_val210 = load i64, ptr %fn_val, align 8, !dbg !614, !tbaa !130
  %typed_args211 = load i64, ptr %typed_args, align 8, !dbg !614, !tbaa !130
  %call_name212 = load i64, ptr %call_name, align 8, !dbg !614, !tbaa !130
  %call213 = call i64 @vela_build_call(i64 %builder209, i64 %call39, i64 %fn_val210, i64 %typed_args211, i64 %call_name212), !dbg !614
  %raw = alloca i64, align 8, !dbg !614
  store i64 %call213, ptr %raw, align 8, !dbg !614
    #dbg_declare(ptr %raw, !575, !DIExpression(), !615)
  %streq214 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !614
  %or.l215 = trunc i64 %streq214 to i1, !dbg !614
  br i1 %or.l215, label %or.merge217, label %or.rhs216, !dbg !614

or.rhs216:                                        ; preds = %merge204
  %streq218 = call i64 @str_eq(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !614
  br label %or.merge217, !dbg !614

or.merge217:                                      ; preds = %or.rhs216, %merge204
  %or219 = phi i64 [ 1, %merge204 ], [ %streq218, %or.rhs216 ], !dbg !614
  %cond220 = trunc i64 %or219 to i1, !dbg !614
  br i1 %cond220, label %then221, label %else222, !dbg !614

then221:                                          ; preds = %or.merge217
  %ctx224 = load i64, ptr %ctx, align 8, !dbg !616, !tbaa !130
  %call225 = call i64 @codegen_target_ty_size(i64 %ctx224), !dbg !616
  %call226 = call i64 @LLVMConstInt(i64 %call225, i64 0, i64 0), !dbg !616
  ret i64 %call226, !dbg !616

else222:                                          ; preds = %or.merge217
  br label %merge223, !dbg !616

merge223:                                         ; preds = %else222
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !602, !tbaa !130
  %s.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !602
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr228, i32 0, i32 2, !dbg !602
  %builder230 = load i64, ptr %field229, align 8, !dbg !602
  %ctx231 = load i64, ptr %ctx, align 8, !dbg !602, !tbaa !130
  %call232 = call i64 @codegen_target_ty_size(i64 %ctx231), !dbg !602
  %ctx233 = load i64, ptr %ctx, align 8, !dbg !602, !tbaa !130
  %s.ptr234 = inttoptr i64 %ctx233 to ptr, !dbg !602
  %field235 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr234, i32 0, i32 13, !dbg !602
  %ty_ptr236 = load i64, ptr %field235, align 8, !dbg !602
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !602, !tbaa !130
  %call238 = call i64 @codegen_target_ptr_bits(i64 %ctx237), !dbg !602
  %call239 = call i64 @typed_result_to_i64(i64 %builder230, i64 %call213, i64 %call198, i64 %call232, i64 %ty_ptr236, i64 %call238), !dbg !602
  ret i64 %call239, !dbg !602

then244:                                          ; preds = %merge45
  %fn_val247 = load i64, ptr %fn_val, align 8, !dbg !617, !tbaa !130
  %call248 = call i64 @LLVMGlobalGetValueType(i64 %fn_val247), !dbg !617
  %actual_fn_ty = alloca i64, align 8, !dbg !617
  store i64 %call248, ptr %actual_fn_ty, align 8, !dbg !617
    #dbg_declare(ptr %actual_fn_ty, !576, !DIExpression(), !618)
  %ne249 = icmp ne i64 %call248, 0, !dbg !617
  %ne.i64250 = zext i1 %ne249 to i64, !dbg !617
  %cond251 = trunc i64 %ne.i64250 to i1, !dbg !617
  br i1 %cond251, label %then252, label %else253, !dbg !617

else245:                                          ; preds = %merge45
  br label %merge246, !dbg !595

merge246:                                         ; preds = %else245, %merge254
  %ifval259 = phi i64 [ 0, %merge254 ], [ 0, %else245 ], !dbg !595
  br label %merge36, !dbg !595

then252:                                          ; preds = %then244
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !595, !tbaa !130
  %fn_val256 = load i64, ptr %fn_val, align 8, !dbg !595, !tbaa !130
  %arg_vals257 = load i64, ptr %arg_vals, align 8, !dbg !595, !tbaa !130
  %ref = load ptr, ptr %arg_vals, align 8, !dbg !595, !tbaa !439
  %call258 = call i64 @call_with_actual_fn_type(i64 %ctx255, i64 %fn_val256, i64 %call248, ptr %ref, i64 %add), !dbg !595
  ret i64 %call258, !dbg !595

else253:                                          ; preds = %then244
  br label %merge254, !dbg !595

merge254:                                         ; preds = %else253
  br label %merge246, !dbg !595
}

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define i64 @call_with_actual_fn_type(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !512 {
entry:
  %ctx = alloca i64, align 8, !dbg !472
  store i64 %0, ptr %ctx, align 8, !dbg !472
  %fn_val = alloca i64, align 8, !dbg !472
  store i64 %1, ptr %fn_val, align 8, !dbg !472
  %actual_fn_ty = alloca i64, align 8, !dbg !472
  store i64 %2, ptr %actual_fn_ty, align 8, !dbg !472
  %arg_vals = alloca i64, align 8, !dbg !472
  store i64 %3, ptr %arg_vals, align 8, !dbg !472
  %total = alloca i64, align 8, !dbg !472
  store i64 %4, ptr %total, align 8, !dbg !472
  %typed_args = alloca i64, align 8, !dbg !619
  %call = call i64 @List.new(), !dbg !619
  store i64 %call, ptr %typed_args, align 8, !dbg !619, !tbaa !130
    #dbg_declare(ptr %typed_args, !514, !DIExpression(), !620)
  %total1 = load i64, ptr %total, align 8, !dbg !621, !tbaa !130
  %ti = alloca i64, align 8, !dbg !621
  store i64 0, ptr %ti, align 8, !dbg !621
  br label %for.cond, !dbg !621

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ti, align 8, !dbg !621
  %cmp = icmp slt i64 %i, %total1, !dbg !621
  br i1 %cmp, label %for.body, label %for.end, !dbg !621

for.body:                                         ; preds = %for.cond
  %actual_fn_ty2 = load i64, ptr %actual_fn_ty, align 8, !dbg !622, !tbaa !130
  %ti3 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %call4 = call i64 @vela_fn_type_get_param_type(i64 %actual_fn_ty2, i64 %ti3), !dbg !622
  %param_ty = alloca i64, align 8, !dbg !622
  store i64 %call4, ptr %param_ty, align 8, !dbg !622
    #dbg_declare(ptr %param_ty, !515, !DIExpression(), !623)
  %eq = icmp eq i64 %call4, 0, !dbg !622
  %eq.i64 = zext i1 %eq to i64, !dbg !622
  %cond = trunc i64 %eq.i64 to i1, !dbg !622
  br i1 %cond, label %then, label %else, !dbg !622

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ti, align 8, !dbg !622
  %i.next = add i64 %i.cur, 1, !dbg !622
  store i64 %i.next, ptr %ti, align 8, !dbg !622
  br label %for.cond, !dbg !622

for.end:                                          ; preds = %for.cond
  %actual_fn_ty174 = load i64, ptr %actual_fn_ty, align 8, !dbg !624, !tbaa !130
  %call175 = call i64 @LLVMGetReturnType(i64 %actual_fn_ty174), !dbg !624
  %actual_ret_ty = alloca i64, align 8, !dbg !624
  store i64 %call175, ptr %actual_ret_ty, align 8, !dbg !624
    #dbg_declare(ptr %actual_ret_ty, !516, !DIExpression(), !625)
  %call_name = alloca i64, align 8, !dbg !626
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !626, !tbaa !130
    #dbg_declare(ptr %call_name, !517, !DIExpression(), !627)
  %ctx176 = load i64, ptr %ctx, align 8, !dbg !626, !tbaa !130
  %s.ptr177 = inttoptr i64 %ctx176 to ptr, !dbg !626
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 5, !dbg !626
  %ty_void = load i64, ptr %field178, align 8, !dbg !626
  %eq179 = icmp eq i64 %call175, %ty_void, !dbg !626
  %eq.i64180 = zext i1 %eq179 to i64, !dbg !626
  %cond181 = trunc i64 %eq.i64180 to i1, !dbg !626
  br i1 %cond181, label %then182, label %else183, !dbg !626

then:                                             ; preds = %for.body
  %typed_args5 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %arg_vals6 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti7 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget = call i64 @__typed_list_get_8(i64 %arg_vals6, i64 %ti7), !dbg !622
  %call8 = call i64 @List.push(i64 %typed_args5, i64 %tget), !dbg !622
  br label %merge, !dbg !622

else:                                             ; preds = %for.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr = inttoptr i64 %ctx9 to ptr, !dbg !622
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !622
  %ty_ptr = load i64, ptr %field, align 8, !dbg !622
  %eq10 = icmp eq i64 %call4, %ty_ptr, !dbg !622
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !622
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !622
  br i1 %cond12, label %then13, label %else14, !dbg !622

merge:                                            ; preds = %merge15, %then
  %ifval173 = phi i64 [ %call8, %then ], [ %ifval172, %merge15 ], !dbg !622
  br label %for.inc, !dbg !622

then13:                                           ; preds = %else
  %arg_vals16 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti17 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget18 = call i64 @__typed_list_get_8(i64 %arg_vals16, i64 %ti17), !dbg !622
  %call19 = call i64 @LLVMTypeOf(i64 %tget18), !dbg !622
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !622
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 13, !dbg !622
  %ty_ptr23 = load i64, ptr %field22, align 8, !dbg !622
  %eq24 = icmp eq i64 %call19, %ty_ptr23, !dbg !622
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !622
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !622
  br i1 %cond26, label %then27, label %else28, !dbg !622

else14:                                           ; preds = %else
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !622
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 9, !dbg !622
  %ty_i32 = load i64, ptr %field73, align 8, !dbg !622
  %eq74 = icmp eq i64 %call4, %ty_i32, !dbg !622
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !622
  %cond76 = trunc i64 %eq.i6475 to i1, !dbg !622
  br i1 %cond76, label %then77, label %else78, !dbg !622

merge15:                                          ; preds = %merge79, %merge29
  %ifval172 = phi i64 [ %ifval70, %merge29 ], [ %ifval171, %merge79 ], !dbg !622
  br label %merge, !dbg !622

then27:                                           ; preds = %then13
  %arg_vals30 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti31 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget32 = call i64 @__typed_list_get_8(i64 %arg_vals30, i64 %ti31), !dbg !622
  %call33 = call i64 @vela_is_addressable(i64 %tget32), !dbg !622
  %ne = icmp ne i64 %call33, 0, !dbg !622
  %ne.i64 = zext i1 %ne to i64, !dbg !622
  %cond34 = trunc i64 %ne.i64 to i1, !dbg !622
  br i1 %cond34, label %then35, label %else36, !dbg !622

else28:                                           ; preds = %then13
  %typed_args56 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !622
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !622
  %builder60 = load i64, ptr %field59, align 8, !dbg !622
  %arg_vals61 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti62 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget63 = call i64 @__typed_list_get_8(i64 %arg_vals61, i64 %ti62), !dbg !622
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !622
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 13, !dbg !622
  %ty_ptr67 = load i64, ptr %field66, align 8, !dbg !622
  %call68 = call i64 @LLVMBuildIntToPtr(i64 %builder60, i64 %tget63, i64 %ty_ptr67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !622
  %call69 = call i64 @List.push(i64 %typed_args56, i64 %call68), !dbg !622
  br label %merge29, !dbg !622

merge29:                                          ; preds = %else28, %merge37
  %ifval70 = phi i64 [ %ifval, %merge37 ], [ %call69, %else28 ], !dbg !622
  br label %merge15, !dbg !622

then35:                                           ; preds = %then27
  %typed_args38 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !622
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !622
  %builder = load i64, ptr %field41, align 8, !dbg !622
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !622
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 13, !dbg !622
  %ty_ptr45 = load i64, ptr %field44, align 8, !dbg !622
  %arg_vals46 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti47 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget48 = call i64 @__typed_list_get_8(i64 %arg_vals46, i64 %ti47), !dbg !622
  %call49 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_ptr45, i64 %tget48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !622
  %call50 = call i64 @List.push(i64 %typed_args38, i64 %call49), !dbg !622
  br label %merge37, !dbg !622

else36:                                           ; preds = %then27
  %typed_args51 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %arg_vals52 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti53 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget54 = call i64 @__typed_list_get_8(i64 %arg_vals52, i64 %ti53), !dbg !622
  %call55 = call i64 @List.push(i64 %typed_args51, i64 %tget54), !dbg !622
  br label %merge37, !dbg !622

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call50, %then35 ], [ %call55, %else36 ], !dbg !622
  br label %merge29, !dbg !622

then77:                                           ; preds = %else14
  %typed_args80 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !622
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 2, !dbg !622
  %builder84 = load i64, ptr %field83, align 8, !dbg !622
  %arg_vals85 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti86 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget87 = call i64 @__typed_list_get_8(i64 %arg_vals85, i64 %ti86), !dbg !622
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !622
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 9, !dbg !622
  %ty_i3291 = load i64, ptr %field90, align 8, !dbg !622
  %call92 = call i64 @LLVMBuildTrunc(i64 %builder84, i64 %tget87, i64 %ty_i3291, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !622
  %call93 = call i64 @List.push(i64 %typed_args80, i64 %call92), !dbg !622
  br label %merge79, !dbg !622

else78:                                           ; preds = %else14
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !622
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 8, !dbg !622
  %ty_i16 = load i64, ptr %field96, align 8, !dbg !622
  %eq97 = icmp eq i64 %call4, %ty_i16, !dbg !622
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !622
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !622
  br i1 %cond99, label %then100, label %else101, !dbg !622

merge79:                                          ; preds = %merge102, %then77
  %ifval171 = phi i64 [ %call93, %then77 ], [ %ifval170, %merge102 ], !dbg !622
  br label %merge15, !dbg !622

then100:                                          ; preds = %else78
  %typed_args103 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !622
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !622
  %builder107 = load i64, ptr %field106, align 8, !dbg !622
  %arg_vals108 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti109 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget110 = call i64 @__typed_list_get_8(i64 %arg_vals108, i64 %ti109), !dbg !622
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !622
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 8, !dbg !622
  %ty_i16114 = load i64, ptr %field113, align 8, !dbg !622
  %call115 = call i64 @LLVMBuildTrunc(i64 %builder107, i64 %tget110, i64 %ty_i16114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !622
  %call116 = call i64 @List.push(i64 %typed_args103, i64 %call115), !dbg !622
  br label %merge102, !dbg !622

else101:                                          ; preds = %else78
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !622
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 7, !dbg !622
  %ty_i8 = load i64, ptr %field119, align 8, !dbg !622
  %eq120 = icmp eq i64 %call4, %ty_i8, !dbg !622
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !622
  %cond122 = trunc i64 %eq.i64121 to i1, !dbg !622
  br i1 %cond122, label %then123, label %else124, !dbg !622

merge102:                                         ; preds = %merge125, %then100
  %ifval170 = phi i64 [ %call116, %then100 ], [ %ifval169, %merge125 ], !dbg !622
  br label %merge79, !dbg !622

then123:                                          ; preds = %else101
  %typed_args126 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !622
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 2, !dbg !622
  %builder130 = load i64, ptr %field129, align 8, !dbg !622
  %arg_vals131 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti132 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget133 = call i64 @__typed_list_get_8(i64 %arg_vals131, i64 %ti132), !dbg !622
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !622
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 7, !dbg !622
  %ty_i8137 = load i64, ptr %field136, align 8, !dbg !622
  %call138 = call i64 @LLVMBuildTrunc(i64 %builder130, i64 %tget133, i64 %ty_i8137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !622
  %call139 = call i64 @List.push(i64 %typed_args126, i64 %call138), !dbg !622
  br label %merge125, !dbg !622

else124:                                          ; preds = %else101
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !622
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 6, !dbg !622
  %ty_i1 = load i64, ptr %field142, align 8, !dbg !622
  %eq143 = icmp eq i64 %call4, %ty_i1, !dbg !622
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !622
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !622
  br i1 %cond145, label %then146, label %else147, !dbg !622

merge125:                                         ; preds = %merge148, %then123
  %ifval169 = phi i64 [ %call139, %then123 ], [ %ifval168, %merge148 ], !dbg !622
  br label %merge102, !dbg !622

then146:                                          ; preds = %else124
  %typed_args149 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !622
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 2, !dbg !622
  %builder153 = load i64, ptr %field152, align 8, !dbg !622
  %arg_vals154 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti155 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget156 = call i64 @__typed_list_get_8(i64 %arg_vals154, i64 %ti155), !dbg !622
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !130
  %s.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !622
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 6, !dbg !622
  %ty_i1160 = load i64, ptr %field159, align 8, !dbg !622
  %call161 = call i64 @LLVMBuildTrunc(i64 %builder153, i64 %tget156, i64 %ty_i1160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !622
  %call162 = call i64 @List.push(i64 %typed_args149, i64 %call161), !dbg !622
  br label %merge148, !dbg !622

else147:                                          ; preds = %else124
  %typed_args163 = load i64, ptr %typed_args, align 8, !dbg !622, !tbaa !130
  %arg_vals164 = load i64, ptr %arg_vals, align 8, !dbg !622, !tbaa !130
  %ti165 = load i64, ptr %ti, align 8, !dbg !622, !tbaa !130
  %tget166 = call i64 @__typed_list_get_8(i64 %arg_vals164, i64 %ti165), !dbg !622
  %call167 = call i64 @List.push(i64 %typed_args163, i64 %tget166), !dbg !622
  br label %merge148, !dbg !622

merge148:                                         ; preds = %else147, %then146
  %ifval168 = phi i64 [ %call162, %then146 ], [ %call167, %else147 ], !dbg !622
  br label %merge125, !dbg !622

then182:                                          ; preds = %for.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !628, !tbaa !130
  br label %merge184, !dbg !628

else183:                                          ; preds = %for.end
  br label %merge184, !dbg !628

merge184:                                         ; preds = %else183, %then182
  %ifval185 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), %then182 ], [ 0, %else183 ], !dbg !628
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !629, !tbaa !130
  %s.ptr187 = inttoptr i64 %ctx186 to ptr, !dbg !629
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 2, !dbg !629
  %builder189 = load i64, ptr %field188, align 8, !dbg !629
  %actual_fn_ty190 = load i64, ptr %actual_fn_ty, align 8, !dbg !629, !tbaa !130
  %fn_val191 = load i64, ptr %fn_val, align 8, !dbg !629, !tbaa !130
  %typed_args192 = load i64, ptr %typed_args, align 8, !dbg !629, !tbaa !130
  %call_name193 = load i64, ptr %call_name, align 8, !dbg !629, !tbaa !130
  %call194 = call i64 @vela_build_call(i64 %builder189, i64 %actual_fn_ty190, i64 %fn_val191, i64 %typed_args192, i64 %call_name193), !dbg !629
  %raw = alloca i64, align 8, !dbg !629
  store i64 %call194, ptr %raw, align 8, !dbg !629
    #dbg_declare(ptr %raw, !518, !DIExpression(), !630)
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !629, !tbaa !130
  %s.ptr196 = inttoptr i64 %ctx195 to ptr, !dbg !629
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 5, !dbg !629
  %ty_void198 = load i64, ptr %field197, align 8, !dbg !629
  %eq199 = icmp eq i64 %call175, %ty_void198, !dbg !629
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !629
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !629
  br i1 %cond201, label %then202, label %else203, !dbg !629

then202:                                          ; preds = %merge184
  %ctx205 = load i64, ptr %ctx, align 8, !dbg !631, !tbaa !130
  %call206 = call i64 @codegen_target_ty_size(i64 %ctx205), !dbg !631
  %call207 = call i64 @LLVMConstInt(i64 %call206, i64 0, i64 0), !dbg !631
  ret i64 %call207, !dbg !631

else203:                                          ; preds = %merge184
  br label %merge204, !dbg !631

merge204:                                         ; preds = %else203
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !631, !tbaa !130
  %s.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !631
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 13, !dbg !631
  %ty_ptr211 = load i64, ptr %field210, align 8, !dbg !631
  %eq212 = icmp eq i64 %call175, %ty_ptr211, !dbg !631
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !631
  %cond214 = trunc i64 %eq.i64213 to i1, !dbg !631
  br i1 %cond214, label %then215, label %else216, !dbg !631

then215:                                          ; preds = %merge204
  %ctx218 = load i64, ptr %ctx, align 8, !dbg !632, !tbaa !130
  %s.ptr219 = inttoptr i64 %ctx218 to ptr, !dbg !632
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr219, i32 0, i32 2, !dbg !632
  %builder221 = load i64, ptr %field220, align 8, !dbg !632
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !632, !tbaa !130
  %call223 = call i64 @codegen_target_ty_size(i64 %ctx222), !dbg !632
  %call224 = call i64 @LLVMBuildPtrToInt(i64 %builder221, i64 %call194, i64 %call223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !632
  ret i64 %call224, !dbg !632

else216:                                          ; preds = %merge204
  br label %merge217, !dbg !632

merge217:                                         ; preds = %else216
  %ctx225 = load i64, ptr %ctx, align 8, !dbg !632, !tbaa !130
  %s.ptr226 = inttoptr i64 %ctx225 to ptr, !dbg !632
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr226, i32 0, i32 6, !dbg !632
  %ty_i1228 = load i64, ptr %field227, align 8, !dbg !632
  %eq229 = icmp eq i64 %call175, %ty_i1228, !dbg !632
  %eq.i64230 = zext i1 %eq229 to i64, !dbg !632
  %cond231 = trunc i64 %eq.i64230 to i1, !dbg !632
  br i1 %cond231, label %then232, label %else233, !dbg !632

then232:                                          ; preds = %merge217
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !633, !tbaa !130
  %s.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !633
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 2, !dbg !633
  %builder238 = load i64, ptr %field237, align 8, !dbg !633
  %ctx239 = load i64, ptr %ctx, align 8, !dbg !633, !tbaa !130
  %call240 = call i64 @codegen_target_ty_size(i64 %ctx239), !dbg !633
  %call241 = call i64 @LLVMBuildZExt(i64 %builder238, i64 %call194, i64 %call240, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !633
  ret i64 %call241, !dbg !633

else233:                                          ; preds = %merge217
  br label %merge234, !dbg !633

merge234:                                         ; preds = %else233
  %ctx242 = load i64, ptr %ctx, align 8, !dbg !633, !tbaa !130
  %s.ptr243 = inttoptr i64 %ctx242 to ptr, !dbg !633
  %field244 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr243, i32 0, i32 12, !dbg !633
  %ty_f64 = load i64, ptr %field244, align 8, !dbg !633
  %eq245 = icmp eq i64 %call175, %ty_f64, !dbg !633
  %eq.i64246 = zext i1 %eq245 to i64, !dbg !633
  %cond247 = trunc i64 %eq.i64246 to i1, !dbg !633
  br i1 %cond247, label %then248, label %else249, !dbg !633

then248:                                          ; preds = %merge234
  %ctx251 = load i64, ptr %ctx, align 8, !dbg !634, !tbaa !130
  %s.ptr252 = inttoptr i64 %ctx251 to ptr, !dbg !634
  %field253 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr252, i32 0, i32 2, !dbg !634
  %builder254 = load i64, ptr %field253, align 8, !dbg !634
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !634, !tbaa !130
  %call256 = call i64 @codegen_target_ty_size(i64 %ctx255), !dbg !634
  %call257 = call i64 @LLVMBuildBitCast(i64 %builder254, i64 %call194, i64 %call256, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !634
  ret i64 %call257, !dbg !634

else249:                                          ; preds = %merge234
  br label %merge250, !dbg !634

merge250:                                         ; preds = %else249
  %ctx258 = load i64, ptr %ctx, align 8, !dbg !634, !tbaa !130
  %s.ptr259 = inttoptr i64 %ctx258 to ptr, !dbg !634
  %field260 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr259, i32 0, i32 9, !dbg !634
  %ty_i32261 = load i64, ptr %field260, align 8, !dbg !634
  %eq262 = icmp eq i64 %call175, %ty_i32261, !dbg !634
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !634
  %or.l = trunc i64 %eq.i64263 to i1, !dbg !634
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !634

or.rhs:                                           ; preds = %merge250
  %ctx264 = load i64, ptr %ctx, align 8, !dbg !634, !tbaa !130
  %s.ptr265 = inttoptr i64 %ctx264 to ptr, !dbg !634
  %field266 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr265, i32 0, i32 8, !dbg !634
  %ty_i16267 = load i64, ptr %field266, align 8, !dbg !634
  %eq268 = icmp eq i64 %call175, %ty_i16267, !dbg !634
  %eq.i64269 = zext i1 %eq268 to i64, !dbg !634
  br label %or.merge, !dbg !634

or.merge:                                         ; preds = %or.rhs, %merge250
  %or = phi i64 [ 1, %merge250 ], [ %eq.i64269, %or.rhs ], !dbg !634
  %or.l270 = trunc i64 %or to i1, !dbg !634
  br i1 %or.l270, label %or.merge272, label %or.rhs271, !dbg !634

or.rhs271:                                        ; preds = %or.merge
  %ctx273 = load i64, ptr %ctx, align 8, !dbg !634, !tbaa !130
  %s.ptr274 = inttoptr i64 %ctx273 to ptr, !dbg !634
  %field275 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr274, i32 0, i32 7, !dbg !634
  %ty_i8276 = load i64, ptr %field275, align 8, !dbg !634
  %eq277 = icmp eq i64 %call175, %ty_i8276, !dbg !634
  %eq.i64278 = zext i1 %eq277 to i64, !dbg !634
  br label %or.merge272, !dbg !634

or.merge272:                                      ; preds = %or.rhs271, %or.merge
  %or279 = phi i64 [ 1, %or.merge ], [ %eq.i64278, %or.rhs271 ], !dbg !634
  %cond280 = trunc i64 %or279 to i1, !dbg !634
  br i1 %cond280, label %then281, label %else282, !dbg !634

then281:                                          ; preds = %or.merge272
  %ctx284 = load i64, ptr %ctx, align 8, !dbg !635, !tbaa !130
  %s.ptr285 = inttoptr i64 %ctx284 to ptr, !dbg !635
  %field286 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr285, i32 0, i32 2, !dbg !635
  %builder287 = load i64, ptr %field286, align 8, !dbg !635
  %ctx288 = load i64, ptr %ctx, align 8, !dbg !635, !tbaa !130
  %call289 = call i64 @codegen_target_ty_size(i64 %ctx288), !dbg !635
  %call290 = call i64 @LLVMBuildZExt(i64 %builder287, i64 %call194, i64 %call289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !635
  ret i64 %call290, !dbg !635

else282:                                          ; preds = %or.merge272
  br label %merge283, !dbg !635

merge283:                                         ; preds = %else282
  ret i64 %call194, !dbg !511
}

declare i64 @__typed_list_get_8(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_calls.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_call", linkageName: "codegen_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129}
!6 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 151, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "rewritten", scope: !2, file: !1, line: 198, type: !7)
!9 = !DILocalVariable(name: "fe_field", scope: !2, file: !1, line: 205, type: !7)
!10 = !DILocalVariable(name: "id_name", scope: !2, file: !1, line: 208, type: !7)
!11 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 209, type: !7)
!12 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 212, type: !7)
!13 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 213, type: !7)
!14 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 217, type: !7)
!15 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 218, type: !7)
!16 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 220, type: !7)
!17 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 221, type: !7)
!18 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 222, type: !7)
!19 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 225, type: !7)
!20 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 226, type: !7)
!21 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 228, type: !7)
!22 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 230, type: !7)
!23 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 231, type: !7)
!24 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 239, type: !7)
!25 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 243, type: !7)
!26 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 244, type: !7)
!27 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 245, type: !7)
!28 = !DILocalVariable(name: "qualified", scope: !2, file: !1, line: 250, type: !7)
!29 = !DILocalVariable(name: "qfn", scope: !2, file: !1, line: 251, type: !7)
!30 = !DILocalVariable(name: "q_params", scope: !2, file: !1, line: 258, type: !7)
!31 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 259, type: !7)
!32 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 261, type: !7)
!33 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 272, type: !7)
!34 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 273, type: !7)
!35 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 275, type: !7)
!36 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 277, type: !7)
!37 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 278, type: !7)
!38 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 282, type: !7)
!39 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 283, type: !7)
!40 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 284, type: !7)
!41 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 285, type: !7)
!42 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 289, type: !7)
!43 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 290, type: !7)
!44 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 296, type: !7)
!45 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 298, type: !7)
!46 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 299, type: !7)
!47 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 301, type: !7)
!48 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 303, type: !7)
!49 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 304, type: !7)
!50 = !DILocalVariable(name: "sfn", scope: !2, file: !1, line: 313, type: !7)
!51 = !DILocalVariable(name: "sym_type", scope: !2, file: !1, line: 318, type: !7)
!52 = !DILocalVariable(name: "smfn", scope: !2, file: !1, line: 322, type: !7)
!53 = !DILocalVariable(name: "tl_elem", scope: !2, file: !1, line: 327, type: !7)
!54 = !DILocalVariable(name: "tl_recv", scope: !2, file: !1, line: 330, type: !7)
!55 = !DILocalVariable(name: "tl_arg", scope: !2, file: !1, line: 331, type: !7)
!56 = !DILocalVariable(name: "tl_recv", scope: !2, file: !1, line: 335, type: !7)
!57 = !DILocalVariable(name: "tm_vt", scope: !2, file: !1, line: 342, type: !7)
!58 = !DILocalVariable(name: "tm_recv", scope: !2, file: !1, line: 345, type: !7)
!59 = !DILocalVariable(name: "tm_key", scope: !2, file: !1, line: 346, type: !7)
!60 = !DILocalVariable(name: "tm_val", scope: !2, file: !1, line: 347, type: !7)
!61 = !DILocalVariable(name: "tm_recv", scope: !2, file: !1, line: 351, type: !7)
!62 = !DILocalVariable(name: "tm_key", scope: !2, file: !1, line: 352, type: !7)
!63 = !DILocalVariable(name: "tm_recv", scope: !2, file: !1, line: 356, type: !7)
!64 = !DILocalVariable(name: "tm_key", scope: !2, file: !1, line: 357, type: !7)
!65 = !DILocalVariable(name: "tm_recv", scope: !2, file: !1, line: 361, type: !7)
!66 = !DILocalVariable(name: "tm_key", scope: !2, file: !1, line: 362, type: !7)
!67 = !DILocalVariable(name: "tm_recv", scope: !2, file: !1, line: 366, type: !7)
!68 = !DILocalVariable(name: "ptr_val", scope: !2, file: !1, line: 374, type: !7)
!69 = !DILocalVariable(name: "offset_val", scope: !2, file: !1, line: 379, type: !7)
!70 = !DILocalVariable(name: "method_name", scope: !2, file: !1, line: 383, type: !7)
!71 = !DILocalVariable(name: "mfn", scope: !2, file: !1, line: 384, type: !7)
!72 = !DILocalVariable(name: "amfn", scope: !2, file: !1, line: 389, type: !7)
!73 = !DILocalVariable(name: "id_first", scope: !2, file: !1, line: 396, type: !7)
!74 = !DILocalVariable(name: "gm_vt", scope: !2, file: !1, line: 399, type: !7)
!75 = !DILocalVariable(name: "gm_recv", scope: !2, file: !1, line: 402, type: !7)
!76 = !DILocalVariable(name: "gm_key", scope: !2, file: !1, line: 403, type: !7)
!77 = !DILocalVariable(name: "gm_val", scope: !2, file: !1, line: 404, type: !7)
!78 = !DILocalVariable(name: "gm_recv", scope: !2, file: !1, line: 408, type: !7)
!79 = !DILocalVariable(name: "gm_key", scope: !2, file: !1, line: 409, type: !7)
!80 = !DILocalVariable(name: "gm_recv", scope: !2, file: !1, line: 413, type: !7)
!81 = !DILocalVariable(name: "gm_key", scope: !2, file: !1, line: 414, type: !7)
!82 = !DILocalVariable(name: "gm_recv", scope: !2, file: !1, line: 418, type: !7)
!83 = !DILocalVariable(name: "gm_key", scope: !2, file: !1, line: 419, type: !7)
!84 = !DILocalVariable(name: "gm_recv", scope: !2, file: !1, line: 423, type: !7)
!85 = !DILocalVariable(name: "guessed", scope: !2, file: !1, line: 427, type: !7)
!86 = !DILocalVariable(name: "g_method", scope: !2, file: !1, line: 429, type: !7)
!87 = !DILocalVariable(name: "gmfn", scope: !2, file: !1, line: 430, type: !7)
!88 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 438, type: !7)
!89 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 440, type: !7)
!90 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 450, type: !7)
!91 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 451, type: !7)
!92 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 452, type: !7)
!93 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 454, type: !7)
!94 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 456, type: !7)
!95 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 457, type: !7)
!96 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 460, type: !7)
!97 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 461, type: !7)
!98 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 462, type: !7)
!99 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 463, type: !7)
!100 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 464, type: !7)
!101 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 468, type: !7)
!102 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 469, type: !7)
!103 = !DILocalVariable(name: "aqfn", scope: !2, file: !1, line: 475, type: !7)
!104 = !DILocalVariable(name: "chain_recv", scope: !2, file: !1, line: 481, type: !7)
!105 = !DILocalVariable(name: "str_fn", scope: !2, file: !1, line: 484, type: !7)
!106 = !DILocalVariable(name: "chain_type", scope: !2, file: !1, line: 488, type: !7)
!107 = !DILocalVariable(name: "cstr_fn", scope: !2, file: !1, line: 491, type: !7)
!108 = !DILocalVariable(name: "ct_method", scope: !2, file: !1, line: 494, type: !7)
!109 = !DILocalVariable(name: "ct_fn", scope: !2, file: !1, line: 495, type: !7)
!110 = !DILocalVariable(name: "chain_guess", scope: !2, file: !1, line: 499, type: !7)
!111 = !DILocalVariable(name: "chain_method", scope: !2, file: !1, line: 501, type: !7)
!112 = !DILocalVariable(name: "chain_mfn", scope: !2, file: !1, line: 502, type: !7)
!113 = !DILocalVariable(name: "chain_fn", scope: !2, file: !1, line: 506, type: !7)
!114 = !DILocalVariable(name: "callee", scope: !2, file: !1, line: 515, type: !7)
!115 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 520, type: !7)
!116 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 531, type: !7)
!117 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 532, type: !7)
!118 = !DILocalVariable(name: "arg_vals", scope: !2, file: !1, line: 533, type: !7)
!119 = !DILocalVariable(name: "arg_val", scope: !2, file: !1, line: 535, type: !7)
!120 = !DILocalVariable(name: "callee_name", scope: !2, file: !1, line: 542, type: !7)
!121 = !DILocalVariable(name: "typed_fn_ty", scope: !2, file: !1, line: 550, type: !7)
!122 = !DILocalVariable(name: "typed_args", scope: !2, file: !1, line: 553, type: !7)
!123 = !DILocalVariable(name: "pkey", scope: !2, file: !1, line: 559, type: !7)
!124 = !DILocalVariable(name: "ptype", scope: !2, file: !1, line: 560, type: !7)
!125 = !DILocalVariable(name: "ret_type", scope: !2, file: !1, line: 568, type: !7)
!126 = !DILocalVariable(name: "call_name", scope: !2, file: !1, line: 569, type: !7)
!127 = !DILocalVariable(name: "raw", scope: !2, file: !1, line: 573, type: !7)
!128 = !DILocalVariable(name: "actual_fn_ty", scope: !2, file: !1, line: 582, type: !7)
!129 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 590, type: !7)
!130 = !{!131, !131, i64 0}
!131 = !{!"vela_i64", !132, i64 0}
!132 = !{!"omnipotent_char", !133, i64 0}
!133 = !{!"Vela TBAA"}
!134 = !DILocation(line: 189, column: 17, scope: !2)
!135 = !DILocation(line: 151, column: 13, scope: !2)
!136 = !DILocation(line: 151, scope: !2)
!137 = !DILocation(line: 153, column: 17, scope: !2)
!138 = !DILocation(line: 157, column: 17, scope: !2)
!139 = !DILocation(line: 160, column: 17, scope: !2)
!140 = !DILocation(line: 164, column: 17, scope: !2)
!141 = !DILocation(line: 168, column: 17, scope: !2)
!142 = !DILocation(line: 171, column: 17, scope: !2)
!143 = !DILocation(line: 176, column: 17, scope: !2)
!144 = !DILocation(line: 183, column: 17, scope: !2)
!145 = !DILocation(line: 198, column: 9, scope: !2)
!146 = !DILocation(line: 198, scope: !2)
!147 = !DILocation(line: 199, column: 35, scope: !2)
!148 = !DILocation(line: 507, column: 21, scope: !2)
!149 = !DILocation(line: 515, column: 5, scope: !2)
!150 = !DILocation(line: 515, scope: !2)
!151 = !DILocation(line: 205, column: 13, scope: !2)
!152 = !DILocation(line: 205, scope: !2)
!153 = !DILocation(line: 208, column: 21, scope: !2)
!154 = !DILocation(line: 208, scope: !2)
!155 = !DILocation(line: 209, column: 21, scope: !2)
!156 = !DILocation(line: 209, scope: !2)
!157 = !DILocation(line: 476, column: 21, scope: !2)
!158 = !DILocation(line: 212, column: 25, scope: !2)
!159 = !DILocation(line: 212, scope: !2)
!160 = !DILocation(line: 213, column: 25, scope: !2)
!161 = !DILocation(line: 213, scope: !2)
!162 = !DILocation(line: 246, column: 25, scope: !2)
!163 = !DILocation(line: 250, column: 21, scope: !2)
!164 = !DILocation(line: 250, scope: !2)
!165 = !DILocation(line: 251, column: 21, scope: !2)
!166 = !DILocation(line: 251, scope: !2)
!167 = !DILocation(line: 217, column: 29, scope: !2)
!168 = !DILocation(line: 217, scope: !2)
!169 = !DILocation(line: 218, column: 29, scope: !2)
!170 = !DILocation(line: 218, scope: !2)
!171 = !DILocation(line: 232, column: 29, scope: !2)
!172 = !DILocation(line: 220, column: 33, scope: !2)
!173 = !DILocation(line: 220, scope: !2)
!174 = !DILocation(line: 221, column: 33, scope: !2)
!175 = !DILocation(line: 221, scope: !2)
!176 = !DILocation(line: 222, column: 33, scope: !2)
!177 = !DILocation(line: 222, scope: !2)
!178 = !DILocation(line: 223, column: 33, scope: !2)
!179 = !DILocation(line: 225, column: 29, scope: !2)
!180 = !DILocation(line: 225, scope: !2)
!181 = !DILocation(line: 226, column: 29, scope: !2)
!182 = !DILocation(line: 226, scope: !2)
!183 = !DILocation(line: 228, column: 29, scope: !2)
!184 = !DILocation(line: 228, scope: !2)
!185 = !DILocation(line: 230, column: 29, scope: !2)
!186 = !DILocation(line: 230, scope: !2)
!187 = !DILocation(line: 231, column: 29, scope: !2)
!188 = !DILocation(line: 231, scope: !2)
!189 = !DILocation(line: 236, column: 29, scope: !2)
!190 = !DILocation(line: 239, column: 25, scope: !2)
!191 = !DILocation(line: 239, scope: !2)
!192 = !DILocation(line: 241, column: 37, scope: !2)
!193 = !DILocation(line: 243, column: 25, scope: !2)
!194 = !DILocation(line: 243, scope: !2)
!195 = !DILocation(line: 244, column: 25, scope: !2)
!196 = !DILocation(line: 244, scope: !2)
!197 = !DILocation(line: 245, column: 25, scope: !2)
!198 = !DILocation(line: 245, scope: !2)
!199 = !DILocation(line: 258, column: 25, scope: !2)
!200 = !DILocation(line: 258, scope: !2)
!201 = !DILocation(line: 259, column: 25, scope: !2)
!202 = !DILocation(line: 259, scope: !2)
!203 = !DILocation(line: 308, column: 25, scope: !2)
!204 = !DILocation(line: 261, column: 29, scope: !2)
!205 = !DILocation(line: 261, scope: !2)
!206 = !DILocation(line: 291, column: 33, scope: !2)
!207 = !DILocation(line: 272, column: 37, scope: !2)
!208 = !DILocation(line: 272, scope: !2)
!209 = !DILocation(line: 273, column: 37, scope: !2)
!210 = !DILocation(line: 273, scope: !2)
!211 = !DILocation(line: 275, column: 37, scope: !2)
!212 = !DILocation(line: 275, scope: !2)
!213 = !DILocation(line: 277, column: 37, scope: !2)
!214 = !DILocation(line: 277, scope: !2)
!215 = !DILocation(line: 278, column: 37, scope: !2)
!216 = !DILocation(line: 278, scope: !2)
!217 = !DILocation(line: 279, column: 37, scope: !2)
!218 = !DILocation(line: 282, column: 33, scope: !2)
!219 = !DILocation(line: 282, scope: !2)
!220 = !DILocation(line: 283, column: 33, scope: !2)
!221 = !DILocation(line: 283, scope: !2)
!222 = !DILocation(line: 284, column: 33, scope: !2)
!223 = !DILocation(line: 284, scope: !2)
!224 = !DILocation(line: 285, column: 33, scope: !2)
!225 = !DILocation(line: 285, scope: !2)
!226 = !DILocation(line: 287, column: 45, scope: !2)
!227 = !DILocation(line: 289, column: 33, scope: !2)
!228 = !DILocation(line: 289, scope: !2)
!229 = !DILocation(line: 290, column: 33, scope: !2)
!230 = !DILocation(line: 290, scope: !2)
!231 = !DILocation(line: 296, column: 29, scope: !2)
!232 = !DILocation(line: 296, scope: !2)
!233 = !DILocation(line: 305, column: 33, scope: !2)
!234 = !DILocation(line: 298, column: 33, scope: !2)
!235 = !DILocation(line: 298, scope: !2)
!236 = !DILocation(line: 299, column: 33, scope: !2)
!237 = !DILocation(line: 299, scope: !2)
!238 = !DILocation(line: 301, column: 33, scope: !2)
!239 = !DILocation(line: 301, scope: !2)
!240 = !DILocation(line: 303, column: 33, scope: !2)
!241 = !DILocation(line: 303, scope: !2)
!242 = !DILocation(line: 304, column: 33, scope: !2)
!243 = !DILocation(line: 304, scope: !2)
!244 = !DILocation(line: 313, column: 25, scope: !2)
!245 = !DILocation(line: 313, scope: !2)
!246 = !DILocation(line: 314, column: 25, scope: !2)
!247 = !DILocation(line: 318, column: 21, scope: !2)
!248 = !DILocation(line: 318, scope: !2)
!249 = !DILocation(line: 390, column: 25, scope: !2)
!250 = !DILocation(line: 396, column: 21, scope: !2)
!251 = !DILocation(line: 396, scope: !2)
!252 = !DILocation(line: 322, column: 29, scope: !2)
!253 = !DILocation(line: 322, scope: !2)
!254 = !DILocation(line: 323, column: 29, scope: !2)
!255 = !DILocation(line: 327, column: 29, scope: !2)
!256 = !DILocation(line: 327, scope: !2)
!257 = !DILocation(line: 336, column: 37, scope: !2)
!258 = !DILocation(line: 330, column: 37, scope: !2)
!259 = !DILocation(line: 330, scope: !2)
!260 = !DILocation(line: 331, column: 37, scope: !2)
!261 = !DILocation(line: 331, scope: !2)
!262 = !DILocation(line: 332, column: 37, scope: !2)
!263 = !DILocation(line: 335, column: 37, scope: !2)
!264 = !DILocation(line: 335, scope: !2)
!265 = !DILocation(line: 342, column: 29, scope: !2)
!266 = !DILocation(line: 342, scope: !2)
!267 = !DILocation(line: 367, column: 37, scope: !2)
!268 = !DILocation(line: 345, column: 37, scope: !2)
!269 = !DILocation(line: 345, scope: !2)
!270 = !DILocation(line: 346, column: 37, scope: !2)
!271 = !DILocation(line: 346, scope: !2)
!272 = !DILocation(line: 347, column: 37, scope: !2)
!273 = !DILocation(line: 347, scope: !2)
!274 = !DILocation(line: 348, column: 37, scope: !2)
!275 = !DILocation(line: 351, column: 37, scope: !2)
!276 = !DILocation(line: 351, scope: !2)
!277 = !DILocation(line: 352, column: 37, scope: !2)
!278 = !DILocation(line: 352, scope: !2)
!279 = !DILocation(line: 353, column: 37, scope: !2)
!280 = !DILocation(line: 356, column: 37, scope: !2)
!281 = !DILocation(line: 356, scope: !2)
!282 = !DILocation(line: 357, column: 37, scope: !2)
!283 = !DILocation(line: 357, scope: !2)
!284 = !DILocation(line: 358, column: 37, scope: !2)
!285 = !DILocation(line: 361, column: 37, scope: !2)
!286 = !DILocation(line: 361, scope: !2)
!287 = !DILocation(line: 362, column: 37, scope: !2)
!288 = !DILocation(line: 362, scope: !2)
!289 = !DILocation(line: 363, column: 37, scope: !2)
!290 = !DILocation(line: 366, column: 37, scope: !2)
!291 = !DILocation(line: 366, scope: !2)
!292 = !DILocation(line: 380, column: 33, scope: !2)
!293 = !DILocation(line: 383, column: 25, scope: !2)
!294 = !DILocation(line: 383, scope: !2)
!295 = !DILocation(line: 384, column: 25, scope: !2)
!296 = !DILocation(line: 384, scope: !2)
!297 = !DILocation(line: 374, column: 33, scope: !2)
!298 = !DILocation(line: 374, scope: !2)
!299 = !DILocation(line: 377, column: 45, scope: !2)
!300 = !DILocation(line: 379, column: 33, scope: !2)
!301 = !DILocation(line: 379, scope: !2)
!302 = !DILocation(line: 386, column: 29, scope: !2)
!303 = !DILocation(line: 389, column: 25, scope: !2)
!304 = !DILocation(line: 389, scope: !2)
!305 = !DILocation(line: 399, column: 25, scope: !2)
!306 = !DILocation(line: 399, scope: !2)
!307 = !DILocation(line: 431, column: 29, scope: !2)
!308 = !DILocation(line: 438, column: 21, scope: !2)
!309 = !DILocation(line: 438, scope: !2)
!310 = !DILocation(line: 424, column: 33, scope: !2)
!311 = !DILocation(line: 427, column: 25, scope: !2)
!312 = !DILocation(line: 427, scope: !2)
!313 = !DILocation(line: 402, column: 33, scope: !2)
!314 = !DILocation(line: 402, scope: !2)
!315 = !DILocation(line: 403, column: 33, scope: !2)
!316 = !DILocation(line: 403, scope: !2)
!317 = !DILocation(line: 404, column: 33, scope: !2)
!318 = !DILocation(line: 404, scope: !2)
!319 = !DILocation(line: 405, column: 33, scope: !2)
!320 = !DILocation(line: 408, column: 33, scope: !2)
!321 = !DILocation(line: 408, scope: !2)
!322 = !DILocation(line: 409, column: 33, scope: !2)
!323 = !DILocation(line: 409, scope: !2)
!324 = !DILocation(line: 410, column: 33, scope: !2)
!325 = !DILocation(line: 413, column: 33, scope: !2)
!326 = !DILocation(line: 413, scope: !2)
!327 = !DILocation(line: 414, column: 33, scope: !2)
!328 = !DILocation(line: 414, scope: !2)
!329 = !DILocation(line: 415, column: 33, scope: !2)
!330 = !DILocation(line: 418, column: 33, scope: !2)
!331 = !DILocation(line: 418, scope: !2)
!332 = !DILocation(line: 419, column: 33, scope: !2)
!333 = !DILocation(line: 419, scope: !2)
!334 = !DILocation(line: 420, column: 33, scope: !2)
!335 = !DILocation(line: 423, column: 33, scope: !2)
!336 = !DILocation(line: 423, scope: !2)
!337 = !DILocation(line: 429, column: 29, scope: !2)
!338 = !DILocation(line: 429, scope: !2)
!339 = !DILocation(line: 430, column: 29, scope: !2)
!340 = !DILocation(line: 430, scope: !2)
!341 = !DILocation(line: 440, column: 25, scope: !2)
!342 = !DILocation(line: 440, scope: !2)
!343 = !DILocation(line: 470, column: 29, scope: !2)
!344 = !DILocation(line: 475, column: 21, scope: !2)
!345 = !DILocation(line: 475, scope: !2)
!346 = !DILocation(line: 450, column: 33, scope: !2)
!347 = !DILocation(line: 450, scope: !2)
!348 = !DILocation(line: 451, column: 33, scope: !2)
!349 = !DILocation(line: 451, scope: !2)
!350 = !DILocation(line: 452, column: 33, scope: !2)
!351 = !DILocation(line: 452, scope: !2)
!352 = !DILocation(line: 454, column: 33, scope: !2)
!353 = !DILocation(line: 454, scope: !2)
!354 = !DILocation(line: 456, column: 33, scope: !2)
!355 = !DILocation(line: 456, scope: !2)
!356 = !DILocation(line: 457, column: 33, scope: !2)
!357 = !DILocation(line: 457, scope: !2)
!358 = !DILocation(line: 458, column: 33, scope: !2)
!359 = !DILocation(line: 460, column: 29, scope: !2)
!360 = !DILocation(line: 460, scope: !2)
!361 = !DILocation(line: 461, column: 29, scope: !2)
!362 = !DILocation(line: 461, scope: !2)
!363 = !DILocation(line: 462, column: 29, scope: !2)
!364 = !DILocation(line: 462, scope: !2)
!365 = !DILocation(line: 463, column: 29, scope: !2)
!366 = !DILocation(line: 463, scope: !2)
!367 = !DILocation(line: 464, column: 29, scope: !2)
!368 = !DILocation(line: 464, scope: !2)
!369 = !DILocation(line: 466, column: 41, scope: !2)
!370 = !DILocation(line: 468, column: 29, scope: !2)
!371 = !DILocation(line: 468, scope: !2)
!372 = !DILocation(line: 469, column: 29, scope: !2)
!373 = !DILocation(line: 469, scope: !2)
!374 = !DILocation(line: 481, column: 21, scope: !2)
!375 = !DILocation(line: 481, scope: !2)
!376 = !DILocation(line: 484, column: 25, scope: !2)
!377 = !DILocation(line: 484, scope: !2)
!378 = !DILocation(line: 485, column: 25, scope: !2)
!379 = !DILocation(line: 488, column: 21, scope: !2)
!380 = !DILocation(line: 488, scope: !2)
!381 = !DILocation(line: 496, column: 25, scope: !2)
!382 = !DILocation(line: 499, column: 21, scope: !2)
!383 = !DILocation(line: 499, scope: !2)
!384 = !DILocation(line: 491, column: 29, scope: !2)
!385 = !DILocation(line: 491, scope: !2)
!386 = !DILocation(line: 492, column: 29, scope: !2)
!387 = !DILocation(line: 494, column: 25, scope: !2)
!388 = !DILocation(line: 494, scope: !2)
!389 = !DILocation(line: 495, column: 25, scope: !2)
!390 = !DILocation(line: 495, scope: !2)
!391 = !DILocation(line: 501, column: 25, scope: !2)
!392 = !DILocation(line: 501, scope: !2)
!393 = !DILocation(line: 502, column: 25, scope: !2)
!394 = !DILocation(line: 502, scope: !2)
!395 = !DILocation(line: 503, column: 25, scope: !2)
!396 = !DILocation(line: 506, column: 21, scope: !2)
!397 = !DILocation(line: 506, scope: !2)
!398 = !DILocation(line: 525, column: 17, scope: !2)
!399 = !DILocation(line: 531, column: 5, scope: !2)
!400 = !DILocation(line: 531, scope: !2)
!401 = !DILocation(line: 532, column: 5, scope: !2)
!402 = !DILocation(line: 532, scope: !2)
!403 = !DILocation(line: 533, column: 5, scope: !2)
!404 = !DILocation(line: 533, scope: !2)
!405 = !DILocation(line: 534, column: 5, scope: !2)
!406 = !DILocation(line: 520, column: 17, scope: !2)
!407 = !DILocation(line: 520, scope: !2)
!408 = !DILocation(line: 521, column: 24, scope: !2)
!409 = !DILocation(line: 535, column: 9, scope: !2)
!410 = !DILocation(line: 535, scope: !2)
!411 = !DILocation(line: 536, column: 35, scope: !2)
!412 = !DILocation(line: 542, column: 9, scope: !2)
!413 = !DILocation(line: 542, scope: !2)
!414 = !DILocation(line: 584, column: 17, scope: !2)
!415 = !DILocation(line: 590, column: 5, scope: !2)
!416 = !DILocation(line: 590, scope: !2)
!417 = !DILocation(line: 593, column: 5, scope: !2)
!418 = !DILocation(line: 545, column: 29, scope: !2)
!419 = !DILocation(line: 550, column: 13, scope: !2)
!420 = !DILocation(line: 550, scope: !2)
!421 = !DILocation(line: 577, column: 17, scope: !2)
!422 = !DILocation(line: 553, column: 17, scope: !2)
!423 = !DILocation(line: 553, scope: !2)
!424 = !DILocation(line: 554, column: 17, scope: !2)
!425 = !DILocation(line: 560, column: 25, scope: !2)
!426 = !DILocation(line: 568, column: 17, scope: !2)
!427 = !DILocation(line: 568, scope: !2)
!428 = !DILocation(line: 569, column: 17, scope: !2)
!429 = !DILocation(line: 569, scope: !2)
!430 = !DILocation(line: 559, column: 25, scope: !2)
!431 = !DILocation(line: 559, scope: !2)
!432 = !DILocation(line: 560, scope: !2)
!433 = !DILocation(line: 571, column: 31, scope: !2)
!434 = !DILocation(line: 573, column: 17, scope: !2)
!435 = !DILocation(line: 573, scope: !2)
!436 = !DILocation(line: 575, column: 21, scope: !2)
!437 = !DILocation(line: 582, column: 13, scope: !2)
!438 = !DILocation(line: 582, scope: !2)
!439 = !{!440, !440, i64 0}
!440 = !{!"vela_ptr", !132, i64 0}
!441 = distinct !DISubprogram(name: "codegen_call_with_fn", linkageName: "codegen_call_with_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !442)
!442 = !{!443, !444, !445, !446, !447, !448, !449, !450, !451, !452, !453, !454, !455, !456}
!443 = !DILocalVariable(name: "args", scope: !441, file: !1, line: 598, type: !7)
!444 = !DILocalVariable(name: "arg_count", scope: !441, file: !1, line: 599, type: !7)
!445 = !DILocalVariable(name: "arg_vals", scope: !441, file: !1, line: 600, type: !7)
!446 = !DILocalVariable(name: "arg_val", scope: !441, file: !1, line: 602, type: !7)
!447 = !DILocalVariable(name: "typed_fn_ty", scope: !441, file: !1, line: 608, type: !7)
!448 = !DILocalVariable(name: "typed_args", scope: !441, file: !1, line: 610, type: !7)
!449 = !DILocalVariable(name: "pkey", scope: !441, file: !1, line: 616, type: !7)
!450 = !DILocalVariable(name: "ptype", scope: !441, file: !1, line: 617, type: !7)
!451 = !DILocalVariable(name: "param_ty", scope: !441, file: !1, line: 622, type: !7)
!452 = !DILocalVariable(name: "ret_type", scope: !441, file: !1, line: 639, type: !7)
!453 = !DILocalVariable(name: "call_name", scope: !441, file: !1, line: 640, type: !7)
!454 = !DILocalVariable(name: "raw", scope: !441, file: !1, line: 644, type: !7)
!455 = !DILocalVariable(name: "actual_fn_ty", scope: !441, file: !1, line: 652, type: !7)
!456 = !DILocalVariable(name: "fn_ty", scope: !441, file: !1, line: 658, type: !7)
!457 = !DILocation(line: 598, column: 5, scope: !441)
!458 = !DILocation(line: 598, scope: !441)
!459 = !DILocation(line: 599, column: 5, scope: !441)
!460 = !DILocation(line: 599, scope: !441)
!461 = !DILocation(line: 600, column: 5, scope: !441)
!462 = !DILocation(line: 600, scope: !441)
!463 = !DILocation(line: 601, column: 5, scope: !441)
!464 = !DILocation(line: 602, column: 9, scope: !441)
!465 = !DILocation(line: 602, scope: !441)
!466 = !DILocation(line: 603, column: 35, scope: !441)
!467 = !DILocation(line: 608, column: 9, scope: !441)
!468 = !DILocation(line: 608, scope: !441)
!469 = !DILocation(line: 654, column: 17, scope: !441)
!470 = !DILocation(line: 658, column: 5, scope: !441)
!471 = !DILocation(line: 658, scope: !441)
!472 = !DILocation(line: 659, column: 5, scope: !441)
!473 = !DILocation(line: 610, column: 13, scope: !441)
!474 = !DILocation(line: 610, scope: !441)
!475 = !DILocation(line: 611, column: 13, scope: !441)
!476 = !DILocation(line: 648, column: 13, scope: !441)
!477 = !DILocation(line: 622, column: 25, scope: !441)
!478 = !DILocation(line: 639, column: 13, scope: !441)
!479 = !DILocation(line: 639, scope: !441)
!480 = !DILocation(line: 640, column: 13, scope: !441)
!481 = !DILocation(line: 640, scope: !441)
!482 = !DILocation(line: 616, column: 21, scope: !441)
!483 = !DILocation(line: 616, scope: !441)
!484 = !DILocation(line: 617, column: 21, scope: !441)
!485 = !DILocation(line: 617, scope: !441)
!486 = !DILocation(line: 622, scope: !441)
!487 = !DILocation(line: 642, column: 27, scope: !441)
!488 = !DILocation(line: 644, column: 13, scope: !441)
!489 = !DILocation(line: 644, scope: !441)
!490 = !DILocation(line: 646, column: 17, scope: !441)
!491 = !DILocation(line: 652, column: 13, scope: !441)
!492 = !DILocation(line: 652, scope: !441)
!493 = distinct !DISubprogram(name: "codegen_method_call", linkageName: "codegen_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !494)
!494 = !{!495, !496, !497, !498, !499, !500, !501, !502, !503, !504, !505, !506, !507, !508, !509, !510}
!495 = !DILocalVariable(name: "arg_vals", scope: !493, file: !1, line: 721, type: !7)
!496 = !DILocalVariable(name: "recv_val", scope: !493, file: !1, line: 723, type: !7)
!497 = !DILocalVariable(name: "args", scope: !493, file: !1, line: 727, type: !7)
!498 = !DILocalVariable(name: "arg_count", scope: !493, file: !1, line: 728, type: !7)
!499 = !DILocalVariable(name: "arg_val", scope: !493, file: !1, line: 730, type: !7)
!500 = !DILocalVariable(name: "total", scope: !493, file: !1, line: 734, type: !7)
!501 = !DILocalVariable(name: "typed_fn_ty", scope: !493, file: !1, line: 737, type: !7)
!502 = !DILocalVariable(name: "typed_args", scope: !493, file: !1, line: 739, type: !7)
!503 = !DILocalVariable(name: "pkey", scope: !493, file: !1, line: 744, type: !7)
!504 = !DILocalVariable(name: "ptype", scope: !493, file: !1, line: 745, type: !7)
!505 = !DILocalVariable(name: "param_ty", scope: !493, file: !1, line: 750, type: !7)
!506 = !DILocalVariable(name: "ret_type", scope: !493, file: !1, line: 767, type: !7)
!507 = !DILocalVariable(name: "call_name", scope: !493, file: !1, line: 768, type: !7)
!508 = !DILocalVariable(name: "raw", scope: !493, file: !1, line: 772, type: !7)
!509 = !DILocalVariable(name: "actual_fn_ty", scope: !493, file: !1, line: 780, type: !7)
!510 = !DILocalVariable(name: "fn_ty", scope: !493, file: !1, line: 786, type: !7)
!511 = !DILocation(line: 716, column: 5, scope: !512)
!512 = distinct !DISubprogram(name: "call_with_actual_fn_type", linkageName: "call_with_actual_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !513)
!513 = !{!514, !515, !516, !517, !518}
!514 = !DILocalVariable(name: "typed_args", scope: !512, file: !1, line: 664, type: !7)
!515 = !DILocalVariable(name: "param_ty", scope: !512, file: !1, line: 666, type: !7)
!516 = !DILocalVariable(name: "actual_ret_ty", scope: !512, file: !1, line: 694, type: !7)
!517 = !DILocalVariable(name: "call_name", scope: !512, file: !1, line: 695, type: !7)
!518 = !DILocalVariable(name: "raw", scope: !512, file: !1, line: 699, type: !7)
!519 = !DILocation(line: 721, column: 5, scope: !493)
!520 = !DILocation(line: 721, scope: !493)
!521 = !DILocation(line: 723, column: 5, scope: !493)
!522 = !DILocation(line: 723, scope: !493)
!523 = !DILocation(line: 724, column: 33, scope: !493)
!524 = !DILocation(line: 727, column: 5, scope: !493)
!525 = !DILocation(line: 727, scope: !493)
!526 = !DILocation(line: 728, column: 5, scope: !493)
!527 = !DILocation(line: 728, scope: !493)
!528 = !DILocation(line: 729, column: 5, scope: !493)
!529 = !DILocation(line: 730, column: 9, scope: !493)
!530 = !DILocation(line: 730, scope: !493)
!531 = !DILocation(line: 731, column: 35, scope: !493)
!532 = !DILocation(line: 734, column: 5, scope: !493)
!533 = !DILocation(line: 734, scope: !493)
!534 = !DILocation(line: 737, column: 9, scope: !493)
!535 = !DILocation(line: 737, scope: !493)
!536 = !DILocation(line: 782, column: 17, scope: !493)
!537 = !DILocation(line: 786, column: 5, scope: !493)
!538 = !DILocation(line: 786, scope: !493)
!539 = !DILocation(line: 787, column: 5, scope: !493)
!540 = !DILocation(line: 739, column: 13, scope: !493)
!541 = !DILocation(line: 739, scope: !493)
!542 = !DILocation(line: 740, column: 13, scope: !493)
!543 = !DILocation(line: 776, column: 13, scope: !493)
!544 = !DILocation(line: 750, column: 25, scope: !493)
!545 = !DILocation(line: 767, column: 13, scope: !493)
!546 = !DILocation(line: 767, scope: !493)
!547 = !DILocation(line: 768, column: 13, scope: !493)
!548 = !DILocation(line: 768, scope: !493)
!549 = !DILocation(line: 744, column: 21, scope: !493)
!550 = !DILocation(line: 744, scope: !493)
!551 = !DILocation(line: 745, column: 21, scope: !493)
!552 = !DILocation(line: 745, scope: !493)
!553 = !DILocation(line: 750, scope: !493)
!554 = !DILocation(line: 770, column: 27, scope: !493)
!555 = !DILocation(line: 772, column: 13, scope: !493)
!556 = !DILocation(line: 772, scope: !493)
!557 = !DILocation(line: 774, column: 17, scope: !493)
!558 = !DILocation(line: 780, column: 13, scope: !493)
!559 = !DILocation(line: 780, scope: !493)
!560 = distinct !DISubprogram(name: "codegen_method_call_expr", linkageName: "codegen_method_call_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !561)
!561 = !{!562, !563, !564, !565, !566, !567, !568, !569, !570, !571, !572, !573, !574, !575, !576, !577}
!562 = !DILocalVariable(name: "arg_vals", scope: !560, file: !1, line: 792, type: !7)
!563 = !DILocalVariable(name: "recv_val", scope: !560, file: !1, line: 793, type: !7)
!564 = !DILocalVariable(name: "args", scope: !560, file: !1, line: 796, type: !7)
!565 = !DILocalVariable(name: "arg_count", scope: !560, file: !1, line: 797, type: !7)
!566 = !DILocalVariable(name: "arg_val", scope: !560, file: !1, line: 799, type: !7)
!567 = !DILocalVariable(name: "total", scope: !560, file: !1, line: 803, type: !7)
!568 = !DILocalVariable(name: "typed_fn_ty", scope: !560, file: !1, line: 806, type: !7)
!569 = !DILocalVariable(name: "typed_args", scope: !560, file: !1, line: 808, type: !7)
!570 = !DILocalVariable(name: "pkey", scope: !560, file: !1, line: 813, type: !7)
!571 = !DILocalVariable(name: "ptype", scope: !560, file: !1, line: 814, type: !7)
!572 = !DILocalVariable(name: "param_ty", scope: !560, file: !1, line: 819, type: !7)
!573 = !DILocalVariable(name: "ret_type", scope: !560, file: !1, line: 836, type: !7)
!574 = !DILocalVariable(name: "call_name", scope: !560, file: !1, line: 837, type: !7)
!575 = !DILocalVariable(name: "raw", scope: !560, file: !1, line: 841, type: !7)
!576 = !DILocalVariable(name: "actual_fn_ty", scope: !560, file: !1, line: 849, type: !7)
!577 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 855, type: !7)
!578 = !DILocation(line: 792, column: 5, scope: !560)
!579 = !DILocation(line: 792, scope: !560)
!580 = !DILocation(line: 793, column: 5, scope: !560)
!581 = !DILocation(line: 793, scope: !560)
!582 = !DILocation(line: 794, column: 33, scope: !560)
!583 = !DILocation(line: 796, column: 5, scope: !560)
!584 = !DILocation(line: 796, scope: !560)
!585 = !DILocation(line: 797, column: 5, scope: !560)
!586 = !DILocation(line: 797, scope: !560)
!587 = !DILocation(line: 798, column: 5, scope: !560)
!588 = !DILocation(line: 799, column: 9, scope: !560)
!589 = !DILocation(line: 799, scope: !560)
!590 = !DILocation(line: 800, column: 35, scope: !560)
!591 = !DILocation(line: 803, column: 5, scope: !560)
!592 = !DILocation(line: 803, scope: !560)
!593 = !DILocation(line: 806, column: 9, scope: !560)
!594 = !DILocation(line: 806, scope: !560)
!595 = !DILocation(line: 851, column: 17, scope: !560)
!596 = !DILocation(line: 855, column: 5, scope: !560)
!597 = !DILocation(line: 855, scope: !560)
!598 = !DILocation(line: 856, column: 5, scope: !560)
!599 = !DILocation(line: 808, column: 13, scope: !560)
!600 = !DILocation(line: 808, scope: !560)
!601 = !DILocation(line: 809, column: 13, scope: !560)
!602 = !DILocation(line: 845, column: 13, scope: !560)
!603 = !DILocation(line: 819, column: 25, scope: !560)
!604 = !DILocation(line: 836, column: 13, scope: !560)
!605 = !DILocation(line: 836, scope: !560)
!606 = !DILocation(line: 837, column: 13, scope: !560)
!607 = !DILocation(line: 837, scope: !560)
!608 = !DILocation(line: 813, column: 21, scope: !560)
!609 = !DILocation(line: 813, scope: !560)
!610 = !DILocation(line: 814, column: 21, scope: !560)
!611 = !DILocation(line: 814, scope: !560)
!612 = !DILocation(line: 819, scope: !560)
!613 = !DILocation(line: 839, column: 27, scope: !560)
!614 = !DILocation(line: 841, column: 13, scope: !560)
!615 = !DILocation(line: 841, scope: !560)
!616 = !DILocation(line: 843, column: 17, scope: !560)
!617 = !DILocation(line: 849, column: 13, scope: !560)
!618 = !DILocation(line: 849, scope: !560)
!619 = !DILocation(line: 664, column: 5, scope: !512)
!620 = !DILocation(line: 664, scope: !512)
!621 = !DILocation(line: 665, column: 5, scope: !512)
!622 = !DILocation(line: 666, column: 9, scope: !512)
!623 = !DILocation(line: 666, scope: !512)
!624 = !DILocation(line: 694, column: 5, scope: !512)
!625 = !DILocation(line: 694, scope: !512)
!626 = !DILocation(line: 695, column: 5, scope: !512)
!627 = !DILocation(line: 695, scope: !512)
!628 = !DILocation(line: 697, column: 19, scope: !512)
!629 = !DILocation(line: 699, column: 5, scope: !512)
!630 = !DILocation(line: 699, scope: !512)
!631 = !DILocation(line: 701, column: 9, scope: !512)
!632 = !DILocation(line: 704, column: 9, scope: !512)
!633 = !DILocation(line: 707, column: 9, scope: !512)
!634 = !DILocation(line: 710, column: 9, scope: !512)
!635 = !DILocation(line: 714, column: 9, scope: !512)
