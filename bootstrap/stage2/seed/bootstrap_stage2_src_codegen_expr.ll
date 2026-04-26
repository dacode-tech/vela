; ModuleID = 'bootstrap/stage2/src/codegen/expr.vl'
source_filename = "bootstrap/stage2/src/codegen/expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.i64\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"v.i64\00" }>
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
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fr\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fadd\00" }>
@.vstr.39 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fsub\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fmul\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fdiv\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.i64\00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fr\00" }>
@.vstr.45 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fcmp\00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fcmp.i64\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"and.l\00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"and.rhs\00" }>
@.vstr.49 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"and.merge\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"and.r\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.52 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"or.l\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"or.rhs\00" }>
@.vstr.54 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"or.merge\00" }>
@.vstr.55 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"add\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"sub\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mul\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"div\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"rem\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"xor\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shr\00" }>
@.vstr.66 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.67 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.68 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.69 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.70 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.71 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"eq\00" }>
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"eq.i64\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.75 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.76 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.77 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.79 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.80 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.81 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.82 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.83 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.86 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.87 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.88 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ne\00" }>
@.vstr.89 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ne.i64\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"lt\00" }>
@.vstr.91 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"lt.i64\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"le\00" }>
@.vstr.93 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"le.i64\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"gt\00" }>
@.vstr.95 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"gt.i64\00" }>
@.vstr.96 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ge\00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ge.i64\00" }>
@.vstr.98 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"unsupported binary operator in codegen\00" }>
@.vstr.99 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bitnot\00" }>
@.vstr.100 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fv\00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fneg\00" }>
@.vstr.102 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fneg.i64\00" }>
@.vstr.103 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"neg\00" }>
@.vstr.104 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"not.cmp\00" }>
@.vstr.105 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"not\00" }>
@.vstr.106 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"unsupported unary operator in codegen\00" }>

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

declare i64 @LLVMBuildFAdd(i64, i64, i64, ptr)

declare i64 @LLVMBuildFSub(i64, i64, i64, ptr)

declare i64 @LLVMBuildFMul(i64, i64, i64, ptr)

declare i64 @LLVMBuildFDiv(i64, i64, i64, ptr)

declare i64 @LLVMBuildFNeg(i64, i64, ptr)

declare i64 @LLVMBuildFCmp(i64, i64, i64, i64, ptr)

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

declare ptr @lookup_sym_list_elem_type(ptr, ptr)

declare ptr @lookup_struct_field_list_elem_type(ptr, ptr, ptr)

declare ptr @lookup_fn_ret_list_elem_type(ptr, ptr)

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @abi_is_typed()

declare void @abi_set_fn_ret(ptr)

declare ptr @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, ptr, i64, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare ptr @digit_str(i64)

declare i64 @codegen_target_ty_size(ptr)

define i1 @__expr_str_eq(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %call = call i64 @str_eq(i64 %v.i64, i64 %v.i643), !dbg !5
  %ne = icmp ne i64 %call, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !5
  ret i1 %r.i1, !dbg !5
}

declare i64 @str_eq(ptr, ptr)

define i64 @codegen_expr(ptr %0, ptr %1) !dbg !6 {
entry:
  %ctx = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %ctx, align 8, !dbg !5
  %expr = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %expr, align 8, !dbg !5
  %expr1 = load ptr, ptr %expr, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %is.null = icmp eq i64 %v.i64, 0, !dbg !5
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !5

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !5
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !5
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !5
  br label %tag.done, !dbg !5

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !5
  br label %tag.done, !dbg !5

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !5
  %ctor.ptr = call ptr @Expr.IntLit(), !dbg !5
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !5
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !5
  %ctag = zext i8 %ctag.i8 to i64, !dbg !5
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next277
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  %ctx297 = load i64, ptr %ctx, align 8, !dbg !12
  %a.ptr298 = inttoptr i64 %ctx297 to ptr, !dbg !12
  %call299 = call i64 @codegen_target_ty_size(ptr %a.ptr298), !dbg !12
  %call300 = call i64 @LLVMConstInt(i64 %call299, i64 0, i64 0), !dbg !12
  ret i64 %call300, !dbg !12

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !5
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !5
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !5
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !13
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !13
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !13
  %call = call i64 @codegen_int_lit(ptr %a.ptr, ptr %a.ptr3), !dbg !13
  ret i64 %call, !dbg !13

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.FloatLit(), !dbg !13
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !13
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !13
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !13
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !13
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !13

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !13
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !13
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !14
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !14
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !14
  %call17 = call i64 @codegen_float_lit(ptr %a.ptr15, ptr %a.ptr16), !dbg !14
  ret i64 %call17, !dbg !14

match.next10:                                     ; preds = %match.next
  %ctor.ptr19 = call ptr @Expr.BoolLit(), !dbg !14
  %ctag.ptr20 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr19, i32 0, i32 0, !dbg !14
  %ctag.i821 = load i8, ptr %ctag.ptr20, align 1, !dbg !14
  %ctag22 = zext i8 %ctag.i821 to i64, !dbg !14
  %match.cmp23 = icmp eq i64 %tag, %ctag22, !dbg !14
  br i1 %match.cmp23, label %match.arm18, label %match.next24, !dbg !14

match.arm18:                                      ; preds = %match.next10
  %subj.ptr225 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr26 = getelementptr inbounds nuw %Expr, ptr %subj.ptr225, i32 0, i32 1, !dbg !14
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !14
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !15
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !15
  %a.ptr30 = inttoptr i64 %payload27 to ptr, !dbg !15
  %call31 = call i64 @codegen_bool_lit(ptr %a.ptr29, ptr %a.ptr30), !dbg !15
  ret i64 %call31, !dbg !15

match.next24:                                     ; preds = %match.next10
  %ctor.ptr33 = call ptr @Expr.StringLit(), !dbg !15
  %ctag.ptr34 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !15
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !15
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !15
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !15
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !15

match.arm32:                                      ; preds = %match.next24
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr40 = getelementptr inbounds nuw %Expr, ptr %subj.ptr239, i32 0, i32 1, !dbg !15
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !15
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !16
  %call43 = call i64 @codegen_string_lit(i64 %ctx42, i64 %payload41), !dbg !16
  ret i64 %call43, !dbg !16

match.next38:                                     ; preds = %match.next24
  %ctor.ptr45 = call ptr @Expr.Ident(), !dbg !16
  %ctag.ptr46 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr45, i32 0, i32 0, !dbg !16
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !16
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !16
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !16
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !16

match.arm44:                                      ; preds = %match.next38
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !16
  %pay.ptr52 = getelementptr inbounds nuw %Expr, ptr %subj.ptr251, i32 0, i32 1, !dbg !16
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !16
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !17
  %a.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !17
  %a.ptr56 = inttoptr i64 %payload53 to ptr, !dbg !17
  %call57 = call i64 @codegen_ident(ptr %a.ptr55, ptr %a.ptr56), !dbg !17
  ret i64 %call57, !dbg !17

match.next50:                                     ; preds = %match.next38
  %ctor.ptr59 = call ptr @Expr.Binary(), !dbg !17
  %ctag.ptr60 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr59, i32 0, i32 0, !dbg !17
  %ctag.i861 = load i8, ptr %ctag.ptr60, align 1, !dbg !17
  %ctag62 = zext i8 %ctag.i861 to i64, !dbg !17
  %match.cmp63 = icmp eq i64 %tag, %ctag62, !dbg !17
  br i1 %match.cmp63, label %match.arm58, label %match.next64, !dbg !17

match.arm58:                                      ; preds = %match.next50
  %subj.ptr265 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr66 = getelementptr inbounds nuw %Expr, ptr %subj.ptr265, i32 0, i32 1, !dbg !17
  %payload67 = load i64, ptr %pay.ptr66, align 8, !dbg !17
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !18
  %a.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !18
  %a.ptr70 = inttoptr i64 %payload67 to ptr, !dbg !18
  %call71 = call i64 @codegen_binary(ptr %a.ptr69, ptr %a.ptr70), !dbg !18
  ret i64 %call71, !dbg !18

match.next64:                                     ; preds = %match.next50
  %ctor.ptr73 = call ptr @Expr.Unary(), !dbg !18
  %ctag.ptr74 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr73, i32 0, i32 0, !dbg !18
  %ctag.i875 = load i8, ptr %ctag.ptr74, align 1, !dbg !18
  %ctag76 = zext i8 %ctag.i875 to i64, !dbg !18
  %match.cmp77 = icmp eq i64 %tag, %ctag76, !dbg !18
  br i1 %match.cmp77, label %match.arm72, label %match.next78, !dbg !18

match.arm72:                                      ; preds = %match.next64
  %subj.ptr279 = inttoptr i64 %v.i64 to ptr, !dbg !18
  %pay.ptr80 = getelementptr inbounds nuw %Expr, ptr %subj.ptr279, i32 0, i32 1, !dbg !18
  %payload81 = load i64, ptr %pay.ptr80, align 8, !dbg !18
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !19
  %a.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !19
  %a.ptr84 = inttoptr i64 %payload81 to ptr, !dbg !19
  %call85 = call i64 @codegen_unary(ptr %a.ptr83, ptr %a.ptr84), !dbg !19
  ret i64 %call85, !dbg !19

match.next78:                                     ; preds = %match.next64
  %ctor.ptr87 = call ptr @Expr.Call(), !dbg !19
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !19
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !19
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !19
  %match.cmp91 = icmp eq i64 %tag, %ctag90, !dbg !19
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !19

match.arm86:                                      ; preds = %match.next78
  %subj.ptr293 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !19
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !19
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !20
  %call97 = call i64 @codegen_call(i64 %ctx96, i64 %payload95), !dbg !20
  ret i64 %call97, !dbg !20

match.next92:                                     ; preds = %match.next78
  %ctor.ptr99 = call ptr @Expr.If(), !dbg !20
  %ctag.ptr100 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr99, i32 0, i32 0, !dbg !20
  %ctag.i8101 = load i8, ptr %ctag.ptr100, align 1, !dbg !20
  %ctag102 = zext i8 %ctag.i8101 to i64, !dbg !20
  %match.cmp103 = icmp eq i64 %tag, %ctag102, !dbg !20
  br i1 %match.cmp103, label %match.arm98, label %match.next104, !dbg !20

match.arm98:                                      ; preds = %match.next92
  %subj.ptr2105 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr106 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2105, i32 0, i32 1, !dbg !20
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !20
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !21
  %call109 = call i64 @codegen_if(i64 %ctx108, i64 %payload107), !dbg !21
  ret i64 %call109, !dbg !21

match.next104:                                    ; preds = %match.next92
  %ctor.ptr111 = call ptr @Expr.Block(), !dbg !21
  %ctag.ptr112 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr111, i32 0, i32 0, !dbg !21
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !21
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !21
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !21
  br i1 %match.cmp115, label %match.arm110, label %match.next116, !dbg !21

match.arm110:                                     ; preds = %match.next104
  %subj.ptr2117 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr118 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2117, i32 0, i32 1, !dbg !21
  %payload119 = load i64, ptr %pay.ptr118, align 8, !dbg !21
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !22
  %call121 = call i64 @codegen_block(i64 %ctx120, i64 %payload119), !dbg !22
  ret i64 %call121, !dbg !22

match.next116:                                    ; preds = %match.next104
  %ctor.ptr123 = call ptr @Expr.Unsafe(), !dbg !22
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !22
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !22
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !22
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !22
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !22

match.arm122:                                     ; preds = %match.next116
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !22
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !22
  %call132 = call i64 @UnsafeExpr.__field_get_body(i64 %payload131), !dbg !23
  %body = alloca i64, align 8, !dbg !23
  store i64 %call132, ptr %body, align 8, !dbg !23
    #dbg_declare(ptr %body, !8, !DIExpression(), !24)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !25
  %call134 = call i64 @codegen_block(i64 %ctx133, i64 %call132), !dbg !25
  ret i64 %call134, !dbg !25

match.next128:                                    ; preds = %match.next116
  %ctor.ptr136 = call ptr @Expr.Field(), !dbg !25
  %ctag.ptr137 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr136, i32 0, i32 0, !dbg !25
  %ctag.i8138 = load i8, ptr %ctag.ptr137, align 1, !dbg !25
  %ctag139 = zext i8 %ctag.i8138 to i64, !dbg !25
  %match.cmp140 = icmp eq i64 %tag, %ctag139, !dbg !25
  br i1 %match.cmp140, label %match.arm135, label %match.next141, !dbg !25

match.arm135:                                     ; preds = %match.next128
  %subj.ptr2142 = inttoptr i64 %v.i64 to ptr, !dbg !25
  %pay.ptr143 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2142, i32 0, i32 1, !dbg !25
  %payload144 = load i64, ptr %pay.ptr143, align 8, !dbg !25
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !26
  %call146 = call i64 @codegen_field(i64 %ctx145, i64 %payload144), !dbg !26
  ret i64 %call146, !dbg !26

match.next141:                                    ; preds = %match.next128
  %ctor.ptr148 = call ptr @Expr.Index(), !dbg !26
  %ctag.ptr149 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr148, i32 0, i32 0, !dbg !26
  %ctag.i8150 = load i8, ptr %ctag.ptr149, align 1, !dbg !26
  %ctag151 = zext i8 %ctag.i8150 to i64, !dbg !26
  %match.cmp152 = icmp eq i64 %tag, %ctag151, !dbg !26
  br i1 %match.cmp152, label %match.arm147, label %match.next153, !dbg !26

match.arm147:                                     ; preds = %match.next141
  %subj.ptr2154 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr155 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2154, i32 0, i32 1, !dbg !26
  %payload156 = load i64, ptr %pay.ptr155, align 8, !dbg !26
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !27
  %call158 = call i64 @codegen_index(i64 %ctx157, i64 %payload156), !dbg !27
  ret i64 %call158, !dbg !27

match.next153:                                    ; preds = %match.next141
  %ctor.ptr160 = call ptr @Expr.StructLiteral(), !dbg !27
  %ctag.ptr161 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr160, i32 0, i32 0, !dbg !27
  %ctag.i8162 = load i8, ptr %ctag.ptr161, align 1, !dbg !27
  %ctag163 = zext i8 %ctag.i8162 to i64, !dbg !27
  %match.cmp164 = icmp eq i64 %tag, %ctag163, !dbg !27
  br i1 %match.cmp164, label %match.arm159, label %match.next165, !dbg !27

match.arm159:                                     ; preds = %match.next153
  %subj.ptr2166 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr167 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2166, i32 0, i32 1, !dbg !27
  %payload168 = load i64, ptr %pay.ptr167, align 8, !dbg !27
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !28
  %call170 = call i64 @codegen_struct_lit(i64 %ctx169, i64 %payload168), !dbg !28
  ret i64 %call170, !dbg !28

match.next165:                                    ; preds = %match.next153
  %ctor.ptr172 = call ptr @Expr.ArrayLiteral(), !dbg !28
  %ctag.ptr173 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr172, i32 0, i32 0, !dbg !28
  %ctag.i8174 = load i8, ptr %ctag.ptr173, align 1, !dbg !28
  %ctag175 = zext i8 %ctag.i8174 to i64, !dbg !28
  %match.cmp176 = icmp eq i64 %tag, %ctag175, !dbg !28
  br i1 %match.cmp176, label %match.arm171, label %match.next177, !dbg !28

match.arm171:                                     ; preds = %match.next165
  %subj.ptr2178 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %pay.ptr179 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2178, i32 0, i32 1, !dbg !28
  %payload180 = load i64, ptr %pay.ptr179, align 8, !dbg !28
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !29
  %call182 = call i64 @codegen_array_lit(i64 %ctx181, i64 %payload180), !dbg !29
  ret i64 %call182, !dbg !29

match.next177:                                    ; preds = %match.next165
  %ctor.ptr184 = call ptr @Expr.Match(), !dbg !29
  %ctag.ptr185 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr184, i32 0, i32 0, !dbg !29
  %ctag.i8186 = load i8, ptr %ctag.ptr185, align 1, !dbg !29
  %ctag187 = zext i8 %ctag.i8186 to i64, !dbg !29
  %match.cmp188 = icmp eq i64 %tag, %ctag187, !dbg !29
  br i1 %match.cmp188, label %match.arm183, label %match.next189, !dbg !29

match.arm183:                                     ; preds = %match.next177
  %subj.ptr2190 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr191 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2190, i32 0, i32 1, !dbg !29
  %payload192 = load i64, ptr %pay.ptr191, align 8, !dbg !29
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !30
  %call194 = call i64 @codegen_match(i64 %ctx193, i64 %payload192), !dbg !30
  ret i64 %call194, !dbg !30

match.next189:                                    ; preds = %match.next177
  %ctor.ptr196 = call ptr @Expr.Propagate(), !dbg !30
  %ctag.ptr197 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr196, i32 0, i32 0, !dbg !30
  %ctag.i8198 = load i8, ptr %ctag.ptr197, align 1, !dbg !30
  %ctag199 = zext i8 %ctag.i8198 to i64, !dbg !30
  %match.cmp200 = icmp eq i64 %tag, %ctag199, !dbg !30
  br i1 %match.cmp200, label %match.arm195, label %match.next201, !dbg !30

match.arm195:                                     ; preds = %match.next189
  %subj.ptr2202 = inttoptr i64 %v.i64 to ptr, !dbg !30
  %pay.ptr203 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2202, i32 0, i32 1, !dbg !30
  %payload204 = load i64, ptr %pay.ptr203, align 8, !dbg !30
  %ctx205 = load i64, ptr %ctx, align 8, !dbg !31
  %call206 = call i64 @codegen_propagate(i64 %ctx205, i64 %payload204), !dbg !31
  ret i64 %call206, !dbg !31

match.next201:                                    ; preds = %match.next189
  %ctor.ptr208 = call ptr @Expr.Fallback(), !dbg !31
  %ctag.ptr209 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr208, i32 0, i32 0, !dbg !31
  %ctag.i8210 = load i8, ptr %ctag.ptr209, align 1, !dbg !31
  %ctag211 = zext i8 %ctag.i8210 to i64, !dbg !31
  %match.cmp212 = icmp eq i64 %tag, %ctag211, !dbg !31
  br i1 %match.cmp212, label %match.arm207, label %match.next213, !dbg !31

match.arm207:                                     ; preds = %match.next201
  %subj.ptr2214 = inttoptr i64 %v.i64 to ptr, !dbg !31
  %pay.ptr215 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2214, i32 0, i32 1, !dbg !31
  %payload216 = load i64, ptr %pay.ptr215, align 8, !dbg !31
  %ctx217 = load i64, ptr %ctx, align 8, !dbg !32
  %call218 = call i64 @codegen_fallback(i64 %ctx217, i64 %payload216), !dbg !32
  ret i64 %call218, !dbg !32

match.next213:                                    ; preds = %match.next201
  %ctor.ptr220 = call ptr @Expr.Range(), !dbg !32
  %ctag.ptr221 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr220, i32 0, i32 0, !dbg !32
  %ctag.i8222 = load i8, ptr %ctag.ptr221, align 1, !dbg !32
  %ctag223 = zext i8 %ctag.i8222 to i64, !dbg !32
  %match.cmp224 = icmp eq i64 %tag, %ctag223, !dbg !32
  br i1 %match.cmp224, label %match.arm219, label %match.next225, !dbg !32

match.arm219:                                     ; preds = %match.next213
  %subj.ptr2226 = inttoptr i64 %v.i64 to ptr, !dbg !32
  %pay.ptr227 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2226, i32 0, i32 1, !dbg !32
  %payload228 = load i64, ptr %pay.ptr227, align 8, !dbg !32
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !33
  %a.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !33
  %call231 = call i64 @codegen_target_ty_size(ptr %a.ptr230), !dbg !33
  %call232 = call i64 @LLVMConstInt(i64 %call231, i64 0, i64 0), !dbg !33
  ret i64 %call232, !dbg !33

match.next225:                                    ; preds = %match.next213
  %ctor.ptr234 = call ptr @Expr.Closure(), !dbg !33
  %ctag.ptr235 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr234, i32 0, i32 0, !dbg !33
  %ctag.i8236 = load i8, ptr %ctag.ptr235, align 1, !dbg !33
  %ctag237 = zext i8 %ctag.i8236 to i64, !dbg !33
  %match.cmp238 = icmp eq i64 %tag, %ctag237, !dbg !33
  br i1 %match.cmp238, label %match.arm233, label %match.next239, !dbg !33

match.arm233:                                     ; preds = %match.next225
  %subj.ptr2240 = inttoptr i64 %v.i64 to ptr, !dbg !33
  %pay.ptr241 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2240, i32 0, i32 1, !dbg !33
  %payload242 = load i64, ptr %pay.ptr241, align 8, !dbg !33
  %ctx243 = load i64, ptr %ctx, align 8, !dbg !34
  %call244 = call i64 @codegen_closure(i64 %ctx243, i64 %payload242), !dbg !34
  ret i64 %call244, !dbg !34

match.next239:                                    ; preds = %match.next225
  %ctor.ptr246 = call ptr @Expr.Spread(), !dbg !34
  %ctag.ptr247 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr246, i32 0, i32 0, !dbg !34
  %ctag.i8248 = load i8, ptr %ctag.ptr247, align 1, !dbg !34
  %ctag249 = zext i8 %ctag.i8248 to i64, !dbg !34
  %match.cmp250 = icmp eq i64 %tag, %ctag249, !dbg !34
  br i1 %match.cmp250, label %match.arm245, label %match.next251, !dbg !34

match.arm245:                                     ; preds = %match.next239
  %subj.ptr2252 = inttoptr i64 %v.i64 to ptr, !dbg !34
  %pay.ptr253 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2252, i32 0, i32 1, !dbg !34
  %payload254 = load i64, ptr %pay.ptr253, align 8, !dbg !34
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !35
  %a.ptr256 = inttoptr i64 %ctx255 to ptr, !dbg !35
  %call257 = call i64 @codegen_target_ty_size(ptr %a.ptr256), !dbg !35
  %call258 = call i64 @LLVMConstInt(i64 %call257, i64 0, i64 0), !dbg !35
  ret i64 %call258, !dbg !35

match.next251:                                    ; preds = %match.next239
  %ctor.ptr260 = call ptr @Expr.Slice(), !dbg !35
  %ctag.ptr261 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr260, i32 0, i32 0, !dbg !35
  %ctag.i8262 = load i8, ptr %ctag.ptr261, align 1, !dbg !35
  %ctag263 = zext i8 %ctag.i8262 to i64, !dbg !35
  %match.cmp264 = icmp eq i64 %tag, %ctag263, !dbg !35
  br i1 %match.cmp264, label %match.arm259, label %match.next265, !dbg !35

match.arm259:                                     ; preds = %match.next251
  %subj.ptr2266 = inttoptr i64 %v.i64 to ptr, !dbg !35
  %pay.ptr267 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2266, i32 0, i32 1, !dbg !35
  %payload268 = load i64, ptr %pay.ptr267, align 8, !dbg !35
  %ctx269 = load i64, ptr %ctx, align 8, !dbg !36
  %call270 = call i64 @codegen_slice(i64 %ctx269, i64 %payload268), !dbg !36
  ret i64 %call270, !dbg !36

match.next265:                                    ; preds = %match.next251
  %ctor.ptr272 = call ptr @Expr.BitSlice(), !dbg !36
  %ctag.ptr273 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr272, i32 0, i32 0, !dbg !36
  %ctag.i8274 = load i8, ptr %ctag.ptr273, align 1, !dbg !36
  %ctag275 = zext i8 %ctag.i8274 to i64, !dbg !36
  %match.cmp276 = icmp eq i64 %tag, %ctag275, !dbg !36
  br i1 %match.cmp276, label %match.arm271, label %match.next277, !dbg !36

match.arm271:                                     ; preds = %match.next265
  %subj.ptr2278 = inttoptr i64 %v.i64 to ptr, !dbg !36
  %pay.ptr279 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2278, i32 0, i32 1, !dbg !36
  %payload280 = load i64, ptr %pay.ptr279, align 8, !dbg !36
  %ctx281 = load i64, ptr %ctx, align 8, !dbg !37
  %call282 = call i64 @codegen_bitslice(i64 %ctx281, i64 %payload280), !dbg !37
  ret i64 %call282, !dbg !37

match.next277:                                    ; preds = %match.next265
  %ctor.ptr284 = call ptr @Expr.Await(), !dbg !37
  %ctag.ptr285 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr284, i32 0, i32 0, !dbg !37
  %ctag.i8286 = load i8, ptr %ctag.ptr285, align 1, !dbg !37
  %ctag287 = zext i8 %ctag.i8286 to i64, !dbg !37
  %match.cmp288 = icmp eq i64 %tag, %ctag287, !dbg !37
  br i1 %match.cmp288, label %match.arm283, label %match.end, !dbg !37

match.arm283:                                     ; preds = %match.next277
  %subj.ptr2289 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr290 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2289, i32 0, i32 1, !dbg !37
  %payload291 = load i64, ptr %pay.ptr290, align 8, !dbg !37
  %call292 = call i64 @AwaitExpr.__field_get_inner(i64 %payload291), !dbg !38
  %inner = alloca i64, align 8, !dbg !38
  store i64 %call292, ptr %inner, align 8, !dbg !38
    #dbg_declare(ptr %inner, !10, !DIExpression(), !39)
  %ctx293 = load i64, ptr %ctx, align 8, !dbg !11
  %a.ptr294 = inttoptr i64 %ctx293 to ptr, !dbg !11
  %a.ptr295 = inttoptr i64 %call292 to ptr, !dbg !11
  %call296 = call i64 @codegen_expr(ptr %a.ptr294, ptr %a.ptr295), !dbg !11
  ret i64 %call296, !dbg !11
}

declare ptr @Expr.IntLit(i64)

define internal i64 @codegen_int_lit(ptr %0, ptr %1) !dbg !40 {
entry:
  %ctx = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %ctx, align 8, !dbg !12
  %e = alloca ptr, align 8, !dbg !12
  store ptr %1, ptr %e, align 8, !dbg !12
  %e1 = load i64, ptr %e, align 8, !dbg !43
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !43
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !43
  %call = call i64 @parse_int_value(i64 %fget), !dbg !43
  %val = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %val, align 8, !dbg !43
    #dbg_declare(ptr %val, !42, !DIExpression(), !44)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !45
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !45
  %call3 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !45
  %call4 = call i64 @LLVMConstInt(i64 %call3, i64 %call, i64 0), !dbg !45
  ret i64 %call4, !dbg !45
}

declare ptr @Expr.FloatLit(i64)

define internal i64 @codegen_float_lit(ptr %0, ptr %1) !dbg !46 {
entry:
  %ctx = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %ctx, align 8, !dbg !45
  %e = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %e, align 8, !dbg !45
  %e1 = load i64, ptr %e, align 8, !dbg !50
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !50
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !50
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !50
  %call = call i64 @strlen(ptr %a.ptr), !dbg !50
  %len = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %len, align 8, !dbg !50
    #dbg_declare(ptr %len, !48, !DIExpression(), !51)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !52
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !52
  %fget4 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr3), !dbg !52
  %e5 = load i64, ptr %e, align 8, !dbg !52
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !52
  %fget7 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr6), !dbg !52
  %a.ptr8 = inttoptr i64 %fget7 to ptr, !dbg !52
  %call9 = call i64 @LLVMConstRealOfStringAndSize(i64 %fget4, ptr %a.ptr8, i64 %call), !dbg !52
  %float_val = alloca i64, align 8, !dbg !52
  store i64 %call9, ptr %float_val, align 8, !dbg !52
    #dbg_declare(ptr %float_val, !49, !DIExpression(), !53)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !54
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !54
  %fget12 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr11), !dbg !54
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !54
  %a.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !54
  %call15 = call i64 @codegen_target_ty_size(ptr %a.ptr14), !dbg !54
  %call16 = call i64 @LLVMBuildBitCast(i64 %fget12, i64 %call9, i64 %call15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !54
  ret i64 %call16, !dbg !54
}

declare ptr @Expr.BoolLit(i64)

define internal i64 @codegen_bool_lit(ptr %0, ptr %1) !dbg !55 {
entry:
  %ctx = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %ctx, align 8, !dbg !54
  %e = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %e, align 8, !dbg !54
  %e1 = load i64, ptr %e, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !54
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !54
  %cond = trunc i64 %fget to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !56
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !56
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !56
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 1, i64 0), !dbg !56
  ret i64 %call3, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !57
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !57
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr5), !dbg !57
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !57
  ret i64 %call7, !dbg !57
}

declare ptr @Expr.StringLit(i64)

declare i64 @codegen_string_lit(i64, i64)

declare ptr @Expr.Ident(i64)

define i64 @codegen_ident(ptr %0, ptr %1) !dbg !58 {
entry:
  %ctx = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %ctx, align 8, !dbg !57
  %e = alloca ptr, align 8, !dbg !57
  store ptr %1, ptr %e, align 8, !dbg !57
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !64
  %e2 = load i64, ptr %e, align 8, !dbg !64
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !64
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !64
  %call = call i64 @CodegenCtx.lookup_sym(i64 %ctx1, i64 %fget), !dbg !64
  %val = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %val, align 8, !dbg !64
    #dbg_declare(ptr %val, !60, !DIExpression(), !65)
  %ne = icmp ne i64 %call, 0, !dbg !64
  %ne.i64 = zext i1 %ne to i64, !dbg !64
  %cond = trunc i64 %ne.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !64
  %e4 = load i64, ptr %e, align 8, !dbg !64
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !64
  %fget6 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr5), !dbg !64
  %call7 = call i64 @CodegenCtx.sym_needs_load(i64 %ctx3, i64 %fget6), !dbg !64
  %cond8 = trunc i64 %call7 to i1, !dbg !64
  br i1 %cond8, label %then9, label %else10, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !67
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !67
  %fget72 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr71), !dbg !67
  %e73 = load i64, ptr %e, align 8, !dbg !67
  %xm.ptr74 = inttoptr i64 %e73 to ptr, !dbg !67
  %fget75 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr74), !dbg !67
  %a.ptr76 = inttoptr i64 %fget75 to ptr, !dbg !67
  %call77 = call i64 @LLVMGetNamedFunction(i64 %fget72, ptr %a.ptr76), !dbg !67
  %fn_val = alloca i64, align 8, !dbg !67
  store i64 %call77, ptr %fn_val, align 8, !dbg !67
    #dbg_declare(ptr %fn_val, !63, !DIExpression(), !68)
  %ne78 = icmp ne i64 %call77, 0, !dbg !67
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !67
  %cond80 = trunc i64 %ne.i6479 to i1, !dbg !67
  br i1 %cond80, label %then81, label %else82, !dbg !67

then9:                                            ; preds = %then
  %call12 = call i64 @abi_is_typed(), !dbg !64
  %ne13 = icmp ne i64 %call12, 0, !dbg !64
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !64
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !64
  br i1 %cond15, label %then16, label %else17, !dbg !64

else10:                                           ; preds = %then
  br label %merge11, !dbg !69

merge11:                                          ; preds = %else10
  ret i64 %call, !dbg !66

then16:                                           ; preds = %then9
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !70
  %e20 = load i64, ptr %e, align 8, !dbg !70
  %xm.ptr21 = inttoptr i64 %e20 to ptr, !dbg !70
  %fget22 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr21), !dbg !70
  %call23 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx19, i64 %fget22), !dbg !70
  %sym_type = alloca i64, align 8, !dbg !70
  store i64 %call23, ptr %sym_type, align 8, !dbg !70
    #dbg_declare(ptr %sym_type, !61, !DIExpression(), !71)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !70
  %call25 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx24, i64 %call23), !dbg !70
  %ne26 = icmp ne i64 %call25, 0, !dbg !70
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !70
  %or.l = trunc i64 %ne.i6427 to i1, !dbg !70
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !70

else17:                                           ; preds = %then9
  br label %merge18, !dbg !72

merge18:                                          ; preds = %else17, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else17 ], !dbg !72
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !69
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !69
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !69
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !69
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !69
  %call64 = call i64 @codegen_target_ty_size(ptr %a.ptr63), !dbg !69
  %e65 = load i64, ptr %e, align 8, !dbg !69
  %xm.ptr66 = inttoptr i64 %e65 to ptr, !dbg !69
  %fget67 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr66), !dbg !69
  %a.ptr68 = inttoptr i64 %fget67 to ptr, !dbg !69
  %call69 = call i64 @LLVMBuildLoad2(i64 %fget61, i64 %call64, i64 %call, ptr %a.ptr68), !dbg !69
  ret i64 %call69, !dbg !69

or.rhs:                                           ; preds = %then16
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !70
  %call29 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx28, i64 %call23), !dbg !70
  %ne30 = icmp ne i64 %call29, 0, !dbg !70
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !70
  br label %or.merge, !dbg !70

or.merge:                                         ; preds = %or.rhs, %then16
  %or = phi i64 [ 1, %then16 ], [ %ne.i6431, %or.rhs ], !dbg !70
  %or.l32 = trunc i64 %or to i1, !dbg !70
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !70

or.rhs33:                                         ; preds = %or.merge
  %a.ptr = inttoptr i64 %call23 to ptr, !dbg !70
  %call35 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !70
  %p.nat = zext i1 %call35 to i64, !dbg !70
  br label %or.merge34, !dbg !70

or.merge34:                                       ; preds = %or.rhs33, %or.merge
  %or36 = phi i64 [ 1, %or.merge ], [ %p.nat, %or.rhs33 ], !dbg !70
  %cond37 = trunc i64 %or36 to i1, !dbg !70
  br i1 %cond37, label %then38, label %else39, !dbg !70

then38:                                           ; preds = %or.merge34
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !73
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !73
  %fget43 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr42), !dbg !73
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !73
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !73
  %fget46 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr45), !dbg !73
  %e47 = load i64, ptr %e, align 8, !dbg !73
  %xm.ptr48 = inttoptr i64 %e47 to ptr, !dbg !73
  %fget49 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr48), !dbg !73
  %a.ptr50 = inttoptr i64 %fget49 to ptr, !dbg !73
  %call51 = call i64 @LLVMBuildLoad2(i64 %fget43, i64 %fget46, i64 %call, ptr %a.ptr50), !dbg !73
  %loaded = alloca i64, align 8, !dbg !73
  store i64 %call51, ptr %loaded, align 8, !dbg !73
    #dbg_declare(ptr %loaded, !62, !DIExpression(), !74)
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !72
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !72
  %fget54 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr53), !dbg !72
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !72
  %a.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !72
  %call57 = call i64 @codegen_target_ty_size(ptr %a.ptr56), !dbg !72
  %call58 = call i64 @LLVMBuildPtrToInt(i64 %fget54, i64 %call51, i64 %call57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !72
  ret i64 %call58, !dbg !72

else39:                                           ; preds = %or.merge34
  br label %merge40, !dbg !72

merge40:                                          ; preds = %else39
  br label %merge18, !dbg !72

then81:                                           ; preds = %merge
  ret i64 %call77, !dbg !75

else82:                                           ; preds = %merge
  br label %merge83, !dbg !75

merge83:                                          ; preds = %else82
  ret i64 0, !dbg !76
}

declare ptr @Expr.Binary(i64)

define internal i64 @codegen_binary(ptr %0, ptr %1) !dbg !77 {
entry:
  %ctx = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %ctx, align 8, !dbg !139
  %e = alloca ptr, align 8, !dbg !139
  store ptr %1, ptr %e, align 8, !dbg !139
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !146
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !146
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !146
  %b = alloca i64, align 8, !dbg !146
  store i64 %fget, ptr %b, align 8, !dbg !146
    #dbg_declare(ptr %b, !79, !DIExpression(), !147)
  %e2 = load i64, ptr %e, align 8, !dbg !146
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !146
  %fget4 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr3), !dbg !146
  %match.res = alloca i64, align 8, !dbg !146
  store i64 0, ptr %match.res, align 8, !dbg !146
  %tag = and i64 %fget4, 255, !dbg !146
  %tag.val = call i64 @TokenKind.KwAnd(), !dbg !146
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !146
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !146

match.end:                                        ; preds = %match.arm116
  %match.val = load i64, ptr %match.res, align 8, !dbg !148
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !149
  %e118 = load i64, ptr %e, align 8, !dbg !149
  %xm.ptr119 = inttoptr i64 %e118 to ptr, !dbg !149
  %fget120 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr119), !dbg !149
  %a.ptr121 = inttoptr i64 %ctx117 to ptr, !dbg !149
  %a.ptr122 = inttoptr i64 %fget120 to ptr, !dbg !149
  %call123 = call i64 @codegen_expr(ptr %a.ptr121, ptr %a.ptr122), !dbg !149
  %lhs124 = alloca i64, align 8, !dbg !149
  store i64 %call123, ptr %lhs124, align 8, !dbg !149
    #dbg_declare(ptr %lhs124, !99, !DIExpression(), !150)
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !151
  %e126 = load i64, ptr %e, align 8, !dbg !151
  %xm.ptr127 = inttoptr i64 %e126 to ptr, !dbg !151
  %fget128 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr127), !dbg !151
  %a.ptr129 = inttoptr i64 %ctx125 to ptr, !dbg !151
  %a.ptr130 = inttoptr i64 %fget128 to ptr, !dbg !151
  %call131 = call i64 @codegen_expr(ptr %a.ptr129, ptr %a.ptr130), !dbg !151
  %rhs132 = alloca i64, align 8, !dbg !151
  store i64 %call131, ptr %rhs132, align 8, !dbg !151
    #dbg_declare(ptr %rhs132, !100, !DIExpression(), !152)
  %eq133 = icmp eq i64 %call123, 0, !dbg !151
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !151
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !151
  br i1 %cond135, label %then136, label %else137, !dbg !151

match.arm:                                        ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !153
  %e6 = load i64, ptr %e, align 8, !dbg !153
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !153
  %fget8 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr7), !dbg !153
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !153
  %a.ptr9 = inttoptr i64 %fget8 to ptr, !dbg !153
  %call = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr9), !dbg !153
  %lhs = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %lhs, align 8, !dbg !153
    #dbg_declare(ptr %lhs, !80, !DIExpression(), !154)
  %eq = icmp eq i64 %call, 0, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

match.next:                                       ; preds = %entry
  %tag.val53 = call i64 @TokenKind.KwOr(), !dbg !155
  %match.cmp54 = icmp eq i64 %tag, %tag.val53, !dbg !155
  br i1 %match.cmp54, label %match.arm52, label %match.next55, !dbg !155

then:                                             ; preds = %match.arm
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !156
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !156
  %call12 = call i64 @codegen_target_ty_size(ptr %a.ptr11), !dbg !156
  %call13 = call i64 @LLVMConstInt(i64 %call12, i64 0, i64 0), !dbg !156
  ret i64 %call13, !dbg !156

else:                                             ; preds = %match.arm
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !157
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !157
  %fget16 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr15), !dbg !157
  %call17 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call, i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !157
  %lhs_i1 = alloca i64, align 8, !dbg !157
  store i64 %call17, ptr %lhs_i1, align 8, !dbg !157
    #dbg_declare(ptr %lhs_i1, !81, !DIExpression(), !158)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !159
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !159
  %fget20 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr19), !dbg !159
  %fn_val = alloca i64, align 8, !dbg !159
  store i64 %fget20, ptr %fn_val, align 8, !dbg !159
    #dbg_declare(ptr %fn_val, !82, !DIExpression(), !160)
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !161
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !161
  %fget23 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr22), !dbg !161
  %call24 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget23, i64 %fget20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !161
  %rhs_bb = alloca i64, align 8, !dbg !161
  store i64 %call24, ptr %rhs_bb, align 8, !dbg !161
    #dbg_declare(ptr %rhs_bb, !83, !DIExpression(), !162)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !163
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !163
  %fget27 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr26), !dbg !163
  %call28 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget27, i64 %fget20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !163
  %merge_bb = alloca i64, align 8, !dbg !163
  store i64 %call28, ptr %merge_bb, align 8, !dbg !163
    #dbg_declare(ptr %merge_bb, !84, !DIExpression(), !164)
  %call29 = call i64 @LLVMBuildCondBr(i64 %fget, i64 %call17, i64 %call24, i64 %call28), !dbg !163
  %call30 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !165
  %lhs_bb = alloca i64, align 8, !dbg !165
  store i64 %call30, ptr %lhs_bb, align 8, !dbg !165
    #dbg_declare(ptr %lhs_bb, !85, !DIExpression(), !166)
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call24), !dbg !165
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !167
  %e32 = load i64, ptr %e, align 8, !dbg !167
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !167
  %fget34 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr33), !dbg !167
  %a.ptr35 = inttoptr i64 %ctx31 to ptr, !dbg !167
  %a.ptr36 = inttoptr i64 %fget34 to ptr, !dbg !167
  %call37 = call i64 @codegen_expr(ptr %a.ptr35, ptr %a.ptr36), !dbg !167
  %rhs = alloca i64, align 8, !dbg !167
  store i64 %call37, ptr %rhs, align 8, !dbg !167
    #dbg_declare(ptr %rhs, !86, !DIExpression(), !168)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !169
  %fget40 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr39), !dbg !169
  %call41 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call37, i64 %fget40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !169
  %rhs_i1 = alloca i64, align 8, !dbg !169
  store i64 %call41, ptr %rhs_i1, align 8, !dbg !169
    #dbg_declare(ptr %rhs_i1, !87, !DIExpression(), !170)
  %call42 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !171
  %rhs_exit = alloca i64, align 8, !dbg !171
  store i64 %call42, ptr %rhs_exit, align 8, !dbg !171
    #dbg_declare(ptr %rhs_exit, !88, !DIExpression(), !172)
  %call43 = call i64 @LLVMBuildBr(i64 %fget, i64 %call28), !dbg !171
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call28), !dbg !171
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !173
  %a.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !173
  %call46 = call i64 @codegen_target_ty_size(ptr %a.ptr45), !dbg !173
  %call47 = call i64 @LLVMBuildPhi(i64 %fget, i64 %call46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %phi = alloca i64, align 8, !dbg !173
  store i64 %call47, ptr %phi, align 8, !dbg !173
    #dbg_declare(ptr %phi, !89, !DIExpression(), !174)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !173
  %a.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !173
  %call50 = call i64 @codegen_target_ty_size(ptr %a.ptr49), !dbg !173
  %call51 = call i64 @LLVMConstInt(i64 %call50, i64 0, i64 0), !dbg !173
  call void @vela_phi_add_incoming2(i64 %call47, i64 %call51, i64 %call30, i64 %call37, i64 %call42), !dbg !173
  ret i64 %call47, !dbg !155

match.arm52:                                      ; preds = %match.next
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !175
  %e57 = load i64, ptr %e, align 8, !dbg !175
  %xm.ptr58 = inttoptr i64 %e57 to ptr, !dbg !175
  %fget59 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr58), !dbg !175
  %a.ptr60 = inttoptr i64 %ctx56 to ptr, !dbg !175
  %a.ptr61 = inttoptr i64 %fget59 to ptr, !dbg !175
  %call62 = call i64 @codegen_expr(ptr %a.ptr60, ptr %a.ptr61), !dbg !175
  %lhs63 = alloca i64, align 8, !dbg !175
  store i64 %call62, ptr %lhs63, align 8, !dbg !175
    #dbg_declare(ptr %lhs63, !90, !DIExpression(), !176)
  %eq64 = icmp eq i64 %call62, 0, !dbg !175
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !175
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !175
  br i1 %cond66, label %then67, label %else68, !dbg !175

match.next55:                                     ; preds = %match.next
  br label %match.arm116, !dbg !148

then67:                                           ; preds = %match.arm52
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !177
  %a.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !177
  %call72 = call i64 @codegen_target_ty_size(ptr %a.ptr71), !dbg !177
  %call73 = call i64 @LLVMConstInt(i64 %call72, i64 0, i64 0), !dbg !177
  ret i64 %call73, !dbg !177

else68:                                           ; preds = %match.arm52
  br label %merge69, !dbg !177

merge69:                                          ; preds = %else68
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !178
  %fget76 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr75), !dbg !178
  %call77 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call62, i64 %fget76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !178
  %lhs_i178 = alloca i64, align 8, !dbg !178
  store i64 %call77, ptr %lhs_i178, align 8, !dbg !178
    #dbg_declare(ptr %lhs_i178, !91, !DIExpression(), !179)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !180
  %fget81 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr80), !dbg !180
  %fn_val82 = alloca i64, align 8, !dbg !180
  store i64 %fget81, ptr %fn_val82, align 8, !dbg !180
    #dbg_declare(ptr %fn_val82, !92, !DIExpression(), !181)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !182
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !182
  %fget85 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr84), !dbg !182
  %call86 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget85, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !182
  %rhs_bb87 = alloca i64, align 8, !dbg !182
  store i64 %call86, ptr %rhs_bb87, align 8, !dbg !182
    #dbg_declare(ptr %rhs_bb87, !93, !DIExpression(), !183)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !184
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !184
  %fget90 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr89), !dbg !184
  %call91 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget90, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !184
  %merge_bb92 = alloca i64, align 8, !dbg !184
  store i64 %call91, ptr %merge_bb92, align 8, !dbg !184
    #dbg_declare(ptr %merge_bb92, !94, !DIExpression(), !185)
  %call93 = call i64 @LLVMBuildCondBr(i64 %fget, i64 %call77, i64 %call91, i64 %call86), !dbg !184
  %call94 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !186
  %lhs_bb95 = alloca i64, align 8, !dbg !186
  store i64 %call94, ptr %lhs_bb95, align 8, !dbg !186
    #dbg_declare(ptr %lhs_bb95, !95, !DIExpression(), !187)
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call86), !dbg !186
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !188
  %e97 = load i64, ptr %e, align 8, !dbg !188
  %xm.ptr98 = inttoptr i64 %e97 to ptr, !dbg !188
  %fget99 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr98), !dbg !188
  %a.ptr100 = inttoptr i64 %ctx96 to ptr, !dbg !188
  %a.ptr101 = inttoptr i64 %fget99 to ptr, !dbg !188
  %call102 = call i64 @codegen_expr(ptr %a.ptr100, ptr %a.ptr101), !dbg !188
  %rhs103 = alloca i64, align 8, !dbg !188
  store i64 %call102, ptr %rhs103, align 8, !dbg !188
    #dbg_declare(ptr %rhs103, !96, !DIExpression(), !189)
  %call104 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !190
  %rhs_exit105 = alloca i64, align 8, !dbg !190
  store i64 %call104, ptr %rhs_exit105, align 8, !dbg !190
    #dbg_declare(ptr %rhs_exit105, !97, !DIExpression(), !191)
  %call106 = call i64 @LLVMBuildBr(i64 %fget, i64 %call91), !dbg !190
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call91), !dbg !190
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !192
  %a.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !192
  %call109 = call i64 @codegen_target_ty_size(ptr %a.ptr108), !dbg !192
  %call110 = call i64 @LLVMBuildPhi(i64 %fget, i64 %call109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !192
  %phi111 = alloca i64, align 8, !dbg !192
  store i64 %call110, ptr %phi111, align 8, !dbg !192
    #dbg_declare(ptr %phi111, !98, !DIExpression(), !193)
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !192
  %a.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !192
  %call114 = call i64 @codegen_target_ty_size(ptr %a.ptr113), !dbg !192
  %call115 = call i64 @LLVMConstInt(i64 %call114, i64 1, i64 0), !dbg !192
  call void @vela_phi_add_incoming2(i64 %call110, i64 %call115, i64 %call94, i64 %call102, i64 %call104), !dbg !192
  ret i64 %call110, !dbg !148

match.arm116:                                     ; preds = %match.next55
  br label %match.end, !dbg !148

then136:                                          ; preds = %match.end
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !194
  %a.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !194
  %call141 = call i64 @codegen_target_ty_size(ptr %a.ptr140), !dbg !194
  %call142 = call i64 @LLVMConstInt(i64 %call141, i64 0, i64 0), !dbg !194
  ret i64 %call142, !dbg !194

else137:                                          ; preds = %match.end
  br label %merge138, !dbg !194

merge138:                                         ; preds = %else137
  %eq143 = icmp eq i64 %call131, 0, !dbg !194
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !194
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !194
  br i1 %cond145, label %then146, label %else147, !dbg !194

then146:                                          ; preds = %merge138
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !195
  %a.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !195
  %call151 = call i64 @codegen_target_ty_size(ptr %a.ptr150), !dbg !195
  %call152 = call i64 @LLVMConstInt(i64 %call151, i64 0, i64 0), !dbg !195
  ret i64 %call152, !dbg !195

else147:                                          ; preds = %merge138
  br label %merge148, !dbg !195

merge148:                                         ; preds = %else147
  %e153 = load i64, ptr %e, align 8, !dbg !195
  %xm.ptr154 = inttoptr i64 %e153 to ptr, !dbg !195
  %fget155 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr154), !dbg !195
  %match.res156 = alloca i64, align 8, !dbg !195
  store i64 0, ptr %match.res156, align 8, !dbg !195
  %tag157 = and i64 %fget155, 255, !dbg !195
  %tag.val160 = call i64 @TokenKind.Plus(), !dbg !195
  %match.cmp161 = icmp eq i64 %tag157, %tag.val160, !dbg !195
  br i1 %match.cmp161, label %match.arm159, label %match.next162, !dbg !195

match.end158:                                     ; No predecessors!
  %match.val833 = load i64, ptr %match.res156, align 8, !dbg !196
  %ctx834 = load i64, ptr %ctx, align 8, !dbg !197
  %a.ptr835 = inttoptr i64 %ctx834 to ptr, !dbg !197
  %call836 = call i64 @codegen_target_ty_size(ptr %a.ptr835), !dbg !197
  %call837 = call i64 @LLVMConstInt(i64 %call836, i64 0, i64 0), !dbg !197
  ret i64 %call837, !dbg !197

match.arm159:                                     ; preds = %merge148
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !195
  %e164 = load i64, ptr %e, align 8, !dbg !195
  %xm.ptr165 = inttoptr i64 %e164 to ptr, !dbg !195
  %fget166 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr165), !dbg !195
  %a.ptr167 = inttoptr i64 %ctx163 to ptr, !dbg !195
  %a.ptr168 = inttoptr i64 %fget166 to ptr, !dbg !195
  %call169 = call i1 @expr_is_string(ptr %a.ptr167, ptr %a.ptr168), !dbg !195
  %p.nat = zext i1 %call169 to i64, !dbg !195
  %or.l = trunc i64 %p.nat to i1, !dbg !195
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !195

match.next162:                                    ; preds = %merge148
  %tag.val213 = call i64 @TokenKind.Minus(), !dbg !198
  %match.cmp214 = icmp eq i64 %tag157, %tag.val213, !dbg !198
  br i1 %match.cmp214, label %match.arm212, label %match.next215, !dbg !198

or.rhs:                                           ; preds = %match.arm159
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !195
  %e171 = load i64, ptr %e, align 8, !dbg !195
  %xm.ptr172 = inttoptr i64 %e171 to ptr, !dbg !195
  %fget173 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr172), !dbg !195
  %a.ptr174 = inttoptr i64 %ctx170 to ptr, !dbg !195
  %a.ptr175 = inttoptr i64 %fget173 to ptr, !dbg !195
  %call176 = call i1 @expr_is_string(ptr %a.ptr174, ptr %a.ptr175), !dbg !195
  %p.nat177 = zext i1 %call176 to i64, !dbg !195
  br label %or.merge, !dbg !195

or.merge:                                         ; preds = %or.rhs, %match.arm159
  %or = phi i64 [ 1, %match.arm159 ], [ %p.nat177, %or.rhs ], !dbg !195
  %cond178 = trunc i64 %or to i1, !dbg !195
  br i1 %cond178, label %then179, label %else180, !dbg !195

then179:                                          ; preds = %or.merge
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !199
  %call183 = call i64 @interp_concat(i64 %ctx182, i64 %call123, i64 %call131), !dbg !199
  ret i64 %call183, !dbg !199

else180:                                          ; preds = %or.merge
  br label %merge181, !dbg !199

merge181:                                         ; preds = %else180
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !199
  %e185 = load i64, ptr %e, align 8, !dbg !199
  %xm.ptr186 = inttoptr i64 %e185 to ptr, !dbg !199
  %fget187 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr186), !dbg !199
  %a.ptr188 = inttoptr i64 %ctx184 to ptr, !dbg !199
  %a.ptr189 = inttoptr i64 %fget187 to ptr, !dbg !199
  %call190 = call i1 @expr_is_float(ptr %a.ptr188, ptr %a.ptr189), !dbg !199
  %p.nat191 = zext i1 %call190 to i64, !dbg !199
  %or.l192 = trunc i64 %p.nat191 to i1, !dbg !199
  br i1 %or.l192, label %or.merge194, label %or.rhs193, !dbg !199

or.rhs193:                                        ; preds = %merge181
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !199
  %e196 = load i64, ptr %e, align 8, !dbg !199
  %xm.ptr197 = inttoptr i64 %e196 to ptr, !dbg !199
  %fget198 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr197), !dbg !199
  %a.ptr199 = inttoptr i64 %ctx195 to ptr, !dbg !199
  %a.ptr200 = inttoptr i64 %fget198 to ptr, !dbg !199
  %call201 = call i1 @expr_is_float(ptr %a.ptr199, ptr %a.ptr200), !dbg !199
  %p.nat202 = zext i1 %call201 to i64, !dbg !199
  br label %or.merge194, !dbg !199

or.merge194:                                      ; preds = %or.rhs193, %merge181
  %or203 = phi i64 [ 1, %merge181 ], [ %p.nat202, %or.rhs193 ], !dbg !199
  %cond204 = trunc i64 %or203 to i1, !dbg !199
  br i1 %cond204, label %then205, label %else206, !dbg !199

then205:                                          ; preds = %or.merge194
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !200
  %a.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !200
  %call210 = call i64 @float_binop(ptr %a.ptr209, i64 %call123, i64 %call131, i64 0), !dbg !200
  ret i64 %call210, !dbg !200

else206:                                          ; preds = %or.merge194
  br label %merge207, !dbg !200

merge207:                                         ; preds = %else206
  %call211 = call i64 @LLVMBuildAdd(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !198
  ret i64 %call211, !dbg !198

match.arm212:                                     ; preds = %match.next162
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !198
  %e217 = load i64, ptr %e, align 8, !dbg !198
  %xm.ptr218 = inttoptr i64 %e217 to ptr, !dbg !198
  %fget219 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr218), !dbg !198
  %a.ptr220 = inttoptr i64 %ctx216 to ptr, !dbg !198
  %a.ptr221 = inttoptr i64 %fget219 to ptr, !dbg !198
  %call222 = call i1 @expr_is_float(ptr %a.ptr220, ptr %a.ptr221), !dbg !198
  %p.nat223 = zext i1 %call222 to i64, !dbg !198
  %or.l224 = trunc i64 %p.nat223 to i1, !dbg !198
  br i1 %or.l224, label %or.merge226, label %or.rhs225, !dbg !198

match.next215:                                    ; preds = %match.next162
  %tag.val245 = call i64 @TokenKind.Star(), !dbg !201
  %match.cmp246 = icmp eq i64 %tag157, %tag.val245, !dbg !201
  br i1 %match.cmp246, label %match.arm244, label %match.next247, !dbg !201

or.rhs225:                                        ; preds = %match.arm212
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !198
  %e228 = load i64, ptr %e, align 8, !dbg !198
  %xm.ptr229 = inttoptr i64 %e228 to ptr, !dbg !198
  %fget230 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr229), !dbg !198
  %a.ptr231 = inttoptr i64 %ctx227 to ptr, !dbg !198
  %a.ptr232 = inttoptr i64 %fget230 to ptr, !dbg !198
  %call233 = call i1 @expr_is_float(ptr %a.ptr231, ptr %a.ptr232), !dbg !198
  %p.nat234 = zext i1 %call233 to i64, !dbg !198
  br label %or.merge226, !dbg !198

or.merge226:                                      ; preds = %or.rhs225, %match.arm212
  %or235 = phi i64 [ 1, %match.arm212 ], [ %p.nat234, %or.rhs225 ], !dbg !198
  %cond236 = trunc i64 %or235 to i1, !dbg !198
  br i1 %cond236, label %then237, label %else238, !dbg !198

then237:                                          ; preds = %or.merge226
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !202
  %a.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !202
  %call242 = call i64 @float_binop(ptr %a.ptr241, i64 %call123, i64 %call131, i64 1), !dbg !202
  ret i64 %call242, !dbg !202

else238:                                          ; preds = %or.merge226
  br label %merge239, !dbg !202

merge239:                                         ; preds = %else238
  %call243 = call i64 @LLVMBuildSub(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !201
  ret i64 %call243, !dbg !201

match.arm244:                                     ; preds = %match.next215
  %ctx248 = load i64, ptr %ctx, align 8, !dbg !201
  %e249 = load i64, ptr %e, align 8, !dbg !201
  %xm.ptr250 = inttoptr i64 %e249 to ptr, !dbg !201
  %fget251 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr250), !dbg !201
  %a.ptr252 = inttoptr i64 %ctx248 to ptr, !dbg !201
  %a.ptr253 = inttoptr i64 %fget251 to ptr, !dbg !201
  %call254 = call i1 @expr_is_float(ptr %a.ptr252, ptr %a.ptr253), !dbg !201
  %p.nat255 = zext i1 %call254 to i64, !dbg !201
  %or.l256 = trunc i64 %p.nat255 to i1, !dbg !201
  br i1 %or.l256, label %or.merge258, label %or.rhs257, !dbg !201

match.next247:                                    ; preds = %match.next215
  %tag.val277 = call i64 @TokenKind.Slash(), !dbg !203
  %match.cmp278 = icmp eq i64 %tag157, %tag.val277, !dbg !203
  br i1 %match.cmp278, label %match.arm276, label %match.next279, !dbg !203

or.rhs257:                                        ; preds = %match.arm244
  %ctx259 = load i64, ptr %ctx, align 8, !dbg !201
  %e260 = load i64, ptr %e, align 8, !dbg !201
  %xm.ptr261 = inttoptr i64 %e260 to ptr, !dbg !201
  %fget262 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr261), !dbg !201
  %a.ptr263 = inttoptr i64 %ctx259 to ptr, !dbg !201
  %a.ptr264 = inttoptr i64 %fget262 to ptr, !dbg !201
  %call265 = call i1 @expr_is_float(ptr %a.ptr263, ptr %a.ptr264), !dbg !201
  %p.nat266 = zext i1 %call265 to i64, !dbg !201
  br label %or.merge258, !dbg !201

or.merge258:                                      ; preds = %or.rhs257, %match.arm244
  %or267 = phi i64 [ 1, %match.arm244 ], [ %p.nat266, %or.rhs257 ], !dbg !201
  %cond268 = trunc i64 %or267 to i1, !dbg !201
  br i1 %cond268, label %then269, label %else270, !dbg !201

then269:                                          ; preds = %or.merge258
  %ctx272 = load i64, ptr %ctx, align 8, !dbg !204
  %a.ptr273 = inttoptr i64 %ctx272 to ptr, !dbg !204
  %call274 = call i64 @float_binop(ptr %a.ptr273, i64 %call123, i64 %call131, i64 2), !dbg !204
  ret i64 %call274, !dbg !204

else270:                                          ; preds = %or.merge258
  br label %merge271, !dbg !204

merge271:                                         ; preds = %else270
  %call275 = call i64 @LLVMBuildMul(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !203
  ret i64 %call275, !dbg !203

match.arm276:                                     ; preds = %match.next247
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !203
  %e281 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr282 = inttoptr i64 %e281 to ptr, !dbg !203
  %fget283 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr282), !dbg !203
  %a.ptr284 = inttoptr i64 %ctx280 to ptr, !dbg !203
  %a.ptr285 = inttoptr i64 %fget283 to ptr, !dbg !203
  %call286 = call i1 @expr_is_float(ptr %a.ptr284, ptr %a.ptr285), !dbg !203
  %p.nat287 = zext i1 %call286 to i64, !dbg !203
  %or.l288 = trunc i64 %p.nat287 to i1, !dbg !203
  br i1 %or.l288, label %or.merge290, label %or.rhs289, !dbg !203

match.next279:                                    ; preds = %match.next247
  %tag.val309 = call i64 @TokenKind.Percent(), !dbg !205
  %match.cmp310 = icmp eq i64 %tag157, %tag.val309, !dbg !205
  br i1 %match.cmp310, label %match.arm308, label %match.next311, !dbg !205

or.rhs289:                                        ; preds = %match.arm276
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !203
  %e292 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr293 = inttoptr i64 %e292 to ptr, !dbg !203
  %fget294 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr293), !dbg !203
  %a.ptr295 = inttoptr i64 %ctx291 to ptr, !dbg !203
  %a.ptr296 = inttoptr i64 %fget294 to ptr, !dbg !203
  %call297 = call i1 @expr_is_float(ptr %a.ptr295, ptr %a.ptr296), !dbg !203
  %p.nat298 = zext i1 %call297 to i64, !dbg !203
  br label %or.merge290, !dbg !203

or.merge290:                                      ; preds = %or.rhs289, %match.arm276
  %or299 = phi i64 [ 1, %match.arm276 ], [ %p.nat298, %or.rhs289 ], !dbg !203
  %cond300 = trunc i64 %or299 to i1, !dbg !203
  br i1 %cond300, label %then301, label %else302, !dbg !203

then301:                                          ; preds = %or.merge290
  %ctx304 = load i64, ptr %ctx, align 8, !dbg !206
  %a.ptr305 = inttoptr i64 %ctx304 to ptr, !dbg !206
  %call306 = call i64 @float_binop(ptr %a.ptr305, i64 %call123, i64 %call131, i64 3), !dbg !206
  ret i64 %call306, !dbg !206

else302:                                          ; preds = %or.merge290
  br label %merge303, !dbg !206

merge303:                                         ; preds = %else302
  %call307 = call i64 @LLVMBuildSDiv(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !205
  ret i64 %call307, !dbg !205

match.arm308:                                     ; preds = %match.next279
  %call312 = call i64 @LLVMBuildSRem(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !207
  ret i64 %call312, !dbg !207

match.next311:                                    ; preds = %match.next279
  %tag.val314 = call i64 @TokenKind.Amp(), !dbg !207
  %match.cmp315 = icmp eq i64 %tag157, %tag.val314, !dbg !207
  br i1 %match.cmp315, label %match.arm313, label %match.next316, !dbg !207

match.arm313:                                     ; preds = %match.next311
  %call317 = call i64 @LLVMBuildAnd(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !208
  ret i64 %call317, !dbg !208

match.next316:                                    ; preds = %match.next311
  %tag.val319 = call i64 @TokenKind.Pipe(), !dbg !208
  %match.cmp320 = icmp eq i64 %tag157, %tag.val319, !dbg !208
  br i1 %match.cmp320, label %match.arm318, label %match.next321, !dbg !208

match.arm318:                                     ; preds = %match.next316
  %call322 = call i64 @LLVMBuildOr(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !209
  ret i64 %call322, !dbg !209

match.next321:                                    ; preds = %match.next316
  %tag.val324 = call i64 @TokenKind.Caret(), !dbg !209
  %match.cmp325 = icmp eq i64 %tag157, %tag.val324, !dbg !209
  br i1 %match.cmp325, label %match.arm323, label %match.next326, !dbg !209

match.arm323:                                     ; preds = %match.next321
  %call327 = call i64 @LLVMBuildXor(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !210
  ret i64 %call327, !dbg !210

match.next326:                                    ; preds = %match.next321
  %tag.val329 = call i64 @TokenKind.Shl(), !dbg !210
  %match.cmp330 = icmp eq i64 %tag157, %tag.val329, !dbg !210
  br i1 %match.cmp330, label %match.arm328, label %match.next331, !dbg !210

match.arm328:                                     ; preds = %match.next326
  %call332 = call i64 @LLVMBuildShl(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !211
  ret i64 %call332, !dbg !211

match.next331:                                    ; preds = %match.next326
  %tag.val334 = call i64 @TokenKind.Shr(), !dbg !211
  %match.cmp335 = icmp eq i64 %tag157, %tag.val334, !dbg !211
  br i1 %match.cmp335, label %match.arm333, label %match.next336, !dbg !211

match.arm333:                                     ; preds = %match.next331
  %call337 = call i64 @LLVMBuildAShr(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !212
  ret i64 %call337, !dbg !212

match.next336:                                    ; preds = %match.next331
  %tag.val339 = call i64 @TokenKind.Eq(), !dbg !212
  %match.cmp340 = icmp eq i64 %tag157, %tag.val339, !dbg !212
  br i1 %match.cmp340, label %match.arm338, label %match.next341, !dbg !212

match.arm338:                                     ; preds = %match.next336
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !212
  %e343 = load i64, ptr %e, align 8, !dbg !212
  %xm.ptr344 = inttoptr i64 %e343 to ptr, !dbg !212
  %fget345 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr344), !dbg !212
  %a.ptr346 = inttoptr i64 %ctx342 to ptr, !dbg !212
  %a.ptr347 = inttoptr i64 %fget345 to ptr, !dbg !212
  %call348 = call i1 @expr_is_string(ptr %a.ptr346, ptr %a.ptr347), !dbg !212
  %p.nat349 = zext i1 %call348 to i64, !dbg !212
  %cond350 = trunc i64 %p.nat349 to i1, !dbg !212
  br i1 %cond350, label %then351, label %else352, !dbg !212

match.next341:                                    ; preds = %match.next336
  %tag.val485 = call i64 @TokenKind.NotEq(), !dbg !213
  %match.cmp486 = icmp eq i64 %tag157, %tag.val485, !dbg !213
  br i1 %match.cmp486, label %match.arm484, label %match.next487, !dbg !213

then351:                                          ; preds = %match.arm338
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !214
  %call355 = call i64 @get_or_declare_fn(i64 %ctx354, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 2), !dbg !214
  %seq_fn = alloca i64, align 8, !dbg !214
  store i64 %call355, ptr %seq_fn, align 8, !dbg !214
    #dbg_declare(ptr %seq_fn, !101, !DIExpression(), !215)
  %seq_args = alloca i64, align 8, !dbg !216
  %call356 = call i64 @List.new(), !dbg !216
  store i64 %call356, ptr %seq_args, align 8, !dbg !216
    #dbg_declare(ptr %seq_args, !102, !DIExpression(), !217)
  %seq_args357 = load i64, ptr %seq_args, align 8, !dbg !216
  %call358 = call i64 @List.push(i64 %seq_args357, i64 %call123), !dbg !216
  %seq_args359 = load i64, ptr %seq_args, align 8, !dbg !216
  %call360 = call i64 @List.push(i64 %seq_args359, i64 %call131), !dbg !216
  %call361 = call i64 @abi_is_typed(), !dbg !216
  %ne = icmp ne i64 %call361, 0, !dbg !216
  %ne.i64 = zext i1 %ne to i64, !dbg !216
  %cond362 = trunc i64 %ne.i64 to i1, !dbg !216
  br i1 %cond362, label %then363, label %else364, !dbg !216

else352:                                          ; preds = %match.arm338
  br label %merge353, !dbg !218

merge353:                                         ; preds = %else352
  %ctx394 = load i64, ptr %ctx, align 8, !dbg !218
  %e395 = load i64, ptr %e, align 8, !dbg !218
  %xm.ptr396 = inttoptr i64 %e395 to ptr, !dbg !218
  %fget397 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr396), !dbg !218
  %a.ptr398 = inttoptr i64 %ctx394 to ptr, !dbg !218
  %a.ptr399 = inttoptr i64 %fget397 to ptr, !dbg !218
  %call400 = call i1 @expr_is_string(ptr %a.ptr398, ptr %a.ptr399), !dbg !218
  %p.nat401 = zext i1 %call400 to i64, !dbg !218
  %cond402 = trunc i64 %p.nat401 to i1, !dbg !218
  br i1 %cond402, label %then403, label %else404, !dbg !218

then363:                                          ; preds = %then351
  %seq_ptypes = alloca i64, align 8, !dbg !219
  %call366 = call i64 @List.new(), !dbg !219
  store i64 %call366, ptr %seq_ptypes, align 8, !dbg !219
    #dbg_declare(ptr %seq_ptypes, !103, !DIExpression(), !220)
  %seq_ptypes367 = load i64, ptr %seq_ptypes, align 8, !dbg !219
  %ctx368 = load i64, ptr %ctx, align 8, !dbg !219
  %xm.ptr369 = inttoptr i64 %ctx368 to ptr, !dbg !219
  %fget370 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr369), !dbg !219
  %call371 = call i64 @List.push(i64 %seq_ptypes367, i64 %fget370), !dbg !219
  %seq_ptypes372 = load i64, ptr %seq_ptypes, align 8, !dbg !219
  %ctx373 = load i64, ptr %ctx, align 8, !dbg !219
  %xm.ptr374 = inttoptr i64 %ctx373 to ptr, !dbg !219
  %fget375 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr374), !dbg !219
  %call376 = call i64 @List.push(i64 %seq_ptypes372, i64 %fget375), !dbg !219
  %ctx377 = load i64, ptr %ctx, align 8, !dbg !221
  %a.ptr378 = inttoptr i64 %ctx377 to ptr, !dbg !221
  %call379 = call i64 @codegen_target_ty_size(ptr %a.ptr378), !dbg !221
  %seq_ptypes380 = load i64, ptr %seq_ptypes, align 8, !dbg !221
  %call381 = call i64 @vela_make_fn_type_typed(i64 %call379, i64 %seq_ptypes380, i64 0), !dbg !221
  %seq_ty = alloca i64, align 8, !dbg !221
  store i64 %call381, ptr %seq_ty, align 8, !dbg !221
    #dbg_declare(ptr %seq_ty, !104, !DIExpression(), !222)
  %seq_args382 = load i64, ptr %seq_args, align 8, !dbg !223
  %call383 = call i64 @vela_build_call(i64 %fget, i64 %call381, i64 %call355, i64 %seq_args382, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !223
  ret i64 %call383, !dbg !223

else364:                                          ; preds = %then351
  br label %merge365, !dbg !223

merge365:                                         ; preds = %else364
  %ctx384 = load i64, ptr %ctx, align 8, !dbg !224
  %a.ptr385 = inttoptr i64 %ctx384 to ptr, !dbg !224
  %call386 = call i64 @codegen_target_ty_size(ptr %a.ptr385), !dbg !224
  %ctx387 = load i64, ptr %ctx, align 8, !dbg !224
  %a.ptr388 = inttoptr i64 %ctx387 to ptr, !dbg !224
  %call389 = call i64 @codegen_target_ty_size(ptr %a.ptr388), !dbg !224
  %call390 = call i64 @vela_make_fn_type_i64(i64 %call386, i64 %call389, i64 2, i64 0), !dbg !224
  %seq_ty391 = alloca i64, align 8, !dbg !224
  store i64 %call390, ptr %seq_ty391, align 8, !dbg !224
    #dbg_declare(ptr %seq_ty391, !105, !DIExpression(), !225)
  %seq_args392 = load i64, ptr %seq_args, align 8, !dbg !218
  %call393 = call i64 @vela_build_call(i64 %fget, i64 %call390, i64 %call355, i64 %seq_args392, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !218
  ret i64 %call393, !dbg !218

then403:                                          ; preds = %merge353
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !226
  %call407 = call i64 @get_or_declare_fn(i64 %ctx406, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 2), !dbg !226
  %seq_fn408 = alloca i64, align 8, !dbg !226
  store i64 %call407, ptr %seq_fn408, align 8, !dbg !226
    #dbg_declare(ptr %seq_fn408, !106, !DIExpression(), !227)
  %seq_args409 = alloca i64, align 8, !dbg !228
  %call410 = call i64 @List.new(), !dbg !228
  store i64 %call410, ptr %seq_args409, align 8, !dbg !228
    #dbg_declare(ptr %seq_args409, !107, !DIExpression(), !229)
  %seq_args411 = load i64, ptr %seq_args409, align 8, !dbg !228
  %call412 = call i64 @List.push(i64 %seq_args411, i64 %call123), !dbg !228
  %seq_args413 = load i64, ptr %seq_args409, align 8, !dbg !228
  %call414 = call i64 @List.push(i64 %seq_args413, i64 %call131), !dbg !228
  %call415 = call i64 @abi_is_typed(), !dbg !228
  %ne416 = icmp ne i64 %call415, 0, !dbg !228
  %ne.i64417 = zext i1 %ne416 to i64, !dbg !228
  %cond418 = trunc i64 %ne.i64417 to i1, !dbg !228
  br i1 %cond418, label %then419, label %else420, !dbg !228

else404:                                          ; preds = %merge353
  br label %merge405, !dbg !230

merge405:                                         ; preds = %else404
  %ctx452 = load i64, ptr %ctx, align 8, !dbg !230
  %e453 = load i64, ptr %e, align 8, !dbg !230
  %xm.ptr454 = inttoptr i64 %e453 to ptr, !dbg !230
  %fget455 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr454), !dbg !230
  %a.ptr456 = inttoptr i64 %ctx452 to ptr, !dbg !230
  %a.ptr457 = inttoptr i64 %fget455 to ptr, !dbg !230
  %call458 = call i1 @expr_is_float(ptr %a.ptr456, ptr %a.ptr457), !dbg !230
  %p.nat459 = zext i1 %call458 to i64, !dbg !230
  %or.l460 = trunc i64 %p.nat459 to i1, !dbg !230
  br i1 %or.l460, label %or.merge462, label %or.rhs461, !dbg !230

then419:                                          ; preds = %then403
  %seq_ptypes422 = alloca i64, align 8, !dbg !231
  %call423 = call i64 @List.new(), !dbg !231
  store i64 %call423, ptr %seq_ptypes422, align 8, !dbg !231
    #dbg_declare(ptr %seq_ptypes422, !108, !DIExpression(), !232)
  %seq_ptypes424 = load i64, ptr %seq_ptypes422, align 8, !dbg !231
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !231
  %xm.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !231
  %fget427 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr426), !dbg !231
  %call428 = call i64 @List.push(i64 %seq_ptypes424, i64 %fget427), !dbg !231
  %seq_ptypes429 = load i64, ptr %seq_ptypes422, align 8, !dbg !231
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !231
  %xm.ptr431 = inttoptr i64 %ctx430 to ptr, !dbg !231
  %fget432 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr431), !dbg !231
  %call433 = call i64 @List.push(i64 %seq_ptypes429, i64 %fget432), !dbg !231
  %ctx434 = load i64, ptr %ctx, align 8, !dbg !233
  %a.ptr435 = inttoptr i64 %ctx434 to ptr, !dbg !233
  %call436 = call i64 @codegen_target_ty_size(ptr %a.ptr435), !dbg !233
  %seq_ptypes437 = load i64, ptr %seq_ptypes422, align 8, !dbg !233
  %call438 = call i64 @vela_make_fn_type_typed(i64 %call436, i64 %seq_ptypes437, i64 0), !dbg !233
  %seq_ty439 = alloca i64, align 8, !dbg !233
  store i64 %call438, ptr %seq_ty439, align 8, !dbg !233
    #dbg_declare(ptr %seq_ty439, !109, !DIExpression(), !234)
  %seq_args440 = load i64, ptr %seq_args409, align 8, !dbg !235
  %call441 = call i64 @vela_build_call(i64 %fget, i64 %call438, i64 %call407, i64 %seq_args440, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !235
  ret i64 %call441, !dbg !235

else420:                                          ; preds = %then403
  br label %merge421, !dbg !235

merge421:                                         ; preds = %else420
  %ctx442 = load i64, ptr %ctx, align 8, !dbg !236
  %a.ptr443 = inttoptr i64 %ctx442 to ptr, !dbg !236
  %call444 = call i64 @codegen_target_ty_size(ptr %a.ptr443), !dbg !236
  %ctx445 = load i64, ptr %ctx, align 8, !dbg !236
  %a.ptr446 = inttoptr i64 %ctx445 to ptr, !dbg !236
  %call447 = call i64 @codegen_target_ty_size(ptr %a.ptr446), !dbg !236
  %call448 = call i64 @vela_make_fn_type_i64(i64 %call444, i64 %call447, i64 2, i64 0), !dbg !236
  %seq_ty449 = alloca i64, align 8, !dbg !236
  store i64 %call448, ptr %seq_ty449, align 8, !dbg !236
    #dbg_declare(ptr %seq_ty449, !110, !DIExpression(), !237)
  %seq_args450 = load i64, ptr %seq_args409, align 8, !dbg !230
  %call451 = call i64 @vela_build_call(i64 %fget, i64 %call448, i64 %call407, i64 %seq_args450, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !230
  ret i64 %call451, !dbg !230

or.rhs461:                                        ; preds = %merge405
  %ctx463 = load i64, ptr %ctx, align 8, !dbg !230
  %e464 = load i64, ptr %e, align 8, !dbg !230
  %xm.ptr465 = inttoptr i64 %e464 to ptr, !dbg !230
  %fget466 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr465), !dbg !230
  %a.ptr467 = inttoptr i64 %ctx463 to ptr, !dbg !230
  %a.ptr468 = inttoptr i64 %fget466 to ptr, !dbg !230
  %call469 = call i1 @expr_is_float(ptr %a.ptr467, ptr %a.ptr468), !dbg !230
  %p.nat470 = zext i1 %call469 to i64, !dbg !230
  br label %or.merge462, !dbg !230

or.merge462:                                      ; preds = %or.rhs461, %merge405
  %or471 = phi i64 [ 1, %merge405 ], [ %p.nat470, %or.rhs461 ], !dbg !230
  %cond472 = trunc i64 %or471 to i1, !dbg !230
  br i1 %cond472, label %then473, label %else474, !dbg !230

then473:                                          ; preds = %or.merge462
  %ctx476 = load i64, ptr %ctx, align 8, !dbg !238
  %a.ptr477 = inttoptr i64 %ctx476 to ptr, !dbg !238
  %call478 = call i64 @float_cmp(ptr %a.ptr477, i64 %call123, i64 %call131, i64 1), !dbg !238
  ret i64 %call478, !dbg !238

else474:                                          ; preds = %or.merge462
  br label %merge475, !dbg !238

merge475:                                         ; preds = %else474
  %call479 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !239
  %cmp = alloca i64, align 8, !dbg !239
  store i64 %call479, ptr %cmp, align 8, !dbg !239
    #dbg_declare(ptr %cmp, !111, !DIExpression(), !240)
  %ctx480 = load i64, ptr %ctx, align 8, !dbg !213
  %a.ptr481 = inttoptr i64 %ctx480 to ptr, !dbg !213
  %call482 = call i64 @codegen_target_ty_size(ptr %a.ptr481), !dbg !213
  %call483 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call479, i64 %call482, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !213
  ret i64 %call483, !dbg !213

match.arm484:                                     ; preds = %match.next341
  %ctx488 = load i64, ptr %ctx, align 8, !dbg !213
  %e489 = load i64, ptr %e, align 8, !dbg !213
  %xm.ptr490 = inttoptr i64 %e489 to ptr, !dbg !213
  %fget491 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr490), !dbg !213
  %a.ptr492 = inttoptr i64 %ctx488 to ptr, !dbg !213
  %a.ptr493 = inttoptr i64 %fget491 to ptr, !dbg !213
  %call494 = call i1 @expr_is_string(ptr %a.ptr492, ptr %a.ptr493), !dbg !213
  %p.nat495 = zext i1 %call494 to i64, !dbg !213
  %cond496 = trunc i64 %p.nat495 to i1, !dbg !213
  br i1 %cond496, label %then497, label %else498, !dbg !213

match.next487:                                    ; preds = %match.next341
  %tag.val679 = call i64 @TokenKind.Lt(), !dbg !241
  %match.cmp680 = icmp eq i64 %tag157, %tag.val679, !dbg !241
  br i1 %match.cmp680, label %match.arm678, label %match.next681, !dbg !241

then497:                                          ; preds = %match.arm484
  %ctx500 = load i64, ptr %ctx, align 8, !dbg !242
  %call501 = call i64 @get_or_declare_fn(i64 %ctx500, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 2), !dbg !242
  %sne_fn = alloca i64, align 8, !dbg !242
  store i64 %call501, ptr %sne_fn, align 8, !dbg !242
    #dbg_declare(ptr %sne_fn, !112, !DIExpression(), !243)
  %sne_args = alloca i64, align 8, !dbg !244
  %call502 = call i64 @List.new(), !dbg !244
  store i64 %call502, ptr %sne_args, align 8, !dbg !244
    #dbg_declare(ptr %sne_args, !113, !DIExpression(), !245)
  %sne_args503 = load i64, ptr %sne_args, align 8, !dbg !244
  %call504 = call i64 @List.push(i64 %sne_args503, i64 %call123), !dbg !244
  %sne_args505 = load i64, ptr %sne_args, align 8, !dbg !244
  %call506 = call i64 @List.push(i64 %sne_args505, i64 %call131), !dbg !244
  %call507 = call i64 @abi_is_typed(), !dbg !244
  %ne508 = icmp ne i64 %call507, 0, !dbg !244
  %ne.i64509 = zext i1 %ne508 to i64, !dbg !244
  %cond510 = trunc i64 %ne.i64509 to i1, !dbg !244
  br i1 %cond510, label %then511, label %else512, !dbg !244

else498:                                          ; preds = %match.arm484
  br label %merge499, !dbg !246

merge499:                                         ; preds = %else498
  %ctx563 = load i64, ptr %ctx, align 8, !dbg !246
  %e564 = load i64, ptr %e, align 8, !dbg !246
  %xm.ptr565 = inttoptr i64 %e564 to ptr, !dbg !246
  %fget566 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr565), !dbg !246
  %a.ptr567 = inttoptr i64 %ctx563 to ptr, !dbg !246
  %a.ptr568 = inttoptr i64 %fget566 to ptr, !dbg !246
  %call569 = call i1 @expr_is_string(ptr %a.ptr567, ptr %a.ptr568), !dbg !246
  %p.nat570 = zext i1 %call569 to i64, !dbg !246
  %cond571 = trunc i64 %p.nat570 to i1, !dbg !246
  br i1 %cond571, label %then572, label %else573, !dbg !246

then511:                                          ; preds = %then497
  %sne_ptypes = alloca i64, align 8, !dbg !247
  %call514 = call i64 @List.new(), !dbg !247
  store i64 %call514, ptr %sne_ptypes, align 8, !dbg !247
    #dbg_declare(ptr %sne_ptypes, !114, !DIExpression(), !248)
  %sne_ptypes515 = load i64, ptr %sne_ptypes, align 8, !dbg !247
  %ctx516 = load i64, ptr %ctx, align 8, !dbg !247
  %xm.ptr517 = inttoptr i64 %ctx516 to ptr, !dbg !247
  %fget518 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr517), !dbg !247
  %call519 = call i64 @List.push(i64 %sne_ptypes515, i64 %fget518), !dbg !247
  %sne_ptypes520 = load i64, ptr %sne_ptypes, align 8, !dbg !247
  %ctx521 = load i64, ptr %ctx, align 8, !dbg !247
  %xm.ptr522 = inttoptr i64 %ctx521 to ptr, !dbg !247
  %fget523 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr522), !dbg !247
  %call524 = call i64 @List.push(i64 %sne_ptypes520, i64 %fget523), !dbg !247
  %ctx525 = load i64, ptr %ctx, align 8, !dbg !249
  %a.ptr526 = inttoptr i64 %ctx525 to ptr, !dbg !249
  %call527 = call i64 @codegen_target_ty_size(ptr %a.ptr526), !dbg !249
  %sne_ptypes528 = load i64, ptr %sne_ptypes, align 8, !dbg !249
  %call529 = call i64 @vela_make_fn_type_typed(i64 %call527, i64 %sne_ptypes528, i64 0), !dbg !249
  %sne_ty = alloca i64, align 8, !dbg !249
  store i64 %call529, ptr %sne_ty, align 8, !dbg !249
    #dbg_declare(ptr %sne_ty, !115, !DIExpression(), !250)
  %sne_args530 = load i64, ptr %sne_args, align 8, !dbg !251
  %call531 = call i64 @vela_build_call(i64 %fget, i64 %call529, i64 %call501, i64 %sne_args530, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !251
  %eq_result = alloca i64, align 8, !dbg !251
  store i64 %call531, ptr %eq_result, align 8, !dbg !251
    #dbg_declare(ptr %eq_result, !116, !DIExpression(), !252)
  %ctx532 = load i64, ptr %ctx, align 8, !dbg !253
  %a.ptr533 = inttoptr i64 %ctx532 to ptr, !dbg !253
  %call534 = call i64 @codegen_target_ty_size(ptr %a.ptr533), !dbg !253
  %call535 = call i64 @LLVMConstInt(i64 %call534, i64 0, i64 0), !dbg !253
  %zero = alloca i64, align 8, !dbg !253
  store i64 %call535, ptr %zero, align 8, !dbg !253
    #dbg_declare(ptr %zero, !117, !DIExpression(), !254)
  %call536 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call531, i64 %call535, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !255
  %neq = alloca i64, align 8, !dbg !255
  store i64 %call536, ptr %neq, align 8, !dbg !255
    #dbg_declare(ptr %neq, !118, !DIExpression(), !256)
  %ctx537 = load i64, ptr %ctx, align 8, !dbg !257
  %a.ptr538 = inttoptr i64 %ctx537 to ptr, !dbg !257
  %call539 = call i64 @codegen_target_ty_size(ptr %a.ptr538), !dbg !257
  %call540 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call536, i64 %call539, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !257
  ret i64 %call540, !dbg !257

else512:                                          ; preds = %then497
  br label %merge513, !dbg !257

merge513:                                         ; preds = %else512
  %ctx541 = load i64, ptr %ctx, align 8, !dbg !258
  %a.ptr542 = inttoptr i64 %ctx541 to ptr, !dbg !258
  %call543 = call i64 @codegen_target_ty_size(ptr %a.ptr542), !dbg !258
  %ctx544 = load i64, ptr %ctx, align 8, !dbg !258
  %a.ptr545 = inttoptr i64 %ctx544 to ptr, !dbg !258
  %call546 = call i64 @codegen_target_ty_size(ptr %a.ptr545), !dbg !258
  %call547 = call i64 @vela_make_fn_type_i64(i64 %call543, i64 %call546, i64 2, i64 0), !dbg !258
  %sne_ty548 = alloca i64, align 8, !dbg !258
  store i64 %call547, ptr %sne_ty548, align 8, !dbg !258
    #dbg_declare(ptr %sne_ty548, !119, !DIExpression(), !259)
  %sne_args549 = load i64, ptr %sne_args, align 8, !dbg !260
  %call550 = call i64 @vela_build_call(i64 %fget, i64 %call547, i64 %call501, i64 %sne_args549, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !260
  %eq_result551 = alloca i64, align 8, !dbg !260
  store i64 %call550, ptr %eq_result551, align 8, !dbg !260
    #dbg_declare(ptr %eq_result551, !120, !DIExpression(), !261)
  %ctx552 = load i64, ptr %ctx, align 8, !dbg !262
  %a.ptr553 = inttoptr i64 %ctx552 to ptr, !dbg !262
  %call554 = call i64 @codegen_target_ty_size(ptr %a.ptr553), !dbg !262
  %call555 = call i64 @LLVMConstInt(i64 %call554, i64 0, i64 0), !dbg !262
  %zero556 = alloca i64, align 8, !dbg !262
  store i64 %call555, ptr %zero556, align 8, !dbg !262
    #dbg_declare(ptr %zero556, !121, !DIExpression(), !263)
  %call557 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call550, i64 %call555, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !264
  %neq558 = alloca i64, align 8, !dbg !264
  store i64 %call557, ptr %neq558, align 8, !dbg !264
    #dbg_declare(ptr %neq558, !122, !DIExpression(), !265)
  %ctx559 = load i64, ptr %ctx, align 8, !dbg !246
  %a.ptr560 = inttoptr i64 %ctx559 to ptr, !dbg !246
  %call561 = call i64 @codegen_target_ty_size(ptr %a.ptr560), !dbg !246
  %call562 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call557, i64 %call561, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !246
  ret i64 %call562, !dbg !246

then572:                                          ; preds = %merge499
  %ctx575 = load i64, ptr %ctx, align 8, !dbg !266
  %call576 = call i64 @get_or_declare_fn(i64 %ctx575, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 2), !dbg !266
  %sne_fn577 = alloca i64, align 8, !dbg !266
  store i64 %call576, ptr %sne_fn577, align 8, !dbg !266
    #dbg_declare(ptr %sne_fn577, !123, !DIExpression(), !267)
  %sne_args578 = alloca i64, align 8, !dbg !268
  %call579 = call i64 @List.new(), !dbg !268
  store i64 %call579, ptr %sne_args578, align 8, !dbg !268
    #dbg_declare(ptr %sne_args578, !124, !DIExpression(), !269)
  %sne_args580 = load i64, ptr %sne_args578, align 8, !dbg !268
  %call581 = call i64 @List.push(i64 %sne_args580, i64 %call123), !dbg !268
  %sne_args582 = load i64, ptr %sne_args578, align 8, !dbg !268
  %call583 = call i64 @List.push(i64 %sne_args582, i64 %call131), !dbg !268
  %call584 = call i64 @abi_is_typed(), !dbg !268
  %ne585 = icmp ne i64 %call584, 0, !dbg !268
  %ne.i64586 = zext i1 %ne585 to i64, !dbg !268
  %cond587 = trunc i64 %ne.i64586 to i1, !dbg !268
  br i1 %cond587, label %then588, label %else589, !dbg !268

else573:                                          ; preds = %merge499
  br label %merge574, !dbg !270

merge574:                                         ; preds = %else573
  %ctx645 = load i64, ptr %ctx, align 8, !dbg !270
  %e646 = load i64, ptr %e, align 8, !dbg !270
  %xm.ptr647 = inttoptr i64 %e646 to ptr, !dbg !270
  %fget648 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr647), !dbg !270
  %a.ptr649 = inttoptr i64 %ctx645 to ptr, !dbg !270
  %a.ptr650 = inttoptr i64 %fget648 to ptr, !dbg !270
  %call651 = call i1 @expr_is_float(ptr %a.ptr649, ptr %a.ptr650), !dbg !270
  %p.nat652 = zext i1 %call651 to i64, !dbg !270
  %or.l653 = trunc i64 %p.nat652 to i1, !dbg !270
  br i1 %or.l653, label %or.merge655, label %or.rhs654, !dbg !270

then588:                                          ; preds = %then572
  %sne_ptypes591 = alloca i64, align 8, !dbg !271
  %call592 = call i64 @List.new(), !dbg !271
  store i64 %call592, ptr %sne_ptypes591, align 8, !dbg !271
    #dbg_declare(ptr %sne_ptypes591, !125, !DIExpression(), !272)
  %sne_ptypes593 = load i64, ptr %sne_ptypes591, align 8, !dbg !271
  %ctx594 = load i64, ptr %ctx, align 8, !dbg !271
  %xm.ptr595 = inttoptr i64 %ctx594 to ptr, !dbg !271
  %fget596 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr595), !dbg !271
  %call597 = call i64 @List.push(i64 %sne_ptypes593, i64 %fget596), !dbg !271
  %sne_ptypes598 = load i64, ptr %sne_ptypes591, align 8, !dbg !271
  %ctx599 = load i64, ptr %ctx, align 8, !dbg !271
  %xm.ptr600 = inttoptr i64 %ctx599 to ptr, !dbg !271
  %fget601 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr600), !dbg !271
  %call602 = call i64 @List.push(i64 %sne_ptypes598, i64 %fget601), !dbg !271
  %ctx603 = load i64, ptr %ctx, align 8, !dbg !273
  %a.ptr604 = inttoptr i64 %ctx603 to ptr, !dbg !273
  %call605 = call i64 @codegen_target_ty_size(ptr %a.ptr604), !dbg !273
  %sne_ptypes606 = load i64, ptr %sne_ptypes591, align 8, !dbg !273
  %call607 = call i64 @vela_make_fn_type_typed(i64 %call605, i64 %sne_ptypes606, i64 0), !dbg !273
  %sne_ty608 = alloca i64, align 8, !dbg !273
  store i64 %call607, ptr %sne_ty608, align 8, !dbg !273
    #dbg_declare(ptr %sne_ty608, !126, !DIExpression(), !274)
  %sne_args609 = load i64, ptr %sne_args578, align 8, !dbg !275
  %call610 = call i64 @vela_build_call(i64 %fget, i64 %call607, i64 %call576, i64 %sne_args609, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !275
  %eq_result611 = alloca i64, align 8, !dbg !275
  store i64 %call610, ptr %eq_result611, align 8, !dbg !275
    #dbg_declare(ptr %eq_result611, !127, !DIExpression(), !276)
  %ctx612 = load i64, ptr %ctx, align 8, !dbg !277
  %a.ptr613 = inttoptr i64 %ctx612 to ptr, !dbg !277
  %call614 = call i64 @codegen_target_ty_size(ptr %a.ptr613), !dbg !277
  %call615 = call i64 @LLVMConstInt(i64 %call614, i64 0, i64 0), !dbg !277
  %zero616 = alloca i64, align 8, !dbg !277
  store i64 %call615, ptr %zero616, align 8, !dbg !277
    #dbg_declare(ptr %zero616, !128, !DIExpression(), !278)
  %call617 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call610, i64 %call615, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !279
  %neq618 = alloca i64, align 8, !dbg !279
  store i64 %call617, ptr %neq618, align 8, !dbg !279
    #dbg_declare(ptr %neq618, !129, !DIExpression(), !280)
  %ctx619 = load i64, ptr %ctx, align 8, !dbg !281
  %a.ptr620 = inttoptr i64 %ctx619 to ptr, !dbg !281
  %call621 = call i64 @codegen_target_ty_size(ptr %a.ptr620), !dbg !281
  %call622 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call617, i64 %call621, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !281
  ret i64 %call622, !dbg !281

else589:                                          ; preds = %then572
  br label %merge590, !dbg !281

merge590:                                         ; preds = %else589
  %ctx623 = load i64, ptr %ctx, align 8, !dbg !282
  %a.ptr624 = inttoptr i64 %ctx623 to ptr, !dbg !282
  %call625 = call i64 @codegen_target_ty_size(ptr %a.ptr624), !dbg !282
  %ctx626 = load i64, ptr %ctx, align 8, !dbg !282
  %a.ptr627 = inttoptr i64 %ctx626 to ptr, !dbg !282
  %call628 = call i64 @codegen_target_ty_size(ptr %a.ptr627), !dbg !282
  %call629 = call i64 @vela_make_fn_type_i64(i64 %call625, i64 %call628, i64 2, i64 0), !dbg !282
  %sne_ty630 = alloca i64, align 8, !dbg !282
  store i64 %call629, ptr %sne_ty630, align 8, !dbg !282
    #dbg_declare(ptr %sne_ty630, !130, !DIExpression(), !283)
  %sne_args631 = load i64, ptr %sne_args578, align 8, !dbg !284
  %call632 = call i64 @vela_build_call(i64 %fget, i64 %call629, i64 %call576, i64 %sne_args631, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !284
  %eq_result633 = alloca i64, align 8, !dbg !284
  store i64 %call632, ptr %eq_result633, align 8, !dbg !284
    #dbg_declare(ptr %eq_result633, !131, !DIExpression(), !285)
  %ctx634 = load i64, ptr %ctx, align 8, !dbg !286
  %a.ptr635 = inttoptr i64 %ctx634 to ptr, !dbg !286
  %call636 = call i64 @codegen_target_ty_size(ptr %a.ptr635), !dbg !286
  %call637 = call i64 @LLVMConstInt(i64 %call636, i64 0, i64 0), !dbg !286
  %zero638 = alloca i64, align 8, !dbg !286
  store i64 %call637, ptr %zero638, align 8, !dbg !286
    #dbg_declare(ptr %zero638, !132, !DIExpression(), !287)
  %call639 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call632, i64 %call637, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %neq640 = alloca i64, align 8, !dbg !288
  store i64 %call639, ptr %neq640, align 8, !dbg !288
    #dbg_declare(ptr %neq640, !133, !DIExpression(), !289)
  %ctx641 = load i64, ptr %ctx, align 8, !dbg !270
  %a.ptr642 = inttoptr i64 %ctx641 to ptr, !dbg !270
  %call643 = call i64 @codegen_target_ty_size(ptr %a.ptr642), !dbg !270
  %call644 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call639, i64 %call643, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !270
  ret i64 %call644, !dbg !270

or.rhs654:                                        ; preds = %merge574
  %ctx656 = load i64, ptr %ctx, align 8, !dbg !270
  %e657 = load i64, ptr %e, align 8, !dbg !270
  %xm.ptr658 = inttoptr i64 %e657 to ptr, !dbg !270
  %fget659 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr658), !dbg !270
  %a.ptr660 = inttoptr i64 %ctx656 to ptr, !dbg !270
  %a.ptr661 = inttoptr i64 %fget659 to ptr, !dbg !270
  %call662 = call i1 @expr_is_float(ptr %a.ptr660, ptr %a.ptr661), !dbg !270
  %p.nat663 = zext i1 %call662 to i64, !dbg !270
  br label %or.merge655, !dbg !270

or.merge655:                                      ; preds = %or.rhs654, %merge574
  %or664 = phi i64 [ 1, %merge574 ], [ %p.nat663, %or.rhs654 ], !dbg !270
  %cond665 = trunc i64 %or664 to i1, !dbg !270
  br i1 %cond665, label %then666, label %else667, !dbg !270

then666:                                          ; preds = %or.merge655
  %ctx669 = load i64, ptr %ctx, align 8, !dbg !290
  %a.ptr670 = inttoptr i64 %ctx669 to ptr, !dbg !290
  %call671 = call i64 @float_cmp(ptr %a.ptr670, i64 %call123, i64 %call131, i64 6), !dbg !290
  ret i64 %call671, !dbg !290

else667:                                          ; preds = %or.merge655
  br label %merge668, !dbg !290

merge668:                                         ; preds = %else667
  %call672 = call i64 @LLVMBuildICmp(i64 %fget, i64 33, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !291
  %cmp673 = alloca i64, align 8, !dbg !291
  store i64 %call672, ptr %cmp673, align 8, !dbg !291
    #dbg_declare(ptr %cmp673, !134, !DIExpression(), !292)
  %ctx674 = load i64, ptr %ctx, align 8, !dbg !241
  %a.ptr675 = inttoptr i64 %ctx674 to ptr, !dbg !241
  %call676 = call i64 @codegen_target_ty_size(ptr %a.ptr675), !dbg !241
  %call677 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call672, i64 %call676, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !241
  ret i64 %call677, !dbg !241

match.arm678:                                     ; preds = %match.next487
  %ctx682 = load i64, ptr %ctx, align 8, !dbg !241
  %e683 = load i64, ptr %e, align 8, !dbg !241
  %xm.ptr684 = inttoptr i64 %e683 to ptr, !dbg !241
  %fget685 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr684), !dbg !241
  %a.ptr686 = inttoptr i64 %ctx682 to ptr, !dbg !241
  %a.ptr687 = inttoptr i64 %fget685 to ptr, !dbg !241
  %call688 = call i1 @expr_is_float(ptr %a.ptr686, ptr %a.ptr687), !dbg !241
  %p.nat689 = zext i1 %call688 to i64, !dbg !241
  %or.l690 = trunc i64 %p.nat689 to i1, !dbg !241
  br i1 %or.l690, label %or.merge692, label %or.rhs691, !dbg !241

match.next681:                                    ; preds = %match.next487
  %tag.val716 = call i64 @TokenKind.LtEq(), !dbg !293
  %match.cmp717 = icmp eq i64 %tag157, %tag.val716, !dbg !293
  br i1 %match.cmp717, label %match.arm715, label %match.next718, !dbg !293

or.rhs691:                                        ; preds = %match.arm678
  %ctx693 = load i64, ptr %ctx, align 8, !dbg !241
  %e694 = load i64, ptr %e, align 8, !dbg !241
  %xm.ptr695 = inttoptr i64 %e694 to ptr, !dbg !241
  %fget696 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr695), !dbg !241
  %a.ptr697 = inttoptr i64 %ctx693 to ptr, !dbg !241
  %a.ptr698 = inttoptr i64 %fget696 to ptr, !dbg !241
  %call699 = call i1 @expr_is_float(ptr %a.ptr697, ptr %a.ptr698), !dbg !241
  %p.nat700 = zext i1 %call699 to i64, !dbg !241
  br label %or.merge692, !dbg !241

or.merge692:                                      ; preds = %or.rhs691, %match.arm678
  %or701 = phi i64 [ 1, %match.arm678 ], [ %p.nat700, %or.rhs691 ], !dbg !241
  %cond702 = trunc i64 %or701 to i1, !dbg !241
  br i1 %cond702, label %then703, label %else704, !dbg !241

then703:                                          ; preds = %or.merge692
  %ctx706 = load i64, ptr %ctx, align 8, !dbg !294
  %a.ptr707 = inttoptr i64 %ctx706 to ptr, !dbg !294
  %call708 = call i64 @float_cmp(ptr %a.ptr707, i64 %call123, i64 %call131, i64 4), !dbg !294
  ret i64 %call708, !dbg !294

else704:                                          ; preds = %or.merge692
  br label %merge705, !dbg !294

merge705:                                         ; preds = %else704
  %call709 = call i64 @LLVMBuildICmp(i64 %fget, i64 40, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr)), !dbg !295
  %cmp710 = alloca i64, align 8, !dbg !295
  store i64 %call709, ptr %cmp710, align 8, !dbg !295
    #dbg_declare(ptr %cmp710, !135, !DIExpression(), !296)
  %ctx711 = load i64, ptr %ctx, align 8, !dbg !293
  %a.ptr712 = inttoptr i64 %ctx711 to ptr, !dbg !293
  %call713 = call i64 @codegen_target_ty_size(ptr %a.ptr712), !dbg !293
  %call714 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call709, i64 %call713, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !293
  ret i64 %call714, !dbg !293

match.arm715:                                     ; preds = %match.next681
  %ctx719 = load i64, ptr %ctx, align 8, !dbg !293
  %e720 = load i64, ptr %e, align 8, !dbg !293
  %xm.ptr721 = inttoptr i64 %e720 to ptr, !dbg !293
  %fget722 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr721), !dbg !293
  %a.ptr723 = inttoptr i64 %ctx719 to ptr, !dbg !293
  %a.ptr724 = inttoptr i64 %fget722 to ptr, !dbg !293
  %call725 = call i1 @expr_is_float(ptr %a.ptr723, ptr %a.ptr724), !dbg !293
  %p.nat726 = zext i1 %call725 to i64, !dbg !293
  %or.l727 = trunc i64 %p.nat726 to i1, !dbg !293
  br i1 %or.l727, label %or.merge729, label %or.rhs728, !dbg !293

match.next718:                                    ; preds = %match.next681
  %tag.val753 = call i64 @TokenKind.Gt(), !dbg !297
  %match.cmp754 = icmp eq i64 %tag157, %tag.val753, !dbg !297
  br i1 %match.cmp754, label %match.arm752, label %match.next755, !dbg !297

or.rhs728:                                        ; preds = %match.arm715
  %ctx730 = load i64, ptr %ctx, align 8, !dbg !293
  %e731 = load i64, ptr %e, align 8, !dbg !293
  %xm.ptr732 = inttoptr i64 %e731 to ptr, !dbg !293
  %fget733 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr732), !dbg !293
  %a.ptr734 = inttoptr i64 %ctx730 to ptr, !dbg !293
  %a.ptr735 = inttoptr i64 %fget733 to ptr, !dbg !293
  %call736 = call i1 @expr_is_float(ptr %a.ptr734, ptr %a.ptr735), !dbg !293
  %p.nat737 = zext i1 %call736 to i64, !dbg !293
  br label %or.merge729, !dbg !293

or.merge729:                                      ; preds = %or.rhs728, %match.arm715
  %or738 = phi i64 [ 1, %match.arm715 ], [ %p.nat737, %or.rhs728 ], !dbg !293
  %cond739 = trunc i64 %or738 to i1, !dbg !293
  br i1 %cond739, label %then740, label %else741, !dbg !293

then740:                                          ; preds = %or.merge729
  %ctx743 = load i64, ptr %ctx, align 8, !dbg !298
  %a.ptr744 = inttoptr i64 %ctx743 to ptr, !dbg !298
  %call745 = call i64 @float_cmp(ptr %a.ptr744, i64 %call123, i64 %call131, i64 5), !dbg !298
  ret i64 %call745, !dbg !298

else741:                                          ; preds = %or.merge729
  br label %merge742, !dbg !298

merge742:                                         ; preds = %else741
  %call746 = call i64 @LLVMBuildICmp(i64 %fget, i64 41, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !299
  %cmp747 = alloca i64, align 8, !dbg !299
  store i64 %call746, ptr %cmp747, align 8, !dbg !299
    #dbg_declare(ptr %cmp747, !136, !DIExpression(), !300)
  %ctx748 = load i64, ptr %ctx, align 8, !dbg !297
  %a.ptr749 = inttoptr i64 %ctx748 to ptr, !dbg !297
  %call750 = call i64 @codegen_target_ty_size(ptr %a.ptr749), !dbg !297
  %call751 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call746, i64 %call750, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !297
  ret i64 %call751, !dbg !297

match.arm752:                                     ; preds = %match.next718
  %ctx756 = load i64, ptr %ctx, align 8, !dbg !297
  %e757 = load i64, ptr %e, align 8, !dbg !297
  %xm.ptr758 = inttoptr i64 %e757 to ptr, !dbg !297
  %fget759 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr758), !dbg !297
  %a.ptr760 = inttoptr i64 %ctx756 to ptr, !dbg !297
  %a.ptr761 = inttoptr i64 %fget759 to ptr, !dbg !297
  %call762 = call i1 @expr_is_float(ptr %a.ptr760, ptr %a.ptr761), !dbg !297
  %p.nat763 = zext i1 %call762 to i64, !dbg !297
  %or.l764 = trunc i64 %p.nat763 to i1, !dbg !297
  br i1 %or.l764, label %or.merge766, label %or.rhs765, !dbg !297

match.next755:                                    ; preds = %match.next718
  %tag.val790 = call i64 @TokenKind.GtEq(), !dbg !301
  %match.cmp791 = icmp eq i64 %tag157, %tag.val790, !dbg !301
  br i1 %match.cmp791, label %match.arm789, label %match.next792, !dbg !301

or.rhs765:                                        ; preds = %match.arm752
  %ctx767 = load i64, ptr %ctx, align 8, !dbg !297
  %e768 = load i64, ptr %e, align 8, !dbg !297
  %xm.ptr769 = inttoptr i64 %e768 to ptr, !dbg !297
  %fget770 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr769), !dbg !297
  %a.ptr771 = inttoptr i64 %ctx767 to ptr, !dbg !297
  %a.ptr772 = inttoptr i64 %fget770 to ptr, !dbg !297
  %call773 = call i1 @expr_is_float(ptr %a.ptr771, ptr %a.ptr772), !dbg !297
  %p.nat774 = zext i1 %call773 to i64, !dbg !297
  br label %or.merge766, !dbg !297

or.merge766:                                      ; preds = %or.rhs765, %match.arm752
  %or775 = phi i64 [ 1, %match.arm752 ], [ %p.nat774, %or.rhs765 ], !dbg !297
  %cond776 = trunc i64 %or775 to i1, !dbg !297
  br i1 %cond776, label %then777, label %else778, !dbg !297

then777:                                          ; preds = %or.merge766
  %ctx780 = load i64, ptr %ctx, align 8, !dbg !302
  %a.ptr781 = inttoptr i64 %ctx780 to ptr, !dbg !302
  %call782 = call i64 @float_cmp(ptr %a.ptr781, i64 %call123, i64 %call131, i64 2), !dbg !302
  ret i64 %call782, !dbg !302

else778:                                          ; preds = %or.merge766
  br label %merge779, !dbg !302

merge779:                                         ; preds = %else778
  %call783 = call i64 @LLVMBuildICmp(i64 %fget, i64 38, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !303
  %cmp784 = alloca i64, align 8, !dbg !303
  store i64 %call783, ptr %cmp784, align 8, !dbg !303
    #dbg_declare(ptr %cmp784, !137, !DIExpression(), !304)
  %ctx785 = load i64, ptr %ctx, align 8, !dbg !301
  %a.ptr786 = inttoptr i64 %ctx785 to ptr, !dbg !301
  %call787 = call i64 @codegen_target_ty_size(ptr %a.ptr786), !dbg !301
  %call788 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call783, i64 %call787, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !301
  ret i64 %call788, !dbg !301

match.arm789:                                     ; preds = %match.next755
  %ctx793 = load i64, ptr %ctx, align 8, !dbg !301
  %e794 = load i64, ptr %e, align 8, !dbg !301
  %xm.ptr795 = inttoptr i64 %e794 to ptr, !dbg !301
  %fget796 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr795), !dbg !301
  %a.ptr797 = inttoptr i64 %ctx793 to ptr, !dbg !301
  %a.ptr798 = inttoptr i64 %fget796 to ptr, !dbg !301
  %call799 = call i1 @expr_is_float(ptr %a.ptr797, ptr %a.ptr798), !dbg !301
  %p.nat800 = zext i1 %call799 to i64, !dbg !301
  %or.l801 = trunc i64 %p.nat800 to i1, !dbg !301
  br i1 %or.l801, label %or.merge803, label %or.rhs802, !dbg !301

match.next792:                                    ; preds = %match.next755
  br label %match.arm826, !dbg !305

or.rhs802:                                        ; preds = %match.arm789
  %ctx804 = load i64, ptr %ctx, align 8, !dbg !301
  %e805 = load i64, ptr %e, align 8, !dbg !301
  %xm.ptr806 = inttoptr i64 %e805 to ptr, !dbg !301
  %fget807 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr806), !dbg !301
  %a.ptr808 = inttoptr i64 %ctx804 to ptr, !dbg !301
  %a.ptr809 = inttoptr i64 %fget807 to ptr, !dbg !301
  %call810 = call i1 @expr_is_float(ptr %a.ptr808, ptr %a.ptr809), !dbg !301
  %p.nat811 = zext i1 %call810 to i64, !dbg !301
  br label %or.merge803, !dbg !301

or.merge803:                                      ; preds = %or.rhs802, %match.arm789
  %or812 = phi i64 [ 1, %match.arm789 ], [ %p.nat811, %or.rhs802 ], !dbg !301
  %cond813 = trunc i64 %or812 to i1, !dbg !301
  br i1 %cond813, label %then814, label %else815, !dbg !301

then814:                                          ; preds = %or.merge803
  %ctx817 = load i64, ptr %ctx, align 8, !dbg !306
  %a.ptr818 = inttoptr i64 %ctx817 to ptr, !dbg !306
  %call819 = call i64 @float_cmp(ptr %a.ptr818, i64 %call123, i64 %call131, i64 3), !dbg !306
  ret i64 %call819, !dbg !306

else815:                                          ; preds = %or.merge803
  br label %merge816, !dbg !306

merge816:                                         ; preds = %else815
  %call820 = call i64 @LLVMBuildICmp(i64 %fget, i64 39, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !307
  %cmp821 = alloca i64, align 8, !dbg !307
  store i64 %call820, ptr %cmp821, align 8, !dbg !307
    #dbg_declare(ptr %cmp821, !138, !DIExpression(), !308)
  %ctx822 = load i64, ptr %ctx, align 8, !dbg !305
  %a.ptr823 = inttoptr i64 %ctx822 to ptr, !dbg !305
  %call824 = call i64 @codegen_target_ty_size(ptr %a.ptr823), !dbg !305
  %call825 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call820, i64 %call824, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !305
  ret i64 %call825, !dbg !305

match.arm826:                                     ; preds = %match.next792
  %ctx827 = load i64, ptr %ctx, align 8, !dbg !305
  %call828 = call i64 @CodegenCtx.error(i64 %ctx827, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !305
  %ctx829 = load i64, ptr %ctx, align 8, !dbg !196
  %a.ptr830 = inttoptr i64 %ctx829 to ptr, !dbg !196
  %call831 = call i64 @codegen_target_ty_size(ptr %a.ptr830), !dbg !196
  %call832 = call i64 @LLVMConstInt(i64 %call831, i64 0, i64 0), !dbg !196
  ret i64 %call832, !dbg !196
}

declare ptr @Expr.Unary(i64)

define internal i64 @codegen_unary(ptr %0, ptr %1) !dbg !309 {
entry:
  %ctx = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %ctx, align 8, !dbg !197
  %e = alloca ptr, align 8, !dbg !197
  store ptr %1, ptr %e, align 8, !dbg !197
  %e1 = load i64, ptr %e, align 8, !dbg !318
  %call = call i64 @UnaryExpr.__field_get_x(i64 %e1), !dbg !318
  %e_x = alloca i64, align 8, !dbg !318
  store i64 %call, ptr %e_x, align 8, !dbg !318
    #dbg_declare(ptr %e_x, !311, !DIExpression(), !319)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !320
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !320
  %a.ptr3 = inttoptr i64 %call to ptr, !dbg !320
  %call4 = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !320
  %operand = alloca i64, align 8, !dbg !320
  store i64 %call4, ptr %operand, align 8, !dbg !320
    #dbg_declare(ptr %operand, !312, !DIExpression(), !321)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !322
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !322
  %b = alloca i64, align 8, !dbg !322
  store i64 %fget, ptr %b, align 8, !dbg !322
    #dbg_declare(ptr %b, !313, !DIExpression(), !323)
  %e6 = load i64, ptr %e, align 8, !dbg !322
  %call7 = call i64 @UnaryExpr.__field_get_op(i64 %e6), !dbg !322
  %match.res = alloca i64, align 8, !dbg !322
  store i64 0, ptr %match.res, align 8, !dbg !322
  %tag = and i64 %call7, 255, !dbg !322
  %tag.val = call i64 @TokenKind.Tilde(), !dbg !322
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !322
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !322

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !324
  ret i64 %call4, !dbg !325

match.arm:                                        ; preds = %entry
  %call8 = call i64 @LLVMBuildNot(i64 %fget, i64 %call4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !326
  ret i64 %call8, !dbg !326

match.next:                                       ; preds = %entry
  %tag.val10 = call i64 @TokenKind.Minus(), !dbg !326
  %match.cmp11 = icmp eq i64 %tag, %tag.val10, !dbg !326
  br i1 %match.cmp11, label %match.arm9, label %match.next12, !dbg !326

match.arm9:                                       ; preds = %match.next
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !326
  %a.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !326
  %a.ptr15 = inttoptr i64 %call to ptr, !dbg !326
  %call16 = call i1 @expr_is_float(ptr %a.ptr14, ptr %a.ptr15), !dbg !326
  %p.nat = zext i1 %call16 to i64, !dbg !326
  %cond = trunc i64 %p.nat to i1, !dbg !326
  br i1 %cond, label %then, label %else, !dbg !326

match.next12:                                     ; preds = %match.next
  %tag.val28 = call i64 @TokenKind.KwNot(), !dbg !327
  %match.cmp29 = icmp eq i64 %tag, %tag.val28, !dbg !327
  br i1 %match.cmp29, label %match.arm27, label %match.next30, !dbg !327

then:                                             ; preds = %match.arm9
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !328
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !328
  %fget19 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr18), !dbg !328
  %call20 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %call4, i64 %fget19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !328
  %fv = alloca i64, align 8, !dbg !328
  store i64 %call20, ptr %fv, align 8, !dbg !328
    #dbg_declare(ptr %fv, !314, !DIExpression(), !329)
  %call21 = call i64 @LLVMBuildFNeg(i64 %fget, i64 %call20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !330
  %neg = alloca i64, align 8, !dbg !330
  store i64 %call21, ptr %neg, align 8, !dbg !330
    #dbg_declare(ptr %neg, !315, !DIExpression(), !331)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !332
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !332
  %call24 = call i64 @codegen_target_ty_size(ptr %a.ptr23), !dbg !332
  %call25 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %call21, i64 %call24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr)), !dbg !332
  ret i64 %call25, !dbg !332

else:                                             ; preds = %match.arm9
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  %call26 = call i64 @LLVMBuildNeg(i64 %fget, i64 %call4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr)), !dbg !327
  ret i64 %call26, !dbg !327

match.arm27:                                      ; preds = %match.next12
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !333
  %a.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !333
  %call33 = call i64 @codegen_target_ty_size(ptr %a.ptr32), !dbg !333
  %call34 = call i64 @LLVMConstInt(i64 %call33, i64 0, i64 0), !dbg !333
  %zero = alloca i64, align 8, !dbg !333
  store i64 %call34, ptr %zero, align 8, !dbg !333
    #dbg_declare(ptr %zero, !316, !DIExpression(), !334)
  %call35 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call4, i64 %call34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr)), !dbg !335
  %cmp = alloca i64, align 8, !dbg !335
  store i64 %call35, ptr %cmp, align 8, !dbg !335
    #dbg_declare(ptr %cmp, !317, !DIExpression(), !336)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !337
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !337
  %call38 = call i64 @codegen_target_ty_size(ptr %a.ptr37), !dbg !337
  %call39 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call35, i64 %call38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr)), !dbg !337
  ret i64 %call39, !dbg !337

match.next30:                                     ; preds = %match.next12
  %tag.val41 = call i64 @TokenKind.Amp(), !dbg !337
  %match.cmp42 = icmp eq i64 %tag, %tag.val41, !dbg !337
  br i1 %match.cmp42, label %match.arm40, label %match.next43, !dbg !337

match.arm40:                                      ; preds = %match.next30
  ret i64 %call4, !dbg !338

match.next43:                                     ; preds = %match.next30
  br label %match.arm44, !dbg !338

match.arm44:                                      ; preds = %match.next43
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !338
  %call46 = call i64 @CodegenCtx.error(i64 %ctx45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !338
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !324
  %a.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !324
  %call49 = call i64 @codegen_target_ty_size(ptr %a.ptr48), !dbg !324
  %call50 = call i64 @LLVMConstInt(i64 %call49, i64 0, i64 0), !dbg !324
  ret i64 %call50, !dbg !324
}

declare ptr @Expr.Call(i64)

declare i64 @codegen_call(i64, i64)

declare ptr @Expr.If(i64)

declare i64 @codegen_if(i64, i64)

declare ptr @Expr.Block(i64)

declare i64 @codegen_block(i64, i64)

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare ptr @Expr.Field(i64)

declare i64 @codegen_field(i64, i64)

declare ptr @Expr.Index(i64)

declare i64 @codegen_index(i64, i64)

declare ptr @Expr.StructLiteral(i64)

declare i64 @codegen_struct_lit(i64, i64)

declare ptr @Expr.ArrayLiteral(i64)

declare i64 @codegen_array_lit(i64, i64)

declare ptr @Expr.Match(i64)

declare i64 @codegen_match(i64, i64)

declare ptr @Expr.Propagate(i64)

declare i64 @codegen_propagate(i64, i64)

declare ptr @Expr.Fallback(i64)

declare i64 @codegen_fallback(i64, i64)

declare ptr @Expr.Range(i64)

declare ptr @Expr.Closure(i64)

declare i64 @codegen_closure(i64, i64)

declare ptr @Expr.Spread(i64)

declare ptr @Expr.Slice(i64)

declare i64 @codegen_slice(i64, i64)

declare ptr @Expr.BitSlice(i64)

declare i64 @codegen_bitslice(i64, i64)

declare i64 @Expr.Await()

declare i64 @AwaitExpr.__field_get_inner(i64)

declare i64 @parse_int_value(i64)

declare i64 @IntLitExpr.__field_get_value(i64)

declare i64 @FloatLitExpr.__field_get_value(i64)

declare i64 @CodegenCtx.__field_get_ty_f64(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @BoolLitExpr.__field_get_value(i64)

declare i64 @LLVMInt1TypeInContext(i64)

declare i64 @CodegenCtx.lookup_sym(i64, i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CodegenCtx.sym_needs_load(i64, i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @CodegenCtx.__field_get_module(i64)

define i1 @expr_is_string(ptr %0, ptr %1) !dbg !339 {
entry:
  %ctx = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %ctx, align 8, !dbg !76
  %expr = alloca ptr, align 8, !dbg !76
  store ptr %1, ptr %expr, align 8, !dbg !76
  %expr1 = load ptr, ptr %expr, align 8, !dbg !76
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !76
  %match.res = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res, align 8, !dbg !76
  %is.null = icmp eq i64 %v.i64, 0, !dbg !76
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !76

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !76
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !76
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !76
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !76
  br label %tag.done, !dbg !76

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !76
  br label %tag.done, !dbg !76

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !76
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !76
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !76
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !76
  %ctag = zext i8 %ctag.i8 to i64, !dbg !76
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !76
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !76

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !348
  ret i1 false, !dbg !349

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !76
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !76
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !76
  ret i1 true, !dbg !350

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.Ident(), !dbg !350
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !350
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !350
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !350
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !350
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !350

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !350
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !350
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !350
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !351
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload11), !dbg !351
  %call13 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx12, i64 %call), !dbg !351
  %t = alloca i64, align 8, !dbg !351
  store i64 %call13, ptr %t, align 8, !dbg !351
    #dbg_declare(ptr %t, !341, !DIExpression(), !352)
  %a.ptr = inttoptr i64 %call13 to ptr, !dbg !351
  %call14 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %p.nat = zext i1 %call14 to i64, !dbg !351
  %cond = trunc i64 %p.nat to i1, !dbg !351
  br i1 %cond, label %then, label %else, !dbg !351

match.next8:                                      ; preds = %match.next
  %ctor.ptr16 = call ptr @Expr.Call(), !dbg !353
  %ctag.ptr17 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr16, i32 0, i32 0, !dbg !353
  %ctag.i818 = load i8, ptr %ctag.ptr17, align 1, !dbg !353
  %ctag19 = zext i8 %ctag.i818 to i64, !dbg !353
  %match.cmp20 = icmp eq i64 %tag, %ctag19, !dbg !353
  br i1 %match.cmp20, label %match.arm15, label %match.next21, !dbg !353

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !354

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !354

merge:                                            ; preds = %else
  ret i1 false, !dbg !353

match.arm15:                                      ; preds = %match.next8
  %subj.ptr222 = inttoptr i64 %v.i64 to ptr, !dbg !353
  %pay.ptr23 = getelementptr inbounds nuw %Expr, ptr %subj.ptr222, i32 0, i32 1, !dbg !353
  %payload24 = load i64, ptr %pay.ptr23, align 8, !dbg !353
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !355
  %a.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !355
  %a.ptr27 = inttoptr i64 %payload24 to ptr, !dbg !355
  %call28 = call ptr @detect_callee_name(ptr %a.ptr26, ptr %a.ptr27), !dbg !355
  %r.nat = ptrtoint ptr %call28 to i64, !dbg !355
  %callee_name = alloca i64, align 8, !dbg !355
  store i64 %r.nat, ptr %callee_name, align 8, !dbg !355
    #dbg_declare(ptr %callee_name, !342, !DIExpression(), !356)
  %a.ptr29 = inttoptr i64 %r.nat to ptr, !dbg !355
  %call30 = call i1 @__expr_str_eq(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !355
  %p.nat31 = zext i1 %call30 to i64, !dbg !355
  %cond32 = trunc i64 %p.nat31 to i1, !dbg !355
  br i1 %cond32, label %then33, label %else34, !dbg !355

match.next21:                                     ; preds = %match.next8
  %ctor.ptr123 = call ptr @Expr.Field(), !dbg !357
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !357
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !357
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !357
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !357
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !357

then33:                                           ; preds = %match.arm15
  ret i1 true, !dbg !358

else34:                                           ; preds = %match.arm15
  br label %merge35, !dbg !358

merge35:                                          ; preds = %else34
  %a.ptr36 = inttoptr i64 %r.nat to ptr, !dbg !358
  %call37 = call i1 @__expr_str_eq(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !358
  %p.nat38 = zext i1 %call37 to i64, !dbg !358
  %cond39 = trunc i64 %p.nat38 to i1, !dbg !358
  br i1 %cond39, label %then40, label %else41, !dbg !358

then40:                                           ; preds = %merge35
  ret i1 true, !dbg !359

else41:                                           ; preds = %merge35
  br label %merge42, !dbg !359

merge42:                                          ; preds = %else41
  %a.ptr43 = inttoptr i64 %r.nat to ptr, !dbg !359
  %call44 = call i1 @__expr_str_eq(ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !359
  %p.nat45 = zext i1 %call44 to i64, !dbg !359
  %cond46 = trunc i64 %p.nat45 to i1, !dbg !359
  br i1 %cond46, label %then47, label %else48, !dbg !359

then47:                                           ; preds = %merge42
  ret i1 false, !dbg !360

else48:                                           ; preds = %merge42
  br label %merge49, !dbg !360

merge49:                                          ; preds = %else48
  %a.ptr50 = inttoptr i64 %r.nat to ptr, !dbg !360
  %call51 = call i1 @__expr_str_eq(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !360
  %p.nat52 = zext i1 %call51 to i64, !dbg !360
  %cond53 = trunc i64 %p.nat52 to i1, !dbg !360
  br i1 %cond53, label %then54, label %else55, !dbg !360

then54:                                           ; preds = %merge49
  ret i1 false, !dbg !361

else55:                                           ; preds = %merge49
  br label %merge56, !dbg !361

merge56:                                          ; preds = %else55
  %a.ptr57 = inttoptr i64 %r.nat to ptr, !dbg !361
  %call58 = call i1 @__expr_str_eq(ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %p.nat59 = zext i1 %call58 to i64, !dbg !361
  %cond60 = trunc i64 %p.nat59 to i1, !dbg !361
  br i1 %cond60, label %then61, label %else62, !dbg !361

then61:                                           ; preds = %merge56
  ret i1 true, !dbg !362

else62:                                           ; preds = %merge56
  br label %merge63, !dbg !362

merge63:                                          ; preds = %else62
  %a.ptr64 = inttoptr i64 %r.nat to ptr, !dbg !362
  %call65 = call i1 @__expr_str_eq(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !362
  %p.nat66 = zext i1 %call65 to i64, !dbg !362
  %cond67 = trunc i64 %p.nat66 to i1, !dbg !362
  br i1 %cond67, label %then68, label %else69, !dbg !362

then68:                                           ; preds = %merge63
  ret i1 true, !dbg !363

else69:                                           ; preds = %merge63
  br label %merge70, !dbg !363

merge70:                                          ; preds = %else69
  %a.ptr71 = inttoptr i64 %r.nat to ptr, !dbg !363
  %call72 = call i1 @__expr_str_eq(ptr %a.ptr71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %p.nat73 = zext i1 %call72 to i64, !dbg !363
  %cond74 = trunc i64 %p.nat73 to i1, !dbg !363
  br i1 %cond74, label %then75, label %else76, !dbg !363

then75:                                           ; preds = %merge70
  ret i1 true, !dbg !364

else76:                                           ; preds = %merge70
  br label %merge77, !dbg !364

merge77:                                          ; preds = %else76
  %a.ptr78 = inttoptr i64 %r.nat to ptr, !dbg !364
  %call79 = call i1 @__expr_str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !364
  %p.nat80 = zext i1 %call79 to i64, !dbg !364
  %cond81 = trunc i64 %p.nat80 to i1, !dbg !364
  br i1 %cond81, label %then82, label %else83, !dbg !364

then82:                                           ; preds = %merge77
  ret i1 true, !dbg !365

else83:                                           ; preds = %merge77
  br label %merge84, !dbg !365

merge84:                                          ; preds = %else83
  %a.ptr85 = inttoptr i64 %r.nat to ptr, !dbg !365
  %call86 = call i1 @__expr_str_eq(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !365
  %p.nat87 = zext i1 %call86 to i64, !dbg !365
  %cond88 = trunc i64 %p.nat87 to i1, !dbg !365
  br i1 %cond88, label %then89, label %else90, !dbg !365

then89:                                           ; preds = %merge84
  ret i1 true, !dbg !366

else90:                                           ; preds = %merge84
  br label %merge91, !dbg !366

merge91:                                          ; preds = %else90
  %a.ptr92 = inttoptr i64 %r.nat to ptr, !dbg !366
  %call93 = call i1 @__expr_str_eq(ptr %a.ptr92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !366
  %p.nat94 = zext i1 %call93 to i64, !dbg !366
  %cond95 = trunc i64 %p.nat94 to i1, !dbg !366
  br i1 %cond95, label %then96, label %else97, !dbg !366

then96:                                           ; preds = %merge91
  ret i1 true, !dbg !367

else97:                                           ; preds = %merge91
  br label %merge98, !dbg !367

merge98:                                          ; preds = %else97
  %a.ptr99 = inttoptr i64 %r.nat to ptr, !dbg !367
  %call100 = call i1 @__expr_str_eq(ptr %a.ptr99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !367
  %p.nat101 = zext i1 %call100 to i64, !dbg !367
  %cond102 = trunc i64 %p.nat101 to i1, !dbg !367
  br i1 %cond102, label %then103, label %else104, !dbg !367

then103:                                          ; preds = %merge98
  ret i1 true, !dbg !368

else104:                                          ; preds = %merge98
  br label %merge105, !dbg !368

merge105:                                         ; preds = %else104
  %a.ptr106 = inttoptr i64 %r.nat to ptr, !dbg !368
  %call107 = call i1 @__expr_str_eq(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !368
  %p.nat108 = zext i1 %call107 to i64, !dbg !368
  %cond109 = trunc i64 %p.nat108 to i1, !dbg !368
  br i1 %cond109, label %then110, label %else111, !dbg !368

then110:                                          ; preds = %merge105
  ret i1 true, !dbg !369

else111:                                          ; preds = %merge105
  br label %merge112, !dbg !369

merge112:                                         ; preds = %else111
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !370
  %call114 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx113, i64 %r.nat), !dbg !370
  %ret_type = alloca i64, align 8, !dbg !370
  store i64 %call114, ptr %ret_type, align 8, !dbg !370
    #dbg_declare(ptr %ret_type, !343, !DIExpression(), !371)
  %a.ptr115 = inttoptr i64 %call114 to ptr, !dbg !370
  %call116 = call i1 @__expr_str_eq(ptr %a.ptr115, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !370
  %p.nat117 = zext i1 %call116 to i64, !dbg !370
  %cond118 = trunc i64 %p.nat117 to i1, !dbg !370
  br i1 %cond118, label %then119, label %else120, !dbg !370

then119:                                          ; preds = %merge112
  ret i1 true, !dbg !372

else120:                                          ; preds = %merge112
  br label %merge121, !dbg !372

merge121:                                         ; preds = %else120
  ret i1 false, !dbg !357

match.arm122:                                     ; preds = %match.next21
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !357
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !357
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !357
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !373
  %expr133 = load ptr, ptr %expr, align 8, !dbg !373
  %v.i64134 = ptrtoint ptr %expr133 to i64, !dbg !373
  %a.ptr135 = inttoptr i64 %ctx132 to ptr, !dbg !373
  %a.ptr136 = inttoptr i64 %v.i64134 to ptr, !dbg !373
  %call137 = call ptr @infer_field_expr_type(ptr %a.ptr135, ptr %a.ptr136), !dbg !373
  %r.nat138 = ptrtoint ptr %call137 to i64, !dbg !373
  %ft = alloca i64, align 8, !dbg !373
  store i64 %r.nat138, ptr %ft, align 8, !dbg !373
    #dbg_declare(ptr %ft, !344, !DIExpression(), !374)
  %a.ptr139 = inttoptr i64 %r.nat138 to ptr, !dbg !373
  %call140 = call i1 @__expr_str_eq(ptr %a.ptr139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !373
  %p.nat141 = zext i1 %call140 to i64, !dbg !373
  %cond142 = trunc i64 %p.nat141 to i1, !dbg !373
  br i1 %cond142, label %then143, label %else144, !dbg !373

match.next128:                                    ; preds = %match.next21
  %ctor.ptr176 = call ptr @Expr.Binary(), !dbg !375
  %ctag.ptr177 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr176, i32 0, i32 0, !dbg !375
  %ctag.i8178 = load i8, ptr %ctag.ptr177, align 1, !dbg !375
  %ctag179 = zext i8 %ctag.i8178 to i64, !dbg !375
  %match.cmp180 = icmp eq i64 %tag, %ctag179, !dbg !375
  br i1 %match.cmp180, label %match.arm175, label %match.next181, !dbg !375

then143:                                          ; preds = %match.arm122
  ret i1 true, !dbg !376

else144:                                          ; preds = %match.arm122
  br label %merge145, !dbg !376

merge145:                                         ; preds = %else144
  %a.ptr146 = inttoptr i64 %r.nat138 to ptr, !dbg !376
  %call147 = call i1 @__expr_str_eq(ptr %a.ptr146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !376
  %p.nat148 = zext i1 %call147 to i64, !dbg !376
  %not.cmp = icmp eq i64 %p.nat148, 0, !dbg !376
  %not = zext i1 %not.cmp to i64, !dbg !376
  %cond149 = trunc i64 %not to i1, !dbg !376
  br i1 %cond149, label %then150, label %else151, !dbg !376

then150:                                          ; preds = %merge145
  ret i1 false, !dbg !377

else151:                                          ; preds = %merge145
  br label %merge152, !dbg !377

merge152:                                         ; preds = %else151
  %call153 = call i64 @FieldExpr.__field_get_field(i64 %payload131), !dbg !378
  %fname = alloca i64, align 8, !dbg !378
  store i64 %call153, ptr %fname, align 8, !dbg !378
    #dbg_declare(ptr %fname, !345, !DIExpression(), !379)
  %a.ptr154 = inttoptr i64 %call153 to ptr, !dbg !378
  %call155 = call i1 @__expr_str_eq(ptr %a.ptr154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !378
  %p.nat156 = zext i1 %call155 to i64, !dbg !378
  %cond157 = trunc i64 %p.nat156 to i1, !dbg !378
  br i1 %cond157, label %then158, label %else159, !dbg !378

then158:                                          ; preds = %merge152
  ret i1 true, !dbg !380

else159:                                          ; preds = %merge152
  br label %merge160, !dbg !380

merge160:                                         ; preds = %else159
  %a.ptr161 = inttoptr i64 %call153 to ptr, !dbg !380
  %call162 = call i1 @__expr_str_eq(ptr %a.ptr161, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !380
  %p.nat163 = zext i1 %call162 to i64, !dbg !380
  %cond164 = trunc i64 %p.nat163 to i1, !dbg !380
  br i1 %cond164, label %then165, label %else166, !dbg !380

then165:                                          ; preds = %merge160
  ret i1 true, !dbg !381

else166:                                          ; preds = %merge160
  br label %merge167, !dbg !381

merge167:                                         ; preds = %else166
  %a.ptr168 = inttoptr i64 %call153 to ptr, !dbg !381
  %call169 = call i1 @__expr_str_eq(ptr %a.ptr168, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !381
  %p.nat170 = zext i1 %call169 to i64, !dbg !381
  %cond171 = trunc i64 %p.nat170 to i1, !dbg !381
  br i1 %cond171, label %then172, label %else173, !dbg !381

then172:                                          ; preds = %merge167
  ret i1 true, !dbg !382

else173:                                          ; preds = %merge167
  br label %merge174, !dbg !382

merge174:                                         ; preds = %else173
  ret i1 false, !dbg !375

match.arm175:                                     ; preds = %match.next128
  %subj.ptr2182 = inttoptr i64 %v.i64 to ptr, !dbg !375
  %pay.ptr183 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2182, i32 0, i32 1, !dbg !375
  %payload184 = load i64, ptr %pay.ptr183, align 8, !dbg !375
  %call185 = call i64 @BinaryExpr.__field_get_op(i64 %payload184), !dbg !375
  %etag = call i64 @TokenKind.Plus(), !dbg !375
  %eq = icmp eq i64 %call185, %etag, !dbg !375
  %eq.i64 = zext i1 %eq to i64, !dbg !375
  %cond186 = trunc i64 %eq.i64 to i1, !dbg !375
  br i1 %cond186, label %then187, label %else188, !dbg !375

match.next181:                                    ; preds = %match.next128
  br label %match.arm210, !dbg !383

then187:                                          ; preds = %match.arm175
  %call190 = call i64 @BinaryExpr.__field_get_left(i64 %payload184), !dbg !384
  %left = alloca i64, align 8, !dbg !384
  store i64 %call190, ptr %left, align 8, !dbg !384
    #dbg_declare(ptr %left, !346, !DIExpression(), !385)
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !384
  %a.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !384
  %a.ptr193 = inttoptr i64 %call190 to ptr, !dbg !384
  %call194 = call i1 @expr_is_string(ptr %a.ptr192, ptr %a.ptr193), !dbg !384
  %p.nat195 = zext i1 %call194 to i64, !dbg !384
  %cond196 = trunc i64 %p.nat195 to i1, !dbg !384
  br i1 %cond196, label %then197, label %else198, !dbg !384

else188:                                          ; preds = %match.arm175
  br label %merge189, !dbg !386

merge189:                                         ; preds = %else188, %merge209
  %ifval = phi i64 [ 0, %merge209 ], [ 0, %else188 ], !dbg !386
  ret i1 false, !dbg !383

then197:                                          ; preds = %then187
  ret i1 true, !dbg !387

else198:                                          ; preds = %then187
  br label %merge199, !dbg !387

merge199:                                         ; preds = %else198
  %call200 = call i64 @BinaryExpr.__field_get_right(i64 %payload184), !dbg !388
  %right = alloca i64, align 8, !dbg !388
  store i64 %call200, ptr %right, align 8, !dbg !388
    #dbg_declare(ptr %right, !347, !DIExpression(), !389)
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !388
  %a.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !388
  %a.ptr203 = inttoptr i64 %call200 to ptr, !dbg !388
  %call204 = call i1 @expr_is_string(ptr %a.ptr202, ptr %a.ptr203), !dbg !388
  %p.nat205 = zext i1 %call204 to i64, !dbg !388
  %cond206 = trunc i64 %p.nat205 to i1, !dbg !388
  br i1 %cond206, label %then207, label %else208, !dbg !388

then207:                                          ; preds = %merge199
  ret i1 true, !dbg !386

else208:                                          ; preds = %merge199
  br label %merge209, !dbg !386

merge209:                                         ; preds = %else208
  br label %merge189, !dbg !386

match.arm210:                                     ; preds = %match.next181
  ret i1 false, !dbg !348
}

define ptr @detect_callee_name(ptr %0, ptr %1) !dbg !390 {
entry:
  %ctx = alloca ptr, align 8, !dbg !349
  store ptr %0, ptr %ctx, align 8, !dbg !349
  %ce = alloca ptr, align 8, !dbg !349
  store ptr %1, ptr %ce, align 8, !dbg !349
  %ce1 = load i64, ptr %ce, align 8, !dbg !349
  %call = call i64 @CallExpr.__field_get_func(i64 %ce1), !dbg !349
  %match.res = alloca i64, align 8, !dbg !349
  store i64 0, ptr %match.res, align 8, !dbg !349
  %is.null = icmp eq i64 %call, 0, !dbg !349
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !349

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %call to ptr, !dbg !349
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !349
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !349
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !349
  br label %tag.done, !dbg !349

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %call, 255, !dbg !349
  br label %tag.done, !dbg !349

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !349
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !349
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !349
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !349
  %ctag = zext i8 %ctag.i8 to i64, !dbg !349
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !349
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !349

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !391
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !392

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call to ptr, !dbg !349
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !349
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !349
  %call2 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !393
  %ret.ptr = inttoptr i64 %call2 to ptr, !dbg !393
  ret ptr %ret.ptr, !dbg !393

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @Expr.Field(), !dbg !393
  %ctag.ptr5 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !393
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !393
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !393
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !393
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !393

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %call to ptr, !dbg !393
  %pay.ptr11 = getelementptr inbounds nuw %Expr, ptr %subj.ptr210, i32 0, i32 1, !dbg !393
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !393
  %call13 = call i64 @FieldExpr.__field_get_field(i64 %payload12), !dbg !394
  %ret.ptr14 = inttoptr i64 %call13 to ptr, !dbg !394
  ret ptr %ret.ptr14, !dbg !394

match.next9:                                      ; preds = %match.next
  br label %match.arm15, !dbg !394

match.arm15:                                      ; preds = %match.next9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !391
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define ptr @infer_field_expr_type(ptr %0, ptr %1) !dbg !395 {
entry:
  %ctx = alloca ptr, align 8, !dbg !392
  store ptr %0, ptr %ctx, align 8, !dbg !392
  %expr = alloca ptr, align 8, !dbg !392
  store ptr %1, ptr %expr, align 8, !dbg !392
  %expr1 = load ptr, ptr %expr, align 8, !dbg !392
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !392
  %match.res = alloca i64, align 8, !dbg !392
  store i64 0, ptr %match.res, align 8, !dbg !392
  %is.null = icmp eq i64 %v.i64, 0, !dbg !392
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !392

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !392
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !392
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !392
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !392
  br label %tag.done, !dbg !392

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !392
  br label %tag.done, !dbg !392

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !392
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !392
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !392
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !392
  %ctag = zext i8 %ctag.i8 to i64, !dbg !392
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !392
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !392

match.end:                                        ; preds = %match.arm67, %merge47, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !401
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !402

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !392
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !392
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !392
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !403
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !403
  %call3 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx2, i64 %call), !dbg !403
  %ret.ptr = inttoptr i64 %call3 to ptr, !dbg !403
  ret ptr %ret.ptr, !dbg !403

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.Field(), !dbg !403
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !403
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !403
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !403
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !403
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !403

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !403
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !403
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !403
  %call14 = call i64 @FieldExpr.__field_get_x(i64 %payload13), !dbg !404
  %fx = alloca i64, align 8, !dbg !404
  store i64 %call14, ptr %fx, align 8, !dbg !404
    #dbg_declare(ptr %fx, !397, !DIExpression(), !405)
  %call15 = call i64 @FieldExpr.__field_get_field(i64 %payload13), !dbg !406
  %ff = alloca i64, align 8, !dbg !406
  store i64 %call15, ptr %ff, align 8, !dbg !406
    #dbg_declare(ptr %ff, !398, !DIExpression(), !407)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !408
  %a.ptr = inttoptr i64 %ctx16 to ptr, !dbg !408
  %a.ptr17 = inttoptr i64 %call14 to ptr, !dbg !408
  %call18 = call ptr @infer_field_expr_type(ptr %a.ptr, ptr %a.ptr17), !dbg !408
  %r.nat = ptrtoint ptr %call18 to i64, !dbg !408
  %recv_type = alloca i64, align 8, !dbg !408
  store i64 %r.nat, ptr %recv_type, align 8, !dbg !408
    #dbg_declare(ptr %recv_type, !399, !DIExpression(), !409)
  %a.ptr19 = inttoptr i64 %r.nat to ptr, !dbg !408
  %call20 = call i1 @__expr_str_eq(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !408
  %p.nat = zext i1 %call20 to i64, !dbg !408
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !408
  %not = zext i1 %not.cmp to i64, !dbg !408
  %cond = trunc i64 %not to i1, !dbg !408
  br i1 %cond, label %then, label %else, !dbg !408

match.next10:                                     ; preds = %match.next
  %ctor.ptr25 = call ptr @Expr.Call(), !dbg !410
  %ctag.ptr26 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr25, i32 0, i32 0, !dbg !410
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !410
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !410
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !410
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !410

then:                                             ; preds = %match.arm4
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !410
  %call22 = call i64 @CodegenCtx.lookup_struct_field_type(i64 %ctx21, i64 %r.nat, i64 %call15), !dbg !410
  %ret.ptr23 = inttoptr i64 %call22 to ptr, !dbg !410
  ret ptr %ret.ptr23, !dbg !410

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !410

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !410
  br label %match.end, !dbg !410

match.arm24:                                      ; preds = %match.next10
  %subj.ptr231 = inttoptr i64 %v.i64 to ptr, !dbg !410
  %pay.ptr32 = getelementptr inbounds nuw %Expr, ptr %subj.ptr231, i32 0, i32 1, !dbg !410
  %payload33 = load i64, ptr %pay.ptr32, align 8, !dbg !410
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !411
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !411
  %a.ptr36 = inttoptr i64 %payload33 to ptr, !dbg !411
  %call37 = call ptr @detect_callee_name(ptr %a.ptr35, ptr %a.ptr36), !dbg !411
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !411
  %cn = alloca i64, align 8, !dbg !411
  store i64 %r.nat38, ptr %cn, align 8, !dbg !411
    #dbg_declare(ptr %cn, !400, !DIExpression(), !412)
  %a.ptr39 = inttoptr i64 %r.nat38 to ptr, !dbg !411
  %call40 = call i1 @__expr_str_eq(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !411
  %p.nat41 = zext i1 %call40 to i64, !dbg !411
  %not.cmp42 = icmp eq i64 %p.nat41, 0, !dbg !411
  %not43 = zext i1 %not.cmp42 to i64, !dbg !411
  %cond44 = trunc i64 %not43 to i1, !dbg !411
  br i1 %cond44, label %then45, label %else46, !dbg !411

match.next30:                                     ; preds = %match.next10
  %ctor.ptr52 = call ptr @Expr.Index(), !dbg !413
  %ctag.ptr53 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr52, i32 0, i32 0, !dbg !413
  %ctag.i854 = load i8, ptr %ctag.ptr53, align 1, !dbg !413
  %ctag55 = zext i8 %ctag.i854 to i64, !dbg !413
  %match.cmp56 = icmp eq i64 %tag, %ctag55, !dbg !413
  br i1 %match.cmp56, label %match.arm51, label %match.next57, !dbg !413

then45:                                           ; preds = %match.arm24
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !413
  %call49 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx48, i64 %r.nat38), !dbg !413
  %ret.ptr50 = inttoptr i64 %call49 to ptr, !dbg !413
  ret ptr %ret.ptr50, !dbg !413

else46:                                           ; preds = %match.arm24
  br label %merge47, !dbg !413

merge47:                                          ; preds = %else46
  store i64 0, ptr %match.res, align 8, !dbg !413
  br label %match.end, !dbg !413

match.arm51:                                      ; preds = %match.next30
  %subj.ptr258 = inttoptr i64 %v.i64 to ptr, !dbg !413
  %pay.ptr59 = getelementptr inbounds nuw %Expr, ptr %subj.ptr258, i32 0, i32 1, !dbg !413
  %payload60 = load i64, ptr %pay.ptr59, align 8, !dbg !413
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !401
  %a.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !401
  %a.ptr63 = inttoptr i64 %payload60 to ptr, !dbg !401
  %call64 = call ptr @infer_index_elem_type(ptr %a.ptr62, ptr %a.ptr63), !dbg !401
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !401
  %ret.ptr66 = inttoptr i64 %r.nat65 to ptr, !dbg !401
  ret ptr %ret.ptr66, !dbg !401

match.next57:                                     ; preds = %match.next30
  br label %match.arm67, !dbg !401

match.arm67:                                      ; preds = %match.next57
  br label %match.end, !dbg !401
}

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @TokenKind.Plus()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_struct_field_type(i64, i64, i64)

define ptr @infer_index_elem_type(ptr %0, ptr %1) !dbg !414 {
entry:
  %ctx = alloca ptr, align 8, !dbg !402
  store ptr %0, ptr %ctx, align 8, !dbg !402
  %ie = alloca ptr, align 8, !dbg !402
  store ptr %1, ptr %ie, align 8, !dbg !402
  %ie1 = load i64, ptr %ie, align 8, !dbg !421
  %call = call i64 @IndexExpr.__field_get_x(i64 %ie1), !dbg !421
  %inner = alloca i64, align 8, !dbg !421
  store i64 %call, ptr %inner, align 8, !dbg !421
    #dbg_declare(ptr %inner, !416, !DIExpression(), !422)
  %match.res = alloca i64, align 8, !dbg !421
  store i64 0, ptr %match.res, align 8, !dbg !421
  %is.null = icmp eq i64 %call, 0, !dbg !421
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !421

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %call to ptr, !dbg !421
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !421
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !421
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !421
  br label %tag.done, !dbg !421

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %call, 255, !dbg !421
  br label %tag.done, !dbg !421

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !421
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !421
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !421
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !421
  %ctag = zext i8 %ctag.i8 to i64, !dbg !421
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !421
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !421

match.end:                                        ; preds = %match.arm62, %merge55, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !423
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !424

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call to ptr, !dbg !421
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !421
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !421
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !425
  %call3 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !425
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !425
  %a.ptr4 = inttoptr i64 %call3 to ptr, !dbg !425
  %call5 = call ptr @lookup_sym_list_elem_type(ptr %a.ptr, ptr %a.ptr4), !dbg !425
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !425
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !425
  ret ptr %ret.ptr, !dbg !425

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @Expr.Field(), !dbg !425
  %ctag.ptr8 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr7, i32 0, i32 0, !dbg !425
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !425
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !425
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !425
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !425

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %call to ptr, !dbg !425
  %pay.ptr14 = getelementptr inbounds nuw %Expr, ptr %subj.ptr213, i32 0, i32 1, !dbg !425
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !425
  %call16 = call i64 @FieldExpr.__field_get_x(i64 %payload15), !dbg !426
  %fx = alloca i64, align 8, !dbg !426
  store i64 %call16, ptr %fx, align 8, !dbg !426
    #dbg_declare(ptr %fx, !417, !DIExpression(), !427)
  %call17 = call i64 @FieldExpr.__field_get_field(i64 %payload15), !dbg !428
  %ff = alloca i64, align 8, !dbg !428
  store i64 %call17, ptr %ff, align 8, !dbg !428
    #dbg_declare(ptr %ff, !418, !DIExpression(), !429)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !430
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !430
  %a.ptr20 = inttoptr i64 %call16 to ptr, !dbg !430
  %call21 = call ptr @infer_field_expr_type(ptr %a.ptr19, ptr %a.ptr20), !dbg !430
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !430
  %recv_type = alloca i64, align 8, !dbg !430
  store i64 %r.nat22, ptr %recv_type, align 8, !dbg !430
    #dbg_declare(ptr %recv_type, !419, !DIExpression(), !431)
  %a.ptr23 = inttoptr i64 %r.nat22 to ptr, !dbg !430
  %call24 = call i1 @__expr_str_eq(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !430
  %p.nat = zext i1 %call24 to i64, !dbg !430
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !430
  %not = zext i1 %not.cmp to i64, !dbg !430
  %cond = trunc i64 %not to i1, !dbg !430
  br i1 %cond, label %then, label %else, !dbg !430

match.next12:                                     ; preds = %match.next
  %ctor.ptr33 = call ptr @Expr.Call(), !dbg !432
  %ctag.ptr34 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !432
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !432
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !432
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !432
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !432

then:                                             ; preds = %match.arm6
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !432
  %a.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !432
  %a.ptr27 = inttoptr i64 %r.nat22 to ptr, !dbg !432
  %a.ptr28 = inttoptr i64 %call17 to ptr, !dbg !432
  %call29 = call ptr @lookup_struct_field_list_elem_type(ptr %a.ptr26, ptr %a.ptr27, ptr %a.ptr28), !dbg !432
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !432
  %ret.ptr31 = inttoptr i64 %r.nat30 to ptr, !dbg !432
  ret ptr %ret.ptr31, !dbg !432

else:                                             ; preds = %match.arm6
  br label %merge, !dbg !432

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !432
  br label %match.end, !dbg !432

match.arm32:                                      ; preds = %match.next12
  %subj.ptr239 = inttoptr i64 %call to ptr, !dbg !432
  %pay.ptr40 = getelementptr inbounds nuw %Expr, ptr %subj.ptr239, i32 0, i32 1, !dbg !432
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !432
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !433
  %a.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !433
  %a.ptr44 = inttoptr i64 %payload41 to ptr, !dbg !433
  %call45 = call ptr @detect_callee_name(ptr %a.ptr43, ptr %a.ptr44), !dbg !433
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !433
  %cn = alloca i64, align 8, !dbg !433
  store i64 %r.nat46, ptr %cn, align 8, !dbg !433
    #dbg_declare(ptr %cn, !420, !DIExpression(), !434)
  %a.ptr47 = inttoptr i64 %r.nat46 to ptr, !dbg !433
  %call48 = call i1 @__expr_str_eq(ptr %a.ptr47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !433
  %p.nat49 = zext i1 %call48 to i64, !dbg !433
  %not.cmp50 = icmp eq i64 %p.nat49, 0, !dbg !433
  %not51 = zext i1 %not.cmp50 to i64, !dbg !433
  %cond52 = trunc i64 %not51 to i1, !dbg !433
  br i1 %cond52, label %then53, label %else54, !dbg !433

match.next38:                                     ; preds = %match.next12
  br label %match.arm62, !dbg !423

then53:                                           ; preds = %match.arm32
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !423
  %a.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !423
  %a.ptr58 = inttoptr i64 %r.nat46 to ptr, !dbg !423
  %call59 = call ptr @lookup_fn_ret_list_elem_type(ptr %a.ptr57, ptr %a.ptr58), !dbg !423
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !423
  %ret.ptr61 = inttoptr i64 %r.nat60 to ptr, !dbg !423
  ret ptr %ret.ptr61, !dbg !423

else54:                                           ; preds = %match.arm32
  br label %merge55, !dbg !423

merge55:                                          ; preds = %else54
  store i64 0, ptr %match.res, align 8, !dbg !423
  br label %match.end, !dbg !423

match.arm62:                                      ; preds = %match.next38
  br label %match.end, !dbg !423
}

declare i64 @IndexExpr.__field_get_x(i64)

define i1 @expr_is_float(ptr %0, ptr %1) !dbg !435 {
entry:
  %ctx = alloca ptr, align 8, !dbg !424
  store ptr %0, ptr %ctx, align 8, !dbg !424
  %expr = alloca ptr, align 8, !dbg !424
  store ptr %1, ptr %expr, align 8, !dbg !424
  %expr1 = load ptr, ptr %expr, align 8, !dbg !424
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !424
  %match.res = alloca i64, align 8, !dbg !424
  store i64 0, ptr %match.res, align 8, !dbg !424
  %is.null = icmp eq i64 %v.i64, 0, !dbg !424
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !424

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !424
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !424
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !424
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !424
  br label %tag.done, !dbg !424

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !424
  br label %tag.done, !dbg !424

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !424
  %ctor.ptr = call ptr @Expr.FloatLit(), !dbg !424
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !424
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !424
  %ctag = zext i8 %ctag.i8 to i64, !dbg !424
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !424
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !424

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !444
  ret i1 false, !dbg !445

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !424
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !424
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !424
  ret i1 true, !dbg !446

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.Ident(), !dbg !446
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !446
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !446
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !446
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !446
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !446

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !446
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !446
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !446
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !447
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload11), !dbg !447
  %call13 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx12, i64 %call), !dbg !447
  %t = alloca i64, align 8, !dbg !447
  store i64 %call13, ptr %t, align 8, !dbg !447
    #dbg_declare(ptr %t, !437, !DIExpression(), !448)
  %a.ptr = inttoptr i64 %call13 to ptr, !dbg !447
  %call14 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !447
  %p.nat = zext i1 %call14 to i64, !dbg !447
  %cond = trunc i64 %p.nat to i1, !dbg !447
  br i1 %cond, label %then, label %else, !dbg !447

match.next8:                                      ; preds = %match.next
  %ctor.ptr23 = call ptr @Expr.Call(), !dbg !449
  %ctag.ptr24 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !449
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !449
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !449
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !449
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !449

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !450

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !450

merge:                                            ; preds = %else
  %a.ptr15 = inttoptr i64 %call13 to ptr, !dbg !450
  %call16 = call i1 @__expr_str_eq(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !450
  %p.nat17 = zext i1 %call16 to i64, !dbg !450
  %cond18 = trunc i64 %p.nat17 to i1, !dbg !450
  br i1 %cond18, label %then19, label %else20, !dbg !450

then19:                                           ; preds = %merge
  ret i1 true, !dbg !451

else20:                                           ; preds = %merge
  br label %merge21, !dbg !451

merge21:                                          ; preds = %else20
  ret i1 false, !dbg !449

match.arm22:                                      ; preds = %match.next8
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !449
  %pay.ptr30 = getelementptr inbounds nuw %Expr, ptr %subj.ptr229, i32 0, i32 1, !dbg !449
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !449
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !452
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !452
  %a.ptr34 = inttoptr i64 %payload31 to ptr, !dbg !452
  %call35 = call ptr @detect_callee_name(ptr %a.ptr33, ptr %a.ptr34), !dbg !452
  %r.nat = ptrtoint ptr %call35 to i64, !dbg !452
  %callee_name = alloca i64, align 8, !dbg !452
  store i64 %r.nat, ptr %callee_name, align 8, !dbg !452
    #dbg_declare(ptr %callee_name, !438, !DIExpression(), !453)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !454
  %call37 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx36, i64 %r.nat), !dbg !454
  %ret_type = alloca i64, align 8, !dbg !454
  store i64 %call37, ptr %ret_type, align 8, !dbg !454
    #dbg_declare(ptr %ret_type, !439, !DIExpression(), !455)
  %a.ptr38 = inttoptr i64 %call37 to ptr, !dbg !454
  %call39 = call i1 @__expr_str_eq(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !454
  %p.nat40 = zext i1 %call39 to i64, !dbg !454
  %cond41 = trunc i64 %p.nat40 to i1, !dbg !454
  br i1 %cond41, label %then42, label %else43, !dbg !454

match.next28:                                     ; preds = %match.next8
  %ctor.ptr53 = call ptr @Expr.Field(), !dbg !456
  %ctag.ptr54 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr53, i32 0, i32 0, !dbg !456
  %ctag.i855 = load i8, ptr %ctag.ptr54, align 1, !dbg !456
  %ctag56 = zext i8 %ctag.i855 to i64, !dbg !456
  %match.cmp57 = icmp eq i64 %tag, %ctag56, !dbg !456
  br i1 %match.cmp57, label %match.arm52, label %match.next58, !dbg !456

then42:                                           ; preds = %match.arm22
  ret i1 true, !dbg !457

else43:                                           ; preds = %match.arm22
  br label %merge44, !dbg !457

merge44:                                          ; preds = %else43
  %a.ptr45 = inttoptr i64 %call37 to ptr, !dbg !457
  %call46 = call i1 @__expr_str_eq(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !457
  %p.nat47 = zext i1 %call46 to i64, !dbg !457
  %cond48 = trunc i64 %p.nat47 to i1, !dbg !457
  br i1 %cond48, label %then49, label %else50, !dbg !457

then49:                                           ; preds = %merge44
  ret i1 true, !dbg !458

else50:                                           ; preds = %merge44
  br label %merge51, !dbg !458

merge51:                                          ; preds = %else50
  ret i1 false, !dbg !456

match.arm52:                                      ; preds = %match.next28
  %subj.ptr259 = inttoptr i64 %v.i64 to ptr, !dbg !456
  %pay.ptr60 = getelementptr inbounds nuw %Expr, ptr %subj.ptr259, i32 0, i32 1, !dbg !456
  %payload61 = load i64, ptr %pay.ptr60, align 8, !dbg !456
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !459
  %expr63 = load ptr, ptr %expr, align 8, !dbg !459
  %v.i6464 = ptrtoint ptr %expr63 to i64, !dbg !459
  %a.ptr65 = inttoptr i64 %ctx62 to ptr, !dbg !459
  %a.ptr66 = inttoptr i64 %v.i6464 to ptr, !dbg !459
  %call67 = call ptr @infer_field_expr_type(ptr %a.ptr65, ptr %a.ptr66), !dbg !459
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !459
  %ft = alloca i64, align 8, !dbg !459
  store i64 %r.nat68, ptr %ft, align 8, !dbg !459
    #dbg_declare(ptr %ft, !440, !DIExpression(), !460)
  %a.ptr69 = inttoptr i64 %r.nat68 to ptr, !dbg !459
  %call70 = call i1 @__expr_str_eq(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !459
  %p.nat71 = zext i1 %call70 to i64, !dbg !459
  %cond72 = trunc i64 %p.nat71 to i1, !dbg !459
  br i1 %cond72, label %then73, label %else74, !dbg !459

match.next58:                                     ; preds = %match.next28
  %ctor.ptr84 = call ptr @Expr.Unary(), !dbg !461
  %ctag.ptr85 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr84, i32 0, i32 0, !dbg !461
  %ctag.i886 = load i8, ptr %ctag.ptr85, align 1, !dbg !461
  %ctag87 = zext i8 %ctag.i886 to i64, !dbg !461
  %match.cmp88 = icmp eq i64 %tag, %ctag87, !dbg !461
  br i1 %match.cmp88, label %match.arm83, label %match.next89, !dbg !461

then73:                                           ; preds = %match.arm52
  ret i1 true, !dbg !462

else74:                                           ; preds = %match.arm52
  br label %merge75, !dbg !462

merge75:                                          ; preds = %else74
  %a.ptr76 = inttoptr i64 %r.nat68 to ptr, !dbg !462
  %call77 = call i1 @__expr_str_eq(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !462
  %p.nat78 = zext i1 %call77 to i64, !dbg !462
  %cond79 = trunc i64 %p.nat78 to i1, !dbg !462
  br i1 %cond79, label %then80, label %else81, !dbg !462

then80:                                           ; preds = %merge75
  ret i1 true, !dbg !463

else81:                                           ; preds = %merge75
  br label %merge82, !dbg !463

merge82:                                          ; preds = %else81
  ret i1 false, !dbg !461

match.arm83:                                      ; preds = %match.next58
  %subj.ptr290 = inttoptr i64 %v.i64 to ptr, !dbg !461
  %pay.ptr91 = getelementptr inbounds nuw %Expr, ptr %subj.ptr290, i32 0, i32 1, !dbg !461
  %payload92 = load i64, ptr %pay.ptr91, align 8, !dbg !461
  %call93 = call i64 @UnaryExpr.__field_get_x(i64 %payload92), !dbg !464
  %inner = alloca i64, align 8, !dbg !464
  store i64 %call93, ptr %inner, align 8, !dbg !464
    #dbg_declare(ptr %inner, !441, !DIExpression(), !465)
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !466
  %a.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !466
  %a.ptr96 = inttoptr i64 %call93 to ptr, !dbg !466
  %call97 = call i1 @expr_is_float(ptr %a.ptr95, ptr %a.ptr96), !dbg !466
  %p.nat98 = zext i1 %call97 to i64, !dbg !466
  %r.i1 = trunc i64 %p.nat98 to i1, !dbg !466
  ret i1 %r.i1, !dbg !466

match.next89:                                     ; preds = %match.next58
  %ctor.ptr100 = call ptr @Expr.Binary(), !dbg !466
  %ctag.ptr101 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr100, i32 0, i32 0, !dbg !466
  %ctag.i8102 = load i8, ptr %ctag.ptr101, align 1, !dbg !466
  %ctag103 = zext i8 %ctag.i8102 to i64, !dbg !466
  %match.cmp104 = icmp eq i64 %tag, %ctag103, !dbg !466
  br i1 %match.cmp104, label %match.arm99, label %match.next105, !dbg !466

match.arm99:                                      ; preds = %match.next89
  %subj.ptr2106 = inttoptr i64 %v.i64 to ptr, !dbg !466
  %pay.ptr107 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2106, i32 0, i32 1, !dbg !466
  %payload108 = load i64, ptr %pay.ptr107, align 8, !dbg !466
  %call109 = call i64 @BinaryExpr.__field_get_left(i64 %payload108), !dbg !467
  %left = alloca i64, align 8, !dbg !467
  store i64 %call109, ptr %left, align 8, !dbg !467
    #dbg_declare(ptr %left, !442, !DIExpression(), !468)
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !467
  %a.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !467
  %a.ptr112 = inttoptr i64 %call109 to ptr, !dbg !467
  %call113 = call i1 @expr_is_float(ptr %a.ptr111, ptr %a.ptr112), !dbg !467
  %p.nat114 = zext i1 %call113 to i64, !dbg !467
  %cond115 = trunc i64 %p.nat114 to i1, !dbg !467
  br i1 %cond115, label %then116, label %else117, !dbg !467

match.next105:                                    ; preds = %match.next89
  br label %match.arm129, !dbg !469

then116:                                          ; preds = %match.arm99
  ret i1 true, !dbg !470

else117:                                          ; preds = %match.arm99
  br label %merge118, !dbg !470

merge118:                                         ; preds = %else117
  %call119 = call i64 @BinaryExpr.__field_get_right(i64 %payload108), !dbg !471
  %right = alloca i64, align 8, !dbg !471
  store i64 %call119, ptr %right, align 8, !dbg !471
    #dbg_declare(ptr %right, !443, !DIExpression(), !472)
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !471
  %a.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !471
  %a.ptr122 = inttoptr i64 %call119 to ptr, !dbg !471
  %call123 = call i1 @expr_is_float(ptr %a.ptr121, ptr %a.ptr122), !dbg !471
  %p.nat124 = zext i1 %call123 to i64, !dbg !471
  %cond125 = trunc i64 %p.nat124 to i1, !dbg !471
  br i1 %cond125, label %then126, label %else127, !dbg !471

then126:                                          ; preds = %merge118
  ret i1 true, !dbg !473

else127:                                          ; preds = %merge118
  br label %merge128, !dbg !473

merge128:                                         ; preds = %else127
  ret i1 false, !dbg !469

match.arm129:                                     ; preds = %match.next105
  ret i1 false, !dbg !444
}

declare i64 @UnaryExpr.__field_get_x(i64)

define internal i64 @float_binop(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !474 {
entry:
  %ctx = alloca ptr, align 8, !dbg !445
  store ptr %0, ptr %ctx, align 8, !dbg !445
  %lhs = alloca i64, align 8, !dbg !445
  store i64 %1, ptr %lhs, align 8, !dbg !445
  %rhs = alloca i64, align 8, !dbg !445
  store i64 %2, ptr %rhs, align 8, !dbg !445
  %op = alloca i64, align 8, !dbg !445
  store i64 %3, ptr %op, align 8, !dbg !445
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !480
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !480
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !480
  %b = alloca i64, align 8, !dbg !480
  store i64 %fget, ptr %b, align 8, !dbg !480
    #dbg_declare(ptr %b, !476, !DIExpression(), !481)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !482
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !482
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !482
  %fget5 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr4), !dbg !482
  %call = call i64 @LLVMBuildBitCast(i64 %fget, i64 %lhs2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !482
  %fl = alloca i64, align 8, !dbg !482
  store i64 %call, ptr %fl, align 8, !dbg !482
    #dbg_declare(ptr %fl, !477, !DIExpression(), !483)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !484
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !484
  %fget9 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr8), !dbg !484
  %call10 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %rhs6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !484
  %fr = alloca i64, align 8, !dbg !484
  store i64 %call10, ptr %fr, align 8, !dbg !484
    #dbg_declare(ptr %fr, !478, !DIExpression(), !485)
  %result = alloca i64, align 8, !dbg !486
  store i64 0, ptr %result, align 8, !dbg !486
    #dbg_declare(ptr %result, !479, !DIExpression(), !487)
  %op11 = load i64, ptr %op, align 8, !dbg !486
  %eq = icmp eq i64 %op11, 0, !dbg !486
  %eq.i64 = zext i1 %eq to i64, !dbg !486
  %cond = trunc i64 %eq.i64 to i1, !dbg !486
  br i1 %cond, label %then, label %else, !dbg !486

then:                                             ; preds = %entry
  %call12 = call i64 @LLVMBuildFAdd(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !488
  store i64 %call12, ptr %result, align 8, !dbg !488
  br label %merge, !dbg !488

else:                                             ; preds = %entry
  br label %merge, !dbg !488

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !488
  %op13 = load i64, ptr %op, align 8, !dbg !488
  %eq14 = icmp eq i64 %op13, 1, !dbg !488
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !488
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !488
  br i1 %cond16, label %then17, label %else18, !dbg !488

then17:                                           ; preds = %merge
  %call20 = call i64 @LLVMBuildFSub(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !489
  store i64 %call20, ptr %result, align 8, !dbg !489
  br label %merge19, !dbg !489

else18:                                           ; preds = %merge
  br label %merge19, !dbg !489

merge19:                                          ; preds = %else18, %then17
  %ifval21 = phi i64 [ %call20, %then17 ], [ 0, %else18 ], !dbg !489
  %op22 = load i64, ptr %op, align 8, !dbg !489
  %eq23 = icmp eq i64 %op22, 2, !dbg !489
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !489
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !489
  br i1 %cond25, label %then26, label %else27, !dbg !489

then26:                                           ; preds = %merge19
  %call29 = call i64 @LLVMBuildFMul(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !490
  store i64 %call29, ptr %result, align 8, !dbg !490
  br label %merge28, !dbg !490

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !490

merge28:                                          ; preds = %else27, %then26
  %ifval30 = phi i64 [ %call29, %then26 ], [ 0, %else27 ], !dbg !490
  %op31 = load i64, ptr %op, align 8, !dbg !490
  %eq32 = icmp eq i64 %op31, 3, !dbg !490
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !490
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !490
  br i1 %cond34, label %then35, label %else36, !dbg !490

then35:                                           ; preds = %merge28
  %call38 = call i64 @LLVMBuildFDiv(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !491
  store i64 %call38, ptr %result, align 8, !dbg !491
  br label %merge37, !dbg !491

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !491

merge37:                                          ; preds = %else36, %then35
  %ifval39 = phi i64 [ %call38, %then35 ], [ 0, %else36 ], !dbg !491
  %result40 = load i64, ptr %result, align 8, !dbg !492
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !492
  %a.ptr = inttoptr i64 %ctx41 to ptr, !dbg !492
  %call42 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !492
  %call43 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %result40, i64 %call42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !492
  ret i64 %call43, !dbg !492
}

define internal i64 @float_cmp(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !140 {
entry:
  %ctx = alloca ptr, align 8, !dbg !492
  store ptr %0, ptr %ctx, align 8, !dbg !492
  %lhs = alloca i64, align 8, !dbg !492
  store i64 %1, ptr %lhs, align 8, !dbg !492
  %rhs = alloca i64, align 8, !dbg !492
  store i64 %2, ptr %rhs, align 8, !dbg !492
  %pred = alloca i64, align 8, !dbg !492
  store i64 %3, ptr %pred, align 8, !dbg !492
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !493
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !493
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !493
  %b = alloca i64, align 8, !dbg !493
  store i64 %fget, ptr %b, align 8, !dbg !493
    #dbg_declare(ptr %b, !142, !DIExpression(), !494)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !495
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !495
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !495
  %fget5 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr4), !dbg !495
  %call = call i64 @LLVMBuildBitCast(i64 %fget, i64 %lhs2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %fl = alloca i64, align 8, !dbg !495
  store i64 %call, ptr %fl, align 8, !dbg !495
    #dbg_declare(ptr %fl, !143, !DIExpression(), !496)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !497
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !497
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !497
  %fget9 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr8), !dbg !497
  %call10 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %rhs6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !497
  %fr = alloca i64, align 8, !dbg !497
  store i64 %call10, ptr %fr, align 8, !dbg !497
    #dbg_declare(ptr %fr, !144, !DIExpression(), !498)
  %pred11 = load i64, ptr %pred, align 8, !dbg !499
  %call12 = call i64 @LLVMBuildFCmp(i64 %fget, i64 %pred11, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !499
  %cmp = alloca i64, align 8, !dbg !499
  store i64 %call12, ptr %cmp, align 8, !dbg !499
    #dbg_declare(ptr %cmp, !145, !DIExpression(), !500)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !139
  %a.ptr = inttoptr i64 %ctx13 to ptr, !dbg !139
  %call14 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !139
  %call15 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call12, i64 %call14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !139
  ret i64 %call15, !dbg !139
}

declare i64 @TokenKind.KwAnd()

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @TokenKind.KwOr()

declare i64 @interp_concat(i64, i64, i64)

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.Star()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.Percent()

declare i64 @TokenKind.Amp()

declare i64 @TokenKind.Pipe()

declare i64 @TokenKind.Caret()

declare i64 @TokenKind.Shl()

declare i64 @TokenKind.Shr()

declare i64 @TokenKind.Eq()

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @TokenKind.NotEq()

declare i64 @TokenKind.Lt()

declare i64 @TokenKind.LtEq()

declare i64 @TokenKind.Gt()

declare i64 @TokenKind.GtEq()

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @TokenKind.Tilde()

declare i64 @TokenKind.KwNot()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__expr_str_eq", linkageName: "__expr_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 116, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "codegen_expr", linkageName: "codegen_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "body", scope: !6, file: !1, line: 139, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "inner", scope: !6, file: !1, line: 161, type: !9)
!11 = !DILocation(line: 162, column: 13, scope: !6)
!12 = !DILocation(line: 165, column: 5, scope: !6)
!13 = !DILocation(line: 128, column: 29, scope: !6)
!14 = !DILocation(line: 129, column: 31, scope: !6)
!15 = !DILocation(line: 130, column: 30, scope: !6)
!16 = !DILocation(line: 131, column: 32, scope: !6)
!17 = !DILocation(line: 132, column: 28, scope: !6)
!18 = !DILocation(line: 133, column: 29, scope: !6)
!19 = !DILocation(line: 134, column: 28, scope: !6)
!20 = !DILocation(line: 135, column: 27, scope: !6)
!21 = !DILocation(line: 136, column: 25, scope: !6)
!22 = !DILocation(line: 137, column: 29, scope: !6)
!23 = !DILocation(line: 139, column: 13, scope: !6)
!24 = !DILocation(line: 139, scope: !6)
!25 = !DILocation(line: 140, column: 13, scope: !6)
!26 = !DILocation(line: 142, column: 28, scope: !6)
!27 = !DILocation(line: 143, column: 28, scope: !6)
!28 = !DILocation(line: 144, column: 36, scope: !6)
!29 = !DILocation(line: 145, column: 35, scope: !6)
!30 = !DILocation(line: 146, column: 28, scope: !6)
!31 = !DILocation(line: 147, column: 32, scope: !6)
!32 = !DILocation(line: 148, column: 31, scope: !6)
!33 = !DILocation(line: 150, column: 13, scope: !6)
!34 = !DILocation(line: 152, column: 30, scope: !6)
!35 = !DILocation(line: 154, column: 13, scope: !6)
!36 = !DILocation(line: 156, column: 28, scope: !6)
!37 = !DILocation(line: 157, column: 31, scope: !6)
!38 = !DILocation(line: 161, column: 13, scope: !6)
!39 = !DILocation(line: 161, scope: !6)
!40 = distinct !DISubprogram(name: "codegen_int_lit", linkageName: "codegen_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "val", scope: !40, file: !1, line: 174, type: !9)
!43 = !DILocation(line: 174, column: 5, scope: !40)
!44 = !DILocation(line: 174, scope: !40)
!45 = !DILocation(line: 175, column: 5, scope: !40)
!46 = distinct !DISubprogram(name: "codegen_float_lit", linkageName: "codegen_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49}
!48 = !DILocalVariable(name: "len", scope: !46, file: !1, line: 179, type: !9)
!49 = !DILocalVariable(name: "float_val", scope: !46, file: !1, line: 180, type: !9)
!50 = !DILocation(line: 179, column: 5, scope: !46)
!51 = !DILocation(line: 179, scope: !46)
!52 = !DILocation(line: 180, column: 5, scope: !46)
!53 = !DILocation(line: 180, scope: !46)
!54 = !DILocation(line: 181, column: 5, scope: !46)
!55 = distinct !DISubprogram(name: "codegen_bool_lit", linkageName: "codegen_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 186, column: 9, scope: !55)
!57 = !DILocation(line: 188, column: 5, scope: !55)
!58 = distinct !DISubprogram(name: "codegen_ident", linkageName: "codegen_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61, !62, !63}
!60 = !DILocalVariable(name: "val", scope: !58, file: !1, line: 198, type: !9)
!61 = !DILocalVariable(name: "sym_type", scope: !58, file: !1, line: 206, type: !9)
!62 = !DILocalVariable(name: "loaded", scope: !58, file: !1, line: 208, type: !9)
!63 = !DILocalVariable(name: "fn_val", scope: !58, file: !1, line: 217, type: !9)
!64 = !DILocation(line: 198, column: 5, scope: !58)
!65 = !DILocation(line: 198, scope: !58)
!66 = !DILocation(line: 214, column: 9, scope: !58)
!67 = !DILocation(line: 217, column: 5, scope: !58)
!68 = !DILocation(line: 217, scope: !58)
!69 = !DILocation(line: 212, column: 13, scope: !58)
!70 = !DILocation(line: 206, column: 17, scope: !58)
!71 = !DILocation(line: 206, scope: !58)
!72 = !DILocation(line: 209, column: 21, scope: !58)
!73 = !DILocation(line: 208, column: 21, scope: !58)
!74 = !DILocation(line: 208, scope: !58)
!75 = !DILocation(line: 218, column: 22, scope: !58)
!76 = !DILocation(line: 219, column: 5, scope: !58)
!77 = distinct !DISubprogram(name: "codegen_binary", linkageName: "codegen_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138}
!79 = !DILocalVariable(name: "b", scope: !77, file: !1, line: 417, type: !9)
!80 = !DILocalVariable(name: "lhs", scope: !77, file: !1, line: 422, type: !9)
!81 = !DILocalVariable(name: "lhs_i1", scope: !77, file: !1, line: 424, type: !9)
!82 = !DILocalVariable(name: "fn_val", scope: !77, file: !1, line: 425, type: !9)
!83 = !DILocalVariable(name: "rhs_bb", scope: !77, file: !1, line: 426, type: !9)
!84 = !DILocalVariable(name: "merge_bb", scope: !77, file: !1, line: 427, type: !9)
!85 = !DILocalVariable(name: "lhs_bb", scope: !77, file: !1, line: 429, type: !9)
!86 = !DILocalVariable(name: "rhs", scope: !77, file: !1, line: 431, type: !9)
!87 = !DILocalVariable(name: "rhs_i1", scope: !77, file: !1, line: 432, type: !9)
!88 = !DILocalVariable(name: "rhs_exit", scope: !77, file: !1, line: 433, type: !9)
!89 = !DILocalVariable(name: "phi", scope: !77, file: !1, line: 436, type: !9)
!90 = !DILocalVariable(name: "lhs", scope: !77, file: !1, line: 441, type: !9)
!91 = !DILocalVariable(name: "lhs_i1", scope: !77, file: !1, line: 443, type: !9)
!92 = !DILocalVariable(name: "fn_val", scope: !77, file: !1, line: 444, type: !9)
!93 = !DILocalVariable(name: "rhs_bb", scope: !77, file: !1, line: 445, type: !9)
!94 = !DILocalVariable(name: "merge_bb", scope: !77, file: !1, line: 446, type: !9)
!95 = !DILocalVariable(name: "lhs_bb", scope: !77, file: !1, line: 448, type: !9)
!96 = !DILocalVariable(name: "rhs", scope: !77, file: !1, line: 450, type: !9)
!97 = !DILocalVariable(name: "rhs_exit", scope: !77, file: !1, line: 451, type: !9)
!98 = !DILocalVariable(name: "phi", scope: !77, file: !1, line: 454, type: !9)
!99 = !DILocalVariable(name: "lhs", scope: !77, file: !1, line: 461, type: !9)
!100 = !DILocalVariable(name: "rhs", scope: !77, file: !1, line: 462, type: !9)
!101 = !DILocalVariable(name: "seq_fn", scope: !77, file: !1, line: 505, type: !9)
!102 = !DILocalVariable(name: "seq_args", scope: !77, file: !1, line: 506, type: !9)
!103 = !DILocalVariable(name: "seq_ptypes", scope: !77, file: !1, line: 510, type: !9)
!104 = !DILocalVariable(name: "seq_ty", scope: !77, file: !1, line: 513, type: !9)
!105 = !DILocalVariable(name: "seq_ty", scope: !77, file: !1, line: 516, type: !9)
!106 = !DILocalVariable(name: "seq_fn", scope: !77, file: !1, line: 520, type: !9)
!107 = !DILocalVariable(name: "seq_args", scope: !77, file: !1, line: 521, type: !9)
!108 = !DILocalVariable(name: "seq_ptypes", scope: !77, file: !1, line: 525, type: !9)
!109 = !DILocalVariable(name: "seq_ty", scope: !77, file: !1, line: 528, type: !9)
!110 = !DILocalVariable(name: "seq_ty", scope: !77, file: !1, line: 531, type: !9)
!111 = !DILocalVariable(name: "cmp", scope: !77, file: !1, line: 537, type: !9)
!112 = !DILocalVariable(name: "sne_fn", scope: !77, file: !1, line: 543, type: !9)
!113 = !DILocalVariable(name: "sne_args", scope: !77, file: !1, line: 544, type: !9)
!114 = !DILocalVariable(name: "sne_ptypes", scope: !77, file: !1, line: 548, type: !9)
!115 = !DILocalVariable(name: "sne_ty", scope: !77, file: !1, line: 551, type: !9)
!116 = !DILocalVariable(name: "eq_result", scope: !77, file: !1, line: 552, type: !9)
!117 = !DILocalVariable(name: "zero", scope: !77, file: !1, line: 553, type: !9)
!118 = !DILocalVariable(name: "neq", scope: !77, file: !1, line: 554, type: !9)
!119 = !DILocalVariable(name: "sne_ty", scope: !77, file: !1, line: 557, type: !9)
!120 = !DILocalVariable(name: "eq_result", scope: !77, file: !1, line: 558, type: !9)
!121 = !DILocalVariable(name: "zero", scope: !77, file: !1, line: 559, type: !9)
!122 = !DILocalVariable(name: "neq", scope: !77, file: !1, line: 560, type: !9)
!123 = !DILocalVariable(name: "sne_fn", scope: !77, file: !1, line: 564, type: !9)
!124 = !DILocalVariable(name: "sne_args", scope: !77, file: !1, line: 565, type: !9)
!125 = !DILocalVariable(name: "sne_ptypes", scope: !77, file: !1, line: 569, type: !9)
!126 = !DILocalVariable(name: "sne_ty", scope: !77, file: !1, line: 572, type: !9)
!127 = !DILocalVariable(name: "eq_result", scope: !77, file: !1, line: 573, type: !9)
!128 = !DILocalVariable(name: "zero", scope: !77, file: !1, line: 574, type: !9)
!129 = !DILocalVariable(name: "neq", scope: !77, file: !1, line: 575, type: !9)
!130 = !DILocalVariable(name: "sne_ty", scope: !77, file: !1, line: 578, type: !9)
!131 = !DILocalVariable(name: "eq_result", scope: !77, file: !1, line: 579, type: !9)
!132 = !DILocalVariable(name: "zero", scope: !77, file: !1, line: 580, type: !9)
!133 = !DILocalVariable(name: "neq", scope: !77, file: !1, line: 581, type: !9)
!134 = !DILocalVariable(name: "cmp", scope: !77, file: !1, line: 587, type: !9)
!135 = !DILocalVariable(name: "cmp", scope: !77, file: !1, line: 594, type: !9)
!136 = !DILocalVariable(name: "cmp", scope: !77, file: !1, line: 601, type: !9)
!137 = !DILocalVariable(name: "cmp", scope: !77, file: !1, line: 608, type: !9)
!138 = !DILocalVariable(name: "cmp", scope: !77, file: !1, line: 615, type: !9)
!139 = !DILocation(line: 413, column: 5, scope: !140)
!140 = distinct !DISubprogram(name: "float_cmp", linkageName: "float_cmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145}
!142 = !DILocalVariable(name: "b", scope: !140, file: !1, line: 409, type: !9)
!143 = !DILocalVariable(name: "fl", scope: !140, file: !1, line: 410, type: !9)
!144 = !DILocalVariable(name: "fr", scope: !140, file: !1, line: 411, type: !9)
!145 = !DILocalVariable(name: "cmp", scope: !140, file: !1, line: 412, type: !9)
!146 = !DILocation(line: 417, column: 5, scope: !77)
!147 = !DILocation(line: 417, scope: !77)
!148 = !DILocation(line: 456, column: 13, scope: !77)
!149 = !DILocation(line: 461, column: 5, scope: !77)
!150 = !DILocation(line: 461, scope: !77)
!151 = !DILocation(line: 462, column: 5, scope: !77)
!152 = !DILocation(line: 462, scope: !77)
!153 = !DILocation(line: 422, column: 13, scope: !77)
!154 = !DILocation(line: 422, scope: !77)
!155 = !DILocation(line: 438, column: 13, scope: !77)
!156 = !DILocation(line: 423, column: 27, scope: !77)
!157 = !DILocation(line: 424, column: 13, scope: !77)
!158 = !DILocation(line: 424, scope: !77)
!159 = !DILocation(line: 425, column: 13, scope: !77)
!160 = !DILocation(line: 425, scope: !77)
!161 = !DILocation(line: 426, column: 13, scope: !77)
!162 = !DILocation(line: 426, scope: !77)
!163 = !DILocation(line: 427, column: 13, scope: !77)
!164 = !DILocation(line: 427, scope: !77)
!165 = !DILocation(line: 429, column: 13, scope: !77)
!166 = !DILocation(line: 429, scope: !77)
!167 = !DILocation(line: 431, column: 13, scope: !77)
!168 = !DILocation(line: 431, scope: !77)
!169 = !DILocation(line: 432, column: 13, scope: !77)
!170 = !DILocation(line: 432, scope: !77)
!171 = !DILocation(line: 433, column: 13, scope: !77)
!172 = !DILocation(line: 433, scope: !77)
!173 = !DILocation(line: 436, column: 13, scope: !77)
!174 = !DILocation(line: 436, scope: !77)
!175 = !DILocation(line: 441, column: 13, scope: !77)
!176 = !DILocation(line: 441, scope: !77)
!177 = !DILocation(line: 442, column: 27, scope: !77)
!178 = !DILocation(line: 443, column: 13, scope: !77)
!179 = !DILocation(line: 443, scope: !77)
!180 = !DILocation(line: 444, column: 13, scope: !77)
!181 = !DILocation(line: 444, scope: !77)
!182 = !DILocation(line: 445, column: 13, scope: !77)
!183 = !DILocation(line: 445, scope: !77)
!184 = !DILocation(line: 446, column: 13, scope: !77)
!185 = !DILocation(line: 446, scope: !77)
!186 = !DILocation(line: 448, column: 13, scope: !77)
!187 = !DILocation(line: 448, scope: !77)
!188 = !DILocation(line: 450, column: 13, scope: !77)
!189 = !DILocation(line: 450, scope: !77)
!190 = !DILocation(line: 451, column: 13, scope: !77)
!191 = !DILocation(line: 451, scope: !77)
!192 = !DILocation(line: 454, column: 13, scope: !77)
!193 = !DILocation(line: 454, scope: !77)
!194 = !DILocation(line: 465, column: 19, scope: !77)
!195 = !DILocation(line: 466, column: 19, scope: !77)
!196 = !DILocation(line: 620, column: 13, scope: !77)
!197 = !DILocation(line: 623, column: 5, scope: !77)
!198 = !DILocation(line: 476, column: 13, scope: !77)
!199 = !DILocation(line: 471, column: 17, scope: !77)
!200 = !DILocation(line: 474, column: 17, scope: !77)
!201 = !DILocation(line: 482, column: 13, scope: !77)
!202 = !DILocation(line: 480, column: 17, scope: !77)
!203 = !DILocation(line: 488, column: 13, scope: !77)
!204 = !DILocation(line: 486, column: 17, scope: !77)
!205 = !DILocation(line: 494, column: 13, scope: !77)
!206 = !DILocation(line: 492, column: 17, scope: !77)
!207 = !DILocation(line: 496, column: 32, scope: !77)
!208 = !DILocation(line: 497, column: 28, scope: !77)
!209 = !DILocation(line: 498, column: 29, scope: !77)
!210 = !DILocation(line: 499, column: 30, scope: !77)
!211 = !DILocation(line: 500, column: 28, scope: !77)
!212 = !DILocation(line: 501, column: 28, scope: !77)
!213 = !DILocation(line: 538, column: 13, scope: !77)
!214 = !DILocation(line: 505, column: 17, scope: !77)
!215 = !DILocation(line: 505, scope: !77)
!216 = !DILocation(line: 506, column: 17, scope: !77)
!217 = !DILocation(line: 506, scope: !77)
!218 = !DILocation(line: 517, column: 17, scope: !77)
!219 = !DILocation(line: 510, column: 21, scope: !77)
!220 = !DILocation(line: 510, scope: !77)
!221 = !DILocation(line: 513, column: 21, scope: !77)
!222 = !DILocation(line: 513, scope: !77)
!223 = !DILocation(line: 514, column: 21, scope: !77)
!224 = !DILocation(line: 516, column: 17, scope: !77)
!225 = !DILocation(line: 516, scope: !77)
!226 = !DILocation(line: 520, column: 17, scope: !77)
!227 = !DILocation(line: 520, scope: !77)
!228 = !DILocation(line: 521, column: 17, scope: !77)
!229 = !DILocation(line: 521, scope: !77)
!230 = !DILocation(line: 532, column: 17, scope: !77)
!231 = !DILocation(line: 525, column: 21, scope: !77)
!232 = !DILocation(line: 525, scope: !77)
!233 = !DILocation(line: 528, column: 21, scope: !77)
!234 = !DILocation(line: 528, scope: !77)
!235 = !DILocation(line: 529, column: 21, scope: !77)
!236 = !DILocation(line: 531, column: 17, scope: !77)
!237 = !DILocation(line: 531, scope: !77)
!238 = !DILocation(line: 535, column: 17, scope: !77)
!239 = !DILocation(line: 537, column: 13, scope: !77)
!240 = !DILocation(line: 537, scope: !77)
!241 = !DILocation(line: 588, column: 13, scope: !77)
!242 = !DILocation(line: 543, column: 17, scope: !77)
!243 = !DILocation(line: 543, scope: !77)
!244 = !DILocation(line: 544, column: 17, scope: !77)
!245 = !DILocation(line: 544, scope: !77)
!246 = !DILocation(line: 561, column: 17, scope: !77)
!247 = !DILocation(line: 548, column: 21, scope: !77)
!248 = !DILocation(line: 548, scope: !77)
!249 = !DILocation(line: 551, column: 21, scope: !77)
!250 = !DILocation(line: 551, scope: !77)
!251 = !DILocation(line: 552, column: 21, scope: !77)
!252 = !DILocation(line: 552, scope: !77)
!253 = !DILocation(line: 553, column: 21, scope: !77)
!254 = !DILocation(line: 553, scope: !77)
!255 = !DILocation(line: 554, column: 21, scope: !77)
!256 = !DILocation(line: 554, scope: !77)
!257 = !DILocation(line: 555, column: 21, scope: !77)
!258 = !DILocation(line: 557, column: 17, scope: !77)
!259 = !DILocation(line: 557, scope: !77)
!260 = !DILocation(line: 558, column: 17, scope: !77)
!261 = !DILocation(line: 558, scope: !77)
!262 = !DILocation(line: 559, column: 17, scope: !77)
!263 = !DILocation(line: 559, scope: !77)
!264 = !DILocation(line: 560, column: 17, scope: !77)
!265 = !DILocation(line: 560, scope: !77)
!266 = !DILocation(line: 564, column: 17, scope: !77)
!267 = !DILocation(line: 564, scope: !77)
!268 = !DILocation(line: 565, column: 17, scope: !77)
!269 = !DILocation(line: 565, scope: !77)
!270 = !DILocation(line: 582, column: 17, scope: !77)
!271 = !DILocation(line: 569, column: 21, scope: !77)
!272 = !DILocation(line: 569, scope: !77)
!273 = !DILocation(line: 572, column: 21, scope: !77)
!274 = !DILocation(line: 572, scope: !77)
!275 = !DILocation(line: 573, column: 21, scope: !77)
!276 = !DILocation(line: 573, scope: !77)
!277 = !DILocation(line: 574, column: 21, scope: !77)
!278 = !DILocation(line: 574, scope: !77)
!279 = !DILocation(line: 575, column: 21, scope: !77)
!280 = !DILocation(line: 575, scope: !77)
!281 = !DILocation(line: 576, column: 21, scope: !77)
!282 = !DILocation(line: 578, column: 17, scope: !77)
!283 = !DILocation(line: 578, scope: !77)
!284 = !DILocation(line: 579, column: 17, scope: !77)
!285 = !DILocation(line: 579, scope: !77)
!286 = !DILocation(line: 580, column: 17, scope: !77)
!287 = !DILocation(line: 580, scope: !77)
!288 = !DILocation(line: 581, column: 17, scope: !77)
!289 = !DILocation(line: 581, scope: !77)
!290 = !DILocation(line: 585, column: 17, scope: !77)
!291 = !DILocation(line: 587, column: 13, scope: !77)
!292 = !DILocation(line: 587, scope: !77)
!293 = !DILocation(line: 595, column: 13, scope: !77)
!294 = !DILocation(line: 592, column: 17, scope: !77)
!295 = !DILocation(line: 594, column: 13, scope: !77)
!296 = !DILocation(line: 594, scope: !77)
!297 = !DILocation(line: 602, column: 13, scope: !77)
!298 = !DILocation(line: 599, column: 17, scope: !77)
!299 = !DILocation(line: 601, column: 13, scope: !77)
!300 = !DILocation(line: 601, scope: !77)
!301 = !DILocation(line: 609, column: 13, scope: !77)
!302 = !DILocation(line: 606, column: 17, scope: !77)
!303 = !DILocation(line: 608, column: 13, scope: !77)
!304 = !DILocation(line: 608, scope: !77)
!305 = !DILocation(line: 616, column: 13, scope: !77)
!306 = !DILocation(line: 613, column: 17, scope: !77)
!307 = !DILocation(line: 615, column: 13, scope: !77)
!308 = !DILocation(line: 615, scope: !77)
!309 = distinct !DISubprogram(name: "codegen_unary", linkageName: "codegen_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311, !312, !313, !314, !315, !316, !317}
!311 = !DILocalVariable(name: "e_x", scope: !309, file: !1, line: 632, type: !9)
!312 = !DILocalVariable(name: "operand", scope: !309, file: !1, line: 633, type: !9)
!313 = !DILocalVariable(name: "b", scope: !309, file: !1, line: 634, type: !9)
!314 = !DILocalVariable(name: "fv", scope: !309, file: !1, line: 640, type: !9)
!315 = !DILocalVariable(name: "neg", scope: !309, file: !1, line: 641, type: !9)
!316 = !DILocalVariable(name: "zero", scope: !309, file: !1, line: 648, type: !9)
!317 = !DILocalVariable(name: "cmp", scope: !309, file: !1, line: 649, type: !9)
!318 = !DILocation(line: 632, column: 5, scope: !309)
!319 = !DILocation(line: 632, scope: !309)
!320 = !DILocation(line: 633, column: 5, scope: !309)
!321 = !DILocation(line: 633, scope: !309)
!322 = !DILocation(line: 634, column: 5, scope: !309)
!323 = !DILocation(line: 634, scope: !309)
!324 = !DILocation(line: 658, column: 13, scope: !309)
!325 = !DILocation(line: 661, column: 5, scope: !309)
!326 = !DILocation(line: 637, column: 30, scope: !309)
!327 = !DILocation(line: 644, column: 13, scope: !309)
!328 = !DILocation(line: 640, column: 17, scope: !309)
!329 = !DILocation(line: 640, scope: !309)
!330 = !DILocation(line: 641, column: 17, scope: !309)
!331 = !DILocation(line: 641, scope: !309)
!332 = !DILocation(line: 642, column: 17, scope: !309)
!333 = !DILocation(line: 648, column: 13, scope: !309)
!334 = !DILocation(line: 648, scope: !309)
!335 = !DILocation(line: 649, column: 13, scope: !309)
!336 = !DILocation(line: 649, scope: !309)
!337 = !DILocation(line: 650, column: 13, scope: !309)
!338 = !DILocation(line: 654, column: 13, scope: !309)
!339 = distinct !DISubprogram(name: "expr_is_string", linkageName: "expr_is_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !340)
!340 = !{!341, !342, !343, !344, !345, !346, !347}
!341 = !DILocalVariable(name: "t", scope: !339, file: !1, line: 231, type: !9)
!342 = !DILocalVariable(name: "callee_name", scope: !339, file: !1, line: 236, type: !9)
!343 = !DILocalVariable(name: "ret_type", scope: !339, file: !1, line: 250, type: !9)
!344 = !DILocalVariable(name: "ft", scope: !339, file: !1, line: 256, type: !9)
!345 = !DILocalVariable(name: "fname", scope: !339, file: !1, line: 260, type: !9)
!346 = !DILocalVariable(name: "left", scope: !339, file: !1, line: 269, type: !9)
!347 = !DILocalVariable(name: "right", scope: !339, file: !1, line: 271, type: !9)
!348 = !DILocation(line: 276, column: 16, scope: !339)
!349 = !DILocation(line: 278, column: 5, scope: !339)
!350 = !DILocation(line: 229, column: 32, scope: !339)
!351 = !DILocation(line: 231, column: 13, scope: !339)
!352 = !DILocation(line: 231, scope: !339)
!353 = !DILocation(line: 233, column: 13, scope: !339)
!354 = !DILocation(line: 232, column: 45, scope: !339)
!355 = !DILocation(line: 236, column: 13, scope: !339)
!356 = !DILocation(line: 236, scope: !339)
!357 = !DILocation(line: 252, column: 13, scope: !339)
!358 = !DILocation(line: 237, column: 65, scope: !339)
!359 = !DILocation(line: 238, column: 69, scope: !339)
!360 = !DILocation(line: 239, column: 56, scope: !339)
!361 = !DILocation(line: 240, column: 52, scope: !339)
!362 = !DILocation(line: 241, column: 54, scope: !339)
!363 = !DILocation(line: 242, column: 53, scope: !339)
!364 = !DILocation(line: 243, column: 57, scope: !339)
!365 = !DILocation(line: 244, column: 57, scope: !339)
!366 = !DILocation(line: 245, column: 56, scope: !339)
!367 = !DILocation(line: 246, column: 55, scope: !339)
!368 = !DILocation(line: 247, column: 58, scope: !339)
!369 = !DILocation(line: 248, column: 58, scope: !339)
!370 = !DILocation(line: 250, column: 13, scope: !339)
!371 = !DILocation(line: 250, scope: !339)
!372 = !DILocation(line: 251, column: 52, scope: !339)
!373 = !DILocation(line: 256, column: 13, scope: !339)
!374 = !DILocation(line: 256, scope: !339)
!375 = !DILocation(line: 264, column: 13, scope: !339)
!376 = !DILocation(line: 257, column: 46, scope: !339)
!377 = !DILocation(line: 258, column: 44, scope: !339)
!378 = !DILocation(line: 260, column: 13, scope: !339)
!379 = !DILocation(line: 260, scope: !339)
!380 = !DILocation(line: 261, column: 49, scope: !339)
!381 = !DILocation(line: 262, column: 47, scope: !339)
!382 = !DILocation(line: 263, column: 48, scope: !339)
!383 = !DILocation(line: 274, column: 13, scope: !339)
!384 = !DILocation(line: 269, column: 17, scope: !339)
!385 = !DILocation(line: 269, scope: !339)
!386 = !DILocation(line: 272, column: 50, scope: !339)
!387 = !DILocation(line: 270, column: 49, scope: !339)
!388 = !DILocation(line: 271, column: 17, scope: !339)
!389 = !DILocation(line: 271, scope: !339)
!390 = distinct !DISubprogram(name: "detect_callee_name", linkageName: "detect_callee_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!391 = !DILocation(line: 286, column: 16, scope: !390)
!392 = !DILocation(line: 288, column: 5, scope: !390)
!393 = !DILocation(line: 284, column: 29, scope: !390)
!394 = !DILocation(line: 285, column: 29, scope: !390)
!395 = distinct !DISubprogram(name: "infer_field_expr_type", linkageName: "infer_field_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !396)
!396 = !{!397, !398, !399, !400}
!397 = !DILocalVariable(name: "fx", scope: !395, file: !1, line: 299, type: !9)
!398 = !DILocalVariable(name: "ff", scope: !395, file: !1, line: 300, type: !9)
!399 = !DILocalVariable(name: "recv_type", scope: !395, file: !1, line: 301, type: !9)
!400 = !DILocalVariable(name: "cn", scope: !395, file: !1, line: 307, type: !9)
!401 = !DILocation(line: 314, column: 13, scope: !395)
!402 = !DILocation(line: 318, column: 5, scope: !395)
!403 = !DILocation(line: 296, column: 13, scope: !395)
!404 = !DILocation(line: 299, column: 13, scope: !395)
!405 = !DILocation(line: 299, scope: !395)
!406 = !DILocation(line: 300, column: 13, scope: !395)
!407 = !DILocation(line: 300, scope: !395)
!408 = !DILocation(line: 301, column: 13, scope: !395)
!409 = !DILocation(line: 301, scope: !395)
!410 = !DILocation(line: 303, column: 17, scope: !395)
!411 = !DILocation(line: 307, column: 13, scope: !395)
!412 = !DILocation(line: 307, scope: !395)
!413 = !DILocation(line: 309, column: 17, scope: !395)
!414 = distinct !DISubprogram(name: "infer_index_elem_type", linkageName: "infer_index_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !415)
!415 = !{!416, !417, !418, !419, !420}
!416 = !DILocalVariable(name: "inner", scope: !414, file: !1, line: 330, type: !9)
!417 = !DILocalVariable(name: "fx", scope: !414, file: !1, line: 336, type: !9)
!418 = !DILocalVariable(name: "ff", scope: !414, file: !1, line: 337, type: !9)
!419 = !DILocalVariable(name: "recv_type", scope: !414, file: !1, line: 338, type: !9)
!420 = !DILocalVariable(name: "cn", scope: !414, file: !1, line: 344, type: !9)
!421 = !DILocation(line: 330, column: 5, scope: !414)
!422 = !DILocation(line: 330, scope: !414)
!423 = !DILocation(line: 346, column: 17, scope: !414)
!424 = !DILocation(line: 351, column: 5, scope: !414)
!425 = !DILocation(line: 333, column: 13, scope: !414)
!426 = !DILocation(line: 336, column: 13, scope: !414)
!427 = !DILocation(line: 336, scope: !414)
!428 = !DILocation(line: 337, column: 13, scope: !414)
!429 = !DILocation(line: 337, scope: !414)
!430 = !DILocation(line: 338, column: 13, scope: !414)
!431 = !DILocation(line: 338, scope: !414)
!432 = !DILocation(line: 340, column: 17, scope: !414)
!433 = !DILocation(line: 344, column: 13, scope: !414)
!434 = !DILocation(line: 344, scope: !414)
!435 = distinct !DISubprogram(name: "expr_is_float", linkageName: "expr_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !436)
!436 = !{!437, !438, !439, !440, !441, !442, !443}
!437 = !DILocalVariable(name: "t", scope: !435, file: !1, line: 359, type: !9)
!438 = !DILocalVariable(name: "callee_name", scope: !435, file: !1, line: 365, type: !9)
!439 = !DILocalVariable(name: "ret_type", scope: !435, file: !1, line: 366, type: !9)
!440 = !DILocalVariable(name: "ft", scope: !435, file: !1, line: 372, type: !9)
!441 = !DILocalVariable(name: "inner", scope: !435, file: !1, line: 378, type: !9)
!442 = !DILocalVariable(name: "left", scope: !435, file: !1, line: 382, type: !9)
!443 = !DILocalVariable(name: "right", scope: !435, file: !1, line: 384, type: !9)
!444 = !DILocation(line: 388, column: 16, scope: !435)
!445 = !DILocation(line: 390, column: 5, scope: !435)
!446 = !DILocation(line: 357, column: 31, scope: !435)
!447 = !DILocation(line: 359, column: 13, scope: !435)
!448 = !DILocation(line: 359, scope: !435)
!449 = !DILocation(line: 362, column: 13, scope: !435)
!450 = !DILocation(line: 360, column: 42, scope: !435)
!451 = !DILocation(line: 361, column: 42, scope: !435)
!452 = !DILocation(line: 365, column: 13, scope: !435)
!453 = !DILocation(line: 365, scope: !435)
!454 = !DILocation(line: 366, column: 13, scope: !435)
!455 = !DILocation(line: 366, scope: !435)
!456 = !DILocation(line: 369, column: 13, scope: !435)
!457 = !DILocation(line: 367, column: 49, scope: !435)
!458 = !DILocation(line: 368, column: 49, scope: !435)
!459 = !DILocation(line: 372, column: 13, scope: !435)
!460 = !DILocation(line: 372, scope: !435)
!461 = !DILocation(line: 375, column: 13, scope: !435)
!462 = !DILocation(line: 373, column: 43, scope: !435)
!463 = !DILocation(line: 374, column: 43, scope: !435)
!464 = !DILocation(line: 378, column: 13, scope: !435)
!465 = !DILocation(line: 378, scope: !435)
!466 = !DILocation(line: 379, column: 13, scope: !435)
!467 = !DILocation(line: 382, column: 13, scope: !435)
!468 = !DILocation(line: 382, scope: !435)
!469 = !DILocation(line: 386, column: 13, scope: !435)
!470 = !DILocation(line: 383, column: 44, scope: !435)
!471 = !DILocation(line: 384, column: 13, scope: !435)
!472 = !DILocation(line: 384, scope: !435)
!473 = !DILocation(line: 385, column: 45, scope: !435)
!474 = distinct !DISubprogram(name: "float_binop", linkageName: "float_binop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !475)
!475 = !{!476, !477, !478, !479}
!476 = !DILocalVariable(name: "b", scope: !474, file: !1, line: 396, type: !9)
!477 = !DILocalVariable(name: "fl", scope: !474, file: !1, line: 397, type: !9)
!478 = !DILocalVariable(name: "fr", scope: !474, file: !1, line: 398, type: !9)
!479 = !DILocalVariable(name: "result", scope: !474, file: !1, line: 399, type: !9)
!480 = !DILocation(line: 396, column: 5, scope: !474)
!481 = !DILocation(line: 396, scope: !474)
!482 = !DILocation(line: 397, column: 5, scope: !474)
!483 = !DILocation(line: 397, scope: !474)
!484 = !DILocation(line: 398, column: 5, scope: !474)
!485 = !DILocation(line: 398, scope: !474)
!486 = !DILocation(line: 399, column: 5, scope: !474)
!487 = !DILocation(line: 399, scope: !474)
!488 = !DILocation(line: 400, column: 25, scope: !474)
!489 = !DILocation(line: 401, column: 25, scope: !474)
!490 = !DILocation(line: 402, column: 25, scope: !474)
!491 = !DILocation(line: 403, column: 25, scope: !474)
!492 = !DILocation(line: 404, column: 5, scope: !474)
!493 = !DILocation(line: 409, column: 5, scope: !140)
!494 = !DILocation(line: 409, scope: !140)
!495 = !DILocation(line: 410, column: 5, scope: !140)
!496 = !DILocation(line: 410, scope: !140)
!497 = !DILocation(line: 411, column: 5, scope: !140)
!498 = !DILocation(line: 411, scope: !140)
!499 = !DILocation(line: 412, column: 5, scope: !140)
!500 = !DILocation(line: 412, scope: !140)
