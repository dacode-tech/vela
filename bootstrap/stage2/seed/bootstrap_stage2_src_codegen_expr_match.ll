; ModuleID = 'bootstrap/stage2/src/codegen/expr_match.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_match.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"subj.int\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"tag.mask\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"subj.int\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"subj.int\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.22 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.end\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.arm\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ctor.ptr\00" }>
@.vstr.33 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ctag.ptr\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ctag.i8\00" }>
@.vstr.35 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"ctag\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.val\00" }>
@.vstr.37 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.cmp\00" }>
@.vstr.38 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"match.next\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"subj.ptr2\00" }>
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.ptr\00" }>
@.vstr.41 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"payload\00" }>
@.vstr.42 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"subj.int2\00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"payload\00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"arm.int\00" }>
@.vstr.45 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.val\00" }>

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

declare i64 @abi_set_fn_ret(i64)

declare i64 @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @digit_str(i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @push_scope(i64)

declare i64 @pop_scope(i64)

declare i64 @define_sym_typed(i64, i64, i64, i64, i64)

define i64 @codegen_match(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %e = alloca i64, align 8
  store i64 %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !83, !tbaa !84
  %e2 = load i64, ptr %e, align 8, !dbg !83, !tbaa !84
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !83
  %subject = load i64, ptr %field, align 8, !dbg !83
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %subject), !dbg !83
  %subject3 = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %subject3, align 8, !dbg !83
    #dbg_declare(ptr %subject3, !6, !DIExpression(), !88)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !89, !tbaa !84
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !89
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 22, !dbg !89
  %current_fn = load i64, ptr %field6, align 8, !dbg !89
  %fn_val = alloca i64, align 8, !dbg !89
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !89
    #dbg_declare(ptr %fn_val, !8, !DIExpression(), !90)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !91, !tbaa !84
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !91
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !91
  %builder = load i64, ptr %field9, align 8, !dbg !91
  %b = alloca i64, align 8, !dbg !91
  store i64 %builder, ptr %b, align 8, !dbg !91
    #dbg_declare(ptr %b, !9, !DIExpression(), !92)
  %e10 = load i64, ptr %e, align 8, !dbg !93, !tbaa !84
  %s.ptr11 = inttoptr i64 %e10 to ptr, !dbg !93
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !93
  %arms = load i64, ptr %field12, align 8, !dbg !93
  %arms13 = alloca i64, align 8, !dbg !93
  store i64 %arms, ptr %arms13, align 8, !dbg !93
    #dbg_declare(ptr %arms13, !10, !DIExpression(), !94)
  %call14 = call i64 @List.len(i64 %arms), !dbg !95
  %arm_count = alloca i64, align 8, !dbg !95
  store i64 %call14, ptr %arm_count, align 8, !dbg !95
    #dbg_declare(ptr %arm_count, !11, !DIExpression(), !96)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !97, !tbaa !84
  %call16 = call i64 @codegen_target_ty_size(i64 %ctx15), !dbg !97
  %call17 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !97
  %result_ptr = alloca i64, align 8, !dbg !97
  store i64 %call17, ptr %result_ptr, align 8, !dbg !97
    #dbg_declare(ptr %result_ptr, !12, !DIExpression(), !98)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !97, !tbaa !84
  %call19 = call i64 @codegen_target_ty_size(i64 %ctx18), !dbg !97
  %call20 = call i64 @LLVMConstInt(i64 %call19, i64 0, i64 0), !dbg !97
  %call21 = call i64 @LLVMBuildStore(i64 %builder, i64 %call20, i64 %call17), !dbg !97
  %eq = icmp eq i64 %call14, 0, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !99, !tbaa !84
  %call23 = call i64 @codegen_target_ty_size(i64 %ctx22), !dbg !99
  %call24 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call23, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !99
  ret i64 %call24, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %match_enum_type = alloca i64, align 8, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %match_enum_type, align 8, !dbg !100, !tbaa !84
    #dbg_declare(ptr %match_enum_type, !13, !DIExpression(), !101)
  %si = alloca i64, align 8, !dbg !102
  store i64 0, ptr %si, align 8, !dbg !102
  br label %for.cond, !dbg !102

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %si, align 8, !dbg !102
  %cmp = icmp slt i64 %i, %call14, !dbg !102
  br i1 %cmp, label %for.body, label %for.end, !dbg !102

for.body:                                         ; preds = %for.cond
  %match_enum_type25 = load i64, ptr %match_enum_type, align 8, !dbg !102, !tbaa !84
  %streq = call i64 @str_eq(i64 %match_enum_type25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !102
  %cond26 = trunc i64 %streq to i1, !dbg !102
  br i1 %cond26, label %then27, label %else28, !dbg !102

for.inc:                                          ; preds = %merge29
  %i.cur = load i64, ptr %si, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %si, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.end:                                          ; preds = %for.cond
  %tag69 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %tag69, align 8, !dbg !104, !tbaa !84
    #dbg_declare(ptr %tag69, !16, !DIExpression(), !105)
  %is_payload_enum = alloca i64, align 8, !dbg !106
  store i64 0, ptr %is_payload_enum, align 8, !dbg !106, !tbaa !84
    #dbg_declare(ptr %is_payload_enum, !17, !DIExpression(), !107)
  %call70 = call i64 @abi_is_typed(), !dbg !106
  %ne = icmp ne i64 %call70, 0, !dbg !106
  %ne.i64 = zext i1 %ne to i64, !dbg !106
  %and.l = trunc i64 %ne.i64 to i1, !dbg !106
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !106

then27:                                           ; preds = %for.body
  %si30 = load i64, ptr %si, align 8, !dbg !108, !tbaa !84
  %idx = call i64 @List.__index(i64 %arms, i64 %si30), !dbg !108
  %scan_arm = alloca i64, align 8, !dbg !108
  store i64 %idx, ptr %scan_arm, align 8, !dbg !108
    #dbg_declare(ptr %scan_arm, !14, !DIExpression(), !109)
  %call31 = call i64 @MatchArm.__field_get_pattern(i64 %idx), !dbg !110
  %scan_pat = alloca i64, align 8, !dbg !110
  store i64 %call31, ptr %scan_pat, align 8, !dbg !110
    #dbg_declare(ptr %scan_pat, !15, !DIExpression(), !111)
  %match.res = alloca i64, align 8, !dbg !110
  store i64 0, ptr %match.res, align 8, !dbg !110
  %tag = and i64 %call31, 255, !dbg !110
  %match.cmp = icmp eq i64 %tag, 7, !dbg !110
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !110

else28:                                           ; preds = %for.body
  br label %merge29, !dbg !103

merge29:                                          ; preds = %else28, %match.end
  %ifval = phi i64 [ %match.val68, %match.end ], [ 0, %else28 ], !dbg !103
  br label %for.inc, !dbg !103

match.end:                                        ; preds = %match.arm67, %match.end59, %match.end35
  %match.val68 = load i64, ptr %match.res, align 8, !dbg !103
  br label %merge29, !dbg !103

match.arm:                                        ; preds = %then27
  %payload = ashr i64 %call31, 8, !dbg !110
  %call32 = call i64 @CallExpr.__field_get_func(i64 %payload), !dbg !110
  %match.res33 = alloca i64, align 8, !dbg !110
  store i64 0, ptr %match.res33, align 8, !dbg !110
  %tag34 = and i64 %call32, 255, !dbg !110
  %match.cmp37 = icmp eq i64 %tag34, 8, !dbg !110
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !110

match.next:                                       ; preds = %then27
  %match.cmp53 = icmp eq i64 %tag, 8, !dbg !112
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !112

match.end35:                                      ; preds = %match.arm50, %match.end43
  %match.val51 = load i64, ptr %match.res33, align 8, !dbg !112
  store i64 %match.val51, ptr %match.res, align 8, !dbg !112
  br label %match.end, !dbg !112

match.arm36:                                      ; preds = %match.arm
  %payload39 = ashr i64 %call32, 8, !dbg !110
  %call40 = call i64 @FieldExpr.__field_get_x(i64 %payload39), !dbg !110
  %match.res41 = alloca i64, align 8, !dbg !110
  store i64 0, ptr %match.res41, align 8, !dbg !110
  %tag42 = and i64 %call40, 255, !dbg !110
  %match.cmp45 = icmp eq i64 %tag42, 0, !dbg !110
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !110

match.next38:                                     ; preds = %match.arm
  br label %match.arm50, !dbg !112

match.end43:                                      ; preds = %match.arm49, %match.arm44
  %match.val = load i64, ptr %match.res41, align 8, !dbg !112
  store i64 %match.val, ptr %match.res33, align 8, !dbg !112
  br label %match.end35, !dbg !112

match.arm44:                                      ; preds = %match.arm36
  %payload47 = ashr i64 %call40, 8, !dbg !110
  %call48 = call i64 @IdentExpr.__field_get_name(i64 %payload47), !dbg !112
  store i64 %call48, ptr %match_enum_type, align 8, !dbg !112, !tbaa !84
  store i64 %call48, ptr %match.res41, align 8, !dbg !112
  br label %match.end43, !dbg !112

match.next46:                                     ; preds = %match.arm36
  br label %match.arm49, !dbg !112

match.arm49:                                      ; preds = %match.next46
  br label %match.end43, !dbg !112

match.arm50:                                      ; preds = %match.next38
  br label %match.end35, !dbg !112

match.arm52:                                      ; preds = %match.next
  %payload55 = ashr i64 %call31, 8, !dbg !112
  %call56 = call i64 @FieldExpr.__field_get_x(i64 %payload55), !dbg !112
  %match.res57 = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res57, align 8, !dbg !112
  %tag58 = and i64 %call56, 255, !dbg !112
  %match.cmp61 = icmp eq i64 %tag58, 0, !dbg !112
  br i1 %match.cmp61, label %match.arm60, label %match.next62, !dbg !112

match.next54:                                     ; preds = %match.next
  br label %match.arm67, !dbg !103

match.end59:                                      ; preds = %match.arm65, %match.arm60
  %match.val66 = load i64, ptr %match.res57, align 8, !dbg !103
  store i64 %match.val66, ptr %match.res, align 8, !dbg !103
  br label %match.end, !dbg !103

match.arm60:                                      ; preds = %match.arm52
  %payload63 = ashr i64 %call56, 8, !dbg !112
  %call64 = call i64 @IdentExpr.__field_get_name(i64 %payload63), !dbg !103
  store i64 %call64, ptr %match_enum_type, align 8, !dbg !103, !tbaa !84
  store i64 %call64, ptr %match.res57, align 8, !dbg !103
  br label %match.end59, !dbg !103

match.next62:                                     ; preds = %match.arm52
  br label %match.arm65, !dbg !103

match.arm65:                                      ; preds = %match.next62
  br label %match.end59, !dbg !103

match.arm67:                                      ; preds = %match.next54
  br label %match.end, !dbg !103

and.rhs:                                          ; preds = %for.end
  %match_enum_type71 = load i64, ptr %match_enum_type, align 8, !dbg !106, !tbaa !84
  %streq72 = call i64 @str_eq(i64 %match_enum_type71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !106
  %strne.cmp = icmp eq i64 %streq72, 0, !dbg !106
  %strne = zext i1 %strne.cmp to i64, !dbg !106
  %and.r = trunc i64 %strne to i1, !dbg !106
  br label %and.merge, !dbg !106

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !106
  %cond73 = trunc i64 %and to i1, !dbg !106
  br i1 %cond73, label %then74, label %else75, !dbg !106

then74:                                           ; preds = %and.merge
  %enum_ty = alloca i64, align 8, !dbg !113
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !113, !tbaa !84
  %match_enum_type78 = load i64, ptr %match_enum_type, align 8, !dbg !113, !tbaa !84
  %call79 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx77, i64 %match_enum_type78), !dbg !113
  store i64 %call79, ptr %enum_ty, align 8, !dbg !113, !tbaa !84
    #dbg_declare(ptr %enum_ty, !18, !DIExpression(), !114)
  %enum_ty80 = load i64, ptr %enum_ty, align 8, !dbg !113, !tbaa !84
  %eq81 = icmp eq i64 %enum_ty80, 0, !dbg !113
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !113
  %and.l83 = trunc i64 %eq.i6482 to i1, !dbg !113
  br i1 %and.l83, label %and.rhs84, label %and.merge85, !dbg !113

else75:                                           ; preds = %and.merge
  %ctx248 = load i64, ptr %ctx, align 8, !dbg !115, !tbaa !84
  %call249 = call i64 @codegen_target_ty_size(i64 %ctx248), !dbg !115
  %call250 = call i64 @LLVMConstInt(i64 %call249, i64 255, i64 0), !dbg !115
  %mask251 = alloca i64, align 8, !dbg !115
  store i64 %call250, ptr %mask251, align 8, !dbg !115
    #dbg_declare(ptr %mask251, !35, !DIExpression(), !116)
  %tag_subj2 = alloca i64, align 8, !dbg !117
  store i64 0, ptr %tag_subj2, align 8, !dbg !117, !tbaa !84
    #dbg_declare(ptr %tag_subj2, !36, !DIExpression(), !118)
  %call252 = call i64 @LLVMTypeOf(i64 %call), !dbg !117
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !117, !tbaa !84
  %s.ptr254 = inttoptr i64 %ctx253 to ptr, !dbg !117
  %field255 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr254, i32 0, i32 13, !dbg !117
  %ty_ptr256 = load i64, ptr %field255, align 8, !dbg !117
  %eq257 = icmp eq i64 %call252, %ty_ptr256, !dbg !117
  %eq.i64258 = zext i1 %eq257 to i64, !dbg !117
  %cond259 = trunc i64 %eq.i64258 to i1, !dbg !117
  br i1 %cond259, label %then260, label %else261, !dbg !117

merge76:                                          ; preds = %merge262, %merge131
  %ifval269 = phi i64 [ %ifval247, %merge131 ], [ %call268, %merge262 ], !dbg !119
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !120, !tbaa !84
  %s.ptr271 = inttoptr i64 %ctx270 to ptr, !dbg !120
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr271, i32 0, i32 0, !dbg !120
  %llvm_ctx273 = load i64, ptr %field272, align 8, !dbg !120
  %call274 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx273, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !120
  %merge_bb = alloca i64, align 8, !dbg !120
  store i64 %call274, ptr %merge_bb, align 8, !dbg !120
    #dbg_declare(ptr %merge_bb, !37, !DIExpression(), !121)
  %done = alloca i64, align 8, !dbg !122
  store i64 0, ptr %done, align 8, !dbg !122, !tbaa !84
    #dbg_declare(ptr %done, !38, !DIExpression(), !123)
  %ai = alloca i64, align 8, !dbg !124
  store i64 0, ptr %ai, align 8, !dbg !124
  br label %for.cond275, !dbg !124

and.rhs84:                                        ; preds = %then74
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !113, !tbaa !84
  %match_enum_type87 = load i64, ptr %match_enum_type, align 8, !dbg !113, !tbaa !84
  %call88 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx86, i64 %match_enum_type87), !dbg !113
  %and.r89 = trunc i64 %call88 to i1, !dbg !113
  br label %and.merge85, !dbg !113

and.merge85:                                      ; preds = %and.rhs84, %then74
  %and90 = phi i64 [ 0, %then74 ], [ %call88, %and.rhs84 ], !dbg !113
  %cond91 = trunc i64 %and90 to i1, !dbg !113
  br i1 %cond91, label %then92, label %else93, !dbg !113

then92:                                           ; preds = %and.merge85
  %match_enum_type95 = load i64, ptr %match_enum_type, align 8, !dbg !125, !tbaa !84
  %call96 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %match_enum_type95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !125
  %ename = alloca i64, align 8, !dbg !125
  store i64 %call96, ptr %ename, align 8, !dbg !125
    #dbg_declare(ptr %ename, !19, !DIExpression(), !126)
  %etypes = alloca i64, align 8, !dbg !127
  %call97 = call i64 @List.new(), !dbg !127
  store i64 %call97, ptr %etypes, align 8, !dbg !127, !tbaa !84
    #dbg_declare(ptr %etypes, !20, !DIExpression(), !128)
  %etypes98 = load i64, ptr %etypes, align 8, !dbg !127, !tbaa !84
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !127, !tbaa !84
  %s.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !127
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 7, !dbg !127
  %ty_i8 = load i64, ptr %field101, align 8, !dbg !127
  %call102 = call i64 @List.push(i64 %etypes98, i64 %ty_i8), !dbg !127
  %etypes103 = load i64, ptr %etypes, align 8, !dbg !127, !tbaa !84
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !127, !tbaa !84
  %call105 = call i64 @codegen_target_ty_size(i64 %ctx104), !dbg !127
  %call106 = call i64 @List.push(i64 %etypes103, i64 %call105), !dbg !127
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !84
  %s.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !129
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 0, !dbg !129
  %llvm_ctx = load i64, ptr %field109, align 8, !dbg !129
  %etypes110 = load i64, ptr %etypes, align 8, !dbg !129, !tbaa !84
  %call111 = call i64 @vela_make_named_struct_typed(i64 %llvm_ctx, i64 %call96, i64 %etypes110, i64 0), !dbg !129
  store i64 %call111, ptr %enum_ty, align 8, !dbg !129, !tbaa !84
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !84
  %match_enum_type113 = load i64, ptr %match_enum_type, align 8, !dbg !129, !tbaa !84
  %enum_ty114 = load i64, ptr %enum_ty, align 8, !dbg !129, !tbaa !84
  %call115 = call i64 @CodegenCtx.register_enum_llvm_type(i64 %ctx112, i64 %match_enum_type113, i64 %enum_ty114), !dbg !129
  br label %merge94, !dbg !129

else93:                                           ; preds = %and.merge85
  br label %merge94, !dbg !129

merge94:                                          ; preds = %else93, %then92
  %ifval116 = phi i64 [ %call115, %then92 ], [ 0, %else93 ], !dbg !129
  %enum_ty117 = load i64, ptr %enum_ty, align 8, !dbg !129, !tbaa !84
  %ne118 = icmp ne i64 %enum_ty117, 0, !dbg !129
  %ne.i64119 = zext i1 %ne118 to i64, !dbg !129
  %and.l120 = trunc i64 %ne.i64119 to i1, !dbg !129
  br i1 %and.l120, label %and.rhs121, label %and.merge122, !dbg !129

and.rhs121:                                       ; preds = %merge94
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !84
  %match_enum_type124 = load i64, ptr %match_enum_type, align 8, !dbg !129, !tbaa !84
  %call125 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx123, i64 %match_enum_type124), !dbg !129
  %and.r126 = trunc i64 %call125 to i1, !dbg !129
  br label %and.merge122, !dbg !129

and.merge122:                                     ; preds = %and.rhs121, %merge94
  %and127 = phi i64 [ 0, %merge94 ], [ %call125, %and.rhs121 ], !dbg !129
  %cond128 = trunc i64 %and127 to i1, !dbg !129
  br i1 %cond128, label %then129, label %else130, !dbg !129

then129:                                          ; preds = %and.merge122
  store i64 1, ptr %is_payload_enum, align 8, !dbg !130, !tbaa !84
  %zero_val = alloca i64, align 8, !dbg !131
  store i64 0, ptr %zero_val, align 8, !dbg !131, !tbaa !84
    #dbg_declare(ptr %zero_val, !21, !DIExpression(), !132)
  %call132 = call i64 @LLVMTypeOf(i64 %call), !dbg !131
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !131, !tbaa !84
  %s.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !131
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 13, !dbg !131
  %ty_ptr = load i64, ptr %field135, align 8, !dbg !131
  %eq136 = icmp eq i64 %call132, %ty_ptr, !dbg !131
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !131
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !131
  br i1 %cond138, label %then139, label %else140, !dbg !131

else130:                                          ; preds = %and.merge122
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !133, !tbaa !84
  %call228 = call i64 @codegen_target_ty_size(i64 %ctx227), !dbg !133
  %call229 = call i64 @LLVMConstInt(i64 %call228, i64 255, i64 0), !dbg !133
  %mask = alloca i64, align 8, !dbg !133
  store i64 %call229, ptr %mask, align 8, !dbg !133
    #dbg_declare(ptr %mask, !33, !DIExpression(), !134)
  %tag_subj = alloca i64, align 8, !dbg !135
  store i64 0, ptr %tag_subj, align 8, !dbg !135, !tbaa !84
    #dbg_declare(ptr %tag_subj, !34, !DIExpression(), !136)
  %call230 = call i64 @LLVMTypeOf(i64 %call), !dbg !135
  %ctx231 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !84
  %s.ptr232 = inttoptr i64 %ctx231 to ptr, !dbg !135
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr232, i32 0, i32 13, !dbg !135
  %ty_ptr234 = load i64, ptr %field233, align 8, !dbg !135
  %eq235 = icmp eq i64 %call230, %ty_ptr234, !dbg !135
  %eq.i64236 = zext i1 %eq235 to i64, !dbg !135
  %cond237 = trunc i64 %eq.i64236 to i1, !dbg !135
  br i1 %cond237, label %then238, label %else239, !dbg !135

merge131:                                         ; preds = %merge240, %merge213
  %ifval247 = phi i64 [ %call226, %merge213 ], [ %call246, %merge240 ], !dbg !137
  br label %merge76, !dbg !137

then139:                                          ; preds = %then129
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !138, !tbaa !84
  %s.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !138
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 13, !dbg !138
  %ty_ptr145 = load i64, ptr %field144, align 8, !dbg !138
  %call146 = call i64 @LLVMConstNull(i64 %ty_ptr145), !dbg !138
  store i64 %call146, ptr %zero_val, align 8, !dbg !138, !tbaa !84
  br label %merge141, !dbg !138

else140:                                          ; preds = %then129
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !139, !tbaa !84
  %call148 = call i64 @codegen_target_ty_size(i64 %ctx147), !dbg !139
  %call149 = call i64 @LLVMConstInt(i64 %call148, i64 0, i64 0), !dbg !139
  store i64 %call149, ptr %zero_val, align 8, !dbg !139, !tbaa !84
  br label %merge141, !dbg !139

merge141:                                         ; preds = %else140, %then139
  %ifval150 = phi i64 [ %call146, %then139 ], [ %call149, %else140 ], !dbg !139
  %zero_val151 = load i64, ptr %zero_val, align 8, !dbg !140, !tbaa !84
  %call152 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call, i64 %zero_val151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !140
  %is_null = alloca i64, align 8, !dbg !140
  store i64 %call152, ptr %is_null, align 8, !dbg !140
    #dbg_declare(ptr %is_null, !22, !DIExpression(), !141)
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !142, !tbaa !84
  %s.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !142
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 0, !dbg !142
  %llvm_ctx156 = load i64, ptr %field155, align 8, !dbg !142
  %call157 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx156, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !142
  %gep_bb = alloca i64, align 8, !dbg !142
  store i64 %call157, ptr %gep_bb, align 8, !dbg !142
    #dbg_declare(ptr %gep_bb, !23, !DIExpression(), !143)
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !144, !tbaa !84
  %s.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !144
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 0, !dbg !144
  %llvm_ctx161 = load i64, ptr %field160, align 8, !dbg !144
  %call162 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx161, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !144
  %null_bb = alloca i64, align 8, !dbg !144
  store i64 %call162, ptr %null_bb, align 8, !dbg !144
    #dbg_declare(ptr %null_bb, !24, !DIExpression(), !145)
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !84
  %s.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !146
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 0, !dbg !146
  %llvm_ctx166 = load i64, ptr %field165, align 8, !dbg !146
  %call167 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx166, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !146
  %done_bb = alloca i64, align 8, !dbg !146
  store i64 %call167, ptr %done_bb, align 8, !dbg !146
    #dbg_declare(ptr %done_bb, !25, !DIExpression(), !147)
  %call168 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call152, i64 %call162, i64 %call157), !dbg !146
  %call169 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call157), !dbg !146
  %subject_ptr = alloca i64, align 8, !dbg !148
  store i64 0, ptr %subject_ptr, align 8, !dbg !148, !tbaa !84
    #dbg_declare(ptr %subject_ptr, !26, !DIExpression(), !149)
  %call170 = call i64 @LLVMTypeOf(i64 %call), !dbg !148
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !148, !tbaa !84
  %s.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !148
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 13, !dbg !148
  %ty_ptr174 = load i64, ptr %field173, align 8, !dbg !148
  %eq175 = icmp eq i64 %call170, %ty_ptr174, !dbg !148
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !148
  %cond177 = trunc i64 %eq.i64176 to i1, !dbg !148
  br i1 %cond177, label %then178, label %else179, !dbg !148

then178:                                          ; preds = %merge141
  store i64 %call, ptr %subject_ptr, align 8, !dbg !150, !tbaa !84
  br label %merge180, !dbg !150

else179:                                          ; preds = %merge141
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !151, !tbaa !84
  %s.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !151
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 13, !dbg !151
  %ty_ptr184 = load i64, ptr %field183, align 8, !dbg !151
  %call185 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call, i64 %ty_ptr184, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !151
  store i64 %call185, ptr %subject_ptr, align 8, !dbg !151, !tbaa !84
  br label %merge180, !dbg !151

merge180:                                         ; preds = %else179, %then178
  %ifval186 = phi i64 [ %call, %then178 ], [ %call185, %else179 ], !dbg !151
  %enum_ty187 = load i64, ptr %enum_ty, align 8, !dbg !152, !tbaa !84
  %subject_ptr188 = load i64, ptr %subject_ptr, align 8, !dbg !152, !tbaa !84
  %call189 = call i64 @vela_build_struct_gep(i64 %builder, i64 %enum_ty187, i64 %subject_ptr188, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !152
  %tag_gep = alloca i64, align 8, !dbg !152
  store i64 %call189, ptr %tag_gep, align 8, !dbg !152
    #dbg_declare(ptr %tag_gep, !27, !DIExpression(), !153)
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !84
  %s.ptr191 = inttoptr i64 %ctx190 to ptr, !dbg !154
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 7, !dbg !154
  %ty_i8193 = load i64, ptr %field192, align 8, !dbg !154
  %call194 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_i8193, i64 %call189, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !154
  %tag_i8 = alloca i64, align 8, !dbg !154
  store i64 %call194, ptr %tag_i8, align 8, !dbg !154
    #dbg_declare(ptr %tag_i8, !28, !DIExpression(), !155)
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !156, !tbaa !84
  %call196 = call i64 @codegen_target_ty_size(i64 %ctx195), !dbg !156
  %call197 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call194, i64 %call196, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !156
  %tag_from_gep = alloca i64, align 8, !dbg !156
  store i64 %call197, ptr %tag_from_gep, align 8, !dbg !156
    #dbg_declare(ptr %tag_from_gep, !29, !DIExpression(), !157)
  %call198 = call i64 @LLVMBuildBr(i64 %builder, i64 %call167), !dbg !156
  %call199 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call162), !dbg !156
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !158, !tbaa !84
  %call201 = call i64 @codegen_target_ty_size(i64 %ctx200), !dbg !158
  %call202 = call i64 @LLVMConstInt(i64 %call201, i64 255, i64 0), !dbg !158
  %mask_val = alloca i64, align 8, !dbg !158
  store i64 %call202, ptr %mask_val, align 8, !dbg !158
    #dbg_declare(ptr %mask_val, !30, !DIExpression(), !159)
  %subject_int = alloca i64, align 8, !dbg !160
  store i64 0, ptr %subject_int, align 8, !dbg !160, !tbaa !84
    #dbg_declare(ptr %subject_int, !31, !DIExpression(), !161)
  %call203 = call i64 @LLVMTypeOf(i64 %call), !dbg !160
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !84
  %s.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !160
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 13, !dbg !160
  %ty_ptr207 = load i64, ptr %field206, align 8, !dbg !160
  %eq208 = icmp eq i64 %call203, %ty_ptr207, !dbg !160
  %eq.i64209 = zext i1 %eq208 to i64, !dbg !160
  %cond210 = trunc i64 %eq.i64209 to i1, !dbg !160
  br i1 %cond210, label %then211, label %else212, !dbg !160

then211:                                          ; preds = %merge180
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !162, !tbaa !84
  %call215 = call i64 @codegen_target_ty_size(i64 %ctx214), !dbg !162
  %call216 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call, i64 %call215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !162
  store i64 %call216, ptr %subject_int, align 8, !dbg !162, !tbaa !84
  br label %merge213, !dbg !162

else212:                                          ; preds = %merge180
  store i64 %call, ptr %subject_int, align 8, !dbg !163, !tbaa !84
  br label %merge213, !dbg !163

merge213:                                         ; preds = %else212, %then211
  %ifval217 = phi i64 [ %call216, %then211 ], [ %call, %else212 ], !dbg !163
  %subject_int218 = load i64, ptr %subject_int, align 8, !dbg !164, !tbaa !84
  %call219 = call i64 @LLVMBuildAnd(i64 %builder, i64 %subject_int218, i64 %call202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !164
  %tag_from_mask = alloca i64, align 8, !dbg !164
  store i64 %call219, ptr %tag_from_mask, align 8, !dbg !164
    #dbg_declare(ptr %tag_from_mask, !32, !DIExpression(), !165)
  %call220 = call i64 @LLVMBuildBr(i64 %builder, i64 %call167), !dbg !164
  %call221 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call167), !dbg !164
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !166, !tbaa !84
  %call223 = call i64 @codegen_target_ty_size(i64 %ctx222), !dbg !166
  %call224 = call i64 @LLVMBuildPhi(i64 %builder, i64 %call223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !166
  store i64 %call224, ptr %tag69, align 8, !dbg !166, !tbaa !84
  %tag225 = load i64, ptr %tag69, align 8, !dbg !166, !tbaa !84
  %call226 = call i64 @vela_phi_add_incoming2(i64 %tag225, i64 %call197, i64 %call157, i64 %call219, i64 %call162), !dbg !166
  br label %merge131, !dbg !166

then238:                                          ; preds = %else130
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !167, !tbaa !84
  %call242 = call i64 @codegen_target_ty_size(i64 %ctx241), !dbg !167
  %call243 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call, i64 %call242, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !167
  store i64 %call243, ptr %tag_subj, align 8, !dbg !167, !tbaa !84
  br label %merge240, !dbg !167

else239:                                          ; preds = %else130
  store i64 %call, ptr %tag_subj, align 8, !dbg !168, !tbaa !84
  br label %merge240, !dbg !168

merge240:                                         ; preds = %else239, %then238
  %ifval244 = phi i64 [ %call243, %then238 ], [ %call, %else239 ], !dbg !168
  %tag_subj245 = load i64, ptr %tag_subj, align 8, !dbg !137, !tbaa !84
  %call246 = call i64 @LLVMBuildAnd(i64 %builder, i64 %tag_subj245, i64 %call229, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !137
  store i64 %call246, ptr %tag69, align 8, !dbg !137, !tbaa !84
  br label %merge131, !dbg !137

then260:                                          ; preds = %else75
  %ctx263 = load i64, ptr %ctx, align 8, !dbg !169, !tbaa !84
  %call264 = call i64 @codegen_target_ty_size(i64 %ctx263), !dbg !169
  %call265 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call, i64 %call264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !169
  store i64 %call265, ptr %tag_subj2, align 8, !dbg !169, !tbaa !84
  br label %merge262, !dbg !169

else261:                                          ; preds = %else75
  store i64 %call, ptr %tag_subj2, align 8, !dbg !170, !tbaa !84
  br label %merge262, !dbg !170

merge262:                                         ; preds = %else261, %then260
  %ifval266 = phi i64 [ %call265, %then260 ], [ %call, %else261 ], !dbg !170
  %tag_subj2267 = load i64, ptr %tag_subj2, align 8, !dbg !119, !tbaa !84
  %call268 = call i64 @LLVMBuildAnd(i64 %builder, i64 %tag_subj2267, i64 %call250, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !119
  store i64 %call268, ptr %tag69, align 8, !dbg !119, !tbaa !84
  br label %merge76, !dbg !119

for.cond275:                                      ; preds = %for.inc277, %merge76
  %i279 = load i64, ptr %ai, align 8, !dbg !124
  %cmp280 = icmp slt i64 %i279, %call14, !dbg !124
  br i1 %cmp280, label %for.body276, label %for.end278, !dbg !124

for.body276:                                      ; preds = %for.cond275
  %done281 = load i64, ptr %done, align 8, !dbg !124, !tbaa !84
  %not.cmp = icmp eq i64 %done281, 0, !dbg !124
  %not = zext i1 %not.cmp to i64, !dbg !124
  %cond282 = trunc i64 %not to i1, !dbg !124
  br i1 %cond282, label %then283, label %else284, !dbg !124

for.inc277:                                       ; preds = %merge285
  %i.cur656 = load i64, ptr %ai, align 8, !dbg !171
  %i.next657 = add i64 %i.cur656, 1, !dbg !171
  store i64 %i.next657, ptr %ai, align 8, !dbg !171
  br label %for.cond275, !dbg !171

for.end278:                                       ; preds = %for.cond275
  %call658 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call274), !dbg !171
  %ctx659 = load i64, ptr %ctx, align 8, !dbg !172, !tbaa !84
  %call660 = call i64 @codegen_target_ty_size(i64 %ctx659), !dbg !172
  %call661 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call660, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !172
  ret i64 %call661, !dbg !172

then283:                                          ; preds = %for.body276
  %ai286 = load i64, ptr %ai, align 8, !dbg !173, !tbaa !84
  %idx287 = call i64 @List.__index(i64 %arms, i64 %ai286), !dbg !173
  %arm = alloca i64, align 8, !dbg !173
  store i64 %idx287, ptr %arm, align 8, !dbg !173
    #dbg_declare(ptr %arm, !39, !DIExpression(), !174)
  %call288 = call i64 @MatchArm.__field_get_pattern(i64 %idx287), !dbg !175
  %pat = alloca i64, align 8, !dbg !175
  store i64 %call288, ptr %pat, align 8, !dbg !175
    #dbg_declare(ptr %pat, !40, !DIExpression(), !176)
  %call289 = call i64 @MatchArm.__field_get_body(i64 %idx287), !dbg !177
  %arm_body = alloca i64, align 8, !dbg !177
  store i64 %call289, ptr %arm_body, align 8, !dbg !177
    #dbg_declare(ptr %arm_body, !41, !DIExpression(), !178)
  %is_wildcard = alloca i64, align 8, !dbg !179
  store i64 0, ptr %is_wildcard, align 8, !dbg !179, !tbaa !84
    #dbg_declare(ptr %is_wildcard, !42, !DIExpression(), !180)
  %arm_tag_val = alloca i64, align 8, !dbg !181
  store i64 -1, ptr %arm_tag_val, align 8, !dbg !181, !tbaa !84
    #dbg_declare(ptr %arm_tag_val, !43, !DIExpression(), !182)
  %has_payload = alloca i64, align 8, !dbg !183
  store i64 0, ptr %has_payload, align 8, !dbg !183, !tbaa !84
    #dbg_declare(ptr %has_payload, !44, !DIExpression(), !184)
  %payload_name = alloca i64, align 8, !dbg !185
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %payload_name, align 8, !dbg !185, !tbaa !84
    #dbg_declare(ptr %payload_name, !45, !DIExpression(), !186)
  %pat_enum_type = alloca i64, align 8, !dbg !187
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %pat_enum_type, align 8, !dbg !187, !tbaa !84
    #dbg_declare(ptr %pat_enum_type, !46, !DIExpression(), !188)
  %pat_variant_name = alloca i64, align 8, !dbg !189
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %pat_variant_name, align 8, !dbg !189, !tbaa !84
    #dbg_declare(ptr %pat_variant_name, !47, !DIExpression(), !190)
  %match.res290 = alloca i64, align 8, !dbg !189
  store i64 0, ptr %match.res290, align 8, !dbg !189
  %tag291 = and i64 %call288, 255, !dbg !189
  %match.cmp294 = icmp eq i64 %tag291, 0, !dbg !189
  br i1 %match.cmp294, label %match.arm293, label %match.next295, !dbg !189

else284:                                          ; preds = %for.body276
  br label %merge285, !dbg !171

merge285:                                         ; preds = %else284, %merge643
  %ifval655 = phi i64 [ %ifval654, %merge643 ], [ 0, %else284 ], !dbg !171
  br label %for.inc277, !dbg !171

match.end292:                                     ; preds = %match.arm370, %match.end359, %merge337, %merge302
  %match.val371 = load i64, ptr %match.res290, align 8, !dbg !191
  %ctx372 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !84
  %s.ptr373 = inttoptr i64 %ctx372 to ptr, !dbg !192
  %field374 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr373, i32 0, i32 0, !dbg !192
  %llvm_ctx375 = load i64, ptr %field374, align 8, !dbg !192
  %call376 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx375, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !192
  %body_bb = alloca i64, align 8, !dbg !192
  store i64 %call376, ptr %body_bb, align 8, !dbg !192
    #dbg_declare(ptr %body_bb, !53, !DIExpression(), !193)
  %next_check = alloca i64, align 8, !dbg !194
  store i64 0, ptr %next_check, align 8, !dbg !194, !tbaa !84
    #dbg_declare(ptr %next_check, !54, !DIExpression(), !195)
  %is_wildcard377 = load i64, ptr %is_wildcard, align 8, !dbg !194, !tbaa !84
  %cond378 = trunc i64 %is_wildcard377 to i1, !dbg !194
  br i1 %cond378, label %then379, label %else380, !dbg !194

match.arm293:                                     ; preds = %then283
  %payload296 = ashr i64 %call288, 8, !dbg !189
  %call297 = call i64 @IdentExpr.__field_get_name(i64 %payload296), !dbg !189
  %streq298 = call i64 @str_eq(i64 %call297, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !189
  %cond299 = trunc i64 %streq298 to i1, !dbg !189
  br i1 %cond299, label %then300, label %else301, !dbg !189

match.next295:                                    ; preds = %then283
  %match.cmp305 = icmp eq i64 %tag291, 7, !dbg !196
  br i1 %match.cmp305, label %match.arm304, label %match.next306, !dbg !196

then300:                                          ; preds = %match.arm293
  store i64 1, ptr %is_wildcard, align 8, !dbg !196, !tbaa !84
  br label %merge302, !dbg !196

else301:                                          ; preds = %match.arm293
  br label %merge302, !dbg !196

merge302:                                         ; preds = %else301, %then300
  %ifval303 = phi i64 [ 1, %then300 ], [ 0, %else301 ], !dbg !196
  store i64 %ifval303, ptr %match.res290, align 8, !dbg !196
  br label %match.end292, !dbg !196

match.arm304:                                     ; preds = %match.next295
  %payload307 = ashr i64 %call288, 8, !dbg !196
  %call308 = call i64 @CallExpr.__field_get_func(i64 %payload307), !dbg !196
  %match.res309 = alloca i64, align 8, !dbg !196
  store i64 0, ptr %match.res309, align 8, !dbg !196
  %tag310 = and i64 %call308, 255, !dbg !196
  %match.cmp313 = icmp eq i64 %tag310, 8, !dbg !196
  br i1 %match.cmp313, label %match.arm312, label %match.next314, !dbg !196

match.next306:                                    ; preds = %match.next295
  %match.cmp351 = icmp eq i64 %tag291, 8, !dbg !197
  br i1 %match.cmp351, label %match.arm350, label %match.next352, !dbg !197

match.end311:                                     ; preds = %match.arm330, %match.end320
  %match.val331 = load i64, ptr %match.res309, align 8, !dbg !198
  %call332 = call i64 @CallExpr.__field_get_args(i64 %payload307), !dbg !199
  %call_args = alloca i64, align 8, !dbg !199
  store i64 %call332, ptr %call_args, align 8, !dbg !199
    #dbg_declare(ptr %call_args, !50, !DIExpression(), !200)
  %call333 = call i64 @List.len(i64 %call332), !dbg !199
  %gt = icmp sgt i64 %call333, 0, !dbg !199
  %gt.i64 = zext i1 %gt to i64, !dbg !199
  %cond334 = trunc i64 %gt.i64 to i1, !dbg !199
  br i1 %cond334, label %then335, label %else336, !dbg !199

match.arm312:                                     ; preds = %match.arm304
  %payload315 = ashr i64 %call308, 8, !dbg !196
  %call316 = call i64 @FieldExpr.__field_get_field(i64 %payload315), !dbg !201
  %vname = alloca i64, align 8, !dbg !201
  store i64 %call316, ptr %vname, align 8, !dbg !201
    #dbg_declare(ptr %vname, !48, !DIExpression(), !202)
  %call317 = call i64 @FieldExpr.__field_get_x(i64 %payload315), !dbg !201
  %match.res318 = alloca i64, align 8, !dbg !201
  store i64 0, ptr %match.res318, align 8, !dbg !201
  %tag319 = and i64 %call317, 255, !dbg !201
  %match.cmp322 = icmp eq i64 %tag319, 0, !dbg !201
  br i1 %match.cmp322, label %match.arm321, label %match.next323, !dbg !201

match.next314:                                    ; preds = %match.arm304
  br label %match.arm330, !dbg !198

match.end320:                                     ; preds = %match.arm328, %match.arm321
  %match.val329 = load i64, ptr %match.res318, align 8, !dbg !198
  store i64 %match.val329, ptr %match.res309, align 8, !dbg !198
  br label %match.end311, !dbg !198

match.arm321:                                     ; preds = %match.arm312
  %payload324 = ashr i64 %call317, 8, !dbg !201
  %call325 = call i64 @IdentExpr.__field_get_name(i64 %payload324), !dbg !203
  %tname = alloca i64, align 8, !dbg !203
  store i64 %call325, ptr %tname, align 8, !dbg !203
    #dbg_declare(ptr %tname, !49, !DIExpression(), !204)
  %ctx326 = load i64, ptr %ctx, align 8, !dbg !205, !tbaa !84
  %call327 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx326, i64 %call325, i64 %call316), !dbg !205
  store i64 %call327, ptr %arm_tag_val, align 8, !dbg !205, !tbaa !84
  store i64 %call325, ptr %pat_enum_type, align 8, !dbg !206, !tbaa !84
  store i64 %call316, ptr %pat_variant_name, align 8, !dbg !198, !tbaa !84
  store i64 %call316, ptr %match.res318, align 8, !dbg !198
  br label %match.end320, !dbg !198

match.next323:                                    ; preds = %match.arm312
  br label %match.arm328, !dbg !198

match.arm328:                                     ; preds = %match.next323
  br label %match.end320, !dbg !198

match.arm330:                                     ; preds = %match.next314
  br label %match.end311, !dbg !198

then335:                                          ; preds = %match.end311
  %idx338 = call i64 @List.__index(i64 %call332, i64 0), !dbg !199
  %match.res339 = alloca i64, align 8, !dbg !199
  store i64 0, ptr %match.res339, align 8, !dbg !199
  %tag340 = and i64 %idx338, 255, !dbg !199
  %match.cmp343 = icmp eq i64 %tag340, 0, !dbg !199
  br i1 %match.cmp343, label %match.arm342, label %match.next344, !dbg !199

else336:                                          ; preds = %match.end311
  br label %merge337, !dbg !197

merge337:                                         ; preds = %else336, %match.end341
  %ifval349 = phi i64 [ %match.val348, %match.end341 ], [ 0, %else336 ], !dbg !197
  store i64 %ifval349, ptr %match.res290, align 8, !dbg !197
  br label %match.end292, !dbg !197

match.end341:                                     ; preds = %match.arm347, %match.arm342
  %match.val348 = load i64, ptr %match.res339, align 8, !dbg !197
  br label %merge337, !dbg !197

match.arm342:                                     ; preds = %then335
  %payload345 = ashr i64 %idx338, 8, !dbg !199
  %call346 = call i64 @IdentExpr.__field_get_name(i64 %payload345), !dbg !207
  store i64 %call346, ptr %payload_name, align 8, !dbg !207, !tbaa !84
  store i64 1, ptr %has_payload, align 8, !dbg !197, !tbaa !84
  store i64 1, ptr %match.res339, align 8, !dbg !197
  br label %match.end341, !dbg !197

match.next344:                                    ; preds = %then335
  br label %match.arm347, !dbg !197

match.arm347:                                     ; preds = %match.next344
  br label %match.end341, !dbg !197

match.arm350:                                     ; preds = %match.next306
  %payload353 = ashr i64 %call288, 8, !dbg !197
  %call354 = call i64 @FieldExpr.__field_get_field(i64 %payload353), !dbg !208
  %vname355 = alloca i64, align 8, !dbg !208
  store i64 %call354, ptr %vname355, align 8, !dbg !208
    #dbg_declare(ptr %vname355, !51, !DIExpression(), !209)
  %call356 = call i64 @FieldExpr.__field_get_x(i64 %payload353), !dbg !208
  %match.res357 = alloca i64, align 8, !dbg !208
  store i64 0, ptr %match.res357, align 8, !dbg !208
  %tag358 = and i64 %call356, 255, !dbg !208
  %match.cmp361 = icmp eq i64 %tag358, 0, !dbg !208
  br i1 %match.cmp361, label %match.arm360, label %match.next362, !dbg !208

match.next352:                                    ; preds = %match.next306
  br label %match.arm370, !dbg !210

match.end359:                                     ; preds = %match.arm368, %match.arm360
  %match.val369 = load i64, ptr %match.res357, align 8, !dbg !210
  store i64 %match.val369, ptr %match.res290, align 8, !dbg !210
  br label %match.end292, !dbg !210

match.arm360:                                     ; preds = %match.arm350
  %payload363 = ashr i64 %call356, 8, !dbg !208
  %call364 = call i64 @IdentExpr.__field_get_name(i64 %payload363), !dbg !211
  %tname365 = alloca i64, align 8, !dbg !211
  store i64 %call364, ptr %tname365, align 8, !dbg !211
    #dbg_declare(ptr %tname365, !52, !DIExpression(), !212)
  %ctx366 = load i64, ptr %ctx, align 8, !dbg !210, !tbaa !84
  %call367 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx366, i64 %call364, i64 %call354), !dbg !210
  store i64 %call367, ptr %arm_tag_val, align 8, !dbg !210, !tbaa !84
  store i64 %call367, ptr %match.res357, align 8, !dbg !210
  br label %match.end359, !dbg !210

match.next362:                                    ; preds = %match.arm350
  br label %match.arm368, !dbg !210

match.arm368:                                     ; preds = %match.next362
  br label %match.end359, !dbg !210

match.arm370:                                     ; preds = %match.next352
  store i64 1, ptr %is_wildcard, align 8, !dbg !191, !tbaa !84
  store i64 1, ptr %match.res290, align 8, !dbg !191
  br label %match.end292, !dbg !191

then379:                                          ; preds = %match.end292
  %call382 = call i64 @LLVMBuildBr(i64 %builder, i64 %call376), !dbg !194
  br label %merge381, !dbg !194

else380:                                          ; preds = %match.end292
  %tag_const = alloca i64, align 8, !dbg !213
  store i64 0, ptr %tag_const, align 8, !dbg !213, !tbaa !84
    #dbg_declare(ptr %tag_const, !55, !DIExpression(), !214)
  %arm_tag_val383 = load i64, ptr %arm_tag_val, align 8, !dbg !213, !tbaa !84
  %eq384 = icmp eq i64 %arm_tag_val383, -1, !dbg !213
  %eq.i64385 = zext i1 %eq384 to i64, !dbg !213
  %cond386 = trunc i64 %eq.i64385 to i1, !dbg !213
  br i1 %cond386, label %then387, label %else388, !dbg !213

merge381:                                         ; preds = %merge507, %then379
  %ifval517 = phi i64 [ %call382, %then379 ], [ %ifval516, %merge507 ], !dbg !215
  %call518 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call376), !dbg !215
  %ctx519 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !84
  %call520 = call i64 @push_scope(i64 %ctx519), !dbg !215
  %has_payload521 = load i64, ptr %has_payload, align 8, !dbg !215, !tbaa !84
  %cond522 = trunc i64 %has_payload521 to i1, !dbg !215
  br i1 %cond522, label %then523, label %else524, !dbg !215

then387:                                          ; preds = %else380
  %ctor_name = alloca i64, align 8, !dbg !216
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %ctor_name, align 8, !dbg !216, !tbaa !84
    #dbg_declare(ptr %ctor_name, !56, !DIExpression(), !217)
  %match.res390 = alloca i64, align 8, !dbg !216
  store i64 0, ptr %match.res390, align 8, !dbg !216
  %tag391 = and i64 %call288, 255, !dbg !216
  %match.cmp394 = icmp eq i64 %tag391, 7, !dbg !216
  br i1 %match.cmp394, label %match.arm393, label %match.next395, !dbg !216

else388:                                          ; preds = %else380
  %ctx494 = load i64, ptr %ctx, align 8, !dbg !218, !tbaa !84
  %call495 = call i64 @codegen_target_ty_size(i64 %ctx494), !dbg !218
  %arm_tag_val496 = load i64, ptr %arm_tag_val, align 8, !dbg !218, !tbaa !84
  %call497 = call i64 @LLVMConstInt(i64 %call495, i64 %arm_tag_val496, i64 0), !dbg !218
  store i64 %call497, ptr %tag_const, align 8, !dbg !218, !tbaa !84
  br label %merge389, !dbg !218

merge389:                                         ; preds = %else388, %merge447
  %ifval498 = phi i64 [ %ifval493, %merge447 ], [ %call497, %else388 ], !dbg !218
  %tag499 = load i64, ptr %tag69, align 8, !dbg !219, !tbaa !84
  %tag_const500 = load i64, ptr %tag_const, align 8, !dbg !219, !tbaa !84
  %call501 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %tag499, i64 %tag_const500, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !219
  %cmp502 = alloca i64, align 8, !dbg !219
  store i64 %call501, ptr %cmp502, align 8, !dbg !219
    #dbg_declare(ptr %cmp502, !69, !DIExpression(), !220)
  %ai503 = load i64, ptr %ai, align 8, !dbg !219, !tbaa !84
  %add = add i64 %ai503, 1, !dbg !219
  %lt = icmp slt i64 %add, %call14, !dbg !219
  %lt.i64 = zext i1 %lt to i64, !dbg !219
  %cond504 = trunc i64 %lt.i64 to i1, !dbg !219
  br i1 %cond504, label %then505, label %else506, !dbg !219

match.end392:                                     ; preds = %match.arm438, %match.end429, %match.end400
  %match.val439 = load i64, ptr %match.res390, align 8, !dbg !221
  %ctor_name440 = load i64, ptr %ctor_name, align 8, !dbg !221, !tbaa !84
  %streq441 = call i64 @str_eq(i64 %ctor_name440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !221
  %strne.cmp442 = icmp eq i64 %streq441, 0, !dbg !221
  %strne443 = zext i1 %strne.cmp442 to i64, !dbg !221
  %cond444 = trunc i64 %strne443 to i1, !dbg !221
  br i1 %cond444, label %then445, label %else446, !dbg !221

match.arm393:                                     ; preds = %then387
  %payload396 = ashr i64 %call288, 8, !dbg !216
  %call397 = call i64 @CallExpr.__field_get_func(i64 %payload396), !dbg !216
  %match.res398 = alloca i64, align 8, !dbg !216
  store i64 0, ptr %match.res398, align 8, !dbg !216
  %tag399 = and i64 %call397, 255, !dbg !216
  %match.cmp402 = icmp eq i64 %tag399, 8, !dbg !216
  br i1 %match.cmp402, label %match.arm401, label %match.next403, !dbg !216

match.next395:                                    ; preds = %then387
  %match.cmp421 = icmp eq i64 %tag391, 8, !dbg !222
  br i1 %match.cmp421, label %match.arm420, label %match.next422, !dbg !222

match.end400:                                     ; preds = %match.arm418, %match.end409
  %match.val419 = load i64, ptr %match.res398, align 8, !dbg !222
  store i64 %match.val419, ptr %match.res390, align 8, !dbg !222
  br label %match.end392, !dbg !222

match.arm401:                                     ; preds = %match.arm393
  %payload404 = ashr i64 %call397, 8, !dbg !216
  %call405 = call i64 @FieldExpr.__field_get_field(i64 %payload404), !dbg !223
  %pvn = alloca i64, align 8, !dbg !223
  store i64 %call405, ptr %pvn, align 8, !dbg !223
    #dbg_declare(ptr %pvn, !57, !DIExpression(), !224)
  %call406 = call i64 @FieldExpr.__field_get_x(i64 %payload404), !dbg !223
  %match.res407 = alloca i64, align 8, !dbg !223
  store i64 0, ptr %match.res407, align 8, !dbg !223
  %tag408 = and i64 %call406, 255, !dbg !223
  %match.cmp411 = icmp eq i64 %tag408, 0, !dbg !223
  br i1 %match.cmp411, label %match.arm410, label %match.next412, !dbg !223

match.next403:                                    ; preds = %match.arm393
  br label %match.arm418, !dbg !222

match.end409:                                     ; preds = %match.arm416, %match.arm410
  %match.val417 = load i64, ptr %match.res407, align 8, !dbg !222
  store i64 %match.val417, ptr %match.res398, align 8, !dbg !222
  br label %match.end400, !dbg !222

match.arm410:                                     ; preds = %match.arm401
  %payload413 = ashr i64 %call406, 8, !dbg !223
  %call414 = call i64 @IdentExpr.__field_get_name(i64 %payload413), !dbg !222
  %call415 = call i64 @vela_str_concat3(i64 %call414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call405), !dbg !222
  store i64 %call415, ptr %ctor_name, align 8, !dbg !222, !tbaa !84
  store i64 %call415, ptr %match.res407, align 8, !dbg !222
  br label %match.end409, !dbg !222

match.next412:                                    ; preds = %match.arm401
  br label %match.arm416, !dbg !222

match.arm416:                                     ; preds = %match.next412
  br label %match.end409, !dbg !222

match.arm418:                                     ; preds = %match.next403
  br label %match.end400, !dbg !222

match.arm420:                                     ; preds = %match.next395
  %payload423 = ashr i64 %call288, 8, !dbg !222
  %call424 = call i64 @FieldExpr.__field_get_field(i64 %payload423), !dbg !225
  %pvn425 = alloca i64, align 8, !dbg !225
  store i64 %call424, ptr %pvn425, align 8, !dbg !225
    #dbg_declare(ptr %pvn425, !58, !DIExpression(), !226)
  %call426 = call i64 @FieldExpr.__field_get_x(i64 %payload423), !dbg !225
  %match.res427 = alloca i64, align 8, !dbg !225
  store i64 0, ptr %match.res427, align 8, !dbg !225
  %tag428 = and i64 %call426, 255, !dbg !225
  %match.cmp431 = icmp eq i64 %tag428, 0, !dbg !225
  br i1 %match.cmp431, label %match.arm430, label %match.next432, !dbg !225

match.next422:                                    ; preds = %match.next395
  br label %match.arm438, !dbg !221

match.end429:                                     ; preds = %match.arm436, %match.arm430
  %match.val437 = load i64, ptr %match.res427, align 8, !dbg !221
  store i64 %match.val437, ptr %match.res390, align 8, !dbg !221
  br label %match.end392, !dbg !221

match.arm430:                                     ; preds = %match.arm420
  %payload433 = ashr i64 %call426, 8, !dbg !225
  %call434 = call i64 @IdentExpr.__field_get_name(i64 %payload433), !dbg !221
  %call435 = call i64 @vela_str_concat3(i64 %call434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call424), !dbg !221
  store i64 %call435, ptr %ctor_name, align 8, !dbg !221, !tbaa !84
  store i64 %call435, ptr %match.res427, align 8, !dbg !221
  br label %match.end429, !dbg !221

match.next432:                                    ; preds = %match.arm420
  br label %match.arm436, !dbg !221

match.arm436:                                     ; preds = %match.next432
  br label %match.end429, !dbg !221

match.arm438:                                     ; preds = %match.next422
  br label %match.end392, !dbg !221

then445:                                          ; preds = %match.end392
  %is_payload_enum448 = load i64, ptr %is_payload_enum, align 8, !dbg !221, !tbaa !84
  %cond449 = trunc i64 %is_payload_enum448 to i1, !dbg !221
  br i1 %cond449, label %then450, label %else451, !dbg !221

else446:                                          ; preds = %match.end392
  %ctx489 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !84
  %call490 = call i64 @codegen_target_ty_size(i64 %ctx489), !dbg !227
  %arm_tag_val491 = load i64, ptr %arm_tag_val, align 8, !dbg !227, !tbaa !84
  %call492 = call i64 @LLVMConstInt(i64 %call490, i64 %arm_tag_val491, i64 0), !dbg !227
  store i64 %call492, ptr %tag_const, align 8, !dbg !227, !tbaa !84
  br label %merge447, !dbg !227

merge447:                                         ; preds = %else446, %merge452
  %ifval493 = phi i64 [ %ifval488, %merge452 ], [ %call492, %else446 ], !dbg !227
  br label %merge389, !dbg !227

then450:                                          ; preds = %then445
  %ctx453 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !84
  %ctor_name454 = load i64, ptr %ctor_name, align 8, !dbg !228, !tbaa !84
  %call455 = call i64 @get_or_declare_fn(i64 %ctx453, i64 %ctor_name454, i64 0), !dbg !228
  %ctor_fn = alloca i64, align 8, !dbg !228
  store i64 %call455, ptr %ctor_fn, align 8, !dbg !228
    #dbg_declare(ptr %ctor_fn, !59, !DIExpression(), !229)
  %ctx456 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !84
  %s.ptr457 = inttoptr i64 %ctx456 to ptr, !dbg !230
  %field458 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr457, i32 0, i32 13, !dbg !230
  %ty_ptr459 = load i64, ptr %field458, align 8, !dbg !230
  %call460 = call i64 @LLVMFunctionType(i64 %ty_ptr459, i64 0, i64 0, i64 0), !dbg !230
  %ctor_ty = alloca i64, align 8, !dbg !230
  store i64 %call460, ptr %ctor_ty, align 8, !dbg !230
    #dbg_declare(ptr %ctor_ty, !60, !DIExpression(), !231)
  %no_args = alloca i64, align 8, !dbg !232
  %call461 = call i64 @List.new(), !dbg !232
  store i64 %call461, ptr %no_args, align 8, !dbg !232, !tbaa !84
    #dbg_declare(ptr %no_args, !61, !DIExpression(), !233)
  %no_args462 = load i64, ptr %no_args, align 8, !dbg !234, !tbaa !84
  %call463 = call i64 @vela_build_call(i64 %builder, i64 %call460, i64 %call455, i64 %no_args462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !234
  %ctor_result = alloca i64, align 8, !dbg !234
  store i64 %call463, ptr %ctor_result, align 8, !dbg !234
    #dbg_declare(ptr %ctor_result, !62, !DIExpression(), !235)
  %ctx464 = load i64, ptr %ctx, align 8, !dbg !236, !tbaa !84
  %match_enum_type465 = load i64, ptr %match_enum_type, align 8, !dbg !236, !tbaa !84
  %call466 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx464, i64 %match_enum_type465), !dbg !236
  %c_enum_ty = alloca i64, align 8, !dbg !236
  store i64 %call466, ptr %c_enum_ty, align 8, !dbg !236
    #dbg_declare(ptr %c_enum_ty, !63, !DIExpression(), !237)
  %call467 = call i64 @vela_build_struct_gep(i64 %builder, i64 %call466, i64 %call463, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !238
  %ctag_gep = alloca i64, align 8, !dbg !238
  store i64 %call467, ptr %ctag_gep, align 8, !dbg !238
    #dbg_declare(ptr %ctag_gep, !64, !DIExpression(), !239)
  %ctx468 = load i64, ptr %ctx, align 8, !dbg !240, !tbaa !84
  %s.ptr469 = inttoptr i64 %ctx468 to ptr, !dbg !240
  %field470 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr469, i32 0, i32 7, !dbg !240
  %ty_i8471 = load i64, ptr %field470, align 8, !dbg !240
  %call472 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_i8471, i64 %call467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !240
  %ctag_i8 = alloca i64, align 8, !dbg !240
  store i64 %call472, ptr %ctag_i8, align 8, !dbg !240
    #dbg_declare(ptr %ctag_i8, !65, !DIExpression(), !241)
  %ctx473 = load i64, ptr %ctx, align 8, !dbg !242, !tbaa !84
  %call474 = call i64 @codegen_target_ty_size(i64 %ctx473), !dbg !242
  %call475 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call472, i64 %call474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !242
  store i64 %call475, ptr %tag_const, align 8, !dbg !242, !tbaa !84
  br label %merge452, !dbg !242

else451:                                          ; preds = %then445
  %ctx476 = load i64, ptr %ctx, align 8, !dbg !243, !tbaa !84
  %ctor_name477 = load i64, ptr %ctor_name, align 8, !dbg !243, !tbaa !84
  %call478 = call i64 @get_or_declare_fn(i64 %ctx476, i64 %ctor_name477, i64 0), !dbg !243
  %ctor_fn479 = alloca i64, align 8, !dbg !243
  store i64 %call478, ptr %ctor_fn479, align 8, !dbg !243
    #dbg_declare(ptr %ctor_fn479, !66, !DIExpression(), !244)
  %ctx480 = load i64, ptr %ctx, align 8, !dbg !245, !tbaa !84
  %call481 = call i64 @codegen_target_ty_size(i64 %ctx480), !dbg !245
  %call482 = call i64 @LLVMFunctionType(i64 %call481, i64 0, i64 0, i64 0), !dbg !245
  %ctor_ty483 = alloca i64, align 8, !dbg !245
  store i64 %call482, ptr %ctor_ty483, align 8, !dbg !245
    #dbg_declare(ptr %ctor_ty483, !67, !DIExpression(), !246)
  %no_args484 = alloca i64, align 8, !dbg !247
  %call485 = call i64 @List.new(), !dbg !247
  store i64 %call485, ptr %no_args484, align 8, !dbg !247, !tbaa !84
    #dbg_declare(ptr %no_args484, !68, !DIExpression(), !248)
  %no_args486 = load i64, ptr %no_args484, align 8, !dbg !249, !tbaa !84
  %call487 = call i64 @vela_build_call(i64 %builder, i64 %call482, i64 %call478, i64 %no_args486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !249
  store i64 %call487, ptr %tag_const, align 8, !dbg !249, !tbaa !84
  br label %merge452, !dbg !249

merge452:                                         ; preds = %else451, %then450
  %ifval488 = phi i64 [ %call475, %then450 ], [ %call487, %else451 ], !dbg !249
  br label %merge447, !dbg !249

then505:                                          ; preds = %merge389
  %ctx508 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !84
  %s.ptr509 = inttoptr i64 %ctx508 to ptr, !dbg !215
  %field510 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr509, i32 0, i32 0, !dbg !215
  %llvm_ctx511 = load i64, ptr %field510, align 8, !dbg !215
  %call512 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx511, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !215
  store i64 %call512, ptr %next_check, align 8, !dbg !215, !tbaa !84
  %next_check513 = load i64, ptr %next_check, align 8, !dbg !215, !tbaa !84
  %call514 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call501, i64 %call376, i64 %next_check513), !dbg !215
  br label %merge507, !dbg !215

else506:                                          ; preds = %merge389
  %call515 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call501, i64 %call376, i64 %call274), !dbg !215
  br label %merge507, !dbg !215

merge507:                                         ; preds = %else506, %then505
  %ifval516 = phi i64 [ %call514, %then505 ], [ %call515, %else506 ], !dbg !215
  br label %merge381, !dbg !215

then523:                                          ; preds = %merge381
  %is_payload_enum526 = load i64, ptr %is_payload_enum, align 8, !dbg !215, !tbaa !84
  %cond527 = trunc i64 %is_payload_enum526 to i1, !dbg !215
  br i1 %cond527, label %then528, label %else529, !dbg !215

else524:                                          ; preds = %merge381
  br label %merge525, !dbg !250

merge525:                                         ; preds = %else524, %merge530
  %ifval596 = phi i64 [ %ifval595, %merge530 ], [ 0, %else524 ], !dbg !250
  %ctx597 = load i64, ptr %ctx, align 8, !dbg !251, !tbaa !84
  %call598 = call i64 @codegen_expr(i64 %ctx597, i64 %call289), !dbg !251
  %body_val = alloca i64, align 8, !dbg !251
  store i64 %call598, ptr %body_val, align 8, !dbg !251
    #dbg_declare(ptr %body_val, !79, !DIExpression(), !252)
  %call599 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !253
  %exit_bb = alloca i64, align 8, !dbg !253
  store i64 %call599, ptr %exit_bb, align 8, !dbg !253
    #dbg_declare(ptr %exit_bb, !80, !DIExpression(), !254)
  %call600 = call i64 @LLVMGetBasicBlockTerminator(i64 %call599), !dbg !255
  %ne601 = icmp ne i64 %call600, 0, !dbg !255
  %ne.i64602 = zext i1 %ne601 to i64, !dbg !255
  %has_term = alloca i64, align 8, !dbg !255
  store i64 %ne.i64602, ptr %has_term, align 8, !dbg !255
    #dbg_declare(ptr %has_term, !81, !DIExpression(), !256)
  %ctx603 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !84
  %call604 = call i64 @pop_scope(i64 %ctx603), !dbg !255
  %not.cmp605 = icmp eq i64 %ne.i64602, 0, !dbg !255
  %not606 = zext i1 %not.cmp605 to i64, !dbg !255
  %cond607 = trunc i64 %not606 to i1, !dbg !255
  br i1 %cond607, label %then608, label %else609, !dbg !255

then528:                                          ; preds = %then523
  %ctx531 = load i64, ptr %ctx, align 8, !dbg !257, !tbaa !84
  %pat_enum_type532 = load i64, ptr %pat_enum_type, align 8, !dbg !257, !tbaa !84
  %call533 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx531, i64 %pat_enum_type532), !dbg !257
  %e_ty = alloca i64, align 8, !dbg !257
  store i64 %call533, ptr %e_ty, align 8, !dbg !257
    #dbg_declare(ptr %e_ty, !70, !DIExpression(), !258)
  %subj_ptr = alloca i64, align 8, !dbg !259
  store i64 0, ptr %subj_ptr, align 8, !dbg !259, !tbaa !84
    #dbg_declare(ptr %subj_ptr, !71, !DIExpression(), !260)
  %call534 = call i64 @LLVMTypeOf(i64 %call), !dbg !259
  %ctx535 = load i64, ptr %ctx, align 8, !dbg !259, !tbaa !84
  %s.ptr536 = inttoptr i64 %ctx535 to ptr, !dbg !259
  %field537 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr536, i32 0, i32 13, !dbg !259
  %ty_ptr538 = load i64, ptr %field537, align 8, !dbg !259
  %eq539 = icmp eq i64 %call534, %ty_ptr538, !dbg !259
  %eq.i64540 = zext i1 %eq539 to i64, !dbg !259
  %cond541 = trunc i64 %eq.i64540 to i1, !dbg !259
  br i1 %cond541, label %then542, label %else543, !dbg !259

else529:                                          ; preds = %then523
  %ctx565 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !84
  %call566 = call i64 @codegen_target_ty_size(i64 %ctx565), !dbg !261
  %call567 = call i64 @LLVMConstInt(i64 %call566, i64 8, i64 0), !dbg !261
  %eight = alloca i64, align 8, !dbg !261
  store i64 %call567, ptr %eight, align 8, !dbg !261
    #dbg_declare(ptr %eight, !75, !DIExpression(), !262)
  %shift_subj = alloca i64, align 8, !dbg !263
  store i64 0, ptr %shift_subj, align 8, !dbg !263, !tbaa !84
    #dbg_declare(ptr %shift_subj, !76, !DIExpression(), !264)
  %call568 = call i64 @LLVMTypeOf(i64 %call), !dbg !263
  %ctx569 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !84
  %s.ptr570 = inttoptr i64 %ctx569 to ptr, !dbg !263
  %field571 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr570, i32 0, i32 13, !dbg !263
  %ty_ptr572 = load i64, ptr %field571, align 8, !dbg !263
  %eq573 = icmp eq i64 %call568, %ty_ptr572, !dbg !263
  %eq.i64574 = zext i1 %eq573 to i64, !dbg !263
  %cond575 = trunc i64 %eq.i64574 to i1, !dbg !263
  br i1 %cond575, label %then576, label %else577, !dbg !263

merge530:                                         ; preds = %merge578, %merge544
  %ifval595 = phi i64 [ %call564, %merge544 ], [ %call594, %merge578 ], !dbg !250
  br label %merge525, !dbg !250

then542:                                          ; preds = %then528
  store i64 %call, ptr %subj_ptr, align 8, !dbg !265, !tbaa !84
  br label %merge544, !dbg !265

else543:                                          ; preds = %then528
  %ctx545 = load i64, ptr %ctx, align 8, !dbg !266, !tbaa !84
  %s.ptr546 = inttoptr i64 %ctx545 to ptr, !dbg !266
  %field547 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr546, i32 0, i32 13, !dbg !266
  %ty_ptr548 = load i64, ptr %field547, align 8, !dbg !266
  %call549 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call, i64 %ty_ptr548, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !266
  store i64 %call549, ptr %subj_ptr, align 8, !dbg !266, !tbaa !84
  br label %merge544, !dbg !266

merge544:                                         ; preds = %else543, %then542
  %ifval550 = phi i64 [ %call, %then542 ], [ %call549, %else543 ], !dbg !266
  %subj_ptr551 = load i64, ptr %subj_ptr, align 8, !dbg !267, !tbaa !84
  %call552 = call i64 @vela_build_struct_gep(i64 %builder, i64 %call533, i64 %subj_ptr551, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !267
  %pay_gep = alloca i64, align 8, !dbg !267
  store i64 %call552, ptr %pay_gep, align 8, !dbg !267
    #dbg_declare(ptr %pay_gep, !72, !DIExpression(), !268)
  %ctx553 = load i64, ptr %ctx, align 8, !dbg !269, !tbaa !84
  %call554 = call i64 @codegen_target_ty_size(i64 %ctx553), !dbg !269
  %call555 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call554, i64 %call552, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !269
  %payload556 = alloca i64, align 8, !dbg !269
  store i64 %call555, ptr %payload556, align 8, !dbg !269
    #dbg_declare(ptr %payload556, !73, !DIExpression(), !270)
  %pt = alloca i64, align 8, !dbg !271
  %ctx557 = load i64, ptr %ctx, align 8, !dbg !271, !tbaa !84
  %pat_enum_type558 = load i64, ptr %pat_enum_type, align 8, !dbg !271, !tbaa !84
  %pat_variant_name559 = load i64, ptr %pat_variant_name, align 8, !dbg !271, !tbaa !84
  %call560 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx557, i64 %pat_enum_type558, i64 %pat_variant_name559), !dbg !271
  store i64 %call560, ptr %pt, align 8, !dbg !271, !tbaa !84
    #dbg_declare(ptr %pt, !74, !DIExpression(), !272)
  %ctx561 = load i64, ptr %ctx, align 8, !dbg !271, !tbaa !84
  %payload_name562 = load i64, ptr %payload_name, align 8, !dbg !271, !tbaa !84
  %pt563 = load i64, ptr %pt, align 8, !dbg !271, !tbaa !84
  %call564 = call i64 @define_sym_typed(i64 %ctx561, i64 %payload_name562, i64 %call555, i64 0, i64 %pt563), !dbg !271
  br label %merge530, !dbg !271

then576:                                          ; preds = %else529
  %ctx579 = load i64, ptr %ctx, align 8, !dbg !273, !tbaa !84
  %call580 = call i64 @codegen_target_ty_size(i64 %ctx579), !dbg !273
  %call581 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call, i64 %call580, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !273
  store i64 %call581, ptr %shift_subj, align 8, !dbg !273, !tbaa !84
  br label %merge578, !dbg !273

else577:                                          ; preds = %else529
  store i64 %call, ptr %shift_subj, align 8, !dbg !274, !tbaa !84
  br label %merge578, !dbg !274

merge578:                                         ; preds = %else577, %then576
  %ifval582 = phi i64 [ %call581, %then576 ], [ %call, %else577 ], !dbg !274
  %shift_subj583 = load i64, ptr %shift_subj, align 8, !dbg !275, !tbaa !84
  %call584 = call i64 @LLVMBuildAShr(i64 %builder, i64 %shift_subj583, i64 %call567, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !275
  %payload585 = alloca i64, align 8, !dbg !275
  store i64 %call584, ptr %payload585, align 8, !dbg !275
    #dbg_declare(ptr %payload585, !77, !DIExpression(), !276)
  %pt586 = alloca i64, align 8, !dbg !250
  %ctx587 = load i64, ptr %ctx, align 8, !dbg !250, !tbaa !84
  %pat_enum_type588 = load i64, ptr %pat_enum_type, align 8, !dbg !250, !tbaa !84
  %pat_variant_name589 = load i64, ptr %pat_variant_name, align 8, !dbg !250, !tbaa !84
  %call590 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx587, i64 %pat_enum_type588, i64 %pat_variant_name589), !dbg !250
  store i64 %call590, ptr %pt586, align 8, !dbg !250, !tbaa !84
    #dbg_declare(ptr %pt586, !78, !DIExpression(), !277)
  %ctx591 = load i64, ptr %ctx, align 8, !dbg !250, !tbaa !84
  %payload_name592 = load i64, ptr %payload_name, align 8, !dbg !250, !tbaa !84
  %pt593 = load i64, ptr %pt586, align 8, !dbg !250, !tbaa !84
  %call594 = call i64 @define_sym_typed(i64 %ctx591, i64 %payload_name592, i64 %call584, i64 0, i64 %pt593), !dbg !250
  br label %merge530, !dbg !250

then608:                                          ; preds = %merge525
  %ne611 = icmp ne i64 %call598, 0, !dbg !255
  %ne.i64612 = zext i1 %ne611 to i64, !dbg !255
  %cond613 = trunc i64 %ne.i64612 to i1, !dbg !255
  br i1 %cond613, label %then614, label %else615, !dbg !255

else609:                                          ; preds = %merge525
  br label %merge610, !dbg !278

merge610:                                         ; preds = %else609, %merge616
  %ifval638 = phi i64 [ %call637, %merge616 ], [ 0, %else609 ], !dbg !278
  %is_wildcard639 = load i64, ptr %is_wildcard, align 8, !dbg !278, !tbaa !84
  %cond640 = trunc i64 %is_wildcard639 to i1, !dbg !278
  br i1 %cond640, label %then641, label %else642, !dbg !278

then614:                                          ; preds = %then608
  %store_val = alloca i64, align 8, !dbg !279
  store i64 %call598, ptr %store_val, align 8, !dbg !279, !tbaa !84
    #dbg_declare(ptr %store_val, !82, !DIExpression(), !280)
  %store_val617 = load i64, ptr %store_val, align 8, !dbg !279, !tbaa !84
  %call618 = call i64 @LLVMTypeOf(i64 %store_val617), !dbg !279
  %ctx619 = load i64, ptr %ctx, align 8, !dbg !279, !tbaa !84
  %s.ptr620 = inttoptr i64 %ctx619 to ptr, !dbg !279
  %field621 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr620, i32 0, i32 13, !dbg !279
  %ty_ptr622 = load i64, ptr %field621, align 8, !dbg !279
  %eq623 = icmp eq i64 %call618, %ty_ptr622, !dbg !279
  %eq.i64624 = zext i1 %eq623 to i64, !dbg !279
  %cond625 = trunc i64 %eq.i64624 to i1, !dbg !279
  br i1 %cond625, label %then626, label %else627, !dbg !279

else615:                                          ; preds = %then608
  br label %merge616, !dbg !278

merge616:                                         ; preds = %else615, %merge628
  %ifval636 = phi i64 [ %call635, %merge628 ], [ 0, %else615 ], !dbg !278
  %call637 = call i64 @LLVMBuildBr(i64 %builder, i64 %call274), !dbg !278
  br label %merge610, !dbg !278

then626:                                          ; preds = %then614
  %store_val629 = load i64, ptr %store_val, align 8, !dbg !278, !tbaa !84
  %ctx630 = load i64, ptr %ctx, align 8, !dbg !278, !tbaa !84
  %call631 = call i64 @codegen_target_ty_size(i64 %ctx630), !dbg !278
  %call632 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %store_val629, i64 %call631, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !278
  store i64 %call632, ptr %store_val, align 8, !dbg !278, !tbaa !84
  br label %merge628, !dbg !278

else627:                                          ; preds = %then614
  br label %merge628, !dbg !278

merge628:                                         ; preds = %else627, %then626
  %ifval633 = phi i64 [ %call632, %then626 ], [ 0, %else627 ], !dbg !278
  %store_val634 = load i64, ptr %store_val, align 8, !dbg !278, !tbaa !84
  %call635 = call i64 @LLVMBuildStore(i64 %builder, i64 %store_val634, i64 %call17), !dbg !278
  br label %merge616, !dbg !278

then641:                                          ; preds = %merge610
  store i64 1, ptr %done, align 8, !dbg !171, !tbaa !84
  br label %merge643, !dbg !171

else642:                                          ; preds = %merge610
  %next_check644 = load i64, ptr %next_check, align 8, !dbg !171, !tbaa !84
  %ne645 = icmp ne i64 %next_check644, 0, !dbg !171
  %ne.i64646 = zext i1 %ne645 to i64, !dbg !171
  %cond647 = trunc i64 %ne.i64646 to i1, !dbg !171
  br i1 %cond647, label %then648, label %else649, !dbg !171

merge643:                                         ; preds = %merge650, %then641
  %ifval654 = phi i64 [ 1, %then641 ], [ %ifval653, %merge650 ], !dbg !171
  br label %merge285, !dbg !171

then648:                                          ; preds = %else642
  %next_check651 = load i64, ptr %next_check, align 8, !dbg !171, !tbaa !84
  %call652 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %next_check651), !dbg !171
  br label %merge650, !dbg !171

else649:                                          ; preds = %else642
  br label %merge650, !dbg !171

merge650:                                         ; preds = %else649, %then648
  %ifval653 = phi i64 [ %call652, %then648 ], [ 0, %else649 ], !dbg !171
  br label %merge643, !dbg !171
}

declare i64 @codegen_expr(i64, i64)

declare i64 @List.len(i64)

declare i64 @str_eq(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.enum_type_has_payload(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @vela_make_named_struct_typed(i64, i64, i64, i64)

declare i64 @CodegenCtx.register_enum_llvm_type(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @CodegenCtx.lookup_enum_payload_type(i64, i64, i64)

define i64 @parse_int_value(i64 %0) !dbg !281 {
entry:
  %s = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %s, align 8, !dbg !172
  %s1 = load i64, ptr %s, align 8, !dbg !292, !tbaa !84
  %call = call i64 @strlen(i64 %s1), !dbg !292
  %len = alloca i64, align 8, !dbg !292
  store i64 %call, ptr %len, align 8, !dbg !292
    #dbg_declare(ptr %len, !283, !DIExpression(), !293)
  %eq = icmp eq i64 %call, 0, !dbg !292
  %eq.i64 = zext i1 %eq to i64, !dbg !292
  %cond = trunc i64 %eq.i64 to i1, !dbg !292
  br i1 %cond, label %then, label %else, !dbg !292

then:                                             ; preds = %entry
  ret i64 0, !dbg !294

else:                                             ; preds = %entry
  br label %merge, !dbg !294

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !295
  store i64 0, ptr %i, align 8, !dbg !295, !tbaa !84
    #dbg_declare(ptr %i, !284, !DIExpression(), !296)
  %ge = icmp sge i64 %call, 2, !dbg !295
  %ge.i64 = zext i1 %ge to i64, !dbg !295
  %and.l = trunc i64 %ge.i64 to i1, !dbg !295
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !295

and.rhs:                                          ; preds = %merge
  %s2 = load i64, ptr %s, align 8, !dbg !295, !tbaa !84
  %call3 = call i64 @byte_at(i64 %s2, i64 0), !dbg !295
  %eq4 = icmp eq i64 %call3, 48, !dbg !295
  %eq.i645 = zext i1 %eq4 to i64, !dbg !295
  %and.r = trunc i64 %eq.i645 to i1, !dbg !295
  br label %and.merge, !dbg !295

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i645, %and.rhs ], !dbg !295
  %cond6 = trunc i64 %and to i1, !dbg !295
  br i1 %cond6, label %then7, label %else8, !dbg !295

then7:                                            ; preds = %and.merge
  %s10 = load i64, ptr %s, align 8, !dbg !297, !tbaa !84
  %call11 = call i64 @byte_at(i64 %s10, i64 1), !dbg !297
  %prefix = alloca i64, align 8, !dbg !297
  store i64 %call11, ptr %prefix, align 8, !dbg !297
    #dbg_declare(ptr %prefix, !285, !DIExpression(), !298)
  %eq12 = icmp eq i64 %call11, 120, !dbg !297
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !297
  %or.l = trunc i64 %eq.i6413 to i1, !dbg !297
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !297

else8:                                            ; preds = %and.merge
  br label %merge9, !dbg !299

merge9:                                           ; preds = %else8, %merge94
  %ifval136 = phi i64 [ 0, %merge94 ], [ 0, %else8 ], !dbg !299
  %result137 = alloca i64, align 8, !dbg !300
  store i64 0, ptr %result137, align 8, !dbg !300, !tbaa !84
    #dbg_declare(ptr %result137, !290, !DIExpression(), !301)
  br label %while.cond138, !dbg !302

or.rhs:                                           ; preds = %then7
  %eq14 = icmp eq i64 %call11, 88, !dbg !297
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !297
  br label %or.merge, !dbg !297

or.merge:                                         ; preds = %or.rhs, %then7
  %or = phi i64 [ 1, %then7 ], [ %eq.i6415, %or.rhs ], !dbg !297
  %cond16 = trunc i64 %or to i1, !dbg !297
  br i1 %cond16, label %then17, label %else18, !dbg !297

then17:                                           ; preds = %or.merge
  store i64 2, ptr %i, align 8, !dbg !303, !tbaa !84
  %result = alloca i64, align 8, !dbg !304
  store i64 0, ptr %result, align 8, !dbg !304, !tbaa !84
    #dbg_declare(ptr %result, !286, !DIExpression(), !305)
  br label %while.cond, !dbg !306

else18:                                           ; preds = %or.merge
  br label %merge19, !dbg !307

merge19:                                          ; preds = %else18
  %eq83 = icmp eq i64 %call11, 98, !dbg !307
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !307
  %or.l85 = trunc i64 %eq.i6484 to i1, !dbg !307
  br i1 %or.l85, label %or.merge87, label %or.rhs86, !dbg !307

while.cond:                                       ; preds = %merge28, %then17
  %i20 = load i64, ptr %i, align 8, !dbg !306, !tbaa !84
  %lt = icmp slt i64 %i20, %call, !dbg !306
  %lt.i64 = zext i1 %lt to i64, !dbg !306
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !306
  br i1 %cond21, label %while.body, label %while.end, !dbg !306

while.body:                                       ; preds = %while.cond
  %s22 = load i64, ptr %s, align 8, !dbg !308, !tbaa !84
  %i23 = load i64, ptr %i, align 8, !dbg !308, !tbaa !84
  %call24 = call i64 @byte_at(i64 %s22, i64 %i23), !dbg !308
  %c = alloca i64, align 8, !dbg !308
  store i64 %call24, ptr %c, align 8, !dbg !308
    #dbg_declare(ptr %c, !287, !DIExpression(), !309)
  %ne = icmp ne i64 %call24, 95, !dbg !308
  %ne.i64 = zext i1 %ne to i64, !dbg !308
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !308
  br i1 %cond25, label %then26, label %else27, !dbg !308

while.end:                                        ; preds = %while.cond
  %result82 = load i64, ptr %result, align 8, !dbg !307, !tbaa !84
  ret i64 %result82, !dbg !307

then26:                                           ; preds = %while.body
  %ge29 = icmp sge i64 %call24, 48, !dbg !308
  %ge.i6430 = zext i1 %ge29 to i64, !dbg !308
  %and.l31 = trunc i64 %ge.i6430 to i1, !dbg !308
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !308

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !310

merge28:                                          ; preds = %else27, %merge39
  %ifval79 = phi i64 [ %ifval78, %merge39 ], [ 0, %else27 ], !dbg !310
  %i80 = load i64, ptr %i, align 8, !dbg !311, !tbaa !84
  %add81 = add i64 %i80, 1, !dbg !311
  store i64 %add81, ptr %i, align 8, !dbg !311, !tbaa !84
  br label %while.cond, !dbg !311

and.rhs32:                                        ; preds = %then26
  %le = icmp sle i64 %call24, 57, !dbg !308
  %le.i64 = zext i1 %le to i64, !dbg !308
  %and.r34 = trunc i64 %le.i64 to i1, !dbg !308
  br label %and.merge33, !dbg !308

and.merge33:                                      ; preds = %and.rhs32, %then26
  %and35 = phi i64 [ 0, %then26 ], [ %le.i64, %and.rhs32 ], !dbg !308
  %cond36 = trunc i64 %and35 to i1, !dbg !308
  br i1 %cond36, label %then37, label %else38, !dbg !308

then37:                                           ; preds = %and.merge33
  %result40 = load i64, ptr %result, align 8, !dbg !312, !tbaa !84
  %mul = mul i64 %result40, 16, !dbg !312
  %sub = sub i64 %call24, 48, !dbg !312
  %add = add i64 %mul, %sub, !dbg !312
  store i64 %add, ptr %result, align 8, !dbg !312, !tbaa !84
  br label %merge39, !dbg !312

else38:                                           ; preds = %and.merge33
  %ge41 = icmp sge i64 %call24, 97, !dbg !312
  %ge.i6442 = zext i1 %ge41 to i64, !dbg !312
  %and.l43 = trunc i64 %ge.i6442 to i1, !dbg !312
  br i1 %and.l43, label %and.rhs44, label %and.merge45, !dbg !312

merge39:                                          ; preds = %merge53, %then37
  %ifval78 = phi i64 [ %add, %then37 ], [ %ifval77, %merge53 ], !dbg !310
  br label %merge28, !dbg !310

and.rhs44:                                        ; preds = %else38
  %le46 = icmp sle i64 %call24, 102, !dbg !312
  %le.i6447 = zext i1 %le46 to i64, !dbg !312
  %and.r48 = trunc i64 %le.i6447 to i1, !dbg !312
  br label %and.merge45, !dbg !312

and.merge45:                                      ; preds = %and.rhs44, %else38
  %and49 = phi i64 [ 0, %else38 ], [ %le.i6447, %and.rhs44 ], !dbg !312
  %cond50 = trunc i64 %and49 to i1, !dbg !312
  br i1 %cond50, label %then51, label %else52, !dbg !312

then51:                                           ; preds = %and.merge45
  %result54 = load i64, ptr %result, align 8, !dbg !313, !tbaa !84
  %mul55 = mul i64 %result54, 16, !dbg !313
  %sub56 = sub i64 %call24, 97, !dbg !313
  %add57 = add i64 %sub56, 10, !dbg !313
  %add58 = add i64 %mul55, %add57, !dbg !313
  store i64 %add58, ptr %result, align 8, !dbg !313, !tbaa !84
  br label %merge53, !dbg !313

else52:                                           ; preds = %and.merge45
  %ge59 = icmp sge i64 %call24, 65, !dbg !313
  %ge.i6460 = zext i1 %ge59 to i64, !dbg !313
  %and.l61 = trunc i64 %ge.i6460 to i1, !dbg !313
  br i1 %and.l61, label %and.rhs62, label %and.merge63, !dbg !313

merge53:                                          ; preds = %merge71, %then51
  %ifval77 = phi i64 [ %add58, %then51 ], [ %ifval, %merge71 ], !dbg !310
  br label %merge39, !dbg !310

and.rhs62:                                        ; preds = %else52
  %le64 = icmp sle i64 %call24, 70, !dbg !313
  %le.i6465 = zext i1 %le64 to i64, !dbg !313
  %and.r66 = trunc i64 %le.i6465 to i1, !dbg !313
  br label %and.merge63, !dbg !313

and.merge63:                                      ; preds = %and.rhs62, %else52
  %and67 = phi i64 [ 0, %else52 ], [ %le.i6465, %and.rhs62 ], !dbg !313
  %cond68 = trunc i64 %and67 to i1, !dbg !313
  br i1 %cond68, label %then69, label %else70, !dbg !313

then69:                                           ; preds = %and.merge63
  %result72 = load i64, ptr %result, align 8, !dbg !310, !tbaa !84
  %mul73 = mul i64 %result72, 16, !dbg !310
  %sub74 = sub i64 %call24, 65, !dbg !310
  %add75 = add i64 %sub74, 10, !dbg !310
  %add76 = add i64 %mul73, %add75, !dbg !310
  store i64 %add76, ptr %result, align 8, !dbg !310, !tbaa !84
  br label %merge71, !dbg !310

else70:                                           ; preds = %and.merge63
  br label %merge71, !dbg !310

merge71:                                          ; preds = %else70, %then69
  %ifval = phi i64 [ %add76, %then69 ], [ 0, %else70 ], !dbg !310
  br label %merge53, !dbg !310

or.rhs86:                                         ; preds = %merge19
  %eq88 = icmp eq i64 %call11, 66, !dbg !307
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !307
  br label %or.merge87, !dbg !307

or.merge87:                                       ; preds = %or.rhs86, %merge19
  %or90 = phi i64 [ 1, %merge19 ], [ %eq.i6489, %or.rhs86 ], !dbg !307
  %cond91 = trunc i64 %or90 to i1, !dbg !307
  br i1 %cond91, label %then92, label %else93, !dbg !307

then92:                                           ; preds = %or.merge87
  store i64 2, ptr %i, align 8, !dbg !314, !tbaa !84
  %result95 = alloca i64, align 8, !dbg !315
  store i64 0, ptr %result95, align 8, !dbg !315, !tbaa !84
    #dbg_declare(ptr %result95, !288, !DIExpression(), !316)
  br label %while.cond96, !dbg !317

else93:                                           ; preds = %or.merge87
  br label %merge94, !dbg !299

merge94:                                          ; preds = %else93
  br label %merge9, !dbg !299

while.cond96:                                     ; preds = %merge112, %then92
  %i99 = load i64, ptr %i, align 8, !dbg !317, !tbaa !84
  %lt100 = icmp slt i64 %i99, %call, !dbg !317
  %lt.i64101 = zext i1 %lt100 to i64, !dbg !317
  %cond102 = trunc i64 %lt.i64101 to i1, !dbg !317
  br i1 %cond102, label %while.body97, label %while.end98, !dbg !317

while.body97:                                     ; preds = %while.cond96
  %s103 = load i64, ptr %s, align 8, !dbg !318, !tbaa !84
  %i104 = load i64, ptr %i, align 8, !dbg !318, !tbaa !84
  %call105 = call i64 @byte_at(i64 %s103, i64 %i104), !dbg !318
  %c106 = alloca i64, align 8, !dbg !318
  store i64 %call105, ptr %c106, align 8, !dbg !318
    #dbg_declare(ptr %c106, !289, !DIExpression(), !319)
  %ne107 = icmp ne i64 %call105, 95, !dbg !318
  %ne.i64108 = zext i1 %ne107 to i64, !dbg !318
  %cond109 = trunc i64 %ne.i64108 to i1, !dbg !318
  br i1 %cond109, label %then110, label %else111, !dbg !318

while.end98:                                      ; preds = %while.cond96
  %result135 = load i64, ptr %result95, align 8, !dbg !299, !tbaa !84
  ret i64 %result135, !dbg !299

then110:                                          ; preds = %while.body97
  %eq113 = icmp eq i64 %call105, 48, !dbg !318
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !318
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !318
  br i1 %cond115, label %then116, label %else117, !dbg !318

else111:                                          ; preds = %while.body97
  br label %merge112, !dbg !320

merge112:                                         ; preds = %else111, %merge118
  %ifval132 = phi i64 [ %ifval131, %merge118 ], [ 0, %else111 ], !dbg !320
  %i133 = load i64, ptr %i, align 8, !dbg !321, !tbaa !84
  %add134 = add i64 %i133, 1, !dbg !321
  store i64 %add134, ptr %i, align 8, !dbg !321, !tbaa !84
  br label %while.cond96, !dbg !321

then116:                                          ; preds = %then110
  %result119 = load i64, ptr %result95, align 8, !dbg !322, !tbaa !84
  %mul120 = mul i64 %result119, 2, !dbg !322
  store i64 %mul120, ptr %result95, align 8, !dbg !322, !tbaa !84
  br label %merge118, !dbg !322

else117:                                          ; preds = %then110
  %eq121 = icmp eq i64 %call105, 49, !dbg !322
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !322
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !322
  br i1 %cond123, label %then124, label %else125, !dbg !322

merge118:                                         ; preds = %merge126, %then116
  %ifval131 = phi i64 [ %mul120, %then116 ], [ %ifval130, %merge126 ], !dbg !320
  br label %merge112, !dbg !320

then124:                                          ; preds = %else117
  %result127 = load i64, ptr %result95, align 8, !dbg !320, !tbaa !84
  %mul128 = mul i64 %result127, 2, !dbg !320
  %add129 = add i64 %mul128, 1, !dbg !320
  store i64 %add129, ptr %result95, align 8, !dbg !320, !tbaa !84
  br label %merge126, !dbg !320

else125:                                          ; preds = %else117
  br label %merge126, !dbg !320

merge126:                                         ; preds = %else125, %then124
  %ifval130 = phi i64 [ %add129, %then124 ], [ 0, %else125 ], !dbg !320
  br label %merge118, !dbg !320

while.cond138:                                    ; preds = %merge154, %merge9
  %i141 = load i64, ptr %i, align 8, !dbg !302, !tbaa !84
  %lt142 = icmp slt i64 %i141, %call, !dbg !302
  %lt.i64143 = zext i1 %lt142 to i64, !dbg !302
  %cond144 = trunc i64 %lt.i64143 to i1, !dbg !302
  br i1 %cond144, label %while.body139, label %while.end140, !dbg !302

while.body139:                                    ; preds = %while.cond138
  %s145 = load i64, ptr %s, align 8, !dbg !323, !tbaa !84
  %i146 = load i64, ptr %i, align 8, !dbg !323, !tbaa !84
  %call147 = call i64 @byte_at(i64 %s145, i64 %i146), !dbg !323
  %c148 = alloca i64, align 8, !dbg !323
  store i64 %call147, ptr %c148, align 8, !dbg !323
    #dbg_declare(ptr %c148, !291, !DIExpression(), !324)
  %ne149 = icmp ne i64 %call147, 95, !dbg !323
  %ne.i64150 = zext i1 %ne149 to i64, !dbg !323
  %cond151 = trunc i64 %ne.i64150 to i1, !dbg !323
  br i1 %cond151, label %then152, label %else153, !dbg !323

while.end140:                                     ; preds = %while.cond138
  %result176 = load i64, ptr %result137, align 8, !dbg !325, !tbaa !84
  ret i64 %result176, !dbg !325

then152:                                          ; preds = %while.body139
  %ge155 = icmp sge i64 %call147, 48, !dbg !323
  %ge.i64156 = zext i1 %ge155 to i64, !dbg !323
  %and.l157 = trunc i64 %ge.i64156 to i1, !dbg !323
  br i1 %and.l157, label %and.rhs158, label %and.merge159, !dbg !323

else153:                                          ; preds = %while.body139
  br label %merge154, !dbg !326

merge154:                                         ; preds = %else153, %merge167
  %ifval173 = phi i64 [ %ifval172, %merge167 ], [ 0, %else153 ], !dbg !326
  %i174 = load i64, ptr %i, align 8, !dbg !327, !tbaa !84
  %add175 = add i64 %i174, 1, !dbg !327
  store i64 %add175, ptr %i, align 8, !dbg !327, !tbaa !84
  br label %while.cond138, !dbg !327

and.rhs158:                                       ; preds = %then152
  %le160 = icmp sle i64 %call147, 57, !dbg !323
  %le.i64161 = zext i1 %le160 to i64, !dbg !323
  %and.r162 = trunc i64 %le.i64161 to i1, !dbg !323
  br label %and.merge159, !dbg !323

and.merge159:                                     ; preds = %and.rhs158, %then152
  %and163 = phi i64 [ 0, %then152 ], [ %le.i64161, %and.rhs158 ], !dbg !323
  %cond164 = trunc i64 %and163 to i1, !dbg !323
  br i1 %cond164, label %then165, label %else166, !dbg !323

then165:                                          ; preds = %and.merge159
  %result168 = load i64, ptr %result137, align 8, !dbg !326, !tbaa !84
  %mul169 = mul i64 %result168, 10, !dbg !326
  %sub170 = sub i64 %call147, 48, !dbg !326
  %add171 = add i64 %mul169, %sub170, !dbg !326
  store i64 %add171, ptr %result137, align 8, !dbg !326, !tbaa !84
  br label %merge167, !dbg !326

else166:                                          ; preds = %and.merge159
  br label %merge167, !dbg !326

merge167:                                         ; preds = %else166, %then165
  %ifval172 = phi i64 [ %add171, %then165 ], [ 0, %else166 ], !dbg !326
  br label %merge154, !dbg !326
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_match.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_match", linkageName: "codegen_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82}
!6 = !DILocalVariable(name: "subject", scope: !2, file: !1, line: 117, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 118, type: !7)
!9 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 119, type: !7)
!10 = !DILocalVariable(name: "arms", scope: !2, file: !1, line: 121, type: !7)
!11 = !DILocalVariable(name: "arm_count", scope: !2, file: !1, line: 122, type: !7)
!12 = !DILocalVariable(name: "result_ptr", scope: !2, file: !1, line: 125, type: !7)
!13 = !DILocalVariable(name: "match_enum_type", scope: !2, file: !1, line: 133, type: !7)
!14 = !DILocalVariable(name: "scan_arm", scope: !2, file: !1, line: 136, type: !7)
!15 = !DILocalVariable(name: "scan_pat", scope: !2, file: !1, line: 137, type: !7)
!16 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 166, type: !7)
!17 = !DILocalVariable(name: "is_payload_enum", scope: !2, file: !1, line: 167, type: !7)
!18 = !DILocalVariable(name: "enum_ty", scope: !2, file: !1, line: 170, type: !7)
!19 = !DILocalVariable(name: "ename", scope: !2, file: !1, line: 173, type: !7)
!20 = !DILocalVariable(name: "etypes", scope: !2, file: !1, line: 174, type: !7)
!21 = !DILocalVariable(name: "zero_val", scope: !2, file: !1, line: 187, type: !7)
!22 = !DILocalVariable(name: "is_null", scope: !2, file: !1, line: 193, type: !7)
!23 = !DILocalVariable(name: "gep_bb", scope: !2, file: !1, line: 194, type: !7)
!24 = !DILocalVariable(name: "null_bb", scope: !2, file: !1, line: 195, type: !7)
!25 = !DILocalVariable(name: "done_bb", scope: !2, file: !1, line: 196, type: !7)
!26 = !DILocalVariable(name: "subject_ptr", scope: !2, file: !1, line: 201, type: !7)
!27 = !DILocalVariable(name: "tag_gep", scope: !2, file: !1, line: 207, type: !7)
!28 = !DILocalVariable(name: "tag_i8", scope: !2, file: !1, line: 208, type: !7)
!29 = !DILocalVariable(name: "tag_from_gep", scope: !2, file: !1, line: 209, type: !7)
!30 = !DILocalVariable(name: "mask_val", scope: !2, file: !1, line: 214, type: !7)
!31 = !DILocalVariable(name: "subject_int", scope: !2, file: !1, line: 216, type: !7)
!32 = !DILocalVariable(name: "tag_from_mask", scope: !2, file: !1, line: 222, type: !7)
!33 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 231, type: !7)
!34 = !DILocalVariable(name: "tag_subj", scope: !2, file: !1, line: 232, type: !7)
!35 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 242, type: !7)
!36 = !DILocalVariable(name: "tag_subj2", scope: !2, file: !1, line: 243, type: !7)
!37 = !DILocalVariable(name: "merge_bb", scope: !2, file: !1, line: 252, type: !7)
!38 = !DILocalVariable(name: "done", scope: !2, file: !1, line: 254, type: !7)
!39 = !DILocalVariable(name: "arm", scope: !2, file: !1, line: 257, type: !7)
!40 = !DILocalVariable(name: "pat", scope: !2, file: !1, line: 258, type: !7)
!41 = !DILocalVariable(name: "arm_body", scope: !2, file: !1, line: 259, type: !7)
!42 = !DILocalVariable(name: "is_wildcard", scope: !2, file: !1, line: 262, type: !7)
!43 = !DILocalVariable(name: "arm_tag_val", scope: !2, file: !1, line: 263, type: !7)
!44 = !DILocalVariable(name: "has_payload", scope: !2, file: !1, line: 264, type: !7)
!45 = !DILocalVariable(name: "payload_name", scope: !2, file: !1, line: 265, type: !7)
!46 = !DILocalVariable(name: "pat_enum_type", scope: !2, file: !1, line: 266, type: !7)
!47 = !DILocalVariable(name: "pat_variant_name", scope: !2, file: !1, line: 267, type: !7)
!48 = !DILocalVariable(name: "vname", scope: !2, file: !1, line: 279, type: !7)
!49 = !DILocalVariable(name: "tname", scope: !2, file: !1, line: 282, type: !7)
!50 = !DILocalVariable(name: "call_args", scope: !2, file: !1, line: 292, type: !7)
!51 = !DILocalVariable(name: "vname", scope: !2, file: !1, line: 305, type: !7)
!52 = !DILocalVariable(name: "tname", scope: !2, file: !1, line: 308, type: !7)
!53 = !DILocalVariable(name: "body_bb", scope: !2, file: !1, line: 318, type: !7)
!54 = !DILocalVariable(name: "next_check", scope: !2, file: !1, line: 319, type: !7)
!55 = !DILocalVariable(name: "tag_const", scope: !2, file: !1, line: 325, type: !7)
!56 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 329, type: !7)
!57 = !DILocalVariable(name: "pvn", scope: !2, file: !1, line: 334, type: !7)
!58 = !DILocalVariable(name: "pvn", scope: !2, file: !1, line: 346, type: !7)
!59 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 359, type: !7)
!60 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 360, type: !7)
!61 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 361, type: !7)
!62 = !DILocalVariable(name: "ctor_result", scope: !2, file: !1, line: 362, type: !7)
!63 = !DILocalVariable(name: "c_enum_ty", scope: !2, file: !1, line: 363, type: !7)
!64 = !DILocalVariable(name: "ctag_gep", scope: !2, file: !1, line: 364, type: !7)
!65 = !DILocalVariable(name: "ctag_i8", scope: !2, file: !1, line: 365, type: !7)
!66 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 368, type: !7)
!67 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 369, type: !7)
!68 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 370, type: !7)
!69 = !DILocalVariable(name: "cmp", scope: !2, file: !1, line: 379, type: !7)
!70 = !DILocalVariable(name: "e_ty", scope: !2, file: !1, line: 395, type: !7)
!71 = !DILocalVariable(name: "subj_ptr", scope: !2, file: !1, line: 397, type: !7)
!72 = !DILocalVariable(name: "pay_gep", scope: !2, file: !1, line: 403, type: !7)
!73 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 404, type: !7)
!74 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 405, type: !7)
!75 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 409, type: !7)
!76 = !DILocalVariable(name: "shift_subj", scope: !2, file: !1, line: 410, type: !7)
!77 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 416, type: !7)
!78 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 417, type: !7)
!79 = !DILocalVariable(name: "body_val", scope: !2, file: !1, line: 422, type: !7)
!80 = !DILocalVariable(name: "exit_bb", scope: !2, file: !1, line: 423, type: !7)
!81 = !DILocalVariable(name: "has_term", scope: !2, file: !1, line: 424, type: !7)
!82 = !DILocalVariable(name: "store_val", scope: !2, file: !1, line: 430, type: !7)
!83 = !DILocation(line: 117, column: 5, scope: !2)
!84 = !{!85, !85, i64 0}
!85 = !{!"vela_i64", !86, i64 0}
!86 = !{!"omnipotent_char", !87, i64 0}
!87 = !{!"Vela TBAA"}
!88 = !DILocation(line: 117, scope: !2)
!89 = !DILocation(line: 118, column: 5, scope: !2)
!90 = !DILocation(line: 118, scope: !2)
!91 = !DILocation(line: 119, column: 5, scope: !2)
!92 = !DILocation(line: 119, scope: !2)
!93 = !DILocation(line: 121, column: 5, scope: !2)
!94 = !DILocation(line: 121, scope: !2)
!95 = !DILocation(line: 122, column: 5, scope: !2)
!96 = !DILocation(line: 122, scope: !2)
!97 = !DILocation(line: 125, column: 5, scope: !2)
!98 = !DILocation(line: 125, scope: !2)
!99 = !DILocation(line: 129, column: 9, scope: !2)
!100 = !DILocation(line: 133, column: 5, scope: !2)
!101 = !DILocation(line: 133, scope: !2)
!102 = !DILocation(line: 134, column: 5, scope: !2)
!103 = !DILocation(line: 155, column: 45, scope: !2)
!104 = !DILocation(line: 166, column: 5, scope: !2)
!105 = !DILocation(line: 166, scope: !2)
!106 = !DILocation(line: 167, column: 5, scope: !2)
!107 = !DILocation(line: 167, scope: !2)
!108 = !DILocation(line: 136, column: 13, scope: !2)
!109 = !DILocation(line: 136, scope: !2)
!110 = !DILocation(line: 137, column: 13, scope: !2)
!111 = !DILocation(line: 137, scope: !2)
!112 = !DILocation(line: 144, column: 53, scope: !2)
!113 = !DILocation(line: 170, column: 9, scope: !2)
!114 = !DILocation(line: 170, scope: !2)
!115 = !DILocation(line: 242, column: 9, scope: !2)
!116 = !DILocation(line: 242, scope: !2)
!117 = !DILocation(line: 243, column: 9, scope: !2)
!118 = !DILocation(line: 243, scope: !2)
!119 = !DILocation(line: 249, column: 13, scope: !2)
!120 = !DILocation(line: 252, column: 5, scope: !2)
!121 = !DILocation(line: 252, scope: !2)
!122 = !DILocation(line: 254, column: 5, scope: !2)
!123 = !DILocation(line: 254, scope: !2)
!124 = !DILocation(line: 255, column: 5, scope: !2)
!125 = !DILocation(line: 173, column: 13, scope: !2)
!126 = !DILocation(line: 173, scope: !2)
!127 = !DILocation(line: 174, column: 13, scope: !2)
!128 = !DILocation(line: 174, scope: !2)
!129 = !DILocation(line: 177, column: 21, scope: !2)
!130 = !DILocation(line: 181, column: 29, scope: !2)
!131 = !DILocation(line: 187, column: 13, scope: !2)
!132 = !DILocation(line: 187, scope: !2)
!133 = !DILocation(line: 231, column: 13, scope: !2)
!134 = !DILocation(line: 231, scope: !2)
!135 = !DILocation(line: 232, column: 13, scope: !2)
!136 = !DILocation(line: 232, scope: !2)
!137 = !DILocation(line: 238, column: 17, scope: !2)
!138 = !DILocation(line: 189, column: 26, scope: !2)
!139 = !DILocation(line: 191, column: 26, scope: !2)
!140 = !DILocation(line: 193, column: 13, scope: !2)
!141 = !DILocation(line: 193, scope: !2)
!142 = !DILocation(line: 194, column: 13, scope: !2)
!143 = !DILocation(line: 194, scope: !2)
!144 = !DILocation(line: 195, column: 13, scope: !2)
!145 = !DILocation(line: 195, scope: !2)
!146 = !DILocation(line: 196, column: 13, scope: !2)
!147 = !DILocation(line: 196, scope: !2)
!148 = !DILocation(line: 201, column: 13, scope: !2)
!149 = !DILocation(line: 201, scope: !2)
!150 = !DILocation(line: 203, column: 29, scope: !2)
!151 = !DILocation(line: 205, column: 29, scope: !2)
!152 = !DILocation(line: 207, column: 13, scope: !2)
!153 = !DILocation(line: 207, scope: !2)
!154 = !DILocation(line: 208, column: 13, scope: !2)
!155 = !DILocation(line: 208, scope: !2)
!156 = !DILocation(line: 209, column: 13, scope: !2)
!157 = !DILocation(line: 209, scope: !2)
!158 = !DILocation(line: 214, column: 13, scope: !2)
!159 = !DILocation(line: 214, scope: !2)
!160 = !DILocation(line: 216, column: 13, scope: !2)
!161 = !DILocation(line: 216, scope: !2)
!162 = !DILocation(line: 218, column: 29, scope: !2)
!163 = !DILocation(line: 220, column: 29, scope: !2)
!164 = !DILocation(line: 222, column: 13, scope: !2)
!165 = !DILocation(line: 222, scope: !2)
!166 = !DILocation(line: 227, column: 17, scope: !2)
!167 = !DILocation(line: 234, column: 26, scope: !2)
!168 = !DILocation(line: 236, column: 26, scope: !2)
!169 = !DILocation(line: 245, column: 23, scope: !2)
!170 = !DILocation(line: 247, column: 23, scope: !2)
!171 = !DILocation(line: 441, column: 22, scope: !2)
!172 = !DILocation(line: 451, column: 5, scope: !2)
!173 = !DILocation(line: 257, column: 13, scope: !2)
!174 = !DILocation(line: 257, scope: !2)
!175 = !DILocation(line: 258, column: 13, scope: !2)
!176 = !DILocation(line: 258, scope: !2)
!177 = !DILocation(line: 259, column: 13, scope: !2)
!178 = !DILocation(line: 259, scope: !2)
!179 = !DILocation(line: 262, column: 13, scope: !2)
!180 = !DILocation(line: 262, scope: !2)
!181 = !DILocation(line: 263, column: 13, scope: !2)
!182 = !DILocation(line: 263, scope: !2)
!183 = !DILocation(line: 264, column: 13, scope: !2)
!184 = !DILocation(line: 264, scope: !2)
!185 = !DILocation(line: 265, column: 13, scope: !2)
!186 = !DILocation(line: 265, scope: !2)
!187 = !DILocation(line: 266, column: 13, scope: !2)
!188 = !DILocation(line: 266, scope: !2)
!189 = !DILocation(line: 267, column: 13, scope: !2)
!190 = !DILocation(line: 267, scope: !2)
!191 = !DILocation(line: 314, column: 36, scope: !2)
!192 = !DILocation(line: 318, column: 13, scope: !2)
!193 = !DILocation(line: 318, scope: !2)
!194 = !DILocation(line: 319, column: 13, scope: !2)
!195 = !DILocation(line: 319, scope: !2)
!196 = !DILocation(line: 272, column: 37, scope: !2)
!197 = !DILocation(line: 297, column: 45, scope: !2)
!198 = !DILocation(line: 285, column: 54, scope: !2)
!199 = !DILocation(line: 292, column: 21, scope: !2)
!200 = !DILocation(line: 292, scope: !2)
!201 = !DILocation(line: 279, column: 29, scope: !2)
!202 = !DILocation(line: 279, scope: !2)
!203 = !DILocation(line: 282, column: 37, scope: !2)
!204 = !DILocation(line: 282, scope: !2)
!205 = !DILocation(line: 283, column: 49, scope: !2)
!206 = !DILocation(line: 284, column: 51, scope: !2)
!207 = !DILocation(line: 296, column: 46, scope: !2)
!208 = !DILocation(line: 305, column: 21, scope: !2)
!209 = !DILocation(line: 305, scope: !2)
!210 = !DILocation(line: 309, column: 41, scope: !2)
!211 = !DILocation(line: 308, column: 29, scope: !2)
!212 = !DILocation(line: 308, scope: !2)
!213 = !DILocation(line: 325, column: 17, scope: !2)
!214 = !DILocation(line: 325, scope: !2)
!215 = !DILocation(line: 381, column: 32, scope: !2)
!216 = !DILocation(line: 329, column: 21, scope: !2)
!217 = !DILocation(line: 329, scope: !2)
!218 = !DILocation(line: 377, column: 31, scope: !2)
!219 = !DILocation(line: 379, column: 17, scope: !2)
!220 = !DILocation(line: 379, scope: !2)
!221 = !DILocation(line: 349, column: 47, scope: !2)
!222 = !DILocation(line: 337, column: 55, scope: !2)
!223 = !DILocation(line: 334, column: 37, scope: !2)
!224 = !DILocation(line: 334, scope: !2)
!225 = !DILocation(line: 346, column: 29, scope: !2)
!226 = !DILocation(line: 346, scope: !2)
!227 = !DILocation(line: 374, column: 35, scope: !2)
!228 = !DILocation(line: 359, column: 29, scope: !2)
!229 = !DILocation(line: 359, scope: !2)
!230 = !DILocation(line: 360, column: 29, scope: !2)
!231 = !DILocation(line: 360, scope: !2)
!232 = !DILocation(line: 361, column: 29, scope: !2)
!233 = !DILocation(line: 361, scope: !2)
!234 = !DILocation(line: 362, column: 29, scope: !2)
!235 = !DILocation(line: 362, scope: !2)
!236 = !DILocation(line: 363, column: 29, scope: !2)
!237 = !DILocation(line: 363, scope: !2)
!238 = !DILocation(line: 364, column: 29, scope: !2)
!239 = !DILocation(line: 364, scope: !2)
!240 = !DILocation(line: 365, column: 29, scope: !2)
!241 = !DILocation(line: 365, scope: !2)
!242 = !DILocation(line: 366, column: 39, scope: !2)
!243 = !DILocation(line: 368, column: 29, scope: !2)
!244 = !DILocation(line: 368, scope: !2)
!245 = !DILocation(line: 369, column: 29, scope: !2)
!246 = !DILocation(line: 369, scope: !2)
!247 = !DILocation(line: 370, column: 29, scope: !2)
!248 = !DILocation(line: 370, scope: !2)
!249 = !DILocation(line: 371, column: 39, scope: !2)
!250 = !DILocation(line: 417, column: 21, scope: !2)
!251 = !DILocation(line: 422, column: 13, scope: !2)
!252 = !DILocation(line: 422, scope: !2)
!253 = !DILocation(line: 423, column: 13, scope: !2)
!254 = !DILocation(line: 423, scope: !2)
!255 = !DILocation(line: 424, column: 13, scope: !2)
!256 = !DILocation(line: 424, scope: !2)
!257 = !DILocation(line: 395, column: 21, scope: !2)
!258 = !DILocation(line: 395, scope: !2)
!259 = !DILocation(line: 397, column: 21, scope: !2)
!260 = !DILocation(line: 397, scope: !2)
!261 = !DILocation(line: 409, column: 21, scope: !2)
!262 = !DILocation(line: 409, scope: !2)
!263 = !DILocation(line: 410, column: 21, scope: !2)
!264 = !DILocation(line: 410, scope: !2)
!265 = !DILocation(line: 399, column: 34, scope: !2)
!266 = !DILocation(line: 401, column: 34, scope: !2)
!267 = !DILocation(line: 403, column: 21, scope: !2)
!268 = !DILocation(line: 403, scope: !2)
!269 = !DILocation(line: 404, column: 21, scope: !2)
!270 = !DILocation(line: 404, scope: !2)
!271 = !DILocation(line: 405, column: 21, scope: !2)
!272 = !DILocation(line: 405, scope: !2)
!273 = !DILocation(line: 412, column: 36, scope: !2)
!274 = !DILocation(line: 414, column: 36, scope: !2)
!275 = !DILocation(line: 416, column: 21, scope: !2)
!276 = !DILocation(line: 416, scope: !2)
!277 = !DILocation(line: 417, scope: !2)
!278 = !DILocation(line: 432, column: 35, scope: !2)
!279 = !DILocation(line: 430, column: 21, scope: !2)
!280 = !DILocation(line: 430, scope: !2)
!281 = distinct !DISubprogram(name: "parse_int_value", linkageName: "parse_int_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284, !285, !286, !287, !288, !289, !290, !291}
!283 = !DILocalVariable(name: "len", scope: !281, file: !1, line: 459, type: !7)
!284 = !DILocalVariable(name: "i", scope: !281, file: !1, line: 462, type: !7)
!285 = !DILocalVariable(name: "prefix", scope: !281, file: !1, line: 466, type: !7)
!286 = !DILocalVariable(name: "result", scope: !281, file: !1, line: 470, type: !7)
!287 = !DILocalVariable(name: "c", scope: !281, file: !1, line: 472, type: !7)
!288 = !DILocalVariable(name: "result", scope: !281, file: !1, line: 489, type: !7)
!289 = !DILocalVariable(name: "c", scope: !281, file: !1, line: 491, type: !7)
!290 = !DILocalVariable(name: "result", scope: !281, file: !1, line: 506, type: !7)
!291 = !DILocalVariable(name: "c", scope: !281, file: !1, line: 508, type: !7)
!292 = !DILocation(line: 459, column: 5, scope: !281)
!293 = !DILocation(line: 459, scope: !281)
!294 = !DILocation(line: 460, column: 19, scope: !281)
!295 = !DILocation(line: 462, column: 5, scope: !281)
!296 = !DILocation(line: 462, scope: !281)
!297 = !DILocation(line: 466, column: 9, scope: !281)
!298 = !DILocation(line: 466, scope: !281)
!299 = !DILocation(line: 501, column: 13, scope: !281)
!300 = !DILocation(line: 506, column: 5, scope: !281)
!301 = !DILocation(line: 506, scope: !281)
!302 = !DILocation(line: 507, column: 5, scope: !281)
!303 = !DILocation(line: 469, column: 15, scope: !281)
!304 = !DILocation(line: 470, column: 13, scope: !281)
!305 = !DILocation(line: 470, scope: !281)
!306 = !DILocation(line: 471, column: 13, scope: !281)
!307 = !DILocation(line: 484, column: 13, scope: !281)
!308 = !DILocation(line: 472, column: 17, scope: !281)
!309 = !DILocation(line: 472, scope: !281)
!310 = !DILocation(line: 479, column: 32, scope: !281)
!311 = !DILocation(line: 482, column: 19, scope: !281)
!312 = !DILocation(line: 475, column: 32, scope: !281)
!313 = !DILocation(line: 477, column: 32, scope: !281)
!314 = !DILocation(line: 488, column: 15, scope: !281)
!315 = !DILocation(line: 489, column: 13, scope: !281)
!316 = !DILocation(line: 489, scope: !281)
!317 = !DILocation(line: 490, column: 13, scope: !281)
!318 = !DILocation(line: 491, column: 17, scope: !281)
!319 = !DILocation(line: 491, scope: !281)
!320 = !DILocation(line: 496, column: 32, scope: !281)
!321 = !DILocation(line: 499, column: 19, scope: !281)
!322 = !DILocation(line: 494, column: 32, scope: !281)
!323 = !DILocation(line: 508, column: 9, scope: !281)
!324 = !DILocation(line: 508, scope: !281)
!325 = !DILocation(line: 516, column: 5, scope: !281)
!326 = !DILocation(line: 511, column: 24, scope: !281)
!327 = !DILocation(line: 514, column: 11, scope: !281)
