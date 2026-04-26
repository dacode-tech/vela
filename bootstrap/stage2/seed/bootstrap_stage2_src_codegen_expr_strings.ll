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
@.vstr.30 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_string_concat\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"concat\00" }>
@.vstr.32 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"concat.i64\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"concat\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.45 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.49 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.50 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_bool_to_string\00" }>
@.vstr.51 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bval\00" }>
@.vstr.52 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bstr\00" }>
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bstr.i64\00" }>
@.vstr.54 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bstr\00" }>
@.vstr.55 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_i64_to_string\00" }>
@.vstr.56 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"istr\00" }>
@.vstr.57 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"istr.i64\00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"istr\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.61 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"value\00" }>
@.vstr.62 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"lexeme\00" }>
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.65 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.66 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"path\00" }>
@.vstr.68 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"url\00" }>
@.vstr.70 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.71 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"label\00" }>
@.vstr.72 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.73 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"description\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"text\00" }>
@.vstr.76 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"key\00" }>
@.vstr.78 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.79 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"hash\00" }>
@.vstr.80 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.81 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"source_hash\00" }>
@.vstr.82 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.83 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"flags_hash\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.85 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dep_hash\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.87 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"target\00" }>
@.vstr.88 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.89 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arch\00" }>
@.vstr.90 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"os\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.93 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"syscall_name\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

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

declare i64 @typed_result_to_i64(i64, i64, ptr, i64, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare ptr @digit_str(i64)

declare i64 @vela_make_lps_global_sized(i64, i64, i64, ptr, i64, i64)

declare i64 @codegen_target_ty_size(ptr)

define internal ptr @closure_digit(i64 %0) !dbg !2 {
entry:
  %n = alloca i64, align 8
  store i64 %0, ptr %n, align 8
  %n1 = load i64, ptr %n, align 8
  %eq = icmp eq i64 %n1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !5
  %eq3 = icmp eq i64 %n2, 1, !dbg !5
  %eq.i644 = zext i1 %eq3 to i64, !dbg !5
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !5
  br i1 %cond5, label %then6, label %else7, !dbg !5

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !6

else7:                                            ; preds = %merge
  br label %merge8, !dbg !6

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !6
  %eq10 = icmp eq i64 %n9, 2, !dbg !6
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !6
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !6
  br i1 %cond12, label %then13, label %else14, !dbg !6

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !7

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !7

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !7
  %eq17 = icmp eq i64 %n16, 3, !dbg !7
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !7
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !7
  br i1 %cond19, label %then20, label %else21, !dbg !7

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !8

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !8

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !8
  %eq24 = icmp eq i64 %n23, 4, !dbg !8
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !8
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !8
  br i1 %cond26, label %then27, label %else28, !dbg !8

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !9

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !9

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !9
  %eq31 = icmp eq i64 %n30, 5, !dbg !9
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !9
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !9
  br i1 %cond33, label %then34, label %else35, !dbg !9

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !10

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !10

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !10
  %eq38 = icmp eq i64 %n37, 6, !dbg !10
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !10
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !10
  br i1 %cond40, label %then41, label %else42, !dbg !10

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !11

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !11

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !11
  %eq45 = icmp eq i64 %n44, 7, !dbg !11
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !11
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !11
  br i1 %cond47, label %then48, label %else49, !dbg !11

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !12

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !12

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !12
  %eq52 = icmp eq i64 %n51, 8, !dbg !12
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !12
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !12
  br i1 %cond54, label %then55, label %else56, !dbg !12

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !13

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !13

merge57:                                          ; preds = %else56
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !14
}

define internal ptr @make_closure_name(i64 %0) !dbg !15 {
entry:
  %n = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %n, align 8, !dbg !14
  %n1 = load i64, ptr %n, align 8, !dbg !14
  %lt = icmp slt i64 %n1, 10, !dbg !14
  %lt.i64 = zext i1 %lt to i64, !dbg !14
  %cond = trunc i64 %lt.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  %n2 = load i64, ptr %n, align 8, !dbg !25
  %call = call ptr @closure_digit(i64 %n2), !dbg !25
  %r.nat = ptrtoint ptr %call to i64, !dbg !25
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !25
  %call3 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !25
  %ret.ptr = inttoptr i64 %r.nat4 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %n5 = load i64, ptr %n, align 8, !dbg !25
  %lt6 = icmp slt i64 %n5, 100, !dbg !25
  %lt.i647 = zext i1 %lt6 to i64, !dbg !25
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !25
  br i1 %cond8, label %then9, label %else10, !dbg !25

then9:                                            ; preds = %merge
  %n12 = load i64, ptr %n, align 8, !dbg !26
  %div = sdiv i64 %n12, 10, !dbg !26
  %tens = alloca i64, align 8, !dbg !26
  store i64 %div, ptr %tens, align 8, !dbg !26
    #dbg_declare(ptr %tens, !17, !DIExpression(), !27)
  %n13 = load i64, ptr %n, align 8, !dbg !28
  %mul = mul i64 %div, 10, !dbg !28
  %sub = sub i64 %n13, %mul, !dbg !28
  %ones = alloca i64, align 8, !dbg !28
  store i64 %sub, ptr %ones, align 8, !dbg !28
    #dbg_declare(ptr %ones, !19, !DIExpression(), !29)
  %call14 = call ptr @closure_digit(i64 %div), !dbg !30
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !30
  %call16 = call ptr @closure_digit(i64 %sub), !dbg !30
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !30
  %a.ptr18 = inttoptr i64 %r.nat15 to ptr, !dbg !30
  %a.ptr19 = inttoptr i64 %r.nat17 to ptr, !dbg !30
  %call20 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr %a.ptr18, ptr %a.ptr19), !dbg !30
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !30
  %ret.ptr22 = inttoptr i64 %r.nat21 to ptr, !dbg !30
  ret ptr %ret.ptr22, !dbg !30

else10:                                           ; preds = %merge
  br label %merge11, !dbg !30

merge11:                                          ; preds = %else10
  %n23 = load i64, ptr %n, align 8, !dbg !31
  %div24 = sdiv i64 %n23, 100, !dbg !31
  %hundreds = alloca i64, align 8, !dbg !31
  store i64 %div24, ptr %hundreds, align 8, !dbg !31
    #dbg_declare(ptr %hundreds, !20, !DIExpression(), !32)
  %n25 = load i64, ptr %n, align 8, !dbg !33
  %mul26 = mul i64 %div24, 100, !dbg !33
  %sub27 = sub i64 %n25, %mul26, !dbg !33
  %rem = alloca i64, align 8, !dbg !33
  store i64 %sub27, ptr %rem, align 8, !dbg !33
    #dbg_declare(ptr %rem, !21, !DIExpression(), !34)
  %div28 = sdiv i64 %sub27, 10, !dbg !35
  %tens29 = alloca i64, align 8, !dbg !35
  store i64 %div28, ptr %tens29, align 8, !dbg !35
    #dbg_declare(ptr %tens29, !22, !DIExpression(), !36)
  %mul30 = mul i64 %div28, 10, !dbg !37
  %sub31 = sub i64 %sub27, %mul30, !dbg !37
  %ones32 = alloca i64, align 8, !dbg !37
  store i64 %sub31, ptr %ones32, align 8, !dbg !37
    #dbg_declare(ptr %ones32, !23, !DIExpression(), !38)
  %call33 = call ptr @closure_digit(i64 %div24), !dbg !39
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !39
  %call35 = call ptr @closure_digit(i64 %div28), !dbg !39
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !39
  %a.ptr37 = inttoptr i64 %r.nat34 to ptr, !dbg !39
  %a.ptr38 = inttoptr i64 %r.nat36 to ptr, !dbg !39
  %call39 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), ptr %a.ptr37, ptr %a.ptr38), !dbg !39
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !39
  %prefix = alloca i64, align 8, !dbg !39
  store i64 %r.nat40, ptr %prefix, align 8, !dbg !39
    #dbg_declare(ptr %prefix, !24, !DIExpression(), !40)
  %call41 = call ptr @closure_digit(i64 %sub31), !dbg !41
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !41
  %a.ptr43 = inttoptr i64 %r.nat40 to ptr, !dbg !41
  %a.ptr44 = inttoptr i64 %r.nat42 to ptr, !dbg !41
  %call45 = call ptr @vela_str_concat3(ptr %a.ptr43, ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !41
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !41
  %ret.ptr47 = inttoptr i64 %r.nat46 to ptr, !dbg !41
  ret ptr %ret.ptr47, !dbg !41
}

define ptr @loc_num_str(i64 %0) !dbg !42 {
entry:
  %n = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %n, align 8, !dbg !41
  %n1 = load i64, ptr %n, align 8, !dbg !41
  %lt = icmp slt i64 %n1, 10, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  %n2 = load i64, ptr %n, align 8, !dbg !57
  %call = call ptr @closure_digit(i64 %n2), !dbg !57
  %r.nat = ptrtoint ptr %call to i64, !dbg !57
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !57
  ret ptr %ret.ptr, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %n3 = load i64, ptr %n, align 8, !dbg !57
  %lt4 = icmp slt i64 %n3, 100, !dbg !57
  %lt.i645 = zext i1 %lt4 to i64, !dbg !57
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !57
  br i1 %cond6, label %then7, label %else8, !dbg !57

then7:                                            ; preds = %merge
  %n10 = load i64, ptr %n, align 8, !dbg !58
  %div = sdiv i64 %n10, 10, !dbg !58
  %tens = alloca i64, align 8, !dbg !58
  store i64 %div, ptr %tens, align 8, !dbg !58
    #dbg_declare(ptr %tens, !44, !DIExpression(), !59)
  %n11 = load i64, ptr %n, align 8, !dbg !60
  %mul = mul i64 %div, 10, !dbg !60
  %sub = sub i64 %n11, %mul, !dbg !60
  %ones = alloca i64, align 8, !dbg !60
  store i64 %sub, ptr %ones, align 8, !dbg !60
    #dbg_declare(ptr %ones, !45, !DIExpression(), !61)
  %call12 = call ptr @closure_digit(i64 %div), !dbg !62
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !62
  %call14 = call ptr @closure_digit(i64 %sub), !dbg !62
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !62
  %a.ptr = inttoptr i64 %r.nat13 to ptr, !dbg !62
  %a.ptr16 = inttoptr i64 %r.nat15 to ptr, !dbg !62
  %call17 = call ptr @vela_str_concat3(ptr %a.ptr, ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !62
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !62
  %ret.ptr19 = inttoptr i64 %r.nat18 to ptr, !dbg !62
  ret ptr %ret.ptr19, !dbg !62

else8:                                            ; preds = %merge
  br label %merge9, !dbg !62

merge9:                                           ; preds = %else8
  %n20 = load i64, ptr %n, align 8, !dbg !62
  %lt21 = icmp slt i64 %n20, 1000, !dbg !62
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !62
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !62
  br i1 %cond23, label %then24, label %else25, !dbg !62

then24:                                           ; preds = %merge9
  %n27 = load i64, ptr %n, align 8, !dbg !63
  %div28 = sdiv i64 %n27, 100, !dbg !63
  %hundreds = alloca i64, align 8, !dbg !63
  store i64 %div28, ptr %hundreds, align 8, !dbg !63
    #dbg_declare(ptr %hundreds, !46, !DIExpression(), !64)
  %n29 = load i64, ptr %n, align 8, !dbg !65
  %mul30 = mul i64 %div28, 100, !dbg !65
  %sub31 = sub i64 %n29, %mul30, !dbg !65
  %rem = alloca i64, align 8, !dbg !65
  store i64 %sub31, ptr %rem, align 8, !dbg !65
    #dbg_declare(ptr %rem, !47, !DIExpression(), !66)
  %div32 = sdiv i64 %sub31, 10, !dbg !67
  %tens33 = alloca i64, align 8, !dbg !67
  store i64 %div32, ptr %tens33, align 8, !dbg !67
    #dbg_declare(ptr %tens33, !48, !DIExpression(), !68)
  %mul34 = mul i64 %div32, 10, !dbg !69
  %sub35 = sub i64 %sub31, %mul34, !dbg !69
  %ones36 = alloca i64, align 8, !dbg !69
  store i64 %sub35, ptr %ones36, align 8, !dbg !69
    #dbg_declare(ptr %ones36, !49, !DIExpression(), !70)
  %call37 = call ptr @closure_digit(i64 %div28), !dbg !71
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !71
  %call39 = call ptr @closure_digit(i64 %div32), !dbg !71
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !71
  %call41 = call ptr @closure_digit(i64 %sub35), !dbg !71
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !71
  %a.ptr43 = inttoptr i64 %r.nat38 to ptr, !dbg !71
  %a.ptr44 = inttoptr i64 %r.nat40 to ptr, !dbg !71
  %a.ptr45 = inttoptr i64 %r.nat42 to ptr, !dbg !71
  %call46 = call ptr @vela_str_concat3(ptr %a.ptr43, ptr %a.ptr44, ptr %a.ptr45), !dbg !71
  %r.nat47 = ptrtoint ptr %call46 to i64, !dbg !71
  %ret.ptr48 = inttoptr i64 %r.nat47 to ptr, !dbg !71
  ret ptr %ret.ptr48, !dbg !71

else25:                                           ; preds = %merge9
  br label %merge26, !dbg !71

merge26:                                          ; preds = %else25
  %n49 = load i64, ptr %n, align 8, !dbg !72
  %div50 = sdiv i64 %n49, 1000, !dbg !72
  %thousands = alloca i64, align 8, !dbg !72
  store i64 %div50, ptr %thousands, align 8, !dbg !72
    #dbg_declare(ptr %thousands, !50, !DIExpression(), !73)
  %n51 = load i64, ptr %n, align 8, !dbg !74
  %mul52 = mul i64 %div50, 1000, !dbg !74
  %sub53 = sub i64 %n51, %mul52, !dbg !74
  %rem54 = alloca i64, align 8, !dbg !74
  store i64 %sub53, ptr %rem54, align 8, !dbg !74
    #dbg_declare(ptr %rem54, !51, !DIExpression(), !75)
  %div55 = sdiv i64 %sub53, 100, !dbg !76
  %hundreds56 = alloca i64, align 8, !dbg !76
  store i64 %div55, ptr %hundreds56, align 8, !dbg !76
    #dbg_declare(ptr %hundreds56, !52, !DIExpression(), !77)
  %mul57 = mul i64 %div55, 100, !dbg !78
  %sub58 = sub i64 %sub53, %mul57, !dbg !78
  %rem2 = alloca i64, align 8, !dbg !78
  store i64 %sub58, ptr %rem2, align 8, !dbg !78
    #dbg_declare(ptr %rem2, !53, !DIExpression(), !79)
  %div59 = sdiv i64 %sub58, 10, !dbg !80
  %tens60 = alloca i64, align 8, !dbg !80
  store i64 %div59, ptr %tens60, align 8, !dbg !80
    #dbg_declare(ptr %tens60, !54, !DIExpression(), !81)
  %mul61 = mul i64 %div59, 10, !dbg !82
  %sub62 = sub i64 %sub58, %mul61, !dbg !82
  %ones63 = alloca i64, align 8, !dbg !82
  store i64 %sub62, ptr %ones63, align 8, !dbg !82
    #dbg_declare(ptr %ones63, !55, !DIExpression(), !83)
  %call64 = call ptr @closure_digit(i64 %div50), !dbg !84
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !84
  %call66 = call ptr @closure_digit(i64 %div55), !dbg !84
  %r.nat67 = ptrtoint ptr %call66 to i64, !dbg !84
  %call68 = call ptr @closure_digit(i64 %div59), !dbg !84
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !84
  %a.ptr70 = inttoptr i64 %r.nat65 to ptr, !dbg !84
  %a.ptr71 = inttoptr i64 %r.nat67 to ptr, !dbg !84
  %a.ptr72 = inttoptr i64 %r.nat69 to ptr, !dbg !84
  %call73 = call ptr @vela_str_concat3(ptr %a.ptr70, ptr %a.ptr71, ptr %a.ptr72), !dbg !84
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !84
  %prefix = alloca i64, align 8, !dbg !84
  store i64 %r.nat74, ptr %prefix, align 8, !dbg !84
    #dbg_declare(ptr %prefix, !56, !DIExpression(), !85)
  %call75 = call ptr @closure_digit(i64 %sub62), !dbg !86
  %r.nat76 = ptrtoint ptr %call75 to i64, !dbg !86
  %a.ptr77 = inttoptr i64 %r.nat74 to ptr, !dbg !86
  %a.ptr78 = inttoptr i64 %r.nat76 to ptr, !dbg !86
  %call79 = call ptr @vela_str_concat3(ptr %a.ptr77, ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !86
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !86
  %ret.ptr81 = inttoptr i64 %r.nat80 to ptr, !dbg !86
  ret ptr %ret.ptr81, !dbg !86
}

define i64 @codegen_closure(ptr %0, ptr %1) !dbg !87 {
entry:
  %ctx = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %ctx, align 8, !dbg !86
  %e = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %e, align 8, !dbg !86
  %closure_counter = load i64, ptr @closure_counter, align 8, !dbg !104
  %call = call ptr @make_closure_name(i64 %closure_counter), !dbg !104
  %r.nat = ptrtoint ptr %call to i64, !dbg !104
  %name = alloca i64, align 8, !dbg !104
  store i64 %r.nat, ptr %name, align 8, !dbg !104
    #dbg_declare(ptr %name, !89, !DIExpression(), !105)
  %closure_counter1 = load i64, ptr @closure_counter, align 8, !dbg !106
  %add = add i64 %closure_counter1, 1, !dbg !106
  store i64 %add, ptr @closure_counter, align 8, !dbg !106
  %e2 = load i64, ptr %e, align 8, !dbg !107
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !107
  %fget = call i64 @ClosureExpr.__field_get_params(ptr %xm.ptr), !dbg !107
  %params = alloca i64, align 8, !dbg !107
  store i64 %fget, ptr %params, align 8, !dbg !107
    #dbg_declare(ptr %params, !90, !DIExpression(), !108)
  %call3 = call i64 @List.len(i64 %fget), !dbg !109
  %param_count = alloca i64, align 8, !dbg !109
  store i64 %call3, ptr %param_count, align 8, !dbg !109
    #dbg_declare(ptr %param_count, !91, !DIExpression(), !110)
  %fn_ty = alloca i64, align 8, !dbg !111
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !111
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !111
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !111
  %call6 = call i64 @LLVMFunctionType(i64 %call5, i64 0, i64 0, i64 0), !dbg !111
  store i64 %call6, ptr %fn_ty, align 8, !dbg !111
    #dbg_declare(ptr %fn_ty, !92, !DIExpression(), !112)
  %gt = icmp sgt i64 %call3, 0, !dbg !111
  %gt.i64 = zext i1 %gt to i64, !dbg !111
  %cond = trunc i64 %gt.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !113
  %a.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !113
  %call9 = call i64 @codegen_target_ty_size(ptr %a.ptr8), !dbg !113
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !113
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !113
  %call12 = call i64 @codegen_target_ty_size(ptr %a.ptr11), !dbg !113
  %call13 = call i64 @vela_make_fn_type_i64(i64 %call9, i64 %call12, i64 %call3, i64 0), !dbg !113
  store i64 %call13, ptr %fn_ty, align 8, !dbg !113
  br label %merge, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ], !dbg !113
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !114
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !114
  %fget16 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr15), !dbg !114
  %fn_ty17 = load i64, ptr %fn_ty, align 8, !dbg !114
  %a.ptr18 = inttoptr i64 %r.nat to ptr, !dbg !114
  %call19 = call i64 @LLVMAddFunction(i64 %fget16, ptr %a.ptr18, i64 %fn_ty17), !dbg !114
  %fn_val = alloca i64, align 8, !dbg !114
  store i64 %call19, ptr %fn_val, align 8, !dbg !114
    #dbg_declare(ptr %fn_val, !93, !DIExpression(), !115)
  call void @LLVMSetLinkage(i64 %call19, i64 8), !dbg !114
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !116
  %fget22 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr21), !dbg !116
  %save_fn = alloca i64, align 8, !dbg !116
  store i64 %fget22, ptr %save_fn, align 8, !dbg !116
    #dbg_declare(ptr %save_fn, !94, !DIExpression(), !117)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !118
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !118
  %fget25 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr24), !dbg !118
  %call26 = call i64 @LLVMGetInsertBlock(i64 %fget25), !dbg !118
  %save_bb = alloca i64, align 8, !dbg !118
  store i64 %call26, ptr %save_bb, align 8, !dbg !118
    #dbg_declare(ptr %save_bb, !95, !DIExpression(), !119)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !120
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !120
  %fset = call i64 @CodegenCtx.__field_set_current_fn(ptr %xm.ptr28, i64 %call19), !dbg !120
  %save_ret_name = alloca ptr, align 8, !dbg !121
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %save_ret_name, align 8, !dbg !121
    #dbg_declare(ptr %save_ret_name, !96, !DIExpression(), !122)
  %call29 = call i64 @abi_is_typed(), !dbg !121
  %ne = icmp ne i64 %call29, 0, !dbg !121
  %ne.i64 = zext i1 %ne to i64, !dbg !121
  %cond30 = trunc i64 %ne.i64 to i1, !dbg !121
  br i1 %cond30, label %then31, label %else32, !dbg !121

then31:                                           ; preds = %merge
  %call34 = call ptr @abi_get_fn_ret(), !dbg !123
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !123
  store i64 %r.nat35, ptr %save_ret_name, align 8, !dbg !123
  call void @abi_set_fn_ret(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !123
  br label %merge33, !dbg !123

else32:                                           ; preds = %merge
  br label %merge33, !dbg !123

merge33:                                          ; preds = %else32, %then31
  %ifval36 = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !123
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !124
  %fget39 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr38), !dbg !124
  %call40 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget39, i64 %call19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !124
  %entry41 = alloca i64, align 8, !dbg !124
  store i64 %call40, ptr %entry41, align 8, !dbg !124
    #dbg_declare(ptr %entry41, !97, !DIExpression(), !125)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !124
  %fget44 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr43), !dbg !124
  call void @LLVMPositionBuilderAtEnd(i64 %fget44, i64 %call40), !dbg !124
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !124
  %call46 = call i64 @CodegenCtx.push_scope(i64 %ctx45), !dbg !124
  %i = alloca i64, align 8, !dbg !126
  store i64 0, ptr %i, align 8, !dbg !126
  br label %for.cond, !dbg !126

for.cond:                                         ; preds = %for.inc, %merge33
  %i47 = load i64, ptr %i, align 8, !dbg !126
  %cmp = icmp slt i64 %i47, %call3, !dbg !126
  br i1 %cmp, label %for.body, label %for.end, !dbg !126

for.body:                                         ; preds = %for.cond
  %i48 = load i64, ptr %i, align 8, !dbg !127
  %call49 = call i64 @LLVMGetParam(i64 %call19, i64 %i48), !dbg !127
  %param_val = alloca i64, align 8, !dbg !127
  store i64 %call49, ptr %param_val, align 8, !dbg !127
    #dbg_declare(ptr %param_val, !98, !DIExpression(), !128)
  %i50 = load i64, ptr %i, align 8, !dbg !129
  %idx = call i64 @List.__index(i64 %fget, i64 %i50), !dbg !129
  %call51 = call i64 @ClosureParam.__field_get_name(i64 %idx), !dbg !129
  %param_name = alloca i64, align 8, !dbg !129
  store i64 %call51, ptr %param_name, align 8, !dbg !129
    #dbg_declare(ptr %param_name, !99, !DIExpression(), !130)
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !131
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !131
  %fget54 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr53), !dbg !131
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !131
  %a.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !131
  %call57 = call i64 @codegen_target_ty_size(ptr %a.ptr56), !dbg !131
  %a.ptr58 = inttoptr i64 %call51 to ptr, !dbg !131
  %call59 = call i64 @LLVMBuildAlloca(i64 %fget54, i64 %call57, ptr %a.ptr58), !dbg !131
  %alloca = alloca i64, align 8, !dbg !131
  store i64 %call59, ptr %alloca, align 8, !dbg !131
    #dbg_declare(ptr %alloca, !100, !DIExpression(), !132)
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !131
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !131
  %fget62 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr61), !dbg !131
  %call63 = call i64 @LLVMBuildStore(i64 %fget62, i64 %call49, i64 %call59), !dbg !131
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !131
  %call65 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx64, i64 %call51, i64 %call59, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !131
  br label %for.inc, !dbg !131

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !131
  %i.next = add i64 %i.cur, 1, !dbg !131
  store i64 %i.next, ptr %i, align 8, !dbg !131
  br label %for.cond, !dbg !131

for.end:                                          ; preds = %for.cond
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !133
  %e67 = load i64, ptr %e, align 8, !dbg !133
  %xm.ptr68 = inttoptr i64 %e67 to ptr, !dbg !133
  %fget69 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr68), !dbg !133
  %call70 = call i64 @codegen_expr(i64 %ctx66, i64 %fget69), !dbg !133
  %body_val = alloca i64, align 8, !dbg !133
  store i64 %call70, ptr %body_val, align 8, !dbg !133
    #dbg_declare(ptr %body_val, !101, !DIExpression(), !134)
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !135
  %xm.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !135
  %fget73 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr72), !dbg !135
  %call74 = call i64 @LLVMGetInsertBlock(i64 %fget73), !dbg !135
  %cur_bb = alloca i64, align 8, !dbg !135
  store i64 %call74, ptr %cur_bb, align 8, !dbg !135
    #dbg_declare(ptr %cur_bb, !102, !DIExpression(), !136)
  %ne75 = icmp ne i64 %call74, 0, !dbg !135
  %ne.i6476 = zext i1 %ne75 to i64, !dbg !135
  %cond77 = trunc i64 %ne.i6476 to i1, !dbg !135
  br i1 %cond77, label %then78, label %else79, !dbg !135

then78:                                           ; preds = %for.end
  %call81 = call i64 @LLVMGetBasicBlockTerminator(i64 %call74), !dbg !137
  %term = alloca i64, align 8, !dbg !137
  store i64 %call81, ptr %term, align 8, !dbg !137
    #dbg_declare(ptr %term, !103, !DIExpression(), !138)
  %eq = icmp eq i64 %call81, 0, !dbg !137
  %eq.i64 = zext i1 %eq to i64, !dbg !137
  %cond82 = trunc i64 %eq.i64 to i1, !dbg !137
  br i1 %cond82, label %then83, label %else84, !dbg !137

else79:                                           ; preds = %for.end
  br label %merge80, !dbg !137

merge80:                                          ; preds = %else79, %merge85
  %ifval106 = phi i64 [ %ifval105, %merge85 ], [ 0, %else79 ], !dbg !137
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !137
  %call108 = call i64 @CodegenCtx.pop_scope(i64 %ctx107), !dbg !137
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !139
  %xm.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !139
  %fset111 = call i64 @CodegenCtx.__field_set_current_fn(ptr %xm.ptr110, i64 %fget22), !dbg !139
  %ne112 = icmp ne i64 %call26, 0, !dbg !139
  %ne.i64113 = zext i1 %ne112 to i64, !dbg !139
  %cond114 = trunc i64 %ne.i64113 to i1, !dbg !139
  br i1 %cond114, label %then115, label %else116, !dbg !139

then83:                                           ; preds = %then78
  %ne86 = icmp ne i64 %call70, 0, !dbg !137
  %ne.i6487 = zext i1 %ne86 to i64, !dbg !137
  %cond88 = trunc i64 %ne.i6487 to i1, !dbg !137
  br i1 %cond88, label %then89, label %else90, !dbg !137

else84:                                           ; preds = %then78
  br label %merge85, !dbg !137

merge85:                                          ; preds = %else84, %merge91
  %ifval105 = phi i64 [ %ifval104, %merge91 ], [ 0, %else84 ], !dbg !137
  br label %merge80, !dbg !137

then89:                                           ; preds = %then83
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !137
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !137
  %fget94 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr93), !dbg !137
  %call95 = call i64 @LLVMBuildRet(i64 %fget94, i64 %call70), !dbg !137
  br label %merge91, !dbg !137

else90:                                           ; preds = %then83
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !137
  %xm.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !137
  %fget98 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr97), !dbg !137
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !137
  %a.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !137
  %call101 = call i64 @codegen_target_ty_size(ptr %a.ptr100), !dbg !137
  %call102 = call i64 @LLVMConstInt(i64 %call101, i64 0, i64 0), !dbg !137
  %call103 = call i64 @LLVMBuildRet(i64 %fget98, i64 %call102), !dbg !137
  br label %merge91, !dbg !137

merge91:                                          ; preds = %else90, %then89
  %ifval104 = phi i64 [ %call95, %then89 ], [ %call103, %else90 ], !dbg !137
  br label %merge85, !dbg !137

then115:                                          ; preds = %merge80
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !139
  %xm.ptr119 = inttoptr i64 %ctx118 to ptr, !dbg !139
  %fget120 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr119), !dbg !139
  call void @LLVMPositionBuilderAtEnd(i64 %fget120, i64 %call26), !dbg !139
  br label %merge117, !dbg !139

else116:                                          ; preds = %merge80
  br label %merge117, !dbg !139

merge117:                                         ; preds = %else116, %then115
  %ifval121 = phi i64 [ 0, %then115 ], [ 0, %else116 ], !dbg !139
  %call122 = call i64 @abi_is_typed(), !dbg !139
  %ne123 = icmp ne i64 %call122, 0, !dbg !139
  %ne.i64124 = zext i1 %ne123 to i64, !dbg !139
  %cond125 = trunc i64 %ne.i64124 to i1, !dbg !139
  br i1 %cond125, label %then126, label %else127, !dbg !139

then126:                                          ; preds = %merge117
  %save_ret_name129 = load ptr, ptr %save_ret_name, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %save_ret_name129 to i64, !dbg !139
  %a.ptr130 = inttoptr i64 %v.i64 to ptr, !dbg !139
  call void @abi_set_fn_ret(ptr %a.ptr130), !dbg !139
  br label %merge128, !dbg !139

else127:                                          ; preds = %merge117
  br label %merge128, !dbg !139

merge128:                                         ; preds = %else127, %then126
  %ifval131 = phi i64 [ 0, %then126 ], [ 0, %else127 ], !dbg !139
  ret i64 %call19, !dbg !140
}

declare i64 @ClosureExpr.__field_get_params(i64)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_set_current_fn(i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @ClosureParam.__field_get_name(i64)

declare i64 @List.__index(i64, i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @ClosureExpr.__field_get_body(i64)

declare i64 @CodegenCtx.pop_scope(i64)

define i64 @codegen_string_lit(ptr %0, ptr %1) !dbg !141 {
entry:
  %ctx = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %ctx, align 8, !dbg !140
  %e = alloca ptr, align 8, !dbg !140
  store ptr %1, ptr %e, align 8, !dbg !140
  %e1 = load i64, ptr %e, align 8, !dbg !140
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !140
  %fget = call i64 @StringLitExpr.__field_get_raw(ptr %xm.ptr), !dbg !140
  %cond = trunc i64 %fget to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !144
  %e3 = load i64, ptr %e, align 8, !dbg !144
  %xm.ptr4 = inttoptr i64 %e3 to ptr, !dbg !144
  %fget5 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr4), !dbg !144
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !144
  %a.ptr6 = inttoptr i64 %fget5 to ptr, !dbg !144
  %call = call i64 @emit_raw_string(ptr %a.ptr, ptr %a.ptr6), !dbg !144
  ret i64 %call, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %e7 = load i64, ptr %e, align 8, !dbg !144
  %xm.ptr8 = inttoptr i64 %e7 to ptr, !dbg !144
  %fget9 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr8), !dbg !144
  %a.ptr10 = inttoptr i64 %fget9 to ptr, !dbg !144
  %call11 = call i1 @string_has_interpolation(ptr %a.ptr10), !dbg !144
  %p.nat = zext i1 %call11 to i64, !dbg !144
  %cond12 = trunc i64 %p.nat to i1, !dbg !144
  br i1 %cond12, label %then13, label %else14, !dbg !144

then13:                                           ; preds = %merge
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !145
  %e17 = load i64, ptr %e, align 8, !dbg !145
  %xm.ptr18 = inttoptr i64 %e17 to ptr, !dbg !145
  %fget19 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr18), !dbg !145
  %a.ptr20 = inttoptr i64 %ctx16 to ptr, !dbg !145
  %a.ptr21 = inttoptr i64 %fget19 to ptr, !dbg !145
  %call22 = call i64 @codegen_interpolated_string(ptr %a.ptr20, ptr %a.ptr21), !dbg !145
  ret i64 %call22, !dbg !145

else14:                                           ; preds = %merge
  br label %merge15, !dbg !145

merge15:                                          ; preds = %else14
  %e23 = load i64, ptr %e, align 8, !dbg !146
  %xm.ptr24 = inttoptr i64 %e23 to ptr, !dbg !146
  %fget25 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr24), !dbg !146
  %a.ptr26 = inttoptr i64 %fget25 to ptr, !dbg !146
  %call27 = call ptr @process_escape_sequences(ptr %a.ptr26), !dbg !146
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !146
  %processed = alloca i64, align 8, !dbg !146
  store i64 %r.nat, ptr %processed, align 8, !dbg !146
    #dbg_declare(ptr %processed, !143, !DIExpression(), !147)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !148
  %g_escape_out_len = load i64, ptr @g_escape_out_len, align 8, !dbg !148
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !148
  %a.ptr30 = inttoptr i64 %r.nat to ptr, !dbg !148
  %call31 = call i64 @emit_string_with_len(ptr %a.ptr29, ptr %a.ptr30, i64 %g_escape_out_len), !dbg !148
  ret i64 %call31, !dbg !148
}

declare i64 @StringLitExpr.__field_get_raw(i64)

define i64 @emit_raw_string(ptr %0, ptr %1) !dbg !149 {
entry:
  %ctx = alloca ptr, align 8, !dbg !148
  store ptr %0, ptr %ctx, align 8, !dbg !148
  %s = alloca ptr, align 8, !dbg !148
  store ptr %1, ptr %s, align 8, !dbg !148
  %s1 = load ptr, ptr %s, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !152
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !152
  %call = call i64 @strlen(ptr %a.ptr), !dbg !152
  %len = alloca i64, align 8, !dbg !152
  store i64 %call, ptr %len, align 8, !dbg !152
    #dbg_declare(ptr %len, !151, !DIExpression(), !153)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !154
  %s3 = load ptr, ptr %s, align 8, !dbg !154
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !154
  %a.ptr5 = inttoptr i64 %ctx2 to ptr, !dbg !154
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !154
  %call7 = call i64 @emit_string_with_len(ptr %a.ptr5, ptr %a.ptr6, i64 %call), !dbg !154
  ret i64 %call7, !dbg !154
}

declare i64 @StringLitExpr.__field_get_value(i64)

define internal i1 @string_has_interpolation(ptr %0) !dbg !155 {
entry:
  %s = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %s, align 8, !dbg !159
  %i = alloca i64, align 8, !dbg !172
  store i64 0, ptr %i, align 8, !dbg !172
    #dbg_declare(ptr %i, !157, !DIExpression(), !173)
  %s1 = load ptr, ptr %s, align 8, !dbg !174
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !174
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !174
  %call = call i64 @strlen(ptr %a.ptr), !dbg !174
  %len = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %len, align 8, !dbg !174
    #dbg_declare(ptr %len, !158, !DIExpression(), !175)
  br label %while.cond, !dbg !176

while.cond:                                       ; preds = %merge21, %then, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !176
  %lt = icmp slt i64 %i2, %call, !dbg !176
  %lt.i64 = zext i1 %lt to i64, !dbg !176
  %cond = trunc i64 %lt.i64 to i1, !dbg !176
  br i1 %cond, label %while.body, label %while.end, !dbg !176

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !176
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !176
  %i5 = load i64, ptr %i, align 8, !dbg !176
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !176
  %eq = icmp eq i64 %chr, 92, !dbg !176
  %eq.i64 = zext i1 %eq to i64, !dbg !176
  %and.l = trunc i64 %eq.i64 to i1, !dbg !176
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !176

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !177

and.rhs:                                          ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !176
  %add = add i64 %i6, 1, !dbg !176
  %lt7 = icmp slt i64 %add, %call, !dbg !176
  %lt.i648 = zext i1 %lt7 to i64, !dbg !176
  %and.r = trunc i64 %lt.i648 to i1, !dbg !176
  br label %and.merge, !dbg !176

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i648, %and.rhs ], !dbg !176
  %cond9 = trunc i64 %and to i1, !dbg !176
  br i1 %cond9, label %then, label %else, !dbg !176

then:                                             ; preds = %and.merge
  %i10 = load i64, ptr %i, align 8, !dbg !178
  %add11 = add i64 %i10, 2, !dbg !178
  store i64 %add11, ptr %i, align 8, !dbg !178
  br label %while.cond, !dbg !179

else:                                             ; preds = %and.merge
  br label %merge, !dbg !179

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !179
  %s12 = load ptr, ptr %s, align 8, !dbg !179
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !179
  %i14 = load i64, ptr %i, align 8, !dbg !179
  %chr15 = call i64 @byte_at(i64 %v.i6413, i64 %i14), !dbg !179
  %eq16 = icmp eq i64 %chr15, 123, !dbg !179
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !179
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !179
  br i1 %cond18, label %then19, label %else20, !dbg !179

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !179

then19:                                           ; preds = %merge
  ret i1 true, !dbg !180

else20:                                           ; preds = %merge
  br label %merge21, !dbg !180

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !181
  %add23 = add i64 %i22, 1, !dbg !181
  store i64 %add23, ptr %i, align 8, !dbg !181
  br label %while.cond, !dbg !181
}

define i64 @codegen_interpolated_string(ptr %0, ptr %1) !dbg !182 {
entry:
  %ctx = alloca ptr, align 8, !dbg !177
  store ptr %0, ptr %ctx, align 8, !dbg !177
  %raw = alloca ptr, align 8, !dbg !177
  store ptr %1, ptr %raw, align 8, !dbg !177
  %result = alloca i64, align 8, !dbg !196
  store i64 0, ptr %result, align 8, !dbg !196
    #dbg_declare(ptr %result, !184, !DIExpression(), !197)
  %current = alloca ptr, align 8, !dbg !198
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !198
    #dbg_declare(ptr %current, !185, !DIExpression(), !199)
  %in_expr = alloca i64, align 8, !dbg !200
  store i64 0, ptr %in_expr, align 8, !dbg !200
    #dbg_declare(ptr %in_expr, !186, !DIExpression(), !201)
  %i = alloca i64, align 8, !dbg !202
  store i64 0, ptr %i, align 8, !dbg !202
    #dbg_declare(ptr %i, !187, !DIExpression(), !203)
  %raw1 = load ptr, ptr %raw, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %raw1 to i64, !dbg !204
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !204
  %call = call i64 @strlen(ptr %a.ptr), !dbg !204
  %len = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %len, align 8, !dbg !204
    #dbg_declare(ptr %len, !188, !DIExpression(), !205)
  br label %while.cond, !dbg !206

while.cond:                                       ; preds = %merge114, %then112, %merge65, %merge73, %merge27, %then25, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !206
  %lt = icmp slt i64 %i2, %call, !dbg !206
  %lt.i64 = zext i1 %lt to i64, !dbg !206
  %cond = trunc i64 %lt.i64 to i1, !dbg !206
  br i1 %cond, label %while.body, label %while.end, !dbg !206

while.body:                                       ; preds = %while.cond
  %raw3 = load ptr, ptr %raw, align 8, !dbg !207
  %v.i644 = ptrtoint ptr %raw3 to i64, !dbg !207
  %i5 = load i64, ptr %i, align 8, !dbg !207
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !207
  %ch = alloca i64, align 8, !dbg !207
  store i64 %chr, ptr %ch, align 8, !dbg !207
    #dbg_declare(ptr %ch, !189, !DIExpression(), !208)
  %in_expr6 = load i64, ptr %in_expr, align 8, !dbg !207
  %not.cmp = icmp eq i64 %in_expr6, 0, !dbg !207
  %not = zext i1 %not.cmp to i64, !dbg !207
  %cond7 = trunc i64 %not to i1, !dbg !207
  br i1 %cond7, label %then, label %else, !dbg !207

while.end:                                        ; preds = %while.cond
  %current144 = load ptr, ptr %current, align 8, !dbg !209
  %v.i64145 = ptrtoint ptr %current144 to i64, !dbg !209
  %a.ptr146 = inttoptr i64 %v.i64145 to ptr, !dbg !209
  %call147 = call i64 @strlen(ptr %a.ptr146), !dbg !209
  %gt148 = icmp sgt i64 %call147, 0, !dbg !209
  %gt.i64149 = zext i1 %gt148 to i64, !dbg !209
  %cond150 = trunc i64 %gt.i64149 to i1, !dbg !209
  br i1 %cond150, label %then151, label %else152, !dbg !209

then:                                             ; preds = %while.body
  %eq = icmp eq i64 %chr, 92, !dbg !207
  %eq.i64 = zext i1 %eq to i64, !dbg !207
  %and.l = trunc i64 %eq.i64 to i1, !dbg !207
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !207

else:                                             ; preds = %while.body
  br label %merge, !dbg !210

merge:                                            ; preds = %else, %post.cont107
  %ifval108 = phi i64 [ 0, %post.cont107 ], [ 0, %else ], !dbg !210
  %eq109 = icmp eq i64 %chr, 125, !dbg !210
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !210
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !210
  br i1 %cond111, label %then112, label %else113, !dbg !210

and.rhs:                                          ; preds = %then
  %i8 = load i64, ptr %i, align 8, !dbg !207
  %add = add i64 %i8, 1, !dbg !207
  %lt9 = icmp slt i64 %add, %call, !dbg !207
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !207
  %and.r = trunc i64 %lt.i6410 to i1, !dbg !207
  br label %and.merge, !dbg !207

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %lt.i6410, %and.rhs ], !dbg !207
  %cond11 = trunc i64 %and to i1, !dbg !207
  br i1 %cond11, label %then12, label %else13, !dbg !207

then12:                                           ; preds = %and.merge
  %raw15 = load ptr, ptr %raw, align 8, !dbg !211
  %v.i6416 = ptrtoint ptr %raw15 to i64, !dbg !211
  %i17 = load i64, ptr %i, align 8, !dbg !211
  %add18 = add i64 %i17, 1, !dbg !211
  %chr19 = call i64 @byte_at(i64 %v.i6416, i64 %add18), !dbg !211
  %next = alloca i64, align 8, !dbg !211
  store i64 %chr19, ptr %next, align 8, !dbg !211
    #dbg_declare(ptr %next, !190, !DIExpression(), !212)
  %eq20 = icmp eq i64 %chr19, 123, !dbg !211
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !211
  %or.l = trunc i64 %eq.i6421 to i1, !dbg !211
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !211

else13:                                           ; preds = %and.merge
  br label %merge14, !dbg !213

merge14:                                          ; preds = %else13, %post.cont58
  %ifval59 = phi i64 [ 0, %post.cont58 ], [ 0, %else13 ], !dbg !213
  %eq60 = icmp eq i64 %chr, 123, !dbg !213
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !213
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !213
  br i1 %cond62, label %then63, label %else64, !dbg !213

or.rhs:                                           ; preds = %then12
  %eq22 = icmp eq i64 %chr19, 125, !dbg !211
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !211
  br label %or.merge, !dbg !211

or.merge:                                         ; preds = %or.rhs, %then12
  %or = phi i64 [ 1, %then12 ], [ %eq.i6423, %or.rhs ], !dbg !211
  %cond24 = trunc i64 %or to i1, !dbg !211
  br i1 %cond24, label %then25, label %else26, !dbg !211

then25:                                           ; preds = %or.merge
  %current28 = load ptr, ptr %current, align 8, !dbg !214
  %v.i6429 = ptrtoint ptr %current28 to i64, !dbg !214
  %raw30 = load ptr, ptr %raw, align 8, !dbg !214
  %v.i6431 = ptrtoint ptr %raw30 to i64, !dbg !214
  %i32 = load i64, ptr %i, align 8, !dbg !214
  %add33 = add i64 %i32, 1, !dbg !214
  %i34 = load i64, ptr %i, align 8, !dbg !214
  %add35 = add i64 %i34, 2, !dbg !214
  %call36 = call ptr @slice(i64 %v.i6431, i64 %add33, i64 %add35), !dbg !214
  %r.nat = ptrtoint ptr %call36 to i64, !dbg !214
  %a.ptr37 = inttoptr i64 %v.i6429 to ptr, !dbg !214
  %a.ptr38 = inttoptr i64 %r.nat to ptr, !dbg !214
  %call39 = call ptr @vela_str_concat3(ptr %a.ptr37, ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !214
  store i64 %r.nat40, ptr %current, align 8, !dbg !214
  %i41 = load i64, ptr %i, align 8, !dbg !215
  %add42 = add i64 %i41, 2, !dbg !215
  store i64 %add42, ptr %i, align 8, !dbg !215
  br label %while.cond, !dbg !216

else26:                                           ; preds = %or.merge
  br label %merge27, !dbg !216

merge27:                                          ; preds = %else26, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else26 ], !dbg !216
  %current43 = load ptr, ptr %current, align 8, !dbg !217
  %v.i6444 = ptrtoint ptr %current43 to i64, !dbg !217
  %raw45 = load ptr, ptr %raw, align 8, !dbg !217
  %v.i6446 = ptrtoint ptr %raw45 to i64, !dbg !217
  %i47 = load i64, ptr %i, align 8, !dbg !217
  %i48 = load i64, ptr %i, align 8, !dbg !217
  %add49 = add i64 %i48, 2, !dbg !217
  %call50 = call ptr @slice(i64 %v.i6446, i64 %i47, i64 %add49), !dbg !217
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !217
  %a.ptr52 = inttoptr i64 %v.i6444 to ptr, !dbg !217
  %a.ptr53 = inttoptr i64 %r.nat51 to ptr, !dbg !217
  %call54 = call ptr @vela_str_concat3(ptr %a.ptr52, ptr %a.ptr53, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !217
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !217
  store i64 %r.nat55, ptr %current, align 8, !dbg !217
  %i56 = load i64, ptr %i, align 8, !dbg !218
  %add57 = add i64 %i56, 2, !dbg !218
  store i64 %add57, ptr %i, align 8, !dbg !218
  br label %while.cond, !dbg !213

post.cont:                                        ; No predecessors!
  br label %merge27, !dbg !216

post.cont58:                                      ; No predecessors!
  br label %merge14, !dbg !213

then63:                                           ; preds = %merge14
  %current66 = load ptr, ptr %current, align 8, !dbg !213
  %v.i6467 = ptrtoint ptr %current66 to i64, !dbg !213
  %a.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !213
  %call69 = call i64 @strlen(ptr %a.ptr68), !dbg !213
  %gt = icmp sgt i64 %call69, 0, !dbg !213
  %gt.i64 = zext i1 %gt to i64, !dbg !213
  %cond70 = trunc i64 %gt.i64 to i1, !dbg !213
  br i1 %cond70, label %then71, label %else72, !dbg !213

else64:                                           ; preds = %merge14
  br label %merge65, !dbg !219

merge65:                                          ; preds = %else64, %post.cont90
  %ifval91 = phi i64 [ 0, %post.cont90 ], [ 0, %else64 ], !dbg !219
  %current92 = load ptr, ptr %current, align 8, !dbg !220
  %v.i6493 = ptrtoint ptr %current92 to i64, !dbg !220
  %raw94 = load ptr, ptr %raw, align 8, !dbg !220
  %v.i6495 = ptrtoint ptr %raw94 to i64, !dbg !220
  %i96 = load i64, ptr %i, align 8, !dbg !220
  %i97 = load i64, ptr %i, align 8, !dbg !220
  %add98 = add i64 %i97, 1, !dbg !220
  %call99 = call ptr @slice(i64 %v.i6495, i64 %i96, i64 %add98), !dbg !220
  %r.nat100 = ptrtoint ptr %call99 to i64, !dbg !220
  %a.ptr101 = inttoptr i64 %v.i6493 to ptr, !dbg !220
  %a.ptr102 = inttoptr i64 %r.nat100 to ptr, !dbg !220
  %call103 = call ptr @vela_str_concat3(ptr %a.ptr101, ptr %a.ptr102, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !220
  %r.nat104 = ptrtoint ptr %call103 to i64, !dbg !220
  store i64 %r.nat104, ptr %current, align 8, !dbg !220
  %i105 = load i64, ptr %i, align 8, !dbg !221
  %add106 = add i64 %i105, 1, !dbg !221
  store i64 %add106, ptr %i, align 8, !dbg !221
  br label %while.cond, !dbg !210

then71:                                           ; preds = %then63
  %current74 = load ptr, ptr %current, align 8, !dbg !222
  %v.i6475 = ptrtoint ptr %current74 to i64, !dbg !222
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !222
  %call77 = call ptr @process_escape_sequences(ptr %a.ptr76), !dbg !222
  %r.nat78 = ptrtoint ptr %call77 to i64, !dbg !222
  %processed = alloca i64, align 8, !dbg !222
  store i64 %r.nat78, ptr %processed, align 8, !dbg !222
    #dbg_declare(ptr %processed, !191, !DIExpression(), !223)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !224
  %g_escape_out_len = load i64, ptr @g_escape_out_len, align 8, !dbg !224
  %a.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !224
  %a.ptr81 = inttoptr i64 %r.nat78 to ptr, !dbg !224
  %call82 = call i64 @emit_string_with_len(ptr %a.ptr80, ptr %a.ptr81, i64 %g_escape_out_len), !dbg !224
  %lit_val = alloca i64, align 8, !dbg !224
  store i64 %call82, ptr %lit_val, align 8, !dbg !224
    #dbg_declare(ptr %lit_val, !192, !DIExpression(), !225)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !226
  %result84 = load i64, ptr %result, align 8, !dbg !226
  %a.ptr85 = inttoptr i64 %ctx83 to ptr, !dbg !226
  %call86 = call i64 @interp_concat(ptr %a.ptr85, i64 %result84, i64 %call82), !dbg !226
  store i64 %call86, ptr %result, align 8, !dbg !226
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !227
  br label %merge73, !dbg !227

else72:                                           ; preds = %then63
  br label %merge73, !dbg !227

merge73:                                          ; preds = %else72, %then71
  %ifval87 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), %then71 ], [ 0, %else72 ], !dbg !227
  store i64 1, ptr %in_expr, align 8, !dbg !228
  %i88 = load i64, ptr %i, align 8, !dbg !229
  %add89 = add i64 %i88, 1, !dbg !229
  store i64 %add89, ptr %i, align 8, !dbg !229
  br label %while.cond, !dbg !219

post.cont90:                                      ; No predecessors!
  br label %merge65, !dbg !219

post.cont107:                                     ; No predecessors!
  br label %merge, !dbg !210

then112:                                          ; preds = %merge
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !230
  %current116 = load ptr, ptr %current, align 8, !dbg !230
  %v.i64117 = ptrtoint ptr %current116 to i64, !dbg !230
  %a.ptr118 = inttoptr i64 %ctx115 to ptr, !dbg !230
  %a.ptr119 = inttoptr i64 %v.i64117 to ptr, !dbg !230
  %call120 = call i64 @interp_eval_expr(ptr %a.ptr118, ptr %a.ptr119), !dbg !230
  %expr_val = alloca i64, align 8, !dbg !230
  store i64 %call120, ptr %expr_val, align 8, !dbg !230
    #dbg_declare(ptr %expr_val, !193, !DIExpression(), !231)
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !232
  %result122 = load i64, ptr %result, align 8, !dbg !232
  %a.ptr123 = inttoptr i64 %ctx121 to ptr, !dbg !232
  %call124 = call i64 @interp_concat(ptr %a.ptr123, i64 %result122, i64 %call120), !dbg !232
  store i64 %call124, ptr %result, align 8, !dbg !232
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !233
  store i64 0, ptr %in_expr, align 8, !dbg !234
  %i125 = load i64, ptr %i, align 8, !dbg !235
  %add126 = add i64 %i125, 1, !dbg !235
  store i64 %add126, ptr %i, align 8, !dbg !235
  br label %while.cond, !dbg !236

else113:                                          ; preds = %merge
  br label %merge114, !dbg !236

merge114:                                         ; preds = %else113, %post.cont127
  %ifval128 = phi i64 [ 0, %post.cont127 ], [ 0, %else113 ], !dbg !236
  %current129 = load ptr, ptr %current, align 8, !dbg !237
  %v.i64130 = ptrtoint ptr %current129 to i64, !dbg !237
  %raw131 = load ptr, ptr %raw, align 8, !dbg !237
  %v.i64132 = ptrtoint ptr %raw131 to i64, !dbg !237
  %i133 = load i64, ptr %i, align 8, !dbg !237
  %i134 = load i64, ptr %i, align 8, !dbg !237
  %add135 = add i64 %i134, 1, !dbg !237
  %call136 = call ptr @slice(i64 %v.i64132, i64 %i133, i64 %add135), !dbg !237
  %r.nat137 = ptrtoint ptr %call136 to i64, !dbg !237
  %a.ptr138 = inttoptr i64 %v.i64130 to ptr, !dbg !237
  %a.ptr139 = inttoptr i64 %r.nat137 to ptr, !dbg !237
  %call140 = call ptr @vela_str_concat3(ptr %a.ptr138, ptr %a.ptr139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !237
  %r.nat141 = ptrtoint ptr %call140 to i64, !dbg !237
  store i64 %r.nat141, ptr %current, align 8, !dbg !237
  %i142 = load i64, ptr %i, align 8, !dbg !209
  %add143 = add i64 %i142, 1, !dbg !209
  store i64 %add143, ptr %i, align 8, !dbg !209
  br label %while.cond, !dbg !209

post.cont127:                                     ; No predecessors!
  br label %merge114, !dbg !236

then151:                                          ; preds = %while.end
  %current154 = load ptr, ptr %current, align 8, !dbg !238
  %v.i64155 = ptrtoint ptr %current154 to i64, !dbg !238
  %a.ptr156 = inttoptr i64 %v.i64155 to ptr, !dbg !238
  %call157 = call ptr @process_escape_sequences(ptr %a.ptr156), !dbg !238
  %r.nat158 = ptrtoint ptr %call157 to i64, !dbg !238
  %processed159 = alloca i64, align 8, !dbg !238
  store i64 %r.nat158, ptr %processed159, align 8, !dbg !238
    #dbg_declare(ptr %processed159, !194, !DIExpression(), !239)
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !240
  %g_escape_out_len161 = load i64, ptr @g_escape_out_len, align 8, !dbg !240
  %a.ptr162 = inttoptr i64 %ctx160 to ptr, !dbg !240
  %a.ptr163 = inttoptr i64 %r.nat158 to ptr, !dbg !240
  %call164 = call i64 @emit_string_with_len(ptr %a.ptr162, ptr %a.ptr163, i64 %g_escape_out_len161), !dbg !240
  %lit_val165 = alloca i64, align 8, !dbg !240
  store i64 %call164, ptr %lit_val165, align 8, !dbg !240
    #dbg_declare(ptr %lit_val165, !195, !DIExpression(), !241)
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !242
  %result167 = load i64, ptr %result, align 8, !dbg !242
  %a.ptr168 = inttoptr i64 %ctx166 to ptr, !dbg !242
  %call169 = call i64 @interp_concat(ptr %a.ptr168, i64 %result167, i64 %call164), !dbg !242
  store i64 %call169, ptr %result, align 8, !dbg !242
  br label %merge153, !dbg !242

else152:                                          ; preds = %while.end
  br label %merge153, !dbg !242

merge153:                                         ; preds = %else152, %then151
  %ifval170 = phi i64 [ %call169, %then151 ], [ 0, %else152 ], !dbg !242
  %result171 = load i64, ptr %result, align 8, !dbg !242
  %eq172 = icmp eq i64 %result171, 0, !dbg !242
  %eq.i64173 = zext i1 %eq172 to i64, !dbg !242
  %cond174 = trunc i64 %eq.i64173 to i1, !dbg !242
  br i1 %cond174, label %then175, label %else176, !dbg !242

then175:                                          ; preds = %merge153
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !243
  %a.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !243
  %call180 = call i64 @emit_raw_string(ptr %a.ptr179, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !243
  ret i64 %call180, !dbg !243

else176:                                          ; preds = %merge153
  br label %merge177, !dbg !243

merge177:                                         ; preds = %else176
  %result181 = load i64, ptr %result, align 8, !dbg !244
  ret i64 %result181, !dbg !244
}

define ptr @process_escape_sequences(ptr %0) !dbg !160 {
entry:
  %s = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %s, align 8, !dbg !245
  %s1 = load ptr, ptr %s, align 8, !dbg !247
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !247
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !247
  %call = call i64 @strlen(ptr %a.ptr), !dbg !247
  %len = alloca i64, align 8, !dbg !247
  store i64 %call, ptr %len, align 8, !dbg !247
    #dbg_declare(ptr %len, !162, !DIExpression(), !248)
  %eq = icmp eq i64 %call, 0, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond, label %then, label %else, !dbg !247

then:                                             ; preds = %entry
  store i64 0, ptr @g_escape_out_len, align 8, !dbg !249
  %s2 = load ptr, ptr %s, align 8, !dbg !250
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !250
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !250
  ret ptr %ret.ptr, !dbg !250

else:                                             ; preds = %entry
  br label %merge, !dbg !250

merge:                                            ; preds = %else
  %out_len = alloca i64, align 8, !dbg !251
  store i64 0, ptr %out_len, align 8, !dbg !251
    #dbg_declare(ptr %out_len, !163, !DIExpression(), !252)
  %i = alloca i64, align 8, !dbg !253
  store i64 0, ptr %i, align 8, !dbg !253
    #dbg_declare(ptr %i, !164, !DIExpression(), !254)
  %changed = alloca i64, align 8, !dbg !255
  store i64 0, ptr %changed, align 8, !dbg !255
    #dbg_declare(ptr %changed, !165, !DIExpression(), !256)
  br label %while.cond, !dbg !257

while.cond:                                       ; preds = %merge19, %then67, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !257
  %lt = icmp slt i64 %i4, %call, !dbg !257
  %lt.i64 = zext i1 %lt to i64, !dbg !257
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !257
  br i1 %cond5, label %while.body, label %while.end, !dbg !257

while.body:                                       ; preds = %while.cond
  %s6 = load ptr, ptr %s, align 8, !dbg !258
  %v.i647 = ptrtoint ptr %s6 to i64, !dbg !258
  %i8 = load i64, ptr %i, align 8, !dbg !258
  %a.ptr9 = inttoptr i64 %v.i647 to ptr, !dbg !258
  %call10 = call i64 @byte_at(ptr %a.ptr9, i64 %i8), !dbg !258
  %ch = alloca i64, align 8, !dbg !258
  store i64 %call10, ptr %ch, align 8, !dbg !258
    #dbg_declare(ptr %ch, !166, !DIExpression(), !259)
  %eq11 = icmp eq i64 %call10, 92, !dbg !258
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !258
  %and.l = trunc i64 %eq.i6412 to i1, !dbg !258
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !258

while.end:                                        ; preds = %while.cond
  %changed79 = load i64, ptr %changed, align 8, !dbg !260
  %not.cmp = icmp eq i64 %changed79, 0, !dbg !260
  %not = zext i1 %not.cmp to i64, !dbg !260
  %cond80 = trunc i64 %not to i1, !dbg !260
  br i1 %cond80, label %then81, label %else82, !dbg !260

and.rhs:                                          ; preds = %while.body
  %i13 = load i64, ptr %i, align 8, !dbg !258
  %add = add i64 %i13, 1, !dbg !258
  %lt14 = icmp slt i64 %add, %call, !dbg !258
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !258
  %and.r = trunc i64 %lt.i6415 to i1, !dbg !258
  br label %and.merge, !dbg !258

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i6415, %and.rhs ], !dbg !258
  %cond16 = trunc i64 %and to i1, !dbg !258
  br i1 %cond16, label %then17, label %else18, !dbg !258

then17:                                           ; preds = %and.merge
  %s20 = load ptr, ptr %s, align 8, !dbg !261
  %v.i6421 = ptrtoint ptr %s20 to i64, !dbg !261
  %i22 = load i64, ptr %i, align 8, !dbg !261
  %add23 = add i64 %i22, 1, !dbg !261
  %a.ptr24 = inttoptr i64 %v.i6421 to ptr, !dbg !261
  %call25 = call i64 @byte_at(ptr %a.ptr24, i64 %add23), !dbg !261
  %next = alloca i64, align 8, !dbg !261
  store i64 %call25, ptr %next, align 8, !dbg !261
    #dbg_declare(ptr %next, !167, !DIExpression(), !262)
  %eq26 = icmp eq i64 %call25, 110, !dbg !261
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !261
  %or.l = trunc i64 %eq.i6427 to i1, !dbg !261
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !261

else18:                                           ; preds = %and.merge
  br label %merge19, !dbg !263

merge19:                                          ; preds = %else18, %merge69
  %ifval74 = phi i64 [ %ifval, %merge69 ], [ 0, %else18 ], !dbg !263
  %out_len75 = load i64, ptr %out_len, align 8, !dbg !264
  %add76 = add i64 %out_len75, 1, !dbg !264
  store i64 %add76, ptr %out_len, align 8, !dbg !264
  %i77 = load i64, ptr %i, align 8, !dbg !260
  %add78 = add i64 %i77, 1, !dbg !260
  store i64 %add78, ptr %i, align 8, !dbg !260
  br label %while.cond, !dbg !260

or.rhs:                                           ; preds = %then17
  %eq28 = icmp eq i64 %call25, 116, !dbg !261
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !261
  br label %or.merge, !dbg !261

or.merge:                                         ; preds = %or.rhs, %then17
  %or = phi i64 [ 1, %then17 ], [ %eq.i6429, %or.rhs ], !dbg !261
  %or.l30 = trunc i64 %or to i1, !dbg !261
  br i1 %or.l30, label %or.merge32, label %or.rhs31, !dbg !261

or.rhs31:                                         ; preds = %or.merge
  %eq33 = icmp eq i64 %call25, 114, !dbg !261
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !261
  br label %or.merge32, !dbg !261

or.merge32:                                       ; preds = %or.rhs31, %or.merge
  %or35 = phi i64 [ 1, %or.merge ], [ %eq.i6434, %or.rhs31 ], !dbg !261
  %or.l36 = trunc i64 %or35 to i1, !dbg !261
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !261

or.rhs37:                                         ; preds = %or.merge32
  %eq39 = icmp eq i64 %call25, 92, !dbg !261
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !261
  br label %or.merge38, !dbg !261

or.merge38:                                       ; preds = %or.rhs37, %or.merge32
  %or41 = phi i64 [ 1, %or.merge32 ], [ %eq.i6440, %or.rhs37 ], !dbg !261
  %or.l42 = trunc i64 %or41 to i1, !dbg !261
  br i1 %or.l42, label %or.merge44, label %or.rhs43, !dbg !261

or.rhs43:                                         ; preds = %or.merge38
  %eq45 = icmp eq i64 %call25, 34, !dbg !261
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !261
  br label %or.merge44, !dbg !261

or.merge44:                                       ; preds = %or.rhs43, %or.merge38
  %or47 = phi i64 [ 1, %or.merge38 ], [ %eq.i6446, %or.rhs43 ], !dbg !261
  %or.l48 = trunc i64 %or47 to i1, !dbg !261
  br i1 %or.l48, label %or.merge50, label %or.rhs49, !dbg !261

or.rhs49:                                         ; preds = %or.merge44
  %eq51 = icmp eq i64 %call25, 48, !dbg !261
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !261
  br label %or.merge50, !dbg !261

or.merge50:                                       ; preds = %or.rhs49, %or.merge44
  %or53 = phi i64 [ 1, %or.merge44 ], [ %eq.i6452, %or.rhs49 ], !dbg !261
  %or.l54 = trunc i64 %or53 to i1, !dbg !261
  br i1 %or.l54, label %or.merge56, label %or.rhs55, !dbg !261

or.rhs55:                                         ; preds = %or.merge50
  %eq57 = icmp eq i64 %call25, 123, !dbg !261
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !261
  br label %or.merge56, !dbg !261

or.merge56:                                       ; preds = %or.rhs55, %or.merge50
  %or59 = phi i64 [ 1, %or.merge50 ], [ %eq.i6458, %or.rhs55 ], !dbg !261
  %or.l60 = trunc i64 %or59 to i1, !dbg !261
  br i1 %or.l60, label %or.merge62, label %or.rhs61, !dbg !261

or.rhs61:                                         ; preds = %or.merge56
  %eq63 = icmp eq i64 %call25, 125, !dbg !261
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !261
  br label %or.merge62, !dbg !261

or.merge62:                                       ; preds = %or.rhs61, %or.merge56
  %or65 = phi i64 [ 1, %or.merge56 ], [ %eq.i6464, %or.rhs61 ], !dbg !261
  %cond66 = trunc i64 %or65 to i1, !dbg !261
  br i1 %cond66, label %then67, label %else68, !dbg !261

then67:                                           ; preds = %or.merge62
  %out_len70 = load i64, ptr %out_len, align 8, !dbg !265
  %add71 = add i64 %out_len70, 1, !dbg !265
  store i64 %add71, ptr %out_len, align 8, !dbg !265
  %i72 = load i64, ptr %i, align 8, !dbg !266
  %add73 = add i64 %i72, 2, !dbg !266
  store i64 %add73, ptr %i, align 8, !dbg !266
  store i64 1, ptr %changed, align 8, !dbg !267
  br label %while.cond, !dbg !263

else68:                                           ; preds = %or.merge62
  br label %merge69, !dbg !263

merge69:                                          ; preds = %else68, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else68 ], !dbg !263
  br label %merge19, !dbg !263

post.cont:                                        ; No predecessors!
  br label %merge69, !dbg !263

then81:                                           ; preds = %while.end
  store i64 %call, ptr @g_escape_out_len, align 8, !dbg !268
  %s84 = load ptr, ptr %s, align 8, !dbg !269
  %v.i6485 = ptrtoint ptr %s84 to i64, !dbg !269
  %ret.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !269
  ret ptr %ret.ptr86, !dbg !269

else82:                                           ; preds = %while.end
  br label %merge83, !dbg !269

merge83:                                          ; preds = %else82
  %out_len87 = load i64, ptr %out_len, align 8, !dbg !270
  %add88 = add i64 %out_len87, 1, !dbg !270
  %call89 = call ptr @__vela_page_alloc(i64 %add88), !dbg !270
  %r.nat = ptrtoint ptr %call89 to i64, !dbg !270
  %buf = alloca i64, align 8, !dbg !270
  store i64 %r.nat, ptr %buf, align 8, !dbg !270
    #dbg_declare(ptr %buf, !168, !DIExpression(), !271)
  %eq90 = icmp eq i64 %r.nat, 0, !dbg !270
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !270
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !270
  br i1 %cond92, label %then93, label %else94, !dbg !270

then93:                                           ; preds = %merge83
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !270
  store i64 %call, ptr @g_escape_out_len, align 8, !dbg !272
  %s96 = load ptr, ptr %s, align 8, !dbg !273
  %v.i6497 = ptrtoint ptr %s96 to i64, !dbg !273
  %ret.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !273
  ret ptr %ret.ptr98, !dbg !273

else94:                                           ; preds = %merge83
  br label %merge95, !dbg !273

merge95:                                          ; preds = %else94
  store i64 0, ptr %i, align 8, !dbg !274
  %out_idx = alloca i64, align 8, !dbg !275
  store i64 0, ptr %out_idx, align 8, !dbg !275
    #dbg_declare(ptr %out_idx, !169, !DIExpression(), !276)
  br label %while.cond99, !dbg !277

while.cond99:                                     ; preds = %merge126, %then223, %then188, %then171, %then154, %then137, %merge95
  %i102 = load i64, ptr %i, align 8, !dbg !277
  %lt103 = icmp slt i64 %i102, %call, !dbg !277
  %lt.i64104 = zext i1 %lt103 to i64, !dbg !277
  %cond105 = trunc i64 %lt.i64104 to i1, !dbg !277
  br i1 %cond105, label %while.body100, label %while.end101, !dbg !277

while.body100:                                    ; preds = %while.cond99
  %s106 = load ptr, ptr %s, align 8, !dbg !278
  %v.i64107 = ptrtoint ptr %s106 to i64, !dbg !278
  %i108 = load i64, ptr %i, align 8, !dbg !278
  %a.ptr109 = inttoptr i64 %v.i64107 to ptr, !dbg !278
  %call110 = call i64 @byte_at(ptr %a.ptr109, i64 %i108), !dbg !278
  %ch111 = alloca i64, align 8, !dbg !278
  store i64 %call110, ptr %ch111, align 8, !dbg !278
    #dbg_declare(ptr %ch111, !170, !DIExpression(), !279)
  %eq112 = icmp eq i64 %call110, 92, !dbg !278
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !278
  %and.l114 = trunc i64 %eq.i64113 to i1, !dbg !278
  br i1 %and.l114, label %and.rhs115, label %and.merge116, !dbg !278

while.end101:                                     ; preds = %while.cond99
  %out_len247 = load i64, ptr %out_len, align 8, !dbg !280
  %add248 = add i64 %r.nat, %out_len247, !dbg !280
  %a.ptr249 = inttoptr i64 %add248 to ptr, !dbg !280
  %call250 = call ptr @memset(ptr %a.ptr249, i64 0, i64 1), !dbg !280
  %r.nat251 = ptrtoint ptr %call250 to i64, !dbg !280
  %out_len252 = load i64, ptr %out_len, align 8, !dbg !281
  store i64 %out_len252, ptr @g_escape_out_len, align 8, !dbg !281
  %out_len253 = load i64, ptr %out_len, align 8, !dbg !159
  %a.ptr254 = inttoptr i64 %r.nat to ptr, !dbg !159
  %call255 = call ptr @__vela_string_from_ptr_len(ptr %a.ptr254, i64 %out_len253), !dbg !159
  %r.nat256 = ptrtoint ptr %call255 to i64, !dbg !159
  %ret.ptr257 = inttoptr i64 %r.nat256 to ptr, !dbg !159
  ret ptr %ret.ptr257, !dbg !159

and.rhs115:                                       ; preds = %while.body100
  %i117 = load i64, ptr %i, align 8, !dbg !278
  %add118 = add i64 %i117, 1, !dbg !278
  %lt119 = icmp slt i64 %add118, %call, !dbg !278
  %lt.i64120 = zext i1 %lt119 to i64, !dbg !278
  %and.r121 = trunc i64 %lt.i64120 to i1, !dbg !278
  br label %and.merge116, !dbg !278

and.merge116:                                     ; preds = %and.rhs115, %while.body100
  %and122 = phi i64 [ 0, %while.body100 ], [ %lt.i64120, %and.rhs115 ], !dbg !278
  %cond123 = trunc i64 %and122 to i1, !dbg !278
  br i1 %cond123, label %then124, label %else125, !dbg !278

then124:                                          ; preds = %and.merge116
  %s127 = load ptr, ptr %s, align 8, !dbg !282
  %v.i64128 = ptrtoint ptr %s127 to i64, !dbg !282
  %i129 = load i64, ptr %i, align 8, !dbg !282
  %add130 = add i64 %i129, 1, !dbg !282
  %a.ptr131 = inttoptr i64 %v.i64128 to ptr, !dbg !282
  %call132 = call i64 @byte_at(ptr %a.ptr131, i64 %add130), !dbg !282
  %next133 = alloca i64, align 8, !dbg !282
  store i64 %call132, ptr %next133, align 8, !dbg !282
    #dbg_declare(ptr %next133, !171, !DIExpression(), !283)
  %eq134 = icmp eq i64 %call132, 110, !dbg !282
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !282
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !282
  br i1 %cond136, label %then137, label %else138, !dbg !282

else125:                                          ; preds = %and.merge116
  br label %merge126, !dbg !284

merge126:                                         ; preds = %else125, %merge225
  %ifval237 = phi i64 [ %ifval236, %merge225 ], [ 0, %else125 ], !dbg !284
  %out_idx238 = load i64, ptr %out_idx, align 8, !dbg !284
  %add239 = add i64 %r.nat, %out_idx238, !dbg !284
  %a.ptr240 = inttoptr i64 %add239 to ptr, !dbg !284
  %call241 = call ptr @memset(ptr %a.ptr240, i64 %call110, i64 1), !dbg !284
  %r.nat242 = ptrtoint ptr %call241 to i64, !dbg !284
  %out_idx243 = load i64, ptr %out_idx, align 8, !dbg !285
  %add244 = add i64 %out_idx243, 1, !dbg !285
  store i64 %add244, ptr %out_idx, align 8, !dbg !285
  %i245 = load i64, ptr %i, align 8, !dbg !280
  %add246 = add i64 %i245, 1, !dbg !280
  store i64 %add246, ptr %i, align 8, !dbg !280
  br label %while.cond99, !dbg !280

then137:                                          ; preds = %then124
  %out_idx140 = load i64, ptr %out_idx, align 8, !dbg !282
  %add141 = add i64 %r.nat, %out_idx140, !dbg !282
  %a.ptr142 = inttoptr i64 %add141 to ptr, !dbg !282
  %call143 = call ptr @memset(ptr %a.ptr142, i64 10, i64 1), !dbg !282
  %r.nat144 = ptrtoint ptr %call143 to i64, !dbg !282
  %out_idx145 = load i64, ptr %out_idx, align 8, !dbg !286
  %add146 = add i64 %out_idx145, 1, !dbg !286
  store i64 %add146, ptr %out_idx, align 8, !dbg !286
  %i147 = load i64, ptr %i, align 8, !dbg !287
  %add148 = add i64 %i147, 2, !dbg !287
  store i64 %add148, ptr %i, align 8, !dbg !287
  br label %while.cond99, !dbg !288

else138:                                          ; preds = %then124
  br label %merge139, !dbg !288

merge139:                                         ; preds = %else138, %post.cont149
  %ifval150 = phi i64 [ 0, %post.cont149 ], [ 0, %else138 ], !dbg !288
  %eq151 = icmp eq i64 %call132, 116, !dbg !288
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !288
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !288
  br i1 %cond153, label %then154, label %else155, !dbg !288

post.cont149:                                     ; No predecessors!
  br label %merge139, !dbg !288

then154:                                          ; preds = %merge139
  %out_idx157 = load i64, ptr %out_idx, align 8, !dbg !288
  %add158 = add i64 %r.nat, %out_idx157, !dbg !288
  %a.ptr159 = inttoptr i64 %add158 to ptr, !dbg !288
  %call160 = call ptr @memset(ptr %a.ptr159, i64 9, i64 1), !dbg !288
  %r.nat161 = ptrtoint ptr %call160 to i64, !dbg !288
  %out_idx162 = load i64, ptr %out_idx, align 8, !dbg !289
  %add163 = add i64 %out_idx162, 1, !dbg !289
  store i64 %add163, ptr %out_idx, align 8, !dbg !289
  %i164 = load i64, ptr %i, align 8, !dbg !290
  %add165 = add i64 %i164, 2, !dbg !290
  store i64 %add165, ptr %i, align 8, !dbg !290
  br label %while.cond99, !dbg !291

else155:                                          ; preds = %merge139
  br label %merge156, !dbg !291

merge156:                                         ; preds = %else155, %post.cont166
  %ifval167 = phi i64 [ 0, %post.cont166 ], [ 0, %else155 ], !dbg !291
  %eq168 = icmp eq i64 %call132, 114, !dbg !291
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !291
  %cond170 = trunc i64 %eq.i64169 to i1, !dbg !291
  br i1 %cond170, label %then171, label %else172, !dbg !291

post.cont166:                                     ; No predecessors!
  br label %merge156, !dbg !291

then171:                                          ; preds = %merge156
  %out_idx174 = load i64, ptr %out_idx, align 8, !dbg !291
  %add175 = add i64 %r.nat, %out_idx174, !dbg !291
  %a.ptr176 = inttoptr i64 %add175 to ptr, !dbg !291
  %call177 = call ptr @memset(ptr %a.ptr176, i64 13, i64 1), !dbg !291
  %r.nat178 = ptrtoint ptr %call177 to i64, !dbg !291
  %out_idx179 = load i64, ptr %out_idx, align 8, !dbg !292
  %add180 = add i64 %out_idx179, 1, !dbg !292
  store i64 %add180, ptr %out_idx, align 8, !dbg !292
  %i181 = load i64, ptr %i, align 8, !dbg !293
  %add182 = add i64 %i181, 2, !dbg !293
  store i64 %add182, ptr %i, align 8, !dbg !293
  br label %while.cond99, !dbg !294

else172:                                          ; preds = %merge156
  br label %merge173, !dbg !294

merge173:                                         ; preds = %else172, %post.cont183
  %ifval184 = phi i64 [ 0, %post.cont183 ], [ 0, %else172 ], !dbg !294
  %eq185 = icmp eq i64 %call132, 48, !dbg !294
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !294
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !294
  br i1 %cond187, label %then188, label %else189, !dbg !294

post.cont183:                                     ; No predecessors!
  br label %merge173, !dbg !294

then188:                                          ; preds = %merge173
  %out_idx191 = load i64, ptr %out_idx, align 8, !dbg !294
  %add192 = add i64 %r.nat, %out_idx191, !dbg !294
  %a.ptr193 = inttoptr i64 %add192 to ptr, !dbg !294
  %call194 = call ptr @memset(ptr %a.ptr193, i64 0, i64 1), !dbg !294
  %r.nat195 = ptrtoint ptr %call194 to i64, !dbg !294
  %out_idx196 = load i64, ptr %out_idx, align 8, !dbg !295
  %add197 = add i64 %out_idx196, 1, !dbg !295
  store i64 %add197, ptr %out_idx, align 8, !dbg !295
  %i198 = load i64, ptr %i, align 8, !dbg !296
  %add199 = add i64 %i198, 2, !dbg !296
  store i64 %add199, ptr %i, align 8, !dbg !296
  br label %while.cond99, !dbg !297

else189:                                          ; preds = %merge173
  br label %merge190, !dbg !297

merge190:                                         ; preds = %else189, %post.cont200
  %ifval201 = phi i64 [ 0, %post.cont200 ], [ 0, %else189 ], !dbg !297
  %eq202 = icmp eq i64 %call132, 92, !dbg !297
  %eq.i64203 = zext i1 %eq202 to i64, !dbg !297
  %or.l204 = trunc i64 %eq.i64203 to i1, !dbg !297
  br i1 %or.l204, label %or.merge206, label %or.rhs205, !dbg !297

post.cont200:                                     ; No predecessors!
  br label %merge190, !dbg !297

or.rhs205:                                        ; preds = %merge190
  %eq207 = icmp eq i64 %call132, 34, !dbg !297
  %eq.i64208 = zext i1 %eq207 to i64, !dbg !297
  br label %or.merge206, !dbg !297

or.merge206:                                      ; preds = %or.rhs205, %merge190
  %or209 = phi i64 [ 1, %merge190 ], [ %eq.i64208, %or.rhs205 ], !dbg !297
  %or.l210 = trunc i64 %or209 to i1, !dbg !297
  br i1 %or.l210, label %or.merge212, label %or.rhs211, !dbg !297

or.rhs211:                                        ; preds = %or.merge206
  %eq213 = icmp eq i64 %call132, 123, !dbg !297
  %eq.i64214 = zext i1 %eq213 to i64, !dbg !297
  br label %or.merge212, !dbg !297

or.merge212:                                      ; preds = %or.rhs211, %or.merge206
  %or215 = phi i64 [ 1, %or.merge206 ], [ %eq.i64214, %or.rhs211 ], !dbg !297
  %or.l216 = trunc i64 %or215 to i1, !dbg !297
  br i1 %or.l216, label %or.merge218, label %or.rhs217, !dbg !297

or.rhs217:                                        ; preds = %or.merge212
  %eq219 = icmp eq i64 %call132, 125, !dbg !297
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !297
  br label %or.merge218, !dbg !297

or.merge218:                                      ; preds = %or.rhs217, %or.merge212
  %or221 = phi i64 [ 1, %or.merge212 ], [ %eq.i64220, %or.rhs217 ], !dbg !297
  %cond222 = trunc i64 %or221 to i1, !dbg !297
  br i1 %cond222, label %then223, label %else224, !dbg !297

then223:                                          ; preds = %or.merge218
  %out_idx226 = load i64, ptr %out_idx, align 8, !dbg !297
  %add227 = add i64 %r.nat, %out_idx226, !dbg !297
  %a.ptr228 = inttoptr i64 %add227 to ptr, !dbg !297
  %call229 = call ptr @memset(ptr %a.ptr228, i64 %call132, i64 1), !dbg !297
  %r.nat230 = ptrtoint ptr %call229 to i64, !dbg !297
  %out_idx231 = load i64, ptr %out_idx, align 8, !dbg !298
  %add232 = add i64 %out_idx231, 1, !dbg !298
  store i64 %add232, ptr %out_idx, align 8, !dbg !298
  %i233 = load i64, ptr %i, align 8, !dbg !299
  %add234 = add i64 %i233, 2, !dbg !299
  store i64 %add234, ptr %i, align 8, !dbg !299
  br label %while.cond99, !dbg !284

else224:                                          ; preds = %or.merge218
  br label %merge225, !dbg !284

merge225:                                         ; preds = %else224, %post.cont235
  %ifval236 = phi i64 [ 0, %post.cont235 ], [ 0, %else224 ], !dbg !284
  br label %merge126, !dbg !284

post.cont235:                                     ; No predecessors!
  br label %merge225, !dbg !284
}

define i64 @emit_string_with_len(ptr %0, ptr %1, i64 %2) !dbg !246 {
entry:
  %ctx = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %ctx, align 8, !dbg !154
  %s = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %s, align 8, !dbg !154
  %len = alloca i64, align 8, !dbg !154
  store i64 %2, ptr %len, align 8, !dbg !154
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !245
  %fget = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr), !dbg !245
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !245
  %fget4 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr3), !dbg !245
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !245
  %fget7 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr6), !dbg !245
  %s8 = load ptr, ptr %s, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %s8 to i64, !dbg !245
  %len9 = load i64, ptr %len, align 8, !dbg !245
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !245
  %a.ptr = inttoptr i64 %ctx10 to ptr, !dbg !245
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !245
  %a.ptr11 = inttoptr i64 %v.i64 to ptr, !dbg !245
  %call12 = call i64 @vela_make_lps_global_sized(i64 %fget, i64 %fget4, i64 %fget7, ptr %a.ptr11, i64 %len9, i64 %call), !dbg !245
  ret i64 %call12, !dbg !245
}

declare ptr @slice(ptr, i64, i64)

define i64 @interp_concat(ptr %0, i64 %1, i64 %2) !dbg !300 {
entry:
  %ctx = alloca ptr, align 8, !dbg !244
  store ptr %0, ptr %ctx, align 8, !dbg !244
  %a = alloca i64, align 8, !dbg !244
  store i64 %1, ptr %a, align 8, !dbg !244
  %b = alloca i64, align 8, !dbg !244
  store i64 %2, ptr %b, align 8, !dbg !244
  %a1 = load i64, ptr %a, align 8, !dbg !244
  %eq = icmp eq i64 %a1, 0, !dbg !244
  %eq.i64 = zext i1 %eq to i64, !dbg !244
  %cond = trunc i64 %eq.i64 to i1, !dbg !244
  br i1 %cond, label %then, label %else, !dbg !244

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !308
  ret i64 %b2, !dbg !308

else:                                             ; preds = %entry
  br label %merge, !dbg !308

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !309
  %call = call i64 @get_or_declare_fn(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 2), !dbg !309
  %fn_val = alloca i64, align 8, !dbg !309
  store i64 %call, ptr %fn_val, align 8, !dbg !309
    #dbg_declare(ptr %fn_val, !302, !DIExpression(), !310)
  %args = alloca i64, align 8, !dbg !311
  %call4 = call i64 @List.new(), !dbg !311
  store i64 %call4, ptr %args, align 8, !dbg !311
    #dbg_declare(ptr %args, !303, !DIExpression(), !312)
  %args5 = load i64, ptr %args, align 8, !dbg !311
  %a6 = load i64, ptr %a, align 8, !dbg !311
  %call7 = call i64 @List.push(i64 %args5, i64 %a6), !dbg !311
  %args8 = load i64, ptr %args, align 8, !dbg !311
  %b9 = load i64, ptr %b, align 8, !dbg !311
  %call10 = call i64 @List.push(i64 %args8, i64 %b9), !dbg !311
  %call11 = call i64 @abi_is_typed(), !dbg !311
  %ne = icmp ne i64 %call11, 0, !dbg !311
  %ne.i64 = zext i1 %ne to i64, !dbg !311
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !311
  br i1 %cond12, label %then13, label %else14, !dbg !311

then13:                                           ; preds = %merge
  %param_types = alloca i64, align 8, !dbg !313
  %call16 = call i64 @List.new(), !dbg !313
  store i64 %call16, ptr %param_types, align 8, !dbg !313
    #dbg_declare(ptr %param_types, !304, !DIExpression(), !314)
  %param_types17 = load i64, ptr %param_types, align 8, !dbg !313
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !313
  %xm.ptr = inttoptr i64 %ctx18 to ptr, !dbg !313
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !313
  %call19 = call i64 @List.push(i64 %param_types17, i64 %fget), !dbg !313
  %param_types20 = load i64, ptr %param_types, align 8, !dbg !313
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !313
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !313
  %fget23 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr22), !dbg !313
  %call24 = call i64 @List.push(i64 %param_types20, i64 %fget23), !dbg !313
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !315
  %fget27 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr26), !dbg !315
  %param_types28 = load i64, ptr %param_types, align 8, !dbg !315
  %call29 = call i64 @vela_make_fn_type_typed(i64 %fget27, i64 %param_types28, i64 0), !dbg !315
  %fn_ty = alloca i64, align 8, !dbg !315
  store i64 %call29, ptr %fn_ty, align 8, !dbg !315
    #dbg_declare(ptr %fn_ty, !305, !DIExpression(), !316)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !317
  %fget32 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr31), !dbg !317
  %args33 = load i64, ptr %args, align 8, !dbg !317
  %call34 = call i64 @vela_build_call(i64 %fget32, i64 %call29, i64 %call, i64 %args33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !317
  %raw = alloca i64, align 8, !dbg !317
  store i64 %call34, ptr %raw, align 8, !dbg !317
    #dbg_declare(ptr %raw, !306, !DIExpression(), !318)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !319
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !319
  %fget37 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr36), !dbg !319
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !319
  %a.ptr = inttoptr i64 %ctx38 to ptr, !dbg !319
  %call39 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !319
  %call40 = call i64 @LLVMBuildPtrToInt(i64 %fget37, i64 %call34, i64 %call39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !319
  ret i64 %call40, !dbg !319

else14:                                           ; preds = %merge
  br label %merge15, !dbg !319

merge15:                                          ; preds = %else14
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !320
  %a.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !320
  %call43 = call i64 @codegen_target_ty_size(ptr %a.ptr42), !dbg !320
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !320
  %a.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !320
  %call46 = call i64 @codegen_target_ty_size(ptr %a.ptr45), !dbg !320
  %call47 = call i64 @vela_make_fn_type_i64(i64 %call43, i64 %call46, i64 2, i64 0), !dbg !320
  %fn_ty48 = alloca i64, align 8, !dbg !320
  store i64 %call47, ptr %fn_ty48, align 8, !dbg !320
    #dbg_declare(ptr %fn_ty48, !307, !DIExpression(), !321)
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !322
  %fget51 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr50), !dbg !322
  %args52 = load i64, ptr %args, align 8, !dbg !322
  %call53 = call i64 @vela_build_call(i64 %fget51, i64 %call47, i64 %call, i64 %args52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !322
  ret i64 %call53, !dbg !322
}

define internal i64 @interp_eval_expr(ptr %0, ptr %1) !dbg !323 {
entry:
  %ctx = alloca ptr, align 8, !dbg !322
  store ptr %0, ptr %ctx, align 8, !dbg !322
  %expr_text = alloca ptr, align 8, !dbg !322
  store ptr %1, ptr %expr_text, align 8, !dbg !322
  %expr_text1 = load ptr, ptr %expr_text, align 8, !dbg !322
  %v.i64 = ptrtoint ptr %expr_text1 to i64, !dbg !322
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !322
  %call = call i1 @interp_has_paren(ptr %a.ptr), !dbg !322
  %p.nat = zext i1 %call to i64, !dbg !322
  %cond = trunc i64 %p.nat to i1, !dbg !322
  br i1 %cond, label %then, label %else, !dbg !322

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !332
  %expr_text3 = load ptr, ptr %expr_text, align 8, !dbg !332
  %v.i644 = ptrtoint ptr %expr_text3 to i64, !dbg !332
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !332
  %call6 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !332
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !332
  %a.ptr7 = inttoptr i64 %ctx2 to ptr, !dbg !332
  %a.ptr8 = inttoptr i64 %r.nat to ptr, !dbg !332
  %call9 = call i64 @emit_raw_string(ptr %a.ptr7, ptr %a.ptr8), !dbg !332
  ret i64 %call9, !dbg !332

else:                                             ; preds = %entry
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  %expr_text10 = load ptr, ptr %expr_text, align 8, !dbg !333
  %v.i6411 = ptrtoint ptr %expr_text10 to i64, !dbg !333
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !333
  %call13 = call i64 @interp_find_dot(ptr %a.ptr12), !dbg !333
  %dot_pos = alloca i64, align 8, !dbg !333
  store i64 %call13, ptr %dot_pos, align 8, !dbg !333
    #dbg_declare(ptr %dot_pos, !325, !DIExpression(), !334)
  %gt = icmp sgt i64 %call13, 0, !dbg !333
  %gt.i64 = zext i1 %gt to i64, !dbg !333
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !333
  br i1 %cond14, label %then15, label %else16, !dbg !333

then15:                                           ; preds = %merge
  %expr_text18 = load ptr, ptr %expr_text, align 8, !dbg !335
  %v.i6419 = ptrtoint ptr %expr_text18 to i64, !dbg !335
  %call20 = call ptr @slice(i64 %v.i6419, i64 0, i64 %call13), !dbg !335
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !335
  %var_name = alloca i64, align 8, !dbg !335
  store i64 %r.nat21, ptr %var_name, align 8, !dbg !335
    #dbg_declare(ptr %var_name, !326, !DIExpression(), !336)
  %expr_text22 = load ptr, ptr %expr_text, align 8, !dbg !337
  %v.i6423 = ptrtoint ptr %expr_text22 to i64, !dbg !337
  %add = add i64 %call13, 1, !dbg !337
  %expr_text24 = load ptr, ptr %expr_text, align 8, !dbg !337
  %v.i6425 = ptrtoint ptr %expr_text24 to i64, !dbg !337
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !337
  %call27 = call i64 @strlen(ptr %a.ptr26), !dbg !337
  %call28 = call ptr @slice(i64 %v.i6423, i64 %add, i64 %call27), !dbg !337
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !337
  %field_name = alloca i64, align 8, !dbg !337
  store i64 %r.nat29, ptr %field_name, align 8, !dbg !337
    #dbg_declare(ptr %field_name, !327, !DIExpression(), !338)
  %a.ptr30 = inttoptr i64 %r.nat29 to ptr, !dbg !337
  %call31 = call i64 @interp_find_dot(ptr %a.ptr30), !dbg !337
  %gt32 = icmp sgt i64 %call31, 0, !dbg !337
  %gt.i6433 = zext i1 %gt32 to i64, !dbg !337
  %cond34 = trunc i64 %gt.i6433 to i1, !dbg !337
  br i1 %cond34, label %then35, label %else36, !dbg !337

else16:                                           ; preds = %merge
  br label %merge17, !dbg !339

merge17:                                          ; preds = %else16
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !340
  %expr_text53 = load ptr, ptr %expr_text, align 8, !dbg !340
  %v.i6454 = ptrtoint ptr %expr_text53 to i64, !dbg !340
  %call55 = call i64 @CodegenCtx.lookup_sym(i64 %ctx52, i64 %v.i6454), !dbg !340
  %val = alloca i64, align 8, !dbg !340
  store i64 %call55, ptr %val, align 8, !dbg !340
    #dbg_declare(ptr %val, !328, !DIExpression(), !341)
  %ne = icmp ne i64 %call55, 0, !dbg !340
  %ne.i64 = zext i1 %ne to i64, !dbg !340
  %cond56 = trunc i64 %ne.i64 to i1, !dbg !340
  br i1 %cond56, label %then57, label %else58, !dbg !340

then35:                                           ; preds = %then15
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !342
  %expr_text39 = load ptr, ptr %expr_text, align 8, !dbg !342
  %v.i6440 = ptrtoint ptr %expr_text39 to i64, !dbg !342
  %a.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !342
  %call42 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !342
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !342
  %a.ptr44 = inttoptr i64 %ctx38 to ptr, !dbg !342
  %a.ptr45 = inttoptr i64 %r.nat43 to ptr, !dbg !342
  %call46 = call i64 @emit_raw_string(ptr %a.ptr44, ptr %a.ptr45), !dbg !342
  ret i64 %call46, !dbg !342

else36:                                           ; preds = %then15
  br label %merge37, !dbg !342

merge37:                                          ; preds = %else36
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !339
  %a.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !339
  %a.ptr49 = inttoptr i64 %r.nat21 to ptr, !dbg !339
  %a.ptr50 = inttoptr i64 %r.nat29 to ptr, !dbg !339
  %call51 = call i64 @interp_eval_field(ptr %a.ptr48, ptr %a.ptr49, ptr %a.ptr50), !dbg !339
  ret i64 %call51, !dbg !339

then57:                                           ; preds = %merge17
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !340
  %expr_text61 = load ptr, ptr %expr_text, align 8, !dbg !340
  %v.i6462 = ptrtoint ptr %expr_text61 to i64, !dbg !340
  %call63 = call i64 @CodegenCtx.sym_needs_load(i64 %ctx60, i64 %v.i6462), !dbg !340
  %cond64 = trunc i64 %call63 to i1, !dbg !340
  br i1 %cond64, label %then65, label %else66, !dbg !340

else58:                                           ; preds = %merge17
  br label %merge59, !dbg !343

merge59:                                          ; preds = %else58
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !344
  %expr_text120 = load ptr, ptr %expr_text, align 8, !dbg !344
  %v.i64121 = ptrtoint ptr %expr_text120 to i64, !dbg !344
  %a.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !344
  %call123 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr %a.ptr122, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !344
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !344
  %a.ptr125 = inttoptr i64 %ctx119 to ptr, !dbg !344
  %a.ptr126 = inttoptr i64 %r.nat124 to ptr, !dbg !344
  %call127 = call i64 @emit_raw_string(ptr %a.ptr125, ptr %a.ptr126), !dbg !344
  ret i64 %call127, !dbg !344

then65:                                           ; preds = %then57
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !345
  %expr_text69 = load ptr, ptr %expr_text, align 8, !dbg !345
  %v.i6470 = ptrtoint ptr %expr_text69 to i64, !dbg !345
  %call71 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx68, i64 %v.i6470), !dbg !345
  %sym_type = alloca i64, align 8, !dbg !345
  store i64 %call71, ptr %sym_type, align 8, !dbg !345
    #dbg_declare(ptr %sym_type, !329, !DIExpression(), !346)
  %call72 = call i64 @abi_is_typed(), !dbg !345
  %ne73 = icmp ne i64 %call72, 0, !dbg !345
  %ne.i6474 = zext i1 %ne73 to i64, !dbg !345
  %and.l = trunc i64 %ne.i6474 to i1, !dbg !345
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !345

else66:                                           ; preds = %then57
  br label %merge67, !dbg !347

merge67:                                          ; preds = %else66
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !343
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !343
  %expr_text113 = load ptr, ptr %expr_text, align 8, !dbg !343
  %v.i64114 = ptrtoint ptr %expr_text113 to i64, !dbg !343
  %call115 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx112, i64 %v.i64114), !dbg !343
  %a.ptr116 = inttoptr i64 %ctx111 to ptr, !dbg !343
  %a.ptr117 = inttoptr i64 %call115 to ptr, !dbg !343
  %call118 = call i64 @interp_to_string(ptr %a.ptr116, i64 %call55, ptr %a.ptr117), !dbg !343
  ret i64 %call118, !dbg !343

and.rhs:                                          ; preds = %then65
  %call75 = call i64 @__expr_str_eq(i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !345
  %and.r = trunc i64 %call75 to i1, !dbg !345
  br label %and.merge, !dbg !345

and.merge:                                        ; preds = %and.rhs, %then65
  %and = phi i64 [ 0, %then65 ], [ %call75, %and.rhs ], !dbg !345
  %cond76 = trunc i64 %and to i1, !dbg !345
  br i1 %cond76, label %then77, label %else78, !dbg !345

then77:                                           ; preds = %and.merge
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr = inttoptr i64 %ctx80 to ptr, !dbg !348
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !348
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !348
  %fget83 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr82), !dbg !348
  %expr_text84 = load ptr, ptr %expr_text, align 8, !dbg !348
  %v.i6485 = ptrtoint ptr %expr_text84 to i64, !dbg !348
  %a.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !348
  %call87 = call i64 @LLVMBuildLoad2(i64 %fget, i64 %fget83, i64 %call55, ptr %a.ptr86), !dbg !348
  %loaded = alloca i64, align 8, !dbg !348
  store i64 %call87, ptr %loaded, align 8, !dbg !348
    #dbg_declare(ptr %loaded, !330, !DIExpression(), !349)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !350
  %a.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !350
  %a.ptr90 = inttoptr i64 %call71 to ptr, !dbg !350
  %call91 = call i64 @interp_to_string(ptr %a.ptr89, i64 %call87, ptr %a.ptr90), !dbg !350
  ret i64 %call91, !dbg !350

else78:                                           ; preds = %and.merge
  br label %merge79, !dbg !350

merge79:                                          ; preds = %else78
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !351
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !351
  %fget94 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr93), !dbg !351
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !351
  %a.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !351
  %call97 = call i64 @codegen_target_ty_size(ptr %a.ptr96), !dbg !351
  %expr_text98 = load ptr, ptr %expr_text, align 8, !dbg !351
  %v.i6499 = ptrtoint ptr %expr_text98 to i64, !dbg !351
  %a.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !351
  %call101 = call i64 @LLVMBuildLoad2(i64 %fget94, i64 %call97, i64 %call55, ptr %a.ptr100), !dbg !351
  %loaded102 = alloca i64, align 8, !dbg !351
  store i64 %call101, ptr %loaded102, align 8, !dbg !351
    #dbg_declare(ptr %loaded102, !331, !DIExpression(), !352)
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !347
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !347
  %expr_text105 = load ptr, ptr %expr_text, align 8, !dbg !347
  %v.i64106 = ptrtoint ptr %expr_text105 to i64, !dbg !347
  %call107 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx104, i64 %v.i64106), !dbg !347
  %a.ptr108 = inttoptr i64 %ctx103 to ptr, !dbg !347
  %a.ptr109 = inttoptr i64 %call107 to ptr, !dbg !347
  %call110 = call i64 @interp_to_string(ptr %a.ptr108, i64 %call101, ptr %a.ptr109), !dbg !347
  ret i64 %call110, !dbg !347
}

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

define internal i1 @interp_has_paren(ptr %0) !dbg !353 {
entry:
  %s = alloca ptr, align 8, !dbg !344
  store ptr %0, ptr %s, align 8, !dbg !344
  %i = alloca i64, align 8, !dbg !357
  store i64 0, ptr %i, align 8, !dbg !357
    #dbg_declare(ptr %i, !355, !DIExpression(), !358)
  %s1 = load ptr, ptr %s, align 8, !dbg !359
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !359
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !359
  %call = call i64 @strlen(ptr %a.ptr), !dbg !359
  %len = alloca i64, align 8, !dbg !359
  store i64 %call, ptr %len, align 8, !dbg !359
    #dbg_declare(ptr %len, !356, !DIExpression(), !360)
  br label %while.cond, !dbg !361

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !361
  %lt = icmp slt i64 %i2, %call, !dbg !361
  %lt.i64 = zext i1 %lt to i64, !dbg !361
  %cond = trunc i64 %lt.i64 to i1, !dbg !361
  br i1 %cond, label %while.body, label %while.end, !dbg !361

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !361
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !361
  %i5 = load i64, ptr %i, align 8, !dbg !361
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !361
  %eq = icmp eq i64 %chr, 40, !dbg !361
  %eq.i64 = zext i1 %eq to i64, !dbg !361
  %or.l = trunc i64 %eq.i64 to i1, !dbg !361
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !361

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !362

or.rhs:                                           ; preds = %while.body
  %s6 = load ptr, ptr %s, align 8, !dbg !361
  %v.i647 = ptrtoint ptr %s6 to i64, !dbg !361
  %i8 = load i64, ptr %i, align 8, !dbg !361
  %chr9 = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !361
  %eq10 = icmp eq i64 %chr9, 41, !dbg !361
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !361
  br label %or.merge, !dbg !361

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i6411, %or.rhs ], !dbg !361
  %or.l12 = trunc i64 %or to i1, !dbg !361
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !361

or.rhs13:                                         ; preds = %or.merge
  %s15 = load ptr, ptr %s, align 8, !dbg !361
  %v.i6416 = ptrtoint ptr %s15 to i64, !dbg !361
  %i17 = load i64, ptr %i, align 8, !dbg !361
  %chr18 = call i64 @byte_at(i64 %v.i6416, i64 %i17), !dbg !361
  %eq19 = icmp eq i64 %chr18, 91, !dbg !361
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !361
  br label %or.merge14, !dbg !361

or.merge14:                                       ; preds = %or.rhs13, %or.merge
  %or21 = phi i64 [ 1, %or.merge ], [ %eq.i6420, %or.rhs13 ], !dbg !361
  %or.l22 = trunc i64 %or21 to i1, !dbg !361
  br i1 %or.l22, label %or.merge24, label %or.rhs23, !dbg !361

or.rhs23:                                         ; preds = %or.merge14
  %s25 = load ptr, ptr %s, align 8, !dbg !361
  %v.i6426 = ptrtoint ptr %s25 to i64, !dbg !361
  %i27 = load i64, ptr %i, align 8, !dbg !361
  %chr28 = call i64 @byte_at(i64 %v.i6426, i64 %i27), !dbg !361
  %eq29 = icmp eq i64 %chr28, 93, !dbg !361
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !361
  br label %or.merge24, !dbg !361

or.merge24:                                       ; preds = %or.rhs23, %or.merge14
  %or31 = phi i64 [ 1, %or.merge14 ], [ %eq.i6430, %or.rhs23 ], !dbg !361
  %cond32 = trunc i64 %or31 to i1, !dbg !361
  br i1 %cond32, label %then, label %else, !dbg !361

then:                                             ; preds = %or.merge24
  ret i1 true, !dbg !363

else:                                             ; preds = %or.merge24
  br label %merge, !dbg !363

merge:                                            ; preds = %else
  %i33 = load i64, ptr %i, align 8, !dbg !364
  %add = add i64 %i33, 1, !dbg !364
  store i64 %add, ptr %i, align 8, !dbg !364
  br label %while.cond, !dbg !364
}

define internal i64 @interp_find_dot(ptr %0) !dbg !365 {
entry:
  %s = alloca ptr, align 8, !dbg !369
  store ptr %0, ptr %s, align 8, !dbg !369
  %i = alloca i64, align 8, !dbg !371
  store i64 0, ptr %i, align 8, !dbg !371
    #dbg_declare(ptr %i, !367, !DIExpression(), !372)
  %s1 = load ptr, ptr %s, align 8, !dbg !373
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !373
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !373
  %call = call i64 @strlen(ptr %a.ptr), !dbg !373
  %len = alloca i64, align 8, !dbg !373
  store i64 %call, ptr %len, align 8, !dbg !373
    #dbg_declare(ptr %len, !368, !DIExpression(), !374)
  br label %while.cond, !dbg !375

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !375
  %lt = icmp slt i64 %i2, %call, !dbg !375
  %lt.i64 = zext i1 %lt to i64, !dbg !375
  %cond = trunc i64 %lt.i64 to i1, !dbg !375
  br i1 %cond, label %while.body, label %while.end, !dbg !375

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !375
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !375
  %i5 = load i64, ptr %i, align 8, !dbg !375
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !375
  %eq = icmp eq i64 %chr, 46, !dbg !375
  %eq.i64 = zext i1 %eq to i64, !dbg !375
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !375
  br i1 %cond6, label %then, label %else, !dbg !375

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !376

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !377
  ret i64 %i7, !dbg !377

else:                                             ; preds = %while.body
  br label %merge, !dbg !377

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !378
  %add = add i64 %i8, 1, !dbg !378
  store i64 %add, ptr %i, align 8, !dbg !378
  br label %while.cond, !dbg !378
}

define internal i64 @interp_eval_field(ptr %0, ptr %1, ptr %2) !dbg !379 {
entry:
  %ctx = alloca ptr, align 8, !dbg !362
  store ptr %0, ptr %ctx, align 8, !dbg !362
  %var_name = alloca ptr, align 8, !dbg !362
  store ptr %1, ptr %var_name, align 8, !dbg !362
  %field_name = alloca ptr, align 8, !dbg !362
  store ptr %2, ptr %field_name, align 8, !dbg !362
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !388
  %var_name2 = load ptr, ptr %var_name, align 8, !dbg !388
  %v.i64 = ptrtoint ptr %var_name2 to i64, !dbg !388
  %call = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx1, i64 %v.i64), !dbg !388
  %var_type = alloca i64, align 8, !dbg !388
  store i64 %call, ptr %var_type, align 8, !dbg !388
    #dbg_declare(ptr %var_type, !381, !DIExpression(), !389)
  %call3 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !388
  %cond = trunc i64 %call3 to i1, !dbg !388
  br i1 %cond, label %then, label %else, !dbg !388

then:                                             ; preds = %entry
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !390
  %var_name5 = load ptr, ptr %var_name, align 8, !dbg !390
  %v.i646 = ptrtoint ptr %var_name5 to i64, !dbg !390
  %field_name7 = load ptr, ptr %field_name, align 8, !dbg !390
  %v.i648 = ptrtoint ptr %field_name7 to i64, !dbg !390
  %a.ptr = inttoptr i64 %v.i646 to ptr, !dbg !390
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !390
  %call10 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), ptr %a.ptr9), !dbg !390
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !390
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !390
  %call12 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !390
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !390
  %a.ptr14 = inttoptr i64 %ctx4 to ptr, !dbg !390
  %a.ptr15 = inttoptr i64 %r.nat13 to ptr, !dbg !390
  %call16 = call i64 @emit_raw_string(ptr %a.ptr14, ptr %a.ptr15), !dbg !390
  ret i64 %call16, !dbg !390

else:                                             ; preds = %entry
  br label %merge, !dbg !390

merge:                                            ; preds = %else
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !391
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !391
  %a.ptr19 = inttoptr i64 %call to ptr, !dbg !391
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !391
  %call21 = call ptr @vela_str_concat3(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), ptr %a.ptr20), !dbg !391
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !391
  %getter = alloca i64, align 8, !dbg !391
  store i64 %r.nat22, ptr %getter, align 8, !dbg !391
    #dbg_declare(ptr %getter, !382, !DIExpression(), !392)
  %fn_val = alloca i64, align 8, !dbg !393
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !393
  %xm.ptr = inttoptr i64 %ctx23 to ptr, !dbg !393
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !393
  %a.ptr24 = inttoptr i64 %r.nat22 to ptr, !dbg !393
  %call25 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr24), !dbg !393
  store i64 %call25, ptr %fn_val, align 8, !dbg !393
    #dbg_declare(ptr %fn_val, !383, !DIExpression(), !394)
  %fn_val26 = load i64, ptr %fn_val, align 8, !dbg !393
  %eq = icmp eq i64 %fn_val26, 0, !dbg !393
  %eq.i64 = zext i1 %eq to i64, !dbg !393
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !393
  br i1 %cond27, label %then28, label %else29, !dbg !393

then28:                                           ; preds = %merge
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !395
  %call32 = call i64 @auto_declare_fn(i64 %ctx31, i64 %r.nat22, i64 1), !dbg !395
  store i64 %call32, ptr %fn_val, align 8, !dbg !395
  br label %merge30, !dbg !395

else29:                                           ; preds = %merge
  br label %merge30, !dbg !395

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !395
  %recv = alloca i64, align 8, !dbg !396
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !396
  %var_name34 = load ptr, ptr %var_name, align 8, !dbg !396
  %v.i6435 = ptrtoint ptr %var_name34 to i64, !dbg !396
  %call36 = call i64 @CodegenCtx.lookup_sym(i64 %ctx33, i64 %v.i6435), !dbg !396
  store i64 %call36, ptr %recv, align 8, !dbg !396
    #dbg_declare(ptr %recv, !384, !DIExpression(), !397)
  %recv37 = load i64, ptr %recv, align 8, !dbg !396
  %ne = icmp ne i64 %recv37, 0, !dbg !396
  %ne.i64 = zext i1 %ne to i64, !dbg !396
  %and.l = trunc i64 %ne.i64 to i1, !dbg !396
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !396

and.rhs:                                          ; preds = %merge30
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !396
  %var_name39 = load ptr, ptr %var_name, align 8, !dbg !396
  %v.i6440 = ptrtoint ptr %var_name39 to i64, !dbg !396
  %call41 = call i64 @CodegenCtx.sym_needs_load(i64 %ctx38, i64 %v.i6440), !dbg !396
  %and.r = trunc i64 %call41 to i1, !dbg !396
  br label %and.merge, !dbg !396

and.merge:                                        ; preds = %and.rhs, %merge30
  %and = phi i64 [ 0, %merge30 ], [ %call41, %and.rhs ], !dbg !396
  %cond42 = trunc i64 %and to i1, !dbg !396
  br i1 %cond42, label %then43, label %else44, !dbg !396

then43:                                           ; preds = %and.merge
  %call46 = call i64 @abi_is_typed(), !dbg !396
  %ne47 = icmp ne i64 %call46, 0, !dbg !396
  %ne.i6448 = zext i1 %ne47 to i64, !dbg !396
  %and.l49 = trunc i64 %ne.i6448 to i1, !dbg !396
  br i1 %and.l49, label %and.rhs50, label %and.merge51, !dbg !396

else44:                                           ; preds = %and.merge
  br label %merge45, !dbg !398

merge45:                                          ; preds = %else44, %merge62
  %ifval86 = phi i64 [ %ifval85, %merge62 ], [ 0, %else44 ], !dbg !398
  %recv87 = load i64, ptr %recv, align 8, !dbg !398
  %eq88 = icmp eq i64 %recv87, 0, !dbg !398
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !398
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !398
  br i1 %cond90, label %then91, label %else92, !dbg !398

and.rhs50:                                        ; preds = %then43
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !396
  %call53 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx52, i64 %call), !dbg !396
  %ne54 = icmp ne i64 %call53, 0, !dbg !396
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !396
  %or.l = trunc i64 %ne.i6455 to i1, !dbg !396
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !396

and.merge51:                                      ; preds = %or.merge, %then43
  %and58 = phi i64 [ 0, %then43 ], [ %or, %or.merge ], !dbg !396
  %cond59 = trunc i64 %and58 to i1, !dbg !396
  br i1 %cond59, label %then60, label %else61, !dbg !396

or.rhs:                                           ; preds = %and.rhs50
  %call56 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !396
  br label %or.merge, !dbg !396

or.merge:                                         ; preds = %or.rhs, %and.rhs50
  %or = phi i64 [ 1, %and.rhs50 ], [ %call56, %or.rhs ], !dbg !396
  %and.r57 = trunc i64 %or to i1, !dbg !396
  br label %and.merge51, !dbg !396

then60:                                           ; preds = %and.merge51
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !399
  %xm.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !399
  %fget65 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr64), !dbg !399
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !399
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !399
  %fget68 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr67), !dbg !399
  %recv69 = load i64, ptr %recv, align 8, !dbg !399
  %var_name70 = load ptr, ptr %var_name, align 8, !dbg !399
  %v.i6471 = ptrtoint ptr %var_name70 to i64, !dbg !399
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !399
  %call73 = call i64 @LLVMBuildLoad2(i64 %fget65, i64 %fget68, i64 %recv69, ptr %a.ptr72), !dbg !399
  store i64 %call73, ptr %recv, align 8, !dbg !399
  br label %merge62, !dbg !399

else61:                                           ; preds = %and.merge51
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !398
  %xm.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !398
  %fget76 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr75), !dbg !398
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !398
  %a.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !398
  %call79 = call i64 @codegen_target_ty_size(ptr %a.ptr78), !dbg !398
  %recv80 = load i64, ptr %recv, align 8, !dbg !398
  %var_name81 = load ptr, ptr %var_name, align 8, !dbg !398
  %v.i6482 = ptrtoint ptr %var_name81 to i64, !dbg !398
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !398
  %call84 = call i64 @LLVMBuildLoad2(i64 %fget76, i64 %call79, i64 %recv80, ptr %a.ptr83), !dbg !398
  store i64 %call84, ptr %recv, align 8, !dbg !398
  br label %merge62, !dbg !398

merge62:                                          ; preds = %else61, %then60
  %ifval85 = phi i64 [ %call73, %then60 ], [ %call84, %else61 ], !dbg !398
  br label %merge45, !dbg !398

then91:                                           ; preds = %merge45
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !400
  %a.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !400
  %call96 = call i64 @codegen_target_ty_size(ptr %a.ptr95), !dbg !400
  %call97 = call i64 @LLVMConstInt(i64 %call96, i64 0, i64 0), !dbg !400
  store i64 %call97, ptr %recv, align 8, !dbg !400
  br label %merge93, !dbg !400

else92:                                           ; preds = %merge45
  br label %merge93, !dbg !400

merge93:                                          ; preds = %else92, %then91
  %ifval98 = phi i64 [ %call97, %then91 ], [ 0, %else92 ], !dbg !400
  %args = alloca i64, align 8, !dbg !401
  %call99 = call i64 @List.new(), !dbg !401
  store i64 %call99, ptr %args, align 8, !dbg !401
    #dbg_declare(ptr %args, !385, !DIExpression(), !402)
  %args100 = load i64, ptr %args, align 8, !dbg !401
  %recv101 = load i64, ptr %recv, align 8, !dbg !401
  %call102 = call i64 @List.push(i64 %args100, i64 %recv101), !dbg !401
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !403
  %a.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !403
  %call105 = call i64 @codegen_target_ty_size(ptr %a.ptr104), !dbg !403
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !403
  %a.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !403
  %call108 = call i64 @codegen_target_ty_size(ptr %a.ptr107), !dbg !403
  %call109 = call i64 @vela_make_fn_type_i64(i64 %call105, i64 %call108, i64 1, i64 0), !dbg !403
  %fn_ty = alloca i64, align 8, !dbg !403
  store i64 %call109, ptr %fn_ty, align 8, !dbg !403
    #dbg_declare(ptr %fn_ty, !386, !DIExpression(), !404)
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !405
  %xm.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !405
  %fget112 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr111), !dbg !405
  %fn_val113 = load i64, ptr %fn_val, align 8, !dbg !405
  %args114 = load i64, ptr %args, align 8, !dbg !405
  %call115 = call i64 @vela_build_call(i64 %fget112, i64 %call109, i64 %fn_val113, i64 %args114, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !405
  %field_val = alloca i64, align 8, !dbg !405
  store i64 %call115, ptr %field_val, align 8, !dbg !405
    #dbg_declare(ptr %field_val, !387, !DIExpression(), !406)
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !407
  %field_name117 = load ptr, ptr %field_name, align 8, !dbg !407
  %v.i64118 = ptrtoint ptr %field_name117 to i64, !dbg !407
  %a.ptr119 = inttoptr i64 %v.i64118 to ptr, !dbg !407
  %call120 = call ptr @interp_guess_field_type(ptr %a.ptr119), !dbg !407
  %r.nat121 = ptrtoint ptr %call120 to i64, !dbg !407
  %a.ptr122 = inttoptr i64 %ctx116 to ptr, !dbg !407
  %a.ptr123 = inttoptr i64 %r.nat121 to ptr, !dbg !407
  %call124 = call i64 @interp_to_string(ptr %a.ptr122, i64 %call115, ptr %a.ptr123), !dbg !407
  ret i64 %call124, !dbg !407
}

declare i64 @CodegenCtx.lookup_sym(i64, i64)

declare i64 @CodegenCtx.sym_needs_load(i64, i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

define internal i64 @interp_to_string(ptr %0, i64 %1, ptr %2) !dbg !408 {
entry:
  %ctx = alloca ptr, align 8, !dbg !407
  store ptr %0, ptr %ctx, align 8, !dbg !407
  %val = alloca i64, align 8, !dbg !407
  store i64 %1, ptr %val, align 8, !dbg !407
  %type_hint = alloca ptr, align 8, !dbg !407
  store ptr %2, ptr %type_hint, align 8, !dbg !407
  %type_hint1 = load ptr, ptr %type_hint, align 8, !dbg !407
  %v.i64 = ptrtoint ptr %type_hint1 to i64, !dbg !407
  %call = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !407
  %cond = trunc i64 %call to i1, !dbg !407
  br i1 %cond, label %then, label %else, !dbg !407

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !423
  ret i64 %val2, !dbg !423

else:                                             ; preds = %entry
  br label %merge, !dbg !423

merge:                                            ; preds = %else
  %type_hint3 = load ptr, ptr %type_hint, align 8, !dbg !423
  %v.i644 = ptrtoint ptr %type_hint3 to i64, !dbg !423
  %call5 = call i64 @__expr_str_eq(i64 %v.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !423
  %cond6 = trunc i64 %call5 to i1, !dbg !423
  br i1 %cond6, label %then7, label %else8, !dbg !423

then7:                                            ; preds = %merge
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !424
  %call11 = call i64 @get_or_declare_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 1), !dbg !424
  %fn_val = alloca i64, align 8, !dbg !424
  store i64 %call11, ptr %fn_val, align 8, !dbg !424
    #dbg_declare(ptr %fn_val, !410, !DIExpression(), !425)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !426
  %xm.ptr = inttoptr i64 %ctx12 to ptr, !dbg !426
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !426
  %val13 = load i64, ptr %val, align 8, !dbg !426
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !426
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !426
  %fget16 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr15), !dbg !426
  %call17 = call i64 @LLVMInt1TypeInContext(i64 %fget16), !dbg !426
  %call18 = call i64 @LLVMBuildTrunc(i64 %fget, i64 %val13, i64 %call17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %trunc = alloca i64, align 8, !dbg !426
  store i64 %call18, ptr %trunc, align 8, !dbg !426
    #dbg_declare(ptr %trunc, !411, !DIExpression(), !427)
  %args = alloca i64, align 8, !dbg !428
  %call19 = call i64 @List.new(), !dbg !428
  store i64 %call19, ptr %args, align 8, !dbg !428
    #dbg_declare(ptr %args, !412, !DIExpression(), !429)
  %args20 = load i64, ptr %args, align 8, !dbg !428
  %call21 = call i64 @List.push(i64 %args20, i64 %call18), !dbg !428
  %call22 = call i64 @abi_is_typed(), !dbg !428
  %ne = icmp ne i64 %call22, 0, !dbg !428
  %ne.i64 = zext i1 %ne to i64, !dbg !428
  %cond23 = trunc i64 %ne.i64 to i1, !dbg !428
  br i1 %cond23, label %then24, label %else25, !dbg !428

else8:                                            ; preds = %merge
  br label %merge9, !dbg !430

merge9:                                           ; preds = %else8
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !431
  %call64 = call i64 @get_or_declare_fn(i64 %ctx63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 1), !dbg !431
  %fn_val65 = alloca i64, align 8, !dbg !431
  store i64 %call64, ptr %fn_val65, align 8, !dbg !431
    #dbg_declare(ptr %fn_val65, !417, !DIExpression(), !432)
  %args66 = alloca i64, align 8, !dbg !433
  %call67 = call i64 @List.new(), !dbg !433
  store i64 %call67, ptr %args66, align 8, !dbg !433
    #dbg_declare(ptr %args66, !418, !DIExpression(), !434)
  %args68 = load i64, ptr %args66, align 8, !dbg !433
  %val69 = load i64, ptr %val, align 8, !dbg !433
  %call70 = call i64 @List.push(i64 %args68, i64 %val69), !dbg !433
  %call71 = call i64 @abi_is_typed(), !dbg !433
  %ne72 = icmp ne i64 %call71, 0, !dbg !433
  %ne.i6473 = zext i1 %ne72 to i64, !dbg !433
  %cond74 = trunc i64 %ne.i6473 to i1, !dbg !433
  br i1 %cond74, label %then75, label %else76, !dbg !433

then24:                                           ; preds = %then7
  %ptypes = alloca i64, align 8, !dbg !435
  %call27 = call i64 @List.new(), !dbg !435
  store i64 %call27, ptr %ptypes, align 8, !dbg !435
    #dbg_declare(ptr %ptypes, !413, !DIExpression(), !436)
  %ptypes28 = load i64, ptr %ptypes, align 8, !dbg !435
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !435
  %xm.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !435
  %fget31 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr30), !dbg !435
  %call32 = call i64 @LLVMInt1TypeInContext(i64 %fget31), !dbg !435
  %call33 = call i64 @List.push(i64 %ptypes28, i64 %call32), !dbg !435
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !437
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !437
  %fget36 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr35), !dbg !437
  %ptypes37 = load i64, ptr %ptypes, align 8, !dbg !437
  %call38 = call i64 @vela_make_fn_type_typed(i64 %fget36, i64 %ptypes37, i64 0), !dbg !437
  %fn_ty = alloca i64, align 8, !dbg !437
  store i64 %call38, ptr %fn_ty, align 8, !dbg !437
    #dbg_declare(ptr %fn_ty, !414, !DIExpression(), !438)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !439
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !439
  %fget41 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr40), !dbg !439
  %args42 = load i64, ptr %args, align 8, !dbg !439
  %call43 = call i64 @vela_build_call(i64 %fget41, i64 %call38, i64 %call11, i64 %args42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !439
  %raw = alloca i64, align 8, !dbg !439
  store i64 %call43, ptr %raw, align 8, !dbg !439
    #dbg_declare(ptr %raw, !415, !DIExpression(), !440)
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !441
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !441
  %fget46 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr45), !dbg !441
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !441
  %a.ptr = inttoptr i64 %ctx47 to ptr, !dbg !441
  %call48 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !441
  %call49 = call i64 @LLVMBuildPtrToInt(i64 %fget46, i64 %call43, i64 %call48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !441
  ret i64 %call49, !dbg !441

else25:                                           ; preds = %then7
  br label %merge26, !dbg !441

merge26:                                          ; preds = %else25
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !442
  %a.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !442
  %call52 = call i64 @codegen_target_ty_size(ptr %a.ptr51), !dbg !442
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !442
  %a.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !442
  %call55 = call i64 @codegen_target_ty_size(ptr %a.ptr54), !dbg !442
  %call56 = call i64 @LLVMFunctionType(i64 %call52, i64 %call55, i64 1, i64 0), !dbg !442
  %fn_ty57 = alloca i64, align 8, !dbg !442
  store i64 %call56, ptr %fn_ty57, align 8, !dbg !442
    #dbg_declare(ptr %fn_ty57, !416, !DIExpression(), !443)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !430
  %xm.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !430
  %fget60 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr59), !dbg !430
  %args61 = load i64, ptr %args, align 8, !dbg !430
  %call62 = call i64 @vela_build_call(i64 %fget60, i64 %call56, i64 %call11, i64 %args61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !430
  ret i64 %call62, !dbg !430

then75:                                           ; preds = %merge9
  %ptypes78 = alloca i64, align 8, !dbg !444
  %call79 = call i64 @List.new(), !dbg !444
  store i64 %call79, ptr %ptypes78, align 8, !dbg !444
    #dbg_declare(ptr %ptypes78, !419, !DIExpression(), !445)
  %ptypes80 = load i64, ptr %ptypes78, align 8, !dbg !444
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !444
  %a.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !444
  %call83 = call i64 @codegen_target_ty_size(ptr %a.ptr82), !dbg !444
  %call84 = call i64 @List.push(i64 %ptypes80, i64 %call83), !dbg !444
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !446
  %xm.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !446
  %fget87 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr86), !dbg !446
  %ptypes88 = load i64, ptr %ptypes78, align 8, !dbg !446
  %call89 = call i64 @vela_make_fn_type_typed(i64 %fget87, i64 %ptypes88, i64 0), !dbg !446
  %fn_ty90 = alloca i64, align 8, !dbg !446
  store i64 %call89, ptr %fn_ty90, align 8, !dbg !446
    #dbg_declare(ptr %fn_ty90, !420, !DIExpression(), !447)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !448
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !448
  %fget93 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr92), !dbg !448
  %args94 = load i64, ptr %args66, align 8, !dbg !448
  %call95 = call i64 @vela_build_call(i64 %fget93, i64 %call89, i64 %call64, i64 %args94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !448
  %raw96 = alloca i64, align 8, !dbg !448
  store i64 %call95, ptr %raw96, align 8, !dbg !448
    #dbg_declare(ptr %raw96, !421, !DIExpression(), !449)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !450
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !450
  %fget99 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr98), !dbg !450
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !450
  %a.ptr101 = inttoptr i64 %ctx100 to ptr, !dbg !450
  %call102 = call i64 @codegen_target_ty_size(ptr %a.ptr101), !dbg !450
  %call103 = call i64 @LLVMBuildPtrToInt(i64 %fget99, i64 %call95, i64 %call102, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !450
  ret i64 %call103, !dbg !450

else76:                                           ; preds = %merge9
  br label %merge77, !dbg !450

merge77:                                          ; preds = %else76
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !451
  %a.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !451
  %call106 = call i64 @codegen_target_ty_size(ptr %a.ptr105), !dbg !451
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !451
  %a.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !451
  %call109 = call i64 @codegen_target_ty_size(ptr %a.ptr108), !dbg !451
  %call110 = call i64 @vela_make_fn_type_i64(i64 %call106, i64 %call109, i64 1, i64 0), !dbg !451
  %fn_ty111 = alloca i64, align 8, !dbg !451
  store i64 %call110, ptr %fn_ty111, align 8, !dbg !451
    #dbg_declare(ptr %fn_ty111, !422, !DIExpression(), !452)
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !453
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !453
  %fget114 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr113), !dbg !453
  %args115 = load i64, ptr %args66, align 8, !dbg !453
  %call116 = call i64 @vela_build_call(i64 %fget114, i64 %call110, i64 %call64, i64 %args115, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !453
  ret i64 %call116, !dbg !453
}

declare i64 @auto_declare_fn(i64, i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

define internal ptr @interp_guess_field_type(ptr %0) !dbg !370 {
entry:
  %field_name = alloca ptr, align 8, !dbg !453
  store ptr %0, ptr %field_name, align 8, !dbg !453
  %field_name1 = load ptr, ptr %field_name, align 8, !dbg !453
  %v.i64 = ptrtoint ptr %field_name1 to i64, !dbg !453
  %call = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !453
  %cond = trunc i64 %call to i1, !dbg !453
  br i1 %cond, label %then, label %else, !dbg !453

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !454

else:                                             ; preds = %entry
  br label %merge, !dbg !454

merge:                                            ; preds = %else
  %field_name2 = load ptr, ptr %field_name, align 8, !dbg !454
  %v.i643 = ptrtoint ptr %field_name2 to i64, !dbg !454
  %call4 = call i64 @__expr_str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !454
  %cond5 = trunc i64 %call4 to i1, !dbg !454
  br i1 %cond5, label %then6, label %else7, !dbg !454

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !455

else7:                                            ; preds = %merge
  br label %merge8, !dbg !455

merge8:                                           ; preds = %else7
  %field_name9 = load ptr, ptr %field_name, align 8, !dbg !455
  %v.i6410 = ptrtoint ptr %field_name9 to i64, !dbg !455
  %call11 = call i64 @__expr_str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !455
  %cond12 = trunc i64 %call11 to i1, !dbg !455
  br i1 %cond12, label %then13, label %else14, !dbg !455

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !456

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !456

merge15:                                          ; preds = %else14
  %field_name16 = load ptr, ptr %field_name, align 8, !dbg !456
  %v.i6417 = ptrtoint ptr %field_name16 to i64, !dbg !456
  %call18 = call i64 @__expr_str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !456
  %cond19 = trunc i64 %call18 to i1, !dbg !456
  br i1 %cond19, label %then20, label %else21, !dbg !456

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !457

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !457

merge22:                                          ; preds = %else21
  %field_name23 = load ptr, ptr %field_name, align 8, !dbg !457
  %v.i6424 = ptrtoint ptr %field_name23 to i64, !dbg !457
  %call25 = call i64 @__expr_str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !457
  %cond26 = trunc i64 %call25 to i1, !dbg !457
  br i1 %cond26, label %then27, label %else28, !dbg !457

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !458

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !458

merge29:                                          ; preds = %else28
  %field_name30 = load ptr, ptr %field_name, align 8, !dbg !458
  %v.i6431 = ptrtoint ptr %field_name30 to i64, !dbg !458
  %call32 = call i64 @__expr_str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !458
  %cond33 = trunc i64 %call32 to i1, !dbg !458
  br i1 %cond33, label %then34, label %else35, !dbg !458

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !459

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !459

merge36:                                          ; preds = %else35
  %field_name37 = load ptr, ptr %field_name, align 8, !dbg !459
  %v.i6438 = ptrtoint ptr %field_name37 to i64, !dbg !459
  %call39 = call i64 @__expr_str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !459
  %cond40 = trunc i64 %call39 to i1, !dbg !459
  br i1 %cond40, label %then41, label %else42, !dbg !459

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !460

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !460

merge43:                                          ; preds = %else42
  %field_name44 = load ptr, ptr %field_name, align 8, !dbg !460
  %v.i6445 = ptrtoint ptr %field_name44 to i64, !dbg !460
  %call46 = call i64 @__expr_str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !460
  %cond47 = trunc i64 %call46 to i1, !dbg !460
  br i1 %cond47, label %then48, label %else49, !dbg !460

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !461

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !461

merge50:                                          ; preds = %else49
  %field_name51 = load ptr, ptr %field_name, align 8, !dbg !461
  %v.i6452 = ptrtoint ptr %field_name51 to i64, !dbg !461
  %call53 = call i64 @__expr_str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !461
  %cond54 = trunc i64 %call53 to i1, !dbg !461
  br i1 %cond54, label %then55, label %else56, !dbg !461

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !462

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !462

merge57:                                          ; preds = %else56
  %field_name58 = load ptr, ptr %field_name, align 8, !dbg !462
  %v.i6459 = ptrtoint ptr %field_name58 to i64, !dbg !462
  %call60 = call i64 @__expr_str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !462
  %cond61 = trunc i64 %call60 to i1, !dbg !462
  br i1 %cond61, label %then62, label %else63, !dbg !462

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), !dbg !463

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !463

merge64:                                          ; preds = %else63
  %field_name65 = load ptr, ptr %field_name, align 8, !dbg !463
  %v.i6466 = ptrtoint ptr %field_name65 to i64, !dbg !463
  %call67 = call i64 @__expr_str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !463
  %cond68 = trunc i64 %call67 to i1, !dbg !463
  br i1 %cond68, label %then69, label %else70, !dbg !463

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), !dbg !464

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !464

merge71:                                          ; preds = %else70
  %field_name72 = load ptr, ptr %field_name, align 8, !dbg !464
  %v.i6473 = ptrtoint ptr %field_name72 to i64, !dbg !464
  %call74 = call i64 @__expr_str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !464
  %cond75 = trunc i64 %call74 to i1, !dbg !464
  br i1 %cond75, label %then76, label %else77, !dbg !464

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !465

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !465

merge78:                                          ; preds = %else77
  %field_name79 = load ptr, ptr %field_name, align 8, !dbg !465
  %v.i6480 = ptrtoint ptr %field_name79 to i64, !dbg !465
  %call81 = call i64 @__expr_str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !465
  %cond82 = trunc i64 %call81 to i1, !dbg !465
  br i1 %cond82, label %then83, label %else84, !dbg !465

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !466

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !466

merge85:                                          ; preds = %else84
  %field_name86 = load ptr, ptr %field_name, align 8, !dbg !466
  %v.i6487 = ptrtoint ptr %field_name86 to i64, !dbg !466
  %call88 = call i64 @__expr_str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !466
  %cond89 = trunc i64 %call88 to i1, !dbg !466
  br i1 %cond89, label %then90, label %else91, !dbg !466

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !467

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !467

merge92:                                          ; preds = %else91
  %field_name93 = load ptr, ptr %field_name, align 8, !dbg !467
  %v.i6494 = ptrtoint ptr %field_name93 to i64, !dbg !467
  %call95 = call i64 @__expr_str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !467
  %cond96 = trunc i64 %call95 to i1, !dbg !467
  br i1 %cond96, label %then97, label %else98, !dbg !467

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !468

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !468

merge99:                                          ; preds = %else98
  %field_name100 = load ptr, ptr %field_name, align 8, !dbg !468
  %v.i64101 = ptrtoint ptr %field_name100 to i64, !dbg !468
  %call102 = call i64 @__expr_str_eq(i64 %v.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !468
  %cond103 = trunc i64 %call102 to i1, !dbg !468
  br i1 %cond103, label %then104, label %else105, !dbg !468

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !469

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !469

merge106:                                         ; preds = %else105
  %field_name107 = load ptr, ptr %field_name, align 8, !dbg !469
  %v.i64108 = ptrtoint ptr %field_name107 to i64, !dbg !469
  %call109 = call i64 @__expr_str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !469
  %cond110 = trunc i64 %call109 to i1, !dbg !469
  br i1 %cond110, label %then111, label %else112, !dbg !469

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), !dbg !470

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !470

merge113:                                         ; preds = %else112
  %field_name114 = load ptr, ptr %field_name, align 8, !dbg !470
  %v.i64115 = ptrtoint ptr %field_name114 to i64, !dbg !470
  %call116 = call i64 @__expr_str_eq(i64 %v.i64115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !470
  %cond117 = trunc i64 %call116 to i1, !dbg !470
  br i1 %cond117, label %then118, label %else119, !dbg !470

then118:                                          ; preds = %merge113
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !471

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !471

merge120:                                         ; preds = %else119
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !369
}

declare i64 @LLVMInt1TypeInContext(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_strings.vl", directory: ".")
!2 = distinct !DISubprogram(name: "closure_digit", linkageName: "closure_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 114, column: 17, scope: !2)
!6 = !DILocation(line: 115, column: 17, scope: !2)
!7 = !DILocation(line: 116, column: 17, scope: !2)
!8 = !DILocation(line: 117, column: 17, scope: !2)
!9 = !DILocation(line: 118, column: 17, scope: !2)
!10 = !DILocation(line: 119, column: 17, scope: !2)
!11 = !DILocation(line: 120, column: 17, scope: !2)
!12 = !DILocation(line: 121, column: 17, scope: !2)
!13 = !DILocation(line: 122, column: 17, scope: !2)
!14 = !DILocation(line: 123, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "make_closure_name", linkageName: "make_closure_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !19, !20, !21, !22, !23, !24}
!17 = !DILocalVariable(name: "tens", scope: !15, file: !1, line: 131, type: !18)
!18 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!19 = !DILocalVariable(name: "ones", scope: !15, file: !1, line: 132, type: !18)
!20 = !DILocalVariable(name: "hundreds", scope: !15, file: !1, line: 136, type: !18)
!21 = !DILocalVariable(name: "rem", scope: !15, file: !1, line: 137, type: !18)
!22 = !DILocalVariable(name: "tens", scope: !15, file: !1, line: 138, type: !18)
!23 = !DILocalVariable(name: "ones", scope: !15, file: !1, line: 139, type: !18)
!24 = !DILocalVariable(name: "prefix", scope: !15, file: !1, line: 140, type: !18)
!25 = !DILocation(line: 128, column: 9, scope: !15)
!26 = !DILocation(line: 131, column: 9, scope: !15)
!27 = !DILocation(line: 131, scope: !15)
!28 = !DILocation(line: 132, column: 9, scope: !15)
!29 = !DILocation(line: 132, scope: !15)
!30 = !DILocation(line: 133, column: 9, scope: !15)
!31 = !DILocation(line: 136, column: 5, scope: !15)
!32 = !DILocation(line: 136, scope: !15)
!33 = !DILocation(line: 137, column: 5, scope: !15)
!34 = !DILocation(line: 137, scope: !15)
!35 = !DILocation(line: 138, column: 5, scope: !15)
!36 = !DILocation(line: 138, scope: !15)
!37 = !DILocation(line: 139, column: 5, scope: !15)
!38 = !DILocation(line: 139, scope: !15)
!39 = !DILocation(line: 140, column: 5, scope: !15)
!40 = !DILocation(line: 140, scope: !15)
!41 = !DILocation(line: 141, column: 5, scope: !15)
!42 = distinct !DISubprogram(name: "loc_num_str", linkageName: "loc_num_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56}
!44 = !DILocalVariable(name: "tens", scope: !42, file: !1, line: 148, type: !18)
!45 = !DILocalVariable(name: "ones", scope: !42, file: !1, line: 149, type: !18)
!46 = !DILocalVariable(name: "hundreds", scope: !42, file: !1, line: 153, type: !18)
!47 = !DILocalVariable(name: "rem", scope: !42, file: !1, line: 154, type: !18)
!48 = !DILocalVariable(name: "tens", scope: !42, file: !1, line: 155, type: !18)
!49 = !DILocalVariable(name: "ones", scope: !42, file: !1, line: 156, type: !18)
!50 = !DILocalVariable(name: "thousands", scope: !42, file: !1, line: 159, type: !18)
!51 = !DILocalVariable(name: "rem", scope: !42, file: !1, line: 160, type: !18)
!52 = !DILocalVariable(name: "hundreds", scope: !42, file: !1, line: 161, type: !18)
!53 = !DILocalVariable(name: "rem2", scope: !42, file: !1, line: 162, type: !18)
!54 = !DILocalVariable(name: "tens", scope: !42, file: !1, line: 163, type: !18)
!55 = !DILocalVariable(name: "ones", scope: !42, file: !1, line: 164, type: !18)
!56 = !DILocalVariable(name: "prefix", scope: !42, file: !1, line: 165, type: !18)
!57 = !DILocation(line: 146, column: 17, scope: !42)
!58 = !DILocation(line: 148, column: 9, scope: !42)
!59 = !DILocation(line: 148, scope: !42)
!60 = !DILocation(line: 149, column: 9, scope: !42)
!61 = !DILocation(line: 149, scope: !42)
!62 = !DILocation(line: 150, column: 9, scope: !42)
!63 = !DILocation(line: 153, column: 9, scope: !42)
!64 = !DILocation(line: 153, scope: !42)
!65 = !DILocation(line: 154, column: 9, scope: !42)
!66 = !DILocation(line: 154, scope: !42)
!67 = !DILocation(line: 155, column: 9, scope: !42)
!68 = !DILocation(line: 155, scope: !42)
!69 = !DILocation(line: 156, column: 9, scope: !42)
!70 = !DILocation(line: 156, scope: !42)
!71 = !DILocation(line: 157, column: 9, scope: !42)
!72 = !DILocation(line: 159, column: 5, scope: !42)
!73 = !DILocation(line: 159, scope: !42)
!74 = !DILocation(line: 160, column: 5, scope: !42)
!75 = !DILocation(line: 160, scope: !42)
!76 = !DILocation(line: 161, column: 5, scope: !42)
!77 = !DILocation(line: 161, scope: !42)
!78 = !DILocation(line: 162, column: 5, scope: !42)
!79 = !DILocation(line: 162, scope: !42)
!80 = !DILocation(line: 163, column: 5, scope: !42)
!81 = !DILocation(line: 163, scope: !42)
!82 = !DILocation(line: 164, column: 5, scope: !42)
!83 = !DILocation(line: 164, scope: !42)
!84 = !DILocation(line: 165, column: 5, scope: !42)
!85 = !DILocation(line: 165, scope: !42)
!86 = !DILocation(line: 166, column: 5, scope: !42)
!87 = distinct !DISubprogram(name: "codegen_closure", linkageName: "codegen_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!89 = !DILocalVariable(name: "name", scope: !87, file: !1, line: 176, type: !18)
!90 = !DILocalVariable(name: "params", scope: !87, file: !1, line: 180, type: !18)
!91 = !DILocalVariable(name: "param_count", scope: !87, file: !1, line: 181, type: !18)
!92 = !DILocalVariable(name: "fn_ty", scope: !87, file: !1, line: 184, type: !18)
!93 = !DILocalVariable(name: "fn_val", scope: !87, file: !1, line: 190, type: !18)
!94 = !DILocalVariable(name: "save_fn", scope: !87, file: !1, line: 194, type: !18)
!95 = !DILocalVariable(name: "save_bb", scope: !87, file: !1, line: 195, type: !18)
!96 = !DILocalVariable(name: "save_ret_name", scope: !87, file: !1, line: 199, type: !18)
!97 = !DILocalVariable(name: "entry", scope: !87, file: !1, line: 206, type: !18)
!98 = !DILocalVariable(name: "param_val", scope: !87, file: !1, line: 214, type: !18)
!99 = !DILocalVariable(name: "param_name", scope: !87, file: !1, line: 215, type: !18)
!100 = !DILocalVariable(name: "alloca", scope: !87, file: !1, line: 216, type: !18)
!101 = !DILocalVariable(name: "body_val", scope: !87, file: !1, line: 222, type: !18)
!102 = !DILocalVariable(name: "cur_bb", scope: !87, file: !1, line: 225, type: !18)
!103 = !DILocalVariable(name: "term", scope: !87, file: !1, line: 227, type: !18)
!104 = !DILocation(line: 176, column: 5, scope: !87)
!105 = !DILocation(line: 176, scope: !87)
!106 = !DILocation(line: 177, column: 21, scope: !87)
!107 = !DILocation(line: 180, column: 5, scope: !87)
!108 = !DILocation(line: 180, scope: !87)
!109 = !DILocation(line: 181, column: 5, scope: !87)
!110 = !DILocation(line: 181, scope: !87)
!111 = !DILocation(line: 184, column: 5, scope: !87)
!112 = !DILocation(line: 184, scope: !87)
!113 = !DILocation(line: 186, column: 15, scope: !87)
!114 = !DILocation(line: 190, column: 5, scope: !87)
!115 = !DILocation(line: 190, scope: !87)
!116 = !DILocation(line: 194, column: 5, scope: !87)
!117 = !DILocation(line: 194, scope: !87)
!118 = !DILocation(line: 195, column: 5, scope: !87)
!119 = !DILocation(line: 195, scope: !87)
!120 = !DILocation(line: 196, column: 20, scope: !87)
!121 = !DILocation(line: 199, column: 5, scope: !87)
!122 = !DILocation(line: 199, scope: !87)
!123 = !DILocation(line: 201, column: 23, scope: !87)
!124 = !DILocation(line: 206, column: 5, scope: !87)
!125 = !DILocation(line: 206, scope: !87)
!126 = !DILocation(line: 213, column: 5, scope: !87)
!127 = !DILocation(line: 214, column: 9, scope: !87)
!128 = !DILocation(line: 214, scope: !87)
!129 = !DILocation(line: 215, column: 9, scope: !87)
!130 = !DILocation(line: 215, scope: !87)
!131 = !DILocation(line: 216, column: 9, scope: !87)
!132 = !DILocation(line: 216, scope: !87)
!133 = !DILocation(line: 222, column: 5, scope: !87)
!134 = !DILocation(line: 222, scope: !87)
!135 = !DILocation(line: 225, column: 5, scope: !87)
!136 = !DILocation(line: 225, scope: !87)
!137 = !DILocation(line: 227, column: 9, scope: !87)
!138 = !DILocation(line: 227, scope: !87)
!139 = !DILocation(line: 239, column: 20, scope: !87)
!140 = !DILocation(line: 250, column: 5, scope: !87)
!141 = distinct !DISubprogram(name: "codegen_string_lit", linkageName: "codegen_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143}
!143 = !DILocalVariable(name: "processed", scope: !141, file: !1, line: 264, type: !18)
!144 = !DILocation(line: 259, column: 9, scope: !141)
!145 = !DILocation(line: 262, column: 9, scope: !141)
!146 = !DILocation(line: 264, column: 5, scope: !141)
!147 = !DILocation(line: 264, scope: !141)
!148 = !DILocation(line: 265, column: 5, scope: !141)
!149 = distinct !DISubprogram(name: "emit_raw_string", linkageName: "emit_raw_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151}
!151 = !DILocalVariable(name: "len", scope: !149, file: !1, line: 269, type: !18)
!152 = !DILocation(line: 269, column: 5, scope: !149)
!153 = !DILocation(line: 269, scope: !149)
!154 = !DILocation(line: 270, column: 5, scope: !149)
!155 = distinct !DISubprogram(name: "string_has_interpolation", linkageName: "string_has_interpolation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158}
!157 = !DILocalVariable(name: "i", scope: !155, file: !1, line: 362, type: !18)
!158 = !DILocalVariable(name: "len", scope: !155, file: !1, line: 363, type: !18)
!159 = !DILocation(line: 358, column: 5, scope: !160)
!160 = distinct !DISubprogram(name: "process_escape_sequences", linkageName: "process_escape_sequences", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166, !167, !168, !169, !170, !171}
!162 = !DILocalVariable(name: "len", scope: !160, file: !1, line: 279, type: !18)
!163 = !DILocalVariable(name: "out_len", scope: !160, file: !1, line: 285, type: !18)
!164 = !DILocalVariable(name: "i", scope: !160, file: !1, line: 286, type: !18)
!165 = !DILocalVariable(name: "changed", scope: !160, file: !1, line: 287, type: !18)
!166 = !DILocalVariable(name: "ch", scope: !160, file: !1, line: 289, type: !18)
!167 = !DILocalVariable(name: "next", scope: !160, file: !1, line: 291, type: !18)
!168 = !DILocalVariable(name: "buf", scope: !160, file: !1, line: 308, type: !18)
!169 = !DILocalVariable(name: "out_idx", scope: !160, file: !1, line: 316, type: !18)
!170 = !DILocalVariable(name: "ch", scope: !160, file: !1, line: 318, type: !18)
!171 = !DILocalVariable(name: "next", scope: !160, file: !1, line: 320, type: !18)
!172 = !DILocation(line: 362, column: 5, scope: !155)
!173 = !DILocation(line: 362, scope: !155)
!174 = !DILocation(line: 363, column: 5, scope: !155)
!175 = !DILocation(line: 363, scope: !155)
!176 = !DILocation(line: 364, column: 5, scope: !155)
!177 = !DILocation(line: 372, column: 5, scope: !155)
!178 = !DILocation(line: 366, column: 15, scope: !155)
!179 = !DILocation(line: 367, column: 13, scope: !155)
!180 = !DILocation(line: 369, column: 26, scope: !155)
!181 = !DILocation(line: 370, column: 11, scope: !155)
!182 = distinct !DISubprogram(name: "codegen_interpolated_string", linkageName: "codegen_interpolated_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195}
!184 = !DILocalVariable(name: "result", scope: !182, file: !1, line: 376, type: !18)
!185 = !DILocalVariable(name: "current", scope: !182, file: !1, line: 377, type: !18)
!186 = !DILocalVariable(name: "in_expr", scope: !182, file: !1, line: 378, type: !18)
!187 = !DILocalVariable(name: "i", scope: !182, file: !1, line: 379, type: !18)
!188 = !DILocalVariable(name: "len", scope: !182, file: !1, line: 380, type: !18)
!189 = !DILocalVariable(name: "ch", scope: !182, file: !1, line: 382, type: !18)
!190 = !DILocalVariable(name: "next", scope: !182, file: !1, line: 385, type: !18)
!191 = !DILocalVariable(name: "processed", scope: !182, file: !1, line: 397, type: !18)
!192 = !DILocalVariable(name: "lit_val", scope: !182, file: !1, line: 398, type: !18)
!193 = !DILocalVariable(name: "expr_val", scope: !182, file: !1, line: 411, type: !18)
!194 = !DILocalVariable(name: "processed", scope: !182, file: !1, line: 422, type: !18)
!195 = !DILocalVariable(name: "lit_val", scope: !182, file: !1, line: 423, type: !18)
!196 = !DILocation(line: 376, column: 5, scope: !182)
!197 = !DILocation(line: 376, scope: !182)
!198 = !DILocation(line: 377, column: 5, scope: !182)
!199 = !DILocation(line: 377, scope: !182)
!200 = !DILocation(line: 378, column: 5, scope: !182)
!201 = !DILocation(line: 378, scope: !182)
!202 = !DILocation(line: 379, column: 5, scope: !182)
!203 = !DILocation(line: 379, scope: !182)
!204 = !DILocation(line: 380, column: 5, scope: !182)
!205 = !DILocation(line: 380, scope: !182)
!206 = !DILocation(line: 381, column: 5, scope: !182)
!207 = !DILocation(line: 382, column: 9, scope: !182)
!208 = !DILocation(line: 382, scope: !182)
!209 = !DILocation(line: 419, column: 11, scope: !182)
!210 = !DILocation(line: 408, column: 13, scope: !182)
!211 = !DILocation(line: 385, column: 17, scope: !182)
!212 = !DILocation(line: 385, scope: !182)
!213 = !DILocation(line: 393, column: 17, scope: !182)
!214 = !DILocation(line: 387, column: 29, scope: !182)
!215 = !DILocation(line: 388, column: 23, scope: !182)
!216 = !DILocation(line: 389, column: 21, scope: !182)
!217 = !DILocation(line: 391, column: 25, scope: !182)
!218 = !DILocation(line: 392, column: 19, scope: !182)
!219 = !DILocation(line: 404, column: 17, scope: !182)
!220 = !DILocation(line: 406, column: 21, scope: !182)
!221 = !DILocation(line: 407, column: 15, scope: !182)
!222 = !DILocation(line: 397, column: 21, scope: !182)
!223 = !DILocation(line: 397, scope: !182)
!224 = !DILocation(line: 398, column: 21, scope: !182)
!225 = !DILocation(line: 398, scope: !182)
!226 = !DILocation(line: 399, column: 28, scope: !182)
!227 = !DILocation(line: 400, column: 29, scope: !182)
!228 = !DILocation(line: 402, column: 25, scope: !182)
!229 = !DILocation(line: 403, column: 19, scope: !182)
!230 = !DILocation(line: 411, column: 13, scope: !182)
!231 = !DILocation(line: 411, scope: !182)
!232 = !DILocation(line: 412, column: 20, scope: !182)
!233 = !DILocation(line: 413, column: 21, scope: !182)
!234 = !DILocation(line: 414, column: 21, scope: !182)
!235 = !DILocation(line: 415, column: 15, scope: !182)
!236 = !DILocation(line: 416, column: 13, scope: !182)
!237 = !DILocation(line: 418, column: 17, scope: !182)
!238 = !DILocation(line: 422, column: 9, scope: !182)
!239 = !DILocation(line: 422, scope: !182)
!240 = !DILocation(line: 423, column: 9, scope: !182)
!241 = !DILocation(line: 423, scope: !182)
!242 = !DILocation(line: 424, column: 16, scope: !182)
!243 = !DILocation(line: 427, column: 9, scope: !182)
!244 = !DILocation(line: 429, column: 5, scope: !182)
!245 = !DILocation(line: 275, column: 5, scope: !246)
!246 = distinct !DISubprogram(name: "emit_string_with_len", linkageName: "emit_string_with_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!247 = !DILocation(line: 279, column: 5, scope: !160)
!248 = !DILocation(line: 279, scope: !160)
!249 = !DILocation(line: 281, column: 26, scope: !160)
!250 = !DILocation(line: 282, column: 9, scope: !160)
!251 = !DILocation(line: 285, column: 5, scope: !160)
!252 = !DILocation(line: 285, scope: !160)
!253 = !DILocation(line: 286, column: 5, scope: !160)
!254 = !DILocation(line: 286, scope: !160)
!255 = !DILocation(line: 287, column: 5, scope: !160)
!256 = !DILocation(line: 287, scope: !160)
!257 = !DILocation(line: 288, column: 5, scope: !160)
!258 = !DILocation(line: 289, column: 9, scope: !160)
!259 = !DILocation(line: 289, scope: !160)
!260 = !DILocation(line: 300, column: 11, scope: !160)
!261 = !DILocation(line: 291, column: 13, scope: !160)
!262 = !DILocation(line: 291, scope: !160)
!263 = !DILocation(line: 296, column: 17, scope: !160)
!264 = !DILocation(line: 299, column: 17, scope: !160)
!265 = !DILocation(line: 293, column: 25, scope: !160)
!266 = !DILocation(line: 294, column: 19, scope: !160)
!267 = !DILocation(line: 295, column: 25, scope: !160)
!268 = !DILocation(line: 304, column: 26, scope: !160)
!269 = !DILocation(line: 305, column: 9, scope: !160)
!270 = !DILocation(line: 308, column: 5, scope: !160)
!271 = !DILocation(line: 308, scope: !160)
!272 = !DILocation(line: 311, column: 26, scope: !160)
!273 = !DILocation(line: 312, column: 9, scope: !160)
!274 = !DILocation(line: 315, column: 7, scope: !160)
!275 = !DILocation(line: 316, column: 5, scope: !160)
!276 = !DILocation(line: 316, scope: !160)
!277 = !DILocation(line: 317, column: 5, scope: !160)
!278 = !DILocation(line: 318, column: 9, scope: !160)
!279 = !DILocation(line: 318, scope: !160)
!280 = !DILocation(line: 354, column: 11, scope: !160)
!281 = !DILocation(line: 357, column: 22, scope: !160)
!282 = !DILocation(line: 320, column: 13, scope: !160)
!283 = !DILocation(line: 320, scope: !160)
!284 = !DILocation(line: 349, column: 17, scope: !160)
!285 = !DILocation(line: 353, column: 17, scope: !160)
!286 = !DILocation(line: 323, column: 25, scope: !160)
!287 = !DILocation(line: 324, column: 19, scope: !160)
!288 = !DILocation(line: 325, column: 17, scope: !160)
!289 = !DILocation(line: 329, column: 25, scope: !160)
!290 = !DILocation(line: 330, column: 19, scope: !160)
!291 = !DILocation(line: 331, column: 17, scope: !160)
!292 = !DILocation(line: 335, column: 25, scope: !160)
!293 = !DILocation(line: 336, column: 19, scope: !160)
!294 = !DILocation(line: 337, column: 17, scope: !160)
!295 = !DILocation(line: 341, column: 25, scope: !160)
!296 = !DILocation(line: 342, column: 19, scope: !160)
!297 = !DILocation(line: 343, column: 17, scope: !160)
!298 = !DILocation(line: 347, column: 25, scope: !160)
!299 = !DILocation(line: 348, column: 19, scope: !160)
!300 = distinct !DISubprogram(name: "interp_concat", linkageName: "interp_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !301)
!301 = !{!302, !303, !304, !305, !306, !307}
!302 = !DILocalVariable(name: "fn_val", scope: !300, file: !1, line: 434, type: !18)
!303 = !DILocalVariable(name: "args", scope: !300, file: !1, line: 435, type: !18)
!304 = !DILocalVariable(name: "param_types", scope: !300, file: !1, line: 439, type: !18)
!305 = !DILocalVariable(name: "fn_ty", scope: !300, file: !1, line: 442, type: !18)
!306 = !DILocalVariable(name: "raw", scope: !300, file: !1, line: 443, type: !18)
!307 = !DILocalVariable(name: "fn_ty", scope: !300, file: !1, line: 446, type: !18)
!308 = !DILocation(line: 433, column: 17, scope: !300)
!309 = !DILocation(line: 434, column: 5, scope: !300)
!310 = !DILocation(line: 434, scope: !300)
!311 = !DILocation(line: 435, column: 5, scope: !300)
!312 = !DILocation(line: 435, scope: !300)
!313 = !DILocation(line: 439, column: 9, scope: !300)
!314 = !DILocation(line: 439, scope: !300)
!315 = !DILocation(line: 442, column: 9, scope: !300)
!316 = !DILocation(line: 442, scope: !300)
!317 = !DILocation(line: 443, column: 9, scope: !300)
!318 = !DILocation(line: 443, scope: !300)
!319 = !DILocation(line: 444, column: 9, scope: !300)
!320 = !DILocation(line: 446, column: 5, scope: !300)
!321 = !DILocation(line: 446, scope: !300)
!322 = !DILocation(line: 447, column: 5, scope: !300)
!323 = distinct !DISubprogram(name: "interp_eval_expr", linkageName: "interp_eval_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !324)
!324 = !{!325, !326, !327, !328, !329, !330, !331}
!325 = !DILocalVariable(name: "dot_pos", scope: !323, file: !1, line: 454, type: !18)
!326 = !DILocalVariable(name: "var_name", scope: !323, file: !1, line: 456, type: !18)
!327 = !DILocalVariable(name: "field_name", scope: !323, file: !1, line: 457, type: !18)
!328 = !DILocalVariable(name: "val", scope: !323, file: !1, line: 463, type: !18)
!329 = !DILocalVariable(name: "sym_type", scope: !323, file: !1, line: 466, type: !18)
!330 = !DILocalVariable(name: "loaded", scope: !323, file: !1, line: 468, type: !18)
!331 = !DILocalVariable(name: "loaded", scope: !323, file: !1, line: 471, type: !18)
!332 = !DILocation(line: 452, column: 9, scope: !323)
!333 = !DILocation(line: 454, column: 5, scope: !323)
!334 = !DILocation(line: 454, scope: !323)
!335 = !DILocation(line: 456, column: 9, scope: !323)
!336 = !DILocation(line: 456, scope: !323)
!337 = !DILocation(line: 457, column: 9, scope: !323)
!338 = !DILocation(line: 457, scope: !323)
!339 = !DILocation(line: 461, column: 9, scope: !323)
!340 = !DILocation(line: 463, column: 5, scope: !323)
!341 = !DILocation(line: 463, scope: !323)
!342 = !DILocation(line: 459, column: 13, scope: !323)
!343 = !DILocation(line: 474, column: 9, scope: !323)
!344 = !DILocation(line: 476, column: 5, scope: !323)
!345 = !DILocation(line: 466, column: 13, scope: !323)
!346 = !DILocation(line: 466, scope: !323)
!347 = !DILocation(line: 472, column: 13, scope: !323)
!348 = !DILocation(line: 468, column: 17, scope: !323)
!349 = !DILocation(line: 468, scope: !323)
!350 = !DILocation(line: 469, column: 17, scope: !323)
!351 = !DILocation(line: 471, column: 13, scope: !323)
!352 = !DILocation(line: 471, scope: !323)
!353 = distinct !DISubprogram(name: "interp_has_paren", linkageName: "interp_has_paren", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !354)
!354 = !{!355, !356}
!355 = !DILocalVariable(name: "i", scope: !353, file: !1, line: 480, type: !18)
!356 = !DILocalVariable(name: "len", scope: !353, file: !1, line: 481, type: !18)
!357 = !DILocation(line: 480, column: 5, scope: !353)
!358 = !DILocation(line: 480, scope: !353)
!359 = !DILocation(line: 481, column: 5, scope: !353)
!360 = !DILocation(line: 481, scope: !353)
!361 = !DILocation(line: 482, column: 5, scope: !353)
!362 = !DILocation(line: 486, column: 5, scope: !353)
!363 = !DILocation(line: 483, column: 67, scope: !353)
!364 = !DILocation(line: 484, column: 11, scope: !353)
!365 = distinct !DISubprogram(name: "interp_find_dot", linkageName: "interp_find_dot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !366)
!366 = !{!367, !368}
!367 = !DILocalVariable(name: "i", scope: !365, file: !1, line: 569, type: !18)
!368 = !DILocalVariable(name: "len", scope: !365, file: !1, line: 570, type: !18)
!369 = !DILocation(line: 565, column: 5, scope: !370)
!370 = distinct !DISubprogram(name: "interp_guess_field_type", linkageName: "interp_guess_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!371 = !DILocation(line: 569, column: 5, scope: !365)
!372 = !DILocation(line: 569, scope: !365)
!373 = !DILocation(line: 570, column: 5, scope: !365)
!374 = !DILocation(line: 570, scope: !365)
!375 = !DILocation(line: 571, column: 5, scope: !365)
!376 = !DILocation(line: 575, column: 5, scope: !365)
!377 = !DILocation(line: 572, column: 25, scope: !365)
!378 = !DILocation(line: 573, column: 11, scope: !365)
!379 = distinct !DISubprogram(name: "interp_eval_field", linkageName: "interp_eval_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !380)
!380 = !{!381, !382, !383, !384, !385, !386, !387}
!381 = !DILocalVariable(name: "var_type", scope: !379, file: !1, line: 490, type: !18)
!382 = !DILocalVariable(name: "getter", scope: !379, file: !1, line: 494, type: !18)
!383 = !DILocalVariable(name: "fn_val", scope: !379, file: !1, line: 495, type: !18)
!384 = !DILocalVariable(name: "recv", scope: !379, file: !1, line: 499, type: !18)
!385 = !DILocalVariable(name: "args", scope: !379, file: !1, line: 508, type: !18)
!386 = !DILocalVariable(name: "fn_ty", scope: !379, file: !1, line: 510, type: !18)
!387 = !DILocalVariable(name: "field_val", scope: !379, file: !1, line: 511, type: !18)
!388 = !DILocation(line: 490, column: 5, scope: !379)
!389 = !DILocation(line: 490, scope: !379)
!390 = !DILocation(line: 492, column: 9, scope: !379)
!391 = !DILocation(line: 494, column: 5, scope: !379)
!392 = !DILocation(line: 494, scope: !379)
!393 = !DILocation(line: 495, column: 5, scope: !379)
!394 = !DILocation(line: 495, scope: !379)
!395 = !DILocation(line: 497, column: 16, scope: !379)
!396 = !DILocation(line: 499, column: 5, scope: !379)
!397 = !DILocation(line: 499, scope: !379)
!398 = !DILocation(line: 504, column: 18, scope: !379)
!399 = !DILocation(line: 502, column: 18, scope: !379)
!400 = !DILocation(line: 507, column: 25, scope: !379)
!401 = !DILocation(line: 508, column: 5, scope: !379)
!402 = !DILocation(line: 508, scope: !379)
!403 = !DILocation(line: 510, column: 5, scope: !379)
!404 = !DILocation(line: 510, scope: !379)
!405 = !DILocation(line: 511, column: 5, scope: !379)
!406 = !DILocation(line: 511, scope: !379)
!407 = !DILocation(line: 512, column: 5, scope: !379)
!408 = distinct !DISubprogram(name: "interp_to_string", linkageName: "interp_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !409)
!409 = !{!410, !411, !412, !413, !414, !415, !416, !417, !418, !419, !420, !421, !422}
!410 = !DILocalVariable(name: "fn_val", scope: !408, file: !1, line: 518, type: !18)
!411 = !DILocalVariable(name: "trunc", scope: !408, file: !1, line: 519, type: !18)
!412 = !DILocalVariable(name: "args", scope: !408, file: !1, line: 520, type: !18)
!413 = !DILocalVariable(name: "ptypes", scope: !408, file: !1, line: 523, type: !18)
!414 = !DILocalVariable(name: "fn_ty", scope: !408, file: !1, line: 525, type: !18)
!415 = !DILocalVariable(name: "raw", scope: !408, file: !1, line: 526, type: !18)
!416 = !DILocalVariable(name: "fn_ty", scope: !408, file: !1, line: 529, type: !18)
!417 = !DILocalVariable(name: "fn_val", scope: !408, file: !1, line: 532, type: !18)
!418 = !DILocalVariable(name: "args", scope: !408, file: !1, line: 533, type: !18)
!419 = !DILocalVariable(name: "ptypes", scope: !408, file: !1, line: 536, type: !18)
!420 = !DILocalVariable(name: "fn_ty", scope: !408, file: !1, line: 538, type: !18)
!421 = !DILocalVariable(name: "raw", scope: !408, file: !1, line: 539, type: !18)
!422 = !DILocalVariable(name: "fn_ty", scope: !408, file: !1, line: 542, type: !18)
!423 = !DILocation(line: 516, column: 45, scope: !408)
!424 = !DILocation(line: 518, column: 9, scope: !408)
!425 = !DILocation(line: 518, scope: !408)
!426 = !DILocation(line: 519, column: 9, scope: !408)
!427 = !DILocation(line: 519, scope: !408)
!428 = !DILocation(line: 520, column: 9, scope: !408)
!429 = !DILocation(line: 520, scope: !408)
!430 = !DILocation(line: 530, column: 9, scope: !408)
!431 = !DILocation(line: 532, column: 5, scope: !408)
!432 = !DILocation(line: 532, scope: !408)
!433 = !DILocation(line: 533, column: 5, scope: !408)
!434 = !DILocation(line: 533, scope: !408)
!435 = !DILocation(line: 523, column: 13, scope: !408)
!436 = !DILocation(line: 523, scope: !408)
!437 = !DILocation(line: 525, column: 13, scope: !408)
!438 = !DILocation(line: 525, scope: !408)
!439 = !DILocation(line: 526, column: 13, scope: !408)
!440 = !DILocation(line: 526, scope: !408)
!441 = !DILocation(line: 527, column: 13, scope: !408)
!442 = !DILocation(line: 529, column: 9, scope: !408)
!443 = !DILocation(line: 529, scope: !408)
!444 = !DILocation(line: 536, column: 9, scope: !408)
!445 = !DILocation(line: 536, scope: !408)
!446 = !DILocation(line: 538, column: 9, scope: !408)
!447 = !DILocation(line: 538, scope: !408)
!448 = !DILocation(line: 539, column: 9, scope: !408)
!449 = !DILocation(line: 539, scope: !408)
!450 = !DILocation(line: 540, column: 9, scope: !408)
!451 = !DILocation(line: 542, column: 5, scope: !408)
!452 = !DILocation(line: 542, scope: !408)
!453 = !DILocation(line: 543, column: 5, scope: !408)
!454 = !DILocation(line: 547, column: 44, scope: !370)
!455 = !DILocation(line: 548, column: 45, scope: !370)
!456 = !DILocation(line: 549, column: 46, scope: !370)
!457 = !DILocation(line: 550, column: 47, scope: !370)
!458 = !DILocation(line: 551, column: 44, scope: !370)
!459 = !DILocation(line: 552, column: 43, scope: !370)
!460 = !DILocation(line: 553, column: 45, scope: !370)
!461 = !DILocation(line: 554, column: 51, scope: !370)
!462 = !DILocation(line: 555, column: 44, scope: !370)
!463 = !DILocation(line: 556, column: 43, scope: !370)
!464 = !DILocation(line: 557, column: 44, scope: !370)
!465 = !DILocation(line: 558, column: 51, scope: !370)
!466 = !DILocation(line: 559, column: 50, scope: !370)
!467 = !DILocation(line: 560, column: 48, scope: !370)
!468 = !DILocation(line: 561, column: 46, scope: !370)
!469 = !DILocation(line: 562, column: 44, scope: !370)
!470 = !DILocation(line: 563, column: 42, scope: !370)
!471 = !DILocation(line: 564, column: 52, scope: !370)
