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
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.34 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fr\00" }>
@.vstr.35 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fadd\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fsub\00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fmul\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fdiv\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.i64\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fr\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fcmp\00" }>
@.vstr.43 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fcmp.i64\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"and.l\00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"and.rhs\00" }>
@.vstr.46 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"and.merge\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"and.r\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.49 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"or.l\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"or.rhs\00" }>
@.vstr.51 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"or.merge\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"add\00" }>
@.vstr.54 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"sub\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mul\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"div\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"rem\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"xor\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shr\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.64 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.66 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.67 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.68 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"eq\00" }>
@.vstr.70 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"eq.i64\00" }>
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.72 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.73 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.74 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.75 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.76 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.77 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.78 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.80 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.81 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.82 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.83 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.85 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ne\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ne.i64\00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"lt\00" }>
@.vstr.88 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"lt.i64\00" }>
@.vstr.89 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"le\00" }>
@.vstr.90 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"le.i64\00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"gt\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"gt.i64\00" }>
@.vstr.93 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ge\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ge.i64\00" }>
@.vstr.95 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"unsupported binary operator in codegen\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bitnot\00" }>
@.vstr.97 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fv\00" }>
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fneg\00" }>
@.vstr.99 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fneg.i64\00" }>
@.vstr.100 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"neg\00" }>
@.vstr.101 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"not.cmp\00" }>
@.vstr.102 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"not\00" }>
@.vstr.103 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"unsupported unary operator in codegen\00" }>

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

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @abi_is_typed()

declare void @abi_set_fn_ret(ptr)

declare ptr @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, ptr, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, ptr, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare ptr @digit_str(i64)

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

match.end:                                        ; preds = %match.next236
  %match.val = load i64, ptr %match.res, align 8, !dbg !7
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !8
  %xm.ptr256 = inttoptr i64 %ctx255 to ptr, !dbg !8
  %fget257 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr256), !dbg !8
  %call258 = call i64 @LLVMConstInt(i64 %fget257, i64 0, i64 0), !dbg !8
  ret i64 %call258, !dbg !8

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !5
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !5
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !5
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !9
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !9
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !9
  %call = call i64 @codegen_int_lit(ptr %a.ptr, ptr %a.ptr3), !dbg !9
  ret i64 %call, !dbg !9

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.FloatLit(), !dbg !9
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !9
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !9
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !9
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !9
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !9

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !9
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !9
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !10
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !10
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !10
  %call17 = call i64 @codegen_float_lit(ptr %a.ptr15, ptr %a.ptr16), !dbg !10
  ret i64 %call17, !dbg !10

match.next10:                                     ; preds = %match.next
  %ctor.ptr19 = call ptr @Expr.BoolLit(), !dbg !10
  %ctag.ptr20 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr19, i32 0, i32 0, !dbg !10
  %ctag.i821 = load i8, ptr %ctag.ptr20, align 1, !dbg !10
  %ctag22 = zext i8 %ctag.i821 to i64, !dbg !10
  %match.cmp23 = icmp eq i64 %tag, %ctag22, !dbg !10
  br i1 %match.cmp23, label %match.arm18, label %match.next24, !dbg !10

match.arm18:                                      ; preds = %match.next10
  %subj.ptr225 = inttoptr i64 %v.i64 to ptr, !dbg !10
  %pay.ptr26 = getelementptr inbounds nuw %Expr, ptr %subj.ptr225, i32 0, i32 1, !dbg !10
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !10
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !11
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !11
  %a.ptr30 = inttoptr i64 %payload27 to ptr, !dbg !11
  %call31 = call i64 @codegen_bool_lit(ptr %a.ptr29, ptr %a.ptr30), !dbg !11
  ret i64 %call31, !dbg !11

match.next24:                                     ; preds = %match.next10
  %ctor.ptr33 = call ptr @Expr.StringLit(), !dbg !11
  %ctag.ptr34 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !11
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !11
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !11
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !11
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !11

match.arm32:                                      ; preds = %match.next24
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !11
  %pay.ptr40 = getelementptr inbounds nuw %Expr, ptr %subj.ptr239, i32 0, i32 1, !dbg !11
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !11
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !12
  %call43 = call i64 @codegen_string_lit(i64 %ctx42, i64 %payload41), !dbg !12
  ret i64 %call43, !dbg !12

match.next38:                                     ; preds = %match.next24
  %ctor.ptr45 = call ptr @Expr.Ident(), !dbg !12
  %ctag.ptr46 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr45, i32 0, i32 0, !dbg !12
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !12
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !12
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !12
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !12

match.arm44:                                      ; preds = %match.next38
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !12
  %pay.ptr52 = getelementptr inbounds nuw %Expr, ptr %subj.ptr251, i32 0, i32 1, !dbg !12
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !12
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !13
  %a.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !13
  %a.ptr56 = inttoptr i64 %payload53 to ptr, !dbg !13
  %call57 = call i64 @codegen_ident(ptr %a.ptr55, ptr %a.ptr56), !dbg !13
  ret i64 %call57, !dbg !13

match.next50:                                     ; preds = %match.next38
  %ctor.ptr59 = call ptr @Expr.Binary(), !dbg !13
  %ctag.ptr60 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr59, i32 0, i32 0, !dbg !13
  %ctag.i861 = load i8, ptr %ctag.ptr60, align 1, !dbg !13
  %ctag62 = zext i8 %ctag.i861 to i64, !dbg !13
  %match.cmp63 = icmp eq i64 %tag, %ctag62, !dbg !13
  br i1 %match.cmp63, label %match.arm58, label %match.next64, !dbg !13

match.arm58:                                      ; preds = %match.next50
  %subj.ptr265 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr66 = getelementptr inbounds nuw %Expr, ptr %subj.ptr265, i32 0, i32 1, !dbg !13
  %payload67 = load i64, ptr %pay.ptr66, align 8, !dbg !13
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !14
  %a.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !14
  %a.ptr70 = inttoptr i64 %payload67 to ptr, !dbg !14
  %call71 = call i64 @codegen_binary(ptr %a.ptr69, ptr %a.ptr70), !dbg !14
  ret i64 %call71, !dbg !14

match.next64:                                     ; preds = %match.next50
  %ctor.ptr73 = call ptr @Expr.Unary(), !dbg !14
  %ctag.ptr74 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr73, i32 0, i32 0, !dbg !14
  %ctag.i875 = load i8, ptr %ctag.ptr74, align 1, !dbg !14
  %ctag76 = zext i8 %ctag.i875 to i64, !dbg !14
  %match.cmp77 = icmp eq i64 %tag, %ctag76, !dbg !14
  br i1 %match.cmp77, label %match.arm72, label %match.next78, !dbg !14

match.arm72:                                      ; preds = %match.next64
  %subj.ptr279 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr80 = getelementptr inbounds nuw %Expr, ptr %subj.ptr279, i32 0, i32 1, !dbg !14
  %payload81 = load i64, ptr %pay.ptr80, align 8, !dbg !14
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !15
  %a.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !15
  %a.ptr84 = inttoptr i64 %payload81 to ptr, !dbg !15
  %call85 = call i64 @codegen_unary(ptr %a.ptr83, ptr %a.ptr84), !dbg !15
  ret i64 %call85, !dbg !15

match.next78:                                     ; preds = %match.next64
  %ctor.ptr87 = call ptr @Expr.Call(), !dbg !15
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !15
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !15
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !15
  %match.cmp91 = icmp eq i64 %tag, %ctag90, !dbg !15
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !15

match.arm86:                                      ; preds = %match.next78
  %subj.ptr293 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !15
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !15
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !16
  %call97 = call i64 @codegen_call(i64 %ctx96, i64 %payload95), !dbg !16
  ret i64 %call97, !dbg !16

match.next92:                                     ; preds = %match.next78
  %ctor.ptr99 = call ptr @Expr.If(), !dbg !16
  %ctag.ptr100 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr99, i32 0, i32 0, !dbg !16
  %ctag.i8101 = load i8, ptr %ctag.ptr100, align 1, !dbg !16
  %ctag102 = zext i8 %ctag.i8101 to i64, !dbg !16
  %match.cmp103 = icmp eq i64 %tag, %ctag102, !dbg !16
  br i1 %match.cmp103, label %match.arm98, label %match.next104, !dbg !16

match.arm98:                                      ; preds = %match.next92
  %subj.ptr2105 = inttoptr i64 %v.i64 to ptr, !dbg !16
  %pay.ptr106 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2105, i32 0, i32 1, !dbg !16
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !16
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !17
  %call109 = call i64 @codegen_if(i64 %ctx108, i64 %payload107), !dbg !17
  ret i64 %call109, !dbg !17

match.next104:                                    ; preds = %match.next92
  %ctor.ptr111 = call ptr @Expr.Block(), !dbg !17
  %ctag.ptr112 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr111, i32 0, i32 0, !dbg !17
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !17
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !17
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !17
  br i1 %match.cmp115, label %match.arm110, label %match.next116, !dbg !17

match.arm110:                                     ; preds = %match.next104
  %subj.ptr2117 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr118 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2117, i32 0, i32 1, !dbg !17
  %payload119 = load i64, ptr %pay.ptr118, align 8, !dbg !17
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !18
  %call121 = call i64 @codegen_block(i64 %ctx120, i64 %payload119), !dbg !18
  ret i64 %call121, !dbg !18

match.next116:                                    ; preds = %match.next104
  %ctor.ptr123 = call ptr @Expr.Field(), !dbg !18
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !18
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !18
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !18
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !18
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !18

match.arm122:                                     ; preds = %match.next116
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !18
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !18
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !18
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !19
  %call133 = call i64 @codegen_field(i64 %ctx132, i64 %payload131), !dbg !19
  ret i64 %call133, !dbg !19

match.next128:                                    ; preds = %match.next116
  %ctor.ptr135 = call ptr @Expr.Index(), !dbg !19
  %ctag.ptr136 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr135, i32 0, i32 0, !dbg !19
  %ctag.i8137 = load i8, ptr %ctag.ptr136, align 1, !dbg !19
  %ctag138 = zext i8 %ctag.i8137 to i64, !dbg !19
  %match.cmp139 = icmp eq i64 %tag, %ctag138, !dbg !19
  br i1 %match.cmp139, label %match.arm134, label %match.next140, !dbg !19

match.arm134:                                     ; preds = %match.next128
  %subj.ptr2141 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr142 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2141, i32 0, i32 1, !dbg !19
  %payload143 = load i64, ptr %pay.ptr142, align 8, !dbg !19
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !20
  %call145 = call i64 @codegen_index(i64 %ctx144, i64 %payload143), !dbg !20
  ret i64 %call145, !dbg !20

match.next140:                                    ; preds = %match.next128
  %ctor.ptr147 = call ptr @Expr.StructLiteral(), !dbg !20
  %ctag.ptr148 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr147, i32 0, i32 0, !dbg !20
  %ctag.i8149 = load i8, ptr %ctag.ptr148, align 1, !dbg !20
  %ctag150 = zext i8 %ctag.i8149 to i64, !dbg !20
  %match.cmp151 = icmp eq i64 %tag, %ctag150, !dbg !20
  br i1 %match.cmp151, label %match.arm146, label %match.next152, !dbg !20

match.arm146:                                     ; preds = %match.next140
  %subj.ptr2153 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr154 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2153, i32 0, i32 1, !dbg !20
  %payload155 = load i64, ptr %pay.ptr154, align 8, !dbg !20
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !21
  %call157 = call i64 @codegen_struct_lit(i64 %ctx156, i64 %payload155), !dbg !21
  ret i64 %call157, !dbg !21

match.next152:                                    ; preds = %match.next140
  %ctor.ptr159 = call ptr @Expr.ArrayLiteral(), !dbg !21
  %ctag.ptr160 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr159, i32 0, i32 0, !dbg !21
  %ctag.i8161 = load i8, ptr %ctag.ptr160, align 1, !dbg !21
  %ctag162 = zext i8 %ctag.i8161 to i64, !dbg !21
  %match.cmp163 = icmp eq i64 %tag, %ctag162, !dbg !21
  br i1 %match.cmp163, label %match.arm158, label %match.next164, !dbg !21

match.arm158:                                     ; preds = %match.next152
  %subj.ptr2165 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr166 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2165, i32 0, i32 1, !dbg !21
  %payload167 = load i64, ptr %pay.ptr166, align 8, !dbg !21
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !22
  %call169 = call i64 @codegen_array_lit(i64 %ctx168, i64 %payload167), !dbg !22
  ret i64 %call169, !dbg !22

match.next164:                                    ; preds = %match.next152
  %ctor.ptr171 = call ptr @Expr.Match(), !dbg !22
  %ctag.ptr172 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr171, i32 0, i32 0, !dbg !22
  %ctag.i8173 = load i8, ptr %ctag.ptr172, align 1, !dbg !22
  %ctag174 = zext i8 %ctag.i8173 to i64, !dbg !22
  %match.cmp175 = icmp eq i64 %tag, %ctag174, !dbg !22
  br i1 %match.cmp175, label %match.arm170, label %match.next176, !dbg !22

match.arm170:                                     ; preds = %match.next164
  %subj.ptr2177 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr178 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2177, i32 0, i32 1, !dbg !22
  %payload179 = load i64, ptr %pay.ptr178, align 8, !dbg !22
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !23
  %call181 = call i64 @codegen_match(i64 %ctx180, i64 %payload179), !dbg !23
  ret i64 %call181, !dbg !23

match.next176:                                    ; preds = %match.next164
  %ctor.ptr183 = call ptr @Expr.Propagate(), !dbg !23
  %ctag.ptr184 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr183, i32 0, i32 0, !dbg !23
  %ctag.i8185 = load i8, ptr %ctag.ptr184, align 1, !dbg !23
  %ctag186 = zext i8 %ctag.i8185 to i64, !dbg !23
  %match.cmp187 = icmp eq i64 %tag, %ctag186, !dbg !23
  br i1 %match.cmp187, label %match.arm182, label %match.next188, !dbg !23

match.arm182:                                     ; preds = %match.next176
  %subj.ptr2189 = inttoptr i64 %v.i64 to ptr, !dbg !23
  %pay.ptr190 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2189, i32 0, i32 1, !dbg !23
  %payload191 = load i64, ptr %pay.ptr190, align 8, !dbg !23
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !24
  %call193 = call i64 @codegen_propagate(i64 %ctx192, i64 %payload191), !dbg !24
  ret i64 %call193, !dbg !24

match.next188:                                    ; preds = %match.next176
  %ctor.ptr195 = call ptr @Expr.Fallback(), !dbg !24
  %ctag.ptr196 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr195, i32 0, i32 0, !dbg !24
  %ctag.i8197 = load i8, ptr %ctag.ptr196, align 1, !dbg !24
  %ctag198 = zext i8 %ctag.i8197 to i64, !dbg !24
  %match.cmp199 = icmp eq i64 %tag, %ctag198, !dbg !24
  br i1 %match.cmp199, label %match.arm194, label %match.next200, !dbg !24

match.arm194:                                     ; preds = %match.next188
  %subj.ptr2201 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %pay.ptr202 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2201, i32 0, i32 1, !dbg !24
  %payload203 = load i64, ptr %pay.ptr202, align 8, !dbg !24
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !25
  %call205 = call i64 @codegen_fallback(i64 %ctx204, i64 %payload203), !dbg !25
  ret i64 %call205, !dbg !25

match.next200:                                    ; preds = %match.next188
  %ctor.ptr207 = call ptr @Expr.Range(), !dbg !25
  %ctag.ptr208 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr207, i32 0, i32 0, !dbg !25
  %ctag.i8209 = load i8, ptr %ctag.ptr208, align 1, !dbg !25
  %ctag210 = zext i8 %ctag.i8209 to i64, !dbg !25
  %match.cmp211 = icmp eq i64 %tag, %ctag210, !dbg !25
  br i1 %match.cmp211, label %match.arm206, label %match.next212, !dbg !25

match.arm206:                                     ; preds = %match.next200
  %subj.ptr2213 = inttoptr i64 %v.i64 to ptr, !dbg !25
  %pay.ptr214 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2213, i32 0, i32 1, !dbg !25
  %payload215 = load i64, ptr %pay.ptr214, align 8, !dbg !25
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !26
  %xm.ptr = inttoptr i64 %ctx216 to ptr, !dbg !26
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !26
  %call217 = call i64 @LLVMConstInt(i64 %fget, i64 0, i64 0), !dbg !26
  ret i64 %call217, !dbg !26

match.next212:                                    ; preds = %match.next200
  %ctor.ptr219 = call ptr @Expr.Closure(), !dbg !26
  %ctag.ptr220 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr219, i32 0, i32 0, !dbg !26
  %ctag.i8221 = load i8, ptr %ctag.ptr220, align 1, !dbg !26
  %ctag222 = zext i8 %ctag.i8221 to i64, !dbg !26
  %match.cmp223 = icmp eq i64 %tag, %ctag222, !dbg !26
  br i1 %match.cmp223, label %match.arm218, label %match.next224, !dbg !26

match.arm218:                                     ; preds = %match.next212
  %subj.ptr2225 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr226 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2225, i32 0, i32 1, !dbg !26
  %payload227 = load i64, ptr %pay.ptr226, align 8, !dbg !26
  %ctx228 = load i64, ptr %ctx, align 8, !dbg !27
  %call229 = call i64 @codegen_closure(i64 %ctx228, i64 %payload227), !dbg !27
  ret i64 %call229, !dbg !27

match.next224:                                    ; preds = %match.next212
  %ctor.ptr231 = call ptr @Expr.Spread(), !dbg !27
  %ctag.ptr232 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr231, i32 0, i32 0, !dbg !27
  %ctag.i8233 = load i8, ptr %ctag.ptr232, align 1, !dbg !27
  %ctag234 = zext i8 %ctag.i8233 to i64, !dbg !27
  %match.cmp235 = icmp eq i64 %tag, %ctag234, !dbg !27
  br i1 %match.cmp235, label %match.arm230, label %match.next236, !dbg !27

match.arm230:                                     ; preds = %match.next224
  %subj.ptr2237 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr238 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2237, i32 0, i32 1, !dbg !27
  %payload239 = load i64, ptr %pay.ptr238, align 8, !dbg !27
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !28
  %xm.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !28
  %fget242 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr241), !dbg !28
  %call243 = call i64 @LLVMConstInt(i64 %fget242, i64 0, i64 0), !dbg !28
  ret i64 %call243, !dbg !28

match.next236:                                    ; preds = %match.next224
  %ctor.ptr245 = call ptr @Expr.Slice(), !dbg !28
  %ctag.ptr246 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr245, i32 0, i32 0, !dbg !28
  %ctag.i8247 = load i8, ptr %ctag.ptr246, align 1, !dbg !28
  %ctag248 = zext i8 %ctag.i8247 to i64, !dbg !28
  %match.cmp249 = icmp eq i64 %tag, %ctag248, !dbg !28
  br i1 %match.cmp249, label %match.arm244, label %match.end, !dbg !28

match.arm244:                                     ; preds = %match.next236
  %subj.ptr2250 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %pay.ptr251 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2250, i32 0, i32 1, !dbg !28
  %payload252 = load i64, ptr %pay.ptr251, align 8, !dbg !28
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !7
  %call254 = call i64 @codegen_slice(i64 %ctx253, i64 %payload252), !dbg !7
  ret i64 %call254, !dbg !7
}

declare i64 @Expr.IntLit()

define internal i64 @codegen_int_lit(ptr %0, ptr %1) !dbg !29 {
entry:
  %ctx = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %ctx, align 8, !dbg !8
  %e = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %e, align 8, !dbg !8
  %e1 = load i64, ptr %e, align 8, !dbg !33
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !33
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !33
  %call = call i64 @parse_int_value(i64 %fget), !dbg !33
  %val = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %val, align 8, !dbg !33
    #dbg_declare(ptr %val, !31, !DIExpression(), !34)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !35
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !35
  %fget4 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr3), !dbg !35
  %call5 = call i64 @LLVMConstInt(i64 %fget4, i64 %call, i64 0), !dbg !35
  ret i64 %call5, !dbg !35
}

declare i64 @Expr.FloatLit()

define internal i64 @codegen_float_lit(ptr %0, ptr %1) !dbg !36 {
entry:
  %ctx = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %ctx, align 8, !dbg !35
  %e = alloca ptr, align 8, !dbg !35
  store ptr %1, ptr %e, align 8, !dbg !35
  %e1 = load i64, ptr %e, align 8, !dbg !40
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !40
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !40
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !40
  %call = call i64 @strlen(ptr %a.ptr), !dbg !40
  %len = alloca i64, align 8, !dbg !40
  store i64 %call, ptr %len, align 8, !dbg !40
    #dbg_declare(ptr %len, !38, !DIExpression(), !41)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !42
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !42
  %fget4 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr3), !dbg !42
  %e5 = load i64, ptr %e, align 8, !dbg !42
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !42
  %fget7 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr6), !dbg !42
  %a.ptr8 = inttoptr i64 %fget7 to ptr, !dbg !42
  %call9 = call i64 @LLVMConstRealOfStringAndSize(i64 %fget4, ptr %a.ptr8, i64 %call), !dbg !42
  %float_val = alloca i64, align 8, !dbg !42
  store i64 %call9, ptr %float_val, align 8, !dbg !42
    #dbg_declare(ptr %float_val, !39, !DIExpression(), !43)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !44
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !44
  %fget12 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr11), !dbg !44
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !44
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !44
  %fget15 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr14), !dbg !44
  %call16 = call i64 @LLVMBuildBitCast(i64 %fget12, i64 %call9, i64 %fget15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !44
  ret i64 %call16, !dbg !44
}

declare i64 @Expr.BoolLit()

define internal i64 @codegen_bool_lit(ptr %0, ptr %1) !dbg !45 {
entry:
  %ctx = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %ctx, align 8, !dbg !44
  %e = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %e, align 8, !dbg !44
  %e1 = load i64, ptr %e, align 8, !dbg !44
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !44
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !44
  %cond = trunc i64 %fget to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !46
  %fget4 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr3), !dbg !46
  %call = call i64 @LLVMConstInt(i64 %fget4, i64 1, i64 0), !dbg !46
  ret i64 %call, !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !47
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !47
  %fget7 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr6), !dbg !47
  %call8 = call i64 @LLVMConstInt(i64 %fget7, i64 0, i64 0), !dbg !47
  ret i64 %call8, !dbg !47
}

declare i64 @Expr.StringLit()

declare i64 @codegen_string_lit(i64, i64)

declare i64 @Expr.Ident()

define i64 @codegen_ident(ptr %0, ptr %1) !dbg !48 {
entry:
  %ctx = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %ctx, align 8, !dbg !47
  %e = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %e, align 8, !dbg !47
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !54
  %e2 = load i64, ptr %e, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !54
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !54
  %call = call i64 @CodegenCtx.lookup_sym(i64 %ctx1, i64 %fget), !dbg !54
  %val = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %val, align 8, !dbg !54
    #dbg_declare(ptr %val, !50, !DIExpression(), !55)
  %ne = icmp ne i64 %call, 0, !dbg !54
  %ne.i64 = zext i1 %ne to i64, !dbg !54
  %cond = trunc i64 %ne.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !54
  %e4 = load i64, ptr %e, align 8, !dbg !54
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !54
  %fget6 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr5), !dbg !54
  %call7 = call i64 @CodegenCtx.sym_needs_load(i64 %ctx3, i64 %fget6), !dbg !54
  %cond8 = trunc i64 %call7 to i1, !dbg !54
  br i1 %cond8, label %then9, label %else10, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !57
  %fget72 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr71), !dbg !57
  %e73 = load i64, ptr %e, align 8, !dbg !57
  %xm.ptr74 = inttoptr i64 %e73 to ptr, !dbg !57
  %fget75 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr74), !dbg !57
  %a.ptr76 = inttoptr i64 %fget75 to ptr, !dbg !57
  %call77 = call i64 @LLVMGetNamedFunction(i64 %fget72, ptr %a.ptr76), !dbg !57
  %fn_val = alloca i64, align 8, !dbg !57
  store i64 %call77, ptr %fn_val, align 8, !dbg !57
    #dbg_declare(ptr %fn_val, !53, !DIExpression(), !58)
  %ne78 = icmp ne i64 %call77, 0, !dbg !57
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !57
  %cond80 = trunc i64 %ne.i6479 to i1, !dbg !57
  br i1 %cond80, label %then81, label %else82, !dbg !57

then9:                                            ; preds = %then
  %call12 = call i64 @abi_is_typed(), !dbg !54
  %ne13 = icmp ne i64 %call12, 0, !dbg !54
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !54
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !54
  br i1 %cond15, label %then16, label %else17, !dbg !54

else10:                                           ; preds = %then
  br label %merge11, !dbg !59

merge11:                                          ; preds = %else10
  ret i64 %call, !dbg !56

then16:                                           ; preds = %then9
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !60
  %e20 = load i64, ptr %e, align 8, !dbg !60
  %xm.ptr21 = inttoptr i64 %e20 to ptr, !dbg !60
  %fget22 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr21), !dbg !60
  %call23 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx19, i64 %fget22), !dbg !60
  %sym_type = alloca i64, align 8, !dbg !60
  store i64 %call23, ptr %sym_type, align 8, !dbg !60
    #dbg_declare(ptr %sym_type, !51, !DIExpression(), !61)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !60
  %call25 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx24, i64 %call23), !dbg !60
  %ne26 = icmp ne i64 %call25, 0, !dbg !60
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !60
  %or.l = trunc i64 %ne.i6427 to i1, !dbg !60
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !60

else17:                                           ; preds = %then9
  br label %merge18, !dbg !62

merge18:                                          ; preds = %else17, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else17 ], !dbg !62
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !59
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !59
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !59
  %fget64 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr63), !dbg !59
  %e65 = load i64, ptr %e, align 8, !dbg !59
  %xm.ptr66 = inttoptr i64 %e65 to ptr, !dbg !59
  %fget67 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr66), !dbg !59
  %a.ptr68 = inttoptr i64 %fget67 to ptr, !dbg !59
  %call69 = call i64 @LLVMBuildLoad2(i64 %fget61, i64 %fget64, i64 %call, ptr %a.ptr68), !dbg !59
  ret i64 %call69, !dbg !59

or.rhs:                                           ; preds = %then16
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !60
  %call29 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx28, i64 %call23), !dbg !60
  %ne30 = icmp ne i64 %call29, 0, !dbg !60
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !60
  br label %or.merge, !dbg !60

or.merge:                                         ; preds = %or.rhs, %then16
  %or = phi i64 [ 1, %then16 ], [ %ne.i6431, %or.rhs ], !dbg !60
  %or.l32 = trunc i64 %or to i1, !dbg !60
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !60

or.rhs33:                                         ; preds = %or.merge
  %a.ptr = inttoptr i64 %call23 to ptr, !dbg !60
  %call35 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !60
  %p.i64 = zext i1 %call35 to i64, !dbg !60
  br label %or.merge34, !dbg !60

or.merge34:                                       ; preds = %or.rhs33, %or.merge
  %or36 = phi i64 [ 1, %or.merge ], [ %p.i64, %or.rhs33 ], !dbg !60
  %cond37 = trunc i64 %or36 to i1, !dbg !60
  br i1 %cond37, label %then38, label %else39, !dbg !60

then38:                                           ; preds = %or.merge34
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !63
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !63
  %fget43 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr42), !dbg !63
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !63
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !63
  %fget46 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr45), !dbg !63
  %e47 = load i64, ptr %e, align 8, !dbg !63
  %xm.ptr48 = inttoptr i64 %e47 to ptr, !dbg !63
  %fget49 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr48), !dbg !63
  %a.ptr50 = inttoptr i64 %fget49 to ptr, !dbg !63
  %call51 = call i64 @LLVMBuildLoad2(i64 %fget43, i64 %fget46, i64 %call, ptr %a.ptr50), !dbg !63
  %loaded = alloca i64, align 8, !dbg !63
  store i64 %call51, ptr %loaded, align 8, !dbg !63
    #dbg_declare(ptr %loaded, !52, !DIExpression(), !64)
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !62
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !62
  %fget54 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr53), !dbg !62
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !62
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !62
  %fget57 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr56), !dbg !62
  %call58 = call i64 @LLVMBuildPtrToInt(i64 %fget54, i64 %call51, i64 %fget57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !62
  ret i64 %call58, !dbg !62

else39:                                           ; preds = %or.merge34
  br label %merge40, !dbg !62

merge40:                                          ; preds = %else39
  br label %merge18, !dbg !62

then81:                                           ; preds = %merge
  ret i64 %call77, !dbg !65

else82:                                           ; preds = %merge
  br label %merge83, !dbg !65

merge83:                                          ; preds = %else82
  ret i64 0, !dbg !66
}

declare i64 @Expr.Binary()

define internal i64 @codegen_binary(ptr %0, ptr %1) !dbg !67 {
entry:
  %ctx = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %ctx, align 8, !dbg !129
  %e = alloca ptr, align 8, !dbg !129
  store ptr %1, ptr %e, align 8, !dbg !129
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !136
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !136
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !136
  %b = alloca i64, align 8, !dbg !136
  store i64 %fget, ptr %b, align 8, !dbg !136
    #dbg_declare(ptr %b, !69, !DIExpression(), !137)
  %e2 = load i64, ptr %e, align 8, !dbg !136
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !136
  %fget4 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr3), !dbg !136
  %match.res = alloca i64, align 8, !dbg !136
  store i64 0, ptr %match.res, align 8, !dbg !136
  %tag = and i64 %fget4, 255, !dbg !136
  %tag.val = call i64 @TokenKind.KwAnd(), !dbg !136
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !136
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !136

match.end:                                        ; preds = %match.arm116
  %match.val = load i64, ptr %match.res, align 8, !dbg !138
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !139
  %e118 = load i64, ptr %e, align 8, !dbg !139
  %xm.ptr119 = inttoptr i64 %e118 to ptr, !dbg !139
  %fget120 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr119), !dbg !139
  %a.ptr121 = inttoptr i64 %ctx117 to ptr, !dbg !139
  %a.ptr122 = inttoptr i64 %fget120 to ptr, !dbg !139
  %call123 = call i64 @codegen_expr(ptr %a.ptr121, ptr %a.ptr122), !dbg !139
  %lhs124 = alloca i64, align 8, !dbg !139
  store i64 %call123, ptr %lhs124, align 8, !dbg !139
    #dbg_declare(ptr %lhs124, !89, !DIExpression(), !140)
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !141
  %e126 = load i64, ptr %e, align 8, !dbg !141
  %xm.ptr127 = inttoptr i64 %e126 to ptr, !dbg !141
  %fget128 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr127), !dbg !141
  %a.ptr129 = inttoptr i64 %ctx125 to ptr, !dbg !141
  %a.ptr130 = inttoptr i64 %fget128 to ptr, !dbg !141
  %call131 = call i64 @codegen_expr(ptr %a.ptr129, ptr %a.ptr130), !dbg !141
  %rhs132 = alloca i64, align 8, !dbg !141
  store i64 %call131, ptr %rhs132, align 8, !dbg !141
    #dbg_declare(ptr %rhs132, !90, !DIExpression(), !142)
  %eq133 = icmp eq i64 %call123, 0, !dbg !141
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !141
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !141
  br i1 %cond135, label %then136, label %else137, !dbg !141

match.arm:                                        ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !143
  %e6 = load i64, ptr %e, align 8, !dbg !143
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !143
  %fget8 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr7), !dbg !143
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !143
  %a.ptr9 = inttoptr i64 %fget8 to ptr, !dbg !143
  %call = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr9), !dbg !143
  %lhs = alloca i64, align 8, !dbg !143
  store i64 %call, ptr %lhs, align 8, !dbg !143
    #dbg_declare(ptr %lhs, !70, !DIExpression(), !144)
  %eq = icmp eq i64 %call, 0, !dbg !143
  %eq.i64 = zext i1 %eq to i64, !dbg !143
  %cond = trunc i64 %eq.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

match.next:                                       ; preds = %entry
  %tag.val53 = call i64 @TokenKind.KwOr(), !dbg !145
  %match.cmp54 = icmp eq i64 %tag, %tag.val53, !dbg !145
  br i1 %match.cmp54, label %match.arm52, label %match.next55, !dbg !145

then:                                             ; preds = %match.arm
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !146
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !146
  %fget12 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr11), !dbg !146
  %call13 = call i64 @LLVMConstInt(i64 %fget12, i64 0, i64 0), !dbg !146
  ret i64 %call13, !dbg !146

else:                                             ; preds = %match.arm
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !147
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !147
  %fget16 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr15), !dbg !147
  %call17 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call, i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !147
  %lhs_i1 = alloca i64, align 8, !dbg !147
  store i64 %call17, ptr %lhs_i1, align 8, !dbg !147
    #dbg_declare(ptr %lhs_i1, !71, !DIExpression(), !148)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !149
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !149
  %fget20 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr19), !dbg !149
  %fn_val = alloca i64, align 8, !dbg !149
  store i64 %fget20, ptr %fn_val, align 8, !dbg !149
    #dbg_declare(ptr %fn_val, !72, !DIExpression(), !150)
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !151
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !151
  %fget23 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr22), !dbg !151
  %call24 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget23, i64 %fget20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !151
  %rhs_bb = alloca i64, align 8, !dbg !151
  store i64 %call24, ptr %rhs_bb, align 8, !dbg !151
    #dbg_declare(ptr %rhs_bb, !73, !DIExpression(), !152)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !153
  %fget27 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr26), !dbg !153
  %call28 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget27, i64 %fget20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !153
  %merge_bb = alloca i64, align 8, !dbg !153
  store i64 %call28, ptr %merge_bb, align 8, !dbg !153
    #dbg_declare(ptr %merge_bb, !74, !DIExpression(), !154)
  %call29 = call i64 @LLVMBuildCondBr(i64 %fget, i64 %call17, i64 %call24, i64 %call28), !dbg !153
  %call30 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !155
  %lhs_bb = alloca i64, align 8, !dbg !155
  store i64 %call30, ptr %lhs_bb, align 8, !dbg !155
    #dbg_declare(ptr %lhs_bb, !75, !DIExpression(), !156)
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call24), !dbg !155
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !157
  %e32 = load i64, ptr %e, align 8, !dbg !157
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !157
  %fget34 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr33), !dbg !157
  %a.ptr35 = inttoptr i64 %ctx31 to ptr, !dbg !157
  %a.ptr36 = inttoptr i64 %fget34 to ptr, !dbg !157
  %call37 = call i64 @codegen_expr(ptr %a.ptr35, ptr %a.ptr36), !dbg !157
  %rhs = alloca i64, align 8, !dbg !157
  store i64 %call37, ptr %rhs, align 8, !dbg !157
    #dbg_declare(ptr %rhs, !76, !DIExpression(), !158)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !159
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !159
  %fget40 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr39), !dbg !159
  %call41 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call37, i64 %fget40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !159
  %rhs_i1 = alloca i64, align 8, !dbg !159
  store i64 %call41, ptr %rhs_i1, align 8, !dbg !159
    #dbg_declare(ptr %rhs_i1, !77, !DIExpression(), !160)
  %call42 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !161
  %rhs_exit = alloca i64, align 8, !dbg !161
  store i64 %call42, ptr %rhs_exit, align 8, !dbg !161
    #dbg_declare(ptr %rhs_exit, !78, !DIExpression(), !162)
  %call43 = call i64 @LLVMBuildBr(i64 %fget, i64 %call28), !dbg !161
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call28), !dbg !161
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !163
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !163
  %fget46 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr45), !dbg !163
  %call47 = call i64 @LLVMBuildPhi(i64 %fget, i64 %fget46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !163
  %phi = alloca i64, align 8, !dbg !163
  store i64 %call47, ptr %phi, align 8, !dbg !163
    #dbg_declare(ptr %phi, !79, !DIExpression(), !164)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !163
  %xm.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !163
  %fget50 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr49), !dbg !163
  %call51 = call i64 @LLVMConstInt(i64 %fget50, i64 0, i64 0), !dbg !163
  call void @vela_phi_add_incoming2(i64 %call47, i64 %call51, i64 %call30, i64 %call37, i64 %call42), !dbg !163
  ret i64 %call47, !dbg !145

match.arm52:                                      ; preds = %match.next
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !165
  %e57 = load i64, ptr %e, align 8, !dbg !165
  %xm.ptr58 = inttoptr i64 %e57 to ptr, !dbg !165
  %fget59 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr58), !dbg !165
  %a.ptr60 = inttoptr i64 %ctx56 to ptr, !dbg !165
  %a.ptr61 = inttoptr i64 %fget59 to ptr, !dbg !165
  %call62 = call i64 @codegen_expr(ptr %a.ptr60, ptr %a.ptr61), !dbg !165
  %lhs63 = alloca i64, align 8, !dbg !165
  store i64 %call62, ptr %lhs63, align 8, !dbg !165
    #dbg_declare(ptr %lhs63, !80, !DIExpression(), !166)
  %eq64 = icmp eq i64 %call62, 0, !dbg !165
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !165
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !165
  br i1 %cond66, label %then67, label %else68, !dbg !165

match.next55:                                     ; preds = %match.next
  br label %match.arm116, !dbg !138

then67:                                           ; preds = %match.arm52
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !167
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr71), !dbg !167
  %call73 = call i64 @LLVMConstInt(i64 %fget72, i64 0, i64 0), !dbg !167
  ret i64 %call73, !dbg !167

else68:                                           ; preds = %match.arm52
  br label %merge69, !dbg !167

merge69:                                          ; preds = %else68
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !168
  %fget76 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr75), !dbg !168
  %call77 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call62, i64 %fget76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !168
  %lhs_i178 = alloca i64, align 8, !dbg !168
  store i64 %call77, ptr %lhs_i178, align 8, !dbg !168
    #dbg_declare(ptr %lhs_i178, !81, !DIExpression(), !169)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !170
  %fget81 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr80), !dbg !170
  %fn_val82 = alloca i64, align 8, !dbg !170
  store i64 %fget81, ptr %fn_val82, align 8, !dbg !170
    #dbg_declare(ptr %fn_val82, !82, !DIExpression(), !171)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !172
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !172
  %fget85 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr84), !dbg !172
  %call86 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget85, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !172
  %rhs_bb87 = alloca i64, align 8, !dbg !172
  store i64 %call86, ptr %rhs_bb87, align 8, !dbg !172
    #dbg_declare(ptr %rhs_bb87, !83, !DIExpression(), !173)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !174
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !174
  %fget90 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr89), !dbg !174
  %call91 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget90, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !174
  %merge_bb92 = alloca i64, align 8, !dbg !174
  store i64 %call91, ptr %merge_bb92, align 8, !dbg !174
    #dbg_declare(ptr %merge_bb92, !84, !DIExpression(), !175)
  %call93 = call i64 @LLVMBuildCondBr(i64 %fget, i64 %call77, i64 %call91, i64 %call86), !dbg !174
  %call94 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !176
  %lhs_bb95 = alloca i64, align 8, !dbg !176
  store i64 %call94, ptr %lhs_bb95, align 8, !dbg !176
    #dbg_declare(ptr %lhs_bb95, !85, !DIExpression(), !177)
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call86), !dbg !176
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !178
  %e97 = load i64, ptr %e, align 8, !dbg !178
  %xm.ptr98 = inttoptr i64 %e97 to ptr, !dbg !178
  %fget99 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr98), !dbg !178
  %a.ptr100 = inttoptr i64 %ctx96 to ptr, !dbg !178
  %a.ptr101 = inttoptr i64 %fget99 to ptr, !dbg !178
  %call102 = call i64 @codegen_expr(ptr %a.ptr100, ptr %a.ptr101), !dbg !178
  %rhs103 = alloca i64, align 8, !dbg !178
  store i64 %call102, ptr %rhs103, align 8, !dbg !178
    #dbg_declare(ptr %rhs103, !86, !DIExpression(), !179)
  %call104 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !180
  %rhs_exit105 = alloca i64, align 8, !dbg !180
  store i64 %call104, ptr %rhs_exit105, align 8, !dbg !180
    #dbg_declare(ptr %rhs_exit105, !87, !DIExpression(), !181)
  %call106 = call i64 @LLVMBuildBr(i64 %fget, i64 %call91), !dbg !180
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call91), !dbg !180
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !182
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !182
  %fget109 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr108), !dbg !182
  %call110 = call i64 @LLVMBuildPhi(i64 %fget, i64 %fget109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !182
  %phi111 = alloca i64, align 8, !dbg !182
  store i64 %call110, ptr %phi111, align 8, !dbg !182
    #dbg_declare(ptr %phi111, !88, !DIExpression(), !183)
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !182
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !182
  %fget114 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr113), !dbg !182
  %call115 = call i64 @LLVMConstInt(i64 %fget114, i64 1, i64 0), !dbg !182
  call void @vela_phi_add_incoming2(i64 %call110, i64 %call115, i64 %call94, i64 %call102, i64 %call104), !dbg !182
  ret i64 %call110, !dbg !138

match.arm116:                                     ; preds = %match.next55
  br label %match.end, !dbg !138

then136:                                          ; preds = %match.end
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !184
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !184
  %fget141 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr140), !dbg !184
  %call142 = call i64 @LLVMConstInt(i64 %fget141, i64 0, i64 0), !dbg !184
  ret i64 %call142, !dbg !184

else137:                                          ; preds = %match.end
  br label %merge138, !dbg !184

merge138:                                         ; preds = %else137
  %eq143 = icmp eq i64 %call131, 0, !dbg !184
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !184
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !184
  br i1 %cond145, label %then146, label %else147, !dbg !184

then146:                                          ; preds = %merge138
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !185
  %fget151 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr150), !dbg !185
  %call152 = call i64 @LLVMConstInt(i64 %fget151, i64 0, i64 0), !dbg !185
  ret i64 %call152, !dbg !185

else147:                                          ; preds = %merge138
  br label %merge148, !dbg !185

merge148:                                         ; preds = %else147
  %e153 = load i64, ptr %e, align 8, !dbg !185
  %xm.ptr154 = inttoptr i64 %e153 to ptr, !dbg !185
  %fget155 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr154), !dbg !185
  %match.res156 = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res156, align 8, !dbg !185
  %tag157 = and i64 %fget155, 255, !dbg !185
  %tag.val160 = call i64 @TokenKind.Plus(), !dbg !185
  %match.cmp161 = icmp eq i64 %tag157, %tag.val160, !dbg !185
  br i1 %match.cmp161, label %match.arm159, label %match.next162, !dbg !185

match.end158:                                     ; No predecessors!
  %match.val833 = load i64, ptr %match.res156, align 8, !dbg !186
  %ctx834 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr835 = inttoptr i64 %ctx834 to ptr, !dbg !187
  %fget836 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr835), !dbg !187
  %call837 = call i64 @LLVMConstInt(i64 %fget836, i64 0, i64 0), !dbg !187
  ret i64 %call837, !dbg !187

match.arm159:                                     ; preds = %merge148
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !185
  %e164 = load i64, ptr %e, align 8, !dbg !185
  %xm.ptr165 = inttoptr i64 %e164 to ptr, !dbg !185
  %fget166 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr165), !dbg !185
  %a.ptr167 = inttoptr i64 %ctx163 to ptr, !dbg !185
  %a.ptr168 = inttoptr i64 %fget166 to ptr, !dbg !185
  %call169 = call i1 @expr_is_string(ptr %a.ptr167, ptr %a.ptr168), !dbg !185
  %p.i64 = zext i1 %call169 to i64, !dbg !185
  %or.l = trunc i64 %p.i64 to i1, !dbg !185
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !185

match.next162:                                    ; preds = %merge148
  %tag.val213 = call i64 @TokenKind.Minus(), !dbg !188
  %match.cmp214 = icmp eq i64 %tag157, %tag.val213, !dbg !188
  br i1 %match.cmp214, label %match.arm212, label %match.next215, !dbg !188

or.rhs:                                           ; preds = %match.arm159
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !185
  %e171 = load i64, ptr %e, align 8, !dbg !185
  %xm.ptr172 = inttoptr i64 %e171 to ptr, !dbg !185
  %fget173 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr172), !dbg !185
  %a.ptr174 = inttoptr i64 %ctx170 to ptr, !dbg !185
  %a.ptr175 = inttoptr i64 %fget173 to ptr, !dbg !185
  %call176 = call i1 @expr_is_string(ptr %a.ptr174, ptr %a.ptr175), !dbg !185
  %p.i64177 = zext i1 %call176 to i64, !dbg !185
  br label %or.merge, !dbg !185

or.merge:                                         ; preds = %or.rhs, %match.arm159
  %or = phi i64 [ 1, %match.arm159 ], [ %p.i64177, %or.rhs ], !dbg !185
  %cond178 = trunc i64 %or to i1, !dbg !185
  br i1 %cond178, label %then179, label %else180, !dbg !185

then179:                                          ; preds = %or.merge
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !189
  %call183 = call i64 @interp_concat(i64 %ctx182, i64 %call123, i64 %call131), !dbg !189
  ret i64 %call183, !dbg !189

else180:                                          ; preds = %or.merge
  br label %merge181, !dbg !189

merge181:                                         ; preds = %else180
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !189
  %e185 = load i64, ptr %e, align 8, !dbg !189
  %xm.ptr186 = inttoptr i64 %e185 to ptr, !dbg !189
  %fget187 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr186), !dbg !189
  %a.ptr188 = inttoptr i64 %ctx184 to ptr, !dbg !189
  %a.ptr189 = inttoptr i64 %fget187 to ptr, !dbg !189
  %call190 = call i1 @expr_is_float(ptr %a.ptr188, ptr %a.ptr189), !dbg !189
  %p.i64191 = zext i1 %call190 to i64, !dbg !189
  %or.l192 = trunc i64 %p.i64191 to i1, !dbg !189
  br i1 %or.l192, label %or.merge194, label %or.rhs193, !dbg !189

or.rhs193:                                        ; preds = %merge181
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !189
  %e196 = load i64, ptr %e, align 8, !dbg !189
  %xm.ptr197 = inttoptr i64 %e196 to ptr, !dbg !189
  %fget198 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr197), !dbg !189
  %a.ptr199 = inttoptr i64 %ctx195 to ptr, !dbg !189
  %a.ptr200 = inttoptr i64 %fget198 to ptr, !dbg !189
  %call201 = call i1 @expr_is_float(ptr %a.ptr199, ptr %a.ptr200), !dbg !189
  %p.i64202 = zext i1 %call201 to i64, !dbg !189
  br label %or.merge194, !dbg !189

or.merge194:                                      ; preds = %or.rhs193, %merge181
  %or203 = phi i64 [ 1, %merge181 ], [ %p.i64202, %or.rhs193 ], !dbg !189
  %cond204 = trunc i64 %or203 to i1, !dbg !189
  br i1 %cond204, label %then205, label %else206, !dbg !189

then205:                                          ; preds = %or.merge194
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !190
  %a.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !190
  %call210 = call i64 @float_binop(ptr %a.ptr209, i64 %call123, i64 %call131, i64 0), !dbg !190
  ret i64 %call210, !dbg !190

else206:                                          ; preds = %or.merge194
  br label %merge207, !dbg !190

merge207:                                         ; preds = %else206
  %call211 = call i64 @LLVMBuildAdd(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !188
  ret i64 %call211, !dbg !188

match.arm212:                                     ; preds = %match.next162
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !188
  %e217 = load i64, ptr %e, align 8, !dbg !188
  %xm.ptr218 = inttoptr i64 %e217 to ptr, !dbg !188
  %fget219 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr218), !dbg !188
  %a.ptr220 = inttoptr i64 %ctx216 to ptr, !dbg !188
  %a.ptr221 = inttoptr i64 %fget219 to ptr, !dbg !188
  %call222 = call i1 @expr_is_float(ptr %a.ptr220, ptr %a.ptr221), !dbg !188
  %p.i64223 = zext i1 %call222 to i64, !dbg !188
  %or.l224 = trunc i64 %p.i64223 to i1, !dbg !188
  br i1 %or.l224, label %or.merge226, label %or.rhs225, !dbg !188

match.next215:                                    ; preds = %match.next162
  %tag.val245 = call i64 @TokenKind.Star(), !dbg !191
  %match.cmp246 = icmp eq i64 %tag157, %tag.val245, !dbg !191
  br i1 %match.cmp246, label %match.arm244, label %match.next247, !dbg !191

or.rhs225:                                        ; preds = %match.arm212
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !188
  %e228 = load i64, ptr %e, align 8, !dbg !188
  %xm.ptr229 = inttoptr i64 %e228 to ptr, !dbg !188
  %fget230 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr229), !dbg !188
  %a.ptr231 = inttoptr i64 %ctx227 to ptr, !dbg !188
  %a.ptr232 = inttoptr i64 %fget230 to ptr, !dbg !188
  %call233 = call i1 @expr_is_float(ptr %a.ptr231, ptr %a.ptr232), !dbg !188
  %p.i64234 = zext i1 %call233 to i64, !dbg !188
  br label %or.merge226, !dbg !188

or.merge226:                                      ; preds = %or.rhs225, %match.arm212
  %or235 = phi i64 [ 1, %match.arm212 ], [ %p.i64234, %or.rhs225 ], !dbg !188
  %cond236 = trunc i64 %or235 to i1, !dbg !188
  br i1 %cond236, label %then237, label %else238, !dbg !188

then237:                                          ; preds = %or.merge226
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !192
  %a.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !192
  %call242 = call i64 @float_binop(ptr %a.ptr241, i64 %call123, i64 %call131, i64 1), !dbg !192
  ret i64 %call242, !dbg !192

else238:                                          ; preds = %or.merge226
  br label %merge239, !dbg !192

merge239:                                         ; preds = %else238
  %call243 = call i64 @LLVMBuildSub(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !191
  ret i64 %call243, !dbg !191

match.arm244:                                     ; preds = %match.next215
  %ctx248 = load i64, ptr %ctx, align 8, !dbg !191
  %e249 = load i64, ptr %e, align 8, !dbg !191
  %xm.ptr250 = inttoptr i64 %e249 to ptr, !dbg !191
  %fget251 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr250), !dbg !191
  %a.ptr252 = inttoptr i64 %ctx248 to ptr, !dbg !191
  %a.ptr253 = inttoptr i64 %fget251 to ptr, !dbg !191
  %call254 = call i1 @expr_is_float(ptr %a.ptr252, ptr %a.ptr253), !dbg !191
  %p.i64255 = zext i1 %call254 to i64, !dbg !191
  %or.l256 = trunc i64 %p.i64255 to i1, !dbg !191
  br i1 %or.l256, label %or.merge258, label %or.rhs257, !dbg !191

match.next247:                                    ; preds = %match.next215
  %tag.val277 = call i64 @TokenKind.Slash(), !dbg !193
  %match.cmp278 = icmp eq i64 %tag157, %tag.val277, !dbg !193
  br i1 %match.cmp278, label %match.arm276, label %match.next279, !dbg !193

or.rhs257:                                        ; preds = %match.arm244
  %ctx259 = load i64, ptr %ctx, align 8, !dbg !191
  %e260 = load i64, ptr %e, align 8, !dbg !191
  %xm.ptr261 = inttoptr i64 %e260 to ptr, !dbg !191
  %fget262 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr261), !dbg !191
  %a.ptr263 = inttoptr i64 %ctx259 to ptr, !dbg !191
  %a.ptr264 = inttoptr i64 %fget262 to ptr, !dbg !191
  %call265 = call i1 @expr_is_float(ptr %a.ptr263, ptr %a.ptr264), !dbg !191
  %p.i64266 = zext i1 %call265 to i64, !dbg !191
  br label %or.merge258, !dbg !191

or.merge258:                                      ; preds = %or.rhs257, %match.arm244
  %or267 = phi i64 [ 1, %match.arm244 ], [ %p.i64266, %or.rhs257 ], !dbg !191
  %cond268 = trunc i64 %or267 to i1, !dbg !191
  br i1 %cond268, label %then269, label %else270, !dbg !191

then269:                                          ; preds = %or.merge258
  %ctx272 = load i64, ptr %ctx, align 8, !dbg !194
  %a.ptr273 = inttoptr i64 %ctx272 to ptr, !dbg !194
  %call274 = call i64 @float_binop(ptr %a.ptr273, i64 %call123, i64 %call131, i64 2), !dbg !194
  ret i64 %call274, !dbg !194

else270:                                          ; preds = %or.merge258
  br label %merge271, !dbg !194

merge271:                                         ; preds = %else270
  %call275 = call i64 @LLVMBuildMul(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !193
  ret i64 %call275, !dbg !193

match.arm276:                                     ; preds = %match.next247
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !193
  %e281 = load i64, ptr %e, align 8, !dbg !193
  %xm.ptr282 = inttoptr i64 %e281 to ptr, !dbg !193
  %fget283 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr282), !dbg !193
  %a.ptr284 = inttoptr i64 %ctx280 to ptr, !dbg !193
  %a.ptr285 = inttoptr i64 %fget283 to ptr, !dbg !193
  %call286 = call i1 @expr_is_float(ptr %a.ptr284, ptr %a.ptr285), !dbg !193
  %p.i64287 = zext i1 %call286 to i64, !dbg !193
  %or.l288 = trunc i64 %p.i64287 to i1, !dbg !193
  br i1 %or.l288, label %or.merge290, label %or.rhs289, !dbg !193

match.next279:                                    ; preds = %match.next247
  %tag.val309 = call i64 @TokenKind.Percent(), !dbg !195
  %match.cmp310 = icmp eq i64 %tag157, %tag.val309, !dbg !195
  br i1 %match.cmp310, label %match.arm308, label %match.next311, !dbg !195

or.rhs289:                                        ; preds = %match.arm276
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !193
  %e292 = load i64, ptr %e, align 8, !dbg !193
  %xm.ptr293 = inttoptr i64 %e292 to ptr, !dbg !193
  %fget294 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr293), !dbg !193
  %a.ptr295 = inttoptr i64 %ctx291 to ptr, !dbg !193
  %a.ptr296 = inttoptr i64 %fget294 to ptr, !dbg !193
  %call297 = call i1 @expr_is_float(ptr %a.ptr295, ptr %a.ptr296), !dbg !193
  %p.i64298 = zext i1 %call297 to i64, !dbg !193
  br label %or.merge290, !dbg !193

or.merge290:                                      ; preds = %or.rhs289, %match.arm276
  %or299 = phi i64 [ 1, %match.arm276 ], [ %p.i64298, %or.rhs289 ], !dbg !193
  %cond300 = trunc i64 %or299 to i1, !dbg !193
  br i1 %cond300, label %then301, label %else302, !dbg !193

then301:                                          ; preds = %or.merge290
  %ctx304 = load i64, ptr %ctx, align 8, !dbg !196
  %a.ptr305 = inttoptr i64 %ctx304 to ptr, !dbg !196
  %call306 = call i64 @float_binop(ptr %a.ptr305, i64 %call123, i64 %call131, i64 3), !dbg !196
  ret i64 %call306, !dbg !196

else302:                                          ; preds = %or.merge290
  br label %merge303, !dbg !196

merge303:                                         ; preds = %else302
  %call307 = call i64 @LLVMBuildSDiv(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !195
  ret i64 %call307, !dbg !195

match.arm308:                                     ; preds = %match.next279
  %call312 = call i64 @LLVMBuildSRem(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !197
  ret i64 %call312, !dbg !197

match.next311:                                    ; preds = %match.next279
  %tag.val314 = call i64 @TokenKind.Amp(), !dbg !197
  %match.cmp315 = icmp eq i64 %tag157, %tag.val314, !dbg !197
  br i1 %match.cmp315, label %match.arm313, label %match.next316, !dbg !197

match.arm313:                                     ; preds = %match.next311
  %call317 = call i64 @LLVMBuildAnd(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !198
  ret i64 %call317, !dbg !198

match.next316:                                    ; preds = %match.next311
  %tag.val319 = call i64 @TokenKind.Pipe(), !dbg !198
  %match.cmp320 = icmp eq i64 %tag157, %tag.val319, !dbg !198
  br i1 %match.cmp320, label %match.arm318, label %match.next321, !dbg !198

match.arm318:                                     ; preds = %match.next316
  %call322 = call i64 @LLVMBuildOr(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !199
  ret i64 %call322, !dbg !199

match.next321:                                    ; preds = %match.next316
  %tag.val324 = call i64 @TokenKind.Caret(), !dbg !199
  %match.cmp325 = icmp eq i64 %tag157, %tag.val324, !dbg !199
  br i1 %match.cmp325, label %match.arm323, label %match.next326, !dbg !199

match.arm323:                                     ; preds = %match.next321
  %call327 = call i64 @LLVMBuildXor(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !200
  ret i64 %call327, !dbg !200

match.next326:                                    ; preds = %match.next321
  %tag.val329 = call i64 @TokenKind.Shl(), !dbg !200
  %match.cmp330 = icmp eq i64 %tag157, %tag.val329, !dbg !200
  br i1 %match.cmp330, label %match.arm328, label %match.next331, !dbg !200

match.arm328:                                     ; preds = %match.next326
  %call332 = call i64 @LLVMBuildShl(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !201
  ret i64 %call332, !dbg !201

match.next331:                                    ; preds = %match.next326
  %tag.val334 = call i64 @TokenKind.Shr(), !dbg !201
  %match.cmp335 = icmp eq i64 %tag157, %tag.val334, !dbg !201
  br i1 %match.cmp335, label %match.arm333, label %match.next336, !dbg !201

match.arm333:                                     ; preds = %match.next331
  %call337 = call i64 @LLVMBuildAShr(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !202
  ret i64 %call337, !dbg !202

match.next336:                                    ; preds = %match.next331
  %tag.val339 = call i64 @TokenKind.Eq(), !dbg !202
  %match.cmp340 = icmp eq i64 %tag157, %tag.val339, !dbg !202
  br i1 %match.cmp340, label %match.arm338, label %match.next341, !dbg !202

match.arm338:                                     ; preds = %match.next336
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !202
  %e343 = load i64, ptr %e, align 8, !dbg !202
  %xm.ptr344 = inttoptr i64 %e343 to ptr, !dbg !202
  %fget345 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr344), !dbg !202
  %a.ptr346 = inttoptr i64 %ctx342 to ptr, !dbg !202
  %a.ptr347 = inttoptr i64 %fget345 to ptr, !dbg !202
  %call348 = call i1 @expr_is_string(ptr %a.ptr346, ptr %a.ptr347), !dbg !202
  %p.i64349 = zext i1 %call348 to i64, !dbg !202
  %cond350 = trunc i64 %p.i64349 to i1, !dbg !202
  br i1 %cond350, label %then351, label %else352, !dbg !202

match.next341:                                    ; preds = %match.next336
  %tag.val485 = call i64 @TokenKind.NotEq(), !dbg !203
  %match.cmp486 = icmp eq i64 %tag157, %tag.val485, !dbg !203
  br i1 %match.cmp486, label %match.arm484, label %match.next487, !dbg !203

then351:                                          ; preds = %match.arm338
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !204
  %call355 = call i64 @get_or_declare_fn(i64 %ctx354, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 2), !dbg !204
  %seq_fn = alloca i64, align 8, !dbg !204
  store i64 %call355, ptr %seq_fn, align 8, !dbg !204
    #dbg_declare(ptr %seq_fn, !91, !DIExpression(), !205)
  %seq_args = alloca i64, align 8, !dbg !206
  %call356 = call i64 @List.new(), !dbg !206
  store i64 %call356, ptr %seq_args, align 8, !dbg !206
    #dbg_declare(ptr %seq_args, !92, !DIExpression(), !207)
  %seq_args357 = load i64, ptr %seq_args, align 8, !dbg !206
  %call358 = call i64 @List.push(i64 %seq_args357, i64 %call123), !dbg !206
  %seq_args359 = load i64, ptr %seq_args, align 8, !dbg !206
  %call360 = call i64 @List.push(i64 %seq_args359, i64 %call131), !dbg !206
  %call361 = call i64 @abi_is_typed(), !dbg !206
  %ne = icmp ne i64 %call361, 0, !dbg !206
  %ne.i64 = zext i1 %ne to i64, !dbg !206
  %cond362 = trunc i64 %ne.i64 to i1, !dbg !206
  br i1 %cond362, label %then363, label %else364, !dbg !206

else352:                                          ; preds = %match.arm338
  br label %merge353, !dbg !208

merge353:                                         ; preds = %else352
  %ctx394 = load i64, ptr %ctx, align 8, !dbg !208
  %e395 = load i64, ptr %e, align 8, !dbg !208
  %xm.ptr396 = inttoptr i64 %e395 to ptr, !dbg !208
  %fget397 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr396), !dbg !208
  %a.ptr398 = inttoptr i64 %ctx394 to ptr, !dbg !208
  %a.ptr399 = inttoptr i64 %fget397 to ptr, !dbg !208
  %call400 = call i1 @expr_is_string(ptr %a.ptr398, ptr %a.ptr399), !dbg !208
  %p.i64401 = zext i1 %call400 to i64, !dbg !208
  %cond402 = trunc i64 %p.i64401 to i1, !dbg !208
  br i1 %cond402, label %then403, label %else404, !dbg !208

then363:                                          ; preds = %then351
  %seq_ptypes = alloca i64, align 8, !dbg !209
  %call366 = call i64 @List.new(), !dbg !209
  store i64 %call366, ptr %seq_ptypes, align 8, !dbg !209
    #dbg_declare(ptr %seq_ptypes, !93, !DIExpression(), !210)
  %seq_ptypes367 = load i64, ptr %seq_ptypes, align 8, !dbg !209
  %ctx368 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr369 = inttoptr i64 %ctx368 to ptr, !dbg !209
  %fget370 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr369), !dbg !209
  %call371 = call i64 @List.push(i64 %seq_ptypes367, i64 %fget370), !dbg !209
  %seq_ptypes372 = load i64, ptr %seq_ptypes, align 8, !dbg !209
  %ctx373 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr374 = inttoptr i64 %ctx373 to ptr, !dbg !209
  %fget375 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr374), !dbg !209
  %call376 = call i64 @List.push(i64 %seq_ptypes372, i64 %fget375), !dbg !209
  %ctx377 = load i64, ptr %ctx, align 8, !dbg !211
  %xm.ptr378 = inttoptr i64 %ctx377 to ptr, !dbg !211
  %fget379 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr378), !dbg !211
  %seq_ptypes380 = load i64, ptr %seq_ptypes, align 8, !dbg !211
  %call381 = call i64 @vela_make_fn_type_typed(i64 %fget379, i64 %seq_ptypes380, i64 0), !dbg !211
  %seq_ty = alloca i64, align 8, !dbg !211
  store i64 %call381, ptr %seq_ty, align 8, !dbg !211
    #dbg_declare(ptr %seq_ty, !94, !DIExpression(), !212)
  %seq_args382 = load i64, ptr %seq_args, align 8, !dbg !213
  %call383 = call i64 @vela_build_call(i64 %fget, i64 %call381, i64 %call355, i64 %seq_args382, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !213
  ret i64 %call383, !dbg !213

else364:                                          ; preds = %then351
  br label %merge365, !dbg !213

merge365:                                         ; preds = %else364
  %ctx384 = load i64, ptr %ctx, align 8, !dbg !214
  %xm.ptr385 = inttoptr i64 %ctx384 to ptr, !dbg !214
  %fget386 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr385), !dbg !214
  %ctx387 = load i64, ptr %ctx, align 8, !dbg !214
  %xm.ptr388 = inttoptr i64 %ctx387 to ptr, !dbg !214
  %fget389 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr388), !dbg !214
  %call390 = call i64 @vela_make_fn_type_i64(i64 %fget386, i64 %fget389, i64 2, i64 0), !dbg !214
  %seq_ty391 = alloca i64, align 8, !dbg !214
  store i64 %call390, ptr %seq_ty391, align 8, !dbg !214
    #dbg_declare(ptr %seq_ty391, !95, !DIExpression(), !215)
  %seq_args392 = load i64, ptr %seq_args, align 8, !dbg !208
  %call393 = call i64 @vela_build_call(i64 %fget, i64 %call390, i64 %call355, i64 %seq_args392, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !208
  ret i64 %call393, !dbg !208

then403:                                          ; preds = %merge353
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !216
  %call407 = call i64 @get_or_declare_fn(i64 %ctx406, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 2), !dbg !216
  %seq_fn408 = alloca i64, align 8, !dbg !216
  store i64 %call407, ptr %seq_fn408, align 8, !dbg !216
    #dbg_declare(ptr %seq_fn408, !96, !DIExpression(), !217)
  %seq_args409 = alloca i64, align 8, !dbg !218
  %call410 = call i64 @List.new(), !dbg !218
  store i64 %call410, ptr %seq_args409, align 8, !dbg !218
    #dbg_declare(ptr %seq_args409, !97, !DIExpression(), !219)
  %seq_args411 = load i64, ptr %seq_args409, align 8, !dbg !218
  %call412 = call i64 @List.push(i64 %seq_args411, i64 %call123), !dbg !218
  %seq_args413 = load i64, ptr %seq_args409, align 8, !dbg !218
  %call414 = call i64 @List.push(i64 %seq_args413, i64 %call131), !dbg !218
  %call415 = call i64 @abi_is_typed(), !dbg !218
  %ne416 = icmp ne i64 %call415, 0, !dbg !218
  %ne.i64417 = zext i1 %ne416 to i64, !dbg !218
  %cond418 = trunc i64 %ne.i64417 to i1, !dbg !218
  br i1 %cond418, label %then419, label %else420, !dbg !218

else404:                                          ; preds = %merge353
  br label %merge405, !dbg !220

merge405:                                         ; preds = %else404
  %ctx452 = load i64, ptr %ctx, align 8, !dbg !220
  %e453 = load i64, ptr %e, align 8, !dbg !220
  %xm.ptr454 = inttoptr i64 %e453 to ptr, !dbg !220
  %fget455 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr454), !dbg !220
  %a.ptr456 = inttoptr i64 %ctx452 to ptr, !dbg !220
  %a.ptr457 = inttoptr i64 %fget455 to ptr, !dbg !220
  %call458 = call i1 @expr_is_float(ptr %a.ptr456, ptr %a.ptr457), !dbg !220
  %p.i64459 = zext i1 %call458 to i64, !dbg !220
  %or.l460 = trunc i64 %p.i64459 to i1, !dbg !220
  br i1 %or.l460, label %or.merge462, label %or.rhs461, !dbg !220

then419:                                          ; preds = %then403
  %seq_ptypes422 = alloca i64, align 8, !dbg !221
  %call423 = call i64 @List.new(), !dbg !221
  store i64 %call423, ptr %seq_ptypes422, align 8, !dbg !221
    #dbg_declare(ptr %seq_ptypes422, !98, !DIExpression(), !222)
  %seq_ptypes424 = load i64, ptr %seq_ptypes422, align 8, !dbg !221
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !221
  %xm.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !221
  %fget427 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr426), !dbg !221
  %call428 = call i64 @List.push(i64 %seq_ptypes424, i64 %fget427), !dbg !221
  %seq_ptypes429 = load i64, ptr %seq_ptypes422, align 8, !dbg !221
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !221
  %xm.ptr431 = inttoptr i64 %ctx430 to ptr, !dbg !221
  %fget432 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr431), !dbg !221
  %call433 = call i64 @List.push(i64 %seq_ptypes429, i64 %fget432), !dbg !221
  %ctx434 = load i64, ptr %ctx, align 8, !dbg !223
  %xm.ptr435 = inttoptr i64 %ctx434 to ptr, !dbg !223
  %fget436 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr435), !dbg !223
  %seq_ptypes437 = load i64, ptr %seq_ptypes422, align 8, !dbg !223
  %call438 = call i64 @vela_make_fn_type_typed(i64 %fget436, i64 %seq_ptypes437, i64 0), !dbg !223
  %seq_ty439 = alloca i64, align 8, !dbg !223
  store i64 %call438, ptr %seq_ty439, align 8, !dbg !223
    #dbg_declare(ptr %seq_ty439, !99, !DIExpression(), !224)
  %seq_args440 = load i64, ptr %seq_args409, align 8, !dbg !225
  %call441 = call i64 @vela_build_call(i64 %fget, i64 %call438, i64 %call407, i64 %seq_args440, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !225
  ret i64 %call441, !dbg !225

else420:                                          ; preds = %then403
  br label %merge421, !dbg !225

merge421:                                         ; preds = %else420
  %ctx442 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr443 = inttoptr i64 %ctx442 to ptr, !dbg !226
  %fget444 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr443), !dbg !226
  %ctx445 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr446 = inttoptr i64 %ctx445 to ptr, !dbg !226
  %fget447 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr446), !dbg !226
  %call448 = call i64 @vela_make_fn_type_i64(i64 %fget444, i64 %fget447, i64 2, i64 0), !dbg !226
  %seq_ty449 = alloca i64, align 8, !dbg !226
  store i64 %call448, ptr %seq_ty449, align 8, !dbg !226
    #dbg_declare(ptr %seq_ty449, !100, !DIExpression(), !227)
  %seq_args450 = load i64, ptr %seq_args409, align 8, !dbg !220
  %call451 = call i64 @vela_build_call(i64 %fget, i64 %call448, i64 %call407, i64 %seq_args450, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !220
  ret i64 %call451, !dbg !220

or.rhs461:                                        ; preds = %merge405
  %ctx463 = load i64, ptr %ctx, align 8, !dbg !220
  %e464 = load i64, ptr %e, align 8, !dbg !220
  %xm.ptr465 = inttoptr i64 %e464 to ptr, !dbg !220
  %fget466 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr465), !dbg !220
  %a.ptr467 = inttoptr i64 %ctx463 to ptr, !dbg !220
  %a.ptr468 = inttoptr i64 %fget466 to ptr, !dbg !220
  %call469 = call i1 @expr_is_float(ptr %a.ptr467, ptr %a.ptr468), !dbg !220
  %p.i64470 = zext i1 %call469 to i64, !dbg !220
  br label %or.merge462, !dbg !220

or.merge462:                                      ; preds = %or.rhs461, %merge405
  %or471 = phi i64 [ 1, %merge405 ], [ %p.i64470, %or.rhs461 ], !dbg !220
  %cond472 = trunc i64 %or471 to i1, !dbg !220
  br i1 %cond472, label %then473, label %else474, !dbg !220

then473:                                          ; preds = %or.merge462
  %ctx476 = load i64, ptr %ctx, align 8, !dbg !228
  %a.ptr477 = inttoptr i64 %ctx476 to ptr, !dbg !228
  %call478 = call i64 @float_cmp(ptr %a.ptr477, i64 %call123, i64 %call131, i64 1), !dbg !228
  ret i64 %call478, !dbg !228

else474:                                          ; preds = %or.merge462
  br label %merge475, !dbg !228

merge475:                                         ; preds = %else474
  %call479 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !229
  %cmp = alloca i64, align 8, !dbg !229
  store i64 %call479, ptr %cmp, align 8, !dbg !229
    #dbg_declare(ptr %cmp, !101, !DIExpression(), !230)
  %ctx480 = load i64, ptr %ctx, align 8, !dbg !203
  %xm.ptr481 = inttoptr i64 %ctx480 to ptr, !dbg !203
  %fget482 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr481), !dbg !203
  %call483 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call479, i64 %fget482, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !203
  ret i64 %call483, !dbg !203

match.arm484:                                     ; preds = %match.next341
  %ctx488 = load i64, ptr %ctx, align 8, !dbg !203
  %e489 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr490 = inttoptr i64 %e489 to ptr, !dbg !203
  %fget491 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr490), !dbg !203
  %a.ptr492 = inttoptr i64 %ctx488 to ptr, !dbg !203
  %a.ptr493 = inttoptr i64 %fget491 to ptr, !dbg !203
  %call494 = call i1 @expr_is_string(ptr %a.ptr492, ptr %a.ptr493), !dbg !203
  %p.i64495 = zext i1 %call494 to i64, !dbg !203
  %cond496 = trunc i64 %p.i64495 to i1, !dbg !203
  br i1 %cond496, label %then497, label %else498, !dbg !203

match.next487:                                    ; preds = %match.next341
  %tag.val679 = call i64 @TokenKind.Lt(), !dbg !231
  %match.cmp680 = icmp eq i64 %tag157, %tag.val679, !dbg !231
  br i1 %match.cmp680, label %match.arm678, label %match.next681, !dbg !231

then497:                                          ; preds = %match.arm484
  %ctx500 = load i64, ptr %ctx, align 8, !dbg !232
  %call501 = call i64 @get_or_declare_fn(i64 %ctx500, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 2), !dbg !232
  %sne_fn = alloca i64, align 8, !dbg !232
  store i64 %call501, ptr %sne_fn, align 8, !dbg !232
    #dbg_declare(ptr %sne_fn, !102, !DIExpression(), !233)
  %sne_args = alloca i64, align 8, !dbg !234
  %call502 = call i64 @List.new(), !dbg !234
  store i64 %call502, ptr %sne_args, align 8, !dbg !234
    #dbg_declare(ptr %sne_args, !103, !DIExpression(), !235)
  %sne_args503 = load i64, ptr %sne_args, align 8, !dbg !234
  %call504 = call i64 @List.push(i64 %sne_args503, i64 %call123), !dbg !234
  %sne_args505 = load i64, ptr %sne_args, align 8, !dbg !234
  %call506 = call i64 @List.push(i64 %sne_args505, i64 %call131), !dbg !234
  %call507 = call i64 @abi_is_typed(), !dbg !234
  %ne508 = icmp ne i64 %call507, 0, !dbg !234
  %ne.i64509 = zext i1 %ne508 to i64, !dbg !234
  %cond510 = trunc i64 %ne.i64509 to i1, !dbg !234
  br i1 %cond510, label %then511, label %else512, !dbg !234

else498:                                          ; preds = %match.arm484
  br label %merge499, !dbg !236

merge499:                                         ; preds = %else498
  %ctx563 = load i64, ptr %ctx, align 8, !dbg !236
  %e564 = load i64, ptr %e, align 8, !dbg !236
  %xm.ptr565 = inttoptr i64 %e564 to ptr, !dbg !236
  %fget566 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr565), !dbg !236
  %a.ptr567 = inttoptr i64 %ctx563 to ptr, !dbg !236
  %a.ptr568 = inttoptr i64 %fget566 to ptr, !dbg !236
  %call569 = call i1 @expr_is_string(ptr %a.ptr567, ptr %a.ptr568), !dbg !236
  %p.i64570 = zext i1 %call569 to i64, !dbg !236
  %cond571 = trunc i64 %p.i64570 to i1, !dbg !236
  br i1 %cond571, label %then572, label %else573, !dbg !236

then511:                                          ; preds = %then497
  %sne_ptypes = alloca i64, align 8, !dbg !237
  %call514 = call i64 @List.new(), !dbg !237
  store i64 %call514, ptr %sne_ptypes, align 8, !dbg !237
    #dbg_declare(ptr %sne_ptypes, !104, !DIExpression(), !238)
  %sne_ptypes515 = load i64, ptr %sne_ptypes, align 8, !dbg !237
  %ctx516 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr517 = inttoptr i64 %ctx516 to ptr, !dbg !237
  %fget518 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr517), !dbg !237
  %call519 = call i64 @List.push(i64 %sne_ptypes515, i64 %fget518), !dbg !237
  %sne_ptypes520 = load i64, ptr %sne_ptypes, align 8, !dbg !237
  %ctx521 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr522 = inttoptr i64 %ctx521 to ptr, !dbg !237
  %fget523 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr522), !dbg !237
  %call524 = call i64 @List.push(i64 %sne_ptypes520, i64 %fget523), !dbg !237
  %ctx525 = load i64, ptr %ctx, align 8, !dbg !239
  %xm.ptr526 = inttoptr i64 %ctx525 to ptr, !dbg !239
  %fget527 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr526), !dbg !239
  %sne_ptypes528 = load i64, ptr %sne_ptypes, align 8, !dbg !239
  %call529 = call i64 @vela_make_fn_type_typed(i64 %fget527, i64 %sne_ptypes528, i64 0), !dbg !239
  %sne_ty = alloca i64, align 8, !dbg !239
  store i64 %call529, ptr %sne_ty, align 8, !dbg !239
    #dbg_declare(ptr %sne_ty, !105, !DIExpression(), !240)
  %sne_args530 = load i64, ptr %sne_args, align 8, !dbg !241
  %call531 = call i64 @vela_build_call(i64 %fget, i64 %call529, i64 %call501, i64 %sne_args530, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !241
  %eq_result = alloca i64, align 8, !dbg !241
  store i64 %call531, ptr %eq_result, align 8, !dbg !241
    #dbg_declare(ptr %eq_result, !106, !DIExpression(), !242)
  %ctx532 = load i64, ptr %ctx, align 8, !dbg !243
  %xm.ptr533 = inttoptr i64 %ctx532 to ptr, !dbg !243
  %fget534 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr533), !dbg !243
  %call535 = call i64 @LLVMConstInt(i64 %fget534, i64 0, i64 0), !dbg !243
  %zero = alloca i64, align 8, !dbg !243
  store i64 %call535, ptr %zero, align 8, !dbg !243
    #dbg_declare(ptr %zero, !107, !DIExpression(), !244)
  %call536 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call531, i64 %call535, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !245
  %neq = alloca i64, align 8, !dbg !245
  store i64 %call536, ptr %neq, align 8, !dbg !245
    #dbg_declare(ptr %neq, !108, !DIExpression(), !246)
  %ctx537 = load i64, ptr %ctx, align 8, !dbg !247
  %xm.ptr538 = inttoptr i64 %ctx537 to ptr, !dbg !247
  %fget539 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr538), !dbg !247
  %call540 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call536, i64 %fget539, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !247
  ret i64 %call540, !dbg !247

else512:                                          ; preds = %then497
  br label %merge513, !dbg !247

merge513:                                         ; preds = %else512
  %ctx541 = load i64, ptr %ctx, align 8, !dbg !248
  %xm.ptr542 = inttoptr i64 %ctx541 to ptr, !dbg !248
  %fget543 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr542), !dbg !248
  %ctx544 = load i64, ptr %ctx, align 8, !dbg !248
  %xm.ptr545 = inttoptr i64 %ctx544 to ptr, !dbg !248
  %fget546 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr545), !dbg !248
  %call547 = call i64 @vela_make_fn_type_i64(i64 %fget543, i64 %fget546, i64 2, i64 0), !dbg !248
  %sne_ty548 = alloca i64, align 8, !dbg !248
  store i64 %call547, ptr %sne_ty548, align 8, !dbg !248
    #dbg_declare(ptr %sne_ty548, !109, !DIExpression(), !249)
  %sne_args549 = load i64, ptr %sne_args, align 8, !dbg !250
  %call550 = call i64 @vela_build_call(i64 %fget, i64 %call547, i64 %call501, i64 %sne_args549, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !250
  %eq_result551 = alloca i64, align 8, !dbg !250
  store i64 %call550, ptr %eq_result551, align 8, !dbg !250
    #dbg_declare(ptr %eq_result551, !110, !DIExpression(), !251)
  %ctx552 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr553 = inttoptr i64 %ctx552 to ptr, !dbg !252
  %fget554 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr553), !dbg !252
  %call555 = call i64 @LLVMConstInt(i64 %fget554, i64 0, i64 0), !dbg !252
  %zero556 = alloca i64, align 8, !dbg !252
  store i64 %call555, ptr %zero556, align 8, !dbg !252
    #dbg_declare(ptr %zero556, !111, !DIExpression(), !253)
  %call557 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call550, i64 %call555, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !254
  %neq558 = alloca i64, align 8, !dbg !254
  store i64 %call557, ptr %neq558, align 8, !dbg !254
    #dbg_declare(ptr %neq558, !112, !DIExpression(), !255)
  %ctx559 = load i64, ptr %ctx, align 8, !dbg !236
  %xm.ptr560 = inttoptr i64 %ctx559 to ptr, !dbg !236
  %fget561 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr560), !dbg !236
  %call562 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call557, i64 %fget561, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !236
  ret i64 %call562, !dbg !236

then572:                                          ; preds = %merge499
  %ctx575 = load i64, ptr %ctx, align 8, !dbg !256
  %call576 = call i64 @get_or_declare_fn(i64 %ctx575, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 2), !dbg !256
  %sne_fn577 = alloca i64, align 8, !dbg !256
  store i64 %call576, ptr %sne_fn577, align 8, !dbg !256
    #dbg_declare(ptr %sne_fn577, !113, !DIExpression(), !257)
  %sne_args578 = alloca i64, align 8, !dbg !258
  %call579 = call i64 @List.new(), !dbg !258
  store i64 %call579, ptr %sne_args578, align 8, !dbg !258
    #dbg_declare(ptr %sne_args578, !114, !DIExpression(), !259)
  %sne_args580 = load i64, ptr %sne_args578, align 8, !dbg !258
  %call581 = call i64 @List.push(i64 %sne_args580, i64 %call123), !dbg !258
  %sne_args582 = load i64, ptr %sne_args578, align 8, !dbg !258
  %call583 = call i64 @List.push(i64 %sne_args582, i64 %call131), !dbg !258
  %call584 = call i64 @abi_is_typed(), !dbg !258
  %ne585 = icmp ne i64 %call584, 0, !dbg !258
  %ne.i64586 = zext i1 %ne585 to i64, !dbg !258
  %cond587 = trunc i64 %ne.i64586 to i1, !dbg !258
  br i1 %cond587, label %then588, label %else589, !dbg !258

else573:                                          ; preds = %merge499
  br label %merge574, !dbg !260

merge574:                                         ; preds = %else573
  %ctx645 = load i64, ptr %ctx, align 8, !dbg !260
  %e646 = load i64, ptr %e, align 8, !dbg !260
  %xm.ptr647 = inttoptr i64 %e646 to ptr, !dbg !260
  %fget648 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr647), !dbg !260
  %a.ptr649 = inttoptr i64 %ctx645 to ptr, !dbg !260
  %a.ptr650 = inttoptr i64 %fget648 to ptr, !dbg !260
  %call651 = call i1 @expr_is_float(ptr %a.ptr649, ptr %a.ptr650), !dbg !260
  %p.i64652 = zext i1 %call651 to i64, !dbg !260
  %or.l653 = trunc i64 %p.i64652 to i1, !dbg !260
  br i1 %or.l653, label %or.merge655, label %or.rhs654, !dbg !260

then588:                                          ; preds = %then572
  %sne_ptypes591 = alloca i64, align 8, !dbg !261
  %call592 = call i64 @List.new(), !dbg !261
  store i64 %call592, ptr %sne_ptypes591, align 8, !dbg !261
    #dbg_declare(ptr %sne_ptypes591, !115, !DIExpression(), !262)
  %sne_ptypes593 = load i64, ptr %sne_ptypes591, align 8, !dbg !261
  %ctx594 = load i64, ptr %ctx, align 8, !dbg !261
  %xm.ptr595 = inttoptr i64 %ctx594 to ptr, !dbg !261
  %fget596 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr595), !dbg !261
  %call597 = call i64 @List.push(i64 %sne_ptypes593, i64 %fget596), !dbg !261
  %sne_ptypes598 = load i64, ptr %sne_ptypes591, align 8, !dbg !261
  %ctx599 = load i64, ptr %ctx, align 8, !dbg !261
  %xm.ptr600 = inttoptr i64 %ctx599 to ptr, !dbg !261
  %fget601 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr600), !dbg !261
  %call602 = call i64 @List.push(i64 %sne_ptypes598, i64 %fget601), !dbg !261
  %ctx603 = load i64, ptr %ctx, align 8, !dbg !263
  %xm.ptr604 = inttoptr i64 %ctx603 to ptr, !dbg !263
  %fget605 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr604), !dbg !263
  %sne_ptypes606 = load i64, ptr %sne_ptypes591, align 8, !dbg !263
  %call607 = call i64 @vela_make_fn_type_typed(i64 %fget605, i64 %sne_ptypes606, i64 0), !dbg !263
  %sne_ty608 = alloca i64, align 8, !dbg !263
  store i64 %call607, ptr %sne_ty608, align 8, !dbg !263
    #dbg_declare(ptr %sne_ty608, !116, !DIExpression(), !264)
  %sne_args609 = load i64, ptr %sne_args578, align 8, !dbg !265
  %call610 = call i64 @vela_build_call(i64 %fget, i64 %call607, i64 %call576, i64 %sne_args609, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !265
  %eq_result611 = alloca i64, align 8, !dbg !265
  store i64 %call610, ptr %eq_result611, align 8, !dbg !265
    #dbg_declare(ptr %eq_result611, !117, !DIExpression(), !266)
  %ctx612 = load i64, ptr %ctx, align 8, !dbg !267
  %xm.ptr613 = inttoptr i64 %ctx612 to ptr, !dbg !267
  %fget614 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr613), !dbg !267
  %call615 = call i64 @LLVMConstInt(i64 %fget614, i64 0, i64 0), !dbg !267
  %zero616 = alloca i64, align 8, !dbg !267
  store i64 %call615, ptr %zero616, align 8, !dbg !267
    #dbg_declare(ptr %zero616, !118, !DIExpression(), !268)
  %call617 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call610, i64 %call615, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !269
  %neq618 = alloca i64, align 8, !dbg !269
  store i64 %call617, ptr %neq618, align 8, !dbg !269
    #dbg_declare(ptr %neq618, !119, !DIExpression(), !270)
  %ctx619 = load i64, ptr %ctx, align 8, !dbg !271
  %xm.ptr620 = inttoptr i64 %ctx619 to ptr, !dbg !271
  %fget621 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr620), !dbg !271
  %call622 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call617, i64 %fget621, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !271
  ret i64 %call622, !dbg !271

else589:                                          ; preds = %then572
  br label %merge590, !dbg !271

merge590:                                         ; preds = %else589
  %ctx623 = load i64, ptr %ctx, align 8, !dbg !272
  %xm.ptr624 = inttoptr i64 %ctx623 to ptr, !dbg !272
  %fget625 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr624), !dbg !272
  %ctx626 = load i64, ptr %ctx, align 8, !dbg !272
  %xm.ptr627 = inttoptr i64 %ctx626 to ptr, !dbg !272
  %fget628 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr627), !dbg !272
  %call629 = call i64 @vela_make_fn_type_i64(i64 %fget625, i64 %fget628, i64 2, i64 0), !dbg !272
  %sne_ty630 = alloca i64, align 8, !dbg !272
  store i64 %call629, ptr %sne_ty630, align 8, !dbg !272
    #dbg_declare(ptr %sne_ty630, !120, !DIExpression(), !273)
  %sne_args631 = load i64, ptr %sne_args578, align 8, !dbg !274
  %call632 = call i64 @vela_build_call(i64 %fget, i64 %call629, i64 %call576, i64 %sne_args631, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !274
  %eq_result633 = alloca i64, align 8, !dbg !274
  store i64 %call632, ptr %eq_result633, align 8, !dbg !274
    #dbg_declare(ptr %eq_result633, !121, !DIExpression(), !275)
  %ctx634 = load i64, ptr %ctx, align 8, !dbg !276
  %xm.ptr635 = inttoptr i64 %ctx634 to ptr, !dbg !276
  %fget636 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr635), !dbg !276
  %call637 = call i64 @LLVMConstInt(i64 %fget636, i64 0, i64 0), !dbg !276
  %zero638 = alloca i64, align 8, !dbg !276
  store i64 %call637, ptr %zero638, align 8, !dbg !276
    #dbg_declare(ptr %zero638, !122, !DIExpression(), !277)
  %call639 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call632, i64 %call637, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !278
  %neq640 = alloca i64, align 8, !dbg !278
  store i64 %call639, ptr %neq640, align 8, !dbg !278
    #dbg_declare(ptr %neq640, !123, !DIExpression(), !279)
  %ctx641 = load i64, ptr %ctx, align 8, !dbg !260
  %xm.ptr642 = inttoptr i64 %ctx641 to ptr, !dbg !260
  %fget643 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr642), !dbg !260
  %call644 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call639, i64 %fget643, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !260
  ret i64 %call644, !dbg !260

or.rhs654:                                        ; preds = %merge574
  %ctx656 = load i64, ptr %ctx, align 8, !dbg !260
  %e657 = load i64, ptr %e, align 8, !dbg !260
  %xm.ptr658 = inttoptr i64 %e657 to ptr, !dbg !260
  %fget659 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr658), !dbg !260
  %a.ptr660 = inttoptr i64 %ctx656 to ptr, !dbg !260
  %a.ptr661 = inttoptr i64 %fget659 to ptr, !dbg !260
  %call662 = call i1 @expr_is_float(ptr %a.ptr660, ptr %a.ptr661), !dbg !260
  %p.i64663 = zext i1 %call662 to i64, !dbg !260
  br label %or.merge655, !dbg !260

or.merge655:                                      ; preds = %or.rhs654, %merge574
  %or664 = phi i64 [ 1, %merge574 ], [ %p.i64663, %or.rhs654 ], !dbg !260
  %cond665 = trunc i64 %or664 to i1, !dbg !260
  br i1 %cond665, label %then666, label %else667, !dbg !260

then666:                                          ; preds = %or.merge655
  %ctx669 = load i64, ptr %ctx, align 8, !dbg !280
  %a.ptr670 = inttoptr i64 %ctx669 to ptr, !dbg !280
  %call671 = call i64 @float_cmp(ptr %a.ptr670, i64 %call123, i64 %call131, i64 6), !dbg !280
  ret i64 %call671, !dbg !280

else667:                                          ; preds = %or.merge655
  br label %merge668, !dbg !280

merge668:                                         ; preds = %else667
  %call672 = call i64 @LLVMBuildICmp(i64 %fget, i64 33, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %cmp673 = alloca i64, align 8, !dbg !281
  store i64 %call672, ptr %cmp673, align 8, !dbg !281
    #dbg_declare(ptr %cmp673, !124, !DIExpression(), !282)
  %ctx674 = load i64, ptr %ctx, align 8, !dbg !231
  %xm.ptr675 = inttoptr i64 %ctx674 to ptr, !dbg !231
  %fget676 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr675), !dbg !231
  %call677 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call672, i64 %fget676, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !231
  ret i64 %call677, !dbg !231

match.arm678:                                     ; preds = %match.next487
  %ctx682 = load i64, ptr %ctx, align 8, !dbg !231
  %e683 = load i64, ptr %e, align 8, !dbg !231
  %xm.ptr684 = inttoptr i64 %e683 to ptr, !dbg !231
  %fget685 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr684), !dbg !231
  %a.ptr686 = inttoptr i64 %ctx682 to ptr, !dbg !231
  %a.ptr687 = inttoptr i64 %fget685 to ptr, !dbg !231
  %call688 = call i1 @expr_is_float(ptr %a.ptr686, ptr %a.ptr687), !dbg !231
  %p.i64689 = zext i1 %call688 to i64, !dbg !231
  %or.l690 = trunc i64 %p.i64689 to i1, !dbg !231
  br i1 %or.l690, label %or.merge692, label %or.rhs691, !dbg !231

match.next681:                                    ; preds = %match.next487
  %tag.val716 = call i64 @TokenKind.LtEq(), !dbg !283
  %match.cmp717 = icmp eq i64 %tag157, %tag.val716, !dbg !283
  br i1 %match.cmp717, label %match.arm715, label %match.next718, !dbg !283

or.rhs691:                                        ; preds = %match.arm678
  %ctx693 = load i64, ptr %ctx, align 8, !dbg !231
  %e694 = load i64, ptr %e, align 8, !dbg !231
  %xm.ptr695 = inttoptr i64 %e694 to ptr, !dbg !231
  %fget696 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr695), !dbg !231
  %a.ptr697 = inttoptr i64 %ctx693 to ptr, !dbg !231
  %a.ptr698 = inttoptr i64 %fget696 to ptr, !dbg !231
  %call699 = call i1 @expr_is_float(ptr %a.ptr697, ptr %a.ptr698), !dbg !231
  %p.i64700 = zext i1 %call699 to i64, !dbg !231
  br label %or.merge692, !dbg !231

or.merge692:                                      ; preds = %or.rhs691, %match.arm678
  %or701 = phi i64 [ 1, %match.arm678 ], [ %p.i64700, %or.rhs691 ], !dbg !231
  %cond702 = trunc i64 %or701 to i1, !dbg !231
  br i1 %cond702, label %then703, label %else704, !dbg !231

then703:                                          ; preds = %or.merge692
  %ctx706 = load i64, ptr %ctx, align 8, !dbg !284
  %a.ptr707 = inttoptr i64 %ctx706 to ptr, !dbg !284
  %call708 = call i64 @float_cmp(ptr %a.ptr707, i64 %call123, i64 %call131, i64 4), !dbg !284
  ret i64 %call708, !dbg !284

else704:                                          ; preds = %or.merge692
  br label %merge705, !dbg !284

merge705:                                         ; preds = %else704
  %call709 = call i64 @LLVMBuildICmp(i64 %fget, i64 40, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !285
  %cmp710 = alloca i64, align 8, !dbg !285
  store i64 %call709, ptr %cmp710, align 8, !dbg !285
    #dbg_declare(ptr %cmp710, !125, !DIExpression(), !286)
  %ctx711 = load i64, ptr %ctx, align 8, !dbg !283
  %xm.ptr712 = inttoptr i64 %ctx711 to ptr, !dbg !283
  %fget713 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr712), !dbg !283
  %call714 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call709, i64 %fget713, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !283
  ret i64 %call714, !dbg !283

match.arm715:                                     ; preds = %match.next681
  %ctx719 = load i64, ptr %ctx, align 8, !dbg !283
  %e720 = load i64, ptr %e, align 8, !dbg !283
  %xm.ptr721 = inttoptr i64 %e720 to ptr, !dbg !283
  %fget722 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr721), !dbg !283
  %a.ptr723 = inttoptr i64 %ctx719 to ptr, !dbg !283
  %a.ptr724 = inttoptr i64 %fget722 to ptr, !dbg !283
  %call725 = call i1 @expr_is_float(ptr %a.ptr723, ptr %a.ptr724), !dbg !283
  %p.i64726 = zext i1 %call725 to i64, !dbg !283
  %or.l727 = trunc i64 %p.i64726 to i1, !dbg !283
  br i1 %or.l727, label %or.merge729, label %or.rhs728, !dbg !283

match.next718:                                    ; preds = %match.next681
  %tag.val753 = call i64 @TokenKind.Gt(), !dbg !287
  %match.cmp754 = icmp eq i64 %tag157, %tag.val753, !dbg !287
  br i1 %match.cmp754, label %match.arm752, label %match.next755, !dbg !287

or.rhs728:                                        ; preds = %match.arm715
  %ctx730 = load i64, ptr %ctx, align 8, !dbg !283
  %e731 = load i64, ptr %e, align 8, !dbg !283
  %xm.ptr732 = inttoptr i64 %e731 to ptr, !dbg !283
  %fget733 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr732), !dbg !283
  %a.ptr734 = inttoptr i64 %ctx730 to ptr, !dbg !283
  %a.ptr735 = inttoptr i64 %fget733 to ptr, !dbg !283
  %call736 = call i1 @expr_is_float(ptr %a.ptr734, ptr %a.ptr735), !dbg !283
  %p.i64737 = zext i1 %call736 to i64, !dbg !283
  br label %or.merge729, !dbg !283

or.merge729:                                      ; preds = %or.rhs728, %match.arm715
  %or738 = phi i64 [ 1, %match.arm715 ], [ %p.i64737, %or.rhs728 ], !dbg !283
  %cond739 = trunc i64 %or738 to i1, !dbg !283
  br i1 %cond739, label %then740, label %else741, !dbg !283

then740:                                          ; preds = %or.merge729
  %ctx743 = load i64, ptr %ctx, align 8, !dbg !288
  %a.ptr744 = inttoptr i64 %ctx743 to ptr, !dbg !288
  %call745 = call i64 @float_cmp(ptr %a.ptr744, i64 %call123, i64 %call131, i64 5), !dbg !288
  ret i64 %call745, !dbg !288

else741:                                          ; preds = %or.merge729
  br label %merge742, !dbg !288

merge742:                                         ; preds = %else741
  %call746 = call i64 @LLVMBuildICmp(i64 %fget, i64 41, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !289
  %cmp747 = alloca i64, align 8, !dbg !289
  store i64 %call746, ptr %cmp747, align 8, !dbg !289
    #dbg_declare(ptr %cmp747, !126, !DIExpression(), !290)
  %ctx748 = load i64, ptr %ctx, align 8, !dbg !287
  %xm.ptr749 = inttoptr i64 %ctx748 to ptr, !dbg !287
  %fget750 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr749), !dbg !287
  %call751 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call746, i64 %fget750, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr)), !dbg !287
  ret i64 %call751, !dbg !287

match.arm752:                                     ; preds = %match.next718
  %ctx756 = load i64, ptr %ctx, align 8, !dbg !287
  %e757 = load i64, ptr %e, align 8, !dbg !287
  %xm.ptr758 = inttoptr i64 %e757 to ptr, !dbg !287
  %fget759 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr758), !dbg !287
  %a.ptr760 = inttoptr i64 %ctx756 to ptr, !dbg !287
  %a.ptr761 = inttoptr i64 %fget759 to ptr, !dbg !287
  %call762 = call i1 @expr_is_float(ptr %a.ptr760, ptr %a.ptr761), !dbg !287
  %p.i64763 = zext i1 %call762 to i64, !dbg !287
  %or.l764 = trunc i64 %p.i64763 to i1, !dbg !287
  br i1 %or.l764, label %or.merge766, label %or.rhs765, !dbg !287

match.next755:                                    ; preds = %match.next718
  %tag.val790 = call i64 @TokenKind.GtEq(), !dbg !291
  %match.cmp791 = icmp eq i64 %tag157, %tag.val790, !dbg !291
  br i1 %match.cmp791, label %match.arm789, label %match.next792, !dbg !291

or.rhs765:                                        ; preds = %match.arm752
  %ctx767 = load i64, ptr %ctx, align 8, !dbg !287
  %e768 = load i64, ptr %e, align 8, !dbg !287
  %xm.ptr769 = inttoptr i64 %e768 to ptr, !dbg !287
  %fget770 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr769), !dbg !287
  %a.ptr771 = inttoptr i64 %ctx767 to ptr, !dbg !287
  %a.ptr772 = inttoptr i64 %fget770 to ptr, !dbg !287
  %call773 = call i1 @expr_is_float(ptr %a.ptr771, ptr %a.ptr772), !dbg !287
  %p.i64774 = zext i1 %call773 to i64, !dbg !287
  br label %or.merge766, !dbg !287

or.merge766:                                      ; preds = %or.rhs765, %match.arm752
  %or775 = phi i64 [ 1, %match.arm752 ], [ %p.i64774, %or.rhs765 ], !dbg !287
  %cond776 = trunc i64 %or775 to i1, !dbg !287
  br i1 %cond776, label %then777, label %else778, !dbg !287

then777:                                          ; preds = %or.merge766
  %ctx780 = load i64, ptr %ctx, align 8, !dbg !292
  %a.ptr781 = inttoptr i64 %ctx780 to ptr, !dbg !292
  %call782 = call i64 @float_cmp(ptr %a.ptr781, i64 %call123, i64 %call131, i64 2), !dbg !292
  ret i64 %call782, !dbg !292

else778:                                          ; preds = %or.merge766
  br label %merge779, !dbg !292

merge779:                                         ; preds = %else778
  %call783 = call i64 @LLVMBuildICmp(i64 %fget, i64 38, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !293
  %cmp784 = alloca i64, align 8, !dbg !293
  store i64 %call783, ptr %cmp784, align 8, !dbg !293
    #dbg_declare(ptr %cmp784, !127, !DIExpression(), !294)
  %ctx785 = load i64, ptr %ctx, align 8, !dbg !291
  %xm.ptr786 = inttoptr i64 %ctx785 to ptr, !dbg !291
  %fget787 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr786), !dbg !291
  %call788 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call783, i64 %fget787, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !291
  ret i64 %call788, !dbg !291

match.arm789:                                     ; preds = %match.next755
  %ctx793 = load i64, ptr %ctx, align 8, !dbg !291
  %e794 = load i64, ptr %e, align 8, !dbg !291
  %xm.ptr795 = inttoptr i64 %e794 to ptr, !dbg !291
  %fget796 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr795), !dbg !291
  %a.ptr797 = inttoptr i64 %ctx793 to ptr, !dbg !291
  %a.ptr798 = inttoptr i64 %fget796 to ptr, !dbg !291
  %call799 = call i1 @expr_is_float(ptr %a.ptr797, ptr %a.ptr798), !dbg !291
  %p.i64800 = zext i1 %call799 to i64, !dbg !291
  %or.l801 = trunc i64 %p.i64800 to i1, !dbg !291
  br i1 %or.l801, label %or.merge803, label %or.rhs802, !dbg !291

match.next792:                                    ; preds = %match.next755
  br label %match.arm826, !dbg !295

or.rhs802:                                        ; preds = %match.arm789
  %ctx804 = load i64, ptr %ctx, align 8, !dbg !291
  %e805 = load i64, ptr %e, align 8, !dbg !291
  %xm.ptr806 = inttoptr i64 %e805 to ptr, !dbg !291
  %fget807 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr806), !dbg !291
  %a.ptr808 = inttoptr i64 %ctx804 to ptr, !dbg !291
  %a.ptr809 = inttoptr i64 %fget807 to ptr, !dbg !291
  %call810 = call i1 @expr_is_float(ptr %a.ptr808, ptr %a.ptr809), !dbg !291
  %p.i64811 = zext i1 %call810 to i64, !dbg !291
  br label %or.merge803, !dbg !291

or.merge803:                                      ; preds = %or.rhs802, %match.arm789
  %or812 = phi i64 [ 1, %match.arm789 ], [ %p.i64811, %or.rhs802 ], !dbg !291
  %cond813 = trunc i64 %or812 to i1, !dbg !291
  br i1 %cond813, label %then814, label %else815, !dbg !291

then814:                                          ; preds = %or.merge803
  %ctx817 = load i64, ptr %ctx, align 8, !dbg !296
  %a.ptr818 = inttoptr i64 %ctx817 to ptr, !dbg !296
  %call819 = call i64 @float_cmp(ptr %a.ptr818, i64 %call123, i64 %call131, i64 3), !dbg !296
  ret i64 %call819, !dbg !296

else815:                                          ; preds = %or.merge803
  br label %merge816, !dbg !296

merge816:                                         ; preds = %else815
  %call820 = call i64 @LLVMBuildICmp(i64 %fget, i64 39, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !297
  %cmp821 = alloca i64, align 8, !dbg !297
  store i64 %call820, ptr %cmp821, align 8, !dbg !297
    #dbg_declare(ptr %cmp821, !128, !DIExpression(), !298)
  %ctx822 = load i64, ptr %ctx, align 8, !dbg !295
  %xm.ptr823 = inttoptr i64 %ctx822 to ptr, !dbg !295
  %fget824 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr823), !dbg !295
  %call825 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call820, i64 %fget824, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !295
  ret i64 %call825, !dbg !295

match.arm826:                                     ; preds = %match.next792
  %ctx827 = load i64, ptr %ctx, align 8, !dbg !295
  %call828 = call i64 @CodegenCtx.error(i64 %ctx827, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !295
  %ctx829 = load i64, ptr %ctx, align 8, !dbg !186
  %xm.ptr830 = inttoptr i64 %ctx829 to ptr, !dbg !186
  %fget831 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr830), !dbg !186
  %call832 = call i64 @LLVMConstInt(i64 %fget831, i64 0, i64 0), !dbg !186
  ret i64 %call832, !dbg !186
}

declare i64 @Expr.Unary()

define internal i64 @codegen_unary(ptr %0, ptr %1) !dbg !299 {
entry:
  %ctx = alloca ptr, align 8, !dbg !187
  store ptr %0, ptr %ctx, align 8, !dbg !187
  %e = alloca ptr, align 8, !dbg !187
  store ptr %1, ptr %e, align 8, !dbg !187
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !307
  %e2 = load i64, ptr %e, align 8, !dbg !307
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !307
  %fget = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr), !dbg !307
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !307
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !307
  %call = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !307
  %operand = alloca i64, align 8, !dbg !307
  store i64 %call, ptr %operand, align 8, !dbg !307
    #dbg_declare(ptr %operand, !301, !DIExpression(), !308)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !309
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !309
  %fget6 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr5), !dbg !309
  %b = alloca i64, align 8, !dbg !309
  store i64 %fget6, ptr %b, align 8, !dbg !309
    #dbg_declare(ptr %b, !302, !DIExpression(), !310)
  %e7 = load i64, ptr %e, align 8, !dbg !309
  %xm.ptr8 = inttoptr i64 %e7 to ptr, !dbg !309
  %fget9 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr8), !dbg !309
  %match.res = alloca i64, align 8, !dbg !309
  store i64 0, ptr %match.res, align 8, !dbg !309
  %tag = and i64 %fget9, 255, !dbg !309
  %tag.val = call i64 @TokenKind.Tilde(), !dbg !309
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !309
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !309

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !311
  ret i64 %call, !dbg !312

match.arm:                                        ; preds = %entry
  %call10 = call i64 @LLVMBuildNot(i64 %fget6, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !313
  ret i64 %call10, !dbg !313

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @TokenKind.Minus(), !dbg !313
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !313
  br i1 %match.cmp13, label %match.arm11, label %match.next14, !dbg !313

match.arm11:                                      ; preds = %match.next
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !313
  %e16 = load i64, ptr %e, align 8, !dbg !313
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !313
  %fget18 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr17), !dbg !313
  %a.ptr19 = inttoptr i64 %ctx15 to ptr, !dbg !313
  %a.ptr20 = inttoptr i64 %fget18 to ptr, !dbg !313
  %call21 = call i1 @expr_is_float(ptr %a.ptr19, ptr %a.ptr20), !dbg !313
  %p.i64 = zext i1 %call21 to i64, !dbg !313
  %cond = trunc i64 %p.i64 to i1, !dbg !313
  br i1 %cond, label %then, label %else, !dbg !313

match.next14:                                     ; preds = %match.next
  %tag.val33 = call i64 @TokenKind.KwNot(), !dbg !314
  %match.cmp34 = icmp eq i64 %tag, %tag.val33, !dbg !314
  br i1 %match.cmp34, label %match.arm32, label %match.next35, !dbg !314

then:                                             ; preds = %match.arm11
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !315
  %fget24 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr23), !dbg !315
  %call25 = call i64 @LLVMBuildBitCast(i64 %fget6, i64 %call, i64 %fget24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !315
  %fv = alloca i64, align 8, !dbg !315
  store i64 %call25, ptr %fv, align 8, !dbg !315
    #dbg_declare(ptr %fv, !303, !DIExpression(), !316)
  %call26 = call i64 @LLVMBuildFNeg(i64 %fget6, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !317
  %neg = alloca i64, align 8, !dbg !317
  store i64 %call26, ptr %neg, align 8, !dbg !317
    #dbg_declare(ptr %neg, !304, !DIExpression(), !318)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !319
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !319
  %fget29 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr28), !dbg !319
  %call30 = call i64 @LLVMBuildBitCast(i64 %fget6, i64 %call26, i64 %fget29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !319
  ret i64 %call30, !dbg !319

else:                                             ; preds = %match.arm11
  br label %merge, !dbg !319

merge:                                            ; preds = %else
  %call31 = call i64 @LLVMBuildNeg(i64 %fget6, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !314
  ret i64 %call31, !dbg !314

match.arm32:                                      ; preds = %match.next14
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !320
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !320
  %fget38 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr37), !dbg !320
  %call39 = call i64 @LLVMConstInt(i64 %fget38, i64 0, i64 0), !dbg !320
  %zero = alloca i64, align 8, !dbg !320
  store i64 %call39, ptr %zero, align 8, !dbg !320
    #dbg_declare(ptr %zero, !305, !DIExpression(), !321)
  %call40 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call, i64 %call39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !322
  %cmp = alloca i64, align 8, !dbg !322
  store i64 %call40, ptr %cmp, align 8, !dbg !322
    #dbg_declare(ptr %cmp, !306, !DIExpression(), !323)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !324
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !324
  %fget43 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr42), !dbg !324
  %call44 = call i64 @LLVMBuildZExt(i64 %fget6, i64 %call40, i64 %fget43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr)), !dbg !324
  ret i64 %call44, !dbg !324

match.next35:                                     ; preds = %match.next14
  %tag.val46 = call i64 @TokenKind.Amp(), !dbg !324
  %match.cmp47 = icmp eq i64 %tag, %tag.val46, !dbg !324
  br i1 %match.cmp47, label %match.arm45, label %match.next48, !dbg !324

match.arm45:                                      ; preds = %match.next35
  ret i64 %call, !dbg !325

match.next48:                                     ; preds = %match.next35
  br label %match.arm49, !dbg !325

match.arm49:                                      ; preds = %match.next48
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !325
  %call51 = call i64 @CodegenCtx.error(i64 %ctx50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !325
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !311
  %fget54 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr53), !dbg !311
  %call55 = call i64 @LLVMConstInt(i64 %fget54, i64 0, i64 0), !dbg !311
  ret i64 %call55, !dbg !311
}

declare i64 @Expr.Call()

declare i64 @codegen_call(i64, i64)

declare i64 @Expr.If()

declare i64 @codegen_if(i64, i64)

declare i64 @Expr.Block()

declare i64 @codegen_block(i64, i64)

declare i64 @Expr.Field()

declare i64 @codegen_field(i64, i64)

declare i64 @Expr.Index()

declare i64 @codegen_index(i64, i64)

declare i64 @Expr.StructLiteral()

declare i64 @codegen_struct_lit(i64, i64)

declare i64 @Expr.ArrayLiteral()

declare i64 @codegen_array_lit(i64, i64)

declare i64 @Expr.Match()

declare i64 @codegen_match(i64, i64)

declare i64 @Expr.Propagate()

declare i64 @codegen_propagate(i64, i64)

declare i64 @Expr.Fallback()

declare i64 @codegen_fallback(i64, i64)

declare i64 @Expr.Range()

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @Expr.Closure()

declare i64 @codegen_closure(i64, i64)

declare i64 @Expr.Spread()

declare i64 @Expr.Slice()

declare i64 @codegen_slice(i64, i64)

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

define i1 @expr_is_string(ptr %0, ptr %1) !dbg !326 {
entry:
  %ctx = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %ctx, align 8, !dbg !66
  %expr = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %expr, align 8, !dbg !66
  %expr1 = load ptr, ptr %expr, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !66
  %match.res = alloca i64, align 8, !dbg !66
  store i64 0, ptr %match.res, align 8, !dbg !66
  %is.null = icmp eq i64 %v.i64, 0, !dbg !66
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !66

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !66
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !66
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !66
  br label %tag.done, !dbg !66

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !66
  br label %tag.done, !dbg !66

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !66
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !66
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !66
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !66
  %ctag = zext i8 %ctag.i8 to i64, !dbg !66
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !66
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !66

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !335
  ret i1 false, !dbg !336

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !66
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !66
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !66
  ret i1 true, !dbg !337

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.Ident(), !dbg !337
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !337
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !337
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !337
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !337
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !337

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !337
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !337
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !337
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !338
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload11), !dbg !338
  %call13 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx12, i64 %call), !dbg !338
  %t = alloca i64, align 8, !dbg !338
  store i64 %call13, ptr %t, align 8, !dbg !338
    #dbg_declare(ptr %t, !328, !DIExpression(), !339)
  %a.ptr = inttoptr i64 %call13 to ptr, !dbg !338
  %call14 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !338
  %p.i64 = zext i1 %call14 to i64, !dbg !338
  %cond = trunc i64 %p.i64 to i1, !dbg !338
  br i1 %cond, label %then, label %else, !dbg !338

match.next8:                                      ; preds = %match.next
  %ctor.ptr16 = call ptr @Expr.Call(), !dbg !340
  %ctag.ptr17 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr16, i32 0, i32 0, !dbg !340
  %ctag.i818 = load i8, ptr %ctag.ptr17, align 1, !dbg !340
  %ctag19 = zext i8 %ctag.i818 to i64, !dbg !340
  %match.cmp20 = icmp eq i64 %tag, %ctag19, !dbg !340
  br i1 %match.cmp20, label %match.arm15, label %match.next21, !dbg !340

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !341

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !341

merge:                                            ; preds = %else
  ret i1 false, !dbg !340

match.arm15:                                      ; preds = %match.next8
  %subj.ptr222 = inttoptr i64 %v.i64 to ptr, !dbg !340
  %pay.ptr23 = getelementptr inbounds nuw %Expr, ptr %subj.ptr222, i32 0, i32 1, !dbg !340
  %payload24 = load i64, ptr %pay.ptr23, align 8, !dbg !340
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !342
  %a.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !342
  %a.ptr27 = inttoptr i64 %payload24 to ptr, !dbg !342
  %call28 = call ptr @detect_callee_name(ptr %a.ptr26, ptr %a.ptr27), !dbg !342
  %r.i64 = ptrtoint ptr %call28 to i64, !dbg !342
  %callee_name = alloca i64, align 8, !dbg !342
  store i64 %r.i64, ptr %callee_name, align 8, !dbg !342
    #dbg_declare(ptr %callee_name, !329, !DIExpression(), !343)
  %a.ptr29 = inttoptr i64 %r.i64 to ptr, !dbg !342
  %call30 = call i1 @__expr_str_eq(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !342
  %p.i6431 = zext i1 %call30 to i64, !dbg !342
  %cond32 = trunc i64 %p.i6431 to i1, !dbg !342
  br i1 %cond32, label %then33, label %else34, !dbg !342

match.next21:                                     ; preds = %match.next8
  %ctor.ptr123 = call ptr @Expr.Field(), !dbg !344
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !344
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !344
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !344
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !344
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !344

then33:                                           ; preds = %match.arm15
  ret i1 true, !dbg !345

else34:                                           ; preds = %match.arm15
  br label %merge35, !dbg !345

merge35:                                          ; preds = %else34
  %a.ptr36 = inttoptr i64 %r.i64 to ptr, !dbg !345
  %call37 = call i1 @__expr_str_eq(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !345
  %p.i6438 = zext i1 %call37 to i64, !dbg !345
  %cond39 = trunc i64 %p.i6438 to i1, !dbg !345
  br i1 %cond39, label %then40, label %else41, !dbg !345

then40:                                           ; preds = %merge35
  ret i1 true, !dbg !346

else41:                                           ; preds = %merge35
  br label %merge42, !dbg !346

merge42:                                          ; preds = %else41
  %a.ptr43 = inttoptr i64 %r.i64 to ptr, !dbg !346
  %call44 = call i1 @__expr_str_eq(ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !346
  %p.i6445 = zext i1 %call44 to i64, !dbg !346
  %cond46 = trunc i64 %p.i6445 to i1, !dbg !346
  br i1 %cond46, label %then47, label %else48, !dbg !346

then47:                                           ; preds = %merge42
  ret i1 false, !dbg !347

else48:                                           ; preds = %merge42
  br label %merge49, !dbg !347

merge49:                                          ; preds = %else48
  %a.ptr50 = inttoptr i64 %r.i64 to ptr, !dbg !347
  %call51 = call i1 @__expr_str_eq(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %p.i6452 = zext i1 %call51 to i64, !dbg !347
  %cond53 = trunc i64 %p.i6452 to i1, !dbg !347
  br i1 %cond53, label %then54, label %else55, !dbg !347

then54:                                           ; preds = %merge49
  ret i1 false, !dbg !348

else55:                                           ; preds = %merge49
  br label %merge56, !dbg !348

merge56:                                          ; preds = %else55
  %a.ptr57 = inttoptr i64 %r.i64 to ptr, !dbg !348
  %call58 = call i1 @__expr_str_eq(ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !348
  %p.i6459 = zext i1 %call58 to i64, !dbg !348
  %cond60 = trunc i64 %p.i6459 to i1, !dbg !348
  br i1 %cond60, label %then61, label %else62, !dbg !348

then61:                                           ; preds = %merge56
  ret i1 true, !dbg !349

else62:                                           ; preds = %merge56
  br label %merge63, !dbg !349

merge63:                                          ; preds = %else62
  %a.ptr64 = inttoptr i64 %r.i64 to ptr, !dbg !349
  %call65 = call i1 @__expr_str_eq(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !349
  %p.i6466 = zext i1 %call65 to i64, !dbg !349
  %cond67 = trunc i64 %p.i6466 to i1, !dbg !349
  br i1 %cond67, label %then68, label %else69, !dbg !349

then68:                                           ; preds = %merge63
  ret i1 true, !dbg !350

else69:                                           ; preds = %merge63
  br label %merge70, !dbg !350

merge70:                                          ; preds = %else69
  %a.ptr71 = inttoptr i64 %r.i64 to ptr, !dbg !350
  %call72 = call i1 @__expr_str_eq(ptr %a.ptr71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !350
  %p.i6473 = zext i1 %call72 to i64, !dbg !350
  %cond74 = trunc i64 %p.i6473 to i1, !dbg !350
  br i1 %cond74, label %then75, label %else76, !dbg !350

then75:                                           ; preds = %merge70
  ret i1 true, !dbg !351

else76:                                           ; preds = %merge70
  br label %merge77, !dbg !351

merge77:                                          ; preds = %else76
  %a.ptr78 = inttoptr i64 %r.i64 to ptr, !dbg !351
  %call79 = call i1 @__expr_str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %p.i6480 = zext i1 %call79 to i64, !dbg !351
  %cond81 = trunc i64 %p.i6480 to i1, !dbg !351
  br i1 %cond81, label %then82, label %else83, !dbg !351

then82:                                           ; preds = %merge77
  ret i1 true, !dbg !352

else83:                                           ; preds = %merge77
  br label %merge84, !dbg !352

merge84:                                          ; preds = %else83
  %a.ptr85 = inttoptr i64 %r.i64 to ptr, !dbg !352
  %call86 = call i1 @__expr_str_eq(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !352
  %p.i6487 = zext i1 %call86 to i64, !dbg !352
  %cond88 = trunc i64 %p.i6487 to i1, !dbg !352
  br i1 %cond88, label %then89, label %else90, !dbg !352

then89:                                           ; preds = %merge84
  ret i1 true, !dbg !353

else90:                                           ; preds = %merge84
  br label %merge91, !dbg !353

merge91:                                          ; preds = %else90
  %a.ptr92 = inttoptr i64 %r.i64 to ptr, !dbg !353
  %call93 = call i1 @__expr_str_eq(ptr %a.ptr92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !353
  %p.i6494 = zext i1 %call93 to i64, !dbg !353
  %cond95 = trunc i64 %p.i6494 to i1, !dbg !353
  br i1 %cond95, label %then96, label %else97, !dbg !353

then96:                                           ; preds = %merge91
  ret i1 true, !dbg !354

else97:                                           ; preds = %merge91
  br label %merge98, !dbg !354

merge98:                                          ; preds = %else97
  %a.ptr99 = inttoptr i64 %r.i64 to ptr, !dbg !354
  %call100 = call i1 @__expr_str_eq(ptr %a.ptr99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !354
  %p.i64101 = zext i1 %call100 to i64, !dbg !354
  %cond102 = trunc i64 %p.i64101 to i1, !dbg !354
  br i1 %cond102, label %then103, label %else104, !dbg !354

then103:                                          ; preds = %merge98
  ret i1 true, !dbg !355

else104:                                          ; preds = %merge98
  br label %merge105, !dbg !355

merge105:                                         ; preds = %else104
  %a.ptr106 = inttoptr i64 %r.i64 to ptr, !dbg !355
  %call107 = call i1 @__expr_str_eq(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !355
  %p.i64108 = zext i1 %call107 to i64, !dbg !355
  %cond109 = trunc i64 %p.i64108 to i1, !dbg !355
  br i1 %cond109, label %then110, label %else111, !dbg !355

then110:                                          ; preds = %merge105
  ret i1 true, !dbg !356

else111:                                          ; preds = %merge105
  br label %merge112, !dbg !356

merge112:                                         ; preds = %else111
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !357
  %call114 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx113, i64 %r.i64), !dbg !357
  %ret_type = alloca i64, align 8, !dbg !357
  store i64 %call114, ptr %ret_type, align 8, !dbg !357
    #dbg_declare(ptr %ret_type, !330, !DIExpression(), !358)
  %a.ptr115 = inttoptr i64 %call114 to ptr, !dbg !357
  %call116 = call i1 @__expr_str_eq(ptr %a.ptr115, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !357
  %p.i64117 = zext i1 %call116 to i64, !dbg !357
  %cond118 = trunc i64 %p.i64117 to i1, !dbg !357
  br i1 %cond118, label %then119, label %else120, !dbg !357

then119:                                          ; preds = %merge112
  ret i1 true, !dbg !359

else120:                                          ; preds = %merge112
  br label %merge121, !dbg !359

merge121:                                         ; preds = %else120
  ret i1 false, !dbg !344

match.arm122:                                     ; preds = %match.next21
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !344
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !344
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !344
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !360
  %expr133 = load ptr, ptr %expr, align 8, !dbg !360
  %v.i64134 = ptrtoint ptr %expr133 to i64, !dbg !360
  %a.ptr135 = inttoptr i64 %ctx132 to ptr, !dbg !360
  %a.ptr136 = inttoptr i64 %v.i64134 to ptr, !dbg !360
  %call137 = call ptr @infer_field_expr_type(ptr %a.ptr135, ptr %a.ptr136), !dbg !360
  %r.i64138 = ptrtoint ptr %call137 to i64, !dbg !360
  %ft = alloca i64, align 8, !dbg !360
  store i64 %r.i64138, ptr %ft, align 8, !dbg !360
    #dbg_declare(ptr %ft, !331, !DIExpression(), !361)
  %a.ptr139 = inttoptr i64 %r.i64138 to ptr, !dbg !360
  %call140 = call i1 @__expr_str_eq(ptr %a.ptr139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !360
  %p.i64141 = zext i1 %call140 to i64, !dbg !360
  %cond142 = trunc i64 %p.i64141 to i1, !dbg !360
  br i1 %cond142, label %then143, label %else144, !dbg !360

match.next128:                                    ; preds = %match.next21
  %ctor.ptr176 = call ptr @Expr.Binary(), !dbg !362
  %ctag.ptr177 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr176, i32 0, i32 0, !dbg !362
  %ctag.i8178 = load i8, ptr %ctag.ptr177, align 1, !dbg !362
  %ctag179 = zext i8 %ctag.i8178 to i64, !dbg !362
  %match.cmp180 = icmp eq i64 %tag, %ctag179, !dbg !362
  br i1 %match.cmp180, label %match.arm175, label %match.next181, !dbg !362

then143:                                          ; preds = %match.arm122
  ret i1 true, !dbg !363

else144:                                          ; preds = %match.arm122
  br label %merge145, !dbg !363

merge145:                                         ; preds = %else144
  %a.ptr146 = inttoptr i64 %r.i64138 to ptr, !dbg !363
  %call147 = call i1 @__expr_str_eq(ptr %a.ptr146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %p.i64148 = zext i1 %call147 to i64, !dbg !363
  %not.cmp = icmp eq i64 %p.i64148, 0, !dbg !363
  %not = zext i1 %not.cmp to i64, !dbg !363
  %cond149 = trunc i64 %not to i1, !dbg !363
  br i1 %cond149, label %then150, label %else151, !dbg !363

then150:                                          ; preds = %merge145
  ret i1 false, !dbg !364

else151:                                          ; preds = %merge145
  br label %merge152, !dbg !364

merge152:                                         ; preds = %else151
  %call153 = call i64 @FieldExpr.__field_get_field(i64 %payload131), !dbg !365
  %fname = alloca i64, align 8, !dbg !365
  store i64 %call153, ptr %fname, align 8, !dbg !365
    #dbg_declare(ptr %fname, !332, !DIExpression(), !366)
  %a.ptr154 = inttoptr i64 %call153 to ptr, !dbg !365
  %call155 = call i1 @__expr_str_eq(ptr %a.ptr154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !365
  %p.i64156 = zext i1 %call155 to i64, !dbg !365
  %cond157 = trunc i64 %p.i64156 to i1, !dbg !365
  br i1 %cond157, label %then158, label %else159, !dbg !365

then158:                                          ; preds = %merge152
  ret i1 true, !dbg !367

else159:                                          ; preds = %merge152
  br label %merge160, !dbg !367

merge160:                                         ; preds = %else159
  %a.ptr161 = inttoptr i64 %call153 to ptr, !dbg !367
  %call162 = call i1 @__expr_str_eq(ptr %a.ptr161, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !367
  %p.i64163 = zext i1 %call162 to i64, !dbg !367
  %cond164 = trunc i64 %p.i64163 to i1, !dbg !367
  br i1 %cond164, label %then165, label %else166, !dbg !367

then165:                                          ; preds = %merge160
  ret i1 true, !dbg !368

else166:                                          ; preds = %merge160
  br label %merge167, !dbg !368

merge167:                                         ; preds = %else166
  %a.ptr168 = inttoptr i64 %call153 to ptr, !dbg !368
  %call169 = call i1 @__expr_str_eq(ptr %a.ptr168, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !368
  %p.i64170 = zext i1 %call169 to i64, !dbg !368
  %cond171 = trunc i64 %p.i64170 to i1, !dbg !368
  br i1 %cond171, label %then172, label %else173, !dbg !368

then172:                                          ; preds = %merge167
  ret i1 true, !dbg !369

else173:                                          ; preds = %merge167
  br label %merge174, !dbg !369

merge174:                                         ; preds = %else173
  ret i1 false, !dbg !362

match.arm175:                                     ; preds = %match.next128
  %subj.ptr2182 = inttoptr i64 %v.i64 to ptr, !dbg !362
  %pay.ptr183 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2182, i32 0, i32 1, !dbg !362
  %payload184 = load i64, ptr %pay.ptr183, align 8, !dbg !362
  %call185 = call i64 @BinaryExpr.__field_get_op(i64 %payload184), !dbg !362
  %etag = call i64 @TokenKind.Plus(), !dbg !362
  %eq = icmp eq i64 %call185, %etag, !dbg !362
  %eq.i64 = zext i1 %eq to i64, !dbg !362
  %cond186 = trunc i64 %eq.i64 to i1, !dbg !362
  br i1 %cond186, label %then187, label %else188, !dbg !362

match.next181:                                    ; preds = %match.next128
  br label %match.arm210, !dbg !370

then187:                                          ; preds = %match.arm175
  %call190 = call i64 @BinaryExpr.__field_get_left(i64 %payload184), !dbg !371
  %left = alloca i64, align 8, !dbg !371
  store i64 %call190, ptr %left, align 8, !dbg !371
    #dbg_declare(ptr %left, !333, !DIExpression(), !372)
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !371
  %a.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !371
  %a.ptr193 = inttoptr i64 %call190 to ptr, !dbg !371
  %call194 = call i1 @expr_is_string(ptr %a.ptr192, ptr %a.ptr193), !dbg !371
  %p.i64195 = zext i1 %call194 to i64, !dbg !371
  %cond196 = trunc i64 %p.i64195 to i1, !dbg !371
  br i1 %cond196, label %then197, label %else198, !dbg !371

else188:                                          ; preds = %match.arm175
  br label %merge189, !dbg !373

merge189:                                         ; preds = %else188, %merge209
  %ifval = phi i64 [ 0, %merge209 ], [ 0, %else188 ], !dbg !373
  ret i1 false, !dbg !370

then197:                                          ; preds = %then187
  ret i1 true, !dbg !374

else198:                                          ; preds = %then187
  br label %merge199, !dbg !374

merge199:                                         ; preds = %else198
  %call200 = call i64 @BinaryExpr.__field_get_right(i64 %payload184), !dbg !375
  %right = alloca i64, align 8, !dbg !375
  store i64 %call200, ptr %right, align 8, !dbg !375
    #dbg_declare(ptr %right, !334, !DIExpression(), !376)
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !375
  %a.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !375
  %a.ptr203 = inttoptr i64 %call200 to ptr, !dbg !375
  %call204 = call i1 @expr_is_string(ptr %a.ptr202, ptr %a.ptr203), !dbg !375
  %p.i64205 = zext i1 %call204 to i64, !dbg !375
  %cond206 = trunc i64 %p.i64205 to i1, !dbg !375
  br i1 %cond206, label %then207, label %else208, !dbg !375

then207:                                          ; preds = %merge199
  ret i1 true, !dbg !373

else208:                                          ; preds = %merge199
  br label %merge209, !dbg !373

merge209:                                         ; preds = %else208
  br label %merge189, !dbg !373

match.arm210:                                     ; preds = %match.next181
  ret i1 false, !dbg !335
}

define ptr @detect_callee_name(ptr %0, ptr %1) !dbg !377 {
entry:
  %ctx = alloca ptr, align 8, !dbg !336
  store ptr %0, ptr %ctx, align 8, !dbg !336
  %ce = alloca ptr, align 8, !dbg !336
  store ptr %1, ptr %ce, align 8, !dbg !336
  %ce1 = load i64, ptr %ce, align 8, !dbg !336
  %call = call i64 @CallExpr.__field_get_func(i64 %ce1), !dbg !336
  %match.res = alloca i64, align 8, !dbg !336
  store i64 0, ptr %match.res, align 8, !dbg !336
  %is.null = icmp eq i64 %call, 0, !dbg !336
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !336

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %call to ptr, !dbg !336
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !336
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !336
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !336
  br label %tag.done, !dbg !336

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %call, 255, !dbg !336
  br label %tag.done, !dbg !336

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !336
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !336
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !336
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !336
  %ctag = zext i8 %ctag.i8 to i64, !dbg !336
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !336
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !336

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !378
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !379

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call to ptr, !dbg !336
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !336
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !336
  %call2 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !380
  %ret.ptr = inttoptr i64 %call2 to ptr, !dbg !380
  ret ptr %ret.ptr, !dbg !380

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @Expr.Field(), !dbg !380
  %ctag.ptr5 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !380
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !380
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !380
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !380
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !380

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %call to ptr, !dbg !380
  %pay.ptr11 = getelementptr inbounds nuw %Expr, ptr %subj.ptr210, i32 0, i32 1, !dbg !380
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !380
  %call13 = call i64 @FieldExpr.__field_get_field(i64 %payload12), !dbg !381
  %ret.ptr14 = inttoptr i64 %call13 to ptr, !dbg !381
  ret ptr %ret.ptr14, !dbg !381

match.next9:                                      ; preds = %match.next
  br label %match.arm15, !dbg !381

match.arm15:                                      ; preds = %match.next9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !378
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define ptr @infer_field_expr_type(ptr %0, ptr %1) !dbg !382 {
entry:
  %ctx = alloca ptr, align 8, !dbg !379
  store ptr %0, ptr %ctx, align 8, !dbg !379
  %expr = alloca ptr, align 8, !dbg !379
  store ptr %1, ptr %expr, align 8, !dbg !379
  %expr1 = load ptr, ptr %expr, align 8, !dbg !379
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !379
  %match.res = alloca i64, align 8, !dbg !379
  store i64 0, ptr %match.res, align 8, !dbg !379
  %is.null = icmp eq i64 %v.i64, 0, !dbg !379
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !379

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !379
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !379
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !379
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !379
  br label %tag.done, !dbg !379

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !379
  br label %tag.done, !dbg !379

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !379
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !379
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !379
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !379
  %ctag = zext i8 %ctag.i8 to i64, !dbg !379
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !379
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !379

match.end:                                        ; preds = %match.arm51, %merge47, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !388
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !389

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !379
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !379
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !379
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !390
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !390
  %call3 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx2, i64 %call), !dbg !390
  %ret.ptr = inttoptr i64 %call3 to ptr, !dbg !390
  ret ptr %ret.ptr, !dbg !390

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.Field(), !dbg !390
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !390
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !390
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !390
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !390
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !390

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !390
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !390
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !390
  %call14 = call i64 @FieldExpr.__field_get_x(i64 %payload13), !dbg !391
  %fx = alloca i64, align 8, !dbg !391
  store i64 %call14, ptr %fx, align 8, !dbg !391
    #dbg_declare(ptr %fx, !384, !DIExpression(), !392)
  %call15 = call i64 @FieldExpr.__field_get_field(i64 %payload13), !dbg !393
  %ff = alloca i64, align 8, !dbg !393
  store i64 %call15, ptr %ff, align 8, !dbg !393
    #dbg_declare(ptr %ff, !385, !DIExpression(), !394)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !395
  %a.ptr = inttoptr i64 %ctx16 to ptr, !dbg !395
  %a.ptr17 = inttoptr i64 %call14 to ptr, !dbg !395
  %call18 = call ptr @infer_field_expr_type(ptr %a.ptr, ptr %a.ptr17), !dbg !395
  %r.i64 = ptrtoint ptr %call18 to i64, !dbg !395
  %recv_type = alloca i64, align 8, !dbg !395
  store i64 %r.i64, ptr %recv_type, align 8, !dbg !395
    #dbg_declare(ptr %recv_type, !386, !DIExpression(), !396)
  %a.ptr19 = inttoptr i64 %r.i64 to ptr, !dbg !395
  %call20 = call i1 @__expr_str_eq(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !395
  %p.i64 = zext i1 %call20 to i64, !dbg !395
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !395
  %not = zext i1 %not.cmp to i64, !dbg !395
  %cond = trunc i64 %not to i1, !dbg !395
  br i1 %cond, label %then, label %else, !dbg !395

match.next10:                                     ; preds = %match.next
  %ctor.ptr25 = call ptr @Expr.Call(), !dbg !397
  %ctag.ptr26 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr25, i32 0, i32 0, !dbg !397
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !397
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !397
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !397
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !397

then:                                             ; preds = %match.arm4
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !397
  %call22 = call i64 @CodegenCtx.lookup_struct_field_type(i64 %ctx21, i64 %r.i64, i64 %call15), !dbg !397
  %ret.ptr23 = inttoptr i64 %call22 to ptr, !dbg !397
  ret ptr %ret.ptr23, !dbg !397

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !397

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !397
  br label %match.end, !dbg !397

match.arm24:                                      ; preds = %match.next10
  %subj.ptr231 = inttoptr i64 %v.i64 to ptr, !dbg !397
  %pay.ptr32 = getelementptr inbounds nuw %Expr, ptr %subj.ptr231, i32 0, i32 1, !dbg !397
  %payload33 = load i64, ptr %pay.ptr32, align 8, !dbg !397
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !398
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !398
  %a.ptr36 = inttoptr i64 %payload33 to ptr, !dbg !398
  %call37 = call ptr @detect_callee_name(ptr %a.ptr35, ptr %a.ptr36), !dbg !398
  %r.i6438 = ptrtoint ptr %call37 to i64, !dbg !398
  %cn = alloca i64, align 8, !dbg !398
  store i64 %r.i6438, ptr %cn, align 8, !dbg !398
    #dbg_declare(ptr %cn, !387, !DIExpression(), !399)
  %a.ptr39 = inttoptr i64 %r.i6438 to ptr, !dbg !398
  %call40 = call i1 @__expr_str_eq(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !398
  %p.i6441 = zext i1 %call40 to i64, !dbg !398
  %not.cmp42 = icmp eq i64 %p.i6441, 0, !dbg !398
  %not43 = zext i1 %not.cmp42 to i64, !dbg !398
  %cond44 = trunc i64 %not43 to i1, !dbg !398
  br i1 %cond44, label %then45, label %else46, !dbg !398

match.next30:                                     ; preds = %match.next10
  br label %match.arm51, !dbg !388

then45:                                           ; preds = %match.arm24
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !388
  %call49 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx48, i64 %r.i6438), !dbg !388
  %ret.ptr50 = inttoptr i64 %call49 to ptr, !dbg !388
  ret ptr %ret.ptr50, !dbg !388

else46:                                           ; preds = %match.arm24
  br label %merge47, !dbg !388

merge47:                                          ; preds = %else46
  store i64 0, ptr %match.res, align 8, !dbg !388
  br label %match.end, !dbg !388

match.arm51:                                      ; preds = %match.next30
  br label %match.end, !dbg !388
}

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @TokenKind.Plus()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_struct_field_type(i64, i64, i64)

define i1 @expr_is_float(ptr %0, ptr %1) !dbg !400 {
entry:
  %ctx = alloca ptr, align 8, !dbg !389
  store ptr %0, ptr %ctx, align 8, !dbg !389
  %expr = alloca ptr, align 8, !dbg !389
  store ptr %1, ptr %expr, align 8, !dbg !389
  %expr1 = load ptr, ptr %expr, align 8, !dbg !389
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !389
  %match.res = alloca i64, align 8, !dbg !389
  store i64 0, ptr %match.res, align 8, !dbg !389
  %is.null = icmp eq i64 %v.i64, 0, !dbg !389
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !389

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !389
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !389
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !389
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !389
  br label %tag.done, !dbg !389

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !389
  br label %tag.done, !dbg !389

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !389
  %ctor.ptr = call ptr @Expr.FloatLit(), !dbg !389
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !389
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !389
  %ctag = zext i8 %ctag.i8 to i64, !dbg !389
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !389
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !389

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !409
  ret i1 false, !dbg !410

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !389
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !389
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !389
  ret i1 true, !dbg !411

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.Ident(), !dbg !411
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !411
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !411
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !411
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !411
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !411

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !411
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !411
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !411
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !412
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload11), !dbg !412
  %call13 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx12, i64 %call), !dbg !412
  %t = alloca i64, align 8, !dbg !412
  store i64 %call13, ptr %t, align 8, !dbg !412
    #dbg_declare(ptr %t, !402, !DIExpression(), !413)
  %a.ptr = inttoptr i64 %call13 to ptr, !dbg !412
  %call14 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !412
  %p.i64 = zext i1 %call14 to i64, !dbg !412
  %cond = trunc i64 %p.i64 to i1, !dbg !412
  br i1 %cond, label %then, label %else, !dbg !412

match.next8:                                      ; preds = %match.next
  %ctor.ptr23 = call ptr @Expr.Call(), !dbg !414
  %ctag.ptr24 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !414
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !414
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !414
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !414
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !414

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !415

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !415

merge:                                            ; preds = %else
  %a.ptr15 = inttoptr i64 %call13 to ptr, !dbg !415
  %call16 = call i1 @__expr_str_eq(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !415
  %p.i6417 = zext i1 %call16 to i64, !dbg !415
  %cond18 = trunc i64 %p.i6417 to i1, !dbg !415
  br i1 %cond18, label %then19, label %else20, !dbg !415

then19:                                           ; preds = %merge
  ret i1 true, !dbg !416

else20:                                           ; preds = %merge
  br label %merge21, !dbg !416

merge21:                                          ; preds = %else20
  ret i1 false, !dbg !414

match.arm22:                                      ; preds = %match.next8
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !414
  %pay.ptr30 = getelementptr inbounds nuw %Expr, ptr %subj.ptr229, i32 0, i32 1, !dbg !414
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !414
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !417
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !417
  %a.ptr34 = inttoptr i64 %payload31 to ptr, !dbg !417
  %call35 = call ptr @detect_callee_name(ptr %a.ptr33, ptr %a.ptr34), !dbg !417
  %r.i64 = ptrtoint ptr %call35 to i64, !dbg !417
  %callee_name = alloca i64, align 8, !dbg !417
  store i64 %r.i64, ptr %callee_name, align 8, !dbg !417
    #dbg_declare(ptr %callee_name, !403, !DIExpression(), !418)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !419
  %call37 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx36, i64 %r.i64), !dbg !419
  %ret_type = alloca i64, align 8, !dbg !419
  store i64 %call37, ptr %ret_type, align 8, !dbg !419
    #dbg_declare(ptr %ret_type, !404, !DIExpression(), !420)
  %a.ptr38 = inttoptr i64 %call37 to ptr, !dbg !419
  %call39 = call i1 @__expr_str_eq(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !419
  %p.i6440 = zext i1 %call39 to i64, !dbg !419
  %cond41 = trunc i64 %p.i6440 to i1, !dbg !419
  br i1 %cond41, label %then42, label %else43, !dbg !419

match.next28:                                     ; preds = %match.next8
  %ctor.ptr53 = call ptr @Expr.Field(), !dbg !421
  %ctag.ptr54 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr53, i32 0, i32 0, !dbg !421
  %ctag.i855 = load i8, ptr %ctag.ptr54, align 1, !dbg !421
  %ctag56 = zext i8 %ctag.i855 to i64, !dbg !421
  %match.cmp57 = icmp eq i64 %tag, %ctag56, !dbg !421
  br i1 %match.cmp57, label %match.arm52, label %match.next58, !dbg !421

then42:                                           ; preds = %match.arm22
  ret i1 true, !dbg !422

else43:                                           ; preds = %match.arm22
  br label %merge44, !dbg !422

merge44:                                          ; preds = %else43
  %a.ptr45 = inttoptr i64 %call37 to ptr, !dbg !422
  %call46 = call i1 @__expr_str_eq(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !422
  %p.i6447 = zext i1 %call46 to i64, !dbg !422
  %cond48 = trunc i64 %p.i6447 to i1, !dbg !422
  br i1 %cond48, label %then49, label %else50, !dbg !422

then49:                                           ; preds = %merge44
  ret i1 true, !dbg !423

else50:                                           ; preds = %merge44
  br label %merge51, !dbg !423

merge51:                                          ; preds = %else50
  ret i1 false, !dbg !421

match.arm52:                                      ; preds = %match.next28
  %subj.ptr259 = inttoptr i64 %v.i64 to ptr, !dbg !421
  %pay.ptr60 = getelementptr inbounds nuw %Expr, ptr %subj.ptr259, i32 0, i32 1, !dbg !421
  %payload61 = load i64, ptr %pay.ptr60, align 8, !dbg !421
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !424
  %expr63 = load ptr, ptr %expr, align 8, !dbg !424
  %v.i6464 = ptrtoint ptr %expr63 to i64, !dbg !424
  %a.ptr65 = inttoptr i64 %ctx62 to ptr, !dbg !424
  %a.ptr66 = inttoptr i64 %v.i6464 to ptr, !dbg !424
  %call67 = call ptr @infer_field_expr_type(ptr %a.ptr65, ptr %a.ptr66), !dbg !424
  %r.i6468 = ptrtoint ptr %call67 to i64, !dbg !424
  %ft = alloca i64, align 8, !dbg !424
  store i64 %r.i6468, ptr %ft, align 8, !dbg !424
    #dbg_declare(ptr %ft, !405, !DIExpression(), !425)
  %a.ptr69 = inttoptr i64 %r.i6468 to ptr, !dbg !424
  %call70 = call i1 @__expr_str_eq(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !424
  %p.i6471 = zext i1 %call70 to i64, !dbg !424
  %cond72 = trunc i64 %p.i6471 to i1, !dbg !424
  br i1 %cond72, label %then73, label %else74, !dbg !424

match.next58:                                     ; preds = %match.next28
  %ctor.ptr84 = call ptr @Expr.Unary(), !dbg !426
  %ctag.ptr85 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr84, i32 0, i32 0, !dbg !426
  %ctag.i886 = load i8, ptr %ctag.ptr85, align 1, !dbg !426
  %ctag87 = zext i8 %ctag.i886 to i64, !dbg !426
  %match.cmp88 = icmp eq i64 %tag, %ctag87, !dbg !426
  br i1 %match.cmp88, label %match.arm83, label %match.next89, !dbg !426

then73:                                           ; preds = %match.arm52
  ret i1 true, !dbg !427

else74:                                           ; preds = %match.arm52
  br label %merge75, !dbg !427

merge75:                                          ; preds = %else74
  %a.ptr76 = inttoptr i64 %r.i6468 to ptr, !dbg !427
  %call77 = call i1 @__expr_str_eq(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !427
  %p.i6478 = zext i1 %call77 to i64, !dbg !427
  %cond79 = trunc i64 %p.i6478 to i1, !dbg !427
  br i1 %cond79, label %then80, label %else81, !dbg !427

then80:                                           ; preds = %merge75
  ret i1 true, !dbg !428

else81:                                           ; preds = %merge75
  br label %merge82, !dbg !428

merge82:                                          ; preds = %else81
  ret i1 false, !dbg !426

match.arm83:                                      ; preds = %match.next58
  %subj.ptr290 = inttoptr i64 %v.i64 to ptr, !dbg !426
  %pay.ptr91 = getelementptr inbounds nuw %Expr, ptr %subj.ptr290, i32 0, i32 1, !dbg !426
  %payload92 = load i64, ptr %pay.ptr91, align 8, !dbg !426
  %call93 = call i64 @UnaryExpr.__field_get_x(i64 %payload92), !dbg !429
  %inner = alloca i64, align 8, !dbg !429
  store i64 %call93, ptr %inner, align 8, !dbg !429
    #dbg_declare(ptr %inner, !406, !DIExpression(), !430)
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !431
  %a.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !431
  %a.ptr96 = inttoptr i64 %call93 to ptr, !dbg !431
  %call97 = call i1 @expr_is_float(ptr %a.ptr95, ptr %a.ptr96), !dbg !431
  %p.i6498 = zext i1 %call97 to i64, !dbg !431
  %r.i1 = trunc i64 %p.i6498 to i1, !dbg !431
  ret i1 %r.i1, !dbg !431

match.next89:                                     ; preds = %match.next58
  %ctor.ptr100 = call ptr @Expr.Binary(), !dbg !431
  %ctag.ptr101 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr100, i32 0, i32 0, !dbg !431
  %ctag.i8102 = load i8, ptr %ctag.ptr101, align 1, !dbg !431
  %ctag103 = zext i8 %ctag.i8102 to i64, !dbg !431
  %match.cmp104 = icmp eq i64 %tag, %ctag103, !dbg !431
  br i1 %match.cmp104, label %match.arm99, label %match.next105, !dbg !431

match.arm99:                                      ; preds = %match.next89
  %subj.ptr2106 = inttoptr i64 %v.i64 to ptr, !dbg !431
  %pay.ptr107 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2106, i32 0, i32 1, !dbg !431
  %payload108 = load i64, ptr %pay.ptr107, align 8, !dbg !431
  %call109 = call i64 @BinaryExpr.__field_get_left(i64 %payload108), !dbg !432
  %left = alloca i64, align 8, !dbg !432
  store i64 %call109, ptr %left, align 8, !dbg !432
    #dbg_declare(ptr %left, !407, !DIExpression(), !433)
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !432
  %a.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !432
  %a.ptr112 = inttoptr i64 %call109 to ptr, !dbg !432
  %call113 = call i1 @expr_is_float(ptr %a.ptr111, ptr %a.ptr112), !dbg !432
  %p.i64114 = zext i1 %call113 to i64, !dbg !432
  %cond115 = trunc i64 %p.i64114 to i1, !dbg !432
  br i1 %cond115, label %then116, label %else117, !dbg !432

match.next105:                                    ; preds = %match.next89
  br label %match.arm129, !dbg !434

then116:                                          ; preds = %match.arm99
  ret i1 true, !dbg !435

else117:                                          ; preds = %match.arm99
  br label %merge118, !dbg !435

merge118:                                         ; preds = %else117
  %call119 = call i64 @BinaryExpr.__field_get_right(i64 %payload108), !dbg !436
  %right = alloca i64, align 8, !dbg !436
  store i64 %call119, ptr %right, align 8, !dbg !436
    #dbg_declare(ptr %right, !408, !DIExpression(), !437)
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !436
  %a.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !436
  %a.ptr122 = inttoptr i64 %call119 to ptr, !dbg !436
  %call123 = call i1 @expr_is_float(ptr %a.ptr121, ptr %a.ptr122), !dbg !436
  %p.i64124 = zext i1 %call123 to i64, !dbg !436
  %cond125 = trunc i64 %p.i64124 to i1, !dbg !436
  br i1 %cond125, label %then126, label %else127, !dbg !436

then126:                                          ; preds = %merge118
  ret i1 true, !dbg !438

else127:                                          ; preds = %merge118
  br label %merge128, !dbg !438

merge128:                                         ; preds = %else127
  ret i1 false, !dbg !434

match.arm129:                                     ; preds = %match.next105
  ret i1 false, !dbg !409
}

declare i64 @UnaryExpr.__field_get_x(i64)

define internal i64 @float_binop(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !439 {
entry:
  %ctx = alloca ptr, align 8, !dbg !410
  store ptr %0, ptr %ctx, align 8, !dbg !410
  %lhs = alloca i64, align 8, !dbg !410
  store i64 %1, ptr %lhs, align 8, !dbg !410
  %rhs = alloca i64, align 8, !dbg !410
  store i64 %2, ptr %rhs, align 8, !dbg !410
  %op = alloca i64, align 8, !dbg !410
  store i64 %3, ptr %op, align 8, !dbg !410
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !445
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !445
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !445
  %b = alloca i64, align 8, !dbg !445
  store i64 %fget, ptr %b, align 8, !dbg !445
    #dbg_declare(ptr %b, !441, !DIExpression(), !446)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !447
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !447
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !447
  %fget5 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr4), !dbg !447
  %call = call i64 @LLVMBuildBitCast(i64 %fget, i64 %lhs2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !447
  %fl = alloca i64, align 8, !dbg !447
  store i64 %call, ptr %fl, align 8, !dbg !447
    #dbg_declare(ptr %fl, !442, !DIExpression(), !448)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !449
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !449
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !449
  %fget9 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr8), !dbg !449
  %call10 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %rhs6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !449
  %fr = alloca i64, align 8, !dbg !449
  store i64 %call10, ptr %fr, align 8, !dbg !449
    #dbg_declare(ptr %fr, !443, !DIExpression(), !450)
  %result = alloca i64, align 8, !dbg !451
  store i64 0, ptr %result, align 8, !dbg !451
    #dbg_declare(ptr %result, !444, !DIExpression(), !452)
  %op11 = load i64, ptr %op, align 8, !dbg !451
  %eq = icmp eq i64 %op11, 0, !dbg !451
  %eq.i64 = zext i1 %eq to i64, !dbg !451
  %cond = trunc i64 %eq.i64 to i1, !dbg !451
  br i1 %cond, label %then, label %else, !dbg !451

then:                                             ; preds = %entry
  %call12 = call i64 @LLVMBuildFAdd(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !453
  store i64 %call12, ptr %result, align 8, !dbg !453
  br label %merge, !dbg !453

else:                                             ; preds = %entry
  br label %merge, !dbg !453

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !453
  %op13 = load i64, ptr %op, align 8, !dbg !453
  %eq14 = icmp eq i64 %op13, 1, !dbg !453
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !453
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !453
  br i1 %cond16, label %then17, label %else18, !dbg !453

then17:                                           ; preds = %merge
  %call20 = call i64 @LLVMBuildFSub(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !454
  store i64 %call20, ptr %result, align 8, !dbg !454
  br label %merge19, !dbg !454

else18:                                           ; preds = %merge
  br label %merge19, !dbg !454

merge19:                                          ; preds = %else18, %then17
  %ifval21 = phi i64 [ %call20, %then17 ], [ 0, %else18 ], !dbg !454
  %op22 = load i64, ptr %op, align 8, !dbg !454
  %eq23 = icmp eq i64 %op22, 2, !dbg !454
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !454
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !454
  br i1 %cond25, label %then26, label %else27, !dbg !454

then26:                                           ; preds = %merge19
  %call29 = call i64 @LLVMBuildFMul(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !455
  store i64 %call29, ptr %result, align 8, !dbg !455
  br label %merge28, !dbg !455

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !455

merge28:                                          ; preds = %else27, %then26
  %ifval30 = phi i64 [ %call29, %then26 ], [ 0, %else27 ], !dbg !455
  %op31 = load i64, ptr %op, align 8, !dbg !455
  %eq32 = icmp eq i64 %op31, 3, !dbg !455
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !455
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !455
  br i1 %cond34, label %then35, label %else36, !dbg !455

then35:                                           ; preds = %merge28
  %call38 = call i64 @LLVMBuildFDiv(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !456
  store i64 %call38, ptr %result, align 8, !dbg !456
  br label %merge37, !dbg !456

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !456

merge37:                                          ; preds = %else36, %then35
  %ifval39 = phi i64 [ %call38, %then35 ], [ 0, %else36 ], !dbg !456
  %result40 = load i64, ptr %result, align 8, !dbg !457
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !457
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !457
  %fget43 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr42), !dbg !457
  %call44 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %result40, i64 %fget43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !457
  ret i64 %call44, !dbg !457
}

define internal i64 @float_cmp(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !130 {
entry:
  %ctx = alloca ptr, align 8, !dbg !457
  store ptr %0, ptr %ctx, align 8, !dbg !457
  %lhs = alloca i64, align 8, !dbg !457
  store i64 %1, ptr %lhs, align 8, !dbg !457
  %rhs = alloca i64, align 8, !dbg !457
  store i64 %2, ptr %rhs, align 8, !dbg !457
  %pred = alloca i64, align 8, !dbg !457
  store i64 %3, ptr %pred, align 8, !dbg !457
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !458
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !458
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !458
  %b = alloca i64, align 8, !dbg !458
  store i64 %fget, ptr %b, align 8, !dbg !458
    #dbg_declare(ptr %b, !132, !DIExpression(), !459)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !460
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !460
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !460
  %fget5 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr4), !dbg !460
  %call = call i64 @LLVMBuildBitCast(i64 %fget, i64 %lhs2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !460
  %fl = alloca i64, align 8, !dbg !460
  store i64 %call, ptr %fl, align 8, !dbg !460
    #dbg_declare(ptr %fl, !133, !DIExpression(), !461)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !462
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !462
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !462
  %fget9 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr8), !dbg !462
  %call10 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %rhs6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !462
  %fr = alloca i64, align 8, !dbg !462
  store i64 %call10, ptr %fr, align 8, !dbg !462
    #dbg_declare(ptr %fr, !134, !DIExpression(), !463)
  %pred11 = load i64, ptr %pred, align 8, !dbg !464
  %call12 = call i64 @LLVMBuildFCmp(i64 %fget, i64 %pred11, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !464
  %cmp = alloca i64, align 8, !dbg !464
  store i64 %call12, ptr %cmp, align 8, !dbg !464
    #dbg_declare(ptr %cmp, !135, !DIExpression(), !465)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !129
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !129
  %fget15 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr14), !dbg !129
  %call16 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call12, i64 %fget15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !129
  ret i64 %call16, !dbg !129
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
!5 = !DILocation(line: 109, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "codegen_expr", linkageName: "codegen_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 145, column: 28, scope: !6)
!8 = !DILocation(line: 147, column: 5, scope: !6)
!9 = !DILocation(line: 121, column: 29, scope: !6)
!10 = !DILocation(line: 122, column: 31, scope: !6)
!11 = !DILocation(line: 123, column: 30, scope: !6)
!12 = !DILocation(line: 124, column: 32, scope: !6)
!13 = !DILocation(line: 125, column: 28, scope: !6)
!14 = !DILocation(line: 126, column: 29, scope: !6)
!15 = !DILocation(line: 127, column: 28, scope: !6)
!16 = !DILocation(line: 128, column: 27, scope: !6)
!17 = !DILocation(line: 129, column: 25, scope: !6)
!18 = !DILocation(line: 130, column: 29, scope: !6)
!19 = !DILocation(line: 131, column: 28, scope: !6)
!20 = !DILocation(line: 132, column: 28, scope: !6)
!21 = !DILocation(line: 133, column: 36, scope: !6)
!22 = !DILocation(line: 134, column: 35, scope: !6)
!23 = !DILocation(line: 135, column: 28, scope: !6)
!24 = !DILocation(line: 136, column: 32, scope: !6)
!25 = !DILocation(line: 137, column: 31, scope: !6)
!26 = !DILocation(line: 139, column: 13, scope: !6)
!27 = !DILocation(line: 141, column: 30, scope: !6)
!28 = !DILocation(line: 143, column: 13, scope: !6)
!29 = distinct !DISubprogram(name: "codegen_int_lit", linkageName: "codegen_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "val", scope: !29, file: !1, line: 156, type: !32)
!32 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!33 = !DILocation(line: 156, column: 5, scope: !29)
!34 = !DILocation(line: 156, scope: !29)
!35 = !DILocation(line: 157, column: 5, scope: !29)
!36 = distinct !DISubprogram(name: "codegen_float_lit", linkageName: "codegen_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "len", scope: !36, file: !1, line: 161, type: !32)
!39 = !DILocalVariable(name: "float_val", scope: !36, file: !1, line: 162, type: !32)
!40 = !DILocation(line: 161, column: 5, scope: !36)
!41 = !DILocation(line: 161, scope: !36)
!42 = !DILocation(line: 162, column: 5, scope: !36)
!43 = !DILocation(line: 162, scope: !36)
!44 = !DILocation(line: 163, column: 5, scope: !36)
!45 = distinct !DISubprogram(name: "codegen_bool_lit", linkageName: "codegen_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 168, column: 9, scope: !45)
!47 = !DILocation(line: 170, column: 5, scope: !45)
!48 = distinct !DISubprogram(name: "codegen_ident", linkageName: "codegen_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52, !53}
!50 = !DILocalVariable(name: "val", scope: !48, file: !1, line: 180, type: !32)
!51 = !DILocalVariable(name: "sym_type", scope: !48, file: !1, line: 188, type: !32)
!52 = !DILocalVariable(name: "loaded", scope: !48, file: !1, line: 190, type: !32)
!53 = !DILocalVariable(name: "fn_val", scope: !48, file: !1, line: 199, type: !32)
!54 = !DILocation(line: 180, column: 5, scope: !48)
!55 = !DILocation(line: 180, scope: !48)
!56 = !DILocation(line: 196, column: 9, scope: !48)
!57 = !DILocation(line: 199, column: 5, scope: !48)
!58 = !DILocation(line: 199, scope: !48)
!59 = !DILocation(line: 194, column: 13, scope: !48)
!60 = !DILocation(line: 188, column: 17, scope: !48)
!61 = !DILocation(line: 188, scope: !48)
!62 = !DILocation(line: 191, column: 21, scope: !48)
!63 = !DILocation(line: 190, column: 21, scope: !48)
!64 = !DILocation(line: 190, scope: !48)
!65 = !DILocation(line: 200, column: 22, scope: !48)
!66 = !DILocation(line: 201, column: 5, scope: !48)
!67 = distinct !DISubprogram(name: "codegen_binary", linkageName: "codegen_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128}
!69 = !DILocalVariable(name: "b", scope: !67, file: !1, line: 362, type: !32)
!70 = !DILocalVariable(name: "lhs", scope: !67, file: !1, line: 367, type: !32)
!71 = !DILocalVariable(name: "lhs_i1", scope: !67, file: !1, line: 369, type: !32)
!72 = !DILocalVariable(name: "fn_val", scope: !67, file: !1, line: 370, type: !32)
!73 = !DILocalVariable(name: "rhs_bb", scope: !67, file: !1, line: 371, type: !32)
!74 = !DILocalVariable(name: "merge_bb", scope: !67, file: !1, line: 372, type: !32)
!75 = !DILocalVariable(name: "lhs_bb", scope: !67, file: !1, line: 374, type: !32)
!76 = !DILocalVariable(name: "rhs", scope: !67, file: !1, line: 376, type: !32)
!77 = !DILocalVariable(name: "rhs_i1", scope: !67, file: !1, line: 377, type: !32)
!78 = !DILocalVariable(name: "rhs_exit", scope: !67, file: !1, line: 378, type: !32)
!79 = !DILocalVariable(name: "phi", scope: !67, file: !1, line: 381, type: !32)
!80 = !DILocalVariable(name: "lhs", scope: !67, file: !1, line: 386, type: !32)
!81 = !DILocalVariable(name: "lhs_i1", scope: !67, file: !1, line: 388, type: !32)
!82 = !DILocalVariable(name: "fn_val", scope: !67, file: !1, line: 389, type: !32)
!83 = !DILocalVariable(name: "rhs_bb", scope: !67, file: !1, line: 390, type: !32)
!84 = !DILocalVariable(name: "merge_bb", scope: !67, file: !1, line: 391, type: !32)
!85 = !DILocalVariable(name: "lhs_bb", scope: !67, file: !1, line: 393, type: !32)
!86 = !DILocalVariable(name: "rhs", scope: !67, file: !1, line: 395, type: !32)
!87 = !DILocalVariable(name: "rhs_exit", scope: !67, file: !1, line: 396, type: !32)
!88 = !DILocalVariable(name: "phi", scope: !67, file: !1, line: 399, type: !32)
!89 = !DILocalVariable(name: "lhs", scope: !67, file: !1, line: 406, type: !32)
!90 = !DILocalVariable(name: "rhs", scope: !67, file: !1, line: 407, type: !32)
!91 = !DILocalVariable(name: "seq_fn", scope: !67, file: !1, line: 450, type: !32)
!92 = !DILocalVariable(name: "seq_args", scope: !67, file: !1, line: 451, type: !32)
!93 = !DILocalVariable(name: "seq_ptypes", scope: !67, file: !1, line: 455, type: !32)
!94 = !DILocalVariable(name: "seq_ty", scope: !67, file: !1, line: 458, type: !32)
!95 = !DILocalVariable(name: "seq_ty", scope: !67, file: !1, line: 461, type: !32)
!96 = !DILocalVariable(name: "seq_fn", scope: !67, file: !1, line: 465, type: !32)
!97 = !DILocalVariable(name: "seq_args", scope: !67, file: !1, line: 466, type: !32)
!98 = !DILocalVariable(name: "seq_ptypes", scope: !67, file: !1, line: 470, type: !32)
!99 = !DILocalVariable(name: "seq_ty", scope: !67, file: !1, line: 473, type: !32)
!100 = !DILocalVariable(name: "seq_ty", scope: !67, file: !1, line: 476, type: !32)
!101 = !DILocalVariable(name: "cmp", scope: !67, file: !1, line: 482, type: !32)
!102 = !DILocalVariable(name: "sne_fn", scope: !67, file: !1, line: 488, type: !32)
!103 = !DILocalVariable(name: "sne_args", scope: !67, file: !1, line: 489, type: !32)
!104 = !DILocalVariable(name: "sne_ptypes", scope: !67, file: !1, line: 493, type: !32)
!105 = !DILocalVariable(name: "sne_ty", scope: !67, file: !1, line: 496, type: !32)
!106 = !DILocalVariable(name: "eq_result", scope: !67, file: !1, line: 497, type: !32)
!107 = !DILocalVariable(name: "zero", scope: !67, file: !1, line: 498, type: !32)
!108 = !DILocalVariable(name: "neq", scope: !67, file: !1, line: 499, type: !32)
!109 = !DILocalVariable(name: "sne_ty", scope: !67, file: !1, line: 502, type: !32)
!110 = !DILocalVariable(name: "eq_result", scope: !67, file: !1, line: 503, type: !32)
!111 = !DILocalVariable(name: "zero", scope: !67, file: !1, line: 504, type: !32)
!112 = !DILocalVariable(name: "neq", scope: !67, file: !1, line: 505, type: !32)
!113 = !DILocalVariable(name: "sne_fn", scope: !67, file: !1, line: 509, type: !32)
!114 = !DILocalVariable(name: "sne_args", scope: !67, file: !1, line: 510, type: !32)
!115 = !DILocalVariable(name: "sne_ptypes", scope: !67, file: !1, line: 514, type: !32)
!116 = !DILocalVariable(name: "sne_ty", scope: !67, file: !1, line: 517, type: !32)
!117 = !DILocalVariable(name: "eq_result", scope: !67, file: !1, line: 518, type: !32)
!118 = !DILocalVariable(name: "zero", scope: !67, file: !1, line: 519, type: !32)
!119 = !DILocalVariable(name: "neq", scope: !67, file: !1, line: 520, type: !32)
!120 = !DILocalVariable(name: "sne_ty", scope: !67, file: !1, line: 523, type: !32)
!121 = !DILocalVariable(name: "eq_result", scope: !67, file: !1, line: 524, type: !32)
!122 = !DILocalVariable(name: "zero", scope: !67, file: !1, line: 525, type: !32)
!123 = !DILocalVariable(name: "neq", scope: !67, file: !1, line: 526, type: !32)
!124 = !DILocalVariable(name: "cmp", scope: !67, file: !1, line: 532, type: !32)
!125 = !DILocalVariable(name: "cmp", scope: !67, file: !1, line: 539, type: !32)
!126 = !DILocalVariable(name: "cmp", scope: !67, file: !1, line: 546, type: !32)
!127 = !DILocalVariable(name: "cmp", scope: !67, file: !1, line: 553, type: !32)
!128 = !DILocalVariable(name: "cmp", scope: !67, file: !1, line: 560, type: !32)
!129 = !DILocation(line: 358, column: 5, scope: !130)
!130 = distinct !DISubprogram(name: "float_cmp", linkageName: "float_cmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135}
!132 = !DILocalVariable(name: "b", scope: !130, file: !1, line: 354, type: !32)
!133 = !DILocalVariable(name: "fl", scope: !130, file: !1, line: 355, type: !32)
!134 = !DILocalVariable(name: "fr", scope: !130, file: !1, line: 356, type: !32)
!135 = !DILocalVariable(name: "cmp", scope: !130, file: !1, line: 357, type: !32)
!136 = !DILocation(line: 362, column: 5, scope: !67)
!137 = !DILocation(line: 362, scope: !67)
!138 = !DILocation(line: 401, column: 13, scope: !67)
!139 = !DILocation(line: 406, column: 5, scope: !67)
!140 = !DILocation(line: 406, scope: !67)
!141 = !DILocation(line: 407, column: 5, scope: !67)
!142 = !DILocation(line: 407, scope: !67)
!143 = !DILocation(line: 367, column: 13, scope: !67)
!144 = !DILocation(line: 367, scope: !67)
!145 = !DILocation(line: 383, column: 13, scope: !67)
!146 = !DILocation(line: 368, column: 27, scope: !67)
!147 = !DILocation(line: 369, column: 13, scope: !67)
!148 = !DILocation(line: 369, scope: !67)
!149 = !DILocation(line: 370, column: 13, scope: !67)
!150 = !DILocation(line: 370, scope: !67)
!151 = !DILocation(line: 371, column: 13, scope: !67)
!152 = !DILocation(line: 371, scope: !67)
!153 = !DILocation(line: 372, column: 13, scope: !67)
!154 = !DILocation(line: 372, scope: !67)
!155 = !DILocation(line: 374, column: 13, scope: !67)
!156 = !DILocation(line: 374, scope: !67)
!157 = !DILocation(line: 376, column: 13, scope: !67)
!158 = !DILocation(line: 376, scope: !67)
!159 = !DILocation(line: 377, column: 13, scope: !67)
!160 = !DILocation(line: 377, scope: !67)
!161 = !DILocation(line: 378, column: 13, scope: !67)
!162 = !DILocation(line: 378, scope: !67)
!163 = !DILocation(line: 381, column: 13, scope: !67)
!164 = !DILocation(line: 381, scope: !67)
!165 = !DILocation(line: 386, column: 13, scope: !67)
!166 = !DILocation(line: 386, scope: !67)
!167 = !DILocation(line: 387, column: 27, scope: !67)
!168 = !DILocation(line: 388, column: 13, scope: !67)
!169 = !DILocation(line: 388, scope: !67)
!170 = !DILocation(line: 389, column: 13, scope: !67)
!171 = !DILocation(line: 389, scope: !67)
!172 = !DILocation(line: 390, column: 13, scope: !67)
!173 = !DILocation(line: 390, scope: !67)
!174 = !DILocation(line: 391, column: 13, scope: !67)
!175 = !DILocation(line: 391, scope: !67)
!176 = !DILocation(line: 393, column: 13, scope: !67)
!177 = !DILocation(line: 393, scope: !67)
!178 = !DILocation(line: 395, column: 13, scope: !67)
!179 = !DILocation(line: 395, scope: !67)
!180 = !DILocation(line: 396, column: 13, scope: !67)
!181 = !DILocation(line: 396, scope: !67)
!182 = !DILocation(line: 399, column: 13, scope: !67)
!183 = !DILocation(line: 399, scope: !67)
!184 = !DILocation(line: 410, column: 19, scope: !67)
!185 = !DILocation(line: 411, column: 19, scope: !67)
!186 = !DILocation(line: 565, column: 13, scope: !67)
!187 = !DILocation(line: 568, column: 5, scope: !67)
!188 = !DILocation(line: 421, column: 13, scope: !67)
!189 = !DILocation(line: 416, column: 17, scope: !67)
!190 = !DILocation(line: 419, column: 17, scope: !67)
!191 = !DILocation(line: 427, column: 13, scope: !67)
!192 = !DILocation(line: 425, column: 17, scope: !67)
!193 = !DILocation(line: 433, column: 13, scope: !67)
!194 = !DILocation(line: 431, column: 17, scope: !67)
!195 = !DILocation(line: 439, column: 13, scope: !67)
!196 = !DILocation(line: 437, column: 17, scope: !67)
!197 = !DILocation(line: 441, column: 32, scope: !67)
!198 = !DILocation(line: 442, column: 28, scope: !67)
!199 = !DILocation(line: 443, column: 29, scope: !67)
!200 = !DILocation(line: 444, column: 30, scope: !67)
!201 = !DILocation(line: 445, column: 28, scope: !67)
!202 = !DILocation(line: 446, column: 28, scope: !67)
!203 = !DILocation(line: 483, column: 13, scope: !67)
!204 = !DILocation(line: 450, column: 17, scope: !67)
!205 = !DILocation(line: 450, scope: !67)
!206 = !DILocation(line: 451, column: 17, scope: !67)
!207 = !DILocation(line: 451, scope: !67)
!208 = !DILocation(line: 462, column: 17, scope: !67)
!209 = !DILocation(line: 455, column: 21, scope: !67)
!210 = !DILocation(line: 455, scope: !67)
!211 = !DILocation(line: 458, column: 21, scope: !67)
!212 = !DILocation(line: 458, scope: !67)
!213 = !DILocation(line: 459, column: 21, scope: !67)
!214 = !DILocation(line: 461, column: 17, scope: !67)
!215 = !DILocation(line: 461, scope: !67)
!216 = !DILocation(line: 465, column: 17, scope: !67)
!217 = !DILocation(line: 465, scope: !67)
!218 = !DILocation(line: 466, column: 17, scope: !67)
!219 = !DILocation(line: 466, scope: !67)
!220 = !DILocation(line: 477, column: 17, scope: !67)
!221 = !DILocation(line: 470, column: 21, scope: !67)
!222 = !DILocation(line: 470, scope: !67)
!223 = !DILocation(line: 473, column: 21, scope: !67)
!224 = !DILocation(line: 473, scope: !67)
!225 = !DILocation(line: 474, column: 21, scope: !67)
!226 = !DILocation(line: 476, column: 17, scope: !67)
!227 = !DILocation(line: 476, scope: !67)
!228 = !DILocation(line: 480, column: 17, scope: !67)
!229 = !DILocation(line: 482, column: 13, scope: !67)
!230 = !DILocation(line: 482, scope: !67)
!231 = !DILocation(line: 533, column: 13, scope: !67)
!232 = !DILocation(line: 488, column: 17, scope: !67)
!233 = !DILocation(line: 488, scope: !67)
!234 = !DILocation(line: 489, column: 17, scope: !67)
!235 = !DILocation(line: 489, scope: !67)
!236 = !DILocation(line: 506, column: 17, scope: !67)
!237 = !DILocation(line: 493, column: 21, scope: !67)
!238 = !DILocation(line: 493, scope: !67)
!239 = !DILocation(line: 496, column: 21, scope: !67)
!240 = !DILocation(line: 496, scope: !67)
!241 = !DILocation(line: 497, column: 21, scope: !67)
!242 = !DILocation(line: 497, scope: !67)
!243 = !DILocation(line: 498, column: 21, scope: !67)
!244 = !DILocation(line: 498, scope: !67)
!245 = !DILocation(line: 499, column: 21, scope: !67)
!246 = !DILocation(line: 499, scope: !67)
!247 = !DILocation(line: 500, column: 21, scope: !67)
!248 = !DILocation(line: 502, column: 17, scope: !67)
!249 = !DILocation(line: 502, scope: !67)
!250 = !DILocation(line: 503, column: 17, scope: !67)
!251 = !DILocation(line: 503, scope: !67)
!252 = !DILocation(line: 504, column: 17, scope: !67)
!253 = !DILocation(line: 504, scope: !67)
!254 = !DILocation(line: 505, column: 17, scope: !67)
!255 = !DILocation(line: 505, scope: !67)
!256 = !DILocation(line: 509, column: 17, scope: !67)
!257 = !DILocation(line: 509, scope: !67)
!258 = !DILocation(line: 510, column: 17, scope: !67)
!259 = !DILocation(line: 510, scope: !67)
!260 = !DILocation(line: 527, column: 17, scope: !67)
!261 = !DILocation(line: 514, column: 21, scope: !67)
!262 = !DILocation(line: 514, scope: !67)
!263 = !DILocation(line: 517, column: 21, scope: !67)
!264 = !DILocation(line: 517, scope: !67)
!265 = !DILocation(line: 518, column: 21, scope: !67)
!266 = !DILocation(line: 518, scope: !67)
!267 = !DILocation(line: 519, column: 21, scope: !67)
!268 = !DILocation(line: 519, scope: !67)
!269 = !DILocation(line: 520, column: 21, scope: !67)
!270 = !DILocation(line: 520, scope: !67)
!271 = !DILocation(line: 521, column: 21, scope: !67)
!272 = !DILocation(line: 523, column: 17, scope: !67)
!273 = !DILocation(line: 523, scope: !67)
!274 = !DILocation(line: 524, column: 17, scope: !67)
!275 = !DILocation(line: 524, scope: !67)
!276 = !DILocation(line: 525, column: 17, scope: !67)
!277 = !DILocation(line: 525, scope: !67)
!278 = !DILocation(line: 526, column: 17, scope: !67)
!279 = !DILocation(line: 526, scope: !67)
!280 = !DILocation(line: 530, column: 17, scope: !67)
!281 = !DILocation(line: 532, column: 13, scope: !67)
!282 = !DILocation(line: 532, scope: !67)
!283 = !DILocation(line: 540, column: 13, scope: !67)
!284 = !DILocation(line: 537, column: 17, scope: !67)
!285 = !DILocation(line: 539, column: 13, scope: !67)
!286 = !DILocation(line: 539, scope: !67)
!287 = !DILocation(line: 547, column: 13, scope: !67)
!288 = !DILocation(line: 544, column: 17, scope: !67)
!289 = !DILocation(line: 546, column: 13, scope: !67)
!290 = !DILocation(line: 546, scope: !67)
!291 = !DILocation(line: 554, column: 13, scope: !67)
!292 = !DILocation(line: 551, column: 17, scope: !67)
!293 = !DILocation(line: 553, column: 13, scope: !67)
!294 = !DILocation(line: 553, scope: !67)
!295 = !DILocation(line: 561, column: 13, scope: !67)
!296 = !DILocation(line: 558, column: 17, scope: !67)
!297 = !DILocation(line: 560, column: 13, scope: !67)
!298 = !DILocation(line: 560, scope: !67)
!299 = distinct !DISubprogram(name: "codegen_unary", linkageName: "codegen_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !300)
!300 = !{!301, !302, !303, !304, !305, !306}
!301 = !DILocalVariable(name: "operand", scope: !299, file: !1, line: 576, type: !32)
!302 = !DILocalVariable(name: "b", scope: !299, file: !1, line: 577, type: !32)
!303 = !DILocalVariable(name: "fv", scope: !299, file: !1, line: 583, type: !32)
!304 = !DILocalVariable(name: "neg", scope: !299, file: !1, line: 584, type: !32)
!305 = !DILocalVariable(name: "zero", scope: !299, file: !1, line: 591, type: !32)
!306 = !DILocalVariable(name: "cmp", scope: !299, file: !1, line: 592, type: !32)
!307 = !DILocation(line: 576, column: 5, scope: !299)
!308 = !DILocation(line: 576, scope: !299)
!309 = !DILocation(line: 577, column: 5, scope: !299)
!310 = !DILocation(line: 577, scope: !299)
!311 = !DILocation(line: 601, column: 13, scope: !299)
!312 = !DILocation(line: 604, column: 5, scope: !299)
!313 = !DILocation(line: 580, column: 30, scope: !299)
!314 = !DILocation(line: 587, column: 13, scope: !299)
!315 = !DILocation(line: 583, column: 17, scope: !299)
!316 = !DILocation(line: 583, scope: !299)
!317 = !DILocation(line: 584, column: 17, scope: !299)
!318 = !DILocation(line: 584, scope: !299)
!319 = !DILocation(line: 585, column: 17, scope: !299)
!320 = !DILocation(line: 591, column: 13, scope: !299)
!321 = !DILocation(line: 591, scope: !299)
!322 = !DILocation(line: 592, column: 13, scope: !299)
!323 = !DILocation(line: 592, scope: !299)
!324 = !DILocation(line: 593, column: 13, scope: !299)
!325 = !DILocation(line: 597, column: 13, scope: !299)
!326 = distinct !DISubprogram(name: "expr_is_string", linkageName: "expr_is_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !327)
!327 = !{!328, !329, !330, !331, !332, !333, !334}
!328 = !DILocalVariable(name: "t", scope: !326, file: !1, line: 213, type: !32)
!329 = !DILocalVariable(name: "callee_name", scope: !326, file: !1, line: 218, type: !32)
!330 = !DILocalVariable(name: "ret_type", scope: !326, file: !1, line: 232, type: !32)
!331 = !DILocalVariable(name: "ft", scope: !326, file: !1, line: 238, type: !32)
!332 = !DILocalVariable(name: "fname", scope: !326, file: !1, line: 242, type: !32)
!333 = !DILocalVariable(name: "left", scope: !326, file: !1, line: 251, type: !32)
!334 = !DILocalVariable(name: "right", scope: !326, file: !1, line: 253, type: !32)
!335 = !DILocation(line: 258, column: 16, scope: !326)
!336 = !DILocation(line: 260, column: 5, scope: !326)
!337 = !DILocation(line: 211, column: 32, scope: !326)
!338 = !DILocation(line: 213, column: 13, scope: !326)
!339 = !DILocation(line: 213, scope: !326)
!340 = !DILocation(line: 215, column: 13, scope: !326)
!341 = !DILocation(line: 214, column: 45, scope: !326)
!342 = !DILocation(line: 218, column: 13, scope: !326)
!343 = !DILocation(line: 218, scope: !326)
!344 = !DILocation(line: 234, column: 13, scope: !326)
!345 = !DILocation(line: 219, column: 65, scope: !326)
!346 = !DILocation(line: 220, column: 69, scope: !326)
!347 = !DILocation(line: 221, column: 56, scope: !326)
!348 = !DILocation(line: 222, column: 52, scope: !326)
!349 = !DILocation(line: 223, column: 54, scope: !326)
!350 = !DILocation(line: 224, column: 53, scope: !326)
!351 = !DILocation(line: 225, column: 57, scope: !326)
!352 = !DILocation(line: 226, column: 57, scope: !326)
!353 = !DILocation(line: 227, column: 56, scope: !326)
!354 = !DILocation(line: 228, column: 55, scope: !326)
!355 = !DILocation(line: 229, column: 58, scope: !326)
!356 = !DILocation(line: 230, column: 58, scope: !326)
!357 = !DILocation(line: 232, column: 13, scope: !326)
!358 = !DILocation(line: 232, scope: !326)
!359 = !DILocation(line: 233, column: 52, scope: !326)
!360 = !DILocation(line: 238, column: 13, scope: !326)
!361 = !DILocation(line: 238, scope: !326)
!362 = !DILocation(line: 246, column: 13, scope: !326)
!363 = !DILocation(line: 239, column: 46, scope: !326)
!364 = !DILocation(line: 240, column: 44, scope: !326)
!365 = !DILocation(line: 242, column: 13, scope: !326)
!366 = !DILocation(line: 242, scope: !326)
!367 = !DILocation(line: 243, column: 49, scope: !326)
!368 = !DILocation(line: 244, column: 47, scope: !326)
!369 = !DILocation(line: 245, column: 48, scope: !326)
!370 = !DILocation(line: 256, column: 13, scope: !326)
!371 = !DILocation(line: 251, column: 17, scope: !326)
!372 = !DILocation(line: 251, scope: !326)
!373 = !DILocation(line: 254, column: 50, scope: !326)
!374 = !DILocation(line: 252, column: 49, scope: !326)
!375 = !DILocation(line: 253, column: 17, scope: !326)
!376 = !DILocation(line: 253, scope: !326)
!377 = distinct !DISubprogram(name: "detect_callee_name", linkageName: "detect_callee_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!378 = !DILocation(line: 268, column: 16, scope: !377)
!379 = !DILocation(line: 270, column: 5, scope: !377)
!380 = !DILocation(line: 266, column: 29, scope: !377)
!381 = !DILocation(line: 267, column: 29, scope: !377)
!382 = distinct !DISubprogram(name: "infer_field_expr_type", linkageName: "infer_field_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !383)
!383 = !{!384, !385, !386, !387}
!384 = !DILocalVariable(name: "fx", scope: !382, file: !1, line: 281, type: !32)
!385 = !DILocalVariable(name: "ff", scope: !382, file: !1, line: 282, type: !32)
!386 = !DILocalVariable(name: "recv_type", scope: !382, file: !1, line: 283, type: !32)
!387 = !DILocalVariable(name: "cn", scope: !382, file: !1, line: 289, type: !32)
!388 = !DILocation(line: 291, column: 17, scope: !382)
!389 = !DILocation(line: 296, column: 5, scope: !382)
!390 = !DILocation(line: 278, column: 13, scope: !382)
!391 = !DILocation(line: 281, column: 13, scope: !382)
!392 = !DILocation(line: 281, scope: !382)
!393 = !DILocation(line: 282, column: 13, scope: !382)
!394 = !DILocation(line: 282, scope: !382)
!395 = !DILocation(line: 283, column: 13, scope: !382)
!396 = !DILocation(line: 283, scope: !382)
!397 = !DILocation(line: 285, column: 17, scope: !382)
!398 = !DILocation(line: 289, column: 13, scope: !382)
!399 = !DILocation(line: 289, scope: !382)
!400 = distinct !DISubprogram(name: "expr_is_float", linkageName: "expr_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !401)
!401 = !{!402, !403, !404, !405, !406, !407, !408}
!402 = !DILocalVariable(name: "t", scope: !400, file: !1, line: 304, type: !32)
!403 = !DILocalVariable(name: "callee_name", scope: !400, file: !1, line: 310, type: !32)
!404 = !DILocalVariable(name: "ret_type", scope: !400, file: !1, line: 311, type: !32)
!405 = !DILocalVariable(name: "ft", scope: !400, file: !1, line: 317, type: !32)
!406 = !DILocalVariable(name: "inner", scope: !400, file: !1, line: 323, type: !32)
!407 = !DILocalVariable(name: "left", scope: !400, file: !1, line: 327, type: !32)
!408 = !DILocalVariable(name: "right", scope: !400, file: !1, line: 329, type: !32)
!409 = !DILocation(line: 333, column: 16, scope: !400)
!410 = !DILocation(line: 335, column: 5, scope: !400)
!411 = !DILocation(line: 302, column: 31, scope: !400)
!412 = !DILocation(line: 304, column: 13, scope: !400)
!413 = !DILocation(line: 304, scope: !400)
!414 = !DILocation(line: 307, column: 13, scope: !400)
!415 = !DILocation(line: 305, column: 42, scope: !400)
!416 = !DILocation(line: 306, column: 42, scope: !400)
!417 = !DILocation(line: 310, column: 13, scope: !400)
!418 = !DILocation(line: 310, scope: !400)
!419 = !DILocation(line: 311, column: 13, scope: !400)
!420 = !DILocation(line: 311, scope: !400)
!421 = !DILocation(line: 314, column: 13, scope: !400)
!422 = !DILocation(line: 312, column: 49, scope: !400)
!423 = !DILocation(line: 313, column: 49, scope: !400)
!424 = !DILocation(line: 317, column: 13, scope: !400)
!425 = !DILocation(line: 317, scope: !400)
!426 = !DILocation(line: 320, column: 13, scope: !400)
!427 = !DILocation(line: 318, column: 43, scope: !400)
!428 = !DILocation(line: 319, column: 43, scope: !400)
!429 = !DILocation(line: 323, column: 13, scope: !400)
!430 = !DILocation(line: 323, scope: !400)
!431 = !DILocation(line: 324, column: 13, scope: !400)
!432 = !DILocation(line: 327, column: 13, scope: !400)
!433 = !DILocation(line: 327, scope: !400)
!434 = !DILocation(line: 331, column: 13, scope: !400)
!435 = !DILocation(line: 328, column: 44, scope: !400)
!436 = !DILocation(line: 329, column: 13, scope: !400)
!437 = !DILocation(line: 329, scope: !400)
!438 = !DILocation(line: 330, column: 45, scope: !400)
!439 = distinct !DISubprogram(name: "float_binop", linkageName: "float_binop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !440)
!440 = !{!441, !442, !443, !444}
!441 = !DILocalVariable(name: "b", scope: !439, file: !1, line: 341, type: !32)
!442 = !DILocalVariable(name: "fl", scope: !439, file: !1, line: 342, type: !32)
!443 = !DILocalVariable(name: "fr", scope: !439, file: !1, line: 343, type: !32)
!444 = !DILocalVariable(name: "result", scope: !439, file: !1, line: 344, type: !32)
!445 = !DILocation(line: 341, column: 5, scope: !439)
!446 = !DILocation(line: 341, scope: !439)
!447 = !DILocation(line: 342, column: 5, scope: !439)
!448 = !DILocation(line: 342, scope: !439)
!449 = !DILocation(line: 343, column: 5, scope: !439)
!450 = !DILocation(line: 343, scope: !439)
!451 = !DILocation(line: 344, column: 5, scope: !439)
!452 = !DILocation(line: 344, scope: !439)
!453 = !DILocation(line: 345, column: 25, scope: !439)
!454 = !DILocation(line: 346, column: 25, scope: !439)
!455 = !DILocation(line: 347, column: 25, scope: !439)
!456 = !DILocation(line: 348, column: 25, scope: !439)
!457 = !DILocation(line: 349, column: 5, scope: !439)
!458 = !DILocation(line: 354, column: 5, scope: !130)
!459 = !DILocation(line: 354, scope: !130)
!460 = !DILocation(line: 355, column: 5, scope: !130)
!461 = !DILocation(line: 355, scope: !130)
!462 = !DILocation(line: 356, column: 5, scope: !130)
!463 = !DILocation(line: 356, scope: !130)
!464 = !DILocation(line: 357, column: 5, scope: !130)
!465 = !DILocation(line: 357, scope: !130)
