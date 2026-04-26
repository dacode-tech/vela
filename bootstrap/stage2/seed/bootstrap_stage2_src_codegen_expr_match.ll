; ModuleID = 'bootstrap/stage2/src/codegen/expr_match.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_match.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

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
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"tag.mask\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.19 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.end\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.24 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.arm\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ctor.ptr\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ctag.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ctag.i8\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"ctag\00" }>
@.vstr.33 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.val\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.cmp\00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"match.next\00" }>
@.vstr.36 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"subj.ptr2\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.ptr\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"payload\00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"payload\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.val\00" }>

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

declare i64 @codegen_target_ty_size(ptr)

define i64 @codegen_match(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %e = alloca ptr, align 8
  store ptr %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !78
  %e2 = load i64, ptr %e, align 8, !dbg !78
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !78
  %fget = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr), !dbg !78
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !78
  %subject = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %subject, align 8, !dbg !78
    #dbg_declare(ptr %subject, !6, !DIExpression(), !79)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !80
  %fget5 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr4), !dbg !80
  %fn_val = alloca i64, align 8, !dbg !80
  store i64 %fget5, ptr %fn_val, align 8, !dbg !80
    #dbg_declare(ptr %fn_val, !8, !DIExpression(), !81)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !82
  %fget8 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr7), !dbg !82
  %b = alloca i64, align 8, !dbg !82
  store i64 %fget8, ptr %b, align 8, !dbg !82
    #dbg_declare(ptr %b, !9, !DIExpression(), !83)
  %e9 = load i64, ptr %e, align 8, !dbg !84
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !84
  %fget11 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr10), !dbg !84
  %arms = alloca i64, align 8, !dbg !84
  store i64 %fget11, ptr %arms, align 8, !dbg !84
    #dbg_declare(ptr %arms, !10, !DIExpression(), !85)
  %call12 = call i64 @List.len(i64 %fget11), !dbg !86
  %arm_count = alloca i64, align 8, !dbg !86
  store i64 %call12, ptr %arm_count, align 8, !dbg !86
    #dbg_declare(ptr %arm_count, !11, !DIExpression(), !87)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !88
  %a.ptr = inttoptr i64 %ctx13 to ptr, !dbg !88
  %call14 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !88
  %call15 = call i64 @LLVMBuildAlloca(i64 %fget8, i64 %call14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %result_ptr = alloca i64, align 8, !dbg !88
  store i64 %call15, ptr %result_ptr, align 8, !dbg !88
    #dbg_declare(ptr %result_ptr, !12, !DIExpression(), !89)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !88
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !88
  %call18 = call i64 @codegen_target_ty_size(ptr %a.ptr17), !dbg !88
  %call19 = call i64 @LLVMConstInt(i64 %call18, i64 0, i64 0), !dbg !88
  %call20 = call i64 @LLVMBuildStore(i64 %fget8, i64 %call19, i64 %call15), !dbg !88
  %eq = icmp eq i64 %call12, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !90
  %a.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !90
  %call23 = call i64 @codegen_target_ty_size(ptr %a.ptr22), !dbg !90
  %call24 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %call23, i64 %call15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !90
  ret i64 %call24, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %match_enum_type = alloca ptr, align 8, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %match_enum_type, align 8, !dbg !91
    #dbg_declare(ptr %match_enum_type, !13, !DIExpression(), !92)
  %si = alloca i64, align 8, !dbg !93
  store i64 0, ptr %si, align 8, !dbg !93
  br label %for.cond, !dbg !93

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %si, align 8, !dbg !93
  %cmp = icmp slt i64 %i, %call12, !dbg !93
  br i1 %cmp, label %for.body, label %for.end, !dbg !93

for.body:                                         ; preds = %for.cond
  %match_enum_type25 = load ptr, ptr %match_enum_type, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %match_enum_type25 to i64, !dbg !93
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !93
  %cond26 = trunc i64 %streq to i1, !dbg !93
  br i1 %cond26, label %then27, label %else28, !dbg !93

for.inc:                                          ; preds = %merge29
  %i.cur = load i64, ptr %si, align 8, !dbg !94
  %i.next = add i64 %i.cur, 1, !dbg !94
  store i64 %i.next, ptr %si, align 8, !dbg !94
  br label %for.cond, !dbg !94

for.end:                                          ; preds = %for.cond
  %tag120 = alloca i64, align 8, !dbg !95
  store i64 0, ptr %tag120, align 8, !dbg !95
    #dbg_declare(ptr %tag120, !16, !DIExpression(), !96)
  %is_payload_enum = alloca i64, align 8, !dbg !97
  store i64 0, ptr %is_payload_enum, align 8, !dbg !97
    #dbg_declare(ptr %is_payload_enum, !17, !DIExpression(), !98)
  %call121 = call i64 @abi_is_typed(), !dbg !97
  %ne = icmp ne i64 %call121, 0, !dbg !97
  %ne.i64 = zext i1 %ne to i64, !dbg !97
  %and.l = trunc i64 %ne.i64 to i1, !dbg !97
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !97

then27:                                           ; preds = %for.body
  %si30 = load i64, ptr %si, align 8, !dbg !99
  %idx = call i64 @List.__index(i64 %fget11, i64 %si30), !dbg !99
  %scan_arm = alloca i64, align 8, !dbg !99
  store i64 %idx, ptr %scan_arm, align 8, !dbg !99
    #dbg_declare(ptr %scan_arm, !14, !DIExpression(), !100)
  %call31 = call i64 @MatchArm.__field_get_pattern(i64 %idx), !dbg !101
  %scan_pat = alloca i64, align 8, !dbg !101
  store i64 %call31, ptr %scan_pat, align 8, !dbg !101
    #dbg_declare(ptr %scan_pat, !15, !DIExpression(), !102)
  %match.res = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res, align 8, !dbg !101
  %is.null = icmp eq i64 %call31, 0, !dbg !101
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !101

else28:                                           ; preds = %for.body
  br label %merge29, !dbg !94

merge29:                                          ; preds = %else28, %match.end
  %ifval = phi i64 [ %match.val119, %match.end ], [ 0, %else28 ], !dbg !94
  br label %for.inc, !dbg !94

tag.gep:                                          ; preds = %then27
  %subj.ptr = inttoptr i64 %call31 to ptr, !dbg !101
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !101
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !101
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !101
  br label %tag.done, !dbg !101

tag.null:                                         ; preds = %then27
  %tag.mask = and i64 %call31, 255, !dbg !101
  br label %tag.done, !dbg !101

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !101
  %ctor.ptr = call ptr @Expr.Call(), !dbg !101
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !101
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !101
  %ctag = zext i8 %ctag.i8 to i64, !dbg !101
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !101
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !101

match.end:                                        ; preds = %match.arm118, %match.end104, %match.end44
  %match.val119 = load i64, ptr %match.res, align 8, !dbg !94
  br label %merge29, !dbg !94

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call31 to ptr, !dbg !101
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !101
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !101
  %call32 = call i64 @CallExpr.__field_get_func(i64 %payload), !dbg !101
  %match.res33 = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res33, align 8, !dbg !101
  %is.null34 = icmp eq i64 %call32, 0, !dbg !101
  br i1 %is.null34, label %tag.null36, label %tag.gep35, !dbg !101

match.next:                                       ; preds = %tag.done
  %ctor.ptr83 = call ptr @Expr.Field(), !dbg !103
  %ctag.ptr84 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr83, i32 0, i32 0, !dbg !103
  %ctag.i885 = load i8, ptr %ctag.ptr84, align 1, !dbg !103
  %ctag86 = zext i8 %ctag.i885 to i64, !dbg !103
  %match.cmp87 = icmp eq i64 %tag, %ctag86, !dbg !103
  br i1 %match.cmp87, label %match.arm82, label %match.next88, !dbg !103

tag.gep35:                                        ; preds = %match.arm
  %subj.ptr38 = inttoptr i64 %call32 to ptr, !dbg !101
  %tag.ptr39 = getelementptr inbounds nuw %Expr, ptr %subj.ptr38, i32 0, i32 0, !dbg !101
  %tag.i840 = load i8, ptr %tag.ptr39, align 1, !dbg !101
  %tag.ext41 = zext i8 %tag.i840 to i64, !dbg !101
  br label %tag.done37, !dbg !101

tag.null36:                                       ; preds = %match.arm
  %tag.mask42 = and i64 %call32, 255, !dbg !101
  br label %tag.done37, !dbg !101

tag.done37:                                       ; preds = %tag.null36, %tag.gep35
  %tag43 = phi i64 [ %tag.ext41, %tag.gep35 ], [ %tag.mask42, %tag.null36 ], !dbg !101
  %ctor.ptr46 = call ptr @Expr.Field(), !dbg !101
  %ctag.ptr47 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr46, i32 0, i32 0, !dbg !101
  %ctag.i848 = load i8, ptr %ctag.ptr47, align 1, !dbg !101
  %ctag49 = zext i8 %ctag.i848 to i64, !dbg !101
  %match.cmp50 = icmp eq i64 %tag43, %ctag49, !dbg !101
  br i1 %match.cmp50, label %match.arm45, label %match.next51, !dbg !101

match.end44:                                      ; preds = %match.arm80, %match.end67
  %match.val81 = load i64, ptr %match.res33, align 8, !dbg !103
  store i64 %match.val81, ptr %match.res, align 8, !dbg !103
  br label %match.end, !dbg !103

match.arm45:                                      ; preds = %tag.done37
  %subj.ptr252 = inttoptr i64 %call32 to ptr, !dbg !101
  %pay.ptr53 = getelementptr inbounds nuw %Expr, ptr %subj.ptr252, i32 0, i32 1, !dbg !101
  %payload54 = load i64, ptr %pay.ptr53, align 8, !dbg !101
  %call55 = call i64 @FieldExpr.__field_get_x(i64 %payload54), !dbg !101
  %match.res56 = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res56, align 8, !dbg !101
  %is.null57 = icmp eq i64 %call55, 0, !dbg !101
  br i1 %is.null57, label %tag.null59, label %tag.gep58, !dbg !101

match.next51:                                     ; preds = %tag.done37
  br label %match.arm80, !dbg !103

tag.gep58:                                        ; preds = %match.arm45
  %subj.ptr61 = inttoptr i64 %call55 to ptr, !dbg !101
  %tag.ptr62 = getelementptr inbounds nuw %Expr, ptr %subj.ptr61, i32 0, i32 0, !dbg !101
  %tag.i863 = load i8, ptr %tag.ptr62, align 1, !dbg !101
  %tag.ext64 = zext i8 %tag.i863 to i64, !dbg !101
  br label %tag.done60, !dbg !101

tag.null59:                                       ; preds = %match.arm45
  %tag.mask65 = and i64 %call55, 255, !dbg !101
  br label %tag.done60, !dbg !101

tag.done60:                                       ; preds = %tag.null59, %tag.gep58
  %tag66 = phi i64 [ %tag.ext64, %tag.gep58 ], [ %tag.mask65, %tag.null59 ], !dbg !101
  %ctor.ptr69 = call ptr @Expr.Ident(), !dbg !101
  %ctag.ptr70 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr69, i32 0, i32 0, !dbg !101
  %ctag.i871 = load i8, ptr %ctag.ptr70, align 1, !dbg !101
  %ctag72 = zext i8 %ctag.i871 to i64, !dbg !101
  %match.cmp73 = icmp eq i64 %tag66, %ctag72, !dbg !101
  br i1 %match.cmp73, label %match.arm68, label %match.next74, !dbg !101

match.end67:                                      ; preds = %match.arm79, %match.arm68
  %match.val = load i64, ptr %match.res56, align 8, !dbg !103
  store i64 %match.val, ptr %match.res33, align 8, !dbg !103
  br label %match.end44, !dbg !103

match.arm68:                                      ; preds = %tag.done60
  %subj.ptr275 = inttoptr i64 %call55 to ptr, !dbg !101
  %pay.ptr76 = getelementptr inbounds nuw %Expr, ptr %subj.ptr275, i32 0, i32 1, !dbg !101
  %payload77 = load i64, ptr %pay.ptr76, align 8, !dbg !101
  %call78 = call i64 @IdentExpr.__field_get_name(i64 %payload77), !dbg !103
  store i64 %call78, ptr %match_enum_type, align 8, !dbg !103
  store i64 %call78, ptr %match.res56, align 8, !dbg !103
  br label %match.end67, !dbg !103

match.next74:                                     ; preds = %tag.done60
  br label %match.arm79, !dbg !103

match.arm79:                                      ; preds = %match.next74
  br label %match.end67, !dbg !103

match.arm80:                                      ; preds = %match.next51
  br label %match.end44, !dbg !103

match.arm82:                                      ; preds = %match.next
  %subj.ptr289 = inttoptr i64 %call31 to ptr, !dbg !103
  %pay.ptr90 = getelementptr inbounds nuw %Expr, ptr %subj.ptr289, i32 0, i32 1, !dbg !103
  %payload91 = load i64, ptr %pay.ptr90, align 8, !dbg !103
  %call92 = call i64 @FieldExpr.__field_get_x(i64 %payload91), !dbg !103
  %match.res93 = alloca i64, align 8, !dbg !103
  store i64 0, ptr %match.res93, align 8, !dbg !103
  %is.null94 = icmp eq i64 %call92, 0, !dbg !103
  br i1 %is.null94, label %tag.null96, label %tag.gep95, !dbg !103

match.next88:                                     ; preds = %match.next
  br label %match.arm118, !dbg !94

tag.gep95:                                        ; preds = %match.arm82
  %subj.ptr98 = inttoptr i64 %call92 to ptr, !dbg !103
  %tag.ptr99 = getelementptr inbounds nuw %Expr, ptr %subj.ptr98, i32 0, i32 0, !dbg !103
  %tag.i8100 = load i8, ptr %tag.ptr99, align 1, !dbg !103
  %tag.ext101 = zext i8 %tag.i8100 to i64, !dbg !103
  br label %tag.done97, !dbg !103

tag.null96:                                       ; preds = %match.arm82
  %tag.mask102 = and i64 %call92, 255, !dbg !103
  br label %tag.done97, !dbg !103

tag.done97:                                       ; preds = %tag.null96, %tag.gep95
  %tag103 = phi i64 [ %tag.ext101, %tag.gep95 ], [ %tag.mask102, %tag.null96 ], !dbg !103
  %ctor.ptr106 = call ptr @Expr.Ident(), !dbg !103
  %ctag.ptr107 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr106, i32 0, i32 0, !dbg !103
  %ctag.i8108 = load i8, ptr %ctag.ptr107, align 1, !dbg !103
  %ctag109 = zext i8 %ctag.i8108 to i64, !dbg !103
  %match.cmp110 = icmp eq i64 %tag103, %ctag109, !dbg !103
  br i1 %match.cmp110, label %match.arm105, label %match.next111, !dbg !103

match.end104:                                     ; preds = %match.arm116, %match.arm105
  %match.val117 = load i64, ptr %match.res93, align 8, !dbg !94
  store i64 %match.val117, ptr %match.res, align 8, !dbg !94
  br label %match.end, !dbg !94

match.arm105:                                     ; preds = %tag.done97
  %subj.ptr2112 = inttoptr i64 %call92 to ptr, !dbg !103
  %pay.ptr113 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2112, i32 0, i32 1, !dbg !103
  %payload114 = load i64, ptr %pay.ptr113, align 8, !dbg !103
  %call115 = call i64 @IdentExpr.__field_get_name(i64 %payload114), !dbg !94
  store i64 %call115, ptr %match_enum_type, align 8, !dbg !94
  store i64 %call115, ptr %match.res93, align 8, !dbg !94
  br label %match.end104, !dbg !94

match.next111:                                    ; preds = %tag.done97
  br label %match.arm116, !dbg !94

match.arm116:                                     ; preds = %match.next111
  br label %match.end104, !dbg !94

match.arm118:                                     ; preds = %match.next88
  br label %match.end, !dbg !94

and.rhs:                                          ; preds = %for.end
  %match_enum_type122 = load ptr, ptr %match_enum_type, align 8, !dbg !97
  %v.i64123 = ptrtoint ptr %match_enum_type122 to i64, !dbg !97
  %streq124 = call i64 @str_eq(i64 %v.i64123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !97
  %strne.cmp = icmp eq i64 %streq124, 0, !dbg !97
  %strne = zext i1 %strne.cmp to i64, !dbg !97
  %and.r = trunc i64 %strne to i1, !dbg !97
  br label %and.merge, !dbg !97

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !97
  %cond125 = trunc i64 %and to i1, !dbg !97
  br i1 %cond125, label %then126, label %else127, !dbg !97

then126:                                          ; preds = %and.merge
  %enum_ty = alloca i64, align 8, !dbg !104
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !104
  %match_enum_type130 = load ptr, ptr %match_enum_type, align 8, !dbg !104
  %v.i64131 = ptrtoint ptr %match_enum_type130 to i64, !dbg !104
  %call132 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx129, i64 %v.i64131), !dbg !104
  store i64 %call132, ptr %enum_ty, align 8, !dbg !104
    #dbg_declare(ptr %enum_ty, !18, !DIExpression(), !105)
  %enum_ty133 = load i64, ptr %enum_ty, align 8, !dbg !104
  %eq134 = icmp eq i64 %enum_ty133, 0, !dbg !104
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !104
  %and.l136 = trunc i64 %eq.i64135 to i1, !dbg !104
  br i1 %and.l136, label %and.rhs137, label %and.merge138, !dbg !104

else127:                                          ; preds = %and.merge
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !106
  %a.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !106
  %call243 = call i64 @codegen_target_ty_size(ptr %a.ptr242), !dbg !106
  %call244 = call i64 @LLVMConstInt(i64 %call243, i64 255, i64 0), !dbg !106
  %mask245 = alloca i64, align 8, !dbg !106
  store i64 %call244, ptr %mask245, align 8, !dbg !106
    #dbg_declare(ptr %mask245, !33, !DIExpression(), !107)
  %call246 = call i64 @LLVMBuildAnd(i64 %fget8, i64 %call, i64 %call244, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !108
  store i64 %call246, ptr %tag120, align 8, !dbg !108
  br label %merge128, !dbg !108

merge128:                                         ; preds = %else127, %merge190
  %ifval247 = phi i64 [ %ifval240, %merge190 ], [ %call246, %else127 ], !dbg !108
  %ctx248 = load i64, ptr %ctx, align 8, !dbg !109
  %xm.ptr249 = inttoptr i64 %ctx248 to ptr, !dbg !109
  %fget250 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr249), !dbg !109
  %call251 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget250, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !109
  %merge_bb = alloca i64, align 8, !dbg !109
  store i64 %call251, ptr %merge_bb, align 8, !dbg !109
    #dbg_declare(ptr %merge_bb, !34, !DIExpression(), !110)
  %done = alloca i64, align 8, !dbg !111
  store i64 0, ptr %done, align 8, !dbg !111
    #dbg_declare(ptr %done, !35, !DIExpression(), !112)
  %ai = alloca i64, align 8, !dbg !113
  store i64 0, ptr %ai, align 8, !dbg !113
  br label %for.cond252, !dbg !113

and.rhs137:                                       ; preds = %then126
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !104
  %match_enum_type140 = load ptr, ptr %match_enum_type, align 8, !dbg !104
  %v.i64141 = ptrtoint ptr %match_enum_type140 to i64, !dbg !104
  %call142 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx139, i64 %v.i64141), !dbg !104
  %and.r143 = trunc i64 %call142 to i1, !dbg !104
  br label %and.merge138, !dbg !104

and.merge138:                                     ; preds = %and.rhs137, %then126
  %and144 = phi i64 [ 0, %then126 ], [ %call142, %and.rhs137 ], !dbg !104
  %cond145 = trunc i64 %and144 to i1, !dbg !104
  br i1 %cond145, label %then146, label %else147, !dbg !104

then146:                                          ; preds = %and.merge138
  %match_enum_type149 = load ptr, ptr %match_enum_type, align 8, !dbg !114
  %v.i64150 = ptrtoint ptr %match_enum_type149 to i64, !dbg !114
  %a.ptr151 = inttoptr i64 %v.i64150 to ptr, !dbg !114
  %call152 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr151, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat = ptrtoint ptr %call152 to i64, !dbg !114
  %ename = alloca i64, align 8, !dbg !114
  store i64 %r.nat, ptr %ename, align 8, !dbg !114
    #dbg_declare(ptr %ename, !19, !DIExpression(), !115)
  %etypes = alloca i64, align 8, !dbg !116
  %call153 = call i64 @List.new(), !dbg !116
  store i64 %call153, ptr %etypes, align 8, !dbg !116
    #dbg_declare(ptr %etypes, !20, !DIExpression(), !117)
  %etypes154 = load i64, ptr %etypes, align 8, !dbg !116
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !116
  %fget157 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr156), !dbg !116
  %call158 = call i64 @List.push(i64 %etypes154, i64 %fget157), !dbg !116
  %etypes159 = load i64, ptr %etypes, align 8, !dbg !116
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !116
  %a.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !116
  %call162 = call i64 @codegen_target_ty_size(ptr %a.ptr161), !dbg !116
  %call163 = call i64 @List.push(i64 %etypes159, i64 %call162), !dbg !116
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !118
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !118
  %fget166 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr165), !dbg !118
  %etypes167 = load i64, ptr %etypes, align 8, !dbg !118
  %call168 = call i64 @vela_make_named_struct_typed(i64 %fget166, i64 %r.nat, i64 %etypes167, i64 0), !dbg !118
  store i64 %call168, ptr %enum_ty, align 8, !dbg !118
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !118
  %match_enum_type170 = load ptr, ptr %match_enum_type, align 8, !dbg !118
  %v.i64171 = ptrtoint ptr %match_enum_type170 to i64, !dbg !118
  %enum_ty172 = load i64, ptr %enum_ty, align 8, !dbg !118
  %call173 = call i64 @CodegenCtx.register_enum_llvm_type(i64 %ctx169, i64 %v.i64171, i64 %enum_ty172), !dbg !118
  br label %merge148, !dbg !118

else147:                                          ; preds = %and.merge138
  br label %merge148, !dbg !118

merge148:                                         ; preds = %else147, %then146
  %ifval174 = phi i64 [ %call173, %then146 ], [ 0, %else147 ], !dbg !118
  %enum_ty175 = load i64, ptr %enum_ty, align 8, !dbg !118
  %ne176 = icmp ne i64 %enum_ty175, 0, !dbg !118
  %ne.i64177 = zext i1 %ne176 to i64, !dbg !118
  %and.l178 = trunc i64 %ne.i64177 to i1, !dbg !118
  br i1 %and.l178, label %and.rhs179, label %and.merge180, !dbg !118

and.rhs179:                                       ; preds = %merge148
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !118
  %match_enum_type182 = load ptr, ptr %match_enum_type, align 8, !dbg !118
  %v.i64183 = ptrtoint ptr %match_enum_type182 to i64, !dbg !118
  %call184 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx181, i64 %v.i64183), !dbg !118
  %and.r185 = trunc i64 %call184 to i1, !dbg !118
  br label %and.merge180, !dbg !118

and.merge180:                                     ; preds = %and.rhs179, %merge148
  %and186 = phi i64 [ 0, %merge148 ], [ %call184, %and.rhs179 ], !dbg !118
  %cond187 = trunc i64 %and186 to i1, !dbg !118
  br i1 %cond187, label %then188, label %else189, !dbg !118

then188:                                          ; preds = %and.merge180
  store i64 1, ptr %is_payload_enum, align 8, !dbg !119
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !120
  %a.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !120
  %call193 = call i64 @codegen_target_ty_size(ptr %a.ptr192), !dbg !120
  %call194 = call i64 @LLVMConstInt(i64 %call193, i64 0, i64 0), !dbg !120
  %zero_val = alloca i64, align 8, !dbg !120
  store i64 %call194, ptr %zero_val, align 8, !dbg !120
    #dbg_declare(ptr %zero_val, !21, !DIExpression(), !121)
  %call195 = call i64 @LLVMBuildICmp(i64 %fget8, i64 32, i64 %call, i64 %call194, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !122
  %is_null = alloca i64, align 8, !dbg !122
  store i64 %call195, ptr %is_null, align 8, !dbg !122
    #dbg_declare(ptr %is_null, !22, !DIExpression(), !123)
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !124
  %fget198 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr197), !dbg !124
  %call199 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget198, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !124
  %gep_bb = alloca i64, align 8, !dbg !124
  store i64 %call199, ptr %gep_bb, align 8, !dbg !124
    #dbg_declare(ptr %gep_bb, !23, !DIExpression(), !125)
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !126
  %xm.ptr201 = inttoptr i64 %ctx200 to ptr, !dbg !126
  %fget202 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr201), !dbg !126
  %call203 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget202, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %null_bb = alloca i64, align 8, !dbg !126
  store i64 %call203, ptr %null_bb, align 8, !dbg !126
    #dbg_declare(ptr %null_bb, !24, !DIExpression(), !127)
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !128
  %xm.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !128
  %fget206 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr205), !dbg !128
  %call207 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget206, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !128
  %done_bb = alloca i64, align 8, !dbg !128
  store i64 %call207, ptr %done_bb, align 8, !dbg !128
    #dbg_declare(ptr %done_bb, !25, !DIExpression(), !129)
  %call208 = call i64 @LLVMBuildCondBr(i64 %fget8, i64 %call195, i64 %call203, i64 %call199), !dbg !128
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call199), !dbg !128
  %ctx209 = load i64, ptr %ctx, align 8, !dbg !130
  %xm.ptr210 = inttoptr i64 %ctx209 to ptr, !dbg !130
  %fget211 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr210), !dbg !130
  %call212 = call i64 @LLVMBuildIntToPtr(i64 %fget8, i64 %call, i64 %fget211, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !130
  %subject_ptr = alloca i64, align 8, !dbg !130
  store i64 %call212, ptr %subject_ptr, align 8, !dbg !130
    #dbg_declare(ptr %subject_ptr, !26, !DIExpression(), !131)
  %enum_ty213 = load i64, ptr %enum_ty, align 8, !dbg !132
  %call214 = call i64 @vela_build_struct_gep(i64 %fget8, i64 %enum_ty213, i64 %call212, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !132
  %tag_gep = alloca i64, align 8, !dbg !132
  store i64 %call214, ptr %tag_gep, align 8, !dbg !132
    #dbg_declare(ptr %tag_gep, !27, !DIExpression(), !133)
  %ctx215 = load i64, ptr %ctx, align 8, !dbg !134
  %xm.ptr216 = inttoptr i64 %ctx215 to ptr, !dbg !134
  %fget217 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr216), !dbg !134
  %call218 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %fget217, i64 %call214, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !134
  %tag_i8 = alloca i64, align 8, !dbg !134
  store i64 %call218, ptr %tag_i8, align 8, !dbg !134
    #dbg_declare(ptr %tag_i8, !28, !DIExpression(), !135)
  %ctx219 = load i64, ptr %ctx, align 8, !dbg !136
  %a.ptr220 = inttoptr i64 %ctx219 to ptr, !dbg !136
  %call221 = call i64 @codegen_target_ty_size(ptr %a.ptr220), !dbg !136
  %call222 = call i64 @LLVMBuildZExt(i64 %fget8, i64 %call218, i64 %call221, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !136
  %tag_from_gep = alloca i64, align 8, !dbg !136
  store i64 %call222, ptr %tag_from_gep, align 8, !dbg !136
    #dbg_declare(ptr %tag_from_gep, !29, !DIExpression(), !137)
  %call223 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call207), !dbg !136
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call203), !dbg !136
  %ctx224 = load i64, ptr %ctx, align 8, !dbg !138
  %a.ptr225 = inttoptr i64 %ctx224 to ptr, !dbg !138
  %call226 = call i64 @codegen_target_ty_size(ptr %a.ptr225), !dbg !138
  %call227 = call i64 @LLVMConstInt(i64 %call226, i64 255, i64 0), !dbg !138
  %mask_val = alloca i64, align 8, !dbg !138
  store i64 %call227, ptr %mask_val, align 8, !dbg !138
    #dbg_declare(ptr %mask_val, !30, !DIExpression(), !139)
  %call228 = call i64 @LLVMBuildAnd(i64 %fget8, i64 %call, i64 %call227, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %tag_from_mask = alloca i64, align 8, !dbg !140
  store i64 %call228, ptr %tag_from_mask, align 8, !dbg !140
    #dbg_declare(ptr %tag_from_mask, !31, !DIExpression(), !141)
  %call229 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call207), !dbg !140
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call207), !dbg !140
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !142
  %a.ptr231 = inttoptr i64 %ctx230 to ptr, !dbg !142
  %call232 = call i64 @codegen_target_ty_size(ptr %a.ptr231), !dbg !142
  %call233 = call i64 @LLVMBuildPhi(i64 %fget8, i64 %call232, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !142
  store i64 %call233, ptr %tag120, align 8, !dbg !142
  %tag234 = load i64, ptr %tag120, align 8, !dbg !142
  call void @vela_phi_add_incoming2(i64 %tag234, i64 %call222, i64 %call199, i64 %call228, i64 %call203), !dbg !142
  br label %merge190, !dbg !142

else189:                                          ; preds = %and.merge180
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !143
  %a.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !143
  %call237 = call i64 @codegen_target_ty_size(ptr %a.ptr236), !dbg !143
  %call238 = call i64 @LLVMConstInt(i64 %call237, i64 255, i64 0), !dbg !143
  %mask = alloca i64, align 8, !dbg !143
  store i64 %call238, ptr %mask, align 8, !dbg !143
    #dbg_declare(ptr %mask, !32, !DIExpression(), !144)
  %call239 = call i64 @LLVMBuildAnd(i64 %fget8, i64 %call, i64 %call238, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !145
  store i64 %call239, ptr %tag120, align 8, !dbg !145
  br label %merge190, !dbg !145

merge190:                                         ; preds = %else189, %then188
  %ifval240 = phi i64 [ 0, %then188 ], [ %call239, %else189 ], !dbg !145
  br label %merge128, !dbg !145

for.cond252:                                      ; preds = %for.inc254, %merge128
  %i256 = load i64, ptr %ai, align 8, !dbg !113
  %cmp257 = icmp slt i64 %i256, %call12, !dbg !113
  br i1 %cmp257, label %for.body253, label %for.end255, !dbg !113

for.body253:                                      ; preds = %for.cond252
  %done258 = load i64, ptr %done, align 8, !dbg !113
  %not.cmp = icmp eq i64 %done258, 0, !dbg !113
  %not = zext i1 %not.cmp to i64, !dbg !113
  %cond259 = trunc i64 %not to i1, !dbg !113
  br i1 %cond259, label %then260, label %else261, !dbg !113

for.inc254:                                       ; preds = %merge262
  %i.cur755 = load i64, ptr %ai, align 8, !dbg !146
  %i.next756 = add i64 %i.cur755, 1, !dbg !146
  store i64 %i.next756, ptr %ai, align 8, !dbg !146
  br label %for.cond252, !dbg !146

for.end255:                                       ; preds = %for.cond252
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call251), !dbg !146
  %ctx757 = load i64, ptr %ctx, align 8, !dbg !147
  %a.ptr758 = inttoptr i64 %ctx757 to ptr, !dbg !147
  %call759 = call i64 @codegen_target_ty_size(ptr %a.ptr758), !dbg !147
  %call760 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %call759, i64 %call15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !147
  ret i64 %call760, !dbg !147

then260:                                          ; preds = %for.body253
  %ai263 = load i64, ptr %ai, align 8, !dbg !148
  %idx264 = call i64 @List.__index(i64 %fget11, i64 %ai263), !dbg !148
  %arm = alloca i64, align 8, !dbg !148
  store i64 %idx264, ptr %arm, align 8, !dbg !148
    #dbg_declare(ptr %arm, !36, !DIExpression(), !149)
  %call265 = call i64 @MatchArm.__field_get_pattern(i64 %idx264), !dbg !150
  %pat = alloca i64, align 8, !dbg !150
  store i64 %call265, ptr %pat, align 8, !dbg !150
    #dbg_declare(ptr %pat, !37, !DIExpression(), !151)
  %call266 = call i64 @MatchArm.__field_get_body(i64 %idx264), !dbg !152
  %arm_body = alloca i64, align 8, !dbg !152
  store i64 %call266, ptr %arm_body, align 8, !dbg !152
    #dbg_declare(ptr %arm_body, !38, !DIExpression(), !153)
  %is_wildcard = alloca i64, align 8, !dbg !154
  store i64 0, ptr %is_wildcard, align 8, !dbg !154
    #dbg_declare(ptr %is_wildcard, !39, !DIExpression(), !155)
  %arm_tag_val = alloca i64, align 8, !dbg !156
  store i64 -1, ptr %arm_tag_val, align 8, !dbg !156
    #dbg_declare(ptr %arm_tag_val, !40, !DIExpression(), !157)
  %has_payload = alloca i64, align 8, !dbg !158
  store i64 0, ptr %has_payload, align 8, !dbg !158
    #dbg_declare(ptr %has_payload, !41, !DIExpression(), !159)
  %payload_name = alloca ptr, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %payload_name, align 8, !dbg !160
    #dbg_declare(ptr %payload_name, !42, !DIExpression(), !161)
  %pat_enum_type = alloca ptr, align 8, !dbg !162
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %pat_enum_type, align 8, !dbg !162
    #dbg_declare(ptr %pat_enum_type, !43, !DIExpression(), !163)
  %pat_variant_name = alloca ptr, align 8, !dbg !164
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %pat_variant_name, align 8, !dbg !164
    #dbg_declare(ptr %pat_variant_name, !44, !DIExpression(), !165)
  %match.res267 = alloca i64, align 8, !dbg !164
  store i64 0, ptr %match.res267, align 8, !dbg !164
  %is.null268 = icmp eq i64 %call265, 0, !dbg !164
  br i1 %is.null268, label %tag.null270, label %tag.gep269, !dbg !164

else261:                                          ; preds = %for.body253
  br label %merge262, !dbg !146

merge262:                                         ; preds = %else261, %merge743
  %ifval754 = phi i64 [ %ifval753, %merge743 ], [ 0, %else261 ], !dbg !146
  br label %for.inc254, !dbg !146

tag.gep269:                                       ; preds = %then260
  %subj.ptr272 = inttoptr i64 %call265 to ptr, !dbg !164
  %tag.ptr273 = getelementptr inbounds nuw %Expr, ptr %subj.ptr272, i32 0, i32 0, !dbg !164
  %tag.i8274 = load i8, ptr %tag.ptr273, align 1, !dbg !164
  %tag.ext275 = zext i8 %tag.i8274 to i64, !dbg !164
  br label %tag.done271, !dbg !164

tag.null270:                                      ; preds = %then260
  %tag.mask276 = and i64 %call265, 255, !dbg !164
  br label %tag.done271, !dbg !164

tag.done271:                                      ; preds = %tag.null270, %tag.gep269
  %tag277 = phi i64 [ %tag.ext275, %tag.gep269 ], [ %tag.mask276, %tag.null270 ], !dbg !164
  %ctor.ptr280 = call ptr @Expr.Ident(), !dbg !164
  %ctag.ptr281 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr280, i32 0, i32 0, !dbg !164
  %ctag.i8282 = load i8, ptr %ctag.ptr281, align 1, !dbg !164
  %ctag283 = zext i8 %ctag.i8282 to i64, !dbg !164
  %match.cmp284 = icmp eq i64 %tag277, %ctag283, !dbg !164
  br i1 %match.cmp284, label %match.arm279, label %match.next285, !dbg !164

match.end278:                                     ; preds = %match.arm434, %match.end417, %merge365, %merge294
  %match.val435 = load i64, ptr %match.res267, align 8, !dbg !166
  %ctx436 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr437 = inttoptr i64 %ctx436 to ptr, !dbg !167
  %fget438 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr437), !dbg !167
  %call439 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget438, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !167
  %body_bb = alloca i64, align 8, !dbg !167
  store i64 %call439, ptr %body_bb, align 8, !dbg !167
    #dbg_declare(ptr %body_bb, !50, !DIExpression(), !168)
  %next_check = alloca i64, align 8, !dbg !169
  store i64 0, ptr %next_check, align 8, !dbg !169
    #dbg_declare(ptr %next_check, !51, !DIExpression(), !170)
  %is_wildcard440 = load i64, ptr %is_wildcard, align 8, !dbg !169
  %cond441 = trunc i64 %is_wildcard440 to i1, !dbg !169
  br i1 %cond441, label %then442, label %else443, !dbg !169

match.arm279:                                     ; preds = %tag.done271
  %subj.ptr2286 = inttoptr i64 %call265 to ptr, !dbg !164
  %pay.ptr287 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2286, i32 0, i32 1, !dbg !164
  %payload288 = load i64, ptr %pay.ptr287, align 8, !dbg !164
  %call289 = call i64 @IdentExpr.__field_get_name(i64 %payload288), !dbg !164
  %streq290 = call i64 @str_eq(i64 %call289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !164
  %cond291 = trunc i64 %streq290 to i1, !dbg !164
  br i1 %cond291, label %then292, label %else293, !dbg !164

match.next285:                                    ; preds = %tag.done271
  %ctor.ptr297 = call ptr @Expr.Call(), !dbg !171
  %ctag.ptr298 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr297, i32 0, i32 0, !dbg !171
  %ctag.i8299 = load i8, ptr %ctag.ptr298, align 1, !dbg !171
  %ctag300 = zext i8 %ctag.i8299 to i64, !dbg !171
  %match.cmp301 = icmp eq i64 %tag277, %ctag300, !dbg !171
  br i1 %match.cmp301, label %match.arm296, label %match.next302, !dbg !171

then292:                                          ; preds = %match.arm279
  store i64 1, ptr %is_wildcard, align 8, !dbg !171
  br label %merge294, !dbg !171

else293:                                          ; preds = %match.arm279
  br label %merge294, !dbg !171

merge294:                                         ; preds = %else293, %then292
  %ifval295 = phi i64 [ 1, %then292 ], [ 0, %else293 ], !dbg !171
  store i64 %ifval295, ptr %match.res267, align 8, !dbg !171
  br label %match.end278, !dbg !171

match.arm296:                                     ; preds = %match.next285
  %subj.ptr2303 = inttoptr i64 %call265 to ptr, !dbg !171
  %pay.ptr304 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2303, i32 0, i32 1, !dbg !171
  %payload305 = load i64, ptr %pay.ptr304, align 8, !dbg !171
  %call306 = call i64 @CallExpr.__field_get_func(i64 %payload305), !dbg !171
  %match.res307 = alloca i64, align 8, !dbg !171
  store i64 0, ptr %match.res307, align 8, !dbg !171
  %is.null308 = icmp eq i64 %call306, 0, !dbg !171
  br i1 %is.null308, label %tag.null310, label %tag.gep309, !dbg !171

match.next302:                                    ; preds = %match.next285
  %ctor.ptr394 = call ptr @Expr.Field(), !dbg !172
  %ctag.ptr395 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr394, i32 0, i32 0, !dbg !172
  %ctag.i8396 = load i8, ptr %ctag.ptr395, align 1, !dbg !172
  %ctag397 = zext i8 %ctag.i8396 to i64, !dbg !172
  %match.cmp398 = icmp eq i64 %tag277, %ctag397, !dbg !172
  br i1 %match.cmp398, label %match.arm393, label %match.next399, !dbg !172

tag.gep309:                                       ; preds = %match.arm296
  %subj.ptr312 = inttoptr i64 %call306 to ptr, !dbg !171
  %tag.ptr313 = getelementptr inbounds nuw %Expr, ptr %subj.ptr312, i32 0, i32 0, !dbg !171
  %tag.i8314 = load i8, ptr %tag.ptr313, align 1, !dbg !171
  %tag.ext315 = zext i8 %tag.i8314 to i64, !dbg !171
  br label %tag.done311, !dbg !171

tag.null310:                                      ; preds = %match.arm296
  %tag.mask316 = and i64 %call306, 255, !dbg !171
  br label %tag.done311, !dbg !171

tag.done311:                                      ; preds = %tag.null310, %tag.gep309
  %tag317 = phi i64 [ %tag.ext315, %tag.gep309 ], [ %tag.mask316, %tag.null310 ], !dbg !171
  %ctor.ptr320 = call ptr @Expr.Field(), !dbg !171
  %ctag.ptr321 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr320, i32 0, i32 0, !dbg !171
  %ctag.i8322 = load i8, ptr %ctag.ptr321, align 1, !dbg !171
  %ctag323 = zext i8 %ctag.i8322 to i64, !dbg !171
  %match.cmp324 = icmp eq i64 %tag317, %ctag323, !dbg !171
  br i1 %match.cmp324, label %match.arm319, label %match.next325, !dbg !171

match.end318:                                     ; preds = %match.arm358, %match.end342
  %match.val359 = load i64, ptr %match.res307, align 8, !dbg !173
  %call360 = call i64 @CallExpr.__field_get_args(i64 %payload305), !dbg !174
  %call_args = alloca i64, align 8, !dbg !174
  store i64 %call360, ptr %call_args, align 8, !dbg !174
    #dbg_declare(ptr %call_args, !47, !DIExpression(), !175)
  %call361 = call i64 @List.len(i64 %call360), !dbg !174
  %gt = icmp sgt i64 %call361, 0, !dbg !174
  %gt.i64 = zext i1 %gt to i64, !dbg !174
  %cond362 = trunc i64 %gt.i64 to i1, !dbg !174
  br i1 %cond362, label %then363, label %else364, !dbg !174

match.arm319:                                     ; preds = %tag.done311
  %subj.ptr2326 = inttoptr i64 %call306 to ptr, !dbg !171
  %pay.ptr327 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2326, i32 0, i32 1, !dbg !171
  %payload328 = load i64, ptr %pay.ptr327, align 8, !dbg !171
  %call329 = call i64 @FieldExpr.__field_get_field(i64 %payload328), !dbg !176
  %vname = alloca i64, align 8, !dbg !176
  store i64 %call329, ptr %vname, align 8, !dbg !176
    #dbg_declare(ptr %vname, !45, !DIExpression(), !177)
  %call330 = call i64 @FieldExpr.__field_get_x(i64 %payload328), !dbg !176
  %match.res331 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res331, align 8, !dbg !176
  %is.null332 = icmp eq i64 %call330, 0, !dbg !176
  br i1 %is.null332, label %tag.null334, label %tag.gep333, !dbg !176

match.next325:                                    ; preds = %tag.done311
  br label %match.arm358, !dbg !173

tag.gep333:                                       ; preds = %match.arm319
  %subj.ptr336 = inttoptr i64 %call330 to ptr, !dbg !176
  %tag.ptr337 = getelementptr inbounds nuw %Expr, ptr %subj.ptr336, i32 0, i32 0, !dbg !176
  %tag.i8338 = load i8, ptr %tag.ptr337, align 1, !dbg !176
  %tag.ext339 = zext i8 %tag.i8338 to i64, !dbg !176
  br label %tag.done335, !dbg !176

tag.null334:                                      ; preds = %match.arm319
  %tag.mask340 = and i64 %call330, 255, !dbg !176
  br label %tag.done335, !dbg !176

tag.done335:                                      ; preds = %tag.null334, %tag.gep333
  %tag341 = phi i64 [ %tag.ext339, %tag.gep333 ], [ %tag.mask340, %tag.null334 ], !dbg !176
  %ctor.ptr344 = call ptr @Expr.Ident(), !dbg !176
  %ctag.ptr345 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr344, i32 0, i32 0, !dbg !176
  %ctag.i8346 = load i8, ptr %ctag.ptr345, align 1, !dbg !176
  %ctag347 = zext i8 %ctag.i8346 to i64, !dbg !176
  %match.cmp348 = icmp eq i64 %tag341, %ctag347, !dbg !176
  br i1 %match.cmp348, label %match.arm343, label %match.next349, !dbg !176

match.end342:                                     ; preds = %match.arm356, %match.arm343
  %match.val357 = load i64, ptr %match.res331, align 8, !dbg !173
  store i64 %match.val357, ptr %match.res307, align 8, !dbg !173
  br label %match.end318, !dbg !173

match.arm343:                                     ; preds = %tag.done335
  %subj.ptr2350 = inttoptr i64 %call330 to ptr, !dbg !176
  %pay.ptr351 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2350, i32 0, i32 1, !dbg !176
  %payload352 = load i64, ptr %pay.ptr351, align 8, !dbg !176
  %call353 = call i64 @IdentExpr.__field_get_name(i64 %payload352), !dbg !178
  %tname = alloca i64, align 8, !dbg !178
  store i64 %call353, ptr %tname, align 8, !dbg !178
    #dbg_declare(ptr %tname, !46, !DIExpression(), !179)
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !180
  %call355 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx354, i64 %call353, i64 %call329), !dbg !180
  store i64 %call355, ptr %arm_tag_val, align 8, !dbg !180
  store i64 %call353, ptr %pat_enum_type, align 8, !dbg !181
  store i64 %call329, ptr %pat_variant_name, align 8, !dbg !173
  store i64 %call329, ptr %match.res331, align 8, !dbg !173
  br label %match.end342, !dbg !173

match.next349:                                    ; preds = %tag.done335
  br label %match.arm356, !dbg !173

match.arm356:                                     ; preds = %match.next349
  br label %match.end342, !dbg !173

match.arm358:                                     ; preds = %match.next325
  br label %match.end318, !dbg !173

then363:                                          ; preds = %match.end318
  %idx366 = call i64 @List.__index(i64 %call360, i64 0), !dbg !174
  %match.res367 = alloca i64, align 8, !dbg !174
  store i64 0, ptr %match.res367, align 8, !dbg !174
  %is.null368 = icmp eq i64 %idx366, 0, !dbg !174
  br i1 %is.null368, label %tag.null370, label %tag.gep369, !dbg !174

else364:                                          ; preds = %match.end318
  br label %merge365, !dbg !172

merge365:                                         ; preds = %else364, %match.end378
  %ifval392 = phi i64 [ %match.val391, %match.end378 ], [ 0, %else364 ], !dbg !172
  store i64 %ifval392, ptr %match.res267, align 8, !dbg !172
  br label %match.end278, !dbg !172

tag.gep369:                                       ; preds = %then363
  %subj.ptr372 = inttoptr i64 %idx366 to ptr, !dbg !174
  %tag.ptr373 = getelementptr inbounds nuw %Expr, ptr %subj.ptr372, i32 0, i32 0, !dbg !174
  %tag.i8374 = load i8, ptr %tag.ptr373, align 1, !dbg !174
  %tag.ext375 = zext i8 %tag.i8374 to i64, !dbg !174
  br label %tag.done371, !dbg !174

tag.null370:                                      ; preds = %then363
  %tag.mask376 = and i64 %idx366, 255, !dbg !174
  br label %tag.done371, !dbg !174

tag.done371:                                      ; preds = %tag.null370, %tag.gep369
  %tag377 = phi i64 [ %tag.ext375, %tag.gep369 ], [ %tag.mask376, %tag.null370 ], !dbg !174
  %ctor.ptr380 = call ptr @Expr.Ident(), !dbg !174
  %ctag.ptr381 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr380, i32 0, i32 0, !dbg !174
  %ctag.i8382 = load i8, ptr %ctag.ptr381, align 1, !dbg !174
  %ctag383 = zext i8 %ctag.i8382 to i64, !dbg !174
  %match.cmp384 = icmp eq i64 %tag377, %ctag383, !dbg !174
  br i1 %match.cmp384, label %match.arm379, label %match.next385, !dbg !174

match.end378:                                     ; preds = %match.arm390, %match.arm379
  %match.val391 = load i64, ptr %match.res367, align 8, !dbg !172
  br label %merge365, !dbg !172

match.arm379:                                     ; preds = %tag.done371
  %subj.ptr2386 = inttoptr i64 %idx366 to ptr, !dbg !174
  %pay.ptr387 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2386, i32 0, i32 1, !dbg !174
  %payload388 = load i64, ptr %pay.ptr387, align 8, !dbg !174
  %call389 = call i64 @IdentExpr.__field_get_name(i64 %payload388), !dbg !182
  store i64 %call389, ptr %payload_name, align 8, !dbg !182
  store i64 1, ptr %has_payload, align 8, !dbg !172
  store i64 1, ptr %match.res367, align 8, !dbg !172
  br label %match.end378, !dbg !172

match.next385:                                    ; preds = %tag.done371
  br label %match.arm390, !dbg !172

match.arm390:                                     ; preds = %match.next385
  br label %match.end378, !dbg !172

match.arm393:                                     ; preds = %match.next302
  %subj.ptr2400 = inttoptr i64 %call265 to ptr, !dbg !172
  %pay.ptr401 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2400, i32 0, i32 1, !dbg !172
  %payload402 = load i64, ptr %pay.ptr401, align 8, !dbg !172
  %call403 = call i64 @FieldExpr.__field_get_field(i64 %payload402), !dbg !183
  %vname404 = alloca i64, align 8, !dbg !183
  store i64 %call403, ptr %vname404, align 8, !dbg !183
    #dbg_declare(ptr %vname404, !48, !DIExpression(), !184)
  %call405 = call i64 @FieldExpr.__field_get_x(i64 %payload402), !dbg !183
  %match.res406 = alloca i64, align 8, !dbg !183
  store i64 0, ptr %match.res406, align 8, !dbg !183
  %is.null407 = icmp eq i64 %call405, 0, !dbg !183
  br i1 %is.null407, label %tag.null409, label %tag.gep408, !dbg !183

match.next399:                                    ; preds = %match.next302
  br label %match.arm434, !dbg !185

tag.gep408:                                       ; preds = %match.arm393
  %subj.ptr411 = inttoptr i64 %call405 to ptr, !dbg !183
  %tag.ptr412 = getelementptr inbounds nuw %Expr, ptr %subj.ptr411, i32 0, i32 0, !dbg !183
  %tag.i8413 = load i8, ptr %tag.ptr412, align 1, !dbg !183
  %tag.ext414 = zext i8 %tag.i8413 to i64, !dbg !183
  br label %tag.done410, !dbg !183

tag.null409:                                      ; preds = %match.arm393
  %tag.mask415 = and i64 %call405, 255, !dbg !183
  br label %tag.done410, !dbg !183

tag.done410:                                      ; preds = %tag.null409, %tag.gep408
  %tag416 = phi i64 [ %tag.ext414, %tag.gep408 ], [ %tag.mask415, %tag.null409 ], !dbg !183
  %ctor.ptr419 = call ptr @Expr.Ident(), !dbg !183
  %ctag.ptr420 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr419, i32 0, i32 0, !dbg !183
  %ctag.i8421 = load i8, ptr %ctag.ptr420, align 1, !dbg !183
  %ctag422 = zext i8 %ctag.i8421 to i64, !dbg !183
  %match.cmp423 = icmp eq i64 %tag416, %ctag422, !dbg !183
  br i1 %match.cmp423, label %match.arm418, label %match.next424, !dbg !183

match.end417:                                     ; preds = %match.arm432, %match.arm418
  %match.val433 = load i64, ptr %match.res406, align 8, !dbg !185
  store i64 %match.val433, ptr %match.res267, align 8, !dbg !185
  br label %match.end278, !dbg !185

match.arm418:                                     ; preds = %tag.done410
  %subj.ptr2425 = inttoptr i64 %call405 to ptr, !dbg !183
  %pay.ptr426 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2425, i32 0, i32 1, !dbg !183
  %payload427 = load i64, ptr %pay.ptr426, align 8, !dbg !183
  %call428 = call i64 @IdentExpr.__field_get_name(i64 %payload427), !dbg !186
  %tname429 = alloca i64, align 8, !dbg !186
  store i64 %call428, ptr %tname429, align 8, !dbg !186
    #dbg_declare(ptr %tname429, !49, !DIExpression(), !187)
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !185
  %call431 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx430, i64 %call428, i64 %call403), !dbg !185
  store i64 %call431, ptr %arm_tag_val, align 8, !dbg !185
  store i64 %call431, ptr %match.res406, align 8, !dbg !185
  br label %match.end417, !dbg !185

match.next424:                                    ; preds = %tag.done410
  br label %match.arm432, !dbg !185

match.arm432:                                     ; preds = %match.next424
  br label %match.end417, !dbg !185

match.arm434:                                     ; preds = %match.next399
  store i64 1, ptr %is_wildcard, align 8, !dbg !166
  store i64 1, ptr %match.res267, align 8, !dbg !166
  br label %match.end278, !dbg !166

then442:                                          ; preds = %match.end278
  %call445 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call439), !dbg !169
  br label %merge444, !dbg !169

else443:                                          ; preds = %match.end278
  %tag_const = alloca i64, align 8, !dbg !188
  store i64 0, ptr %tag_const, align 8, !dbg !188
    #dbg_declare(ptr %tag_const, !52, !DIExpression(), !189)
  %arm_tag_val446 = load i64, ptr %arm_tag_val, align 8, !dbg !188
  %eq447 = icmp eq i64 %arm_tag_val446, -1, !dbg !188
  %eq.i64448 = zext i1 %eq447 to i64, !dbg !188
  %cond449 = trunc i64 %eq.i64448 to i1, !dbg !188
  br i1 %cond449, label %then450, label %else451, !dbg !188

merge444:                                         ; preds = %merge648, %then442
  %ifval657 = phi i64 [ %call445, %then442 ], [ %ifval656, %merge648 ], !dbg !190
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call439), !dbg !190
  %ctx658 = load i64, ptr %ctx, align 8, !dbg !190
  %call659 = call i64 @CodegenCtx.push_scope(i64 %ctx658), !dbg !190
  %has_payload660 = load i64, ptr %has_payload, align 8, !dbg !190
  %cond661 = trunc i64 %has_payload660 to i1, !dbg !190
  br i1 %cond661, label %then662, label %else663, !dbg !190

then450:                                          ; preds = %else443
  %ctor_name = alloca ptr, align 8, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %ctor_name, align 8, !dbg !191
    #dbg_declare(ptr %ctor_name, !53, !DIExpression(), !192)
  %match.res453 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %match.res453, align 8, !dbg !191
  %is.null454 = icmp eq i64 %call265, 0, !dbg !191
  br i1 %is.null454, label %tag.null456, label %tag.gep455, !dbg !191

else451:                                          ; preds = %else443
  %ctx634 = load i64, ptr %ctx, align 8, !dbg !193
  %a.ptr635 = inttoptr i64 %ctx634 to ptr, !dbg !193
  %call636 = call i64 @codegen_target_ty_size(ptr %a.ptr635), !dbg !193
  %arm_tag_val637 = load i64, ptr %arm_tag_val, align 8, !dbg !193
  %call638 = call i64 @LLVMConstInt(i64 %call636, i64 %arm_tag_val637, i64 0), !dbg !193
  store i64 %call638, ptr %tag_const, align 8, !dbg !193
  br label %merge452, !dbg !193

merge452:                                         ; preds = %else451, %merge583
  %ifval639 = phi i64 [ %ifval633, %merge583 ], [ %call638, %else451 ], !dbg !193
  %tag640 = load i64, ptr %tag120, align 8, !dbg !194
  %tag_const641 = load i64, ptr %tag_const, align 8, !dbg !194
  %call642 = call i64 @LLVMBuildICmp(i64 %fget8, i64 32, i64 %tag640, i64 %tag_const641, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !194
  %cmp643 = alloca i64, align 8, !dbg !194
  store i64 %call642, ptr %cmp643, align 8, !dbg !194
    #dbg_declare(ptr %cmp643, !66, !DIExpression(), !195)
  %ai644 = load i64, ptr %ai, align 8, !dbg !194
  %add = add i64 %ai644, 1, !dbg !194
  %lt = icmp slt i64 %add, %call12, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond645 = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond645, label %then646, label %else647, !dbg !194

tag.gep455:                                       ; preds = %then450
  %subj.ptr458 = inttoptr i64 %call265 to ptr, !dbg !191
  %tag.ptr459 = getelementptr inbounds nuw %Expr, ptr %subj.ptr458, i32 0, i32 0, !dbg !191
  %tag.i8460 = load i8, ptr %tag.ptr459, align 1, !dbg !191
  %tag.ext461 = zext i8 %tag.i8460 to i64, !dbg !191
  br label %tag.done457, !dbg !191

tag.null456:                                      ; preds = %then450
  %tag.mask462 = and i64 %call265, 255, !dbg !191
  br label %tag.done457, !dbg !191

tag.done457:                                      ; preds = %tag.null456, %tag.gep455
  %tag463 = phi i64 [ %tag.ext461, %tag.gep455 ], [ %tag.mask462, %tag.null456 ], !dbg !191
  %ctor.ptr466 = call ptr @Expr.Call(), !dbg !191
  %ctag.ptr467 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr466, i32 0, i32 0, !dbg !191
  %ctag.i8468 = load i8, ptr %ctag.ptr467, align 1, !dbg !191
  %ctag469 = zext i8 %ctag.i8468 to i64, !dbg !191
  %match.cmp470 = icmp eq i64 %tag463, %ctag469, !dbg !191
  br i1 %match.cmp470, label %match.arm465, label %match.next471, !dbg !191

match.end464:                                     ; preds = %match.arm573, %match.end555, %match.end487
  %match.val574 = load i64, ptr %match.res453, align 8, !dbg !196
  %ctor_name575 = load ptr, ptr %ctor_name, align 8, !dbg !196
  %v.i64576 = ptrtoint ptr %ctor_name575 to i64, !dbg !196
  %streq577 = call i64 @str_eq(i64 %v.i64576, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !196
  %strne.cmp578 = icmp eq i64 %streq577, 0, !dbg !196
  %strne579 = zext i1 %strne.cmp578 to i64, !dbg !196
  %cond580 = trunc i64 %strne579 to i1, !dbg !196
  br i1 %cond580, label %then581, label %else582, !dbg !196

match.arm465:                                     ; preds = %tag.done457
  %subj.ptr2472 = inttoptr i64 %call265 to ptr, !dbg !191
  %pay.ptr473 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2472, i32 0, i32 1, !dbg !191
  %payload474 = load i64, ptr %pay.ptr473, align 8, !dbg !191
  %call475 = call i64 @CallExpr.__field_get_func(i64 %payload474), !dbg !191
  %match.res476 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %match.res476, align 8, !dbg !191
  %is.null477 = icmp eq i64 %call475, 0, !dbg !191
  br i1 %is.null477, label %tag.null479, label %tag.gep478, !dbg !191

match.next471:                                    ; preds = %tag.done457
  %ctor.ptr532 = call ptr @Expr.Field(), !dbg !197
  %ctag.ptr533 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr532, i32 0, i32 0, !dbg !197
  %ctag.i8534 = load i8, ptr %ctag.ptr533, align 1, !dbg !197
  %ctag535 = zext i8 %ctag.i8534 to i64, !dbg !197
  %match.cmp536 = icmp eq i64 %tag463, %ctag535, !dbg !197
  br i1 %match.cmp536, label %match.arm531, label %match.next537, !dbg !197

tag.gep478:                                       ; preds = %match.arm465
  %subj.ptr481 = inttoptr i64 %call475 to ptr, !dbg !191
  %tag.ptr482 = getelementptr inbounds nuw %Expr, ptr %subj.ptr481, i32 0, i32 0, !dbg !191
  %tag.i8483 = load i8, ptr %tag.ptr482, align 1, !dbg !191
  %tag.ext484 = zext i8 %tag.i8483 to i64, !dbg !191
  br label %tag.done480, !dbg !191

tag.null479:                                      ; preds = %match.arm465
  %tag.mask485 = and i64 %call475, 255, !dbg !191
  br label %tag.done480, !dbg !191

tag.done480:                                      ; preds = %tag.null479, %tag.gep478
  %tag486 = phi i64 [ %tag.ext484, %tag.gep478 ], [ %tag.mask485, %tag.null479 ], !dbg !191
  %ctor.ptr489 = call ptr @Expr.Field(), !dbg !191
  %ctag.ptr490 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr489, i32 0, i32 0, !dbg !191
  %ctag.i8491 = load i8, ptr %ctag.ptr490, align 1, !dbg !191
  %ctag492 = zext i8 %ctag.i8491 to i64, !dbg !191
  %match.cmp493 = icmp eq i64 %tag486, %ctag492, !dbg !191
  br i1 %match.cmp493, label %match.arm488, label %match.next494, !dbg !191

match.end487:                                     ; preds = %match.arm529, %match.end511
  %match.val530 = load i64, ptr %match.res476, align 8, !dbg !197
  store i64 %match.val530, ptr %match.res453, align 8, !dbg !197
  br label %match.end464, !dbg !197

match.arm488:                                     ; preds = %tag.done480
  %subj.ptr2495 = inttoptr i64 %call475 to ptr, !dbg !191
  %pay.ptr496 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2495, i32 0, i32 1, !dbg !191
  %payload497 = load i64, ptr %pay.ptr496, align 8, !dbg !191
  %call498 = call i64 @FieldExpr.__field_get_field(i64 %payload497), !dbg !198
  %pvn = alloca i64, align 8, !dbg !198
  store i64 %call498, ptr %pvn, align 8, !dbg !198
    #dbg_declare(ptr %pvn, !54, !DIExpression(), !199)
  %call499 = call i64 @FieldExpr.__field_get_x(i64 %payload497), !dbg !198
  %match.res500 = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res500, align 8, !dbg !198
  %is.null501 = icmp eq i64 %call499, 0, !dbg !198
  br i1 %is.null501, label %tag.null503, label %tag.gep502, !dbg !198

match.next494:                                    ; preds = %tag.done480
  br label %match.arm529, !dbg !197

tag.gep502:                                       ; preds = %match.arm488
  %subj.ptr505 = inttoptr i64 %call499 to ptr, !dbg !198
  %tag.ptr506 = getelementptr inbounds nuw %Expr, ptr %subj.ptr505, i32 0, i32 0, !dbg !198
  %tag.i8507 = load i8, ptr %tag.ptr506, align 1, !dbg !198
  %tag.ext508 = zext i8 %tag.i8507 to i64, !dbg !198
  br label %tag.done504, !dbg !198

tag.null503:                                      ; preds = %match.arm488
  %tag.mask509 = and i64 %call499, 255, !dbg !198
  br label %tag.done504, !dbg !198

tag.done504:                                      ; preds = %tag.null503, %tag.gep502
  %tag510 = phi i64 [ %tag.ext508, %tag.gep502 ], [ %tag.mask509, %tag.null503 ], !dbg !198
  %ctor.ptr513 = call ptr @Expr.Ident(), !dbg !198
  %ctag.ptr514 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr513, i32 0, i32 0, !dbg !198
  %ctag.i8515 = load i8, ptr %ctag.ptr514, align 1, !dbg !198
  %ctag516 = zext i8 %ctag.i8515 to i64, !dbg !198
  %match.cmp517 = icmp eq i64 %tag510, %ctag516, !dbg !198
  br i1 %match.cmp517, label %match.arm512, label %match.next518, !dbg !198

match.end511:                                     ; preds = %match.arm527, %match.arm512
  %match.val528 = load i64, ptr %match.res500, align 8, !dbg !197
  store i64 %match.val528, ptr %match.res476, align 8, !dbg !197
  br label %match.end487, !dbg !197

match.arm512:                                     ; preds = %tag.done504
  %subj.ptr2519 = inttoptr i64 %call499 to ptr, !dbg !198
  %pay.ptr520 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2519, i32 0, i32 1, !dbg !198
  %payload521 = load i64, ptr %pay.ptr520, align 8, !dbg !198
  %call522 = call i64 @IdentExpr.__field_get_name(i64 %payload521), !dbg !197
  %a.ptr523 = inttoptr i64 %call522 to ptr, !dbg !197
  %a.ptr524 = inttoptr i64 %call498 to ptr, !dbg !197
  %call525 = call ptr @vela_str_concat3(ptr %a.ptr523, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), ptr %a.ptr524), !dbg !197
  %r.nat526 = ptrtoint ptr %call525 to i64, !dbg !197
  store i64 %r.nat526, ptr %ctor_name, align 8, !dbg !197
  store i64 %r.nat526, ptr %match.res500, align 8, !dbg !197
  br label %match.end511, !dbg !197

match.next518:                                    ; preds = %tag.done504
  br label %match.arm527, !dbg !197

match.arm527:                                     ; preds = %match.next518
  br label %match.end511, !dbg !197

match.arm529:                                     ; preds = %match.next494
  br label %match.end487, !dbg !197

match.arm531:                                     ; preds = %match.next471
  %subj.ptr2538 = inttoptr i64 %call265 to ptr, !dbg !197
  %pay.ptr539 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2538, i32 0, i32 1, !dbg !197
  %payload540 = load i64, ptr %pay.ptr539, align 8, !dbg !197
  %call541 = call i64 @FieldExpr.__field_get_field(i64 %payload540), !dbg !200
  %pvn542 = alloca i64, align 8, !dbg !200
  store i64 %call541, ptr %pvn542, align 8, !dbg !200
    #dbg_declare(ptr %pvn542, !55, !DIExpression(), !201)
  %call543 = call i64 @FieldExpr.__field_get_x(i64 %payload540), !dbg !200
  %match.res544 = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res544, align 8, !dbg !200
  %is.null545 = icmp eq i64 %call543, 0, !dbg !200
  br i1 %is.null545, label %tag.null547, label %tag.gep546, !dbg !200

match.next537:                                    ; preds = %match.next471
  br label %match.arm573, !dbg !196

tag.gep546:                                       ; preds = %match.arm531
  %subj.ptr549 = inttoptr i64 %call543 to ptr, !dbg !200
  %tag.ptr550 = getelementptr inbounds nuw %Expr, ptr %subj.ptr549, i32 0, i32 0, !dbg !200
  %tag.i8551 = load i8, ptr %tag.ptr550, align 1, !dbg !200
  %tag.ext552 = zext i8 %tag.i8551 to i64, !dbg !200
  br label %tag.done548, !dbg !200

tag.null547:                                      ; preds = %match.arm531
  %tag.mask553 = and i64 %call543, 255, !dbg !200
  br label %tag.done548, !dbg !200

tag.done548:                                      ; preds = %tag.null547, %tag.gep546
  %tag554 = phi i64 [ %tag.ext552, %tag.gep546 ], [ %tag.mask553, %tag.null547 ], !dbg !200
  %ctor.ptr557 = call ptr @Expr.Ident(), !dbg !200
  %ctag.ptr558 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr557, i32 0, i32 0, !dbg !200
  %ctag.i8559 = load i8, ptr %ctag.ptr558, align 1, !dbg !200
  %ctag560 = zext i8 %ctag.i8559 to i64, !dbg !200
  %match.cmp561 = icmp eq i64 %tag554, %ctag560, !dbg !200
  br i1 %match.cmp561, label %match.arm556, label %match.next562, !dbg !200

match.end555:                                     ; preds = %match.arm571, %match.arm556
  %match.val572 = load i64, ptr %match.res544, align 8, !dbg !196
  store i64 %match.val572, ptr %match.res453, align 8, !dbg !196
  br label %match.end464, !dbg !196

match.arm556:                                     ; preds = %tag.done548
  %subj.ptr2563 = inttoptr i64 %call543 to ptr, !dbg !200
  %pay.ptr564 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2563, i32 0, i32 1, !dbg !200
  %payload565 = load i64, ptr %pay.ptr564, align 8, !dbg !200
  %call566 = call i64 @IdentExpr.__field_get_name(i64 %payload565), !dbg !196
  %a.ptr567 = inttoptr i64 %call566 to ptr, !dbg !196
  %a.ptr568 = inttoptr i64 %call541 to ptr, !dbg !196
  %call569 = call ptr @vela_str_concat3(ptr %a.ptr567, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), ptr %a.ptr568), !dbg !196
  %r.nat570 = ptrtoint ptr %call569 to i64, !dbg !196
  store i64 %r.nat570, ptr %ctor_name, align 8, !dbg !196
  store i64 %r.nat570, ptr %match.res544, align 8, !dbg !196
  br label %match.end555, !dbg !196

match.next562:                                    ; preds = %tag.done548
  br label %match.arm571, !dbg !196

match.arm571:                                     ; preds = %match.next562
  br label %match.end555, !dbg !196

match.arm573:                                     ; preds = %match.next537
  br label %match.end464, !dbg !196

then581:                                          ; preds = %match.end464
  %is_payload_enum584 = load i64, ptr %is_payload_enum, align 8, !dbg !196
  %cond585 = trunc i64 %is_payload_enum584 to i1, !dbg !196
  br i1 %cond585, label %then586, label %else587, !dbg !196

else582:                                          ; preds = %match.end464
  %ctx628 = load i64, ptr %ctx, align 8, !dbg !202
  %a.ptr629 = inttoptr i64 %ctx628 to ptr, !dbg !202
  %call630 = call i64 @codegen_target_ty_size(ptr %a.ptr629), !dbg !202
  %arm_tag_val631 = load i64, ptr %arm_tag_val, align 8, !dbg !202
  %call632 = call i64 @LLVMConstInt(i64 %call630, i64 %arm_tag_val631, i64 0), !dbg !202
  store i64 %call632, ptr %tag_const, align 8, !dbg !202
  br label %merge583, !dbg !202

merge583:                                         ; preds = %else582, %merge588
  %ifval633 = phi i64 [ %ifval627, %merge588 ], [ %call632, %else582 ], !dbg !202
  br label %merge452, !dbg !202

then586:                                          ; preds = %then581
  %ctx589 = load i64, ptr %ctx, align 8, !dbg !203
  %ctor_name590 = load ptr, ptr %ctor_name, align 8, !dbg !203
  %v.i64591 = ptrtoint ptr %ctor_name590 to i64, !dbg !203
  %call592 = call i64 @get_or_declare_fn(i64 %ctx589, i64 %v.i64591, i64 0), !dbg !203
  %ctor_fn = alloca i64, align 8, !dbg !203
  store i64 %call592, ptr %ctor_fn, align 8, !dbg !203
    #dbg_declare(ptr %ctor_fn, !56, !DIExpression(), !204)
  %ctx593 = load i64, ptr %ctx, align 8, !dbg !205
  %xm.ptr594 = inttoptr i64 %ctx593 to ptr, !dbg !205
  %fget595 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr594), !dbg !205
  %call596 = call i64 @LLVMFunctionType(i64 %fget595, i64 0, i64 0, i64 0), !dbg !205
  %ctor_ty = alloca i64, align 8, !dbg !205
  store i64 %call596, ptr %ctor_ty, align 8, !dbg !205
    #dbg_declare(ptr %ctor_ty, !57, !DIExpression(), !206)
  %no_args = alloca i64, align 8, !dbg !207
  %call597 = call i64 @List.new(), !dbg !207
  store i64 %call597, ptr %no_args, align 8, !dbg !207
    #dbg_declare(ptr %no_args, !58, !DIExpression(), !208)
  %no_args598 = load i64, ptr %no_args, align 8, !dbg !209
  %call599 = call i64 @vela_build_call(i64 %fget8, i64 %call596, i64 %call592, i64 %no_args598, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !209
  %ctor_result = alloca i64, align 8, !dbg !209
  store i64 %call599, ptr %ctor_result, align 8, !dbg !209
    #dbg_declare(ptr %ctor_result, !59, !DIExpression(), !210)
  %ctx600 = load i64, ptr %ctx, align 8, !dbg !211
  %match_enum_type601 = load ptr, ptr %match_enum_type, align 8, !dbg !211
  %v.i64602 = ptrtoint ptr %match_enum_type601 to i64, !dbg !211
  %call603 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx600, i64 %v.i64602), !dbg !211
  %c_enum_ty = alloca i64, align 8, !dbg !211
  store i64 %call603, ptr %c_enum_ty, align 8, !dbg !211
    #dbg_declare(ptr %c_enum_ty, !60, !DIExpression(), !212)
  %call604 = call i64 @vela_build_struct_gep(i64 %fget8, i64 %call603, i64 %call599, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !213
  %ctag_gep = alloca i64, align 8, !dbg !213
  store i64 %call604, ptr %ctag_gep, align 8, !dbg !213
    #dbg_declare(ptr %ctag_gep, !61, !DIExpression(), !214)
  %ctx605 = load i64, ptr %ctx, align 8, !dbg !215
  %xm.ptr606 = inttoptr i64 %ctx605 to ptr, !dbg !215
  %fget607 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr606), !dbg !215
  %call608 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %fget607, i64 %call604, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !215
  %ctag_i8 = alloca i64, align 8, !dbg !215
  store i64 %call608, ptr %ctag_i8, align 8, !dbg !215
    #dbg_declare(ptr %ctag_i8, !62, !DIExpression(), !216)
  %ctx609 = load i64, ptr %ctx, align 8, !dbg !217
  %a.ptr610 = inttoptr i64 %ctx609 to ptr, !dbg !217
  %call611 = call i64 @codegen_target_ty_size(ptr %a.ptr610), !dbg !217
  %call612 = call i64 @LLVMBuildZExt(i64 %fget8, i64 %call608, i64 %call611, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !217
  store i64 %call612, ptr %tag_const, align 8, !dbg !217
  br label %merge588, !dbg !217

else587:                                          ; preds = %then581
  %ctx613 = load i64, ptr %ctx, align 8, !dbg !218
  %ctor_name614 = load ptr, ptr %ctor_name, align 8, !dbg !218
  %v.i64615 = ptrtoint ptr %ctor_name614 to i64, !dbg !218
  %call616 = call i64 @get_or_declare_fn(i64 %ctx613, i64 %v.i64615, i64 0), !dbg !218
  %ctor_fn617 = alloca i64, align 8, !dbg !218
  store i64 %call616, ptr %ctor_fn617, align 8, !dbg !218
    #dbg_declare(ptr %ctor_fn617, !63, !DIExpression(), !219)
  %ctx618 = load i64, ptr %ctx, align 8, !dbg !220
  %a.ptr619 = inttoptr i64 %ctx618 to ptr, !dbg !220
  %call620 = call i64 @codegen_target_ty_size(ptr %a.ptr619), !dbg !220
  %call621 = call i64 @LLVMFunctionType(i64 %call620, i64 0, i64 0, i64 0), !dbg !220
  %ctor_ty622 = alloca i64, align 8, !dbg !220
  store i64 %call621, ptr %ctor_ty622, align 8, !dbg !220
    #dbg_declare(ptr %ctor_ty622, !64, !DIExpression(), !221)
  %no_args623 = alloca i64, align 8, !dbg !222
  %call624 = call i64 @List.new(), !dbg !222
  store i64 %call624, ptr %no_args623, align 8, !dbg !222
    #dbg_declare(ptr %no_args623, !65, !DIExpression(), !223)
  %no_args625 = load i64, ptr %no_args623, align 8, !dbg !224
  %call626 = call i64 @vela_build_call(i64 %fget8, i64 %call621, i64 %call616, i64 %no_args625, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !224
  store i64 %call626, ptr %tag_const, align 8, !dbg !224
  br label %merge588, !dbg !224

merge588:                                         ; preds = %else587, %then586
  %ifval627 = phi i64 [ %call612, %then586 ], [ %call626, %else587 ], !dbg !224
  br label %merge583, !dbg !224

then646:                                          ; preds = %merge452
  %ctx649 = load i64, ptr %ctx, align 8, !dbg !190
  %xm.ptr650 = inttoptr i64 %ctx649 to ptr, !dbg !190
  %fget651 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr650), !dbg !190
  %call652 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget651, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !190
  store i64 %call652, ptr %next_check, align 8, !dbg !190
  %next_check653 = load i64, ptr %next_check, align 8, !dbg !190
  %call654 = call i64 @LLVMBuildCondBr(i64 %fget8, i64 %call642, i64 %call439, i64 %next_check653), !dbg !190
  br label %merge648, !dbg !190

else647:                                          ; preds = %merge452
  %call655 = call i64 @LLVMBuildCondBr(i64 %fget8, i64 %call642, i64 %call439, i64 %call251), !dbg !190
  br label %merge648, !dbg !190

merge648:                                         ; preds = %else647, %then646
  %ifval656 = phi i64 [ %call654, %then646 ], [ %call655, %else647 ], !dbg !190
  br label %merge444, !dbg !190

then662:                                          ; preds = %merge444
  %is_payload_enum665 = load i64, ptr %is_payload_enum, align 8, !dbg !190
  %cond666 = trunc i64 %is_payload_enum665 to i1, !dbg !190
  br i1 %cond666, label %then667, label %else668, !dbg !190

else663:                                          ; preds = %merge444
  br label %merge664, !dbg !225

merge664:                                         ; preds = %else663, %merge669
  %ifval714 = phi i64 [ %ifval713, %merge669 ], [ 0, %else663 ], !dbg !225
  %ctx715 = load i64, ptr %ctx, align 8, !dbg !226
  %call716 = call i64 @codegen_expr(i64 %ctx715, i64 %call266), !dbg !226
  %body_val = alloca i64, align 8, !dbg !226
  store i64 %call716, ptr %body_val, align 8, !dbg !226
    #dbg_declare(ptr %body_val, !75, !DIExpression(), !227)
  %call717 = call i64 @LLVMGetInsertBlock(i64 %fget8), !dbg !228
  %exit_bb = alloca i64, align 8, !dbg !228
  store i64 %call717, ptr %exit_bb, align 8, !dbg !228
    #dbg_declare(ptr %exit_bb, !76, !DIExpression(), !229)
  %call718 = call i64 @LLVMGetBasicBlockTerminator(i64 %call717), !dbg !230
  %ne719 = icmp ne i64 %call718, 0, !dbg !230
  %ne.i64720 = zext i1 %ne719 to i64, !dbg !230
  %has_term = alloca i64, align 8, !dbg !230
  store i64 %ne.i64720, ptr %has_term, align 8, !dbg !230
    #dbg_declare(ptr %has_term, !77, !DIExpression(), !231)
  %ctx721 = load i64, ptr %ctx, align 8, !dbg !230
  %call722 = call i64 @CodegenCtx.pop_scope(i64 %ctx721), !dbg !230
  %not.cmp723 = icmp eq i64 %ne.i64720, 0, !dbg !230
  %not724 = zext i1 %not.cmp723 to i64, !dbg !230
  %cond725 = trunc i64 %not724 to i1, !dbg !230
  br i1 %cond725, label %then726, label %else727, !dbg !230

then667:                                          ; preds = %then662
  %ctx670 = load i64, ptr %ctx, align 8, !dbg !232
  %pat_enum_type671 = load ptr, ptr %pat_enum_type, align 8, !dbg !232
  %v.i64672 = ptrtoint ptr %pat_enum_type671 to i64, !dbg !232
  %call673 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx670, i64 %v.i64672), !dbg !232
  %e_ty = alloca i64, align 8, !dbg !232
  store i64 %call673, ptr %e_ty, align 8, !dbg !232
    #dbg_declare(ptr %e_ty, !67, !DIExpression(), !233)
  %ctx674 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr675 = inttoptr i64 %ctx674 to ptr, !dbg !234
  %fget676 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr675), !dbg !234
  %call677 = call i64 @LLVMBuildIntToPtr(i64 %fget8, i64 %call, i64 %fget676, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !234
  %subj_ptr = alloca i64, align 8, !dbg !234
  store i64 %call677, ptr %subj_ptr, align 8, !dbg !234
    #dbg_declare(ptr %subj_ptr, !68, !DIExpression(), !235)
  %call678 = call i64 @vela_build_struct_gep(i64 %fget8, i64 %call673, i64 %call677, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %pay_gep = alloca i64, align 8, !dbg !236
  store i64 %call678, ptr %pay_gep, align 8, !dbg !236
    #dbg_declare(ptr %pay_gep, !69, !DIExpression(), !237)
  %ctx679 = load i64, ptr %ctx, align 8, !dbg !238
  %a.ptr680 = inttoptr i64 %ctx679 to ptr, !dbg !238
  %call681 = call i64 @codegen_target_ty_size(ptr %a.ptr680), !dbg !238
  %call682 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %call681, i64 %call678, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !238
  %payload683 = alloca i64, align 8, !dbg !238
  store i64 %call682, ptr %payload683, align 8, !dbg !238
    #dbg_declare(ptr %payload683, !70, !DIExpression(), !239)
  %pt = alloca i64, align 8, !dbg !240
  %ctx684 = load i64, ptr %ctx, align 8, !dbg !240
  %pat_enum_type685 = load ptr, ptr %pat_enum_type, align 8, !dbg !240
  %v.i64686 = ptrtoint ptr %pat_enum_type685 to i64, !dbg !240
  %pat_variant_name687 = load ptr, ptr %pat_variant_name, align 8, !dbg !240
  %v.i64688 = ptrtoint ptr %pat_variant_name687 to i64, !dbg !240
  %call689 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx684, i64 %v.i64686, i64 %v.i64688), !dbg !240
  store i64 %call689, ptr %pt, align 8, !dbg !240
    #dbg_declare(ptr %pt, !71, !DIExpression(), !241)
  %ctx690 = load i64, ptr %ctx, align 8, !dbg !240
  %payload_name691 = load ptr, ptr %payload_name, align 8, !dbg !240
  %v.i64692 = ptrtoint ptr %payload_name691 to i64, !dbg !240
  %pt693 = load i64, ptr %pt, align 8, !dbg !240
  %call694 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx690, i64 %v.i64692, i64 %call682, i64 0, i64 %pt693), !dbg !240
  br label %merge669, !dbg !240

else668:                                          ; preds = %then662
  %ctx695 = load i64, ptr %ctx, align 8, !dbg !242
  %a.ptr696 = inttoptr i64 %ctx695 to ptr, !dbg !242
  %call697 = call i64 @codegen_target_ty_size(ptr %a.ptr696), !dbg !242
  %call698 = call i64 @LLVMConstInt(i64 %call697, i64 8, i64 0), !dbg !242
  %eight = alloca i64, align 8, !dbg !242
  store i64 %call698, ptr %eight, align 8, !dbg !242
    #dbg_declare(ptr %eight, !72, !DIExpression(), !243)
  %call699 = call i64 @LLVMBuildAShr(i64 %fget8, i64 %call, i64 %call698, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !244
  %payload700 = alloca i64, align 8, !dbg !244
  store i64 %call699, ptr %payload700, align 8, !dbg !244
    #dbg_declare(ptr %payload700, !73, !DIExpression(), !245)
  %pt701 = alloca i64, align 8, !dbg !225
  %ctx702 = load i64, ptr %ctx, align 8, !dbg !225
  %pat_enum_type703 = load ptr, ptr %pat_enum_type, align 8, !dbg !225
  %v.i64704 = ptrtoint ptr %pat_enum_type703 to i64, !dbg !225
  %pat_variant_name705 = load ptr, ptr %pat_variant_name, align 8, !dbg !225
  %v.i64706 = ptrtoint ptr %pat_variant_name705 to i64, !dbg !225
  %call707 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx702, i64 %v.i64704, i64 %v.i64706), !dbg !225
  store i64 %call707, ptr %pt701, align 8, !dbg !225
    #dbg_declare(ptr %pt701, !74, !DIExpression(), !246)
  %ctx708 = load i64, ptr %ctx, align 8, !dbg !225
  %payload_name709 = load ptr, ptr %payload_name, align 8, !dbg !225
  %v.i64710 = ptrtoint ptr %payload_name709 to i64, !dbg !225
  %pt711 = load i64, ptr %pt701, align 8, !dbg !225
  %call712 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx708, i64 %v.i64710, i64 %call699, i64 0, i64 %pt711), !dbg !225
  br label %merge669, !dbg !225

merge669:                                         ; preds = %else668, %then667
  %ifval713 = phi i64 [ %call694, %then667 ], [ %call712, %else668 ], !dbg !225
  br label %merge664, !dbg !225

then726:                                          ; preds = %merge664
  %ne729 = icmp ne i64 %call716, 0, !dbg !230
  %ne.i64730 = zext i1 %ne729 to i64, !dbg !230
  %cond731 = trunc i64 %ne.i64730 to i1, !dbg !230
  br i1 %cond731, label %then732, label %else733, !dbg !230

else727:                                          ; preds = %merge664
  br label %merge728, !dbg !230

merge728:                                         ; preds = %else727, %merge734
  %ifval738 = phi i64 [ %call737, %merge734 ], [ 0, %else727 ], !dbg !230
  %is_wildcard739 = load i64, ptr %is_wildcard, align 8, !dbg !230
  %cond740 = trunc i64 %is_wildcard739 to i1, !dbg !230
  br i1 %cond740, label %then741, label %else742, !dbg !230

then732:                                          ; preds = %then726
  %call735 = call i64 @LLVMBuildStore(i64 %fget8, i64 %call716, i64 %call15), !dbg !230
  br label %merge734, !dbg !230

else733:                                          ; preds = %then726
  br label %merge734, !dbg !230

merge734:                                         ; preds = %else733, %then732
  %ifval736 = phi i64 [ %call735, %then732 ], [ 0, %else733 ], !dbg !230
  %call737 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call251), !dbg !230
  br label %merge728, !dbg !230

then741:                                          ; preds = %merge728
  store i64 1, ptr %done, align 8, !dbg !146
  br label %merge743, !dbg !146

else742:                                          ; preds = %merge728
  %next_check744 = load i64, ptr %next_check, align 8, !dbg !146
  %ne745 = icmp ne i64 %next_check744, 0, !dbg !146
  %ne.i64746 = zext i1 %ne745 to i64, !dbg !146
  %cond747 = trunc i64 %ne.i64746 to i1, !dbg !146
  br i1 %cond747, label %then748, label %else749, !dbg !146

merge743:                                         ; preds = %merge750, %then741
  %ifval753 = phi i64 [ 1, %then741 ], [ %ifval752, %merge750 ], !dbg !146
  br label %merge262, !dbg !146

then748:                                          ; preds = %else742
  %next_check751 = load i64, ptr %next_check, align 8, !dbg !146
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %next_check751), !dbg !146
  br label %merge750, !dbg !146

else749:                                          ; preds = %else742
  br label %merge750, !dbg !146

merge750:                                         ; preds = %else749, %then748
  %ifval752 = phi i64 [ 0, %then748 ], [ 0, %else749 ], !dbg !146
  br label %merge743, !dbg !146
}

declare i64 @codegen_expr(i64, i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @List.len(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @List.__index(i64, i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare ptr @Expr.Call(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare ptr @Expr.Field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare ptr @Expr.Ident(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.enum_type_has_payload(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @vela_make_named_struct_typed(i64, i64, i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.register_enum_llvm_type(i64, i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @CodegenCtx.lookup_enum_payload_type(i64, i64, i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.pop_scope(i64)

define i64 @parse_int_value(ptr %0) !dbg !247 {
entry:
  %s = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %s, align 8, !dbg !147
  %s1 = load ptr, ptr %s, align 8, !dbg !258
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !258
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !258
  %call = call i64 @strlen(ptr %a.ptr), !dbg !258
  %len = alloca i64, align 8, !dbg !258
  store i64 %call, ptr %len, align 8, !dbg !258
    #dbg_declare(ptr %len, !249, !DIExpression(), !259)
  %eq = icmp eq i64 %call, 0, !dbg !258
  %eq.i64 = zext i1 %eq to i64, !dbg !258
  %cond = trunc i64 %eq.i64 to i1, !dbg !258
  br i1 %cond, label %then, label %else, !dbg !258

then:                                             ; preds = %entry
  ret i64 0, !dbg !260

else:                                             ; preds = %entry
  br label %merge, !dbg !260

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !261
  store i64 0, ptr %i, align 8, !dbg !261
    #dbg_declare(ptr %i, !250, !DIExpression(), !262)
  %ge = icmp sge i64 %call, 2, !dbg !261
  %ge.i64 = zext i1 %ge to i64, !dbg !261
  %and.l = trunc i64 %ge.i64 to i1, !dbg !261
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !261

and.rhs:                                          ; preds = %merge
  %s2 = load ptr, ptr %s, align 8, !dbg !261
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !261
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !261
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !261
  %eq6 = icmp eq i64 %call5, 48, !dbg !261
  %eq.i647 = zext i1 %eq6 to i64, !dbg !261
  %and.r = trunc i64 %eq.i647 to i1, !dbg !261
  br label %and.merge, !dbg !261

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i647, %and.rhs ], !dbg !261
  %cond8 = trunc i64 %and to i1, !dbg !261
  br i1 %cond8, label %then9, label %else10, !dbg !261

then9:                                            ; preds = %and.merge
  %s12 = load ptr, ptr %s, align 8, !dbg !263
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !263
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !263
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 1), !dbg !263
  %prefix = alloca i64, align 8, !dbg !263
  store i64 %call15, ptr %prefix, align 8, !dbg !263
    #dbg_declare(ptr %prefix, !251, !DIExpression(), !264)
  %eq16 = icmp eq i64 %call15, 120, !dbg !263
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !263
  %or.l = trunc i64 %eq.i6417 to i1, !dbg !263
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !263

else10:                                           ; preds = %and.merge
  br label %merge11, !dbg !265

merge11:                                          ; preds = %else10, %merge100
  %ifval144 = phi i64 [ 0, %merge100 ], [ 0, %else10 ], !dbg !265
  %result145 = alloca i64, align 8, !dbg !266
  store i64 0, ptr %result145, align 8, !dbg !266
    #dbg_declare(ptr %result145, !256, !DIExpression(), !267)
  br label %while.cond146, !dbg !268

or.rhs:                                           ; preds = %then9
  %eq18 = icmp eq i64 %call15, 88, !dbg !263
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !263
  br label %or.merge, !dbg !263

or.merge:                                         ; preds = %or.rhs, %then9
  %or = phi i64 [ 1, %then9 ], [ %eq.i6419, %or.rhs ], !dbg !263
  %cond20 = trunc i64 %or to i1, !dbg !263
  br i1 %cond20, label %then21, label %else22, !dbg !263

then21:                                           ; preds = %or.merge
  store i64 2, ptr %i, align 8, !dbg !269
  %result = alloca i64, align 8, !dbg !270
  store i64 0, ptr %result, align 8, !dbg !270
    #dbg_declare(ptr %result, !252, !DIExpression(), !271)
  br label %while.cond, !dbg !272

else22:                                           ; preds = %or.merge
  br label %merge23, !dbg !273

merge23:                                          ; preds = %else22
  %eq89 = icmp eq i64 %call15, 98, !dbg !273
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !273
  %or.l91 = trunc i64 %eq.i6490 to i1, !dbg !273
  br i1 %or.l91, label %or.merge93, label %or.rhs92, !dbg !273

while.cond:                                       ; preds = %merge34, %then21
  %i24 = load i64, ptr %i, align 8, !dbg !272
  %lt = icmp slt i64 %i24, %call, !dbg !272
  %lt.i64 = zext i1 %lt to i64, !dbg !272
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !272
  br i1 %cond25, label %while.body, label %while.end, !dbg !272

while.body:                                       ; preds = %while.cond
  %s26 = load ptr, ptr %s, align 8, !dbg !274
  %v.i6427 = ptrtoint ptr %s26 to i64, !dbg !274
  %i28 = load i64, ptr %i, align 8, !dbg !274
  %a.ptr29 = inttoptr i64 %v.i6427 to ptr, !dbg !274
  %call30 = call i64 @byte_at(ptr %a.ptr29, i64 %i28), !dbg !274
  %c = alloca i64, align 8, !dbg !274
  store i64 %call30, ptr %c, align 8, !dbg !274
    #dbg_declare(ptr %c, !253, !DIExpression(), !275)
  %ne = icmp ne i64 %call30, 95, !dbg !274
  %ne.i64 = zext i1 %ne to i64, !dbg !274
  %cond31 = trunc i64 %ne.i64 to i1, !dbg !274
  br i1 %cond31, label %then32, label %else33, !dbg !274

while.end:                                        ; preds = %while.cond
  %result88 = load i64, ptr %result, align 8, !dbg !273
  ret i64 %result88, !dbg !273

then32:                                           ; preds = %while.body
  %ge35 = icmp sge i64 %call30, 48, !dbg !274
  %ge.i6436 = zext i1 %ge35 to i64, !dbg !274
  %and.l37 = trunc i64 %ge.i6436 to i1, !dbg !274
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !274

else33:                                           ; preds = %while.body
  br label %merge34, !dbg !276

merge34:                                          ; preds = %else33, %merge45
  %ifval85 = phi i64 [ %ifval84, %merge45 ], [ 0, %else33 ], !dbg !276
  %i86 = load i64, ptr %i, align 8, !dbg !277
  %add87 = add i64 %i86, 1, !dbg !277
  store i64 %add87, ptr %i, align 8, !dbg !277
  br label %while.cond, !dbg !277

and.rhs38:                                        ; preds = %then32
  %le = icmp sle i64 %call30, 57, !dbg !274
  %le.i64 = zext i1 %le to i64, !dbg !274
  %and.r40 = trunc i64 %le.i64 to i1, !dbg !274
  br label %and.merge39, !dbg !274

and.merge39:                                      ; preds = %and.rhs38, %then32
  %and41 = phi i64 [ 0, %then32 ], [ %le.i64, %and.rhs38 ], !dbg !274
  %cond42 = trunc i64 %and41 to i1, !dbg !274
  br i1 %cond42, label %then43, label %else44, !dbg !274

then43:                                           ; preds = %and.merge39
  %result46 = load i64, ptr %result, align 8, !dbg !278
  %mul = mul i64 %result46, 16, !dbg !278
  %sub = sub i64 %call30, 48, !dbg !278
  %add = add i64 %mul, %sub, !dbg !278
  store i64 %add, ptr %result, align 8, !dbg !278
  br label %merge45, !dbg !278

else44:                                           ; preds = %and.merge39
  %ge47 = icmp sge i64 %call30, 97, !dbg !278
  %ge.i6448 = zext i1 %ge47 to i64, !dbg !278
  %and.l49 = trunc i64 %ge.i6448 to i1, !dbg !278
  br i1 %and.l49, label %and.rhs50, label %and.merge51, !dbg !278

merge45:                                          ; preds = %merge59, %then43
  %ifval84 = phi i64 [ %add, %then43 ], [ %ifval83, %merge59 ], !dbg !276
  br label %merge34, !dbg !276

and.rhs50:                                        ; preds = %else44
  %le52 = icmp sle i64 %call30, 102, !dbg !278
  %le.i6453 = zext i1 %le52 to i64, !dbg !278
  %and.r54 = trunc i64 %le.i6453 to i1, !dbg !278
  br label %and.merge51, !dbg !278

and.merge51:                                      ; preds = %and.rhs50, %else44
  %and55 = phi i64 [ 0, %else44 ], [ %le.i6453, %and.rhs50 ], !dbg !278
  %cond56 = trunc i64 %and55 to i1, !dbg !278
  br i1 %cond56, label %then57, label %else58, !dbg !278

then57:                                           ; preds = %and.merge51
  %result60 = load i64, ptr %result, align 8, !dbg !279
  %mul61 = mul i64 %result60, 16, !dbg !279
  %sub62 = sub i64 %call30, 97, !dbg !279
  %add63 = add i64 %sub62, 10, !dbg !279
  %add64 = add i64 %mul61, %add63, !dbg !279
  store i64 %add64, ptr %result, align 8, !dbg !279
  br label %merge59, !dbg !279

else58:                                           ; preds = %and.merge51
  %ge65 = icmp sge i64 %call30, 65, !dbg !279
  %ge.i6466 = zext i1 %ge65 to i64, !dbg !279
  %and.l67 = trunc i64 %ge.i6466 to i1, !dbg !279
  br i1 %and.l67, label %and.rhs68, label %and.merge69, !dbg !279

merge59:                                          ; preds = %merge77, %then57
  %ifval83 = phi i64 [ %add64, %then57 ], [ %ifval, %merge77 ], !dbg !276
  br label %merge45, !dbg !276

and.rhs68:                                        ; preds = %else58
  %le70 = icmp sle i64 %call30, 70, !dbg !279
  %le.i6471 = zext i1 %le70 to i64, !dbg !279
  %and.r72 = trunc i64 %le.i6471 to i1, !dbg !279
  br label %and.merge69, !dbg !279

and.merge69:                                      ; preds = %and.rhs68, %else58
  %and73 = phi i64 [ 0, %else58 ], [ %le.i6471, %and.rhs68 ], !dbg !279
  %cond74 = trunc i64 %and73 to i1, !dbg !279
  br i1 %cond74, label %then75, label %else76, !dbg !279

then75:                                           ; preds = %and.merge69
  %result78 = load i64, ptr %result, align 8, !dbg !276
  %mul79 = mul i64 %result78, 16, !dbg !276
  %sub80 = sub i64 %call30, 65, !dbg !276
  %add81 = add i64 %sub80, 10, !dbg !276
  %add82 = add i64 %mul79, %add81, !dbg !276
  store i64 %add82, ptr %result, align 8, !dbg !276
  br label %merge77, !dbg !276

else76:                                           ; preds = %and.merge69
  br label %merge77, !dbg !276

merge77:                                          ; preds = %else76, %then75
  %ifval = phi i64 [ %add82, %then75 ], [ 0, %else76 ], !dbg !276
  br label %merge59, !dbg !276

or.rhs92:                                         ; preds = %merge23
  %eq94 = icmp eq i64 %call15, 66, !dbg !273
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !273
  br label %or.merge93, !dbg !273

or.merge93:                                       ; preds = %or.rhs92, %merge23
  %or96 = phi i64 [ 1, %merge23 ], [ %eq.i6495, %or.rhs92 ], !dbg !273
  %cond97 = trunc i64 %or96 to i1, !dbg !273
  br i1 %cond97, label %then98, label %else99, !dbg !273

then98:                                           ; preds = %or.merge93
  store i64 2, ptr %i, align 8, !dbg !280
  %result101 = alloca i64, align 8, !dbg !281
  store i64 0, ptr %result101, align 8, !dbg !281
    #dbg_declare(ptr %result101, !254, !DIExpression(), !282)
  br label %while.cond102, !dbg !283

else99:                                           ; preds = %or.merge93
  br label %merge100, !dbg !265

merge100:                                         ; preds = %else99
  br label %merge11, !dbg !265

while.cond102:                                    ; preds = %merge120, %then98
  %i105 = load i64, ptr %i, align 8, !dbg !283
  %lt106 = icmp slt i64 %i105, %call, !dbg !283
  %lt.i64107 = zext i1 %lt106 to i64, !dbg !283
  %cond108 = trunc i64 %lt.i64107 to i1, !dbg !283
  br i1 %cond108, label %while.body103, label %while.end104, !dbg !283

while.body103:                                    ; preds = %while.cond102
  %s109 = load ptr, ptr %s, align 8, !dbg !284
  %v.i64110 = ptrtoint ptr %s109 to i64, !dbg !284
  %i111 = load i64, ptr %i, align 8, !dbg !284
  %a.ptr112 = inttoptr i64 %v.i64110 to ptr, !dbg !284
  %call113 = call i64 @byte_at(ptr %a.ptr112, i64 %i111), !dbg !284
  %c114 = alloca i64, align 8, !dbg !284
  store i64 %call113, ptr %c114, align 8, !dbg !284
    #dbg_declare(ptr %c114, !255, !DIExpression(), !285)
  %ne115 = icmp ne i64 %call113, 95, !dbg !284
  %ne.i64116 = zext i1 %ne115 to i64, !dbg !284
  %cond117 = trunc i64 %ne.i64116 to i1, !dbg !284
  br i1 %cond117, label %then118, label %else119, !dbg !284

while.end104:                                     ; preds = %while.cond102
  %result143 = load i64, ptr %result101, align 8, !dbg !265
  ret i64 %result143, !dbg !265

then118:                                          ; preds = %while.body103
  %eq121 = icmp eq i64 %call113, 48, !dbg !284
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !284
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !284
  br i1 %cond123, label %then124, label %else125, !dbg !284

else119:                                          ; preds = %while.body103
  br label %merge120, !dbg !286

merge120:                                         ; preds = %else119, %merge126
  %ifval140 = phi i64 [ %ifval139, %merge126 ], [ 0, %else119 ], !dbg !286
  %i141 = load i64, ptr %i, align 8, !dbg !287
  %add142 = add i64 %i141, 1, !dbg !287
  store i64 %add142, ptr %i, align 8, !dbg !287
  br label %while.cond102, !dbg !287

then124:                                          ; preds = %then118
  %result127 = load i64, ptr %result101, align 8, !dbg !288
  %mul128 = mul i64 %result127, 2, !dbg !288
  store i64 %mul128, ptr %result101, align 8, !dbg !288
  br label %merge126, !dbg !288

else125:                                          ; preds = %then118
  %eq129 = icmp eq i64 %call113, 49, !dbg !288
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !288
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !288
  br i1 %cond131, label %then132, label %else133, !dbg !288

merge126:                                         ; preds = %merge134, %then124
  %ifval139 = phi i64 [ %mul128, %then124 ], [ %ifval138, %merge134 ], !dbg !286
  br label %merge120, !dbg !286

then132:                                          ; preds = %else125
  %result135 = load i64, ptr %result101, align 8, !dbg !286
  %mul136 = mul i64 %result135, 2, !dbg !286
  %add137 = add i64 %mul136, 1, !dbg !286
  store i64 %add137, ptr %result101, align 8, !dbg !286
  br label %merge134, !dbg !286

else133:                                          ; preds = %else125
  br label %merge134, !dbg !286

merge134:                                         ; preds = %else133, %then132
  %ifval138 = phi i64 [ %add137, %then132 ], [ 0, %else133 ], !dbg !286
  br label %merge126, !dbg !286

while.cond146:                                    ; preds = %merge164, %merge11
  %i149 = load i64, ptr %i, align 8, !dbg !268
  %lt150 = icmp slt i64 %i149, %call, !dbg !268
  %lt.i64151 = zext i1 %lt150 to i64, !dbg !268
  %cond152 = trunc i64 %lt.i64151 to i1, !dbg !268
  br i1 %cond152, label %while.body147, label %while.end148, !dbg !268

while.body147:                                    ; preds = %while.cond146
  %s153 = load ptr, ptr %s, align 8, !dbg !289
  %v.i64154 = ptrtoint ptr %s153 to i64, !dbg !289
  %i155 = load i64, ptr %i, align 8, !dbg !289
  %a.ptr156 = inttoptr i64 %v.i64154 to ptr, !dbg !289
  %call157 = call i64 @byte_at(ptr %a.ptr156, i64 %i155), !dbg !289
  %c158 = alloca i64, align 8, !dbg !289
  store i64 %call157, ptr %c158, align 8, !dbg !289
    #dbg_declare(ptr %c158, !257, !DIExpression(), !290)
  %ne159 = icmp ne i64 %call157, 95, !dbg !289
  %ne.i64160 = zext i1 %ne159 to i64, !dbg !289
  %cond161 = trunc i64 %ne.i64160 to i1, !dbg !289
  br i1 %cond161, label %then162, label %else163, !dbg !289

while.end148:                                     ; preds = %while.cond146
  %result186 = load i64, ptr %result145, align 8, !dbg !291
  ret i64 %result186, !dbg !291

then162:                                          ; preds = %while.body147
  %ge165 = icmp sge i64 %call157, 48, !dbg !289
  %ge.i64166 = zext i1 %ge165 to i64, !dbg !289
  %and.l167 = trunc i64 %ge.i64166 to i1, !dbg !289
  br i1 %and.l167, label %and.rhs168, label %and.merge169, !dbg !289

else163:                                          ; preds = %while.body147
  br label %merge164, !dbg !292

merge164:                                         ; preds = %else163, %merge177
  %ifval183 = phi i64 [ %ifval182, %merge177 ], [ 0, %else163 ], !dbg !292
  %i184 = load i64, ptr %i, align 8, !dbg !293
  %add185 = add i64 %i184, 1, !dbg !293
  store i64 %add185, ptr %i, align 8, !dbg !293
  br label %while.cond146, !dbg !293

and.rhs168:                                       ; preds = %then162
  %le170 = icmp sle i64 %call157, 57, !dbg !289
  %le.i64171 = zext i1 %le170 to i64, !dbg !289
  %and.r172 = trunc i64 %le.i64171 to i1, !dbg !289
  br label %and.merge169, !dbg !289

and.merge169:                                     ; preds = %and.rhs168, %then162
  %and173 = phi i64 [ 0, %then162 ], [ %le.i64171, %and.rhs168 ], !dbg !289
  %cond174 = trunc i64 %and173 to i1, !dbg !289
  br i1 %cond174, label %then175, label %else176, !dbg !289

then175:                                          ; preds = %and.merge169
  %result178 = load i64, ptr %result145, align 8, !dbg !292
  %mul179 = mul i64 %result178, 10, !dbg !292
  %sub180 = sub i64 %call157, 48, !dbg !292
  %add181 = add i64 %mul179, %sub180, !dbg !292
  store i64 %add181, ptr %result145, align 8, !dbg !292
  br label %merge177, !dbg !292

else176:                                          ; preds = %and.merge169
  br label %merge177, !dbg !292

merge177:                                         ; preds = %else176, %then175
  %ifval182 = phi i64 [ %add181, %then175 ], [ 0, %else176 ], !dbg !292
  br label %merge164, !dbg !292
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_match.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_match", linkageName: "codegen_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77}
!6 = !DILocalVariable(name: "subject", scope: !2, file: !1, line: 111, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 112, type: !7)
!9 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 113, type: !7)
!10 = !DILocalVariable(name: "arms", scope: !2, file: !1, line: 115, type: !7)
!11 = !DILocalVariable(name: "arm_count", scope: !2, file: !1, line: 116, type: !7)
!12 = !DILocalVariable(name: "result_ptr", scope: !2, file: !1, line: 119, type: !7)
!13 = !DILocalVariable(name: "match_enum_type", scope: !2, file: !1, line: 127, type: !7)
!14 = !DILocalVariable(name: "scan_arm", scope: !2, file: !1, line: 130, type: !7)
!15 = !DILocalVariable(name: "scan_pat", scope: !2, file: !1, line: 131, type: !7)
!16 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 160, type: !7)
!17 = !DILocalVariable(name: "is_payload_enum", scope: !2, file: !1, line: 161, type: !7)
!18 = !DILocalVariable(name: "enum_ty", scope: !2, file: !1, line: 164, type: !7)
!19 = !DILocalVariable(name: "ename", scope: !2, file: !1, line: 167, type: !7)
!20 = !DILocalVariable(name: "etypes", scope: !2, file: !1, line: 168, type: !7)
!21 = !DILocalVariable(name: "zero_val", scope: !2, file: !1, line: 180, type: !7)
!22 = !DILocalVariable(name: "is_null", scope: !2, file: !1, line: 181, type: !7)
!23 = !DILocalVariable(name: "gep_bb", scope: !2, file: !1, line: 182, type: !7)
!24 = !DILocalVariable(name: "null_bb", scope: !2, file: !1, line: 183, type: !7)
!25 = !DILocalVariable(name: "done_bb", scope: !2, file: !1, line: 184, type: !7)
!26 = !DILocalVariable(name: "subject_ptr", scope: !2, file: !1, line: 189, type: !7)
!27 = !DILocalVariable(name: "tag_gep", scope: !2, file: !1, line: 190, type: !7)
!28 = !DILocalVariable(name: "tag_i8", scope: !2, file: !1, line: 191, type: !7)
!29 = !DILocalVariable(name: "tag_from_gep", scope: !2, file: !1, line: 192, type: !7)
!30 = !DILocalVariable(name: "mask_val", scope: !2, file: !1, line: 197, type: !7)
!31 = !DILocalVariable(name: "tag_from_mask", scope: !2, file: !1, line: 198, type: !7)
!32 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 207, type: !7)
!33 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 212, type: !7)
!34 = !DILocalVariable(name: "merge_bb", scope: !2, file: !1, line: 216, type: !7)
!35 = !DILocalVariable(name: "done", scope: !2, file: !1, line: 218, type: !7)
!36 = !DILocalVariable(name: "arm", scope: !2, file: !1, line: 221, type: !7)
!37 = !DILocalVariable(name: "pat", scope: !2, file: !1, line: 222, type: !7)
!38 = !DILocalVariable(name: "arm_body", scope: !2, file: !1, line: 223, type: !7)
!39 = !DILocalVariable(name: "is_wildcard", scope: !2, file: !1, line: 226, type: !7)
!40 = !DILocalVariable(name: "arm_tag_val", scope: !2, file: !1, line: 227, type: !7)
!41 = !DILocalVariable(name: "has_payload", scope: !2, file: !1, line: 228, type: !7)
!42 = !DILocalVariable(name: "payload_name", scope: !2, file: !1, line: 229, type: !7)
!43 = !DILocalVariable(name: "pat_enum_type", scope: !2, file: !1, line: 230, type: !7)
!44 = !DILocalVariable(name: "pat_variant_name", scope: !2, file: !1, line: 231, type: !7)
!45 = !DILocalVariable(name: "vname", scope: !2, file: !1, line: 243, type: !7)
!46 = !DILocalVariable(name: "tname", scope: !2, file: !1, line: 246, type: !7)
!47 = !DILocalVariable(name: "call_args", scope: !2, file: !1, line: 256, type: !7)
!48 = !DILocalVariable(name: "vname", scope: !2, file: !1, line: 269, type: !7)
!49 = !DILocalVariable(name: "tname", scope: !2, file: !1, line: 272, type: !7)
!50 = !DILocalVariable(name: "body_bb", scope: !2, file: !1, line: 282, type: !7)
!51 = !DILocalVariable(name: "next_check", scope: !2, file: !1, line: 283, type: !7)
!52 = !DILocalVariable(name: "tag_const", scope: !2, file: !1, line: 289, type: !7)
!53 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 293, type: !7)
!54 = !DILocalVariable(name: "pvn", scope: !2, file: !1, line: 298, type: !7)
!55 = !DILocalVariable(name: "pvn", scope: !2, file: !1, line: 310, type: !7)
!56 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 323, type: !7)
!57 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 324, type: !7)
!58 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 325, type: !7)
!59 = !DILocalVariable(name: "ctor_result", scope: !2, file: !1, line: 326, type: !7)
!60 = !DILocalVariable(name: "c_enum_ty", scope: !2, file: !1, line: 327, type: !7)
!61 = !DILocalVariable(name: "ctag_gep", scope: !2, file: !1, line: 328, type: !7)
!62 = !DILocalVariable(name: "ctag_i8", scope: !2, file: !1, line: 329, type: !7)
!63 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 332, type: !7)
!64 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 333, type: !7)
!65 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 334, type: !7)
!66 = !DILocalVariable(name: "cmp", scope: !2, file: !1, line: 343, type: !7)
!67 = !DILocalVariable(name: "e_ty", scope: !2, file: !1, line: 359, type: !7)
!68 = !DILocalVariable(name: "subj_ptr", scope: !2, file: !1, line: 361, type: !7)
!69 = !DILocalVariable(name: "pay_gep", scope: !2, file: !1, line: 362, type: !7)
!70 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 363, type: !7)
!71 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 364, type: !7)
!72 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 368, type: !7)
!73 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 369, type: !7)
!74 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 370, type: !7)
!75 = !DILocalVariable(name: "body_val", scope: !2, file: !1, line: 375, type: !7)
!76 = !DILocalVariable(name: "exit_bb", scope: !2, file: !1, line: 376, type: !7)
!77 = !DILocalVariable(name: "has_term", scope: !2, file: !1, line: 377, type: !7)
!78 = !DILocation(line: 111, column: 5, scope: !2)
!79 = !DILocation(line: 111, scope: !2)
!80 = !DILocation(line: 112, column: 5, scope: !2)
!81 = !DILocation(line: 112, scope: !2)
!82 = !DILocation(line: 113, column: 5, scope: !2)
!83 = !DILocation(line: 113, scope: !2)
!84 = !DILocation(line: 115, column: 5, scope: !2)
!85 = !DILocation(line: 115, scope: !2)
!86 = !DILocation(line: 116, column: 5, scope: !2)
!87 = !DILocation(line: 116, scope: !2)
!88 = !DILocation(line: 119, column: 5, scope: !2)
!89 = !DILocation(line: 119, scope: !2)
!90 = !DILocation(line: 123, column: 9, scope: !2)
!91 = !DILocation(line: 127, column: 5, scope: !2)
!92 = !DILocation(line: 127, scope: !2)
!93 = !DILocation(line: 128, column: 5, scope: !2)
!94 = !DILocation(line: 149, column: 45, scope: !2)
!95 = !DILocation(line: 160, column: 5, scope: !2)
!96 = !DILocation(line: 160, scope: !2)
!97 = !DILocation(line: 161, column: 5, scope: !2)
!98 = !DILocation(line: 161, scope: !2)
!99 = !DILocation(line: 130, column: 13, scope: !2)
!100 = !DILocation(line: 130, scope: !2)
!101 = !DILocation(line: 131, column: 13, scope: !2)
!102 = !DILocation(line: 131, scope: !2)
!103 = !DILocation(line: 138, column: 53, scope: !2)
!104 = !DILocation(line: 164, column: 9, scope: !2)
!105 = !DILocation(line: 164, scope: !2)
!106 = !DILocation(line: 212, column: 9, scope: !2)
!107 = !DILocation(line: 212, scope: !2)
!108 = !DILocation(line: 213, column: 13, scope: !2)
!109 = !DILocation(line: 216, column: 5, scope: !2)
!110 = !DILocation(line: 216, scope: !2)
!111 = !DILocation(line: 218, column: 5, scope: !2)
!112 = !DILocation(line: 218, scope: !2)
!113 = !DILocation(line: 219, column: 5, scope: !2)
!114 = !DILocation(line: 167, column: 13, scope: !2)
!115 = !DILocation(line: 167, scope: !2)
!116 = !DILocation(line: 168, column: 13, scope: !2)
!117 = !DILocation(line: 168, scope: !2)
!118 = !DILocation(line: 171, column: 21, scope: !2)
!119 = !DILocation(line: 175, column: 29, scope: !2)
!120 = !DILocation(line: 180, column: 13, scope: !2)
!121 = !DILocation(line: 180, scope: !2)
!122 = !DILocation(line: 181, column: 13, scope: !2)
!123 = !DILocation(line: 181, scope: !2)
!124 = !DILocation(line: 182, column: 13, scope: !2)
!125 = !DILocation(line: 182, scope: !2)
!126 = !DILocation(line: 183, column: 13, scope: !2)
!127 = !DILocation(line: 183, scope: !2)
!128 = !DILocation(line: 184, column: 13, scope: !2)
!129 = !DILocation(line: 184, scope: !2)
!130 = !DILocation(line: 189, column: 13, scope: !2)
!131 = !DILocation(line: 189, scope: !2)
!132 = !DILocation(line: 190, column: 13, scope: !2)
!133 = !DILocation(line: 190, scope: !2)
!134 = !DILocation(line: 191, column: 13, scope: !2)
!135 = !DILocation(line: 191, scope: !2)
!136 = !DILocation(line: 192, column: 13, scope: !2)
!137 = !DILocation(line: 192, scope: !2)
!138 = !DILocation(line: 197, column: 13, scope: !2)
!139 = !DILocation(line: 197, scope: !2)
!140 = !DILocation(line: 198, column: 13, scope: !2)
!141 = !DILocation(line: 198, scope: !2)
!142 = !DILocation(line: 203, column: 17, scope: !2)
!143 = !DILocation(line: 207, column: 13, scope: !2)
!144 = !DILocation(line: 207, scope: !2)
!145 = !DILocation(line: 208, column: 17, scope: !2)
!146 = !DILocation(line: 390, column: 22, scope: !2)
!147 = !DILocation(line: 400, column: 5, scope: !2)
!148 = !DILocation(line: 221, column: 13, scope: !2)
!149 = !DILocation(line: 221, scope: !2)
!150 = !DILocation(line: 222, column: 13, scope: !2)
!151 = !DILocation(line: 222, scope: !2)
!152 = !DILocation(line: 223, column: 13, scope: !2)
!153 = !DILocation(line: 223, scope: !2)
!154 = !DILocation(line: 226, column: 13, scope: !2)
!155 = !DILocation(line: 226, scope: !2)
!156 = !DILocation(line: 227, column: 13, scope: !2)
!157 = !DILocation(line: 227, scope: !2)
!158 = !DILocation(line: 228, column: 13, scope: !2)
!159 = !DILocation(line: 228, scope: !2)
!160 = !DILocation(line: 229, column: 13, scope: !2)
!161 = !DILocation(line: 229, scope: !2)
!162 = !DILocation(line: 230, column: 13, scope: !2)
!163 = !DILocation(line: 230, scope: !2)
!164 = !DILocation(line: 231, column: 13, scope: !2)
!165 = !DILocation(line: 231, scope: !2)
!166 = !DILocation(line: 278, column: 36, scope: !2)
!167 = !DILocation(line: 282, column: 13, scope: !2)
!168 = !DILocation(line: 282, scope: !2)
!169 = !DILocation(line: 283, column: 13, scope: !2)
!170 = !DILocation(line: 283, scope: !2)
!171 = !DILocation(line: 236, column: 37, scope: !2)
!172 = !DILocation(line: 261, column: 45, scope: !2)
!173 = !DILocation(line: 249, column: 54, scope: !2)
!174 = !DILocation(line: 256, column: 21, scope: !2)
!175 = !DILocation(line: 256, scope: !2)
!176 = !DILocation(line: 243, column: 29, scope: !2)
!177 = !DILocation(line: 243, scope: !2)
!178 = !DILocation(line: 246, column: 37, scope: !2)
!179 = !DILocation(line: 246, scope: !2)
!180 = !DILocation(line: 247, column: 49, scope: !2)
!181 = !DILocation(line: 248, column: 51, scope: !2)
!182 = !DILocation(line: 260, column: 46, scope: !2)
!183 = !DILocation(line: 269, column: 21, scope: !2)
!184 = !DILocation(line: 269, scope: !2)
!185 = !DILocation(line: 273, column: 41, scope: !2)
!186 = !DILocation(line: 272, column: 29, scope: !2)
!187 = !DILocation(line: 272, scope: !2)
!188 = !DILocation(line: 289, column: 17, scope: !2)
!189 = !DILocation(line: 289, scope: !2)
!190 = !DILocation(line: 345, column: 32, scope: !2)
!191 = !DILocation(line: 293, column: 21, scope: !2)
!192 = !DILocation(line: 293, scope: !2)
!193 = !DILocation(line: 341, column: 31, scope: !2)
!194 = !DILocation(line: 343, column: 17, scope: !2)
!195 = !DILocation(line: 343, scope: !2)
!196 = !DILocation(line: 313, column: 47, scope: !2)
!197 = !DILocation(line: 301, column: 55, scope: !2)
!198 = !DILocation(line: 298, column: 37, scope: !2)
!199 = !DILocation(line: 298, scope: !2)
!200 = !DILocation(line: 310, column: 29, scope: !2)
!201 = !DILocation(line: 310, scope: !2)
!202 = !DILocation(line: 338, column: 35, scope: !2)
!203 = !DILocation(line: 323, column: 29, scope: !2)
!204 = !DILocation(line: 323, scope: !2)
!205 = !DILocation(line: 324, column: 29, scope: !2)
!206 = !DILocation(line: 324, scope: !2)
!207 = !DILocation(line: 325, column: 29, scope: !2)
!208 = !DILocation(line: 325, scope: !2)
!209 = !DILocation(line: 326, column: 29, scope: !2)
!210 = !DILocation(line: 326, scope: !2)
!211 = !DILocation(line: 327, column: 29, scope: !2)
!212 = !DILocation(line: 327, scope: !2)
!213 = !DILocation(line: 328, column: 29, scope: !2)
!214 = !DILocation(line: 328, scope: !2)
!215 = !DILocation(line: 329, column: 29, scope: !2)
!216 = !DILocation(line: 329, scope: !2)
!217 = !DILocation(line: 330, column: 39, scope: !2)
!218 = !DILocation(line: 332, column: 29, scope: !2)
!219 = !DILocation(line: 332, scope: !2)
!220 = !DILocation(line: 333, column: 29, scope: !2)
!221 = !DILocation(line: 333, scope: !2)
!222 = !DILocation(line: 334, column: 29, scope: !2)
!223 = !DILocation(line: 334, scope: !2)
!224 = !DILocation(line: 335, column: 39, scope: !2)
!225 = !DILocation(line: 370, column: 21, scope: !2)
!226 = !DILocation(line: 375, column: 13, scope: !2)
!227 = !DILocation(line: 375, scope: !2)
!228 = !DILocation(line: 376, column: 13, scope: !2)
!229 = !DILocation(line: 376, scope: !2)
!230 = !DILocation(line: 377, column: 13, scope: !2)
!231 = !DILocation(line: 377, scope: !2)
!232 = !DILocation(line: 359, column: 21, scope: !2)
!233 = !DILocation(line: 359, scope: !2)
!234 = !DILocation(line: 361, column: 21, scope: !2)
!235 = !DILocation(line: 361, scope: !2)
!236 = !DILocation(line: 362, column: 21, scope: !2)
!237 = !DILocation(line: 362, scope: !2)
!238 = !DILocation(line: 363, column: 21, scope: !2)
!239 = !DILocation(line: 363, scope: !2)
!240 = !DILocation(line: 364, column: 21, scope: !2)
!241 = !DILocation(line: 364, scope: !2)
!242 = !DILocation(line: 368, column: 21, scope: !2)
!243 = !DILocation(line: 368, scope: !2)
!244 = !DILocation(line: 369, column: 21, scope: !2)
!245 = !DILocation(line: 369, scope: !2)
!246 = !DILocation(line: 370, scope: !2)
!247 = distinct !DISubprogram(name: "parse_int_value", linkageName: "parse_int_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251, !252, !253, !254, !255, !256, !257}
!249 = !DILocalVariable(name: "len", scope: !247, file: !1, line: 408, type: !7)
!250 = !DILocalVariable(name: "i", scope: !247, file: !1, line: 411, type: !7)
!251 = !DILocalVariable(name: "prefix", scope: !247, file: !1, line: 415, type: !7)
!252 = !DILocalVariable(name: "result", scope: !247, file: !1, line: 419, type: !7)
!253 = !DILocalVariable(name: "c", scope: !247, file: !1, line: 421, type: !7)
!254 = !DILocalVariable(name: "result", scope: !247, file: !1, line: 438, type: !7)
!255 = !DILocalVariable(name: "c", scope: !247, file: !1, line: 440, type: !7)
!256 = !DILocalVariable(name: "result", scope: !247, file: !1, line: 455, type: !7)
!257 = !DILocalVariable(name: "c", scope: !247, file: !1, line: 457, type: !7)
!258 = !DILocation(line: 408, column: 5, scope: !247)
!259 = !DILocation(line: 408, scope: !247)
!260 = !DILocation(line: 409, column: 19, scope: !247)
!261 = !DILocation(line: 411, column: 5, scope: !247)
!262 = !DILocation(line: 411, scope: !247)
!263 = !DILocation(line: 415, column: 9, scope: !247)
!264 = !DILocation(line: 415, scope: !247)
!265 = !DILocation(line: 450, column: 13, scope: !247)
!266 = !DILocation(line: 455, column: 5, scope: !247)
!267 = !DILocation(line: 455, scope: !247)
!268 = !DILocation(line: 456, column: 5, scope: !247)
!269 = !DILocation(line: 418, column: 15, scope: !247)
!270 = !DILocation(line: 419, column: 13, scope: !247)
!271 = !DILocation(line: 419, scope: !247)
!272 = !DILocation(line: 420, column: 13, scope: !247)
!273 = !DILocation(line: 433, column: 13, scope: !247)
!274 = !DILocation(line: 421, column: 17, scope: !247)
!275 = !DILocation(line: 421, scope: !247)
!276 = !DILocation(line: 428, column: 32, scope: !247)
!277 = !DILocation(line: 431, column: 19, scope: !247)
!278 = !DILocation(line: 424, column: 32, scope: !247)
!279 = !DILocation(line: 426, column: 32, scope: !247)
!280 = !DILocation(line: 437, column: 15, scope: !247)
!281 = !DILocation(line: 438, column: 13, scope: !247)
!282 = !DILocation(line: 438, scope: !247)
!283 = !DILocation(line: 439, column: 13, scope: !247)
!284 = !DILocation(line: 440, column: 17, scope: !247)
!285 = !DILocation(line: 440, scope: !247)
!286 = !DILocation(line: 445, column: 32, scope: !247)
!287 = !DILocation(line: 448, column: 19, scope: !247)
!288 = !DILocation(line: 443, column: 32, scope: !247)
!289 = !DILocation(line: 457, column: 9, scope: !247)
!290 = !DILocation(line: 457, scope: !247)
!291 = !DILocation(line: 465, column: 5, scope: !247)
!292 = !DILocation(line: 460, column: 24, scope: !247)
!293 = !DILocation(line: 463, column: 11, scope: !247)
