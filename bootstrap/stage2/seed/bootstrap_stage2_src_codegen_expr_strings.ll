; ModuleID = 'bootstrap/stage2/src/codegen/expr_strings.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_strings.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@closure_counter = global i64 0
@g_escape_out_len = global i64 0
@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__closure_\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__closure_\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__closure_\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.21 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"codegen: escape processing allocation failed\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.46 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_string_concat\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"concat\00" }>
@.vstr.48 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"concat.i64\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"concat\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.60 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.61 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.62 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.63 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.64 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_bool_to_string\00" }>
@.vstr.65 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bval\00" }>
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bstr\00" }>
@.vstr.67 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bstr.i64\00" }>
@.vstr.68 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bstr\00" }>
@.vstr.69 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_i64_to_string\00" }>
@.vstr.70 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"istr\00" }>
@.vstr.71 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"istr.i64\00" }>
@.vstr.72 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"istr\00" }>
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.75 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"value\00" }>
@.vstr.76 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.77 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"lexeme\00" }>
@.vstr.78 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.79 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.80 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.81 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"path\00" }>
@.vstr.82 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"url\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"label\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.87 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"description\00" }>
@.vstr.88 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.89 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"text\00" }>
@.vstr.90 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.91 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"key\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.93 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"hash\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.95 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"source_hash\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.97 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"flags_hash\00" }>
@.vstr.98 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.99 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dep_hash\00" }>
@.vstr.100 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.101 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"target\00" }>
@.vstr.102 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.103 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arch\00" }>
@.vstr.104 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.105 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"os\00" }>
@.vstr.106 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.107 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"syscall_name\00" }>
@.vstr.108 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.109 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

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

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @abi_is_typed()

declare i64 @is_ptr_type(i64)

declare i64 @abi_set_fn_ret(i64)

declare i64 @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @digit_str(i64)

declare i64 @vela_make_lps_global_sized(i64, i64, i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

define internal i64 @closure_digit(i64 %0) !dbg !2 {
entry:
  %n = alloca i64, align 8
  store i64 %0, ptr %n, align 8
  %n1 = load i64, ptr %n, align 8, !tbaa !5
  %eq = icmp eq i64 %n1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !9, !tbaa !5
  %eq3 = icmp eq i64 %n2, 1, !dbg !9
  %eq.i644 = zext i1 %eq3 to i64, !dbg !9
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !9
  br i1 %cond5, label %then6, label %else7, !dbg !9

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !10

else7:                                            ; preds = %merge
  br label %merge8, !dbg !10

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !10, !tbaa !5
  %eq10 = icmp eq i64 %n9, 2, !dbg !10
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !10
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !10
  br i1 %cond12, label %then13, label %else14, !dbg !10

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !11

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !11

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !11, !tbaa !5
  %eq17 = icmp eq i64 %n16, 3, !dbg !11
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !11
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !11
  br i1 %cond19, label %then20, label %else21, !dbg !11

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !12

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !12

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !12, !tbaa !5
  %eq24 = icmp eq i64 %n23, 4, !dbg !12
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !12
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !12
  br i1 %cond26, label %then27, label %else28, !dbg !12

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !13

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !13

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !13, !tbaa !5
  %eq31 = icmp eq i64 %n30, 5, !dbg !13
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !13
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !13
  br i1 %cond33, label %then34, label %else35, !dbg !13

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !14

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !14

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !14, !tbaa !5
  %eq38 = icmp eq i64 %n37, 6, !dbg !14
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !14
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !14
  br i1 %cond40, label %then41, label %else42, !dbg !14

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !15

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !15

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !15, !tbaa !5
  %eq45 = icmp eq i64 %n44, 7, !dbg !15
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !15
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !15
  br i1 %cond47, label %then48, label %else49, !dbg !15

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !16

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !16

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !16, !tbaa !5
  %eq52 = icmp eq i64 %n51, 8, !dbg !16
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !16
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !16
  br i1 %cond54, label %then55, label %else56, !dbg !16

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !17

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !17

merge57:                                          ; preds = %else56
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !18
}

define internal i64 @make_closure_name(i64 %0) !dbg !19 {
entry:
  %n = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %n, align 8, !dbg !18
  %n1 = load i64, ptr %n, align 8, !dbg !18, !tbaa !5
  %lt = icmp slt i64 %n1, 10, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  %n2 = load i64, ptr %n, align 8, !dbg !29, !tbaa !5
  %call = call i64 @closure_digit(i64 %n2), !dbg !29
  %call3 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !29
  ret i64 %call3, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %n4 = load i64, ptr %n, align 8, !dbg !29, !tbaa !5
  %lt5 = icmp slt i64 %n4, 100, !dbg !29
  %lt.i646 = zext i1 %lt5 to i64, !dbg !29
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !29
  br i1 %cond7, label %then8, label %else9, !dbg !29

then8:                                            ; preds = %merge
  %n11 = load i64, ptr %n, align 8, !dbg !30, !tbaa !5
  %div = sdiv i64 %n11, 10, !dbg !30
  %tens = alloca i64, align 8, !dbg !30
  store i64 %div, ptr %tens, align 8, !dbg !30
    #dbg_declare(ptr %tens, !21, !DIExpression(), !31)
  %n12 = load i64, ptr %n, align 8, !dbg !32, !tbaa !5
  %mul = mul i64 %div, 10, !dbg !32
  %sub = sub i64 %n12, %mul, !dbg !32
  %ones = alloca i64, align 8, !dbg !32
  store i64 %sub, ptr %ones, align 8, !dbg !32
    #dbg_declare(ptr %ones, !23, !DIExpression(), !33)
  %call13 = call i64 @closure_digit(i64 %div), !dbg !34
  %call14 = call i64 @closure_digit(i64 %sub), !dbg !34
  %call15 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call13, i64 %call14), !dbg !34
  ret i64 %call15, !dbg !34

else9:                                            ; preds = %merge
  br label %merge10, !dbg !34

merge10:                                          ; preds = %else9
  %n16 = load i64, ptr %n, align 8, !dbg !35, !tbaa !5
  %div17 = sdiv i64 %n16, 100, !dbg !35
  %hundreds = alloca i64, align 8, !dbg !35
  store i64 %div17, ptr %hundreds, align 8, !dbg !35
    #dbg_declare(ptr %hundreds, !24, !DIExpression(), !36)
  %n18 = load i64, ptr %n, align 8, !dbg !37, !tbaa !5
  %mul19 = mul i64 %div17, 100, !dbg !37
  %sub20 = sub i64 %n18, %mul19, !dbg !37
  %rem = alloca i64, align 8, !dbg !37
  store i64 %sub20, ptr %rem, align 8, !dbg !37
    #dbg_declare(ptr %rem, !25, !DIExpression(), !38)
  %div21 = sdiv i64 %sub20, 10, !dbg !39
  %tens22 = alloca i64, align 8, !dbg !39
  store i64 %div21, ptr %tens22, align 8, !dbg !39
    #dbg_declare(ptr %tens22, !26, !DIExpression(), !40)
  %mul23 = mul i64 %div21, 10, !dbg !41
  %sub24 = sub i64 %sub20, %mul23, !dbg !41
  %ones25 = alloca i64, align 8, !dbg !41
  store i64 %sub24, ptr %ones25, align 8, !dbg !41
    #dbg_declare(ptr %ones25, !27, !DIExpression(), !42)
  %call26 = call i64 @closure_digit(i64 %div17), !dbg !43
  %call27 = call i64 @closure_digit(i64 %div21), !dbg !43
  %call28 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call26, i64 %call27), !dbg !43
  %prefix = alloca i64, align 8, !dbg !43
  store i64 %call28, ptr %prefix, align 8, !dbg !43
    #dbg_declare(ptr %prefix, !28, !DIExpression(), !44)
  %call29 = call i64 @closure_digit(i64 %sub24), !dbg !45
  %call30 = call i64 @vela_str_concat3(i64 %call28, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !45
  ret i64 %call30, !dbg !45
}

declare i64 @push_scope(i64)

declare i64 @pop_scope(i64)

declare i64 @define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @lookup_sym(i64, i64)

declare i64 @sym_needs_load(i64, i64)

declare i64 @lookup_sym_type(i64, i64)

define i64 @loc_num_str(i64 %0) !dbg !46 {
entry:
  %n = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %n, align 8, !dbg !45
  %n1 = load i64, ptr %n, align 8, !dbg !45, !tbaa !5
  %lt = icmp slt i64 %n1, 10, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %cond = trunc i64 %lt.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %n2 = load i64, ptr %n, align 8, !dbg !61, !tbaa !5
  %call = call i64 @closure_digit(i64 %n2), !dbg !61
  ret i64 %call, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %n3 = load i64, ptr %n, align 8, !dbg !61, !tbaa !5
  %lt4 = icmp slt i64 %n3, 100, !dbg !61
  %lt.i645 = zext i1 %lt4 to i64, !dbg !61
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !61
  br i1 %cond6, label %then7, label %else8, !dbg !61

then7:                                            ; preds = %merge
  %n10 = load i64, ptr %n, align 8, !dbg !62, !tbaa !5
  %div = sdiv i64 %n10, 10, !dbg !62
  %tens = alloca i64, align 8, !dbg !62
  store i64 %div, ptr %tens, align 8, !dbg !62
    #dbg_declare(ptr %tens, !48, !DIExpression(), !63)
  %n11 = load i64, ptr %n, align 8, !dbg !64, !tbaa !5
  %mul = mul i64 %div, 10, !dbg !64
  %sub = sub i64 %n11, %mul, !dbg !64
  %ones = alloca i64, align 8, !dbg !64
  store i64 %sub, ptr %ones, align 8, !dbg !64
    #dbg_declare(ptr %ones, !49, !DIExpression(), !65)
  %call12 = call i64 @closure_digit(i64 %div), !dbg !66
  %call13 = call i64 @closure_digit(i64 %sub), !dbg !66
  %call14 = call i64 @vela_str_concat3(i64 %call12, i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !66
  ret i64 %call14, !dbg !66

else8:                                            ; preds = %merge
  br label %merge9, !dbg !66

merge9:                                           ; preds = %else8
  %n15 = load i64, ptr %n, align 8, !dbg !66, !tbaa !5
  %lt16 = icmp slt i64 %n15, 1000, !dbg !66
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !66
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !66
  br i1 %cond18, label %then19, label %else20, !dbg !66

then19:                                           ; preds = %merge9
  %n22 = load i64, ptr %n, align 8, !dbg !67, !tbaa !5
  %div23 = sdiv i64 %n22, 100, !dbg !67
  %hundreds = alloca i64, align 8, !dbg !67
  store i64 %div23, ptr %hundreds, align 8, !dbg !67
    #dbg_declare(ptr %hundreds, !50, !DIExpression(), !68)
  %n24 = load i64, ptr %n, align 8, !dbg !69, !tbaa !5
  %mul25 = mul i64 %div23, 100, !dbg !69
  %sub26 = sub i64 %n24, %mul25, !dbg !69
  %rem = alloca i64, align 8, !dbg !69
  store i64 %sub26, ptr %rem, align 8, !dbg !69
    #dbg_declare(ptr %rem, !51, !DIExpression(), !70)
  %div27 = sdiv i64 %sub26, 10, !dbg !71
  %tens28 = alloca i64, align 8, !dbg !71
  store i64 %div27, ptr %tens28, align 8, !dbg !71
    #dbg_declare(ptr %tens28, !52, !DIExpression(), !72)
  %mul29 = mul i64 %div27, 10, !dbg !73
  %sub30 = sub i64 %sub26, %mul29, !dbg !73
  %ones31 = alloca i64, align 8, !dbg !73
  store i64 %sub30, ptr %ones31, align 8, !dbg !73
    #dbg_declare(ptr %ones31, !53, !DIExpression(), !74)
  %call32 = call i64 @closure_digit(i64 %div23), !dbg !75
  %call33 = call i64 @closure_digit(i64 %div27), !dbg !75
  %call34 = call i64 @closure_digit(i64 %sub30), !dbg !75
  %call35 = call i64 @vela_str_concat3(i64 %call32, i64 %call33, i64 %call34), !dbg !75
  ret i64 %call35, !dbg !75

else20:                                           ; preds = %merge9
  br label %merge21, !dbg !75

merge21:                                          ; preds = %else20
  %n36 = load i64, ptr %n, align 8, !dbg !76, !tbaa !5
  %div37 = sdiv i64 %n36, 1000, !dbg !76
  %thousands = alloca i64, align 8, !dbg !76
  store i64 %div37, ptr %thousands, align 8, !dbg !76
    #dbg_declare(ptr %thousands, !54, !DIExpression(), !77)
  %n38 = load i64, ptr %n, align 8, !dbg !78, !tbaa !5
  %mul39 = mul i64 %div37, 1000, !dbg !78
  %sub40 = sub i64 %n38, %mul39, !dbg !78
  %rem41 = alloca i64, align 8, !dbg !78
  store i64 %sub40, ptr %rem41, align 8, !dbg !78
    #dbg_declare(ptr %rem41, !55, !DIExpression(), !79)
  %div42 = sdiv i64 %sub40, 100, !dbg !80
  %hundreds43 = alloca i64, align 8, !dbg !80
  store i64 %div42, ptr %hundreds43, align 8, !dbg !80
    #dbg_declare(ptr %hundreds43, !56, !DIExpression(), !81)
  %mul44 = mul i64 %div42, 100, !dbg !82
  %sub45 = sub i64 %sub40, %mul44, !dbg !82
  %rem2 = alloca i64, align 8, !dbg !82
  store i64 %sub45, ptr %rem2, align 8, !dbg !82
    #dbg_declare(ptr %rem2, !57, !DIExpression(), !83)
  %div46 = sdiv i64 %sub45, 10, !dbg !84
  %tens47 = alloca i64, align 8, !dbg !84
  store i64 %div46, ptr %tens47, align 8, !dbg !84
    #dbg_declare(ptr %tens47, !58, !DIExpression(), !85)
  %mul48 = mul i64 %div46, 10, !dbg !86
  %sub49 = sub i64 %sub45, %mul48, !dbg !86
  %ones50 = alloca i64, align 8, !dbg !86
  store i64 %sub49, ptr %ones50, align 8, !dbg !86
    #dbg_declare(ptr %ones50, !59, !DIExpression(), !87)
  %call51 = call i64 @closure_digit(i64 %div37), !dbg !88
  %call52 = call i64 @closure_digit(i64 %div42), !dbg !88
  %call53 = call i64 @closure_digit(i64 %div46), !dbg !88
  %call54 = call i64 @vela_str_concat3(i64 %call51, i64 %call52, i64 %call53), !dbg !88
  %prefix = alloca i64, align 8, !dbg !88
  store i64 %call54, ptr %prefix, align 8, !dbg !88
    #dbg_declare(ptr %prefix, !60, !DIExpression(), !89)
  %call55 = call i64 @closure_digit(i64 %sub49), !dbg !90
  %call56 = call i64 @vela_str_concat3(i64 %call54, i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !90
  ret i64 %call56, !dbg !90
}

define i64 @codegen_closure(i64 %0, i64 %1) !dbg !91 {
entry:
  %ctx = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %ctx, align 8, !dbg !90
  %e = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %e, align 8, !dbg !90
  %closure_counter = load i64, ptr @closure_counter, align 8, !dbg !108, !tbaa !5
  %call = call i64 @make_closure_name(i64 %closure_counter), !dbg !108
  %name = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %name, align 8, !dbg !108
    #dbg_declare(ptr %name, !93, !DIExpression(), !109)
  %closure_counter1 = load i64, ptr @closure_counter, align 8, !dbg !110, !tbaa !5
  %add = add i64 %closure_counter1, 1, !dbg !110
  store i64 %add, ptr @closure_counter, align 8, !dbg !110, !tbaa !5
  %e2 = load i64, ptr %e, align 8, !dbg !111, !tbaa !5
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !111
  %params = load i64, ptr %field, align 8, !dbg !111
  %params3 = alloca i64, align 8, !dbg !111
  store i64 %params, ptr %params3, align 8, !dbg !111
    #dbg_declare(ptr %params3, !94, !DIExpression(), !112)
  %call4 = call i64 @List.len(i64 %params), !dbg !113
  %param_count = alloca i64, align 8, !dbg !113
  store i64 %call4, ptr %param_count, align 8, !dbg !113
    #dbg_declare(ptr %param_count, !95, !DIExpression(), !114)
  %fn_ty = alloca i64, align 8, !dbg !115
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !115, !tbaa !5
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !115
  %call7 = call i64 @LLVMFunctionType(i64 %call6, i64 0, i64 0, i64 0), !dbg !115
  store i64 %call7, ptr %fn_ty, align 8, !dbg !115, !tbaa !5
    #dbg_declare(ptr %fn_ty, !96, !DIExpression(), !116)
  %gt = icmp sgt i64 %call4, 0, !dbg !115
  %gt.i64 = zext i1 %gt to i64, !dbg !115
  %cond = trunc i64 %gt.i64 to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !117, !tbaa !5
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !117
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !117, !tbaa !5
  %call11 = call i64 @codegen_target_ty_size(i64 %ctx10), !dbg !117
  %call12 = call i64 @vela_make_fn_type_i64(i64 %call9, i64 %call11, i64 %call4, i64 0), !dbg !117
  store i64 %call12, ptr %fn_ty, align 8, !dbg !117, !tbaa !5
  br label %merge, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !117
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !118, !tbaa !5
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !118
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !118
  %module = load i64, ptr %field15, align 8, !dbg !118
  %fn_ty16 = load i64, ptr %fn_ty, align 8, !dbg !118, !tbaa !5
  %call17 = call i64 @LLVMAddFunction(i64 %module, i64 %call, i64 %fn_ty16), !dbg !118
  %fn_val = alloca i64, align 8, !dbg !118
  store i64 %call17, ptr %fn_val, align 8, !dbg !118
    #dbg_declare(ptr %fn_val, !97, !DIExpression(), !119)
  %call18 = call i64 @LLVMSetLinkage(i64 %call17, i64 8), !dbg !118
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !120, !tbaa !5
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !120
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 22, !dbg !120
  %current_fn = load i64, ptr %field21, align 8, !dbg !120
  %save_fn = alloca i64, align 8, !dbg !120
  store i64 %current_fn, ptr %save_fn, align 8, !dbg !120
    #dbg_declare(ptr %save_fn, !98, !DIExpression(), !121)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !122, !tbaa !5
  %s.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !122
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !122
  %builder = load i64, ptr %field24, align 8, !dbg !122
  %call25 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !122
  %save_bb = alloca i64, align 8, !dbg !122
  store i64 %call25, ptr %save_bb, align 8, !dbg !122
    #dbg_declare(ptr %save_bb, !99, !DIExpression(), !123)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !124, !tbaa !5
  %s.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !124
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 22, !dbg !124
  store i64 %call17, ptr %field28, align 8, !dbg !124
  %save_ret_name = alloca i64, align 8, !dbg !125
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %save_ret_name, align 8, !dbg !125, !tbaa !5
    #dbg_declare(ptr %save_ret_name, !100, !DIExpression(), !126)
  %call29 = call i64 @abi_is_typed(), !dbg !125
  %ne = icmp ne i64 %call29, 0, !dbg !125
  %ne.i64 = zext i1 %ne to i64, !dbg !125
  %cond30 = trunc i64 %ne.i64 to i1, !dbg !125
  br i1 %cond30, label %then31, label %else32, !dbg !125

then31:                                           ; preds = %merge
  %call34 = call i64 @abi_get_fn_ret(), !dbg !127
  store i64 %call34, ptr %save_ret_name, align 8, !dbg !127, !tbaa !5
  %call35 = call i64 @abi_set_fn_ret(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !127
  br label %merge33, !dbg !127

else32:                                           ; preds = %merge
  br label %merge33, !dbg !127

merge33:                                          ; preds = %else32, %then31
  %ifval36 = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !127
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !5
  %s.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !128
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !128
  %llvm_ctx = load i64, ptr %field39, align 8, !dbg !128
  %call40 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !128
  %entry41 = alloca i64, align 8, !dbg !128
  store i64 %call40, ptr %entry41, align 8, !dbg !128
    #dbg_declare(ptr %entry41, !101, !DIExpression(), !129)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !5
  %s.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !128
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !128
  %builder45 = load i64, ptr %field44, align 8, !dbg !128
  %call46 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder45, i64 %call40), !dbg !128
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !5
  %call48 = call i64 @push_scope(i64 %ctx47), !dbg !128
  %i = alloca i64, align 8, !dbg !130
  store i64 0, ptr %i, align 8, !dbg !130
  br label %for.cond, !dbg !130

for.cond:                                         ; preds = %for.inc, %merge33
  %i49 = load i64, ptr %i, align 8, !dbg !130
  %cmp = icmp slt i64 %i49, %call4, !dbg !130
  br i1 %cmp, label %for.body, label %for.end, !dbg !130

for.body:                                         ; preds = %for.cond
  %i50 = load i64, ptr %i, align 8, !dbg !131, !tbaa !5
  %call51 = call i64 @LLVMGetParam(i64 %call17, i64 %i50), !dbg !131
  %param_val = alloca i64, align 8, !dbg !131
  store i64 %call51, ptr %param_val, align 8, !dbg !131
    #dbg_declare(ptr %param_val, !102, !DIExpression(), !132)
  %i52 = load i64, ptr %i, align 8, !dbg !133, !tbaa !5
  %idx = call i64 @List.__index(i64 %params, i64 %i52), !dbg !133
  %call53 = call i64 @ClosureParam.__field_get_name(i64 %idx), !dbg !133
  %param_name = alloca i64, align 8, !dbg !133
  store i64 %call53, ptr %param_name, align 8, !dbg !133
    #dbg_declare(ptr %param_name, !103, !DIExpression(), !134)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !5
  %s.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !135
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !135
  %builder57 = load i64, ptr %field56, align 8, !dbg !135
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !5
  %call59 = call i64 @codegen_target_ty_size(i64 %ctx58), !dbg !135
  %call60 = call i64 @LLVMBuildAlloca(i64 %builder57, i64 %call59, i64 %call53), !dbg !135
  %alloca = alloca i64, align 8, !dbg !135
  store i64 %call60, ptr %alloca, align 8, !dbg !135
    #dbg_declare(ptr %alloca, !104, !DIExpression(), !136)
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !5
  %s.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !135
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !135
  %builder64 = load i64, ptr %field63, align 8, !dbg !135
  %call65 = call i64 @LLVMBuildStore(i64 %builder64, i64 %call51, i64 %call60), !dbg !135
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !5
  %call67 = call i64 @define_sym_typed(i64 %ctx66, i64 %call53, i64 %call60, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !135
  br label %for.inc, !dbg !135

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !135
  %i.next = add i64 %i.cur, 1, !dbg !135
  store i64 %i.next, ptr %i, align 8, !dbg !135
  br label %for.cond, !dbg !135

for.end:                                          ; preds = %for.cond
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !5
  %e69 = load i64, ptr %e, align 8, !dbg !137, !tbaa !5
  %s.ptr70 = inttoptr i64 %e69 to ptr, !dbg !137
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !137
  %body = load i64, ptr %field71, align 8, !dbg !137
  %call72 = call i64 @codegen_expr(i64 %ctx68, i64 %body), !dbg !137
  %body_val = alloca i64, align 8, !dbg !137
  store i64 %call72, ptr %body_val, align 8, !dbg !137
    #dbg_declare(ptr %body_val, !105, !DIExpression(), !138)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !139, !tbaa !5
  %s.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !139
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !139
  %builder76 = load i64, ptr %field75, align 8, !dbg !139
  %call77 = call i64 @LLVMGetInsertBlock(i64 %builder76), !dbg !139
  %cur_bb = alloca i64, align 8, !dbg !139
  store i64 %call77, ptr %cur_bb, align 8, !dbg !139
    #dbg_declare(ptr %cur_bb, !106, !DIExpression(), !140)
  %ne78 = icmp ne i64 %call77, 0, !dbg !139
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !139
  %cond80 = trunc i64 %ne.i6479 to i1, !dbg !139
  br i1 %cond80, label %then81, label %else82, !dbg !139

then81:                                           ; preds = %for.end
  %call84 = call i64 @LLVMGetBasicBlockTerminator(i64 %call77), !dbg !141
  %term = alloca i64, align 8, !dbg !141
  store i64 %call84, ptr %term, align 8, !dbg !141
    #dbg_declare(ptr %term, !107, !DIExpression(), !142)
  %eq = icmp eq i64 %call84, 0, !dbg !141
  %eq.i64 = zext i1 %eq to i64, !dbg !141
  %cond85 = trunc i64 %eq.i64 to i1, !dbg !141
  br i1 %cond85, label %then86, label %else87, !dbg !141

else82:                                           ; preds = %for.end
  br label %merge83, !dbg !141

merge83:                                          ; preds = %else82, %merge88
  %ifval110 = phi i64 [ %ifval109, %merge88 ], [ 0, %else82 ], !dbg !141
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !141, !tbaa !5
  %call112 = call i64 @pop_scope(i64 %ctx111), !dbg !141
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !143, !tbaa !5
  %s.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !143
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 22, !dbg !143
  store i64 %current_fn, ptr %field115, align 8, !dbg !143
  %ne116 = icmp ne i64 %call25, 0, !dbg !143
  %ne.i64117 = zext i1 %ne116 to i64, !dbg !143
  %cond118 = trunc i64 %ne.i64117 to i1, !dbg !143
  br i1 %cond118, label %then119, label %else120, !dbg !143

then86:                                           ; preds = %then81
  %ne89 = icmp ne i64 %call72, 0, !dbg !141
  %ne.i6490 = zext i1 %ne89 to i64, !dbg !141
  %cond91 = trunc i64 %ne.i6490 to i1, !dbg !141
  br i1 %cond91, label %then92, label %else93, !dbg !141

else87:                                           ; preds = %then81
  br label %merge88, !dbg !141

merge88:                                          ; preds = %else87, %merge94
  %ifval109 = phi i64 [ %ifval108, %merge94 ], [ 0, %else87 ], !dbg !141
  br label %merge83, !dbg !141

then92:                                           ; preds = %then86
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !141, !tbaa !5
  %s.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !141
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 2, !dbg !141
  %builder98 = load i64, ptr %field97, align 8, !dbg !141
  %call99 = call i64 @LLVMBuildRet(i64 %builder98, i64 %call72), !dbg !141
  br label %merge94, !dbg !141

else93:                                           ; preds = %then86
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !141, !tbaa !5
  %s.ptr101 = inttoptr i64 %ctx100 to ptr, !dbg !141
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 2, !dbg !141
  %builder103 = load i64, ptr %field102, align 8, !dbg !141
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !141, !tbaa !5
  %call105 = call i64 @codegen_target_ty_size(i64 %ctx104), !dbg !141
  %call106 = call i64 @LLVMConstInt(i64 %call105, i64 0, i64 0), !dbg !141
  %call107 = call i64 @LLVMBuildRet(i64 %builder103, i64 %call106), !dbg !141
  br label %merge94, !dbg !141

merge94:                                          ; preds = %else93, %then92
  %ifval108 = phi i64 [ %call99, %then92 ], [ %call107, %else93 ], !dbg !141
  br label %merge88, !dbg !141

then119:                                          ; preds = %merge83
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !143, !tbaa !5
  %s.ptr123 = inttoptr i64 %ctx122 to ptr, !dbg !143
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 2, !dbg !143
  %builder125 = load i64, ptr %field124, align 8, !dbg !143
  %call126 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder125, i64 %call25), !dbg !143
  br label %merge121, !dbg !143

else120:                                          ; preds = %merge83
  br label %merge121, !dbg !143

merge121:                                         ; preds = %else120, %then119
  %ifval127 = phi i64 [ %call126, %then119 ], [ 0, %else120 ], !dbg !143
  %call128 = call i64 @abi_is_typed(), !dbg !143
  %ne129 = icmp ne i64 %call128, 0, !dbg !143
  %ne.i64130 = zext i1 %ne129 to i64, !dbg !143
  %cond131 = trunc i64 %ne.i64130 to i1, !dbg !143
  br i1 %cond131, label %then132, label %else133, !dbg !143

then132:                                          ; preds = %merge121
  %save_ret_name135 = load i64, ptr %save_ret_name, align 8, !dbg !143, !tbaa !5
  %call136 = call i64 @abi_set_fn_ret(i64 %save_ret_name135), !dbg !143
  br label %merge134, !dbg !143

else133:                                          ; preds = %merge121
  br label %merge134, !dbg !143

merge134:                                         ; preds = %else133, %then132
  %ifval137 = phi i64 [ %call136, %then132 ], [ 0, %else133 ], !dbg !143
  ret i64 %call17, !dbg !144
}

declare i64 @List.len(i64)

declare i64 @ClosureParam.__field_get_name(i64)

declare i64 @List.__index(i64, i64)

declare i64 @codegen_expr(i64, i64)

define i64 @codegen_string_lit(i64 %0, i64 %1) !dbg !145 {
entry:
  %ctx = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %ctx, align 8, !dbg !144
  %e = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %e, align 8, !dbg !144
  %e1 = load i64, ptr %e, align 8, !dbg !144, !tbaa !5
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !144
  %raw = load i64, ptr %field, align 8, !dbg !144
  %cond = trunc i64 %raw to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !148, !tbaa !5
  %e3 = load i64, ptr %e, align 8, !dbg !148, !tbaa !5
  %s.ptr4 = inttoptr i64 %e3 to ptr, !dbg !148
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !148
  %value = load i64, ptr %field5, align 8, !dbg !148
  %call = call i64 @emit_raw_string(i64 %ctx2, i64 %value), !dbg !148
  ret i64 %call, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %e6 = load i64, ptr %e, align 8, !dbg !148, !tbaa !5
  %s.ptr7 = inttoptr i64 %e6 to ptr, !dbg !148
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !148
  %value9 = load i64, ptr %field8, align 8, !dbg !148
  %call10 = call i64 @string_has_interpolation(i64 %value9), !dbg !148
  %cond11 = trunc i64 %call10 to i1, !dbg !148
  br i1 %cond11, label %then12, label %else13, !dbg !148

then12:                                           ; preds = %merge
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !149, !tbaa !5
  %e16 = load i64, ptr %e, align 8, !dbg !149, !tbaa !5
  %s.ptr17 = inttoptr i64 %e16 to ptr, !dbg !149
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !149
  %value19 = load i64, ptr %field18, align 8, !dbg !149
  %call20 = call i64 @codegen_interpolated_string(i64 %ctx15, i64 %value19), !dbg !149
  ret i64 %call20, !dbg !149

else13:                                           ; preds = %merge
  br label %merge14, !dbg !149

merge14:                                          ; preds = %else13
  %e21 = load i64, ptr %e, align 8, !dbg !150, !tbaa !5
  %s.ptr22 = inttoptr i64 %e21 to ptr, !dbg !150
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !150
  %value24 = load i64, ptr %field23, align 8, !dbg !150
  %call25 = call i64 @process_escape_sequences(i64 %value24), !dbg !150
  %processed = alloca i64, align 8, !dbg !150
  store i64 %call25, ptr %processed, align 8, !dbg !150
    #dbg_declare(ptr %processed, !147, !DIExpression(), !151)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !152, !tbaa !5
  %g_escape_out_len = load i64, ptr @g_escape_out_len, align 8, !dbg !152, !tbaa !5
  %call27 = call i64 @emit_string_with_len(i64 %ctx26, i64 %call25, i64 %g_escape_out_len), !dbg !152
  ret i64 %call27, !dbg !152
}

define i64 @emit_raw_string(i64 %0, i64 %1) !dbg !153 {
entry:
  %ctx = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %ctx, align 8, !dbg !152
  %s = alloca i64, align 8, !dbg !152
  store i64 %1, ptr %s, align 8, !dbg !152
  %s1 = load i64, ptr %s, align 8, !dbg !156, !tbaa !5
  %call = call i64 @strlen(i64 %s1), !dbg !156
  %len = alloca i64, align 8, !dbg !156
  store i64 %call, ptr %len, align 8, !dbg !156
    #dbg_declare(ptr %len, !155, !DIExpression(), !157)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !158, !tbaa !5
  %s3 = load i64, ptr %s, align 8, !dbg !158, !tbaa !5
  %call4 = call i64 @emit_string_with_len(i64 %ctx2, i64 %s3, i64 %call), !dbg !158
  ret i64 %call4, !dbg !158
}

define internal i64 @string_has_interpolation(i64 %0) !dbg !159 {
entry:
  %s = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %s, align 8, !dbg !163
  %i = alloca i64, align 8, !dbg !176
  store i64 0, ptr %i, align 8, !dbg !176, !tbaa !5
    #dbg_declare(ptr %i, !161, !DIExpression(), !177)
  %s1 = load i64, ptr %s, align 8, !dbg !178, !tbaa !5
  %call = call i64 @strlen(i64 %s1), !dbg !178
  %len = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %len, align 8, !dbg !178
    #dbg_declare(ptr %len, !162, !DIExpression(), !179)
  br label %while.cond, !dbg !180

while.cond:                                       ; preds = %merge19, %then, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !180, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !180
  %lt.i64 = zext i1 %lt to i64, !dbg !180
  %cond = trunc i64 %lt.i64 to i1, !dbg !180
  br i1 %cond, label %while.body, label %while.end, !dbg !180

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !180, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !180, !tbaa !5
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !180
  %eq = icmp eq i64 %chr, 92, !dbg !180
  %eq.i64 = zext i1 %eq to i64, !dbg !180
  %and.l = trunc i64 %eq.i64 to i1, !dbg !180
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !180

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !181

and.rhs:                                          ; preds = %while.body
  %i5 = load i64, ptr %i, align 8, !dbg !180, !tbaa !5
  %add = add i64 %i5, 1, !dbg !180
  %lt6 = icmp slt i64 %add, %call, !dbg !180
  %lt.i647 = zext i1 %lt6 to i64, !dbg !180
  %and.r = trunc i64 %lt.i647 to i1, !dbg !180
  br label %and.merge, !dbg !180

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i647, %and.rhs ], !dbg !180
  %cond8 = trunc i64 %and to i1, !dbg !180
  br i1 %cond8, label %then, label %else, !dbg !180

then:                                             ; preds = %and.merge
  %i9 = load i64, ptr %i, align 8, !dbg !182, !tbaa !5
  %add10 = add i64 %i9, 2, !dbg !182
  store i64 %add10, ptr %i, align 8, !dbg !182, !tbaa !5
  br label %while.cond, !dbg !183

else:                                             ; preds = %and.merge
  br label %merge, !dbg !183

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !183
  %s11 = load i64, ptr %s, align 8, !dbg !183, !tbaa !5
  %i12 = load i64, ptr %i, align 8, !dbg !183, !tbaa !5
  %chr13 = call i64 @byte_at(i64 %s11, i64 %i12), !dbg !183
  %eq14 = icmp eq i64 %chr13, 123, !dbg !183
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !183
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !183
  br i1 %cond16, label %then17, label %else18, !dbg !183

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !183

then17:                                           ; preds = %merge
  ret i64 1, !dbg !184

else18:                                           ; preds = %merge
  br label %merge19, !dbg !184

merge19:                                          ; preds = %else18
  %i20 = load i64, ptr %i, align 8, !dbg !185, !tbaa !5
  %add21 = add i64 %i20, 1, !dbg !185
  store i64 %add21, ptr %i, align 8, !dbg !185, !tbaa !5
  br label %while.cond, !dbg !185
}

define i64 @codegen_interpolated_string(i64 %0, i64 %1) !dbg !186 {
entry:
  %ctx = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %ctx, align 8, !dbg !181
  %raw = alloca i64, align 8, !dbg !181
  store i64 %1, ptr %raw, align 8, !dbg !181
  %result = alloca i64, align 8, !dbg !200
  store i64 0, ptr %result, align 8, !dbg !200, !tbaa !5
    #dbg_declare(ptr %result, !188, !DIExpression(), !201)
  %current = alloca i64, align 8, !dbg !202
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !202, !tbaa !5
    #dbg_declare(ptr %current, !189, !DIExpression(), !203)
  %in_expr = alloca i64, align 8, !dbg !204
  store i64 0, ptr %in_expr, align 8, !dbg !204, !tbaa !5
    #dbg_declare(ptr %in_expr, !190, !DIExpression(), !205)
  %i = alloca i64, align 8, !dbg !206
  store i64 0, ptr %i, align 8, !dbg !206, !tbaa !5
    #dbg_declare(ptr %i, !191, !DIExpression(), !207)
  %raw1 = load i64, ptr %raw, align 8, !dbg !208, !tbaa !5
  %call = call i64 @strlen(i64 %raw1), !dbg !208
  %len = alloca i64, align 8, !dbg !208
  store i64 %call, ptr %len, align 8, !dbg !208
    #dbg_declare(ptr %len, !192, !DIExpression(), !209)
  br label %while.cond, !dbg !210

while.cond:                                       ; preds = %merge87, %then85, %merge52, %merge58, %merge25, %then23, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !210, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !210
  %lt.i64 = zext i1 %lt to i64, !dbg !210
  %cond = trunc i64 %lt.i64 to i1, !dbg !210
  br i1 %cond, label %while.body, label %while.end, !dbg !210

while.body:                                       ; preds = %while.cond
  %raw3 = load i64, ptr %raw, align 8, !dbg !211, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !211, !tbaa !5
  %chr = call i64 @byte_at(i64 %raw3, i64 %i4), !dbg !211
  %ch = alloca i64, align 8, !dbg !211
  store i64 %chr, ptr %ch, align 8, !dbg !211
    #dbg_declare(ptr %ch, !193, !DIExpression(), !212)
  %in_expr5 = load i64, ptr %in_expr, align 8, !dbg !211, !tbaa !5
  %not.cmp = icmp eq i64 %in_expr5, 0, !dbg !211
  %not = zext i1 %not.cmp to i64, !dbg !211
  %cond6 = trunc i64 %not to i1, !dbg !211
  br i1 %cond6, label %then, label %else, !dbg !211

while.end:                                        ; preds = %while.cond
  %current107 = load i64, ptr %current, align 8, !dbg !213, !tbaa !5
  %call108 = call i64 @strlen(i64 %current107), !dbg !213
  %gt109 = icmp sgt i64 %call108, 0, !dbg !213
  %gt.i64110 = zext i1 %gt109 to i64, !dbg !213
  %cond111 = trunc i64 %gt.i64110 to i1, !dbg !213
  br i1 %cond111, label %then112, label %else113, !dbg !213

then:                                             ; preds = %while.body
  %eq = icmp eq i64 %chr, 92, !dbg !211
  %eq.i64 = zext i1 %eq to i64, !dbg !211
  %and.l = trunc i64 %eq.i64 to i1, !dbg !211
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !211

else:                                             ; preds = %while.body
  br label %merge, !dbg !214

merge:                                            ; preds = %else, %post.cont80
  %ifval81 = phi i64 [ 0, %post.cont80 ], [ 0, %else ], !dbg !214
  %eq82 = icmp eq i64 %chr, 125, !dbg !214
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !214
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !214
  br i1 %cond84, label %then85, label %else86, !dbg !214

and.rhs:                                          ; preds = %then
  %i7 = load i64, ptr %i, align 8, !dbg !211, !tbaa !5
  %add = add i64 %i7, 1, !dbg !211
  %lt8 = icmp slt i64 %add, %call, !dbg !211
  %lt.i649 = zext i1 %lt8 to i64, !dbg !211
  %and.r = trunc i64 %lt.i649 to i1, !dbg !211
  br label %and.merge, !dbg !211

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %lt.i649, %and.rhs ], !dbg !211
  %cond10 = trunc i64 %and to i1, !dbg !211
  br i1 %cond10, label %then11, label %else12, !dbg !211

then11:                                           ; preds = %and.merge
  %raw14 = load i64, ptr %raw, align 8, !dbg !215, !tbaa !5
  %i15 = load i64, ptr %i, align 8, !dbg !215, !tbaa !5
  %add16 = add i64 %i15, 1, !dbg !215
  %chr17 = call i64 @byte_at(i64 %raw14, i64 %add16), !dbg !215
  %next = alloca i64, align 8, !dbg !215
  store i64 %chr17, ptr %next, align 8, !dbg !215
    #dbg_declare(ptr %next, !194, !DIExpression(), !216)
  %eq18 = icmp eq i64 %chr17, 123, !dbg !215
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !215
  %or.l = trunc i64 %eq.i6419 to i1, !dbg !215
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !215

else12:                                           ; preds = %and.merge
  br label %merge13, !dbg !217

merge13:                                          ; preds = %else12, %post.cont45
  %ifval46 = phi i64 [ 0, %post.cont45 ], [ 0, %else12 ], !dbg !217
  %eq47 = icmp eq i64 %chr, 123, !dbg !217
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !217
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !217
  br i1 %cond49, label %then50, label %else51, !dbg !217

or.rhs:                                           ; preds = %then11
  %eq20 = icmp eq i64 %chr17, 125, !dbg !215
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !215
  br label %or.merge, !dbg !215

or.merge:                                         ; preds = %or.rhs, %then11
  %or = phi i64 [ 1, %then11 ], [ %eq.i6421, %or.rhs ], !dbg !215
  %cond22 = trunc i64 %or to i1, !dbg !215
  br i1 %cond22, label %then23, label %else24, !dbg !215

then23:                                           ; preds = %or.merge
  %current26 = load i64, ptr %current, align 8, !dbg !218, !tbaa !5
  %raw27 = load i64, ptr %raw, align 8, !dbg !218, !tbaa !5
  %i28 = load i64, ptr %i, align 8, !dbg !218, !tbaa !5
  %add29 = add i64 %i28, 1, !dbg !218
  %i30 = load i64, ptr %i, align 8, !dbg !218, !tbaa !5
  %add31 = add i64 %i30, 2, !dbg !218
  %call32 = call i64 @slice(i64 %raw27, i64 %add29, i64 %add31), !dbg !218
  %call33 = call i64 @vela_str_concat3(i64 %current26, i64 %call32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !218
  store i64 %call33, ptr %current, align 8, !dbg !218, !tbaa !5
  %i34 = load i64, ptr %i, align 8, !dbg !219, !tbaa !5
  %add35 = add i64 %i34, 2, !dbg !219
  store i64 %add35, ptr %i, align 8, !dbg !219, !tbaa !5
  br label %while.cond, !dbg !220

else24:                                           ; preds = %or.merge
  br label %merge25, !dbg !220

merge25:                                          ; preds = %else24, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else24 ], !dbg !220
  %current36 = load i64, ptr %current, align 8, !dbg !221, !tbaa !5
  %raw37 = load i64, ptr %raw, align 8, !dbg !221, !tbaa !5
  %i38 = load i64, ptr %i, align 8, !dbg !221, !tbaa !5
  %i39 = load i64, ptr %i, align 8, !dbg !221, !tbaa !5
  %add40 = add i64 %i39, 2, !dbg !221
  %call41 = call i64 @slice(i64 %raw37, i64 %i38, i64 %add40), !dbg !221
  %call42 = call i64 @vela_str_concat3(i64 %current36, i64 %call41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !221
  store i64 %call42, ptr %current, align 8, !dbg !221, !tbaa !5
  %i43 = load i64, ptr %i, align 8, !dbg !222, !tbaa !5
  %add44 = add i64 %i43, 2, !dbg !222
  store i64 %add44, ptr %i, align 8, !dbg !222, !tbaa !5
  br label %while.cond, !dbg !217

post.cont:                                        ; No predecessors!
  br label %merge25, !dbg !220

post.cont45:                                      ; No predecessors!
  br label %merge13, !dbg !217

then50:                                           ; preds = %merge13
  %current53 = load i64, ptr %current, align 8, !dbg !217, !tbaa !5
  %call54 = call i64 @strlen(i64 %current53), !dbg !217
  %gt = icmp sgt i64 %call54, 0, !dbg !217
  %gt.i64 = zext i1 %gt to i64, !dbg !217
  %cond55 = trunc i64 %gt.i64 to i1, !dbg !217
  br i1 %cond55, label %then56, label %else57, !dbg !217

else51:                                           ; preds = %merge13
  br label %merge52, !dbg !223

merge52:                                          ; preds = %else51, %post.cont69
  %ifval70 = phi i64 [ 0, %post.cont69 ], [ 0, %else51 ], !dbg !223
  %current71 = load i64, ptr %current, align 8, !dbg !224, !tbaa !5
  %raw72 = load i64, ptr %raw, align 8, !dbg !224, !tbaa !5
  %i73 = load i64, ptr %i, align 8, !dbg !224, !tbaa !5
  %i74 = load i64, ptr %i, align 8, !dbg !224, !tbaa !5
  %add75 = add i64 %i74, 1, !dbg !224
  %call76 = call i64 @slice(i64 %raw72, i64 %i73, i64 %add75), !dbg !224
  %call77 = call i64 @vela_str_concat3(i64 %current71, i64 %call76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !224
  store i64 %call77, ptr %current, align 8, !dbg !224, !tbaa !5
  %i78 = load i64, ptr %i, align 8, !dbg !225, !tbaa !5
  %add79 = add i64 %i78, 1, !dbg !225
  store i64 %add79, ptr %i, align 8, !dbg !225, !tbaa !5
  br label %while.cond, !dbg !214

then56:                                           ; preds = %then50
  %current59 = load i64, ptr %current, align 8, !dbg !226, !tbaa !5
  %call60 = call i64 @process_escape_sequences(i64 %current59), !dbg !226
  %processed = alloca i64, align 8, !dbg !226
  store i64 %call60, ptr %processed, align 8, !dbg !226
    #dbg_declare(ptr %processed, !195, !DIExpression(), !227)
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !5
  %g_escape_out_len = load i64, ptr @g_escape_out_len, align 8, !dbg !228, !tbaa !5
  %call62 = call i64 @emit_string_with_len(i64 %ctx61, i64 %call60, i64 %g_escape_out_len), !dbg !228
  %lit_val = alloca i64, align 8, !dbg !228
  store i64 %call62, ptr %lit_val, align 8, !dbg !228
    #dbg_declare(ptr %lit_val, !196, !DIExpression(), !229)
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !5
  %result64 = load i64, ptr %result, align 8, !dbg !230, !tbaa !5
  %call65 = call i64 @interp_concat(i64 %ctx63, i64 %result64, i64 %call62), !dbg !230
  store i64 %call65, ptr %result, align 8, !dbg !230, !tbaa !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !231, !tbaa !5
  br label %merge58, !dbg !231

else57:                                           ; preds = %then50
  br label %merge58, !dbg !231

merge58:                                          ; preds = %else57, %then56
  %ifval66 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), %then56 ], [ 0, %else57 ], !dbg !231
  store i64 1, ptr %in_expr, align 8, !dbg !232, !tbaa !5
  %i67 = load i64, ptr %i, align 8, !dbg !233, !tbaa !5
  %add68 = add i64 %i67, 1, !dbg !233
  store i64 %add68, ptr %i, align 8, !dbg !233, !tbaa !5
  br label %while.cond, !dbg !223

post.cont69:                                      ; No predecessors!
  br label %merge52, !dbg !223

post.cont80:                                      ; No predecessors!
  br label %merge, !dbg !214

then85:                                           ; preds = %merge
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !5
  %current89 = load i64, ptr %current, align 8, !dbg !234, !tbaa !5
  %call90 = call i64 @interp_eval_expr(i64 %ctx88, i64 %current89), !dbg !234
  %expr_val = alloca i64, align 8, !dbg !234
  store i64 %call90, ptr %expr_val, align 8, !dbg !234
    #dbg_declare(ptr %expr_val, !197, !DIExpression(), !235)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !236, !tbaa !5
  %result92 = load i64, ptr %result, align 8, !dbg !236, !tbaa !5
  %call93 = call i64 @interp_concat(i64 %ctx91, i64 %result92, i64 %call90), !dbg !236
  store i64 %call93, ptr %result, align 8, !dbg !236, !tbaa !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !237, !tbaa !5
  store i64 0, ptr %in_expr, align 8, !dbg !238, !tbaa !5
  %i94 = load i64, ptr %i, align 8, !dbg !239, !tbaa !5
  %add95 = add i64 %i94, 1, !dbg !239
  store i64 %add95, ptr %i, align 8, !dbg !239, !tbaa !5
  br label %while.cond, !dbg !240

else86:                                           ; preds = %merge
  br label %merge87, !dbg !240

merge87:                                          ; preds = %else86, %post.cont96
  %ifval97 = phi i64 [ 0, %post.cont96 ], [ 0, %else86 ], !dbg !240
  %current98 = load i64, ptr %current, align 8, !dbg !241, !tbaa !5
  %raw99 = load i64, ptr %raw, align 8, !dbg !241, !tbaa !5
  %i100 = load i64, ptr %i, align 8, !dbg !241, !tbaa !5
  %i101 = load i64, ptr %i, align 8, !dbg !241, !tbaa !5
  %add102 = add i64 %i101, 1, !dbg !241
  %call103 = call i64 @slice(i64 %raw99, i64 %i100, i64 %add102), !dbg !241
  %call104 = call i64 @vela_str_concat3(i64 %current98, i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !241
  store i64 %call104, ptr %current, align 8, !dbg !241, !tbaa !5
  %i105 = load i64, ptr %i, align 8, !dbg !213, !tbaa !5
  %add106 = add i64 %i105, 1, !dbg !213
  store i64 %add106, ptr %i, align 8, !dbg !213, !tbaa !5
  br label %while.cond, !dbg !213

post.cont96:                                      ; No predecessors!
  br label %merge87, !dbg !240

then112:                                          ; preds = %while.end
  %current115 = load i64, ptr %current, align 8, !dbg !242, !tbaa !5
  %call116 = call i64 @process_escape_sequences(i64 %current115), !dbg !242
  %processed117 = alloca i64, align 8, !dbg !242
  store i64 %call116, ptr %processed117, align 8, !dbg !242
    #dbg_declare(ptr %processed117, !198, !DIExpression(), !243)
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !244, !tbaa !5
  %g_escape_out_len119 = load i64, ptr @g_escape_out_len, align 8, !dbg !244, !tbaa !5
  %call120 = call i64 @emit_string_with_len(i64 %ctx118, i64 %call116, i64 %g_escape_out_len119), !dbg !244
  %lit_val121 = alloca i64, align 8, !dbg !244
  store i64 %call120, ptr %lit_val121, align 8, !dbg !244
    #dbg_declare(ptr %lit_val121, !199, !DIExpression(), !245)
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !5
  %result123 = load i64, ptr %result, align 8, !dbg !246, !tbaa !5
  %call124 = call i64 @interp_concat(i64 %ctx122, i64 %result123, i64 %call120), !dbg !246
  store i64 %call124, ptr %result, align 8, !dbg !246, !tbaa !5
  br label %merge114, !dbg !246

else113:                                          ; preds = %while.end
  br label %merge114, !dbg !246

merge114:                                         ; preds = %else113, %then112
  %ifval125 = phi i64 [ %call124, %then112 ], [ 0, %else113 ], !dbg !246
  %result126 = load i64, ptr %result, align 8, !dbg !246, !tbaa !5
  %eq127 = icmp eq i64 %result126, 0, !dbg !246
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !246
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !246
  br i1 %cond129, label %then130, label %else131, !dbg !246

then130:                                          ; preds = %merge114
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !5
  %call134 = call i64 @emit_raw_string(i64 %ctx133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !247
  ret i64 %call134, !dbg !247

else131:                                          ; preds = %merge114
  br label %merge132, !dbg !247

merge132:                                         ; preds = %else131
  %result135 = load i64, ptr %result, align 8, !dbg !248, !tbaa !5
  ret i64 %result135, !dbg !248
}

define i64 @process_escape_sequences(i64 %0) !dbg !164 {
entry:
  %s = alloca i64, align 8, !dbg !249
  store i64 %0, ptr %s, align 8, !dbg !249
  %s1 = load i64, ptr %s, align 8, !dbg !251, !tbaa !5
  %call = call i64 @strlen(i64 %s1), !dbg !251
  %len = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %len, align 8, !dbg !251
    #dbg_declare(ptr %len, !166, !DIExpression(), !252)
  %eq = icmp eq i64 %call, 0, !dbg !251
  %eq.i64 = zext i1 %eq to i64, !dbg !251
  %cond = trunc i64 %eq.i64 to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  store i64 0, ptr @g_escape_out_len, align 8, !dbg !253, !tbaa !5
  %s2 = load i64, ptr %s, align 8, !dbg !254, !tbaa !5
  ret i64 %s2, !dbg !254

else:                                             ; preds = %entry
  br label %merge, !dbg !254

merge:                                            ; preds = %else
  %out_len = alloca i64, align 8, !dbg !255
  store i64 0, ptr %out_len, align 8, !dbg !255, !tbaa !5
    #dbg_declare(ptr %out_len, !167, !DIExpression(), !256)
  %i = alloca i64, align 8, !dbg !257
  store i64 0, ptr %i, align 8, !dbg !257, !tbaa !5
    #dbg_declare(ptr %i, !168, !DIExpression(), !258)
  %changed = alloca i64, align 8, !dbg !259
  store i64 0, ptr %changed, align 8, !dbg !259, !tbaa !5
    #dbg_declare(ptr %changed, !169, !DIExpression(), !260)
  br label %while.cond, !dbg !261

while.cond:                                       ; preds = %merge16, %then62, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !261, !tbaa !5
  %lt = icmp slt i64 %i3, %call, !dbg !261
  %lt.i64 = zext i1 %lt to i64, !dbg !261
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !261
  br i1 %cond4, label %while.body, label %while.end, !dbg !261

while.body:                                       ; preds = %while.cond
  %s5 = load i64, ptr %s, align 8, !dbg !262, !tbaa !5
  %i6 = load i64, ptr %i, align 8, !dbg !262, !tbaa !5
  %call7 = call i64 @byte_at(i64 %s5, i64 %i6), !dbg !262
  %ch = alloca i64, align 8, !dbg !262
  store i64 %call7, ptr %ch, align 8, !dbg !262
    #dbg_declare(ptr %ch, !170, !DIExpression(), !263)
  %eq8 = icmp eq i64 %call7, 92, !dbg !262
  %eq.i649 = zext i1 %eq8 to i64, !dbg !262
  %and.l = trunc i64 %eq.i649 to i1, !dbg !262
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !262

while.end:                                        ; preds = %while.cond
  %changed74 = load i64, ptr %changed, align 8, !dbg !264, !tbaa !5
  %not.cmp = icmp eq i64 %changed74, 0, !dbg !264
  %not = zext i1 %not.cmp to i64, !dbg !264
  %cond75 = trunc i64 %not to i1, !dbg !264
  br i1 %cond75, label %then76, label %else77, !dbg !264

and.rhs:                                          ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !262, !tbaa !5
  %add = add i64 %i10, 1, !dbg !262
  %lt11 = icmp slt i64 %add, %call, !dbg !262
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !262
  %and.r = trunc i64 %lt.i6412 to i1, !dbg !262
  br label %and.merge, !dbg !262

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i6412, %and.rhs ], !dbg !262
  %cond13 = trunc i64 %and to i1, !dbg !262
  br i1 %cond13, label %then14, label %else15, !dbg !262

then14:                                           ; preds = %and.merge
  %s17 = load i64, ptr %s, align 8, !dbg !265, !tbaa !5
  %i18 = load i64, ptr %i, align 8, !dbg !265, !tbaa !5
  %add19 = add i64 %i18, 1, !dbg !265
  %call20 = call i64 @byte_at(i64 %s17, i64 %add19), !dbg !265
  %next = alloca i64, align 8, !dbg !265
  store i64 %call20, ptr %next, align 8, !dbg !265
    #dbg_declare(ptr %next, !171, !DIExpression(), !266)
  %eq21 = icmp eq i64 %call20, 110, !dbg !265
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !265
  %or.l = trunc i64 %eq.i6422 to i1, !dbg !265
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !265

else15:                                           ; preds = %and.merge
  br label %merge16, !dbg !267

merge16:                                          ; preds = %else15, %merge64
  %ifval69 = phi i64 [ %ifval, %merge64 ], [ 0, %else15 ], !dbg !267
  %out_len70 = load i64, ptr %out_len, align 8, !dbg !268, !tbaa !5
  %add71 = add i64 %out_len70, 1, !dbg !268
  store i64 %add71, ptr %out_len, align 8, !dbg !268, !tbaa !5
  %i72 = load i64, ptr %i, align 8, !dbg !264, !tbaa !5
  %add73 = add i64 %i72, 1, !dbg !264
  store i64 %add73, ptr %i, align 8, !dbg !264, !tbaa !5
  br label %while.cond, !dbg !264

or.rhs:                                           ; preds = %then14
  %eq23 = icmp eq i64 %call20, 116, !dbg !265
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !265
  br label %or.merge, !dbg !265

or.merge:                                         ; preds = %or.rhs, %then14
  %or = phi i64 [ 1, %then14 ], [ %eq.i6424, %or.rhs ], !dbg !265
  %or.l25 = trunc i64 %or to i1, !dbg !265
  br i1 %or.l25, label %or.merge27, label %or.rhs26, !dbg !265

or.rhs26:                                         ; preds = %or.merge
  %eq28 = icmp eq i64 %call20, 114, !dbg !265
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !265
  br label %or.merge27, !dbg !265

or.merge27:                                       ; preds = %or.rhs26, %or.merge
  %or30 = phi i64 [ 1, %or.merge ], [ %eq.i6429, %or.rhs26 ], !dbg !265
  %or.l31 = trunc i64 %or30 to i1, !dbg !265
  br i1 %or.l31, label %or.merge33, label %or.rhs32, !dbg !265

or.rhs32:                                         ; preds = %or.merge27
  %eq34 = icmp eq i64 %call20, 92, !dbg !265
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !265
  br label %or.merge33, !dbg !265

or.merge33:                                       ; preds = %or.rhs32, %or.merge27
  %or36 = phi i64 [ 1, %or.merge27 ], [ %eq.i6435, %or.rhs32 ], !dbg !265
  %or.l37 = trunc i64 %or36 to i1, !dbg !265
  br i1 %or.l37, label %or.merge39, label %or.rhs38, !dbg !265

or.rhs38:                                         ; preds = %or.merge33
  %eq40 = icmp eq i64 %call20, 34, !dbg !265
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !265
  br label %or.merge39, !dbg !265

or.merge39:                                       ; preds = %or.rhs38, %or.merge33
  %or42 = phi i64 [ 1, %or.merge33 ], [ %eq.i6441, %or.rhs38 ], !dbg !265
  %or.l43 = trunc i64 %or42 to i1, !dbg !265
  br i1 %or.l43, label %or.merge45, label %or.rhs44, !dbg !265

or.rhs44:                                         ; preds = %or.merge39
  %eq46 = icmp eq i64 %call20, 48, !dbg !265
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !265
  br label %or.merge45, !dbg !265

or.merge45:                                       ; preds = %or.rhs44, %or.merge39
  %or48 = phi i64 [ 1, %or.merge39 ], [ %eq.i6447, %or.rhs44 ], !dbg !265
  %or.l49 = trunc i64 %or48 to i1, !dbg !265
  br i1 %or.l49, label %or.merge51, label %or.rhs50, !dbg !265

or.rhs50:                                         ; preds = %or.merge45
  %eq52 = icmp eq i64 %call20, 123, !dbg !265
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !265
  br label %or.merge51, !dbg !265

or.merge51:                                       ; preds = %or.rhs50, %or.merge45
  %or54 = phi i64 [ 1, %or.merge45 ], [ %eq.i6453, %or.rhs50 ], !dbg !265
  %or.l55 = trunc i64 %or54 to i1, !dbg !265
  br i1 %or.l55, label %or.merge57, label %or.rhs56, !dbg !265

or.rhs56:                                         ; preds = %or.merge51
  %eq58 = icmp eq i64 %call20, 125, !dbg !265
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !265
  br label %or.merge57, !dbg !265

or.merge57:                                       ; preds = %or.rhs56, %or.merge51
  %or60 = phi i64 [ 1, %or.merge51 ], [ %eq.i6459, %or.rhs56 ], !dbg !265
  %cond61 = trunc i64 %or60 to i1, !dbg !265
  br i1 %cond61, label %then62, label %else63, !dbg !265

then62:                                           ; preds = %or.merge57
  %out_len65 = load i64, ptr %out_len, align 8, !dbg !269, !tbaa !5
  %add66 = add i64 %out_len65, 1, !dbg !269
  store i64 %add66, ptr %out_len, align 8, !dbg !269, !tbaa !5
  %i67 = load i64, ptr %i, align 8, !dbg !270, !tbaa !5
  %add68 = add i64 %i67, 2, !dbg !270
  store i64 %add68, ptr %i, align 8, !dbg !270, !tbaa !5
  store i64 1, ptr %changed, align 8, !dbg !271, !tbaa !5
  br label %while.cond, !dbg !267

else63:                                           ; preds = %or.merge57
  br label %merge64, !dbg !267

merge64:                                          ; preds = %else63, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else63 ], !dbg !267
  br label %merge16, !dbg !267

post.cont:                                        ; No predecessors!
  br label %merge64, !dbg !267

then76:                                           ; preds = %while.end
  store i64 %call, ptr @g_escape_out_len, align 8, !dbg !272, !tbaa !5
  %s79 = load i64, ptr %s, align 8, !dbg !273, !tbaa !5
  ret i64 %s79, !dbg !273

else77:                                           ; preds = %while.end
  br label %merge78, !dbg !273

merge78:                                          ; preds = %else77
  %out_len80 = load i64, ptr %out_len, align 8, !dbg !274, !tbaa !5
  %add81 = add i64 %out_len80, 1, !dbg !274
  %call82 = call i64 @__vela_page_alloc(i64 %add81), !dbg !274
  %buf = alloca i64, align 8, !dbg !274
  store i64 %call82, ptr %buf, align 8, !dbg !274
    #dbg_declare(ptr %buf, !172, !DIExpression(), !275)
  %eq83 = icmp eq i64 %call82, 0, !dbg !274
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !274
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !274
  br i1 %cond85, label %then86, label %else87, !dbg !274

then86:                                           ; preds = %merge78
  %call89 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !274
  store i64 %call, ptr @g_escape_out_len, align 8, !dbg !276, !tbaa !5
  %s90 = load i64, ptr %s, align 8, !dbg !277, !tbaa !5
  ret i64 %s90, !dbg !277

else87:                                           ; preds = %merge78
  br label %merge88, !dbg !277

merge88:                                          ; preds = %else87
  store i64 0, ptr %i, align 8, !dbg !278, !tbaa !5
  %out_idx = alloca i64, align 8, !dbg !279
  store i64 0, ptr %out_idx, align 8, !dbg !279, !tbaa !5
    #dbg_declare(ptr %out_idx, !173, !DIExpression(), !280)
  br label %while.cond91, !dbg !281

while.cond91:                                     ; preds = %merge116, %then203, %then170, %then155, %then140, %then125, %merge88
  %i94 = load i64, ptr %i, align 8, !dbg !281, !tbaa !5
  %lt95 = icmp slt i64 %i94, %call, !dbg !281
  %lt.i6496 = zext i1 %lt95 to i64, !dbg !281
  %cond97 = trunc i64 %lt.i6496 to i1, !dbg !281
  br i1 %cond97, label %while.body92, label %while.end93, !dbg !281

while.body92:                                     ; preds = %while.cond91
  %s98 = load i64, ptr %s, align 8, !dbg !282, !tbaa !5
  %i99 = load i64, ptr %i, align 8, !dbg !282, !tbaa !5
  %call100 = call i64 @byte_at(i64 %s98, i64 %i99), !dbg !282
  %ch101 = alloca i64, align 8, !dbg !282
  store i64 %call100, ptr %ch101, align 8, !dbg !282
    #dbg_declare(ptr %ch101, !174, !DIExpression(), !283)
  %eq102 = icmp eq i64 %call100, 92, !dbg !282
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !282
  %and.l104 = trunc i64 %eq.i64103 to i1, !dbg !282
  br i1 %and.l104, label %and.rhs105, label %and.merge106, !dbg !282

while.end93:                                      ; preds = %while.cond91
  %out_len223 = load i64, ptr %out_len, align 8, !dbg !284, !tbaa !5
  %add224 = add i64 %call82, %out_len223, !dbg !284
  %call225 = call i64 @memset(i64 %add224, i64 0, i64 1), !dbg !284
  %out_len226 = load i64, ptr %out_len, align 8, !dbg !285, !tbaa !5
  store i64 %out_len226, ptr @g_escape_out_len, align 8, !dbg !285, !tbaa !5
  %out_len227 = load i64, ptr %out_len, align 8, !dbg !163, !tbaa !5
  %call228 = call i64 @__vela_string_from_ptr_len(i64 %call82, i64 %out_len227), !dbg !163
  ret i64 %call228, !dbg !163

and.rhs105:                                       ; preds = %while.body92
  %i107 = load i64, ptr %i, align 8, !dbg !282, !tbaa !5
  %add108 = add i64 %i107, 1, !dbg !282
  %lt109 = icmp slt i64 %add108, %call, !dbg !282
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !282
  %and.r111 = trunc i64 %lt.i64110 to i1, !dbg !282
  br label %and.merge106, !dbg !282

and.merge106:                                     ; preds = %and.rhs105, %while.body92
  %and112 = phi i64 [ 0, %while.body92 ], [ %lt.i64110, %and.rhs105 ], !dbg !282
  %cond113 = trunc i64 %and112 to i1, !dbg !282
  br i1 %cond113, label %then114, label %else115, !dbg !282

then114:                                          ; preds = %and.merge106
  %s117 = load i64, ptr %s, align 8, !dbg !286, !tbaa !5
  %i118 = load i64, ptr %i, align 8, !dbg !286, !tbaa !5
  %add119 = add i64 %i118, 1, !dbg !286
  %call120 = call i64 @byte_at(i64 %s117, i64 %add119), !dbg !286
  %next121 = alloca i64, align 8, !dbg !286
  store i64 %call120, ptr %next121, align 8, !dbg !286
    #dbg_declare(ptr %next121, !175, !DIExpression(), !287)
  %eq122 = icmp eq i64 %call120, 110, !dbg !286
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !286
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !286
  br i1 %cond124, label %then125, label %else126, !dbg !286

else115:                                          ; preds = %and.merge106
  br label %merge116, !dbg !288

merge116:                                         ; preds = %else115, %merge205
  %ifval215 = phi i64 [ %ifval214, %merge205 ], [ 0, %else115 ], !dbg !288
  %out_idx216 = load i64, ptr %out_idx, align 8, !dbg !288, !tbaa !5
  %add217 = add i64 %call82, %out_idx216, !dbg !288
  %call218 = call i64 @memset(i64 %add217, i64 %call100, i64 1), !dbg !288
  %out_idx219 = load i64, ptr %out_idx, align 8, !dbg !289, !tbaa !5
  %add220 = add i64 %out_idx219, 1, !dbg !289
  store i64 %add220, ptr %out_idx, align 8, !dbg !289, !tbaa !5
  %i221 = load i64, ptr %i, align 8, !dbg !284, !tbaa !5
  %add222 = add i64 %i221, 1, !dbg !284
  store i64 %add222, ptr %i, align 8, !dbg !284, !tbaa !5
  br label %while.cond91, !dbg !284

then125:                                          ; preds = %then114
  %out_idx128 = load i64, ptr %out_idx, align 8, !dbg !286, !tbaa !5
  %add129 = add i64 %call82, %out_idx128, !dbg !286
  %call130 = call i64 @memset(i64 %add129, i64 10, i64 1), !dbg !286
  %out_idx131 = load i64, ptr %out_idx, align 8, !dbg !290, !tbaa !5
  %add132 = add i64 %out_idx131, 1, !dbg !290
  store i64 %add132, ptr %out_idx, align 8, !dbg !290, !tbaa !5
  %i133 = load i64, ptr %i, align 8, !dbg !291, !tbaa !5
  %add134 = add i64 %i133, 2, !dbg !291
  store i64 %add134, ptr %i, align 8, !dbg !291, !tbaa !5
  br label %while.cond91, !dbg !292

else126:                                          ; preds = %then114
  br label %merge127, !dbg !292

merge127:                                         ; preds = %else126, %post.cont135
  %ifval136 = phi i64 [ 0, %post.cont135 ], [ 0, %else126 ], !dbg !292
  %eq137 = icmp eq i64 %call120, 116, !dbg !292
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !292
  %cond139 = trunc i64 %eq.i64138 to i1, !dbg !292
  br i1 %cond139, label %then140, label %else141, !dbg !292

post.cont135:                                     ; No predecessors!
  br label %merge127, !dbg !292

then140:                                          ; preds = %merge127
  %out_idx143 = load i64, ptr %out_idx, align 8, !dbg !292, !tbaa !5
  %add144 = add i64 %call82, %out_idx143, !dbg !292
  %call145 = call i64 @memset(i64 %add144, i64 9, i64 1), !dbg !292
  %out_idx146 = load i64, ptr %out_idx, align 8, !dbg !293, !tbaa !5
  %add147 = add i64 %out_idx146, 1, !dbg !293
  store i64 %add147, ptr %out_idx, align 8, !dbg !293, !tbaa !5
  %i148 = load i64, ptr %i, align 8, !dbg !294, !tbaa !5
  %add149 = add i64 %i148, 2, !dbg !294
  store i64 %add149, ptr %i, align 8, !dbg !294, !tbaa !5
  br label %while.cond91, !dbg !295

else141:                                          ; preds = %merge127
  br label %merge142, !dbg !295

merge142:                                         ; preds = %else141, %post.cont150
  %ifval151 = phi i64 [ 0, %post.cont150 ], [ 0, %else141 ], !dbg !295
  %eq152 = icmp eq i64 %call120, 114, !dbg !295
  %eq.i64153 = zext i1 %eq152 to i64, !dbg !295
  %cond154 = trunc i64 %eq.i64153 to i1, !dbg !295
  br i1 %cond154, label %then155, label %else156, !dbg !295

post.cont150:                                     ; No predecessors!
  br label %merge142, !dbg !295

then155:                                          ; preds = %merge142
  %out_idx158 = load i64, ptr %out_idx, align 8, !dbg !295, !tbaa !5
  %add159 = add i64 %call82, %out_idx158, !dbg !295
  %call160 = call i64 @memset(i64 %add159, i64 13, i64 1), !dbg !295
  %out_idx161 = load i64, ptr %out_idx, align 8, !dbg !296, !tbaa !5
  %add162 = add i64 %out_idx161, 1, !dbg !296
  store i64 %add162, ptr %out_idx, align 8, !dbg !296, !tbaa !5
  %i163 = load i64, ptr %i, align 8, !dbg !297, !tbaa !5
  %add164 = add i64 %i163, 2, !dbg !297
  store i64 %add164, ptr %i, align 8, !dbg !297, !tbaa !5
  br label %while.cond91, !dbg !298

else156:                                          ; preds = %merge142
  br label %merge157, !dbg !298

merge157:                                         ; preds = %else156, %post.cont165
  %ifval166 = phi i64 [ 0, %post.cont165 ], [ 0, %else156 ], !dbg !298
  %eq167 = icmp eq i64 %call120, 48, !dbg !298
  %eq.i64168 = zext i1 %eq167 to i64, !dbg !298
  %cond169 = trunc i64 %eq.i64168 to i1, !dbg !298
  br i1 %cond169, label %then170, label %else171, !dbg !298

post.cont165:                                     ; No predecessors!
  br label %merge157, !dbg !298

then170:                                          ; preds = %merge157
  %out_idx173 = load i64, ptr %out_idx, align 8, !dbg !298, !tbaa !5
  %add174 = add i64 %call82, %out_idx173, !dbg !298
  %call175 = call i64 @memset(i64 %add174, i64 0, i64 1), !dbg !298
  %out_idx176 = load i64, ptr %out_idx, align 8, !dbg !299, !tbaa !5
  %add177 = add i64 %out_idx176, 1, !dbg !299
  store i64 %add177, ptr %out_idx, align 8, !dbg !299, !tbaa !5
  %i178 = load i64, ptr %i, align 8, !dbg !300, !tbaa !5
  %add179 = add i64 %i178, 2, !dbg !300
  store i64 %add179, ptr %i, align 8, !dbg !300, !tbaa !5
  br label %while.cond91, !dbg !301

else171:                                          ; preds = %merge157
  br label %merge172, !dbg !301

merge172:                                         ; preds = %else171, %post.cont180
  %ifval181 = phi i64 [ 0, %post.cont180 ], [ 0, %else171 ], !dbg !301
  %eq182 = icmp eq i64 %call120, 92, !dbg !301
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !301
  %or.l184 = trunc i64 %eq.i64183 to i1, !dbg !301
  br i1 %or.l184, label %or.merge186, label %or.rhs185, !dbg !301

post.cont180:                                     ; No predecessors!
  br label %merge172, !dbg !301

or.rhs185:                                        ; preds = %merge172
  %eq187 = icmp eq i64 %call120, 34, !dbg !301
  %eq.i64188 = zext i1 %eq187 to i64, !dbg !301
  br label %or.merge186, !dbg !301

or.merge186:                                      ; preds = %or.rhs185, %merge172
  %or189 = phi i64 [ 1, %merge172 ], [ %eq.i64188, %or.rhs185 ], !dbg !301
  %or.l190 = trunc i64 %or189 to i1, !dbg !301
  br i1 %or.l190, label %or.merge192, label %or.rhs191, !dbg !301

or.rhs191:                                        ; preds = %or.merge186
  %eq193 = icmp eq i64 %call120, 123, !dbg !301
  %eq.i64194 = zext i1 %eq193 to i64, !dbg !301
  br label %or.merge192, !dbg !301

or.merge192:                                      ; preds = %or.rhs191, %or.merge186
  %or195 = phi i64 [ 1, %or.merge186 ], [ %eq.i64194, %or.rhs191 ], !dbg !301
  %or.l196 = trunc i64 %or195 to i1, !dbg !301
  br i1 %or.l196, label %or.merge198, label %or.rhs197, !dbg !301

or.rhs197:                                        ; preds = %or.merge192
  %eq199 = icmp eq i64 %call120, 125, !dbg !301
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !301
  br label %or.merge198, !dbg !301

or.merge198:                                      ; preds = %or.rhs197, %or.merge192
  %or201 = phi i64 [ 1, %or.merge192 ], [ %eq.i64200, %or.rhs197 ], !dbg !301
  %cond202 = trunc i64 %or201 to i1, !dbg !301
  br i1 %cond202, label %then203, label %else204, !dbg !301

then203:                                          ; preds = %or.merge198
  %out_idx206 = load i64, ptr %out_idx, align 8, !dbg !301, !tbaa !5
  %add207 = add i64 %call82, %out_idx206, !dbg !301
  %call208 = call i64 @memset(i64 %add207, i64 %call120, i64 1), !dbg !301
  %out_idx209 = load i64, ptr %out_idx, align 8, !dbg !302, !tbaa !5
  %add210 = add i64 %out_idx209, 1, !dbg !302
  store i64 %add210, ptr %out_idx, align 8, !dbg !302, !tbaa !5
  %i211 = load i64, ptr %i, align 8, !dbg !303, !tbaa !5
  %add212 = add i64 %i211, 2, !dbg !303
  store i64 %add212, ptr %i, align 8, !dbg !303, !tbaa !5
  br label %while.cond91, !dbg !288

else204:                                          ; preds = %or.merge198
  br label %merge205, !dbg !288

merge205:                                         ; preds = %else204, %post.cont213
  %ifval214 = phi i64 [ 0, %post.cont213 ], [ 0, %else204 ], !dbg !288
  br label %merge116, !dbg !288

post.cont213:                                     ; No predecessors!
  br label %merge205, !dbg !288
}

define i64 @emit_string_with_len(i64 %0, i64 %1, i64 %2) !dbg !250 {
entry:
  %ctx = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %ctx, align 8, !dbg !158
  %s = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %s, align 8, !dbg !158
  %len = alloca i64, align 8, !dbg !158
  store i64 %2, ptr %len, align 8, !dbg !158
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !249
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !249
  %llvm_ctx = load i64, ptr %field, align 8, !dbg !249
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !5
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !249
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !249
  %module = load i64, ptr %field4, align 8, !dbg !249
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !5
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !249
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !249
  %builder = load i64, ptr %field7, align 8, !dbg !249
  %s8 = load i64, ptr %s, align 8, !dbg !249, !tbaa !5
  %len9 = load i64, ptr %len, align 8, !dbg !249, !tbaa !5
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !5
  %call = call i64 @codegen_target_ty_size(i64 %ctx10), !dbg !249
  %call11 = call i64 @vela_make_lps_global_sized(i64 %llvm_ctx, i64 %module, i64 %builder, i64 %s8, i64 %len9, i64 %call), !dbg !249
  ret i64 %call11, !dbg !249
}

declare i64 @slice(i64, i64, i64)

define i64 @interp_concat(i64 %0, i64 %1, i64 %2) !dbg !304 {
entry:
  %ctx = alloca i64, align 8, !dbg !312
  store i64 %0, ptr %ctx, align 8, !dbg !312
  %a = alloca i64, align 8, !dbg !312
  store i64 %1, ptr %a, align 8, !dbg !312
  %b = alloca i64, align 8, !dbg !312
  store i64 %2, ptr %b, align 8, !dbg !312
  %a1 = load i64, ptr %a, align 8, !dbg !312, !tbaa !5
  %eq = icmp eq i64 %a1, 0, !dbg !312
  %eq.i64 = zext i1 %eq to i64, !dbg !312
  %cond = trunc i64 %eq.i64 to i1, !dbg !312
  br i1 %cond, label %then, label %else, !dbg !312

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !319, !tbaa !5
  ret i64 %b2, !dbg !319

else:                                             ; preds = %entry
  br label %merge, !dbg !319

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !5
  %call = call i64 @get_or_declare_fn(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 2), !dbg !320
  %fn_val = alloca i64, align 8, !dbg !320
  store i64 %call, ptr %fn_val, align 8, !dbg !320
    #dbg_declare(ptr %fn_val, !306, !DIExpression(), !321)
  %args = alloca i64, align 8, !dbg !322
  %call4 = call i64 @List.new(), !dbg !322
  store i64 %call4, ptr %args, align 8, !dbg !322, !tbaa !5
    #dbg_declare(ptr %args, !307, !DIExpression(), !323)
  %args5 = load i64, ptr %args, align 8, !dbg !322, !tbaa !5
  %a6 = load i64, ptr %a, align 8, !dbg !322, !tbaa !5
  %call7 = call i64 @List.push(i64 %args5, i64 %a6), !dbg !322
  %args8 = load i64, ptr %args, align 8, !dbg !322, !tbaa !5
  %b9 = load i64, ptr %b, align 8, !dbg !322, !tbaa !5
  %call10 = call i64 @List.push(i64 %args8, i64 %b9), !dbg !322
  %call11 = call i64 @abi_is_typed(), !dbg !322
  %ne = icmp ne i64 %call11, 0, !dbg !322
  %ne.i64 = zext i1 %ne to i64, !dbg !322
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !322
  br i1 %cond12, label %then13, label %else14, !dbg !322

then13:                                           ; preds = %merge
  %param_types = alloca i64, align 8, !dbg !324
  %call16 = call i64 @List.new(), !dbg !324
  store i64 %call16, ptr %param_types, align 8, !dbg !324, !tbaa !5
    #dbg_declare(ptr %param_types, !308, !DIExpression(), !325)
  %param_types17 = load i64, ptr %param_types, align 8, !dbg !324, !tbaa !5
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !5
  %s.ptr = inttoptr i64 %ctx18 to ptr, !dbg !324
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !324
  %ty_ptr = load i64, ptr %field, align 8, !dbg !324
  %call19 = call i64 @List.push(i64 %param_types17, i64 %ty_ptr), !dbg !324
  %param_types20 = load i64, ptr %param_types, align 8, !dbg !324, !tbaa !5
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !5
  %s.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !324
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 13, !dbg !324
  %ty_ptr24 = load i64, ptr %field23, align 8, !dbg !324
  %call25 = call i64 @List.push(i64 %param_types20, i64 %ty_ptr24), !dbg !324
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !5
  %s.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !326
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 13, !dbg !326
  %ty_ptr29 = load i64, ptr %field28, align 8, !dbg !326
  %param_types30 = load i64, ptr %param_types, align 8, !dbg !326, !tbaa !5
  %call31 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr29, i64 %param_types30, i64 0), !dbg !326
  %fn_ty = alloca i64, align 8, !dbg !326
  store i64 %call31, ptr %fn_ty, align 8, !dbg !326
    #dbg_declare(ptr %fn_ty, !309, !DIExpression(), !327)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !328, !tbaa !5
  %s.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !328
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !328
  %builder = load i64, ptr %field34, align 8, !dbg !328
  %args35 = load i64, ptr %args, align 8, !dbg !328, !tbaa !5
  %call36 = call i64 @vela_build_call(i64 %builder, i64 %call31, i64 %call, i64 %args35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !328
  %raw = alloca i64, align 8, !dbg !328
  store i64 %call36, ptr %raw, align 8, !dbg !328
    #dbg_declare(ptr %raw, !310, !DIExpression(), !329)
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !330, !tbaa !5
  %s.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !330
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !330
  %builder40 = load i64, ptr %field39, align 8, !dbg !330
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !330, !tbaa !5
  %call42 = call i64 @codegen_target_ty_size(i64 %ctx41), !dbg !330
  %call43 = call i64 @LLVMBuildPtrToInt(i64 %builder40, i64 %call36, i64 %call42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !330
  ret i64 %call43, !dbg !330

else14:                                           ; preds = %merge
  br label %merge15, !dbg !330

merge15:                                          ; preds = %else14
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !331, !tbaa !5
  %call45 = call i64 @codegen_target_ty_size(i64 %ctx44), !dbg !331
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !331, !tbaa !5
  %call47 = call i64 @codegen_target_ty_size(i64 %ctx46), !dbg !331
  %call48 = call i64 @vela_make_fn_type_i64(i64 %call45, i64 %call47, i64 2, i64 0), !dbg !331
  %fn_ty49 = alloca i64, align 8, !dbg !331
  store i64 %call48, ptr %fn_ty49, align 8, !dbg !331
    #dbg_declare(ptr %fn_ty49, !311, !DIExpression(), !332)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !333, !tbaa !5
  %s.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !333
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !333
  %builder53 = load i64, ptr %field52, align 8, !dbg !333
  %args54 = load i64, ptr %args, align 8, !dbg !333, !tbaa !5
  %call55 = call i64 @vela_build_call(i64 %builder53, i64 %call48, i64 %call, i64 %args54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !333
  ret i64 %call55, !dbg !333
}

define internal i64 @interp_eval_expr(i64 %0, i64 %1) !dbg !334 {
entry:
  %ctx = alloca i64, align 8, !dbg !333
  store i64 %0, ptr %ctx, align 8, !dbg !333
  %expr_text = alloca i64, align 8, !dbg !333
  store i64 %1, ptr %expr_text, align 8, !dbg !333
  %expr_text1 = load i64, ptr %expr_text, align 8, !dbg !333, !tbaa !5
  %call = call i64 @interp_has_paren(i64 %expr_text1), !dbg !333
  %cond = trunc i64 %call to i1, !dbg !333
  br i1 %cond, label %then, label %else, !dbg !333

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !5
  %expr_text3 = load i64, ptr %expr_text, align 8, !dbg !343, !tbaa !5
  %call4 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %expr_text3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !343
  %call5 = call i64 @emit_raw_string(i64 %ctx2, i64 %call4), !dbg !343
  ret i64 %call5, !dbg !343

else:                                             ; preds = %entry
  br label %merge, !dbg !343

merge:                                            ; preds = %else
  %expr_text6 = load i64, ptr %expr_text, align 8, !dbg !344, !tbaa !5
  %call7 = call i64 @interp_find_dot(i64 %expr_text6), !dbg !344
  %dot_pos = alloca i64, align 8, !dbg !344
  store i64 %call7, ptr %dot_pos, align 8, !dbg !344
    #dbg_declare(ptr %dot_pos, !336, !DIExpression(), !345)
  %gt = icmp sgt i64 %call7, 0, !dbg !344
  %gt.i64 = zext i1 %gt to i64, !dbg !344
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !344
  br i1 %cond8, label %then9, label %else10, !dbg !344

then9:                                            ; preds = %merge
  %expr_text12 = load i64, ptr %expr_text, align 8, !dbg !346, !tbaa !5
  %call13 = call i64 @slice(i64 %expr_text12, i64 0, i64 %call7), !dbg !346
  %var_name = alloca i64, align 8, !dbg !346
  store i64 %call13, ptr %var_name, align 8, !dbg !346
    #dbg_declare(ptr %var_name, !337, !DIExpression(), !347)
  %expr_text14 = load i64, ptr %expr_text, align 8, !dbg !348, !tbaa !5
  %add = add i64 %call7, 1, !dbg !348
  %expr_text15 = load i64, ptr %expr_text, align 8, !dbg !348, !tbaa !5
  %call16 = call i64 @strlen(i64 %expr_text15), !dbg !348
  %call17 = call i64 @slice(i64 %expr_text14, i64 %add, i64 %call16), !dbg !348
  %field_name = alloca i64, align 8, !dbg !348
  store i64 %call17, ptr %field_name, align 8, !dbg !348
    #dbg_declare(ptr %field_name, !338, !DIExpression(), !349)
  %call18 = call i64 @interp_find_dot(i64 %call17), !dbg !348
  %gt19 = icmp sgt i64 %call18, 0, !dbg !348
  %gt.i6420 = zext i1 %gt19 to i64, !dbg !348
  %cond21 = trunc i64 %gt.i6420 to i1, !dbg !348
  br i1 %cond21, label %then22, label %else23, !dbg !348

else10:                                           ; preds = %merge
  br label %merge11, !dbg !350

merge11:                                          ; preds = %else10
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !351, !tbaa !5
  %expr_text32 = load i64, ptr %expr_text, align 8, !dbg !351, !tbaa !5
  %call33 = call i64 @lookup_sym(i64 %ctx31, i64 %expr_text32), !dbg !351
  %val = alloca i64, align 8, !dbg !351
  store i64 %call33, ptr %val, align 8, !dbg !351
    #dbg_declare(ptr %val, !339, !DIExpression(), !352)
  %ne = icmp ne i64 %call33, 0, !dbg !351
  %ne.i64 = zext i1 %ne to i64, !dbg !351
  %cond34 = trunc i64 %ne.i64 to i1, !dbg !351
  br i1 %cond34, label %then35, label %else36, !dbg !351

then22:                                           ; preds = %then9
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !353, !tbaa !5
  %expr_text26 = load i64, ptr %expr_text, align 8, !dbg !353, !tbaa !5
  %call27 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %expr_text26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !353
  %call28 = call i64 @emit_raw_string(i64 %ctx25, i64 %call27), !dbg !353
  ret i64 %call28, !dbg !353

else23:                                           ; preds = %then9
  br label %merge24, !dbg !353

merge24:                                          ; preds = %else23
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !350, !tbaa !5
  %call30 = call i64 @interp_eval_field(i64 %ctx29, i64 %call13, i64 %call17), !dbg !350
  ret i64 %call30, !dbg !350

then35:                                           ; preds = %merge11
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !351, !tbaa !5
  %expr_text39 = load i64, ptr %expr_text, align 8, !dbg !351, !tbaa !5
  %call40 = call i64 @sym_needs_load(i64 %ctx38, i64 %expr_text39), !dbg !351
  %cond41 = trunc i64 %call40 to i1, !dbg !351
  br i1 %cond41, label %then42, label %else43, !dbg !351

else36:                                           ; preds = %merge11
  br label %merge37, !dbg !354

merge37:                                          ; preds = %else36
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !355, !tbaa !5
  %expr_text84 = load i64, ptr %expr_text, align 8, !dbg !355, !tbaa !5
  %call85 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %expr_text84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !355
  %call86 = call i64 @emit_raw_string(i64 %ctx83, i64 %call85), !dbg !355
  ret i64 %call86, !dbg !355

then42:                                           ; preds = %then35
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !356, !tbaa !5
  %expr_text46 = load i64, ptr %expr_text, align 8, !dbg !356, !tbaa !5
  %call47 = call i64 @lookup_sym_type(i64 %ctx45, i64 %expr_text46), !dbg !356
  %sym_type = alloca i64, align 8, !dbg !356
  store i64 %call47, ptr %sym_type, align 8, !dbg !356
    #dbg_declare(ptr %sym_type, !340, !DIExpression(), !357)
  %call48 = call i64 @abi_is_typed(), !dbg !356
  %ne49 = icmp ne i64 %call48, 0, !dbg !356
  %ne.i6450 = zext i1 %ne49 to i64, !dbg !356
  %and.l = trunc i64 %ne.i6450 to i1, !dbg !356
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !356

else43:                                           ; preds = %then35
  br label %merge44, !dbg !358

merge44:                                          ; preds = %else43
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !354, !tbaa !5
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !354, !tbaa !5
  %expr_text80 = load i64, ptr %expr_text, align 8, !dbg !354, !tbaa !5
  %call81 = call i64 @lookup_sym_type(i64 %ctx79, i64 %expr_text80), !dbg !354
  %call82 = call i64 @interp_to_string(i64 %ctx78, i64 %call33, i64 %call81), !dbg !354
  ret i64 %call82, !dbg !354

and.rhs:                                          ; preds = %then42
  %call51 = call i64 @is_ptr_type(i64 %call47), !dbg !356
  %and.r = trunc i64 %call51 to i1, !dbg !356
  br label %and.merge, !dbg !356

and.merge:                                        ; preds = %and.rhs, %then42
  %and = phi i64 [ 0, %then42 ], [ %call51, %and.rhs ], !dbg !356
  %cond52 = trunc i64 %and to i1, !dbg !356
  br i1 %cond52, label %then53, label %else54, !dbg !356

then53:                                           ; preds = %and.merge
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !359, !tbaa !5
  %s.ptr = inttoptr i64 %ctx56 to ptr, !dbg !359
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !359
  %builder = load i64, ptr %field, align 8, !dbg !359
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !359, !tbaa !5
  %s.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !359
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 13, !dbg !359
  %ty_ptr = load i64, ptr %field59, align 8, !dbg !359
  %expr_text60 = load i64, ptr %expr_text, align 8, !dbg !359, !tbaa !5
  %call61 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_ptr, i64 %call33, i64 %expr_text60), !dbg !359
  %loaded = alloca i64, align 8, !dbg !359
  store i64 %call61, ptr %loaded, align 8, !dbg !359
    #dbg_declare(ptr %loaded, !341, !DIExpression(), !360)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !361, !tbaa !5
  %call63 = call i64 @interp_to_string(i64 %ctx62, i64 %call61, i64 %call47), !dbg !361
  ret i64 %call63, !dbg !361

else54:                                           ; preds = %and.merge
  br label %merge55, !dbg !361

merge55:                                          ; preds = %else54
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !362, !tbaa !5
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !362
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 2, !dbg !362
  %builder67 = load i64, ptr %field66, align 8, !dbg !362
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !362, !tbaa !5
  %call69 = call i64 @codegen_target_ty_size(i64 %ctx68), !dbg !362
  %expr_text70 = load i64, ptr %expr_text, align 8, !dbg !362, !tbaa !5
  %call71 = call i64 @LLVMBuildLoad2(i64 %builder67, i64 %call69, i64 %call33, i64 %expr_text70), !dbg !362
  %loaded72 = alloca i64, align 8, !dbg !362
  store i64 %call71, ptr %loaded72, align 8, !dbg !362
    #dbg_declare(ptr %loaded72, !342, !DIExpression(), !363)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !358, !tbaa !5
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !358, !tbaa !5
  %expr_text75 = load i64, ptr %expr_text, align 8, !dbg !358, !tbaa !5
  %call76 = call i64 @lookup_sym_type(i64 %ctx74, i64 %expr_text75), !dbg !358
  %call77 = call i64 @interp_to_string(i64 %ctx73, i64 %call71, i64 %call76), !dbg !358
  ret i64 %call77, !dbg !358
}

define i64 @codegen_interpolated_string_expr(i64 %0, i64 %1) !dbg !364 {
entry:
  %ctx = alloca i64, align 8, !dbg !248
  store i64 %0, ptr %ctx, align 8, !dbg !248
  %e = alloca i64, align 8, !dbg !248
  store i64 %1, ptr %e, align 8, !dbg !248
  %result = alloca i64, align 8, !dbg !383
  store i64 0, ptr %result, align 8, !dbg !383, !tbaa !5
    #dbg_declare(ptr %result, !366, !DIExpression(), !384)
  %e1 = load i64, ptr %e, align 8, !dbg !385, !tbaa !5
  %call = call i64 @InterpStrExpr.__field_get_parts(i64 %e1), !dbg !385
  %parts = alloca i64, align 8, !dbg !385
  store i64 %call, ptr %parts, align 8, !dbg !385
    #dbg_declare(ptr %parts, !367, !DIExpression(), !386)
  %e2 = load i64, ptr %e, align 8, !dbg !387, !tbaa !5
  %call3 = call i64 @InterpStrExpr.__field_get_exprs(i64 %e2), !dbg !387
  %exprs = alloca i64, align 8, !dbg !387
  store i64 %call3, ptr %exprs, align 8, !dbg !387
    #dbg_declare(ptr %exprs, !368, !DIExpression(), !388)
  %call4 = call i64 @List.len(i64 %call3), !dbg !389
  %n = alloca i64, align 8, !dbg !389
  store i64 %call4, ptr %n, align 8, !dbg !389
    #dbg_declare(ptr %n, !369, !DIExpression(), !390)
  %i = alloca i64, align 8, !dbg !391
  store i64 0, ptr %i, align 8, !dbg !391, !tbaa !5
    #dbg_declare(ptr %i, !370, !DIExpression(), !392)
  br label %while.cond, !dbg !393

while.cond:                                       ; preds = %merge23, %then21, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !393, !tbaa !5
  %lt = icmp slt i64 %i5, %call4, !dbg !393
  %lt.i64 = zext i1 %lt to i64, !dbg !393
  %cond = trunc i64 %lt.i64 to i1, !dbg !393
  br i1 %cond, label %while.body, label %while.end, !dbg !393

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 8, !dbg !394, !tbaa !5
  %idx = call i64 @List.__index(i64 %call, i64 %i6), !dbg !394
  %part_text = alloca i64, align 8, !dbg !394
  store i64 %idx, ptr %part_text, align 8, !dbg !394
    #dbg_declare(ptr %part_text, !371, !DIExpression(), !395)
  %call7 = call i64 @strlen(i64 %idx), !dbg !394
  %gt = icmp sgt i64 %call7, 0, !dbg !394
  %gt.i64 = zext i1 %gt to i64, !dbg !394
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !394
  br i1 %cond8, label %then, label %else, !dbg !394

while.end:                                        ; preds = %while.cond
  %idx43 = call i64 @List.__index(i64 %call, i64 %call4), !dbg !396
  %last_text = alloca i64, align 8, !dbg !396
  store i64 %idx43, ptr %last_text, align 8, !dbg !396
    #dbg_declare(ptr %last_text, !380, !DIExpression(), !397)
  %call44 = call i64 @strlen(i64 %idx43), !dbg !396
  %gt45 = icmp sgt i64 %call44, 0, !dbg !396
  %gt.i6446 = zext i1 %gt45 to i64, !dbg !396
  %cond47 = trunc i64 %gt.i6446 to i1, !dbg !396
  br i1 %cond47, label %then48, label %else49, !dbg !396

then:                                             ; preds = %while.body
  %call9 = call i64 @process_escape_sequences(i64 %idx), !dbg !398
  %processed = alloca i64, align 8, !dbg !398
  store i64 %call9, ptr %processed, align 8, !dbg !398
    #dbg_declare(ptr %processed, !372, !DIExpression(), !399)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !5
  %g_escape_out_len = load i64, ptr @g_escape_out_len, align 8, !dbg !400, !tbaa !5
  %call11 = call i64 @emit_string_with_len(i64 %ctx10, i64 %call9, i64 %g_escape_out_len), !dbg !400
  %lit_val = alloca i64, align 8, !dbg !400
  store i64 %call11, ptr %lit_val, align 8, !dbg !400
    #dbg_declare(ptr %lit_val, !373, !DIExpression(), !401)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !402, !tbaa !5
  %result13 = load i64, ptr %result, align 8, !dbg !402, !tbaa !5
  %call14 = call i64 @interp_concat(i64 %ctx12, i64 %result13, i64 %call11), !dbg !402
  store i64 %call14, ptr %result, align 8, !dbg !402, !tbaa !5
  br label %merge, !dbg !402

else:                                             ; preds = %while.body
  br label %merge, !dbg !402

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !402
  %i15 = load i64, ptr %i, align 8, !dbg !403, !tbaa !5
  %idx16 = call i64 @List.__index(i64 %call3, i64 %i15), !dbg !403
  %ex = alloca i64, align 8, !dbg !403
  store i64 %idx16, ptr %ex, align 8, !dbg !403
    #dbg_declare(ptr %ex, !374, !DIExpression(), !404)
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !405, !tbaa !5
  %call18 = call i64 @interpstr_field_fallback(i64 %ctx17, i64 %idx16), !dbg !405
  %fallback = alloca i64, align 8, !dbg !405
  store i64 %call18, ptr %fallback, align 8, !dbg !405
    #dbg_declare(ptr %fallback, !375, !DIExpression(), !406)
  %call19 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !405
  %eq = icmp eq i64 %call19, 0, !dbg !405
  %eq.i64 = zext i1 %eq to i64, !dbg !405
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !405
  br i1 %cond20, label %then21, label %else22, !dbg !405

then21:                                           ; preds = %merge
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !407, !tbaa !5
  %call25 = call i64 @emit_raw_string(i64 %ctx24, i64 %call18), !dbg !407
  %lit_val26 = alloca i64, align 8, !dbg !407
  store i64 %call25, ptr %lit_val26, align 8, !dbg !407
    #dbg_declare(ptr %lit_val26, !376, !DIExpression(), !408)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !409, !tbaa !5
  %result28 = load i64, ptr %result, align 8, !dbg !409, !tbaa !5
  %call29 = call i64 @interp_concat(i64 %ctx27, i64 %result28, i64 %call25), !dbg !409
  store i64 %call29, ptr %result, align 8, !dbg !409, !tbaa !5
  %i30 = load i64, ptr %i, align 8, !dbg !410, !tbaa !5
  %add = add i64 %i30, 1, !dbg !410
  store i64 %add, ptr %i, align 8, !dbg !410, !tbaa !5
  br label %while.cond, !dbg !411

else22:                                           ; preds = %merge
  br label %merge23, !dbg !411

merge23:                                          ; preds = %else22, %post.cont
  %ifval31 = phi i64 [ 0, %post.cont ], [ 0, %else22 ], !dbg !411
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !412, !tbaa !5
  %call33 = call i64 @codegen_expr(i64 %ctx32, i64 %idx16), !dbg !412
  %expr_val = alloca i64, align 8, !dbg !412
  store i64 %call33, ptr %expr_val, align 8, !dbg !412
    #dbg_declare(ptr %expr_val, !377, !DIExpression(), !413)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !414, !tbaa !5
  %call35 = call i64 @interpstr_infer_type(i64 %ctx34, i64 %idx16), !dbg !414
  %type_hint = alloca i64, align 8, !dbg !414
  store i64 %call35, ptr %type_hint, align 8, !dbg !414
    #dbg_declare(ptr %type_hint, !378, !DIExpression(), !415)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !416, !tbaa !5
  %call37 = call i64 @interp_to_string(i64 %ctx36, i64 %call33, i64 %call35), !dbg !416
  %str_val = alloca i64, align 8, !dbg !416
  store i64 %call37, ptr %str_val, align 8, !dbg !416
    #dbg_declare(ptr %str_val, !379, !DIExpression(), !417)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !418, !tbaa !5
  %result39 = load i64, ptr %result, align 8, !dbg !418, !tbaa !5
  %call40 = call i64 @interp_concat(i64 %ctx38, i64 %result39, i64 %call37), !dbg !418
  store i64 %call40, ptr %result, align 8, !dbg !418, !tbaa !5
  %i41 = load i64, ptr %i, align 8, !dbg !419, !tbaa !5
  %add42 = add i64 %i41, 1, !dbg !419
  store i64 %add42, ptr %i, align 8, !dbg !419, !tbaa !5
  br label %while.cond, !dbg !419

post.cont:                                        ; No predecessors!
  br label %merge23, !dbg !411

then48:                                           ; preds = %while.end
  %call51 = call i64 @process_escape_sequences(i64 %idx43), !dbg !420
  %processed52 = alloca i64, align 8, !dbg !420
  store i64 %call51, ptr %processed52, align 8, !dbg !420
    #dbg_declare(ptr %processed52, !381, !DIExpression(), !421)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !422, !tbaa !5
  %g_escape_out_len54 = load i64, ptr @g_escape_out_len, align 8, !dbg !422, !tbaa !5
  %call55 = call i64 @emit_string_with_len(i64 %ctx53, i64 %call51, i64 %g_escape_out_len54), !dbg !422
  %lit_val56 = alloca i64, align 8, !dbg !422
  store i64 %call55, ptr %lit_val56, align 8, !dbg !422
    #dbg_declare(ptr %lit_val56, !382, !DIExpression(), !423)
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !424, !tbaa !5
  %result58 = load i64, ptr %result, align 8, !dbg !424, !tbaa !5
  %call59 = call i64 @interp_concat(i64 %ctx57, i64 %result58, i64 %call55), !dbg !424
  store i64 %call59, ptr %result, align 8, !dbg !424, !tbaa !5
  br label %merge50, !dbg !424

else49:                                           ; preds = %while.end
  br label %merge50, !dbg !424

merge50:                                          ; preds = %else49, %then48
  %ifval60 = phi i64 [ %call59, %then48 ], [ 0, %else49 ], !dbg !424
  %result61 = load i64, ptr %result, align 8, !dbg !424, !tbaa !5
  %eq62 = icmp eq i64 %result61, 0, !dbg !424
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !424
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !424
  br i1 %cond64, label %then65, label %else66, !dbg !424

then65:                                           ; preds = %merge50
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !5
  %call69 = call i64 @emit_raw_string(i64 %ctx68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !425
  ret i64 %call69, !dbg !425

else66:                                           ; preds = %merge50
  br label %merge67, !dbg !425

merge67:                                          ; preds = %else66
  %result70 = load i64, ptr %result, align 8, !dbg !426, !tbaa !5
  ret i64 %result70, !dbg !426
}

declare i64 @InterpStrExpr.__field_get_parts(i64)

declare i64 @InterpStrExpr.__field_get_exprs(i64)

define internal i64 @interpstr_field_fallback(i64 %0, i64 %1) !dbg !427 {
entry:
  %ctx = alloca i64, align 8, !dbg !426
  store i64 %0, ptr %ctx, align 8, !dbg !426
  %e = alloca i64, align 8, !dbg !426
  store i64 %1, ptr %e, align 8, !dbg !426
  %e1 = load i64, ptr %e, align 8, !dbg !426, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !426
  store i64 0, ptr %match.res, align 8, !dbg !426
  %tag = and i64 %e1, 255, !dbg !426
  %match.cmp = icmp eq i64 %tag, 8, !dbg !426
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !426

match.end:                                        ; preds = %match.end5
  %match.val18 = load i64, ptr %match.res, align 8, !dbg !433
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !434

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !426
  %call = call i64 @FieldExpr.__field_get_x(i64 %payload), !dbg !435
  %recv = alloca i64, align 8, !dbg !435
  store i64 %call, ptr %recv, align 8, !dbg !435
    #dbg_declare(ptr %recv, !429, !DIExpression(), !436)
  %call2 = call i64 @FieldExpr.__field_get_field(i64 %payload), !dbg !437
  %fname = alloca i64, align 8, !dbg !437
  store i64 %call2, ptr %fname, align 8, !dbg !437
    #dbg_declare(ptr %fname, !430, !DIExpression(), !438)
  %match.res3 = alloca i64, align 8, !dbg !437
  store i64 0, ptr %match.res3, align 8, !dbg !437
  %tag4 = and i64 %call, 255, !dbg !437
  %match.cmp7 = icmp eq i64 %tag4, 0, !dbg !437
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !437

match.next:                                       ; preds = %entry
  br label %match.arm17, !dbg !439

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !439
  store i64 %match.val, ptr %match.res, align 8, !dbg !439
  br label %match.end, !dbg !439

match.arm6:                                       ; preds = %match.arm
  %payload9 = ashr i64 %call, 8, !dbg !437
  %call10 = call i64 @IdentExpr.__field_get_name(i64 %payload9), !dbg !440
  %vname = alloca i64, align 8, !dbg !440
  store i64 %call10, ptr %vname, align 8, !dbg !440
    #dbg_declare(ptr %vname, !431, !DIExpression(), !441)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !442, !tbaa !5
  %call12 = call i64 @lookup_sym_type(i64 %ctx11, i64 %call10), !dbg !442
  %t = alloca i64, align 8, !dbg !442
  store i64 %call12, ptr %t, align 8, !dbg !442
    #dbg_declare(ptr %t, !432, !DIExpression(), !443)
  %call13 = call i64 @str_eq(i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !442
  %eq = icmp eq i64 %call13, 0, !dbg !442
  %eq.i64 = zext i1 %eq to i64, !dbg !442
  %cond = trunc i64 %eq.i64 to i1, !dbg !442
  br i1 %cond, label %then, label %else, !dbg !442

match.next8:                                      ; preds = %match.arm
  br label %match.arm16, !dbg !444

then:                                             ; preds = %match.arm6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !445

else:                                             ; preds = %match.arm6
  br label %merge, !dbg !445

merge:                                            ; preds = %else
  %call14 = call i64 @vela_str_concat3(i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %call2), !dbg !444
  %call15 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !444
  ret i64 %call15, !dbg !444

match.arm16:                                      ; preds = %match.next8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !439

match.arm17:                                      ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !433
}

declare i64 @str_eq(i64, i64)

define internal i64 @interpstr_infer_type(i64 %0, i64 %1) !dbg !313 {
entry:
  %ctx = alloca i64, align 8, !dbg !434
  store i64 %0, ptr %ctx, align 8, !dbg !434
  %e = alloca i64, align 8, !dbg !434
  store i64 %1, ptr %e, align 8, !dbg !434
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !434, !tbaa !5
  %e2 = load i64, ptr %e, align 8, !dbg !434, !tbaa !5
  %call = call i64 @expr_is_string(i64 %ctx1, i64 %e2), !dbg !434
  %cond = trunc i64 %call to i1, !dbg !434
  br i1 %cond, label %then, label %else, !dbg !434

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !446

else:                                             ; preds = %entry
  br label %merge, !dbg !446

merge:                                            ; preds = %else
  %e3 = load i64, ptr %e, align 8, !dbg !446, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !446
  store i64 0, ptr %match.res, align 8, !dbg !446
  %tag = and i64 %e3, 255, !dbg !446
  %match.cmp = icmp eq i64 %tag, 0, !dbg !446
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !446

match.end:                                        ; preds = %match.arm46, %merge41, %merge26, %merge11
  %match.val = load i64, ptr %match.res, align 8, !dbg !447
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !312

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %e3, 8, !dbg !446
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !448, !tbaa !5
  %call5 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !448
  %call6 = call i64 @lookup_sym_type(i64 %ctx4, i64 %call5), !dbg !448
  %t = alloca i64, align 8, !dbg !448
  store i64 %call6, ptr %t, align 8, !dbg !448
    #dbg_declare(ptr %t, !315, !DIExpression(), !449)
  %call7 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !448
  %eq = icmp eq i64 %call7, 0, !dbg !448
  %eq.i64 = zext i1 %eq to i64, !dbg !448
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !448
  br i1 %cond8, label %then9, label %else10, !dbg !448

match.next:                                       ; preds = %merge
  %match.cmp13 = icmp eq i64 %tag, 8, !dbg !450
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !450

then9:                                            ; preds = %match.arm
  ret i64 %call6, !dbg !450

else10:                                           ; preds = %match.arm
  br label %merge11, !dbg !450

merge11:                                          ; preds = %else10
  store i64 0, ptr %match.res, align 8, !dbg !450
  br label %match.end, !dbg !450

match.arm12:                                      ; preds = %match.next
  %payload15 = ashr i64 %e3, 8, !dbg !450
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !451, !tbaa !5
  %e17 = load i64, ptr %e, align 8, !dbg !451, !tbaa !5
  %call18 = call i64 @infer_field_expr_type(i64 %ctx16, i64 %e17), !dbg !451
  %t19 = alloca i64, align 8, !dbg !451
  store i64 %call18, ptr %t19, align 8, !dbg !451
    #dbg_declare(ptr %t19, !316, !DIExpression(), !452)
  %call20 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !451
  %eq21 = icmp eq i64 %call20, 0, !dbg !451
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !451
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !451
  br i1 %cond23, label %then24, label %else25, !dbg !451

match.next14:                                     ; preds = %match.next
  %match.cmp28 = icmp eq i64 %tag, 7, !dbg !453
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !453

then24:                                           ; preds = %match.arm12
  ret i64 %call18, !dbg !453

else25:                                           ; preds = %match.arm12
  br label %merge26, !dbg !453

merge26:                                          ; preds = %else25
  store i64 0, ptr %match.res, align 8, !dbg !453
  br label %match.end, !dbg !453

match.arm27:                                      ; preds = %match.next14
  %payload30 = ashr i64 %e3, 8, !dbg !453
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !454, !tbaa !5
  %call32 = call i64 @detect_callee_name(i64 %ctx31, i64 %payload30), !dbg !454
  %cn = alloca i64, align 8, !dbg !454
  store i64 %call32, ptr %cn, align 8, !dbg !454
    #dbg_declare(ptr %cn, !317, !DIExpression(), !455)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !456, !tbaa !5
  %call34 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx33, i64 %call32), !dbg !456
  %rt = alloca i64, align 8, !dbg !456
  store i64 %call34, ptr %rt, align 8, !dbg !456
    #dbg_declare(ptr %rt, !318, !DIExpression(), !457)
  %call35 = call i64 @str_eq(i64 %call34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !456
  %eq36 = icmp eq i64 %call35, 0, !dbg !456
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !456
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !456
  br i1 %cond38, label %then39, label %else40, !dbg !456

match.next29:                                     ; preds = %match.next14
  %match.cmp43 = icmp eq i64 %tag, 4, !dbg !458
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !458

then39:                                           ; preds = %match.arm27
  ret i64 %call34, !dbg !458

else40:                                           ; preds = %match.arm27
  br label %merge41, !dbg !458

merge41:                                          ; preds = %else40
  store i64 0, ptr %match.res, align 8, !dbg !458
  br label %match.end, !dbg !458

match.arm42:                                      ; preds = %match.next29
  %payload45 = ashr i64 %e3, 8, !dbg !458
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !447

match.next44:                                     ; preds = %match.next29
  br label %match.arm46, !dbg !447

match.arm46:                                      ; preds = %match.next44
  br label %match.end, !dbg !447
}

define internal i64 @interp_to_string(i64 %0, i64 %1, i64 %2) !dbg !459 {
entry:
  %ctx = alloca i64, align 8, !dbg !474
  store i64 %0, ptr %ctx, align 8, !dbg !474
  %val = alloca i64, align 8, !dbg !474
  store i64 %1, ptr %val, align 8, !dbg !474
  %type_hint = alloca i64, align 8, !dbg !474
  store i64 %2, ptr %type_hint, align 8, !dbg !474
  %type_hint1 = load i64, ptr %type_hint, align 8, !dbg !474, !tbaa !5
  %call = call i64 @__expr_str_eq(i64 %type_hint1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !474
  %cond = trunc i64 %call to i1, !dbg !474
  br i1 %cond, label %then, label %else, !dbg !474

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !484, !tbaa !5
  ret i64 %val2, !dbg !484

else:                                             ; preds = %entry
  br label %merge, !dbg !484

merge:                                            ; preds = %else
  %type_hint3 = load i64, ptr %type_hint, align 8, !dbg !484, !tbaa !5
  %call4 = call i64 @__expr_str_eq(i64 %type_hint3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !484
  %cond5 = trunc i64 %call4 to i1, !dbg !484
  br i1 %cond5, label %then6, label %else7, !dbg !484

then6:                                            ; preds = %merge
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !485, !tbaa !5
  %call10 = call i64 @get_or_declare_fn(i64 %ctx9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 1), !dbg !485
  %fn_val = alloca i64, align 8, !dbg !485
  store i64 %call10, ptr %fn_val, align 8, !dbg !485
    #dbg_declare(ptr %fn_val, !461, !DIExpression(), !486)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !487, !tbaa !5
  %s.ptr = inttoptr i64 %ctx11 to ptr, !dbg !487
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !487
  %builder = load i64, ptr %field, align 8, !dbg !487
  %val12 = load i64, ptr %val, align 8, !dbg !487, !tbaa !5
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !487, !tbaa !5
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !487
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !487
  %llvm_ctx = load i64, ptr %field15, align 8, !dbg !487
  %call16 = call i64 @LLVMInt1TypeInContext(i64 %llvm_ctx), !dbg !487
  %call17 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %val12, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !487
  %trunc = alloca i64, align 8, !dbg !487
  store i64 %call17, ptr %trunc, align 8, !dbg !487
    #dbg_declare(ptr %trunc, !462, !DIExpression(), !488)
  %args = alloca i64, align 8, !dbg !489
  %call18 = call i64 @List.new(), !dbg !489
  store i64 %call18, ptr %args, align 8, !dbg !489, !tbaa !5
    #dbg_declare(ptr %args, !463, !DIExpression(), !490)
  %args19 = load i64, ptr %args, align 8, !dbg !489, !tbaa !5
  %call20 = call i64 @List.push(i64 %args19, i64 %call17), !dbg !489
  %call21 = call i64 @abi_is_typed(), !dbg !489
  %ne = icmp ne i64 %call21, 0, !dbg !489
  %ne.i64 = zext i1 %ne to i64, !dbg !489
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !489
  br i1 %cond22, label %then23, label %else24, !dbg !489

else7:                                            ; preds = %merge
  br label %merge8, !dbg !491

merge8:                                           ; preds = %else7
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !492, !tbaa !5
  %call65 = call i64 @get_or_declare_fn(i64 %ctx64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 1), !dbg !492
  %fn_val66 = alloca i64, align 8, !dbg !492
  store i64 %call65, ptr %fn_val66, align 8, !dbg !492
    #dbg_declare(ptr %fn_val66, !468, !DIExpression(), !493)
  %args67 = alloca i64, align 8, !dbg !494
  %call68 = call i64 @List.new(), !dbg !494
  store i64 %call68, ptr %args67, align 8, !dbg !494, !tbaa !5
    #dbg_declare(ptr %args67, !469, !DIExpression(), !495)
  %args69 = load i64, ptr %args67, align 8, !dbg !494, !tbaa !5
  %val70 = load i64, ptr %val, align 8, !dbg !494, !tbaa !5
  %call71 = call i64 @List.push(i64 %args69, i64 %val70), !dbg !494
  %call72 = call i64 @abi_is_typed(), !dbg !494
  %ne73 = icmp ne i64 %call72, 0, !dbg !494
  %ne.i6474 = zext i1 %ne73 to i64, !dbg !494
  %cond75 = trunc i64 %ne.i6474 to i1, !dbg !494
  br i1 %cond75, label %then76, label %else77, !dbg !494

then23:                                           ; preds = %then6
  %ptypes = alloca i64, align 8, !dbg !496
  %call26 = call i64 @List.new(), !dbg !496
  store i64 %call26, ptr %ptypes, align 8, !dbg !496, !tbaa !5
    #dbg_declare(ptr %ptypes, !464, !DIExpression(), !497)
  %ptypes27 = load i64, ptr %ptypes, align 8, !dbg !496, !tbaa !5
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !496, !tbaa !5
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !496
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !496
  %llvm_ctx31 = load i64, ptr %field30, align 8, !dbg !496
  %call32 = call i64 @LLVMInt1TypeInContext(i64 %llvm_ctx31), !dbg !496
  %call33 = call i64 @List.push(i64 %ptypes27, i64 %call32), !dbg !496
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !498, !tbaa !5
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !498
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 13, !dbg !498
  %ty_ptr = load i64, ptr %field36, align 8, !dbg !498
  %ptypes37 = load i64, ptr %ptypes, align 8, !dbg !498, !tbaa !5
  %call38 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr, i64 %ptypes37, i64 0), !dbg !498
  %fn_ty = alloca i64, align 8, !dbg !498
  store i64 %call38, ptr %fn_ty, align 8, !dbg !498
    #dbg_declare(ptr %fn_ty, !465, !DIExpression(), !499)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !500, !tbaa !5
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !500
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !500
  %builder42 = load i64, ptr %field41, align 8, !dbg !500
  %args43 = load i64, ptr %args, align 8, !dbg !500, !tbaa !5
  %call44 = call i64 @vela_build_call(i64 %builder42, i64 %call38, i64 %call10, i64 %args43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !500
  %raw = alloca i64, align 8, !dbg !500
  store i64 %call44, ptr %raw, align 8, !dbg !500
    #dbg_declare(ptr %raw, !466, !DIExpression(), !501)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !502, !tbaa !5
  %s.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !502
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !502
  %builder48 = load i64, ptr %field47, align 8, !dbg !502
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !502, !tbaa !5
  %call50 = call i64 @codegen_target_ty_size(i64 %ctx49), !dbg !502
  %call51 = call i64 @LLVMBuildPtrToInt(i64 %builder48, i64 %call44, i64 %call50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !502
  ret i64 %call51, !dbg !502

else24:                                           ; preds = %then6
  br label %merge25, !dbg !502

merge25:                                          ; preds = %else24
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !503, !tbaa !5
  %call53 = call i64 @codegen_target_ty_size(i64 %ctx52), !dbg !503
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !503, !tbaa !5
  %call55 = call i64 @codegen_target_ty_size(i64 %ctx54), !dbg !503
  %call56 = call i64 @LLVMFunctionType(i64 %call53, i64 %call55, i64 1, i64 0), !dbg !503
  %fn_ty57 = alloca i64, align 8, !dbg !503
  store i64 %call56, ptr %fn_ty57, align 8, !dbg !503
    #dbg_declare(ptr %fn_ty57, !467, !DIExpression(), !504)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !491, !tbaa !5
  %s.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !491
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !491
  %builder61 = load i64, ptr %field60, align 8, !dbg !491
  %args62 = load i64, ptr %args, align 8, !dbg !491, !tbaa !5
  %call63 = call i64 @vela_build_call(i64 %builder61, i64 %call56, i64 %call10, i64 %args62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !491
  ret i64 %call63, !dbg !491

then76:                                           ; preds = %merge8
  %ptypes79 = alloca i64, align 8, !dbg !505
  %call80 = call i64 @List.new(), !dbg !505
  store i64 %call80, ptr %ptypes79, align 8, !dbg !505, !tbaa !5
    #dbg_declare(ptr %ptypes79, !470, !DIExpression(), !506)
  %ptypes81 = load i64, ptr %ptypes79, align 8, !dbg !505, !tbaa !5
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !505, !tbaa !5
  %call83 = call i64 @codegen_target_ty_size(i64 %ctx82), !dbg !505
  %call84 = call i64 @List.push(i64 %ptypes81, i64 %call83), !dbg !505
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !507, !tbaa !5
  %s.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !507
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 13, !dbg !507
  %ty_ptr88 = load i64, ptr %field87, align 8, !dbg !507
  %ptypes89 = load i64, ptr %ptypes79, align 8, !dbg !507, !tbaa !5
  %call90 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr88, i64 %ptypes89, i64 0), !dbg !507
  %fn_ty91 = alloca i64, align 8, !dbg !507
  store i64 %call90, ptr %fn_ty91, align 8, !dbg !507
    #dbg_declare(ptr %fn_ty91, !471, !DIExpression(), !508)
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !509, !tbaa !5
  %s.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !509
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !509
  %builder95 = load i64, ptr %field94, align 8, !dbg !509
  %args96 = load i64, ptr %args67, align 8, !dbg !509, !tbaa !5
  %call97 = call i64 @vela_build_call(i64 %builder95, i64 %call90, i64 %call65, i64 %args96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !509
  %raw98 = alloca i64, align 8, !dbg !509
  store i64 %call97, ptr %raw98, align 8, !dbg !509
    #dbg_declare(ptr %raw98, !472, !DIExpression(), !510)
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !511, !tbaa !5
  %s.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !511
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !511
  %builder102 = load i64, ptr %field101, align 8, !dbg !511
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !511, !tbaa !5
  %call104 = call i64 @codegen_target_ty_size(i64 %ctx103), !dbg !511
  %call105 = call i64 @LLVMBuildPtrToInt(i64 %builder102, i64 %call97, i64 %call104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !511
  ret i64 %call105, !dbg !511

else77:                                           ; preds = %merge8
  br label %merge78, !dbg !511

merge78:                                          ; preds = %else77
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !512, !tbaa !5
  %call107 = call i64 @codegen_target_ty_size(i64 %ctx106), !dbg !512
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !512, !tbaa !5
  %call109 = call i64 @codegen_target_ty_size(i64 %ctx108), !dbg !512
  %call110 = call i64 @vela_make_fn_type_i64(i64 %call107, i64 %call109, i64 1, i64 0), !dbg !512
  %fn_ty111 = alloca i64, align 8, !dbg !512
  store i64 %call110, ptr %fn_ty111, align 8, !dbg !512
    #dbg_declare(ptr %fn_ty111, !473, !DIExpression(), !513)
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !514, !tbaa !5
  %s.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !514
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 2, !dbg !514
  %builder115 = load i64, ptr %field114, align 8, !dbg !514
  %args116 = load i64, ptr %args67, align 8, !dbg !514, !tbaa !5
  %call117 = call i64 @vela_build_call(i64 %builder115, i64 %call110, i64 %call65, i64 %args116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !514
  ret i64 %call117, !dbg !514
}

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @expr_is_string(i64, i64)

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @detect_callee_name(i64, i64)

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @interp_has_paren(i64 %0) !dbg !515 {
entry:
  %s = alloca i64, align 8, !dbg !355
  store i64 %0, ptr %s, align 8, !dbg !355
  %i = alloca i64, align 8, !dbg !519
  store i64 0, ptr %i, align 8, !dbg !519, !tbaa !5
    #dbg_declare(ptr %i, !517, !DIExpression(), !520)
  %s1 = load i64, ptr %s, align 8, !dbg !521, !tbaa !5
  %call = call i64 @strlen(i64 %s1), !dbg !521
  %len = alloca i64, align 8, !dbg !521
  store i64 %call, ptr %len, align 8, !dbg !521
    #dbg_declare(ptr %len, !518, !DIExpression(), !522)
  br label %while.cond, !dbg !523

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !523, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !523
  %lt.i64 = zext i1 %lt to i64, !dbg !523
  %cond = trunc i64 %lt.i64 to i1, !dbg !523
  br i1 %cond, label %while.body, label %while.end, !dbg !523

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !523, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !523, !tbaa !5
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !523
  %eq = icmp eq i64 %chr, 40, !dbg !523
  %eq.i64 = zext i1 %eq to i64, !dbg !523
  %or.l = trunc i64 %eq.i64 to i1, !dbg !523
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !523

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !524

or.rhs:                                           ; preds = %while.body
  %s5 = load i64, ptr %s, align 8, !dbg !523, !tbaa !5
  %i6 = load i64, ptr %i, align 8, !dbg !523, !tbaa !5
  %chr7 = call i64 @byte_at(i64 %s5, i64 %i6), !dbg !523
  %eq8 = icmp eq i64 %chr7, 41, !dbg !523
  %eq.i649 = zext i1 %eq8 to i64, !dbg !523
  br label %or.merge, !dbg !523

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i649, %or.rhs ], !dbg !523
  %or.l10 = trunc i64 %or to i1, !dbg !523
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !523

or.rhs11:                                         ; preds = %or.merge
  %s13 = load i64, ptr %s, align 8, !dbg !523, !tbaa !5
  %i14 = load i64, ptr %i, align 8, !dbg !523, !tbaa !5
  %chr15 = call i64 @byte_at(i64 %s13, i64 %i14), !dbg !523
  %eq16 = icmp eq i64 %chr15, 91, !dbg !523
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !523
  br label %or.merge12, !dbg !523

or.merge12:                                       ; preds = %or.rhs11, %or.merge
  %or18 = phi i64 [ 1, %or.merge ], [ %eq.i6417, %or.rhs11 ], !dbg !523
  %or.l19 = trunc i64 %or18 to i1, !dbg !523
  br i1 %or.l19, label %or.merge21, label %or.rhs20, !dbg !523

or.rhs20:                                         ; preds = %or.merge12
  %s22 = load i64, ptr %s, align 8, !dbg !523, !tbaa !5
  %i23 = load i64, ptr %i, align 8, !dbg !523, !tbaa !5
  %chr24 = call i64 @byte_at(i64 %s22, i64 %i23), !dbg !523
  %eq25 = icmp eq i64 %chr24, 93, !dbg !523
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !523
  br label %or.merge21, !dbg !523

or.merge21:                                       ; preds = %or.rhs20, %or.merge12
  %or27 = phi i64 [ 1, %or.merge12 ], [ %eq.i6426, %or.rhs20 ], !dbg !523
  %cond28 = trunc i64 %or27 to i1, !dbg !523
  br i1 %cond28, label %then, label %else, !dbg !523

then:                                             ; preds = %or.merge21
  ret i64 1, !dbg !525

else:                                             ; preds = %or.merge21
  br label %merge, !dbg !525

merge:                                            ; preds = %else
  %i29 = load i64, ptr %i, align 8, !dbg !526, !tbaa !5
  %add = add i64 %i29, 1, !dbg !526
  store i64 %add, ptr %i, align 8, !dbg !526, !tbaa !5
  br label %while.cond, !dbg !526
}

define internal i64 @interp_find_dot(i64 %0) !dbg !527 {
entry:
  %s = alloca i64, align 8, !dbg !531
  store i64 %0, ptr %s, align 8, !dbg !531
  %i = alloca i64, align 8, !dbg !533
  store i64 0, ptr %i, align 8, !dbg !533, !tbaa !5
    #dbg_declare(ptr %i, !529, !DIExpression(), !534)
  %s1 = load i64, ptr %s, align 8, !dbg !535, !tbaa !5
  %call = call i64 @strlen(i64 %s1), !dbg !535
  %len = alloca i64, align 8, !dbg !535
  store i64 %call, ptr %len, align 8, !dbg !535
    #dbg_declare(ptr %len, !530, !DIExpression(), !536)
  br label %while.cond, !dbg !537

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !537, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !537
  %lt.i64 = zext i1 %lt to i64, !dbg !537
  %cond = trunc i64 %lt.i64 to i1, !dbg !537
  br i1 %cond, label %while.body, label %while.end, !dbg !537

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !537, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !537, !tbaa !5
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !537
  %eq = icmp eq i64 %chr, 46, !dbg !537
  %eq.i64 = zext i1 %eq to i64, !dbg !537
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !537
  br i1 %cond5, label %then, label %else, !dbg !537

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !538

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !539, !tbaa !5
  ret i64 %i6, !dbg !539

else:                                             ; preds = %while.body
  br label %merge, !dbg !539

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !540, !tbaa !5
  %add = add i64 %i7, 1, !dbg !540
  store i64 %add, ptr %i, align 8, !dbg !540, !tbaa !5
  br label %while.cond, !dbg !540
}

define internal i64 @interp_eval_field(i64 %0, i64 %1, i64 %2) !dbg !475 {
entry:
  %ctx = alloca i64, align 8, !dbg !524
  store i64 %0, ptr %ctx, align 8, !dbg !524
  %var_name = alloca i64, align 8, !dbg !524
  store i64 %1, ptr %var_name, align 8, !dbg !524
  %field_name = alloca i64, align 8, !dbg !524
  store i64 %2, ptr %field_name, align 8, !dbg !524
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !541, !tbaa !5
  %var_name2 = load i64, ptr %var_name, align 8, !dbg !541, !tbaa !5
  %call = call i64 @lookup_sym_type(i64 %ctx1, i64 %var_name2), !dbg !541
  %var_type = alloca i64, align 8, !dbg !541
  store i64 %call, ptr %var_type, align 8, !dbg !541
    #dbg_declare(ptr %var_type, !477, !DIExpression(), !542)
  %call3 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !541
  %cond = trunc i64 %call3 to i1, !dbg !541
  br i1 %cond, label %then, label %else, !dbg !541

then:                                             ; preds = %entry
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !543, !tbaa !5
  %var_name5 = load i64, ptr %var_name, align 8, !dbg !543, !tbaa !5
  %field_name6 = load i64, ptr %field_name, align 8, !dbg !543, !tbaa !5
  %call7 = call i64 @vela_str_concat3(i64 %var_name5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %field_name6), !dbg !543
  %call8 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !543
  %call9 = call i64 @emit_raw_string(i64 %ctx4, i64 %call8), !dbg !543
  ret i64 %call9, !dbg !543

else:                                             ; preds = %entry
  br label %merge, !dbg !543

merge:                                            ; preds = %else
  %field_name10 = load i64, ptr %field_name, align 8, !dbg !544, !tbaa !5
  %call11 = call i64 @vela_str_concat3(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %field_name10), !dbg !544
  %getter = alloca i64, align 8, !dbg !544
  store i64 %call11, ptr %getter, align 8, !dbg !544
    #dbg_declare(ptr %getter, !478, !DIExpression(), !545)
  %fn_val = alloca i64, align 8, !dbg !546
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !546, !tbaa !5
  %s.ptr = inttoptr i64 %ctx12 to ptr, !dbg !546
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !546
  %module = load i64, ptr %field, align 8, !dbg !546
  %call13 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call11), !dbg !546
  store i64 %call13, ptr %fn_val, align 8, !dbg !546, !tbaa !5
    #dbg_declare(ptr %fn_val, !479, !DIExpression(), !547)
  %fn_val14 = load i64, ptr %fn_val, align 8, !dbg !546, !tbaa !5
  %eq = icmp eq i64 %fn_val14, 0, !dbg !546
  %eq.i64 = zext i1 %eq to i64, !dbg !546
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !546
  br i1 %cond15, label %then16, label %else17, !dbg !546

then16:                                           ; preds = %merge
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !548, !tbaa !5
  %call20 = call i64 @auto_declare_fn(i64 %ctx19, i64 %call11, i64 1), !dbg !548
  store i64 %call20, ptr %fn_val, align 8, !dbg !548, !tbaa !5
  br label %merge18, !dbg !548

else17:                                           ; preds = %merge
  br label %merge18, !dbg !548

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %call20, %then16 ], [ 0, %else17 ], !dbg !548
  %recv = alloca i64, align 8, !dbg !549
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !549, !tbaa !5
  %var_name22 = load i64, ptr %var_name, align 8, !dbg !549, !tbaa !5
  %call23 = call i64 @lookup_sym(i64 %ctx21, i64 %var_name22), !dbg !549
  store i64 %call23, ptr %recv, align 8, !dbg !549, !tbaa !5
    #dbg_declare(ptr %recv, !480, !DIExpression(), !550)
  %recv24 = load i64, ptr %recv, align 8, !dbg !549, !tbaa !5
  %ne = icmp ne i64 %recv24, 0, !dbg !549
  %ne.i64 = zext i1 %ne to i64, !dbg !549
  %and.l = trunc i64 %ne.i64 to i1, !dbg !549
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !549

and.rhs:                                          ; preds = %merge18
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !549, !tbaa !5
  %var_name26 = load i64, ptr %var_name, align 8, !dbg !549, !tbaa !5
  %call27 = call i64 @sym_needs_load(i64 %ctx25, i64 %var_name26), !dbg !549
  %and.r = trunc i64 %call27 to i1, !dbg !549
  br label %and.merge, !dbg !549

and.merge:                                        ; preds = %and.rhs, %merge18
  %and = phi i64 [ 0, %merge18 ], [ %call27, %and.rhs ], !dbg !549
  %cond28 = trunc i64 %and to i1, !dbg !549
  br i1 %cond28, label %then29, label %else30, !dbg !549

then29:                                           ; preds = %and.merge
  %call32 = call i64 @abi_is_typed(), !dbg !549
  %ne33 = icmp ne i64 %call32, 0, !dbg !549
  %ne.i6434 = zext i1 %ne33 to i64, !dbg !549
  %and.l35 = trunc i64 %ne.i6434 to i1, !dbg !549
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !549

else30:                                           ; preds = %and.merge
  br label %merge31, !dbg !551

merge31:                                          ; preds = %else30, %merge44
  %ifval64 = phi i64 [ %ifval63, %merge44 ], [ 0, %else30 ], !dbg !551
  %recv65 = load i64, ptr %recv, align 8, !dbg !551, !tbaa !5
  %eq66 = icmp eq i64 %recv65, 0, !dbg !551
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !551
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !551
  br i1 %cond68, label %then69, label %else70, !dbg !551

and.rhs36:                                        ; preds = %then29
  %call38 = call i64 @is_ptr_type(i64 %call), !dbg !549
  %and.r39 = trunc i64 %call38 to i1, !dbg !549
  br label %and.merge37, !dbg !549

and.merge37:                                      ; preds = %and.rhs36, %then29
  %and40 = phi i64 [ 0, %then29 ], [ %call38, %and.rhs36 ], !dbg !549
  %cond41 = trunc i64 %and40 to i1, !dbg !549
  br i1 %cond41, label %then42, label %else43, !dbg !549

then42:                                           ; preds = %and.merge37
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !552, !tbaa !5
  %s.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !552
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !552
  %builder = load i64, ptr %field47, align 8, !dbg !552
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !552, !tbaa !5
  %s.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !552
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 13, !dbg !552
  %ty_ptr = load i64, ptr %field50, align 8, !dbg !552
  %recv51 = load i64, ptr %recv, align 8, !dbg !552, !tbaa !5
  %var_name52 = load i64, ptr %var_name, align 8, !dbg !552, !tbaa !5
  %call53 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_ptr, i64 %recv51, i64 %var_name52), !dbg !552
  store i64 %call53, ptr %recv, align 8, !dbg !552, !tbaa !5
  br label %merge44, !dbg !552

else43:                                           ; preds = %and.merge37
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !5
  %s.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !551
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !551
  %builder57 = load i64, ptr %field56, align 8, !dbg !551
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !5
  %call59 = call i64 @codegen_target_ty_size(i64 %ctx58), !dbg !551
  %recv60 = load i64, ptr %recv, align 8, !dbg !551, !tbaa !5
  %var_name61 = load i64, ptr %var_name, align 8, !dbg !551, !tbaa !5
  %call62 = call i64 @LLVMBuildLoad2(i64 %builder57, i64 %call59, i64 %recv60, i64 %var_name61), !dbg !551
  store i64 %call62, ptr %recv, align 8, !dbg !551, !tbaa !5
  br label %merge44, !dbg !551

merge44:                                          ; preds = %else43, %then42
  %ifval63 = phi i64 [ %call53, %then42 ], [ %call62, %else43 ], !dbg !551
  br label %merge31, !dbg !551

then69:                                           ; preds = %merge31
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !553, !tbaa !5
  %call73 = call i64 @codegen_target_ty_size(i64 %ctx72), !dbg !553
  %call74 = call i64 @LLVMConstInt(i64 %call73, i64 0, i64 0), !dbg !553
  store i64 %call74, ptr %recv, align 8, !dbg !553, !tbaa !5
  br label %merge71, !dbg !553

else70:                                           ; preds = %merge31
  br label %merge71, !dbg !553

merge71:                                          ; preds = %else70, %then69
  %ifval75 = phi i64 [ %call74, %then69 ], [ 0, %else70 ], !dbg !553
  %args = alloca i64, align 8, !dbg !554
  %call76 = call i64 @List.new(), !dbg !554
  store i64 %call76, ptr %args, align 8, !dbg !554, !tbaa !5
    #dbg_declare(ptr %args, !481, !DIExpression(), !555)
  %args77 = load i64, ptr %args, align 8, !dbg !554, !tbaa !5
  %recv78 = load i64, ptr %recv, align 8, !dbg !554, !tbaa !5
  %call79 = call i64 @List.push(i64 %args77, i64 %recv78), !dbg !554
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !556, !tbaa !5
  %call81 = call i64 @codegen_target_ty_size(i64 %ctx80), !dbg !556
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !556, !tbaa !5
  %call83 = call i64 @codegen_target_ty_size(i64 %ctx82), !dbg !556
  %call84 = call i64 @vela_make_fn_type_i64(i64 %call81, i64 %call83, i64 1, i64 0), !dbg !556
  %fn_ty = alloca i64, align 8, !dbg !556
  store i64 %call84, ptr %fn_ty, align 8, !dbg !556
    #dbg_declare(ptr %fn_ty, !482, !DIExpression(), !557)
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !558, !tbaa !5
  %s.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !558
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 2, !dbg !558
  %builder88 = load i64, ptr %field87, align 8, !dbg !558
  %fn_val89 = load i64, ptr %fn_val, align 8, !dbg !558, !tbaa !5
  %args90 = load i64, ptr %args, align 8, !dbg !558, !tbaa !5
  %call91 = call i64 @vela_build_call(i64 %builder88, i64 %call84, i64 %fn_val89, i64 %args90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !558
  %field_val = alloca i64, align 8, !dbg !558
  store i64 %call91, ptr %field_val, align 8, !dbg !558
    #dbg_declare(ptr %field_val, !483, !DIExpression(), !559)
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !474, !tbaa !5
  %field_name93 = load i64, ptr %field_name, align 8, !dbg !474, !tbaa !5
  %call94 = call i64 @interp_guess_field_type(i64 %field_name93), !dbg !474
  %call95 = call i64 @interp_to_string(i64 %ctx92, i64 %call91, i64 %call94), !dbg !474
  ret i64 %call95, !dbg !474
}

declare i64 @__expr_str_eq(i64, i64)

declare i64 @auto_declare_fn(i64, i64, i64)

define internal i64 @interp_guess_field_type(i64 %0) !dbg !532 {
entry:
  %field_name = alloca i64, align 8, !dbg !514
  store i64 %0, ptr %field_name, align 8, !dbg !514
  %field_name1 = load i64, ptr %field_name, align 8, !dbg !514, !tbaa !5
  %call = call i64 @__expr_str_eq(i64 %field_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !514
  %cond = trunc i64 %call to i1, !dbg !514
  br i1 %cond, label %then, label %else, !dbg !514

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !560

else:                                             ; preds = %entry
  br label %merge, !dbg !560

merge:                                            ; preds = %else
  %field_name2 = load i64, ptr %field_name, align 8, !dbg !560, !tbaa !5
  %call3 = call i64 @__expr_str_eq(i64 %field_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !560
  %cond4 = trunc i64 %call3 to i1, !dbg !560
  br i1 %cond4, label %then5, label %else6, !dbg !560

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !561

else6:                                            ; preds = %merge
  br label %merge7, !dbg !561

merge7:                                           ; preds = %else6
  %field_name8 = load i64, ptr %field_name, align 8, !dbg !561, !tbaa !5
  %call9 = call i64 @__expr_str_eq(i64 %field_name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !561
  %cond10 = trunc i64 %call9 to i1, !dbg !561
  br i1 %cond10, label %then11, label %else12, !dbg !561

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !562

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !562

merge13:                                          ; preds = %else12
  %field_name14 = load i64, ptr %field_name, align 8, !dbg !562, !tbaa !5
  %call15 = call i64 @__expr_str_eq(i64 %field_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !562
  %cond16 = trunc i64 %call15 to i1, !dbg !562
  br i1 %cond16, label %then17, label %else18, !dbg !562

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), !dbg !563

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !563

merge19:                                          ; preds = %else18
  %field_name20 = load i64, ptr %field_name, align 8, !dbg !563, !tbaa !5
  %call21 = call i64 @__expr_str_eq(i64 %field_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !563
  %cond22 = trunc i64 %call21 to i1, !dbg !563
  br i1 %cond22, label %then23, label %else24, !dbg !563

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !564

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !564

merge25:                                          ; preds = %else24
  %field_name26 = load i64, ptr %field_name, align 8, !dbg !564, !tbaa !5
  %call27 = call i64 @__expr_str_eq(i64 %field_name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !564
  %cond28 = trunc i64 %call27 to i1, !dbg !564
  br i1 %cond28, label %then29, label %else30, !dbg !564

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !565

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !565

merge31:                                          ; preds = %else30
  %field_name32 = load i64, ptr %field_name, align 8, !dbg !565, !tbaa !5
  %call33 = call i64 @__expr_str_eq(i64 %field_name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !565
  %cond34 = trunc i64 %call33 to i1, !dbg !565
  br i1 %cond34, label %then35, label %else36, !dbg !565

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !566

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !566

merge37:                                          ; preds = %else36
  %field_name38 = load i64, ptr %field_name, align 8, !dbg !566, !tbaa !5
  %call39 = call i64 @__expr_str_eq(i64 %field_name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !566
  %cond40 = trunc i64 %call39 to i1, !dbg !566
  br i1 %cond40, label %then41, label %else42, !dbg !566

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !567

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !567

merge43:                                          ; preds = %else42
  %field_name44 = load i64, ptr %field_name, align 8, !dbg !567, !tbaa !5
  %call45 = call i64 @__expr_str_eq(i64 %field_name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !567
  %cond46 = trunc i64 %call45 to i1, !dbg !567
  br i1 %cond46, label %then47, label %else48, !dbg !567

then47:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !568

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !568

merge49:                                          ; preds = %else48
  %field_name50 = load i64, ptr %field_name, align 8, !dbg !568, !tbaa !5
  %call51 = call i64 @__expr_str_eq(i64 %field_name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !568
  %cond52 = trunc i64 %call51 to i1, !dbg !568
  br i1 %cond52, label %then53, label %else54, !dbg !568

then53:                                           ; preds = %merge49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !569

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !569

merge55:                                          ; preds = %else54
  %field_name56 = load i64, ptr %field_name, align 8, !dbg !569, !tbaa !5
  %call57 = call i64 @__expr_str_eq(i64 %field_name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !569
  %cond58 = trunc i64 %call57 to i1, !dbg !569
  br i1 %cond58, label %then59, label %else60, !dbg !569

then59:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !570

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !570

merge61:                                          ; preds = %else60
  %field_name62 = load i64, ptr %field_name, align 8, !dbg !570, !tbaa !5
  %call63 = call i64 @__expr_str_eq(i64 %field_name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !570
  %cond64 = trunc i64 %call63 to i1, !dbg !570
  br i1 %cond64, label %then65, label %else66, !dbg !570

then65:                                           ; preds = %merge61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !571

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !571

merge67:                                          ; preds = %else66
  %field_name68 = load i64, ptr %field_name, align 8, !dbg !571, !tbaa !5
  %call69 = call i64 @__expr_str_eq(i64 %field_name68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !571
  %cond70 = trunc i64 %call69 to i1, !dbg !571
  br i1 %cond70, label %then71, label %else72, !dbg !571

then71:                                           ; preds = %merge67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !572

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !572

merge73:                                          ; preds = %else72
  %field_name74 = load i64, ptr %field_name, align 8, !dbg !572, !tbaa !5
  %call75 = call i64 @__expr_str_eq(i64 %field_name74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !572
  %cond76 = trunc i64 %call75 to i1, !dbg !572
  br i1 %cond76, label %then77, label %else78, !dbg !572

then77:                                           ; preds = %merge73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), !dbg !573

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !573

merge79:                                          ; preds = %else78
  %field_name80 = load i64, ptr %field_name, align 8, !dbg !573, !tbaa !5
  %call81 = call i64 @__expr_str_eq(i64 %field_name80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !573
  %cond82 = trunc i64 %call81 to i1, !dbg !573
  br i1 %cond82, label %then83, label %else84, !dbg !573

then83:                                           ; preds = %merge79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), !dbg !574

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !574

merge85:                                          ; preds = %else84
  %field_name86 = load i64, ptr %field_name, align 8, !dbg !574, !tbaa !5
  %call87 = call i64 @__expr_str_eq(i64 %field_name86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !574
  %cond88 = trunc i64 %call87 to i1, !dbg !574
  br i1 %cond88, label %then89, label %else90, !dbg !574

then89:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), !dbg !575

else90:                                           ; preds = %merge85
  br label %merge91, !dbg !575

merge91:                                          ; preds = %else90
  %field_name92 = load i64, ptr %field_name, align 8, !dbg !575, !tbaa !5
  %call93 = call i64 @__expr_str_eq(i64 %field_name92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !575
  %cond94 = trunc i64 %call93 to i1, !dbg !575
  br i1 %cond94, label %then95, label %else96, !dbg !575

then95:                                           ; preds = %merge91
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), !dbg !576

else96:                                           ; preds = %merge91
  br label %merge97, !dbg !576

merge97:                                          ; preds = %else96
  %field_name98 = load i64, ptr %field_name, align 8, !dbg !576, !tbaa !5
  %call99 = call i64 @__expr_str_eq(i64 %field_name98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !576
  %cond100 = trunc i64 %call99 to i1, !dbg !576
  br i1 %cond100, label %then101, label %else102, !dbg !576

then101:                                          ; preds = %merge97
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), !dbg !577

else102:                                          ; preds = %merge97
  br label %merge103, !dbg !577

merge103:                                         ; preds = %else102
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), !dbg !531
}

declare i64 @LLVMInt1TypeInContext(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_strings.vl", directory: ".")
!2 = distinct !DISubprogram(name: "closure_digit", linkageName: "closure_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 116, column: 17, scope: !2)
!10 = !DILocation(line: 117, column: 17, scope: !2)
!11 = !DILocation(line: 118, column: 17, scope: !2)
!12 = !DILocation(line: 119, column: 17, scope: !2)
!13 = !DILocation(line: 120, column: 17, scope: !2)
!14 = !DILocation(line: 121, column: 17, scope: !2)
!15 = !DILocation(line: 122, column: 17, scope: !2)
!16 = !DILocation(line: 123, column: 17, scope: !2)
!17 = !DILocation(line: 124, column: 17, scope: !2)
!18 = !DILocation(line: 125, column: 5, scope: !2)
!19 = distinct !DISubprogram(name: "make_closure_name", linkageName: "make_closure_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !23, !24, !25, !26, !27, !28}
!21 = !DILocalVariable(name: "tens", scope: !19, file: !1, line: 133, type: !22)
!22 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!23 = !DILocalVariable(name: "ones", scope: !19, file: !1, line: 134, type: !22)
!24 = !DILocalVariable(name: "hundreds", scope: !19, file: !1, line: 138, type: !22)
!25 = !DILocalVariable(name: "rem", scope: !19, file: !1, line: 139, type: !22)
!26 = !DILocalVariable(name: "tens", scope: !19, file: !1, line: 140, type: !22)
!27 = !DILocalVariable(name: "ones", scope: !19, file: !1, line: 141, type: !22)
!28 = !DILocalVariable(name: "prefix", scope: !19, file: !1, line: 142, type: !22)
!29 = !DILocation(line: 130, column: 9, scope: !19)
!30 = !DILocation(line: 133, column: 9, scope: !19)
!31 = !DILocation(line: 133, scope: !19)
!32 = !DILocation(line: 134, column: 9, scope: !19)
!33 = !DILocation(line: 134, scope: !19)
!34 = !DILocation(line: 135, column: 9, scope: !19)
!35 = !DILocation(line: 138, column: 5, scope: !19)
!36 = !DILocation(line: 138, scope: !19)
!37 = !DILocation(line: 139, column: 5, scope: !19)
!38 = !DILocation(line: 139, scope: !19)
!39 = !DILocation(line: 140, column: 5, scope: !19)
!40 = !DILocation(line: 140, scope: !19)
!41 = !DILocation(line: 141, column: 5, scope: !19)
!42 = !DILocation(line: 141, scope: !19)
!43 = !DILocation(line: 142, column: 5, scope: !19)
!44 = !DILocation(line: 142, scope: !19)
!45 = !DILocation(line: 143, column: 5, scope: !19)
!46 = distinct !DISubprogram(name: "loc_num_str", linkageName: "loc_num_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60}
!48 = !DILocalVariable(name: "tens", scope: !46, file: !1, line: 159, type: !22)
!49 = !DILocalVariable(name: "ones", scope: !46, file: !1, line: 160, type: !22)
!50 = !DILocalVariable(name: "hundreds", scope: !46, file: !1, line: 164, type: !22)
!51 = !DILocalVariable(name: "rem", scope: !46, file: !1, line: 165, type: !22)
!52 = !DILocalVariable(name: "tens", scope: !46, file: !1, line: 166, type: !22)
!53 = !DILocalVariable(name: "ones", scope: !46, file: !1, line: 167, type: !22)
!54 = !DILocalVariable(name: "thousands", scope: !46, file: !1, line: 170, type: !22)
!55 = !DILocalVariable(name: "rem", scope: !46, file: !1, line: 171, type: !22)
!56 = !DILocalVariable(name: "hundreds", scope: !46, file: !1, line: 172, type: !22)
!57 = !DILocalVariable(name: "rem2", scope: !46, file: !1, line: 173, type: !22)
!58 = !DILocalVariable(name: "tens", scope: !46, file: !1, line: 174, type: !22)
!59 = !DILocalVariable(name: "ones", scope: !46, file: !1, line: 175, type: !22)
!60 = !DILocalVariable(name: "prefix", scope: !46, file: !1, line: 176, type: !22)
!61 = !DILocation(line: 157, column: 17, scope: !46)
!62 = !DILocation(line: 159, column: 9, scope: !46)
!63 = !DILocation(line: 159, scope: !46)
!64 = !DILocation(line: 160, column: 9, scope: !46)
!65 = !DILocation(line: 160, scope: !46)
!66 = !DILocation(line: 161, column: 9, scope: !46)
!67 = !DILocation(line: 164, column: 9, scope: !46)
!68 = !DILocation(line: 164, scope: !46)
!69 = !DILocation(line: 165, column: 9, scope: !46)
!70 = !DILocation(line: 165, scope: !46)
!71 = !DILocation(line: 166, column: 9, scope: !46)
!72 = !DILocation(line: 166, scope: !46)
!73 = !DILocation(line: 167, column: 9, scope: !46)
!74 = !DILocation(line: 167, scope: !46)
!75 = !DILocation(line: 168, column: 9, scope: !46)
!76 = !DILocation(line: 170, column: 5, scope: !46)
!77 = !DILocation(line: 170, scope: !46)
!78 = !DILocation(line: 171, column: 5, scope: !46)
!79 = !DILocation(line: 171, scope: !46)
!80 = !DILocation(line: 172, column: 5, scope: !46)
!81 = !DILocation(line: 172, scope: !46)
!82 = !DILocation(line: 173, column: 5, scope: !46)
!83 = !DILocation(line: 173, scope: !46)
!84 = !DILocation(line: 174, column: 5, scope: !46)
!85 = !DILocation(line: 174, scope: !46)
!86 = !DILocation(line: 175, column: 5, scope: !46)
!87 = !DILocation(line: 175, scope: !46)
!88 = !DILocation(line: 176, column: 5, scope: !46)
!89 = !DILocation(line: 176, scope: !46)
!90 = !DILocation(line: 177, column: 5, scope: !46)
!91 = distinct !DISubprogram(name: "codegen_closure", linkageName: "codegen_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107}
!93 = !DILocalVariable(name: "name", scope: !91, file: !1, line: 187, type: !22)
!94 = !DILocalVariable(name: "params", scope: !91, file: !1, line: 191, type: !22)
!95 = !DILocalVariable(name: "param_count", scope: !91, file: !1, line: 192, type: !22)
!96 = !DILocalVariable(name: "fn_ty", scope: !91, file: !1, line: 195, type: !22)
!97 = !DILocalVariable(name: "fn_val", scope: !91, file: !1, line: 201, type: !22)
!98 = !DILocalVariable(name: "save_fn", scope: !91, file: !1, line: 205, type: !22)
!99 = !DILocalVariable(name: "save_bb", scope: !91, file: !1, line: 206, type: !22)
!100 = !DILocalVariable(name: "save_ret_name", scope: !91, file: !1, line: 210, type: !22)
!101 = !DILocalVariable(name: "entry", scope: !91, file: !1, line: 217, type: !22)
!102 = !DILocalVariable(name: "param_val", scope: !91, file: !1, line: 225, type: !22)
!103 = !DILocalVariable(name: "param_name", scope: !91, file: !1, line: 226, type: !22)
!104 = !DILocalVariable(name: "alloca", scope: !91, file: !1, line: 227, type: !22)
!105 = !DILocalVariable(name: "body_val", scope: !91, file: !1, line: 233, type: !22)
!106 = !DILocalVariable(name: "cur_bb", scope: !91, file: !1, line: 236, type: !22)
!107 = !DILocalVariable(name: "term", scope: !91, file: !1, line: 238, type: !22)
!108 = !DILocation(line: 187, column: 5, scope: !91)
!109 = !DILocation(line: 187, scope: !91)
!110 = !DILocation(line: 188, column: 21, scope: !91)
!111 = !DILocation(line: 191, column: 5, scope: !91)
!112 = !DILocation(line: 191, scope: !91)
!113 = !DILocation(line: 192, column: 5, scope: !91)
!114 = !DILocation(line: 192, scope: !91)
!115 = !DILocation(line: 195, column: 5, scope: !91)
!116 = !DILocation(line: 195, scope: !91)
!117 = !DILocation(line: 197, column: 15, scope: !91)
!118 = !DILocation(line: 201, column: 5, scope: !91)
!119 = !DILocation(line: 201, scope: !91)
!120 = !DILocation(line: 205, column: 5, scope: !91)
!121 = !DILocation(line: 205, scope: !91)
!122 = !DILocation(line: 206, column: 5, scope: !91)
!123 = !DILocation(line: 206, scope: !91)
!124 = !DILocation(line: 207, column: 20, scope: !91)
!125 = !DILocation(line: 210, column: 5, scope: !91)
!126 = !DILocation(line: 210, scope: !91)
!127 = !DILocation(line: 212, column: 23, scope: !91)
!128 = !DILocation(line: 217, column: 5, scope: !91)
!129 = !DILocation(line: 217, scope: !91)
!130 = !DILocation(line: 224, column: 5, scope: !91)
!131 = !DILocation(line: 225, column: 9, scope: !91)
!132 = !DILocation(line: 225, scope: !91)
!133 = !DILocation(line: 226, column: 9, scope: !91)
!134 = !DILocation(line: 226, scope: !91)
!135 = !DILocation(line: 227, column: 9, scope: !91)
!136 = !DILocation(line: 227, scope: !91)
!137 = !DILocation(line: 233, column: 5, scope: !91)
!138 = !DILocation(line: 233, scope: !91)
!139 = !DILocation(line: 236, column: 5, scope: !91)
!140 = !DILocation(line: 236, scope: !91)
!141 = !DILocation(line: 238, column: 9, scope: !91)
!142 = !DILocation(line: 238, scope: !91)
!143 = !DILocation(line: 250, column: 20, scope: !91)
!144 = !DILocation(line: 261, column: 5, scope: !91)
!145 = distinct !DISubprogram(name: "codegen_string_lit", linkageName: "codegen_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147}
!147 = !DILocalVariable(name: "processed", scope: !145, file: !1, line: 275, type: !22)
!148 = !DILocation(line: 270, column: 9, scope: !145)
!149 = !DILocation(line: 273, column: 9, scope: !145)
!150 = !DILocation(line: 275, column: 5, scope: !145)
!151 = !DILocation(line: 275, scope: !145)
!152 = !DILocation(line: 276, column: 5, scope: !145)
!153 = distinct !DISubprogram(name: "emit_raw_string", linkageName: "emit_raw_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155}
!155 = !DILocalVariable(name: "len", scope: !153, file: !1, line: 280, type: !22)
!156 = !DILocation(line: 280, column: 5, scope: !153)
!157 = !DILocation(line: 280, scope: !153)
!158 = !DILocation(line: 281, column: 5, scope: !153)
!159 = distinct !DISubprogram(name: "string_has_interpolation", linkageName: "string_has_interpolation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162}
!161 = !DILocalVariable(name: "i", scope: !159, file: !1, line: 373, type: !22)
!162 = !DILocalVariable(name: "len", scope: !159, file: !1, line: 374, type: !22)
!163 = !DILocation(line: 369, column: 5, scope: !164)
!164 = distinct !DISubprogram(name: "process_escape_sequences", linkageName: "process_escape_sequences", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168, !169, !170, !171, !172, !173, !174, !175}
!166 = !DILocalVariable(name: "len", scope: !164, file: !1, line: 290, type: !22)
!167 = !DILocalVariable(name: "out_len", scope: !164, file: !1, line: 296, type: !22)
!168 = !DILocalVariable(name: "i", scope: !164, file: !1, line: 297, type: !22)
!169 = !DILocalVariable(name: "changed", scope: !164, file: !1, line: 298, type: !22)
!170 = !DILocalVariable(name: "ch", scope: !164, file: !1, line: 300, type: !22)
!171 = !DILocalVariable(name: "next", scope: !164, file: !1, line: 302, type: !22)
!172 = !DILocalVariable(name: "buf", scope: !164, file: !1, line: 319, type: !22)
!173 = !DILocalVariable(name: "out_idx", scope: !164, file: !1, line: 327, type: !22)
!174 = !DILocalVariable(name: "ch", scope: !164, file: !1, line: 329, type: !22)
!175 = !DILocalVariable(name: "next", scope: !164, file: !1, line: 331, type: !22)
!176 = !DILocation(line: 373, column: 5, scope: !159)
!177 = !DILocation(line: 373, scope: !159)
!178 = !DILocation(line: 374, column: 5, scope: !159)
!179 = !DILocation(line: 374, scope: !159)
!180 = !DILocation(line: 375, column: 5, scope: !159)
!181 = !DILocation(line: 383, column: 5, scope: !159)
!182 = !DILocation(line: 377, column: 15, scope: !159)
!183 = !DILocation(line: 378, column: 13, scope: !159)
!184 = !DILocation(line: 380, column: 26, scope: !159)
!185 = !DILocation(line: 381, column: 11, scope: !159)
!186 = distinct !DISubprogram(name: "codegen_interpolated_string", linkageName: "codegen_interpolated_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199}
!188 = !DILocalVariable(name: "result", scope: !186, file: !1, line: 387, type: !22)
!189 = !DILocalVariable(name: "current", scope: !186, file: !1, line: 388, type: !22)
!190 = !DILocalVariable(name: "in_expr", scope: !186, file: !1, line: 389, type: !22)
!191 = !DILocalVariable(name: "i", scope: !186, file: !1, line: 390, type: !22)
!192 = !DILocalVariable(name: "len", scope: !186, file: !1, line: 391, type: !22)
!193 = !DILocalVariable(name: "ch", scope: !186, file: !1, line: 393, type: !22)
!194 = !DILocalVariable(name: "next", scope: !186, file: !1, line: 396, type: !22)
!195 = !DILocalVariable(name: "processed", scope: !186, file: !1, line: 408, type: !22)
!196 = !DILocalVariable(name: "lit_val", scope: !186, file: !1, line: 409, type: !22)
!197 = !DILocalVariable(name: "expr_val", scope: !186, file: !1, line: 422, type: !22)
!198 = !DILocalVariable(name: "processed", scope: !186, file: !1, line: 433, type: !22)
!199 = !DILocalVariable(name: "lit_val", scope: !186, file: !1, line: 434, type: !22)
!200 = !DILocation(line: 387, column: 5, scope: !186)
!201 = !DILocation(line: 387, scope: !186)
!202 = !DILocation(line: 388, column: 5, scope: !186)
!203 = !DILocation(line: 388, scope: !186)
!204 = !DILocation(line: 389, column: 5, scope: !186)
!205 = !DILocation(line: 389, scope: !186)
!206 = !DILocation(line: 390, column: 5, scope: !186)
!207 = !DILocation(line: 390, scope: !186)
!208 = !DILocation(line: 391, column: 5, scope: !186)
!209 = !DILocation(line: 391, scope: !186)
!210 = !DILocation(line: 392, column: 5, scope: !186)
!211 = !DILocation(line: 393, column: 9, scope: !186)
!212 = !DILocation(line: 393, scope: !186)
!213 = !DILocation(line: 430, column: 11, scope: !186)
!214 = !DILocation(line: 419, column: 13, scope: !186)
!215 = !DILocation(line: 396, column: 17, scope: !186)
!216 = !DILocation(line: 396, scope: !186)
!217 = !DILocation(line: 404, column: 17, scope: !186)
!218 = !DILocation(line: 398, column: 29, scope: !186)
!219 = !DILocation(line: 399, column: 23, scope: !186)
!220 = !DILocation(line: 400, column: 21, scope: !186)
!221 = !DILocation(line: 402, column: 25, scope: !186)
!222 = !DILocation(line: 403, column: 19, scope: !186)
!223 = !DILocation(line: 415, column: 17, scope: !186)
!224 = !DILocation(line: 417, column: 21, scope: !186)
!225 = !DILocation(line: 418, column: 15, scope: !186)
!226 = !DILocation(line: 408, column: 21, scope: !186)
!227 = !DILocation(line: 408, scope: !186)
!228 = !DILocation(line: 409, column: 21, scope: !186)
!229 = !DILocation(line: 409, scope: !186)
!230 = !DILocation(line: 410, column: 28, scope: !186)
!231 = !DILocation(line: 411, column: 29, scope: !186)
!232 = !DILocation(line: 413, column: 25, scope: !186)
!233 = !DILocation(line: 414, column: 19, scope: !186)
!234 = !DILocation(line: 422, column: 13, scope: !186)
!235 = !DILocation(line: 422, scope: !186)
!236 = !DILocation(line: 423, column: 20, scope: !186)
!237 = !DILocation(line: 424, column: 21, scope: !186)
!238 = !DILocation(line: 425, column: 21, scope: !186)
!239 = !DILocation(line: 426, column: 15, scope: !186)
!240 = !DILocation(line: 427, column: 13, scope: !186)
!241 = !DILocation(line: 429, column: 17, scope: !186)
!242 = !DILocation(line: 433, column: 9, scope: !186)
!243 = !DILocation(line: 433, scope: !186)
!244 = !DILocation(line: 434, column: 9, scope: !186)
!245 = !DILocation(line: 434, scope: !186)
!246 = !DILocation(line: 435, column: 16, scope: !186)
!247 = !DILocation(line: 438, column: 9, scope: !186)
!248 = !DILocation(line: 440, column: 5, scope: !186)
!249 = !DILocation(line: 286, column: 5, scope: !250)
!250 = distinct !DISubprogram(name: "emit_string_with_len", linkageName: "emit_string_with_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!251 = !DILocation(line: 290, column: 5, scope: !164)
!252 = !DILocation(line: 290, scope: !164)
!253 = !DILocation(line: 292, column: 26, scope: !164)
!254 = !DILocation(line: 293, column: 9, scope: !164)
!255 = !DILocation(line: 296, column: 5, scope: !164)
!256 = !DILocation(line: 296, scope: !164)
!257 = !DILocation(line: 297, column: 5, scope: !164)
!258 = !DILocation(line: 297, scope: !164)
!259 = !DILocation(line: 298, column: 5, scope: !164)
!260 = !DILocation(line: 298, scope: !164)
!261 = !DILocation(line: 299, column: 5, scope: !164)
!262 = !DILocation(line: 300, column: 9, scope: !164)
!263 = !DILocation(line: 300, scope: !164)
!264 = !DILocation(line: 311, column: 11, scope: !164)
!265 = !DILocation(line: 302, column: 13, scope: !164)
!266 = !DILocation(line: 302, scope: !164)
!267 = !DILocation(line: 307, column: 17, scope: !164)
!268 = !DILocation(line: 310, column: 17, scope: !164)
!269 = !DILocation(line: 304, column: 25, scope: !164)
!270 = !DILocation(line: 305, column: 19, scope: !164)
!271 = !DILocation(line: 306, column: 25, scope: !164)
!272 = !DILocation(line: 315, column: 26, scope: !164)
!273 = !DILocation(line: 316, column: 9, scope: !164)
!274 = !DILocation(line: 319, column: 5, scope: !164)
!275 = !DILocation(line: 319, scope: !164)
!276 = !DILocation(line: 322, column: 26, scope: !164)
!277 = !DILocation(line: 323, column: 9, scope: !164)
!278 = !DILocation(line: 326, column: 7, scope: !164)
!279 = !DILocation(line: 327, column: 5, scope: !164)
!280 = !DILocation(line: 327, scope: !164)
!281 = !DILocation(line: 328, column: 5, scope: !164)
!282 = !DILocation(line: 329, column: 9, scope: !164)
!283 = !DILocation(line: 329, scope: !164)
!284 = !DILocation(line: 365, column: 11, scope: !164)
!285 = !DILocation(line: 368, column: 22, scope: !164)
!286 = !DILocation(line: 331, column: 13, scope: !164)
!287 = !DILocation(line: 331, scope: !164)
!288 = !DILocation(line: 360, column: 17, scope: !164)
!289 = !DILocation(line: 364, column: 17, scope: !164)
!290 = !DILocation(line: 334, column: 25, scope: !164)
!291 = !DILocation(line: 335, column: 19, scope: !164)
!292 = !DILocation(line: 336, column: 17, scope: !164)
!293 = !DILocation(line: 340, column: 25, scope: !164)
!294 = !DILocation(line: 341, column: 19, scope: !164)
!295 = !DILocation(line: 342, column: 17, scope: !164)
!296 = !DILocation(line: 346, column: 25, scope: !164)
!297 = !DILocation(line: 347, column: 19, scope: !164)
!298 = !DILocation(line: 348, column: 17, scope: !164)
!299 = !DILocation(line: 352, column: 25, scope: !164)
!300 = !DILocation(line: 353, column: 19, scope: !164)
!301 = !DILocation(line: 354, column: 17, scope: !164)
!302 = !DILocation(line: 358, column: 25, scope: !164)
!303 = !DILocation(line: 359, column: 19, scope: !164)
!304 = distinct !DISubprogram(name: "interp_concat", linkageName: "interp_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306, !307, !308, !309, !310, !311}
!306 = !DILocalVariable(name: "fn_val", scope: !304, file: !1, line: 545, type: !22)
!307 = !DILocalVariable(name: "args", scope: !304, file: !1, line: 546, type: !22)
!308 = !DILocalVariable(name: "param_types", scope: !304, file: !1, line: 550, type: !22)
!309 = !DILocalVariable(name: "fn_ty", scope: !304, file: !1, line: 553, type: !22)
!310 = !DILocalVariable(name: "raw", scope: !304, file: !1, line: 554, type: !22)
!311 = !DILocalVariable(name: "fn_ty", scope: !304, file: !1, line: 557, type: !22)
!312 = !DILocation(line: 540, column: 5, scope: !313)
!313 = distinct !DISubprogram(name: "interpstr_infer_type", linkageName: "interpstr_infer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315, !316, !317, !318}
!315 = !DILocalVariable(name: "t", scope: !313, file: !1, line: 525, type: !22)
!316 = !DILocalVariable(name: "t", scope: !313, file: !1, line: 529, type: !22)
!317 = !DILocalVariable(name: "cn", scope: !313, file: !1, line: 533, type: !22)
!318 = !DILocalVariable(name: "rt", scope: !313, file: !1, line: 534, type: !22)
!319 = !DILocation(line: 544, column: 17, scope: !304)
!320 = !DILocation(line: 545, column: 5, scope: !304)
!321 = !DILocation(line: 545, scope: !304)
!322 = !DILocation(line: 546, column: 5, scope: !304)
!323 = !DILocation(line: 546, scope: !304)
!324 = !DILocation(line: 550, column: 9, scope: !304)
!325 = !DILocation(line: 550, scope: !304)
!326 = !DILocation(line: 553, column: 9, scope: !304)
!327 = !DILocation(line: 553, scope: !304)
!328 = !DILocation(line: 554, column: 9, scope: !304)
!329 = !DILocation(line: 554, scope: !304)
!330 = !DILocation(line: 555, column: 9, scope: !304)
!331 = !DILocation(line: 557, column: 5, scope: !304)
!332 = !DILocation(line: 557, scope: !304)
!333 = !DILocation(line: 558, column: 5, scope: !304)
!334 = distinct !DISubprogram(name: "interp_eval_expr", linkageName: "interp_eval_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !335)
!335 = !{!336, !337, !338, !339, !340, !341, !342}
!336 = !DILocalVariable(name: "dot_pos", scope: !334, file: !1, line: 565, type: !22)
!337 = !DILocalVariable(name: "var_name", scope: !334, file: !1, line: 567, type: !22)
!338 = !DILocalVariable(name: "field_name", scope: !334, file: !1, line: 568, type: !22)
!339 = !DILocalVariable(name: "val", scope: !334, file: !1, line: 574, type: !22)
!340 = !DILocalVariable(name: "sym_type", scope: !334, file: !1, line: 577, type: !22)
!341 = !DILocalVariable(name: "loaded", scope: !334, file: !1, line: 579, type: !22)
!342 = !DILocalVariable(name: "loaded", scope: !334, file: !1, line: 582, type: !22)
!343 = !DILocation(line: 563, column: 9, scope: !334)
!344 = !DILocation(line: 565, column: 5, scope: !334)
!345 = !DILocation(line: 565, scope: !334)
!346 = !DILocation(line: 567, column: 9, scope: !334)
!347 = !DILocation(line: 567, scope: !334)
!348 = !DILocation(line: 568, column: 9, scope: !334)
!349 = !DILocation(line: 568, scope: !334)
!350 = !DILocation(line: 572, column: 9, scope: !334)
!351 = !DILocation(line: 574, column: 5, scope: !334)
!352 = !DILocation(line: 574, scope: !334)
!353 = !DILocation(line: 570, column: 13, scope: !334)
!354 = !DILocation(line: 585, column: 9, scope: !334)
!355 = !DILocation(line: 587, column: 5, scope: !334)
!356 = !DILocation(line: 577, column: 13, scope: !334)
!357 = !DILocation(line: 577, scope: !334)
!358 = !DILocation(line: 583, column: 13, scope: !334)
!359 = !DILocation(line: 579, column: 17, scope: !334)
!360 = !DILocation(line: 579, scope: !334)
!361 = !DILocation(line: 580, column: 17, scope: !334)
!362 = !DILocation(line: 582, column: 13, scope: !334)
!363 = !DILocation(line: 582, scope: !334)
!364 = distinct !DISubprogram(name: "codegen_interpolated_string_expr", linkageName: "codegen_interpolated_string_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !365)
!365 = !{!366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382}
!366 = !DILocalVariable(name: "result", scope: !364, file: !1, line: 449, type: !22)
!367 = !DILocalVariable(name: "parts", scope: !364, file: !1, line: 450, type: !22)
!368 = !DILocalVariable(name: "exprs", scope: !364, file: !1, line: 451, type: !22)
!369 = !DILocalVariable(name: "n", scope: !364, file: !1, line: 452, type: !22)
!370 = !DILocalVariable(name: "i", scope: !364, file: !1, line: 453, type: !22)
!371 = !DILocalVariable(name: "part_text", scope: !364, file: !1, line: 455, type: !22)
!372 = !DILocalVariable(name: "processed", scope: !364, file: !1, line: 457, type: !22)
!373 = !DILocalVariable(name: "lit_val", scope: !364, file: !1, line: 458, type: !22)
!374 = !DILocalVariable(name: "ex", scope: !364, file: !1, line: 461, type: !22)
!375 = !DILocalVariable(name: "fallback", scope: !364, file: !1, line: 466, type: !22)
!376 = !DILocalVariable(name: "lit_val", scope: !364, file: !1, line: 468, type: !22)
!377 = !DILocalVariable(name: "expr_val", scope: !364, file: !1, line: 473, type: !22)
!378 = !DILocalVariable(name: "type_hint", scope: !364, file: !1, line: 474, type: !22)
!379 = !DILocalVariable(name: "str_val", scope: !364, file: !1, line: 475, type: !22)
!380 = !DILocalVariable(name: "last_text", scope: !364, file: !1, line: 479, type: !22)
!381 = !DILocalVariable(name: "processed", scope: !364, file: !1, line: 481, type: !22)
!382 = !DILocalVariable(name: "lit_val", scope: !364, file: !1, line: 482, type: !22)
!383 = !DILocation(line: 449, column: 5, scope: !364)
!384 = !DILocation(line: 449, scope: !364)
!385 = !DILocation(line: 450, column: 5, scope: !364)
!386 = !DILocation(line: 450, scope: !364)
!387 = !DILocation(line: 451, column: 5, scope: !364)
!388 = !DILocation(line: 451, scope: !364)
!389 = !DILocation(line: 452, column: 5, scope: !364)
!390 = !DILocation(line: 452, scope: !364)
!391 = !DILocation(line: 453, column: 5, scope: !364)
!392 = !DILocation(line: 453, scope: !364)
!393 = !DILocation(line: 454, column: 5, scope: !364)
!394 = !DILocation(line: 455, column: 9, scope: !364)
!395 = !DILocation(line: 455, scope: !364)
!396 = !DILocation(line: 479, column: 5, scope: !364)
!397 = !DILocation(line: 479, scope: !364)
!398 = !DILocation(line: 457, column: 13, scope: !364)
!399 = !DILocation(line: 457, scope: !364)
!400 = !DILocation(line: 458, column: 13, scope: !364)
!401 = !DILocation(line: 458, scope: !364)
!402 = !DILocation(line: 459, column: 20, scope: !364)
!403 = !DILocation(line: 461, column: 9, scope: !364)
!404 = !DILocation(line: 461, scope: !364)
!405 = !DILocation(line: 466, column: 9, scope: !364)
!406 = !DILocation(line: 466, scope: !364)
!407 = !DILocation(line: 468, column: 13, scope: !364)
!408 = !DILocation(line: 468, scope: !364)
!409 = !DILocation(line: 469, column: 20, scope: !364)
!410 = !DILocation(line: 470, column: 15, scope: !364)
!411 = !DILocation(line: 471, column: 13, scope: !364)
!412 = !DILocation(line: 473, column: 9, scope: !364)
!413 = !DILocation(line: 473, scope: !364)
!414 = !DILocation(line: 474, column: 9, scope: !364)
!415 = !DILocation(line: 474, scope: !364)
!416 = !DILocation(line: 475, column: 9, scope: !364)
!417 = !DILocation(line: 475, scope: !364)
!418 = !DILocation(line: 476, column: 16, scope: !364)
!419 = !DILocation(line: 477, column: 11, scope: !364)
!420 = !DILocation(line: 481, column: 9, scope: !364)
!421 = !DILocation(line: 481, scope: !364)
!422 = !DILocation(line: 482, column: 9, scope: !364)
!423 = !DILocation(line: 482, scope: !364)
!424 = !DILocation(line: 483, column: 16, scope: !364)
!425 = !DILocation(line: 486, column: 9, scope: !364)
!426 = !DILocation(line: 488, column: 5, scope: !364)
!427 = distinct !DISubprogram(name: "interpstr_field_fallback", linkageName: "interpstr_field_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !428)
!428 = !{!429, !430, !431, !432}
!429 = !DILocalVariable(name: "recv", scope: !427, file: !1, line: 500, type: !22)
!430 = !DILocalVariable(name: "fname", scope: !427, file: !1, line: 501, type: !22)
!431 = !DILocalVariable(name: "vname", scope: !427, file: !1, line: 504, type: !22)
!432 = !DILocalVariable(name: "t", scope: !427, file: !1, line: 505, type: !22)
!433 = !DILocation(line: 514, column: 16, scope: !427)
!434 = !DILocation(line: 516, column: 5, scope: !427)
!435 = !DILocation(line: 500, column: 13, scope: !427)
!436 = !DILocation(line: 500, scope: !427)
!437 = !DILocation(line: 501, column: 13, scope: !427)
!438 = !DILocation(line: 501, scope: !427)
!439 = !DILocation(line: 511, column: 24, scope: !427)
!440 = !DILocation(line: 504, column: 21, scope: !427)
!441 = !DILocation(line: 504, scope: !427)
!442 = !DILocation(line: 505, column: 21, scope: !427)
!443 = !DILocation(line: 505, scope: !427)
!444 = !DILocation(line: 509, column: 21, scope: !427)
!445 = !DILocation(line: 507, column: 45, scope: !427)
!446 = !DILocation(line: 522, column: 33, scope: !313)
!447 = !DILocation(line: 537, column: 30, scope: !313)
!448 = !DILocation(line: 525, column: 13, scope: !313)
!449 = !DILocation(line: 525, scope: !313)
!450 = !DILocation(line: 526, column: 37, scope: !313)
!451 = !DILocation(line: 529, column: 13, scope: !313)
!452 = !DILocation(line: 529, scope: !313)
!453 = !DILocation(line: 530, column: 37, scope: !313)
!454 = !DILocation(line: 533, column: 13, scope: !313)
!455 = !DILocation(line: 533, scope: !313)
!456 = !DILocation(line: 534, column: 13, scope: !313)
!457 = !DILocation(line: 534, scope: !313)
!458 = !DILocation(line: 535, column: 38, scope: !313)
!459 = distinct !DISubprogram(name: "interp_to_string", linkageName: "interp_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !460)
!460 = !{!461, !462, !463, !464, !465, !466, !467, !468, !469, !470, !471, !472, !473}
!461 = !DILocalVariable(name: "fn_val", scope: !459, file: !1, line: 629, type: !22)
!462 = !DILocalVariable(name: "trunc", scope: !459, file: !1, line: 630, type: !22)
!463 = !DILocalVariable(name: "args", scope: !459, file: !1, line: 631, type: !22)
!464 = !DILocalVariable(name: "ptypes", scope: !459, file: !1, line: 634, type: !22)
!465 = !DILocalVariable(name: "fn_ty", scope: !459, file: !1, line: 636, type: !22)
!466 = !DILocalVariable(name: "raw", scope: !459, file: !1, line: 637, type: !22)
!467 = !DILocalVariable(name: "fn_ty", scope: !459, file: !1, line: 640, type: !22)
!468 = !DILocalVariable(name: "fn_val", scope: !459, file: !1, line: 643, type: !22)
!469 = !DILocalVariable(name: "args", scope: !459, file: !1, line: 644, type: !22)
!470 = !DILocalVariable(name: "ptypes", scope: !459, file: !1, line: 647, type: !22)
!471 = !DILocalVariable(name: "fn_ty", scope: !459, file: !1, line: 649, type: !22)
!472 = !DILocalVariable(name: "raw", scope: !459, file: !1, line: 650, type: !22)
!473 = !DILocalVariable(name: "fn_ty", scope: !459, file: !1, line: 653, type: !22)
!474 = !DILocation(line: 623, column: 5, scope: !475)
!475 = distinct !DISubprogram(name: "interp_eval_field", linkageName: "interp_eval_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !476)
!476 = !{!477, !478, !479, !480, !481, !482, !483}
!477 = !DILocalVariable(name: "var_type", scope: !475, file: !1, line: 601, type: !22)
!478 = !DILocalVariable(name: "getter", scope: !475, file: !1, line: 605, type: !22)
!479 = !DILocalVariable(name: "fn_val", scope: !475, file: !1, line: 606, type: !22)
!480 = !DILocalVariable(name: "recv", scope: !475, file: !1, line: 610, type: !22)
!481 = !DILocalVariable(name: "args", scope: !475, file: !1, line: 619, type: !22)
!482 = !DILocalVariable(name: "fn_ty", scope: !475, file: !1, line: 621, type: !22)
!483 = !DILocalVariable(name: "field_val", scope: !475, file: !1, line: 622, type: !22)
!484 = !DILocation(line: 627, column: 45, scope: !459)
!485 = !DILocation(line: 629, column: 9, scope: !459)
!486 = !DILocation(line: 629, scope: !459)
!487 = !DILocation(line: 630, column: 9, scope: !459)
!488 = !DILocation(line: 630, scope: !459)
!489 = !DILocation(line: 631, column: 9, scope: !459)
!490 = !DILocation(line: 631, scope: !459)
!491 = !DILocation(line: 641, column: 9, scope: !459)
!492 = !DILocation(line: 643, column: 5, scope: !459)
!493 = !DILocation(line: 643, scope: !459)
!494 = !DILocation(line: 644, column: 5, scope: !459)
!495 = !DILocation(line: 644, scope: !459)
!496 = !DILocation(line: 634, column: 13, scope: !459)
!497 = !DILocation(line: 634, scope: !459)
!498 = !DILocation(line: 636, column: 13, scope: !459)
!499 = !DILocation(line: 636, scope: !459)
!500 = !DILocation(line: 637, column: 13, scope: !459)
!501 = !DILocation(line: 637, scope: !459)
!502 = !DILocation(line: 638, column: 13, scope: !459)
!503 = !DILocation(line: 640, column: 9, scope: !459)
!504 = !DILocation(line: 640, scope: !459)
!505 = !DILocation(line: 647, column: 9, scope: !459)
!506 = !DILocation(line: 647, scope: !459)
!507 = !DILocation(line: 649, column: 9, scope: !459)
!508 = !DILocation(line: 649, scope: !459)
!509 = !DILocation(line: 650, column: 9, scope: !459)
!510 = !DILocation(line: 650, scope: !459)
!511 = !DILocation(line: 651, column: 9, scope: !459)
!512 = !DILocation(line: 653, column: 5, scope: !459)
!513 = !DILocation(line: 653, scope: !459)
!514 = !DILocation(line: 654, column: 5, scope: !459)
!515 = distinct !DISubprogram(name: "interp_has_paren", linkageName: "interp_has_paren", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !516)
!516 = !{!517, !518}
!517 = !DILocalVariable(name: "i", scope: !515, file: !1, line: 591, type: !22)
!518 = !DILocalVariable(name: "len", scope: !515, file: !1, line: 592, type: !22)
!519 = !DILocation(line: 591, column: 5, scope: !515)
!520 = !DILocation(line: 591, scope: !515)
!521 = !DILocation(line: 592, column: 5, scope: !515)
!522 = !DILocation(line: 592, scope: !515)
!523 = !DILocation(line: 593, column: 5, scope: !515)
!524 = !DILocation(line: 597, column: 5, scope: !515)
!525 = !DILocation(line: 594, column: 67, scope: !515)
!526 = !DILocation(line: 595, column: 11, scope: !515)
!527 = distinct !DISubprogram(name: "interp_find_dot", linkageName: "interp_find_dot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !528)
!528 = !{!529, !530}
!529 = !DILocalVariable(name: "i", scope: !527, file: !1, line: 680, type: !22)
!530 = !DILocalVariable(name: "len", scope: !527, file: !1, line: 681, type: !22)
!531 = !DILocation(line: 676, column: 5, scope: !532)
!532 = distinct !DISubprogram(name: "interp_guess_field_type", linkageName: "interp_guess_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!533 = !DILocation(line: 680, column: 5, scope: !527)
!534 = !DILocation(line: 680, scope: !527)
!535 = !DILocation(line: 681, column: 5, scope: !527)
!536 = !DILocation(line: 681, scope: !527)
!537 = !DILocation(line: 682, column: 5, scope: !527)
!538 = !DILocation(line: 686, column: 5, scope: !527)
!539 = !DILocation(line: 683, column: 25, scope: !527)
!540 = !DILocation(line: 684, column: 11, scope: !527)
!541 = !DILocation(line: 601, column: 5, scope: !475)
!542 = !DILocation(line: 601, scope: !475)
!543 = !DILocation(line: 603, column: 9, scope: !475)
!544 = !DILocation(line: 605, column: 5, scope: !475)
!545 = !DILocation(line: 605, scope: !475)
!546 = !DILocation(line: 606, column: 5, scope: !475)
!547 = !DILocation(line: 606, scope: !475)
!548 = !DILocation(line: 608, column: 16, scope: !475)
!549 = !DILocation(line: 610, column: 5, scope: !475)
!550 = !DILocation(line: 610, scope: !475)
!551 = !DILocation(line: 615, column: 18, scope: !475)
!552 = !DILocation(line: 613, column: 18, scope: !475)
!553 = !DILocation(line: 618, column: 25, scope: !475)
!554 = !DILocation(line: 619, column: 5, scope: !475)
!555 = !DILocation(line: 619, scope: !475)
!556 = !DILocation(line: 621, column: 5, scope: !475)
!557 = !DILocation(line: 621, scope: !475)
!558 = !DILocation(line: 622, column: 5, scope: !475)
!559 = !DILocation(line: 622, scope: !475)
!560 = !DILocation(line: 658, column: 44, scope: !532)
!561 = !DILocation(line: 659, column: 45, scope: !532)
!562 = !DILocation(line: 660, column: 46, scope: !532)
!563 = !DILocation(line: 661, column: 47, scope: !532)
!564 = !DILocation(line: 662, column: 44, scope: !532)
!565 = !DILocation(line: 663, column: 43, scope: !532)
!566 = !DILocation(line: 664, column: 45, scope: !532)
!567 = !DILocation(line: 665, column: 51, scope: !532)
!568 = !DILocation(line: 666, column: 44, scope: !532)
!569 = !DILocation(line: 667, column: 43, scope: !532)
!570 = !DILocation(line: 668, column: 44, scope: !532)
!571 = !DILocation(line: 669, column: 51, scope: !532)
!572 = !DILocation(line: 670, column: 50, scope: !532)
!573 = !DILocation(line: 671, column: 48, scope: !532)
!574 = !DILocation(line: 672, column: 46, scope: !532)
!575 = !DILocation(line: 673, column: 44, scope: !532)
!576 = !DILocation(line: 674, column: 42, scope: !532)
!577 = !DILocation(line: 675, column: 52, scope: !532)
