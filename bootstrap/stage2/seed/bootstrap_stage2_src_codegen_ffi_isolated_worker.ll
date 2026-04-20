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

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildSwitch(i64, i64, i64, i64)

declare void @LLVMAddCase(i64, i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare void @LLVMSetLinkage(i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare ptr @digit_str(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @isolated_fn_count_total()

declare ptr @isolated_fn_name_at(i64)

declare i64 @isolated_fn_module_id_at(i64)

declare i64 @isolated_fn_id_at(i64)

declare i64 @isolated_fn_argc_at(i64)

declare i64 @isolated_fn_has_ret_at(i64)

declare i64 @isolated_module_fn_count(i64)

define internal i64 @__cwm_get_void_fn(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %name = alloca ptr, align 8
  store ptr %1, ptr %name, align 8
  %fn_val = alloca i64, align 8, !dbg !10
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !10
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !10
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !10
  %name2 = load ptr, ptr %name, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !10
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !10
  store i64 %call, ptr %fn_val, align 8, !dbg !10
    #dbg_declare(ptr %fn_val, !6, !DIExpression(), !11)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !10
  %ne = icmp ne i64 %fn_val3, 0, !dbg !10
  %ne.i64 = zext i1 %ne to i64, !dbg !10
  %cond = trunc i64 %ne.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !12
  ret i64 %fn_val4, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !13
  %call5 = call i64 @List.new(), !dbg !13
  store i64 %call5, ptr %params, align 8, !dbg !13
    #dbg_declare(ptr %params, !8, !DIExpression(), !14)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !15
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !15
  %fget8 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr7), !dbg !15
  %params9 = load i64, ptr %params, align 8, !dbg !15
  %call10 = call i64 @vela_make_fn_type_typed(i64 %fget8, i64 %params9, i64 0), !dbg !15
  %ty = alloca i64, align 8, !dbg !15
  store i64 %call10, ptr %ty, align 8, !dbg !15
    #dbg_declare(ptr %ty, !9, !DIExpression(), !16)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !17
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !17
  %fget13 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr12), !dbg !17
  %name14 = load ptr, ptr %name, align 8, !dbg !17
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !17
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !17
  %call17 = call i64 @LLVMAddFunction(i64 %fget13, ptr %a.ptr16, i64 %call10), !dbg !17
  ret i64 %call17, !dbg !17
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @List.new()

declare i64 @CodegenCtx.__field_get_ty_void(i64)

define internal i64 @__cwm_get_i64_fn(ptr %0, ptr %1) !dbg !18 {
entry:
  %ctx = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %ctx, align 8, !dbg !17
  %name = alloca ptr, align 8, !dbg !17
  store ptr %1, ptr %name, align 8, !dbg !17
  %fn_val = alloca i64, align 8, !dbg !23
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !23
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !23
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !23
  %name2 = load ptr, ptr %name, align 8, !dbg !23
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !23
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !23
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !23
  store i64 %call, ptr %fn_val, align 8, !dbg !23
    #dbg_declare(ptr %fn_val, !20, !DIExpression(), !24)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !23
  %ne = icmp ne i64 %fn_val3, 0, !dbg !23
  %ne.i64 = zext i1 %ne to i64, !dbg !23
  %cond = trunc i64 %ne.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !25
  ret i64 %fn_val4, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !26
  %call5 = call i64 @List.new(), !dbg !26
  store i64 %call5, ptr %params, align 8, !dbg !26
    #dbg_declare(ptr %params, !21, !DIExpression(), !27)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !28
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !28
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr7), !dbg !28
  %params9 = load i64, ptr %params, align 8, !dbg !28
  %call10 = call i64 @vela_make_fn_type_typed(i64 %fget8, i64 %params9, i64 0), !dbg !28
  %ty = alloca i64, align 8, !dbg !28
  store i64 %call10, ptr %ty, align 8, !dbg !28
    #dbg_declare(ptr %ty, !22, !DIExpression(), !29)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !30
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !30
  %fget13 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr12), !dbg !30
  %name14 = load ptr, ptr %name, align 8, !dbg !30
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !30
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !30
  %call17 = call i64 @LLVMAddFunction(i64 %fget13, ptr %a.ptr16, i64 %call10), !dbg !30
  ret i64 %call17, !dbg !30
}

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

define internal i64 @__cwm_get_i64_i64_fn(ptr %0, ptr %1) !dbg !31 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %name = alloca ptr, align 8, !dbg !30
  store ptr %1, ptr %name, align 8, !dbg !30
  %fn_val = alloca i64, align 8, !dbg !36
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !36
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !36
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !36
  %name2 = load ptr, ptr %name, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !36
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !36
  store i64 %call, ptr %fn_val, align 8, !dbg !36
    #dbg_declare(ptr %fn_val, !33, !DIExpression(), !37)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !36
  %ne = icmp ne i64 %fn_val3, 0, !dbg !36
  %ne.i64 = zext i1 %ne to i64, !dbg !36
  %cond = trunc i64 %ne.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !38
  ret i64 %fn_val4, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !39
  %call5 = call i64 @List.new(), !dbg !39
  store i64 %call5, ptr %params, align 8, !dbg !39
    #dbg_declare(ptr %params, !34, !DIExpression(), !40)
  %params6 = load i64, ptr %params, align 8, !dbg !39
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !39
  %fget9 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr8), !dbg !39
  %call10 = call i64 @List.push(i64 %params6, i64 %fget9), !dbg !39
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !41
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !41
  %fget13 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr12), !dbg !41
  %params14 = load i64, ptr %params, align 8, !dbg !41
  %call15 = call i64 @vela_make_fn_type_typed(i64 %fget13, i64 %params14, i64 0), !dbg !41
  %ty = alloca i64, align 8, !dbg !41
  store i64 %call15, ptr %ty, align 8, !dbg !41
    #dbg_declare(ptr %ty, !35, !DIExpression(), !42)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !43
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !43
  %fget18 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr17), !dbg !43
  %name19 = load ptr, ptr %name, align 8, !dbg !43
  %v.i6420 = ptrtoint ptr %name19 to i64, !dbg !43
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !43
  %call22 = call i64 @LLVMAddFunction(i64 %fget18, ptr %a.ptr21, i64 %call15), !dbg !43
  ret i64 %call22, !dbg !43
}

declare i64 @List.push(i64, i64)

define internal i64 @__cwm_get_i64_i64_i64_fn(ptr %0, ptr %1) !dbg !44 {
entry:
  %ctx = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %ctx, align 8, !dbg !43
  %name = alloca ptr, align 8, !dbg !43
  store ptr %1, ptr %name, align 8, !dbg !43
  %fn_val = alloca i64, align 8, !dbg !49
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !49
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !49
  %name2 = load ptr, ptr %name, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !49
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !49
  store i64 %call, ptr %fn_val, align 8, !dbg !49
    #dbg_declare(ptr %fn_val, !46, !DIExpression(), !50)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !49
  %ne = icmp ne i64 %fn_val3, 0, !dbg !49
  %ne.i64 = zext i1 %ne to i64, !dbg !49
  %cond = trunc i64 %ne.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !51
  ret i64 %fn_val4, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !52
  %call5 = call i64 @List.new(), !dbg !52
  store i64 %call5, ptr %params, align 8, !dbg !52
    #dbg_declare(ptr %params, !47, !DIExpression(), !53)
  %params6 = load i64, ptr %params, align 8, !dbg !52
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !52
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !52
  %fget9 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr8), !dbg !52
  %call10 = call i64 @List.push(i64 %params6, i64 %fget9), !dbg !52
  %params11 = load i64, ptr %params, align 8, !dbg !52
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !52
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !52
  %fget14 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr13), !dbg !52
  %call15 = call i64 @List.push(i64 %params11, i64 %fget14), !dbg !52
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !54
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !54
  %fget18 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr17), !dbg !54
  %params19 = load i64, ptr %params, align 8, !dbg !54
  %call20 = call i64 @vela_make_fn_type_typed(i64 %fget18, i64 %params19, i64 0), !dbg !54
  %ty = alloca i64, align 8, !dbg !54
  store i64 %call20, ptr %ty, align 8, !dbg !54
    #dbg_declare(ptr %ty, !48, !DIExpression(), !55)
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !56
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !56
  %fget23 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr22), !dbg !56
  %name24 = load ptr, ptr %name, align 8, !dbg !56
  %v.i6425 = ptrtoint ptr %name24 to i64, !dbg !56
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !56
  %call27 = call i64 @LLVMAddFunction(i64 %fget23, ptr %a.ptr26, i64 %call20), !dbg !56
  ret i64 %call27, !dbg !56
}

define internal i64 @__cwm_get_void_3i64_fn(ptr %0, ptr %1) !dbg !57 {
entry:
  %ctx = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %ctx, align 8, !dbg !56
  %name = alloca ptr, align 8, !dbg !56
  store ptr %1, ptr %name, align 8, !dbg !56
  %fn_val = alloca i64, align 8, !dbg !62
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !62
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !62
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !62
  %name2 = load ptr, ptr %name, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !62
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !62
  store i64 %call, ptr %fn_val, align 8, !dbg !62
    #dbg_declare(ptr %fn_val, !59, !DIExpression(), !63)
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !62
  %ne = icmp ne i64 %fn_val3, 0, !dbg !62
  %ne.i64 = zext i1 %ne to i64, !dbg !62
  %cond = trunc i64 %ne.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %fn_val4 = load i64, ptr %fn_val, align 8, !dbg !64
  ret i64 %fn_val4, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !65
  %call5 = call i64 @List.new(), !dbg !65
  store i64 %call5, ptr %params, align 8, !dbg !65
    #dbg_declare(ptr %params, !60, !DIExpression(), !66)
  %params6 = load i64, ptr %params, align 8, !dbg !65
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !65
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !65
  %fget9 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr8), !dbg !65
  %call10 = call i64 @List.push(i64 %params6, i64 %fget9), !dbg !65
  %params11 = load i64, ptr %params, align 8, !dbg !65
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !65
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !65
  %fget14 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr13), !dbg !65
  %call15 = call i64 @List.push(i64 %params11, i64 %fget14), !dbg !65
  %params16 = load i64, ptr %params, align 8, !dbg !65
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !65
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !65
  %fget19 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr18), !dbg !65
  %call20 = call i64 @List.push(i64 %params16, i64 %fget19), !dbg !65
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !67
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !67
  %fget23 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr22), !dbg !67
  %params24 = load i64, ptr %params, align 8, !dbg !67
  %call25 = call i64 @vela_make_fn_type_typed(i64 %fget23, i64 %params24, i64 0), !dbg !67
  %ty = alloca i64, align 8, !dbg !67
  store i64 %call25, ptr %ty, align 8, !dbg !67
    #dbg_declare(ptr %ty, !61, !DIExpression(), !68)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !69
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !69
  %fget28 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr27), !dbg !69
  %name29 = load ptr, ptr %name, align 8, !dbg !69
  %v.i6430 = ptrtoint ptr %name29 to i64, !dbg !69
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !69
  %call32 = call i64 @LLVMAddFunction(i64 %fget28, ptr %a.ptr31, i64 %call25), !dbg !69
  ret i64 %call32, !dbg !69
}

define internal i64 @__cwm_get_exit_fn(ptr %0) !dbg !70 {
entry:
  %ctx = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %ctx, align 8, !dbg !69
  %name = alloca i64, align 8, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !76
    #dbg_declare(ptr %name, !72, !DIExpression(), !77)
  %fn_val = alloca i64, align 8, !dbg !78
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !78
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !78
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !78
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !78
  store i64 %call, ptr %fn_val, align 8, !dbg !78
    #dbg_declare(ptr %fn_val, !73, !DIExpression(), !79)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !78
  %ne = icmp ne i64 %fn_val2, 0, !dbg !78
  %ne.i64 = zext i1 %ne to i64, !dbg !78
  %cond = trunc i64 %ne.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !80
  ret i64 %fn_val3, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !81
  %call4 = call i64 @List.new(), !dbg !81
  store i64 %call4, ptr %params, align 8, !dbg !81
    #dbg_declare(ptr %params, !74, !DIExpression(), !82)
  %params5 = load i64, ptr %params, align 8, !dbg !81
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !81
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !81
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr7), !dbg !81
  %call9 = call i64 @List.push(i64 %params5, i64 %fget8), !dbg !81
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !83
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !83
  %fget12 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr11), !dbg !83
  %params13 = load i64, ptr %params, align 8, !dbg !83
  %call14 = call i64 @vela_make_fn_type_typed(i64 %fget12, i64 %params13, i64 0), !dbg !83
  %ty = alloca i64, align 8, !dbg !83
  store i64 %call14, ptr %ty, align 8, !dbg !83
    #dbg_declare(ptr %ty, !75, !DIExpression(), !84)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !85
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !85
  %fget17 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr16), !dbg !85
  %call18 = call i64 @LLVMAddFunction(i64 %fget17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), i64 %call14), !dbg !85
  ret i64 %call18, !dbg !85
}

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

define internal void @__cwm_emit_worker_main(ptr %0, i64 %1) !dbg !86 {
entry:
  %ctx = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %ctx, align 8, !dbg !85
  %mid = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %mid, align 8, !dbg !85
  %call = call i64 @isolated_fn_count_total(), !dbg !159
  %total_fns = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %total_fns, align 8, !dbg !159
    #dbg_declare(ptr %total_fns, !88, !DIExpression(), !160)
  %mod_fn_indices = alloca i64, align 8, !dbg !161
  %call1 = call i64 @List.new(), !dbg !161
  store i64 %call1, ptr %mod_fn_indices, align 8, !dbg !161
    #dbg_declare(ptr %mod_fn_indices, !89, !DIExpression(), !162)
  %fi = alloca i64, align 8, !dbg !163
  store i64 0, ptr %fi, align 8, !dbg !163
    #dbg_declare(ptr %fi, !90, !DIExpression(), !164)
  br label %while.cond, !dbg !165

while.cond:                                       ; preds = %merge, %entry
  %fi2 = load i64, ptr %fi, align 8, !dbg !165
  %lt = icmp slt i64 %fi2, %call, !dbg !165
  %lt.i64 = zext i1 %lt to i64, !dbg !165
  %cond = trunc i64 %lt.i64 to i1, !dbg !165
  br i1 %cond, label %while.body, label %while.end, !dbg !165

while.body:                                       ; preds = %while.cond
  %fi3 = load i64, ptr %fi, align 8, !dbg !165
  %call4 = call i64 @isolated_fn_module_id_at(i64 %fi3), !dbg !165
  %mid5 = load i64, ptr %mid, align 8, !dbg !165
  %eq = icmp eq i64 %call4, %mid5, !dbg !165
  %eq.i64 = zext i1 %eq to i64, !dbg !165
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !165
  br i1 %cond6, label %then, label %else, !dbg !165

while.end:                                        ; preds = %while.cond
  %mod_fn_indices11 = load i64, ptr %mod_fn_indices, align 8, !dbg !166
  %call12 = call i64 @List.len(i64 %mod_fn_indices11), !dbg !166
  %fn_count = alloca i64, align 8, !dbg !166
  store i64 %call12, ptr %fn_count, align 8, !dbg !166
    #dbg_declare(ptr %fn_count, !91, !DIExpression(), !167)
  %eq13 = icmp eq i64 %call12, 0, !dbg !166
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !166
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !166
  br i1 %cond15, label %then16, label %else17, !dbg !166

then:                                             ; preds = %while.body
  %mod_fn_indices7 = load i64, ptr %mod_fn_indices, align 8, !dbg !165
  %fi8 = load i64, ptr %fi, align 8, !dbg !165
  %call9 = call i64 @List.push(i64 %mod_fn_indices7, i64 %fi8), !dbg !165
  br label %merge, !dbg !165

else:                                             ; preds = %while.body
  br label %merge, !dbg !165

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !165
  %fi10 = load i64, ptr %fi, align 8, !dbg !168
  %add = add i64 %fi10, 1, !dbg !168
  store i64 %add, ptr %fi, align 8, !dbg !168
  br label %while.cond, !dbg !168

then16:                                           ; preds = %while.end
  ret void, !dbg !169

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !169

merge18:                                          ; preds = %else17
  %mid19 = load i64, ptr %mid, align 8, !dbg !170
  %call20 = call ptr @digit_str(i64 %mid19), !dbg !170
  %r.nat = ptrtoint ptr %call20 to i64, !dbg !170
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !170
  %call21 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !170
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !170
  %fn_name = alloca i64, align 8, !dbg !170
  store i64 %r.nat22, ptr %fn_name, align 8, !dbg !170
    #dbg_declare(ptr %fn_name, !92, !DIExpression(), !171)
  %params = alloca i64, align 8, !dbg !172
  %call23 = call i64 @List.new(), !dbg !172
  store i64 %call23, ptr %params, align 8, !dbg !172
    #dbg_declare(ptr %params, !93, !DIExpression(), !173)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !174
  %xm.ptr = inttoptr i64 %ctx24 to ptr, !dbg !174
  %fget = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr), !dbg !174
  %params25 = load i64, ptr %params, align 8, !dbg !174
  %call26 = call i64 @vela_make_fn_type_typed(i64 %fget, i64 %params25, i64 0), !dbg !174
  %fn_ty = alloca i64, align 8, !dbg !174
  store i64 %call26, ptr %fn_ty, align 8, !dbg !174
    #dbg_declare(ptr %fn_ty, !94, !DIExpression(), !175)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !176
  %fget29 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr28), !dbg !176
  %a.ptr30 = inttoptr i64 %r.nat22 to ptr, !dbg !176
  %call31 = call i64 @LLVMAddFunction(i64 %fget29, ptr %a.ptr30, i64 %call26), !dbg !176
  %fn_val = alloca i64, align 8, !dbg !176
  store i64 %call31, ptr %fn_val, align 8, !dbg !176
    #dbg_declare(ptr %fn_val, !95, !DIExpression(), !177)
  call void @LLVMSetLinkage(i64 %call31, i64 0), !dbg !176
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !178
  %fget34 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr33), !dbg !178
  %call35 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget34, i64 %call31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !178
  %entry_bb = alloca i64, align 8, !dbg !178
  store i64 %call35, ptr %entry_bb, align 8, !dbg !178
    #dbg_declare(ptr %entry_bb, !96, !DIExpression(), !179)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !180
  %fget38 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr37), !dbg !180
  %call39 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget38, i64 %call31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !180
  %loop_bb = alloca i64, align 8, !dbg !180
  store i64 %call39, ptr %loop_bb, align 8, !dbg !180
    #dbg_declare(ptr %loop_bb, !97, !DIExpression(), !181)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !182
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !182
  %fget42 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr41), !dbg !182
  %call43 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget42, i64 %call31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !182
  %dispatch_bb = alloca i64, align 8, !dbg !182
  store i64 %call43, ptr %dispatch_bb, align 8, !dbg !182
    #dbg_declare(ptr %dispatch_bb, !98, !DIExpression(), !183)
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !184
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !184
  %fget46 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr45), !dbg !184
  %call47 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget46, i64 %call31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !184
  %unknown_bb = alloca i64, align 8, !dbg !184
  store i64 %call47, ptr %unknown_bb, align 8, !dbg !184
    #dbg_declare(ptr %unknown_bb, !99, !DIExpression(), !185)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !186
  %xm.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !186
  %fget50 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr49), !dbg !186
  %call51 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget50, i64 %call31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !186
  %exit_bb = alloca i64, align 8, !dbg !186
  store i64 %call51, ptr %exit_bb, align 8, !dbg !186
    #dbg_declare(ptr %exit_bb, !100, !DIExpression(), !187)
  %fn_bbs = alloca i64, align 8, !dbg !188
  %call52 = call i64 @List.new(), !dbg !188
  store i64 %call52, ptr %fn_bbs, align 8, !dbg !188
    #dbg_declare(ptr %fn_bbs, !101, !DIExpression(), !189)
  %bi = alloca i64, align 8, !dbg !190
  store i64 0, ptr %bi, align 8, !dbg !190
    #dbg_declare(ptr %bi, !102, !DIExpression(), !191)
  br label %while.cond53, !dbg !192

while.cond53:                                     ; preds = %while.body54, %merge18
  %bi56 = load i64, ptr %bi, align 8, !dbg !192
  %lt57 = icmp slt i64 %bi56, %call12, !dbg !192
  %lt.i6458 = zext i1 %lt57 to i64, !dbg !192
  %cond59 = trunc i64 %lt.i6458 to i1, !dbg !192
  br i1 %cond59, label %while.body54, label %while.end55, !dbg !192

while.body54:                                     ; preds = %while.cond53
  %bi60 = load i64, ptr %bi, align 8, !dbg !193
  %call61 = call ptr @digit_str(i64 %bi60), !dbg !193
  %r.nat62 = ptrtoint ptr %call61 to i64, !dbg !193
  %a.ptr63 = inttoptr i64 %r.nat62 to ptr, !dbg !193
  %call64 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), ptr %a.ptr63), !dbg !193
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !193
  %bb_name = alloca i64, align 8, !dbg !193
  store i64 %r.nat65, ptr %bb_name, align 8, !dbg !193
    #dbg_declare(ptr %bb_name, !103, !DIExpression(), !194)
  %fn_bbs66 = load i64, ptr %fn_bbs, align 8, !dbg !193
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !193
  %fget69 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr68), !dbg !193
  %a.ptr70 = inttoptr i64 %r.nat65 to ptr, !dbg !193
  %call71 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget69, i64 %call31, ptr %a.ptr70), !dbg !193
  %call72 = call i64 @List.push(i64 %fn_bbs66, i64 %call71), !dbg !193
  %bi73 = load i64, ptr %bi, align 8, !dbg !195
  %add74 = add i64 %bi73, 1, !dbg !195
  store i64 %add74, ptr %bi, align 8, !dbg !195
  br label %while.cond53, !dbg !195

while.end55:                                      ; preds = %while.cond53
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !196
  %a.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !196
  %call77 = call i64 @__cwm_get_i64_fn(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !196
  %recv_fn = alloca i64, align 8, !dbg !196
  store i64 %call77, ptr %recv_fn, align 8, !dbg !196
    #dbg_declare(ptr %recv_fn, !104, !DIExpression(), !197)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !198
  %a.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !198
  %call80 = call i64 @__cwm_get_i64_fn(ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !198
  %wait_fn = alloca i64, align 8, !dbg !198
  store i64 %call80, ptr %wait_fn, align 8, !dbg !198
    #dbg_declare(ptr %wait_fn, !105, !DIExpression(), !199)
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !200
  %a.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !200
  %call83 = call i64 @__cwm_get_i64_i64_fn(ptr %a.ptr82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !200
  %read_fid_fn = alloca i64, align 8, !dbg !200
  store i64 %call83, ptr %read_fid_fn, align 8, !dbg !200
    #dbg_declare(ptr %read_fid_fn, !106, !DIExpression(), !201)
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !202
  %a.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !202
  %call86 = call i64 @__cwm_get_i64_i64_i64_fn(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !202
  %read_arg_fn = alloca i64, align 8, !dbg !202
  store i64 %call86, ptr %read_arg_fn, align 8, !dbg !202
    #dbg_declare(ptr %read_arg_fn, !107, !DIExpression(), !203)
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !204
  %a.ptr88 = inttoptr i64 %ctx87 to ptr, !dbg !204
  %call89 = call i64 @__cwm_get_void_3i64_fn(ptr %a.ptr88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !204
  %write_reply_fn = alloca i64, align 8, !dbg !204
  store i64 %call89, ptr %write_reply_fn, align 8, !dbg !204
    #dbg_declare(ptr %write_reply_fn, !108, !DIExpression(), !205)
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !206
  %a.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !206
  %call92 = call i64 @__cwm_get_void_fn(ptr %a.ptr91, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !206
  %signal_fn = alloca i64, align 8, !dbg !206
  store i64 %call92, ptr %signal_fn, align 8, !dbg !206
    #dbg_declare(ptr %signal_fn, !109, !DIExpression(), !207)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !208
  %a.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !208
  %call95 = call i64 @__cwm_get_exit_fn(ptr %a.ptr94), !dbg !208
  %exit_fn = alloca i64, align 8, !dbg !208
  store i64 %call95, ptr %exit_fn, align 8, !dbg !208
    #dbg_declare(ptr %exit_fn, !110, !DIExpression(), !209)
  %no_params = alloca i64, align 8, !dbg !210
  %call96 = call i64 @List.new(), !dbg !210
  store i64 %call96, ptr %no_params, align 8, !dbg !210
    #dbg_declare(ptr %no_params, !111, !DIExpression(), !211)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !212
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !212
  %fget99 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr98), !dbg !212
  %no_params100 = load i64, ptr %no_params, align 8, !dbg !212
  %call101 = call i64 @vela_make_fn_type_typed(i64 %fget99, i64 %no_params100, i64 0), !dbg !212
  %void_void_ty = alloca i64, align 8, !dbg !212
  store i64 %call101, ptr %void_void_ty, align 8, !dbg !212
    #dbg_declare(ptr %void_void_ty, !112, !DIExpression(), !213)
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !214
  %xm.ptr103 = inttoptr i64 %ctx102 to ptr, !dbg !214
  %fget104 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr103), !dbg !214
  %no_params105 = load i64, ptr %no_params, align 8, !dbg !214
  %call106 = call i64 @vela_make_fn_type_typed(i64 %fget104, i64 %no_params105, i64 0), !dbg !214
  %i64_void_ty = alloca i64, align 8, !dbg !214
  store i64 %call106, ptr %i64_void_ty, align 8, !dbg !214
    #dbg_declare(ptr %i64_void_ty, !113, !DIExpression(), !215)
  %one_i64_p = alloca i64, align 8, !dbg !216
  %call107 = call i64 @List.new(), !dbg !216
  store i64 %call107, ptr %one_i64_p, align 8, !dbg !216
    #dbg_declare(ptr %one_i64_p, !114, !DIExpression(), !217)
  %one_i64_p108 = load i64, ptr %one_i64_p, align 8, !dbg !216
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !216
  %xm.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !216
  %fget111 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr110), !dbg !216
  %call112 = call i64 @List.push(i64 %one_i64_p108, i64 %fget111), !dbg !216
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !218
  %xm.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !218
  %fget115 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr114), !dbg !218
  %one_i64_p116 = load i64, ptr %one_i64_p, align 8, !dbg !218
  %call117 = call i64 @vela_make_fn_type_typed(i64 %fget115, i64 %one_i64_p116, i64 0), !dbg !218
  %i64_i64_ty = alloca i64, align 8, !dbg !218
  store i64 %call117, ptr %i64_i64_ty, align 8, !dbg !218
    #dbg_declare(ptr %i64_i64_ty, !115, !DIExpression(), !219)
  %two_i64_p = alloca i64, align 8, !dbg !220
  %call118 = call i64 @List.new(), !dbg !220
  store i64 %call118, ptr %two_i64_p, align 8, !dbg !220
    #dbg_declare(ptr %two_i64_p, !116, !DIExpression(), !221)
  %two_i64_p119 = load i64, ptr %two_i64_p, align 8, !dbg !220
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !220
  %xm.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !220
  %fget122 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr121), !dbg !220
  %call123 = call i64 @List.push(i64 %two_i64_p119, i64 %fget122), !dbg !220
  %two_i64_p124 = load i64, ptr %two_i64_p, align 8, !dbg !220
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !220
  %xm.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !220
  %fget127 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr126), !dbg !220
  %call128 = call i64 @List.push(i64 %two_i64_p124, i64 %fget127), !dbg !220
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !222
  %xm.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !222
  %fget131 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr130), !dbg !222
  %two_i64_p132 = load i64, ptr %two_i64_p, align 8, !dbg !222
  %call133 = call i64 @vela_make_fn_type_typed(i64 %fget131, i64 %two_i64_p132, i64 0), !dbg !222
  %i64_2i64_ty = alloca i64, align 8, !dbg !222
  store i64 %call133, ptr %i64_2i64_ty, align 8, !dbg !222
    #dbg_declare(ptr %i64_2i64_ty, !117, !DIExpression(), !223)
  %three_i64_p = alloca i64, align 8, !dbg !224
  %call134 = call i64 @List.new(), !dbg !224
  store i64 %call134, ptr %three_i64_p, align 8, !dbg !224
    #dbg_declare(ptr %three_i64_p, !118, !DIExpression(), !225)
  %three_i64_p135 = load i64, ptr %three_i64_p, align 8, !dbg !224
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !224
  %fget138 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr137), !dbg !224
  %call139 = call i64 @List.push(i64 %three_i64_p135, i64 %fget138), !dbg !224
  %three_i64_p140 = load i64, ptr %three_i64_p, align 8, !dbg !224
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !224
  %fget143 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr142), !dbg !224
  %call144 = call i64 @List.push(i64 %three_i64_p140, i64 %fget143), !dbg !224
  %three_i64_p145 = load i64, ptr %three_i64_p, align 8, !dbg !224
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !224
  %fget148 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr147), !dbg !224
  %call149 = call i64 @List.push(i64 %three_i64_p145, i64 %fget148), !dbg !224
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !226
  %fget152 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr151), !dbg !226
  %three_i64_p153 = load i64, ptr %three_i64_p, align 8, !dbg !226
  %call154 = call i64 @vela_make_fn_type_typed(i64 %fget152, i64 %three_i64_p153, i64 0), !dbg !226
  %void_3i64_ty = alloca i64, align 8, !dbg !226
  store i64 %call154, ptr %void_3i64_ty, align 8, !dbg !226
    #dbg_declare(ptr %void_3i64_ty, !119, !DIExpression(), !227)
  %exit_params = alloca i64, align 8, !dbg !228
  %call155 = call i64 @List.new(), !dbg !228
  store i64 %call155, ptr %exit_params, align 8, !dbg !228
    #dbg_declare(ptr %exit_params, !120, !DIExpression(), !229)
  %exit_params156 = load i64, ptr %exit_params, align 8, !dbg !228
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !228
  %xm.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !228
  %fget159 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr158), !dbg !228
  %call160 = call i64 @List.push(i64 %exit_params156, i64 %fget159), !dbg !228
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !230
  %xm.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !230
  %fget163 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr162), !dbg !230
  %exit_params164 = load i64, ptr %exit_params, align 8, !dbg !230
  %call165 = call i64 @vela_make_fn_type_typed(i64 %fget163, i64 %exit_params164, i64 0), !dbg !230
  %void_i32_ty = alloca i64, align 8, !dbg !230
  store i64 %call165, ptr %void_i32_ty, align 8, !dbg !230
    #dbg_declare(ptr %void_i32_ty, !121, !DIExpression(), !231)
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !230
  %xm.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !230
  %fget168 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr167), !dbg !230
  call void @LLVMPositionBuilderAtEnd(i64 %fget168, i64 %call35), !dbg !230
  %recv_args = alloca i64, align 8, !dbg !232
  %call169 = call i64 @List.new(), !dbg !232
  store i64 %call169, ptr %recv_args, align 8, !dbg !232
    #dbg_declare(ptr %recv_args, !122, !DIExpression(), !233)
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !234
  %fget172 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr171), !dbg !234
  %recv_args173 = load i64, ptr %recv_args, align 8, !dbg !234
  %call174 = call i64 @vela_build_call(i64 %fget172, i64 %call106, i64 %call77, i64 %recv_args173, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !234
  %shmem = alloca i64, align 8, !dbg !234
  store i64 %call174, ptr %shmem, align 8, !dbg !234
    #dbg_declare(ptr %shmem, !123, !DIExpression(), !235)
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !234
  %fget177 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr176), !dbg !234
  %call178 = call i64 @LLVMBuildBr(i64 %fget177, i64 %call39), !dbg !234
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr180 = inttoptr i64 %ctx179 to ptr, !dbg !234
  %fget181 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr180), !dbg !234
  call void @LLVMPositionBuilderAtEnd(i64 %fget181, i64 %call39), !dbg !234
  %wait_args = alloca i64, align 8, !dbg !236
  %call182 = call i64 @List.new(), !dbg !236
  store i64 %call182, ptr %wait_args, align 8, !dbg !236
    #dbg_declare(ptr %wait_args, !124, !DIExpression(), !237)
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !238
  %xm.ptr184 = inttoptr i64 %ctx183 to ptr, !dbg !238
  %fget185 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr184), !dbg !238
  %wait_args186 = load i64, ptr %wait_args, align 8, !dbg !238
  %call187 = call i64 @vela_build_call(i64 %fget185, i64 %call106, i64 %call80, i64 %wait_args186, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !238
  %wait_rc = alloca i64, align 8, !dbg !238
  store i64 %call187, ptr %wait_rc, align 8, !dbg !238
    #dbg_declare(ptr %wait_rc, !125, !DIExpression(), !239)
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !240
  %xm.ptr189 = inttoptr i64 %ctx188 to ptr, !dbg !240
  %fget190 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr189), !dbg !240
  %call191 = call i64 @LLVMConstInt(i64 %fget190, i64 0, i64 0), !dbg !240
  %zero = alloca i64, align 8, !dbg !240
  store i64 %call191, ptr %zero, align 8, !dbg !240
    #dbg_declare(ptr %zero, !126, !DIExpression(), !241)
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !242
  %fget194 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr193), !dbg !242
  %call195 = call i64 @LLVMBuildICmp(i64 %fget194, i64 40, i64 %call187, i64 %call191, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !242
  %is_eof = alloca i64, align 8, !dbg !242
  store i64 %call195, ptr %is_eof, align 8, !dbg !242
    #dbg_declare(ptr %is_eof, !127, !DIExpression(), !243)
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !242
  %fget198 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr197), !dbg !242
  %call199 = call i64 @LLVMBuildCondBr(i64 %fget198, i64 %call195, i64 %call51, i64 %call43), !dbg !242
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr201 = inttoptr i64 %ctx200 to ptr, !dbg !242
  %fget202 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr201), !dbg !242
  call void @LLVMPositionBuilderAtEnd(i64 %fget202, i64 %call43), !dbg !242
  %fid_args = alloca i64, align 8, !dbg !244
  %call203 = call i64 @List.new(), !dbg !244
  store i64 %call203, ptr %fid_args, align 8, !dbg !244
    #dbg_declare(ptr %fid_args, !128, !DIExpression(), !245)
  %fid_args204 = load i64, ptr %fid_args, align 8, !dbg !244
  %call205 = call i64 @List.push(i64 %fid_args204, i64 %call174), !dbg !244
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !246
  %xm.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !246
  %fget208 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr207), !dbg !246
  %fid_args209 = load i64, ptr %fid_args, align 8, !dbg !246
  %call210 = call i64 @vela_build_call(i64 %fget208, i64 %call117, i64 %call83, i64 %fid_args209, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %fn_id = alloca i64, align 8, !dbg !246
  store i64 %call210, ptr %fn_id, align 8, !dbg !246
    #dbg_declare(ptr %fn_id, !129, !DIExpression(), !247)
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !248
  %xm.ptr212 = inttoptr i64 %ctx211 to ptr, !dbg !248
  %fget213 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr212), !dbg !248
  %call214 = call i64 @LLVMBuildSwitch(i64 %fget213, i64 %call210, i64 %call47, i64 %call12), !dbg !248
  %sw = alloca i64, align 8, !dbg !248
  store i64 %call214, ptr %sw, align 8, !dbg !248
    #dbg_declare(ptr %sw, !130, !DIExpression(), !249)
  %ci = alloca i64, align 8, !dbg !250
  store i64 0, ptr %ci, align 8, !dbg !250
    #dbg_declare(ptr %ci, !131, !DIExpression(), !251)
  br label %while.cond215, !dbg !252

while.cond215:                                    ; preds = %while.body216, %while.end55
  %ci218 = load i64, ptr %ci, align 8, !dbg !252
  %lt219 = icmp slt i64 %ci218, %call12, !dbg !252
  %lt.i64220 = zext i1 %lt219 to i64, !dbg !252
  %cond221 = trunc i64 %lt.i64220 to i1, !dbg !252
  br i1 %cond221, label %while.body216, label %while.end217, !dbg !252

while.body216:                                    ; preds = %while.cond215
  %mod_fn_indices222 = load i64, ptr %mod_fn_indices, align 8, !dbg !253
  %ci223 = load i64, ptr %ci, align 8, !dbg !253
  %idx = call i64 @List.__index(i64 %mod_fn_indices222, i64 %ci223), !dbg !253
  %global_idx = alloca i64, align 8, !dbg !253
  store i64 %idx, ptr %global_idx, align 8, !dbg !253
    #dbg_declare(ptr %global_idx, !132, !DIExpression(), !254)
  %call224 = call i64 @isolated_fn_id_at(i64 %idx), !dbg !255
  %fid_val = alloca i64, align 8, !dbg !255
  store i64 %call224, ptr %fid_val, align 8, !dbg !255
    #dbg_declare(ptr %fid_val, !133, !DIExpression(), !256)
  %ctx225 = load i64, ptr %ctx, align 8, !dbg !257
  %xm.ptr226 = inttoptr i64 %ctx225 to ptr, !dbg !257
  %fget227 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr226), !dbg !257
  %call228 = call i64 @LLVMConstInt(i64 %fget227, i64 %call224, i64 0), !dbg !257
  %case_val = alloca i64, align 8, !dbg !257
  store i64 %call228, ptr %case_val, align 8, !dbg !257
    #dbg_declare(ptr %case_val, !134, !DIExpression(), !258)
  %fn_bbs229 = load i64, ptr %fn_bbs, align 8, !dbg !257
  %ci230 = load i64, ptr %ci, align 8, !dbg !257
  %idx231 = call i64 @List.__index(i64 %fn_bbs229, i64 %ci230), !dbg !257
  call void @LLVMAddCase(i64 %call214, i64 %call228, i64 %idx231), !dbg !257
  %ci232 = load i64, ptr %ci, align 8, !dbg !259
  %add233 = add i64 %ci232, 1, !dbg !259
  store i64 %add233, ptr %ci, align 8, !dbg !259
  br label %while.cond215, !dbg !259

while.end217:                                     ; preds = %while.cond215
  %di = alloca i64, align 8, !dbg !260
  store i64 0, ptr %di, align 8, !dbg !260
    #dbg_declare(ptr %di, !135, !DIExpression(), !261)
  br label %while.cond234, !dbg !262

while.cond234:                                    ; preds = %merge369, %while.end217
  %di237 = load i64, ptr %di, align 8, !dbg !262
  %lt238 = icmp slt i64 %di237, %call12, !dbg !262
  %lt.i64239 = zext i1 %lt238 to i64, !dbg !262
  %cond240 = trunc i64 %lt.i64239 to i1, !dbg !262
  br i1 %cond240, label %while.body235, label %while.end236, !dbg !262

while.body235:                                    ; preds = %while.cond234
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !262
  %fget243 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr242), !dbg !262
  %fn_bbs244 = load i64, ptr %fn_bbs, align 8, !dbg !262
  %di245 = load i64, ptr %di, align 8, !dbg !262
  %idx246 = call i64 @List.__index(i64 %fn_bbs244, i64 %di245), !dbg !262
  call void @LLVMPositionBuilderAtEnd(i64 %fget243, i64 %idx246), !dbg !262
  %mod_fn_indices247 = load i64, ptr %mod_fn_indices, align 8, !dbg !263
  %di248 = load i64, ptr %di, align 8, !dbg !263
  %idx249 = call i64 @List.__index(i64 %mod_fn_indices247, i64 %di248), !dbg !263
  %global_idx250 = alloca i64, align 8, !dbg !263
  store i64 %idx249, ptr %global_idx250, align 8, !dbg !263
    #dbg_declare(ptr %global_idx250, !136, !DIExpression(), !264)
  %call251 = call ptr @isolated_fn_name_at(i64 %idx249), !dbg !265
  %r.nat252 = ptrtoint ptr %call251 to i64, !dbg !265
  %c_name = alloca i64, align 8, !dbg !265
  store i64 %r.nat252, ptr %c_name, align 8, !dbg !265
    #dbg_declare(ptr %c_name, !137, !DIExpression(), !266)
  %call253 = call i64 @isolated_fn_argc_at(i64 %idx249), !dbg !267
  %argc = alloca i64, align 8, !dbg !267
  store i64 %call253, ptr %argc, align 8, !dbg !267
    #dbg_declare(ptr %argc, !138, !DIExpression(), !268)
  %call254 = call i64 @isolated_fn_has_ret_at(i64 %idx249), !dbg !269
  %has_ret = alloca i64, align 8, !dbg !269
  store i64 %call254, ptr %has_ret, align 8, !dbg !269
    #dbg_declare(ptr %has_ret, !139, !DIExpression(), !270)
  %arg_vals = alloca i64, align 8, !dbg !271
  %call255 = call i64 @List.new(), !dbg !271
  store i64 %call255, ptr %arg_vals, align 8, !dbg !271
    #dbg_declare(ptr %arg_vals, !140, !DIExpression(), !272)
  %ai = alloca i64, align 8, !dbg !273
  store i64 0, ptr %ai, align 8, !dbg !273
    #dbg_declare(ptr %ai, !141, !DIExpression(), !274)
  br label %while.cond256, !dbg !275

while.end236:                                     ; preds = %while.cond234
  %ctx412 = load i64, ptr %ctx, align 8, !dbg !276
  %xm.ptr413 = inttoptr i64 %ctx412 to ptr, !dbg !276
  %fget414 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr413), !dbg !276
  call void @LLVMPositionBuilderAtEnd(i64 %fget414, i64 %call47), !dbg !276
  %unk_wr_args = alloca i64, align 8, !dbg !277
  %call415 = call i64 @List.new(), !dbg !277
  store i64 %call415, ptr %unk_wr_args, align 8, !dbg !277
    #dbg_declare(ptr %unk_wr_args, !156, !DIExpression(), !278)
  %unk_wr_args416 = load i64, ptr %unk_wr_args, align 8, !dbg !277
  %call417 = call i64 @List.push(i64 %unk_wr_args416, i64 %call174), !dbg !277
  %unk_wr_args418 = load i64, ptr %unk_wr_args, align 8, !dbg !277
  %ctx419 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr420 = inttoptr i64 %ctx419 to ptr, !dbg !277
  %fget421 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr420), !dbg !277
  %call422 = call i64 @LLVMConstInt(i64 %fget421, i64 0, i64 0), !dbg !277
  %call423 = call i64 @List.push(i64 %unk_wr_args418, i64 %call422), !dbg !277
  %unk_wr_args424 = load i64, ptr %unk_wr_args, align 8, !dbg !277
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !277
  %fget427 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr426), !dbg !277
  %call428 = call i64 @LLVMConstInt(i64 %fget427, i64 1, i64 0), !dbg !277
  %call429 = call i64 @List.push(i64 %unk_wr_args424, i64 %call428), !dbg !277
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr431 = inttoptr i64 %ctx430 to ptr, !dbg !277
  %fget432 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr431), !dbg !277
  %unk_wr_args433 = load i64, ptr %unk_wr_args, align 8, !dbg !277
  %call434 = call i64 @vela_build_call(i64 %fget432, i64 %call154, i64 %call89, i64 %unk_wr_args433, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !277
  %unk_sig_args = alloca i64, align 8, !dbg !279
  %call435 = call i64 @List.new(), !dbg !279
  store i64 %call435, ptr %unk_sig_args, align 8, !dbg !279
    #dbg_declare(ptr %unk_sig_args, !157, !DIExpression(), !280)
  %ctx436 = load i64, ptr %ctx, align 8, !dbg !279
  %xm.ptr437 = inttoptr i64 %ctx436 to ptr, !dbg !279
  %fget438 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr437), !dbg !279
  %unk_sig_args439 = load i64, ptr %unk_sig_args, align 8, !dbg !279
  %call440 = call i64 @vela_build_call(i64 %fget438, i64 %call101, i64 %call92, i64 %unk_sig_args439, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !279
  %ctx441 = load i64, ptr %ctx, align 8, !dbg !279
  %xm.ptr442 = inttoptr i64 %ctx441 to ptr, !dbg !279
  %fget443 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr442), !dbg !279
  %call444 = call i64 @LLVMBuildBr(i64 %fget443, i64 %call39), !dbg !279
  %ctx445 = load i64, ptr %ctx, align 8, !dbg !279
  %xm.ptr446 = inttoptr i64 %ctx445 to ptr, !dbg !279
  %fget447 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr446), !dbg !279
  call void @LLVMPositionBuilderAtEnd(i64 %fget447, i64 %call51), !dbg !279
  %exit_args = alloca i64, align 8, !dbg !281
  %call448 = call i64 @List.new(), !dbg !281
  store i64 %call448, ptr %exit_args, align 8, !dbg !281
    #dbg_declare(ptr %exit_args, !158, !DIExpression(), !282)
  %exit_args449 = load i64, ptr %exit_args, align 8, !dbg !281
  %ctx450 = load i64, ptr %ctx, align 8, !dbg !281
  %xm.ptr451 = inttoptr i64 %ctx450 to ptr, !dbg !281
  %fget452 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr451), !dbg !281
  %call453 = call i64 @LLVMConstInt(i64 %fget452, i64 0, i64 0), !dbg !281
  %call454 = call i64 @List.push(i64 %exit_args449, i64 %call453), !dbg !281
  %ctx455 = load i64, ptr %ctx, align 8, !dbg !281
  %xm.ptr456 = inttoptr i64 %ctx455 to ptr, !dbg !281
  %fget457 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr456), !dbg !281
  %exit_args458 = load i64, ptr %exit_args, align 8, !dbg !281
  %call459 = call i64 @vela_build_call(i64 %fget457, i64 %call165, i64 %call95, i64 %exit_args458, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %ctx460 = load i64, ptr %ctx, align 8, !dbg !281
  %xm.ptr461 = inttoptr i64 %ctx460 to ptr, !dbg !281
  %fget462 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr461), !dbg !281
  %call463 = call i64 @LLVMBuildRetVoid(i64 %fget462), !dbg !281
  ret void, !dbg !281

while.cond256:                                    ; preds = %while.body257, %while.body235
  %ai259 = load i64, ptr %ai, align 8, !dbg !275
  %lt260 = icmp slt i64 %ai259, %call253, !dbg !275
  %lt.i64261 = zext i1 %lt260 to i64, !dbg !275
  %cond262 = trunc i64 %lt.i64261 to i1, !dbg !275
  br i1 %cond262, label %while.body257, label %while.end258, !dbg !275

while.body257:                                    ; preds = %while.cond256
  %ra_args = alloca i64, align 8, !dbg !283
  %call263 = call i64 @List.new(), !dbg !283
  store i64 %call263, ptr %ra_args, align 8, !dbg !283
    #dbg_declare(ptr %ra_args, !142, !DIExpression(), !284)
  %ra_args264 = load i64, ptr %ra_args, align 8, !dbg !283
  %call265 = call i64 @List.push(i64 %ra_args264, i64 %call174), !dbg !283
  %ra_args266 = load i64, ptr %ra_args, align 8, !dbg !283
  %ctx267 = load i64, ptr %ctx, align 8, !dbg !283
  %xm.ptr268 = inttoptr i64 %ctx267 to ptr, !dbg !283
  %fget269 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr268), !dbg !283
  %ai270 = load i64, ptr %ai, align 8, !dbg !283
  %call271 = call i64 @LLVMConstInt(i64 %fget269, i64 %ai270, i64 0), !dbg !283
  %call272 = call i64 @List.push(i64 %ra_args266, i64 %call271), !dbg !283
  %ctx273 = load i64, ptr %ctx, align 8, !dbg !285
  %xm.ptr274 = inttoptr i64 %ctx273 to ptr, !dbg !285
  %fget275 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr274), !dbg !285
  %ra_args276 = load i64, ptr %ra_args, align 8, !dbg !285
  %call277 = call i64 @vela_build_call(i64 %fget275, i64 %call133, i64 %call86, i64 %ra_args276, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !285
  %av = alloca i64, align 8, !dbg !285
  store i64 %call277, ptr %av, align 8, !dbg !285
    #dbg_declare(ptr %av, !143, !DIExpression(), !286)
  %arg_vals278 = load i64, ptr %arg_vals, align 8, !dbg !285
  %call279 = call i64 @List.push(i64 %arg_vals278, i64 %call277), !dbg !285
  %ai280 = load i64, ptr %ai, align 8, !dbg !287
  %add281 = add i64 %ai280, 1, !dbg !287
  store i64 %add281, ptr %ai, align 8, !dbg !287
  br label %while.cond256, !dbg !287

while.end258:                                     ; preds = %while.cond256
  %c_fn = alloca i64, align 8, !dbg !288
  %ctx282 = load i64, ptr %ctx, align 8, !dbg !288
  %xm.ptr283 = inttoptr i64 %ctx282 to ptr, !dbg !288
  %fget284 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr283), !dbg !288
  %a.ptr285 = inttoptr i64 %r.nat252 to ptr, !dbg !288
  %call286 = call i64 @LLVMGetNamedFunction(i64 %fget284, ptr %a.ptr285), !dbg !288
  store i64 %call286, ptr %c_fn, align 8, !dbg !288
    #dbg_declare(ptr %c_fn, !144, !DIExpression(), !289)
  %c_fn287 = load i64, ptr %c_fn, align 8, !dbg !288
  %eq288 = icmp eq i64 %c_fn287, 0, !dbg !288
  %eq.i64289 = zext i1 %eq288 to i64, !dbg !288
  %cond290 = trunc i64 %eq.i64289 to i1, !dbg !288
  br i1 %cond290, label %then291, label %else292, !dbg !288

then291:                                          ; preds = %while.end258
  %c_params = alloca i64, align 8, !dbg !290
  %call294 = call i64 @List.new(), !dbg !290
  store i64 %call294, ptr %c_params, align 8, !dbg !290
    #dbg_declare(ptr %c_params, !145, !DIExpression(), !291)
  %cp = alloca i64, align 8, !dbg !292
  store i64 0, ptr %cp, align 8, !dbg !292
    #dbg_declare(ptr %cp, !146, !DIExpression(), !293)
  br label %while.cond295, !dbg !294

else292:                                          ; preds = %while.end258
  br label %merge293, !dbg !295

merge293:                                         ; preds = %else292, %merge317
  %ifval330 = phi i64 [ %call329, %merge317 ], [ 0, %else292 ], !dbg !295
  %call_params = alloca i64, align 8, !dbg !296
  %call331 = call i64 @List.new(), !dbg !296
  store i64 %call331, ptr %call_params, align 8, !dbg !296
    #dbg_declare(ptr %call_params, !149, !DIExpression(), !297)
  %cpi = alloca i64, align 8, !dbg !298
  store i64 0, ptr %cpi, align 8, !dbg !298
    #dbg_declare(ptr %cpi, !150, !DIExpression(), !299)
  br label %while.cond332, !dbg !300

while.cond295:                                    ; preds = %while.body296, %then291
  %cp298 = load i64, ptr %cp, align 8, !dbg !294
  %lt299 = icmp slt i64 %cp298, %call253, !dbg !294
  %lt.i64300 = zext i1 %lt299 to i64, !dbg !294
  %cond301 = trunc i64 %lt.i64300 to i1, !dbg !294
  br i1 %cond301, label %while.body296, label %while.end297, !dbg !294

while.body296:                                    ; preds = %while.cond295
  %c_params302 = load i64, ptr %c_params, align 8, !dbg !294
  %ctx303 = load i64, ptr %ctx, align 8, !dbg !294
  %xm.ptr304 = inttoptr i64 %ctx303 to ptr, !dbg !294
  %fget305 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr304), !dbg !294
  %call306 = call i64 @List.push(i64 %c_params302, i64 %fget305), !dbg !294
  %cp307 = load i64, ptr %cp, align 8, !dbg !301
  %add308 = add i64 %cp307, 1, !dbg !301
  store i64 %add308, ptr %cp, align 8, !dbg !301
  br label %while.cond295, !dbg !301

while.end297:                                     ; preds = %while.cond295
  %c_ret_ty = alloca i64, align 8, !dbg !302
  %ctx309 = load i64, ptr %ctx, align 8, !dbg !302
  %xm.ptr310 = inttoptr i64 %ctx309 to ptr, !dbg !302
  %fget311 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr310), !dbg !302
  store i64 %fget311, ptr %c_ret_ty, align 8, !dbg !302
    #dbg_declare(ptr %c_ret_ty, !147, !DIExpression(), !303)
  %eq312 = icmp eq i64 %call254, 0, !dbg !302
  %eq.i64313 = zext i1 %eq312 to i64, !dbg !302
  %cond314 = trunc i64 %eq.i64313 to i1, !dbg !302
  br i1 %cond314, label %then315, label %else316, !dbg !302

then315:                                          ; preds = %while.end297
  %ctx318 = load i64, ptr %ctx, align 8, !dbg !304
  %xm.ptr319 = inttoptr i64 %ctx318 to ptr, !dbg !304
  %fget320 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr319), !dbg !304
  store i64 %fget320, ptr %c_ret_ty, align 8, !dbg !304
  br label %merge317, !dbg !304

else316:                                          ; preds = %while.end297
  br label %merge317, !dbg !304

merge317:                                         ; preds = %else316, %then315
  %ifval321 = phi i64 [ %fget320, %then315 ], [ 0, %else316 ], !dbg !304
  %c_ret_ty322 = load i64, ptr %c_ret_ty, align 8, !dbg !305
  %c_params323 = load i64, ptr %c_params, align 8, !dbg !305
  %call324 = call i64 @vela_make_fn_type_typed(i64 %c_ret_ty322, i64 %c_params323, i64 0), !dbg !305
  %c_fn_ty = alloca i64, align 8, !dbg !305
  store i64 %call324, ptr %c_fn_ty, align 8, !dbg !305
    #dbg_declare(ptr %c_fn_ty, !148, !DIExpression(), !306)
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !295
  %xm.ptr326 = inttoptr i64 %ctx325 to ptr, !dbg !295
  %fget327 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr326), !dbg !295
  %a.ptr328 = inttoptr i64 %r.nat252 to ptr, !dbg !295
  %call329 = call i64 @LLVMAddFunction(i64 %fget327, ptr %a.ptr328, i64 %call324), !dbg !295
  store i64 %call329, ptr %c_fn, align 8, !dbg !295
  br label %merge293, !dbg !295

while.cond332:                                    ; preds = %while.body333, %merge293
  %cpi335 = load i64, ptr %cpi, align 8, !dbg !300
  %lt336 = icmp slt i64 %cpi335, %call253, !dbg !300
  %lt.i64337 = zext i1 %lt336 to i64, !dbg !300
  %cond338 = trunc i64 %lt.i64337 to i1, !dbg !300
  br i1 %cond338, label %while.body333, label %while.end334, !dbg !300

while.body333:                                    ; preds = %while.cond332
  %call_params339 = load i64, ptr %call_params, align 8, !dbg !300
  %ctx340 = load i64, ptr %ctx, align 8, !dbg !300
  %xm.ptr341 = inttoptr i64 %ctx340 to ptr, !dbg !300
  %fget342 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr341), !dbg !300
  %call343 = call i64 @List.push(i64 %call_params339, i64 %fget342), !dbg !300
  %cpi344 = load i64, ptr %cpi, align 8, !dbg !307
  %add345 = add i64 %cpi344, 1, !dbg !307
  store i64 %add345, ptr %cpi, align 8, !dbg !307
  br label %while.cond332, !dbg !307

while.end334:                                     ; preds = %while.cond332
  %call_ret = alloca i64, align 8, !dbg !308
  %ctx346 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr347 = inttoptr i64 %ctx346 to ptr, !dbg !308
  %fget348 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr347), !dbg !308
  store i64 %fget348, ptr %call_ret, align 8, !dbg !308
    #dbg_declare(ptr %call_ret, !151, !DIExpression(), !309)
  %eq349 = icmp eq i64 %call254, 0, !dbg !308
  %eq.i64350 = zext i1 %eq349 to i64, !dbg !308
  %cond351 = trunc i64 %eq.i64350 to i1, !dbg !308
  br i1 %cond351, label %then352, label %else353, !dbg !308

then352:                                          ; preds = %while.end334
  %ctx355 = load i64, ptr %ctx, align 8, !dbg !310
  %xm.ptr356 = inttoptr i64 %ctx355 to ptr, !dbg !310
  %fget357 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr356), !dbg !310
  store i64 %fget357, ptr %call_ret, align 8, !dbg !310
  br label %merge354, !dbg !310

else353:                                          ; preds = %while.end334
  br label %merge354, !dbg !310

merge354:                                         ; preds = %else353, %then352
  %ifval358 = phi i64 [ %fget357, %then352 ], [ 0, %else353 ], !dbg !310
  %call_ret359 = load i64, ptr %call_ret, align 8, !dbg !311
  %call_params360 = load i64, ptr %call_params, align 8, !dbg !311
  %call361 = call i64 @vela_make_fn_type_typed(i64 %call_ret359, i64 %call_params360, i64 0), !dbg !311
  %call_ty = alloca i64, align 8, !dbg !311
  store i64 %call361, ptr %call_ty, align 8, !dbg !311
    #dbg_declare(ptr %call_ty, !152, !DIExpression(), !312)
  %ret_val = alloca i64, align 8, !dbg !313
  %ctx362 = load i64, ptr %ctx, align 8, !dbg !313
  %xm.ptr363 = inttoptr i64 %ctx362 to ptr, !dbg !313
  %fget364 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr363), !dbg !313
  %call365 = call i64 @LLVMConstInt(i64 %fget364, i64 0, i64 0), !dbg !313
  store i64 %call365, ptr %ret_val, align 8, !dbg !313
    #dbg_declare(ptr %ret_val, !153, !DIExpression(), !314)
  %ne = icmp ne i64 %call254, 0, !dbg !313
  %ne.i64 = zext i1 %ne to i64, !dbg !313
  %cond366 = trunc i64 %ne.i64 to i1, !dbg !313
  br i1 %cond366, label %then367, label %else368, !dbg !313

then367:                                          ; preds = %merge354
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr371 = inttoptr i64 %ctx370 to ptr, !dbg !315
  %fget372 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr371), !dbg !315
  %c_fn373 = load i64, ptr %c_fn, align 8, !dbg !315
  %arg_vals374 = load i64, ptr %arg_vals, align 8, !dbg !315
  %call375 = call i64 @vela_build_call(i64 %fget372, i64 %call361, i64 %c_fn373, i64 %arg_vals374, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !315
  store i64 %call375, ptr %ret_val, align 8, !dbg !315
  br label %merge369, !dbg !315

else368:                                          ; preds = %merge354
  %ctx376 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr377 = inttoptr i64 %ctx376 to ptr, !dbg !315
  %fget378 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr377), !dbg !315
  %c_fn379 = load i64, ptr %c_fn, align 8, !dbg !315
  %arg_vals380 = load i64, ptr %arg_vals, align 8, !dbg !315
  %call381 = call i64 @vela_build_call(i64 %fget378, i64 %call361, i64 %c_fn379, i64 %arg_vals380, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !315
  br label %merge369, !dbg !315

merge369:                                         ; preds = %else368, %then367
  %ifval382 = phi i64 [ %call375, %then367 ], [ %call381, %else368 ], !dbg !315
  %wr_args = alloca i64, align 8, !dbg !316
  %call383 = call i64 @List.new(), !dbg !316
  store i64 %call383, ptr %wr_args, align 8, !dbg !316
    #dbg_declare(ptr %wr_args, !154, !DIExpression(), !317)
  %wr_args384 = load i64, ptr %wr_args, align 8, !dbg !316
  %call385 = call i64 @List.push(i64 %wr_args384, i64 %call174), !dbg !316
  %wr_args386 = load i64, ptr %wr_args, align 8, !dbg !316
  %ret_val387 = load i64, ptr %ret_val, align 8, !dbg !316
  %call388 = call i64 @List.push(i64 %wr_args386, i64 %ret_val387), !dbg !316
  %wr_args389 = load i64, ptr %wr_args, align 8, !dbg !316
  %ctx390 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr391 = inttoptr i64 %ctx390 to ptr, !dbg !316
  %fget392 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr391), !dbg !316
  %call393 = call i64 @LLVMConstInt(i64 %fget392, i64 0, i64 0), !dbg !316
  %call394 = call i64 @List.push(i64 %wr_args389, i64 %call393), !dbg !316
  %ctx395 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr396 = inttoptr i64 %ctx395 to ptr, !dbg !316
  %fget397 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr396), !dbg !316
  %wr_args398 = load i64, ptr %wr_args, align 8, !dbg !316
  %call399 = call i64 @vela_build_call(i64 %fget397, i64 %call154, i64 %call89, i64 %wr_args398, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !316
  %sig_args = alloca i64, align 8, !dbg !318
  %call400 = call i64 @List.new(), !dbg !318
  store i64 %call400, ptr %sig_args, align 8, !dbg !318
    #dbg_declare(ptr %sig_args, !155, !DIExpression(), !319)
  %ctx401 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr402 = inttoptr i64 %ctx401 to ptr, !dbg !318
  %fget403 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr402), !dbg !318
  %sig_args404 = load i64, ptr %sig_args, align 8, !dbg !318
  %call405 = call i64 @vela_build_call(i64 %fget403, i64 %call101, i64 %call92, i64 %sig_args404, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !318
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr407 = inttoptr i64 %ctx406 to ptr, !dbg !318
  %fget408 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr407), !dbg !318
  %call409 = call i64 @LLVMBuildBr(i64 %fget408, i64 %call39), !dbg !318
  %di410 = load i64, ptr %di, align 8, !dbg !276
  %add411 = add i64 %di410, 1, !dbg !276
  store i64 %add411, ptr %di, align 8, !dbg !276
  br label %while.cond234, !dbg !276
}

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @List.__index(i64, i64)

define internal void @__cwm_emit_dispatcher(ptr %0, i64 %1) !dbg !320 {
entry:
  %ctx = alloca ptr, align 8, !dbg !281
  store ptr %0, ptr %ctx, align 8, !dbg !281
  %n_modules = alloca i64, align 8, !dbg !281
  store i64 %1, ptr %n_modules, align 8, !dbg !281
  %fn_name = alloca i64, align 8, !dbg !340
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !340
    #dbg_declare(ptr %fn_name, !322, !DIExpression(), !341)
  %params = alloca i64, align 8, !dbg !342
  %call = call i64 @List.new(), !dbg !342
  store i64 %call, ptr %params, align 8, !dbg !342
    #dbg_declare(ptr %params, !323, !DIExpression(), !343)
  %params1 = load i64, ptr %params, align 8, !dbg !342
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !342
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !342
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !342
  %call3 = call i64 @List.push(i64 %params1, i64 %fget), !dbg !342
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !344
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !344
  %fget6 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr5), !dbg !344
  %params7 = load i64, ptr %params, align 8, !dbg !344
  %call8 = call i64 @vela_make_fn_type_typed(i64 %fget6, i64 %params7, i64 0), !dbg !344
  %fn_ty = alloca i64, align 8, !dbg !344
  store i64 %call8, ptr %fn_ty, align 8, !dbg !344
    #dbg_declare(ptr %fn_ty, !324, !DIExpression(), !345)
  %fn_val = alloca i64, align 8, !dbg !346
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !346
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !346
  %fget11 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr10), !dbg !346
  %call12 = call i64 @LLVMGetNamedFunction(i64 %fget11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !346
  store i64 %call12, ptr %fn_val, align 8, !dbg !346
    #dbg_declare(ptr %fn_val, !325, !DIExpression(), !347)
  %fn_val13 = load i64, ptr %fn_val, align 8, !dbg !346
  %eq = icmp eq i64 %fn_val13, 0, !dbg !346
  %eq.i64 = zext i1 %eq to i64, !dbg !346
  %cond = trunc i64 %eq.i64 to i1, !dbg !346
  br i1 %cond, label %then, label %else, !dbg !346

then:                                             ; preds = %entry
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !348
  %fget16 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr15), !dbg !348
  %call17 = call i64 @LLVMAddFunction(i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), i64 %call8), !dbg !348
  store i64 %call17, ptr %fn_val, align 8, !dbg !348
  br label %merge, !dbg !348

else:                                             ; preds = %entry
  br label %merge, !dbg !348

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !348
  %fn_val18 = load i64, ptr %fn_val, align 8, !dbg !348
  call void @LLVMSetLinkage(i64 %fn_val18, i64 0), !dbg !348
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !349
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !349
  %fget21 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr20), !dbg !349
  %fn_val22 = load i64, ptr %fn_val, align 8, !dbg !349
  %call23 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget21, i64 %fn_val22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !349
  %entry_bb = alloca i64, align 8, !dbg !349
  store i64 %call23, ptr %entry_bb, align 8, !dbg !349
    #dbg_declare(ptr %entry_bb, !326, !DIExpression(), !350)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !351
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !351
  %fget26 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr25), !dbg !351
  %fn_val27 = load i64, ptr %fn_val, align 8, !dbg !351
  %call28 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget26, i64 %fn_val27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %default_bb = alloca i64, align 8, !dbg !351
  store i64 %call28, ptr %default_bb, align 8, !dbg !351
    #dbg_declare(ptr %default_bb, !327, !DIExpression(), !352)
  %mod_bbs = alloca i64, align 8, !dbg !353
  %call29 = call i64 @List.new(), !dbg !353
  store i64 %call29, ptr %mod_bbs, align 8, !dbg !353
    #dbg_declare(ptr %mod_bbs, !328, !DIExpression(), !354)
  %mi = alloca i64, align 8, !dbg !355
  store i64 0, ptr %mi, align 8, !dbg !355
    #dbg_declare(ptr %mi, !329, !DIExpression(), !356)
  br label %while.cond, !dbg !357

while.cond:                                       ; preds = %while.body, %merge
  %mi30 = load i64, ptr %mi, align 8, !dbg !357
  %n_modules31 = load i64, ptr %n_modules, align 8, !dbg !357
  %lt = icmp slt i64 %mi30, %n_modules31, !dbg !357
  %lt.i64 = zext i1 %lt to i64, !dbg !357
  %cond32 = trunc i64 %lt.i64 to i1, !dbg !357
  br i1 %cond32, label %while.body, label %while.end, !dbg !357

while.body:                                       ; preds = %while.cond
  %mi33 = load i64, ptr %mi, align 8, !dbg !358
  %call34 = call ptr @digit_str(i64 %mi33), !dbg !358
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !358
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !358
  %call35 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !358
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !358
  %bb_name = alloca i64, align 8, !dbg !358
  store i64 %r.nat36, ptr %bb_name, align 8, !dbg !358
    #dbg_declare(ptr %bb_name, !330, !DIExpression(), !359)
  %mod_bbs37 = load i64, ptr %mod_bbs, align 8, !dbg !358
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !358
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !358
  %fget40 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr39), !dbg !358
  %fn_val41 = load i64, ptr %fn_val, align 8, !dbg !358
  %a.ptr42 = inttoptr i64 %r.nat36 to ptr, !dbg !358
  %call43 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget40, i64 %fn_val41, ptr %a.ptr42), !dbg !358
  %call44 = call i64 @List.push(i64 %mod_bbs37, i64 %call43), !dbg !358
  %mi45 = load i64, ptr %mi, align 8, !dbg !360
  %add = add i64 %mi45, 1, !dbg !360
  store i64 %add, ptr %mi, align 8, !dbg !360
  br label %while.cond, !dbg !360

while.end:                                        ; preds = %while.cond
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !360
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !360
  %fget48 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr47), !dbg !360
  call void @LLVMPositionBuilderAtEnd(i64 %fget48, i64 %call23), !dbg !360
  %fn_val49 = load i64, ptr %fn_val, align 8, !dbg !361
  %call50 = call i64 @__cwm_get_param(i64 %fn_val49, i64 0), !dbg !361
  %mid_param = alloca i64, align 8, !dbg !361
  store i64 %call50, ptr %mid_param, align 8, !dbg !361
    #dbg_declare(ptr %mid_param, !331, !DIExpression(), !362)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !363
  %fget53 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr52), !dbg !363
  %n_modules54 = load i64, ptr %n_modules, align 8, !dbg !363
  %call55 = call i64 @LLVMBuildSwitch(i64 %fget53, i64 %call50, i64 %call28, i64 %n_modules54), !dbg !363
  %sw = alloca i64, align 8, !dbg !363
  store i64 %call55, ptr %sw, align 8, !dbg !363
    #dbg_declare(ptr %sw, !332, !DIExpression(), !364)
  %si = alloca i64, align 8, !dbg !365
  store i64 0, ptr %si, align 8, !dbg !365
    #dbg_declare(ptr %si, !333, !DIExpression(), !366)
  br label %while.cond56, !dbg !367

while.cond56:                                     ; preds = %while.body57, %while.end
  %si59 = load i64, ptr %si, align 8, !dbg !367
  %n_modules60 = load i64, ptr %n_modules, align 8, !dbg !367
  %lt61 = icmp slt i64 %si59, %n_modules60, !dbg !367
  %lt.i6462 = zext i1 %lt61 to i64, !dbg !367
  %cond63 = trunc i64 %lt.i6462 to i1, !dbg !367
  br i1 %cond63, label %while.body57, label %while.end58, !dbg !367

while.body57:                                     ; preds = %while.cond56
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !368
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !368
  %fget66 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr65), !dbg !368
  %si67 = load i64, ptr %si, align 8, !dbg !368
  %call68 = call i64 @LLVMConstInt(i64 %fget66, i64 %si67, i64 0), !dbg !368
  %case_val = alloca i64, align 8, !dbg !368
  store i64 %call68, ptr %case_val, align 8, !dbg !368
    #dbg_declare(ptr %case_val, !334, !DIExpression(), !369)
  %mod_bbs69 = load i64, ptr %mod_bbs, align 8, !dbg !368
  %si70 = load i64, ptr %si, align 8, !dbg !368
  %idx = call i64 @List.__index(i64 %mod_bbs69, i64 %si70), !dbg !368
  call void @LLVMAddCase(i64 %call55, i64 %call68, i64 %idx), !dbg !368
  %si71 = load i64, ptr %si, align 8, !dbg !370
  %add72 = add i64 %si71, 1, !dbg !370
  store i64 %add72, ptr %si, align 8, !dbg !370
  br label %while.cond56, !dbg !370

while.end58:                                      ; preds = %while.cond56
  %ri = alloca i64, align 8, !dbg !371
  store i64 0, ptr %ri, align 8, !dbg !371
    #dbg_declare(ptr %ri, !335, !DIExpression(), !372)
  br label %while.cond73, !dbg !373

while.cond73:                                     ; preds = %while.body74, %while.end58
  %ri76 = load i64, ptr %ri, align 8, !dbg !373
  %n_modules77 = load i64, ptr %n_modules, align 8, !dbg !373
  %lt78 = icmp slt i64 %ri76, %n_modules77, !dbg !373
  %lt.i6479 = zext i1 %lt78 to i64, !dbg !373
  %cond80 = trunc i64 %lt.i6479 to i1, !dbg !373
  br i1 %cond80, label %while.body74, label %while.end75, !dbg !373

while.body74:                                     ; preds = %while.cond73
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !373
  %xm.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !373
  %fget83 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr82), !dbg !373
  %mod_bbs84 = load i64, ptr %mod_bbs, align 8, !dbg !373
  %ri85 = load i64, ptr %ri, align 8, !dbg !373
  %idx86 = call i64 @List.__index(i64 %mod_bbs84, i64 %ri85), !dbg !373
  call void @LLVMPositionBuilderAtEnd(i64 %fget83, i64 %idx86), !dbg !373
  %ri87 = load i64, ptr %ri, align 8, !dbg !374
  %call88 = call ptr @digit_str(i64 %ri87), !dbg !374
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !374
  %a.ptr90 = inttoptr i64 %r.nat89 to ptr, !dbg !374
  %call91 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr %a.ptr90), !dbg !374
  %r.nat92 = ptrtoint ptr %call91 to i64, !dbg !374
  %wm_name = alloca i64, align 8, !dbg !374
  store i64 %r.nat92, ptr %wm_name, align 8, !dbg !374
    #dbg_declare(ptr %wm_name, !336, !DIExpression(), !375)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !376
  %a.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !376
  %a.ptr95 = inttoptr i64 %r.nat92 to ptr, !dbg !376
  %call96 = call i64 @__cwm_get_void_fn(ptr %a.ptr94, ptr %a.ptr95), !dbg !376
  %wm_fn = alloca i64, align 8, !dbg !376
  store i64 %call96, ptr %wm_fn, align 8, !dbg !376
    #dbg_declare(ptr %wm_fn, !337, !DIExpression(), !377)
  %no_args = alloca i64, align 8, !dbg !378
  %call97 = call i64 @List.new(), !dbg !378
  store i64 %call97, ptr %no_args, align 8, !dbg !378
    #dbg_declare(ptr %no_args, !338, !DIExpression(), !379)
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !380
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !380
  %fget100 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr99), !dbg !380
  %no_args101 = load i64, ptr %no_args, align 8, !dbg !380
  %call102 = call i64 @vela_make_fn_type_typed(i64 %fget100, i64 %no_args101, i64 0), !dbg !380
  %void_ty = alloca i64, align 8, !dbg !380
  store i64 %call102, ptr %void_ty, align 8, !dbg !380
    #dbg_declare(ptr %void_ty, !339, !DIExpression(), !381)
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !380
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !380
  %fget105 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr104), !dbg !380
  %no_args106 = load i64, ptr %no_args, align 8, !dbg !380
  %call107 = call i64 @vela_build_call(i64 %fget105, i64 %call102, i64 %call96, i64 %no_args106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !380
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !380
  %xm.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !380
  %fget110 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr109), !dbg !380
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !380
  %xm.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !380
  %fget113 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr112), !dbg !380
  %call114 = call i64 @LLVMConstInt(i64 %fget113, i64 0, i64 0), !dbg !380
  %call115 = call i64 @LLVMBuildRet(i64 %fget110, i64 %call114), !dbg !380
  %ri116 = load i64, ptr %ri, align 8, !dbg !382
  %add117 = add i64 %ri116, 1, !dbg !382
  store i64 %add117, ptr %ri, align 8, !dbg !382
  br label %while.cond73, !dbg !382

while.end75:                                      ; preds = %while.cond73
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !382
  %xm.ptr119 = inttoptr i64 %ctx118 to ptr, !dbg !382
  %fget120 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr119), !dbg !382
  call void @LLVMPositionBuilderAtEnd(i64 %fget120, i64 %call28), !dbg !382
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !382
  %xm.ptr122 = inttoptr i64 %ctx121 to ptr, !dbg !382
  %fget123 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr122), !dbg !382
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !382
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !382
  %fget126 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr125), !dbg !382
  %call127 = call i64 @LLVMConstInt(i64 %fget126, i64 1, i64 0), !dbg !382
  %call128 = call i64 @LLVMBuildRet(i64 %fget123, i64 %call127), !dbg !382
  ret void, !dbg !382
}

define internal i64 @__cwm_get_param(i64 %0, i64 %1) !dbg !383 {
entry:
  %fn_val = alloca i64, align 8, !dbg !382
  store i64 %0, ptr %fn_val, align 8, !dbg !382
  %idx = alloca i64, align 8, !dbg !382
  store i64 %1, ptr %idx, align 8, !dbg !382
  %fn_val1 = load i64, ptr %fn_val, align 8, !dbg !384
  %idx2 = load i64, ptr %idx, align 8, !dbg !384
  %call = call i64 @LLVMGetParam(i64 %fn_val1, i64 %idx2), !dbg !384
  ret i64 %call, !dbg !384
}

declare i64 @LLVMGetParam(i64, i64)

define void @emit_isolated_worker_mains(ptr %0) !dbg !385 {
entry:
  %ctx = alloca ptr, align 8, !dbg !384
  store ptr %0, ptr %ctx, align 8, !dbg !384
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !389
  %call = call i64 @CodegenCtx.isolated_module_count(i64 %ctx1), !dbg !389
  %n = alloca i64, align 8, !dbg !389
  store i64 %call, ptr %n, align 8, !dbg !389
    #dbg_declare(ptr %n, !387, !DIExpression(), !390)
  %eq = icmp eq i64 %call, 0, !dbg !389
  %eq.i64 = zext i1 %eq to i64, !dbg !389
  %cond = trunc i64 %eq.i64 to i1, !dbg !389
  br i1 %cond, label %then, label %else, !dbg !389

then:                                             ; preds = %entry
  ret void, !dbg !391

else:                                             ; preds = %entry
  br label %merge, !dbg !391

merge:                                            ; preds = %else
  %mid = alloca i64, align 8, !dbg !392
  store i64 0, ptr %mid, align 8, !dbg !392
    #dbg_declare(ptr %mid, !388, !DIExpression(), !393)
  br label %while.cond, !dbg !394

while.cond:                                       ; preds = %while.body, %merge
  %mid2 = load i64, ptr %mid, align 8, !dbg !394
  %lt = icmp slt i64 %mid2, %call, !dbg !394
  %lt.i64 = zext i1 %lt to i64, !dbg !394
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !394
  br i1 %cond3, label %while.body, label %while.end, !dbg !394

while.body:                                       ; preds = %while.cond
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !394
  %mid5 = load i64, ptr %mid, align 8, !dbg !394
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !394
  call void @__cwm_emit_worker_main(ptr %a.ptr, i64 %mid5), !dbg !394
  %mid6 = load i64, ptr %mid, align 8, !dbg !395
  %add = add i64 %mid6, 1, !dbg !395
  store i64 %add, ptr %mid, align 8, !dbg !395
  br label %while.cond, !dbg !395

while.end:                                        ; preds = %while.cond
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !395
  %a.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !395
  call void @__cwm_emit_dispatcher(ptr %a.ptr8, i64 %call), !dbg !395
  ret void, !dbg !395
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
!11 = !DILocation(line: 53, scope: !2)
!12 = !DILocation(line: 54, column: 22, scope: !2)
!13 = !DILocation(line: 55, column: 5, scope: !2)
!14 = !DILocation(line: 55, scope: !2)
!15 = !DILocation(line: 56, column: 5, scope: !2)
!16 = !DILocation(line: 56, scope: !2)
!17 = !DILocation(line: 57, column: 5, scope: !2)
!18 = distinct !DISubprogram(name: "__cwm_get_i64_fn", linkageName: "__cwm_get_i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21, !22}
!20 = !DILocalVariable(name: "fn_val", scope: !18, file: !1, line: 62, type: !7)
!21 = !DILocalVariable(name: "params", scope: !18, file: !1, line: 64, type: !7)
!22 = !DILocalVariable(name: "ty", scope: !18, file: !1, line: 65, type: !7)
!23 = !DILocation(line: 62, column: 5, scope: !18)
!24 = !DILocation(line: 62, scope: !18)
!25 = !DILocation(line: 63, column: 22, scope: !18)
!26 = !DILocation(line: 64, column: 5, scope: !18)
!27 = !DILocation(line: 64, scope: !18)
!28 = !DILocation(line: 65, column: 5, scope: !18)
!29 = !DILocation(line: 65, scope: !18)
!30 = !DILocation(line: 66, column: 5, scope: !18)
!31 = distinct !DISubprogram(name: "__cwm_get_i64_i64_fn", linkageName: "__cwm_get_i64_i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34, !35}
!33 = !DILocalVariable(name: "fn_val", scope: !31, file: !1, line: 71, type: !7)
!34 = !DILocalVariable(name: "params", scope: !31, file: !1, line: 73, type: !7)
!35 = !DILocalVariable(name: "ty", scope: !31, file: !1, line: 75, type: !7)
!36 = !DILocation(line: 71, column: 5, scope: !31)
!37 = !DILocation(line: 71, scope: !31)
!38 = !DILocation(line: 72, column: 22, scope: !31)
!39 = !DILocation(line: 73, column: 5, scope: !31)
!40 = !DILocation(line: 73, scope: !31)
!41 = !DILocation(line: 75, column: 5, scope: !31)
!42 = !DILocation(line: 75, scope: !31)
!43 = !DILocation(line: 76, column: 5, scope: !31)
!44 = distinct !DISubprogram(name: "__cwm_get_i64_i64_i64_fn", linkageName: "__cwm_get_i64_i64_i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48}
!46 = !DILocalVariable(name: "fn_val", scope: !44, file: !1, line: 81, type: !7)
!47 = !DILocalVariable(name: "params", scope: !44, file: !1, line: 83, type: !7)
!48 = !DILocalVariable(name: "ty", scope: !44, file: !1, line: 86, type: !7)
!49 = !DILocation(line: 81, column: 5, scope: !44)
!50 = !DILocation(line: 81, scope: !44)
!51 = !DILocation(line: 82, column: 22, scope: !44)
!52 = !DILocation(line: 83, column: 5, scope: !44)
!53 = !DILocation(line: 83, scope: !44)
!54 = !DILocation(line: 86, column: 5, scope: !44)
!55 = !DILocation(line: 86, scope: !44)
!56 = !DILocation(line: 87, column: 5, scope: !44)
!57 = distinct !DISubprogram(name: "__cwm_get_void_3i64_fn", linkageName: "__cwm_get_void_3i64_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59, !60, !61}
!59 = !DILocalVariable(name: "fn_val", scope: !57, file: !1, line: 92, type: !7)
!60 = !DILocalVariable(name: "params", scope: !57, file: !1, line: 94, type: !7)
!61 = !DILocalVariable(name: "ty", scope: !57, file: !1, line: 98, type: !7)
!62 = !DILocation(line: 92, column: 5, scope: !57)
!63 = !DILocation(line: 92, scope: !57)
!64 = !DILocation(line: 93, column: 22, scope: !57)
!65 = !DILocation(line: 94, column: 5, scope: !57)
!66 = !DILocation(line: 94, scope: !57)
!67 = !DILocation(line: 98, column: 5, scope: !57)
!68 = !DILocation(line: 98, scope: !57)
!69 = !DILocation(line: 99, column: 5, scope: !57)
!70 = distinct !DISubprogram(name: "__cwm_get_exit_fn", linkageName: "__cwm_get_exit_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74, !75}
!72 = !DILocalVariable(name: "name", scope: !70, file: !1, line: 104, type: !7)
!73 = !DILocalVariable(name: "fn_val", scope: !70, file: !1, line: 105, type: !7)
!74 = !DILocalVariable(name: "params", scope: !70, file: !1, line: 107, type: !7)
!75 = !DILocalVariable(name: "ty", scope: !70, file: !1, line: 109, type: !7)
!76 = !DILocation(line: 104, column: 5, scope: !70)
!77 = !DILocation(line: 104, scope: !70)
!78 = !DILocation(line: 105, column: 5, scope: !70)
!79 = !DILocation(line: 105, scope: !70)
!80 = !DILocation(line: 106, column: 22, scope: !70)
!81 = !DILocation(line: 107, column: 5, scope: !70)
!82 = !DILocation(line: 107, scope: !70)
!83 = !DILocation(line: 109, column: 5, scope: !70)
!84 = !DILocation(line: 109, scope: !70)
!85 = !DILocation(line: 110, column: 5, scope: !70)
!86 = distinct !DISubprogram(name: "__cwm_emit_worker_main", linkageName: "__cwm_emit_worker_main", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158}
!88 = !DILocalVariable(name: "total_fns", scope: !86, file: !1, line: 116, type: !7)
!89 = !DILocalVariable(name: "mod_fn_indices", scope: !86, file: !1, line: 117, type: !7)
!90 = !DILocalVariable(name: "fi", scope: !86, file: !1, line: 118, type: !7)
!91 = !DILocalVariable(name: "fn_count", scope: !86, file: !1, line: 125, type: !7)
!92 = !DILocalVariable(name: "fn_name", scope: !86, file: !1, line: 129, type: !7)
!93 = !DILocalVariable(name: "params", scope: !86, file: !1, line: 130, type: !7)
!94 = !DILocalVariable(name: "fn_ty", scope: !86, file: !1, line: 131, type: !7)
!95 = !DILocalVariable(name: "fn_val", scope: !86, file: !1, line: 132, type: !7)
!96 = !DILocalVariable(name: "entry_bb", scope: !86, file: !1, line: 136, type: !7)
!97 = !DILocalVariable(name: "loop_bb", scope: !86, file: !1, line: 137, type: !7)
!98 = !DILocalVariable(name: "dispatch_bb", scope: !86, file: !1, line: 138, type: !7)
!99 = !DILocalVariable(name: "unknown_bb", scope: !86, file: !1, line: 139, type: !7)
!100 = !DILocalVariable(name: "exit_bb", scope: !86, file: !1, line: 140, type: !7)
!101 = !DILocalVariable(name: "fn_bbs", scope: !86, file: !1, line: 143, type: !7)
!102 = !DILocalVariable(name: "bi", scope: !86, file: !1, line: 144, type: !7)
!103 = !DILocalVariable(name: "bb_name", scope: !86, file: !1, line: 146, type: !7)
!104 = !DILocalVariable(name: "recv_fn", scope: !86, file: !1, line: 152, type: !7)
!105 = !DILocalVariable(name: "wait_fn", scope: !86, file: !1, line: 153, type: !7)
!106 = !DILocalVariable(name: "read_fid_fn", scope: !86, file: !1, line: 154, type: !7)
!107 = !DILocalVariable(name: "read_arg_fn", scope: !86, file: !1, line: 155, type: !7)
!108 = !DILocalVariable(name: "write_reply_fn", scope: !86, file: !1, line: 156, type: !7)
!109 = !DILocalVariable(name: "signal_fn", scope: !86, file: !1, line: 157, type: !7)
!110 = !DILocalVariable(name: "exit_fn", scope: !86, file: !1, line: 158, type: !7)
!111 = !DILocalVariable(name: "no_params", scope: !86, file: !1, line: 161, type: !7)
!112 = !DILocalVariable(name: "void_void_ty", scope: !86, file: !1, line: 162, type: !7)
!113 = !DILocalVariable(name: "i64_void_ty", scope: !86, file: !1, line: 163, type: !7)
!114 = !DILocalVariable(name: "one_i64_p", scope: !86, file: !1, line: 164, type: !7)
!115 = !DILocalVariable(name: "i64_i64_ty", scope: !86, file: !1, line: 166, type: !7)
!116 = !DILocalVariable(name: "two_i64_p", scope: !86, file: !1, line: 167, type: !7)
!117 = !DILocalVariable(name: "i64_2i64_ty", scope: !86, file: !1, line: 170, type: !7)
!118 = !DILocalVariable(name: "three_i64_p", scope: !86, file: !1, line: 171, type: !7)
!119 = !DILocalVariable(name: "void_3i64_ty", scope: !86, file: !1, line: 175, type: !7)
!120 = !DILocalVariable(name: "exit_params", scope: !86, file: !1, line: 176, type: !7)
!121 = !DILocalVariable(name: "void_i32_ty", scope: !86, file: !1, line: 178, type: !7)
!122 = !DILocalVariable(name: "recv_args", scope: !86, file: !1, line: 182, type: !7)
!123 = !DILocalVariable(name: "shmem", scope: !86, file: !1, line: 183, type: !7)
!124 = !DILocalVariable(name: "wait_args", scope: !86, file: !1, line: 188, type: !7)
!125 = !DILocalVariable(name: "wait_rc", scope: !86, file: !1, line: 189, type: !7)
!126 = !DILocalVariable(name: "zero", scope: !86, file: !1, line: 190, type: !7)
!127 = !DILocalVariable(name: "is_eof", scope: !86, file: !1, line: 191, type: !7)
!128 = !DILocalVariable(name: "fid_args", scope: !86, file: !1, line: 196, type: !7)
!129 = !DILocalVariable(name: "fn_id", scope: !86, file: !1, line: 198, type: !7)
!130 = !DILocalVariable(name: "sw", scope: !86, file: !1, line: 199, type: !7)
!131 = !DILocalVariable(name: "ci", scope: !86, file: !1, line: 200, type: !7)
!132 = !DILocalVariable(name: "global_idx", scope: !86, file: !1, line: 202, type: !7)
!133 = !DILocalVariable(name: "fid_val", scope: !86, file: !1, line: 203, type: !7)
!134 = !DILocalVariable(name: "case_val", scope: !86, file: !1, line: 204, type: !7)
!135 = !DILocalVariable(name: "di", scope: !86, file: !1, line: 210, type: !7)
!136 = !DILocalVariable(name: "global_idx", scope: !86, file: !1, line: 213, type: !7)
!137 = !DILocalVariable(name: "c_name", scope: !86, file: !1, line: 214, type: !7)
!138 = !DILocalVariable(name: "argc", scope: !86, file: !1, line: 215, type: !7)
!139 = !DILocalVariable(name: "has_ret", scope: !86, file: !1, line: 216, type: !7)
!140 = !DILocalVariable(name: "arg_vals", scope: !86, file: !1, line: 219, type: !7)
!141 = !DILocalVariable(name: "ai", scope: !86, file: !1, line: 220, type: !7)
!142 = !DILocalVariable(name: "ra_args", scope: !86, file: !1, line: 222, type: !7)
!143 = !DILocalVariable(name: "av", scope: !86, file: !1, line: 225, type: !7)
!144 = !DILocalVariable(name: "c_fn", scope: !86, file: !1, line: 232, type: !7)
!145 = !DILocalVariable(name: "c_params", scope: !86, file: !1, line: 235, type: !7)
!146 = !DILocalVariable(name: "cp", scope: !86, file: !1, line: 236, type: !7)
!147 = !DILocalVariable(name: "c_ret_ty", scope: !86, file: !1, line: 241, type: !7)
!148 = !DILocalVariable(name: "c_fn_ty", scope: !86, file: !1, line: 243, type: !7)
!149 = !DILocalVariable(name: "call_params", scope: !86, file: !1, line: 252, type: !7)
!150 = !DILocalVariable(name: "cpi", scope: !86, file: !1, line: 253, type: !7)
!151 = !DILocalVariable(name: "call_ret", scope: !86, file: !1, line: 258, type: !7)
!152 = !DILocalVariable(name: "call_ty", scope: !86, file: !1, line: 260, type: !7)
!153 = !DILocalVariable(name: "ret_val", scope: !86, file: !1, line: 263, type: !7)
!154 = !DILocalVariable(name: "wr_args", scope: !86, file: !1, line: 275, type: !7)
!155 = !DILocalVariable(name: "sig_args", scope: !86, file: !1, line: 282, type: !7)
!156 = !DILocalVariable(name: "unk_wr_args", scope: !86, file: !1, line: 291, type: !7)
!157 = !DILocalVariable(name: "unk_sig_args", scope: !86, file: !1, line: 296, type: !7)
!158 = !DILocalVariable(name: "exit_args", scope: !86, file: !1, line: 302, type: !7)
!159 = !DILocation(line: 116, column: 5, scope: !86)
!160 = !DILocation(line: 116, scope: !86)
!161 = !DILocation(line: 117, column: 5, scope: !86)
!162 = !DILocation(line: 117, scope: !86)
!163 = !DILocation(line: 118, column: 5, scope: !86)
!164 = !DILocation(line: 118, scope: !86)
!165 = !DILocation(line: 119, column: 5, scope: !86)
!166 = !DILocation(line: 125, column: 5, scope: !86)
!167 = !DILocation(line: 125, scope: !86)
!168 = !DILocation(line: 123, column: 12, scope: !86)
!169 = !DILocation(line: 126, column: 24, scope: !86)
!170 = !DILocation(line: 129, column: 5, scope: !86)
!171 = !DILocation(line: 129, scope: !86)
!172 = !DILocation(line: 130, column: 5, scope: !86)
!173 = !DILocation(line: 130, scope: !86)
!174 = !DILocation(line: 131, column: 5, scope: !86)
!175 = !DILocation(line: 131, scope: !86)
!176 = !DILocation(line: 132, column: 5, scope: !86)
!177 = !DILocation(line: 132, scope: !86)
!178 = !DILocation(line: 136, column: 5, scope: !86)
!179 = !DILocation(line: 136, scope: !86)
!180 = !DILocation(line: 137, column: 5, scope: !86)
!181 = !DILocation(line: 137, scope: !86)
!182 = !DILocation(line: 138, column: 5, scope: !86)
!183 = !DILocation(line: 138, scope: !86)
!184 = !DILocation(line: 139, column: 5, scope: !86)
!185 = !DILocation(line: 139, scope: !86)
!186 = !DILocation(line: 140, column: 5, scope: !86)
!187 = !DILocation(line: 140, scope: !86)
!188 = !DILocation(line: 143, column: 5, scope: !86)
!189 = !DILocation(line: 143, scope: !86)
!190 = !DILocation(line: 144, column: 5, scope: !86)
!191 = !DILocation(line: 144, scope: !86)
!192 = !DILocation(line: 145, column: 5, scope: !86)
!193 = !DILocation(line: 146, column: 9, scope: !86)
!194 = !DILocation(line: 146, scope: !86)
!195 = !DILocation(line: 148, column: 12, scope: !86)
!196 = !DILocation(line: 152, column: 5, scope: !86)
!197 = !DILocation(line: 152, scope: !86)
!198 = !DILocation(line: 153, column: 5, scope: !86)
!199 = !DILocation(line: 153, scope: !86)
!200 = !DILocation(line: 154, column: 5, scope: !86)
!201 = !DILocation(line: 154, scope: !86)
!202 = !DILocation(line: 155, column: 5, scope: !86)
!203 = !DILocation(line: 155, scope: !86)
!204 = !DILocation(line: 156, column: 5, scope: !86)
!205 = !DILocation(line: 156, scope: !86)
!206 = !DILocation(line: 157, column: 5, scope: !86)
!207 = !DILocation(line: 157, scope: !86)
!208 = !DILocation(line: 158, column: 5, scope: !86)
!209 = !DILocation(line: 158, scope: !86)
!210 = !DILocation(line: 161, column: 5, scope: !86)
!211 = !DILocation(line: 161, scope: !86)
!212 = !DILocation(line: 162, column: 5, scope: !86)
!213 = !DILocation(line: 162, scope: !86)
!214 = !DILocation(line: 163, column: 5, scope: !86)
!215 = !DILocation(line: 163, scope: !86)
!216 = !DILocation(line: 164, column: 5, scope: !86)
!217 = !DILocation(line: 164, scope: !86)
!218 = !DILocation(line: 166, column: 5, scope: !86)
!219 = !DILocation(line: 166, scope: !86)
!220 = !DILocation(line: 167, column: 5, scope: !86)
!221 = !DILocation(line: 167, scope: !86)
!222 = !DILocation(line: 170, column: 5, scope: !86)
!223 = !DILocation(line: 170, scope: !86)
!224 = !DILocation(line: 171, column: 5, scope: !86)
!225 = !DILocation(line: 171, scope: !86)
!226 = !DILocation(line: 175, column: 5, scope: !86)
!227 = !DILocation(line: 175, scope: !86)
!228 = !DILocation(line: 176, column: 5, scope: !86)
!229 = !DILocation(line: 176, scope: !86)
!230 = !DILocation(line: 178, column: 5, scope: !86)
!231 = !DILocation(line: 178, scope: !86)
!232 = !DILocation(line: 182, column: 5, scope: !86)
!233 = !DILocation(line: 182, scope: !86)
!234 = !DILocation(line: 183, column: 5, scope: !86)
!235 = !DILocation(line: 183, scope: !86)
!236 = !DILocation(line: 188, column: 5, scope: !86)
!237 = !DILocation(line: 188, scope: !86)
!238 = !DILocation(line: 189, column: 5, scope: !86)
!239 = !DILocation(line: 189, scope: !86)
!240 = !DILocation(line: 190, column: 5, scope: !86)
!241 = !DILocation(line: 190, scope: !86)
!242 = !DILocation(line: 191, column: 5, scope: !86)
!243 = !DILocation(line: 191, scope: !86)
!244 = !DILocation(line: 196, column: 5, scope: !86)
!245 = !DILocation(line: 196, scope: !86)
!246 = !DILocation(line: 198, column: 5, scope: !86)
!247 = !DILocation(line: 198, scope: !86)
!248 = !DILocation(line: 199, column: 5, scope: !86)
!249 = !DILocation(line: 199, scope: !86)
!250 = !DILocation(line: 200, column: 5, scope: !86)
!251 = !DILocation(line: 200, scope: !86)
!252 = !DILocation(line: 201, column: 5, scope: !86)
!253 = !DILocation(line: 202, column: 9, scope: !86)
!254 = !DILocation(line: 202, scope: !86)
!255 = !DILocation(line: 203, column: 9, scope: !86)
!256 = !DILocation(line: 203, scope: !86)
!257 = !DILocation(line: 204, column: 9, scope: !86)
!258 = !DILocation(line: 204, scope: !86)
!259 = !DILocation(line: 206, column: 12, scope: !86)
!260 = !DILocation(line: 210, column: 5, scope: !86)
!261 = !DILocation(line: 210, scope: !86)
!262 = !DILocation(line: 211, column: 5, scope: !86)
!263 = !DILocation(line: 213, column: 9, scope: !86)
!264 = !DILocation(line: 213, scope: !86)
!265 = !DILocation(line: 214, column: 9, scope: !86)
!266 = !DILocation(line: 214, scope: !86)
!267 = !DILocation(line: 215, column: 9, scope: !86)
!268 = !DILocation(line: 215, scope: !86)
!269 = !DILocation(line: 216, column: 9, scope: !86)
!270 = !DILocation(line: 216, scope: !86)
!271 = !DILocation(line: 219, column: 9, scope: !86)
!272 = !DILocation(line: 219, scope: !86)
!273 = !DILocation(line: 220, column: 9, scope: !86)
!274 = !DILocation(line: 220, scope: !86)
!275 = !DILocation(line: 221, column: 9, scope: !86)
!276 = !DILocation(line: 286, column: 12, scope: !86)
!277 = !DILocation(line: 291, column: 5, scope: !86)
!278 = !DILocation(line: 291, scope: !86)
!279 = !DILocation(line: 296, column: 5, scope: !86)
!280 = !DILocation(line: 296, scope: !86)
!281 = !DILocation(line: 302, column: 5, scope: !86)
!282 = !DILocation(line: 302, scope: !86)
!283 = !DILocation(line: 222, column: 13, scope: !86)
!284 = !DILocation(line: 222, scope: !86)
!285 = !DILocation(line: 225, column: 13, scope: !86)
!286 = !DILocation(line: 225, scope: !86)
!287 = !DILocation(line: 227, column: 16, scope: !86)
!288 = !DILocation(line: 232, column: 9, scope: !86)
!289 = !DILocation(line: 232, scope: !86)
!290 = !DILocation(line: 235, column: 13, scope: !86)
!291 = !DILocation(line: 235, scope: !86)
!292 = !DILocation(line: 236, column: 13, scope: !86)
!293 = !DILocation(line: 236, scope: !86)
!294 = !DILocation(line: 237, column: 13, scope: !86)
!295 = !DILocation(line: 244, column: 18, scope: !86)
!296 = !DILocation(line: 252, column: 9, scope: !86)
!297 = !DILocation(line: 252, scope: !86)
!298 = !DILocation(line: 253, column: 9, scope: !86)
!299 = !DILocation(line: 253, scope: !86)
!300 = !DILocation(line: 254, column: 9, scope: !86)
!301 = !DILocation(line: 239, column: 20, scope: !86)
!302 = !DILocation(line: 241, column: 13, scope: !86)
!303 = !DILocation(line: 241, scope: !86)
!304 = !DILocation(line: 242, column: 40, scope: !86)
!305 = !DILocation(line: 243, column: 13, scope: !86)
!306 = !DILocation(line: 243, scope: !86)
!307 = !DILocation(line: 256, column: 17, scope: !86)
!308 = !DILocation(line: 258, column: 9, scope: !86)
!309 = !DILocation(line: 258, scope: !86)
!310 = !DILocation(line: 259, column: 36, scope: !86)
!311 = !DILocation(line: 260, column: 9, scope: !86)
!312 = !DILocation(line: 260, scope: !86)
!313 = !DILocation(line: 263, column: 9, scope: !86)
!314 = !DILocation(line: 263, scope: !86)
!315 = !DILocation(line: 265, column: 21, scope: !86)
!316 = !DILocation(line: 275, column: 9, scope: !86)
!317 = !DILocation(line: 275, scope: !86)
!318 = !DILocation(line: 282, column: 9, scope: !86)
!319 = !DILocation(line: 282, scope: !86)
!320 = distinct !DISubprogram(name: "__cwm_emit_dispatcher", linkageName: "__cwm_emit_dispatcher", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !321)
!321 = !{!322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339}
!322 = !DILocalVariable(name: "fn_name", scope: !320, file: !1, line: 310, type: !7)
!323 = !DILocalVariable(name: "params", scope: !320, file: !1, line: 311, type: !7)
!324 = !DILocalVariable(name: "fn_ty", scope: !320, file: !1, line: 313, type: !7)
!325 = !DILocalVariable(name: "fn_val", scope: !320, file: !1, line: 316, type: !7)
!326 = !DILocalVariable(name: "entry_bb", scope: !320, file: !1, line: 322, type: !7)
!327 = !DILocalVariable(name: "default_bb", scope: !320, file: !1, line: 323, type: !7)
!328 = !DILocalVariable(name: "mod_bbs", scope: !320, file: !1, line: 326, type: !7)
!329 = !DILocalVariable(name: "mi", scope: !320, file: !1, line: 327, type: !7)
!330 = !DILocalVariable(name: "bb_name", scope: !320, file: !1, line: 329, type: !7)
!331 = !DILocalVariable(name: "mid_param", scope: !320, file: !1, line: 337, type: !7)
!332 = !DILocalVariable(name: "sw", scope: !320, file: !1, line: 338, type: !7)
!333 = !DILocalVariable(name: "si", scope: !320, file: !1, line: 339, type: !7)
!334 = !DILocalVariable(name: "case_val", scope: !320, file: !1, line: 341, type: !7)
!335 = !DILocalVariable(name: "ri", scope: !320, file: !1, line: 347, type: !7)
!336 = !DILocalVariable(name: "wm_name", scope: !320, file: !1, line: 350, type: !7)
!337 = !DILocalVariable(name: "wm_fn", scope: !320, file: !1, line: 351, type: !7)
!338 = !DILocalVariable(name: "no_args", scope: !320, file: !1, line: 352, type: !7)
!339 = !DILocalVariable(name: "void_ty", scope: !320, file: !1, line: 353, type: !7)
!340 = !DILocation(line: 310, column: 5, scope: !320)
!341 = !DILocation(line: 310, scope: !320)
!342 = !DILocation(line: 311, column: 5, scope: !320)
!343 = !DILocation(line: 311, scope: !320)
!344 = !DILocation(line: 313, column: 5, scope: !320)
!345 = !DILocation(line: 313, scope: !320)
!346 = !DILocation(line: 316, column: 5, scope: !320)
!347 = !DILocation(line: 316, scope: !320)
!348 = !DILocation(line: 318, column: 16, scope: !320)
!349 = !DILocation(line: 322, column: 5, scope: !320)
!350 = !DILocation(line: 322, scope: !320)
!351 = !DILocation(line: 323, column: 5, scope: !320)
!352 = !DILocation(line: 323, scope: !320)
!353 = !DILocation(line: 326, column: 5, scope: !320)
!354 = !DILocation(line: 326, scope: !320)
!355 = !DILocation(line: 327, column: 5, scope: !320)
!356 = !DILocation(line: 327, scope: !320)
!357 = !DILocation(line: 328, column: 5, scope: !320)
!358 = !DILocation(line: 329, column: 9, scope: !320)
!359 = !DILocation(line: 329, scope: !320)
!360 = !DILocation(line: 331, column: 12, scope: !320)
!361 = !DILocation(line: 337, column: 5, scope: !320)
!362 = !DILocation(line: 337, scope: !320)
!363 = !DILocation(line: 338, column: 5, scope: !320)
!364 = !DILocation(line: 338, scope: !320)
!365 = !DILocation(line: 339, column: 5, scope: !320)
!366 = !DILocation(line: 339, scope: !320)
!367 = !DILocation(line: 340, column: 5, scope: !320)
!368 = !DILocation(line: 341, column: 9, scope: !320)
!369 = !DILocation(line: 341, scope: !320)
!370 = !DILocation(line: 343, column: 12, scope: !320)
!371 = !DILocation(line: 347, column: 5, scope: !320)
!372 = !DILocation(line: 347, scope: !320)
!373 = !DILocation(line: 348, column: 5, scope: !320)
!374 = !DILocation(line: 350, column: 9, scope: !320)
!375 = !DILocation(line: 350, scope: !320)
!376 = !DILocation(line: 351, column: 9, scope: !320)
!377 = !DILocation(line: 351, scope: !320)
!378 = !DILocation(line: 352, column: 9, scope: !320)
!379 = !DILocation(line: 352, scope: !320)
!380 = !DILocation(line: 353, column: 9, scope: !320)
!381 = !DILocation(line: 353, scope: !320)
!382 = !DILocation(line: 356, column: 12, scope: !320)
!383 = distinct !DISubprogram(name: "__cwm_get_param", linkageName: "__cwm_get_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!384 = !DILocation(line: 367, column: 5, scope: !383)
!385 = distinct !DISubprogram(name: "emit_isolated_worker_mains", linkageName: "emit_isolated_worker_mains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387, !388}
!387 = !DILocalVariable(name: "n", scope: !385, file: !1, line: 376, type: !7)
!388 = !DILocalVariable(name: "mid", scope: !385, file: !1, line: 380, type: !7)
!389 = !DILocation(line: 376, column: 5, scope: !385)
!390 = !DILocation(line: 376, scope: !385)
!391 = !DILocation(line: 377, column: 17, scope: !385)
!392 = !DILocation(line: 380, column: 5, scope: !385)
!393 = !DILocation(line: 380, scope: !385)
!394 = !DILocation(line: 381, column: 5, scope: !385)
!395 = !DILocation(line: 383, column: 13, scope: !385)
