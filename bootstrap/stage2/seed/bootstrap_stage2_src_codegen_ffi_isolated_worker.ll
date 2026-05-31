; ModuleID = 'bootstrap/stage2/src/codegen/ffi_isolated_worker.vl'
source_filename = "bootstrap/stage2/src/codegen/ffi_isolated_worker.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ICMP_SLT = constant i64 40
@.vstr = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_proc_exit\00" }>
@.vstr.1 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"__vela_isolated_worker_main_\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop_head\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dispatch\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"unknown_fn\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_block\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.8 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"__vela_iso_worker_recv_setup\00" }>
@.vstr.9 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"__vela_iso_worker_wait_request\00" }>
@.vstr.10 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"__vela_iso_worker_read_fn_id\00" }>
@.vstr.11 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_iso_worker_read_arg\00" }>
@.vstr.12 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"__vela_iso_worker_write_reply\00" }>
@.vstr.13 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"__vela_iso_worker_signal_reply\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"wait_rc\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"is_eof\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fn_id\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"arg\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"__vela_isolated_worker_main_for_mid\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"m\00" }>
@.vstr.30 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"__vela_isolated_worker_main_\00" }>
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildSwitch(i64, i64, i64, i64)

declare i64 @LLVMAddCase(i64, i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @digit_str(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @isolated_fn_count_total()

declare i64 @isolated_fn_name_at(i64)

declare i64 @isolated_fn_module_id_at(i64)

declare i64 @isolated_fn_id_at(i64)

declare i64 @isolated_fn_argc_at(i64)

declare i64 @isolated_fn_has_ret_at(i64)

declare i64 @isolated_module_fn_count(i64)

define internal i64 @__cwm_get_void_fn(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %name = alloca i64, align 8
  store i64 %1, ptr %name, align 8
  %fn_val = alloca i64, align 8, !dbg !10
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !10, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !10
  %module = load i64, ptr %field, align 8, !dbg !10
  %name2 = load i64, ptr %name, align 8, !dbg !10, !tbaa !11
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !10
  store i64 %call, ptr %fn_val, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %fn_val, !6, !DIExpression(), !15)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !10, !tbaa !11
  %ne = icmp ne i64 %fn_val3, 0, !dbg !10
  %ne.i64 = zext i1 %ne to i64, !dbg !10
  %cond = trunc i64 %ne.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !16, !tbaa !11
  ret i64 %fn_val4, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !17
  %call5 = call i64 @List.new(), !dbg !17
  store i64 %call5, ptr %params, align 8, !dbg !17, !tbaa !11
    #dbg_declare(ptr %params, !8, !DIExpression(), !18)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !19, !tbaa !11
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !19
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !19
  %ty_void = load i64, ptr %field8, align 8, !dbg !19
  %params9 = load i64, ptr %params, align 8, !dbg !19, !tbaa !11
  %call10 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params9, i64 0), !dbg !19
  %ty = alloca i64, align 8, !dbg !19
  store i64 %call10, ptr %ty, align 8, !dbg !19
    #dbg_declare(ptr %ty, !9, !DIExpression(), !20)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !21, !tbaa !11
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !21
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !21
  %module14 = load i64, ptr %field13, align 8, !dbg !21
  %name15 = load i64, ptr %name, align 8, !dbg !21, !tbaa !11
  %call16 = call i64 @LLVMAddFunction(i64 %module14, i64 %name15, i64 %call10), !dbg !21
  ret i64 %call16, !dbg !21
}

declare i64 @List.new()

define internal i64 @__cwm_get_i64_fn(i64 %0, i64 %1) !dbg !22 {
entry:
  %ctx = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %ctx, align 8, !dbg !21
  %name = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %name, align 8, !dbg !21
  %fn_val = alloca i64, align 8, !dbg !27
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %module = load i64, ptr %field, align 8, !dbg !27
  %name2 = load i64, ptr %name, align 8, !dbg !27, !tbaa !11
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !27
  store i64 %call, ptr %fn_val, align 8, !dbg !27, !tbaa !11
    #dbg_declare(ptr %fn_val, !24, !DIExpression(), !28)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !27, !tbaa !11
  %ne = icmp ne i64 %fn_val3, 0, !dbg !27
  %ne.i64 = zext i1 %ne to i64, !dbg !27
  %cond = trunc i64 %ne.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !29, !tbaa !11
  ret i64 %fn_val4, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !30
  %call5 = call i64 @List.new(), !dbg !30
  store i64 %call5, ptr %params, align 8, !dbg !30, !tbaa !11
    #dbg_declare(ptr %params, !25, !DIExpression(), !31)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !32, !tbaa !11
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !32
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 10, !dbg !32
  %ty_i64 = load i64, ptr %field8, align 8, !dbg !32
  %params9 = load i64, ptr %params, align 8, !dbg !32, !tbaa !11
  %call10 = call i64 @vela_make_fn_type_typed(i64 %ty_i64, i64 %params9, i64 0), !dbg !32
  %ty = alloca i64, align 8, !dbg !32
  store i64 %call10, ptr %ty, align 8, !dbg !32
    #dbg_declare(ptr %ty, !26, !DIExpression(), !33)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !11
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !34
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !34
  %module14 = load i64, ptr %field13, align 8, !dbg !34
  %name15 = load i64, ptr %name, align 8, !dbg !34, !tbaa !11
  %call16 = call i64 @LLVMAddFunction(i64 %module14, i64 %name15, i64 %call10), !dbg !34
  ret i64 %call16, !dbg !34
}

define internal i64 @__cwm_get_i64_i64_fn(i64 %0, i64 %1) !dbg !35 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %name = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %name, align 8, !dbg !34
  %fn_val = alloca i64, align 8, !dbg !40
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !40, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %module = load i64, ptr %field, align 8, !dbg !40
  %name2 = load i64, ptr %name, align 8, !dbg !40, !tbaa !11
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !40
  store i64 %call, ptr %fn_val, align 8, !dbg !40, !tbaa !11
    #dbg_declare(ptr %fn_val, !37, !DIExpression(), !41)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !40, !tbaa !11
  %ne = icmp ne i64 %fn_val3, 0, !dbg !40
  %ne.i64 = zext i1 %ne to i64, !dbg !40
  %cond = trunc i64 %ne.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !42, !tbaa !11
  ret i64 %fn_val4, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !43
  %call5 = call i64 @List.new(), !dbg !43
  store i64 %call5, ptr %params, align 8, !dbg !43, !tbaa !11
    #dbg_declare(ptr %params, !38, !DIExpression(), !44)
  %params6 = load i64, ptr %params, align 8, !dbg !43, !tbaa !11
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !43, !tbaa !11
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !43
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 10, !dbg !43
  %ty_i64 = load i64, ptr %field9, align 8, !dbg !43
  %call10 = call i64 @List.push(i64 %params6, i64 %ty_i64), !dbg !43
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !11
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !45
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 10, !dbg !45
  %ty_i6414 = load i64, ptr %field13, align 8, !dbg !45
  %params15 = load i64, ptr %params, align 8, !dbg !45, !tbaa !11
  %call16 = call i64 @vela_make_fn_type_typed(i64 %ty_i6414, i64 %params15, i64 0), !dbg !45
  %ty = alloca i64, align 8, !dbg !45
  store i64 %call16, ptr %ty, align 8, !dbg !45
    #dbg_declare(ptr %ty, !39, !DIExpression(), !46)
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !11
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !47
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !47
  %module20 = load i64, ptr %field19, align 8, !dbg !47
  %name21 = load i64, ptr %name, align 8, !dbg !47, !tbaa !11
  %call22 = call i64 @LLVMAddFunction(i64 %module20, i64 %name21, i64 %call16), !dbg !47
  ret i64 %call22, !dbg !47
}

declare i64 @List.push(i64, i64)

define internal i64 @__cwm_get_i64_i64_i64_fn(i64 %0, i64 %1) !dbg !48 {
entry:
  %ctx = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %ctx, align 8, !dbg !47
  %name = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %name, align 8, !dbg !47
  %fn_val = alloca i64, align 8, !dbg !53
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !53
  %module = load i64, ptr %field, align 8, !dbg !53
  %name2 = load i64, ptr %name, align 8, !dbg !53, !tbaa !11
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !53
  store i64 %call, ptr %fn_val, align 8, !dbg !53, !tbaa !11
    #dbg_declare(ptr %fn_val, !50, !DIExpression(), !54)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !53, !tbaa !11
  %ne = icmp ne i64 %fn_val3, 0, !dbg !53
  %ne.i64 = zext i1 %ne to i64, !dbg !53
  %cond = trunc i64 %ne.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !55, !tbaa !11
  ret i64 %fn_val4, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !56
  %call5 = call i64 @List.new(), !dbg !56
  store i64 %call5, ptr %params, align 8, !dbg !56, !tbaa !11
    #dbg_declare(ptr %params, !51, !DIExpression(), !57)
  %params6 = load i64, ptr %params, align 8, !dbg !56, !tbaa !11
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !11
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !56
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 10, !dbg !56
  %ty_i64 = load i64, ptr %field9, align 8, !dbg !56
  %call10 = call i64 @List.push(i64 %params6, i64 %ty_i64), !dbg !56
  %params11 = load i64, ptr %params, align 8, !dbg !56, !tbaa !11
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !11
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !56
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 10, !dbg !56
  %ty_i6415 = load i64, ptr %field14, align 8, !dbg !56
  %call16 = call i64 @List.push(i64 %params11, i64 %ty_i6415), !dbg !56
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !58, !tbaa !11
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !58
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !58
  %ty_i6420 = load i64, ptr %field19, align 8, !dbg !58
  %params21 = load i64, ptr %params, align 8, !dbg !58, !tbaa !11
  %call22 = call i64 @vela_make_fn_type_typed(i64 %ty_i6420, i64 %params21, i64 0), !dbg !58
  %ty = alloca i64, align 8, !dbg !58
  store i64 %call22, ptr %ty, align 8, !dbg !58
    #dbg_declare(ptr %ty, !52, !DIExpression(), !59)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !60, !tbaa !11
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !60
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !60
  %module26 = load i64, ptr %field25, align 8, !dbg !60
  %name27 = load i64, ptr %name, align 8, !dbg !60, !tbaa !11
  %call28 = call i64 @LLVMAddFunction(i64 %module26, i64 %name27, i64 %call22), !dbg !60
  ret i64 %call28, !dbg !60
}

define internal i64 @__cwm_get_void_3i64_fn(i64 %0, i64 %1) !dbg !61 {
entry:
  %ctx = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %ctx, align 8, !dbg !60
  %name = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %name, align 8, !dbg !60
  %fn_val = alloca i64, align 8, !dbg !66
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !66, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !66
  %module = load i64, ptr %field, align 8, !dbg !66
  %name2 = load i64, ptr %name, align 8, !dbg !66, !tbaa !11
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !66
  store i64 %call, ptr %fn_val, align 8, !dbg !66, !tbaa !11
    #dbg_declare(ptr %fn_val, !63, !DIExpression(), !67)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !66, !tbaa !11
  %ne = icmp ne i64 %fn_val3, 0, !dbg !66
  %ne.i64 = zext i1 %ne to i64, !dbg !66
  %cond = trunc i64 %ne.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !68, !tbaa !11
  ret i64 %fn_val4, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !69
  %call5 = call i64 @List.new(), !dbg !69
  store i64 %call5, ptr %params, align 8, !dbg !69, !tbaa !11
    #dbg_declare(ptr %params, !64, !DIExpression(), !70)
  %params6 = load i64, ptr %params, align 8, !dbg !69, !tbaa !11
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !69, !tbaa !11
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !69
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 10, !dbg !69
  %ty_i64 = load i64, ptr %field9, align 8, !dbg !69
  %call10 = call i64 @List.push(i64 %params6, i64 %ty_i64), !dbg !69
  %params11 = load i64, ptr %params, align 8, !dbg !69, !tbaa !11
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !69, !tbaa !11
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !69
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 10, !dbg !69
  %ty_i6415 = load i64, ptr %field14, align 8, !dbg !69
  %call16 = call i64 @List.push(i64 %params11, i64 %ty_i6415), !dbg !69
  %params17 = load i64, ptr %params, align 8, !dbg !69, !tbaa !11
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !69, !tbaa !11
  %s.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !69
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 10, !dbg !69
  %ty_i6421 = load i64, ptr %field20, align 8, !dbg !69
  %call22 = call i64 @List.push(i64 %params17, i64 %ty_i6421), !dbg !69
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !71, !tbaa !11
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !71
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 5, !dbg !71
  %ty_void = load i64, ptr %field25, align 8, !dbg !71
  %params26 = load i64, ptr %params, align 8, !dbg !71, !tbaa !11
  %call27 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params26, i64 0), !dbg !71
  %ty = alloca i64, align 8, !dbg !71
  store i64 %call27, ptr %ty, align 8, !dbg !71
    #dbg_declare(ptr %ty, !65, !DIExpression(), !72)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !73, !tbaa !11
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !73
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !73
  %module31 = load i64, ptr %field30, align 8, !dbg !73
  %name32 = load i64, ptr %name, align 8, !dbg !73, !tbaa !11
  %call33 = call i64 @LLVMAddFunction(i64 %module31, i64 %name32, i64 %call27), !dbg !73
  ret i64 %call33, !dbg !73
}

define internal i64 @__cwm_get_exit_fn(i64 %0) !dbg !74 {
entry:
  %ctx = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %ctx, align 8, !dbg !73
  %name = alloca i64, align 8, !dbg !80
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !80
    #dbg_declare(ptr %name, !76, !DIExpression(), !81)
  %fn_val = alloca i64, align 8, !dbg !82
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !82, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !82
  %module = load i64, ptr %field, align 8, !dbg !82
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !82
  store i64 %call, ptr %fn_val, align 8, !dbg !82, !tbaa !11
    #dbg_declare(ptr %fn_val, !77, !DIExpression(), !83)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !82, !tbaa !11
  %ne = icmp ne i64 %fn_val2, 0, !dbg !82
  %ne.i64 = zext i1 %ne to i64, !dbg !82
  %cond = trunc i64 %ne.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !84, !tbaa !11
  ret i64 %fn_val3, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !85
  %call4 = call i64 @List.new(), !dbg !85
  store i64 %call4, ptr %params, align 8, !dbg !85, !tbaa !11
    #dbg_declare(ptr %params, !78, !DIExpression(), !86)
  %params5 = load i64, ptr %params, align 8, !dbg !85, !tbaa !11
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !85, !tbaa !11
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !85
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 9, !dbg !85
  %ty_i32 = load i64, ptr %field8, align 8, !dbg !85
  %call9 = call i64 @List.push(i64 %params5, i64 %ty_i32), !dbg !85
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !11
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !87
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !87
  %ty_void = load i64, ptr %field12, align 8, !dbg !87
  %params13 = load i64, ptr %params, align 8, !dbg !87, !tbaa !11
  %call14 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params13, i64 0), !dbg !87
  %ty = alloca i64, align 8, !dbg !87
  store i64 %call14, ptr %ty, align 8, !dbg !87
    #dbg_declare(ptr %ty, !79, !DIExpression(), !88)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !89, !tbaa !11
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !89
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !89
  %module18 = load i64, ptr %field17, align 8, !dbg !89
  %call19 = call i64 @LLVMAddFunction(i64 %module18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call14), !dbg !89
  ret i64 %call19, !dbg !89
}

define internal i64 @__cwm_emit_worker_main(i64 %0, i64 %1) !dbg !90 {
entry:
  %ctx = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %ctx, align 8, !dbg !89
  %mid = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %mid, align 8, !dbg !89
  %call = call i64 @isolated_fn_count_total(), !dbg !163
  %total_fns = alloca i64, align 8, !dbg !163
  store i64 %call, ptr %total_fns, align 8, !dbg !163
    #dbg_declare(ptr %total_fns, !92, !DIExpression(), !164)
  %mod_fn_indices = alloca i64, align 8, !dbg !165
  %call1 = call i64 @List.new(), !dbg !165
  store i64 %call1, ptr %mod_fn_indices, align 8, !dbg !165, !tbaa !11
    #dbg_declare(ptr %mod_fn_indices, !93, !DIExpression(), !166)
  %fi = alloca i64, align 8, !dbg !167
  store i64 0, ptr %fi, align 8, !dbg !167, !tbaa !11
    #dbg_declare(ptr %fi, !94, !DIExpression(), !168)
  br label %while.cond, !dbg !169

while.cond:                                       ; preds = %merge, %entry
  %fi2 = load i64, ptr %fi, align 8, !dbg !169, !tbaa !11
  %lt = icmp slt i64 %fi2, %call, !dbg !169
  %lt.i64 = zext i1 %lt to i64, !dbg !169
  %cond = trunc i64 %lt.i64 to i1, !dbg !169
  br i1 %cond, label %while.body, label %while.end, !dbg !169

while.body:                                       ; preds = %while.cond
  %fi3 = load i64, ptr %fi, align 8, !dbg !169, !tbaa !11
  %call4 = call i64 @isolated_fn_module_id_at(i64 %fi3), !dbg !169
  %mid5 = load i64, ptr %mid, align 8, !dbg !169, !tbaa !11
  %eq = icmp eq i64 %call4, %mid5, !dbg !169
  %eq.i64 = zext i1 %eq to i64, !dbg !169
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !169
  br i1 %cond6, label %then, label %else, !dbg !169

while.end:                                        ; preds = %while.cond
  %mod_fn_indices11 = load i64, ptr %mod_fn_indices, align 8, !dbg !170, !tbaa !11
  %call12 = call i64 @List.len(i64 %mod_fn_indices11), !dbg !170
  %fn_count = alloca i64, align 8, !dbg !170
  store i64 %call12, ptr %fn_count, align 8, !dbg !170
    #dbg_declare(ptr %fn_count, !95, !DIExpression(), !171)
  %eq13 = icmp eq i64 %call12, 0, !dbg !170
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !170
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !170
  br i1 %cond15, label %then16, label %else17, !dbg !170

then:                                             ; preds = %while.body
  %mod_fn_indices7 = load i64, ptr %mod_fn_indices, align 8, !dbg !169, !tbaa !11
  %fi8 = load i64, ptr %fi, align 8, !dbg !169, !tbaa !11
  %call9 = call i64 @List.push(i64 %mod_fn_indices7, i64 %fi8), !dbg !169
  br label %merge, !dbg !169

else:                                             ; preds = %while.body
  br label %merge, !dbg !169

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !169
  %fi10 = load i64, ptr %fi, align 8, !dbg !172, !tbaa !11
  %add = add i64 %fi10, 1, !dbg !172
  store i64 %add, ptr %fi, align 8, !dbg !172, !tbaa !11
  br label %while.cond, !dbg !172

then16:                                           ; preds = %while.end
  ret i64 0, !dbg !173

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !173

merge18:                                          ; preds = %else17
  %mid19 = load i64, ptr %mid, align 8, !dbg !174, !tbaa !11
  %call20 = call i64 @digit_str(i64 %mid19), !dbg !174
  %call21 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call20), !dbg !174
  %fn_name = alloca i64, align 8, !dbg !174
  store i64 %call21, ptr %fn_name, align 8, !dbg !174
    #dbg_declare(ptr %fn_name, !96, !DIExpression(), !175)
  %params = alloca i64, align 8, !dbg !176
  %call22 = call i64 @List.new(), !dbg !176
  store i64 %call22, ptr %params, align 8, !dbg !176, !tbaa !11
    #dbg_declare(ptr %params, !97, !DIExpression(), !177)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !178, !tbaa !11
  %s.ptr = inttoptr i64 %ctx23 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !178
  %ty_void = load i64, ptr %field, align 8, !dbg !178
  %params24 = load i64, ptr %params, align 8, !dbg !178, !tbaa !11
  %call25 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params24, i64 0), !dbg !178
  %fn_ty = alloca i64, align 8, !dbg !178
  store i64 %call25, ptr %fn_ty, align 8, !dbg !178
    #dbg_declare(ptr %fn_ty, !98, !DIExpression(), !179)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !180, !tbaa !11
  %s.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !180
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !180
  %module = load i64, ptr %field28, align 8, !dbg !180
  %call29 = call i64 @LLVMAddFunction(i64 %module, i64 %call21, i64 %call25), !dbg !180
  %fn_val = alloca i64, align 8, !dbg !180
  store i64 %call29, ptr %fn_val, align 8, !dbg !180
    #dbg_declare(ptr %fn_val, !99, !DIExpression(), !181)
  %call30 = call i64 @LLVMSetLinkage(i64 %call29, i64 0), !dbg !180
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !182, !tbaa !11
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !182
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !182
  %llvm_ctx = load i64, ptr %field33, align 8, !dbg !182
  %call34 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !182
  %entry_bb = alloca i64, align 8, !dbg !182
  store i64 %call34, ptr %entry_bb, align 8, !dbg !182
    #dbg_declare(ptr %entry_bb, !100, !DIExpression(), !183)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !184, !tbaa !11
  %s.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !184
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !184
  %llvm_ctx38 = load i64, ptr %field37, align 8, !dbg !184
  %call39 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx38, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !184
  %loop_bb = alloca i64, align 8, !dbg !184
  store i64 %call39, ptr %loop_bb, align 8, !dbg !184
    #dbg_declare(ptr %loop_bb, !101, !DIExpression(), !185)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !186, !tbaa !11
  %s.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !186
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !186
  %llvm_ctx43 = load i64, ptr %field42, align 8, !dbg !186
  %call44 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx43, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !186
  %dispatch_bb = alloca i64, align 8, !dbg !186
  store i64 %call44, ptr %dispatch_bb, align 8, !dbg !186
    #dbg_declare(ptr %dispatch_bb, !102, !DIExpression(), !187)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !188, !tbaa !11
  %s.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !188
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !188
  %llvm_ctx48 = load i64, ptr %field47, align 8, !dbg !188
  %call49 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx48, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !188
  %unknown_bb = alloca i64, align 8, !dbg !188
  store i64 %call49, ptr %unknown_bb, align 8, !dbg !188
    #dbg_declare(ptr %unknown_bb, !103, !DIExpression(), !189)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !190, !tbaa !11
  %s.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !190
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !190
  %llvm_ctx53 = load i64, ptr %field52, align 8, !dbg !190
  %call54 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx53, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !190
  %exit_bb = alloca i64, align 8, !dbg !190
  store i64 %call54, ptr %exit_bb, align 8, !dbg !190
    #dbg_declare(ptr %exit_bb, !104, !DIExpression(), !191)
  %fn_bbs = alloca i64, align 8, !dbg !192
  %call55 = call i64 @List.new(), !dbg !192
  store i64 %call55, ptr %fn_bbs, align 8, !dbg !192, !tbaa !11
    #dbg_declare(ptr %fn_bbs, !105, !DIExpression(), !193)
  %bi = alloca i64, align 8, !dbg !194
  store i64 0, ptr %bi, align 8, !dbg !194, !tbaa !11
    #dbg_declare(ptr %bi, !106, !DIExpression(), !195)
  br label %while.cond56, !dbg !196

while.cond56:                                     ; preds = %while.body57, %merge18
  %bi59 = load i64, ptr %bi, align 8, !dbg !196, !tbaa !11
  %lt60 = icmp slt i64 %bi59, %call12, !dbg !196
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !196
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !196
  br i1 %cond62, label %while.body57, label %while.end58, !dbg !196

while.body57:                                     ; preds = %while.cond56
  %bi63 = load i64, ptr %bi, align 8, !dbg !197, !tbaa !11
  %call64 = call i64 @digit_str(i64 %bi63), !dbg !197
  %call65 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call64), !dbg !197
  %bb_name = alloca i64, align 8, !dbg !197
  store i64 %call65, ptr %bb_name, align 8, !dbg !197
    #dbg_declare(ptr %bb_name, !107, !DIExpression(), !198)
  %fn_bbs66 = load i64, ptr %fn_bbs, align 8, !dbg !197, !tbaa !11
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !11
  %s.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !197
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !197
  %llvm_ctx70 = load i64, ptr %field69, align 8, !dbg !197
  %call71 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx70, i64 %call29, i64 %call65), !dbg !197
  %call72 = call i64 @List.push(i64 %fn_bbs66, i64 %call71), !dbg !197
  %bi73 = load i64, ptr %bi, align 8, !dbg !199, !tbaa !11
  %add74 = add i64 %bi73, 1, !dbg !199
  store i64 %add74, ptr %bi, align 8, !dbg !199, !tbaa !11
  br label %while.cond56, !dbg !199

while.end58:                                      ; preds = %while.cond56
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !200, !tbaa !11
  %call76 = call i64 @__cwm_get_i64_fn(i64 %ctx75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !200
  %recv_fn = alloca i64, align 8, !dbg !200
  store i64 %call76, ptr %recv_fn, align 8, !dbg !200
    #dbg_declare(ptr %recv_fn, !108, !DIExpression(), !201)
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !202, !tbaa !11
  %call78 = call i64 @__cwm_get_i64_fn(i64 %ctx77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !202
  %wait_fn = alloca i64, align 8, !dbg !202
  store i64 %call78, ptr %wait_fn, align 8, !dbg !202
    #dbg_declare(ptr %wait_fn, !109, !DIExpression(), !203)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !204, !tbaa !11
  %call80 = call i64 @__cwm_get_i64_i64_fn(i64 %ctx79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !204
  %read_fid_fn = alloca i64, align 8, !dbg !204
  store i64 %call80, ptr %read_fid_fn, align 8, !dbg !204
    #dbg_declare(ptr %read_fid_fn, !110, !DIExpression(), !205)
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !206, !tbaa !11
  %call82 = call i64 @__cwm_get_i64_i64_i64_fn(i64 %ctx81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !206
  %read_arg_fn = alloca i64, align 8, !dbg !206
  store i64 %call82, ptr %read_arg_fn, align 8, !dbg !206
    #dbg_declare(ptr %read_arg_fn, !111, !DIExpression(), !207)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !208, !tbaa !11
  %call84 = call i64 @__cwm_get_void_3i64_fn(i64 %ctx83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !208
  %write_reply_fn = alloca i64, align 8, !dbg !208
  store i64 %call84, ptr %write_reply_fn, align 8, !dbg !208
    #dbg_declare(ptr %write_reply_fn, !112, !DIExpression(), !209)
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !210, !tbaa !11
  %call86 = call i64 @__cwm_get_void_fn(i64 %ctx85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !210
  %signal_fn = alloca i64, align 8, !dbg !210
  store i64 %call86, ptr %signal_fn, align 8, !dbg !210
    #dbg_declare(ptr %signal_fn, !113, !DIExpression(), !211)
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !212, !tbaa !11
  %call88 = call i64 @__cwm_get_exit_fn(i64 %ctx87), !dbg !212
  %exit_fn = alloca i64, align 8, !dbg !212
  store i64 %call88, ptr %exit_fn, align 8, !dbg !212
    #dbg_declare(ptr %exit_fn, !114, !DIExpression(), !213)
  %no_params = alloca i64, align 8, !dbg !214
  %call89 = call i64 @List.new(), !dbg !214
  store i64 %call89, ptr %no_params, align 8, !dbg !214, !tbaa !11
    #dbg_declare(ptr %no_params, !115, !DIExpression(), !215)
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !216, !tbaa !11
  %s.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !216
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 5, !dbg !216
  %ty_void93 = load i64, ptr %field92, align 8, !dbg !216
  %no_params94 = load i64, ptr %no_params, align 8, !dbg !216, !tbaa !11
  %call95 = call i64 @vela_make_fn_type_typed(i64 %ty_void93, i64 %no_params94, i64 0), !dbg !216
  %void_void_ty = alloca i64, align 8, !dbg !216
  store i64 %call95, ptr %void_void_ty, align 8, !dbg !216
    #dbg_declare(ptr %void_void_ty, !116, !DIExpression(), !217)
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !218, !tbaa !11
  %s.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !218
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 10, !dbg !218
  %ty_i64 = load i64, ptr %field98, align 8, !dbg !218
  %no_params99 = load i64, ptr %no_params, align 8, !dbg !218, !tbaa !11
  %call100 = call i64 @vela_make_fn_type_typed(i64 %ty_i64, i64 %no_params99, i64 0), !dbg !218
  %i64_void_ty = alloca i64, align 8, !dbg !218
  store i64 %call100, ptr %i64_void_ty, align 8, !dbg !218
    #dbg_declare(ptr %i64_void_ty, !117, !DIExpression(), !219)
  %one_i64_p = alloca i64, align 8, !dbg !220
  %call101 = call i64 @List.new(), !dbg !220
  store i64 %call101, ptr %one_i64_p, align 8, !dbg !220, !tbaa !11
    #dbg_declare(ptr %one_i64_p, !118, !DIExpression(), !221)
  %one_i64_p102 = load i64, ptr %one_i64_p, align 8, !dbg !220, !tbaa !11
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !220, !tbaa !11
  %s.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !220
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 10, !dbg !220
  %ty_i64106 = load i64, ptr %field105, align 8, !dbg !220
  %call107 = call i64 @List.push(i64 %one_i64_p102, i64 %ty_i64106), !dbg !220
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !11
  %s.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !222
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 10, !dbg !222
  %ty_i64111 = load i64, ptr %field110, align 8, !dbg !222
  %one_i64_p112 = load i64, ptr %one_i64_p, align 8, !dbg !222, !tbaa !11
  %call113 = call i64 @vela_make_fn_type_typed(i64 %ty_i64111, i64 %one_i64_p112, i64 0), !dbg !222
  %i64_i64_ty = alloca i64, align 8, !dbg !222
  store i64 %call113, ptr %i64_i64_ty, align 8, !dbg !222
    #dbg_declare(ptr %i64_i64_ty, !119, !DIExpression(), !223)
  %two_i64_p = alloca i64, align 8, !dbg !224
  %call114 = call i64 @List.new(), !dbg !224
  store i64 %call114, ptr %two_i64_p, align 8, !dbg !224, !tbaa !11
    #dbg_declare(ptr %two_i64_p, !120, !DIExpression(), !225)
  %two_i64_p115 = load i64, ptr %two_i64_p, align 8, !dbg !224, !tbaa !11
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !11
  %s.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !224
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 10, !dbg !224
  %ty_i64119 = load i64, ptr %field118, align 8, !dbg !224
  %call120 = call i64 @List.push(i64 %two_i64_p115, i64 %ty_i64119), !dbg !224
  %two_i64_p121 = load i64, ptr %two_i64_p, align 8, !dbg !224, !tbaa !11
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !11
  %s.ptr123 = inttoptr i64 %ctx122 to ptr, !dbg !224
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 10, !dbg !224
  %ty_i64125 = load i64, ptr %field124, align 8, !dbg !224
  %call126 = call i64 @List.push(i64 %two_i64_p121, i64 %ty_i64125), !dbg !224
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !11
  %s.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !226
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 10, !dbg !226
  %ty_i64130 = load i64, ptr %field129, align 8, !dbg !226
  %two_i64_p131 = load i64, ptr %two_i64_p, align 8, !dbg !226, !tbaa !11
  %call132 = call i64 @vela_make_fn_type_typed(i64 %ty_i64130, i64 %two_i64_p131, i64 0), !dbg !226
  %i64_2i64_ty = alloca i64, align 8, !dbg !226
  store i64 %call132, ptr %i64_2i64_ty, align 8, !dbg !226
    #dbg_declare(ptr %i64_2i64_ty, !121, !DIExpression(), !227)
  %three_i64_p = alloca i64, align 8, !dbg !228
  %call133 = call i64 @List.new(), !dbg !228
  store i64 %call133, ptr %three_i64_p, align 8, !dbg !228, !tbaa !11
    #dbg_declare(ptr %three_i64_p, !122, !DIExpression(), !229)
  %three_i64_p134 = load i64, ptr %three_i64_p, align 8, !dbg !228, !tbaa !11
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !11
  %s.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !228
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 10, !dbg !228
  %ty_i64138 = load i64, ptr %field137, align 8, !dbg !228
  %call139 = call i64 @List.push(i64 %three_i64_p134, i64 %ty_i64138), !dbg !228
  %three_i64_p140 = load i64, ptr %three_i64_p, align 8, !dbg !228, !tbaa !11
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !11
  %s.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !228
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 10, !dbg !228
  %ty_i64144 = load i64, ptr %field143, align 8, !dbg !228
  %call145 = call i64 @List.push(i64 %three_i64_p140, i64 %ty_i64144), !dbg !228
  %three_i64_p146 = load i64, ptr %three_i64_p, align 8, !dbg !228, !tbaa !11
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !11
  %s.ptr148 = inttoptr i64 %ctx147 to ptr, !dbg !228
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 10, !dbg !228
  %ty_i64150 = load i64, ptr %field149, align 8, !dbg !228
  %call151 = call i64 @List.push(i64 %three_i64_p146, i64 %ty_i64150), !dbg !228
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !11
  %s.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !230
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 5, !dbg !230
  %ty_void155 = load i64, ptr %field154, align 8, !dbg !230
  %three_i64_p156 = load i64, ptr %three_i64_p, align 8, !dbg !230, !tbaa !11
  %call157 = call i64 @vela_make_fn_type_typed(i64 %ty_void155, i64 %three_i64_p156, i64 0), !dbg !230
  %void_3i64_ty = alloca i64, align 8, !dbg !230
  store i64 %call157, ptr %void_3i64_ty, align 8, !dbg !230
    #dbg_declare(ptr %void_3i64_ty, !123, !DIExpression(), !231)
  %exit_params = alloca i64, align 8, !dbg !232
  %call158 = call i64 @List.new(), !dbg !232
  store i64 %call158, ptr %exit_params, align 8, !dbg !232, !tbaa !11
    #dbg_declare(ptr %exit_params, !124, !DIExpression(), !233)
  %exit_params159 = load i64, ptr %exit_params, align 8, !dbg !232, !tbaa !11
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !11
  %s.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !232
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 9, !dbg !232
  %ty_i32 = load i64, ptr %field162, align 8, !dbg !232
  %call163 = call i64 @List.push(i64 %exit_params159, i64 %ty_i32), !dbg !232
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !11
  %s.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !234
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 5, !dbg !234
  %ty_void167 = load i64, ptr %field166, align 8, !dbg !234
  %exit_params168 = load i64, ptr %exit_params, align 8, !dbg !234, !tbaa !11
  %call169 = call i64 @vela_make_fn_type_typed(i64 %ty_void167, i64 %exit_params168, i64 0), !dbg !234
  %void_i32_ty = alloca i64, align 8, !dbg !234
  store i64 %call169, ptr %void_i32_ty, align 8, !dbg !234
    #dbg_declare(ptr %void_i32_ty, !125, !DIExpression(), !235)
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !11
  %s.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !234
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 2, !dbg !234
  %builder = load i64, ptr %field172, align 8, !dbg !234
  %call173 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call34), !dbg !234
  %recv_args = alloca i64, align 8, !dbg !236
  %call174 = call i64 @List.new(), !dbg !236
  store i64 %call174, ptr %recv_args, align 8, !dbg !236, !tbaa !11
    #dbg_declare(ptr %recv_args, !126, !DIExpression(), !237)
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !11
  %s.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !238
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 2, !dbg !238
  %builder178 = load i64, ptr %field177, align 8, !dbg !238
  %recv_args179 = load i64, ptr %recv_args, align 8, !dbg !238, !tbaa !11
  %call180 = call i64 @vela_build_call(i64 %builder178, i64 %call100, i64 %call76, i64 %recv_args179, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !238
  %shmem = alloca i64, align 8, !dbg !238
  store i64 %call180, ptr %shmem, align 8, !dbg !238
    #dbg_declare(ptr %shmem, !127, !DIExpression(), !239)
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !11
  %s.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !238
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 2, !dbg !238
  %builder184 = load i64, ptr %field183, align 8, !dbg !238
  %call185 = call i64 @LLVMBuildBr(i64 %builder184, i64 %call39), !dbg !238
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !11
  %s.ptr187 = inttoptr i64 %ctx186 to ptr, !dbg !238
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 2, !dbg !238
  %builder189 = load i64, ptr %field188, align 8, !dbg !238
  %call190 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder189, i64 %call39), !dbg !238
  %wait_args = alloca i64, align 8, !dbg !240
  %call191 = call i64 @List.new(), !dbg !240
  store i64 %call191, ptr %wait_args, align 8, !dbg !240, !tbaa !11
    #dbg_declare(ptr %wait_args, !128, !DIExpression(), !241)
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !242, !tbaa !11
  %s.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !242
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 2, !dbg !242
  %builder195 = load i64, ptr %field194, align 8, !dbg !242
  %wait_args196 = load i64, ptr %wait_args, align 8, !dbg !242, !tbaa !11
  %call197 = call i64 @vela_build_call(i64 %builder195, i64 %call100, i64 %call78, i64 %wait_args196, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !242
  %wait_rc = alloca i64, align 8, !dbg !242
  store i64 %call197, ptr %wait_rc, align 8, !dbg !242
    #dbg_declare(ptr %wait_rc, !129, !DIExpression(), !243)
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !244, !tbaa !11
  %s.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !244
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 10, !dbg !244
  %ty_i64201 = load i64, ptr %field200, align 8, !dbg !244
  %call202 = call i64 @LLVMConstInt(i64 %ty_i64201, i64 0, i64 0), !dbg !244
  %zero = alloca i64, align 8, !dbg !244
  store i64 %call202, ptr %zero, align 8, !dbg !244
    #dbg_declare(ptr %zero, !130, !DIExpression(), !245)
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !11
  %s.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !246
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 2, !dbg !246
  %builder206 = load i64, ptr %field205, align 8, !dbg !246
  %call207 = call i64 @LLVMBuildICmp(i64 %builder206, i64 40, i64 %call197, i64 %call202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !246
  %is_eof = alloca i64, align 8, !dbg !246
  store i64 %call207, ptr %is_eof, align 8, !dbg !246
    #dbg_declare(ptr %is_eof, !131, !DIExpression(), !247)
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !11
  %s.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !246
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 2, !dbg !246
  %builder211 = load i64, ptr %field210, align 8, !dbg !246
  %call212 = call i64 @LLVMBuildCondBr(i64 %builder211, i64 %call207, i64 %call54, i64 %call44), !dbg !246
  %ctx213 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !11
  %s.ptr214 = inttoptr i64 %ctx213 to ptr, !dbg !246
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr214, i32 0, i32 2, !dbg !246
  %builder216 = load i64, ptr %field215, align 8, !dbg !246
  %call217 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder216, i64 %call44), !dbg !246
  %fid_args = alloca i64, align 8, !dbg !248
  %call218 = call i64 @List.new(), !dbg !248
  store i64 %call218, ptr %fid_args, align 8, !dbg !248, !tbaa !11
    #dbg_declare(ptr %fid_args, !132, !DIExpression(), !249)
  %fid_args219 = load i64, ptr %fid_args, align 8, !dbg !248, !tbaa !11
  %call220 = call i64 @List.push(i64 %fid_args219, i64 %call180), !dbg !248
  %ctx221 = load i64, ptr %ctx, align 8, !dbg !250, !tbaa !11
  %s.ptr222 = inttoptr i64 %ctx221 to ptr, !dbg !250
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr222, i32 0, i32 2, !dbg !250
  %builder224 = load i64, ptr %field223, align 8, !dbg !250
  %fid_args225 = load i64, ptr %fid_args, align 8, !dbg !250, !tbaa !11
  %call226 = call i64 @vela_build_call(i64 %builder224, i64 %call113, i64 %call80, i64 %fid_args225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !250
  %fn_id = alloca i64, align 8, !dbg !250
  store i64 %call226, ptr %fn_id, align 8, !dbg !250
    #dbg_declare(ptr %fn_id, !133, !DIExpression(), !251)
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !252, !tbaa !11
  %s.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !252
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr228, i32 0, i32 2, !dbg !252
  %builder230 = load i64, ptr %field229, align 8, !dbg !252
  %call231 = call i64 @LLVMBuildSwitch(i64 %builder230, i64 %call226, i64 %call49, i64 %call12), !dbg !252
  %sw = alloca i64, align 8, !dbg !252
  store i64 %call231, ptr %sw, align 8, !dbg !252
    #dbg_declare(ptr %sw, !134, !DIExpression(), !253)
  %ci = alloca i64, align 8, !dbg !254
  store i64 0, ptr %ci, align 8, !dbg !254, !tbaa !11
    #dbg_declare(ptr %ci, !135, !DIExpression(), !255)
  br label %while.cond232, !dbg !256

while.cond232:                                    ; preds = %while.body233, %while.end58
  %ci235 = load i64, ptr %ci, align 8, !dbg !256, !tbaa !11
  %lt236 = icmp slt i64 %ci235, %call12, !dbg !256
  %lt.i64237 = zext i1 %lt236 to i64, !dbg !256
  %cond238 = trunc i64 %lt.i64237 to i1, !dbg !256
  br i1 %cond238, label %while.body233, label %while.end234, !dbg !256

while.body233:                                    ; preds = %while.cond232
  %mod_fn_indices239 = load i64, ptr %mod_fn_indices, align 8, !dbg !257, !tbaa !11
  %ci240 = load i64, ptr %ci, align 8, !dbg !257, !tbaa !11
  %idx = call i64 @List.__index(i64 %mod_fn_indices239, i64 %ci240), !dbg !257
  %global_idx = alloca i64, align 8, !dbg !257
  store i64 %idx, ptr %global_idx, align 8, !dbg !257
    #dbg_declare(ptr %global_idx, !136, !DIExpression(), !258)
  %call241 = call i64 @isolated_fn_id_at(i64 %idx), !dbg !259
  %fid_val = alloca i64, align 8, !dbg !259
  store i64 %call241, ptr %fid_val, align 8, !dbg !259
    #dbg_declare(ptr %fid_val, !137, !DIExpression(), !260)
  %ctx242 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !11
  %s.ptr243 = inttoptr i64 %ctx242 to ptr, !dbg !261
  %field244 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr243, i32 0, i32 10, !dbg !261
  %ty_i64245 = load i64, ptr %field244, align 8, !dbg !261
  %call246 = call i64 @LLVMConstInt(i64 %ty_i64245, i64 %call241, i64 0), !dbg !261
  %case_val = alloca i64, align 8, !dbg !261
  store i64 %call246, ptr %case_val, align 8, !dbg !261
    #dbg_declare(ptr %case_val, !138, !DIExpression(), !262)
  %fn_bbs247 = load i64, ptr %fn_bbs, align 8, !dbg !261, !tbaa !11
  %ci248 = load i64, ptr %ci, align 8, !dbg !261, !tbaa !11
  %idx249 = call i64 @List.__index(i64 %fn_bbs247, i64 %ci248), !dbg !261
  %call250 = call i64 @LLVMAddCase(i64 %call231, i64 %call246, i64 %idx249), !dbg !261
  %ci251 = load i64, ptr %ci, align 8, !dbg !263, !tbaa !11
  %add252 = add i64 %ci251, 1, !dbg !263
  store i64 %add252, ptr %ci, align 8, !dbg !263, !tbaa !11
  br label %while.cond232, !dbg !263

while.end234:                                     ; preds = %while.cond232
  %di = alloca i64, align 8, !dbg !264
  store i64 0, ptr %di, align 8, !dbg !264, !tbaa !11
    #dbg_declare(ptr %di, !139, !DIExpression(), !265)
  br label %while.cond253, !dbg !266

while.cond253:                                    ; preds = %merge398, %while.end234
  %di256 = load i64, ptr %di, align 8, !dbg !266, !tbaa !11
  %lt257 = icmp slt i64 %di256, %call12, !dbg !266
  %lt.i64258 = zext i1 %lt257 to i64, !dbg !266
  %cond259 = trunc i64 %lt.i64258 to i1, !dbg !266
  br i1 %cond259, label %while.body254, label %while.end255, !dbg !266

while.body254:                                    ; preds = %while.cond253
  %ctx260 = load i64, ptr %ctx, align 8, !dbg !266, !tbaa !11
  %s.ptr261 = inttoptr i64 %ctx260 to ptr, !dbg !266
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 2, !dbg !266
  %builder263 = load i64, ptr %field262, align 8, !dbg !266
  %fn_bbs264 = load i64, ptr %fn_bbs, align 8, !dbg !266, !tbaa !11
  %di265 = load i64, ptr %di, align 8, !dbg !266, !tbaa !11
  %idx266 = call i64 @List.__index(i64 %fn_bbs264, i64 %di265), !dbg !266
  %call267 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder263, i64 %idx266), !dbg !266
  %mod_fn_indices268 = load i64, ptr %mod_fn_indices, align 8, !dbg !267, !tbaa !11
  %di269 = load i64, ptr %di, align 8, !dbg !267, !tbaa !11
  %idx270 = call i64 @List.__index(i64 %mod_fn_indices268, i64 %di269), !dbg !267
  %global_idx271 = alloca i64, align 8, !dbg !267
  store i64 %idx270, ptr %global_idx271, align 8, !dbg !267
    #dbg_declare(ptr %global_idx271, !140, !DIExpression(), !268)
  %call272 = call i64 @isolated_fn_name_at(i64 %idx270), !dbg !269
  %c_name = alloca i64, align 8, !dbg !269
  store i64 %call272, ptr %c_name, align 8, !dbg !269
    #dbg_declare(ptr %c_name, !141, !DIExpression(), !270)
  %call273 = call i64 @isolated_fn_argc_at(i64 %idx270), !dbg !271
  %argc = alloca i64, align 8, !dbg !271
  store i64 %call273, ptr %argc, align 8, !dbg !271
    #dbg_declare(ptr %argc, !142, !DIExpression(), !272)
  %call274 = call i64 @isolated_fn_has_ret_at(i64 %idx270), !dbg !273
  %has_ret = alloca i64, align 8, !dbg !273
  store i64 %call274, ptr %has_ret, align 8, !dbg !273
    #dbg_declare(ptr %has_ret, !143, !DIExpression(), !274)
  %arg_vals = alloca i64, align 8, !dbg !275
  %call275 = call i64 @List.new(), !dbg !275
  store i64 %call275, ptr %arg_vals, align 8, !dbg !275, !tbaa !11
    #dbg_declare(ptr %arg_vals, !144, !DIExpression(), !276)
  %ai = alloca i64, align 8, !dbg !277
  store i64 0, ptr %ai, align 8, !dbg !277, !tbaa !11
    #dbg_declare(ptr %ai, !145, !DIExpression(), !278)
  br label %while.cond276, !dbg !279

while.end255:                                     ; preds = %while.cond253
  %ctx447 = load i64, ptr %ctx, align 8, !dbg !280, !tbaa !11
  %s.ptr448 = inttoptr i64 %ctx447 to ptr, !dbg !280
  %field449 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr448, i32 0, i32 2, !dbg !280
  %builder450 = load i64, ptr %field449, align 8, !dbg !280
  %call451 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder450, i64 %call49), !dbg !280
  %unk_wr_args = alloca i64, align 8, !dbg !281
  %call452 = call i64 @List.new(), !dbg !281
  store i64 %call452, ptr %unk_wr_args, align 8, !dbg !281, !tbaa !11
    #dbg_declare(ptr %unk_wr_args, !160, !DIExpression(), !282)
  %unk_wr_args453 = load i64, ptr %unk_wr_args, align 8, !dbg !281, !tbaa !11
  %call454 = call i64 @List.push(i64 %unk_wr_args453, i64 %call180), !dbg !281
  %unk_wr_args455 = load i64, ptr %unk_wr_args, align 8, !dbg !281, !tbaa !11
  %ctx456 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !11
  %s.ptr457 = inttoptr i64 %ctx456 to ptr, !dbg !281
  %field458 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr457, i32 0, i32 10, !dbg !281
  %ty_i64459 = load i64, ptr %field458, align 8, !dbg !281
  %call460 = call i64 @LLVMConstInt(i64 %ty_i64459, i64 0, i64 0), !dbg !281
  %call461 = call i64 @List.push(i64 %unk_wr_args455, i64 %call460), !dbg !281
  %unk_wr_args462 = load i64, ptr %unk_wr_args, align 8, !dbg !281, !tbaa !11
  %ctx463 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !11
  %s.ptr464 = inttoptr i64 %ctx463 to ptr, !dbg !281
  %field465 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr464, i32 0, i32 10, !dbg !281
  %ty_i64466 = load i64, ptr %field465, align 8, !dbg !281
  %call467 = call i64 @LLVMConstInt(i64 %ty_i64466, i64 1, i64 0), !dbg !281
  %call468 = call i64 @List.push(i64 %unk_wr_args462, i64 %call467), !dbg !281
  %ctx469 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !11
  %s.ptr470 = inttoptr i64 %ctx469 to ptr, !dbg !281
  %field471 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr470, i32 0, i32 2, !dbg !281
  %builder472 = load i64, ptr %field471, align 8, !dbg !281
  %unk_wr_args473 = load i64, ptr %unk_wr_args, align 8, !dbg !281, !tbaa !11
  %call474 = call i64 @vela_build_call(i64 %builder472, i64 %call157, i64 %call84, i64 %unk_wr_args473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !281
  %unk_sig_args = alloca i64, align 8, !dbg !283
  %call475 = call i64 @List.new(), !dbg !283
  store i64 %call475, ptr %unk_sig_args, align 8, !dbg !283, !tbaa !11
    #dbg_declare(ptr %unk_sig_args, !161, !DIExpression(), !284)
  %ctx476 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !11
  %s.ptr477 = inttoptr i64 %ctx476 to ptr, !dbg !283
  %field478 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr477, i32 0, i32 2, !dbg !283
  %builder479 = load i64, ptr %field478, align 8, !dbg !283
  %unk_sig_args480 = load i64, ptr %unk_sig_args, align 8, !dbg !283, !tbaa !11
  %call481 = call i64 @vela_build_call(i64 %builder479, i64 %call95, i64 %call86, i64 %unk_sig_args480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !283
  %ctx482 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !11
  %s.ptr483 = inttoptr i64 %ctx482 to ptr, !dbg !283
  %field484 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr483, i32 0, i32 2, !dbg !283
  %builder485 = load i64, ptr %field484, align 8, !dbg !283
  %call486 = call i64 @LLVMBuildBr(i64 %builder485, i64 %call39), !dbg !283
  %ctx487 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !11
  %s.ptr488 = inttoptr i64 %ctx487 to ptr, !dbg !283
  %field489 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr488, i32 0, i32 2, !dbg !283
  %builder490 = load i64, ptr %field489, align 8, !dbg !283
  %call491 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder490, i64 %call54), !dbg !283
  %exit_args = alloca i64, align 8, !dbg !285
  %call492 = call i64 @List.new(), !dbg !285
  store i64 %call492, ptr %exit_args, align 8, !dbg !285, !tbaa !11
    #dbg_declare(ptr %exit_args, !162, !DIExpression(), !286)
  %exit_args493 = load i64, ptr %exit_args, align 8, !dbg !285, !tbaa !11
  %ctx494 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !11
  %s.ptr495 = inttoptr i64 %ctx494 to ptr, !dbg !285
  %field496 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr495, i32 0, i32 9, !dbg !285
  %ty_i32497 = load i64, ptr %field496, align 8, !dbg !285
  %call498 = call i64 @LLVMConstInt(i64 %ty_i32497, i64 0, i64 0), !dbg !285
  %call499 = call i64 @List.push(i64 %exit_args493, i64 %call498), !dbg !285
  %ctx500 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !11
  %s.ptr501 = inttoptr i64 %ctx500 to ptr, !dbg !285
  %field502 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr501, i32 0, i32 2, !dbg !285
  %builder503 = load i64, ptr %field502, align 8, !dbg !285
  %exit_args504 = load i64, ptr %exit_args, align 8, !dbg !285, !tbaa !11
  %call505 = call i64 @vela_build_call(i64 %builder503, i64 %call169, i64 %call88, i64 %exit_args504, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !285
  %ctx506 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !11
  %s.ptr507 = inttoptr i64 %ctx506 to ptr, !dbg !285
  %field508 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr507, i32 0, i32 2, !dbg !285
  %builder509 = load i64, ptr %field508, align 8, !dbg !285
  %call510 = call i64 @LLVMBuildRetVoid(i64 %builder509), !dbg !285
  ret i64 %call510, !dbg !285

while.cond276:                                    ; preds = %while.body277, %while.body254
  %ai279 = load i64, ptr %ai, align 8, !dbg !279, !tbaa !11
  %lt280 = icmp slt i64 %ai279, %call273, !dbg !279
  %lt.i64281 = zext i1 %lt280 to i64, !dbg !279
  %cond282 = trunc i64 %lt.i64281 to i1, !dbg !279
  br i1 %cond282, label %while.body277, label %while.end278, !dbg !279

while.body277:                                    ; preds = %while.cond276
  %ra_args = alloca i64, align 8, !dbg !287
  %call283 = call i64 @List.new(), !dbg !287
  store i64 %call283, ptr %ra_args, align 8, !dbg !287, !tbaa !11
    #dbg_declare(ptr %ra_args, !146, !DIExpression(), !288)
  %ra_args284 = load i64, ptr %ra_args, align 8, !dbg !287, !tbaa !11
  %call285 = call i64 @List.push(i64 %ra_args284, i64 %call180), !dbg !287
  %ra_args286 = load i64, ptr %ra_args, align 8, !dbg !287, !tbaa !11
  %ctx287 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !11
  %s.ptr288 = inttoptr i64 %ctx287 to ptr, !dbg !287
  %field289 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr288, i32 0, i32 10, !dbg !287
  %ty_i64290 = load i64, ptr %field289, align 8, !dbg !287
  %ai291 = load i64, ptr %ai, align 8, !dbg !287, !tbaa !11
  %call292 = call i64 @LLVMConstInt(i64 %ty_i64290, i64 %ai291, i64 0), !dbg !287
  %call293 = call i64 @List.push(i64 %ra_args286, i64 %call292), !dbg !287
  %ctx294 = load i64, ptr %ctx, align 8, !dbg !289, !tbaa !11
  %s.ptr295 = inttoptr i64 %ctx294 to ptr, !dbg !289
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr295, i32 0, i32 2, !dbg !289
  %builder297 = load i64, ptr %field296, align 8, !dbg !289
  %ra_args298 = load i64, ptr %ra_args, align 8, !dbg !289, !tbaa !11
  %call299 = call i64 @vela_build_call(i64 %builder297, i64 %call132, i64 %call82, i64 %ra_args298, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !289
  %av = alloca i64, align 8, !dbg !289
  store i64 %call299, ptr %av, align 8, !dbg !289
    #dbg_declare(ptr %av, !147, !DIExpression(), !290)
  %arg_vals300 = load i64, ptr %arg_vals, align 8, !dbg !289, !tbaa !11
  %call301 = call i64 @List.push(i64 %arg_vals300, i64 %call299), !dbg !289
  %ai302 = load i64, ptr %ai, align 8, !dbg !291, !tbaa !11
  %add303 = add i64 %ai302, 1, !dbg !291
  store i64 %add303, ptr %ai, align 8, !dbg !291, !tbaa !11
  br label %while.cond276, !dbg !291

while.end278:                                     ; preds = %while.cond276
  %c_fn = alloca i64, align 8, !dbg !292
  %ctx304 = load i64, ptr %ctx, align 8, !dbg !292, !tbaa !11
  %s.ptr305 = inttoptr i64 %ctx304 to ptr, !dbg !292
  %field306 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr305, i32 0, i32 1, !dbg !292
  %module307 = load i64, ptr %field306, align 8, !dbg !292
  %call308 = call i64 @LLVMGetNamedFunction(i64 %module307, i64 %call272), !dbg !292
  store i64 %call308, ptr %c_fn, align 8, !dbg !292, !tbaa !11
    #dbg_declare(ptr %c_fn, !148, !DIExpression(), !293)
  %c_fn309 = load i64, ptr %c_fn, align 8, !dbg !292, !tbaa !11
  %eq310 = icmp eq i64 %c_fn309, 0, !dbg !292
  %eq.i64311 = zext i1 %eq310 to i64, !dbg !292
  %cond312 = trunc i64 %eq.i64311 to i1, !dbg !292
  br i1 %cond312, label %then313, label %else314, !dbg !292

then313:                                          ; preds = %while.end278
  %c_params = alloca i64, align 8, !dbg !294
  %call316 = call i64 @List.new(), !dbg !294
  store i64 %call316, ptr %c_params, align 8, !dbg !294, !tbaa !11
    #dbg_declare(ptr %c_params, !149, !DIExpression(), !295)
  %cp = alloca i64, align 8, !dbg !296
  store i64 0, ptr %cp, align 8, !dbg !296, !tbaa !11
    #dbg_declare(ptr %cp, !150, !DIExpression(), !297)
  br label %while.cond317, !dbg !298

else314:                                          ; preds = %while.end278
  br label %merge315, !dbg !299

merge315:                                         ; preds = %else314, %merge341
  %ifval355 = phi i64 [ %call354, %merge341 ], [ 0, %else314 ], !dbg !299
  %call_params = alloca i64, align 8, !dbg !300
  %call356 = call i64 @List.new(), !dbg !300
  store i64 %call356, ptr %call_params, align 8, !dbg !300, !tbaa !11
    #dbg_declare(ptr %call_params, !153, !DIExpression(), !301)
  %cpi = alloca i64, align 8, !dbg !302
  store i64 0, ptr %cpi, align 8, !dbg !302, !tbaa !11
    #dbg_declare(ptr %cpi, !154, !DIExpression(), !303)
  br label %while.cond357, !dbg !304

while.cond317:                                    ; preds = %while.body318, %then313
  %cp320 = load i64, ptr %cp, align 8, !dbg !298, !tbaa !11
  %lt321 = icmp slt i64 %cp320, %call273, !dbg !298
  %lt.i64322 = zext i1 %lt321 to i64, !dbg !298
  %cond323 = trunc i64 %lt.i64322 to i1, !dbg !298
  br i1 %cond323, label %while.body318, label %while.end319, !dbg !298

while.body318:                                    ; preds = %while.cond317
  %c_params324 = load i64, ptr %c_params, align 8, !dbg !298, !tbaa !11
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !298, !tbaa !11
  %s.ptr326 = inttoptr i64 %ctx325 to ptr, !dbg !298
  %field327 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr326, i32 0, i32 10, !dbg !298
  %ty_i64328 = load i64, ptr %field327, align 8, !dbg !298
  %call329 = call i64 @List.push(i64 %c_params324, i64 %ty_i64328), !dbg !298
  %cp330 = load i64, ptr %cp, align 8, !dbg !305, !tbaa !11
  %add331 = add i64 %cp330, 1, !dbg !305
  store i64 %add331, ptr %cp, align 8, !dbg !305, !tbaa !11
  br label %while.cond317, !dbg !305

while.end319:                                     ; preds = %while.cond317
  %c_ret_ty = alloca i64, align 8, !dbg !306
  %ctx332 = load i64, ptr %ctx, align 8, !dbg !306, !tbaa !11
  %s.ptr333 = inttoptr i64 %ctx332 to ptr, !dbg !306
  %field334 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr333, i32 0, i32 10, !dbg !306
  %ty_i64335 = load i64, ptr %field334, align 8, !dbg !306
  store i64 %ty_i64335, ptr %c_ret_ty, align 8, !dbg !306, !tbaa !11
    #dbg_declare(ptr %c_ret_ty, !151, !DIExpression(), !307)
  %eq336 = icmp eq i64 %call274, 0, !dbg !306
  %eq.i64337 = zext i1 %eq336 to i64, !dbg !306
  %cond338 = trunc i64 %eq.i64337 to i1, !dbg !306
  br i1 %cond338, label %then339, label %else340, !dbg !306

then339:                                          ; preds = %while.end319
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !11
  %s.ptr343 = inttoptr i64 %ctx342 to ptr, !dbg !308
  %field344 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr343, i32 0, i32 5, !dbg !308
  %ty_void345 = load i64, ptr %field344, align 8, !dbg !308
  store i64 %ty_void345, ptr %c_ret_ty, align 8, !dbg !308, !tbaa !11
  br label %merge341, !dbg !308

else340:                                          ; preds = %while.end319
  br label %merge341, !dbg !308

merge341:                                         ; preds = %else340, %then339
  %ifval346 = phi i64 [ %ty_void345, %then339 ], [ 0, %else340 ], !dbg !308
  %c_ret_ty347 = load i64, ptr %c_ret_ty, align 8, !dbg !309, !tbaa !11
  %c_params348 = load i64, ptr %c_params, align 8, !dbg !309, !tbaa !11
  %call349 = call i64 @vela_make_fn_type_typed(i64 %c_ret_ty347, i64 %c_params348, i64 0), !dbg !309
  %c_fn_ty = alloca i64, align 8, !dbg !309
  store i64 %call349, ptr %c_fn_ty, align 8, !dbg !309
    #dbg_declare(ptr %c_fn_ty, !152, !DIExpression(), !310)
  %ctx350 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !11
  %s.ptr351 = inttoptr i64 %ctx350 to ptr, !dbg !299
  %field352 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr351, i32 0, i32 1, !dbg !299
  %module353 = load i64, ptr %field352, align 8, !dbg !299
  %call354 = call i64 @LLVMAddFunction(i64 %module353, i64 %call272, i64 %call349), !dbg !299
  store i64 %call354, ptr %c_fn, align 8, !dbg !299, !tbaa !11
  br label %merge315, !dbg !299

while.cond357:                                    ; preds = %while.body358, %merge315
  %cpi360 = load i64, ptr %cpi, align 8, !dbg !304, !tbaa !11
  %lt361 = icmp slt i64 %cpi360, %call273, !dbg !304
  %lt.i64362 = zext i1 %lt361 to i64, !dbg !304
  %cond363 = trunc i64 %lt.i64362 to i1, !dbg !304
  br i1 %cond363, label %while.body358, label %while.end359, !dbg !304

while.body358:                                    ; preds = %while.cond357
  %call_params364 = load i64, ptr %call_params, align 8, !dbg !304, !tbaa !11
  %ctx365 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !11
  %s.ptr366 = inttoptr i64 %ctx365 to ptr, !dbg !304
  %field367 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr366, i32 0, i32 10, !dbg !304
  %ty_i64368 = load i64, ptr %field367, align 8, !dbg !304
  %call369 = call i64 @List.push(i64 %call_params364, i64 %ty_i64368), !dbg !304
  %cpi370 = load i64, ptr %cpi, align 8, !dbg !311, !tbaa !11
  %add371 = add i64 %cpi370, 1, !dbg !311
  store i64 %add371, ptr %cpi, align 8, !dbg !311, !tbaa !11
  br label %while.cond357, !dbg !311

while.end359:                                     ; preds = %while.cond357
  %call_ret = alloca i64, align 8, !dbg !312
  %ctx372 = load i64, ptr %ctx, align 8, !dbg !312, !tbaa !11
  %s.ptr373 = inttoptr i64 %ctx372 to ptr, !dbg !312
  %field374 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr373, i32 0, i32 10, !dbg !312
  %ty_i64375 = load i64, ptr %field374, align 8, !dbg !312
  store i64 %ty_i64375, ptr %call_ret, align 8, !dbg !312, !tbaa !11
    #dbg_declare(ptr %call_ret, !155, !DIExpression(), !313)
  %eq376 = icmp eq i64 %call274, 0, !dbg !312
  %eq.i64377 = zext i1 %eq376 to i64, !dbg !312
  %cond378 = trunc i64 %eq.i64377 to i1, !dbg !312
  br i1 %cond378, label %then379, label %else380, !dbg !312

then379:                                          ; preds = %while.end359
  %ctx382 = load i64, ptr %ctx, align 8, !dbg !314, !tbaa !11
  %s.ptr383 = inttoptr i64 %ctx382 to ptr, !dbg !314
  %field384 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr383, i32 0, i32 5, !dbg !314
  %ty_void385 = load i64, ptr %field384, align 8, !dbg !314
  store i64 %ty_void385, ptr %call_ret, align 8, !dbg !314, !tbaa !11
  br label %merge381, !dbg !314

else380:                                          ; preds = %while.end359
  br label %merge381, !dbg !314

merge381:                                         ; preds = %else380, %then379
  %ifval386 = phi i64 [ %ty_void385, %then379 ], [ 0, %else380 ], !dbg !314
  %call_ret387 = load i64, ptr %call_ret, align 8, !dbg !315, !tbaa !11
  %call_params388 = load i64, ptr %call_params, align 8, !dbg !315, !tbaa !11
  %call389 = call i64 @vela_make_fn_type_typed(i64 %call_ret387, i64 %call_params388, i64 0), !dbg !315
  %call_ty = alloca i64, align 8, !dbg !315
  store i64 %call389, ptr %call_ty, align 8, !dbg !315
    #dbg_declare(ptr %call_ty, !156, !DIExpression(), !316)
  %ret_val = alloca i64, align 8, !dbg !317
  %ctx390 = load i64, ptr %ctx, align 8, !dbg !317, !tbaa !11
  %s.ptr391 = inttoptr i64 %ctx390 to ptr, !dbg !317
  %field392 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr391, i32 0, i32 10, !dbg !317
  %ty_i64393 = load i64, ptr %field392, align 8, !dbg !317
  %call394 = call i64 @LLVMConstInt(i64 %ty_i64393, i64 0, i64 0), !dbg !317
  store i64 %call394, ptr %ret_val, align 8, !dbg !317, !tbaa !11
    #dbg_declare(ptr %ret_val, !157, !DIExpression(), !318)
  %ne = icmp ne i64 %call274, 0, !dbg !317
  %ne.i64 = zext i1 %ne to i64, !dbg !317
  %cond395 = trunc i64 %ne.i64 to i1, !dbg !317
  br i1 %cond395, label %then396, label %else397, !dbg !317

then396:                                          ; preds = %merge381
  %ctx399 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !11
  %s.ptr400 = inttoptr i64 %ctx399 to ptr, !dbg !319
  %field401 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr400, i32 0, i32 2, !dbg !319
  %builder402 = load i64, ptr %field401, align 8, !dbg !319
  %c_fn403 = load i64, ptr %c_fn, align 8, !dbg !319, !tbaa !11
  %arg_vals404 = load i64, ptr %arg_vals, align 8, !dbg !319, !tbaa !11
  %call405 = call i64 @vela_build_call(i64 %builder402, i64 %call389, i64 %c_fn403, i64 %arg_vals404, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !319
  store i64 %call405, ptr %ret_val, align 8, !dbg !319, !tbaa !11
  br label %merge398, !dbg !319

else397:                                          ; preds = %merge381
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !11
  %s.ptr407 = inttoptr i64 %ctx406 to ptr, !dbg !319
  %field408 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr407, i32 0, i32 2, !dbg !319
  %builder409 = load i64, ptr %field408, align 8, !dbg !319
  %c_fn410 = load i64, ptr %c_fn, align 8, !dbg !319, !tbaa !11
  %arg_vals411 = load i64, ptr %arg_vals, align 8, !dbg !319, !tbaa !11
  %call412 = call i64 @vela_build_call(i64 %builder409, i64 %call389, i64 %c_fn410, i64 %arg_vals411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !319
  br label %merge398, !dbg !319

merge398:                                         ; preds = %else397, %then396
  %ifval413 = phi i64 [ %call405, %then396 ], [ %call412, %else397 ], !dbg !319
  %wr_args = alloca i64, align 8, !dbg !320
  %call414 = call i64 @List.new(), !dbg !320
  store i64 %call414, ptr %wr_args, align 8, !dbg !320, !tbaa !11
    #dbg_declare(ptr %wr_args, !158, !DIExpression(), !321)
  %wr_args415 = load i64, ptr %wr_args, align 8, !dbg !320, !tbaa !11
  %call416 = call i64 @List.push(i64 %wr_args415, i64 %call180), !dbg !320
  %wr_args417 = load i64, ptr %wr_args, align 8, !dbg !320, !tbaa !11
  %ret_val418 = load i64, ptr %ret_val, align 8, !dbg !320, !tbaa !11
  %call419 = call i64 @List.push(i64 %wr_args417, i64 %ret_val418), !dbg !320
  %wr_args420 = load i64, ptr %wr_args, align 8, !dbg !320, !tbaa !11
  %ctx421 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !11
  %s.ptr422 = inttoptr i64 %ctx421 to ptr, !dbg !320
  %field423 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr422, i32 0, i32 10, !dbg !320
  %ty_i64424 = load i64, ptr %field423, align 8, !dbg !320
  %call425 = call i64 @LLVMConstInt(i64 %ty_i64424, i64 0, i64 0), !dbg !320
  %call426 = call i64 @List.push(i64 %wr_args420, i64 %call425), !dbg !320
  %ctx427 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !11
  %s.ptr428 = inttoptr i64 %ctx427 to ptr, !dbg !320
  %field429 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr428, i32 0, i32 2, !dbg !320
  %builder430 = load i64, ptr %field429, align 8, !dbg !320
  %wr_args431 = load i64, ptr %wr_args, align 8, !dbg !320, !tbaa !11
  %call432 = call i64 @vela_build_call(i64 %builder430, i64 %call157, i64 %call84, i64 %wr_args431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !320
  %sig_args = alloca i64, align 8, !dbg !322
  %call433 = call i64 @List.new(), !dbg !322
  store i64 %call433, ptr %sig_args, align 8, !dbg !322, !tbaa !11
    #dbg_declare(ptr %sig_args, !159, !DIExpression(), !323)
  %ctx434 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !11
  %s.ptr435 = inttoptr i64 %ctx434 to ptr, !dbg !322
  %field436 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr435, i32 0, i32 2, !dbg !322
  %builder437 = load i64, ptr %field436, align 8, !dbg !322
  %sig_args438 = load i64, ptr %sig_args, align 8, !dbg !322, !tbaa !11
  %call439 = call i64 @vela_build_call(i64 %builder437, i64 %call95, i64 %call86, i64 %sig_args438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !322
  %ctx440 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !11
  %s.ptr441 = inttoptr i64 %ctx440 to ptr, !dbg !322
  %field442 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr441, i32 0, i32 2, !dbg !322
  %builder443 = load i64, ptr %field442, align 8, !dbg !322
  %call444 = call i64 @LLVMBuildBr(i64 %builder443, i64 %call39), !dbg !322
  %di445 = load i64, ptr %di, align 8, !dbg !280, !tbaa !11
  %add446 = add i64 %di445, 1, !dbg !280
  store i64 %add446, ptr %di, align 8, !dbg !280, !tbaa !11
  br label %while.cond253, !dbg !280
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @__cwm_emit_dispatcher(i64 %0, i64 %1) !dbg !324 {
entry:
  %ctx = alloca i64, align 8, !dbg !285
  store i64 %0, ptr %ctx, align 8, !dbg !285
  %n_modules = alloca i64, align 8, !dbg !285
  store i64 %1, ptr %n_modules, align 8, !dbg !285
  %fn_name = alloca i64, align 8, !dbg !344
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !344
    #dbg_declare(ptr %fn_name, !326, !DIExpression(), !345)
  %params = alloca i64, align 8, !dbg !346
  %call = call i64 @List.new(), !dbg !346
  store i64 %call, ptr %params, align 8, !dbg !346, !tbaa !11
    #dbg_declare(ptr %params, !327, !DIExpression(), !347)
  %params1 = load i64, ptr %params, align 8, !dbg !346, !tbaa !11
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !346, !tbaa !11
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !346
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !346
  %ty_i64 = load i64, ptr %field, align 8, !dbg !346
  %call3 = call i64 @List.push(i64 %params1, i64 %ty_i64), !dbg !346
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !348, !tbaa !11
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !348
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 10, !dbg !348
  %ty_i647 = load i64, ptr %field6, align 8, !dbg !348
  %params8 = load i64, ptr %params, align 8, !dbg !348, !tbaa !11
  %call9 = call i64 @vela_make_fn_type_typed(i64 %ty_i647, i64 %params8, i64 0), !dbg !348
  %fn_ty = alloca i64, align 8, !dbg !348
  store i64 %call9, ptr %fn_ty, align 8, !dbg !348
    #dbg_declare(ptr %fn_ty, !328, !DIExpression(), !349)
  %fn_val = alloca i64, align 8, !dbg !350
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !350, !tbaa !11
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !350
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !350
  %module = load i64, ptr %field12, align 8, !dbg !350
  %call13 = call i64 @LLVMGetNamedFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !350
  store i64 %call13, ptr %fn_val, align 8, !dbg !350, !tbaa !11
    #dbg_declare(ptr %fn_val, !329, !DIExpression(), !351)
  %fn_val14 = load i64, ptr %fn_val, align 8, !dbg !350, !tbaa !11
  %eq = icmp eq i64 %fn_val14, 0, !dbg !350
  %eq.i64 = zext i1 %eq to i64, !dbg !350
  %cond = trunc i64 %eq.i64 to i1, !dbg !350
  br i1 %cond, label %then, label %else, !dbg !350

then:                                             ; preds = %entry
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !352, !tbaa !11
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !352
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !352
  %module18 = load i64, ptr %field17, align 8, !dbg !352
  %call19 = call i64 @LLVMAddFunction(i64 %module18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call9), !dbg !352
  store i64 %call19, ptr %fn_val, align 8, !dbg !352, !tbaa !11
  br label %merge, !dbg !352

else:                                             ; preds = %entry
  br label %merge, !dbg !352

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ 0, %else ], !dbg !352
  %fn_val20 = load i64, ptr %fn_val, align 8, !dbg !352, !tbaa !11
  %call21 = call i64 @LLVMSetLinkage(i64 %fn_val20, i64 0), !dbg !352
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !353, !tbaa !11
  %s.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !353
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !353
  %llvm_ctx = load i64, ptr %field24, align 8, !dbg !353
  %fn_val25 = load i64, ptr %fn_val, align 8, !dbg !353, !tbaa !11
  %call26 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %fn_val25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !353
  %entry_bb = alloca i64, align 8, !dbg !353
  store i64 %call26, ptr %entry_bb, align 8, !dbg !353
    #dbg_declare(ptr %entry_bb, !330, !DIExpression(), !354)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !355, !tbaa !11
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !355
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !355
  %llvm_ctx30 = load i64, ptr %field29, align 8, !dbg !355
  %fn_val31 = load i64, ptr %fn_val, align 8, !dbg !355, !tbaa !11
  %call32 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx30, i64 %fn_val31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !355
  %default_bb = alloca i64, align 8, !dbg !355
  store i64 %call32, ptr %default_bb, align 8, !dbg !355
    #dbg_declare(ptr %default_bb, !331, !DIExpression(), !356)
  %mod_bbs = alloca i64, align 8, !dbg !357
  %call33 = call i64 @List.new(), !dbg !357
  store i64 %call33, ptr %mod_bbs, align 8, !dbg !357, !tbaa !11
    #dbg_declare(ptr %mod_bbs, !332, !DIExpression(), !358)
  %mi = alloca i64, align 8, !dbg !359
  store i64 0, ptr %mi, align 8, !dbg !359, !tbaa !11
    #dbg_declare(ptr %mi, !333, !DIExpression(), !360)
  br label %while.cond, !dbg !361

while.cond:                                       ; preds = %while.body, %merge
  %mi34 = load i64, ptr %mi, align 8, !dbg !361, !tbaa !11
  %n_modules35 = load i64, ptr %n_modules, align 8, !dbg !361, !tbaa !11
  %lt = icmp slt i64 %mi34, %n_modules35, !dbg !361
  %lt.i64 = zext i1 %lt to i64, !dbg !361
  %cond36 = trunc i64 %lt.i64 to i1, !dbg !361
  br i1 %cond36, label %while.body, label %while.end, !dbg !361

while.body:                                       ; preds = %while.cond
  %mi37 = load i64, ptr %mi, align 8, !dbg !362, !tbaa !11
  %call38 = call i64 @digit_str(i64 %mi37), !dbg !362
  %call39 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call38), !dbg !362
  %bb_name = alloca i64, align 8, !dbg !362
  store i64 %call39, ptr %bb_name, align 8, !dbg !362
    #dbg_declare(ptr %bb_name, !334, !DIExpression(), !363)
  %mod_bbs40 = load i64, ptr %mod_bbs, align 8, !dbg !362, !tbaa !11
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !362, !tbaa !11
  %s.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !362
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !362
  %llvm_ctx44 = load i64, ptr %field43, align 8, !dbg !362
  %fn_val45 = load i64, ptr %fn_val, align 8, !dbg !362, !tbaa !11
  %call46 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx44, i64 %fn_val45, i64 %call39), !dbg !362
  %call47 = call i64 @List.push(i64 %mod_bbs40, i64 %call46), !dbg !362
  %mi48 = load i64, ptr %mi, align 8, !dbg !364, !tbaa !11
  %add = add i64 %mi48, 1, !dbg !364
  store i64 %add, ptr %mi, align 8, !dbg !364, !tbaa !11
  br label %while.cond, !dbg !364

while.end:                                        ; preds = %while.cond
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !364, !tbaa !11
  %s.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !364
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !364
  %builder = load i64, ptr %field51, align 8, !dbg !364
  %call52 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call26), !dbg !364
  %fn_val53 = load i64, ptr %fn_val, align 8, !dbg !365, !tbaa !11
  %call54 = call i64 @__cwm_get_param(i64 %fn_val53, i64 0), !dbg !365
  %mid_param = alloca i64, align 8, !dbg !365
  store i64 %call54, ptr %mid_param, align 8, !dbg !365
    #dbg_declare(ptr %mid_param, !335, !DIExpression(), !366)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !367, !tbaa !11
  %s.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !367
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !367
  %builder58 = load i64, ptr %field57, align 8, !dbg !367
  %n_modules59 = load i64, ptr %n_modules, align 8, !dbg !367, !tbaa !11
  %call60 = call i64 @LLVMBuildSwitch(i64 %builder58, i64 %call54, i64 %call32, i64 %n_modules59), !dbg !367
  %sw = alloca i64, align 8, !dbg !367
  store i64 %call60, ptr %sw, align 8, !dbg !367
    #dbg_declare(ptr %sw, !336, !DIExpression(), !368)
  %si = alloca i64, align 8, !dbg !369
  store i64 0, ptr %si, align 8, !dbg !369, !tbaa !11
    #dbg_declare(ptr %si, !337, !DIExpression(), !370)
  br label %while.cond61, !dbg !371

while.cond61:                                     ; preds = %while.body62, %while.end
  %si64 = load i64, ptr %si, align 8, !dbg !371, !tbaa !11
  %n_modules65 = load i64, ptr %n_modules, align 8, !dbg !371, !tbaa !11
  %lt66 = icmp slt i64 %si64, %n_modules65, !dbg !371
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !371
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !371
  br i1 %cond68, label %while.body62, label %while.end63, !dbg !371

while.body62:                                     ; preds = %while.cond61
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %s.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !372
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 10, !dbg !372
  %ty_i6472 = load i64, ptr %field71, align 8, !dbg !372
  %si73 = load i64, ptr %si, align 8, !dbg !372, !tbaa !11
  %call74 = call i64 @LLVMConstInt(i64 %ty_i6472, i64 %si73, i64 0), !dbg !372
  %case_val = alloca i64, align 8, !dbg !372
  store i64 %call74, ptr %case_val, align 8, !dbg !372
    #dbg_declare(ptr %case_val, !338, !DIExpression(), !373)
  %mod_bbs75 = load i64, ptr %mod_bbs, align 8, !dbg !372, !tbaa !11
  %si76 = load i64, ptr %si, align 8, !dbg !372, !tbaa !11
  %idx = call i64 @List.__index(i64 %mod_bbs75, i64 %si76), !dbg !372
  %call77 = call i64 @LLVMAddCase(i64 %call60, i64 %call74, i64 %idx), !dbg !372
  %si78 = load i64, ptr %si, align 8, !dbg !374, !tbaa !11
  %add79 = add i64 %si78, 1, !dbg !374
  store i64 %add79, ptr %si, align 8, !dbg !374, !tbaa !11
  br label %while.cond61, !dbg !374

while.end63:                                      ; preds = %while.cond61
  %ri = alloca i64, align 8, !dbg !375
  store i64 0, ptr %ri, align 8, !dbg !375, !tbaa !11
    #dbg_declare(ptr %ri, !339, !DIExpression(), !376)
  br label %while.cond80, !dbg !377

while.cond80:                                     ; preds = %while.body81, %while.end63
  %ri83 = load i64, ptr %ri, align 8, !dbg !377, !tbaa !11
  %n_modules84 = load i64, ptr %n_modules, align 8, !dbg !377, !tbaa !11
  %lt85 = icmp slt i64 %ri83, %n_modules84, !dbg !377
  %lt.i6486 = zext i1 %lt85 to i64, !dbg !377
  %cond87 = trunc i64 %lt.i6486 to i1, !dbg !377
  br i1 %cond87, label %while.body81, label %while.end82, !dbg !377

while.body81:                                     ; preds = %while.cond80
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !377, !tbaa !11
  %s.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !377
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 2, !dbg !377
  %builder91 = load i64, ptr %field90, align 8, !dbg !377
  %mod_bbs92 = load i64, ptr %mod_bbs, align 8, !dbg !377, !tbaa !11
  %ri93 = load i64, ptr %ri, align 8, !dbg !377, !tbaa !11
  %idx94 = call i64 @List.__index(i64 %mod_bbs92, i64 %ri93), !dbg !377
  %call95 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder91, i64 %idx94), !dbg !377
  %ri96 = load i64, ptr %ri, align 8, !dbg !378, !tbaa !11
  %call97 = call i64 @digit_str(i64 %ri96), !dbg !378
  %call98 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call97), !dbg !378
  %wm_name = alloca i64, align 8, !dbg !378
  store i64 %call98, ptr %wm_name, align 8, !dbg !378
    #dbg_declare(ptr %wm_name, !340, !DIExpression(), !379)
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !380, !tbaa !11
  %call100 = call i64 @__cwm_get_void_fn(i64 %ctx99, i64 %call98), !dbg !380
  %wm_fn = alloca i64, align 8, !dbg !380
  store i64 %call100, ptr %wm_fn, align 8, !dbg !380
    #dbg_declare(ptr %wm_fn, !341, !DIExpression(), !381)
  %no_args = alloca i64, align 8, !dbg !382
  %call101 = call i64 @List.new(), !dbg !382
  store i64 %call101, ptr %no_args, align 8, !dbg !382, !tbaa !11
    #dbg_declare(ptr %no_args, !342, !DIExpression(), !383)
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !11
  %s.ptr103 = inttoptr i64 %ctx102 to ptr, !dbg !384
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 5, !dbg !384
  %ty_void = load i64, ptr %field104, align 8, !dbg !384
  %no_args105 = load i64, ptr %no_args, align 8, !dbg !384, !tbaa !11
  %call106 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %no_args105, i64 0), !dbg !384
  %void_ty = alloca i64, align 8, !dbg !384
  store i64 %call106, ptr %void_ty, align 8, !dbg !384
    #dbg_declare(ptr %void_ty, !343, !DIExpression(), !385)
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !11
  %s.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !384
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !384
  %builder110 = load i64, ptr %field109, align 8, !dbg !384
  %no_args111 = load i64, ptr %no_args, align 8, !dbg !384, !tbaa !11
  %call112 = call i64 @vela_build_call(i64 %builder110, i64 %call106, i64 %call100, i64 %no_args111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !384
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !11
  %s.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !384
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 2, !dbg !384
  %builder116 = load i64, ptr %field115, align 8, !dbg !384
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !11
  %s.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !384
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 10, !dbg !384
  %ty_i64120 = load i64, ptr %field119, align 8, !dbg !384
  %call121 = call i64 @LLVMConstInt(i64 %ty_i64120, i64 0, i64 0), !dbg !384
  %call122 = call i64 @LLVMBuildRet(i64 %builder116, i64 %call121), !dbg !384
  %ri123 = load i64, ptr %ri, align 8, !dbg !386, !tbaa !11
  %add124 = add i64 %ri123, 1, !dbg !386
  store i64 %add124, ptr %ri, align 8, !dbg !386, !tbaa !11
  br label %while.cond80, !dbg !386

while.end82:                                      ; preds = %while.cond80
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !386, !tbaa !11
  %s.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !386
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 2, !dbg !386
  %builder128 = load i64, ptr %field127, align 8, !dbg !386
  %call129 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder128, i64 %call32), !dbg !386
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !386, !tbaa !11
  %s.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !386
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 2, !dbg !386
  %builder133 = load i64, ptr %field132, align 8, !dbg !386
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !386, !tbaa !11
  %s.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !386
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 10, !dbg !386
  %ty_i64137 = load i64, ptr %field136, align 8, !dbg !386
  %call138 = call i64 @LLVMConstInt(i64 %ty_i64137, i64 1, i64 0), !dbg !386
  %call139 = call i64 @LLVMBuildRet(i64 %builder133, i64 %call138), !dbg !386
  ret i64 %call139, !dbg !386
}

define internal i64 @__cwm_get_param(i64 %0, i64 %1) !dbg !387 {
entry:
  %fn_val = alloca i64, align 8, !dbg !386
  store i64 %0, ptr %fn_val, align 8, !dbg !386
  %idx = alloca i64, align 8, !dbg !386
  store i64 %1, ptr %idx, align 8, !dbg !386
  %fn_val1 = load i64, ptr %fn_val, align 8, !dbg !388, !tbaa !11
  %idx2 = load i64, ptr %idx, align 8, !dbg !388, !tbaa !11
  %call = call i64 @LLVMGetParam(i64 %fn_val1, i64 %idx2), !dbg !388
  ret i64 %call, !dbg !388
}

declare i64 @LLVMGetParam(i64, i64)

define i64 @emit_isolated_worker_mains(i64 %0) !dbg !389 {
entry:
  %ctx = alloca i64, align 8, !dbg !388
  store i64 %0, ptr %ctx, align 8, !dbg !388
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !11
  %call = call i64 @CodegenCtx.isolated_module_count(i64 %ctx1), !dbg !393
  %n = alloca i64, align 8, !dbg !393
  store i64 %call, ptr %n, align 8, !dbg !393
    #dbg_declare(ptr %n, !391, !DIExpression(), !394)
  %eq = icmp eq i64 %call, 0, !dbg !393
  %eq.i64 = zext i1 %eq to i64, !dbg !393
  %cond = trunc i64 %eq.i64 to i1, !dbg !393
  br i1 %cond, label %then, label %else, !dbg !393

then:                                             ; preds = %entry
  ret i64 0, !dbg !395

else:                                             ; preds = %entry
  br label %merge, !dbg !395

merge:                                            ; preds = %else
  %mid = alloca i64, align 8, !dbg !396
  store i64 0, ptr %mid, align 8, !dbg !396, !tbaa !11
    #dbg_declare(ptr %mid, !392, !DIExpression(), !397)
  br label %while.cond, !dbg !398

while.cond:                                       ; preds = %while.body, %merge
  %mid2 = load i64, ptr %mid, align 8, !dbg !398, !tbaa !11
  %lt = icmp slt i64 %mid2, %call, !dbg !398
  %lt.i64 = zext i1 %lt to i64, !dbg !398
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !398
  br i1 %cond3, label %while.body, label %while.end, !dbg !398

while.body:                                       ; preds = %while.cond
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !398, !tbaa !11
  %mid5 = load i64, ptr %mid, align 8, !dbg !398, !tbaa !11
  %call6 = call i64 @__cwm_emit_worker_main(i64 %ctx4, i64 %mid5), !dbg !398
  %mid7 = load i64, ptr %mid, align 8, !dbg !399, !tbaa !11
  %add = add i64 %mid7, 1, !dbg !399
  store i64 %add, ptr %mid, align 8, !dbg !399, !tbaa !11
  br label %while.cond, !dbg !399

while.end:                                        ; preds = %while.cond
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !399, !tbaa !11
  %call9 = call i64 @__cwm_emit_dispatcher(i64 %ctx8, i64 %call), !dbg !399
  ret i64 %call9, !dbg !399
}

declare i64 @CodegenCtx.isolated_module_count(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ffi_isolated_worker.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__cwm_get_void_fn", linkageName: "__cwm_get_void_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 53, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "params", scope: !2, file: !1, line: 55, type: !7)
!9 = !DILocalVariable(name: "ty", scope: !2, file: !1, line: 56, type: !7)
!10 = !DILocation(line: 53, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 53, scope: !2)
!16 = !DILocation(line: 54, column: 22, scope: !2)
!17 = !DILocation(line: 55, column: 5, scope: !2)
!18 = !DILocation(line: 55, scope: !2)
!19 = !DILocation(line: 56, column: 5, scope: !2)
!20 = !DILocation(line: 56, scope: !2)
!21 = !DILocation(line: 57, column: 5, scope: !2)
!22 = distinct !DISubprogram(name: "__cwm_get_i64_fn", linkageName: "__cwm_get_i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25, !26}
!24 = !DILocalVariable(name: "fn_val", scope: !22, file: !1, line: 62, type: !7)
!25 = !DILocalVariable(name: "params", scope: !22, file: !1, line: 64, type: !7)
!26 = !DILocalVariable(name: "ty", scope: !22, file: !1, line: 65, type: !7)
!27 = !DILocation(line: 62, column: 5, scope: !22)
!28 = !DILocation(line: 62, scope: !22)
!29 = !DILocation(line: 63, column: 22, scope: !22)
!30 = !DILocation(line: 64, column: 5, scope: !22)
!31 = !DILocation(line: 64, scope: !22)
!32 = !DILocation(line: 65, column: 5, scope: !22)
!33 = !DILocation(line: 65, scope: !22)
!34 = !DILocation(line: 66, column: 5, scope: !22)
!35 = distinct !DISubprogram(name: "__cwm_get_i64_i64_fn", linkageName: "__cwm_get_i64_i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38, !39}
!37 = !DILocalVariable(name: "fn_val", scope: !35, file: !1, line: 71, type: !7)
!38 = !DILocalVariable(name: "params", scope: !35, file: !1, line: 73, type: !7)
!39 = !DILocalVariable(name: "ty", scope: !35, file: !1, line: 75, type: !7)
!40 = !DILocation(line: 71, column: 5, scope: !35)
!41 = !DILocation(line: 71, scope: !35)
!42 = !DILocation(line: 72, column: 22, scope: !35)
!43 = !DILocation(line: 73, column: 5, scope: !35)
!44 = !DILocation(line: 73, scope: !35)
!45 = !DILocation(line: 75, column: 5, scope: !35)
!46 = !DILocation(line: 75, scope: !35)
!47 = !DILocation(line: 76, column: 5, scope: !35)
!48 = distinct !DISubprogram(name: "__cwm_get_i64_i64_i64_fn", linkageName: "__cwm_get_i64_i64_i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52}
!50 = !DILocalVariable(name: "fn_val", scope: !48, file: !1, line: 81, type: !7)
!51 = !DILocalVariable(name: "params", scope: !48, file: !1, line: 83, type: !7)
!52 = !DILocalVariable(name: "ty", scope: !48, file: !1, line: 86, type: !7)
!53 = !DILocation(line: 81, column: 5, scope: !48)
!54 = !DILocation(line: 81, scope: !48)
!55 = !DILocation(line: 82, column: 22, scope: !48)
!56 = !DILocation(line: 83, column: 5, scope: !48)
!57 = !DILocation(line: 83, scope: !48)
!58 = !DILocation(line: 86, column: 5, scope: !48)
!59 = !DILocation(line: 86, scope: !48)
!60 = !DILocation(line: 87, column: 5, scope: !48)
!61 = distinct !DISubprogram(name: "__cwm_get_void_3i64_fn", linkageName: "__cwm_get_void_3i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "fn_val", scope: !61, file: !1, line: 92, type: !7)
!64 = !DILocalVariable(name: "params", scope: !61, file: !1, line: 94, type: !7)
!65 = !DILocalVariable(name: "ty", scope: !61, file: !1, line: 98, type: !7)
!66 = !DILocation(line: 92, column: 5, scope: !61)
!67 = !DILocation(line: 92, scope: !61)
!68 = !DILocation(line: 93, column: 22, scope: !61)
!69 = !DILocation(line: 94, column: 5, scope: !61)
!70 = !DILocation(line: 94, scope: !61)
!71 = !DILocation(line: 98, column: 5, scope: !61)
!72 = !DILocation(line: 98, scope: !61)
!73 = !DILocation(line: 99, column: 5, scope: !61)
!74 = distinct !DISubprogram(name: "__cwm_get_exit_fn", linkageName: "__cwm_get_exit_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79}
!76 = !DILocalVariable(name: "name", scope: !74, file: !1, line: 104, type: !7)
!77 = !DILocalVariable(name: "fn_val", scope: !74, file: !1, line: 105, type: !7)
!78 = !DILocalVariable(name: "params", scope: !74, file: !1, line: 107, type: !7)
!79 = !DILocalVariable(name: "ty", scope: !74, file: !1, line: 109, type: !7)
!80 = !DILocation(line: 104, column: 5, scope: !74)
!81 = !DILocation(line: 104, scope: !74)
!82 = !DILocation(line: 105, column: 5, scope: !74)
!83 = !DILocation(line: 105, scope: !74)
!84 = !DILocation(line: 106, column: 22, scope: !74)
!85 = !DILocation(line: 107, column: 5, scope: !74)
!86 = !DILocation(line: 107, scope: !74)
!87 = !DILocation(line: 109, column: 5, scope: !74)
!88 = !DILocation(line: 109, scope: !74)
!89 = !DILocation(line: 110, column: 5, scope: !74)
!90 = distinct !DISubprogram(name: "__cwm_emit_worker_main", linkageName: "__cwm_emit_worker_main", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162}
!92 = !DILocalVariable(name: "total_fns", scope: !90, file: !1, line: 116, type: !7)
!93 = !DILocalVariable(name: "mod_fn_indices", scope: !90, file: !1, line: 117, type: !7)
!94 = !DILocalVariable(name: "fi", scope: !90, file: !1, line: 118, type: !7)
!95 = !DILocalVariable(name: "fn_count", scope: !90, file: !1, line: 125, type: !7)
!96 = !DILocalVariable(name: "fn_name", scope: !90, file: !1, line: 129, type: !7)
!97 = !DILocalVariable(name: "params", scope: !90, file: !1, line: 130, type: !7)
!98 = !DILocalVariable(name: "fn_ty", scope: !90, file: !1, line: 131, type: !7)
!99 = !DILocalVariable(name: "fn_val", scope: !90, file: !1, line: 132, type: !7)
!100 = !DILocalVariable(name: "entry_bb", scope: !90, file: !1, line: 136, type: !7)
!101 = !DILocalVariable(name: "loop_bb", scope: !90, file: !1, line: 137, type: !7)
!102 = !DILocalVariable(name: "dispatch_bb", scope: !90, file: !1, line: 138, type: !7)
!103 = !DILocalVariable(name: "unknown_bb", scope: !90, file: !1, line: 139, type: !7)
!104 = !DILocalVariable(name: "exit_bb", scope: !90, file: !1, line: 140, type: !7)
!105 = !DILocalVariable(name: "fn_bbs", scope: !90, file: !1, line: 143, type: !7)
!106 = !DILocalVariable(name: "bi", scope: !90, file: !1, line: 144, type: !7)
!107 = !DILocalVariable(name: "bb_name", scope: !90, file: !1, line: 146, type: !7)
!108 = !DILocalVariable(name: "recv_fn", scope: !90, file: !1, line: 152, type: !7)
!109 = !DILocalVariable(name: "wait_fn", scope: !90, file: !1, line: 153, type: !7)
!110 = !DILocalVariable(name: "read_fid_fn", scope: !90, file: !1, line: 154, type: !7)
!111 = !DILocalVariable(name: "read_arg_fn", scope: !90, file: !1, line: 155, type: !7)
!112 = !DILocalVariable(name: "write_reply_fn", scope: !90, file: !1, line: 156, type: !7)
!113 = !DILocalVariable(name: "signal_fn", scope: !90, file: !1, line: 157, type: !7)
!114 = !DILocalVariable(name: "exit_fn", scope: !90, file: !1, line: 158, type: !7)
!115 = !DILocalVariable(name: "no_params", scope: !90, file: !1, line: 161, type: !7)
!116 = !DILocalVariable(name: "void_void_ty", scope: !90, file: !1, line: 162, type: !7)
!117 = !DILocalVariable(name: "i64_void_ty", scope: !90, file: !1, line: 163, type: !7)
!118 = !DILocalVariable(name: "one_i64_p", scope: !90, file: !1, line: 164, type: !7)
!119 = !DILocalVariable(name: "i64_i64_ty", scope: !90, file: !1, line: 166, type: !7)
!120 = !DILocalVariable(name: "two_i64_p", scope: !90, file: !1, line: 167, type: !7)
!121 = !DILocalVariable(name: "i64_2i64_ty", scope: !90, file: !1, line: 170, type: !7)
!122 = !DILocalVariable(name: "three_i64_p", scope: !90, file: !1, line: 171, type: !7)
!123 = !DILocalVariable(name: "void_3i64_ty", scope: !90, file: !1, line: 175, type: !7)
!124 = !DILocalVariable(name: "exit_params", scope: !90, file: !1, line: 176, type: !7)
!125 = !DILocalVariable(name: "void_i32_ty", scope: !90, file: !1, line: 178, type: !7)
!126 = !DILocalVariable(name: "recv_args", scope: !90, file: !1, line: 182, type: !7)
!127 = !DILocalVariable(name: "shmem", scope: !90, file: !1, line: 183, type: !7)
!128 = !DILocalVariable(name: "wait_args", scope: !90, file: !1, line: 188, type: !7)
!129 = !DILocalVariable(name: "wait_rc", scope: !90, file: !1, line: 189, type: !7)
!130 = !DILocalVariable(name: "zero", scope: !90, file: !1, line: 190, type: !7)
!131 = !DILocalVariable(name: "is_eof", scope: !90, file: !1, line: 191, type: !7)
!132 = !DILocalVariable(name: "fid_args", scope: !90, file: !1, line: 196, type: !7)
!133 = !DILocalVariable(name: "fn_id", scope: !90, file: !1, line: 198, type: !7)
!134 = !DILocalVariable(name: "sw", scope: !90, file: !1, line: 199, type: !7)
!135 = !DILocalVariable(name: "ci", scope: !90, file: !1, line: 200, type: !7)
!136 = !DILocalVariable(name: "global_idx", scope: !90, file: !1, line: 202, type: !7)
!137 = !DILocalVariable(name: "fid_val", scope: !90, file: !1, line: 203, type: !7)
!138 = !DILocalVariable(name: "case_val", scope: !90, file: !1, line: 204, type: !7)
!139 = !DILocalVariable(name: "di", scope: !90, file: !1, line: 210, type: !7)
!140 = !DILocalVariable(name: "global_idx", scope: !90, file: !1, line: 213, type: !7)
!141 = !DILocalVariable(name: "c_name", scope: !90, file: !1, line: 214, type: !7)
!142 = !DILocalVariable(name: "argc", scope: !90, file: !1, line: 215, type: !7)
!143 = !DILocalVariable(name: "has_ret", scope: !90, file: !1, line: 216, type: !7)
!144 = !DILocalVariable(name: "arg_vals", scope: !90, file: !1, line: 219, type: !7)
!145 = !DILocalVariable(name: "ai", scope: !90, file: !1, line: 220, type: !7)
!146 = !DILocalVariable(name: "ra_args", scope: !90, file: !1, line: 222, type: !7)
!147 = !DILocalVariable(name: "av", scope: !90, file: !1, line: 225, type: !7)
!148 = !DILocalVariable(name: "c_fn", scope: !90, file: !1, line: 232, type: !7)
!149 = !DILocalVariable(name: "c_params", scope: !90, file: !1, line: 235, type: !7)
!150 = !DILocalVariable(name: "cp", scope: !90, file: !1, line: 236, type: !7)
!151 = !DILocalVariable(name: "c_ret_ty", scope: !90, file: !1, line: 241, type: !7)
!152 = !DILocalVariable(name: "c_fn_ty", scope: !90, file: !1, line: 243, type: !7)
!153 = !DILocalVariable(name: "call_params", scope: !90, file: !1, line: 252, type: !7)
!154 = !DILocalVariable(name: "cpi", scope: !90, file: !1, line: 253, type: !7)
!155 = !DILocalVariable(name: "call_ret", scope: !90, file: !1, line: 258, type: !7)
!156 = !DILocalVariable(name: "call_ty", scope: !90, file: !1, line: 260, type: !7)
!157 = !DILocalVariable(name: "ret_val", scope: !90, file: !1, line: 263, type: !7)
!158 = !DILocalVariable(name: "wr_args", scope: !90, file: !1, line: 275, type: !7)
!159 = !DILocalVariable(name: "sig_args", scope: !90, file: !1, line: 282, type: !7)
!160 = !DILocalVariable(name: "unk_wr_args", scope: !90, file: !1, line: 291, type: !7)
!161 = !DILocalVariable(name: "unk_sig_args", scope: !90, file: !1, line: 296, type: !7)
!162 = !DILocalVariable(name: "exit_args", scope: !90, file: !1, line: 302, type: !7)
!163 = !DILocation(line: 116, column: 5, scope: !90)
!164 = !DILocation(line: 116, scope: !90)
!165 = !DILocation(line: 117, column: 5, scope: !90)
!166 = !DILocation(line: 117, scope: !90)
!167 = !DILocation(line: 118, column: 5, scope: !90)
!168 = !DILocation(line: 118, scope: !90)
!169 = !DILocation(line: 119, column: 5, scope: !90)
!170 = !DILocation(line: 125, column: 5, scope: !90)
!171 = !DILocation(line: 125, scope: !90)
!172 = !DILocation(line: 123, column: 12, scope: !90)
!173 = !DILocation(line: 126, column: 24, scope: !90)
!174 = !DILocation(line: 129, column: 5, scope: !90)
!175 = !DILocation(line: 129, scope: !90)
!176 = !DILocation(line: 130, column: 5, scope: !90)
!177 = !DILocation(line: 130, scope: !90)
!178 = !DILocation(line: 131, column: 5, scope: !90)
!179 = !DILocation(line: 131, scope: !90)
!180 = !DILocation(line: 132, column: 5, scope: !90)
!181 = !DILocation(line: 132, scope: !90)
!182 = !DILocation(line: 136, column: 5, scope: !90)
!183 = !DILocation(line: 136, scope: !90)
!184 = !DILocation(line: 137, column: 5, scope: !90)
!185 = !DILocation(line: 137, scope: !90)
!186 = !DILocation(line: 138, column: 5, scope: !90)
!187 = !DILocation(line: 138, scope: !90)
!188 = !DILocation(line: 139, column: 5, scope: !90)
!189 = !DILocation(line: 139, scope: !90)
!190 = !DILocation(line: 140, column: 5, scope: !90)
!191 = !DILocation(line: 140, scope: !90)
!192 = !DILocation(line: 143, column: 5, scope: !90)
!193 = !DILocation(line: 143, scope: !90)
!194 = !DILocation(line: 144, column: 5, scope: !90)
!195 = !DILocation(line: 144, scope: !90)
!196 = !DILocation(line: 145, column: 5, scope: !90)
!197 = !DILocation(line: 146, column: 9, scope: !90)
!198 = !DILocation(line: 146, scope: !90)
!199 = !DILocation(line: 148, column: 12, scope: !90)
!200 = !DILocation(line: 152, column: 5, scope: !90)
!201 = !DILocation(line: 152, scope: !90)
!202 = !DILocation(line: 153, column: 5, scope: !90)
!203 = !DILocation(line: 153, scope: !90)
!204 = !DILocation(line: 154, column: 5, scope: !90)
!205 = !DILocation(line: 154, scope: !90)
!206 = !DILocation(line: 155, column: 5, scope: !90)
!207 = !DILocation(line: 155, scope: !90)
!208 = !DILocation(line: 156, column: 5, scope: !90)
!209 = !DILocation(line: 156, scope: !90)
!210 = !DILocation(line: 157, column: 5, scope: !90)
!211 = !DILocation(line: 157, scope: !90)
!212 = !DILocation(line: 158, column: 5, scope: !90)
!213 = !DILocation(line: 158, scope: !90)
!214 = !DILocation(line: 161, column: 5, scope: !90)
!215 = !DILocation(line: 161, scope: !90)
!216 = !DILocation(line: 162, column: 5, scope: !90)
!217 = !DILocation(line: 162, scope: !90)
!218 = !DILocation(line: 163, column: 5, scope: !90)
!219 = !DILocation(line: 163, scope: !90)
!220 = !DILocation(line: 164, column: 5, scope: !90)
!221 = !DILocation(line: 164, scope: !90)
!222 = !DILocation(line: 166, column: 5, scope: !90)
!223 = !DILocation(line: 166, scope: !90)
!224 = !DILocation(line: 167, column: 5, scope: !90)
!225 = !DILocation(line: 167, scope: !90)
!226 = !DILocation(line: 170, column: 5, scope: !90)
!227 = !DILocation(line: 170, scope: !90)
!228 = !DILocation(line: 171, column: 5, scope: !90)
!229 = !DILocation(line: 171, scope: !90)
!230 = !DILocation(line: 175, column: 5, scope: !90)
!231 = !DILocation(line: 175, scope: !90)
!232 = !DILocation(line: 176, column: 5, scope: !90)
!233 = !DILocation(line: 176, scope: !90)
!234 = !DILocation(line: 178, column: 5, scope: !90)
!235 = !DILocation(line: 178, scope: !90)
!236 = !DILocation(line: 182, column: 5, scope: !90)
!237 = !DILocation(line: 182, scope: !90)
!238 = !DILocation(line: 183, column: 5, scope: !90)
!239 = !DILocation(line: 183, scope: !90)
!240 = !DILocation(line: 188, column: 5, scope: !90)
!241 = !DILocation(line: 188, scope: !90)
!242 = !DILocation(line: 189, column: 5, scope: !90)
!243 = !DILocation(line: 189, scope: !90)
!244 = !DILocation(line: 190, column: 5, scope: !90)
!245 = !DILocation(line: 190, scope: !90)
!246 = !DILocation(line: 191, column: 5, scope: !90)
!247 = !DILocation(line: 191, scope: !90)
!248 = !DILocation(line: 196, column: 5, scope: !90)
!249 = !DILocation(line: 196, scope: !90)
!250 = !DILocation(line: 198, column: 5, scope: !90)
!251 = !DILocation(line: 198, scope: !90)
!252 = !DILocation(line: 199, column: 5, scope: !90)
!253 = !DILocation(line: 199, scope: !90)
!254 = !DILocation(line: 200, column: 5, scope: !90)
!255 = !DILocation(line: 200, scope: !90)
!256 = !DILocation(line: 201, column: 5, scope: !90)
!257 = !DILocation(line: 202, column: 9, scope: !90)
!258 = !DILocation(line: 202, scope: !90)
!259 = !DILocation(line: 203, column: 9, scope: !90)
!260 = !DILocation(line: 203, scope: !90)
!261 = !DILocation(line: 204, column: 9, scope: !90)
!262 = !DILocation(line: 204, scope: !90)
!263 = !DILocation(line: 206, column: 12, scope: !90)
!264 = !DILocation(line: 210, column: 5, scope: !90)
!265 = !DILocation(line: 210, scope: !90)
!266 = !DILocation(line: 211, column: 5, scope: !90)
!267 = !DILocation(line: 213, column: 9, scope: !90)
!268 = !DILocation(line: 213, scope: !90)
!269 = !DILocation(line: 214, column: 9, scope: !90)
!270 = !DILocation(line: 214, scope: !90)
!271 = !DILocation(line: 215, column: 9, scope: !90)
!272 = !DILocation(line: 215, scope: !90)
!273 = !DILocation(line: 216, column: 9, scope: !90)
!274 = !DILocation(line: 216, scope: !90)
!275 = !DILocation(line: 219, column: 9, scope: !90)
!276 = !DILocation(line: 219, scope: !90)
!277 = !DILocation(line: 220, column: 9, scope: !90)
!278 = !DILocation(line: 220, scope: !90)
!279 = !DILocation(line: 221, column: 9, scope: !90)
!280 = !DILocation(line: 286, column: 12, scope: !90)
!281 = !DILocation(line: 291, column: 5, scope: !90)
!282 = !DILocation(line: 291, scope: !90)
!283 = !DILocation(line: 296, column: 5, scope: !90)
!284 = !DILocation(line: 296, scope: !90)
!285 = !DILocation(line: 302, column: 5, scope: !90)
!286 = !DILocation(line: 302, scope: !90)
!287 = !DILocation(line: 222, column: 13, scope: !90)
!288 = !DILocation(line: 222, scope: !90)
!289 = !DILocation(line: 225, column: 13, scope: !90)
!290 = !DILocation(line: 225, scope: !90)
!291 = !DILocation(line: 227, column: 16, scope: !90)
!292 = !DILocation(line: 232, column: 9, scope: !90)
!293 = !DILocation(line: 232, scope: !90)
!294 = !DILocation(line: 235, column: 13, scope: !90)
!295 = !DILocation(line: 235, scope: !90)
!296 = !DILocation(line: 236, column: 13, scope: !90)
!297 = !DILocation(line: 236, scope: !90)
!298 = !DILocation(line: 237, column: 13, scope: !90)
!299 = !DILocation(line: 244, column: 18, scope: !90)
!300 = !DILocation(line: 252, column: 9, scope: !90)
!301 = !DILocation(line: 252, scope: !90)
!302 = !DILocation(line: 253, column: 9, scope: !90)
!303 = !DILocation(line: 253, scope: !90)
!304 = !DILocation(line: 254, column: 9, scope: !90)
!305 = !DILocation(line: 239, column: 20, scope: !90)
!306 = !DILocation(line: 241, column: 13, scope: !90)
!307 = !DILocation(line: 241, scope: !90)
!308 = !DILocation(line: 242, column: 40, scope: !90)
!309 = !DILocation(line: 243, column: 13, scope: !90)
!310 = !DILocation(line: 243, scope: !90)
!311 = !DILocation(line: 256, column: 17, scope: !90)
!312 = !DILocation(line: 258, column: 9, scope: !90)
!313 = !DILocation(line: 258, scope: !90)
!314 = !DILocation(line: 259, column: 36, scope: !90)
!315 = !DILocation(line: 260, column: 9, scope: !90)
!316 = !DILocation(line: 260, scope: !90)
!317 = !DILocation(line: 263, column: 9, scope: !90)
!318 = !DILocation(line: 263, scope: !90)
!319 = !DILocation(line: 265, column: 21, scope: !90)
!320 = !DILocation(line: 275, column: 9, scope: !90)
!321 = !DILocation(line: 275, scope: !90)
!322 = !DILocation(line: 282, column: 9, scope: !90)
!323 = !DILocation(line: 282, scope: !90)
!324 = distinct !DISubprogram(name: "__cwm_emit_dispatcher", linkageName: "__cwm_emit_dispatcher", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !325)
!325 = !{!326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343}
!326 = !DILocalVariable(name: "fn_name", scope: !324, file: !1, line: 310, type: !7)
!327 = !DILocalVariable(name: "params", scope: !324, file: !1, line: 311, type: !7)
!328 = !DILocalVariable(name: "fn_ty", scope: !324, file: !1, line: 313, type: !7)
!329 = !DILocalVariable(name: "fn_val", scope: !324, file: !1, line: 316, type: !7)
!330 = !DILocalVariable(name: "entry_bb", scope: !324, file: !1, line: 322, type: !7)
!331 = !DILocalVariable(name: "default_bb", scope: !324, file: !1, line: 323, type: !7)
!332 = !DILocalVariable(name: "mod_bbs", scope: !324, file: !1, line: 326, type: !7)
!333 = !DILocalVariable(name: "mi", scope: !324, file: !1, line: 327, type: !7)
!334 = !DILocalVariable(name: "bb_name", scope: !324, file: !1, line: 329, type: !7)
!335 = !DILocalVariable(name: "mid_param", scope: !324, file: !1, line: 337, type: !7)
!336 = !DILocalVariable(name: "sw", scope: !324, file: !1, line: 338, type: !7)
!337 = !DILocalVariable(name: "si", scope: !324, file: !1, line: 339, type: !7)
!338 = !DILocalVariable(name: "case_val", scope: !324, file: !1, line: 341, type: !7)
!339 = !DILocalVariable(name: "ri", scope: !324, file: !1, line: 347, type: !7)
!340 = !DILocalVariable(name: "wm_name", scope: !324, file: !1, line: 350, type: !7)
!341 = !DILocalVariable(name: "wm_fn", scope: !324, file: !1, line: 351, type: !7)
!342 = !DILocalVariable(name: "no_args", scope: !324, file: !1, line: 352, type: !7)
!343 = !DILocalVariable(name: "void_ty", scope: !324, file: !1, line: 353, type: !7)
!344 = !DILocation(line: 310, column: 5, scope: !324)
!345 = !DILocation(line: 310, scope: !324)
!346 = !DILocation(line: 311, column: 5, scope: !324)
!347 = !DILocation(line: 311, scope: !324)
!348 = !DILocation(line: 313, column: 5, scope: !324)
!349 = !DILocation(line: 313, scope: !324)
!350 = !DILocation(line: 316, column: 5, scope: !324)
!351 = !DILocation(line: 316, scope: !324)
!352 = !DILocation(line: 318, column: 16, scope: !324)
!353 = !DILocation(line: 322, column: 5, scope: !324)
!354 = !DILocation(line: 322, scope: !324)
!355 = !DILocation(line: 323, column: 5, scope: !324)
!356 = !DILocation(line: 323, scope: !324)
!357 = !DILocation(line: 326, column: 5, scope: !324)
!358 = !DILocation(line: 326, scope: !324)
!359 = !DILocation(line: 327, column: 5, scope: !324)
!360 = !DILocation(line: 327, scope: !324)
!361 = !DILocation(line: 328, column: 5, scope: !324)
!362 = !DILocation(line: 329, column: 9, scope: !324)
!363 = !DILocation(line: 329, scope: !324)
!364 = !DILocation(line: 331, column: 12, scope: !324)
!365 = !DILocation(line: 337, column: 5, scope: !324)
!366 = !DILocation(line: 337, scope: !324)
!367 = !DILocation(line: 338, column: 5, scope: !324)
!368 = !DILocation(line: 338, scope: !324)
!369 = !DILocation(line: 339, column: 5, scope: !324)
!370 = !DILocation(line: 339, scope: !324)
!371 = !DILocation(line: 340, column: 5, scope: !324)
!372 = !DILocation(line: 341, column: 9, scope: !324)
!373 = !DILocation(line: 341, scope: !324)
!374 = !DILocation(line: 343, column: 12, scope: !324)
!375 = !DILocation(line: 347, column: 5, scope: !324)
!376 = !DILocation(line: 347, scope: !324)
!377 = !DILocation(line: 348, column: 5, scope: !324)
!378 = !DILocation(line: 350, column: 9, scope: !324)
!379 = !DILocation(line: 350, scope: !324)
!380 = !DILocation(line: 351, column: 9, scope: !324)
!381 = !DILocation(line: 351, scope: !324)
!382 = !DILocation(line: 352, column: 9, scope: !324)
!383 = !DILocation(line: 352, scope: !324)
!384 = !DILocation(line: 353, column: 9, scope: !324)
!385 = !DILocation(line: 353, scope: !324)
!386 = !DILocation(line: 356, column: 12, scope: !324)
!387 = distinct !DISubprogram(name: "__cwm_get_param", linkageName: "__cwm_get_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!388 = !DILocation(line: 367, column: 5, scope: !387)
!389 = distinct !DISubprogram(name: "emit_isolated_worker_mains", linkageName: "emit_isolated_worker_mains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !390)
!390 = !{!391, !392}
!391 = !DILocalVariable(name: "n", scope: !389, file: !1, line: 376, type: !7)
!392 = !DILocalVariable(name: "mid", scope: !389, file: !1, line: 380, type: !7)
!393 = !DILocation(line: 376, column: 5, scope: !389)
!394 = !DILocation(line: 376, scope: !389)
!395 = !DILocation(line: 377, column: 17, scope: !389)
!396 = !DILocation(line: 380, column: 5, scope: !389)
!397 = !DILocation(line: 380, scope: !389)
!398 = !DILocation(line: 381, column: 5, scope: !389)
!399 = !DILocation(line: 383, column: 13, scope: !389)
