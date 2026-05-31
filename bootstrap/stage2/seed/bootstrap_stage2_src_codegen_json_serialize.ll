; ModuleID = 'bootstrap/stage2/src/codegen/json_serialize.vl'
source_filename = "bootstrap/stage2/src/codegen/json_serialize.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"_json_serialize\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.2 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"json_buf_alloc\00" }>
@.vstr.3 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"json_buf_dealloc\00" }>
@.vstr.4 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"json_build2_object_open\00" }>
@.vstr.5 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"json_build2_object_close\00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"json_build2_key\00" }>
@.vstr.7 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"json_build2_string\00" }>
@.vstr.8 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"json_build2_number\00" }>
@.vstr.9 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"json_build2_float\00" }>
@.vstr.10 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"json_build2_bool\00" }>
@.vstr.11 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"json_build2_raw\00" }>
@.vstr.12 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"json_build2_finish\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"buf\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.val\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"_json_serialize\00" }>
@.vstr.27 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"s.nested\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.fin\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"json\00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Set\00" }>

declare i64 @println(i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMCountBasicBlocks(i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @emit_raw_string(i64, i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMVoidTypeInContext(i64)

declare i64 @resolve_param_type_name(i64)

define i64 @emit_json_serialize(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %d = alloca i64, align 8
  store i64 %1, ptr %d, align 8
  %d1 = load i64, ptr %d, align 8, !tbaa !62
  %call = call i64 @has_json_annotation(i64 %d1)
  %not.cmp = icmp eq i64 %call, 0
  %not = zext i1 %not.cmp to i64
  %cond = trunc i64 %not to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %d2 = load i64, ptr %d, align 8, !dbg !67, !tbaa !62
  %s.ptr = inttoptr i64 %d2 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !67
  %name = load i64, ptr %field, align 8, !dbg !67
  %call3 = call i64 @__vela_string_concat(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !67
  %fn_name = alloca i64, align 8, !dbg !67
  store i64 %call3, ptr %fn_name, align 8, !dbg !67
    #dbg_declare(ptr %fn_name, !6, !DIExpression(), !68)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !69, !tbaa !62
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !69
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !69
  %module = load i64, ptr %field6, align 8, !dbg !69
  %call7 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call3), !dbg !69
  %existing = alloca i64, align 8, !dbg !69
  store i64 %call7, ptr %existing, align 8, !dbg !69
    #dbg_declare(ptr %existing, !8, !DIExpression(), !70)
  %ne = icmp ne i64 %call7, 0, !dbg !69
  %ne.i64 = zext i1 %ne to i64, !dbg !69
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !69
  br i1 %cond8, label %then9, label %else10, !dbg !69

then9:                                            ; preds = %merge
  %call12 = call i64 @LLVMCountBasicBlocks(i64 %call7), !dbg !69
  %ne13 = icmp ne i64 %call12, 0, !dbg !69
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !69
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !69
  br i1 %cond15, label %then16, label %else17, !dbg !69

else10:                                           ; preds = %merge
  br label %merge11, !dbg !71

merge11:                                          ; preds = %else10, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else10 ], !dbg !71
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !72, !tbaa !62
  %call20 = call i64 @codegen_target_ty_size(i64 %ctx19), !dbg !72
  %ty_native = alloca i64, align 8, !dbg !72
  store i64 %call20, ptr %ty_native, align 8, !dbg !72
    #dbg_declare(ptr %ty_native, !9, !DIExpression(), !73)
  %call21 = call i64 @vela_make_fn_type_i64(i64 %call20, i64 %call20, i64 1, i64 0), !dbg !74
  %fn1_ty = alloca i64, align 8, !dbg !74
  store i64 %call21, ptr %fn1_ty, align 8, !dbg !74
    #dbg_declare(ptr %fn1_ty, !10, !DIExpression(), !75)
  %ne22 = icmp ne i64 %call7, 0, !dbg !76
  %ne.i6423 = zext i1 %ne22 to i64, !dbg !76
  %cond24 = trunc i64 %ne.i6423 to i1, !dbg !76
  br i1 %cond24, label %then25, label %else26, !dbg !76

then16:                                           ; preds = %then9
  ret i64 0, !dbg !71

else17:                                           ; preds = %then9
  br label %merge18, !dbg !71

merge18:                                          ; preds = %else17
  br label %merge11, !dbg !71

then25:                                           ; preds = %merge11
  br label %merge27, !dbg !76

else26:                                           ; preds = %merge11
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !76, !tbaa !62
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !76
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !76
  %module31 = load i64, ptr %field30, align 8, !dbg !76
  %call32 = call i64 @LLVMAddFunction(i64 %module31, i64 %call3, i64 %call21), !dbg !76
  br label %merge27, !dbg !76

merge27:                                          ; preds = %else26, %then25
  %ifval33 = phi i64 [ %call7, %then25 ], [ %call32, %else26 ], !dbg !76
  %fn_val = alloca i64, align 8, !dbg !76
  store i64 %ifval33, ptr %fn_val, align 8, !dbg !76
    #dbg_declare(ptr %fn_val, !11, !DIExpression(), !77)
  %call34 = call i64 @LLVMSetLinkage(i64 %ifval33, i64 0), !dbg !76
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !78, !tbaa !62
  %s.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !78
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !78
  %llvm_ctx = load i64, ptr %field37, align 8, !dbg !78
  %call38 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %ifval33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !78
  %bb = alloca i64, align 8, !dbg !78
  store i64 %call38, ptr %bb, align 8, !dbg !78
    #dbg_declare(ptr %bb, !12, !DIExpression(), !79)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !62
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !80
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !80
  %builder = load i64, ptr %field41, align 8, !dbg !80
  %call42 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !80
  %prev_bb = alloca i64, align 8, !dbg !80
  store i64 %call42, ptr %prev_bb, align 8, !dbg !80
    #dbg_declare(ptr %prev_bb, !13, !DIExpression(), !81)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !62
  %s.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !80
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !80
  %builder46 = load i64, ptr %field45, align 8, !dbg !80
  %call47 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder46, i64 %call38), !dbg !80
  %call48 = call i64 @LLVMGetParam(i64 %ifval33, i64 0), !dbg !82
  %self_param = alloca i64, align 8, !dbg !82
  store i64 %call48, ptr %self_param, align 8, !dbg !82
    #dbg_declare(ptr %self_param, !14, !DIExpression(), !83)
  %call49 = call i64 @vela_make_fn_type_i64(i64 %call20, i64 %call20, i64 0, i64 0), !dbg !84
  %fn0_ret_ty = alloca i64, align 8, !dbg !84
  store i64 %call49, ptr %fn0_ret_ty, align 8, !dbg !84
    #dbg_declare(ptr %fn0_ret_ty, !15, !DIExpression(), !85)
  %call50 = call i64 @vela_make_fn_type_i64(i64 %call20, i64 %call20, i64 2, i64 0), !dbg !86
  %fn2_ty = alloca i64, align 8, !dbg !86
  store i64 %call50, ptr %fn2_ty, align 8, !dbg !86
    #dbg_declare(ptr %fn2_ty, !16, !DIExpression(), !87)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !88, !tbaa !62
  %s.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !88
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !88
  %llvm_ctx54 = load i64, ptr %field53, align 8, !dbg !88
  %call55 = call i64 @LLVMVoidTypeInContext(i64 %llvm_ctx54), !dbg !88
  %void_ret = alloca i64, align 8, !dbg !88
  store i64 %call55, ptr %void_ret, align 8, !dbg !88
    #dbg_declare(ptr %void_ret, !17, !DIExpression(), !89)
  %call56 = call i64 @vela_make_fn_type_i64(i64 %call55, i64 %call20, i64 1, i64 0), !dbg !90
  %void_ty = alloca i64, align 8, !dbg !90
  store i64 %call56, ptr %void_ty, align 8, !dbg !90
    #dbg_declare(ptr %void_ty, !18, !DIExpression(), !91)
  %call57 = call i64 @vela_make_fn_type_i64(i64 %call55, i64 %call20, i64 2, i64 0), !dbg !92
  %void2_ty = alloca i64, align 8, !dbg !92
  store i64 %call57, ptr %void2_ty, align 8, !dbg !92
    #dbg_declare(ptr %void2_ty, !19, !DIExpression(), !93)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !94, !tbaa !62
  %call59 = call i64 @ensure_fn_declared(i64 %ctx58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 1), !dbg !94
  %buf_alloc_fn = alloca i64, align 8, !dbg !94
  store i64 %call59, ptr %buf_alloc_fn, align 8, !dbg !94
    #dbg_declare(ptr %buf_alloc_fn, !20, !DIExpression(), !95)
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !96, !tbaa !62
  %call61 = call i64 @ensure_fn_declared_void(i64 %ctx60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 1), !dbg !96
  %buf_dealloc_fn = alloca i64, align 8, !dbg !96
  store i64 %call61, ptr %buf_dealloc_fn, align 8, !dbg !96
    #dbg_declare(ptr %buf_dealloc_fn, !21, !DIExpression(), !97)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !62
  %call63 = call i64 @ensure_fn_declared_void(i64 %ctx62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 1), !dbg !98
  %build2_obj_open_fn = alloca i64, align 8, !dbg !98
  store i64 %call63, ptr %build2_obj_open_fn, align 8, !dbg !98
    #dbg_declare(ptr %build2_obj_open_fn, !22, !DIExpression(), !99)
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !100, !tbaa !62
  %call65 = call i64 @ensure_fn_declared_void(i64 %ctx64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 1), !dbg !100
  %build2_obj_close_fn = alloca i64, align 8, !dbg !100
  store i64 %call65, ptr %build2_obj_close_fn, align 8, !dbg !100
    #dbg_declare(ptr %build2_obj_close_fn, !23, !DIExpression(), !101)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !102, !tbaa !62
  %call67 = call i64 @ensure_fn_declared_void(i64 %ctx66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 2), !dbg !102
  %build2_key_fn = alloca i64, align 8, !dbg !102
  store i64 %call67, ptr %build2_key_fn, align 8, !dbg !102
    #dbg_declare(ptr %build2_key_fn, !24, !DIExpression(), !103)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !104, !tbaa !62
  %call69 = call i64 @ensure_fn_declared_void(i64 %ctx68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 2), !dbg !104
  %build2_string_fn = alloca i64, align 8, !dbg !104
  store i64 %call69, ptr %build2_string_fn, align 8, !dbg !104
    #dbg_declare(ptr %build2_string_fn, !25, !DIExpression(), !105)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !106, !tbaa !62
  %call71 = call i64 @ensure_fn_declared_void(i64 %ctx70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 2), !dbg !106
  %build2_number_fn = alloca i64, align 8, !dbg !106
  store i64 %call71, ptr %build2_number_fn, align 8, !dbg !106
    #dbg_declare(ptr %build2_number_fn, !26, !DIExpression(), !107)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !62
  %call73 = call i64 @ensure_fn_declared_void(i64 %ctx72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 2), !dbg !108
  %build2_float_fn = alloca i64, align 8, !dbg !108
  store i64 %call73, ptr %build2_float_fn, align 8, !dbg !108
    #dbg_declare(ptr %build2_float_fn, !27, !DIExpression(), !109)
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !62
  %call75 = call i64 @ensure_fn_declared_void(i64 %ctx74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 2), !dbg !110
  %build2_bool_fn = alloca i64, align 8, !dbg !110
  store i64 %call75, ptr %build2_bool_fn, align 8, !dbg !110
    #dbg_declare(ptr %build2_bool_fn, !28, !DIExpression(), !111)
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !62
  %call77 = call i64 @ensure_fn_declared_void(i64 %ctx76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 2), !dbg !112
  %build2_raw_fn = alloca i64, align 8, !dbg !112
  store i64 %call77, ptr %build2_raw_fn, align 8, !dbg !112
    #dbg_declare(ptr %build2_raw_fn, !29, !DIExpression(), !113)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !62
  %call79 = call i64 @ensure_fn_declared(i64 %ctx78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 1), !dbg !114
  %build2_finish_fn = alloca i64, align 8, !dbg !114
  store i64 %call79, ptr %build2_finish_fn, align 8, !dbg !114
    #dbg_declare(ptr %build2_finish_fn, !30, !DIExpression(), !115)
  %call80 = call i64 @LLVMConstInt(i64 %call20, i64 256, i64 0), !dbg !116
  %cap_val = alloca i64, align 8, !dbg !116
  store i64 %call80, ptr %cap_val, align 8, !dbg !116
    #dbg_declare(ptr %cap_val, !31, !DIExpression(), !117)
  %alloc_args = alloca i64, align 8, !dbg !118
  %call81 = call i64 @List.new(), !dbg !118
  store i64 %call81, ptr %alloc_args, align 8, !dbg !118, !tbaa !62
    #dbg_declare(ptr %alloc_args, !32, !DIExpression(), !119)
  %alloc_args82 = load i64, ptr %alloc_args, align 8, !dbg !118, !tbaa !62
  %call83 = call i64 @List.push(i64 %alloc_args82, i64 %call80), !dbg !118
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !120, !tbaa !62
  %s.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !120
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 2, !dbg !120
  %builder87 = load i64, ptr %field86, align 8, !dbg !120
  %alloc_args88 = load i64, ptr %alloc_args, align 8, !dbg !120, !tbaa !62
  %call89 = call i64 @vela_build_call(i64 %builder87, i64 %call21, i64 %call59, i64 %alloc_args88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !120
  %buf_ptr = alloca i64, align 8, !dbg !120
  store i64 %call89, ptr %buf_ptr, align 8, !dbg !120
    #dbg_declare(ptr %buf_ptr, !33, !DIExpression(), !121)
  %args1 = alloca i64, align 8, !dbg !122
  %call90 = call i64 @List.new(), !dbg !122
  store i64 %call90, ptr %args1, align 8, !dbg !122, !tbaa !62
    #dbg_declare(ptr %args1, !34, !DIExpression(), !123)
  %args191 = load i64, ptr %args1, align 8, !dbg !122, !tbaa !62
  %call92 = call i64 @List.push(i64 %args191, i64 %call89), !dbg !122
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !122, !tbaa !62
  %s.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !122
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 2, !dbg !122
  %builder96 = load i64, ptr %field95, align 8, !dbg !122
  %args197 = load i64, ptr %args1, align 8, !dbg !122, !tbaa !62
  %call98 = call i64 @vela_build_call(i64 %builder96, i64 %call56, i64 %call63, i64 %args197, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !122
  %d99 = load i64, ptr %d, align 8, !dbg !124, !tbaa !62
  %s.ptr100 = inttoptr i64 %d99 to ptr, !dbg !124
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 4, !dbg !124
  %fields = load i64, ptr %field101, align 8, !dbg !124
  %call102 = call i64 @List.len(i64 %fields), !dbg !124
  %field_count = alloca i64, align 8, !dbg !124
  store i64 %call102, ptr %field_count, align 8, !dbg !124
    #dbg_declare(ptr %field_count, !35, !DIExpression(), !125)
  %fi = alloca i64, align 8, !dbg !126
  store i64 0, ptr %fi, align 8, !dbg !126
  br label %for.cond, !dbg !126

for.cond:                                         ; preds = %for.inc, %merge27
  %i = load i64, ptr %fi, align 8, !dbg !126
  %cmp = icmp slt i64 %i, %call102, !dbg !126
  br i1 %cmp, label %for.body, label %for.end, !dbg !126

for.body:                                         ; preds = %for.cond
  %d103 = load i64, ptr %d, align 8, !dbg !127, !tbaa !62
  %s.ptr104 = inttoptr i64 %d103 to ptr, !dbg !127
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 4, !dbg !127
  %fields106 = load i64, ptr %field105, align 8, !dbg !127
  %fi107 = load i64, ptr %fi, align 8, !dbg !127, !tbaa !62
  %idx = call i64 @List.__index(i64 %fields106, i64 %fi107), !dbg !127
  %call108 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !127
  %fname = alloca i64, align 8, !dbg !127
  store i64 %call108, ptr %fname, align 8, !dbg !127
    #dbg_declare(ptr %fname, !36, !DIExpression(), !128)
  %d109 = load i64, ptr %d, align 8, !dbg !129, !tbaa !62
  %s.ptr110 = inttoptr i64 %d109 to ptr, !dbg !129
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 4, !dbg !129
  %fields112 = load i64, ptr %field111, align 8, !dbg !129
  %fi113 = load i64, ptr %fi, align 8, !dbg !129, !tbaa !62
  %idx114 = call i64 @List.__index(i64 %fields112, i64 %fi113), !dbg !129
  %call115 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx114), !dbg !129
  %fte = alloca i64, align 8, !dbg !129
  store i64 %call115, ptr %fte, align 8, !dbg !129
    #dbg_declare(ptr %fte, !37, !DIExpression(), !130)
  %call116 = call i64 @resolve_param_type_name(i64 %call115), !dbg !131
  %ftype = alloca i64, align 8, !dbg !131
  store i64 %call116, ptr %ftype, align 8, !dbg !131
    #dbg_declare(ptr %ftype, !38, !DIExpression(), !132)
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !133, !tbaa !62
  %call118 = call i64 @emit_raw_string(i64 %ctx117, i64 %call108), !dbg !133
  %key_str = alloca i64, align 8, !dbg !133
  store i64 %call118, ptr %key_str, align 8, !dbg !133
    #dbg_declare(ptr %key_str, !39, !DIExpression(), !134)
  %key_args = alloca i64, align 8, !dbg !135
  %call119 = call i64 @List.new(), !dbg !135
  store i64 %call119, ptr %key_args, align 8, !dbg !135, !tbaa !62
    #dbg_declare(ptr %key_args, !40, !DIExpression(), !136)
  %key_args120 = load i64, ptr %key_args, align 8, !dbg !135, !tbaa !62
  %call121 = call i64 @List.push(i64 %key_args120, i64 %call89), !dbg !135
  %key_args122 = load i64, ptr %key_args, align 8, !dbg !135, !tbaa !62
  %call123 = call i64 @List.push(i64 %key_args122, i64 %call118), !dbg !135
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !62
  %s.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !135
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 2, !dbg !135
  %builder127 = load i64, ptr %field126, align 8, !dbg !135
  %key_args128 = load i64, ptr %key_args, align 8, !dbg !135, !tbaa !62
  %call129 = call i64 @vela_build_call(i64 %builder127, i64 %call57, i64 %call67, i64 %key_args128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !135
  %d130 = load i64, ptr %d, align 8, !dbg !137, !tbaa !62
  %s.ptr131 = inttoptr i64 %d130 to ptr, !dbg !137
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 2, !dbg !137
  %name133 = load i64, ptr %field132, align 8, !dbg !137
  %call134 = call i64 @vela_str_concat3(i64 %name133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call108), !dbg !137
  %getter_name = alloca i64, align 8, !dbg !137
  store i64 %call134, ptr %getter_name, align 8, !dbg !137
    #dbg_declare(ptr %getter_name, !41, !DIExpression(), !138)
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !139, !tbaa !62
  %call136 = call i64 @ensure_fn_declared(i64 %ctx135, i64 %call134, i64 1), !dbg !139
  %getter_fn = alloca i64, align 8, !dbg !139
  store i64 %call136, ptr %getter_fn, align 8, !dbg !139
    #dbg_declare(ptr %getter_fn, !42, !DIExpression(), !140)
  %get_args = alloca i64, align 8, !dbg !141
  %call137 = call i64 @List.new(), !dbg !141
  store i64 %call137, ptr %get_args, align 8, !dbg !141, !tbaa !62
    #dbg_declare(ptr %get_args, !43, !DIExpression(), !142)
  %get_args138 = load i64, ptr %get_args, align 8, !dbg !141, !tbaa !62
  %call139 = call i64 @List.push(i64 %get_args138, i64 %call48), !dbg !141
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !143, !tbaa !62
  %s.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !143
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 2, !dbg !143
  %builder143 = load i64, ptr %field142, align 8, !dbg !143
  %get_args144 = load i64, ptr %get_args, align 8, !dbg !143, !tbaa !62
  %call145 = call i64 @vela_build_call(i64 %builder143, i64 %call21, i64 %call136, i64 %get_args144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !143
  %field_val = alloca i64, align 8, !dbg !143
  store i64 %call145, ptr %field_val, align 8, !dbg !143
    #dbg_declare(ptr %field_val, !44, !DIExpression(), !144)
  %call146 = call i64 @json_type_eq(i64 %call116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !143
  %cond147 = trunc i64 %call146 to i1, !dbg !143
  br i1 %cond147, label %then148, label %else149, !dbg !143

for.inc:                                          ; preds = %merge150
  %i.cur = load i64, ptr %fi, align 8, !dbg !145
  %i.next = add i64 %i.cur, 1, !dbg !145
  store i64 %i.next, ptr %fi, align 8, !dbg !145
  br label %for.cond, !dbg !145

for.end:                                          ; preds = %for.cond
  %close_args = alloca i64, align 8, !dbg !146
  %call279 = call i64 @List.new(), !dbg !146
  store i64 %call279, ptr %close_args, align 8, !dbg !146, !tbaa !62
    #dbg_declare(ptr %close_args, !58, !DIExpression(), !147)
  %close_args280 = load i64, ptr %close_args, align 8, !dbg !146, !tbaa !62
  %call281 = call i64 @List.push(i64 %close_args280, i64 %call89), !dbg !146
  %ctx282 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !62
  %s.ptr283 = inttoptr i64 %ctx282 to ptr, !dbg !146
  %field284 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr283, i32 0, i32 2, !dbg !146
  %builder285 = load i64, ptr %field284, align 8, !dbg !146
  %close_args286 = load i64, ptr %close_args, align 8, !dbg !146, !tbaa !62
  %call287 = call i64 @vela_build_call(i64 %builder285, i64 %call56, i64 %call65, i64 %close_args286, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !146
  %fin_args = alloca i64, align 8, !dbg !148
  %call288 = call i64 @List.new(), !dbg !148
  store i64 %call288, ptr %fin_args, align 8, !dbg !148, !tbaa !62
    #dbg_declare(ptr %fin_args, !59, !DIExpression(), !149)
  %fin_args289 = load i64, ptr %fin_args, align 8, !dbg !148, !tbaa !62
  %call290 = call i64 @List.push(i64 %fin_args289, i64 %call89), !dbg !148
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !62
  %s.ptr292 = inttoptr i64 %ctx291 to ptr, !dbg !150
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr292, i32 0, i32 2, !dbg !150
  %builder294 = load i64, ptr %field293, align 8, !dbg !150
  %fin_args295 = load i64, ptr %fin_args, align 8, !dbg !150, !tbaa !62
  %call296 = call i64 @vela_build_call(i64 %builder294, i64 %call21, i64 %call79, i64 %fin_args295, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !150
  %result = alloca i64, align 8, !dbg !150
  store i64 %call296, ptr %result, align 8, !dbg !150
    #dbg_declare(ptr %result, !60, !DIExpression(), !151)
  %dealloc_args = alloca i64, align 8, !dbg !152
  %call297 = call i64 @List.new(), !dbg !152
  store i64 %call297, ptr %dealloc_args, align 8, !dbg !152, !tbaa !62
    #dbg_declare(ptr %dealloc_args, !61, !DIExpression(), !153)
  %dealloc_args298 = load i64, ptr %dealloc_args, align 8, !dbg !152, !tbaa !62
  %call299 = call i64 @List.push(i64 %dealloc_args298, i64 %call89), !dbg !152
  %ctx300 = load i64, ptr %ctx, align 8, !dbg !152, !tbaa !62
  %s.ptr301 = inttoptr i64 %ctx300 to ptr, !dbg !152
  %field302 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr301, i32 0, i32 2, !dbg !152
  %builder303 = load i64, ptr %field302, align 8, !dbg !152
  %dealloc_args304 = load i64, ptr %dealloc_args, align 8, !dbg !152, !tbaa !62
  %call305 = call i64 @vela_build_call(i64 %builder303, i64 %call56, i64 %call61, i64 %dealloc_args304, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !152
  %ctx306 = load i64, ptr %ctx, align 8, !dbg !152, !tbaa !62
  %s.ptr307 = inttoptr i64 %ctx306 to ptr, !dbg !152
  %field308 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr307, i32 0, i32 2, !dbg !152
  %builder309 = load i64, ptr %field308, align 8, !dbg !152
  %call310 = call i64 @LLVMBuildRet(i64 %builder309, i64 %call296), !dbg !152
  %ne311 = icmp ne i64 %call42, 0, !dbg !152
  %ne.i64312 = zext i1 %ne311 to i64, !dbg !152
  %cond313 = trunc i64 %ne.i64312 to i1, !dbg !152
  br i1 %cond313, label %then314, label %else315, !dbg !152

then148:                                          ; preds = %for.body
  %str_args = alloca i64, align 8, !dbg !154
  %call151 = call i64 @List.new(), !dbg !154
  store i64 %call151, ptr %str_args, align 8, !dbg !154, !tbaa !62
    #dbg_declare(ptr %str_args, !45, !DIExpression(), !155)
  %str_args152 = load i64, ptr %str_args, align 8, !dbg !154, !tbaa !62
  %call153 = call i64 @List.push(i64 %str_args152, i64 %call89), !dbg !154
  %str_args154 = load i64, ptr %str_args, align 8, !dbg !154, !tbaa !62
  %call155 = call i64 @List.push(i64 %str_args154, i64 %call145), !dbg !154
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !62
  %s.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !154
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 2, !dbg !154
  %builder159 = load i64, ptr %field158, align 8, !dbg !154
  %str_args160 = load i64, ptr %str_args, align 8, !dbg !154, !tbaa !62
  %call161 = call i64 @vela_build_call(i64 %builder159, i64 %call57, i64 %call69, i64 %str_args160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !154
  br label %merge150, !dbg !154

else149:                                          ; preds = %for.body
  %call162 = call i64 @json_type_eq(i64 %call116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !154
  %cond163 = trunc i64 %call162 to i1, !dbg !154
  br i1 %cond163, label %then164, label %else165, !dbg !154

merge150:                                         ; preds = %merge166, %then148
  %ifval278 = phi i64 [ %call161, %then148 ], [ %ifval277, %merge166 ], !dbg !145
  br label %for.inc, !dbg !145

then164:                                          ; preds = %else149
  %num_args = alloca i64, align 8, !dbg !156
  %call167 = call i64 @List.new(), !dbg !156
  store i64 %call167, ptr %num_args, align 8, !dbg !156, !tbaa !62
    #dbg_declare(ptr %num_args, !46, !DIExpression(), !157)
  %num_args168 = load i64, ptr %num_args, align 8, !dbg !156, !tbaa !62
  %call169 = call i64 @List.push(i64 %num_args168, i64 %call89), !dbg !156
  %num_args170 = load i64, ptr %num_args, align 8, !dbg !156, !tbaa !62
  %call171 = call i64 @List.push(i64 %num_args170, i64 %call145), !dbg !156
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !156, !tbaa !62
  %s.ptr173 = inttoptr i64 %ctx172 to ptr, !dbg !156
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 2, !dbg !156
  %builder175 = load i64, ptr %field174, align 8, !dbg !156
  %num_args176 = load i64, ptr %num_args, align 8, !dbg !156, !tbaa !62
  %call177 = call i64 @vela_build_call(i64 %builder175, i64 %call57, i64 %call71, i64 %num_args176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !156
  br label %merge166, !dbg !156

else165:                                          ; preds = %else149
  %call178 = call i64 @json_type_eq(i64 %call116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !156
  %cond179 = trunc i64 %call178 to i1, !dbg !156
  br i1 %cond179, label %then180, label %else181, !dbg !156

merge166:                                         ; preds = %merge182, %then164
  %ifval277 = phi i64 [ %call177, %then164 ], [ %ifval276, %merge182 ], !dbg !145
  br label %merge150, !dbg !145

then180:                                          ; preds = %else165
  %flt_args = alloca i64, align 8, !dbg !158
  %call183 = call i64 @List.new(), !dbg !158
  store i64 %call183, ptr %flt_args, align 8, !dbg !158, !tbaa !62
    #dbg_declare(ptr %flt_args, !47, !DIExpression(), !159)
  %flt_args184 = load i64, ptr %flt_args, align 8, !dbg !158, !tbaa !62
  %call185 = call i64 @List.push(i64 %flt_args184, i64 %call89), !dbg !158
  %flt_args186 = load i64, ptr %flt_args, align 8, !dbg !158, !tbaa !62
  %call187 = call i64 @List.push(i64 %flt_args186, i64 %call145), !dbg !158
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !158, !tbaa !62
  %s.ptr189 = inttoptr i64 %ctx188 to ptr, !dbg !158
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 2, !dbg !158
  %builder191 = load i64, ptr %field190, align 8, !dbg !158
  %flt_args192 = load i64, ptr %flt_args, align 8, !dbg !158, !tbaa !62
  %call193 = call i64 @vela_build_call(i64 %builder191, i64 %call57, i64 %call73, i64 %flt_args192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !158
  br label %merge182, !dbg !158

else181:                                          ; preds = %else165
  %call194 = call i64 @json_type_eq(i64 %call116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !158
  %cond195 = trunc i64 %call194 to i1, !dbg !158
  br i1 %cond195, label %then196, label %else197, !dbg !158

merge182:                                         ; preds = %merge198, %then180
  %ifval276 = phi i64 [ %call193, %then180 ], [ %ifval275, %merge198 ], !dbg !145
  br label %merge166, !dbg !145

then196:                                          ; preds = %else181
  %bool_args = alloca i64, align 8, !dbg !160
  %call199 = call i64 @List.new(), !dbg !160
  store i64 %call199, ptr %bool_args, align 8, !dbg !160, !tbaa !62
    #dbg_declare(ptr %bool_args, !48, !DIExpression(), !161)
  %bool_args200 = load i64, ptr %bool_args, align 8, !dbg !160, !tbaa !62
  %call201 = call i64 @List.push(i64 %bool_args200, i64 %call89), !dbg !160
  %bool_args202 = load i64, ptr %bool_args, align 8, !dbg !160, !tbaa !62
  %call203 = call i64 @List.push(i64 %bool_args202, i64 %call145), !dbg !160
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !62
  %s.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !160
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 2, !dbg !160
  %builder207 = load i64, ptr %field206, align 8, !dbg !160
  %bool_args208 = load i64, ptr %bool_args, align 8, !dbg !160, !tbaa !62
  %call209 = call i64 @vela_build_call(i64 %builder207, i64 %call57, i64 %call75, i64 %bool_args208, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !160
  br label %merge198, !dbg !160

else197:                                          ; preds = %else181
  %call210 = call i64 @is_json_struct_type(i64 %call116), !dbg !160
  %cond211 = trunc i64 %call210 to i1, !dbg !160
  br i1 %cond211, label %then212, label %else213, !dbg !160

merge198:                                         ; preds = %merge214, %then196
  %ifval275 = phi i64 [ %call209, %then196 ], [ %ifval274, %merge214 ], !dbg !145
  br label %merge182, !dbg !145

then212:                                          ; preds = %else197
  %call215 = call i64 @__vela_string_concat(i64 %call116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !162
  %nested_fn_name = alloca i64, align 8, !dbg !162
  store i64 %call215, ptr %nested_fn_name, align 8, !dbg !162
    #dbg_declare(ptr %nested_fn_name, !49, !DIExpression(), !163)
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !164, !tbaa !62
  %s.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !164
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr217, i32 0, i32 1, !dbg !164
  %module219 = load i64, ptr %field218, align 8, !dbg !164
  %call220 = call i64 @LLVMGetNamedFunction(i64 %module219, i64 %call215), !dbg !164
  %nested_fn_existing = alloca i64, align 8, !dbg !164
  store i64 %call220, ptr %nested_fn_existing, align 8, !dbg !164
    #dbg_declare(ptr %nested_fn_existing, !50, !DIExpression(), !165)
  %ne221 = icmp ne i64 %call220, 0, !dbg !164
  %ne.i64222 = zext i1 %ne221 to i64, !dbg !164
  %cond223 = trunc i64 %ne.i64222 to i1, !dbg !164
  br i1 %cond223, label %then224, label %else225, !dbg !164

else213:                                          ; preds = %else197
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !166, !tbaa !62
  %call262 = call i64 @emit_raw_string(i64 %ctx261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !166
  %null_str = alloca i64, align 8, !dbg !166
  store i64 %call262, ptr %null_str, align 8, !dbg !166
    #dbg_declare(ptr %null_str, !56, !DIExpression(), !167)
  %unk_args = alloca i64, align 8, !dbg !145
  %call263 = call i64 @List.new(), !dbg !145
  store i64 %call263, ptr %unk_args, align 8, !dbg !145, !tbaa !62
    #dbg_declare(ptr %unk_args, !57, !DIExpression(), !168)
  %unk_args264 = load i64, ptr %unk_args, align 8, !dbg !145, !tbaa !62
  %call265 = call i64 @List.push(i64 %unk_args264, i64 %call89), !dbg !145
  %unk_args266 = load i64, ptr %unk_args, align 8, !dbg !145, !tbaa !62
  %call267 = call i64 @List.push(i64 %unk_args266, i64 %call262), !dbg !145
  %ctx268 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !62
  %s.ptr269 = inttoptr i64 %ctx268 to ptr, !dbg !145
  %field270 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr269, i32 0, i32 2, !dbg !145
  %builder271 = load i64, ptr %field270, align 8, !dbg !145
  %unk_args272 = load i64, ptr %unk_args, align 8, !dbg !145, !tbaa !62
  %call273 = call i64 @vela_build_call(i64 %builder271, i64 %call57, i64 %call77, i64 %unk_args272, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !145
  br label %merge214, !dbg !145

merge214:                                         ; preds = %else213, %merge226
  %ifval274 = phi i64 [ %ifval260, %merge226 ], [ %call273, %else213 ], !dbg !145
  br label %merge198, !dbg !145

then224:                                          ; preds = %then212
  %nested_args = alloca i64, align 8, !dbg !169
  %call227 = call i64 @List.new(), !dbg !169
  store i64 %call227, ptr %nested_args, align 8, !dbg !169, !tbaa !62
    #dbg_declare(ptr %nested_args, !51, !DIExpression(), !170)
  %nested_args228 = load i64, ptr %nested_args, align 8, !dbg !169, !tbaa !62
  %call229 = call i64 @List.push(i64 %nested_args228, i64 %call145), !dbg !169
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !171, !tbaa !62
  %s.ptr231 = inttoptr i64 %ctx230 to ptr, !dbg !171
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr231, i32 0, i32 2, !dbg !171
  %builder233 = load i64, ptr %field232, align 8, !dbg !171
  %nested_args234 = load i64, ptr %nested_args, align 8, !dbg !171, !tbaa !62
  %call235 = call i64 @vela_build_call(i64 %builder233, i64 %call21, i64 %call220, i64 %nested_args234, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !171
  %nested_json = alloca i64, align 8, !dbg !171
  store i64 %call235, ptr %nested_json, align 8, !dbg !171
    #dbg_declare(ptr %nested_json, !52, !DIExpression(), !172)
  %raw_args = alloca i64, align 8, !dbg !173
  %call236 = call i64 @List.new(), !dbg !173
  store i64 %call236, ptr %raw_args, align 8, !dbg !173, !tbaa !62
    #dbg_declare(ptr %raw_args, !53, !DIExpression(), !174)
  %raw_args237 = load i64, ptr %raw_args, align 8, !dbg !173, !tbaa !62
  %call238 = call i64 @List.push(i64 %raw_args237, i64 %call89), !dbg !173
  %raw_args239 = load i64, ptr %raw_args, align 8, !dbg !173, !tbaa !62
  %call240 = call i64 @List.push(i64 %raw_args239, i64 %call235), !dbg !173
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !173, !tbaa !62
  %s.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !173
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr242, i32 0, i32 2, !dbg !173
  %builder244 = load i64, ptr %field243, align 8, !dbg !173
  %raw_args245 = load i64, ptr %raw_args, align 8, !dbg !173, !tbaa !62
  %call246 = call i64 @vela_build_call(i64 %builder244, i64 %call57, i64 %call77, i64 %raw_args245, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !173
  br label %merge226, !dbg !173

else225:                                          ; preds = %then212
  %ctx247 = load i64, ptr %ctx, align 8, !dbg !175, !tbaa !62
  %call248 = call i64 @emit_raw_string(i64 %ctx247, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !175
  %null_str2 = alloca i64, align 8, !dbg !175
  store i64 %call248, ptr %null_str2, align 8, !dbg !175
    #dbg_declare(ptr %null_str2, !54, !DIExpression(), !176)
  %null_args = alloca i64, align 8, !dbg !177
  %call249 = call i64 @List.new(), !dbg !177
  store i64 %call249, ptr %null_args, align 8, !dbg !177, !tbaa !62
    #dbg_declare(ptr %null_args, !55, !DIExpression(), !178)
  %null_args250 = load i64, ptr %null_args, align 8, !dbg !177, !tbaa !62
  %call251 = call i64 @List.push(i64 %null_args250, i64 %call89), !dbg !177
  %null_args252 = load i64, ptr %null_args, align 8, !dbg !177, !tbaa !62
  %call253 = call i64 @List.push(i64 %null_args252, i64 %call248), !dbg !177
  %ctx254 = load i64, ptr %ctx, align 8, !dbg !177, !tbaa !62
  %s.ptr255 = inttoptr i64 %ctx254 to ptr, !dbg !177
  %field256 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr255, i32 0, i32 2, !dbg !177
  %builder257 = load i64, ptr %field256, align 8, !dbg !177
  %null_args258 = load i64, ptr %null_args, align 8, !dbg !177, !tbaa !62
  %call259 = call i64 @vela_build_call(i64 %builder257, i64 %call57, i64 %call77, i64 %null_args258, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !177
  br label %merge226, !dbg !177

merge226:                                         ; preds = %else225, %then224
  %ifval260 = phi i64 [ %call246, %then224 ], [ %call259, %else225 ], !dbg !177
  br label %merge214, !dbg !177

then314:                                          ; preds = %for.end
  %ctx317 = load i64, ptr %ctx, align 8, !dbg !152, !tbaa !62
  %s.ptr318 = inttoptr i64 %ctx317 to ptr, !dbg !152
  %field319 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr318, i32 0, i32 2, !dbg !152
  %builder320 = load i64, ptr %field319, align 8, !dbg !152
  %call321 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder320, i64 %call42), !dbg !152
  br label %merge316, !dbg !152

else315:                                          ; preds = %for.end
  br label %merge316, !dbg !152

merge316:                                         ; preds = %else315, %then314
  %ifval322 = phi i64 [ %call321, %then314 ], [ 0, %else315 ], !dbg !152
  ret i64 %ifval322, !dbg !152
}

define internal i64 @has_json_annotation(i64 %0) !dbg !179 {
entry:
  %d = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %d, align 8, !dbg !152
  %d1 = load i64, ptr %d, align 8, !dbg !182, !tbaa !62
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !182
  %annotations = load i64, ptr %field, align 8, !dbg !182
  %call = call i64 @List.len(i64 %annotations), !dbg !182
  %ann_count = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %ann_count, align 8, !dbg !182
    #dbg_declare(ptr %ann_count, !181, !DIExpression(), !183)
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184
  br label %for.cond, !dbg !184

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !184
  %cmp = icmp slt i64 %i2, %call, !dbg !184
  br i1 %cmp, label %for.body, label %for.end, !dbg !184

for.body:                                         ; preds = %for.cond
  %d3 = load i64, ptr %d, align 8, !dbg !184, !tbaa !62
  %s.ptr4 = inttoptr i64 %d3 to ptr, !dbg !184
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !184
  %annotations6 = load i64, ptr %field5, align 8, !dbg !184
  %i7 = load i64, ptr %i, align 8, !dbg !184, !tbaa !62
  %idx = call i64 @List.__index(i64 %annotations6, i64 %i7), !dbg !184
  %call8 = call i64 @json_type_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !184
  %cond = trunc i64 %call8 to i1, !dbg !184
  br i1 %cond, label %then, label %else, !dbg !184

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !185
  %i.next = add i64 %i.cur, 1, !dbg !185
  store i64 %i.next, ptr %i, align 8, !dbg !185
  br label %for.cond, !dbg !185

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !186

then:                                             ; preds = %for.body
  ret i64 1, !dbg !185

else:                                             ; preds = %for.body
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  br label %for.inc, !dbg !185
}

define internal i64 @ensure_fn_declared(i64 %0, i64 %1, i64 %2) !dbg !187 {
entry:
  %ctx = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %ctx, align 8, !dbg !186
  %name = alloca i64, align 8, !dbg !186
  store i64 %1, ptr %name, align 8, !dbg !186
  %param_count = alloca i64, align 8, !dbg !186
  store i64 %2, ptr %param_count, align 8, !dbg !186
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !62
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !192
  %module = load i64, ptr %field, align 8, !dbg !192
  %name2 = load i64, ptr %name, align 8, !dbg !192, !tbaa !62
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !192
  %existing = alloca i64, align 8, !dbg !192
  store i64 %call, ptr %existing, align 8, !dbg !192
    #dbg_declare(ptr %existing, !189, !DIExpression(), !193)
  %ne = icmp ne i64 %call, 0, !dbg !192
  %ne.i64 = zext i1 %ne to i64, !dbg !192
  %cond = trunc i64 %ne.i64 to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i64 %call, !dbg !194

else:                                             ; preds = %entry
  br label %merge, !dbg !194

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !195, !tbaa !62
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !195
  %ty_native = alloca i64, align 8, !dbg !195
  store i64 %call4, ptr %ty_native, align 8, !dbg !195
    #dbg_declare(ptr %ty_native, !190, !DIExpression(), !196)
  %param_count5 = load i64, ptr %param_count, align 8, !dbg !197, !tbaa !62
  %call6 = call i64 @vela_make_fn_type_i64(i64 %call4, i64 %call4, i64 %param_count5, i64 0), !dbg !197
  %fn_ty = alloca i64, align 8, !dbg !197
  store i64 %call6, ptr %fn_ty, align 8, !dbg !197
    #dbg_declare(ptr %fn_ty, !191, !DIExpression(), !198)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !62
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !199
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !199
  %module10 = load i64, ptr %field9, align 8, !dbg !199
  %name11 = load i64, ptr %name, align 8, !dbg !199, !tbaa !62
  %call12 = call i64 @LLVMAddFunction(i64 %module10, i64 %name11, i64 %call6), !dbg !199
  ret i64 %call12, !dbg !199
}

define internal i64 @ensure_fn_declared_void(i64 %0, i64 %1, i64 %2) !dbg !200 {
entry:
  %ctx = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %ctx, align 8, !dbg !199
  %name = alloca i64, align 8, !dbg !199
  store i64 %1, ptr %name, align 8, !dbg !199
  %param_count = alloca i64, align 8, !dbg !199
  store i64 %2, ptr %param_count, align 8, !dbg !199
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !206, !tbaa !62
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !206
  %module = load i64, ptr %field, align 8, !dbg !206
  %name2 = load i64, ptr %name, align 8, !dbg !206, !tbaa !62
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !206
  %existing = alloca i64, align 8, !dbg !206
  store i64 %call, ptr %existing, align 8, !dbg !206
    #dbg_declare(ptr %existing, !202, !DIExpression(), !207)
  %ne = icmp ne i64 %call, 0, !dbg !206
  %ne.i64 = zext i1 %ne to i64, !dbg !206
  %cond = trunc i64 %ne.i64 to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  ret i64 %call, !dbg !208

else:                                             ; preds = %entry
  br label %merge, !dbg !208

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !209, !tbaa !62
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !209
  %ty_native = alloca i64, align 8, !dbg !209
  store i64 %call4, ptr %ty_native, align 8, !dbg !209
    #dbg_declare(ptr %ty_native, !203, !DIExpression(), !210)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !62
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !211
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !211
  %llvm_ctx = load i64, ptr %field7, align 8, !dbg !211
  %call8 = call i64 @LLVMVoidTypeInContext(i64 %llvm_ctx), !dbg !211
  %void_ret = alloca i64, align 8, !dbg !211
  store i64 %call8, ptr %void_ret, align 8, !dbg !211
    #dbg_declare(ptr %void_ret, !204, !DIExpression(), !212)
  %param_count9 = load i64, ptr %param_count, align 8, !dbg !213, !tbaa !62
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call8, i64 %call4, i64 %param_count9, i64 0), !dbg !213
  %fn_ty = alloca i64, align 8, !dbg !213
  store i64 %call10, ptr %fn_ty, align 8, !dbg !213
    #dbg_declare(ptr %fn_ty, !205, !DIExpression(), !214)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !62
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !215
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !215
  %module14 = load i64, ptr %field13, align 8, !dbg !215
  %name15 = load i64, ptr %name, align 8, !dbg !215, !tbaa !62
  %call16 = call i64 @LLVMAddFunction(i64 %module14, i64 %name15, i64 %call10), !dbg !215
  ret i64 %call16, !dbg !215
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @List.__index(i64, i64)

declare i64 @FieldDecl.__field_get_type_expr(i64)

define internal i64 @json_type_eq(i64 %0, i64 %1) !dbg !216 {
entry:
  %a = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %a, align 8, !dbg !220
  %b = alloca i64, align 8, !dbg !220
  store i64 %1, ptr %b, align 8, !dbg !220
  %a1 = load i64, ptr %a, align 8, !dbg !225, !tbaa !62
  %call = call i64 @strlen(i64 %a1), !dbg !225
  %alen = alloca i64, align 8, !dbg !225
  store i64 %call, ptr %alen, align 8, !dbg !225
    #dbg_declare(ptr %alen, !218, !DIExpression(), !226)
  %b2 = load i64, ptr %b, align 8, !dbg !227, !tbaa !62
  %call3 = call i64 @strlen(i64 %b2), !dbg !227
  %blen = alloca i64, align 8, !dbg !227
  store i64 %call3, ptr %blen, align 8, !dbg !227
    #dbg_declare(ptr %blen, !219, !DIExpression(), !228)
  %ne = icmp ne i64 %call, %call3, !dbg !227
  %ne.i64 = zext i1 %ne to i64, !dbg !227
  %cond = trunc i64 %ne.i64 to i1, !dbg !227
  br i1 %cond, label %then, label %else, !dbg !227

then:                                             ; preds = %entry
  ret i64 0, !dbg !229

else:                                             ; preds = %entry
  br label %merge, !dbg !229

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !230
  store i64 0, ptr %i, align 8, !dbg !230
  br label %for.cond, !dbg !230

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !230
  %cmp = icmp slt i64 %i4, %call, !dbg !230
  br i1 %cmp, label %for.body, label %for.end, !dbg !230

for.body:                                         ; preds = %for.cond
  %a5 = load i64, ptr %a, align 8, !dbg !230, !tbaa !62
  %i6 = load i64, ptr %i, align 8, !dbg !230, !tbaa !62
  %call7 = call i64 @byte_at(i64 %a5, i64 %i6), !dbg !230
  %b8 = load i64, ptr %b, align 8, !dbg !230, !tbaa !62
  %i9 = load i64, ptr %i, align 8, !dbg !230, !tbaa !62
  %call10 = call i64 @byte_at(i64 %b8, i64 %i9), !dbg !230
  %ne11 = icmp ne i64 %call7, %call10, !dbg !230
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !230
  %cond13 = trunc i64 %ne.i6412 to i1, !dbg !230
  br i1 %cond13, label %then14, label %else15, !dbg !230

for.inc:                                          ; preds = %merge16
  %i.cur = load i64, ptr %i, align 8, !dbg !231
  %i.next = add i64 %i.cur, 1, !dbg !231
  store i64 %i.next, ptr %i, align 8, !dbg !231
  br label %for.cond, !dbg !231

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !232

then14:                                           ; preds = %for.body
  ret i64 0, !dbg !231

else15:                                           ; preds = %for.body
  br label %merge16, !dbg !231

merge16:                                          ; preds = %else15
  br label %for.inc, !dbg !231
}

define internal i64 @is_json_struct_type(i64 %0) !dbg !221 {
entry:
  %type_name = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %type_name, align 8, !dbg !215
  %type_name1 = load i64, ptr %type_name, align 8, !dbg !233, !tbaa !62
  %call = call i64 @strlen(i64 %type_name1), !dbg !233
  %len = alloca i64, align 8, !dbg !233
  store i64 %call, ptr %len, align 8, !dbg !233
    #dbg_declare(ptr %len, !223, !DIExpression(), !234)
  %eq = icmp eq i64 %call, 0, !dbg !233
  %eq.i64 = zext i1 %eq to i64, !dbg !233
  %cond = trunc i64 %eq.i64 to i1, !dbg !233
  br i1 %cond, label %then, label %else, !dbg !233

then:                                             ; preds = %entry
  ret i64 0, !dbg !235

else:                                             ; preds = %entry
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !236, !tbaa !62
  %call3 = call i64 @byte_at(i64 %type_name2, i64 0), !dbg !236
  %first = alloca i64, align 8, !dbg !236
  store i64 %call3, ptr %first, align 8, !dbg !236
    #dbg_declare(ptr %first, !224, !DIExpression(), !237)
  %lt = icmp slt i64 %call3, 65, !dbg !236
  %lt.i64 = zext i1 %lt to i64, !dbg !236
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !236
  br i1 %cond4, label %then5, label %else6, !dbg !236

then5:                                            ; preds = %merge
  ret i64 0, !dbg !238

else6:                                            ; preds = %merge
  br label %merge7, !dbg !238

merge7:                                           ; preds = %else6
  %gt = icmp sgt i64 %call3, 90, !dbg !238
  %gt.i64 = zext i1 %gt to i64, !dbg !238
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !238
  br i1 %cond8, label %then9, label %else10, !dbg !238

then9:                                            ; preds = %merge7
  ret i64 0, !dbg !239

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !239

merge11:                                          ; preds = %else10
  %type_name12 = load i64, ptr %type_name, align 8, !dbg !239, !tbaa !62
  %call13 = call i64 @json_type_eq(i64 %type_name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !239
  %cond14 = trunc i64 %call13 to i1, !dbg !239
  br i1 %cond14, label %then15, label %else16, !dbg !239

then15:                                           ; preds = %merge11
  ret i64 0, !dbg !240

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !240

merge17:                                          ; preds = %else16
  %type_name18 = load i64, ptr %type_name, align 8, !dbg !240, !tbaa !62
  %call19 = call i64 @json_type_eq(i64 %type_name18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !240
  %cond20 = trunc i64 %call19 to i1, !dbg !240
  br i1 %cond20, label %then21, label %else22, !dbg !240

then21:                                           ; preds = %merge17
  ret i64 0, !dbg !241

else22:                                           ; preds = %merge17
  br label %merge23, !dbg !241

merge23:                                          ; preds = %else22
  %type_name24 = load i64, ptr %type_name, align 8, !dbg !241, !tbaa !62
  %call25 = call i64 @json_type_eq(i64 %type_name24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !241
  %cond26 = trunc i64 %call25 to i1, !dbg !241
  br i1 %cond26, label %then27, label %else28, !dbg !241

then27:                                           ; preds = %merge23
  ret i64 0, !dbg !242

else28:                                           ; preds = %merge23
  br label %merge29, !dbg !242

merge29:                                          ; preds = %else28
  %type_name30 = load i64, ptr %type_name, align 8, !dbg !242, !tbaa !62
  %call31 = call i64 @json_type_eq(i64 %type_name30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !242
  %cond32 = trunc i64 %call31 to i1, !dbg !242
  br i1 %cond32, label %then33, label %else34, !dbg !242

then33:                                           ; preds = %merge29
  ret i64 0, !dbg !243

else34:                                           ; preds = %merge29
  br label %merge35, !dbg !243

merge35:                                          ; preds = %else34
  %type_name36 = load i64, ptr %type_name, align 8, !dbg !243, !tbaa !62
  %call37 = call i64 @json_type_eq(i64 %type_name36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !243
  %cond38 = trunc i64 %call37 to i1, !dbg !243
  br i1 %cond38, label %then39, label %else40, !dbg !243

then39:                                           ; preds = %merge35
  ret i64 0, !dbg !244

else40:                                           ; preds = %merge35
  br label %merge41, !dbg !244

merge41:                                          ; preds = %else40
  %type_name42 = load i64, ptr %type_name, align 8, !dbg !244, !tbaa !62
  %call43 = call i64 @json_type_eq(i64 %type_name42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !244
  %cond44 = trunc i64 %call43 to i1, !dbg !244
  br i1 %cond44, label %then45, label %else46, !dbg !244

then45:                                           ; preds = %merge41
  ret i64 0, !dbg !245

else46:                                           ; preds = %merge41
  br label %merge47, !dbg !245

merge47:                                          ; preds = %else46
  ret i64 1, !dbg !220
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/json_serialize.vl", directory: ".")
!2 = distinct !DISubprogram(name: "emit_json_serialize", linkageName: "emit_json_serialize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!6 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 60, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "existing", scope: !2, file: !1, line: 63, type: !7)
!9 = !DILocalVariable(name: "ty_native", scope: !2, file: !1, line: 68, type: !7)
!10 = !DILocalVariable(name: "fn1_ty", scope: !2, file: !1, line: 69, type: !7)
!11 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 70, type: !7)
!12 = !DILocalVariable(name: "bb", scope: !2, file: !1, line: 75, type: !7)
!13 = !DILocalVariable(name: "prev_bb", scope: !2, file: !1, line: 76, type: !7)
!14 = !DILocalVariable(name: "self_param", scope: !2, file: !1, line: 79, type: !7)
!15 = !DILocalVariable(name: "fn0_ret_ty", scope: !2, file: !1, line: 82, type: !7)
!16 = !DILocalVariable(name: "fn2_ty", scope: !2, file: !1, line: 83, type: !7)
!17 = !DILocalVariable(name: "void_ret", scope: !2, file: !1, line: 84, type: !7)
!18 = !DILocalVariable(name: "void_ty", scope: !2, file: !1, line: 85, type: !7)
!19 = !DILocalVariable(name: "void2_ty", scope: !2, file: !1, line: 86, type: !7)
!20 = !DILocalVariable(name: "buf_alloc_fn", scope: !2, file: !1, line: 89, type: !7)
!21 = !DILocalVariable(name: "buf_dealloc_fn", scope: !2, file: !1, line: 90, type: !7)
!22 = !DILocalVariable(name: "build2_obj_open_fn", scope: !2, file: !1, line: 91, type: !7)
!23 = !DILocalVariable(name: "build2_obj_close_fn", scope: !2, file: !1, line: 92, type: !7)
!24 = !DILocalVariable(name: "build2_key_fn", scope: !2, file: !1, line: 93, type: !7)
!25 = !DILocalVariable(name: "build2_string_fn", scope: !2, file: !1, line: 94, type: !7)
!26 = !DILocalVariable(name: "build2_number_fn", scope: !2, file: !1, line: 95, type: !7)
!27 = !DILocalVariable(name: "build2_float_fn", scope: !2, file: !1, line: 96, type: !7)
!28 = !DILocalVariable(name: "build2_bool_fn", scope: !2, file: !1, line: 97, type: !7)
!29 = !DILocalVariable(name: "build2_raw_fn", scope: !2, file: !1, line: 98, type: !7)
!30 = !DILocalVariable(name: "build2_finish_fn", scope: !2, file: !1, line: 99, type: !7)
!31 = !DILocalVariable(name: "cap_val", scope: !2, file: !1, line: 102, type: !7)
!32 = !DILocalVariable(name: "alloc_args", scope: !2, file: !1, line: 103, type: !7)
!33 = !DILocalVariable(name: "buf_ptr", scope: !2, file: !1, line: 105, type: !7)
!34 = !DILocalVariable(name: "args1", scope: !2, file: !1, line: 108, type: !7)
!35 = !DILocalVariable(name: "field_count", scope: !2, file: !1, line: 113, type: !7)
!36 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 116, type: !7)
!37 = !DILocalVariable(name: "fte", scope: !2, file: !1, line: 117, type: !7)
!38 = !DILocalVariable(name: "ftype", scope: !2, file: !1, line: 118, type: !7)
!39 = !DILocalVariable(name: "key_str", scope: !2, file: !1, line: 121, type: !7)
!40 = !DILocalVariable(name: "key_args", scope: !2, file: !1, line: 122, type: !7)
!41 = !DILocalVariable(name: "getter_name", scope: !2, file: !1, line: 128, type: !7)
!42 = !DILocalVariable(name: "getter_fn", scope: !2, file: !1, line: 129, type: !7)
!43 = !DILocalVariable(name: "get_args", scope: !2, file: !1, line: 130, type: !7)
!44 = !DILocalVariable(name: "field_val", scope: !2, file: !1, line: 132, type: !7)
!45 = !DILocalVariable(name: "str_args", scope: !2, file: !1, line: 136, type: !7)
!46 = !DILocalVariable(name: "num_args", scope: !2, file: !1, line: 141, type: !7)
!47 = !DILocalVariable(name: "flt_args", scope: !2, file: !1, line: 146, type: !7)
!48 = !DILocalVariable(name: "bool_args", scope: !2, file: !1, line: 151, type: !7)
!49 = !DILocalVariable(name: "nested_fn_name", scope: !2, file: !1, line: 157, type: !7)
!50 = !DILocalVariable(name: "nested_fn_existing", scope: !2, file: !1, line: 158, type: !7)
!51 = !DILocalVariable(name: "nested_args", scope: !2, file: !1, line: 161, type: !7)
!52 = !DILocalVariable(name: "nested_json", scope: !2, file: !1, line: 163, type: !7)
!53 = !DILocalVariable(name: "raw_args", scope: !2, file: !1, line: 164, type: !7)
!54 = !DILocalVariable(name: "null_str2", scope: !2, file: !1, line: 170, type: !7)
!55 = !DILocalVariable(name: "null_args", scope: !2, file: !1, line: 171, type: !7)
!56 = !DILocalVariable(name: "null_str", scope: !2, file: !1, line: 178, type: !7)
!57 = !DILocalVariable(name: "unk_args", scope: !2, file: !1, line: 179, type: !7)
!58 = !DILocalVariable(name: "close_args", scope: !2, file: !1, line: 187, type: !7)
!59 = !DILocalVariable(name: "fin_args", scope: !2, file: !1, line: 192, type: !7)
!60 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 194, type: !7)
!61 = !DILocalVariable(name: "dealloc_args", scope: !2, file: !1, line: 197, type: !7)
!62 = !{!63, !63, i64 0}
!63 = !{!"vela_i64", !64, i64 0}
!64 = !{!"omnipotent_char", !65, i64 0}
!65 = !{!"Vela TBAA"}
!66 = !DILocation(line: 58, column: 37, scope: !2)
!67 = !DILocation(line: 60, column: 5, scope: !2)
!68 = !DILocation(line: 60, scope: !2)
!69 = !DILocation(line: 63, column: 5, scope: !2)
!70 = !DILocation(line: 63, scope: !2)
!71 = !DILocation(line: 65, column: 50, scope: !2)
!72 = !DILocation(line: 68, column: 5, scope: !2)
!73 = !DILocation(line: 68, scope: !2)
!74 = !DILocation(line: 69, column: 5, scope: !2)
!75 = !DILocation(line: 69, scope: !2)
!76 = !DILocation(line: 70, column: 5, scope: !2)
!77 = !DILocation(line: 70, scope: !2)
!78 = !DILocation(line: 75, column: 5, scope: !2)
!79 = !DILocation(line: 75, scope: !2)
!80 = !DILocation(line: 76, column: 5, scope: !2)
!81 = !DILocation(line: 76, scope: !2)
!82 = !DILocation(line: 79, column: 5, scope: !2)
!83 = !DILocation(line: 79, scope: !2)
!84 = !DILocation(line: 82, column: 5, scope: !2)
!85 = !DILocation(line: 82, scope: !2)
!86 = !DILocation(line: 83, column: 5, scope: !2)
!87 = !DILocation(line: 83, scope: !2)
!88 = !DILocation(line: 84, column: 5, scope: !2)
!89 = !DILocation(line: 84, scope: !2)
!90 = !DILocation(line: 85, column: 5, scope: !2)
!91 = !DILocation(line: 85, scope: !2)
!92 = !DILocation(line: 86, column: 5, scope: !2)
!93 = !DILocation(line: 86, scope: !2)
!94 = !DILocation(line: 89, column: 5, scope: !2)
!95 = !DILocation(line: 89, scope: !2)
!96 = !DILocation(line: 90, column: 5, scope: !2)
!97 = !DILocation(line: 90, scope: !2)
!98 = !DILocation(line: 91, column: 5, scope: !2)
!99 = !DILocation(line: 91, scope: !2)
!100 = !DILocation(line: 92, column: 5, scope: !2)
!101 = !DILocation(line: 92, scope: !2)
!102 = !DILocation(line: 93, column: 5, scope: !2)
!103 = !DILocation(line: 93, scope: !2)
!104 = !DILocation(line: 94, column: 5, scope: !2)
!105 = !DILocation(line: 94, scope: !2)
!106 = !DILocation(line: 95, column: 5, scope: !2)
!107 = !DILocation(line: 95, scope: !2)
!108 = !DILocation(line: 96, column: 5, scope: !2)
!109 = !DILocation(line: 96, scope: !2)
!110 = !DILocation(line: 97, column: 5, scope: !2)
!111 = !DILocation(line: 97, scope: !2)
!112 = !DILocation(line: 98, column: 5, scope: !2)
!113 = !DILocation(line: 98, scope: !2)
!114 = !DILocation(line: 99, column: 5, scope: !2)
!115 = !DILocation(line: 99, scope: !2)
!116 = !DILocation(line: 102, column: 5, scope: !2)
!117 = !DILocation(line: 102, scope: !2)
!118 = !DILocation(line: 103, column: 5, scope: !2)
!119 = !DILocation(line: 103, scope: !2)
!120 = !DILocation(line: 105, column: 5, scope: !2)
!121 = !DILocation(line: 105, scope: !2)
!122 = !DILocation(line: 108, column: 5, scope: !2)
!123 = !DILocation(line: 108, scope: !2)
!124 = !DILocation(line: 113, column: 5, scope: !2)
!125 = !DILocation(line: 113, scope: !2)
!126 = !DILocation(line: 115, column: 5, scope: !2)
!127 = !DILocation(line: 116, column: 9, scope: !2)
!128 = !DILocation(line: 116, scope: !2)
!129 = !DILocation(line: 117, column: 9, scope: !2)
!130 = !DILocation(line: 117, scope: !2)
!131 = !DILocation(line: 118, column: 9, scope: !2)
!132 = !DILocation(line: 118, scope: !2)
!133 = !DILocation(line: 121, column: 9, scope: !2)
!134 = !DILocation(line: 121, scope: !2)
!135 = !DILocation(line: 122, column: 9, scope: !2)
!136 = !DILocation(line: 122, scope: !2)
!137 = !DILocation(line: 128, column: 9, scope: !2)
!138 = !DILocation(line: 128, scope: !2)
!139 = !DILocation(line: 129, column: 9, scope: !2)
!140 = !DILocation(line: 129, scope: !2)
!141 = !DILocation(line: 130, column: 9, scope: !2)
!142 = !DILocation(line: 130, scope: !2)
!143 = !DILocation(line: 132, column: 9, scope: !2)
!144 = !DILocation(line: 132, scope: !2)
!145 = !DILocation(line: 179, column: 13, scope: !2)
!146 = !DILocation(line: 187, column: 5, scope: !2)
!147 = !DILocation(line: 187, scope: !2)
!148 = !DILocation(line: 192, column: 5, scope: !2)
!149 = !DILocation(line: 192, scope: !2)
!150 = !DILocation(line: 194, column: 5, scope: !2)
!151 = !DILocation(line: 194, scope: !2)
!152 = !DILocation(line: 197, column: 5, scope: !2)
!153 = !DILocation(line: 197, scope: !2)
!154 = !DILocation(line: 136, column: 13, scope: !2)
!155 = !DILocation(line: 136, scope: !2)
!156 = !DILocation(line: 141, column: 13, scope: !2)
!157 = !DILocation(line: 141, scope: !2)
!158 = !DILocation(line: 146, column: 13, scope: !2)
!159 = !DILocation(line: 146, scope: !2)
!160 = !DILocation(line: 151, column: 13, scope: !2)
!161 = !DILocation(line: 151, scope: !2)
!162 = !DILocation(line: 157, column: 13, scope: !2)
!163 = !DILocation(line: 157, scope: !2)
!164 = !DILocation(line: 158, column: 13, scope: !2)
!165 = !DILocation(line: 158, scope: !2)
!166 = !DILocation(line: 178, column: 13, scope: !2)
!167 = !DILocation(line: 178, scope: !2)
!168 = !DILocation(line: 179, scope: !2)
!169 = !DILocation(line: 161, column: 17, scope: !2)
!170 = !DILocation(line: 161, scope: !2)
!171 = !DILocation(line: 163, column: 17, scope: !2)
!172 = !DILocation(line: 163, scope: !2)
!173 = !DILocation(line: 164, column: 17, scope: !2)
!174 = !DILocation(line: 164, scope: !2)
!175 = !DILocation(line: 170, column: 17, scope: !2)
!176 = !DILocation(line: 170, scope: !2)
!177 = !DILocation(line: 171, column: 17, scope: !2)
!178 = !DILocation(line: 171, scope: !2)
!179 = distinct !DISubprogram(name: "has_json_annotation", linkageName: "has_json_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181}
!181 = !DILocalVariable(name: "ann_count", scope: !179, file: !1, line: 211, type: !7)
!182 = !DILocation(line: 211, column: 5, scope: !179)
!183 = !DILocation(line: 211, scope: !179)
!184 = !DILocation(line: 212, column: 5, scope: !179)
!185 = !DILocation(line: 214, column: 13, scope: !179)
!186 = !DILocation(line: 217, column: 5, scope: !179)
!187 = distinct !DISubprogram(name: "ensure_fn_declared", linkageName: "ensure_fn_declared", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190, !191}
!189 = !DILocalVariable(name: "existing", scope: !187, file: !1, line: 221, type: !7)
!190 = !DILocalVariable(name: "ty_native", scope: !187, file: !1, line: 223, type: !7)
!191 = !DILocalVariable(name: "fn_ty", scope: !187, file: !1, line: 224, type: !7)
!192 = !DILocation(line: 221, column: 5, scope: !187)
!193 = !DILocation(line: 221, scope: !187)
!194 = !DILocation(line: 222, column: 24, scope: !187)
!195 = !DILocation(line: 223, column: 5, scope: !187)
!196 = !DILocation(line: 223, scope: !187)
!197 = !DILocation(line: 224, column: 5, scope: !187)
!198 = !DILocation(line: 224, scope: !187)
!199 = !DILocation(line: 225, column: 5, scope: !187)
!200 = distinct !DISubprogram(name: "ensure_fn_declared_void", linkageName: "ensure_fn_declared_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202, !203, !204, !205}
!202 = !DILocalVariable(name: "existing", scope: !200, file: !1, line: 229, type: !7)
!203 = !DILocalVariable(name: "ty_native", scope: !200, file: !1, line: 231, type: !7)
!204 = !DILocalVariable(name: "void_ret", scope: !200, file: !1, line: 232, type: !7)
!205 = !DILocalVariable(name: "fn_ty", scope: !200, file: !1, line: 233, type: !7)
!206 = !DILocation(line: 229, column: 5, scope: !200)
!207 = !DILocation(line: 229, scope: !200)
!208 = !DILocation(line: 230, column: 24, scope: !200)
!209 = !DILocation(line: 231, column: 5, scope: !200)
!210 = !DILocation(line: 231, scope: !200)
!211 = !DILocation(line: 232, column: 5, scope: !200)
!212 = !DILocation(line: 232, scope: !200)
!213 = !DILocation(line: 233, column: 5, scope: !200)
!214 = !DILocation(line: 233, scope: !200)
!215 = !DILocation(line: 234, column: 5, scope: !200)
!216 = distinct !DISubprogram(name: "json_type_eq", linkageName: "json_type_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219}
!218 = !DILocalVariable(name: "alen", scope: !216, file: !1, line: 255, type: !7)
!219 = !DILocalVariable(name: "blen", scope: !216, file: !1, line: 256, type: !7)
!220 = !DILocation(line: 251, column: 5, scope: !221)
!221 = distinct !DISubprogram(name: "is_json_struct_type", linkageName: "is_json_struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223, !224}
!223 = !DILocalVariable(name: "len", scope: !221, file: !1, line: 238, type: !7)
!224 = !DILocalVariable(name: "first", scope: !221, file: !1, line: 240, type: !7)
!225 = !DILocation(line: 255, column: 5, scope: !216)
!226 = !DILocation(line: 255, scope: !216)
!227 = !DILocation(line: 256, column: 5, scope: !216)
!228 = !DILocation(line: 256, scope: !216)
!229 = !DILocation(line: 257, column: 23, scope: !216)
!230 = !DILocation(line: 258, column: 5, scope: !216)
!231 = !DILocation(line: 259, column: 45, scope: !216)
!232 = !DILocation(line: 261, column: 5, scope: !216)
!233 = !DILocation(line: 238, column: 5, scope: !221)
!234 = !DILocation(line: 238, scope: !221)
!235 = !DILocation(line: 239, column: 19, scope: !221)
!236 = !DILocation(line: 240, column: 5, scope: !221)
!237 = !DILocation(line: 240, scope: !221)
!238 = !DILocation(line: 242, column: 21, scope: !221)
!239 = !DILocation(line: 243, column: 21, scope: !221)
!240 = !DILocation(line: 245, column: 42, scope: !221)
!241 = !DILocation(line: 246, column: 44, scope: !221)
!242 = !DILocation(line: 247, column: 44, scope: !221)
!243 = !DILocation(line: 248, column: 43, scope: !221)
!244 = !DILocation(line: 249, column: 41, scope: !221)
!245 = !DILocation(line: 250, column: 41, scope: !221)
