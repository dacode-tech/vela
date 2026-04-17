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

match.end:                                        ; preds = %match.next252
  %match.val = load i64, ptr %match.res, align 8, !dbg !7
  %ctx269 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr270 = inttoptr i64 %ctx269 to ptr, !dbg !8
  %call271 = call i64 @codegen_target_ty_size(ptr %a.ptr270), !dbg !8
  %call272 = call i64 @LLVMConstInt(i64 %call271, i64 0, i64 0), !dbg !8
  ret i64 %call272, !dbg !8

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
  %a.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !26
  %call218 = call i64 @codegen_target_ty_size(ptr %a.ptr217), !dbg !26
  %call219 = call i64 @LLVMConstInt(i64 %call218, i64 0, i64 0), !dbg !26
  ret i64 %call219, !dbg !26

match.next212:                                    ; preds = %match.next200
  %ctor.ptr221 = call ptr @Expr.Closure(), !dbg !26
  %ctag.ptr222 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr221, i32 0, i32 0, !dbg !26
  %ctag.i8223 = load i8, ptr %ctag.ptr222, align 1, !dbg !26
  %ctag224 = zext i8 %ctag.i8223 to i64, !dbg !26
  %match.cmp225 = icmp eq i64 %tag, %ctag224, !dbg !26
  br i1 %match.cmp225, label %match.arm220, label %match.next226, !dbg !26

match.arm220:                                     ; preds = %match.next212
  %subj.ptr2227 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr228 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2227, i32 0, i32 1, !dbg !26
  %payload229 = load i64, ptr %pay.ptr228, align 8, !dbg !26
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !27
  %call231 = call i64 @codegen_closure(i64 %ctx230, i64 %payload229), !dbg !27
  ret i64 %call231, !dbg !27

match.next226:                                    ; preds = %match.next212
  %ctor.ptr233 = call ptr @Expr.Spread(), !dbg !27
  %ctag.ptr234 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr233, i32 0, i32 0, !dbg !27
  %ctag.i8235 = load i8, ptr %ctag.ptr234, align 1, !dbg !27
  %ctag236 = zext i8 %ctag.i8235 to i64, !dbg !27
  %match.cmp237 = icmp eq i64 %tag, %ctag236, !dbg !27
  br i1 %match.cmp237, label %match.arm232, label %match.next238, !dbg !27

match.arm232:                                     ; preds = %match.next226
  %subj.ptr2239 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr240 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2239, i32 0, i32 1, !dbg !27
  %payload241 = load i64, ptr %pay.ptr240, align 8, !dbg !27
  %ctx242 = load i64, ptr %ctx, align 8, !dbg !28
  %a.ptr243 = inttoptr i64 %ctx242 to ptr, !dbg !28
  %call244 = call i64 @codegen_target_ty_size(ptr %a.ptr243), !dbg !28
  %call245 = call i64 @LLVMConstInt(i64 %call244, i64 0, i64 0), !dbg !28
  ret i64 %call245, !dbg !28

match.next238:                                    ; preds = %match.next226
  %ctor.ptr247 = call ptr @Expr.Slice(), !dbg !28
  %ctag.ptr248 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr247, i32 0, i32 0, !dbg !28
  %ctag.i8249 = load i8, ptr %ctag.ptr248, align 1, !dbg !28
  %ctag250 = zext i8 %ctag.i8249 to i64, !dbg !28
  %match.cmp251 = icmp eq i64 %tag, %ctag250, !dbg !28
  br i1 %match.cmp251, label %match.arm246, label %match.next252, !dbg !28

match.arm246:                                     ; preds = %match.next238
  %subj.ptr2253 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %pay.ptr254 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2253, i32 0, i32 1, !dbg !28
  %payload255 = load i64, ptr %pay.ptr254, align 8, !dbg !28
  %ctx256 = load i64, ptr %ctx, align 8, !dbg !29
  %call257 = call i64 @codegen_slice(i64 %ctx256, i64 %payload255), !dbg !29
  ret i64 %call257, !dbg !29

match.next252:                                    ; preds = %match.next238
  %ctor.ptr259 = call ptr @Expr.BitSlice(), !dbg !29
  %ctag.ptr260 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr259, i32 0, i32 0, !dbg !29
  %ctag.i8261 = load i8, ptr %ctag.ptr260, align 1, !dbg !29
  %ctag262 = zext i8 %ctag.i8261 to i64, !dbg !29
  %match.cmp263 = icmp eq i64 %tag, %ctag262, !dbg !29
  br i1 %match.cmp263, label %match.arm258, label %match.end, !dbg !29

match.arm258:                                     ; preds = %match.next252
  %subj.ptr2264 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr265 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2264, i32 0, i32 1, !dbg !29
  %payload266 = load i64, ptr %pay.ptr265, align 8, !dbg !29
  %ctx267 = load i64, ptr %ctx, align 8, !dbg !7
  %call268 = call i64 @codegen_bitslice(i64 %ctx267, i64 %payload266), !dbg !7
  ret i64 %call268, !dbg !7
}

declare i64 @Expr.IntLit()

define internal i64 @codegen_int_lit(ptr %0, ptr %1) !dbg !30 {
entry:
  %ctx = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %ctx, align 8, !dbg !8
  %e = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %e, align 8, !dbg !8
  %e1 = load i64, ptr %e, align 8, !dbg !34
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !34
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !34
  %call = call i64 @parse_int_value(i64 %fget), !dbg !34
  %val = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %val, align 8, !dbg !34
    #dbg_declare(ptr %val, !32, !DIExpression(), !35)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !36
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !36
  %call3 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !36
  %call4 = call i64 @LLVMConstInt(i64 %call3, i64 %call, i64 0), !dbg !36
  ret i64 %call4, !dbg !36
}

declare i64 @Expr.FloatLit()

define internal i64 @codegen_float_lit(ptr %0, ptr %1) !dbg !37 {
entry:
  %ctx = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %ctx, align 8, !dbg !36
  %e = alloca ptr, align 8, !dbg !36
  store ptr %1, ptr %e, align 8, !dbg !36
  %e1 = load i64, ptr %e, align 8, !dbg !41
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !41
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !41
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !41
  %call = call i64 @strlen(ptr %a.ptr), !dbg !41
  %len = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %len, align 8, !dbg !41
    #dbg_declare(ptr %len, !39, !DIExpression(), !42)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !43
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !43
  %fget4 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr3), !dbg !43
  %e5 = load i64, ptr %e, align 8, !dbg !43
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !43
  %fget7 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr6), !dbg !43
  %a.ptr8 = inttoptr i64 %fget7 to ptr, !dbg !43
  %call9 = call i64 @LLVMConstRealOfStringAndSize(i64 %fget4, ptr %a.ptr8, i64 %call), !dbg !43
  %float_val = alloca i64, align 8, !dbg !43
  store i64 %call9, ptr %float_val, align 8, !dbg !43
    #dbg_declare(ptr %float_val, !40, !DIExpression(), !44)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !45
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !45
  %fget12 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr11), !dbg !45
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !45
  %a.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !45
  %call15 = call i64 @codegen_target_ty_size(ptr %a.ptr14), !dbg !45
  %call16 = call i64 @LLVMBuildBitCast(i64 %fget12, i64 %call9, i64 %call15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !45
  ret i64 %call16, !dbg !45
}

declare i64 @Expr.BoolLit()

define internal i64 @codegen_bool_lit(ptr %0, ptr %1) !dbg !46 {
entry:
  %ctx = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %ctx, align 8, !dbg !45
  %e = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %e, align 8, !dbg !45
  %e1 = load i64, ptr %e, align 8, !dbg !45
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !45
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !45
  %cond = trunc i64 %fget to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !47
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !47
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !47
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 1, i64 0), !dbg !47
  ret i64 %call3, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !48
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !48
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr5), !dbg !48
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !48
  ret i64 %call7, !dbg !48
}

declare i64 @Expr.StringLit()

declare i64 @codegen_string_lit(i64, i64)

declare i64 @Expr.Ident()

define i64 @codegen_ident(ptr %0, ptr %1) !dbg !49 {
entry:
  %ctx = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %ctx, align 8, !dbg !48
  %e = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %e, align 8, !dbg !48
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !55
  %e2 = load i64, ptr %e, align 8, !dbg !55
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !55
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !55
  %call = call i64 @CodegenCtx.lookup_sym(i64 %ctx1, i64 %fget), !dbg !55
  %val = alloca i64, align 8, !dbg !55
  store i64 %call, ptr %val, align 8, !dbg !55
    #dbg_declare(ptr %val, !51, !DIExpression(), !56)
  %ne = icmp ne i64 %call, 0, !dbg !55
  %ne.i64 = zext i1 %ne to i64, !dbg !55
  %cond = trunc i64 %ne.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !55
  %e4 = load i64, ptr %e, align 8, !dbg !55
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !55
  %fget6 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr5), !dbg !55
  %call7 = call i64 @CodegenCtx.sym_needs_load(i64 %ctx3, i64 %fget6), !dbg !55
  %cond8 = trunc i64 %call7 to i1, !dbg !55
  br i1 %cond8, label %then9, label %else10, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !58
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !58
  %fget72 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr71), !dbg !58
  %e73 = load i64, ptr %e, align 8, !dbg !58
  %xm.ptr74 = inttoptr i64 %e73 to ptr, !dbg !58
  %fget75 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr74), !dbg !58
  %a.ptr76 = inttoptr i64 %fget75 to ptr, !dbg !58
  %call77 = call i64 @LLVMGetNamedFunction(i64 %fget72, ptr %a.ptr76), !dbg !58
  %fn_val = alloca i64, align 8, !dbg !58
  store i64 %call77, ptr %fn_val, align 8, !dbg !58
    #dbg_declare(ptr %fn_val, !54, !DIExpression(), !59)
  %ne78 = icmp ne i64 %call77, 0, !dbg !58
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !58
  %cond80 = trunc i64 %ne.i6479 to i1, !dbg !58
  br i1 %cond80, label %then81, label %else82, !dbg !58

then9:                                            ; preds = %then
  %call12 = call i64 @abi_is_typed(), !dbg !55
  %ne13 = icmp ne i64 %call12, 0, !dbg !55
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !55
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !55
  br i1 %cond15, label %then16, label %else17, !dbg !55

else10:                                           ; preds = %then
  br label %merge11, !dbg !60

merge11:                                          ; preds = %else10
  ret i64 %call, !dbg !57

then16:                                           ; preds = %then9
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !61
  %e20 = load i64, ptr %e, align 8, !dbg !61
  %xm.ptr21 = inttoptr i64 %e20 to ptr, !dbg !61
  %fget22 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr21), !dbg !61
  %call23 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx19, i64 %fget22), !dbg !61
  %sym_type = alloca i64, align 8, !dbg !61
  store i64 %call23, ptr %sym_type, align 8, !dbg !61
    #dbg_declare(ptr %sym_type, !52, !DIExpression(), !62)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !61
  %call25 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx24, i64 %call23), !dbg !61
  %ne26 = icmp ne i64 %call25, 0, !dbg !61
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !61
  %or.l = trunc i64 %ne.i6427 to i1, !dbg !61
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !61

else17:                                           ; preds = %then9
  br label %merge18, !dbg !63

merge18:                                          ; preds = %else17, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else17 ], !dbg !63
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !60
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !60
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !60
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !60
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !60
  %call64 = call i64 @codegen_target_ty_size(ptr %a.ptr63), !dbg !60
  %e65 = load i64, ptr %e, align 8, !dbg !60
  %xm.ptr66 = inttoptr i64 %e65 to ptr, !dbg !60
  %fget67 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr66), !dbg !60
  %a.ptr68 = inttoptr i64 %fget67 to ptr, !dbg !60
  %call69 = call i64 @LLVMBuildLoad2(i64 %fget61, i64 %call64, i64 %call, ptr %a.ptr68), !dbg !60
  ret i64 %call69, !dbg !60

or.rhs:                                           ; preds = %then16
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !61
  %call29 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx28, i64 %call23), !dbg !61
  %ne30 = icmp ne i64 %call29, 0, !dbg !61
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !61
  br label %or.merge, !dbg !61

or.merge:                                         ; preds = %or.rhs, %then16
  %or = phi i64 [ 1, %then16 ], [ %ne.i6431, %or.rhs ], !dbg !61
  %or.l32 = trunc i64 %or to i1, !dbg !61
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !61

or.rhs33:                                         ; preds = %or.merge
  %a.ptr = inttoptr i64 %call23 to ptr, !dbg !61
  %call35 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !61
  %p.nat = zext i1 %call35 to i64, !dbg !61
  br label %or.merge34, !dbg !61

or.merge34:                                       ; preds = %or.rhs33, %or.merge
  %or36 = phi i64 [ 1, %or.merge ], [ %p.nat, %or.rhs33 ], !dbg !61
  %cond37 = trunc i64 %or36 to i1, !dbg !61
  br i1 %cond37, label %then38, label %else39, !dbg !61

then38:                                           ; preds = %or.merge34
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !64
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !64
  %fget43 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr42), !dbg !64
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !64
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !64
  %fget46 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr45), !dbg !64
  %e47 = load i64, ptr %e, align 8, !dbg !64
  %xm.ptr48 = inttoptr i64 %e47 to ptr, !dbg !64
  %fget49 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr48), !dbg !64
  %a.ptr50 = inttoptr i64 %fget49 to ptr, !dbg !64
  %call51 = call i64 @LLVMBuildLoad2(i64 %fget43, i64 %fget46, i64 %call, ptr %a.ptr50), !dbg !64
  %loaded = alloca i64, align 8, !dbg !64
  store i64 %call51, ptr %loaded, align 8, !dbg !64
    #dbg_declare(ptr %loaded, !53, !DIExpression(), !65)
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !63
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !63
  %fget54 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr53), !dbg !63
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !63
  %a.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !63
  %call57 = call i64 @codegen_target_ty_size(ptr %a.ptr56), !dbg !63
  %call58 = call i64 @LLVMBuildPtrToInt(i64 %fget54, i64 %call51, i64 %call57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !63
  ret i64 %call58, !dbg !63

else39:                                           ; preds = %or.merge34
  br label %merge40, !dbg !63

merge40:                                          ; preds = %else39
  br label %merge18, !dbg !63

then81:                                           ; preds = %merge
  ret i64 %call77, !dbg !66

else82:                                           ; preds = %merge
  br label %merge83, !dbg !66

merge83:                                          ; preds = %else82
  ret i64 0, !dbg !67
}

declare i64 @Expr.Binary()

define internal i64 @codegen_binary(ptr %0, ptr %1) !dbg !68 {
entry:
  %ctx = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %ctx, align 8, !dbg !130
  %e = alloca ptr, align 8, !dbg !130
  store ptr %1, ptr %e, align 8, !dbg !130
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !137
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !137
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !137
  %b = alloca i64, align 8, !dbg !137
  store i64 %fget, ptr %b, align 8, !dbg !137
    #dbg_declare(ptr %b, !70, !DIExpression(), !138)
  %e2 = load i64, ptr %e, align 8, !dbg !137
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !137
  %fget4 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr3), !dbg !137
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %fget4, 255, !dbg !137
  %tag.val = call i64 @TokenKind.KwAnd(), !dbg !137
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.arm116
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !140
  %e118 = load i64, ptr %e, align 8, !dbg !140
  %xm.ptr119 = inttoptr i64 %e118 to ptr, !dbg !140
  %fget120 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr119), !dbg !140
  %a.ptr121 = inttoptr i64 %ctx117 to ptr, !dbg !140
  %a.ptr122 = inttoptr i64 %fget120 to ptr, !dbg !140
  %call123 = call i64 @codegen_expr(ptr %a.ptr121, ptr %a.ptr122), !dbg !140
  %lhs124 = alloca i64, align 8, !dbg !140
  store i64 %call123, ptr %lhs124, align 8, !dbg !140
    #dbg_declare(ptr %lhs124, !90, !DIExpression(), !141)
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !142
  %e126 = load i64, ptr %e, align 8, !dbg !142
  %xm.ptr127 = inttoptr i64 %e126 to ptr, !dbg !142
  %fget128 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr127), !dbg !142
  %a.ptr129 = inttoptr i64 %ctx125 to ptr, !dbg !142
  %a.ptr130 = inttoptr i64 %fget128 to ptr, !dbg !142
  %call131 = call i64 @codegen_expr(ptr %a.ptr129, ptr %a.ptr130), !dbg !142
  %rhs132 = alloca i64, align 8, !dbg !142
  store i64 %call131, ptr %rhs132, align 8, !dbg !142
    #dbg_declare(ptr %rhs132, !91, !DIExpression(), !143)
  %eq133 = icmp eq i64 %call123, 0, !dbg !142
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !142
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !142
  br i1 %cond135, label %then136, label %else137, !dbg !142

match.arm:                                        ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !144
  %e6 = load i64, ptr %e, align 8, !dbg !144
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !144
  %fget8 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr7), !dbg !144
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !144
  %a.ptr9 = inttoptr i64 %fget8 to ptr, !dbg !144
  %call = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr9), !dbg !144
  %lhs = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %lhs, align 8, !dbg !144
    #dbg_declare(ptr %lhs, !71, !DIExpression(), !145)
  %eq = icmp eq i64 %call, 0, !dbg !144
  %eq.i64 = zext i1 %eq to i64, !dbg !144
  %cond = trunc i64 %eq.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

match.next:                                       ; preds = %entry
  %tag.val53 = call i64 @TokenKind.KwOr(), !dbg !146
  %match.cmp54 = icmp eq i64 %tag, %tag.val53, !dbg !146
  br i1 %match.cmp54, label %match.arm52, label %match.next55, !dbg !146

then:                                             ; preds = %match.arm
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !147
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !147
  %call12 = call i64 @codegen_target_ty_size(ptr %a.ptr11), !dbg !147
  %call13 = call i64 @LLVMConstInt(i64 %call12, i64 0, i64 0), !dbg !147
  ret i64 %call13, !dbg !147

else:                                             ; preds = %match.arm
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !148
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !148
  %fget16 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr15), !dbg !148
  %call17 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call, i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !148
  %lhs_i1 = alloca i64, align 8, !dbg !148
  store i64 %call17, ptr %lhs_i1, align 8, !dbg !148
    #dbg_declare(ptr %lhs_i1, !72, !DIExpression(), !149)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !150
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !150
  %fget20 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr19), !dbg !150
  %fn_val = alloca i64, align 8, !dbg !150
  store i64 %fget20, ptr %fn_val, align 8, !dbg !150
    #dbg_declare(ptr %fn_val, !73, !DIExpression(), !151)
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !152
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !152
  %fget23 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr22), !dbg !152
  %call24 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget23, i64 %fget20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !152
  %rhs_bb = alloca i64, align 8, !dbg !152
  store i64 %call24, ptr %rhs_bb, align 8, !dbg !152
    #dbg_declare(ptr %rhs_bb, !74, !DIExpression(), !153)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !154
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !154
  %fget27 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr26), !dbg !154
  %call28 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget27, i64 %fget20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !154
  %merge_bb = alloca i64, align 8, !dbg !154
  store i64 %call28, ptr %merge_bb, align 8, !dbg !154
    #dbg_declare(ptr %merge_bb, !75, !DIExpression(), !155)
  %call29 = call i64 @LLVMBuildCondBr(i64 %fget, i64 %call17, i64 %call24, i64 %call28), !dbg !154
  %call30 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !156
  %lhs_bb = alloca i64, align 8, !dbg !156
  store i64 %call30, ptr %lhs_bb, align 8, !dbg !156
    #dbg_declare(ptr %lhs_bb, !76, !DIExpression(), !157)
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call24), !dbg !156
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !158
  %e32 = load i64, ptr %e, align 8, !dbg !158
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !158
  %fget34 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr33), !dbg !158
  %a.ptr35 = inttoptr i64 %ctx31 to ptr, !dbg !158
  %a.ptr36 = inttoptr i64 %fget34 to ptr, !dbg !158
  %call37 = call i64 @codegen_expr(ptr %a.ptr35, ptr %a.ptr36), !dbg !158
  %rhs = alloca i64, align 8, !dbg !158
  store i64 %call37, ptr %rhs, align 8, !dbg !158
    #dbg_declare(ptr %rhs, !77, !DIExpression(), !159)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !160
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !160
  %fget40 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr39), !dbg !160
  %call41 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call37, i64 %fget40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !160
  %rhs_i1 = alloca i64, align 8, !dbg !160
  store i64 %call41, ptr %rhs_i1, align 8, !dbg !160
    #dbg_declare(ptr %rhs_i1, !78, !DIExpression(), !161)
  %call42 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !162
  %rhs_exit = alloca i64, align 8, !dbg !162
  store i64 %call42, ptr %rhs_exit, align 8, !dbg !162
    #dbg_declare(ptr %rhs_exit, !79, !DIExpression(), !163)
  %call43 = call i64 @LLVMBuildBr(i64 %fget, i64 %call28), !dbg !162
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call28), !dbg !162
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !164
  %a.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !164
  %call46 = call i64 @codegen_target_ty_size(ptr %a.ptr45), !dbg !164
  %call47 = call i64 @LLVMBuildPhi(i64 %fget, i64 %call46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !164
  %phi = alloca i64, align 8, !dbg !164
  store i64 %call47, ptr %phi, align 8, !dbg !164
    #dbg_declare(ptr %phi, !80, !DIExpression(), !165)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !164
  %a.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !164
  %call50 = call i64 @codegen_target_ty_size(ptr %a.ptr49), !dbg !164
  %call51 = call i64 @LLVMConstInt(i64 %call50, i64 0, i64 0), !dbg !164
  call void @vela_phi_add_incoming2(i64 %call47, i64 %call51, i64 %call30, i64 %call37, i64 %call42), !dbg !164
  ret i64 %call47, !dbg !146

match.arm52:                                      ; preds = %match.next
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !166
  %e57 = load i64, ptr %e, align 8, !dbg !166
  %xm.ptr58 = inttoptr i64 %e57 to ptr, !dbg !166
  %fget59 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr58), !dbg !166
  %a.ptr60 = inttoptr i64 %ctx56 to ptr, !dbg !166
  %a.ptr61 = inttoptr i64 %fget59 to ptr, !dbg !166
  %call62 = call i64 @codegen_expr(ptr %a.ptr60, ptr %a.ptr61), !dbg !166
  %lhs63 = alloca i64, align 8, !dbg !166
  store i64 %call62, ptr %lhs63, align 8, !dbg !166
    #dbg_declare(ptr %lhs63, !81, !DIExpression(), !167)
  %eq64 = icmp eq i64 %call62, 0, !dbg !166
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !166
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !166
  br i1 %cond66, label %then67, label %else68, !dbg !166

match.next55:                                     ; preds = %match.next
  br label %match.arm116, !dbg !139

then67:                                           ; preds = %match.arm52
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !168
  %a.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !168
  %call72 = call i64 @codegen_target_ty_size(ptr %a.ptr71), !dbg !168
  %call73 = call i64 @LLVMConstInt(i64 %call72, i64 0, i64 0), !dbg !168
  ret i64 %call73, !dbg !168

else68:                                           ; preds = %match.arm52
  br label %merge69, !dbg !168

merge69:                                          ; preds = %else68
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !169
  %fget76 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr75), !dbg !169
  %call77 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %call62, i64 %fget76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !169
  %lhs_i178 = alloca i64, align 8, !dbg !169
  store i64 %call77, ptr %lhs_i178, align 8, !dbg !169
    #dbg_declare(ptr %lhs_i178, !82, !DIExpression(), !170)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !171
  %fget81 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr80), !dbg !171
  %fn_val82 = alloca i64, align 8, !dbg !171
  store i64 %fget81, ptr %fn_val82, align 8, !dbg !171
    #dbg_declare(ptr %fn_val82, !83, !DIExpression(), !172)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !173
  %fget85 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr84), !dbg !173
  %call86 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget85, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %rhs_bb87 = alloca i64, align 8, !dbg !173
  store i64 %call86, ptr %rhs_bb87, align 8, !dbg !173
    #dbg_declare(ptr %rhs_bb87, !84, !DIExpression(), !174)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !175
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !175
  %fget90 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr89), !dbg !175
  %call91 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget90, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !175
  %merge_bb92 = alloca i64, align 8, !dbg !175
  store i64 %call91, ptr %merge_bb92, align 8, !dbg !175
    #dbg_declare(ptr %merge_bb92, !85, !DIExpression(), !176)
  %call93 = call i64 @LLVMBuildCondBr(i64 %fget, i64 %call77, i64 %call91, i64 %call86), !dbg !175
  %call94 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !177
  %lhs_bb95 = alloca i64, align 8, !dbg !177
  store i64 %call94, ptr %lhs_bb95, align 8, !dbg !177
    #dbg_declare(ptr %lhs_bb95, !86, !DIExpression(), !178)
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call86), !dbg !177
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !179
  %e97 = load i64, ptr %e, align 8, !dbg !179
  %xm.ptr98 = inttoptr i64 %e97 to ptr, !dbg !179
  %fget99 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr98), !dbg !179
  %a.ptr100 = inttoptr i64 %ctx96 to ptr, !dbg !179
  %a.ptr101 = inttoptr i64 %fget99 to ptr, !dbg !179
  %call102 = call i64 @codegen_expr(ptr %a.ptr100, ptr %a.ptr101), !dbg !179
  %rhs103 = alloca i64, align 8, !dbg !179
  store i64 %call102, ptr %rhs103, align 8, !dbg !179
    #dbg_declare(ptr %rhs103, !87, !DIExpression(), !180)
  %call104 = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !181
  %rhs_exit105 = alloca i64, align 8, !dbg !181
  store i64 %call104, ptr %rhs_exit105, align 8, !dbg !181
    #dbg_declare(ptr %rhs_exit105, !88, !DIExpression(), !182)
  %call106 = call i64 @LLVMBuildBr(i64 %fget, i64 %call91), !dbg !181
  call void @LLVMPositionBuilderAtEnd(i64 %fget, i64 %call91), !dbg !181
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !183
  %a.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !183
  %call109 = call i64 @codegen_target_ty_size(ptr %a.ptr108), !dbg !183
  %call110 = call i64 @LLVMBuildPhi(i64 %fget, i64 %call109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !183
  %phi111 = alloca i64, align 8, !dbg !183
  store i64 %call110, ptr %phi111, align 8, !dbg !183
    #dbg_declare(ptr %phi111, !89, !DIExpression(), !184)
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !183
  %a.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !183
  %call114 = call i64 @codegen_target_ty_size(ptr %a.ptr113), !dbg !183
  %call115 = call i64 @LLVMConstInt(i64 %call114, i64 1, i64 0), !dbg !183
  call void @vela_phi_add_incoming2(i64 %call110, i64 %call115, i64 %call94, i64 %call102, i64 %call104), !dbg !183
  ret i64 %call110, !dbg !139

match.arm116:                                     ; preds = %match.next55
  br label %match.end, !dbg !139

then136:                                          ; preds = %match.end
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !185
  %a.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !185
  %call141 = call i64 @codegen_target_ty_size(ptr %a.ptr140), !dbg !185
  %call142 = call i64 @LLVMConstInt(i64 %call141, i64 0, i64 0), !dbg !185
  ret i64 %call142, !dbg !185

else137:                                          ; preds = %match.end
  br label %merge138, !dbg !185

merge138:                                         ; preds = %else137
  %eq143 = icmp eq i64 %call131, 0, !dbg !185
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !185
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !185
  br i1 %cond145, label %then146, label %else147, !dbg !185

then146:                                          ; preds = %merge138
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !186
  %a.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !186
  %call151 = call i64 @codegen_target_ty_size(ptr %a.ptr150), !dbg !186
  %call152 = call i64 @LLVMConstInt(i64 %call151, i64 0, i64 0), !dbg !186
  ret i64 %call152, !dbg !186

else147:                                          ; preds = %merge138
  br label %merge148, !dbg !186

merge148:                                         ; preds = %else147
  %e153 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr154 = inttoptr i64 %e153 to ptr, !dbg !186
  %fget155 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr154), !dbg !186
  %match.res156 = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res156, align 8, !dbg !186
  %tag157 = and i64 %fget155, 255, !dbg !186
  %tag.val160 = call i64 @TokenKind.Plus(), !dbg !186
  %match.cmp161 = icmp eq i64 %tag157, %tag.val160, !dbg !186
  br i1 %match.cmp161, label %match.arm159, label %match.next162, !dbg !186

match.end158:                                     ; No predecessors!
  %match.val833 = load i64, ptr %match.res156, align 8, !dbg !187
  %ctx834 = load i64, ptr %ctx, align 8, !dbg !188
  %a.ptr835 = inttoptr i64 %ctx834 to ptr, !dbg !188
  %call836 = call i64 @codegen_target_ty_size(ptr %a.ptr835), !dbg !188
  %call837 = call i64 @LLVMConstInt(i64 %call836, i64 0, i64 0), !dbg !188
  ret i64 %call837, !dbg !188

match.arm159:                                     ; preds = %merge148
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !186
  %e164 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr165 = inttoptr i64 %e164 to ptr, !dbg !186
  %fget166 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr165), !dbg !186
  %a.ptr167 = inttoptr i64 %ctx163 to ptr, !dbg !186
  %a.ptr168 = inttoptr i64 %fget166 to ptr, !dbg !186
  %call169 = call i1 @expr_is_string(ptr %a.ptr167, ptr %a.ptr168), !dbg !186
  %p.nat = zext i1 %call169 to i64, !dbg !186
  %or.l = trunc i64 %p.nat to i1, !dbg !186
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !186

match.next162:                                    ; preds = %merge148
  %tag.val213 = call i64 @TokenKind.Minus(), !dbg !189
  %match.cmp214 = icmp eq i64 %tag157, %tag.val213, !dbg !189
  br i1 %match.cmp214, label %match.arm212, label %match.next215, !dbg !189

or.rhs:                                           ; preds = %match.arm159
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !186
  %e171 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr172 = inttoptr i64 %e171 to ptr, !dbg !186
  %fget173 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr172), !dbg !186
  %a.ptr174 = inttoptr i64 %ctx170 to ptr, !dbg !186
  %a.ptr175 = inttoptr i64 %fget173 to ptr, !dbg !186
  %call176 = call i1 @expr_is_string(ptr %a.ptr174, ptr %a.ptr175), !dbg !186
  %p.nat177 = zext i1 %call176 to i64, !dbg !186
  br label %or.merge, !dbg !186

or.merge:                                         ; preds = %or.rhs, %match.arm159
  %or = phi i64 [ 1, %match.arm159 ], [ %p.nat177, %or.rhs ], !dbg !186
  %cond178 = trunc i64 %or to i1, !dbg !186
  br i1 %cond178, label %then179, label %else180, !dbg !186

then179:                                          ; preds = %or.merge
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !190
  %call183 = call i64 @interp_concat(i64 %ctx182, i64 %call123, i64 %call131), !dbg !190
  ret i64 %call183, !dbg !190

else180:                                          ; preds = %or.merge
  br label %merge181, !dbg !190

merge181:                                         ; preds = %else180
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !190
  %e185 = load i64, ptr %e, align 8, !dbg !190
  %xm.ptr186 = inttoptr i64 %e185 to ptr, !dbg !190
  %fget187 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr186), !dbg !190
  %a.ptr188 = inttoptr i64 %ctx184 to ptr, !dbg !190
  %a.ptr189 = inttoptr i64 %fget187 to ptr, !dbg !190
  %call190 = call i1 @expr_is_float(ptr %a.ptr188, ptr %a.ptr189), !dbg !190
  %p.nat191 = zext i1 %call190 to i64, !dbg !190
  %or.l192 = trunc i64 %p.nat191 to i1, !dbg !190
  br i1 %or.l192, label %or.merge194, label %or.rhs193, !dbg !190

or.rhs193:                                        ; preds = %merge181
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !190
  %e196 = load i64, ptr %e, align 8, !dbg !190
  %xm.ptr197 = inttoptr i64 %e196 to ptr, !dbg !190
  %fget198 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr197), !dbg !190
  %a.ptr199 = inttoptr i64 %ctx195 to ptr, !dbg !190
  %a.ptr200 = inttoptr i64 %fget198 to ptr, !dbg !190
  %call201 = call i1 @expr_is_float(ptr %a.ptr199, ptr %a.ptr200), !dbg !190
  %p.nat202 = zext i1 %call201 to i64, !dbg !190
  br label %or.merge194, !dbg !190

or.merge194:                                      ; preds = %or.rhs193, %merge181
  %or203 = phi i64 [ 1, %merge181 ], [ %p.nat202, %or.rhs193 ], !dbg !190
  %cond204 = trunc i64 %or203 to i1, !dbg !190
  br i1 %cond204, label %then205, label %else206, !dbg !190

then205:                                          ; preds = %or.merge194
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !191
  %a.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !191
  %call210 = call i64 @float_binop(ptr %a.ptr209, i64 %call123, i64 %call131, i64 0), !dbg !191
  ret i64 %call210, !dbg !191

else206:                                          ; preds = %or.merge194
  br label %merge207, !dbg !191

merge207:                                         ; preds = %else206
  %call211 = call i64 @LLVMBuildAdd(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !189
  ret i64 %call211, !dbg !189

match.arm212:                                     ; preds = %match.next162
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !189
  %e217 = load i64, ptr %e, align 8, !dbg !189
  %xm.ptr218 = inttoptr i64 %e217 to ptr, !dbg !189
  %fget219 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr218), !dbg !189
  %a.ptr220 = inttoptr i64 %ctx216 to ptr, !dbg !189
  %a.ptr221 = inttoptr i64 %fget219 to ptr, !dbg !189
  %call222 = call i1 @expr_is_float(ptr %a.ptr220, ptr %a.ptr221), !dbg !189
  %p.nat223 = zext i1 %call222 to i64, !dbg !189
  %or.l224 = trunc i64 %p.nat223 to i1, !dbg !189
  br i1 %or.l224, label %or.merge226, label %or.rhs225, !dbg !189

match.next215:                                    ; preds = %match.next162
  %tag.val245 = call i64 @TokenKind.Star(), !dbg !192
  %match.cmp246 = icmp eq i64 %tag157, %tag.val245, !dbg !192
  br i1 %match.cmp246, label %match.arm244, label %match.next247, !dbg !192

or.rhs225:                                        ; preds = %match.arm212
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !189
  %e228 = load i64, ptr %e, align 8, !dbg !189
  %xm.ptr229 = inttoptr i64 %e228 to ptr, !dbg !189
  %fget230 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr229), !dbg !189
  %a.ptr231 = inttoptr i64 %ctx227 to ptr, !dbg !189
  %a.ptr232 = inttoptr i64 %fget230 to ptr, !dbg !189
  %call233 = call i1 @expr_is_float(ptr %a.ptr231, ptr %a.ptr232), !dbg !189
  %p.nat234 = zext i1 %call233 to i64, !dbg !189
  br label %or.merge226, !dbg !189

or.merge226:                                      ; preds = %or.rhs225, %match.arm212
  %or235 = phi i64 [ 1, %match.arm212 ], [ %p.nat234, %or.rhs225 ], !dbg !189
  %cond236 = trunc i64 %or235 to i1, !dbg !189
  br i1 %cond236, label %then237, label %else238, !dbg !189

then237:                                          ; preds = %or.merge226
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !193
  %a.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !193
  %call242 = call i64 @float_binop(ptr %a.ptr241, i64 %call123, i64 %call131, i64 1), !dbg !193
  ret i64 %call242, !dbg !193

else238:                                          ; preds = %or.merge226
  br label %merge239, !dbg !193

merge239:                                         ; preds = %else238
  %call243 = call i64 @LLVMBuildSub(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !192
  ret i64 %call243, !dbg !192

match.arm244:                                     ; preds = %match.next215
  %ctx248 = load i64, ptr %ctx, align 8, !dbg !192
  %e249 = load i64, ptr %e, align 8, !dbg !192
  %xm.ptr250 = inttoptr i64 %e249 to ptr, !dbg !192
  %fget251 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr250), !dbg !192
  %a.ptr252 = inttoptr i64 %ctx248 to ptr, !dbg !192
  %a.ptr253 = inttoptr i64 %fget251 to ptr, !dbg !192
  %call254 = call i1 @expr_is_float(ptr %a.ptr252, ptr %a.ptr253), !dbg !192
  %p.nat255 = zext i1 %call254 to i64, !dbg !192
  %or.l256 = trunc i64 %p.nat255 to i1, !dbg !192
  br i1 %or.l256, label %or.merge258, label %or.rhs257, !dbg !192

match.next247:                                    ; preds = %match.next215
  %tag.val277 = call i64 @TokenKind.Slash(), !dbg !194
  %match.cmp278 = icmp eq i64 %tag157, %tag.val277, !dbg !194
  br i1 %match.cmp278, label %match.arm276, label %match.next279, !dbg !194

or.rhs257:                                        ; preds = %match.arm244
  %ctx259 = load i64, ptr %ctx, align 8, !dbg !192
  %e260 = load i64, ptr %e, align 8, !dbg !192
  %xm.ptr261 = inttoptr i64 %e260 to ptr, !dbg !192
  %fget262 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr261), !dbg !192
  %a.ptr263 = inttoptr i64 %ctx259 to ptr, !dbg !192
  %a.ptr264 = inttoptr i64 %fget262 to ptr, !dbg !192
  %call265 = call i1 @expr_is_float(ptr %a.ptr263, ptr %a.ptr264), !dbg !192
  %p.nat266 = zext i1 %call265 to i64, !dbg !192
  br label %or.merge258, !dbg !192

or.merge258:                                      ; preds = %or.rhs257, %match.arm244
  %or267 = phi i64 [ 1, %match.arm244 ], [ %p.nat266, %or.rhs257 ], !dbg !192
  %cond268 = trunc i64 %or267 to i1, !dbg !192
  br i1 %cond268, label %then269, label %else270, !dbg !192

then269:                                          ; preds = %or.merge258
  %ctx272 = load i64, ptr %ctx, align 8, !dbg !195
  %a.ptr273 = inttoptr i64 %ctx272 to ptr, !dbg !195
  %call274 = call i64 @float_binop(ptr %a.ptr273, i64 %call123, i64 %call131, i64 2), !dbg !195
  ret i64 %call274, !dbg !195

else270:                                          ; preds = %or.merge258
  br label %merge271, !dbg !195

merge271:                                         ; preds = %else270
  %call275 = call i64 @LLVMBuildMul(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !194
  ret i64 %call275, !dbg !194

match.arm276:                                     ; preds = %match.next247
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !194
  %e281 = load i64, ptr %e, align 8, !dbg !194
  %xm.ptr282 = inttoptr i64 %e281 to ptr, !dbg !194
  %fget283 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr282), !dbg !194
  %a.ptr284 = inttoptr i64 %ctx280 to ptr, !dbg !194
  %a.ptr285 = inttoptr i64 %fget283 to ptr, !dbg !194
  %call286 = call i1 @expr_is_float(ptr %a.ptr284, ptr %a.ptr285), !dbg !194
  %p.nat287 = zext i1 %call286 to i64, !dbg !194
  %or.l288 = trunc i64 %p.nat287 to i1, !dbg !194
  br i1 %or.l288, label %or.merge290, label %or.rhs289, !dbg !194

match.next279:                                    ; preds = %match.next247
  %tag.val309 = call i64 @TokenKind.Percent(), !dbg !196
  %match.cmp310 = icmp eq i64 %tag157, %tag.val309, !dbg !196
  br i1 %match.cmp310, label %match.arm308, label %match.next311, !dbg !196

or.rhs289:                                        ; preds = %match.arm276
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !194
  %e292 = load i64, ptr %e, align 8, !dbg !194
  %xm.ptr293 = inttoptr i64 %e292 to ptr, !dbg !194
  %fget294 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr293), !dbg !194
  %a.ptr295 = inttoptr i64 %ctx291 to ptr, !dbg !194
  %a.ptr296 = inttoptr i64 %fget294 to ptr, !dbg !194
  %call297 = call i1 @expr_is_float(ptr %a.ptr295, ptr %a.ptr296), !dbg !194
  %p.nat298 = zext i1 %call297 to i64, !dbg !194
  br label %or.merge290, !dbg !194

or.merge290:                                      ; preds = %or.rhs289, %match.arm276
  %or299 = phi i64 [ 1, %match.arm276 ], [ %p.nat298, %or.rhs289 ], !dbg !194
  %cond300 = trunc i64 %or299 to i1, !dbg !194
  br i1 %cond300, label %then301, label %else302, !dbg !194

then301:                                          ; preds = %or.merge290
  %ctx304 = load i64, ptr %ctx, align 8, !dbg !197
  %a.ptr305 = inttoptr i64 %ctx304 to ptr, !dbg !197
  %call306 = call i64 @float_binop(ptr %a.ptr305, i64 %call123, i64 %call131, i64 3), !dbg !197
  ret i64 %call306, !dbg !197

else302:                                          ; preds = %or.merge290
  br label %merge303, !dbg !197

merge303:                                         ; preds = %else302
  %call307 = call i64 @LLVMBuildSDiv(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !196
  ret i64 %call307, !dbg !196

match.arm308:                                     ; preds = %match.next279
  %call312 = call i64 @LLVMBuildSRem(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !198
  ret i64 %call312, !dbg !198

match.next311:                                    ; preds = %match.next279
  %tag.val314 = call i64 @TokenKind.Amp(), !dbg !198
  %match.cmp315 = icmp eq i64 %tag157, %tag.val314, !dbg !198
  br i1 %match.cmp315, label %match.arm313, label %match.next316, !dbg !198

match.arm313:                                     ; preds = %match.next311
  %call317 = call i64 @LLVMBuildAnd(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !199
  ret i64 %call317, !dbg !199

match.next316:                                    ; preds = %match.next311
  %tag.val319 = call i64 @TokenKind.Pipe(), !dbg !199
  %match.cmp320 = icmp eq i64 %tag157, %tag.val319, !dbg !199
  br i1 %match.cmp320, label %match.arm318, label %match.next321, !dbg !199

match.arm318:                                     ; preds = %match.next316
  %call322 = call i64 @LLVMBuildOr(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !200
  ret i64 %call322, !dbg !200

match.next321:                                    ; preds = %match.next316
  %tag.val324 = call i64 @TokenKind.Caret(), !dbg !200
  %match.cmp325 = icmp eq i64 %tag157, %tag.val324, !dbg !200
  br i1 %match.cmp325, label %match.arm323, label %match.next326, !dbg !200

match.arm323:                                     ; preds = %match.next321
  %call327 = call i64 @LLVMBuildXor(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !201
  ret i64 %call327, !dbg !201

match.next326:                                    ; preds = %match.next321
  %tag.val329 = call i64 @TokenKind.Shl(), !dbg !201
  %match.cmp330 = icmp eq i64 %tag157, %tag.val329, !dbg !201
  br i1 %match.cmp330, label %match.arm328, label %match.next331, !dbg !201

match.arm328:                                     ; preds = %match.next326
  %call332 = call i64 @LLVMBuildShl(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !202
  ret i64 %call332, !dbg !202

match.next331:                                    ; preds = %match.next326
  %tag.val334 = call i64 @TokenKind.Shr(), !dbg !202
  %match.cmp335 = icmp eq i64 %tag157, %tag.val334, !dbg !202
  br i1 %match.cmp335, label %match.arm333, label %match.next336, !dbg !202

match.arm333:                                     ; preds = %match.next331
  %call337 = call i64 @LLVMBuildAShr(i64 %fget, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !203
  ret i64 %call337, !dbg !203

match.next336:                                    ; preds = %match.next331
  %tag.val339 = call i64 @TokenKind.Eq(), !dbg !203
  %match.cmp340 = icmp eq i64 %tag157, %tag.val339, !dbg !203
  br i1 %match.cmp340, label %match.arm338, label %match.next341, !dbg !203

match.arm338:                                     ; preds = %match.next336
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !203
  %e343 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr344 = inttoptr i64 %e343 to ptr, !dbg !203
  %fget345 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr344), !dbg !203
  %a.ptr346 = inttoptr i64 %ctx342 to ptr, !dbg !203
  %a.ptr347 = inttoptr i64 %fget345 to ptr, !dbg !203
  %call348 = call i1 @expr_is_string(ptr %a.ptr346, ptr %a.ptr347), !dbg !203
  %p.nat349 = zext i1 %call348 to i64, !dbg !203
  %cond350 = trunc i64 %p.nat349 to i1, !dbg !203
  br i1 %cond350, label %then351, label %else352, !dbg !203

match.next341:                                    ; preds = %match.next336
  %tag.val485 = call i64 @TokenKind.NotEq(), !dbg !204
  %match.cmp486 = icmp eq i64 %tag157, %tag.val485, !dbg !204
  br i1 %match.cmp486, label %match.arm484, label %match.next487, !dbg !204

then351:                                          ; preds = %match.arm338
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !205
  %call355 = call i64 @get_or_declare_fn(i64 %ctx354, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 2), !dbg !205
  %seq_fn = alloca i64, align 8, !dbg !205
  store i64 %call355, ptr %seq_fn, align 8, !dbg !205
    #dbg_declare(ptr %seq_fn, !92, !DIExpression(), !206)
  %seq_args = alloca i64, align 8, !dbg !207
  %call356 = call i64 @List.new(), !dbg !207
  store i64 %call356, ptr %seq_args, align 8, !dbg !207
    #dbg_declare(ptr %seq_args, !93, !DIExpression(), !208)
  %seq_args357 = load i64, ptr %seq_args, align 8, !dbg !207
  %call358 = call i64 @List.push(i64 %seq_args357, i64 %call123), !dbg !207
  %seq_args359 = load i64, ptr %seq_args, align 8, !dbg !207
  %call360 = call i64 @List.push(i64 %seq_args359, i64 %call131), !dbg !207
  %call361 = call i64 @abi_is_typed(), !dbg !207
  %ne = icmp ne i64 %call361, 0, !dbg !207
  %ne.i64 = zext i1 %ne to i64, !dbg !207
  %cond362 = trunc i64 %ne.i64 to i1, !dbg !207
  br i1 %cond362, label %then363, label %else364, !dbg !207

else352:                                          ; preds = %match.arm338
  br label %merge353, !dbg !209

merge353:                                         ; preds = %else352
  %ctx394 = load i64, ptr %ctx, align 8, !dbg !209
  %e395 = load i64, ptr %e, align 8, !dbg !209
  %xm.ptr396 = inttoptr i64 %e395 to ptr, !dbg !209
  %fget397 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr396), !dbg !209
  %a.ptr398 = inttoptr i64 %ctx394 to ptr, !dbg !209
  %a.ptr399 = inttoptr i64 %fget397 to ptr, !dbg !209
  %call400 = call i1 @expr_is_string(ptr %a.ptr398, ptr %a.ptr399), !dbg !209
  %p.nat401 = zext i1 %call400 to i64, !dbg !209
  %cond402 = trunc i64 %p.nat401 to i1, !dbg !209
  br i1 %cond402, label %then403, label %else404, !dbg !209

then363:                                          ; preds = %then351
  %seq_ptypes = alloca i64, align 8, !dbg !210
  %call366 = call i64 @List.new(), !dbg !210
  store i64 %call366, ptr %seq_ptypes, align 8, !dbg !210
    #dbg_declare(ptr %seq_ptypes, !94, !DIExpression(), !211)
  %seq_ptypes367 = load i64, ptr %seq_ptypes, align 8, !dbg !210
  %ctx368 = load i64, ptr %ctx, align 8, !dbg !210
  %xm.ptr369 = inttoptr i64 %ctx368 to ptr, !dbg !210
  %fget370 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr369), !dbg !210
  %call371 = call i64 @List.push(i64 %seq_ptypes367, i64 %fget370), !dbg !210
  %seq_ptypes372 = load i64, ptr %seq_ptypes, align 8, !dbg !210
  %ctx373 = load i64, ptr %ctx, align 8, !dbg !210
  %xm.ptr374 = inttoptr i64 %ctx373 to ptr, !dbg !210
  %fget375 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr374), !dbg !210
  %call376 = call i64 @List.push(i64 %seq_ptypes372, i64 %fget375), !dbg !210
  %ctx377 = load i64, ptr %ctx, align 8, !dbg !212
  %a.ptr378 = inttoptr i64 %ctx377 to ptr, !dbg !212
  %call379 = call i64 @codegen_target_ty_size(ptr %a.ptr378), !dbg !212
  %seq_ptypes380 = load i64, ptr %seq_ptypes, align 8, !dbg !212
  %call381 = call i64 @vela_make_fn_type_typed(i64 %call379, i64 %seq_ptypes380, i64 0), !dbg !212
  %seq_ty = alloca i64, align 8, !dbg !212
  store i64 %call381, ptr %seq_ty, align 8, !dbg !212
    #dbg_declare(ptr %seq_ty, !95, !DIExpression(), !213)
  %seq_args382 = load i64, ptr %seq_args, align 8, !dbg !214
  %call383 = call i64 @vela_build_call(i64 %fget, i64 %call381, i64 %call355, i64 %seq_args382, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !214
  ret i64 %call383, !dbg !214

else364:                                          ; preds = %then351
  br label %merge365, !dbg !214

merge365:                                         ; preds = %else364
  %ctx384 = load i64, ptr %ctx, align 8, !dbg !215
  %a.ptr385 = inttoptr i64 %ctx384 to ptr, !dbg !215
  %call386 = call i64 @codegen_target_ty_size(ptr %a.ptr385), !dbg !215
  %ctx387 = load i64, ptr %ctx, align 8, !dbg !215
  %a.ptr388 = inttoptr i64 %ctx387 to ptr, !dbg !215
  %call389 = call i64 @codegen_target_ty_size(ptr %a.ptr388), !dbg !215
  %call390 = call i64 @vela_make_fn_type_i64(i64 %call386, i64 %call389, i64 2, i64 0), !dbg !215
  %seq_ty391 = alloca i64, align 8, !dbg !215
  store i64 %call390, ptr %seq_ty391, align 8, !dbg !215
    #dbg_declare(ptr %seq_ty391, !96, !DIExpression(), !216)
  %seq_args392 = load i64, ptr %seq_args, align 8, !dbg !209
  %call393 = call i64 @vela_build_call(i64 %fget, i64 %call390, i64 %call355, i64 %seq_args392, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !209
  ret i64 %call393, !dbg !209

then403:                                          ; preds = %merge353
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !217
  %call407 = call i64 @get_or_declare_fn(i64 %ctx406, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 2), !dbg !217
  %seq_fn408 = alloca i64, align 8, !dbg !217
  store i64 %call407, ptr %seq_fn408, align 8, !dbg !217
    #dbg_declare(ptr %seq_fn408, !97, !DIExpression(), !218)
  %seq_args409 = alloca i64, align 8, !dbg !219
  %call410 = call i64 @List.new(), !dbg !219
  store i64 %call410, ptr %seq_args409, align 8, !dbg !219
    #dbg_declare(ptr %seq_args409, !98, !DIExpression(), !220)
  %seq_args411 = load i64, ptr %seq_args409, align 8, !dbg !219
  %call412 = call i64 @List.push(i64 %seq_args411, i64 %call123), !dbg !219
  %seq_args413 = load i64, ptr %seq_args409, align 8, !dbg !219
  %call414 = call i64 @List.push(i64 %seq_args413, i64 %call131), !dbg !219
  %call415 = call i64 @abi_is_typed(), !dbg !219
  %ne416 = icmp ne i64 %call415, 0, !dbg !219
  %ne.i64417 = zext i1 %ne416 to i64, !dbg !219
  %cond418 = trunc i64 %ne.i64417 to i1, !dbg !219
  br i1 %cond418, label %then419, label %else420, !dbg !219

else404:                                          ; preds = %merge353
  br label %merge405, !dbg !221

merge405:                                         ; preds = %else404
  %ctx452 = load i64, ptr %ctx, align 8, !dbg !221
  %e453 = load i64, ptr %e, align 8, !dbg !221
  %xm.ptr454 = inttoptr i64 %e453 to ptr, !dbg !221
  %fget455 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr454), !dbg !221
  %a.ptr456 = inttoptr i64 %ctx452 to ptr, !dbg !221
  %a.ptr457 = inttoptr i64 %fget455 to ptr, !dbg !221
  %call458 = call i1 @expr_is_float(ptr %a.ptr456, ptr %a.ptr457), !dbg !221
  %p.nat459 = zext i1 %call458 to i64, !dbg !221
  %or.l460 = trunc i64 %p.nat459 to i1, !dbg !221
  br i1 %or.l460, label %or.merge462, label %or.rhs461, !dbg !221

then419:                                          ; preds = %then403
  %seq_ptypes422 = alloca i64, align 8, !dbg !222
  %call423 = call i64 @List.new(), !dbg !222
  store i64 %call423, ptr %seq_ptypes422, align 8, !dbg !222
    #dbg_declare(ptr %seq_ptypes422, !99, !DIExpression(), !223)
  %seq_ptypes424 = load i64, ptr %seq_ptypes422, align 8, !dbg !222
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !222
  %xm.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !222
  %fget427 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr426), !dbg !222
  %call428 = call i64 @List.push(i64 %seq_ptypes424, i64 %fget427), !dbg !222
  %seq_ptypes429 = load i64, ptr %seq_ptypes422, align 8, !dbg !222
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !222
  %xm.ptr431 = inttoptr i64 %ctx430 to ptr, !dbg !222
  %fget432 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr431), !dbg !222
  %call433 = call i64 @List.push(i64 %seq_ptypes429, i64 %fget432), !dbg !222
  %ctx434 = load i64, ptr %ctx, align 8, !dbg !224
  %a.ptr435 = inttoptr i64 %ctx434 to ptr, !dbg !224
  %call436 = call i64 @codegen_target_ty_size(ptr %a.ptr435), !dbg !224
  %seq_ptypes437 = load i64, ptr %seq_ptypes422, align 8, !dbg !224
  %call438 = call i64 @vela_make_fn_type_typed(i64 %call436, i64 %seq_ptypes437, i64 0), !dbg !224
  %seq_ty439 = alloca i64, align 8, !dbg !224
  store i64 %call438, ptr %seq_ty439, align 8, !dbg !224
    #dbg_declare(ptr %seq_ty439, !100, !DIExpression(), !225)
  %seq_args440 = load i64, ptr %seq_args409, align 8, !dbg !226
  %call441 = call i64 @vela_build_call(i64 %fget, i64 %call438, i64 %call407, i64 %seq_args440, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !226
  ret i64 %call441, !dbg !226

else420:                                          ; preds = %then403
  br label %merge421, !dbg !226

merge421:                                         ; preds = %else420
  %ctx442 = load i64, ptr %ctx, align 8, !dbg !227
  %a.ptr443 = inttoptr i64 %ctx442 to ptr, !dbg !227
  %call444 = call i64 @codegen_target_ty_size(ptr %a.ptr443), !dbg !227
  %ctx445 = load i64, ptr %ctx, align 8, !dbg !227
  %a.ptr446 = inttoptr i64 %ctx445 to ptr, !dbg !227
  %call447 = call i64 @codegen_target_ty_size(ptr %a.ptr446), !dbg !227
  %call448 = call i64 @vela_make_fn_type_i64(i64 %call444, i64 %call447, i64 2, i64 0), !dbg !227
  %seq_ty449 = alloca i64, align 8, !dbg !227
  store i64 %call448, ptr %seq_ty449, align 8, !dbg !227
    #dbg_declare(ptr %seq_ty449, !101, !DIExpression(), !228)
  %seq_args450 = load i64, ptr %seq_args409, align 8, !dbg !221
  %call451 = call i64 @vela_build_call(i64 %fget, i64 %call448, i64 %call407, i64 %seq_args450, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !221
  ret i64 %call451, !dbg !221

or.rhs461:                                        ; preds = %merge405
  %ctx463 = load i64, ptr %ctx, align 8, !dbg !221
  %e464 = load i64, ptr %e, align 8, !dbg !221
  %xm.ptr465 = inttoptr i64 %e464 to ptr, !dbg !221
  %fget466 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr465), !dbg !221
  %a.ptr467 = inttoptr i64 %ctx463 to ptr, !dbg !221
  %a.ptr468 = inttoptr i64 %fget466 to ptr, !dbg !221
  %call469 = call i1 @expr_is_float(ptr %a.ptr467, ptr %a.ptr468), !dbg !221
  %p.nat470 = zext i1 %call469 to i64, !dbg !221
  br label %or.merge462, !dbg !221

or.merge462:                                      ; preds = %or.rhs461, %merge405
  %or471 = phi i64 [ 1, %merge405 ], [ %p.nat470, %or.rhs461 ], !dbg !221
  %cond472 = trunc i64 %or471 to i1, !dbg !221
  br i1 %cond472, label %then473, label %else474, !dbg !221

then473:                                          ; preds = %or.merge462
  %ctx476 = load i64, ptr %ctx, align 8, !dbg !229
  %a.ptr477 = inttoptr i64 %ctx476 to ptr, !dbg !229
  %call478 = call i64 @float_cmp(ptr %a.ptr477, i64 %call123, i64 %call131, i64 1), !dbg !229
  ret i64 %call478, !dbg !229

else474:                                          ; preds = %or.merge462
  br label %merge475, !dbg !229

merge475:                                         ; preds = %else474
  %call479 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !230
  %cmp = alloca i64, align 8, !dbg !230
  store i64 %call479, ptr %cmp, align 8, !dbg !230
    #dbg_declare(ptr %cmp, !102, !DIExpression(), !231)
  %ctx480 = load i64, ptr %ctx, align 8, !dbg !204
  %a.ptr481 = inttoptr i64 %ctx480 to ptr, !dbg !204
  %call482 = call i64 @codegen_target_ty_size(ptr %a.ptr481), !dbg !204
  %call483 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call479, i64 %call482, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !204
  ret i64 %call483, !dbg !204

match.arm484:                                     ; preds = %match.next341
  %ctx488 = load i64, ptr %ctx, align 8, !dbg !204
  %e489 = load i64, ptr %e, align 8, !dbg !204
  %xm.ptr490 = inttoptr i64 %e489 to ptr, !dbg !204
  %fget491 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr490), !dbg !204
  %a.ptr492 = inttoptr i64 %ctx488 to ptr, !dbg !204
  %a.ptr493 = inttoptr i64 %fget491 to ptr, !dbg !204
  %call494 = call i1 @expr_is_string(ptr %a.ptr492, ptr %a.ptr493), !dbg !204
  %p.nat495 = zext i1 %call494 to i64, !dbg !204
  %cond496 = trunc i64 %p.nat495 to i1, !dbg !204
  br i1 %cond496, label %then497, label %else498, !dbg !204

match.next487:                                    ; preds = %match.next341
  %tag.val679 = call i64 @TokenKind.Lt(), !dbg !232
  %match.cmp680 = icmp eq i64 %tag157, %tag.val679, !dbg !232
  br i1 %match.cmp680, label %match.arm678, label %match.next681, !dbg !232

then497:                                          ; preds = %match.arm484
  %ctx500 = load i64, ptr %ctx, align 8, !dbg !233
  %call501 = call i64 @get_or_declare_fn(i64 %ctx500, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 2), !dbg !233
  %sne_fn = alloca i64, align 8, !dbg !233
  store i64 %call501, ptr %sne_fn, align 8, !dbg !233
    #dbg_declare(ptr %sne_fn, !103, !DIExpression(), !234)
  %sne_args = alloca i64, align 8, !dbg !235
  %call502 = call i64 @List.new(), !dbg !235
  store i64 %call502, ptr %sne_args, align 8, !dbg !235
    #dbg_declare(ptr %sne_args, !104, !DIExpression(), !236)
  %sne_args503 = load i64, ptr %sne_args, align 8, !dbg !235
  %call504 = call i64 @List.push(i64 %sne_args503, i64 %call123), !dbg !235
  %sne_args505 = load i64, ptr %sne_args, align 8, !dbg !235
  %call506 = call i64 @List.push(i64 %sne_args505, i64 %call131), !dbg !235
  %call507 = call i64 @abi_is_typed(), !dbg !235
  %ne508 = icmp ne i64 %call507, 0, !dbg !235
  %ne.i64509 = zext i1 %ne508 to i64, !dbg !235
  %cond510 = trunc i64 %ne.i64509 to i1, !dbg !235
  br i1 %cond510, label %then511, label %else512, !dbg !235

else498:                                          ; preds = %match.arm484
  br label %merge499, !dbg !237

merge499:                                         ; preds = %else498
  %ctx563 = load i64, ptr %ctx, align 8, !dbg !237
  %e564 = load i64, ptr %e, align 8, !dbg !237
  %xm.ptr565 = inttoptr i64 %e564 to ptr, !dbg !237
  %fget566 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr565), !dbg !237
  %a.ptr567 = inttoptr i64 %ctx563 to ptr, !dbg !237
  %a.ptr568 = inttoptr i64 %fget566 to ptr, !dbg !237
  %call569 = call i1 @expr_is_string(ptr %a.ptr567, ptr %a.ptr568), !dbg !237
  %p.nat570 = zext i1 %call569 to i64, !dbg !237
  %cond571 = trunc i64 %p.nat570 to i1, !dbg !237
  br i1 %cond571, label %then572, label %else573, !dbg !237

then511:                                          ; preds = %then497
  %sne_ptypes = alloca i64, align 8, !dbg !238
  %call514 = call i64 @List.new(), !dbg !238
  store i64 %call514, ptr %sne_ptypes, align 8, !dbg !238
    #dbg_declare(ptr %sne_ptypes, !105, !DIExpression(), !239)
  %sne_ptypes515 = load i64, ptr %sne_ptypes, align 8, !dbg !238
  %ctx516 = load i64, ptr %ctx, align 8, !dbg !238
  %xm.ptr517 = inttoptr i64 %ctx516 to ptr, !dbg !238
  %fget518 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr517), !dbg !238
  %call519 = call i64 @List.push(i64 %sne_ptypes515, i64 %fget518), !dbg !238
  %sne_ptypes520 = load i64, ptr %sne_ptypes, align 8, !dbg !238
  %ctx521 = load i64, ptr %ctx, align 8, !dbg !238
  %xm.ptr522 = inttoptr i64 %ctx521 to ptr, !dbg !238
  %fget523 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr522), !dbg !238
  %call524 = call i64 @List.push(i64 %sne_ptypes520, i64 %fget523), !dbg !238
  %ctx525 = load i64, ptr %ctx, align 8, !dbg !240
  %a.ptr526 = inttoptr i64 %ctx525 to ptr, !dbg !240
  %call527 = call i64 @codegen_target_ty_size(ptr %a.ptr526), !dbg !240
  %sne_ptypes528 = load i64, ptr %sne_ptypes, align 8, !dbg !240
  %call529 = call i64 @vela_make_fn_type_typed(i64 %call527, i64 %sne_ptypes528, i64 0), !dbg !240
  %sne_ty = alloca i64, align 8, !dbg !240
  store i64 %call529, ptr %sne_ty, align 8, !dbg !240
    #dbg_declare(ptr %sne_ty, !106, !DIExpression(), !241)
  %sne_args530 = load i64, ptr %sne_args, align 8, !dbg !242
  %call531 = call i64 @vela_build_call(i64 %fget, i64 %call529, i64 %call501, i64 %sne_args530, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !242
  %eq_result = alloca i64, align 8, !dbg !242
  store i64 %call531, ptr %eq_result, align 8, !dbg !242
    #dbg_declare(ptr %eq_result, !107, !DIExpression(), !243)
  %ctx532 = load i64, ptr %ctx, align 8, !dbg !244
  %a.ptr533 = inttoptr i64 %ctx532 to ptr, !dbg !244
  %call534 = call i64 @codegen_target_ty_size(ptr %a.ptr533), !dbg !244
  %call535 = call i64 @LLVMConstInt(i64 %call534, i64 0, i64 0), !dbg !244
  %zero = alloca i64, align 8, !dbg !244
  store i64 %call535, ptr %zero, align 8, !dbg !244
    #dbg_declare(ptr %zero, !108, !DIExpression(), !245)
  %call536 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call531, i64 %call535, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %neq = alloca i64, align 8, !dbg !246
  store i64 %call536, ptr %neq, align 8, !dbg !246
    #dbg_declare(ptr %neq, !109, !DIExpression(), !247)
  %ctx537 = load i64, ptr %ctx, align 8, !dbg !248
  %a.ptr538 = inttoptr i64 %ctx537 to ptr, !dbg !248
  %call539 = call i64 @codegen_target_ty_size(ptr %a.ptr538), !dbg !248
  %call540 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call536, i64 %call539, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !248
  ret i64 %call540, !dbg !248

else512:                                          ; preds = %then497
  br label %merge513, !dbg !248

merge513:                                         ; preds = %else512
  %ctx541 = load i64, ptr %ctx, align 8, !dbg !249
  %a.ptr542 = inttoptr i64 %ctx541 to ptr, !dbg !249
  %call543 = call i64 @codegen_target_ty_size(ptr %a.ptr542), !dbg !249
  %ctx544 = load i64, ptr %ctx, align 8, !dbg !249
  %a.ptr545 = inttoptr i64 %ctx544 to ptr, !dbg !249
  %call546 = call i64 @codegen_target_ty_size(ptr %a.ptr545), !dbg !249
  %call547 = call i64 @vela_make_fn_type_i64(i64 %call543, i64 %call546, i64 2, i64 0), !dbg !249
  %sne_ty548 = alloca i64, align 8, !dbg !249
  store i64 %call547, ptr %sne_ty548, align 8, !dbg !249
    #dbg_declare(ptr %sne_ty548, !110, !DIExpression(), !250)
  %sne_args549 = load i64, ptr %sne_args, align 8, !dbg !251
  %call550 = call i64 @vela_build_call(i64 %fget, i64 %call547, i64 %call501, i64 %sne_args549, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !251
  %eq_result551 = alloca i64, align 8, !dbg !251
  store i64 %call550, ptr %eq_result551, align 8, !dbg !251
    #dbg_declare(ptr %eq_result551, !111, !DIExpression(), !252)
  %ctx552 = load i64, ptr %ctx, align 8, !dbg !253
  %a.ptr553 = inttoptr i64 %ctx552 to ptr, !dbg !253
  %call554 = call i64 @codegen_target_ty_size(ptr %a.ptr553), !dbg !253
  %call555 = call i64 @LLVMConstInt(i64 %call554, i64 0, i64 0), !dbg !253
  %zero556 = alloca i64, align 8, !dbg !253
  store i64 %call555, ptr %zero556, align 8, !dbg !253
    #dbg_declare(ptr %zero556, !112, !DIExpression(), !254)
  %call557 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call550, i64 %call555, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !255
  %neq558 = alloca i64, align 8, !dbg !255
  store i64 %call557, ptr %neq558, align 8, !dbg !255
    #dbg_declare(ptr %neq558, !113, !DIExpression(), !256)
  %ctx559 = load i64, ptr %ctx, align 8, !dbg !237
  %a.ptr560 = inttoptr i64 %ctx559 to ptr, !dbg !237
  %call561 = call i64 @codegen_target_ty_size(ptr %a.ptr560), !dbg !237
  %call562 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call557, i64 %call561, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !237
  ret i64 %call562, !dbg !237

then572:                                          ; preds = %merge499
  %ctx575 = load i64, ptr %ctx, align 8, !dbg !257
  %call576 = call i64 @get_or_declare_fn(i64 %ctx575, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 2), !dbg !257
  %sne_fn577 = alloca i64, align 8, !dbg !257
  store i64 %call576, ptr %sne_fn577, align 8, !dbg !257
    #dbg_declare(ptr %sne_fn577, !114, !DIExpression(), !258)
  %sne_args578 = alloca i64, align 8, !dbg !259
  %call579 = call i64 @List.new(), !dbg !259
  store i64 %call579, ptr %sne_args578, align 8, !dbg !259
    #dbg_declare(ptr %sne_args578, !115, !DIExpression(), !260)
  %sne_args580 = load i64, ptr %sne_args578, align 8, !dbg !259
  %call581 = call i64 @List.push(i64 %sne_args580, i64 %call123), !dbg !259
  %sne_args582 = load i64, ptr %sne_args578, align 8, !dbg !259
  %call583 = call i64 @List.push(i64 %sne_args582, i64 %call131), !dbg !259
  %call584 = call i64 @abi_is_typed(), !dbg !259
  %ne585 = icmp ne i64 %call584, 0, !dbg !259
  %ne.i64586 = zext i1 %ne585 to i64, !dbg !259
  %cond587 = trunc i64 %ne.i64586 to i1, !dbg !259
  br i1 %cond587, label %then588, label %else589, !dbg !259

else573:                                          ; preds = %merge499
  br label %merge574, !dbg !261

merge574:                                         ; preds = %else573
  %ctx645 = load i64, ptr %ctx, align 8, !dbg !261
  %e646 = load i64, ptr %e, align 8, !dbg !261
  %xm.ptr647 = inttoptr i64 %e646 to ptr, !dbg !261
  %fget648 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr647), !dbg !261
  %a.ptr649 = inttoptr i64 %ctx645 to ptr, !dbg !261
  %a.ptr650 = inttoptr i64 %fget648 to ptr, !dbg !261
  %call651 = call i1 @expr_is_float(ptr %a.ptr649, ptr %a.ptr650), !dbg !261
  %p.nat652 = zext i1 %call651 to i64, !dbg !261
  %or.l653 = trunc i64 %p.nat652 to i1, !dbg !261
  br i1 %or.l653, label %or.merge655, label %or.rhs654, !dbg !261

then588:                                          ; preds = %then572
  %sne_ptypes591 = alloca i64, align 8, !dbg !262
  %call592 = call i64 @List.new(), !dbg !262
  store i64 %call592, ptr %sne_ptypes591, align 8, !dbg !262
    #dbg_declare(ptr %sne_ptypes591, !116, !DIExpression(), !263)
  %sne_ptypes593 = load i64, ptr %sne_ptypes591, align 8, !dbg !262
  %ctx594 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr595 = inttoptr i64 %ctx594 to ptr, !dbg !262
  %fget596 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr595), !dbg !262
  %call597 = call i64 @List.push(i64 %sne_ptypes593, i64 %fget596), !dbg !262
  %sne_ptypes598 = load i64, ptr %sne_ptypes591, align 8, !dbg !262
  %ctx599 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr600 = inttoptr i64 %ctx599 to ptr, !dbg !262
  %fget601 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr600), !dbg !262
  %call602 = call i64 @List.push(i64 %sne_ptypes598, i64 %fget601), !dbg !262
  %ctx603 = load i64, ptr %ctx, align 8, !dbg !264
  %a.ptr604 = inttoptr i64 %ctx603 to ptr, !dbg !264
  %call605 = call i64 @codegen_target_ty_size(ptr %a.ptr604), !dbg !264
  %sne_ptypes606 = load i64, ptr %sne_ptypes591, align 8, !dbg !264
  %call607 = call i64 @vela_make_fn_type_typed(i64 %call605, i64 %sne_ptypes606, i64 0), !dbg !264
  %sne_ty608 = alloca i64, align 8, !dbg !264
  store i64 %call607, ptr %sne_ty608, align 8, !dbg !264
    #dbg_declare(ptr %sne_ty608, !117, !DIExpression(), !265)
  %sne_args609 = load i64, ptr %sne_args578, align 8, !dbg !266
  %call610 = call i64 @vela_build_call(i64 %fget, i64 %call607, i64 %call576, i64 %sne_args609, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !266
  %eq_result611 = alloca i64, align 8, !dbg !266
  store i64 %call610, ptr %eq_result611, align 8, !dbg !266
    #dbg_declare(ptr %eq_result611, !118, !DIExpression(), !267)
  %ctx612 = load i64, ptr %ctx, align 8, !dbg !268
  %a.ptr613 = inttoptr i64 %ctx612 to ptr, !dbg !268
  %call614 = call i64 @codegen_target_ty_size(ptr %a.ptr613), !dbg !268
  %call615 = call i64 @LLVMConstInt(i64 %call614, i64 0, i64 0), !dbg !268
  %zero616 = alloca i64, align 8, !dbg !268
  store i64 %call615, ptr %zero616, align 8, !dbg !268
    #dbg_declare(ptr %zero616, !119, !DIExpression(), !269)
  %call617 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call610, i64 %call615, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !270
  %neq618 = alloca i64, align 8, !dbg !270
  store i64 %call617, ptr %neq618, align 8, !dbg !270
    #dbg_declare(ptr %neq618, !120, !DIExpression(), !271)
  %ctx619 = load i64, ptr %ctx, align 8, !dbg !272
  %a.ptr620 = inttoptr i64 %ctx619 to ptr, !dbg !272
  %call621 = call i64 @codegen_target_ty_size(ptr %a.ptr620), !dbg !272
  %call622 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call617, i64 %call621, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !272
  ret i64 %call622, !dbg !272

else589:                                          ; preds = %then572
  br label %merge590, !dbg !272

merge590:                                         ; preds = %else589
  %ctx623 = load i64, ptr %ctx, align 8, !dbg !273
  %a.ptr624 = inttoptr i64 %ctx623 to ptr, !dbg !273
  %call625 = call i64 @codegen_target_ty_size(ptr %a.ptr624), !dbg !273
  %ctx626 = load i64, ptr %ctx, align 8, !dbg !273
  %a.ptr627 = inttoptr i64 %ctx626 to ptr, !dbg !273
  %call628 = call i64 @codegen_target_ty_size(ptr %a.ptr627), !dbg !273
  %call629 = call i64 @vela_make_fn_type_i64(i64 %call625, i64 %call628, i64 2, i64 0), !dbg !273
  %sne_ty630 = alloca i64, align 8, !dbg !273
  store i64 %call629, ptr %sne_ty630, align 8, !dbg !273
    #dbg_declare(ptr %sne_ty630, !121, !DIExpression(), !274)
  %sne_args631 = load i64, ptr %sne_args578, align 8, !dbg !275
  %call632 = call i64 @vela_build_call(i64 %fget, i64 %call629, i64 %call576, i64 %sne_args631, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !275
  %eq_result633 = alloca i64, align 8, !dbg !275
  store i64 %call632, ptr %eq_result633, align 8, !dbg !275
    #dbg_declare(ptr %eq_result633, !122, !DIExpression(), !276)
  %ctx634 = load i64, ptr %ctx, align 8, !dbg !277
  %a.ptr635 = inttoptr i64 %ctx634 to ptr, !dbg !277
  %call636 = call i64 @codegen_target_ty_size(ptr %a.ptr635), !dbg !277
  %call637 = call i64 @LLVMConstInt(i64 %call636, i64 0, i64 0), !dbg !277
  %zero638 = alloca i64, align 8, !dbg !277
  store i64 %call637, ptr %zero638, align 8, !dbg !277
    #dbg_declare(ptr %zero638, !123, !DIExpression(), !278)
  %call639 = call i64 @LLVMBuildICmp(i64 %fget, i64 32, i64 %call632, i64 %call637, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !279
  %neq640 = alloca i64, align 8, !dbg !279
  store i64 %call639, ptr %neq640, align 8, !dbg !279
    #dbg_declare(ptr %neq640, !124, !DIExpression(), !280)
  %ctx641 = load i64, ptr %ctx, align 8, !dbg !261
  %a.ptr642 = inttoptr i64 %ctx641 to ptr, !dbg !261
  %call643 = call i64 @codegen_target_ty_size(ptr %a.ptr642), !dbg !261
  %call644 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call639, i64 %call643, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !261
  ret i64 %call644, !dbg !261

or.rhs654:                                        ; preds = %merge574
  %ctx656 = load i64, ptr %ctx, align 8, !dbg !261
  %e657 = load i64, ptr %e, align 8, !dbg !261
  %xm.ptr658 = inttoptr i64 %e657 to ptr, !dbg !261
  %fget659 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr658), !dbg !261
  %a.ptr660 = inttoptr i64 %ctx656 to ptr, !dbg !261
  %a.ptr661 = inttoptr i64 %fget659 to ptr, !dbg !261
  %call662 = call i1 @expr_is_float(ptr %a.ptr660, ptr %a.ptr661), !dbg !261
  %p.nat663 = zext i1 %call662 to i64, !dbg !261
  br label %or.merge655, !dbg !261

or.merge655:                                      ; preds = %or.rhs654, %merge574
  %or664 = phi i64 [ 1, %merge574 ], [ %p.nat663, %or.rhs654 ], !dbg !261
  %cond665 = trunc i64 %or664 to i1, !dbg !261
  br i1 %cond665, label %then666, label %else667, !dbg !261

then666:                                          ; preds = %or.merge655
  %ctx669 = load i64, ptr %ctx, align 8, !dbg !281
  %a.ptr670 = inttoptr i64 %ctx669 to ptr, !dbg !281
  %call671 = call i64 @float_cmp(ptr %a.ptr670, i64 %call123, i64 %call131, i64 6), !dbg !281
  ret i64 %call671, !dbg !281

else667:                                          ; preds = %or.merge655
  br label %merge668, !dbg !281

merge668:                                         ; preds = %else667
  %call672 = call i64 @LLVMBuildICmp(i64 %fget, i64 33, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !282
  %cmp673 = alloca i64, align 8, !dbg !282
  store i64 %call672, ptr %cmp673, align 8, !dbg !282
    #dbg_declare(ptr %cmp673, !125, !DIExpression(), !283)
  %ctx674 = load i64, ptr %ctx, align 8, !dbg !232
  %a.ptr675 = inttoptr i64 %ctx674 to ptr, !dbg !232
  %call676 = call i64 @codegen_target_ty_size(ptr %a.ptr675), !dbg !232
  %call677 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call672, i64 %call676, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !232
  ret i64 %call677, !dbg !232

match.arm678:                                     ; preds = %match.next487
  %ctx682 = load i64, ptr %ctx, align 8, !dbg !232
  %e683 = load i64, ptr %e, align 8, !dbg !232
  %xm.ptr684 = inttoptr i64 %e683 to ptr, !dbg !232
  %fget685 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr684), !dbg !232
  %a.ptr686 = inttoptr i64 %ctx682 to ptr, !dbg !232
  %a.ptr687 = inttoptr i64 %fget685 to ptr, !dbg !232
  %call688 = call i1 @expr_is_float(ptr %a.ptr686, ptr %a.ptr687), !dbg !232
  %p.nat689 = zext i1 %call688 to i64, !dbg !232
  %or.l690 = trunc i64 %p.nat689 to i1, !dbg !232
  br i1 %or.l690, label %or.merge692, label %or.rhs691, !dbg !232

match.next681:                                    ; preds = %match.next487
  %tag.val716 = call i64 @TokenKind.LtEq(), !dbg !284
  %match.cmp717 = icmp eq i64 %tag157, %tag.val716, !dbg !284
  br i1 %match.cmp717, label %match.arm715, label %match.next718, !dbg !284

or.rhs691:                                        ; preds = %match.arm678
  %ctx693 = load i64, ptr %ctx, align 8, !dbg !232
  %e694 = load i64, ptr %e, align 8, !dbg !232
  %xm.ptr695 = inttoptr i64 %e694 to ptr, !dbg !232
  %fget696 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr695), !dbg !232
  %a.ptr697 = inttoptr i64 %ctx693 to ptr, !dbg !232
  %a.ptr698 = inttoptr i64 %fget696 to ptr, !dbg !232
  %call699 = call i1 @expr_is_float(ptr %a.ptr697, ptr %a.ptr698), !dbg !232
  %p.nat700 = zext i1 %call699 to i64, !dbg !232
  br label %or.merge692, !dbg !232

or.merge692:                                      ; preds = %or.rhs691, %match.arm678
  %or701 = phi i64 [ 1, %match.arm678 ], [ %p.nat700, %or.rhs691 ], !dbg !232
  %cond702 = trunc i64 %or701 to i1, !dbg !232
  br i1 %cond702, label %then703, label %else704, !dbg !232

then703:                                          ; preds = %or.merge692
  %ctx706 = load i64, ptr %ctx, align 8, !dbg !285
  %a.ptr707 = inttoptr i64 %ctx706 to ptr, !dbg !285
  %call708 = call i64 @float_cmp(ptr %a.ptr707, i64 %call123, i64 %call131, i64 4), !dbg !285
  ret i64 %call708, !dbg !285

else704:                                          ; preds = %or.merge692
  br label %merge705, !dbg !285

merge705:                                         ; preds = %else704
  %call709 = call i64 @LLVMBuildICmp(i64 %fget, i64 40, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !286
  %cmp710 = alloca i64, align 8, !dbg !286
  store i64 %call709, ptr %cmp710, align 8, !dbg !286
    #dbg_declare(ptr %cmp710, !126, !DIExpression(), !287)
  %ctx711 = load i64, ptr %ctx, align 8, !dbg !284
  %a.ptr712 = inttoptr i64 %ctx711 to ptr, !dbg !284
  %call713 = call i64 @codegen_target_ty_size(ptr %a.ptr712), !dbg !284
  %call714 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call709, i64 %call713, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !284
  ret i64 %call714, !dbg !284

match.arm715:                                     ; preds = %match.next681
  %ctx719 = load i64, ptr %ctx, align 8, !dbg !284
  %e720 = load i64, ptr %e, align 8, !dbg !284
  %xm.ptr721 = inttoptr i64 %e720 to ptr, !dbg !284
  %fget722 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr721), !dbg !284
  %a.ptr723 = inttoptr i64 %ctx719 to ptr, !dbg !284
  %a.ptr724 = inttoptr i64 %fget722 to ptr, !dbg !284
  %call725 = call i1 @expr_is_float(ptr %a.ptr723, ptr %a.ptr724), !dbg !284
  %p.nat726 = zext i1 %call725 to i64, !dbg !284
  %or.l727 = trunc i64 %p.nat726 to i1, !dbg !284
  br i1 %or.l727, label %or.merge729, label %or.rhs728, !dbg !284

match.next718:                                    ; preds = %match.next681
  %tag.val753 = call i64 @TokenKind.Gt(), !dbg !288
  %match.cmp754 = icmp eq i64 %tag157, %tag.val753, !dbg !288
  br i1 %match.cmp754, label %match.arm752, label %match.next755, !dbg !288

or.rhs728:                                        ; preds = %match.arm715
  %ctx730 = load i64, ptr %ctx, align 8, !dbg !284
  %e731 = load i64, ptr %e, align 8, !dbg !284
  %xm.ptr732 = inttoptr i64 %e731 to ptr, !dbg !284
  %fget733 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr732), !dbg !284
  %a.ptr734 = inttoptr i64 %ctx730 to ptr, !dbg !284
  %a.ptr735 = inttoptr i64 %fget733 to ptr, !dbg !284
  %call736 = call i1 @expr_is_float(ptr %a.ptr734, ptr %a.ptr735), !dbg !284
  %p.nat737 = zext i1 %call736 to i64, !dbg !284
  br label %or.merge729, !dbg !284

or.merge729:                                      ; preds = %or.rhs728, %match.arm715
  %or738 = phi i64 [ 1, %match.arm715 ], [ %p.nat737, %or.rhs728 ], !dbg !284
  %cond739 = trunc i64 %or738 to i1, !dbg !284
  br i1 %cond739, label %then740, label %else741, !dbg !284

then740:                                          ; preds = %or.merge729
  %ctx743 = load i64, ptr %ctx, align 8, !dbg !289
  %a.ptr744 = inttoptr i64 %ctx743 to ptr, !dbg !289
  %call745 = call i64 @float_cmp(ptr %a.ptr744, i64 %call123, i64 %call131, i64 5), !dbg !289
  ret i64 %call745, !dbg !289

else741:                                          ; preds = %or.merge729
  br label %merge742, !dbg !289

merge742:                                         ; preds = %else741
  %call746 = call i64 @LLVMBuildICmp(i64 %fget, i64 41, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !290
  %cmp747 = alloca i64, align 8, !dbg !290
  store i64 %call746, ptr %cmp747, align 8, !dbg !290
    #dbg_declare(ptr %cmp747, !127, !DIExpression(), !291)
  %ctx748 = load i64, ptr %ctx, align 8, !dbg !288
  %a.ptr749 = inttoptr i64 %ctx748 to ptr, !dbg !288
  %call750 = call i64 @codegen_target_ty_size(ptr %a.ptr749), !dbg !288
  %call751 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call746, i64 %call750, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr)), !dbg !288
  ret i64 %call751, !dbg !288

match.arm752:                                     ; preds = %match.next718
  %ctx756 = load i64, ptr %ctx, align 8, !dbg !288
  %e757 = load i64, ptr %e, align 8, !dbg !288
  %xm.ptr758 = inttoptr i64 %e757 to ptr, !dbg !288
  %fget759 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr758), !dbg !288
  %a.ptr760 = inttoptr i64 %ctx756 to ptr, !dbg !288
  %a.ptr761 = inttoptr i64 %fget759 to ptr, !dbg !288
  %call762 = call i1 @expr_is_float(ptr %a.ptr760, ptr %a.ptr761), !dbg !288
  %p.nat763 = zext i1 %call762 to i64, !dbg !288
  %or.l764 = trunc i64 %p.nat763 to i1, !dbg !288
  br i1 %or.l764, label %or.merge766, label %or.rhs765, !dbg !288

match.next755:                                    ; preds = %match.next718
  %tag.val790 = call i64 @TokenKind.GtEq(), !dbg !292
  %match.cmp791 = icmp eq i64 %tag157, %tag.val790, !dbg !292
  br i1 %match.cmp791, label %match.arm789, label %match.next792, !dbg !292

or.rhs765:                                        ; preds = %match.arm752
  %ctx767 = load i64, ptr %ctx, align 8, !dbg !288
  %e768 = load i64, ptr %e, align 8, !dbg !288
  %xm.ptr769 = inttoptr i64 %e768 to ptr, !dbg !288
  %fget770 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr769), !dbg !288
  %a.ptr771 = inttoptr i64 %ctx767 to ptr, !dbg !288
  %a.ptr772 = inttoptr i64 %fget770 to ptr, !dbg !288
  %call773 = call i1 @expr_is_float(ptr %a.ptr771, ptr %a.ptr772), !dbg !288
  %p.nat774 = zext i1 %call773 to i64, !dbg !288
  br label %or.merge766, !dbg !288

or.merge766:                                      ; preds = %or.rhs765, %match.arm752
  %or775 = phi i64 [ 1, %match.arm752 ], [ %p.nat774, %or.rhs765 ], !dbg !288
  %cond776 = trunc i64 %or775 to i1, !dbg !288
  br i1 %cond776, label %then777, label %else778, !dbg !288

then777:                                          ; preds = %or.merge766
  %ctx780 = load i64, ptr %ctx, align 8, !dbg !293
  %a.ptr781 = inttoptr i64 %ctx780 to ptr, !dbg !293
  %call782 = call i64 @float_cmp(ptr %a.ptr781, i64 %call123, i64 %call131, i64 2), !dbg !293
  ret i64 %call782, !dbg !293

else778:                                          ; preds = %or.merge766
  br label %merge779, !dbg !293

merge779:                                         ; preds = %else778
  %call783 = call i64 @LLVMBuildICmp(i64 %fget, i64 38, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !294
  %cmp784 = alloca i64, align 8, !dbg !294
  store i64 %call783, ptr %cmp784, align 8, !dbg !294
    #dbg_declare(ptr %cmp784, !128, !DIExpression(), !295)
  %ctx785 = load i64, ptr %ctx, align 8, !dbg !292
  %a.ptr786 = inttoptr i64 %ctx785 to ptr, !dbg !292
  %call787 = call i64 @codegen_target_ty_size(ptr %a.ptr786), !dbg !292
  %call788 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call783, i64 %call787, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !292
  ret i64 %call788, !dbg !292

match.arm789:                                     ; preds = %match.next755
  %ctx793 = load i64, ptr %ctx, align 8, !dbg !292
  %e794 = load i64, ptr %e, align 8, !dbg !292
  %xm.ptr795 = inttoptr i64 %e794 to ptr, !dbg !292
  %fget796 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr795), !dbg !292
  %a.ptr797 = inttoptr i64 %ctx793 to ptr, !dbg !292
  %a.ptr798 = inttoptr i64 %fget796 to ptr, !dbg !292
  %call799 = call i1 @expr_is_float(ptr %a.ptr797, ptr %a.ptr798), !dbg !292
  %p.nat800 = zext i1 %call799 to i64, !dbg !292
  %or.l801 = trunc i64 %p.nat800 to i1, !dbg !292
  br i1 %or.l801, label %or.merge803, label %or.rhs802, !dbg !292

match.next792:                                    ; preds = %match.next755
  br label %match.arm826, !dbg !296

or.rhs802:                                        ; preds = %match.arm789
  %ctx804 = load i64, ptr %ctx, align 8, !dbg !292
  %e805 = load i64, ptr %e, align 8, !dbg !292
  %xm.ptr806 = inttoptr i64 %e805 to ptr, !dbg !292
  %fget807 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr806), !dbg !292
  %a.ptr808 = inttoptr i64 %ctx804 to ptr, !dbg !292
  %a.ptr809 = inttoptr i64 %fget807 to ptr, !dbg !292
  %call810 = call i1 @expr_is_float(ptr %a.ptr808, ptr %a.ptr809), !dbg !292
  %p.nat811 = zext i1 %call810 to i64, !dbg !292
  br label %or.merge803, !dbg !292

or.merge803:                                      ; preds = %or.rhs802, %match.arm789
  %or812 = phi i64 [ 1, %match.arm789 ], [ %p.nat811, %or.rhs802 ], !dbg !292
  %cond813 = trunc i64 %or812 to i1, !dbg !292
  br i1 %cond813, label %then814, label %else815, !dbg !292

then814:                                          ; preds = %or.merge803
  %ctx817 = load i64, ptr %ctx, align 8, !dbg !297
  %a.ptr818 = inttoptr i64 %ctx817 to ptr, !dbg !297
  %call819 = call i64 @float_cmp(ptr %a.ptr818, i64 %call123, i64 %call131, i64 3), !dbg !297
  ret i64 %call819, !dbg !297

else815:                                          ; preds = %or.merge803
  br label %merge816, !dbg !297

merge816:                                         ; preds = %else815
  %call820 = call i64 @LLVMBuildICmp(i64 %fget, i64 39, i64 %call123, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !298
  %cmp821 = alloca i64, align 8, !dbg !298
  store i64 %call820, ptr %cmp821, align 8, !dbg !298
    #dbg_declare(ptr %cmp821, !129, !DIExpression(), !299)
  %ctx822 = load i64, ptr %ctx, align 8, !dbg !296
  %a.ptr823 = inttoptr i64 %ctx822 to ptr, !dbg !296
  %call824 = call i64 @codegen_target_ty_size(ptr %a.ptr823), !dbg !296
  %call825 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call820, i64 %call824, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !296
  ret i64 %call825, !dbg !296

match.arm826:                                     ; preds = %match.next792
  %ctx827 = load i64, ptr %ctx, align 8, !dbg !296
  %call828 = call i64 @CodegenCtx.error(i64 %ctx827, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !296
  %ctx829 = load i64, ptr %ctx, align 8, !dbg !187
  %a.ptr830 = inttoptr i64 %ctx829 to ptr, !dbg !187
  %call831 = call i64 @codegen_target_ty_size(ptr %a.ptr830), !dbg !187
  %call832 = call i64 @LLVMConstInt(i64 %call831, i64 0, i64 0), !dbg !187
  ret i64 %call832, !dbg !187
}

declare i64 @Expr.Unary()

define internal i64 @codegen_unary(ptr %0, ptr %1) !dbg !300 {
entry:
  %ctx = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %ctx, align 8, !dbg !188
  %e = alloca ptr, align 8, !dbg !188
  store ptr %1, ptr %e, align 8, !dbg !188
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !308
  %e2 = load i64, ptr %e, align 8, !dbg !308
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !308
  %fget = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr), !dbg !308
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !308
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !308
  %call = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !308
  %operand = alloca i64, align 8, !dbg !308
  store i64 %call, ptr %operand, align 8, !dbg !308
    #dbg_declare(ptr %operand, !302, !DIExpression(), !309)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !310
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !310
  %fget6 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr5), !dbg !310
  %b = alloca i64, align 8, !dbg !310
  store i64 %fget6, ptr %b, align 8, !dbg !310
    #dbg_declare(ptr %b, !303, !DIExpression(), !311)
  %e7 = load i64, ptr %e, align 8, !dbg !310
  %xm.ptr8 = inttoptr i64 %e7 to ptr, !dbg !310
  %fget9 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr8), !dbg !310
  %match.res = alloca i64, align 8, !dbg !310
  store i64 0, ptr %match.res, align 8, !dbg !310
  %tag = and i64 %fget9, 255, !dbg !310
  %tag.val = call i64 @TokenKind.Tilde(), !dbg !310
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !310
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !310

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !312
  ret i64 %call, !dbg !313

match.arm:                                        ; preds = %entry
  %call10 = call i64 @LLVMBuildNot(i64 %fget6, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !314
  ret i64 %call10, !dbg !314

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @TokenKind.Minus(), !dbg !314
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !314
  br i1 %match.cmp13, label %match.arm11, label %match.next14, !dbg !314

match.arm11:                                      ; preds = %match.next
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !314
  %e16 = load i64, ptr %e, align 8, !dbg !314
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !314
  %fget18 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr17), !dbg !314
  %a.ptr19 = inttoptr i64 %ctx15 to ptr, !dbg !314
  %a.ptr20 = inttoptr i64 %fget18 to ptr, !dbg !314
  %call21 = call i1 @expr_is_float(ptr %a.ptr19, ptr %a.ptr20), !dbg !314
  %p.nat = zext i1 %call21 to i64, !dbg !314
  %cond = trunc i64 %p.nat to i1, !dbg !314
  br i1 %cond, label %then, label %else, !dbg !314

match.next14:                                     ; preds = %match.next
  %tag.val33 = call i64 @TokenKind.KwNot(), !dbg !315
  %match.cmp34 = icmp eq i64 %tag, %tag.val33, !dbg !315
  br i1 %match.cmp34, label %match.arm32, label %match.next35, !dbg !315

then:                                             ; preds = %match.arm11
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !316
  %fget24 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr23), !dbg !316
  %call25 = call i64 @LLVMBuildBitCast(i64 %fget6, i64 %call, i64 %fget24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !316
  %fv = alloca i64, align 8, !dbg !316
  store i64 %call25, ptr %fv, align 8, !dbg !316
    #dbg_declare(ptr %fv, !304, !DIExpression(), !317)
  %call26 = call i64 @LLVMBuildFNeg(i64 %fget6, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !318
  %neg = alloca i64, align 8, !dbg !318
  store i64 %call26, ptr %neg, align 8, !dbg !318
    #dbg_declare(ptr %neg, !305, !DIExpression(), !319)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !320
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !320
  %call29 = call i64 @codegen_target_ty_size(ptr %a.ptr28), !dbg !320
  %call30 = call i64 @LLVMBuildBitCast(i64 %fget6, i64 %call26, i64 %call29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !320
  ret i64 %call30, !dbg !320

else:                                             ; preds = %match.arm11
  br label %merge, !dbg !320

merge:                                            ; preds = %else
  %call31 = call i64 @LLVMBuildNeg(i64 %fget6, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !315
  ret i64 %call31, !dbg !315

match.arm32:                                      ; preds = %match.next14
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !321
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !321
  %call38 = call i64 @codegen_target_ty_size(ptr %a.ptr37), !dbg !321
  %call39 = call i64 @LLVMConstInt(i64 %call38, i64 0, i64 0), !dbg !321
  %zero = alloca i64, align 8, !dbg !321
  store i64 %call39, ptr %zero, align 8, !dbg !321
    #dbg_declare(ptr %zero, !306, !DIExpression(), !322)
  %call40 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call, i64 %call39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !323
  %cmp = alloca i64, align 8, !dbg !323
  store i64 %call40, ptr %cmp, align 8, !dbg !323
    #dbg_declare(ptr %cmp, !307, !DIExpression(), !324)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !325
  %a.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !325
  %call43 = call i64 @codegen_target_ty_size(ptr %a.ptr42), !dbg !325
  %call44 = call i64 @LLVMBuildZExt(i64 %fget6, i64 %call40, i64 %call43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr)), !dbg !325
  ret i64 %call44, !dbg !325

match.next35:                                     ; preds = %match.next14
  %tag.val46 = call i64 @TokenKind.Amp(), !dbg !325
  %match.cmp47 = icmp eq i64 %tag, %tag.val46, !dbg !325
  br i1 %match.cmp47, label %match.arm45, label %match.next48, !dbg !325

match.arm45:                                      ; preds = %match.next35
  ret i64 %call, !dbg !326

match.next48:                                     ; preds = %match.next35
  br label %match.arm49, !dbg !326

match.arm49:                                      ; preds = %match.next48
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !326
  %call51 = call i64 @CodegenCtx.error(i64 %ctx50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !326
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !312
  %a.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !312
  %call54 = call i64 @codegen_target_ty_size(ptr %a.ptr53), !dbg !312
  %call55 = call i64 @LLVMConstInt(i64 %call54, i64 0, i64 0), !dbg !312
  ret i64 %call55, !dbg !312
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

declare i64 @Expr.Closure()

declare i64 @codegen_closure(i64, i64)

declare i64 @Expr.Spread()

declare i64 @Expr.Slice()

declare i64 @codegen_slice(i64, i64)

declare i64 @Expr.BitSlice()

declare i64 @codegen_bitslice(i64, i64)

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

define i1 @expr_is_string(ptr %0, ptr %1) !dbg !327 {
entry:
  %ctx = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %ctx, align 8, !dbg !67
  %expr = alloca ptr, align 8, !dbg !67
  store ptr %1, ptr %expr, align 8, !dbg !67
  %expr1 = load ptr, ptr %expr, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !67
  %match.res = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res, align 8, !dbg !67
  %is.null = icmp eq i64 %v.i64, 0, !dbg !67
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !67

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !67
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !67
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !67
  br label %tag.done, !dbg !67

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !67
  br label %tag.done, !dbg !67

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !67
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !67
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !67
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !67
  %ctag = zext i8 %ctag.i8 to i64, !dbg !67
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !67
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !67

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !336
  ret i1 false, !dbg !337

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !67
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !67
  ret i1 true, !dbg !338

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.Ident(), !dbg !338
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !338
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !338
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !338
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !338
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !338

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !338
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !338
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !338
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !339
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload11), !dbg !339
  %call13 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx12, i64 %call), !dbg !339
  %t = alloca i64, align 8, !dbg !339
  store i64 %call13, ptr %t, align 8, !dbg !339
    #dbg_declare(ptr %t, !329, !DIExpression(), !340)
  %a.ptr = inttoptr i64 %call13 to ptr, !dbg !339
  %call14 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !339
  %p.nat = zext i1 %call14 to i64, !dbg !339
  %cond = trunc i64 %p.nat to i1, !dbg !339
  br i1 %cond, label %then, label %else, !dbg !339

match.next8:                                      ; preds = %match.next
  %ctor.ptr16 = call ptr @Expr.Call(), !dbg !341
  %ctag.ptr17 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr16, i32 0, i32 0, !dbg !341
  %ctag.i818 = load i8, ptr %ctag.ptr17, align 1, !dbg !341
  %ctag19 = zext i8 %ctag.i818 to i64, !dbg !341
  %match.cmp20 = icmp eq i64 %tag, %ctag19, !dbg !341
  br i1 %match.cmp20, label %match.arm15, label %match.next21, !dbg !341

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !342

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !342

merge:                                            ; preds = %else
  ret i1 false, !dbg !341

match.arm15:                                      ; preds = %match.next8
  %subj.ptr222 = inttoptr i64 %v.i64 to ptr, !dbg !341
  %pay.ptr23 = getelementptr inbounds nuw %Expr, ptr %subj.ptr222, i32 0, i32 1, !dbg !341
  %payload24 = load i64, ptr %pay.ptr23, align 8, !dbg !341
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !343
  %a.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !343
  %a.ptr27 = inttoptr i64 %payload24 to ptr, !dbg !343
  %call28 = call ptr @detect_callee_name(ptr %a.ptr26, ptr %a.ptr27), !dbg !343
  %r.nat = ptrtoint ptr %call28 to i64, !dbg !343
  %callee_name = alloca i64, align 8, !dbg !343
  store i64 %r.nat, ptr %callee_name, align 8, !dbg !343
    #dbg_declare(ptr %callee_name, !330, !DIExpression(), !344)
  %a.ptr29 = inttoptr i64 %r.nat to ptr, !dbg !343
  %call30 = call i1 @__expr_str_eq(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !343
  %p.nat31 = zext i1 %call30 to i64, !dbg !343
  %cond32 = trunc i64 %p.nat31 to i1, !dbg !343
  br i1 %cond32, label %then33, label %else34, !dbg !343

match.next21:                                     ; preds = %match.next8
  %ctor.ptr123 = call ptr @Expr.Field(), !dbg !345
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !345
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !345
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !345
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !345
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !345

then33:                                           ; preds = %match.arm15
  ret i1 true, !dbg !346

else34:                                           ; preds = %match.arm15
  br label %merge35, !dbg !346

merge35:                                          ; preds = %else34
  %a.ptr36 = inttoptr i64 %r.nat to ptr, !dbg !346
  %call37 = call i1 @__expr_str_eq(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !346
  %p.nat38 = zext i1 %call37 to i64, !dbg !346
  %cond39 = trunc i64 %p.nat38 to i1, !dbg !346
  br i1 %cond39, label %then40, label %else41, !dbg !346

then40:                                           ; preds = %merge35
  ret i1 true, !dbg !347

else41:                                           ; preds = %merge35
  br label %merge42, !dbg !347

merge42:                                          ; preds = %else41
  %a.ptr43 = inttoptr i64 %r.nat to ptr, !dbg !347
  %call44 = call i1 @__expr_str_eq(ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %p.nat45 = zext i1 %call44 to i64, !dbg !347
  %cond46 = trunc i64 %p.nat45 to i1, !dbg !347
  br i1 %cond46, label %then47, label %else48, !dbg !347

then47:                                           ; preds = %merge42
  ret i1 false, !dbg !348

else48:                                           ; preds = %merge42
  br label %merge49, !dbg !348

merge49:                                          ; preds = %else48
  %a.ptr50 = inttoptr i64 %r.nat to ptr, !dbg !348
  %call51 = call i1 @__expr_str_eq(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !348
  %p.nat52 = zext i1 %call51 to i64, !dbg !348
  %cond53 = trunc i64 %p.nat52 to i1, !dbg !348
  br i1 %cond53, label %then54, label %else55, !dbg !348

then54:                                           ; preds = %merge49
  ret i1 false, !dbg !349

else55:                                           ; preds = %merge49
  br label %merge56, !dbg !349

merge56:                                          ; preds = %else55
  %a.ptr57 = inttoptr i64 %r.nat to ptr, !dbg !349
  %call58 = call i1 @__expr_str_eq(ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !349
  %p.nat59 = zext i1 %call58 to i64, !dbg !349
  %cond60 = trunc i64 %p.nat59 to i1, !dbg !349
  br i1 %cond60, label %then61, label %else62, !dbg !349

then61:                                           ; preds = %merge56
  ret i1 true, !dbg !350

else62:                                           ; preds = %merge56
  br label %merge63, !dbg !350

merge63:                                          ; preds = %else62
  %a.ptr64 = inttoptr i64 %r.nat to ptr, !dbg !350
  %call65 = call i1 @__expr_str_eq(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !350
  %p.nat66 = zext i1 %call65 to i64, !dbg !350
  %cond67 = trunc i64 %p.nat66 to i1, !dbg !350
  br i1 %cond67, label %then68, label %else69, !dbg !350

then68:                                           ; preds = %merge63
  ret i1 true, !dbg !351

else69:                                           ; preds = %merge63
  br label %merge70, !dbg !351

merge70:                                          ; preds = %else69
  %a.ptr71 = inttoptr i64 %r.nat to ptr, !dbg !351
  %call72 = call i1 @__expr_str_eq(ptr %a.ptr71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %p.nat73 = zext i1 %call72 to i64, !dbg !351
  %cond74 = trunc i64 %p.nat73 to i1, !dbg !351
  br i1 %cond74, label %then75, label %else76, !dbg !351

then75:                                           ; preds = %merge70
  ret i1 true, !dbg !352

else76:                                           ; preds = %merge70
  br label %merge77, !dbg !352

merge77:                                          ; preds = %else76
  %a.ptr78 = inttoptr i64 %r.nat to ptr, !dbg !352
  %call79 = call i1 @__expr_str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !352
  %p.nat80 = zext i1 %call79 to i64, !dbg !352
  %cond81 = trunc i64 %p.nat80 to i1, !dbg !352
  br i1 %cond81, label %then82, label %else83, !dbg !352

then82:                                           ; preds = %merge77
  ret i1 true, !dbg !353

else83:                                           ; preds = %merge77
  br label %merge84, !dbg !353

merge84:                                          ; preds = %else83
  %a.ptr85 = inttoptr i64 %r.nat to ptr, !dbg !353
  %call86 = call i1 @__expr_str_eq(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !353
  %p.nat87 = zext i1 %call86 to i64, !dbg !353
  %cond88 = trunc i64 %p.nat87 to i1, !dbg !353
  br i1 %cond88, label %then89, label %else90, !dbg !353

then89:                                           ; preds = %merge84
  ret i1 true, !dbg !354

else90:                                           ; preds = %merge84
  br label %merge91, !dbg !354

merge91:                                          ; preds = %else90
  %a.ptr92 = inttoptr i64 %r.nat to ptr, !dbg !354
  %call93 = call i1 @__expr_str_eq(ptr %a.ptr92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !354
  %p.nat94 = zext i1 %call93 to i64, !dbg !354
  %cond95 = trunc i64 %p.nat94 to i1, !dbg !354
  br i1 %cond95, label %then96, label %else97, !dbg !354

then96:                                           ; preds = %merge91
  ret i1 true, !dbg !355

else97:                                           ; preds = %merge91
  br label %merge98, !dbg !355

merge98:                                          ; preds = %else97
  %a.ptr99 = inttoptr i64 %r.nat to ptr, !dbg !355
  %call100 = call i1 @__expr_str_eq(ptr %a.ptr99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !355
  %p.nat101 = zext i1 %call100 to i64, !dbg !355
  %cond102 = trunc i64 %p.nat101 to i1, !dbg !355
  br i1 %cond102, label %then103, label %else104, !dbg !355

then103:                                          ; preds = %merge98
  ret i1 true, !dbg !356

else104:                                          ; preds = %merge98
  br label %merge105, !dbg !356

merge105:                                         ; preds = %else104
  %a.ptr106 = inttoptr i64 %r.nat to ptr, !dbg !356
  %call107 = call i1 @__expr_str_eq(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !356
  %p.nat108 = zext i1 %call107 to i64, !dbg !356
  %cond109 = trunc i64 %p.nat108 to i1, !dbg !356
  br i1 %cond109, label %then110, label %else111, !dbg !356

then110:                                          ; preds = %merge105
  ret i1 true, !dbg !357

else111:                                          ; preds = %merge105
  br label %merge112, !dbg !357

merge112:                                         ; preds = %else111
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !358
  %call114 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx113, i64 %r.nat), !dbg !358
  %ret_type = alloca i64, align 8, !dbg !358
  store i64 %call114, ptr %ret_type, align 8, !dbg !358
    #dbg_declare(ptr %ret_type, !331, !DIExpression(), !359)
  %a.ptr115 = inttoptr i64 %call114 to ptr, !dbg !358
  %call116 = call i1 @__expr_str_eq(ptr %a.ptr115, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !358
  %p.nat117 = zext i1 %call116 to i64, !dbg !358
  %cond118 = trunc i64 %p.nat117 to i1, !dbg !358
  br i1 %cond118, label %then119, label %else120, !dbg !358

then119:                                          ; preds = %merge112
  ret i1 true, !dbg !360

else120:                                          ; preds = %merge112
  br label %merge121, !dbg !360

merge121:                                         ; preds = %else120
  ret i1 false, !dbg !345

match.arm122:                                     ; preds = %match.next21
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !345
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !345
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !345
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !361
  %expr133 = load ptr, ptr %expr, align 8, !dbg !361
  %v.i64134 = ptrtoint ptr %expr133 to i64, !dbg !361
  %a.ptr135 = inttoptr i64 %ctx132 to ptr, !dbg !361
  %a.ptr136 = inttoptr i64 %v.i64134 to ptr, !dbg !361
  %call137 = call ptr @infer_field_expr_type(ptr %a.ptr135, ptr %a.ptr136), !dbg !361
  %r.nat138 = ptrtoint ptr %call137 to i64, !dbg !361
  %ft = alloca i64, align 8, !dbg !361
  store i64 %r.nat138, ptr %ft, align 8, !dbg !361
    #dbg_declare(ptr %ft, !332, !DIExpression(), !362)
  %a.ptr139 = inttoptr i64 %r.nat138 to ptr, !dbg !361
  %call140 = call i1 @__expr_str_eq(ptr %a.ptr139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %p.nat141 = zext i1 %call140 to i64, !dbg !361
  %cond142 = trunc i64 %p.nat141 to i1, !dbg !361
  br i1 %cond142, label %then143, label %else144, !dbg !361

match.next128:                                    ; preds = %match.next21
  %ctor.ptr176 = call ptr @Expr.Binary(), !dbg !363
  %ctag.ptr177 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr176, i32 0, i32 0, !dbg !363
  %ctag.i8178 = load i8, ptr %ctag.ptr177, align 1, !dbg !363
  %ctag179 = zext i8 %ctag.i8178 to i64, !dbg !363
  %match.cmp180 = icmp eq i64 %tag, %ctag179, !dbg !363
  br i1 %match.cmp180, label %match.arm175, label %match.next181, !dbg !363

then143:                                          ; preds = %match.arm122
  ret i1 true, !dbg !364

else144:                                          ; preds = %match.arm122
  br label %merge145, !dbg !364

merge145:                                         ; preds = %else144
  %a.ptr146 = inttoptr i64 %r.nat138 to ptr, !dbg !364
  %call147 = call i1 @__expr_str_eq(ptr %a.ptr146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !364
  %p.nat148 = zext i1 %call147 to i64, !dbg !364
  %not.cmp = icmp eq i64 %p.nat148, 0, !dbg !364
  %not = zext i1 %not.cmp to i64, !dbg !364
  %cond149 = trunc i64 %not to i1, !dbg !364
  br i1 %cond149, label %then150, label %else151, !dbg !364

then150:                                          ; preds = %merge145
  ret i1 false, !dbg !365

else151:                                          ; preds = %merge145
  br label %merge152, !dbg !365

merge152:                                         ; preds = %else151
  %call153 = call i64 @FieldExpr.__field_get_field(i64 %payload131), !dbg !366
  %fname = alloca i64, align 8, !dbg !366
  store i64 %call153, ptr %fname, align 8, !dbg !366
    #dbg_declare(ptr %fname, !333, !DIExpression(), !367)
  %a.ptr154 = inttoptr i64 %call153 to ptr, !dbg !366
  %call155 = call i1 @__expr_str_eq(ptr %a.ptr154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !366
  %p.nat156 = zext i1 %call155 to i64, !dbg !366
  %cond157 = trunc i64 %p.nat156 to i1, !dbg !366
  br i1 %cond157, label %then158, label %else159, !dbg !366

then158:                                          ; preds = %merge152
  ret i1 true, !dbg !368

else159:                                          ; preds = %merge152
  br label %merge160, !dbg !368

merge160:                                         ; preds = %else159
  %a.ptr161 = inttoptr i64 %call153 to ptr, !dbg !368
  %call162 = call i1 @__expr_str_eq(ptr %a.ptr161, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !368
  %p.nat163 = zext i1 %call162 to i64, !dbg !368
  %cond164 = trunc i64 %p.nat163 to i1, !dbg !368
  br i1 %cond164, label %then165, label %else166, !dbg !368

then165:                                          ; preds = %merge160
  ret i1 true, !dbg !369

else166:                                          ; preds = %merge160
  br label %merge167, !dbg !369

merge167:                                         ; preds = %else166
  %a.ptr168 = inttoptr i64 %call153 to ptr, !dbg !369
  %call169 = call i1 @__expr_str_eq(ptr %a.ptr168, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !369
  %p.nat170 = zext i1 %call169 to i64, !dbg !369
  %cond171 = trunc i64 %p.nat170 to i1, !dbg !369
  br i1 %cond171, label %then172, label %else173, !dbg !369

then172:                                          ; preds = %merge167
  ret i1 true, !dbg !370

else173:                                          ; preds = %merge167
  br label %merge174, !dbg !370

merge174:                                         ; preds = %else173
  ret i1 false, !dbg !363

match.arm175:                                     ; preds = %match.next128
  %subj.ptr2182 = inttoptr i64 %v.i64 to ptr, !dbg !363
  %pay.ptr183 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2182, i32 0, i32 1, !dbg !363
  %payload184 = load i64, ptr %pay.ptr183, align 8, !dbg !363
  %call185 = call i64 @BinaryExpr.__field_get_op(i64 %payload184), !dbg !363
  %etag = call i64 @TokenKind.Plus(), !dbg !363
  %eq = icmp eq i64 %call185, %etag, !dbg !363
  %eq.i64 = zext i1 %eq to i64, !dbg !363
  %cond186 = trunc i64 %eq.i64 to i1, !dbg !363
  br i1 %cond186, label %then187, label %else188, !dbg !363

match.next181:                                    ; preds = %match.next128
  br label %match.arm210, !dbg !371

then187:                                          ; preds = %match.arm175
  %call190 = call i64 @BinaryExpr.__field_get_left(i64 %payload184), !dbg !372
  %left = alloca i64, align 8, !dbg !372
  store i64 %call190, ptr %left, align 8, !dbg !372
    #dbg_declare(ptr %left, !334, !DIExpression(), !373)
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !372
  %a.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !372
  %a.ptr193 = inttoptr i64 %call190 to ptr, !dbg !372
  %call194 = call i1 @expr_is_string(ptr %a.ptr192, ptr %a.ptr193), !dbg !372
  %p.nat195 = zext i1 %call194 to i64, !dbg !372
  %cond196 = trunc i64 %p.nat195 to i1, !dbg !372
  br i1 %cond196, label %then197, label %else198, !dbg !372

else188:                                          ; preds = %match.arm175
  br label %merge189, !dbg !374

merge189:                                         ; preds = %else188, %merge209
  %ifval = phi i64 [ 0, %merge209 ], [ 0, %else188 ], !dbg !374
  ret i1 false, !dbg !371

then197:                                          ; preds = %then187
  ret i1 true, !dbg !375

else198:                                          ; preds = %then187
  br label %merge199, !dbg !375

merge199:                                         ; preds = %else198
  %call200 = call i64 @BinaryExpr.__field_get_right(i64 %payload184), !dbg !376
  %right = alloca i64, align 8, !dbg !376
  store i64 %call200, ptr %right, align 8, !dbg !376
    #dbg_declare(ptr %right, !335, !DIExpression(), !377)
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !376
  %a.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !376
  %a.ptr203 = inttoptr i64 %call200 to ptr, !dbg !376
  %call204 = call i1 @expr_is_string(ptr %a.ptr202, ptr %a.ptr203), !dbg !376
  %p.nat205 = zext i1 %call204 to i64, !dbg !376
  %cond206 = trunc i64 %p.nat205 to i1, !dbg !376
  br i1 %cond206, label %then207, label %else208, !dbg !376

then207:                                          ; preds = %merge199
  ret i1 true, !dbg !374

else208:                                          ; preds = %merge199
  br label %merge209, !dbg !374

merge209:                                         ; preds = %else208
  br label %merge189, !dbg !374

match.arm210:                                     ; preds = %match.next181
  ret i1 false, !dbg !336
}

define ptr @detect_callee_name(ptr %0, ptr %1) !dbg !378 {
entry:
  %ctx = alloca ptr, align 8, !dbg !337
  store ptr %0, ptr %ctx, align 8, !dbg !337
  %ce = alloca ptr, align 8, !dbg !337
  store ptr %1, ptr %ce, align 8, !dbg !337
  %ce1 = load i64, ptr %ce, align 8, !dbg !337
  %call = call i64 @CallExpr.__field_get_func(i64 %ce1), !dbg !337
  %match.res = alloca i64, align 8, !dbg !337
  store i64 0, ptr %match.res, align 8, !dbg !337
  %is.null = icmp eq i64 %call, 0, !dbg !337
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !337

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %call to ptr, !dbg !337
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !337
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !337
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !337
  br label %tag.done, !dbg !337

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %call, 255, !dbg !337
  br label %tag.done, !dbg !337

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !337
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !337
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !337
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !337
  %ctag = zext i8 %ctag.i8 to i64, !dbg !337
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !337
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !337

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !379
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !380

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call to ptr, !dbg !337
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !337
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !337
  %call2 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !381
  %ret.ptr = inttoptr i64 %call2 to ptr, !dbg !381
  ret ptr %ret.ptr, !dbg !381

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @Expr.Field(), !dbg !381
  %ctag.ptr5 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !381
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !381
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !381
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !381
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !381

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %call to ptr, !dbg !381
  %pay.ptr11 = getelementptr inbounds nuw %Expr, ptr %subj.ptr210, i32 0, i32 1, !dbg !381
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !381
  %call13 = call i64 @FieldExpr.__field_get_field(i64 %payload12), !dbg !382
  %ret.ptr14 = inttoptr i64 %call13 to ptr, !dbg !382
  ret ptr %ret.ptr14, !dbg !382

match.next9:                                      ; preds = %match.next
  br label %match.arm15, !dbg !382

match.arm15:                                      ; preds = %match.next9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !379
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define ptr @infer_field_expr_type(ptr %0, ptr %1) !dbg !383 {
entry:
  %ctx = alloca ptr, align 8, !dbg !380
  store ptr %0, ptr %ctx, align 8, !dbg !380
  %expr = alloca ptr, align 8, !dbg !380
  store ptr %1, ptr %expr, align 8, !dbg !380
  %expr1 = load ptr, ptr %expr, align 8, !dbg !380
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !380
  %match.res = alloca i64, align 8, !dbg !380
  store i64 0, ptr %match.res, align 8, !dbg !380
  %is.null = icmp eq i64 %v.i64, 0, !dbg !380
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !380

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !380
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !380
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !380
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !380
  br label %tag.done, !dbg !380

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !380
  br label %tag.done, !dbg !380

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !380
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !380
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !380
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !380
  %ctag = zext i8 %ctag.i8 to i64, !dbg !380
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !380
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !380

match.end:                                        ; preds = %match.arm51, %merge47, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !389
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !390

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !380
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !380
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !380
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !391
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !391
  %call3 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx2, i64 %call), !dbg !391
  %ret.ptr = inttoptr i64 %call3 to ptr, !dbg !391
  ret ptr %ret.ptr, !dbg !391

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.Field(), !dbg !391
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !391
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !391
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !391
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !391
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !391

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !391
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !391
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !391
  %call14 = call i64 @FieldExpr.__field_get_x(i64 %payload13), !dbg !392
  %fx = alloca i64, align 8, !dbg !392
  store i64 %call14, ptr %fx, align 8, !dbg !392
    #dbg_declare(ptr %fx, !385, !DIExpression(), !393)
  %call15 = call i64 @FieldExpr.__field_get_field(i64 %payload13), !dbg !394
  %ff = alloca i64, align 8, !dbg !394
  store i64 %call15, ptr %ff, align 8, !dbg !394
    #dbg_declare(ptr %ff, !386, !DIExpression(), !395)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !396
  %a.ptr = inttoptr i64 %ctx16 to ptr, !dbg !396
  %a.ptr17 = inttoptr i64 %call14 to ptr, !dbg !396
  %call18 = call ptr @infer_field_expr_type(ptr %a.ptr, ptr %a.ptr17), !dbg !396
  %r.nat = ptrtoint ptr %call18 to i64, !dbg !396
  %recv_type = alloca i64, align 8, !dbg !396
  store i64 %r.nat, ptr %recv_type, align 8, !dbg !396
    #dbg_declare(ptr %recv_type, !387, !DIExpression(), !397)
  %a.ptr19 = inttoptr i64 %r.nat to ptr, !dbg !396
  %call20 = call i1 @__expr_str_eq(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !396
  %p.nat = zext i1 %call20 to i64, !dbg !396
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !396
  %not = zext i1 %not.cmp to i64, !dbg !396
  %cond = trunc i64 %not to i1, !dbg !396
  br i1 %cond, label %then, label %else, !dbg !396

match.next10:                                     ; preds = %match.next
  %ctor.ptr25 = call ptr @Expr.Call(), !dbg !398
  %ctag.ptr26 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr25, i32 0, i32 0, !dbg !398
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !398
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !398
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !398
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !398

then:                                             ; preds = %match.arm4
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !398
  %call22 = call i64 @CodegenCtx.lookup_struct_field_type(i64 %ctx21, i64 %r.nat, i64 %call15), !dbg !398
  %ret.ptr23 = inttoptr i64 %call22 to ptr, !dbg !398
  ret ptr %ret.ptr23, !dbg !398

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !398

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !398
  br label %match.end, !dbg !398

match.arm24:                                      ; preds = %match.next10
  %subj.ptr231 = inttoptr i64 %v.i64 to ptr, !dbg !398
  %pay.ptr32 = getelementptr inbounds nuw %Expr, ptr %subj.ptr231, i32 0, i32 1, !dbg !398
  %payload33 = load i64, ptr %pay.ptr32, align 8, !dbg !398
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !399
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !399
  %a.ptr36 = inttoptr i64 %payload33 to ptr, !dbg !399
  %call37 = call ptr @detect_callee_name(ptr %a.ptr35, ptr %a.ptr36), !dbg !399
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !399
  %cn = alloca i64, align 8, !dbg !399
  store i64 %r.nat38, ptr %cn, align 8, !dbg !399
    #dbg_declare(ptr %cn, !388, !DIExpression(), !400)
  %a.ptr39 = inttoptr i64 %r.nat38 to ptr, !dbg !399
  %call40 = call i1 @__expr_str_eq(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !399
  %p.nat41 = zext i1 %call40 to i64, !dbg !399
  %not.cmp42 = icmp eq i64 %p.nat41, 0, !dbg !399
  %not43 = zext i1 %not.cmp42 to i64, !dbg !399
  %cond44 = trunc i64 %not43 to i1, !dbg !399
  br i1 %cond44, label %then45, label %else46, !dbg !399

match.next30:                                     ; preds = %match.next10
  br label %match.arm51, !dbg !389

then45:                                           ; preds = %match.arm24
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !389
  %call49 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx48, i64 %r.nat38), !dbg !389
  %ret.ptr50 = inttoptr i64 %call49 to ptr, !dbg !389
  ret ptr %ret.ptr50, !dbg !389

else46:                                           ; preds = %match.arm24
  br label %merge47, !dbg !389

merge47:                                          ; preds = %else46
  store i64 0, ptr %match.res, align 8, !dbg !389
  br label %match.end, !dbg !389

match.arm51:                                      ; preds = %match.next30
  br label %match.end, !dbg !389
}

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @TokenKind.Plus()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_struct_field_type(i64, i64, i64)

define i1 @expr_is_float(ptr %0, ptr %1) !dbg !401 {
entry:
  %ctx = alloca ptr, align 8, !dbg !390
  store ptr %0, ptr %ctx, align 8, !dbg !390
  %expr = alloca ptr, align 8, !dbg !390
  store ptr %1, ptr %expr, align 8, !dbg !390
  %expr1 = load ptr, ptr %expr, align 8, !dbg !390
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !390
  %match.res = alloca i64, align 8, !dbg !390
  store i64 0, ptr %match.res, align 8, !dbg !390
  %is.null = icmp eq i64 %v.i64, 0, !dbg !390
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !390

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !390
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !390
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !390
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !390
  br label %tag.done, !dbg !390

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !390
  br label %tag.done, !dbg !390

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !390
  %ctor.ptr = call ptr @Expr.FloatLit(), !dbg !390
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !390
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !390
  %ctag = zext i8 %ctag.i8 to i64, !dbg !390
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !390
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !390

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !410
  ret i1 false, !dbg !411

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !390
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !390
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !390
  ret i1 true, !dbg !412

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.Ident(), !dbg !412
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !412
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !412
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !412
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !412
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !412

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !412
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !412
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !412
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !413
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload11), !dbg !413
  %call13 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx12, i64 %call), !dbg !413
  %t = alloca i64, align 8, !dbg !413
  store i64 %call13, ptr %t, align 8, !dbg !413
    #dbg_declare(ptr %t, !403, !DIExpression(), !414)
  %a.ptr = inttoptr i64 %call13 to ptr, !dbg !413
  %call14 = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !413
  %p.nat = zext i1 %call14 to i64, !dbg !413
  %cond = trunc i64 %p.nat to i1, !dbg !413
  br i1 %cond, label %then, label %else, !dbg !413

match.next8:                                      ; preds = %match.next
  %ctor.ptr23 = call ptr @Expr.Call(), !dbg !415
  %ctag.ptr24 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !415
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !415
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !415
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !415
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !415

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !416

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !416

merge:                                            ; preds = %else
  %a.ptr15 = inttoptr i64 %call13 to ptr, !dbg !416
  %call16 = call i1 @__expr_str_eq(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !416
  %p.nat17 = zext i1 %call16 to i64, !dbg !416
  %cond18 = trunc i64 %p.nat17 to i1, !dbg !416
  br i1 %cond18, label %then19, label %else20, !dbg !416

then19:                                           ; preds = %merge
  ret i1 true, !dbg !417

else20:                                           ; preds = %merge
  br label %merge21, !dbg !417

merge21:                                          ; preds = %else20
  ret i1 false, !dbg !415

match.arm22:                                      ; preds = %match.next8
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !415
  %pay.ptr30 = getelementptr inbounds nuw %Expr, ptr %subj.ptr229, i32 0, i32 1, !dbg !415
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !415
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !418
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !418
  %a.ptr34 = inttoptr i64 %payload31 to ptr, !dbg !418
  %call35 = call ptr @detect_callee_name(ptr %a.ptr33, ptr %a.ptr34), !dbg !418
  %r.nat = ptrtoint ptr %call35 to i64, !dbg !418
  %callee_name = alloca i64, align 8, !dbg !418
  store i64 %r.nat, ptr %callee_name, align 8, !dbg !418
    #dbg_declare(ptr %callee_name, !404, !DIExpression(), !419)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !420
  %call37 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx36, i64 %r.nat), !dbg !420
  %ret_type = alloca i64, align 8, !dbg !420
  store i64 %call37, ptr %ret_type, align 8, !dbg !420
    #dbg_declare(ptr %ret_type, !405, !DIExpression(), !421)
  %a.ptr38 = inttoptr i64 %call37 to ptr, !dbg !420
  %call39 = call i1 @__expr_str_eq(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !420
  %p.nat40 = zext i1 %call39 to i64, !dbg !420
  %cond41 = trunc i64 %p.nat40 to i1, !dbg !420
  br i1 %cond41, label %then42, label %else43, !dbg !420

match.next28:                                     ; preds = %match.next8
  %ctor.ptr53 = call ptr @Expr.Field(), !dbg !422
  %ctag.ptr54 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr53, i32 0, i32 0, !dbg !422
  %ctag.i855 = load i8, ptr %ctag.ptr54, align 1, !dbg !422
  %ctag56 = zext i8 %ctag.i855 to i64, !dbg !422
  %match.cmp57 = icmp eq i64 %tag, %ctag56, !dbg !422
  br i1 %match.cmp57, label %match.arm52, label %match.next58, !dbg !422

then42:                                           ; preds = %match.arm22
  ret i1 true, !dbg !423

else43:                                           ; preds = %match.arm22
  br label %merge44, !dbg !423

merge44:                                          ; preds = %else43
  %a.ptr45 = inttoptr i64 %call37 to ptr, !dbg !423
  %call46 = call i1 @__expr_str_eq(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !423
  %p.nat47 = zext i1 %call46 to i64, !dbg !423
  %cond48 = trunc i64 %p.nat47 to i1, !dbg !423
  br i1 %cond48, label %then49, label %else50, !dbg !423

then49:                                           ; preds = %merge44
  ret i1 true, !dbg !424

else50:                                           ; preds = %merge44
  br label %merge51, !dbg !424

merge51:                                          ; preds = %else50
  ret i1 false, !dbg !422

match.arm52:                                      ; preds = %match.next28
  %subj.ptr259 = inttoptr i64 %v.i64 to ptr, !dbg !422
  %pay.ptr60 = getelementptr inbounds nuw %Expr, ptr %subj.ptr259, i32 0, i32 1, !dbg !422
  %payload61 = load i64, ptr %pay.ptr60, align 8, !dbg !422
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !425
  %expr63 = load ptr, ptr %expr, align 8, !dbg !425
  %v.i6464 = ptrtoint ptr %expr63 to i64, !dbg !425
  %a.ptr65 = inttoptr i64 %ctx62 to ptr, !dbg !425
  %a.ptr66 = inttoptr i64 %v.i6464 to ptr, !dbg !425
  %call67 = call ptr @infer_field_expr_type(ptr %a.ptr65, ptr %a.ptr66), !dbg !425
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !425
  %ft = alloca i64, align 8, !dbg !425
  store i64 %r.nat68, ptr %ft, align 8, !dbg !425
    #dbg_declare(ptr %ft, !406, !DIExpression(), !426)
  %a.ptr69 = inttoptr i64 %r.nat68 to ptr, !dbg !425
  %call70 = call i1 @__expr_str_eq(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !425
  %p.nat71 = zext i1 %call70 to i64, !dbg !425
  %cond72 = trunc i64 %p.nat71 to i1, !dbg !425
  br i1 %cond72, label %then73, label %else74, !dbg !425

match.next58:                                     ; preds = %match.next28
  %ctor.ptr84 = call ptr @Expr.Unary(), !dbg !427
  %ctag.ptr85 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr84, i32 0, i32 0, !dbg !427
  %ctag.i886 = load i8, ptr %ctag.ptr85, align 1, !dbg !427
  %ctag87 = zext i8 %ctag.i886 to i64, !dbg !427
  %match.cmp88 = icmp eq i64 %tag, %ctag87, !dbg !427
  br i1 %match.cmp88, label %match.arm83, label %match.next89, !dbg !427

then73:                                           ; preds = %match.arm52
  ret i1 true, !dbg !428

else74:                                           ; preds = %match.arm52
  br label %merge75, !dbg !428

merge75:                                          ; preds = %else74
  %a.ptr76 = inttoptr i64 %r.nat68 to ptr, !dbg !428
  %call77 = call i1 @__expr_str_eq(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !428
  %p.nat78 = zext i1 %call77 to i64, !dbg !428
  %cond79 = trunc i64 %p.nat78 to i1, !dbg !428
  br i1 %cond79, label %then80, label %else81, !dbg !428

then80:                                           ; preds = %merge75
  ret i1 true, !dbg !429

else81:                                           ; preds = %merge75
  br label %merge82, !dbg !429

merge82:                                          ; preds = %else81
  ret i1 false, !dbg !427

match.arm83:                                      ; preds = %match.next58
  %subj.ptr290 = inttoptr i64 %v.i64 to ptr, !dbg !427
  %pay.ptr91 = getelementptr inbounds nuw %Expr, ptr %subj.ptr290, i32 0, i32 1, !dbg !427
  %payload92 = load i64, ptr %pay.ptr91, align 8, !dbg !427
  %call93 = call i64 @UnaryExpr.__field_get_x(i64 %payload92), !dbg !430
  %inner = alloca i64, align 8, !dbg !430
  store i64 %call93, ptr %inner, align 8, !dbg !430
    #dbg_declare(ptr %inner, !407, !DIExpression(), !431)
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !432
  %a.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !432
  %a.ptr96 = inttoptr i64 %call93 to ptr, !dbg !432
  %call97 = call i1 @expr_is_float(ptr %a.ptr95, ptr %a.ptr96), !dbg !432
  %p.nat98 = zext i1 %call97 to i64, !dbg !432
  %r.i1 = trunc i64 %p.nat98 to i1, !dbg !432
  ret i1 %r.i1, !dbg !432

match.next89:                                     ; preds = %match.next58
  %ctor.ptr100 = call ptr @Expr.Binary(), !dbg !432
  %ctag.ptr101 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr100, i32 0, i32 0, !dbg !432
  %ctag.i8102 = load i8, ptr %ctag.ptr101, align 1, !dbg !432
  %ctag103 = zext i8 %ctag.i8102 to i64, !dbg !432
  %match.cmp104 = icmp eq i64 %tag, %ctag103, !dbg !432
  br i1 %match.cmp104, label %match.arm99, label %match.next105, !dbg !432

match.arm99:                                      ; preds = %match.next89
  %subj.ptr2106 = inttoptr i64 %v.i64 to ptr, !dbg !432
  %pay.ptr107 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2106, i32 0, i32 1, !dbg !432
  %payload108 = load i64, ptr %pay.ptr107, align 8, !dbg !432
  %call109 = call i64 @BinaryExpr.__field_get_left(i64 %payload108), !dbg !433
  %left = alloca i64, align 8, !dbg !433
  store i64 %call109, ptr %left, align 8, !dbg !433
    #dbg_declare(ptr %left, !408, !DIExpression(), !434)
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !433
  %a.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !433
  %a.ptr112 = inttoptr i64 %call109 to ptr, !dbg !433
  %call113 = call i1 @expr_is_float(ptr %a.ptr111, ptr %a.ptr112), !dbg !433
  %p.nat114 = zext i1 %call113 to i64, !dbg !433
  %cond115 = trunc i64 %p.nat114 to i1, !dbg !433
  br i1 %cond115, label %then116, label %else117, !dbg !433

match.next105:                                    ; preds = %match.next89
  br label %match.arm129, !dbg !435

then116:                                          ; preds = %match.arm99
  ret i1 true, !dbg !436

else117:                                          ; preds = %match.arm99
  br label %merge118, !dbg !436

merge118:                                         ; preds = %else117
  %call119 = call i64 @BinaryExpr.__field_get_right(i64 %payload108), !dbg !437
  %right = alloca i64, align 8, !dbg !437
  store i64 %call119, ptr %right, align 8, !dbg !437
    #dbg_declare(ptr %right, !409, !DIExpression(), !438)
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !437
  %a.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !437
  %a.ptr122 = inttoptr i64 %call119 to ptr, !dbg !437
  %call123 = call i1 @expr_is_float(ptr %a.ptr121, ptr %a.ptr122), !dbg !437
  %p.nat124 = zext i1 %call123 to i64, !dbg !437
  %cond125 = trunc i64 %p.nat124 to i1, !dbg !437
  br i1 %cond125, label %then126, label %else127, !dbg !437

then126:                                          ; preds = %merge118
  ret i1 true, !dbg !439

else127:                                          ; preds = %merge118
  br label %merge128, !dbg !439

merge128:                                         ; preds = %else127
  ret i1 false, !dbg !435

match.arm129:                                     ; preds = %match.next105
  ret i1 false, !dbg !410
}

declare i64 @UnaryExpr.__field_get_x(i64)

define internal i64 @float_binop(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !440 {
entry:
  %ctx = alloca ptr, align 8, !dbg !411
  store ptr %0, ptr %ctx, align 8, !dbg !411
  %lhs = alloca i64, align 8, !dbg !411
  store i64 %1, ptr %lhs, align 8, !dbg !411
  %rhs = alloca i64, align 8, !dbg !411
  store i64 %2, ptr %rhs, align 8, !dbg !411
  %op = alloca i64, align 8, !dbg !411
  store i64 %3, ptr %op, align 8, !dbg !411
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !446
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !446
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !446
  %b = alloca i64, align 8, !dbg !446
  store i64 %fget, ptr %b, align 8, !dbg !446
    #dbg_declare(ptr %b, !442, !DIExpression(), !447)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !448
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !448
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !448
  %fget5 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr4), !dbg !448
  %call = call i64 @LLVMBuildBitCast(i64 %fget, i64 %lhs2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !448
  %fl = alloca i64, align 8, !dbg !448
  store i64 %call, ptr %fl, align 8, !dbg !448
    #dbg_declare(ptr %fl, !443, !DIExpression(), !449)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !450
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !450
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !450
  %fget9 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr8), !dbg !450
  %call10 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %rhs6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !450
  %fr = alloca i64, align 8, !dbg !450
  store i64 %call10, ptr %fr, align 8, !dbg !450
    #dbg_declare(ptr %fr, !444, !DIExpression(), !451)
  %result = alloca i64, align 8, !dbg !452
  store i64 0, ptr %result, align 8, !dbg !452
    #dbg_declare(ptr %result, !445, !DIExpression(), !453)
  %op11 = load i64, ptr %op, align 8, !dbg !452
  %eq = icmp eq i64 %op11, 0, !dbg !452
  %eq.i64 = zext i1 %eq to i64, !dbg !452
  %cond = trunc i64 %eq.i64 to i1, !dbg !452
  br i1 %cond, label %then, label %else, !dbg !452

then:                                             ; preds = %entry
  %call12 = call i64 @LLVMBuildFAdd(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !454
  store i64 %call12, ptr %result, align 8, !dbg !454
  br label %merge, !dbg !454

else:                                             ; preds = %entry
  br label %merge, !dbg !454

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !454
  %op13 = load i64, ptr %op, align 8, !dbg !454
  %eq14 = icmp eq i64 %op13, 1, !dbg !454
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !454
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !454
  br i1 %cond16, label %then17, label %else18, !dbg !454

then17:                                           ; preds = %merge
  %call20 = call i64 @LLVMBuildFSub(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !455
  store i64 %call20, ptr %result, align 8, !dbg !455
  br label %merge19, !dbg !455

else18:                                           ; preds = %merge
  br label %merge19, !dbg !455

merge19:                                          ; preds = %else18, %then17
  %ifval21 = phi i64 [ %call20, %then17 ], [ 0, %else18 ], !dbg !455
  %op22 = load i64, ptr %op, align 8, !dbg !455
  %eq23 = icmp eq i64 %op22, 2, !dbg !455
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !455
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !455
  br i1 %cond25, label %then26, label %else27, !dbg !455

then26:                                           ; preds = %merge19
  %call29 = call i64 @LLVMBuildFMul(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !456
  store i64 %call29, ptr %result, align 8, !dbg !456
  br label %merge28, !dbg !456

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !456

merge28:                                          ; preds = %else27, %then26
  %ifval30 = phi i64 [ %call29, %then26 ], [ 0, %else27 ], !dbg !456
  %op31 = load i64, ptr %op, align 8, !dbg !456
  %eq32 = icmp eq i64 %op31, 3, !dbg !456
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !456
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !456
  br i1 %cond34, label %then35, label %else36, !dbg !456

then35:                                           ; preds = %merge28
  %call38 = call i64 @LLVMBuildFDiv(i64 %fget, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !457
  store i64 %call38, ptr %result, align 8, !dbg !457
  br label %merge37, !dbg !457

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !457

merge37:                                          ; preds = %else36, %then35
  %ifval39 = phi i64 [ %call38, %then35 ], [ 0, %else36 ], !dbg !457
  %result40 = load i64, ptr %result, align 8, !dbg !458
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !458
  %a.ptr = inttoptr i64 %ctx41 to ptr, !dbg !458
  %call42 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !458
  %call43 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %result40, i64 %call42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !458
  ret i64 %call43, !dbg !458
}

define internal i64 @float_cmp(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !131 {
entry:
  %ctx = alloca ptr, align 8, !dbg !458
  store ptr %0, ptr %ctx, align 8, !dbg !458
  %lhs = alloca i64, align 8, !dbg !458
  store i64 %1, ptr %lhs, align 8, !dbg !458
  %rhs = alloca i64, align 8, !dbg !458
  store i64 %2, ptr %rhs, align 8, !dbg !458
  %pred = alloca i64, align 8, !dbg !458
  store i64 %3, ptr %pred, align 8, !dbg !458
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !459
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !459
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !459
  %b = alloca i64, align 8, !dbg !459
  store i64 %fget, ptr %b, align 8, !dbg !459
    #dbg_declare(ptr %b, !133, !DIExpression(), !460)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !461
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !461
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !461
  %fget5 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr4), !dbg !461
  %call = call i64 @LLVMBuildBitCast(i64 %fget, i64 %lhs2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !461
  %fl = alloca i64, align 8, !dbg !461
  store i64 %call, ptr %fl, align 8, !dbg !461
    #dbg_declare(ptr %fl, !134, !DIExpression(), !462)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !463
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !463
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !463
  %fget9 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr8), !dbg !463
  %call10 = call i64 @LLVMBuildBitCast(i64 %fget, i64 %rhs6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !463
  %fr = alloca i64, align 8, !dbg !463
  store i64 %call10, ptr %fr, align 8, !dbg !463
    #dbg_declare(ptr %fr, !135, !DIExpression(), !464)
  %pred11 = load i64, ptr %pred, align 8, !dbg !465
  %call12 = call i64 @LLVMBuildFCmp(i64 %fget, i64 %pred11, i64 %call, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !465
  %cmp = alloca i64, align 8, !dbg !465
  store i64 %call12, ptr %cmp, align 8, !dbg !465
    #dbg_declare(ptr %cmp, !136, !DIExpression(), !466)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !130
  %a.ptr = inttoptr i64 %ctx13 to ptr, !dbg !130
  %call14 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !130
  %call15 = call i64 @LLVMBuildZExt(i64 %fget, i64 %call12, i64 %call14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !130
  ret i64 %call15, !dbg !130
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
!5 = !DILocation(line: 112, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "codegen_expr", linkageName: "codegen_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 149, column: 31, scope: !6)
!8 = !DILocation(line: 151, column: 5, scope: !6)
!9 = !DILocation(line: 124, column: 29, scope: !6)
!10 = !DILocation(line: 125, column: 31, scope: !6)
!11 = !DILocation(line: 126, column: 30, scope: !6)
!12 = !DILocation(line: 127, column: 32, scope: !6)
!13 = !DILocation(line: 128, column: 28, scope: !6)
!14 = !DILocation(line: 129, column: 29, scope: !6)
!15 = !DILocation(line: 130, column: 28, scope: !6)
!16 = !DILocation(line: 131, column: 27, scope: !6)
!17 = !DILocation(line: 132, column: 25, scope: !6)
!18 = !DILocation(line: 133, column: 29, scope: !6)
!19 = !DILocation(line: 134, column: 28, scope: !6)
!20 = !DILocation(line: 135, column: 28, scope: !6)
!21 = !DILocation(line: 136, column: 36, scope: !6)
!22 = !DILocation(line: 137, column: 35, scope: !6)
!23 = !DILocation(line: 138, column: 28, scope: !6)
!24 = !DILocation(line: 139, column: 32, scope: !6)
!25 = !DILocation(line: 140, column: 31, scope: !6)
!26 = !DILocation(line: 142, column: 13, scope: !6)
!27 = !DILocation(line: 144, column: 30, scope: !6)
!28 = !DILocation(line: 146, column: 13, scope: !6)
!29 = !DILocation(line: 148, column: 28, scope: !6)
!30 = distinct !DISubprogram(name: "codegen_int_lit", linkageName: "codegen_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "val", scope: !30, file: !1, line: 160, type: !33)
!33 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!34 = !DILocation(line: 160, column: 5, scope: !30)
!35 = !DILocation(line: 160, scope: !30)
!36 = !DILocation(line: 161, column: 5, scope: !30)
!37 = distinct !DISubprogram(name: "codegen_float_lit", linkageName: "codegen_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40}
!39 = !DILocalVariable(name: "len", scope: !37, file: !1, line: 165, type: !33)
!40 = !DILocalVariable(name: "float_val", scope: !37, file: !1, line: 166, type: !33)
!41 = !DILocation(line: 165, column: 5, scope: !37)
!42 = !DILocation(line: 165, scope: !37)
!43 = !DILocation(line: 166, column: 5, scope: !37)
!44 = !DILocation(line: 166, scope: !37)
!45 = !DILocation(line: 167, column: 5, scope: !37)
!46 = distinct !DISubprogram(name: "codegen_bool_lit", linkageName: "codegen_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 172, column: 9, scope: !46)
!48 = !DILocation(line: 174, column: 5, scope: !46)
!49 = distinct !DISubprogram(name: "codegen_ident", linkageName: "codegen_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54}
!51 = !DILocalVariable(name: "val", scope: !49, file: !1, line: 184, type: !33)
!52 = !DILocalVariable(name: "sym_type", scope: !49, file: !1, line: 192, type: !33)
!53 = !DILocalVariable(name: "loaded", scope: !49, file: !1, line: 194, type: !33)
!54 = !DILocalVariable(name: "fn_val", scope: !49, file: !1, line: 203, type: !33)
!55 = !DILocation(line: 184, column: 5, scope: !49)
!56 = !DILocation(line: 184, scope: !49)
!57 = !DILocation(line: 200, column: 9, scope: !49)
!58 = !DILocation(line: 203, column: 5, scope: !49)
!59 = !DILocation(line: 203, scope: !49)
!60 = !DILocation(line: 198, column: 13, scope: !49)
!61 = !DILocation(line: 192, column: 17, scope: !49)
!62 = !DILocation(line: 192, scope: !49)
!63 = !DILocation(line: 195, column: 21, scope: !49)
!64 = !DILocation(line: 194, column: 21, scope: !49)
!65 = !DILocation(line: 194, scope: !49)
!66 = !DILocation(line: 204, column: 22, scope: !49)
!67 = !DILocation(line: 205, column: 5, scope: !49)
!68 = distinct !DISubprogram(name: "codegen_binary", linkageName: "codegen_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129}
!70 = !DILocalVariable(name: "b", scope: !68, file: !1, line: 366, type: !33)
!71 = !DILocalVariable(name: "lhs", scope: !68, file: !1, line: 371, type: !33)
!72 = !DILocalVariable(name: "lhs_i1", scope: !68, file: !1, line: 373, type: !33)
!73 = !DILocalVariable(name: "fn_val", scope: !68, file: !1, line: 374, type: !33)
!74 = !DILocalVariable(name: "rhs_bb", scope: !68, file: !1, line: 375, type: !33)
!75 = !DILocalVariable(name: "merge_bb", scope: !68, file: !1, line: 376, type: !33)
!76 = !DILocalVariable(name: "lhs_bb", scope: !68, file: !1, line: 378, type: !33)
!77 = !DILocalVariable(name: "rhs", scope: !68, file: !1, line: 380, type: !33)
!78 = !DILocalVariable(name: "rhs_i1", scope: !68, file: !1, line: 381, type: !33)
!79 = !DILocalVariable(name: "rhs_exit", scope: !68, file: !1, line: 382, type: !33)
!80 = !DILocalVariable(name: "phi", scope: !68, file: !1, line: 385, type: !33)
!81 = !DILocalVariable(name: "lhs", scope: !68, file: !1, line: 390, type: !33)
!82 = !DILocalVariable(name: "lhs_i1", scope: !68, file: !1, line: 392, type: !33)
!83 = !DILocalVariable(name: "fn_val", scope: !68, file: !1, line: 393, type: !33)
!84 = !DILocalVariable(name: "rhs_bb", scope: !68, file: !1, line: 394, type: !33)
!85 = !DILocalVariable(name: "merge_bb", scope: !68, file: !1, line: 395, type: !33)
!86 = !DILocalVariable(name: "lhs_bb", scope: !68, file: !1, line: 397, type: !33)
!87 = !DILocalVariable(name: "rhs", scope: !68, file: !1, line: 399, type: !33)
!88 = !DILocalVariable(name: "rhs_exit", scope: !68, file: !1, line: 400, type: !33)
!89 = !DILocalVariable(name: "phi", scope: !68, file: !1, line: 403, type: !33)
!90 = !DILocalVariable(name: "lhs", scope: !68, file: !1, line: 410, type: !33)
!91 = !DILocalVariable(name: "rhs", scope: !68, file: !1, line: 411, type: !33)
!92 = !DILocalVariable(name: "seq_fn", scope: !68, file: !1, line: 454, type: !33)
!93 = !DILocalVariable(name: "seq_args", scope: !68, file: !1, line: 455, type: !33)
!94 = !DILocalVariable(name: "seq_ptypes", scope: !68, file: !1, line: 459, type: !33)
!95 = !DILocalVariable(name: "seq_ty", scope: !68, file: !1, line: 462, type: !33)
!96 = !DILocalVariable(name: "seq_ty", scope: !68, file: !1, line: 465, type: !33)
!97 = !DILocalVariable(name: "seq_fn", scope: !68, file: !1, line: 469, type: !33)
!98 = !DILocalVariable(name: "seq_args", scope: !68, file: !1, line: 470, type: !33)
!99 = !DILocalVariable(name: "seq_ptypes", scope: !68, file: !1, line: 474, type: !33)
!100 = !DILocalVariable(name: "seq_ty", scope: !68, file: !1, line: 477, type: !33)
!101 = !DILocalVariable(name: "seq_ty", scope: !68, file: !1, line: 480, type: !33)
!102 = !DILocalVariable(name: "cmp", scope: !68, file: !1, line: 486, type: !33)
!103 = !DILocalVariable(name: "sne_fn", scope: !68, file: !1, line: 492, type: !33)
!104 = !DILocalVariable(name: "sne_args", scope: !68, file: !1, line: 493, type: !33)
!105 = !DILocalVariable(name: "sne_ptypes", scope: !68, file: !1, line: 497, type: !33)
!106 = !DILocalVariable(name: "sne_ty", scope: !68, file: !1, line: 500, type: !33)
!107 = !DILocalVariable(name: "eq_result", scope: !68, file: !1, line: 501, type: !33)
!108 = !DILocalVariable(name: "zero", scope: !68, file: !1, line: 502, type: !33)
!109 = !DILocalVariable(name: "neq", scope: !68, file: !1, line: 503, type: !33)
!110 = !DILocalVariable(name: "sne_ty", scope: !68, file: !1, line: 506, type: !33)
!111 = !DILocalVariable(name: "eq_result", scope: !68, file: !1, line: 507, type: !33)
!112 = !DILocalVariable(name: "zero", scope: !68, file: !1, line: 508, type: !33)
!113 = !DILocalVariable(name: "neq", scope: !68, file: !1, line: 509, type: !33)
!114 = !DILocalVariable(name: "sne_fn", scope: !68, file: !1, line: 513, type: !33)
!115 = !DILocalVariable(name: "sne_args", scope: !68, file: !1, line: 514, type: !33)
!116 = !DILocalVariable(name: "sne_ptypes", scope: !68, file: !1, line: 518, type: !33)
!117 = !DILocalVariable(name: "sne_ty", scope: !68, file: !1, line: 521, type: !33)
!118 = !DILocalVariable(name: "eq_result", scope: !68, file: !1, line: 522, type: !33)
!119 = !DILocalVariable(name: "zero", scope: !68, file: !1, line: 523, type: !33)
!120 = !DILocalVariable(name: "neq", scope: !68, file: !1, line: 524, type: !33)
!121 = !DILocalVariable(name: "sne_ty", scope: !68, file: !1, line: 527, type: !33)
!122 = !DILocalVariable(name: "eq_result", scope: !68, file: !1, line: 528, type: !33)
!123 = !DILocalVariable(name: "zero", scope: !68, file: !1, line: 529, type: !33)
!124 = !DILocalVariable(name: "neq", scope: !68, file: !1, line: 530, type: !33)
!125 = !DILocalVariable(name: "cmp", scope: !68, file: !1, line: 536, type: !33)
!126 = !DILocalVariable(name: "cmp", scope: !68, file: !1, line: 543, type: !33)
!127 = !DILocalVariable(name: "cmp", scope: !68, file: !1, line: 550, type: !33)
!128 = !DILocalVariable(name: "cmp", scope: !68, file: !1, line: 557, type: !33)
!129 = !DILocalVariable(name: "cmp", scope: !68, file: !1, line: 564, type: !33)
!130 = !DILocation(line: 362, column: 5, scope: !131)
!131 = distinct !DISubprogram(name: "float_cmp", linkageName: "float_cmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134, !135, !136}
!133 = !DILocalVariable(name: "b", scope: !131, file: !1, line: 358, type: !33)
!134 = !DILocalVariable(name: "fl", scope: !131, file: !1, line: 359, type: !33)
!135 = !DILocalVariable(name: "fr", scope: !131, file: !1, line: 360, type: !33)
!136 = !DILocalVariable(name: "cmp", scope: !131, file: !1, line: 361, type: !33)
!137 = !DILocation(line: 366, column: 5, scope: !68)
!138 = !DILocation(line: 366, scope: !68)
!139 = !DILocation(line: 405, column: 13, scope: !68)
!140 = !DILocation(line: 410, column: 5, scope: !68)
!141 = !DILocation(line: 410, scope: !68)
!142 = !DILocation(line: 411, column: 5, scope: !68)
!143 = !DILocation(line: 411, scope: !68)
!144 = !DILocation(line: 371, column: 13, scope: !68)
!145 = !DILocation(line: 371, scope: !68)
!146 = !DILocation(line: 387, column: 13, scope: !68)
!147 = !DILocation(line: 372, column: 27, scope: !68)
!148 = !DILocation(line: 373, column: 13, scope: !68)
!149 = !DILocation(line: 373, scope: !68)
!150 = !DILocation(line: 374, column: 13, scope: !68)
!151 = !DILocation(line: 374, scope: !68)
!152 = !DILocation(line: 375, column: 13, scope: !68)
!153 = !DILocation(line: 375, scope: !68)
!154 = !DILocation(line: 376, column: 13, scope: !68)
!155 = !DILocation(line: 376, scope: !68)
!156 = !DILocation(line: 378, column: 13, scope: !68)
!157 = !DILocation(line: 378, scope: !68)
!158 = !DILocation(line: 380, column: 13, scope: !68)
!159 = !DILocation(line: 380, scope: !68)
!160 = !DILocation(line: 381, column: 13, scope: !68)
!161 = !DILocation(line: 381, scope: !68)
!162 = !DILocation(line: 382, column: 13, scope: !68)
!163 = !DILocation(line: 382, scope: !68)
!164 = !DILocation(line: 385, column: 13, scope: !68)
!165 = !DILocation(line: 385, scope: !68)
!166 = !DILocation(line: 390, column: 13, scope: !68)
!167 = !DILocation(line: 390, scope: !68)
!168 = !DILocation(line: 391, column: 27, scope: !68)
!169 = !DILocation(line: 392, column: 13, scope: !68)
!170 = !DILocation(line: 392, scope: !68)
!171 = !DILocation(line: 393, column: 13, scope: !68)
!172 = !DILocation(line: 393, scope: !68)
!173 = !DILocation(line: 394, column: 13, scope: !68)
!174 = !DILocation(line: 394, scope: !68)
!175 = !DILocation(line: 395, column: 13, scope: !68)
!176 = !DILocation(line: 395, scope: !68)
!177 = !DILocation(line: 397, column: 13, scope: !68)
!178 = !DILocation(line: 397, scope: !68)
!179 = !DILocation(line: 399, column: 13, scope: !68)
!180 = !DILocation(line: 399, scope: !68)
!181 = !DILocation(line: 400, column: 13, scope: !68)
!182 = !DILocation(line: 400, scope: !68)
!183 = !DILocation(line: 403, column: 13, scope: !68)
!184 = !DILocation(line: 403, scope: !68)
!185 = !DILocation(line: 414, column: 19, scope: !68)
!186 = !DILocation(line: 415, column: 19, scope: !68)
!187 = !DILocation(line: 569, column: 13, scope: !68)
!188 = !DILocation(line: 572, column: 5, scope: !68)
!189 = !DILocation(line: 425, column: 13, scope: !68)
!190 = !DILocation(line: 420, column: 17, scope: !68)
!191 = !DILocation(line: 423, column: 17, scope: !68)
!192 = !DILocation(line: 431, column: 13, scope: !68)
!193 = !DILocation(line: 429, column: 17, scope: !68)
!194 = !DILocation(line: 437, column: 13, scope: !68)
!195 = !DILocation(line: 435, column: 17, scope: !68)
!196 = !DILocation(line: 443, column: 13, scope: !68)
!197 = !DILocation(line: 441, column: 17, scope: !68)
!198 = !DILocation(line: 445, column: 32, scope: !68)
!199 = !DILocation(line: 446, column: 28, scope: !68)
!200 = !DILocation(line: 447, column: 29, scope: !68)
!201 = !DILocation(line: 448, column: 30, scope: !68)
!202 = !DILocation(line: 449, column: 28, scope: !68)
!203 = !DILocation(line: 450, column: 28, scope: !68)
!204 = !DILocation(line: 487, column: 13, scope: !68)
!205 = !DILocation(line: 454, column: 17, scope: !68)
!206 = !DILocation(line: 454, scope: !68)
!207 = !DILocation(line: 455, column: 17, scope: !68)
!208 = !DILocation(line: 455, scope: !68)
!209 = !DILocation(line: 466, column: 17, scope: !68)
!210 = !DILocation(line: 459, column: 21, scope: !68)
!211 = !DILocation(line: 459, scope: !68)
!212 = !DILocation(line: 462, column: 21, scope: !68)
!213 = !DILocation(line: 462, scope: !68)
!214 = !DILocation(line: 463, column: 21, scope: !68)
!215 = !DILocation(line: 465, column: 17, scope: !68)
!216 = !DILocation(line: 465, scope: !68)
!217 = !DILocation(line: 469, column: 17, scope: !68)
!218 = !DILocation(line: 469, scope: !68)
!219 = !DILocation(line: 470, column: 17, scope: !68)
!220 = !DILocation(line: 470, scope: !68)
!221 = !DILocation(line: 481, column: 17, scope: !68)
!222 = !DILocation(line: 474, column: 21, scope: !68)
!223 = !DILocation(line: 474, scope: !68)
!224 = !DILocation(line: 477, column: 21, scope: !68)
!225 = !DILocation(line: 477, scope: !68)
!226 = !DILocation(line: 478, column: 21, scope: !68)
!227 = !DILocation(line: 480, column: 17, scope: !68)
!228 = !DILocation(line: 480, scope: !68)
!229 = !DILocation(line: 484, column: 17, scope: !68)
!230 = !DILocation(line: 486, column: 13, scope: !68)
!231 = !DILocation(line: 486, scope: !68)
!232 = !DILocation(line: 537, column: 13, scope: !68)
!233 = !DILocation(line: 492, column: 17, scope: !68)
!234 = !DILocation(line: 492, scope: !68)
!235 = !DILocation(line: 493, column: 17, scope: !68)
!236 = !DILocation(line: 493, scope: !68)
!237 = !DILocation(line: 510, column: 17, scope: !68)
!238 = !DILocation(line: 497, column: 21, scope: !68)
!239 = !DILocation(line: 497, scope: !68)
!240 = !DILocation(line: 500, column: 21, scope: !68)
!241 = !DILocation(line: 500, scope: !68)
!242 = !DILocation(line: 501, column: 21, scope: !68)
!243 = !DILocation(line: 501, scope: !68)
!244 = !DILocation(line: 502, column: 21, scope: !68)
!245 = !DILocation(line: 502, scope: !68)
!246 = !DILocation(line: 503, column: 21, scope: !68)
!247 = !DILocation(line: 503, scope: !68)
!248 = !DILocation(line: 504, column: 21, scope: !68)
!249 = !DILocation(line: 506, column: 17, scope: !68)
!250 = !DILocation(line: 506, scope: !68)
!251 = !DILocation(line: 507, column: 17, scope: !68)
!252 = !DILocation(line: 507, scope: !68)
!253 = !DILocation(line: 508, column: 17, scope: !68)
!254 = !DILocation(line: 508, scope: !68)
!255 = !DILocation(line: 509, column: 17, scope: !68)
!256 = !DILocation(line: 509, scope: !68)
!257 = !DILocation(line: 513, column: 17, scope: !68)
!258 = !DILocation(line: 513, scope: !68)
!259 = !DILocation(line: 514, column: 17, scope: !68)
!260 = !DILocation(line: 514, scope: !68)
!261 = !DILocation(line: 531, column: 17, scope: !68)
!262 = !DILocation(line: 518, column: 21, scope: !68)
!263 = !DILocation(line: 518, scope: !68)
!264 = !DILocation(line: 521, column: 21, scope: !68)
!265 = !DILocation(line: 521, scope: !68)
!266 = !DILocation(line: 522, column: 21, scope: !68)
!267 = !DILocation(line: 522, scope: !68)
!268 = !DILocation(line: 523, column: 21, scope: !68)
!269 = !DILocation(line: 523, scope: !68)
!270 = !DILocation(line: 524, column: 21, scope: !68)
!271 = !DILocation(line: 524, scope: !68)
!272 = !DILocation(line: 525, column: 21, scope: !68)
!273 = !DILocation(line: 527, column: 17, scope: !68)
!274 = !DILocation(line: 527, scope: !68)
!275 = !DILocation(line: 528, column: 17, scope: !68)
!276 = !DILocation(line: 528, scope: !68)
!277 = !DILocation(line: 529, column: 17, scope: !68)
!278 = !DILocation(line: 529, scope: !68)
!279 = !DILocation(line: 530, column: 17, scope: !68)
!280 = !DILocation(line: 530, scope: !68)
!281 = !DILocation(line: 534, column: 17, scope: !68)
!282 = !DILocation(line: 536, column: 13, scope: !68)
!283 = !DILocation(line: 536, scope: !68)
!284 = !DILocation(line: 544, column: 13, scope: !68)
!285 = !DILocation(line: 541, column: 17, scope: !68)
!286 = !DILocation(line: 543, column: 13, scope: !68)
!287 = !DILocation(line: 543, scope: !68)
!288 = !DILocation(line: 551, column: 13, scope: !68)
!289 = !DILocation(line: 548, column: 17, scope: !68)
!290 = !DILocation(line: 550, column: 13, scope: !68)
!291 = !DILocation(line: 550, scope: !68)
!292 = !DILocation(line: 558, column: 13, scope: !68)
!293 = !DILocation(line: 555, column: 17, scope: !68)
!294 = !DILocation(line: 557, column: 13, scope: !68)
!295 = !DILocation(line: 557, scope: !68)
!296 = !DILocation(line: 565, column: 13, scope: !68)
!297 = !DILocation(line: 562, column: 17, scope: !68)
!298 = !DILocation(line: 564, column: 13, scope: !68)
!299 = !DILocation(line: 564, scope: !68)
!300 = distinct !DISubprogram(name: "codegen_unary", linkageName: "codegen_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !301)
!301 = !{!302, !303, !304, !305, !306, !307}
!302 = !DILocalVariable(name: "operand", scope: !300, file: !1, line: 580, type: !33)
!303 = !DILocalVariable(name: "b", scope: !300, file: !1, line: 581, type: !33)
!304 = !DILocalVariable(name: "fv", scope: !300, file: !1, line: 587, type: !33)
!305 = !DILocalVariable(name: "neg", scope: !300, file: !1, line: 588, type: !33)
!306 = !DILocalVariable(name: "zero", scope: !300, file: !1, line: 595, type: !33)
!307 = !DILocalVariable(name: "cmp", scope: !300, file: !1, line: 596, type: !33)
!308 = !DILocation(line: 580, column: 5, scope: !300)
!309 = !DILocation(line: 580, scope: !300)
!310 = !DILocation(line: 581, column: 5, scope: !300)
!311 = !DILocation(line: 581, scope: !300)
!312 = !DILocation(line: 605, column: 13, scope: !300)
!313 = !DILocation(line: 608, column: 5, scope: !300)
!314 = !DILocation(line: 584, column: 30, scope: !300)
!315 = !DILocation(line: 591, column: 13, scope: !300)
!316 = !DILocation(line: 587, column: 17, scope: !300)
!317 = !DILocation(line: 587, scope: !300)
!318 = !DILocation(line: 588, column: 17, scope: !300)
!319 = !DILocation(line: 588, scope: !300)
!320 = !DILocation(line: 589, column: 17, scope: !300)
!321 = !DILocation(line: 595, column: 13, scope: !300)
!322 = !DILocation(line: 595, scope: !300)
!323 = !DILocation(line: 596, column: 13, scope: !300)
!324 = !DILocation(line: 596, scope: !300)
!325 = !DILocation(line: 597, column: 13, scope: !300)
!326 = !DILocation(line: 601, column: 13, scope: !300)
!327 = distinct !DISubprogram(name: "expr_is_string", linkageName: "expr_is_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !328)
!328 = !{!329, !330, !331, !332, !333, !334, !335}
!329 = !DILocalVariable(name: "t", scope: !327, file: !1, line: 217, type: !33)
!330 = !DILocalVariable(name: "callee_name", scope: !327, file: !1, line: 222, type: !33)
!331 = !DILocalVariable(name: "ret_type", scope: !327, file: !1, line: 236, type: !33)
!332 = !DILocalVariable(name: "ft", scope: !327, file: !1, line: 242, type: !33)
!333 = !DILocalVariable(name: "fname", scope: !327, file: !1, line: 246, type: !33)
!334 = !DILocalVariable(name: "left", scope: !327, file: !1, line: 255, type: !33)
!335 = !DILocalVariable(name: "right", scope: !327, file: !1, line: 257, type: !33)
!336 = !DILocation(line: 262, column: 16, scope: !327)
!337 = !DILocation(line: 264, column: 5, scope: !327)
!338 = !DILocation(line: 215, column: 32, scope: !327)
!339 = !DILocation(line: 217, column: 13, scope: !327)
!340 = !DILocation(line: 217, scope: !327)
!341 = !DILocation(line: 219, column: 13, scope: !327)
!342 = !DILocation(line: 218, column: 45, scope: !327)
!343 = !DILocation(line: 222, column: 13, scope: !327)
!344 = !DILocation(line: 222, scope: !327)
!345 = !DILocation(line: 238, column: 13, scope: !327)
!346 = !DILocation(line: 223, column: 65, scope: !327)
!347 = !DILocation(line: 224, column: 69, scope: !327)
!348 = !DILocation(line: 225, column: 56, scope: !327)
!349 = !DILocation(line: 226, column: 52, scope: !327)
!350 = !DILocation(line: 227, column: 54, scope: !327)
!351 = !DILocation(line: 228, column: 53, scope: !327)
!352 = !DILocation(line: 229, column: 57, scope: !327)
!353 = !DILocation(line: 230, column: 57, scope: !327)
!354 = !DILocation(line: 231, column: 56, scope: !327)
!355 = !DILocation(line: 232, column: 55, scope: !327)
!356 = !DILocation(line: 233, column: 58, scope: !327)
!357 = !DILocation(line: 234, column: 58, scope: !327)
!358 = !DILocation(line: 236, column: 13, scope: !327)
!359 = !DILocation(line: 236, scope: !327)
!360 = !DILocation(line: 237, column: 52, scope: !327)
!361 = !DILocation(line: 242, column: 13, scope: !327)
!362 = !DILocation(line: 242, scope: !327)
!363 = !DILocation(line: 250, column: 13, scope: !327)
!364 = !DILocation(line: 243, column: 46, scope: !327)
!365 = !DILocation(line: 244, column: 44, scope: !327)
!366 = !DILocation(line: 246, column: 13, scope: !327)
!367 = !DILocation(line: 246, scope: !327)
!368 = !DILocation(line: 247, column: 49, scope: !327)
!369 = !DILocation(line: 248, column: 47, scope: !327)
!370 = !DILocation(line: 249, column: 48, scope: !327)
!371 = !DILocation(line: 260, column: 13, scope: !327)
!372 = !DILocation(line: 255, column: 17, scope: !327)
!373 = !DILocation(line: 255, scope: !327)
!374 = !DILocation(line: 258, column: 50, scope: !327)
!375 = !DILocation(line: 256, column: 49, scope: !327)
!376 = !DILocation(line: 257, column: 17, scope: !327)
!377 = !DILocation(line: 257, scope: !327)
!378 = distinct !DISubprogram(name: "detect_callee_name", linkageName: "detect_callee_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!379 = !DILocation(line: 272, column: 16, scope: !378)
!380 = !DILocation(line: 274, column: 5, scope: !378)
!381 = !DILocation(line: 270, column: 29, scope: !378)
!382 = !DILocation(line: 271, column: 29, scope: !378)
!383 = distinct !DISubprogram(name: "infer_field_expr_type", linkageName: "infer_field_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !384)
!384 = !{!385, !386, !387, !388}
!385 = !DILocalVariable(name: "fx", scope: !383, file: !1, line: 285, type: !33)
!386 = !DILocalVariable(name: "ff", scope: !383, file: !1, line: 286, type: !33)
!387 = !DILocalVariable(name: "recv_type", scope: !383, file: !1, line: 287, type: !33)
!388 = !DILocalVariable(name: "cn", scope: !383, file: !1, line: 293, type: !33)
!389 = !DILocation(line: 295, column: 17, scope: !383)
!390 = !DILocation(line: 300, column: 5, scope: !383)
!391 = !DILocation(line: 282, column: 13, scope: !383)
!392 = !DILocation(line: 285, column: 13, scope: !383)
!393 = !DILocation(line: 285, scope: !383)
!394 = !DILocation(line: 286, column: 13, scope: !383)
!395 = !DILocation(line: 286, scope: !383)
!396 = !DILocation(line: 287, column: 13, scope: !383)
!397 = !DILocation(line: 287, scope: !383)
!398 = !DILocation(line: 289, column: 17, scope: !383)
!399 = !DILocation(line: 293, column: 13, scope: !383)
!400 = !DILocation(line: 293, scope: !383)
!401 = distinct !DISubprogram(name: "expr_is_float", linkageName: "expr_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !402)
!402 = !{!403, !404, !405, !406, !407, !408, !409}
!403 = !DILocalVariable(name: "t", scope: !401, file: !1, line: 308, type: !33)
!404 = !DILocalVariable(name: "callee_name", scope: !401, file: !1, line: 314, type: !33)
!405 = !DILocalVariable(name: "ret_type", scope: !401, file: !1, line: 315, type: !33)
!406 = !DILocalVariable(name: "ft", scope: !401, file: !1, line: 321, type: !33)
!407 = !DILocalVariable(name: "inner", scope: !401, file: !1, line: 327, type: !33)
!408 = !DILocalVariable(name: "left", scope: !401, file: !1, line: 331, type: !33)
!409 = !DILocalVariable(name: "right", scope: !401, file: !1, line: 333, type: !33)
!410 = !DILocation(line: 337, column: 16, scope: !401)
!411 = !DILocation(line: 339, column: 5, scope: !401)
!412 = !DILocation(line: 306, column: 31, scope: !401)
!413 = !DILocation(line: 308, column: 13, scope: !401)
!414 = !DILocation(line: 308, scope: !401)
!415 = !DILocation(line: 311, column: 13, scope: !401)
!416 = !DILocation(line: 309, column: 42, scope: !401)
!417 = !DILocation(line: 310, column: 42, scope: !401)
!418 = !DILocation(line: 314, column: 13, scope: !401)
!419 = !DILocation(line: 314, scope: !401)
!420 = !DILocation(line: 315, column: 13, scope: !401)
!421 = !DILocation(line: 315, scope: !401)
!422 = !DILocation(line: 318, column: 13, scope: !401)
!423 = !DILocation(line: 316, column: 49, scope: !401)
!424 = !DILocation(line: 317, column: 49, scope: !401)
!425 = !DILocation(line: 321, column: 13, scope: !401)
!426 = !DILocation(line: 321, scope: !401)
!427 = !DILocation(line: 324, column: 13, scope: !401)
!428 = !DILocation(line: 322, column: 43, scope: !401)
!429 = !DILocation(line: 323, column: 43, scope: !401)
!430 = !DILocation(line: 327, column: 13, scope: !401)
!431 = !DILocation(line: 327, scope: !401)
!432 = !DILocation(line: 328, column: 13, scope: !401)
!433 = !DILocation(line: 331, column: 13, scope: !401)
!434 = !DILocation(line: 331, scope: !401)
!435 = !DILocation(line: 335, column: 13, scope: !401)
!436 = !DILocation(line: 332, column: 44, scope: !401)
!437 = !DILocation(line: 333, column: 13, scope: !401)
!438 = !DILocation(line: 333, scope: !401)
!439 = !DILocation(line: 334, column: 45, scope: !401)
!440 = distinct !DISubprogram(name: "float_binop", linkageName: "float_binop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !441)
!441 = !{!442, !443, !444, !445}
!442 = !DILocalVariable(name: "b", scope: !440, file: !1, line: 345, type: !33)
!443 = !DILocalVariable(name: "fl", scope: !440, file: !1, line: 346, type: !33)
!444 = !DILocalVariable(name: "fr", scope: !440, file: !1, line: 347, type: !33)
!445 = !DILocalVariable(name: "result", scope: !440, file: !1, line: 348, type: !33)
!446 = !DILocation(line: 345, column: 5, scope: !440)
!447 = !DILocation(line: 345, scope: !440)
!448 = !DILocation(line: 346, column: 5, scope: !440)
!449 = !DILocation(line: 346, scope: !440)
!450 = !DILocation(line: 347, column: 5, scope: !440)
!451 = !DILocation(line: 347, scope: !440)
!452 = !DILocation(line: 348, column: 5, scope: !440)
!453 = !DILocation(line: 348, scope: !440)
!454 = !DILocation(line: 349, column: 25, scope: !440)
!455 = !DILocation(line: 350, column: 25, scope: !440)
!456 = !DILocation(line: 351, column: 25, scope: !440)
!457 = !DILocation(line: 352, column: 25, scope: !440)
!458 = !DILocation(line: 353, column: 5, scope: !440)
!459 = !DILocation(line: 358, column: 5, scope: !131)
!460 = !DILocation(line: 358, scope: !131)
!461 = !DILocation(line: 359, column: 5, scope: !131)
!462 = !DILocation(line: 359, scope: !131)
!463 = !DILocation(line: 360, column: 5, scope: !131)
!464 = !DILocation(line: 360, scope: !131)
!465 = !DILocation(line: 361, column: 5, scope: !131)
!466 = !DILocation(line: 361, scope: !131)
