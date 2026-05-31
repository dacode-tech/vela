; ModuleID = 'bootstrap/stage2/src/codegen/bounds_check.vl'
source_filename = "bootstrap/stage2/src/codegen/bounds_check.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ICMP_ULT = constant i64 36
@ICMP_UGE = constant i64 35
@ICMP_SLT = constant i64 38
@ICMP_SGE = constant i64 37
@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bounds.ok\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"bounds.fail\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bounds.cmp\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"llvm.trap\00" }>
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"llvm.trap\00" }>
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"idx.trunc\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"len.trunc\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_bounds_fail\00" }>
@.vstr.10 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_bounds_fail\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"constant index within constant bounds\00" }>
@.vstr.13 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"cannot prove index < length\00" }>
@.vstr.14 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"loop bound within array length\00" }>
@.vstr.15 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"loop bound may exceed array length\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"always\00" }>
@.vstr.17 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"release_elide\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"never\00" }>

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildUnreachable(i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockParent(i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMVoidTypeInContext(i64)

declare i64 @LLVMInt64TypeInContext(i64)

declare i64 @LLVMInt32TypeInContext(i64)

declare i64 @LLVMInt16TypeInContext(i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

define i64 @BoundsCheckMode.BoundsAlways() {
entry:
  ret i64 0
}

define i64 @BoundsCheckMode.BoundsReleaseElide() {
entry:
  ret i64 1
}

define i64 @BoundsCheckMode.BoundsNever() {
entry:
  ret i64 2
}

define i64 @BoundsCheckConfig.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %mode = load i64, ptr %f.ptr, align 8
  ret i64 %mode
}

define i64 @BoundsCheckConfig.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoundsCheckConfig.__field_get_is_bare_metal(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %is_bare_metal = load i64, ptr %f.ptr, align 8
  ret i64 %is_bare_metal
}

define i64 @BoundsCheckConfig.__field_set_is_bare_metal(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoundsCheckConfig.__field_get_trap_on_fail(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %trap_on_fail = load i64, ptr %f.ptr, align 8
  ret i64 %trap_on_fail
}

define i64 @BoundsCheckConfig.__field_set_trap_on_fail(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoundsCheckConfig.__field_get_use_i32_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %use_i32_index = load i64, ptr %f.ptr, align 8
  ret i64 %use_i32_index
}

define i64 @BoundsCheckConfig.__field_set_use_i32_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_bounds_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @bounds_config_for_target(i64 %0) !dbg !6 {
entry:
  %target_flags = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %target_flags, align 8, !dbg !5
  %cfg = alloca i64, align 8, !dbg !12
  %call = call i64 @new_bounds_config(), !dbg !12
  store i64 %call, ptr %cfg, align 8, !dbg !12, !tbaa !13
    #dbg_declare(ptr %cfg, !8, !DIExpression(), !17)
  %target_flags1 = load i64, ptr %target_flags, align 8, !dbg !18, !tbaa !13
  %and = and i64 %target_flags1, 255, !dbg !18
  %ptr_bits = alloca i64, align 8, !dbg !18
  store i64 %and, ptr %ptr_bits, align 8, !dbg !18
    #dbg_declare(ptr %ptr_bits, !10, !DIExpression(), !19)
  %target_flags2 = load i64, ptr %target_flags, align 8, !dbg !20, !tbaa !13
  %and3 = and i64 %target_flags2, 256, !dbg !20
  %ne = icmp ne i64 %and3, 0, !dbg !20
  %ne.i64 = zext i1 %ne to i64, !dbg !20
  %is_bare = alloca i64, align 8, !dbg !20
  store i64 %ne.i64, ptr %is_bare, align 8, !dbg !20
    #dbg_declare(ptr %is_bare, !11, !DIExpression(), !21)
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !22, !tbaa !13
  %s.ptr = inttoptr i64 %cfg4 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !22
  store i64 %ne.i64, ptr %field, align 8, !dbg !22
  %cond = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %cfg5 = load i64, ptr %cfg, align 8, !dbg !23, !tbaa !13
  %s.ptr6 = inttoptr i64 %cfg5 to ptr, !dbg !23
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !23
  store i64 1, ptr %field7, align 8, !dbg !23
  br label %merge, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !23
  %le = icmp sle i64 %and, 32, !dbg !23
  %le.i64 = zext i1 %le to i64, !dbg !23
  %cond8 = trunc i64 %le.i64 to i1, !dbg !23
  br i1 %cond8, label %then9, label %else10, !dbg !23

then9:                                            ; preds = %merge
  %cfg12 = load i64, ptr %cfg, align 8, !dbg !24, !tbaa !13
  %s.ptr13 = inttoptr i64 %cfg12 to ptr, !dbg !24
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !24
  store i64 1, ptr %field14, align 8, !dbg !24
  br label %merge11, !dbg !24

else10:                                           ; preds = %merge
  br label %merge11, !dbg !24

merge11:                                          ; preds = %else10, %then9
  %ifval15 = phi i64 [ 1, %then9 ], [ 0, %else10 ], !dbg !24
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !25, !tbaa !13
  ret i64 %cfg16, !dbg !25
}

define i64 @bounds_check_enabled(i64 %0) !dbg !26 {
entry:
  %config = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %config, align 8, !dbg !25
  %config1 = load i64, ptr %config, align 8, !dbg !25, !tbaa !13
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %mode = load i64, ptr %field, align 8, !dbg !25
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %tag = and i64 %mode, 255, !dbg !25
  %match.cmp = icmp eq i64 %tag, 2, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !27
  ret i64 %match.val, !dbg !27

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !28

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !28

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !27
}

define i64 @emit_bounds_check(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !29 {
entry:
  %llvm_ctx = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %llvm_ctx, align 8, !dbg !27
  %builder = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %builder, align 8, !dbg !27
  %module = alloca i64, align 8, !dbg !27
  store i64 %2, ptr %module, align 8, !dbg !27
  %index_val = alloca i64, align 8, !dbg !27
  store i64 %3, ptr %index_val, align 8, !dbg !27
  %length_val = alloca i64, align 8, !dbg !27
  store i64 %4, ptr %length_val, align 8, !dbg !27
  %config = alloca i64, align 8, !dbg !27
  store i64 %5, ptr %config, align 8, !dbg !27
  %builder1 = load i64, ptr %builder, align 8, !dbg !44, !tbaa !13
  %call = call i64 @LLVMGetInsertBlock(i64 %builder1), !dbg !44
  %current_bb = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %current_bb, align 8, !dbg !44
    #dbg_declare(ptr %current_bb, !31, !DIExpression(), !45)
  %call2 = call i64 @LLVMGetBasicBlockParent(i64 %call), !dbg !46
  %fn_val = alloca i64, align 8, !dbg !46
  store i64 %call2, ptr %fn_val, align 8, !dbg !46
    #dbg_declare(ptr %fn_val, !32, !DIExpression(), !47)
  %llvm_ctx3 = load i64, ptr %llvm_ctx, align 8, !dbg !48, !tbaa !13
  %call4 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx3, i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !48
  %ok_bb = alloca i64, align 8, !dbg !48
  store i64 %call4, ptr %ok_bb, align 8, !dbg !48
    #dbg_declare(ptr %ok_bb, !33, !DIExpression(), !49)
  %llvm_ctx5 = load i64, ptr %llvm_ctx, align 8, !dbg !50, !tbaa !13
  %call6 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx5, i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !50
  %fail_bb = alloca i64, align 8, !dbg !50
  store i64 %call6, ptr %fail_bb, align 8, !dbg !50
    #dbg_declare(ptr %fail_bb, !34, !DIExpression(), !51)
  %builder7 = load i64, ptr %builder, align 8, !dbg !52, !tbaa !13
  %index_val8 = load i64, ptr %index_val, align 8, !dbg !52, !tbaa !13
  %length_val9 = load i64, ptr %length_val, align 8, !dbg !52, !tbaa !13
  %call10 = call i64 @LLVMBuildICmp(i64 %builder7, i64 36, i64 %index_val8, i64 %length_val9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !52
  %cmp = alloca i64, align 8, !dbg !52
  store i64 %call10, ptr %cmp, align 8, !dbg !52
    #dbg_declare(ptr %cmp, !35, !DIExpression(), !53)
  %builder11 = load i64, ptr %builder, align 8, !dbg !52, !tbaa !13
  %call12 = call i64 @LLVMBuildCondBr(i64 %builder11, i64 %call10, i64 %call4, i64 %call6), !dbg !52
  %builder13 = load i64, ptr %builder, align 8, !dbg !52, !tbaa !13
  %call14 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder13, i64 %call6), !dbg !52
  %config15 = load i64, ptr %config, align 8, !dbg !52, !tbaa !13
  %s.ptr = inttoptr i64 %config15 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !52
  %trap_on_fail = load i64, ptr %field, align 8, !dbg !52
  %cond = trunc i64 %trap_on_fail to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  %llvm_ctx16 = load i64, ptr %llvm_ctx, align 8, !dbg !54, !tbaa !13
  %call17 = call i64 @LLVMVoidTypeInContext(i64 %llvm_ctx16), !dbg !54
  %void_ty = alloca i64, align 8, !dbg !54
  store i64 %call17, ptr %void_ty, align 8, !dbg !54
    #dbg_declare(ptr %void_ty, !36, !DIExpression(), !55)
  %call18 = call i64 @vela_make_fn_type_i64(i64 %call17, i64 0, i64 0, i64 0), !dbg !56
  %trap_ty = alloca i64, align 8, !dbg !56
  store i64 %call18, ptr %trap_ty, align 8, !dbg !56
    #dbg_declare(ptr %trap_ty, !37, !DIExpression(), !57)
  %trap_fn = alloca i64, align 8, !dbg !58
  %module19 = load i64, ptr %module, align 8, !dbg !58, !tbaa !13
  %call20 = call i64 @LLVMGetNamedFunction(i64 %module19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !58
  store i64 %call20, ptr %trap_fn, align 8, !dbg !58, !tbaa !13
    #dbg_declare(ptr %trap_fn, !38, !DIExpression(), !59)
  %trap_fn21 = load i64, ptr %trap_fn, align 8, !dbg !58, !tbaa !13
  %eq = icmp eq i64 %trap_fn21, 0, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond22, label %then23, label %else24, !dbg !58

else:                                             ; preds = %entry
  %llvm_ctx35 = load i64, ptr %llvm_ctx, align 8, !dbg !60, !tbaa !13
  %module36 = load i64, ptr %module, align 8, !dbg !60, !tbaa !13
  %config37 = load i64, ptr %config, align 8, !dbg !60, !tbaa !13
  %call38 = call i64 @get_or_declare_bounds_fail(i64 %llvm_ctx35, i64 %module36, i64 %config37), !dbg !60
  %fail_fn = alloca i64, align 8, !dbg !60
  store i64 %call38, ptr %fail_fn, align 8, !dbg !60
    #dbg_declare(ptr %fail_fn, !40, !DIExpression(), !61)
  %llvm_ctx39 = load i64, ptr %llvm_ctx, align 8, !dbg !62, !tbaa !13
  %config40 = load i64, ptr %config, align 8, !dbg !62, !tbaa !13
  %call41 = call i64 @bounds_fail_type(i64 %llvm_ctx39, i64 %config40), !dbg !62
  %fn_ty = alloca i64, align 8, !dbg !62
  store i64 %call41, ptr %fn_ty, align 8, !dbg !62
    #dbg_declare(ptr %fn_ty, !41, !DIExpression(), !63)
  %args = alloca i64, align 8, !dbg !64
  %call42 = call i64 @List.new(), !dbg !64
  store i64 %call42, ptr %args, align 8, !dbg !64, !tbaa !13
    #dbg_declare(ptr %args, !42, !DIExpression(), !65)
  %config43 = load i64, ptr %config, align 8, !dbg !64, !tbaa !13
  %s.ptr44 = inttoptr i64 %config43 to ptr, !dbg !64
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 3, !dbg !64
  %use_i32_index = load i64, ptr %field45, align 8, !dbg !64
  %cond46 = trunc i64 %use_i32_index to i1, !dbg !64
  br i1 %cond46, label %then47, label %else48, !dbg !64

merge:                                            ; preds = %merge49, %merge25
  %ifval74 = phi i64 [ %call34, %merge25 ], [ %call73, %merge49 ], !dbg !66
  %builder75 = load i64, ptr %builder, align 8, !dbg !66, !tbaa !13
  %call76 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder75, i64 %call4), !dbg !66
  ret i64 %call4, !dbg !67

then23:                                           ; preds = %then
  %module26 = load i64, ptr %module, align 8, !dbg !68, !tbaa !13
  %call27 = call i64 @LLVMAddFunction(i64 %module26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call18), !dbg !68
  store i64 %call27, ptr %trap_fn, align 8, !dbg !68, !tbaa !13
  br label %merge25, !dbg !68

else24:                                           ; preds = %then
  br label %merge25, !dbg !68

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !68
  %no_args = alloca i64, align 8, !dbg !69
  %call28 = call i64 @List.new(), !dbg !69
  store i64 %call28, ptr %no_args, align 8, !dbg !69, !tbaa !13
    #dbg_declare(ptr %no_args, !39, !DIExpression(), !70)
  %builder29 = load i64, ptr %builder, align 8, !dbg !69, !tbaa !13
  %trap_fn30 = load i64, ptr %trap_fn, align 8, !dbg !69, !tbaa !13
  %no_args31 = load i64, ptr %no_args, align 8, !dbg !69, !tbaa !13
  %call32 = call i64 @vela_build_call(i64 %builder29, i64 %call18, i64 %trap_fn30, i64 %no_args31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !69
  %builder33 = load i64, ptr %builder, align 8, !dbg !69, !tbaa !13
  %call34 = call i64 @LLVMBuildUnreachable(i64 %builder33), !dbg !69
  br label %merge, !dbg !69

then47:                                           ; preds = %else
  %llvm_ctx50 = load i64, ptr %llvm_ctx, align 8, !dbg !66, !tbaa !13
  %call51 = call i64 @LLVMInt32TypeInContext(i64 %llvm_ctx50), !dbg !66
  %i32_ty = alloca i64, align 8, !dbg !66
  store i64 %call51, ptr %i32_ty, align 8, !dbg !66
    #dbg_declare(ptr %i32_ty, !43, !DIExpression(), !71)
  %args52 = load i64, ptr %args, align 8, !dbg !66, !tbaa !13
  %builder53 = load i64, ptr %builder, align 8, !dbg !66, !tbaa !13
  %index_val54 = load i64, ptr %index_val, align 8, !dbg !66, !tbaa !13
  %call55 = call i64 @LLVMBuildTrunc(i64 %builder53, i64 %index_val54, i64 %call51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !66
  %call56 = call i64 @List.push(i64 %args52, i64 %call55), !dbg !66
  %args57 = load i64, ptr %args, align 8, !dbg !66, !tbaa !13
  %builder58 = load i64, ptr %builder, align 8, !dbg !66, !tbaa !13
  %length_val59 = load i64, ptr %length_val, align 8, !dbg !66, !tbaa !13
  %call60 = call i64 @LLVMBuildTrunc(i64 %builder58, i64 %length_val59, i64 %call51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !66
  %call61 = call i64 @List.push(i64 %args57, i64 %call60), !dbg !66
  br label %merge49, !dbg !66

else48:                                           ; preds = %else
  %args62 = load i64, ptr %args, align 8, !dbg !66, !tbaa !13
  %index_val63 = load i64, ptr %index_val, align 8, !dbg !66, !tbaa !13
  %call64 = call i64 @List.push(i64 %args62, i64 %index_val63), !dbg !66
  %args65 = load i64, ptr %args, align 8, !dbg !66, !tbaa !13
  %length_val66 = load i64, ptr %length_val, align 8, !dbg !66, !tbaa !13
  %call67 = call i64 @List.push(i64 %args65, i64 %length_val66), !dbg !66
  br label %merge49, !dbg !66

merge49:                                          ; preds = %else48, %then47
  %ifval68 = phi i64 [ %call61, %then47 ], [ %call67, %else48 ], !dbg !66
  %builder69 = load i64, ptr %builder, align 8, !dbg !66, !tbaa !13
  %args70 = load i64, ptr %args, align 8, !dbg !66, !tbaa !13
  %call71 = call i64 @vela_build_call(i64 %builder69, i64 %call41, i64 %call38, i64 %args70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !66
  %builder72 = load i64, ptr %builder, align 8, !dbg !66, !tbaa !13
  %call73 = call i64 @LLVMBuildUnreachable(i64 %builder72), !dbg !66
  br label %merge, !dbg !66
}

declare i64 @List.new()

define internal i64 @get_or_declare_bounds_fail(i64 %0, i64 %1, i64 %2) !dbg !72 {
entry:
  %llvm_ctx = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %llvm_ctx, align 8, !dbg !67
  %module = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %module, align 8, !dbg !67
  %config = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %config, align 8, !dbg !67
  %module1 = load i64, ptr %module, align 8, !dbg !76, !tbaa !13
  %call = call i64 @LLVMGetNamedFunction(i64 %module1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !76
  %existing = alloca i64, align 8, !dbg !76
  store i64 %call, ptr %existing, align 8, !dbg !76
    #dbg_declare(ptr %existing, !74, !DIExpression(), !77)
  %ne = icmp ne i64 %call, 0, !dbg !76
  %ne.i64 = zext i1 %ne to i64, !dbg !76
  %cond = trunc i64 %ne.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 %call, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %llvm_ctx2 = load i64, ptr %llvm_ctx, align 8, !dbg !79, !tbaa !13
  %config3 = load i64, ptr %config, align 8, !dbg !79, !tbaa !13
  %call4 = call i64 @bounds_fail_type(i64 %llvm_ctx2, i64 %config3), !dbg !79
  %fn_ty = alloca i64, align 8, !dbg !79
  store i64 %call4, ptr %fn_ty, align 8, !dbg !79
    #dbg_declare(ptr %fn_ty, !75, !DIExpression(), !80)
  %module5 = load i64, ptr %module, align 8, !dbg !81, !tbaa !13
  %call6 = call i64 @LLVMAddFunction(i64 %module5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call4), !dbg !81
  ret i64 %call6, !dbg !81
}

define internal i64 @bounds_fail_type(i64 %0, i64 %1) !dbg !82 {
entry:
  %llvm_ctx = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %llvm_ctx, align 8, !dbg !81
  %config = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %config, align 8, !dbg !81
  %llvm_ctx1 = load i64, ptr %llvm_ctx, align 8, !dbg !86, !tbaa !13
  %call = call i64 @LLVMVoidTypeInContext(i64 %llvm_ctx1), !dbg !86
  %void_ty = alloca i64, align 8, !dbg !86
  store i64 %call, ptr %void_ty, align 8, !dbg !86
    #dbg_declare(ptr %void_ty, !84, !DIExpression(), !87)
  %idx_ty = alloca i64, align 8, !dbg !88
  %llvm_ctx2 = load i64, ptr %llvm_ctx, align 8, !dbg !88, !tbaa !13
  %call3 = call i64 @LLVMInt64TypeInContext(i64 %llvm_ctx2), !dbg !88
  store i64 %call3, ptr %idx_ty, align 8, !dbg !88, !tbaa !13
    #dbg_declare(ptr %idx_ty, !85, !DIExpression(), !89)
  %config4 = load i64, ptr %config, align 8, !dbg !88, !tbaa !13
  %s.ptr = inttoptr i64 %config4 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !88
  %use_i32_index = load i64, ptr %field, align 8, !dbg !88
  %cond = trunc i64 %use_i32_index to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %llvm_ctx5 = load i64, ptr %llvm_ctx, align 8, !dbg !90, !tbaa !13
  %call6 = call i64 @LLVMInt32TypeInContext(i64 %llvm_ctx5), !dbg !90
  store i64 %call6, ptr %idx_ty, align 8, !dbg !90, !tbaa !13
  br label %merge, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !90
  %idx_ty7 = load i64, ptr %idx_ty, align 8, !dbg !91, !tbaa !13
  %call8 = call i64 @vela_make_fn_type_i64(i64 %call, i64 %idx_ty7, i64 2, i64 0), !dbg !91
  ret i64 %call8, !dbg !91
}

declare i64 @List.push(i64, i64)

define i64 @ElisionResult.__field_get_can_elide(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %can_elide = load i64, ptr %f.ptr, align 8, !dbg !91
  ret i64 %can_elide, !dbg !91
}

define i64 @ElisionResult.__field_set_can_elide(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  store i64 %1, ptr %f.ptr, align 8, !dbg !91
  ret i64 0, !dbg !91
}

define i64 @ElisionResult.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  %reason = load i64, ptr %f.ptr, align 8, !dbg !91
  ret i64 %reason, !dbg !91
}

define i64 @ElisionResult.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  store i64 %1, ptr %f.ptr, align 8, !dbg !91
  ret i64 0, !dbg !91
}

define i64 @new_elision_result() !dbg !92 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 0, ptr %field, align 8, !dbg !93
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  ret i64 %struct.i64, !dbg !93
}

define i64 @try_elide_constant(i64 %0, i64 %1) !dbg !94 {
entry:
  %index_const = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %index_const, align 8, !dbg !93
  %length_const = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %length_const, align 8, !dbg !93
  %index_const1 = load i64, ptr %index_const, align 8, !dbg !93, !tbaa !13
  %ge = icmp sge i64 %index_const1, 0, !dbg !93
  %ge.i64 = zext i1 %ge to i64, !dbg !93
  %cond = trunc i64 %ge.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  %index_const2 = load i64, ptr %index_const, align 8, !dbg !93, !tbaa !13
  %length_const3 = load i64, ptr %length_const, align 8, !dbg !93, !tbaa !13
  %lt = icmp slt i64 %index_const2, %length_const3, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond4, label %then5, label %else6, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !95
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !96
  store i64 0, ptr %field10, align 8, !dbg !96
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !96
  %struct.i6412 = ptrtoint ptr %struct9 to i64, !dbg !96
  ret i64 %struct.i6412, !dbg !96

then5:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !95
  store i64 1, ptr %field, align 8, !dbg !95
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !95
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !95
  ret i64 %struct.i64, !dbg !95

else6:                                            ; preds = %then
  br label %merge7, !dbg !95

merge7:                                           ; preds = %else6
  br label %merge, !dbg !95
}

define i64 @try_elide_loop_bound(i64 %0, i64 %1, i64 %2) !dbg !97 {
entry:
  %loop_start = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %loop_start, align 8, !dbg !96
  %loop_end = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %loop_end, align 8, !dbg !96
  %array_length = alloca i64, align 8, !dbg !96
  store i64 %2, ptr %array_length, align 8, !dbg !96
  %loop_start1 = load i64, ptr %loop_start, align 8, !dbg !96, !tbaa !13
  %ge = icmp sge i64 %loop_start1, 0, !dbg !96
  %ge.i64 = zext i1 %ge to i64, !dbg !96
  %cond = trunc i64 %ge.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  %loop_end2 = load i64, ptr %loop_end, align 8, !dbg !96, !tbaa !13
  %array_length3 = load i64, ptr %array_length, align 8, !dbg !96, !tbaa !13
  %le = icmp sle i64 %loop_end2, %array_length3, !dbg !96
  %le.i64 = zext i1 %le to i64, !dbg !96
  %cond4 = trunc i64 %le.i64 to i1, !dbg !96
  br i1 %cond4, label %then5, label %else6, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !98
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !99
  store i64 0, ptr %field10, align 8, !dbg !99
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !99
  %struct.i6412 = ptrtoint ptr %struct9 to i64, !dbg !99
  ret i64 %struct.i6412, !dbg !99

then5:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !98
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !98
  store i64 1, ptr %field, align 8, !dbg !98
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !98
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !98
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !98
  ret i64 %struct.i64, !dbg !98

else6:                                            ; preds = %then
  br label %merge7, !dbg !98

merge7:                                           ; preds = %else6
  br label %merge, !dbg !98
}

define i64 @bounds_mode_name(i64 %0) !dbg !100 {
entry:
  %mode = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %mode, align 8, !dbg !99
  %mode1 = load i64, ptr %mode, align 8, !dbg !99, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !99
  store i64 0, ptr %match.res, align 8, !dbg !99
  %tag = and i64 %mode1, 255, !dbg !99
  %match.cmp = icmp eq i64 %tag, 0, !dbg !99
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !99

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !101
  ret i64 %match.val, !dbg !101

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !102

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !102
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !102

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !103

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !103
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !103

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !101
}

define i64 @estimated_check_cost_cycles(i64 %0, i64 %1, i64 %2) !dbg !104 {
entry:
  %is_bare_metal = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %is_bare_metal, align 8, !dbg !101
  %use_i32_index = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %use_i32_index, align 8, !dbg !101
  %mode_never = alloca i64, align 8, !dbg !101
  store i64 %2, ptr %mode_never, align 8, !dbg !101
  %mode_never1 = load i64, ptr %mode_never, align 8, !dbg !101, !tbaa !13
  %ne = icmp ne i64 %mode_never1, 0, !dbg !101
  %ne.i64 = zext i1 %ne to i64, !dbg !101
  %cond = trunc i64 %ne.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 0, !dbg !105

else:                                             ; preds = %entry
  br label %merge, !dbg !105

merge:                                            ; preds = %else
  %is_bare_metal2 = load i64, ptr %is_bare_metal, align 8, !dbg !105, !tbaa !13
  %ne3 = icmp ne i64 %is_bare_metal2, 0, !dbg !105
  %ne.i644 = zext i1 %ne3 to i64, !dbg !105
  %cond5 = trunc i64 %ne.i644 to i1, !dbg !105
  br i1 %cond5, label %then6, label %else7, !dbg !105

then6:                                            ; preds = %merge
  %use_i32_index9 = load i64, ptr %use_i32_index, align 8, !dbg !105, !tbaa !13
  %ne10 = icmp ne i64 %use_i32_index9, 0, !dbg !105
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !105
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !105
  br i1 %cond12, label %then13, label %else14, !dbg !105

else7:                                            ; preds = %merge
  br label %merge8, !dbg !106

merge8:                                           ; preds = %else7
  ret i64 2, !dbg !107

then13:                                           ; preds = %then6
  ret i64 2, !dbg !108

else14:                                           ; preds = %then6
  br label %merge15, !dbg !108

merge15:                                          ; preds = %else14
  ret i64 3, !dbg !106
}

define i64 @estimated_fail_path_bytes(i64 %0) !dbg !109 {
entry:
  %trap_on_fail = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %trap_on_fail, align 8, !dbg !107
  %trap_on_fail1 = load i64, ptr %trap_on_fail, align 8, !dbg !107, !tbaa !13
  %ne = icmp ne i64 %trap_on_fail1, 0, !dbg !107
  %ne.i64 = zext i1 %ne to i64, !dbg !107
  %cond = trunc i64 %ne.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  ret i64 4, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  ret i64 24, !dbg !111
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/bounds_check.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_bounds_config", linkageName: "new_bounds_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 55, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "bounds_config_for_target", linkageName: "bounds_config_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "cfg", scope: !6, file: !1, line: 64, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "ptr_bits", scope: !6, file: !1, line: 65, type: !9)
!11 = !DILocalVariable(name: "is_bare", scope: !6, file: !1, line: 66, type: !9)
!12 = !DILocation(line: 64, column: 5, scope: !6)
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 64, scope: !6)
!18 = !DILocation(line: 65, column: 5, scope: !6)
!19 = !DILocation(line: 65, scope: !6)
!20 = !DILocation(line: 66, column: 5, scope: !6)
!21 = !DILocation(line: 66, scope: !6)
!22 = !DILocation(line: 67, column: 23, scope: !6)
!23 = !DILocation(line: 69, column: 26, scope: !6)
!24 = !DILocation(line: 72, column: 27, scope: !6)
!25 = !DILocation(line: 74, column: 5, scope: !6)
!26 = distinct !DISubprogram(name: "bounds_check_enabled", linkageName: "bounds_check_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 80, column: 16, scope: !26)
!28 = !DILocation(line: 79, column: 42, scope: !26)
!29 = distinct !DISubprogram(name: "emit_bounds_check", linkageName: "emit_bounds_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43}
!31 = !DILocalVariable(name: "current_bb", scope: !29, file: !1, line: 97, type: !9)
!32 = !DILocalVariable(name: "fn_val", scope: !29, file: !1, line: 98, type: !9)
!33 = !DILocalVariable(name: "ok_bb", scope: !29, file: !1, line: 101, type: !9)
!34 = !DILocalVariable(name: "fail_bb", scope: !29, file: !1, line: 102, type: !9)
!35 = !DILocalVariable(name: "cmp", scope: !29, file: !1, line: 105, type: !9)
!36 = !DILocalVariable(name: "void_ty", scope: !29, file: !1, line: 113, type: !9)
!37 = !DILocalVariable(name: "trap_ty", scope: !29, file: !1, line: 114, type: !9)
!38 = !DILocalVariable(name: "trap_fn", scope: !29, file: !1, line: 115, type: !9)
!39 = !DILocalVariable(name: "no_args", scope: !29, file: !1, line: 119, type: !9)
!40 = !DILocalVariable(name: "fail_fn", scope: !29, file: !1, line: 124, type: !9)
!41 = !DILocalVariable(name: "fn_ty", scope: !29, file: !1, line: 125, type: !9)
!42 = !DILocalVariable(name: "args", scope: !29, file: !1, line: 126, type: !9)
!43 = !DILocalVariable(name: "i32_ty", scope: !29, file: !1, line: 129, type: !9)
!44 = !DILocation(line: 97, column: 5, scope: !29)
!45 = !DILocation(line: 97, scope: !29)
!46 = !DILocation(line: 98, column: 5, scope: !29)
!47 = !DILocation(line: 98, scope: !29)
!48 = !DILocation(line: 101, column: 5, scope: !29)
!49 = !DILocation(line: 101, scope: !29)
!50 = !DILocation(line: 102, column: 5, scope: !29)
!51 = !DILocation(line: 102, scope: !29)
!52 = !DILocation(line: 105, column: 5, scope: !29)
!53 = !DILocation(line: 105, scope: !29)
!54 = !DILocation(line: 113, column: 9, scope: !29)
!55 = !DILocation(line: 113, scope: !29)
!56 = !DILocation(line: 114, column: 9, scope: !29)
!57 = !DILocation(line: 114, scope: !29)
!58 = !DILocation(line: 115, column: 9, scope: !29)
!59 = !DILocation(line: 115, scope: !29)
!60 = !DILocation(line: 124, column: 9, scope: !29)
!61 = !DILocation(line: 124, scope: !29)
!62 = !DILocation(line: 125, column: 9, scope: !29)
!63 = !DILocation(line: 125, scope: !29)
!64 = !DILocation(line: 126, column: 9, scope: !29)
!65 = !DILocation(line: 126, scope: !29)
!66 = !DILocation(line: 129, column: 13, scope: !29)
!67 = !DILocation(line: 142, column: 5, scope: !29)
!68 = !DILocation(line: 117, column: 21, scope: !29)
!69 = !DILocation(line: 119, column: 9, scope: !29)
!70 = !DILocation(line: 119, scope: !29)
!71 = !DILocation(line: 129, scope: !29)
!72 = distinct !DISubprogram(name: "get_or_declare_bounds_fail", linkageName: "get_or_declare_bounds_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74, !75}
!74 = !DILocalVariable(name: "existing", scope: !72, file: !1, line: 150, type: !9)
!75 = !DILocalVariable(name: "fn_ty", scope: !72, file: !1, line: 154, type: !9)
!76 = !DILocation(line: 150, column: 5, scope: !72)
!77 = !DILocation(line: 150, scope: !72)
!78 = !DILocation(line: 152, column: 9, scope: !72)
!79 = !DILocation(line: 154, column: 5, scope: !72)
!80 = !DILocation(line: 154, scope: !72)
!81 = !DILocation(line: 155, column: 5, scope: !72)
!82 = distinct !DISubprogram(name: "bounds_fail_type", linkageName: "bounds_fail_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85}
!84 = !DILocalVariable(name: "void_ty", scope: !82, file: !1, line: 160, type: !9)
!85 = !DILocalVariable(name: "idx_ty", scope: !82, file: !1, line: 161, type: !9)
!86 = !DILocation(line: 160, column: 5, scope: !82)
!87 = !DILocation(line: 160, scope: !82)
!88 = !DILocation(line: 161, column: 5, scope: !82)
!89 = !DILocation(line: 161, scope: !82)
!90 = !DILocation(line: 163, column: 16, scope: !82)
!91 = !DILocation(line: 165, column: 5, scope: !82)
!92 = distinct !DISubprogram(name: "new_elision_result", linkageName: "new_elision_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 177, column: 5, scope: !92)
!94 = distinct !DISubprogram(name: "try_elide_constant", linkageName: "try_elide_constant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 184, column: 13, scope: !94)
!96 = !DILocation(line: 187, column: 5, scope: !94)
!97 = distinct !DISubprogram(name: "try_elide_loop_bound", linkageName: "try_elide_loop_bound", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 195, column: 13, scope: !97)
!99 = !DILocation(line: 198, column: 5, scope: !97)
!100 = distinct !DISubprogram(name: "bounds_mode_name", linkageName: "bounds_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 207, column: 42, scope: !100)
!102 = !DILocation(line: 205, column: 43, scope: !100)
!103 = !DILocation(line: 206, column: 49, scope: !100)
!104 = distinct !DISubprogram(name: "estimated_check_cost_cycles", linkageName: "estimated_check_cost_cycles", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 216, column: 26, scope: !104)
!106 = !DILocation(line: 220, column: 9, scope: !104)
!107 = !DILocation(line: 222, column: 5, scope: !104)
!108 = !DILocation(line: 219, column: 33, scope: !104)
!109 = distinct !DISubprogram(name: "estimated_fail_path_bytes", linkageName: "estimated_fail_path_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 227, column: 9, scope: !109)
!111 = !DILocation(line: 230, column: 5, scope: !109)
