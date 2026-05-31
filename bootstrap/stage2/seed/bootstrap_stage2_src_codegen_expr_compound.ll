; ModuleID = 'bootstrap/stage2/src/codegen/expr_compound.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_compound.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"cond\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"then\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"else\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"merge\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"then.int\00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"else.int\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ifval\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.14 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xm.ptr\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.29 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.31 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.35 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"field access '.\00" }>
@.vstr.36 = internal constant <{ i64, [85 x i8] }> <{ i64 84, [85 x i8] c"' on unknown type \E2\80\94 possible cross-module struct not in current scope (P-LIVE-050)\00" }>
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"incl.end\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"slc.i64\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"chr\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"chr\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"List.__index\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"idx\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.52 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"slc.i64\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.54 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ptr\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.57 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_string_from_ptr_len\00" }>
@.vstr.58 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlit\00" }>
@.vstr.59 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"unknown struct in literal or zero fields\00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.62 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.63 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct.i64\00" }>
@.vstr.64 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"List.with_capacity\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.66 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"List.push\00" }>
@.vstr.67 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"arr.push\00" }>
@.vstr.68 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bs.diff\00" }>
@.vstr.69 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bs.width\00" }>
@.vstr.70 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bs.full\00" }>
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bs.shl\00" }>
@.vstr.72 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bs.nmask\00" }>
@.vstr.73 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bs.mask\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bs.shr\00" }>
@.vstr.75 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bs.extract\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @mmio_lookup_register(i64)

declare i64 @mmio_lookup_periph(i64)

declare i64 @mmio_codegen_reg_read(i64, i64, i64)

declare i64 @mmio_codegen_periph_read(i64, i64, i64, i64)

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

declare i64 @LLVMBuildSelect(i64, i64, i64, i64, i64)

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

declare i64 @endian_swap_on_load(i64, i64, i64, i64)

declare i64 @endian_swap_on_store(i64, i64, i64, i64)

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

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @abi_is_typed()

declare i64 @abi_set_fn_ret(i64)

declare i64 @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @digit_str(i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @push_scope(i64)

declare i64 @pop_scope(i64)

declare i64 @lookup_sym(i64, i64)

declare i64 @lookup_sym_type(i64, i64)

declare i64 @lookup_sym_list_elem_type(i64, i64)

declare i64 @lookup_struct_field_list_elem_type(i64, i64, i64)

declare i64 @codegen_typed_list_get(i64, i64, i64, i64)

declare i64 @codegen_typed_array_lit(i64, i64, i64)

define i64 @codegen_if(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %e = alloca i64, align 8
  store i64 %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !23
  %e2 = load i64, ptr %e, align 8, !dbg !22, !tbaa !23
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !22
  %cond = load i64, ptr %field, align 8, !dbg !22
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %cond), !dbg !22
  %cond_raw = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %cond_raw, align 8, !dbg !22
    #dbg_declare(ptr %cond_raw, !6, !DIExpression(), !27)
  %eq = icmp eq i64 %call, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond3, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !28, !tbaa !23
  %call5 = call i64 @codegen_target_ty_size(i64 %ctx4), !dbg !28
  %call6 = call i64 @LLVMConstInt(i64 %call5, i64 0, i64 0), !dbg !28
  ret i64 %call6, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !23
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !29
  %builder = load i64, ptr %field9, align 8, !dbg !29
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !23
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !29
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 6, !dbg !29
  %ty_i1 = load i64, ptr %field12, align 8, !dbg !29
  %call13 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call, i64 %ty_i1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !29
  %cond_val = alloca i64, align 8, !dbg !29
  store i64 %call13, ptr %cond_val, align 8, !dbg !29
    #dbg_declare(ptr %cond_val, !8, !DIExpression(), !30)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !31, !tbaa !23
  %s.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !31
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 22, !dbg !31
  %current_fn = load i64, ptr %field16, align 8, !dbg !31
  %fn_val = alloca i64, align 8, !dbg !31
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !31
    #dbg_declare(ptr %fn_val, !9, !DIExpression(), !32)
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !33, !tbaa !23
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !33
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !33
  %llvm_ctx = load i64, ptr %field19, align 8, !dbg !33
  %call20 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !33
  %then_bb = alloca i64, align 8, !dbg !33
  store i64 %call20, ptr %then_bb, align 8, !dbg !33
    #dbg_declare(ptr %then_bb, !10, !DIExpression(), !34)
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !35, !tbaa !23
  %s.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !35
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !35
  %llvm_ctx24 = load i64, ptr %field23, align 8, !dbg !35
  %call25 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx24, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !35
  %else_bb = alloca i64, align 8, !dbg !35
  store i64 %call25, ptr %else_bb, align 8, !dbg !35
    #dbg_declare(ptr %else_bb, !11, !DIExpression(), !36)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !23
  %s.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !37
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !37
  %llvm_ctx29 = load i64, ptr %field28, align 8, !dbg !37
  %call30 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx29, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !37
  %merge_bb = alloca i64, align 8, !dbg !37
  store i64 %call30, ptr %merge_bb, align 8, !dbg !37
    #dbg_declare(ptr %merge_bb, !12, !DIExpression(), !38)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !23
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !37
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !37
  %builder34 = load i64, ptr %field33, align 8, !dbg !37
  %call35 = call i64 @LLVMBuildCondBr(i64 %builder34, i64 %call13, i64 %call20, i64 %call25), !dbg !37
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !23
  %s.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !37
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 2, !dbg !37
  %builder39 = load i64, ptr %field38, align 8, !dbg !37
  %call40 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder39, i64 %call20), !dbg !37
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !23
  %call42 = call i64 @push_scope(i64 %ctx41), !dbg !37
  %then_val = alloca i64, align 8, !dbg !39
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !39, !tbaa !23
  %e44 = load i64, ptr %e, align 8, !dbg !39, !tbaa !23
  %s.ptr45 = inttoptr i64 %e44 to ptr, !dbg !39
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !39
  %then_block = load i64, ptr %field46, align 8, !dbg !39
  %call47 = call i64 @codegen_block(i64 %ctx43, i64 %then_block), !dbg !39
  store i64 %call47, ptr %then_val, align 8, !dbg !39, !tbaa !23
    #dbg_declare(ptr %then_val, !13, !DIExpression(), !40)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !39, !tbaa !23
  %call49 = call i64 @pop_scope(i64 %ctx48), !dbg !39
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !41, !tbaa !23
  %s.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !41
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !41
  %builder53 = load i64, ptr %field52, align 8, !dbg !41
  %call54 = call i64 @LLVMGetInsertBlock(i64 %builder53), !dbg !41
  %then_exit_bb = alloca i64, align 8, !dbg !41
  store i64 %call54, ptr %then_exit_bb, align 8, !dbg !41
    #dbg_declare(ptr %then_exit_bb, !14, !DIExpression(), !42)
  %call55 = call i64 @LLVMGetBasicBlockTerminator(i64 %call54), !dbg !43
  %ne = icmp ne i64 %call55, 0, !dbg !43
  %ne.i64 = zext i1 %ne to i64, !dbg !43
  %then_has_term = alloca i64, align 8, !dbg !43
  store i64 %ne.i64, ptr %then_has_term, align 8, !dbg !43
    #dbg_declare(ptr %then_has_term, !15, !DIExpression(), !44)
  %not.cmp = icmp eq i64 %ne.i64, 0, !dbg !43
  %not = zext i1 %not.cmp to i64, !dbg !43
  %and.l = trunc i64 %not to i1, !dbg !43
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !43

and.rhs:                                          ; preds = %merge
  %then_val56 = load i64, ptr %then_val, align 8, !dbg !43, !tbaa !23
  %ne57 = icmp ne i64 %then_val56, 0, !dbg !43
  %ne.i6458 = zext i1 %ne57 to i64, !dbg !43
  %and.r = trunc i64 %ne.i6458 to i1, !dbg !43
  br label %and.merge, !dbg !43

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i6458, %and.rhs ], !dbg !43
  %and.l59 = trunc i64 %and to i1, !dbg !43
  br i1 %and.l59, label %and.rhs60, label %and.merge61, !dbg !43

and.rhs60:                                        ; preds = %and.merge
  %then_val62 = load i64, ptr %then_val, align 8, !dbg !43, !tbaa !23
  %call63 = call i64 @LLVMTypeOf(i64 %then_val62), !dbg !43
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !43, !tbaa !23
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !43
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 13, !dbg !43
  %ty_ptr = load i64, ptr %field66, align 8, !dbg !43
  %eq67 = icmp eq i64 %call63, %ty_ptr, !dbg !43
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !43
  %and.r69 = trunc i64 %eq.i6468 to i1, !dbg !43
  br label %and.merge61, !dbg !43

and.merge61:                                      ; preds = %and.rhs60, %and.merge
  %and70 = phi i64 [ 0, %and.merge ], [ %eq.i6468, %and.rhs60 ], !dbg !43
  %cond71 = trunc i64 %and70 to i1, !dbg !43
  br i1 %cond71, label %then72, label %else73, !dbg !43

then72:                                           ; preds = %and.merge61
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !23
  %s.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !45
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !45
  %builder78 = load i64, ptr %field77, align 8, !dbg !45
  %then_val79 = load i64, ptr %then_val, align 8, !dbg !45, !tbaa !23
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !23
  %call81 = call i64 @codegen_target_ty_size(i64 %ctx80), !dbg !45
  %call82 = call i64 @LLVMBuildPtrToInt(i64 %builder78, i64 %then_val79, i64 %call81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !45
  store i64 %call82, ptr %then_val, align 8, !dbg !45, !tbaa !23
  br label %merge74, !dbg !45

else73:                                           ; preds = %and.merge61
  br label %merge74, !dbg !45

merge74:                                          ; preds = %else73, %then72
  %ifval = phi i64 [ %call82, %then72 ], [ 0, %else73 ], !dbg !45
  %not.cmp83 = icmp eq i64 %ne.i64, 0, !dbg !45
  %not84 = zext i1 %not.cmp83 to i64, !dbg !45
  %cond85 = trunc i64 %not84 to i1, !dbg !45
  br i1 %cond85, label %then86, label %else87, !dbg !45

then86:                                           ; preds = %merge74
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !23
  %s.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !45
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 2, !dbg !45
  %builder92 = load i64, ptr %field91, align 8, !dbg !45
  %call93 = call i64 @LLVMBuildBr(i64 %builder92, i64 %call30), !dbg !45
  br label %merge88, !dbg !45

else87:                                           ; preds = %merge74
  br label %merge88, !dbg !45

merge88:                                          ; preds = %else87, %then86
  %ifval94 = phi i64 [ %call93, %then86 ], [ 0, %else87 ], !dbg !45
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !23
  %s.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !45
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 2, !dbg !45
  %builder98 = load i64, ptr %field97, align 8, !dbg !45
  %call99 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder98, i64 %call25), !dbg !45
  %else_val = alloca i64, align 8, !dbg !46
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !46, !tbaa !23
  %call101 = call i64 @codegen_target_ty_size(i64 %ctx100), !dbg !46
  %call102 = call i64 @LLVMConstInt(i64 %call101, i64 0, i64 0), !dbg !46
  store i64 %call102, ptr %else_val, align 8, !dbg !46, !tbaa !23
    #dbg_declare(ptr %else_val, !16, !DIExpression(), !47)
  %e103 = load i64, ptr %e, align 8, !dbg !46, !tbaa !23
  %s.ptr104 = inttoptr i64 %e103 to ptr, !dbg !46
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 3, !dbg !46
  %else_branch = load i64, ptr %field105, align 8, !dbg !46
  %match.res = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res, align 8, !dbg !46
  %tag = and i64 %else_branch, 255, !dbg !46
  %tag.val = call i64 @Option.Some(), !dbg !46
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !46
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !46

match.end:                                        ; preds = %match.arm108, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !48
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !49, !tbaa !23
  %s.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !49
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 2, !dbg !49
  %builder114 = load i64, ptr %field113, align 8, !dbg !49
  %call115 = call i64 @LLVMGetInsertBlock(i64 %builder114), !dbg !49
  %else_exit_bb = alloca i64, align 8, !dbg !49
  store i64 %call115, ptr %else_exit_bb, align 8, !dbg !49
    #dbg_declare(ptr %else_exit_bb, !17, !DIExpression(), !50)
  %call116 = call i64 @LLVMGetBasicBlockTerminator(i64 %call115), !dbg !51
  %ne117 = icmp ne i64 %call116, 0, !dbg !51
  %ne.i64118 = zext i1 %ne117 to i64, !dbg !51
  %else_has_term = alloca i64, align 8, !dbg !51
  store i64 %ne.i64118, ptr %else_has_term, align 8, !dbg !51
    #dbg_declare(ptr %else_has_term, !18, !DIExpression(), !52)
  %not.cmp119 = icmp eq i64 %ne.i64118, 0, !dbg !51
  %not120 = zext i1 %not.cmp119 to i64, !dbg !51
  %and.l121 = trunc i64 %not120 to i1, !dbg !51
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !51

match.arm:                                        ; preds = %merge88
  %payload = ashr i64 %else_branch, 8, !dbg !46
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !23
  %call107 = call i64 @codegen_expr(i64 %ctx106, i64 %payload), !dbg !48
  store i64 %call107, ptr %else_val, align 8, !dbg !48, !tbaa !23
  store i64 %call107, ptr %match.res, align 8, !dbg !48
  br label %match.end, !dbg !48

match.next:                                       ; preds = %merge88
  %tag.val109 = call i64 @Option.None(), !dbg !48
  %match.cmp110 = icmp eq i64 %tag, %tag.val109, !dbg !48
  br i1 %match.cmp110, label %match.arm108, label %match.end, !dbg !48

match.arm108:                                     ; preds = %match.next
  br label %match.end, !dbg !48

and.rhs122:                                       ; preds = %match.end
  %else_val124 = load i64, ptr %else_val, align 8, !dbg !51, !tbaa !23
  %ne125 = icmp ne i64 %else_val124, 0, !dbg !51
  %ne.i64126 = zext i1 %ne125 to i64, !dbg !51
  %and.r127 = trunc i64 %ne.i64126 to i1, !dbg !51
  br label %and.merge123, !dbg !51

and.merge123:                                     ; preds = %and.rhs122, %match.end
  %and128 = phi i64 [ 0, %match.end ], [ %ne.i64126, %and.rhs122 ], !dbg !51
  %and.l129 = trunc i64 %and128 to i1, !dbg !51
  br i1 %and.l129, label %and.rhs130, label %and.merge131, !dbg !51

and.rhs130:                                       ; preds = %and.merge123
  %else_val132 = load i64, ptr %else_val, align 8, !dbg !51, !tbaa !23
  %call133 = call i64 @LLVMTypeOf(i64 %else_val132), !dbg !51
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !51, !tbaa !23
  %s.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !51
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 13, !dbg !51
  %ty_ptr137 = load i64, ptr %field136, align 8, !dbg !51
  %eq138 = icmp eq i64 %call133, %ty_ptr137, !dbg !51
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !51
  %and.r140 = trunc i64 %eq.i64139 to i1, !dbg !51
  br label %and.merge131, !dbg !51

and.merge131:                                     ; preds = %and.rhs130, %and.merge123
  %and141 = phi i64 [ 0, %and.merge123 ], [ %eq.i64139, %and.rhs130 ], !dbg !51
  %cond142 = trunc i64 %and141 to i1, !dbg !51
  br i1 %cond142, label %then143, label %else144, !dbg !51

then143:                                          ; preds = %and.merge131
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !23
  %s.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !53
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 2, !dbg !53
  %builder149 = load i64, ptr %field148, align 8, !dbg !53
  %else_val150 = load i64, ptr %else_val, align 8, !dbg !53, !tbaa !23
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !23
  %call152 = call i64 @codegen_target_ty_size(i64 %ctx151), !dbg !53
  %call153 = call i64 @LLVMBuildPtrToInt(i64 %builder149, i64 %else_val150, i64 %call152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !53
  store i64 %call153, ptr %else_val, align 8, !dbg !53, !tbaa !23
  br label %merge145, !dbg !53

else144:                                          ; preds = %and.merge131
  br label %merge145, !dbg !53

merge145:                                         ; preds = %else144, %then143
  %ifval154 = phi i64 [ %call153, %then143 ], [ 0, %else144 ], !dbg !53
  %not.cmp155 = icmp eq i64 %ne.i64118, 0, !dbg !53
  %not156 = zext i1 %not.cmp155 to i64, !dbg !53
  %cond157 = trunc i64 %not156 to i1, !dbg !53
  br i1 %cond157, label %then158, label %else159, !dbg !53

then158:                                          ; preds = %merge145
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !23
  %s.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !53
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 2, !dbg !53
  %builder164 = load i64, ptr %field163, align 8, !dbg !53
  %call165 = call i64 @LLVMBuildBr(i64 %builder164, i64 %call30), !dbg !53
  br label %merge160, !dbg !53

else159:                                          ; preds = %merge145
  br label %merge160, !dbg !53

merge160:                                         ; preds = %else159, %then158
  %ifval166 = phi i64 [ %call165, %then158 ], [ 0, %else159 ], !dbg !53
  %and.l167 = trunc i64 %ne.i64 to i1, !dbg !53
  br i1 %and.l167, label %and.rhs168, label %and.merge169, !dbg !53

and.rhs168:                                       ; preds = %merge160
  %and.r170 = trunc i64 %ne.i64118 to i1, !dbg !53
  br label %and.merge169, !dbg !53

and.merge169:                                     ; preds = %and.rhs168, %merge160
  %and171 = phi i64 [ 0, %merge160 ], [ %ne.i64118, %and.rhs168 ], !dbg !53
  %cond172 = trunc i64 %and171 to i1, !dbg !53
  br i1 %cond172, label %then173, label %else174, !dbg !53

then173:                                          ; preds = %and.merge169
  %ctx176 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !23
  %s.ptr177 = inttoptr i64 %ctx176 to ptr, !dbg !53
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 2, !dbg !53
  %builder179 = load i64, ptr %field178, align 8, !dbg !53
  %call180 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder179, i64 %call30), !dbg !53
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !23
  %call182 = call i64 @codegen_target_ty_size(i64 %ctx181), !dbg !54
  %call183 = call i64 @LLVMConstInt(i64 %call182, i64 0, i64 0), !dbg !54
  ret i64 %call183, !dbg !54

else174:                                          ; preds = %and.merge169
  br label %merge175, !dbg !54

merge175:                                         ; preds = %else174
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !23
  %s.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !54
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 2, !dbg !54
  %builder187 = load i64, ptr %field186, align 8, !dbg !54
  %call188 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder187, i64 %call30), !dbg !54
  %not.cmp189 = icmp eq i64 %ne.i64, 0, !dbg !54
  %not190 = zext i1 %not.cmp189 to i64, !dbg !54
  %and.l191 = trunc i64 %not190 to i1, !dbg !54
  br i1 %and.l191, label %and.rhs192, label %and.merge193, !dbg !54

and.rhs192:                                       ; preds = %merge175
  %not.cmp194 = icmp eq i64 %ne.i64118, 0, !dbg !54
  %not195 = zext i1 %not.cmp194 to i64, !dbg !54
  %and.r196 = trunc i64 %not195 to i1, !dbg !54
  br label %and.merge193, !dbg !54

and.merge193:                                     ; preds = %and.rhs192, %merge175
  %and197 = phi i64 [ 0, %merge175 ], [ %not195, %and.rhs192 ], !dbg !54
  %cond198 = trunc i64 %and197 to i1, !dbg !54
  br i1 %cond198, label %then199, label %else200, !dbg !54

then199:                                          ; preds = %and.merge193
  %phi_then = alloca i64, align 8, !dbg !55
  %then_val202 = load i64, ptr %then_val, align 8, !dbg !55, !tbaa !23
  store i64 %then_val202, ptr %phi_then, align 8, !dbg !55, !tbaa !23
    #dbg_declare(ptr %phi_then, !19, !DIExpression(), !56)
  %phi_then203 = load i64, ptr %phi_then, align 8, !dbg !55, !tbaa !23
  %eq204 = icmp eq i64 %phi_then203, 0, !dbg !55
  %eq.i64205 = zext i1 %eq204 to i64, !dbg !55
  %cond206 = trunc i64 %eq.i64205 to i1, !dbg !55
  br i1 %cond206, label %then207, label %else208, !dbg !55

else200:                                          ; preds = %and.merge193
  br label %merge201, !dbg !57

merge201:                                         ; preds = %else200
  %cond236 = trunc i64 %ne.i64 to i1, !dbg !57
  br i1 %cond236, label %then237, label %else238, !dbg !57

then207:                                          ; preds = %then199
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !58, !tbaa !23
  %call211 = call i64 @codegen_target_ty_size(i64 %ctx210), !dbg !58
  %call212 = call i64 @LLVMConstInt(i64 %call211, i64 0, i64 0), !dbg !58
  store i64 %call212, ptr %phi_then, align 8, !dbg !58, !tbaa !23
  br label %merge209, !dbg !58

else208:                                          ; preds = %then199
  br label %merge209, !dbg !58

merge209:                                         ; preds = %else208, %then207
  %ifval213 = phi i64 [ %call212, %then207 ], [ 0, %else208 ], !dbg !58
  %phi_else = alloca i64, align 8, !dbg !59
  %else_val214 = load i64, ptr %else_val, align 8, !dbg !59, !tbaa !23
  store i64 %else_val214, ptr %phi_else, align 8, !dbg !59, !tbaa !23
    #dbg_declare(ptr %phi_else, !20, !DIExpression(), !60)
  %phi_else215 = load i64, ptr %phi_else, align 8, !dbg !59, !tbaa !23
  %eq216 = icmp eq i64 %phi_else215, 0, !dbg !59
  %eq.i64217 = zext i1 %eq216 to i64, !dbg !59
  %cond218 = trunc i64 %eq.i64217 to i1, !dbg !59
  br i1 %cond218, label %then219, label %else220, !dbg !59

then219:                                          ; preds = %merge209
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !61, !tbaa !23
  %call223 = call i64 @codegen_target_ty_size(i64 %ctx222), !dbg !61
  %call224 = call i64 @LLVMConstInt(i64 %call223, i64 0, i64 0), !dbg !61
  store i64 %call224, ptr %phi_else, align 8, !dbg !61, !tbaa !23
  br label %merge221, !dbg !61

else220:                                          ; preds = %merge209
  br label %merge221, !dbg !61

merge221:                                         ; preds = %else220, %then219
  %ifval225 = phi i64 [ %call224, %then219 ], [ 0, %else220 ], !dbg !61
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !62, !tbaa !23
  %s.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !62
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr227, i32 0, i32 2, !dbg !62
  %builder229 = load i64, ptr %field228, align 8, !dbg !62
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !62, !tbaa !23
  %call231 = call i64 @codegen_target_ty_size(i64 %ctx230), !dbg !62
  %call232 = call i64 @LLVMBuildPhi(i64 %builder229, i64 %call231, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !62
  %phi = alloca i64, align 8, !dbg !62
  store i64 %call232, ptr %phi, align 8, !dbg !62
    #dbg_declare(ptr %phi, !21, !DIExpression(), !63)
  %phi_then233 = load i64, ptr %phi_then, align 8, !dbg !62, !tbaa !23
  %phi_else234 = load i64, ptr %phi_else, align 8, !dbg !62, !tbaa !23
  %call235 = call i64 @vela_phi_add_incoming2(i64 %call232, i64 %phi_then233, i64 %call54, i64 %phi_else234, i64 %call115), !dbg !62
  ret i64 %call232, !dbg !57

then237:                                          ; preds = %merge201
  %else_val240 = load i64, ptr %else_val, align 8, !dbg !64, !tbaa !23
  ret i64 %else_val240, !dbg !64

else238:                                          ; preds = %merge201
  br label %merge239, !dbg !64

merge239:                                         ; preds = %else238
  %then_val241 = load i64, ptr %then_val, align 8, !dbg !65, !tbaa !23
  ret i64 %then_val241, !dbg !65
}

declare i64 @codegen_expr(i64, i64)

declare i64 @codegen_block(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @resolve_cross_module_enum(i64 %0, i64 %1, i64 %2) !dbg !66 {
entry:
  %ctx = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %ctx, align 8, !dbg !65
  %enum_name = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %enum_name, align 8, !dbg !65
  %variant = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %variant, align 8, !dbg !65
  %enum_name1 = load i64, ptr %enum_name, align 8, !dbg !79, !tbaa !23
  %variant2 = load i64, ptr %variant, align 8, !dbg !79, !tbaa !23
  %call = call i64 @vela_str_concat3(i64 %enum_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %variant2), !dbg !79
  %ctor_name = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %ctor_name, align 8, !dbg !79
    #dbg_declare(ptr %ctor_name, !68, !DIExpression(), !80)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !81, !tbaa !23
  %s.ptr = inttoptr i64 %ctx3 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !81
  %module = load i64, ptr %field, align 8, !dbg !81
  %call4 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call), !dbg !81
  %existing = alloca i64, align 8, !dbg !81
  store i64 %call4, ptr %existing, align 8, !dbg !81
    #dbg_declare(ptr %existing, !69, !DIExpression(), !82)
  %call5 = call i64 @abi_is_typed(), !dbg !81
  %ne = icmp ne i64 %call5, 0, !dbg !81
  %ne.i64 = zext i1 %ne to i64, !dbg !81
  %and.l = trunc i64 %ne.i64 to i1, !dbg !81
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !81

and.rhs:                                          ; preds = %entry
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !81, !tbaa !23
  %enum_name7 = load i64, ptr %enum_name, align 8, !dbg !81, !tbaa !23
  %call8 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx6, i64 %enum_name7), !dbg !81
  %and.r = trunc i64 %call8 to i1, !dbg !81
  br label %and.merge, !dbg !81

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %call8, %and.rhs ], !dbg !81
  %cond = trunc i64 %and to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %and.merge
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !83, !tbaa !23
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !83
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 13, !dbg !83
  %ty_ptr = load i64, ptr %field11, align 8, !dbg !83
  %call12 = call i64 @LLVMFunctionType(i64 %ty_ptr, i64 0, i64 0, i64 0), !dbg !83
  %fn_ty = alloca i64, align 8, !dbg !83
  store i64 %call12, ptr %fn_ty, align 8, !dbg !83
    #dbg_declare(ptr %fn_ty, !70, !DIExpression(), !84)
  %ne13 = icmp ne i64 %call4, 0, !dbg !83
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !83
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !83
  br i1 %cond15, label %then16, label %else17, !dbg !83

else:                                             ; preds = %and.merge
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %ne53 = icmp ne i64 %call4, 0, !dbg !85
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !85
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !85
  br i1 %cond55, label %then56, label %else57, !dbg !85

then16:                                           ; preds = %then
  %no_args = alloca i64, align 8, !dbg !86
  %call19 = call i64 @List.new(), !dbg !86
  store i64 %call19, ptr %no_args, align 8, !dbg !86, !tbaa !23
    #dbg_declare(ptr %no_args, !71, !DIExpression(), !87)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !88, !tbaa !23
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !88
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !88
  %builder = load i64, ptr %field22, align 8, !dbg !88
  %no_args23 = load i64, ptr %no_args, align 8, !dbg !88, !tbaa !23
  %call24 = call i64 @vela_build_call(i64 %builder, i64 %call12, i64 %call4, i64 %no_args23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !88
  %ep = alloca i64, align 8, !dbg !88
  store i64 %call24, ptr %ep, align 8, !dbg !88
    #dbg_declare(ptr %ep, !72, !DIExpression(), !89)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !90, !tbaa !23
  %s.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !90
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !90
  %builder28 = load i64, ptr %field27, align 8, !dbg !90
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !90, !tbaa !23
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !90
  %call31 = call i64 @LLVMBuildPtrToInt(i64 %builder28, i64 %call24, i64 %call30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !90
  ret i64 %call31, !dbg !90

else17:                                           ; preds = %then
  br label %merge18, !dbg !90

merge18:                                          ; preds = %else17
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !91, !tbaa !23
  %s.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !91
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !91
  %module35 = load i64, ptr %field34, align 8, !dbg !91
  %call36 = call i64 @LLVMAddFunction(i64 %module35, i64 %call, i64 %call12), !dbg !91
  %fn_ref = alloca i64, align 8, !dbg !91
  store i64 %call36, ptr %fn_ref, align 8, !dbg !91
    #dbg_declare(ptr %fn_ref, !73, !DIExpression(), !92)
  %no_args37 = alloca i64, align 8, !dbg !93
  %call38 = call i64 @List.new(), !dbg !93
  store i64 %call38, ptr %no_args37, align 8, !dbg !93, !tbaa !23
    #dbg_declare(ptr %no_args37, !74, !DIExpression(), !94)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !95, !tbaa !23
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !95
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !95
  %builder42 = load i64, ptr %field41, align 8, !dbg !95
  %no_args43 = load i64, ptr %no_args37, align 8, !dbg !95, !tbaa !23
  %call44 = call i64 @vela_build_call(i64 %builder42, i64 %call12, i64 %call36, i64 %no_args43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !95
  %ep45 = alloca i64, align 8, !dbg !95
  store i64 %call44, ptr %ep45, align 8, !dbg !95
    #dbg_declare(ptr %ep45, !75, !DIExpression(), !96)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !85, !tbaa !23
  %s.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !85
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !85
  %builder49 = load i64, ptr %field48, align 8, !dbg !85
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !85, !tbaa !23
  %call51 = call i64 @codegen_target_ty_size(i64 %ctx50), !dbg !85
  %call52 = call i64 @LLVMBuildPtrToInt(i64 %builder49, i64 %call44, i64 %call51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !85
  ret i64 %call52, !dbg !85

then56:                                           ; preds = %merge
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !97, !tbaa !23
  %call60 = call i64 @codegen_target_ty_size(i64 %ctx59), !dbg !97
  %call61 = call i64 @LLVMFunctionType(i64 %call60, i64 0, i64 0, i64 0), !dbg !97
  %fn_ty62 = alloca i64, align 8, !dbg !97
  store i64 %call61, ptr %fn_ty62, align 8, !dbg !97
    #dbg_declare(ptr %fn_ty62, !76, !DIExpression(), !98)
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !99, !tbaa !23
  %s.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !99
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !99
  %builder66 = load i64, ptr %field65, align 8, !dbg !99
  %call67 = call i64 @vela_build_call(i64 %builder66, i64 %call61, i64 %call4, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !99
  ret i64 %call67, !dbg !99

else57:                                           ; preds = %merge
  br label %merge58, !dbg !99

merge58:                                          ; preds = %else57
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !100, !tbaa !23
  %call69 = call i64 @codegen_target_ty_size(i64 %ctx68), !dbg !100
  %call70 = call i64 @LLVMFunctionType(i64 %call69, i64 0, i64 0, i64 0), !dbg !100
  %fn_ty71 = alloca i64, align 8, !dbg !100
  store i64 %call70, ptr %fn_ty71, align 8, !dbg !100
    #dbg_declare(ptr %fn_ty71, !77, !DIExpression(), !101)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !102, !tbaa !23
  %s.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !102
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 1, !dbg !102
  %module75 = load i64, ptr %field74, align 8, !dbg !102
  %call76 = call i64 @LLVMAddFunction(i64 %module75, i64 %call, i64 %call70), !dbg !102
  %fn_ref77 = alloca i64, align 8, !dbg !102
  store i64 %call76, ptr %fn_ref77, align 8, !dbg !102
    #dbg_declare(ptr %fn_ref77, !78, !DIExpression(), !103)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !104, !tbaa !23
  %s.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !104
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !104
  %builder81 = load i64, ptr %field80, align 8, !dbg !104
  %call82 = call i64 @vela_build_call(i64 %builder81, i64 %call70, i64 %call76, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !104
  ret i64 %call82, !dbg !104
}

declare i64 @CodegenCtx.enum_type_has_payload(i64, i64)

declare i64 @List.new()

define i64 @resolve_cross_module_getter(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !105 {
entry:
  %ctx = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %ctx, align 8, !dbg !104
  %sym_type = alloca i64, align 8, !dbg !104
  store i64 %1, ptr %sym_type, align 8, !dbg !104
  %field = alloca i64, align 8, !dbg !104
  store i64 %2, ptr %field, align 8, !dbg !104
  %obj_val = alloca i64, align 8, !dbg !104
  store i64 %3, ptr %obj_val, align 8, !dbg !104
  %sym_type1 = load i64, ptr %sym_type, align 8, !dbg !113, !tbaa !23
  %field2 = load i64, ptr %field, align 8, !dbg !113, !tbaa !23
  %call = call i64 @vela_str_concat3(i64 %sym_type1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %field2), !dbg !113
  %getter = alloca i64, align 8, !dbg !113
  store i64 %call, ptr %getter, align 8, !dbg !113
    #dbg_declare(ptr %getter, !107, !DIExpression(), !114)
  %getter_args = alloca i64, align 8, !dbg !115
  %call3 = call i64 @List.new(), !dbg !115
  store i64 %call3, ptr %getter_args, align 8, !dbg !115, !tbaa !23
    #dbg_declare(ptr %getter_args, !108, !DIExpression(), !116)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !117, !tbaa !23
  %call5 = call i64 @get_or_declare_fn(i64 %ctx4, i64 %call, i64 1), !dbg !117
  %fn_ref = alloca i64, align 8, !dbg !117
  store i64 %call5, ptr %fn_ref, align 8, !dbg !117
    #dbg_declare(ptr %fn_ref, !109, !DIExpression(), !118)
  %call6 = call i64 @abi_is_typed(), !dbg !117
  %ne = icmp ne i64 %call6, 0, !dbg !117
  %ne.i64 = zext i1 %ne to i64, !dbg !117
  %cond = trunc i64 %ne.i64 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !119, !tbaa !23
  %s.ptr = inttoptr i64 %ctx7 to ptr, !dbg !119
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !119
  %builder = load i64, ptr %field8, align 8, !dbg !119
  %obj_val9 = load i64, ptr %obj_val, align 8, !dbg !119, !tbaa !23
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !119, !tbaa !23
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !119
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 13, !dbg !119
  %ty_ptr = load i64, ptr %field12, align 8, !dbg !119
  %call13 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %obj_val9, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !119
  %obj_ptr = alloca i64, align 8, !dbg !119
  store i64 %call13, ptr %obj_ptr, align 8, !dbg !119
    #dbg_declare(ptr %obj_ptr, !110, !DIExpression(), !120)
  %getter_args14 = load i64, ptr %getter_args, align 8, !dbg !119, !tbaa !23
  %call15 = call i64 @List.push(i64 %getter_args14, i64 %call13), !dbg !119
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !121, !tbaa !23
  %call17 = call i64 @codegen_target_ty_size(i64 %ctx16), !dbg !121
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !121, !tbaa !23
  %s.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !121
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 13, !dbg !121
  %ty_ptr21 = load i64, ptr %field20, align 8, !dbg !121
  %call22 = call i64 @vela_make_fn_type_i64(i64 %call17, i64 %ty_ptr21, i64 1, i64 0), !dbg !121
  %fn_ty = alloca i64, align 8, !dbg !121
  store i64 %call22, ptr %fn_ty, align 8, !dbg !121
    #dbg_declare(ptr %fn_ty, !111, !DIExpression(), !122)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !123, !tbaa !23
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !123
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !123
  %builder26 = load i64, ptr %field25, align 8, !dbg !123
  %getter_args27 = load i64, ptr %getter_args, align 8, !dbg !123, !tbaa !23
  %call28 = call i64 @vela_build_call(i64 %builder26, i64 %call22, i64 %call5, i64 %getter_args27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !123
  ret i64 %call28, !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else
  %getter_args29 = load i64, ptr %getter_args, align 8, !dbg !123, !tbaa !23
  %obj_val30 = load i64, ptr %obj_val, align 8, !dbg !123, !tbaa !23
  %call31 = call i64 @List.push(i64 %getter_args29, i64 %obj_val30), !dbg !123
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !124, !tbaa !23
  %call33 = call i64 @codegen_target_ty_size(i64 %ctx32), !dbg !124
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !124, !tbaa !23
  %call35 = call i64 @codegen_target_ty_size(i64 %ctx34), !dbg !124
  %call36 = call i64 @vela_make_fn_type_i64(i64 %call33, i64 %call35, i64 1, i64 0), !dbg !124
  %fn_ty37 = alloca i64, align 8, !dbg !124
  store i64 %call36, ptr %fn_ty37, align 8, !dbg !124
    #dbg_declare(ptr %fn_ty37, !112, !DIExpression(), !125)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !23
  %s.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !126
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !126
  %builder41 = load i64, ptr %field40, align 8, !dbg !126
  %getter_args42 = load i64, ptr %getter_args, align 8, !dbg !126, !tbaa !23
  %call43 = call i64 @vela_build_call(i64 %builder41, i64 %call36, i64 %call5, i64 %getter_args42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !126
  ret i64 %call43, !dbg !126
}

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @List.push(i64, i64)

define i64 @codegen_field(i64 %0, i64 %1) !dbg !127 {
entry:
  %ctx = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %ctx, align 8, !dbg !126
  %e = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %e, align 8, !dbg !126
  %e1 = load i64, ptr %e, align 8, !dbg !126, !tbaa !23
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !126
  %x = load i64, ptr %field, align 8, !dbg !126
  %match.res = alloca i64, align 8, !dbg !126
  store i64 0, ptr %match.res, align 8, !dbg !126
  %tag = and i64 %x, 255, !dbg !126
  %match.cmp = icmp eq i64 %tag, 0, !dbg !126
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !126

match.end:                                        ; preds = %match.arm216, %merge206
  %match.val = load i64, ptr %match.res, align 8, !dbg !177
  %e217 = load i64, ptr %e, align 8, !dbg !177, !tbaa !23
  %s.ptr218 = inttoptr i64 %e217 to ptr, !dbg !177
  %field219 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr218, i32 0, i32 0, !dbg !177
  %x220 = load i64, ptr %field219, align 8, !dbg !177
  %match.res221 = alloca i64, align 8, !dbg !177
  store i64 0, ptr %match.res221, align 8, !dbg !177
  %tag222 = and i64 %x220, 255, !dbg !177
  %match.cmp225 = icmp eq i64 %tag222, 8, !dbg !177
  br i1 %match.cmp225, label %match.arm224, label %match.next226, !dbg !177

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %x, 8, !dbg !126
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !178
  %id_name = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %id_name, align 8, !dbg !178
    #dbg_declare(ptr %id_name, !129, !DIExpression(), !179)
  %call2 = call i64 @mmio_lookup_register(i64 %call), !dbg !180
  %reg_idx = alloca i64, align 8, !dbg !180
  store i64 %call2, ptr %reg_idx, align 8, !dbg !180
    #dbg_declare(ptr %reg_idx, !130, !DIExpression(), !181)
  %ne = icmp ne i64 %call2, -1, !dbg !180
  %ne.i64 = zext i1 %ne to i64, !dbg !180
  %cond = trunc i64 %ne.i64 to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

match.next:                                       ; preds = %entry
  br label %match.arm216, !dbg !177

then:                                             ; preds = %match.arm
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !182, !tbaa !23
  %e4 = load i64, ptr %e, align 8, !dbg !182, !tbaa !23
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !182
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !182
  %field7 = load i64, ptr %field6, align 8, !dbg !182
  %call8 = call i64 @mmio_codegen_reg_read(i64 %ctx3, i64 %call2, i64 %field7), !dbg !182
  ret i64 %call8, !dbg !182

else:                                             ; preds = %match.arm
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  %call9 = call i64 @mmio_lookup_periph(i64 %call), !dbg !183
  %periph_idx = alloca i64, align 8, !dbg !183
  store i64 %call9, ptr %periph_idx, align 8, !dbg !183
    #dbg_declare(ptr %periph_idx, !131, !DIExpression(), !184)
  %ne10 = icmp ne i64 %call9, -1, !dbg !183
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !183
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !183
  br i1 %cond12, label %then13, label %else14, !dbg !183

then13:                                           ; preds = %merge
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !185, !tbaa !23
  %call17 = call i64 @codegen_target_ty_size(i64 %ctx16), !dbg !185
  %call18 = call i64 @LLVMConstInt(i64 %call17, i64 0, i64 0), !dbg !185
  ret i64 %call18, !dbg !185

else14:                                           ; preds = %merge
  br label %merge15, !dbg !185

merge15:                                          ; preds = %else14
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !186, !tbaa !23
  %e20 = load i64, ptr %e, align 8, !dbg !186, !tbaa !23
  %s.ptr21 = inttoptr i64 %e20 to ptr, !dbg !186
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !186
  %field23 = load i64, ptr %field22, align 8, !dbg !186
  %call24 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx19, i64 %call, i64 %field23), !dbg !186
  %tag25 = alloca i64, align 8, !dbg !186
  store i64 %call24, ptr %tag25, align 8, !dbg !186
    #dbg_declare(ptr %tag25, !132, !DIExpression(), !187)
  %ne26 = icmp ne i64 %call24, -1, !dbg !186
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !186
  %cond28 = trunc i64 %ne.i6427 to i1, !dbg !186
  br i1 %cond28, label %then29, label %else30, !dbg !186

then29:                                           ; preds = %merge15
  %call32 = call i64 @abi_is_typed(), !dbg !186
  %ne33 = icmp ne i64 %call32, 0, !dbg !186
  %ne.i6434 = zext i1 %ne33 to i64, !dbg !186
  %and.l = trunc i64 %ne.i6434 to i1, !dbg !186
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !186

else30:                                           ; preds = %merge15
  br label %merge31, !dbg !188

merge31:                                          ; preds = %else30
  %call70 = call i64 @byte_at(i64 %call, i64 0), !dbg !189
  %first_byte = alloca i64, align 8, !dbg !189
  store i64 %call70, ptr %first_byte, align 8, !dbg !189
    #dbg_declare(ptr %first_byte, !138, !DIExpression(), !190)
  %ge = icmp sge i64 %call70, 65, !dbg !189
  %ge.i64 = zext i1 %ge to i64, !dbg !189
  %and.l71 = trunc i64 %ge.i64 to i1, !dbg !189
  br i1 %and.l71, label %and.rhs72, label %and.merge73, !dbg !189

and.rhs:                                          ; preds = %then29
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !186, !tbaa !23
  %call36 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx35, i64 %call), !dbg !186
  %ne37 = icmp ne i64 %call36, 0, !dbg !186
  %ne.i6438 = zext i1 %ne37 to i64, !dbg !186
  %and.r = trunc i64 %ne.i6438 to i1, !dbg !186
  br label %and.merge, !dbg !186

and.merge:                                        ; preds = %and.rhs, %then29
  %and = phi i64 [ 0, %then29 ], [ %ne.i6438, %and.rhs ], !dbg !186
  %cond39 = trunc i64 %and to i1, !dbg !186
  br i1 %cond39, label %then40, label %else41, !dbg !186

then40:                                           ; preds = %and.merge
  %e43 = load i64, ptr %e, align 8, !dbg !191, !tbaa !23
  %s.ptr44 = inttoptr i64 %e43 to ptr, !dbg !191
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !191
  %field46 = load i64, ptr %field45, align 8, !dbg !191
  %call47 = call i64 @vela_str_concat3(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %field46), !dbg !191
  %ctor_name = alloca i64, align 8, !dbg !191
  store i64 %call47, ptr %ctor_name, align 8, !dbg !191
    #dbg_declare(ptr %ctor_name, !133, !DIExpression(), !192)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !193, !tbaa !23
  %call49 = call i64 @get_or_declare_fn(i64 %ctx48, i64 %call47, i64 0), !dbg !193
  %ctor_fn = alloca i64, align 8, !dbg !193
  store i64 %call49, ptr %ctor_fn, align 8, !dbg !193
    #dbg_declare(ptr %ctor_fn, !134, !DIExpression(), !194)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !195, !tbaa !23
  %s.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !195
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 13, !dbg !195
  %ty_ptr = load i64, ptr %field52, align 8, !dbg !195
  %call53 = call i64 @LLVMFunctionType(i64 %ty_ptr, i64 0, i64 0, i64 0), !dbg !195
  %ctor_ty = alloca i64, align 8, !dbg !195
  store i64 %call53, ptr %ctor_ty, align 8, !dbg !195
    #dbg_declare(ptr %ctor_ty, !135, !DIExpression(), !196)
  %no_args = alloca i64, align 8, !dbg !197
  %call54 = call i64 @List.new(), !dbg !197
  store i64 %call54, ptr %no_args, align 8, !dbg !197, !tbaa !23
    #dbg_declare(ptr %no_args, !136, !DIExpression(), !198)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !23
  %s.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !199
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !199
  %builder = load i64, ptr %field57, align 8, !dbg !199
  %no_args58 = load i64, ptr %no_args, align 8, !dbg !199, !tbaa !23
  %call59 = call i64 @vela_build_call(i64 %builder, i64 %call53, i64 %call49, i64 %no_args58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !199
  %ep = alloca i64, align 8, !dbg !199
  store i64 %call59, ptr %ep, align 8, !dbg !199
    #dbg_declare(ptr %ep, !137, !DIExpression(), !200)
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !201, !tbaa !23
  %s.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !201
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 2, !dbg !201
  %builder63 = load i64, ptr %field62, align 8, !dbg !201
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !201, !tbaa !23
  %call65 = call i64 @codegen_target_ty_size(i64 %ctx64), !dbg !201
  %call66 = call i64 @LLVMBuildPtrToInt(i64 %builder63, i64 %call59, i64 %call65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !201
  ret i64 %call66, !dbg !201

else41:                                           ; preds = %and.merge
  br label %merge42, !dbg !201

merge42:                                          ; preds = %else41
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !188, !tbaa !23
  %call68 = call i64 @codegen_target_ty_size(i64 %ctx67), !dbg !188
  %call69 = call i64 @LLVMConstInt(i64 %call68, i64 %call24, i64 0), !dbg !188
  ret i64 %call69, !dbg !188

and.rhs72:                                        ; preds = %merge31
  %le = icmp sle i64 %call70, 90, !dbg !189
  %le.i64 = zext i1 %le to i64, !dbg !189
  %and.r74 = trunc i64 %le.i64 to i1, !dbg !189
  br label %and.merge73, !dbg !189

and.merge73:                                      ; preds = %and.rhs72, %merge31
  %and75 = phi i64 [ 0, %merge31 ], [ %le.i64, %and.rhs72 ], !dbg !189
  %cond76 = trunc i64 %and75 to i1, !dbg !189
  br i1 %cond76, label %then77, label %else78, !dbg !189

then77:                                           ; preds = %and.merge73
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !23
  %call81 = call i64 @lookup_sym(i64 %ctx80, i64 %call), !dbg !189
  %eq = icmp eq i64 %call81, 0, !dbg !189
  %eq.i64 = zext i1 %eq to i64, !dbg !189
  %cond82 = trunc i64 %eq.i64 to i1, !dbg !189
  br i1 %cond82, label %then83, label %else84, !dbg !189

else78:                                           ; preds = %and.merge73
  br label %merge79, !dbg !202

merge79:                                          ; preds = %else78, %merge85
  %ifval = phi i64 [ 0, %merge85 ], [ 0, %else78 ], !dbg !202
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !203, !tbaa !23
  %call93 = call i64 @lookup_sym_type(i64 %ctx92, i64 %call), !dbg !203
  %sym_type = alloca i64, align 8, !dbg !203
  store i64 %call93, ptr %sym_type, align 8, !dbg !203
    #dbg_declare(ptr %sym_type, !140, !DIExpression(), !204)
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !205, !tbaa !23
  %call95 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx94, i64 %call93), !dbg !205
  %fcount = alloca i64, align 8, !dbg !205
  store i64 %call95, ptr %fcount, align 8, !dbg !205
    #dbg_declare(ptr %fcount, !141, !DIExpression(), !206)
  %gt = icmp sgt i64 %call95, 0, !dbg !205
  %gt.i64 = zext i1 %gt to i64, !dbg !205
  %cond96 = trunc i64 %gt.i64 to i1, !dbg !205
  br i1 %cond96, label %then97, label %else98, !dbg !205

then83:                                           ; preds = %then77
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !207, !tbaa !23
  %e87 = load i64, ptr %e, align 8, !dbg !207, !tbaa !23
  %s.ptr88 = inttoptr i64 %e87 to ptr, !dbg !207
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 1, !dbg !207
  %field90 = load i64, ptr %field89, align 8, !dbg !207
  %call91 = call i64 @resolve_cross_module_enum(i64 %ctx86, i64 %call, i64 %field90), !dbg !207
  %xr = alloca i64, align 8, !dbg !207
  store i64 %call91, ptr %xr, align 8, !dbg !207
    #dbg_declare(ptr %xr, !139, !DIExpression(), !208)
  ret i64 %call91, !dbg !202

else84:                                           ; preds = %then77
  br label %merge85, !dbg !202

merge85:                                          ; preds = %else84
  br label %merge79, !dbg !202

then97:                                           ; preds = %merge79
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !209, !tbaa !23
  %e101 = load i64, ptr %e, align 8, !dbg !209, !tbaa !23
  %s.ptr102 = inttoptr i64 %e101 to ptr, !dbg !209
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 1, !dbg !209
  %field104 = load i64, ptr %field103, align 8, !dbg !209
  %call105 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx100, i64 %call93, i64 %field104), !dbg !209
  %fidx = alloca i64, align 8, !dbg !209
  store i64 %call105, ptr %fidx, align 8, !dbg !209
    #dbg_declare(ptr %fidx, !142, !DIExpression(), !210)
  %ne106 = icmp ne i64 %call105, -1, !dbg !209
  %ne.i64107 = zext i1 %ne106 to i64, !dbg !209
  %cond108 = trunc i64 %ne.i64107 to i1, !dbg !209
  br i1 %cond108, label %then109, label %else110, !dbg !209

else98:                                           ; preds = %merge79
  br label %merge99, !dbg !211

merge99:                                          ; preds = %else98, %merge111
  %ifval201 = phi i64 [ 0, %merge111 ], [ 0, %else98 ], !dbg !211
  %call202 = call i64 @__expr_str_eq(i64 %call93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !211
  %not.cmp = icmp eq i64 %call202, 0, !dbg !211
  %not = zext i1 %not.cmp to i64, !dbg !211
  %cond203 = trunc i64 %not to i1, !dbg !211
  br i1 %cond203, label %then204, label %else205, !dbg !211

then109:                                          ; preds = %then97
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !212, !tbaa !23
  %call113 = call i64 @codegen_ident(i64 %ctx112, i64 %payload), !dbg !212
  %obj_val = alloca i64, align 8, !dbg !212
  store i64 %call113, ptr %obj_val, align 8, !dbg !212
    #dbg_declare(ptr %obj_val, !143, !DIExpression(), !213)
  %call114 = call i64 @abi_is_typed(), !dbg !212
  %ne115 = icmp ne i64 %call114, 0, !dbg !212
  %ne.i64116 = zext i1 %ne115 to i64, !dbg !212
  %cond117 = trunc i64 %ne.i64116 to i1, !dbg !212
  br i1 %cond117, label %then118, label %else119, !dbg !212

else110:                                          ; preds = %then97
  br label %merge111, !dbg !211

merge111:                                         ; preds = %else110
  br label %merge99, !dbg !211

then118:                                          ; preds = %then109
  %sty = alloca i64, align 8, !dbg !214
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !214, !tbaa !23
  %call122 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx121, i64 %call93), !dbg !214
  store i64 %call122, ptr %sty, align 8, !dbg !214, !tbaa !23
    #dbg_declare(ptr %sty, !144, !DIExpression(), !215)
  %sty123 = load i64, ptr %sty, align 8, !dbg !214, !tbaa !23
  %eq124 = icmp eq i64 %sty123, 0, !dbg !214
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !214
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !214
  br i1 %cond126, label %then127, label %else128, !dbg !214

else119:                                          ; preds = %then109
  br label %merge120, !dbg !216

merge120:                                         ; preds = %else119
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !23
  %s.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !217
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 0, !dbg !217
  %llvm_ctx168 = load i64, ptr %field167, align 8, !dbg !217
  %call169 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx168, i64 %call95), !dbg !217
  %struct_ty = alloca i64, align 8, !dbg !217
  store i64 %call169, ptr %struct_ty, align 8, !dbg !217
    #dbg_declare(ptr %struct_ty, !148, !DIExpression(), !218)
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !219, !tbaa !23
  %s.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !219
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 2, !dbg !219
  %builder173 = load i64, ptr %field172, align 8, !dbg !219
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !219, !tbaa !23
  %s.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !219
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 13, !dbg !219
  %ty_ptr177 = load i64, ptr %field176, align 8, !dbg !219
  %call178 = call i64 @LLVMBuildIntToPtr(i64 %builder173, i64 %call113, i64 %ty_ptr177, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !219
  %ptr_val = alloca i64, align 8, !dbg !219
  store i64 %call178, ptr %ptr_val, align 8, !dbg !219
    #dbg_declare(ptr %ptr_val, !149, !DIExpression(), !220)
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !221, !tbaa !23
  %s.ptr180 = inttoptr i64 %ctx179 to ptr, !dbg !221
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 2, !dbg !221
  %builder182 = load i64, ptr %field181, align 8, !dbg !221
  %call183 = call i64 @vela_build_struct_gep(i64 %builder182, i64 %call169, i64 %call178, i64 %call105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !221
  %gep184 = alloca i64, align 8, !dbg !221
  store i64 %call183, ptr %gep184, align 8, !dbg !221
    #dbg_declare(ptr %gep184, !150, !DIExpression(), !222)
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !23
  %s.ptr186 = inttoptr i64 %ctx185 to ptr, !dbg !223
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 2, !dbg !223
  %builder188 = load i64, ptr %field187, align 8, !dbg !223
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !23
  %call190 = call i64 @codegen_target_ty_size(i64 %ctx189), !dbg !223
  %e191 = load i64, ptr %e, align 8, !dbg !223, !tbaa !23
  %s.ptr192 = inttoptr i64 %e191 to ptr, !dbg !223
  %field193 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 1, !dbg !223
  %field194 = load i64, ptr %field193, align 8, !dbg !223
  %call195 = call i64 @LLVMBuildLoad2(i64 %builder188, i64 %call190, i64 %call183, i64 %field194), !dbg !223
  %raw196 = alloca i64, align 8, !dbg !223
  store i64 %call195, ptr %raw196, align 8, !dbg !223
    #dbg_declare(ptr %raw196, !151, !DIExpression(), !224)
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !23
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !23
  %call199 = call i64 @codegen_target_ty_size(i64 %ctx198), !dbg !211
  %call200 = call i64 @endian_swap_on_load(i64 %ctx197, i64 %call195, i64 %call93, i64 %call199), !dbg !211
  ret i64 %call200, !dbg !211

then127:                                          ; preds = %then118
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !23
  %s.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !225
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 0, !dbg !225
  %llvm_ctx = load i64, ptr %field132, align 8, !dbg !225
  %call133 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx, i64 %call95), !dbg !225
  store i64 %call133, ptr %sty, align 8, !dbg !225, !tbaa !23
  br label %merge129, !dbg !225

else128:                                          ; preds = %then118
  br label %merge129, !dbg !225

merge129:                                         ; preds = %else128, %then127
  %ifval134 = phi i64 [ %call133, %then127 ], [ 0, %else128 ], !dbg !225
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !23
  %s.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !226
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 2, !dbg !226
  %builder138 = load i64, ptr %field137, align 8, !dbg !226
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !23
  %s.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !226
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 13, !dbg !226
  %ty_ptr142 = load i64, ptr %field141, align 8, !dbg !226
  %call143 = call i64 @LLVMBuildIntToPtr(i64 %builder138, i64 %call113, i64 %ty_ptr142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !226
  %obj_ptr = alloca i64, align 8, !dbg !226
  store i64 %call143, ptr %obj_ptr, align 8, !dbg !226
    #dbg_declare(ptr %obj_ptr, !145, !DIExpression(), !227)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !23
  %s.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !228
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 2, !dbg !228
  %builder147 = load i64, ptr %field146, align 8, !dbg !228
  %sty148 = load i64, ptr %sty, align 8, !dbg !228, !tbaa !23
  %call149 = call i64 @vela_build_struct_gep(i64 %builder147, i64 %sty148, i64 %call143, i64 %call105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !228
  %gep = alloca i64, align 8, !dbg !228
  store i64 %call149, ptr %gep, align 8, !dbg !228
    #dbg_declare(ptr %gep, !146, !DIExpression(), !229)
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !23
  %s.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !230
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 2, !dbg !230
  %builder153 = load i64, ptr %field152, align 8, !dbg !230
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !23
  %call155 = call i64 @codegen_target_ty_size(i64 %ctx154), !dbg !230
  %e156 = load i64, ptr %e, align 8, !dbg !230, !tbaa !23
  %s.ptr157 = inttoptr i64 %e156 to ptr, !dbg !230
  %field158 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 1, !dbg !230
  %field159 = load i64, ptr %field158, align 8, !dbg !230
  %call160 = call i64 @LLVMBuildLoad2(i64 %builder153, i64 %call155, i64 %call149, i64 %field159), !dbg !230
  %raw = alloca i64, align 8, !dbg !230
  store i64 %call160, ptr %raw, align 8, !dbg !230
    #dbg_declare(ptr %raw, !147, !DIExpression(), !231)
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !216, !tbaa !23
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !216, !tbaa !23
  %call163 = call i64 @codegen_target_ty_size(i64 %ctx162), !dbg !216
  %call164 = call i64 @endian_swap_on_load(i64 %ctx161, i64 %call160, i64 %call93, i64 %call163), !dbg !216
  ret i64 %call164, !dbg !216

then204:                                          ; preds = %merge99
  %ctx207 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !23
  %call208 = call i64 @codegen_ident(i64 %ctx207, i64 %payload), !dbg !232
  %obj_val209 = alloca i64, align 8, !dbg !232
  store i64 %call208, ptr %obj_val209, align 8, !dbg !232
    #dbg_declare(ptr %obj_val209, !152, !DIExpression(), !233)
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !177, !tbaa !23
  %e211 = load i64, ptr %e, align 8, !dbg !177, !tbaa !23
  %s.ptr212 = inttoptr i64 %e211 to ptr, !dbg !177
  %field213 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr212, i32 0, i32 1, !dbg !177
  %field214 = load i64, ptr %field213, align 8, !dbg !177
  %call215 = call i64 @resolve_cross_module_getter(i64 %ctx210, i64 %call93, i64 %field214, i64 %call208), !dbg !177
  ret i64 %call215, !dbg !177

else205:                                          ; preds = %merge99
  br label %merge206, !dbg !177

merge206:                                         ; preds = %else205
  store i64 0, ptr %match.res, align 8, !dbg !177
  br label %match.end, !dbg !177

match.arm216:                                     ; preds = %match.next
  br label %match.end, !dbg !177

match.end223:                                     ; preds = %match.arm253, %match.end232
  %match.val254 = load i64, ptr %match.res221, align 8, !dbg !234
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !235, !tbaa !23
  %e256 = load i64, ptr %e, align 8, !dbg !235, !tbaa !23
  %s.ptr257 = inttoptr i64 %e256 to ptr, !dbg !235
  %field258 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr257, i32 0, i32 0, !dbg !235
  %x259 = load i64, ptr %field258, align 8, !dbg !235
  %call260 = call i64 @infer_field_expr_type(i64 %ctx255, i64 %x259), !dbg !235
  %inner_type = alloca i64, align 8, !dbg !235
  store i64 %call260, ptr %inner_type, align 8, !dbg !235
    #dbg_declare(ptr %inner_type, !156, !DIExpression(), !236)
  %e261 = load i64, ptr %e, align 8, !dbg !237, !tbaa !23
  %s.ptr262 = inttoptr i64 %e261 to ptr, !dbg !237
  %field263 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr262, i32 0, i32 1, !dbg !237
  %field264 = load i64, ptr %field263, align 8, !dbg !237
  %field_name = alloca i64, align 8, !dbg !237
  store i64 %field264, ptr %field_name, align 8, !dbg !237
    #dbg_declare(ptr %field_name, !157, !DIExpression(), !238)
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !239, !tbaa !23
  %e266 = load i64, ptr %e, align 8, !dbg !239, !tbaa !23
  %s.ptr267 = inttoptr i64 %e266 to ptr, !dbg !239
  %field268 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr267, i32 0, i32 0, !dbg !239
  %x269 = load i64, ptr %field268, align 8, !dbg !239
  %call270 = call i64 @codegen_expr(i64 %ctx265, i64 %x269), !dbg !239
  %obj = alloca i64, align 8, !dbg !239
  store i64 %call270, ptr %obj, align 8, !dbg !239
    #dbg_declare(ptr %obj, !158, !DIExpression(), !240)
  %streq = call i64 @str_eq(i64 %call260, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !239
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !239
  %strne = zext i1 %strne.cmp to i64, !dbg !239
  %cond271 = trunc i64 %strne to i1, !dbg !239
  br i1 %cond271, label %then272, label %else273, !dbg !239

match.arm224:                                     ; preds = %match.end
  %payload227 = ashr i64 %x220, 8, !dbg !177
  %call228 = call i64 @FieldExpr.__field_get_field(i64 %payload227), !dbg !241
  %entry_name = alloca i64, align 8, !dbg !241
  store i64 %call228, ptr %entry_name, align 8, !dbg !241
    #dbg_declare(ptr %entry_name, !153, !DIExpression(), !242)
  %call229 = call i64 @FieldExpr.__field_get_x(i64 %payload227), !dbg !241
  %match.res230 = alloca i64, align 8, !dbg !241
  store i64 0, ptr %match.res230, align 8, !dbg !241
  %tag231 = and i64 %call229, 255, !dbg !241
  %match.cmp234 = icmp eq i64 %tag231, 0, !dbg !241
  br i1 %match.cmp234, label %match.arm233, label %match.next235, !dbg !241

match.next226:                                    ; preds = %match.end
  br label %match.arm253, !dbg !234

match.end232:                                     ; preds = %match.arm251, %merge244
  %match.val252 = load i64, ptr %match.res230, align 8, !dbg !234
  store i64 %match.val252, ptr %match.res221, align 8, !dbg !234
  br label %match.end223, !dbg !234

match.arm233:                                     ; preds = %match.arm224
  %payload236 = ashr i64 %call229, 8, !dbg !241
  %call237 = call i64 @IdentExpr.__field_get_name(i64 %payload236), !dbg !243
  %pname = alloca i64, align 8, !dbg !243
  store i64 %call237, ptr %pname, align 8, !dbg !243
    #dbg_declare(ptr %pname, !154, !DIExpression(), !244)
  %call238 = call i64 @mmio_lookup_periph(i64 %call237), !dbg !245
  %pidx = alloca i64, align 8, !dbg !245
  store i64 %call238, ptr %pidx, align 8, !dbg !245
    #dbg_declare(ptr %pidx, !155, !DIExpression(), !246)
  %ne239 = icmp ne i64 %call238, -1, !dbg !245
  %ne.i64240 = zext i1 %ne239 to i64, !dbg !245
  %cond241 = trunc i64 %ne.i64240 to i1, !dbg !245
  br i1 %cond241, label %then242, label %else243, !dbg !245

match.next235:                                    ; preds = %match.arm224
  br label %match.arm251, !dbg !234

then242:                                          ; preds = %match.arm233
  %ctx245 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !23
  %e246 = load i64, ptr %e, align 8, !dbg !234, !tbaa !23
  %s.ptr247 = inttoptr i64 %e246 to ptr, !dbg !234
  %field248 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr247, i32 0, i32 1, !dbg !234
  %field249 = load i64, ptr %field248, align 8, !dbg !234
  %call250 = call i64 @mmio_codegen_periph_read(i64 %ctx245, i64 %call238, i64 %call228, i64 %field249), !dbg !234
  ret i64 %call250, !dbg !234

else243:                                          ; preds = %match.arm233
  br label %merge244, !dbg !234

merge244:                                         ; preds = %else243
  store i64 0, ptr %match.res230, align 8, !dbg !234
  br label %match.end232, !dbg !234

match.arm251:                                     ; preds = %match.next235
  br label %match.end232, !dbg !234

match.arm253:                                     ; preds = %match.next226
  br label %match.end223, !dbg !234

then272:                                          ; preds = %match.end223
  %ctx275 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !23
  %call276 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx275, i64 %call260), !dbg !247
  %fcount277 = alloca i64, align 8, !dbg !247
  store i64 %call276, ptr %fcount277, align 8, !dbg !247
    #dbg_declare(ptr %fcount277, !159, !DIExpression(), !248)
  %gt278 = icmp sgt i64 %call276, 0, !dbg !247
  %gt.i64279 = zext i1 %gt278 to i64, !dbg !247
  %cond280 = trunc i64 %gt.i64279 to i1, !dbg !247
  br i1 %cond280, label %then281, label %else282, !dbg !247

else273:                                          ; preds = %match.end223
  br label %merge274, !dbg !249

merge274:                                         ; preds = %else273
  %si = alloca i64, align 8, !dbg !250
  %ctx382 = load i64, ptr %ctx, align 8, !dbg !250, !tbaa !23
  %s.ptr383 = inttoptr i64 %ctx382 to ptr, !dbg !250
  %field384 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr383, i32 0, i32 28, !dbg !250
  %struct_field_names = load i64, ptr %field384, align 8, !dbg !250
  %call385 = call i64 @List.len(i64 %struct_field_names), !dbg !250
  store i64 %call385, ptr %si, align 8, !dbg !250, !tbaa !23
    #dbg_declare(ptr %si, !169, !DIExpression(), !251)
  br label %while.cond, !dbg !252

then281:                                          ; preds = %then272
  %ctx284 = load i64, ptr %ctx, align 8, !dbg !253, !tbaa !23
  %call285 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx284, i64 %call260, i64 %field264), !dbg !253
  %fidx286 = alloca i64, align 8, !dbg !253
  store i64 %call285, ptr %fidx286, align 8, !dbg !253
    #dbg_declare(ptr %fidx286, !160, !DIExpression(), !254)
  %ne287 = icmp ne i64 %call285, -1, !dbg !253
  %ne.i64288 = zext i1 %ne287 to i64, !dbg !253
  %cond289 = trunc i64 %ne.i64288 to i1, !dbg !253
  br i1 %cond289, label %then290, label %else291, !dbg !253

else282:                                          ; preds = %then272
  br label %merge283, !dbg !255

merge283:                                         ; preds = %else282, %merge292
  %ifval379 = phi i64 [ 0, %merge292 ], [ 0, %else282 ], !dbg !255
  %ctx380 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !23
  %call381 = call i64 @resolve_cross_module_getter(i64 %ctx380, i64 %call260, i64 %field264, i64 %call270), !dbg !249
  ret i64 %call381, !dbg !249

then290:                                          ; preds = %then281
  %call293 = call i64 @abi_is_typed(), !dbg !253
  %ne294 = icmp ne i64 %call293, 0, !dbg !253
  %ne.i64295 = zext i1 %ne294 to i64, !dbg !253
  %cond296 = trunc i64 %ne.i64295 to i1, !dbg !253
  br i1 %cond296, label %then297, label %else298, !dbg !253

else291:                                          ; preds = %then281
  br label %merge292, !dbg !255

merge292:                                         ; preds = %else291
  br label %merge283, !dbg !255

then297:                                          ; preds = %then290
  %sty300 = alloca i64, align 8, !dbg !256
  %ctx301 = load i64, ptr %ctx, align 8, !dbg !256, !tbaa !23
  %call302 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx301, i64 %call260), !dbg !256
  store i64 %call302, ptr %sty300, align 8, !dbg !256, !tbaa !23
    #dbg_declare(ptr %sty300, !161, !DIExpression(), !257)
  %sty303 = load i64, ptr %sty300, align 8, !dbg !256, !tbaa !23
  %eq304 = icmp eq i64 %sty303, 0, !dbg !256
  %eq.i64305 = zext i1 %eq304 to i64, !dbg !256
  %cond306 = trunc i64 %eq.i64305 to i1, !dbg !256
  br i1 %cond306, label %then307, label %else308, !dbg !256

else298:                                          ; preds = %then290
  br label %merge299, !dbg !258

merge299:                                         ; preds = %else298
  %ctx345 = load i64, ptr %ctx, align 8, !dbg !259, !tbaa !23
  %s.ptr346 = inttoptr i64 %ctx345 to ptr, !dbg !259
  %field347 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr346, i32 0, i32 0, !dbg !259
  %llvm_ctx348 = load i64, ptr %field347, align 8, !dbg !259
  %call349 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx348, i64 %call276), !dbg !259
  %struct_ty350 = alloca i64, align 8, !dbg !259
  store i64 %call349, ptr %struct_ty350, align 8, !dbg !259
    #dbg_declare(ptr %struct_ty350, !165, !DIExpression(), !260)
  %ctx351 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !23
  %s.ptr352 = inttoptr i64 %ctx351 to ptr, !dbg !261
  %field353 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr352, i32 0, i32 2, !dbg !261
  %builder354 = load i64, ptr %field353, align 8, !dbg !261
  %ctx355 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !23
  %s.ptr356 = inttoptr i64 %ctx355 to ptr, !dbg !261
  %field357 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr356, i32 0, i32 13, !dbg !261
  %ty_ptr358 = load i64, ptr %field357, align 8, !dbg !261
  %call359 = call i64 @LLVMBuildIntToPtr(i64 %builder354, i64 %call270, i64 %ty_ptr358, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !261
  %ptr_val360 = alloca i64, align 8, !dbg !261
  store i64 %call359, ptr %ptr_val360, align 8, !dbg !261
    #dbg_declare(ptr %ptr_val360, !166, !DIExpression(), !262)
  %ctx361 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !23
  %s.ptr362 = inttoptr i64 %ctx361 to ptr, !dbg !263
  %field363 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr362, i32 0, i32 2, !dbg !263
  %builder364 = load i64, ptr %field363, align 8, !dbg !263
  %call365 = call i64 @vela_build_struct_gep(i64 %builder364, i64 %call349, i64 %call359, i64 %call285, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !263
  %gep366 = alloca i64, align 8, !dbg !263
  store i64 %call365, ptr %gep366, align 8, !dbg !263
    #dbg_declare(ptr %gep366, !167, !DIExpression(), !264)
  %ctx367 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !23
  %s.ptr368 = inttoptr i64 %ctx367 to ptr, !dbg !265
  %field369 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr368, i32 0, i32 2, !dbg !265
  %builder370 = load i64, ptr %field369, align 8, !dbg !265
  %ctx371 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !23
  %call372 = call i64 @codegen_target_ty_size(i64 %ctx371), !dbg !265
  %call373 = call i64 @LLVMBuildLoad2(i64 %builder370, i64 %call372, i64 %call365, i64 %field264), !dbg !265
  %raw374 = alloca i64, align 8, !dbg !265
  store i64 %call373, ptr %raw374, align 8, !dbg !265
    #dbg_declare(ptr %raw374, !168, !DIExpression(), !266)
  %ctx375 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !23
  %ctx376 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !23
  %call377 = call i64 @codegen_target_ty_size(i64 %ctx376), !dbg !255
  %call378 = call i64 @endian_swap_on_load(i64 %ctx375, i64 %call373, i64 %call260, i64 %call377), !dbg !255
  ret i64 %call378, !dbg !255

then307:                                          ; preds = %then297
  %ctx310 = load i64, ptr %ctx, align 8, !dbg !267, !tbaa !23
  %s.ptr311 = inttoptr i64 %ctx310 to ptr, !dbg !267
  %field312 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr311, i32 0, i32 0, !dbg !267
  %llvm_ctx313 = load i64, ptr %field312, align 8, !dbg !267
  %call314 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx313, i64 %call276), !dbg !267
  store i64 %call314, ptr %sty300, align 8, !dbg !267, !tbaa !23
  br label %merge309, !dbg !267

else308:                                          ; preds = %then297
  br label %merge309, !dbg !267

merge309:                                         ; preds = %else308, %then307
  %ifval315 = phi i64 [ %call314, %then307 ], [ 0, %else308 ], !dbg !267
  %ctx316 = load i64, ptr %ctx, align 8, !dbg !268, !tbaa !23
  %s.ptr317 = inttoptr i64 %ctx316 to ptr, !dbg !268
  %field318 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr317, i32 0, i32 2, !dbg !268
  %builder319 = load i64, ptr %field318, align 8, !dbg !268
  %ctx320 = load i64, ptr %ctx, align 8, !dbg !268, !tbaa !23
  %s.ptr321 = inttoptr i64 %ctx320 to ptr, !dbg !268
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr321, i32 0, i32 13, !dbg !268
  %ty_ptr323 = load i64, ptr %field322, align 8, !dbg !268
  %call324 = call i64 @LLVMBuildIntToPtr(i64 %builder319, i64 %call270, i64 %ty_ptr323, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !268
  %obj_ptr325 = alloca i64, align 8, !dbg !268
  store i64 %call324, ptr %obj_ptr325, align 8, !dbg !268
    #dbg_declare(ptr %obj_ptr325, !162, !DIExpression(), !269)
  %ctx326 = load i64, ptr %ctx, align 8, !dbg !270, !tbaa !23
  %s.ptr327 = inttoptr i64 %ctx326 to ptr, !dbg !270
  %field328 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr327, i32 0, i32 2, !dbg !270
  %builder329 = load i64, ptr %field328, align 8, !dbg !270
  %sty330 = load i64, ptr %sty300, align 8, !dbg !270, !tbaa !23
  %call331 = call i64 @vela_build_struct_gep(i64 %builder329, i64 %sty330, i64 %call324, i64 %call285, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !270
  %gep332 = alloca i64, align 8, !dbg !270
  store i64 %call331, ptr %gep332, align 8, !dbg !270
    #dbg_declare(ptr %gep332, !163, !DIExpression(), !271)
  %ctx333 = load i64, ptr %ctx, align 8, !dbg !272, !tbaa !23
  %s.ptr334 = inttoptr i64 %ctx333 to ptr, !dbg !272
  %field335 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr334, i32 0, i32 2, !dbg !272
  %builder336 = load i64, ptr %field335, align 8, !dbg !272
  %ctx337 = load i64, ptr %ctx, align 8, !dbg !272, !tbaa !23
  %call338 = call i64 @codegen_target_ty_size(i64 %ctx337), !dbg !272
  %call339 = call i64 @LLVMBuildLoad2(i64 %builder336, i64 %call338, i64 %call331, i64 %field264), !dbg !272
  %raw340 = alloca i64, align 8, !dbg !272
  store i64 %call339, ptr %raw340, align 8, !dbg !272
    #dbg_declare(ptr %raw340, !164, !DIExpression(), !273)
  %ctx341 = load i64, ptr %ctx, align 8, !dbg !258, !tbaa !23
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !258, !tbaa !23
  %call343 = call i64 @codegen_target_ty_size(i64 %ctx342), !dbg !258
  %call344 = call i64 @endian_swap_on_load(i64 %ctx341, i64 %call339, i64 %call260, i64 %call343), !dbg !258
  ret i64 %call344, !dbg !258

while.cond:                                       ; preds = %merge400, %merge274
  %si386 = load i64, ptr %si, align 8, !dbg !252, !tbaa !23
  %gt387 = icmp sgt i64 %si386, 0, !dbg !252
  %gt.i64388 = zext i1 %gt387 to i64, !dbg !252
  %cond389 = trunc i64 %gt.i64388 to i1, !dbg !252
  br i1 %cond389, label %while.body, label %while.end, !dbg !252

while.body:                                       ; preds = %while.cond
  %si390 = load i64, ptr %si, align 8, !dbg !274, !tbaa !23
  %sub = sub i64 %si390, 1, !dbg !274
  store i64 %sub, ptr %si, align 8, !dbg !274, !tbaa !23
  %ctx391 = load i64, ptr %ctx, align 8, !dbg !274, !tbaa !23
  %s.ptr392 = inttoptr i64 %ctx391 to ptr, !dbg !274
  %field393 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr392, i32 0, i32 28, !dbg !274
  %struct_field_names394 = load i64, ptr %field393, align 8, !dbg !274
  %si395 = load i64, ptr %si, align 8, !dbg !274, !tbaa !23
  %idx = call i64 @List.__index(i64 %struct_field_names394, i64 %si395), !dbg !274
  %call396 = call i64 @str_eq(i64 %idx, i64 %field264), !dbg !274
  %cond397 = trunc i64 %call396 to i1, !dbg !274
  br i1 %cond397, label %then398, label %else399, !dbg !274

while.end:                                        ; preds = %while.cond
  %ctx465 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !23
  %call466 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %field264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [85 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !275
  %call467 = call i64 @CodegenCtx.error(i64 %ctx465, i64 %call466), !dbg !275
  ret i64 %call270, !dbg !276

then398:                                          ; preds = %while.body
  %ctx401 = load i64, ptr %ctx, align 8, !dbg !277, !tbaa !23
  %s.ptr402 = inttoptr i64 %ctx401 to ptr, !dbg !277
  %field403 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr402, i32 0, i32 27, !dbg !277
  %struct_type_names = load i64, ptr %field403, align 8, !dbg !277
  %si404 = load i64, ptr %si, align 8, !dbg !277, !tbaa !23
  %idx405 = call i64 @List.__index(i64 %struct_type_names, i64 %si404), !dbg !277
  %st = alloca i64, align 8, !dbg !277
  store i64 %idx405, ptr %st, align 8, !dbg !277
    #dbg_declare(ptr %st, !170, !DIExpression(), !278)
  %call406 = call i64 @vela_str_concat3(i64 %idx405, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %field264), !dbg !279
  %getter = alloca i64, align 8, !dbg !279
  store i64 %call406, ptr %getter, align 8, !dbg !279
    #dbg_declare(ptr %getter, !171, !DIExpression(), !280)
  %ctx407 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !23
  %s.ptr408 = inttoptr i64 %ctx407 to ptr, !dbg !281
  %field409 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr408, i32 0, i32 1, !dbg !281
  %module = load i64, ptr %field409, align 8, !dbg !281
  %call410 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call406), !dbg !281
  %gfn = alloca i64, align 8, !dbg !281
  store i64 %call410, ptr %gfn, align 8, !dbg !281
    #dbg_declare(ptr %gfn, !172, !DIExpression(), !282)
  %ne411 = icmp ne i64 %call410, 0, !dbg !281
  %ne.i64412 = zext i1 %ne411 to i64, !dbg !281
  %cond413 = trunc i64 %ne.i64412 to i1, !dbg !281
  br i1 %cond413, label %then414, label %else415, !dbg !281

else399:                                          ; preds = %while.body
  br label %merge400, !dbg !275

merge400:                                         ; preds = %else399, %merge416
  %ifval464 = phi i64 [ 0, %merge416 ], [ 0, %else399 ], !dbg !275
  br label %while.cond, !dbg !275

then414:                                          ; preds = %then398
  %gargs = alloca i64, align 8, !dbg !283
  %call417 = call i64 @List.new(), !dbg !283
  store i64 %call417, ptr %gargs, align 8, !dbg !283, !tbaa !23
    #dbg_declare(ptr %gargs, !173, !DIExpression(), !284)
  %call418 = call i64 @abi_is_typed(), !dbg !283
  %ne419 = icmp ne i64 %call418, 0, !dbg !283
  %ne.i64420 = zext i1 %ne419 to i64, !dbg !283
  %cond421 = trunc i64 %ne.i64420 to i1, !dbg !283
  br i1 %cond421, label %then422, label %else423, !dbg !283

else415:                                          ; preds = %then398
  br label %merge416, !dbg !275

merge416:                                         ; preds = %else415
  br label %merge400, !dbg !275

then422:                                          ; preds = %then414
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !23
  %s.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !285
  %field427 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr426, i32 0, i32 2, !dbg !285
  %builder428 = load i64, ptr %field427, align 8, !dbg !285
  %ctx429 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !23
  %s.ptr430 = inttoptr i64 %ctx429 to ptr, !dbg !285
  %field431 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr430, i32 0, i32 13, !dbg !285
  %ty_ptr432 = load i64, ptr %field431, align 8, !dbg !285
  %call433 = call i64 @LLVMBuildIntToPtr(i64 %builder428, i64 %call270, i64 %ty_ptr432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !285
  %obj_ptr434 = alloca i64, align 8, !dbg !285
  store i64 %call433, ptr %obj_ptr434, align 8, !dbg !285
    #dbg_declare(ptr %obj_ptr434, !174, !DIExpression(), !286)
  %gargs435 = load i64, ptr %gargs, align 8, !dbg !285, !tbaa !23
  %call436 = call i64 @List.push(i64 %gargs435, i64 %call433), !dbg !285
  %ctx437 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !23
  %call438 = call i64 @codegen_target_ty_size(i64 %ctx437), !dbg !287
  %ctx439 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !23
  %s.ptr440 = inttoptr i64 %ctx439 to ptr, !dbg !287
  %field441 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr440, i32 0, i32 13, !dbg !287
  %ty_ptr442 = load i64, ptr %field441, align 8, !dbg !287
  %call443 = call i64 @vela_make_fn_type_i64(i64 %call438, i64 %ty_ptr442, i64 1, i64 0), !dbg !287
  %gfn_ty = alloca i64, align 8, !dbg !287
  store i64 %call443, ptr %gfn_ty, align 8, !dbg !287
    #dbg_declare(ptr %gfn_ty, !175, !DIExpression(), !288)
  %ctx444 = load i64, ptr %ctx, align 8, !dbg !289, !tbaa !23
  %s.ptr445 = inttoptr i64 %ctx444 to ptr, !dbg !289
  %field446 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr445, i32 0, i32 2, !dbg !289
  %builder447 = load i64, ptr %field446, align 8, !dbg !289
  %gargs448 = load i64, ptr %gargs, align 8, !dbg !289, !tbaa !23
  %call449 = call i64 @vela_build_call(i64 %builder447, i64 %call443, i64 %call410, i64 %gargs448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !289
  ret i64 %call449, !dbg !289

else423:                                          ; preds = %then414
  br label %merge424, !dbg !289

merge424:                                         ; preds = %else423
  %gargs450 = load i64, ptr %gargs, align 8, !dbg !289, !tbaa !23
  %call451 = call i64 @List.push(i64 %gargs450, i64 %call270), !dbg !289
  %ctx452 = load i64, ptr %ctx, align 8, !dbg !290, !tbaa !23
  %call453 = call i64 @codegen_target_ty_size(i64 %ctx452), !dbg !290
  %ctx454 = load i64, ptr %ctx, align 8, !dbg !290, !tbaa !23
  %call455 = call i64 @codegen_target_ty_size(i64 %ctx454), !dbg !290
  %call456 = call i64 @vela_make_fn_type_i64(i64 %call453, i64 %call455, i64 1, i64 0), !dbg !290
  %gfn_ty457 = alloca i64, align 8, !dbg !290
  store i64 %call456, ptr %gfn_ty457, align 8, !dbg !290
    #dbg_declare(ptr %gfn_ty457, !176, !DIExpression(), !291)
  %ctx458 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !23
  %s.ptr459 = inttoptr i64 %ctx458 to ptr, !dbg !275
  %field460 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr459, i32 0, i32 2, !dbg !275
  %builder461 = load i64, ptr %field460, align 8, !dbg !275
  %gargs462 = load i64, ptr %gargs, align 8, !dbg !275, !tbaa !23
  %call463 = call i64 @vela_build_call(i64 %builder461, i64 %call456, i64 %call410, i64 %gargs462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !275
  ret i64 %call463, !dbg !275
}

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_count(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @codegen_ident(i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @CodegenCtx.error(i64, i64)

define i64 @codegen_index(i64 %0, i64 %1) !dbg !292 {
entry:
  %ctx = alloca i64, align 8, !dbg !276
  store i64 %0, ptr %ctx, align 8, !dbg !276
  %e = alloca i64, align 8, !dbg !276
  store i64 %1, ptr %e, align 8, !dbg !276
  %e1 = load i64, ptr %e, align 8, !dbg !276, !tbaa !23
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !276
  %index = load i64, ptr %field, align 8, !dbg !276
  %match.res = alloca i64, align 8, !dbg !276
  store i64 0, ptr %match.res, align 8, !dbg !276
  %tag = and i64 %index, 255, !dbg !276
  %match.cmp = icmp eq i64 %tag, 19, !dbg !276
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !276

match.end:                                        ; preds = %match.arm84
  %match.val = load i64, ptr %match.res, align 8, !dbg !319
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !23
  %e86 = load i64, ptr %e, align 8, !dbg !320, !tbaa !23
  %s.ptr87 = inttoptr i64 %e86 to ptr, !dbg !320
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !320
  %x89 = load i64, ptr %field88, align 8, !dbg !320
  %call90 = call i64 @codegen_expr(i64 %ctx85, i64 %x89), !dbg !320
  %arr = alloca i64, align 8, !dbg !320
  store i64 %call90, ptr %arr, align 8, !dbg !320
    #dbg_declare(ptr %arr, !304, !DIExpression(), !321)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !23
  %e92 = load i64, ptr %e, align 8, !dbg !322, !tbaa !23
  %s.ptr93 = inttoptr i64 %e92 to ptr, !dbg !322
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !322
  %index95 = load i64, ptr %field94, align 8, !dbg !322
  %call96 = call i64 @codegen_expr(i64 %ctx91, i64 %index95), !dbg !322
  %idx = alloca i64, align 8, !dbg !322
  store i64 %call96, ptr %idx, align 8, !dbg !322
    #dbg_declare(ptr %idx, !305, !DIExpression(), !323)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !23
  %e98 = load i64, ptr %e, align 8, !dbg !322, !tbaa !23
  %s.ptr99 = inttoptr i64 %e98 to ptr, !dbg !322
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 0, !dbg !322
  %x101 = load i64, ptr %field100, align 8, !dbg !322
  %call102 = call i64 @expr_is_string(i64 %ctx97, i64 %x101), !dbg !322
  %cond103 = trunc i64 %call102 to i1, !dbg !322
  br i1 %cond103, label %then104, label %else105, !dbg !322

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %index, 8, !dbg !276
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !23
  %e3 = load i64, ptr %e, align 8, !dbg !324, !tbaa !23
  %s.ptr4 = inttoptr i64 %e3 to ptr, !dbg !324
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !324
  %x = load i64, ptr %field5, align 8, !dbg !324
  %call = call i64 @codegen_expr(i64 %ctx2, i64 %x), !dbg !324
  %subject = alloca i64, align 8, !dbg !324
  store i64 %call, ptr %subject, align 8, !dbg !324
    #dbg_declare(ptr %subject, !294, !DIExpression(), !325)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !23
  %s.ptr7 = inttoptr i64 %payload to ptr, !dbg !326
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !326
  %start = load i64, ptr %field8, align 8, !dbg !326
  %call9 = call i64 @codegen_expr(i64 %ctx6, i64 %start), !dbg !326
  %start_val = alloca i64, align 8, !dbg !326
  store i64 %call9, ptr %start_val, align 8, !dbg !326
    #dbg_declare(ptr %start_val, !295, !DIExpression(), !327)
  %end_val = alloca i64, align 8, !dbg !328
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !328, !tbaa !23
  %s.ptr11 = inttoptr i64 %payload to ptr, !dbg !328
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !328
  %end = load i64, ptr %field12, align 8, !dbg !328
  %call13 = call i64 @codegen_expr(i64 %ctx10, i64 %end), !dbg !328
  store i64 %call13, ptr %end_val, align 8, !dbg !328, !tbaa !23
    #dbg_declare(ptr %end_val, !296, !DIExpression(), !329)
  %s.ptr14 = inttoptr i64 %payload to ptr, !dbg !328
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !328
  %inclusive = load i64, ptr %field15, align 8, !dbg !328
  %cond = trunc i64 %inclusive to i1, !dbg !328
  br i1 %cond, label %then, label %else, !dbg !328

match.next:                                       ; preds = %entry
  br label %match.arm84, !dbg !319

then:                                             ; preds = %match.arm
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !330, !tbaa !23
  %call17 = call i64 @codegen_target_ty_size(i64 %ctx16), !dbg !330
  %call18 = call i64 @LLVMConstInt(i64 %call17, i64 1, i64 0), !dbg !330
  %one = alloca i64, align 8, !dbg !330
  store i64 %call18, ptr %one, align 8, !dbg !330
    #dbg_declare(ptr %one, !297, !DIExpression(), !331)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !332, !tbaa !23
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !332
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !332
  %builder = load i64, ptr %field21, align 8, !dbg !332
  %end_val22 = load i64, ptr %end_val, align 8, !dbg !332, !tbaa !23
  %call23 = call i64 @LLVMBuildAdd(i64 %builder, i64 %end_val22, i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !332
  store i64 %call23, ptr %end_val, align 8, !dbg !332, !tbaa !23
  br label %merge, !dbg !332

else:                                             ; preds = %match.arm
  br label %merge, !dbg !332

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ 0, %else ], !dbg !332
  %sl_args = alloca i64, align 8, !dbg !333
  %call24 = call i64 @List.new(), !dbg !333
  store i64 %call24, ptr %sl_args, align 8, !dbg !333, !tbaa !23
    #dbg_declare(ptr %sl_args, !298, !DIExpression(), !334)
  %sl_args25 = load i64, ptr %sl_args, align 8, !dbg !333, !tbaa !23
  %call26 = call i64 @List.push(i64 %sl_args25, i64 %call), !dbg !333
  %sl_args27 = load i64, ptr %sl_args, align 8, !dbg !333, !tbaa !23
  %call28 = call i64 @List.push(i64 %sl_args27, i64 %call9), !dbg !333
  %sl_args29 = load i64, ptr %sl_args, align 8, !dbg !333, !tbaa !23
  %end_val30 = load i64, ptr %end_val, align 8, !dbg !333, !tbaa !23
  %call31 = call i64 @List.push(i64 %sl_args29, i64 %end_val30), !dbg !333
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !335, !tbaa !23
  %call33 = call i64 @get_or_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 3), !dbg !335
  %sl_fn = alloca i64, align 8, !dbg !335
  store i64 %call33, ptr %sl_fn, align 8, !dbg !335
    #dbg_declare(ptr %sl_fn, !299, !DIExpression(), !336)
  %call34 = call i64 @abi_is_typed(), !dbg !335
  %ne = icmp ne i64 %call34, 0, !dbg !335
  %ne.i64 = zext i1 %ne to i64, !dbg !335
  %cond35 = trunc i64 %ne.i64 to i1, !dbg !335
  br i1 %cond35, label %then36, label %else37, !dbg !335

then36:                                           ; preds = %merge
  %sl_ptypes = alloca i64, align 8, !dbg !337
  %call39 = call i64 @List.new(), !dbg !337
  store i64 %call39, ptr %sl_ptypes, align 8, !dbg !337, !tbaa !23
    #dbg_declare(ptr %sl_ptypes, !300, !DIExpression(), !338)
  %sl_ptypes40 = load i64, ptr %sl_ptypes, align 8, !dbg !337, !tbaa !23
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !337, !tbaa !23
  %s.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !337
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 13, !dbg !337
  %ty_ptr = load i64, ptr %field43, align 8, !dbg !337
  %call44 = call i64 @List.push(i64 %sl_ptypes40, i64 %ty_ptr), !dbg !337
  %sl_ptypes45 = load i64, ptr %sl_ptypes, align 8, !dbg !337, !tbaa !23
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !337, !tbaa !23
  %call47 = call i64 @codegen_target_ty_size(i64 %ctx46), !dbg !337
  %call48 = call i64 @List.push(i64 %sl_ptypes45, i64 %call47), !dbg !337
  %sl_ptypes49 = load i64, ptr %sl_ptypes, align 8, !dbg !337, !tbaa !23
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !337, !tbaa !23
  %call51 = call i64 @codegen_target_ty_size(i64 %ctx50), !dbg !337
  %call52 = call i64 @List.push(i64 %sl_ptypes49, i64 %call51), !dbg !337
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !339, !tbaa !23
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !339
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 13, !dbg !339
  %ty_ptr56 = load i64, ptr %field55, align 8, !dbg !339
  %sl_ptypes57 = load i64, ptr %sl_ptypes, align 8, !dbg !339, !tbaa !23
  %call58 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr56, i64 %sl_ptypes57, i64 0), !dbg !339
  %sl_ty = alloca i64, align 8, !dbg !339
  store i64 %call58, ptr %sl_ty, align 8, !dbg !339
    #dbg_declare(ptr %sl_ty, !301, !DIExpression(), !340)
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !23
  %s.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !341
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !341
  %builder62 = load i64, ptr %field61, align 8, !dbg !341
  %sl_args63 = load i64, ptr %sl_args, align 8, !dbg !341, !tbaa !23
  %call64 = call i64 @vela_build_call(i64 %builder62, i64 %call58, i64 %call33, i64 %sl_args63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !341
  %sl_raw = alloca i64, align 8, !dbg !341
  store i64 %call64, ptr %sl_raw, align 8, !dbg !341
    #dbg_declare(ptr %sl_raw, !302, !DIExpression(), !342)
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !23
  %s.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !343
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 2, !dbg !343
  %builder68 = load i64, ptr %field67, align 8, !dbg !343
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !23
  %call70 = call i64 @codegen_target_ty_size(i64 %ctx69), !dbg !343
  %call71 = call i64 @LLVMBuildPtrToInt(i64 %builder68, i64 %call64, i64 %call70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !343
  ret i64 %call71, !dbg !343

else37:                                           ; preds = %merge
  br label %merge38, !dbg !343

merge38:                                          ; preds = %else37
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !344, !tbaa !23
  %call73 = call i64 @codegen_target_ty_size(i64 %ctx72), !dbg !344
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !344, !tbaa !23
  %call75 = call i64 @codegen_target_ty_size(i64 %ctx74), !dbg !344
  %call76 = call i64 @vela_make_fn_type_i64(i64 %call73, i64 %call75, i64 3, i64 0), !dbg !344
  %sl_ty77 = alloca i64, align 8, !dbg !344
  store i64 %call76, ptr %sl_ty77, align 8, !dbg !344
    #dbg_declare(ptr %sl_ty77, !303, !DIExpression(), !345)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !23
  %s.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !319
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !319
  %builder81 = load i64, ptr %field80, align 8, !dbg !319
  %sl_args82 = load i64, ptr %sl_args, align 8, !dbg !319, !tbaa !23
  %call83 = call i64 @vela_build_call(i64 %builder81, i64 %call76, i64 %call33, i64 %sl_args82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !319
  ret i64 %call83, !dbg !319

match.arm84:                                      ; preds = %match.next
  br label %match.end, !dbg !319

then104:                                          ; preds = %match.end
  %ba_args = alloca i64, align 8, !dbg !346
  %call107 = call i64 @List.new(), !dbg !346
  store i64 %call107, ptr %ba_args, align 8, !dbg !346, !tbaa !23
    #dbg_declare(ptr %ba_args, !306, !DIExpression(), !347)
  %ba_args108 = load i64, ptr %ba_args, align 8, !dbg !346, !tbaa !23
  %call109 = call i64 @List.push(i64 %ba_args108, i64 %call90), !dbg !346
  %ba_args110 = load i64, ptr %ba_args, align 8, !dbg !346, !tbaa !23
  %call111 = call i64 @List.push(i64 %ba_args110, i64 %call96), !dbg !346
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !348, !tbaa !23
  %call113 = call i64 @get_or_declare_fn(i64 %ctx112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 2), !dbg !348
  %ba_fn = alloca i64, align 8, !dbg !348
  store i64 %call113, ptr %ba_fn, align 8, !dbg !348
    #dbg_declare(ptr %ba_fn, !307, !DIExpression(), !349)
  %call114 = call i64 @abi_is_typed(), !dbg !348
  %ne115 = icmp ne i64 %call114, 0, !dbg !348
  %ne.i64116 = zext i1 %ne115 to i64, !dbg !348
  %cond117 = trunc i64 %ne.i64116 to i1, !dbg !348
  br i1 %cond117, label %then118, label %else119, !dbg !348

else105:                                          ; preds = %match.end
  br label %merge106, !dbg !350

merge106:                                         ; preds = %else105
  %index_args = alloca i64, align 8, !dbg !351
  %call154 = call i64 @List.new(), !dbg !351
  store i64 %call154, ptr %index_args, align 8, !dbg !351, !tbaa !23
    #dbg_declare(ptr %index_args, !311, !DIExpression(), !352)
  %index_args155 = load i64, ptr %index_args, align 8, !dbg !351, !tbaa !23
  %call156 = call i64 @List.push(i64 %index_args155, i64 %call90), !dbg !351
  %index_args157 = load i64, ptr %index_args, align 8, !dbg !351, !tbaa !23
  %call158 = call i64 @List.push(i64 %index_args157, i64 %call96), !dbg !351
  %e159 = load i64, ptr %e, align 8, !dbg !351, !tbaa !23
  %s.ptr160 = inttoptr i64 %e159 to ptr, !dbg !351
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 0, !dbg !351
  %x162 = load i64, ptr %field161, align 8, !dbg !351
  %match.res163 = alloca i64, align 8, !dbg !351
  store i64 0, ptr %match.res163, align 8, !dbg !351
  %tag164 = and i64 %x162, 255, !dbg !351
  %match.cmp167 = icmp eq i64 %tag164, 0, !dbg !351
  br i1 %match.cmp167, label %match.arm166, label %match.next168, !dbg !351

then118:                                          ; preds = %then104
  %ba_ptypes = alloca i64, align 8, !dbg !353
  %call121 = call i64 @List.new(), !dbg !353
  store i64 %call121, ptr %ba_ptypes, align 8, !dbg !353, !tbaa !23
    #dbg_declare(ptr %ba_ptypes, !308, !DIExpression(), !354)
  %ba_ptypes122 = load i64, ptr %ba_ptypes, align 8, !dbg !353, !tbaa !23
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !353, !tbaa !23
  %s.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !353
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 13, !dbg !353
  %ty_ptr126 = load i64, ptr %field125, align 8, !dbg !353
  %call127 = call i64 @List.push(i64 %ba_ptypes122, i64 %ty_ptr126), !dbg !353
  %ba_ptypes128 = load i64, ptr %ba_ptypes, align 8, !dbg !353, !tbaa !23
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !353, !tbaa !23
  %call130 = call i64 @codegen_target_ty_size(i64 %ctx129), !dbg !353
  %call131 = call i64 @List.push(i64 %ba_ptypes128, i64 %call130), !dbg !353
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !355, !tbaa !23
  %call133 = call i64 @codegen_target_ty_size(i64 %ctx132), !dbg !355
  %ba_ptypes134 = load i64, ptr %ba_ptypes, align 8, !dbg !355, !tbaa !23
  %call135 = call i64 @vela_make_fn_type_typed(i64 %call133, i64 %ba_ptypes134, i64 0), !dbg !355
  %ba_ty = alloca i64, align 8, !dbg !355
  store i64 %call135, ptr %ba_ty, align 8, !dbg !355
    #dbg_declare(ptr %ba_ty, !309, !DIExpression(), !356)
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !357, !tbaa !23
  %s.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !357
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 2, !dbg !357
  %builder139 = load i64, ptr %field138, align 8, !dbg !357
  %ba_args140 = load i64, ptr %ba_args, align 8, !dbg !357, !tbaa !23
  %call141 = call i64 @vela_build_call(i64 %builder139, i64 %call135, i64 %call113, i64 %ba_args140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !357
  ret i64 %call141, !dbg !357

else119:                                          ; preds = %then104
  br label %merge120, !dbg !357

merge120:                                         ; preds = %else119
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !358, !tbaa !23
  %call143 = call i64 @codegen_target_ty_size(i64 %ctx142), !dbg !358
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !358, !tbaa !23
  %call145 = call i64 @codegen_target_ty_size(i64 %ctx144), !dbg !358
  %call146 = call i64 @vela_make_fn_type_i64(i64 %call143, i64 %call145, i64 2, i64 0), !dbg !358
  %ba_ty147 = alloca i64, align 8, !dbg !358
  store i64 %call146, ptr %ba_ty147, align 8, !dbg !358
    #dbg_declare(ptr %ba_ty147, !310, !DIExpression(), !359)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !350, !tbaa !23
  %s.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !350
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 2, !dbg !350
  %builder151 = load i64, ptr %field150, align 8, !dbg !350
  %ba_args152 = load i64, ptr %ba_args, align 8, !dbg !350, !tbaa !23
  %call153 = call i64 @vela_build_call(i64 %builder151, i64 %call146, i64 %call113, i64 %ba_args152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !350
  ret i64 %call153, !dbg !350

match.end165:                                     ; preds = %match.arm216, %match.end187, %merge176
  %match.val217 = load i64, ptr %match.res163, align 8, !dbg !360
  %ctx218 = load i64, ptr %ctx, align 8, !dbg !361, !tbaa !23
  %call219 = call i64 @get_or_declare_fn(i64 %ctx218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 2), !dbg !361
  %fn_ref = alloca i64, align 8, !dbg !361
  store i64 %call219, ptr %fn_ref, align 8, !dbg !361
    #dbg_declare(ptr %fn_ref, !317, !DIExpression(), !362)
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !363, !tbaa !23
  %call221 = call i64 @codegen_target_ty_size(i64 %ctx220), !dbg !363
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !363, !tbaa !23
  %call223 = call i64 @codegen_target_ty_size(i64 %ctx222), !dbg !363
  %call224 = call i64 @vela_make_fn_type_i64(i64 %call221, i64 %call223, i64 2, i64 0), !dbg !363
  %fn_ty = alloca i64, align 8, !dbg !363
  store i64 %call224, ptr %fn_ty, align 8, !dbg !363
    #dbg_declare(ptr %fn_ty, !318, !DIExpression(), !364)
  %ctx225 = load i64, ptr %ctx, align 8, !dbg !365, !tbaa !23
  %s.ptr226 = inttoptr i64 %ctx225 to ptr, !dbg !365
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr226, i32 0, i32 2, !dbg !365
  %builder228 = load i64, ptr %field227, align 8, !dbg !365
  %index_args229 = load i64, ptr %index_args, align 8, !dbg !365, !tbaa !23
  %call230 = call i64 @vela_build_call(i64 %builder228, i64 %call224, i64 %call219, i64 %index_args229, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !365
  ret i64 %call230, !dbg !365

match.arm166:                                     ; preds = %merge106
  %payload169 = ashr i64 %x162, 8, !dbg !351
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !366, !tbaa !23
  %call171 = call i64 @IdentExpr.__field_get_name(i64 %payload169), !dbg !366
  %call172 = call i64 @lookup_sym_list_elem_type(i64 %ctx170, i64 %call171), !dbg !366
  %idx_elem_t = alloca i64, align 8, !dbg !366
  store i64 %call172, ptr %idx_elem_t, align 8, !dbg !366
    #dbg_declare(ptr %idx_elem_t, !312, !DIExpression(), !367)
  %streq = call i64 @str_eq(i64 %call172, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !366
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !366
  %strne = zext i1 %strne.cmp to i64, !dbg !366
  %cond173 = trunc i64 %strne to i1, !dbg !366
  br i1 %cond173, label %then174, label %else175, !dbg !366

match.next168:                                    ; preds = %merge106
  %match.cmp180 = icmp eq i64 %tag164, 8, !dbg !368
  br i1 %match.cmp180, label %match.arm179, label %match.next181, !dbg !368

then174:                                          ; preds = %match.arm166
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !368, !tbaa !23
  %call178 = call i64 @codegen_typed_list_get(i64 %ctx177, i64 %call90, i64 %call96, i64 %call172), !dbg !368
  ret i64 %call178, !dbg !368

else175:                                          ; preds = %match.arm166
  br label %merge176, !dbg !368

merge176:                                         ; preds = %else175
  store i64 0, ptr %match.res163, align 8, !dbg !368
  br label %match.end165, !dbg !368

match.arm179:                                     ; preds = %match.next168
  %payload182 = ashr i64 %x162, 8, !dbg !368
  %call183 = call i64 @FieldExpr.__field_get_field(i64 %payload182), !dbg !369
  %fe_field = alloca i64, align 8, !dbg !369
  store i64 %call183, ptr %fe_field, align 8, !dbg !369
    #dbg_declare(ptr %fe_field, !313, !DIExpression(), !370)
  %call184 = call i64 @FieldExpr.__field_get_x(i64 %payload182), !dbg !369
  %match.res185 = alloca i64, align 8, !dbg !369
  store i64 0, ptr %match.res185, align 8, !dbg !369
  %tag186 = and i64 %call184, 255, !dbg !369
  %match.cmp189 = icmp eq i64 %tag186, 0, !dbg !369
  br i1 %match.cmp189, label %match.arm188, label %match.next190, !dbg !369

match.next181:                                    ; preds = %match.next168
  br label %match.arm216, !dbg !360

match.end187:                                     ; preds = %match.arm214, %merge201
  %match.val215 = load i64, ptr %match.res185, align 8, !dbg !360
  store i64 %match.val215, ptr %match.res163, align 8, !dbg !360
  br label %match.end165, !dbg !360

match.arm188:                                     ; preds = %match.arm179
  %payload191 = ashr i64 %call184, 8, !dbg !369
  %call192 = call i64 @IdentExpr.__field_get_name(i64 %payload191), !dbg !371
  %recv_name = alloca i64, align 8, !dbg !371
  store i64 %call192, ptr %recv_name, align 8, !dbg !371
    #dbg_declare(ptr %recv_name, !314, !DIExpression(), !372)
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !373, !tbaa !23
  %call194 = call i64 @lookup_sym_type(i64 %ctx193, i64 %call192), !dbg !373
  %recv_type = alloca i64, align 8, !dbg !373
  store i64 %call194, ptr %recv_type, align 8, !dbg !373
    #dbg_declare(ptr %recv_type, !315, !DIExpression(), !374)
  %streq195 = call i64 @str_eq(i64 %call194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !373
  %strne.cmp196 = icmp eq i64 %streq195, 0, !dbg !373
  %strne197 = zext i1 %strne.cmp196 to i64, !dbg !373
  %cond198 = trunc i64 %strne197 to i1, !dbg !373
  br i1 %cond198, label %then199, label %else200, !dbg !373

match.next190:                                    ; preds = %match.arm179
  br label %match.arm214, !dbg !360

then199:                                          ; preds = %match.arm188
  %ctx202 = load i64, ptr %ctx, align 8, !dbg !375, !tbaa !23
  %call203 = call i64 @lookup_struct_field_list_elem_type(i64 %ctx202, i64 %call194, i64 %call183), !dbg !375
  %fld_elem_t = alloca i64, align 8, !dbg !375
  store i64 %call203, ptr %fld_elem_t, align 8, !dbg !375
    #dbg_declare(ptr %fld_elem_t, !316, !DIExpression(), !376)
  %streq204 = call i64 @str_eq(i64 %call203, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !375
  %strne.cmp205 = icmp eq i64 %streq204, 0, !dbg !375
  %strne206 = zext i1 %strne.cmp205 to i64, !dbg !375
  %cond207 = trunc i64 %strne206 to i1, !dbg !375
  br i1 %cond207, label %then208, label %else209, !dbg !375

else200:                                          ; preds = %match.arm188
  br label %merge201, !dbg !360

merge201:                                         ; preds = %else200, %merge210
  %ifval213 = phi i64 [ 0, %merge210 ], [ 0, %else200 ], !dbg !360
  store i64 %ifval213, ptr %match.res185, align 8, !dbg !360
  br label %match.end187, !dbg !360

then208:                                          ; preds = %then199
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !360, !tbaa !23
  %call212 = call i64 @codegen_typed_list_get(i64 %ctx211, i64 %call90, i64 %call96, i64 %call203), !dbg !360
  ret i64 %call212, !dbg !360

else209:                                          ; preds = %then199
  br label %merge210, !dbg !360

merge210:                                         ; preds = %else209
  br label %merge201, !dbg !360

match.arm214:                                     ; preds = %match.next190
  br label %match.end187, !dbg !360

match.arm216:                                     ; preds = %match.next181
  br label %match.end165, !dbg !360
}

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_slice(i64 %0, i64 %1) !dbg !377 {
entry:
  %ctx = alloca i64, align 8, !dbg !365
  store i64 %0, ptr %ctx, align 8, !dbg !365
  %e = alloca i64, align 8, !dbg !365
  store i64 %1, ptr %e, align 8, !dbg !365
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !388, !tbaa !23
  %e2 = load i64, ptr %e, align 8, !dbg !388, !tbaa !23
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !388
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !388
  %x = load i64, ptr %field, align 8, !dbg !388
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %x), !dbg !388
  %subject = alloca i64, align 8, !dbg !388
  store i64 %call, ptr %subject, align 8, !dbg !388
    #dbg_declare(ptr %subject, !379, !DIExpression(), !389)
  %low = alloca i64, align 8, !dbg !390
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !390, !tbaa !23
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !390
  %call5 = call i64 @LLVMConstInt(i64 %call4, i64 0, i64 0), !dbg !390
  store i64 %call5, ptr %low, align 8, !dbg !390, !tbaa !23
    #dbg_declare(ptr %low, !380, !DIExpression(), !391)
  %e6 = load i64, ptr %e, align 8, !dbg !390, !tbaa !23
  %s.ptr7 = inttoptr i64 %e6 to ptr, !dbg !390
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !390
  %low9 = load i64, ptr %field8, align 8, !dbg !390
  %match.res = alloca i64, align 8, !dbg !390
  store i64 0, ptr %match.res, align 8, !dbg !390
  %tag = and i64 %low9, 255, !dbg !390
  %tag.val = call i64 @Option.Some(), !dbg !390
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !390
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !390

match.end:                                        ; preds = %match.arm12, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !392
  %high = alloca i64, align 8, !dbg !393
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !23
  %call16 = call i64 @codegen_target_ty_size(i64 %ctx15), !dbg !393
  %call17 = call i64 @LLVMConstInt(i64 %call16, i64 0, i64 0), !dbg !393
  store i64 %call17, ptr %high, align 8, !dbg !393, !tbaa !23
    #dbg_declare(ptr %high, !381, !DIExpression(), !394)
  %e18 = load i64, ptr %e, align 8, !dbg !393, !tbaa !23
  %s.ptr19 = inttoptr i64 %e18 to ptr, !dbg !393
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !393
  %high21 = load i64, ptr %field20, align 8, !dbg !393
  %match.res22 = alloca i64, align 8, !dbg !393
  store i64 0, ptr %match.res22, align 8, !dbg !393
  %tag23 = and i64 %high21, 255, !dbg !393
  %tag.val26 = call i64 @Option.Some(), !dbg !393
  %match.cmp27 = icmp eq i64 %tag23, %tag.val26, !dbg !393
  br i1 %match.cmp27, label %match.arm25, label %match.next28, !dbg !393

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %low9, 8, !dbg !390
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !392, !tbaa !23
  %call11 = call i64 @codegen_expr(i64 %ctx10, i64 %payload), !dbg !392
  store i64 %call11, ptr %low, align 8, !dbg !392, !tbaa !23
  store i64 %call11, ptr %match.res, align 8, !dbg !392
  br label %match.end, !dbg !392

match.next:                                       ; preds = %entry
  %tag.val13 = call i64 @Option.None(), !dbg !392
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !392
  br i1 %match.cmp14, label %match.arm12, label %match.end, !dbg !392

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !392

match.end24:                                      ; preds = %match.arm32, %match.next28, %match.arm25
  %match.val35 = load i64, ptr %match.res22, align 8, !dbg !395
  %sl_args = alloca i64, align 8, !dbg !396
  %call36 = call i64 @List.new(), !dbg !396
  store i64 %call36, ptr %sl_args, align 8, !dbg !396, !tbaa !23
    #dbg_declare(ptr %sl_args, !382, !DIExpression(), !397)
  %sl_args37 = load i64, ptr %sl_args, align 8, !dbg !396, !tbaa !23
  %call38 = call i64 @List.push(i64 %sl_args37, i64 %call), !dbg !396
  %sl_args39 = load i64, ptr %sl_args, align 8, !dbg !396, !tbaa !23
  %low40 = load i64, ptr %low, align 8, !dbg !396, !tbaa !23
  %call41 = call i64 @List.push(i64 %sl_args39, i64 %low40), !dbg !396
  %sl_args42 = load i64, ptr %sl_args, align 8, !dbg !396, !tbaa !23
  %high43 = load i64, ptr %high, align 8, !dbg !396, !tbaa !23
  %call44 = call i64 @List.push(i64 %sl_args42, i64 %high43), !dbg !396
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !398, !tbaa !23
  %call46 = call i64 @get_or_declare_fn(i64 %ctx45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 3), !dbg !398
  %sl_fn = alloca i64, align 8, !dbg !398
  store i64 %call46, ptr %sl_fn, align 8, !dbg !398
    #dbg_declare(ptr %sl_fn, !383, !DIExpression(), !399)
  %call47 = call i64 @abi_is_typed(), !dbg !398
  %ne = icmp ne i64 %call47, 0, !dbg !398
  %ne.i64 = zext i1 %ne to i64, !dbg !398
  %cond = trunc i64 %ne.i64 to i1, !dbg !398
  br i1 %cond, label %then, label %else, !dbg !398

match.arm25:                                      ; preds = %match.end
  %payload29 = ashr i64 %high21, 8, !dbg !393
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !395, !tbaa !23
  %call31 = call i64 @codegen_expr(i64 %ctx30, i64 %payload29), !dbg !395
  store i64 %call31, ptr %high, align 8, !dbg !395, !tbaa !23
  store i64 %call31, ptr %match.res22, align 8, !dbg !395
  br label %match.end24, !dbg !395

match.next28:                                     ; preds = %match.end
  %tag.val33 = call i64 @Option.None(), !dbg !395
  %match.cmp34 = icmp eq i64 %tag23, %tag.val33, !dbg !395
  br i1 %match.cmp34, label %match.arm32, label %match.end24, !dbg !395

match.arm32:                                      ; preds = %match.next28
  br label %match.end24, !dbg !395

then:                                             ; preds = %match.end24
  %sl_ptypes = alloca i64, align 8, !dbg !400
  %call48 = call i64 @List.new(), !dbg !400
  store i64 %call48, ptr %sl_ptypes, align 8, !dbg !400, !tbaa !23
    #dbg_declare(ptr %sl_ptypes, !384, !DIExpression(), !401)
  %sl_ptypes49 = load i64, ptr %sl_ptypes, align 8, !dbg !400, !tbaa !23
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !23
  %s.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !400
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 13, !dbg !400
  %ty_ptr = load i64, ptr %field52, align 8, !dbg !400
  %call53 = call i64 @List.push(i64 %sl_ptypes49, i64 %ty_ptr), !dbg !400
  %sl_ptypes54 = load i64, ptr %sl_ptypes, align 8, !dbg !400, !tbaa !23
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !23
  %call56 = call i64 @codegen_target_ty_size(i64 %ctx55), !dbg !400
  %call57 = call i64 @List.push(i64 %sl_ptypes54, i64 %call56), !dbg !400
  %sl_ptypes58 = load i64, ptr %sl_ptypes, align 8, !dbg !400, !tbaa !23
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !23
  %call60 = call i64 @codegen_target_ty_size(i64 %ctx59), !dbg !400
  %call61 = call i64 @List.push(i64 %sl_ptypes58, i64 %call60), !dbg !400
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !402, !tbaa !23
  %s.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !402
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 13, !dbg !402
  %ty_ptr65 = load i64, ptr %field64, align 8, !dbg !402
  %sl_ptypes66 = load i64, ptr %sl_ptypes, align 8, !dbg !402, !tbaa !23
  %call67 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr65, i64 %sl_ptypes66, i64 0), !dbg !402
  %sl_ty = alloca i64, align 8, !dbg !402
  store i64 %call67, ptr %sl_ty, align 8, !dbg !402
    #dbg_declare(ptr %sl_ty, !385, !DIExpression(), !403)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !23
  %s.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !404
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !404
  %builder = load i64, ptr %field70, align 8, !dbg !404
  %sl_args71 = load i64, ptr %sl_args, align 8, !dbg !404, !tbaa !23
  %call72 = call i64 @vela_build_call(i64 %builder, i64 %call67, i64 %call46, i64 %sl_args71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !404
  %sl_raw = alloca i64, align 8, !dbg !404
  store i64 %call72, ptr %sl_raw, align 8, !dbg !404
    #dbg_declare(ptr %sl_raw, !386, !DIExpression(), !405)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !406, !tbaa !23
  %s.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !406
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !406
  %builder76 = load i64, ptr %field75, align 8, !dbg !406
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !406, !tbaa !23
  %call78 = call i64 @codegen_target_ty_size(i64 %ctx77), !dbg !406
  %call79 = call i64 @LLVMBuildPtrToInt(i64 %builder76, i64 %call72, i64 %call78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !406
  ret i64 %call79, !dbg !406

else:                                             ; preds = %match.end24
  br label %merge, !dbg !406

merge:                                            ; preds = %else
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !407, !tbaa !23
  %call81 = call i64 @codegen_target_ty_size(i64 %ctx80), !dbg !407
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !407, !tbaa !23
  %call83 = call i64 @codegen_target_ty_size(i64 %ctx82), !dbg !407
  %call84 = call i64 @vela_make_fn_type_i64(i64 %call81, i64 %call83, i64 3, i64 0), !dbg !407
  %sl_ty85 = alloca i64, align 8, !dbg !407
  store i64 %call84, ptr %sl_ty85, align 8, !dbg !407
    #dbg_declare(ptr %sl_ty85, !387, !DIExpression(), !408)
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !409, !tbaa !23
  %s.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !409
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 2, !dbg !409
  %builder89 = load i64, ptr %field88, align 8, !dbg !409
  %sl_args90 = load i64, ptr %sl_args, align 8, !dbg !409, !tbaa !23
  %call91 = call i64 @vela_build_call(i64 %builder89, i64 %call84, i64 %call46, i64 %sl_args90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !409
  ret i64 %call91, !dbg !409
}

define i64 @codegen_struct_lit(i64 %0, i64 %1) !dbg !410 {
entry:
  %ctx = alloca i64, align 8, !dbg !409
  store i64 %0, ptr %ctx, align 8, !dbg !409
  %e = alloca i64, align 8, !dbg !409
  store i64 %1, ptr %e, align 8, !dbg !409
  %e1 = load i64, ptr %e, align 8, !dbg !441, !tbaa !23
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !441
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !441
  %type_name = load i64, ptr %field, align 8, !dbg !441
  %sname = alloca i64, align 8, !dbg !441
  store i64 %type_name, ptr %sname, align 8, !dbg !441
    #dbg_declare(ptr %sname, !412, !DIExpression(), !442)
  %streq = call i64 @str_eq(i64 %type_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !441
  %cond = trunc i64 %streq to i1, !dbg !441
  br i1 %cond, label %then, label %else, !dbg !441

then:                                             ; preds = %entry
  %e2 = load i64, ptr %e, align 8, !dbg !443, !tbaa !23
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !443
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !443
  %fields = load i64, ptr %field4, align 8, !dbg !443
  %inits = alloca i64, align 8, !dbg !443
  store i64 %fields, ptr %inits, align 8, !dbg !443
    #dbg_declare(ptr %inits, !413, !DIExpression(), !444)
  %call = call i64 @List.len(i64 %fields), !dbg !445
  %init_count = alloca i64, align 8, !dbg !445
  store i64 %call, ptr %init_count, align 8, !dbg !445
    #dbg_declare(ptr %init_count, !414, !DIExpression(), !446)
  %ptr_val = alloca i64, align 8, !dbg !447
  store i64 0, ptr %ptr_val, align 8, !dbg !447, !tbaa !23
    #dbg_declare(ptr %ptr_val, !415, !DIExpression(), !448)
  %len_val = alloca i64, align 8, !dbg !449
  store i64 0, ptr %len_val, align 8, !dbg !449, !tbaa !23
    #dbg_declare(ptr %len_val, !416, !DIExpression(), !450)
  %si = alloca i64, align 8, !dbg !451
  store i64 0, ptr %si, align 8, !dbg !451
  br label %for.cond, !dbg !451

else:                                             ; preds = %entry
  br label %merge, !dbg !452

merge:                                            ; preds = %else
  %e40 = load i64, ptr %e, align 8, !dbg !453, !tbaa !23
  %s.ptr41 = inttoptr i64 %e40 to ptr, !dbg !453
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !453
  %type_name43 = load i64, ptr %field42, align 8, !dbg !453
  %sname44 = alloca i64, align 8, !dbg !453
  store i64 %type_name43, ptr %sname44, align 8, !dbg !453
    #dbg_declare(ptr %sname44, !424, !DIExpression(), !454)
  %field_count = alloca i64, align 8, !dbg !455
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !455, !tbaa !23
  %call46 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx45, i64 %type_name43), !dbg !455
  store i64 %call46, ptr %field_count, align 8, !dbg !455, !tbaa !23
    #dbg_declare(ptr %field_count, !425, !DIExpression(), !456)
  %field_count47 = load i64, ptr %field_count, align 8, !dbg !455, !tbaa !23
  %eq = icmp eq i64 %field_count47, 0, !dbg !455
  %eq.i64 = zext i1 %eq to i64, !dbg !455
  %cond48 = trunc i64 %eq.i64 to i1, !dbg !455
  br i1 %cond48, label %then49, label %else50, !dbg !455

for.cond:                                         ; preds = %for.inc, %then
  %i = load i64, ptr %si, align 8, !dbg !451
  %cmp = icmp slt i64 %i, %call, !dbg !451
  br i1 %cmp, label %for.body, label %for.end, !dbg !451

for.body:                                         ; preds = %for.cond
  %si5 = load i64, ptr %si, align 8, !dbg !457, !tbaa !23
  %idx = call i64 @List.__index(i64 %fields, i64 %si5), !dbg !457
  %init_s = alloca i64, align 8, !dbg !457
  store i64 %idx, ptr %init_s, align 8, !dbg !457
    #dbg_declare(ptr %init_s, !417, !DIExpression(), !458)
  %call6 = call i64 @FieldInit.__field_get_name(i64 %idx), !dbg !459
  %fname = alloca i64, align 8, !dbg !459
  store i64 %call6, ptr %fname, align 8, !dbg !459
    #dbg_declare(ptr %fname, !418, !DIExpression(), !460)
  %call7 = call i64 @FieldInit.__field_get_value(i64 %idx), !dbg !461
  %fval_expr = alloca i64, align 8, !dbg !461
  store i64 %call7, ptr %fval_expr, align 8, !dbg !461
    #dbg_declare(ptr %fval_expr, !419, !DIExpression(), !462)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !463, !tbaa !23
  %call9 = call i64 @codegen_expr(i64 %ctx8, i64 %call7), !dbg !463
  %fval = alloca i64, align 8, !dbg !463
  store i64 %call9, ptr %fval, align 8, !dbg !463
    #dbg_declare(ptr %fval, !420, !DIExpression(), !464)
  %streq10 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !463
  %cond11 = trunc i64 %streq10 to i1, !dbg !463
  br i1 %cond11, label %then12, label %else13, !dbg !463

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %si, align 8, !dbg !465
  %i.next = add i64 %i.cur, 1, !dbg !465
  store i64 %i.next, ptr %si, align 8, !dbg !465
  br label %for.cond, !dbg !465

for.end:                                          ; preds = %for.cond
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !466, !tbaa !23
  %call22 = call i64 @get_or_declare_fn(i64 %ctx21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 2), !dbg !466
  %sfn = alloca i64, align 8, !dbg !466
  store i64 %call22, ptr %sfn, align 8, !dbg !466
    #dbg_declare(ptr %sfn, !421, !DIExpression(), !467)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !468, !tbaa !23
  %call24 = call i64 @codegen_target_ty_size(i64 %ctx23), !dbg !468
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !468, !tbaa !23
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !468
  %call27 = call i64 @vela_make_fn_type_i64(i64 %call24, i64 %call26, i64 2, i64 0), !dbg !468
  %sft = alloca i64, align 8, !dbg !468
  store i64 %call27, ptr %sft, align 8, !dbg !468
    #dbg_declare(ptr %sft, !422, !DIExpression(), !469)
  %sargs = alloca i64, align 8, !dbg !470
  %call28 = call i64 @List.new(), !dbg !470
  store i64 %call28, ptr %sargs, align 8, !dbg !470, !tbaa !23
    #dbg_declare(ptr %sargs, !423, !DIExpression(), !471)
  %sargs29 = load i64, ptr %sargs, align 8, !dbg !470, !tbaa !23
  %ptr_val30 = load i64, ptr %ptr_val, align 8, !dbg !470, !tbaa !23
  %call31 = call i64 @List.push(i64 %sargs29, i64 %ptr_val30), !dbg !470
  %sargs32 = load i64, ptr %sargs, align 8, !dbg !470, !tbaa !23
  %len_val33 = load i64, ptr %len_val, align 8, !dbg !470, !tbaa !23
  %call34 = call i64 @List.push(i64 %sargs32, i64 %len_val33), !dbg !470
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !452, !tbaa !23
  %s.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !452
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !452
  %builder = load i64, ptr %field37, align 8, !dbg !452
  %sargs38 = load i64, ptr %sargs, align 8, !dbg !452, !tbaa !23
  %call39 = call i64 @vela_build_call(i64 %builder, i64 %call27, i64 %call22, i64 %sargs38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !452
  ret i64 %call39, !dbg !452

then12:                                           ; preds = %for.body
  store i64 %call9, ptr %ptr_val, align 8, !dbg !472, !tbaa !23
  br label %merge14, !dbg !472

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !472

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %call9, %then12 ], [ 0, %else13 ], !dbg !472
  %streq15 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !472
  %cond16 = trunc i64 %streq15 to i1, !dbg !472
  br i1 %cond16, label %then17, label %else18, !dbg !472

then17:                                           ; preds = %merge14
  store i64 %call9, ptr %len_val, align 8, !dbg !465, !tbaa !23
  br label %merge19, !dbg !465

else18:                                           ; preds = %merge14
  br label %merge19, !dbg !465

merge19:                                          ; preds = %else18, %then17
  %ifval20 = phi i64 [ %call9, %then17 ], [ 0, %else18 ], !dbg !465
  br label %for.inc, !dbg !465

then49:                                           ; preds = %merge
  %e52 = load i64, ptr %e, align 8, !dbg !473, !tbaa !23
  %s.ptr53 = inttoptr i64 %e52 to ptr, !dbg !473
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 3, !dbg !473
  %fields55 = load i64, ptr %field54, align 8, !dbg !473
  %inits56 = alloca i64, align 8, !dbg !473
  store i64 %fields55, ptr %inits56, align 8, !dbg !473
    #dbg_declare(ptr %inits56, !426, !DIExpression(), !474)
  %call57 = call i64 @List.len(i64 %fields55), !dbg !475
  %init_count58 = alloca i64, align 8, !dbg !475
  store i64 %call57, ptr %init_count58, align 8, !dbg !475
    #dbg_declare(ptr %init_count58, !427, !DIExpression(), !476)
  %eq59 = icmp eq i64 %call57, 0, !dbg !475
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !475
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !475
  br i1 %cond61, label %then62, label %else63, !dbg !475

else50:                                           ; preds = %merge
  br label %merge51, !dbg !477

merge51:                                          ; preds = %else50, %for.end73
  %ifval86 = phi i64 [ %call57, %for.end73 ], [ 0, %else50 ], !dbg !477
  %struct_ty = alloca i64, align 8, !dbg !478
  store i64 0, ptr %struct_ty, align 8, !dbg !478, !tbaa !23
    #dbg_declare(ptr %struct_ty, !430, !DIExpression(), !479)
  %call87 = call i64 @abi_is_typed(), !dbg !478
  %ne = icmp ne i64 %call87, 0, !dbg !478
  %ne.i64 = zext i1 %ne to i64, !dbg !478
  %cond88 = trunc i64 %ne.i64 to i1, !dbg !478
  br i1 %cond88, label %then89, label %else90, !dbg !478

then62:                                           ; preds = %then49
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !475, !tbaa !23
  %call66 = call i64 @CodegenCtx.error(i64 %ctx65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !475
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !480, !tbaa !23
  %call68 = call i64 @codegen_target_ty_size(i64 %ctx67), !dbg !480
  %call69 = call i64 @LLVMConstInt(i64 %call68, i64 0, i64 0), !dbg !480
  ret i64 %call69, !dbg !480

else63:                                           ; preds = %then49
  br label %merge64, !dbg !480

merge64:                                          ; preds = %else63
  %ri = alloca i64, align 8, !dbg !481
  store i64 0, ptr %ri, align 8, !dbg !481
  br label %for.cond70, !dbg !481

for.cond70:                                       ; preds = %for.inc72, %merge64
  %i74 = load i64, ptr %ri, align 8, !dbg !481
  %cmp75 = icmp slt i64 %i74, %call57, !dbg !481
  br i1 %cmp75, label %for.body71, label %for.end73, !dbg !481

for.body71:                                       ; preds = %for.cond70
  %ri76 = load i64, ptr %ri, align 8, !dbg !482, !tbaa !23
  %idx77 = call i64 @List.__index(i64 %fields55, i64 %ri76), !dbg !482
  %init_r = alloca i64, align 8, !dbg !482
  store i64 %idx77, ptr %init_r, align 8, !dbg !482
    #dbg_declare(ptr %init_r, !428, !DIExpression(), !483)
  %call78 = call i64 @FieldInit.__field_get_name(i64 %idx77), !dbg !484
  %rname = alloca i64, align 8, !dbg !484
  store i64 %call78, ptr %rname, align 8, !dbg !484
    #dbg_declare(ptr %rname, !429, !DIExpression(), !485)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !23
  %ri80 = load i64, ptr %ri, align 8, !dbg !484, !tbaa !23
  %call81 = call i64 @CodegenCtx.register_struct_field(i64 %ctx79, i64 %type_name43, i64 %call78, i64 %ri80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !484
  br label %for.inc72, !dbg !484

for.inc72:                                        ; preds = %for.body71
  %i.cur82 = load i64, ptr %ri, align 8, !dbg !484
  %i.next83 = add i64 %i.cur82, 1, !dbg !484
  store i64 %i.next83, ptr %ri, align 8, !dbg !484
  br label %for.cond70, !dbg !484

for.end73:                                        ; preds = %for.cond70
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !23
  %call85 = call i64 @CodegenCtx.register_struct_count(i64 %ctx84, i64 %type_name43, i64 %call57), !dbg !484
  store i64 %call57, ptr %field_count, align 8, !dbg !477, !tbaa !23
  br label %merge51, !dbg !477

then89:                                           ; preds = %merge51
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !486, !tbaa !23
  %call93 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx92, i64 %type_name43), !dbg !486
  store i64 %call93, ptr %struct_ty, align 8, !dbg !486, !tbaa !23
  br label %merge91, !dbg !486

else90:                                           ; preds = %merge51
  br label %merge91, !dbg !486

merge91:                                          ; preds = %else90, %then89
  %ifval94 = phi i64 [ %call93, %then89 ], [ 0, %else90 ], !dbg !486
  %struct_ty95 = load i64, ptr %struct_ty, align 8, !dbg !486, !tbaa !23
  %eq96 = icmp eq i64 %struct_ty95, 0, !dbg !486
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !486
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !486
  br i1 %cond98, label %then99, label %else100, !dbg !486

then99:                                           ; preds = %merge91
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !487, !tbaa !23
  %s.ptr103 = inttoptr i64 %ctx102 to ptr, !dbg !487
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !487
  %llvm_ctx = load i64, ptr %field104, align 8, !dbg !487
  %field_count105 = load i64, ptr %field_count, align 8, !dbg !487, !tbaa !23
  %call106 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx, i64 %field_count105), !dbg !487
  store i64 %call106, ptr %struct_ty, align 8, !dbg !487, !tbaa !23
  br label %merge101, !dbg !487

else100:                                          ; preds = %merge91
  br label %merge101, !dbg !487

merge101:                                         ; preds = %else100, %then99
  %ifval107 = phi i64 [ %call106, %then99 ], [ 0, %else100 ], !dbg !487
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !488, !tbaa !23
  %s.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !488
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 2, !dbg !488
  %builder111 = load i64, ptr %field110, align 8, !dbg !488
  %struct_ty112 = load i64, ptr %struct_ty, align 8, !dbg !488, !tbaa !23
  %call113 = call i64 @LLVMBuildMalloc(i64 %builder111, i64 %struct_ty112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !488
  %alloca = alloca i64, align 8, !dbg !488
  store i64 %call113, ptr %alloca, align 8, !dbg !488
    #dbg_declare(ptr %alloca, !431, !DIExpression(), !489)
  %e114 = load i64, ptr %e, align 8, !dbg !490, !tbaa !23
  %s.ptr115 = inttoptr i64 %e114 to ptr, !dbg !490
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 3, !dbg !490
  %fields117 = load i64, ptr %field116, align 8, !dbg !490
  %inits118 = alloca i64, align 8, !dbg !490
  store i64 %fields117, ptr %inits118, align 8, !dbg !490
    #dbg_declare(ptr %inits118, !432, !DIExpression(), !491)
  %call119 = call i64 @List.len(i64 %fields117), !dbg !492
  %init_count120 = alloca i64, align 8, !dbg !492
  store i64 %call119, ptr %init_count120, align 8, !dbg !492
    #dbg_declare(ptr %init_count120, !433, !DIExpression(), !493)
  %fi = alloca i64, align 8, !dbg !494
  store i64 0, ptr %fi, align 8, !dbg !494
  br label %for.cond121, !dbg !494

for.cond121:                                      ; preds = %for.inc123, %merge101
  %i125 = load i64, ptr %fi, align 8, !dbg !494
  %cmp126 = icmp slt i64 %i125, %call119, !dbg !494
  br i1 %cmp126, label %for.body122, label %for.end124, !dbg !494

for.body122:                                      ; preds = %for.cond121
  %fi127 = load i64, ptr %fi, align 8, !dbg !495, !tbaa !23
  %idx128 = call i64 @List.__index(i64 %fields117, i64 %fi127), !dbg !495
  %init_i = alloca i64, align 8, !dbg !495
  store i64 %idx128, ptr %init_i, align 8, !dbg !495
    #dbg_declare(ptr %init_i, !434, !DIExpression(), !496)
  %call129 = call i64 @FieldInit.__field_get_name(i64 %idx128), !dbg !497
  %fname130 = alloca i64, align 8, !dbg !497
  store i64 %call129, ptr %fname130, align 8, !dbg !497
    #dbg_declare(ptr %fname130, !435, !DIExpression(), !498)
  %call131 = call i64 @FieldInit.__field_get_value(i64 %idx128), !dbg !499
  %fval_expr132 = alloca i64, align 8, !dbg !499
  store i64 %call131, ptr %fval_expr132, align 8, !dbg !499
    #dbg_declare(ptr %fval_expr132, !436, !DIExpression(), !500)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !501, !tbaa !23
  %call134 = call i64 @codegen_expr(i64 %ctx133, i64 %call131), !dbg !501
  %fval135 = alloca i64, align 8, !dbg !501
  store i64 %call134, ptr %fval135, align 8, !dbg !501
    #dbg_declare(ptr %fval135, !437, !DIExpression(), !502)
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !503, !tbaa !23
  %call137 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx136, i64 %type_name43, i64 %call129), !dbg !503
  %idx138 = alloca i64, align 8, !dbg !503
  store i64 %call137, ptr %idx138, align 8, !dbg !503
    #dbg_declare(ptr %idx138, !438, !DIExpression(), !504)
  %ne139 = icmp ne i64 %call137, -1, !dbg !503
  %ne.i64140 = zext i1 %ne139 to i64, !dbg !503
  %cond141 = trunc i64 %ne.i64140 to i1, !dbg !503
  br i1 %cond141, label %then142, label %else143, !dbg !503

for.inc123:                                       ; preds = %merge144
  %i.cur176 = load i64, ptr %fi, align 8, !dbg !505
  %i.next177 = add i64 %i.cur176, 1, !dbg !505
  store i64 %i.next177, ptr %fi, align 8, !dbg !505
  br label %for.cond121, !dbg !505

for.end124:                                       ; preds = %for.cond121
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !506, !tbaa !23
  %s.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !506
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 2, !dbg !506
  %builder181 = load i64, ptr %field180, align 8, !dbg !506
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !506, !tbaa !23
  %call183 = call i64 @codegen_target_ty_size(i64 %ctx182), !dbg !506
  %call184 = call i64 @LLVMBuildPtrToInt(i64 %builder181, i64 %call113, i64 %call183, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !506
  ret i64 %call184, !dbg !506

then142:                                          ; preds = %for.body122
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !507, !tbaa !23
  %s.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !507
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 2, !dbg !507
  %builder148 = load i64, ptr %field147, align 8, !dbg !507
  %struct_ty149 = load i64, ptr %struct_ty, align 8, !dbg !507, !tbaa !23
  %call150 = call i64 @vela_build_struct_gep(i64 %builder148, i64 %struct_ty149, i64 %call113, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !507
  %gep = alloca i64, align 8, !dbg !507
  store i64 %call150, ptr %gep, align 8, !dbg !507
    #dbg_declare(ptr %gep, !439, !DIExpression(), !508)
  %ne151 = icmp ne i64 %call134, 0, !dbg !507
  %ne.i64152 = zext i1 %ne151 to i64, !dbg !507
  %cond153 = trunc i64 %ne.i64152 to i1, !dbg !507
  br i1 %cond153, label %then154, label %else155, !dbg !507

else143:                                          ; preds = %for.body122
  br label %merge144, !dbg !505

merge144:                                         ; preds = %else143, %merge156
  %ifval175 = phi i64 [ %ifval174, %merge156 ], [ 0, %else143 ], !dbg !505
  br label %for.inc123, !dbg !505

then154:                                          ; preds = %then142
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !505, !tbaa !23
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !505, !tbaa !23
  %call159 = call i64 @codegen_target_ty_size(i64 %ctx158), !dbg !505
  %call160 = call i64 @endian_swap_on_store(i64 %ctx157, i64 %call134, i64 %type_name43, i64 %call159), !dbg !505
  %swapped = alloca i64, align 8, !dbg !505
  store i64 %call160, ptr %swapped, align 8, !dbg !505
    #dbg_declare(ptr %swapped, !440, !DIExpression(), !509)
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !505, !tbaa !23
  %s.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !505
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 2, !dbg !505
  %builder164 = load i64, ptr %field163, align 8, !dbg !505
  %call165 = call i64 @LLVMBuildStore(i64 %builder164, i64 %call160, i64 %call150), !dbg !505
  br label %merge156, !dbg !505

else155:                                          ; preds = %then142
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !505, !tbaa !23
  %s.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !505
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 2, !dbg !505
  %builder169 = load i64, ptr %field168, align 8, !dbg !505
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !505, !tbaa !23
  %call171 = call i64 @codegen_target_ty_size(i64 %ctx170), !dbg !505
  %call172 = call i64 @LLVMConstInt(i64 %call171, i64 0, i64 0), !dbg !505
  %call173 = call i64 @LLVMBuildStore(i64 %builder169, i64 %call172, i64 %call150), !dbg !505
  br label %merge156, !dbg !505

merge156:                                         ; preds = %else155, %then154
  %ifval174 = phi i64 [ %call165, %then154 ], [ %call173, %else155 ], !dbg !505
  br label %merge144, !dbg !505
}

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

define i64 @codegen_array_lit(i64 %0, i64 %1) !dbg !510 {
entry:
  %ctx = alloca i64, align 8, !dbg !506
  store i64 %0, ptr %ctx, align 8, !dbg !506
  %e = alloca i64, align 8, !dbg !506
  store i64 %1, ptr %e, align 8, !dbg !506
  %e1 = load i64, ptr %e, align 8, !dbg !523, !tbaa !23
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !523
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !523
  %elems = load i64, ptr %field, align 8, !dbg !523
  %elems2 = alloca i64, align 8, !dbg !523
  store i64 %elems, ptr %elems2, align 8, !dbg !523
    #dbg_declare(ptr %elems2, !512, !DIExpression(), !524)
  %call = call i64 @List.len(i64 %elems), !dbg !525
  %count = alloca i64, align 8, !dbg !525
  store i64 %call, ptr %count, align 8, !dbg !525
    #dbg_declare(ptr %count, !513, !DIExpression(), !526)
  %eq = icmp eq i64 %call, 0, !dbg !525
  %eq.i64 = zext i1 %eq to i64, !dbg !525
  %cond = trunc i64 %eq.i64 to i1, !dbg !525
  br i1 %cond, label %then, label %else, !dbg !525

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !527, !tbaa !23
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !527
  %call5 = call i64 @LLVMConstInt(i64 %call4, i64 0, i64 0), !dbg !527
  ret i64 %call5, !dbg !527

else:                                             ; preds = %entry
  br label %merge, !dbg !527

merge:                                            ; preds = %else
  %cap_args = alloca i64, align 8, !dbg !528
  %call6 = call i64 @List.new(), !dbg !528
  store i64 %call6, ptr %cap_args, align 8, !dbg !528, !tbaa !23
    #dbg_declare(ptr %cap_args, !514, !DIExpression(), !529)
  %cap_args7 = load i64, ptr %cap_args, align 8, !dbg !528, !tbaa !23
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !528, !tbaa !23
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !528
  %call10 = call i64 @LLVMConstInt(i64 %call9, i64 %call, i64 0), !dbg !528
  %call11 = call i64 @List.push(i64 %cap_args7, i64 %call10), !dbg !528
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !530, !tbaa !23
  %call13 = call i64 @get_or_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 1), !dbg !530
  %cap_fn = alloca i64, align 8, !dbg !530
  store i64 %call13, ptr %cap_fn, align 8, !dbg !530
    #dbg_declare(ptr %cap_fn, !515, !DIExpression(), !531)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !532, !tbaa !23
  %call15 = call i64 @codegen_target_ty_size(i64 %ctx14), !dbg !532
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !532, !tbaa !23
  %call17 = call i64 @codegen_target_ty_size(i64 %ctx16), !dbg !532
  %call18 = call i64 @vela_make_fn_type_i64(i64 %call15, i64 %call17, i64 1, i64 0), !dbg !532
  %cap_ty = alloca i64, align 8, !dbg !532
  store i64 %call18, ptr %cap_ty, align 8, !dbg !532
    #dbg_declare(ptr %cap_ty, !516, !DIExpression(), !533)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !534, !tbaa !23
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !534
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !534
  %builder = load i64, ptr %field21, align 8, !dbg !534
  %cap_args22 = load i64, ptr %cap_args, align 8, !dbg !534, !tbaa !23
  %call23 = call i64 @vela_build_call(i64 %builder, i64 %call18, i64 %call13, i64 %cap_args22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !534
  %list_val = alloca i64, align 8, !dbg !534
  store i64 %call23, ptr %list_val, align 8, !dbg !534
    #dbg_declare(ptr %list_val, !517, !DIExpression(), !535)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !536, !tbaa !23
  %call25 = call i64 @get_or_declare_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 2), !dbg !536
  %push_fn = alloca i64, align 8, !dbg !536
  store i64 %call25, ptr %push_fn, align 8, !dbg !536
    #dbg_declare(ptr %push_fn, !518, !DIExpression(), !537)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !538, !tbaa !23
  %call27 = call i64 @codegen_target_ty_size(i64 %ctx26), !dbg !538
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !538, !tbaa !23
  %call29 = call i64 @codegen_target_ty_size(i64 %ctx28), !dbg !538
  %call30 = call i64 @vela_make_fn_type_i64(i64 %call27, i64 %call29, i64 2, i64 0), !dbg !538
  %push_ty = alloca i64, align 8, !dbg !538
  store i64 %call30, ptr %push_ty, align 8, !dbg !538
    #dbg_declare(ptr %push_ty, !519, !DIExpression(), !539)
  %ei = alloca i64, align 8, !dbg !540
  store i64 0, ptr %ei, align 8, !dbg !540
  br label %for.cond, !dbg !540

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ei, align 8, !dbg !540
  %cmp = icmp slt i64 %i, %call, !dbg !540
  br i1 %cmp, label %for.body, label %for.end, !dbg !540

for.body:                                         ; preds = %for.cond
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !541, !tbaa !23
  %ei32 = load i64, ptr %ei, align 8, !dbg !541, !tbaa !23
  %idx = call i64 @List.__index(i64 %elems, i64 %ei32), !dbg !541
  %call33 = call i64 @codegen_expr(i64 %ctx31, i64 %idx), !dbg !541
  %elem_val = alloca i64, align 8, !dbg !541
  store i64 %call33, ptr %elem_val, align 8, !dbg !541
    #dbg_declare(ptr %elem_val, !520, !DIExpression(), !542)
  %push_args = alloca i64, align 8, !dbg !543
  %call34 = call i64 @List.new(), !dbg !543
  store i64 %call34, ptr %push_args, align 8, !dbg !543, !tbaa !23
    #dbg_declare(ptr %push_args, !521, !DIExpression(), !544)
  %push_args35 = load i64, ptr %push_args, align 8, !dbg !543, !tbaa !23
  %call36 = call i64 @List.push(i64 %push_args35, i64 %call23), !dbg !543
  %ne = icmp ne i64 %call33, 0, !dbg !543
  %ne.i64 = zext i1 %ne to i64, !dbg !543
  %cond37 = trunc i64 %ne.i64 to i1, !dbg !543
  br i1 %cond37, label %then38, label %else39, !dbg !543

for.inc:                                          ; preds = %merge40
  %i.cur = load i64, ptr %ei, align 8, !dbg !545
  %i.next = add i64 %i.cur, 1, !dbg !545
  store i64 %i.next, ptr %ei, align 8, !dbg !545
  br label %for.cond, !dbg !545

for.end:                                          ; preds = %for.cond
  ret i64 %call23, !dbg !546

then38:                                           ; preds = %for.body
  %push_args41 = load i64, ptr %push_args, align 8, !dbg !543, !tbaa !23
  %call42 = call i64 @List.push(i64 %push_args41, i64 %call33), !dbg !543
  br label %merge40, !dbg !543

else39:                                           ; preds = %for.body
  %push_args43 = load i64, ptr %push_args, align 8, !dbg !543, !tbaa !23
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !543, !tbaa !23
  %call45 = call i64 @codegen_target_ty_size(i64 %ctx44), !dbg !543
  %call46 = call i64 @LLVMConstInt(i64 %call45, i64 0, i64 0), !dbg !543
  %call47 = call i64 @List.push(i64 %push_args43, i64 %call46), !dbg !543
  br label %merge40, !dbg !543

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %call42, %then38 ], [ %call47, %else39 ], !dbg !543
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !545, !tbaa !23
  %s.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !545
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !545
  %builder51 = load i64, ptr %field50, align 8, !dbg !545
  %push_args52 = load i64, ptr %push_args, align 8, !dbg !545, !tbaa !23
  %call53 = call i64 @vela_build_call(i64 %builder51, i64 %call30, i64 %call25, i64 %push_args52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !545
  %_push = alloca i64, align 8, !dbg !545
  store i64 %call53, ptr %_push, align 8, !dbg !545
    #dbg_declare(ptr %_push, !522, !DIExpression(), !547)
  br label %for.inc, !dbg !545
}

define i64 @codegen_bitslice(i64 %0, i64 %1) !dbg !548 {
entry:
  %ctx = alloca i64, align 8, !dbg !546
  store i64 %0, ptr %ctx, align 8, !dbg !546
  %e = alloca i64, align 8, !dbg !546
  store i64 %1, ptr %e, align 8, !dbg !546
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !563, !tbaa !23
  %e2 = load i64, ptr %e, align 8, !dbg !563, !tbaa !23
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !563
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !563
  %x = load i64, ptr %field, align 8, !dbg !563
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %x), !dbg !563
  %val = alloca i64, align 8, !dbg !563
  store i64 %call, ptr %val, align 8, !dbg !563
    #dbg_declare(ptr %val, !550, !DIExpression(), !564)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !565, !tbaa !23
  %e4 = load i64, ptr %e, align 8, !dbg !565, !tbaa !23
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !565
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !565
  %hi = load i64, ptr %field6, align 8, !dbg !565
  %call7 = call i64 @codegen_expr(i64 %ctx3, i64 %hi), !dbg !565
  %hi_val = alloca i64, align 8, !dbg !565
  store i64 %call7, ptr %hi_val, align 8, !dbg !565
    #dbg_declare(ptr %hi_val, !551, !DIExpression(), !566)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !567, !tbaa !23
  %e9 = load i64, ptr %e, align 8, !dbg !567, !tbaa !23
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !567
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !567
  %lo = load i64, ptr %field11, align 8, !dbg !567
  %call12 = call i64 @codegen_expr(i64 %ctx8, i64 %lo), !dbg !567
  %lo_val = alloca i64, align 8, !dbg !567
  store i64 %call12, ptr %lo_val, align 8, !dbg !567
    #dbg_declare(ptr %lo_val, !552, !DIExpression(), !568)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !569, !tbaa !23
  %call14 = call i64 @codegen_target_ty_size(i64 %ctx13), !dbg !569
  %call15 = call i64 @LLVMConstInt(i64 %call14, i64 1, i64 0), !dbg !569
  %one = alloca i64, align 8, !dbg !569
  store i64 %call15, ptr %one, align 8, !dbg !569
    #dbg_declare(ptr %one, !553, !DIExpression(), !570)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !571, !tbaa !23
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !571
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !571
  %builder = load i64, ptr %field18, align 8, !dbg !571
  %call19 = call i64 @LLVMBuildSub(i64 %builder, i64 %call7, i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !571
  %diff = alloca i64, align 8, !dbg !571
  store i64 %call19, ptr %diff, align 8, !dbg !571
    #dbg_declare(ptr %diff, !554, !DIExpression(), !572)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !573, !tbaa !23
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !573
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !573
  %builder23 = load i64, ptr %field22, align 8, !dbg !573
  %call24 = call i64 @LLVMBuildAdd(i64 %builder23, i64 %call19, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !573
  %width = alloca i64, align 8, !dbg !573
  store i64 %call24, ptr %width, align 8, !dbg !573
    #dbg_declare(ptr %width, !555, !DIExpression(), !574)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !575, !tbaa !23
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !575
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !575, !tbaa !23
  %call28 = call i64 @codegen_target_ptr_bits(i64 %ctx27), !dbg !575
  %call29 = call i64 @LLVMConstInt(i64 %call26, i64 %call28, i64 0), !dbg !575
  %c64 = alloca i64, align 8, !dbg !575
  store i64 %call29, ptr %c64, align 8, !dbg !575
    #dbg_declare(ptr %c64, !556, !DIExpression(), !576)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !577, !tbaa !23
  %call31 = call i64 @codegen_target_ty_size(i64 %ctx30), !dbg !577
  %call32 = call i64 @LLVMConstInt(i64 %call31, i64 -1, i64 0), !dbg !577
  %all_ones = alloca i64, align 8, !dbg !577
  store i64 %call32, ptr %all_ones, align 8, !dbg !577
    #dbg_declare(ptr %all_ones, !557, !DIExpression(), !578)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !579, !tbaa !23
  %s.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !579
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !579
  %builder36 = load i64, ptr %field35, align 8, !dbg !579
  %call37 = call i64 @LLVMBuildICmp(i64 %builder36, i64 35, i64 %call24, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !579
  %is_full = alloca i64, align 8, !dbg !579
  store i64 %call37, ptr %is_full, align 8, !dbg !579
    #dbg_declare(ptr %is_full, !558, !DIExpression(), !580)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !581, !tbaa !23
  %s.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !581
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !581
  %builder41 = load i64, ptr %field40, align 8, !dbg !581
  %call42 = call i64 @LLVMBuildShl(i64 %builder41, i64 %call15, i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !581
  %shl = alloca i64, align 8, !dbg !581
  store i64 %call42, ptr %shl, align 8, !dbg !581
    #dbg_declare(ptr %shl, !559, !DIExpression(), !582)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !583, !tbaa !23
  %s.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !583
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !583
  %builder46 = load i64, ptr %field45, align 8, !dbg !583
  %call47 = call i64 @LLVMBuildSub(i64 %builder46, i64 %call42, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !583
  %narrow_mask = alloca i64, align 8, !dbg !583
  store i64 %call47, ptr %narrow_mask, align 8, !dbg !583
    #dbg_declare(ptr %narrow_mask, !560, !DIExpression(), !584)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !585, !tbaa !23
  %s.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !585
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !585
  %builder51 = load i64, ptr %field50, align 8, !dbg !585
  %call52 = call i64 @LLVMBuildSelect(i64 %builder51, i64 %call37, i64 %call32, i64 %call47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !585
  %mask = alloca i64, align 8, !dbg !585
  store i64 %call52, ptr %mask, align 8, !dbg !585
    #dbg_declare(ptr %mask, !561, !DIExpression(), !586)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !587, !tbaa !23
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !587
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !587
  %builder56 = load i64, ptr %field55, align 8, !dbg !587
  %call57 = call i64 @LLVMBuildLShr(i64 %builder56, i64 %call, i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !587
  %shifted = alloca i64, align 8, !dbg !587
  store i64 %call57, ptr %shifted, align 8, !dbg !587
    #dbg_declare(ptr %shifted, !562, !DIExpression(), !588)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !589, !tbaa !23
  %s.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !589
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !589
  %builder61 = load i64, ptr %field60, align 8, !dbg !589
  %call62 = call i64 @LLVMBuildAnd(i64 %builder61, i64 %call57, i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !589
  ret i64 %call62, !dbg !589
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_compound.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_if", linkageName: "codegen_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21}
!6 = !DILocalVariable(name: "cond_raw", scope: !2, file: !1, line: 132, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "cond_val", scope: !2, file: !1, line: 135, type: !7)
!9 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 136, type: !7)
!10 = !DILocalVariable(name: "then_bb", scope: !2, file: !1, line: 138, type: !7)
!11 = !DILocalVariable(name: "else_bb", scope: !2, file: !1, line: 139, type: !7)
!12 = !DILocalVariable(name: "merge_bb", scope: !2, file: !1, line: 140, type: !7)
!13 = !DILocalVariable(name: "then_val", scope: !2, file: !1, line: 147, type: !7)
!14 = !DILocalVariable(name: "then_exit_bb", scope: !2, file: !1, line: 149, type: !7)
!15 = !DILocalVariable(name: "then_has_term", scope: !2, file: !1, line: 150, type: !7)
!16 = !DILocalVariable(name: "else_val", scope: !2, file: !1, line: 162, type: !7)
!17 = !DILocalVariable(name: "else_exit_bb", scope: !2, file: !1, line: 169, type: !7)
!18 = !DILocalVariable(name: "else_has_term", scope: !2, file: !1, line: 170, type: !7)
!19 = !DILocalVariable(name: "phi_then", scope: !2, file: !1, line: 190, type: !7)
!20 = !DILocalVariable(name: "phi_else", scope: !2, file: !1, line: 192, type: !7)
!21 = !DILocalVariable(name: "phi", scope: !2, file: !1, line: 194, type: !7)
!22 = !DILocation(line: 132, column: 5, scope: !2)
!23 = !{!24, !24, i64 0}
!24 = !{!"vela_i64", !25, i64 0}
!25 = !{!"omnipotent_char", !26, i64 0}
!26 = !{!"Vela TBAA"}
!27 = !DILocation(line: 132, scope: !2)
!28 = !DILocation(line: 133, column: 24, scope: !2)
!29 = !DILocation(line: 135, column: 5, scope: !2)
!30 = !DILocation(line: 135, scope: !2)
!31 = !DILocation(line: 136, column: 5, scope: !2)
!32 = !DILocation(line: 136, scope: !2)
!33 = !DILocation(line: 138, column: 5, scope: !2)
!34 = !DILocation(line: 138, scope: !2)
!35 = !DILocation(line: 139, column: 5, scope: !2)
!36 = !DILocation(line: 139, scope: !2)
!37 = !DILocation(line: 140, column: 5, scope: !2)
!38 = !DILocation(line: 140, scope: !2)
!39 = !DILocation(line: 147, column: 5, scope: !2)
!40 = !DILocation(line: 147, scope: !2)
!41 = !DILocation(line: 149, column: 5, scope: !2)
!42 = !DILocation(line: 149, scope: !2)
!43 = !DILocation(line: 150, column: 5, scope: !2)
!44 = !DILocation(line: 150, scope: !2)
!45 = !DILocation(line: 154, column: 18, scope: !2)
!46 = !DILocation(line: 162, column: 5, scope: !2)
!47 = !DILocation(line: 162, scope: !2)
!48 = !DILocation(line: 165, column: 22, scope: !2)
!49 = !DILocation(line: 169, column: 5, scope: !2)
!50 = !DILocation(line: 169, scope: !2)
!51 = !DILocation(line: 170, column: 5, scope: !2)
!52 = !DILocation(line: 170, scope: !2)
!53 = !DILocation(line: 173, column: 18, scope: !2)
!54 = !DILocation(line: 183, column: 9, scope: !2)
!55 = !DILocation(line: 190, column: 9, scope: !2)
!56 = !DILocation(line: 190, scope: !2)
!57 = !DILocation(line: 196, column: 9, scope: !2)
!58 = !DILocation(line: 191, column: 37, scope: !2)
!59 = !DILocation(line: 192, column: 9, scope: !2)
!60 = !DILocation(line: 192, scope: !2)
!61 = !DILocation(line: 193, column: 37, scope: !2)
!62 = !DILocation(line: 194, column: 9, scope: !2)
!63 = !DILocation(line: 194, scope: !2)
!64 = !DILocation(line: 200, column: 9, scope: !2)
!65 = !DILocation(line: 202, column: 5, scope: !2)
!66 = distinct !DISubprogram(name: "resolve_cross_module_enum", linkageName: "resolve_cross_module_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78}
!68 = !DILocalVariable(name: "ctor_name", scope: !66, file: !1, line: 212, type: !7)
!69 = !DILocalVariable(name: "existing", scope: !66, file: !1, line: 213, type: !7)
!70 = !DILocalVariable(name: "fn_ty", scope: !66, file: !1, line: 216, type: !7)
!71 = !DILocalVariable(name: "no_args", scope: !66, file: !1, line: 218, type: !7)
!72 = !DILocalVariable(name: "ep", scope: !66, file: !1, line: 219, type: !7)
!73 = !DILocalVariable(name: "fn_ref", scope: !66, file: !1, line: 222, type: !7)
!74 = !DILocalVariable(name: "no_args", scope: !66, file: !1, line: 223, type: !7)
!75 = !DILocalVariable(name: "ep", scope: !66, file: !1, line: 224, type: !7)
!76 = !DILocalVariable(name: "fn_ty", scope: !66, file: !1, line: 228, type: !7)
!77 = !DILocalVariable(name: "fn_ty", scope: !66, file: !1, line: 231, type: !7)
!78 = !DILocalVariable(name: "fn_ref", scope: !66, file: !1, line: 232, type: !7)
!79 = !DILocation(line: 212, column: 5, scope: !66)
!80 = !DILocation(line: 212, scope: !66)
!81 = !DILocation(line: 213, column: 5, scope: !66)
!82 = !DILocation(line: 213, scope: !66)
!83 = !DILocation(line: 216, column: 9, scope: !66)
!84 = !DILocation(line: 216, scope: !66)
!85 = !DILocation(line: 225, column: 9, scope: !66)
!86 = !DILocation(line: 218, column: 13, scope: !66)
!87 = !DILocation(line: 218, scope: !66)
!88 = !DILocation(line: 219, column: 13, scope: !66)
!89 = !DILocation(line: 219, scope: !66)
!90 = !DILocation(line: 220, column: 13, scope: !66)
!91 = !DILocation(line: 222, column: 9, scope: !66)
!92 = !DILocation(line: 222, scope: !66)
!93 = !DILocation(line: 223, column: 9, scope: !66)
!94 = !DILocation(line: 223, scope: !66)
!95 = !DILocation(line: 224, column: 9, scope: !66)
!96 = !DILocation(line: 224, scope: !66)
!97 = !DILocation(line: 228, column: 9, scope: !66)
!98 = !DILocation(line: 228, scope: !66)
!99 = !DILocation(line: 229, column: 9, scope: !66)
!100 = !DILocation(line: 231, column: 5, scope: !66)
!101 = !DILocation(line: 231, scope: !66)
!102 = !DILocation(line: 232, column: 5, scope: !66)
!103 = !DILocation(line: 232, scope: !66)
!104 = !DILocation(line: 233, column: 5, scope: !66)
!105 = distinct !DISubprogram(name: "resolve_cross_module_getter", linkageName: "resolve_cross_module_getter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110, !111, !112}
!107 = !DILocalVariable(name: "getter", scope: !105, file: !1, line: 238, type: !7)
!108 = !DILocalVariable(name: "getter_args", scope: !105, file: !1, line: 239, type: !7)
!109 = !DILocalVariable(name: "fn_ref", scope: !105, file: !1, line: 240, type: !7)
!110 = !DILocalVariable(name: "obj_ptr", scope: !105, file: !1, line: 243, type: !7)
!111 = !DILocalVariable(name: "fn_ty", scope: !105, file: !1, line: 245, type: !7)
!112 = !DILocalVariable(name: "fn_ty", scope: !105, file: !1, line: 249, type: !7)
!113 = !DILocation(line: 238, column: 5, scope: !105)
!114 = !DILocation(line: 238, scope: !105)
!115 = !DILocation(line: 239, column: 5, scope: !105)
!116 = !DILocation(line: 239, scope: !105)
!117 = !DILocation(line: 240, column: 5, scope: !105)
!118 = !DILocation(line: 240, scope: !105)
!119 = !DILocation(line: 243, column: 9, scope: !105)
!120 = !DILocation(line: 243, scope: !105)
!121 = !DILocation(line: 245, column: 9, scope: !105)
!122 = !DILocation(line: 245, scope: !105)
!123 = !DILocation(line: 246, column: 9, scope: !105)
!124 = !DILocation(line: 249, column: 5, scope: !105)
!125 = !DILocation(line: 249, scope: !105)
!126 = !DILocation(line: 250, column: 5, scope: !105)
!127 = distinct !DISubprogram(name: "codegen_field", linkageName: "codegen_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176}
!129 = !DILocalVariable(name: "id_name", scope: !127, file: !1, line: 257, type: !7)
!130 = !DILocalVariable(name: "reg_idx", scope: !127, file: !1, line: 260, type: !7)
!131 = !DILocalVariable(name: "periph_idx", scope: !127, file: !1, line: 266, type: !7)
!132 = !DILocalVariable(name: "tag", scope: !127, file: !1, line: 272, type: !7)
!133 = !DILocalVariable(name: "ctor_name", scope: !127, file: !1, line: 276, type: !7)
!134 = !DILocalVariable(name: "ctor_fn", scope: !127, file: !1, line: 277, type: !7)
!135 = !DILocalVariable(name: "ctor_ty", scope: !127, file: !1, line: 278, type: !7)
!136 = !DILocalVariable(name: "no_args", scope: !127, file: !1, line: 279, type: !7)
!137 = !DILocalVariable(name: "ep", scope: !127, file: !1, line: 280, type: !7)
!138 = !DILocalVariable(name: "first_byte", scope: !127, file: !1, line: 287, type: !7)
!139 = !DILocalVariable(name: "xr", scope: !127, file: !1, line: 290, type: !7)
!140 = !DILocalVariable(name: "sym_type", scope: !127, file: !1, line: 296, type: !7)
!141 = !DILocalVariable(name: "fcount", scope: !127, file: !1, line: 297, type: !7)
!142 = !DILocalVariable(name: "fidx", scope: !127, file: !1, line: 299, type: !7)
!143 = !DILocalVariable(name: "obj_val", scope: !127, file: !1, line: 301, type: !7)
!144 = !DILocalVariable(name: "sty", scope: !127, file: !1, line: 304, type: !7)
!145 = !DILocalVariable(name: "obj_ptr", scope: !127, file: !1, line: 308, type: !7)
!146 = !DILocalVariable(name: "gep", scope: !127, file: !1, line: 309, type: !7)
!147 = !DILocalVariable(name: "raw", scope: !127, file: !1, line: 310, type: !7)
!148 = !DILocalVariable(name: "struct_ty", scope: !127, file: !1, line: 313, type: !7)
!149 = !DILocalVariable(name: "ptr_val", scope: !127, file: !1, line: 314, type: !7)
!150 = !DILocalVariable(name: "gep", scope: !127, file: !1, line: 315, type: !7)
!151 = !DILocalVariable(name: "raw", scope: !127, file: !1, line: 316, type: !7)
!152 = !DILocalVariable(name: "obj_val", scope: !127, file: !1, line: 323, type: !7)
!153 = !DILocalVariable(name: "entry_name", scope: !127, file: !1, line: 334, type: !7)
!154 = !DILocalVariable(name: "pname", scope: !127, file: !1, line: 337, type: !7)
!155 = !DILocalVariable(name: "pidx", scope: !127, file: !1, line: 338, type: !7)
!156 = !DILocalVariable(name: "inner_type", scope: !127, file: !1, line: 357, type: !7)
!157 = !DILocalVariable(name: "field_name", scope: !127, file: !1, line: 358, type: !7)
!158 = !DILocalVariable(name: "obj", scope: !127, file: !1, line: 359, type: !7)
!159 = !DILocalVariable(name: "fcount", scope: !127, file: !1, line: 361, type: !7)
!160 = !DILocalVariable(name: "fidx", scope: !127, file: !1, line: 363, type: !7)
!161 = !DILocalVariable(name: "sty", scope: !127, file: !1, line: 366, type: !7)
!162 = !DILocalVariable(name: "obj_ptr", scope: !127, file: !1, line: 370, type: !7)
!163 = !DILocalVariable(name: "gep", scope: !127, file: !1, line: 371, type: !7)
!164 = !DILocalVariable(name: "raw", scope: !127, file: !1, line: 372, type: !7)
!165 = !DILocalVariable(name: "struct_ty", scope: !127, file: !1, line: 375, type: !7)
!166 = !DILocalVariable(name: "ptr_val", scope: !127, file: !1, line: 376, type: !7)
!167 = !DILocalVariable(name: "gep", scope: !127, file: !1, line: 377, type: !7)
!168 = !DILocalVariable(name: "raw", scope: !127, file: !1, line: 378, type: !7)
!169 = !DILocalVariable(name: "si", scope: !127, file: !1, line: 388, type: !7)
!170 = !DILocalVariable(name: "st", scope: !127, file: !1, line: 392, type: !7)
!171 = !DILocalVariable(name: "getter", scope: !127, file: !1, line: 393, type: !7)
!172 = !DILocalVariable(name: "gfn", scope: !127, file: !1, line: 394, type: !7)
!173 = !DILocalVariable(name: "gargs", scope: !127, file: !1, line: 396, type: !7)
!174 = !DILocalVariable(name: "obj_ptr", scope: !127, file: !1, line: 398, type: !7)
!175 = !DILocalVariable(name: "gfn_ty", scope: !127, file: !1, line: 400, type: !7)
!176 = !DILocalVariable(name: "gfn_ty", scope: !127, file: !1, line: 404, type: !7)
!177 = !DILocation(line: 324, column: 17, scope: !127)
!178 = !DILocation(line: 257, column: 13, scope: !127)
!179 = !DILocation(line: 257, scope: !127)
!180 = !DILocation(line: 260, column: 13, scope: !127)
!181 = !DILocation(line: 260, scope: !127)
!182 = !DILocation(line: 262, column: 17, scope: !127)
!183 = !DILocation(line: 266, column: 13, scope: !127)
!184 = !DILocation(line: 266, scope: !127)
!185 = !DILocation(line: 268, column: 17, scope: !127)
!186 = !DILocation(line: 272, column: 13, scope: !127)
!187 = !DILocation(line: 272, scope: !127)
!188 = !DILocation(line: 283, column: 17, scope: !127)
!189 = !DILocation(line: 287, column: 13, scope: !127)
!190 = !DILocation(line: 287, scope: !127)
!191 = !DILocation(line: 276, column: 21, scope: !127)
!192 = !DILocation(line: 276, scope: !127)
!193 = !DILocation(line: 277, column: 21, scope: !127)
!194 = !DILocation(line: 277, scope: !127)
!195 = !DILocation(line: 278, column: 21, scope: !127)
!196 = !DILocation(line: 278, scope: !127)
!197 = !DILocation(line: 279, column: 21, scope: !127)
!198 = !DILocation(line: 279, scope: !127)
!199 = !DILocation(line: 280, column: 21, scope: !127)
!200 = !DILocation(line: 280, scope: !127)
!201 = !DILocation(line: 281, column: 21, scope: !127)
!202 = !DILocation(line: 291, column: 21, scope: !127)
!203 = !DILocation(line: 296, column: 13, scope: !127)
!204 = !DILocation(line: 296, scope: !127)
!205 = !DILocation(line: 297, column: 13, scope: !127)
!206 = !DILocation(line: 297, scope: !127)
!207 = !DILocation(line: 290, column: 21, scope: !127)
!208 = !DILocation(line: 290, scope: !127)
!209 = !DILocation(line: 299, column: 17, scope: !127)
!210 = !DILocation(line: 299, scope: !127)
!211 = !DILocation(line: 317, column: 21, scope: !127)
!212 = !DILocation(line: 301, column: 21, scope: !127)
!213 = !DILocation(line: 301, scope: !127)
!214 = !DILocation(line: 304, column: 25, scope: !127)
!215 = !DILocation(line: 304, scope: !127)
!216 = !DILocation(line: 311, column: 25, scope: !127)
!217 = !DILocation(line: 313, column: 21, scope: !127)
!218 = !DILocation(line: 313, scope: !127)
!219 = !DILocation(line: 314, column: 21, scope: !127)
!220 = !DILocation(line: 314, scope: !127)
!221 = !DILocation(line: 315, column: 21, scope: !127)
!222 = !DILocation(line: 315, scope: !127)
!223 = !DILocation(line: 316, column: 21, scope: !127)
!224 = !DILocation(line: 316, scope: !127)
!225 = !DILocation(line: 306, column: 33, scope: !127)
!226 = !DILocation(line: 308, column: 25, scope: !127)
!227 = !DILocation(line: 308, scope: !127)
!228 = !DILocation(line: 309, column: 25, scope: !127)
!229 = !DILocation(line: 309, scope: !127)
!230 = !DILocation(line: 310, column: 25, scope: !127)
!231 = !DILocation(line: 310, scope: !127)
!232 = !DILocation(line: 323, column: 17, scope: !127)
!233 = !DILocation(line: 323, scope: !127)
!234 = !DILocation(line: 340, column: 25, scope: !127)
!235 = !DILocation(line: 357, column: 5, scope: !127)
!236 = !DILocation(line: 357, scope: !127)
!237 = !DILocation(line: 358, column: 5, scope: !127)
!238 = !DILocation(line: 358, scope: !127)
!239 = !DILocation(line: 359, column: 5, scope: !127)
!240 = !DILocation(line: 359, scope: !127)
!241 = !DILocation(line: 334, column: 13, scope: !127)
!242 = !DILocation(line: 334, scope: !127)
!243 = !DILocation(line: 337, column: 21, scope: !127)
!244 = !DILocation(line: 337, scope: !127)
!245 = !DILocation(line: 338, column: 21, scope: !127)
!246 = !DILocation(line: 338, scope: !127)
!247 = !DILocation(line: 361, column: 9, scope: !127)
!248 = !DILocation(line: 361, scope: !127)
!249 = !DILocation(line: 383, column: 9, scope: !127)
!250 = !DILocation(line: 388, column: 5, scope: !127)
!251 = !DILocation(line: 388, scope: !127)
!252 = !DILocation(line: 389, column: 5, scope: !127)
!253 = !DILocation(line: 363, column: 13, scope: !127)
!254 = !DILocation(line: 363, scope: !127)
!255 = !DILocation(line: 379, column: 17, scope: !127)
!256 = !DILocation(line: 366, column: 21, scope: !127)
!257 = !DILocation(line: 366, scope: !127)
!258 = !DILocation(line: 373, column: 21, scope: !127)
!259 = !DILocation(line: 375, column: 17, scope: !127)
!260 = !DILocation(line: 375, scope: !127)
!261 = !DILocation(line: 376, column: 17, scope: !127)
!262 = !DILocation(line: 376, scope: !127)
!263 = !DILocation(line: 377, column: 17, scope: !127)
!264 = !DILocation(line: 377, scope: !127)
!265 = !DILocation(line: 378, column: 17, scope: !127)
!266 = !DILocation(line: 378, scope: !127)
!267 = !DILocation(line: 368, column: 29, scope: !127)
!268 = !DILocation(line: 370, column: 21, scope: !127)
!269 = !DILocation(line: 370, scope: !127)
!270 = !DILocation(line: 371, column: 21, scope: !127)
!271 = !DILocation(line: 371, scope: !127)
!272 = !DILocation(line: 372, column: 21, scope: !127)
!273 = !DILocation(line: 372, scope: !127)
!274 = !DILocation(line: 390, column: 12, scope: !127)
!275 = !DILocation(line: 405, column: 17, scope: !127)
!276 = !DILocation(line: 420, column: 5, scope: !127)
!277 = !DILocation(line: 392, column: 13, scope: !127)
!278 = !DILocation(line: 392, scope: !127)
!279 = !DILocation(line: 393, column: 13, scope: !127)
!280 = !DILocation(line: 393, scope: !127)
!281 = !DILocation(line: 394, column: 13, scope: !127)
!282 = !DILocation(line: 394, scope: !127)
!283 = !DILocation(line: 396, column: 17, scope: !127)
!284 = !DILocation(line: 396, scope: !127)
!285 = !DILocation(line: 398, column: 21, scope: !127)
!286 = !DILocation(line: 398, scope: !127)
!287 = !DILocation(line: 400, column: 21, scope: !127)
!288 = !DILocation(line: 400, scope: !127)
!289 = !DILocation(line: 401, column: 21, scope: !127)
!290 = !DILocation(line: 404, column: 17, scope: !127)
!291 = !DILocation(line: 404, scope: !127)
!292 = distinct !DISubprogram(name: "codegen_index", linkageName: "codegen_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !293)
!293 = !{!294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318}
!294 = !DILocalVariable(name: "subject", scope: !292, file: !1, line: 428, type: !7)
!295 = !DILocalVariable(name: "start_val", scope: !292, file: !1, line: 429, type: !7)
!296 = !DILocalVariable(name: "end_val", scope: !292, file: !1, line: 430, type: !7)
!297 = !DILocalVariable(name: "one", scope: !292, file: !1, line: 432, type: !7)
!298 = !DILocalVariable(name: "sl_args", scope: !292, file: !1, line: 435, type: !7)
!299 = !DILocalVariable(name: "sl_fn", scope: !292, file: !1, line: 439, type: !7)
!300 = !DILocalVariable(name: "sl_ptypes", scope: !292, file: !1, line: 441, type: !7)
!301 = !DILocalVariable(name: "sl_ty", scope: !292, file: !1, line: 445, type: !7)
!302 = !DILocalVariable(name: "sl_raw", scope: !292, file: !1, line: 446, type: !7)
!303 = !DILocalVariable(name: "sl_ty", scope: !292, file: !1, line: 449, type: !7)
!304 = !DILocalVariable(name: "arr", scope: !292, file: !1, line: 454, type: !7)
!305 = !DILocalVariable(name: "idx", scope: !292, file: !1, line: 455, type: !7)
!306 = !DILocalVariable(name: "ba_args", scope: !292, file: !1, line: 458, type: !7)
!307 = !DILocalVariable(name: "ba_fn", scope: !292, file: !1, line: 461, type: !7)
!308 = !DILocalVariable(name: "ba_ptypes", scope: !292, file: !1, line: 463, type: !7)
!309 = !DILocalVariable(name: "ba_ty", scope: !292, file: !1, line: 466, type: !7)
!310 = !DILocalVariable(name: "ba_ty", scope: !292, file: !1, line: 469, type: !7)
!311 = !DILocalVariable(name: "index_args", scope: !292, file: !1, line: 472, type: !7)
!312 = !DILocalVariable(name: "idx_elem_t", scope: !292, file: !1, line: 478, type: !7)
!313 = !DILocalVariable(name: "fe_field", scope: !292, file: !1, line: 484, type: !7)
!314 = !DILocalVariable(name: "recv_name", scope: !292, file: !1, line: 487, type: !7)
!315 = !DILocalVariable(name: "recv_type", scope: !292, file: !1, line: 488, type: !7)
!316 = !DILocalVariable(name: "fld_elem_t", scope: !292, file: !1, line: 490, type: !7)
!317 = !DILocalVariable(name: "fn_ref", scope: !292, file: !1, line: 501, type: !7)
!318 = !DILocalVariable(name: "fn_ty", scope: !292, file: !1, line: 502, type: !7)
!319 = !DILocation(line: 450, column: 13, scope: !292)
!320 = !DILocation(line: 454, column: 5, scope: !292)
!321 = !DILocation(line: 454, scope: !292)
!322 = !DILocation(line: 455, column: 5, scope: !292)
!323 = !DILocation(line: 455, scope: !292)
!324 = !DILocation(line: 428, column: 13, scope: !292)
!325 = !DILocation(line: 428, scope: !292)
!326 = !DILocation(line: 429, column: 13, scope: !292)
!327 = !DILocation(line: 429, scope: !292)
!328 = !DILocation(line: 430, column: 13, scope: !292)
!329 = !DILocation(line: 430, scope: !292)
!330 = !DILocation(line: 432, column: 17, scope: !292)
!331 = !DILocation(line: 432, scope: !292)
!332 = !DILocation(line: 433, column: 25, scope: !292)
!333 = !DILocation(line: 435, column: 13, scope: !292)
!334 = !DILocation(line: 435, scope: !292)
!335 = !DILocation(line: 439, column: 13, scope: !292)
!336 = !DILocation(line: 439, scope: !292)
!337 = !DILocation(line: 441, column: 17, scope: !292)
!338 = !DILocation(line: 441, scope: !292)
!339 = !DILocation(line: 445, column: 17, scope: !292)
!340 = !DILocation(line: 445, scope: !292)
!341 = !DILocation(line: 446, column: 17, scope: !292)
!342 = !DILocation(line: 446, scope: !292)
!343 = !DILocation(line: 447, column: 17, scope: !292)
!344 = !DILocation(line: 449, column: 13, scope: !292)
!345 = !DILocation(line: 449, scope: !292)
!346 = !DILocation(line: 458, column: 9, scope: !292)
!347 = !DILocation(line: 458, scope: !292)
!348 = !DILocation(line: 461, column: 9, scope: !292)
!349 = !DILocation(line: 461, scope: !292)
!350 = !DILocation(line: 470, column: 9, scope: !292)
!351 = !DILocation(line: 472, column: 5, scope: !292)
!352 = !DILocation(line: 472, scope: !292)
!353 = !DILocation(line: 463, column: 13, scope: !292)
!354 = !DILocation(line: 463, scope: !292)
!355 = !DILocation(line: 466, column: 13, scope: !292)
!356 = !DILocation(line: 466, scope: !292)
!357 = !DILocation(line: 467, column: 13, scope: !292)
!358 = !DILocation(line: 469, column: 9, scope: !292)
!359 = !DILocation(line: 469, scope: !292)
!360 = !DILocation(line: 492, column: 29, scope: !292)
!361 = !DILocation(line: 501, column: 5, scope: !292)
!362 = !DILocation(line: 501, scope: !292)
!363 = !DILocation(line: 502, column: 5, scope: !292)
!364 = !DILocation(line: 502, scope: !292)
!365 = !DILocation(line: 503, column: 5, scope: !292)
!366 = !DILocation(line: 478, column: 13, scope: !292)
!367 = !DILocation(line: 478, scope: !292)
!368 = !DILocation(line: 480, column: 17, scope: !292)
!369 = !DILocation(line: 484, column: 13, scope: !292)
!370 = !DILocation(line: 484, scope: !292)
!371 = !DILocation(line: 487, column: 21, scope: !292)
!372 = !DILocation(line: 487, scope: !292)
!373 = !DILocation(line: 488, column: 21, scope: !292)
!374 = !DILocation(line: 488, scope: !292)
!375 = !DILocation(line: 490, column: 25, scope: !292)
!376 = !DILocation(line: 490, scope: !292)
!377 = distinct !DISubprogram(name: "codegen_slice", linkageName: "codegen_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !378)
!378 = !{!379, !380, !381, !382, !383, !384, !385, !386, !387}
!379 = !DILocalVariable(name: "subject", scope: !377, file: !1, line: 510, type: !7)
!380 = !DILocalVariable(name: "low", scope: !377, file: !1, line: 513, type: !7)
!381 = !DILocalVariable(name: "high", scope: !377, file: !1, line: 521, type: !7)
!382 = !DILocalVariable(name: "sl_args", scope: !377, file: !1, line: 527, type: !7)
!383 = !DILocalVariable(name: "sl_fn", scope: !377, file: !1, line: 531, type: !7)
!384 = !DILocalVariable(name: "sl_ptypes", scope: !377, file: !1, line: 533, type: !7)
!385 = !DILocalVariable(name: "sl_ty", scope: !377, file: !1, line: 537, type: !7)
!386 = !DILocalVariable(name: "sl_raw", scope: !377, file: !1, line: 538, type: !7)
!387 = !DILocalVariable(name: "sl_ty", scope: !377, file: !1, line: 541, type: !7)
!388 = !DILocation(line: 510, column: 5, scope: !377)
!389 = !DILocation(line: 510, scope: !377)
!390 = !DILocation(line: 513, column: 5, scope: !377)
!391 = !DILocation(line: 513, scope: !377)
!392 = !DILocation(line: 515, column: 34, scope: !377)
!393 = !DILocation(line: 521, column: 5, scope: !377)
!394 = !DILocation(line: 521, scope: !377)
!395 = !DILocation(line: 523, column: 35, scope: !377)
!396 = !DILocation(line: 527, column: 5, scope: !377)
!397 = !DILocation(line: 527, scope: !377)
!398 = !DILocation(line: 531, column: 5, scope: !377)
!399 = !DILocation(line: 531, scope: !377)
!400 = !DILocation(line: 533, column: 9, scope: !377)
!401 = !DILocation(line: 533, scope: !377)
!402 = !DILocation(line: 537, column: 9, scope: !377)
!403 = !DILocation(line: 537, scope: !377)
!404 = !DILocation(line: 538, column: 9, scope: !377)
!405 = !DILocation(line: 538, scope: !377)
!406 = !DILocation(line: 539, column: 9, scope: !377)
!407 = !DILocation(line: 541, column: 5, scope: !377)
!408 = !DILocation(line: 541, scope: !377)
!409 = !DILocation(line: 542, column: 5, scope: !377)
!410 = distinct !DISubprogram(name: "codegen_struct_lit", linkageName: "codegen_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !411)
!411 = !{!412, !413, !414, !415, !416, !417, !418, !419, !420, !421, !422, !423, !424, !425, !426, !427, !428, !429, !430, !431, !432, !433, !434, !435, !436, !437, !438, !439, !440}
!412 = !DILocalVariable(name: "sname", scope: !410, file: !1, line: 548, type: !7)
!413 = !DILocalVariable(name: "inits", scope: !410, file: !1, line: 550, type: !7)
!414 = !DILocalVariable(name: "init_count", scope: !410, file: !1, line: 551, type: !7)
!415 = !DILocalVariable(name: "ptr_val", scope: !410, file: !1, line: 552, type: !7)
!416 = !DILocalVariable(name: "len_val", scope: !410, file: !1, line: 553, type: !7)
!417 = !DILocalVariable(name: "init_s", scope: !410, file: !1, line: 555, type: !7)
!418 = !DILocalVariable(name: "fname", scope: !410, file: !1, line: 556, type: !7)
!419 = !DILocalVariable(name: "fval_expr", scope: !410, file: !1, line: 557, type: !7)
!420 = !DILocalVariable(name: "fval", scope: !410, file: !1, line: 558, type: !7)
!421 = !DILocalVariable(name: "sfn", scope: !410, file: !1, line: 566, type: !7)
!422 = !DILocalVariable(name: "sft", scope: !410, file: !1, line: 567, type: !7)
!423 = !DILocalVariable(name: "sargs", scope: !410, file: !1, line: 568, type: !7)
!424 = !DILocalVariable(name: "sname", scope: !410, file: !1, line: 575, type: !7)
!425 = !DILocalVariable(name: "field_count", scope: !410, file: !1, line: 576, type: !7)
!426 = !DILocalVariable(name: "inits", scope: !410, file: !1, line: 579, type: !7)
!427 = !DILocalVariable(name: "init_count", scope: !410, file: !1, line: 580, type: !7)
!428 = !DILocalVariable(name: "init_r", scope: !410, file: !1, line: 587, type: !7)
!429 = !DILocalVariable(name: "rname", scope: !410, file: !1, line: 588, type: !7)
!430 = !DILocalVariable(name: "struct_ty", scope: !410, file: !1, line: 597, type: !7)
!431 = !DILocalVariable(name: "alloca", scope: !410, file: !1, line: 607, type: !7)
!432 = !DILocalVariable(name: "inits", scope: !410, file: !1, line: 610, type: !7)
!433 = !DILocalVariable(name: "init_count", scope: !410, file: !1, line: 611, type: !7)
!434 = !DILocalVariable(name: "init_i", scope: !410, file: !1, line: 613, type: !7)
!435 = !DILocalVariable(name: "fname", scope: !410, file: !1, line: 614, type: !7)
!436 = !DILocalVariable(name: "fval_expr", scope: !410, file: !1, line: 615, type: !7)
!437 = !DILocalVariable(name: "fval", scope: !410, file: !1, line: 616, type: !7)
!438 = !DILocalVariable(name: "idx", scope: !410, file: !1, line: 619, type: !7)
!439 = !DILocalVariable(name: "gep", scope: !410, file: !1, line: 621, type: !7)
!440 = !DILocalVariable(name: "swapped", scope: !410, file: !1, line: 623, type: !7)
!441 = !DILocation(line: 548, column: 5, scope: !410)
!442 = !DILocation(line: 548, scope: !410)
!443 = !DILocation(line: 550, column: 9, scope: !410)
!444 = !DILocation(line: 550, scope: !410)
!445 = !DILocation(line: 551, column: 9, scope: !410)
!446 = !DILocation(line: 551, scope: !410)
!447 = !DILocation(line: 552, column: 9, scope: !410)
!448 = !DILocation(line: 552, scope: !410)
!449 = !DILocation(line: 553, column: 9, scope: !410)
!450 = !DILocation(line: 553, scope: !410)
!451 = !DILocation(line: 554, column: 9, scope: !410)
!452 = !DILocation(line: 571, column: 9, scope: !410)
!453 = !DILocation(line: 575, column: 5, scope: !410)
!454 = !DILocation(line: 575, scope: !410)
!455 = !DILocation(line: 576, column: 5, scope: !410)
!456 = !DILocation(line: 576, scope: !410)
!457 = !DILocation(line: 555, column: 13, scope: !410)
!458 = !DILocation(line: 555, scope: !410)
!459 = !DILocation(line: 556, column: 13, scope: !410)
!460 = !DILocation(line: 556, scope: !410)
!461 = !DILocation(line: 557, column: 13, scope: !410)
!462 = !DILocation(line: 557, scope: !410)
!463 = !DILocation(line: 558, column: 13, scope: !410)
!464 = !DILocation(line: 558, scope: !410)
!465 = !DILocation(line: 563, column: 25, scope: !410)
!466 = !DILocation(line: 566, column: 9, scope: !410)
!467 = !DILocation(line: 566, scope: !410)
!468 = !DILocation(line: 567, column: 9, scope: !410)
!469 = !DILocation(line: 567, scope: !410)
!470 = !DILocation(line: 568, column: 9, scope: !410)
!471 = !DILocation(line: 568, scope: !410)
!472 = !DILocation(line: 560, column: 25, scope: !410)
!473 = !DILocation(line: 579, column: 9, scope: !410)
!474 = !DILocation(line: 579, scope: !410)
!475 = !DILocation(line: 580, column: 9, scope: !410)
!476 = !DILocation(line: 580, scope: !410)
!477 = !DILocation(line: 592, column: 21, scope: !410)
!478 = !DILocation(line: 597, column: 5, scope: !410)
!479 = !DILocation(line: 597, scope: !410)
!480 = !DILocation(line: 583, column: 13, scope: !410)
!481 = !DILocation(line: 586, column: 9, scope: !410)
!482 = !DILocation(line: 587, column: 13, scope: !410)
!483 = !DILocation(line: 587, scope: !410)
!484 = !DILocation(line: 588, column: 13, scope: !410)
!485 = !DILocation(line: 588, scope: !410)
!486 = !DILocation(line: 599, column: 19, scope: !410)
!487 = !DILocation(line: 602, column: 19, scope: !410)
!488 = !DILocation(line: 607, column: 5, scope: !410)
!489 = !DILocation(line: 607, scope: !410)
!490 = !DILocation(line: 610, column: 5, scope: !410)
!491 = !DILocation(line: 610, scope: !410)
!492 = !DILocation(line: 611, column: 5, scope: !410)
!493 = !DILocation(line: 611, scope: !410)
!494 = !DILocation(line: 612, column: 5, scope: !410)
!495 = !DILocation(line: 613, column: 9, scope: !410)
!496 = !DILocation(line: 613, scope: !410)
!497 = !DILocation(line: 614, column: 9, scope: !410)
!498 = !DILocation(line: 614, scope: !410)
!499 = !DILocation(line: 615, column: 9, scope: !410)
!500 = !DILocation(line: 615, scope: !410)
!501 = !DILocation(line: 616, column: 9, scope: !410)
!502 = !DILocation(line: 616, scope: !410)
!503 = !DILocation(line: 619, column: 9, scope: !410)
!504 = !DILocation(line: 619, scope: !410)
!505 = !DILocation(line: 623, column: 17, scope: !410)
!506 = !DILocation(line: 633, column: 5, scope: !410)
!507 = !DILocation(line: 621, column: 13, scope: !410)
!508 = !DILocation(line: 621, scope: !410)
!509 = !DILocation(line: 623, scope: !410)
!510 = distinct !DISubprogram(name: "codegen_array_lit", linkageName: "codegen_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !511)
!511 = !{!512, !513, !514, !515, !516, !517, !518, !519, !520, !521, !522}
!512 = !DILocalVariable(name: "elems", scope: !510, file: !1, line: 637, type: !7)
!513 = !DILocalVariable(name: "count", scope: !510, file: !1, line: 638, type: !7)
!514 = !DILocalVariable(name: "cap_args", scope: !510, file: !1, line: 643, type: !7)
!515 = !DILocalVariable(name: "cap_fn", scope: !510, file: !1, line: 645, type: !7)
!516 = !DILocalVariable(name: "cap_ty", scope: !510, file: !1, line: 646, type: !7)
!517 = !DILocalVariable(name: "list_val", scope: !510, file: !1, line: 647, type: !7)
!518 = !DILocalVariable(name: "push_fn", scope: !510, file: !1, line: 649, type: !7)
!519 = !DILocalVariable(name: "push_ty", scope: !510, file: !1, line: 650, type: !7)
!520 = !DILocalVariable(name: "elem_val", scope: !510, file: !1, line: 652, type: !7)
!521 = !DILocalVariable(name: "push_args", scope: !510, file: !1, line: 653, type: !7)
!522 = !DILocalVariable(name: "_push", scope: !510, file: !1, line: 662, type: !7)
!523 = !DILocation(line: 637, column: 5, scope: !510)
!524 = !DILocation(line: 637, scope: !510)
!525 = !DILocation(line: 638, column: 5, scope: !510)
!526 = !DILocation(line: 638, scope: !510)
!527 = !DILocation(line: 640, column: 9, scope: !510)
!528 = !DILocation(line: 643, column: 5, scope: !510)
!529 = !DILocation(line: 643, scope: !510)
!530 = !DILocation(line: 645, column: 5, scope: !510)
!531 = !DILocation(line: 645, scope: !510)
!532 = !DILocation(line: 646, column: 5, scope: !510)
!533 = !DILocation(line: 646, scope: !510)
!534 = !DILocation(line: 647, column: 5, scope: !510)
!535 = !DILocation(line: 647, scope: !510)
!536 = !DILocation(line: 649, column: 5, scope: !510)
!537 = !DILocation(line: 649, scope: !510)
!538 = !DILocation(line: 650, column: 5, scope: !510)
!539 = !DILocation(line: 650, scope: !510)
!540 = !DILocation(line: 651, column: 5, scope: !510)
!541 = !DILocation(line: 652, column: 9, scope: !510)
!542 = !DILocation(line: 652, scope: !510)
!543 = !DILocation(line: 653, column: 9, scope: !510)
!544 = !DILocation(line: 653, scope: !510)
!545 = !DILocation(line: 662, column: 9, scope: !510)
!546 = !DILocation(line: 664, column: 5, scope: !510)
!547 = !DILocation(line: 662, scope: !510)
!548 = distinct !DISubprogram(name: "codegen_bitslice", linkageName: "codegen_bitslice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !549)
!549 = !{!550, !551, !552, !553, !554, !555, !556, !557, !558, !559, !560, !561, !562}
!550 = !DILocalVariable(name: "val", scope: !548, file: !1, line: 672, type: !7)
!551 = !DILocalVariable(name: "hi_val", scope: !548, file: !1, line: 673, type: !7)
!552 = !DILocalVariable(name: "lo_val", scope: !548, file: !1, line: 674, type: !7)
!553 = !DILocalVariable(name: "one", scope: !548, file: !1, line: 675, type: !7)
!554 = !DILocalVariable(name: "diff", scope: !548, file: !1, line: 676, type: !7)
!555 = !DILocalVariable(name: "width", scope: !548, file: !1, line: 677, type: !7)
!556 = !DILocalVariable(name: "c64", scope: !548, file: !1, line: 679, type: !7)
!557 = !DILocalVariable(name: "all_ones", scope: !548, file: !1, line: 680, type: !7)
!558 = !DILocalVariable(name: "is_full", scope: !548, file: !1, line: 681, type: !7)
!559 = !DILocalVariable(name: "shl", scope: !548, file: !1, line: 682, type: !7)
!560 = !DILocalVariable(name: "narrow_mask", scope: !548, file: !1, line: 683, type: !7)
!561 = !DILocalVariable(name: "mask", scope: !548, file: !1, line: 684, type: !7)
!562 = !DILocalVariable(name: "shifted", scope: !548, file: !1, line: 685, type: !7)
!563 = !DILocation(line: 672, column: 5, scope: !548)
!564 = !DILocation(line: 672, scope: !548)
!565 = !DILocation(line: 673, column: 5, scope: !548)
!566 = !DILocation(line: 673, scope: !548)
!567 = !DILocation(line: 674, column: 5, scope: !548)
!568 = !DILocation(line: 674, scope: !548)
!569 = !DILocation(line: 675, column: 5, scope: !548)
!570 = !DILocation(line: 675, scope: !548)
!571 = !DILocation(line: 676, column: 5, scope: !548)
!572 = !DILocation(line: 676, scope: !548)
!573 = !DILocation(line: 677, column: 5, scope: !548)
!574 = !DILocation(line: 677, scope: !548)
!575 = !DILocation(line: 679, column: 5, scope: !548)
!576 = !DILocation(line: 679, scope: !548)
!577 = !DILocation(line: 680, column: 5, scope: !548)
!578 = !DILocation(line: 680, scope: !548)
!579 = !DILocation(line: 681, column: 5, scope: !548)
!580 = !DILocation(line: 681, scope: !548)
!581 = !DILocation(line: 682, column: 5, scope: !548)
!582 = !DILocation(line: 682, scope: !548)
!583 = !DILocation(line: 683, column: 5, scope: !548)
!584 = !DILocation(line: 683, scope: !548)
!585 = !DILocation(line: 684, column: 5, scope: !548)
!586 = !DILocation(line: 684, scope: !548)
!587 = !DILocation(line: 685, column: 5, scope: !548)
!588 = !DILocation(line: 685, scope: !548)
!589 = !DILocation(line: 686, column: 5, scope: !548)
