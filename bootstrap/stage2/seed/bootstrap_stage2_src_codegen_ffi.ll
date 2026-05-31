; ModuleID = 'bootstrap/stage2/src/codegen/ffi.vl'
source_filename = "bootstrap/stage2/src/codegen/ffi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"ffi.result\00" }>
@.vstr.2 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_check_ptr_readable\00" }>
@.vstr.3 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_check_ptr_readable\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"ffi.arg.ptr\00" }>

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @call_with_actual_fn_type(i64, i64, i64, i64, i64)

declare i64 @validate_isolated_foreign_block(i64, i64)

declare i64 @is_capabilities_trap_foreign_fn(i64)

declare i64 @caps_lower_inner_t_to_llvm(i64, i64)

define internal i64 @ffi_lower_type(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %te = alloca i64, align 8
  store i64 %1, ptr %te, align 8
  %te1 = load i64, ptr %te, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %te1, 255
  %match.cmp = icmp eq i64 %tag, 3
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !10, !tbaa !5
  %call35 = call i64 @codegen_target_ty_size(i64 %ctx34), !dbg !10
  ret i64 %call35, !dbg !10

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !11, !tbaa !5
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !11
  %ty_ptr = load i64, ptr %field, align 8, !dbg !11
  ret i64 %ty_ptr, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !11

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %te1, 8, !dbg !11
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !5
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !12
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 13, !dbg !12
  %ty_ptr10 = load i64, ptr %field9, align 8, !dbg !12
  ret i64 %ty_ptr10, !dbg !12

match.next5:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !12
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !12

match.arm11:                                      ; preds = %match.next5
  %payload14 = ashr i64 %te1, 8, !dbg !12
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !5
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !13
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 13, !dbg !13
  %ty_ptr18 = load i64, ptr %field17, align 8, !dbg !13
  ret i64 %ty_ptr18, !dbg !13

match.next13:                                     ; preds = %match.next5
  %match.cmp20 = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !13

match.arm19:                                      ; preds = %match.next13
  %payload22 = ashr i64 %te1, 8, !dbg !13
  %s.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !13
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !13
  %name = load i64, ptr %field24, align 8, !dbg !13
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !13
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !13
  %strne = zext i1 %strne.cmp to i64, !dbg !13
  %cond = trunc i64 %strne to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

match.next21:                                     ; preds = %match.next13
  br label %match.arm31, !dbg !14

then:                                             ; preds = %match.arm19
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !5
  %s.ptr26 = inttoptr i64 %payload22 to ptr, !dbg !15
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !15
  %name28 = load i64, ptr %field27, align 8, !dbg !15
  %call = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx25, i64 %name28), !dbg !15
  ret i64 %call, !dbg !15

else:                                             ; preds = %match.arm19
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !14, !tbaa !5
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !14
  ret i64 %call30, !dbg !14

match.arm31:                                      ; preds = %match.next21
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !9, !tbaa !5
  %call33 = call i64 @codegen_target_ty_size(i64 %ctx32), !dbg !9
  ret i64 %call33, !dbg !9
}

declare i64 @str_eq(i64, i64)

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

define i64 @ffi_param_is_pointer(i64 %0) !dbg !16 {
entry:
  %te = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %te, align 8, !dbg !10
  %te1 = load i64, ptr %te, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %te1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 3, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 0, !dbg !18

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !10
  ret i64 1, !dbg !19

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !19

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %te1, 8, !dbg !19
  ret i64 1, !dbg !20

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 4, !dbg !20
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !20

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %te1, 8, !dbg !20
  ret i64 1, !dbg !21

match.next8:                                      ; preds = %match.next4
  br label %match.arm10, !dbg !21

match.arm10:                                      ; preds = %match.next8
  ret i64 0, !dbg !17
}

define internal i64 @codegen_foreign_fn(i64 %0, i64 %1) !dbg !22 {
entry:
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %ctx, align 8, !dbg !18
  %fn_decl = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %fn_decl, align 8, !dbg !18
  %fn_decl1 = load i64, ptr %fn_decl, align 8, !dbg !37, !tbaa !5
  %call = call i64 @ForeignFnDecl.__field_get_name(i64 %fn_decl1), !dbg !37
  %fname = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %fname, align 8, !dbg !37
    #dbg_declare(ptr %fname, !24, !DIExpression(), !38)
  %fn_decl2 = load i64, ptr %fn_decl, align 8, !dbg !39, !tbaa !5
  %call3 = call i64 @ForeignFnDecl.__field_get_params(i64 %fn_decl2), !dbg !39
  %fparams = alloca i64, align 8, !dbg !39
  store i64 %call3, ptr %fparams, align 8, !dbg !39
    #dbg_declare(ptr %fparams, !26, !DIExpression(), !40)
  %fn_decl4 = load i64, ptr %fn_decl, align 8, !dbg !41, !tbaa !5
  %call5 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %fn_decl4), !dbg !41
  %fret = alloca i64, align 8, !dbg !41
  store i64 %call5, ptr %fret, align 8, !dbg !41
    #dbg_declare(ptr %fret, !27, !DIExpression(), !42)
  %ret_ty = alloca i64, align 8, !dbg !43
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !43, !tbaa !5
  %s.ptr = inttoptr i64 %ctx6 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !43
  %ty_void = load i64, ptr %field, align 8, !dbg !43
  store i64 %ty_void, ptr %ret_ty, align 8, !dbg !43, !tbaa !5
    #dbg_declare(ptr %ret_ty, !28, !DIExpression(), !44)
  %call7 = call i64 @is_capabilities_trap_foreign_fn(i64 %call), !dbg !43
  %cond = trunc i64 %call7 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %tag = and i64 %call5, 255, !dbg !43
  %tag.val = call i64 @Option.Some(), !dbg !43
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

else:                                             ; preds = %entry
  %match.res20 = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res20, align 8, !dbg !45
  %tag21 = and i64 %call5, 255, !dbg !45
  %tag.val24 = call i64 @Option.Some(), !dbg !45
  %match.cmp25 = icmp eq i64 %tag21, %tag.val24, !dbg !45
  br i1 %match.cmp25, label %match.arm23, label %match.next26, !dbg !45

merge:                                            ; preds = %match.end22, %match.end
  %ifval34 = phi i64 [ %match.val, %match.end ], [ %match.val33, %match.end22 ], !dbg !46
  %param_types = alloca i64, align 8, !dbg !47
  %call35 = call i64 @List.new(), !dbg !47
  store i64 %call35, ptr %param_types, align 8, !dbg !47, !tbaa !5
    #dbg_declare(ptr %param_types, !30, !DIExpression(), !48)
  %call36 = call i64 @List.len(i64 %call3), !dbg !49
  %pc = alloca i64, align 8, !dbg !49
  store i64 %call36, ptr %pc, align 8, !dbg !49
    #dbg_declare(ptr %pc, !31, !DIExpression(), !50)
  %pi = alloca i64, align 8, !dbg !51
  store i64 0, ptr %pi, align 8, !dbg !51, !tbaa !5
    #dbg_declare(ptr %pi, !32, !DIExpression(), !52)
  br label %while.cond, !dbg !53

match.end:                                        ; preds = %match.arm17, %match.next, %merge13
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  br label %merge, !dbg !45

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call5, 8, !dbg !43
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !5
  %call9 = call i64 @caps_lower_inner_t_to_llvm(i64 %ctx8, i64 %payload), !dbg !54
  %inner_ty = alloca i64, align 8, !dbg !54
  store i64 %call9, ptr %inner_ty, align 8, !dbg !54
    #dbg_declare(ptr %inner_ty, !29, !DIExpression(), !55)
  %ne = icmp ne i64 %call9, 0, !dbg !54
  %ne.i64 = zext i1 %ne to i64, !dbg !54
  %cond10 = trunc i64 %ne.i64 to i1, !dbg !54
  br i1 %cond10, label %then11, label %else12, !dbg !54

match.next:                                       ; preds = %then
  %tag.val18 = call i64 @Option.None(), !dbg !45
  %match.cmp19 = icmp eq i64 %tag, %tag.val18, !dbg !45
  br i1 %match.cmp19, label %match.arm17, label %match.end, !dbg !45

then11:                                           ; preds = %match.arm
  store i64 %call9, ptr %ret_ty, align 8, !dbg !56, !tbaa !5
  br label %merge13, !dbg !56

else12:                                           ; preds = %match.arm
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !5
  %s.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !45
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 10, !dbg !45
  %ty_i64 = load i64, ptr %field16, align 8, !dbg !45
  store i64 %ty_i64, ptr %ret_ty, align 8, !dbg !45, !tbaa !5
  br label %merge13, !dbg !45

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call9, %then11 ], [ %ty_i64, %else12 ], !dbg !45
  store i64 %ifval, ptr %match.res, align 8, !dbg !45
  br label %match.end, !dbg !45

match.arm17:                                      ; preds = %match.next
  br label %match.end, !dbg !45

match.end22:                                      ; preds = %match.arm30, %match.next26, %match.arm23
  %match.val33 = load i64, ptr %match.res20, align 8, !dbg !46
  br label %merge, !dbg !46

match.arm23:                                      ; preds = %else
  %payload27 = ashr i64 %call5, 8, !dbg !45
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !46, !tbaa !5
  %call29 = call i64 @ffi_lower_type(i64 %ctx28, i64 %payload27), !dbg !46
  store i64 %call29, ptr %ret_ty, align 8, !dbg !46, !tbaa !5
  store i64 %call29, ptr %match.res20, align 8, !dbg !46
  br label %match.end22, !dbg !46

match.next26:                                     ; preds = %else
  %tag.val31 = call i64 @Option.None(), !dbg !46
  %match.cmp32 = icmp eq i64 %tag21, %tag.val31, !dbg !46
  br i1 %match.cmp32, label %match.arm30, label %match.end22, !dbg !46

match.arm30:                                      ; preds = %match.next26
  br label %match.end22, !dbg !46

while.cond:                                       ; preds = %while.body, %merge
  %pi37 = load i64, ptr %pi, align 8, !dbg !53, !tbaa !5
  %lt = icmp slt i64 %pi37, %call36, !dbg !53
  %lt.i64 = zext i1 %lt to i64, !dbg !53
  %cond38 = trunc i64 %lt.i64 to i1, !dbg !53
  br i1 %cond38, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %pi39 = load i64, ptr %pi, align 8, !dbg !57, !tbaa !5
  %idx = call i64 @List.__index(i64 %call3, i64 %pi39), !dbg !57
  %p = alloca i64, align 8, !dbg !57
  store i64 %idx, ptr %p, align 8, !dbg !57
    #dbg_declare(ptr %p, !33, !DIExpression(), !58)
  %call40 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !59
  %pte = alloca i64, align 8, !dbg !59
  store i64 %call40, ptr %pte, align 8, !dbg !59
    #dbg_declare(ptr %pte, !34, !DIExpression(), !60)
  %param_types41 = load i64, ptr %param_types, align 8, !dbg !59, !tbaa !5
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !59, !tbaa !5
  %call43 = call i64 @ffi_lower_type(i64 %ctx42, i64 %call40), !dbg !59
  %call44 = call i64 @List.push(i64 %param_types41, i64 %call43), !dbg !59
  %pi45 = load i64, ptr %pi, align 8, !dbg !61, !tbaa !5
  %add = add i64 %pi45, 1, !dbg !61
  store i64 %add, ptr %pi, align 8, !dbg !61, !tbaa !5
  br label %while.cond, !dbg !61

while.end:                                        ; preds = %while.cond
  %fn_ty = alloca i64, align 8, !dbg !62
  store i64 0, ptr %fn_ty, align 8, !dbg !62, !tbaa !5
    #dbg_declare(ptr %fn_ty, !35, !DIExpression(), !63)
  %eq = icmp eq i64 %call36, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond46 = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond46, label %then47, label %else48, !dbg !62

then47:                                           ; preds = %while.end
  %ret_ty50 = load i64, ptr %ret_ty, align 8, !dbg !64, !tbaa !5
  %call51 = call i64 @vela_make_fn_type_typed(i64 %ret_ty50, i64 0, i64 0), !dbg !64
  store i64 %call51, ptr %fn_ty, align 8, !dbg !64, !tbaa !5
  br label %merge49, !dbg !64

else48:                                           ; preds = %while.end
  %ret_ty52 = load i64, ptr %ret_ty, align 8, !dbg !65, !tbaa !5
  %param_types53 = load i64, ptr %param_types, align 8, !dbg !65, !tbaa !5
  %call54 = call i64 @vela_make_fn_type_typed(i64 %ret_ty52, i64 %param_types53, i64 0), !dbg !65
  store i64 %call54, ptr %fn_ty, align 8, !dbg !65, !tbaa !5
  br label %merge49, !dbg !65

merge49:                                          ; preds = %else48, %then47
  %ifval55 = phi i64 [ %call51, %then47 ], [ %call54, %else48 ], !dbg !65
  %fn_val = alloca i64, align 8, !dbg !66
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !66, !tbaa !5
  %s.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !66
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !66
  %module = load i64, ptr %field58, align 8, !dbg !66
  %call59 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call), !dbg !66
  store i64 %call59, ptr %fn_val, align 8, !dbg !66, !tbaa !5
    #dbg_declare(ptr %fn_val, !36, !DIExpression(), !67)
  %fn_val60 = load i64, ptr %fn_val, align 8, !dbg !66, !tbaa !5
  %eq61 = icmp eq i64 %fn_val60, 0, !dbg !66
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !66
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !66
  br i1 %cond63, label %then64, label %else65, !dbg !66

then64:                                           ; preds = %merge49
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !68, !tbaa !5
  %s.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !68
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 1, !dbg !68
  %module70 = load i64, ptr %field69, align 8, !dbg !68
  %fn_ty71 = load i64, ptr %fn_ty, align 8, !dbg !68, !tbaa !5
  %call72 = call i64 @LLVMAddFunction(i64 %module70, i64 %call, i64 %fn_ty71), !dbg !68
  store i64 %call72, ptr %fn_val, align 8, !dbg !68, !tbaa !5
  br label %merge66, !dbg !68

else65:                                           ; preds = %merge49
  br label %merge66, !dbg !68

merge66:                                          ; preds = %else65, %then64
  %ifval73 = phi i64 [ %call72, %then64 ], [ 0, %else65 ], !dbg !68
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !68, !tbaa !5
  %fn_val75 = load i64, ptr %fn_val, align 8, !dbg !68, !tbaa !5
  %fn_ty76 = load i64, ptr %fn_ty, align 8, !dbg !68, !tbaa !5
  %call77 = call i64 @CodegenCtx.register_foreign_fn(i64 %ctx74, i64 %call, i64 %fn_val75, i64 %fn_ty76), !dbg !68
  ret i64 %call77, !dbg !68
}

declare i64 @ForeignFnDecl.__field_get_name(i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_foreign_fn(i64, i64, i64, i64)

define i64 @codegen_foreign_block(i64 %0, i64 %1) !dbg !69 {
entry:
  %ctx = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %ctx, align 8, !dbg !68
  %fb = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %fb, align 8, !dbg !68
  %fb1 = load i64, ptr %fb, align 8, !dbg !75, !tbaa !5
  %call = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb1), !dbg !75
  %funcs = alloca i64, align 8, !dbg !75
  store i64 %call, ptr %funcs, align 8, !dbg !75
    #dbg_declare(ptr %funcs, !71, !DIExpression(), !76)
  %call2 = call i64 @List.len(i64 %call), !dbg !77
  %n = alloca i64, align 8, !dbg !77
  store i64 %call2, ptr %n, align 8, !dbg !77
    #dbg_declare(ptr %n, !72, !DIExpression(), !78)
  %i = alloca i64, align 8, !dbg !79
  store i64 0, ptr %i, align 8, !dbg !79, !tbaa !5
    #dbg_declare(ptr %i, !73, !DIExpression(), !80)
  br label %while.cond, !dbg !81

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !81, !tbaa !5
  %lt = icmp slt i64 %i3, %call2, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %cond = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %cond, label %while.body, label %while.end, !dbg !81

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !82, !tbaa !5
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !82
  %fd = alloca i64, align 8, !dbg !82
  store i64 %idx, ptr %fd, align 8, !dbg !82
    #dbg_declare(ptr %fd, !74, !DIExpression(), !83)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !82, !tbaa !5
  %call6 = call i64 @codegen_foreign_fn(i64 %ctx5, i64 %idx), !dbg !82
  %i7 = load i64, ptr %i, align 8, !dbg !84, !tbaa !5
  %add = add i64 %i7, 1, !dbg !84
  store i64 %add, ptr %i, align 8, !dbg !84, !tbaa !5
  br label %while.cond, !dbg !84

while.end:                                        ; preds = %while.cond
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !84, !tbaa !5
  %fb9 = load i64, ptr %fb, align 8, !dbg !84, !tbaa !5
  %call10 = call i64 @CodegenCtx.register_isolated_foreign_block(i64 %ctx8, i64 %fb9), !dbg !84
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !84, !tbaa !5
  %fb12 = load i64, ptr %fb, align 8, !dbg !84, !tbaa !5
  %call13 = call i64 @validate_isolated_foreign_block(i64 %ctx11, i64 %fb12), !dbg !84
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !84, !tbaa !5
  %fb15 = load i64, ptr %fb, align 8, !dbg !84, !tbaa !5
  %call16 = call i64 @CodegenCtx.register_capabilities_foreign_block(i64 %ctx14, i64 %fb15), !dbg !84
  ret i64 %call16, !dbg !84
}

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @CodegenCtx.register_isolated_foreign_block(i64, i64)

declare i64 @CodegenCtx.register_capabilities_foreign_block(i64, i64)

define i64 @codegen_ffi_call(i64 %0, i64 %1, i64 %2) !dbg !85 {
entry:
  %ctx = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %ctx, align 8, !dbg !84
  %fname = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %fname, align 8, !dbg !84
  %e = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %e, align 8, !dbg !84
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !94, !tbaa !5
  %fname2 = load i64, ptr %fname, align 8, !dbg !94, !tbaa !5
  %call = call i64 @CodegenCtx.lookup_foreign_fn_val(i64 %ctx1, i64 %fname2), !dbg !94
  %fn_val = alloca i64, align 8, !dbg !94
  store i64 %call, ptr %fn_val, align 8, !dbg !94
    #dbg_declare(ptr %fn_val, !87, !DIExpression(), !95)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !96, !tbaa !5
  %fname4 = load i64, ptr %fname, align 8, !dbg !96, !tbaa !5
  %call5 = call i64 @CodegenCtx.lookup_foreign_fn_ty(i64 %ctx3, i64 %fname4), !dbg !96
  %fn_ty = alloca i64, align 8, !dbg !96
  store i64 %call5, ptr %fn_ty, align 8, !dbg !96
    #dbg_declare(ptr %fn_ty, !88, !DIExpression(), !97)
  %eq = icmp eq i64 %call, 0, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %or.l = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !96

or.rhs:                                           ; preds = %entry
  %eq6 = icmp eq i64 %call5, 0, !dbg !96
  %eq.i647 = zext i1 %eq6 to i64, !dbg !96
  br label %or.merge, !dbg !96

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i647, %or.rhs ], !dbg !96
  %cond = trunc i64 %or to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %or.merge
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !5
  %fname9 = load i64, ptr %fname, align 8, !dbg !98, !tbaa !5
  %e10 = load i64, ptr %e, align 8, !dbg !98, !tbaa !5
  %call11 = call i64 @ffi_call_fallback(i64 %ctx8, i64 %fname9, i64 %e10), !dbg !98
  ret i64 %call11, !dbg !98

else:                                             ; preds = %or.merge
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %e12 = load i64, ptr %e, align 8, !dbg !99, !tbaa !5
  %s.ptr = inttoptr i64 %e12 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !99
  %args = load i64, ptr %field, align 8, !dbg !99
  %args13 = alloca i64, align 8, !dbg !99
  store i64 %args, ptr %args13, align 8, !dbg !99
    #dbg_declare(ptr %args13, !89, !DIExpression(), !100)
  %call14 = call i64 @List.len(i64 %args), !dbg !101
  %arg_count = alloca i64, align 8, !dbg !101
  store i64 %call14, ptr %arg_count, align 8, !dbg !101
    #dbg_declare(ptr %arg_count, !90, !DIExpression(), !102)
  %arg_vals = alloca i64, align 8, !dbg !103
  %call15 = call i64 @List.new(), !dbg !103
  store i64 %call15, ptr %arg_vals, align 8, !dbg !103, !tbaa !5
    #dbg_declare(ptr %arg_vals, !91, !DIExpression(), !104)
  %ai = alloca i64, align 8, !dbg !105
  store i64 0, ptr %ai, align 8, !dbg !105, !tbaa !5
    #dbg_declare(ptr %ai, !92, !DIExpression(), !106)
  br label %while.cond, !dbg !107

while.cond:                                       ; preds = %merge27, %merge
  %ai16 = load i64, ptr %ai, align 8, !dbg !107, !tbaa !5
  %lt = icmp slt i64 %ai16, %call14, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond17, label %while.body, label %while.end, !dbg !107

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !108
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !5
  %ai19 = load i64, ptr %ai, align 8, !dbg !108, !tbaa !5
  %idx = call i64 @List.__index(i64 %args, i64 %ai19), !dbg !108
  %call20 = call i64 @codegen_expr(i64 %ctx18, i64 %idx), !dbg !108
  store i64 %call20, ptr %v, align 8, !dbg !108, !tbaa !5
    #dbg_declare(ptr %v, !93, !DIExpression(), !109)
  %v21 = load i64, ptr %v, align 8, !dbg !108, !tbaa !5
  %eq22 = icmp eq i64 %v21, 0, !dbg !108
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !108
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !108
  br i1 %cond24, label %then25, label %else26, !dbg !108

while.end:                                        ; preds = %while.cond
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !5
  %arg_vals36 = load i64, ptr %arg_vals, align 8, !dbg !110, !tbaa !5
  %ref = load ptr, ptr %arg_vals, align 8, !dbg !110, !tbaa !111
  %call37 = call i64 @ffi_emit_boundary_checks(i64 %ctx35, i64 %call5, ptr %ref, i64 %call14), !dbg !110
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !113, !tbaa !5
  %arg_vals39 = load i64, ptr %arg_vals, align 8, !dbg !113, !tbaa !5
  %ref40 = load ptr, ptr %arg_vals, align 8, !dbg !113, !tbaa !111
  %call41 = call i64 @call_with_actual_fn_type(i64 %ctx38, i64 %call, i64 %call5, ptr %ref40, i64 %call14), !dbg !113
  ret i64 %call41, !dbg !113

then25:                                           ; preds = %while.body
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !5
  %call29 = call i64 @codegen_target_ty_size(i64 %ctx28), !dbg !114
  %call30 = call i64 @LLVMConstInt(i64 %call29, i64 0, i64 0), !dbg !114
  store i64 %call30, ptr %v, align 8, !dbg !114, !tbaa !5
  br label %merge27, !dbg !114

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !114

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %call30, %then25 ], [ 0, %else26 ], !dbg !114
  %arg_vals31 = load i64, ptr %arg_vals, align 8, !dbg !114, !tbaa !5
  %v32 = load i64, ptr %v, align 8, !dbg !114, !tbaa !5
  %call33 = call i64 @List.push(i64 %arg_vals31, i64 %v32), !dbg !114
  %ai34 = load i64, ptr %ai, align 8, !dbg !110, !tbaa !5
  %add = add i64 %ai34, 1, !dbg !110
  store i64 %add, ptr %ai, align 8, !dbg !110, !tbaa !5
  br label %while.cond, !dbg !110
}

declare i64 @CodegenCtx.lookup_foreign_fn_val(i64, i64)

declare i64 @CodegenCtx.lookup_foreign_fn_ty(i64, i64)

define internal i64 @ffi_call_fallback(i64 %0, i64 %1, i64 %2) !dbg !115 {
entry:
  %ctx = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %ctx, align 8, !dbg !113
  %fname = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %fname, align 8, !dbg !113
  %e = alloca i64, align 8, !dbg !113
  store i64 %2, ptr %e, align 8, !dbg !113
  %e1 = load i64, ptr %e, align 8, !dbg !125, !tbaa !5
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !125
  %args = load i64, ptr %field, align 8, !dbg !125
  %args2 = alloca i64, align 8, !dbg !125
  store i64 %args, ptr %args2, align 8, !dbg !125
    #dbg_declare(ptr %args2, !117, !DIExpression(), !126)
  %call = call i64 @List.len(i64 %args), !dbg !127
  %arg_count = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %arg_count, align 8, !dbg !127
    #dbg_declare(ptr %arg_count, !118, !DIExpression(), !128)
  %arg_vals = alloca i64, align 8, !dbg !129
  %call3 = call i64 @List.new(), !dbg !129
  store i64 %call3, ptr %arg_vals, align 8, !dbg !129, !tbaa !5
    #dbg_declare(ptr %arg_vals, !119, !DIExpression(), !130)
  %ai = alloca i64, align 8, !dbg !131
  store i64 0, ptr %ai, align 8, !dbg !131, !tbaa !5
    #dbg_declare(ptr %ai, !120, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %merge, %entry
  %ai4 = load i64, ptr %ai, align 8, !dbg !133, !tbaa !5
  %lt = icmp slt i64 %ai4, %call, !dbg !133
  %lt.i64 = zext i1 %lt to i64, !dbg !133
  %cond = trunc i64 %lt.i64 to i1, !dbg !133
  br i1 %cond, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !134
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !134, !tbaa !5
  %ai6 = load i64, ptr %ai, align 8, !dbg !134, !tbaa !5
  %idx = call i64 @List.__index(i64 %args, i64 %ai6), !dbg !134
  %call7 = call i64 @codegen_expr(i64 %ctx5, i64 %idx), !dbg !134
  store i64 %call7, ptr %v, align 8, !dbg !134, !tbaa !5
    #dbg_declare(ptr %v, !121, !DIExpression(), !135)
  %v8 = load i64, ptr %v, align 8, !dbg !134, !tbaa !5
  %eq = icmp eq i64 %v8, 0, !dbg !134
  %eq.i64 = zext i1 %eq to i64, !dbg !134
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !134
  br i1 %cond9, label %then, label %else, !dbg !134

while.end:                                        ; preds = %while.cond
  %existing = alloca i64, align 8, !dbg !136
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !136, !tbaa !5
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !136
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !136
  %module = load i64, ptr %field19, align 8, !dbg !136
  %fname20 = load i64, ptr %fname, align 8, !dbg !136, !tbaa !5
  %call21 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %fname20), !dbg !136
  store i64 %call21, ptr %existing, align 8, !dbg !136, !tbaa !5
    #dbg_declare(ptr %existing, !122, !DIExpression(), !137)
  %existing22 = load i64, ptr %existing, align 8, !dbg !136, !tbaa !5
  %eq23 = icmp eq i64 %existing22, 0, !dbg !136
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !136
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !136
  br i1 %cond25, label %then26, label %else27, !dbg !136

then:                                             ; preds = %while.body
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !138, !tbaa !5
  %call11 = call i64 @codegen_target_ty_size(i64 %ctx10), !dbg !138
  %call12 = call i64 @LLVMConstInt(i64 %call11, i64 0, i64 0), !dbg !138
  store i64 %call12, ptr %v, align 8, !dbg !138, !tbaa !5
  br label %merge, !dbg !138

else:                                             ; preds = %while.body
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !138
  %arg_vals13 = load i64, ptr %arg_vals, align 8, !dbg !138, !tbaa !5
  %v14 = load i64, ptr %v, align 8, !dbg !138, !tbaa !5
  %call15 = call i64 @List.push(i64 %arg_vals13, i64 %v14), !dbg !138
  %ai16 = load i64, ptr %ai, align 8, !dbg !139, !tbaa !5
  %add = add i64 %ai16, 1, !dbg !139
  store i64 %add, ptr %ai, align 8, !dbg !139, !tbaa !5
  br label %while.cond, !dbg !139

then26:                                           ; preds = %while.end
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !5
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !140
  %call31 = call i64 @LLVMFunctionType(i64 %call30, i64 0, i64 0, i64 1), !dbg !140
  %ty = alloca i64, align 8, !dbg !140
  store i64 %call31, ptr %ty, align 8, !dbg !140
    #dbg_declare(ptr %ty, !123, !DIExpression(), !141)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !142, !tbaa !5
  %s.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !142
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !142
  %module35 = load i64, ptr %field34, align 8, !dbg !142
  %fname36 = load i64, ptr %fname, align 8, !dbg !142, !tbaa !5
  %call37 = call i64 @LLVMAddFunction(i64 %module35, i64 %fname36, i64 %call31), !dbg !142
  store i64 %call37, ptr %existing, align 8, !dbg !142, !tbaa !5
  br label %merge28, !dbg !142

else27:                                           ; preds = %while.end
  br label %merge28, !dbg !142

merge28:                                          ; preds = %else27, %then26
  %ifval38 = phi i64 [ %call37, %then26 ], [ 0, %else27 ], !dbg !142
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !143, !tbaa !5
  %call40 = call i64 @codegen_target_ty_size(i64 %ctx39), !dbg !143
  %call41 = call i64 @LLVMFunctionType(i64 %call40, i64 0, i64 0, i64 1), !dbg !143
  %fn_ty2 = alloca i64, align 8, !dbg !143
  store i64 %call41, ptr %fn_ty2, align 8, !dbg !143
    #dbg_declare(ptr %fn_ty2, !124, !DIExpression(), !144)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !5
  %s.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !145
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !145
  %builder = load i64, ptr %field44, align 8, !dbg !145
  %existing45 = load i64, ptr %existing, align 8, !dbg !145, !tbaa !5
  %arg_vals46 = load i64, ptr %arg_vals, align 8, !dbg !145, !tbaa !5
  %call47 = call i64 @vela_build_call(i64 %builder, i64 %call41, i64 %existing45, i64 %arg_vals46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !145
  ret i64 %call47, !dbg !145
}

define internal i64 @ffi_emit_boundary_checks(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !146 {
entry:
  %ctx = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %ctx, align 8, !dbg !145
  %fn_ty = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %fn_ty, align 8, !dbg !145
  %arg_vals = alloca i64, align 8, !dbg !145
  store i64 %2, ptr %arg_vals, align 8, !dbg !145
  %total = alloca i64, align 8, !dbg !145
  store i64 %3, ptr %total, align 8, !dbg !145
  %check_fn = alloca i64, align 8, !dbg !156
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !156, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !156
  %module = load i64, ptr %field, align 8, !dbg !156
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !156
  store i64 %call, ptr %check_fn, align 8, !dbg !156, !tbaa !5
    #dbg_declare(ptr %check_fn, !148, !DIExpression(), !157)
  %check_ty = alloca i64, align 8, !dbg !158
  store i64 0, ptr %check_ty, align 8, !dbg !158, !tbaa !5
    #dbg_declare(ptr %check_ty, !149, !DIExpression(), !159)
  %check_fn2 = load i64, ptr %check_fn, align 8, !dbg !158, !tbaa !5
  %eq = icmp eq i64 %check_fn2, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  %cparams = alloca i64, align 8, !dbg !160
  %call3 = call i64 @List.new(), !dbg !160
  store i64 %call3, ptr %cparams, align 8, !dbg !160, !tbaa !5
    #dbg_declare(ptr %cparams, !150, !DIExpression(), !161)
  %cparams4 = load i64, ptr %cparams, align 8, !dbg !160, !tbaa !5
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !5
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !160
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 13, !dbg !160
  %ty_ptr = load i64, ptr %field7, align 8, !dbg !160
  %call8 = call i64 @List.push(i64 %cparams4, i64 %ty_ptr), !dbg !160
  %cparams9 = load i64, ptr %cparams, align 8, !dbg !160, !tbaa !5
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !5
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !160
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 10, !dbg !160
  %ty_i64 = load i64, ptr %field12, align 8, !dbg !160
  %call13 = call i64 @List.push(i64 %cparams9, i64 %ty_i64), !dbg !160
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !162, !tbaa !5
  %s.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !162
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 6, !dbg !162
  %ty_i1 = load i64, ptr %field16, align 8, !dbg !162
  %cparams17 = load i64, ptr %cparams, align 8, !dbg !162, !tbaa !5
  %call18 = call i64 @vela_make_fn_type_typed(i64 %ty_i1, i64 %cparams17, i64 0), !dbg !162
  store i64 %call18, ptr %check_ty, align 8, !dbg !162, !tbaa !5
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !163, !tbaa !5
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !163
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !163
  %module22 = load i64, ptr %field21, align 8, !dbg !163
  %check_ty23 = load i64, ptr %check_ty, align 8, !dbg !163, !tbaa !5
  %call24 = call i64 @LLVMAddFunction(i64 %module22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %check_ty23), !dbg !163
  store i64 %call24, ptr %check_fn, align 8, !dbg !163, !tbaa !5
  br label %merge, !dbg !163

else:                                             ; preds = %entry
  %cparams25 = alloca i64, align 8, !dbg !164
  %call26 = call i64 @List.new(), !dbg !164
  store i64 %call26, ptr %cparams25, align 8, !dbg !164, !tbaa !5
    #dbg_declare(ptr %cparams25, !151, !DIExpression(), !165)
  %cparams27 = load i64, ptr %cparams25, align 8, !dbg !164, !tbaa !5
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !164, !tbaa !5
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !164
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 13, !dbg !164
  %ty_ptr31 = load i64, ptr %field30, align 8, !dbg !164
  %call32 = call i64 @List.push(i64 %cparams27, i64 %ty_ptr31), !dbg !164
  %cparams33 = load i64, ptr %cparams25, align 8, !dbg !164, !tbaa !5
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !164, !tbaa !5
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !164
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 10, !dbg !164
  %ty_i6437 = load i64, ptr %field36, align 8, !dbg !164
  %call38 = call i64 @List.push(i64 %cparams33, i64 %ty_i6437), !dbg !164
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !166, !tbaa !5
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !166
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 6, !dbg !166
  %ty_i142 = load i64, ptr %field41, align 8, !dbg !166
  %cparams43 = load i64, ptr %cparams25, align 8, !dbg !166, !tbaa !5
  %call44 = call i64 @vela_make_fn_type_typed(i64 %ty_i142, i64 %cparams43, i64 0), !dbg !166
  store i64 %call44, ptr %check_ty, align 8, !dbg !166, !tbaa !5
  br label %merge, !dbg !166

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ %call44, %else ], !dbg !166
  %ai = alloca i64, align 8, !dbg !167
  store i64 0, ptr %ai, align 8, !dbg !167, !tbaa !5
    #dbg_declare(ptr %ai, !152, !DIExpression(), !168)
  br label %while.cond, !dbg !169

while.cond:                                       ; preds = %merge60, %merge
  %ai45 = load i64, ptr %ai, align 8, !dbg !169, !tbaa !5
  %total46 = load i64, ptr %total, align 8, !dbg !169, !tbaa !5
  %lt = icmp slt i64 %ai45, %total46, !dbg !169
  %lt.i64 = zext i1 %lt to i64, !dbg !169
  %cond47 = trunc i64 %lt.i64 to i1, !dbg !169
  br i1 %cond47, label %while.body, label %while.end, !dbg !169

while.body:                                       ; preds = %while.cond
  %fn_ty48 = load i64, ptr %fn_ty, align 8, !dbg !170, !tbaa !5
  %ai49 = load i64, ptr %ai, align 8, !dbg !170, !tbaa !5
  %call50 = call i64 @vela_fn_type_get_param_type(i64 %fn_ty48, i64 %ai49), !dbg !170
  %pty = alloca i64, align 8, !dbg !170
  store i64 %call50, ptr %pty, align 8, !dbg !170
    #dbg_declare(ptr %pty, !153, !DIExpression(), !171)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !170, !tbaa !5
  %s.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !170
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 13, !dbg !170
  %ty_ptr54 = load i64, ptr %field53, align 8, !dbg !170
  %eq55 = icmp eq i64 %call50, %ty_ptr54, !dbg !170
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !170
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !170
  br i1 %cond57, label %then58, label %else59, !dbg !170

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !172

then58:                                           ; preds = %while.body
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !173, !tbaa !5
  %arg_vals62 = load i64, ptr %arg_vals, align 8, !dbg !173, !tbaa !5
  %ai63 = load i64, ptr %ai, align 8, !dbg !173, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %arg_vals62, i64 %ai63), !dbg !173
  %call64 = call i64 @ffi_int_to_ptr(i64 %ctx61, i64 %tget), !dbg !173
  %arg_ptr = alloca i64, align 8, !dbg !173
  store i64 %call64, ptr %arg_ptr, align 8, !dbg !173
    #dbg_declare(ptr %arg_ptr, !154, !DIExpression(), !174)
  %cargs = alloca i64, align 8, !dbg !175
  %call65 = call i64 @List.new(), !dbg !175
  store i64 %call65, ptr %cargs, align 8, !dbg !175, !tbaa !5
    #dbg_declare(ptr %cargs, !155, !DIExpression(), !176)
  %cargs66 = load i64, ptr %cargs, align 8, !dbg !175, !tbaa !5
  %call67 = call i64 @List.push(i64 %cargs66, i64 %call64), !dbg !175
  %cargs68 = load i64, ptr %cargs, align 8, !dbg !175, !tbaa !5
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !175, !tbaa !5
  %s.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !175
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 10, !dbg !175
  %ty_i6472 = load i64, ptr %field71, align 8, !dbg !175
  %call73 = call i64 @LLVMConstInt(i64 %ty_i6472, i64 1, i64 0), !dbg !175
  %call74 = call i64 @List.push(i64 %cargs68, i64 %call73), !dbg !175
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !175, !tbaa !5
  %s.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !175
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !175
  %builder = load i64, ptr %field77, align 8, !dbg !175
  %check_ty78 = load i64, ptr %check_ty, align 8, !dbg !175, !tbaa !5
  %check_fn79 = load i64, ptr %check_fn, align 8, !dbg !175, !tbaa !5
  %cargs80 = load i64, ptr %cargs, align 8, !dbg !175, !tbaa !5
  %call81 = call i64 @vela_build_call(i64 %builder, i64 %check_ty78, i64 %check_fn79, i64 %cargs80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !175
  br label %merge60, !dbg !175

else59:                                           ; preds = %while.body
  br label %merge60, !dbg !175

merge60:                                          ; preds = %else59, %then58
  %ifval82 = phi i64 [ %call81, %then58 ], [ 0, %else59 ], !dbg !175
  %ai83 = load i64, ptr %ai, align 8, !dbg !172, !tbaa !5
  %add = add i64 %ai83, 1, !dbg !172
  store i64 %add, ptr %ai, align 8, !dbg !172, !tbaa !5
  br label %while.cond, !dbg !172
}

define internal i64 @ffi_int_to_ptr(i64 %0, i64 %1) !dbg !177 {
entry:
  %ctx = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %ctx, align 8, !dbg !172
  %v = alloca i64, align 8, !dbg !172
  store i64 %1, ptr %v, align 8, !dbg !172
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !178, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !178
  %builder = load i64, ptr %field, align 8, !dbg !178
  %v2 = load i64, ptr %v, align 8, !dbg !178, !tbaa !5
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !178, !tbaa !5
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !178
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 13, !dbg !178
  %ty_ptr = load i64, ptr %field5, align 8, !dbg !178
  %call = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %v2, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !178
  ret i64 %call, !dbg !178
}

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ffi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ffi_lower_type", linkageName: "ffi_lower_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 58, column: 16, scope: !2)
!10 = !DILocation(line: 60, column: 5, scope: !2)
!11 = !DILocation(line: 49, column: 33, scope: !2)
!12 = !DILocation(line: 50, column: 30, scope: !2)
!13 = !DILocation(line: 51, column: 32, scope: !2)
!14 = !DILocation(line: 56, column: 13, scope: !2)
!15 = !DILocation(line: 54, column: 17, scope: !2)
!16 = distinct !DISubprogram(name: "ffi_param_is_pointer", linkageName: "ffi_param_is_pointer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 71, column: 16, scope: !16)
!18 = !DILocation(line: 73, column: 5, scope: !16)
!19 = !DILocation(line: 68, column: 33, scope: !16)
!20 = !DILocation(line: 69, column: 30, scope: !16)
!21 = !DILocation(line: 70, column: 32, scope: !16)
!22 = distinct !DISubprogram(name: "codegen_foreign_fn", linkageName: "codegen_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36}
!24 = !DILocalVariable(name: "fname", scope: !22, file: !1, line: 79, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocalVariable(name: "fparams", scope: !22, file: !1, line: 80, type: !25)
!27 = !DILocalVariable(name: "fret", scope: !22, file: !1, line: 81, type: !25)
!28 = !DILocalVariable(name: "ret_ty", scope: !22, file: !1, line: 86, type: !25)
!29 = !DILocalVariable(name: "inner_ty", scope: !22, file: !1, line: 90, type: !25)
!30 = !DILocalVariable(name: "param_types", scope: !22, file: !1, line: 107, type: !25)
!31 = !DILocalVariable(name: "pc", scope: !22, file: !1, line: 108, type: !25)
!32 = !DILocalVariable(name: "pi", scope: !22, file: !1, line: 109, type: !25)
!33 = !DILocalVariable(name: "p", scope: !22, file: !1, line: 111, type: !25)
!34 = !DILocalVariable(name: "pte", scope: !22, file: !1, line: 112, type: !25)
!35 = !DILocalVariable(name: "fn_ty", scope: !22, file: !1, line: 120, type: !25)
!36 = !DILocalVariable(name: "fn_val", scope: !22, file: !1, line: 127, type: !25)
!37 = !DILocation(line: 79, column: 5, scope: !22)
!38 = !DILocation(line: 79, scope: !22)
!39 = !DILocation(line: 80, column: 5, scope: !22)
!40 = !DILocation(line: 80, scope: !22)
!41 = !DILocation(line: 81, column: 5, scope: !22)
!42 = !DILocation(line: 81, scope: !22)
!43 = !DILocation(line: 86, column: 5, scope: !22)
!44 = !DILocation(line: 86, scope: !22)
!45 = !DILocation(line: 94, column: 28, scope: !22)
!46 = !DILocation(line: 101, column: 41, scope: !22)
!47 = !DILocation(line: 107, column: 5, scope: !22)
!48 = !DILocation(line: 107, scope: !22)
!49 = !DILocation(line: 108, column: 5, scope: !22)
!50 = !DILocation(line: 108, scope: !22)
!51 = !DILocation(line: 109, column: 5, scope: !22)
!52 = !DILocation(line: 109, scope: !22)
!53 = !DILocation(line: 110, column: 5, scope: !22)
!54 = !DILocation(line: 90, column: 17, scope: !22)
!55 = !DILocation(line: 90, scope: !22)
!56 = !DILocation(line: 92, column: 28, scope: !22)
!57 = !DILocation(line: 111, column: 9, scope: !22)
!58 = !DILocation(line: 111, scope: !22)
!59 = !DILocation(line: 112, column: 9, scope: !22)
!60 = !DILocation(line: 112, scope: !22)
!61 = !DILocation(line: 114, column: 12, scope: !22)
!62 = !DILocation(line: 120, column: 5, scope: !22)
!63 = !DILocation(line: 120, scope: !22)
!64 = !DILocation(line: 122, column: 15, scope: !22)
!65 = !DILocation(line: 124, column: 15, scope: !22)
!66 = !DILocation(line: 127, column: 5, scope: !22)
!67 = !DILocation(line: 127, scope: !22)
!68 = !DILocation(line: 129, column: 16, scope: !22)
!69 = distinct !DISubprogram(name: "codegen_foreign_block", linkageName: "codegen_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74}
!71 = !DILocalVariable(name: "funcs", scope: !69, file: !1, line: 137, type: !25)
!72 = !DILocalVariable(name: "n", scope: !69, file: !1, line: 138, type: !25)
!73 = !DILocalVariable(name: "i", scope: !69, file: !1, line: 139, type: !25)
!74 = !DILocalVariable(name: "fd", scope: !69, file: !1, line: 141, type: !25)
!75 = !DILocation(line: 137, column: 5, scope: !69)
!76 = !DILocation(line: 137, scope: !69)
!77 = !DILocation(line: 138, column: 5, scope: !69)
!78 = !DILocation(line: 138, scope: !69)
!79 = !DILocation(line: 139, column: 5, scope: !69)
!80 = !DILocation(line: 139, scope: !69)
!81 = !DILocation(line: 140, column: 5, scope: !69)
!82 = !DILocation(line: 141, column: 9, scope: !69)
!83 = !DILocation(line: 141, scope: !69)
!84 = !DILocation(line: 143, column: 11, scope: !69)
!85 = distinct !DISubprogram(name: "codegen_ffi_call", linkageName: "codegen_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90, !91, !92, !93}
!87 = !DILocalVariable(name: "fn_val", scope: !85, file: !1, line: 165, type: !25)
!88 = !DILocalVariable(name: "fn_ty", scope: !85, file: !1, line: 166, type: !25)
!89 = !DILocalVariable(name: "args", scope: !85, file: !1, line: 176, type: !25)
!90 = !DILocalVariable(name: "arg_count", scope: !85, file: !1, line: 177, type: !25)
!91 = !DILocalVariable(name: "arg_vals", scope: !85, file: !1, line: 178, type: !25)
!92 = !DILocalVariable(name: "ai", scope: !85, file: !1, line: 179, type: !25)
!93 = !DILocalVariable(name: "v", scope: !85, file: !1, line: 181, type: !25)
!94 = !DILocation(line: 165, column: 5, scope: !85)
!95 = !DILocation(line: 165, scope: !85)
!96 = !DILocation(line: 166, column: 5, scope: !85)
!97 = !DILocation(line: 166, scope: !85)
!98 = !DILocation(line: 172, column: 9, scope: !85)
!99 = !DILocation(line: 176, column: 5, scope: !85)
!100 = !DILocation(line: 176, scope: !85)
!101 = !DILocation(line: 177, column: 5, scope: !85)
!102 = !DILocation(line: 177, scope: !85)
!103 = !DILocation(line: 178, column: 5, scope: !85)
!104 = !DILocation(line: 178, scope: !85)
!105 = !DILocation(line: 179, column: 5, scope: !85)
!106 = !DILocation(line: 179, scope: !85)
!107 = !DILocation(line: 180, column: 5, scope: !85)
!108 = !DILocation(line: 181, column: 9, scope: !85)
!109 = !DILocation(line: 181, scope: !85)
!110 = !DILocation(line: 184, column: 12, scope: !85)
!111 = !{!112, !112, i64 0}
!112 = !{!"vela_ptr", !7, i64 0}
!113 = !DILocation(line: 196, column: 5, scope: !85)
!114 = !DILocation(line: 182, column: 23, scope: !85)
!115 = distinct !DISubprogram(name: "ffi_call_fallback", linkageName: "ffi_call_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121, !122, !123, !124}
!117 = !DILocalVariable(name: "args", scope: !115, file: !1, line: 202, type: !25)
!118 = !DILocalVariable(name: "arg_count", scope: !115, file: !1, line: 203, type: !25)
!119 = !DILocalVariable(name: "arg_vals", scope: !115, file: !1, line: 204, type: !25)
!120 = !DILocalVariable(name: "ai", scope: !115, file: !1, line: 205, type: !25)
!121 = !DILocalVariable(name: "v", scope: !115, file: !1, line: 207, type: !25)
!122 = !DILocalVariable(name: "existing", scope: !115, file: !1, line: 212, type: !25)
!123 = !DILocalVariable(name: "ty", scope: !115, file: !1, line: 214, type: !25)
!124 = !DILocalVariable(name: "fn_ty2", scope: !115, file: !1, line: 217, type: !25)
!125 = !DILocation(line: 202, column: 5, scope: !115)
!126 = !DILocation(line: 202, scope: !115)
!127 = !DILocation(line: 203, column: 5, scope: !115)
!128 = !DILocation(line: 203, scope: !115)
!129 = !DILocation(line: 204, column: 5, scope: !115)
!130 = !DILocation(line: 204, scope: !115)
!131 = !DILocation(line: 205, column: 5, scope: !115)
!132 = !DILocation(line: 205, scope: !115)
!133 = !DILocation(line: 206, column: 5, scope: !115)
!134 = !DILocation(line: 207, column: 9, scope: !115)
!135 = !DILocation(line: 207, scope: !115)
!136 = !DILocation(line: 212, column: 5, scope: !115)
!137 = !DILocation(line: 212, scope: !115)
!138 = !DILocation(line: 208, column: 23, scope: !115)
!139 = !DILocation(line: 210, column: 12, scope: !115)
!140 = !DILocation(line: 214, column: 9, scope: !115)
!141 = !DILocation(line: 214, scope: !115)
!142 = !DILocation(line: 215, column: 18, scope: !115)
!143 = !DILocation(line: 217, column: 5, scope: !115)
!144 = !DILocation(line: 217, scope: !115)
!145 = !DILocation(line: 218, column: 5, scope: !115)
!146 = distinct !DISubprogram(name: "ffi_emit_boundary_checks", linkageName: "ffi_emit_boundary_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150, !151, !152, !153, !154, !155}
!148 = !DILocalVariable(name: "check_fn", scope: !146, file: !1, line: 228, type: !25)
!149 = !DILocalVariable(name: "check_ty", scope: !146, file: !1, line: 229, type: !25)
!150 = !DILocalVariable(name: "cparams", scope: !146, file: !1, line: 231, type: !25)
!151 = !DILocalVariable(name: "cparams", scope: !146, file: !1, line: 237, type: !25)
!152 = !DILocalVariable(name: "ai", scope: !146, file: !1, line: 243, type: !25)
!153 = !DILocalVariable(name: "pty", scope: !146, file: !1, line: 245, type: !25)
!154 = !DILocalVariable(name: "arg_ptr", scope: !146, file: !1, line: 248, type: !25)
!155 = !DILocalVariable(name: "cargs", scope: !146, file: !1, line: 249, type: !25)
!156 = !DILocation(line: 228, column: 5, scope: !146)
!157 = !DILocation(line: 228, scope: !146)
!158 = !DILocation(line: 229, column: 5, scope: !146)
!159 = !DILocation(line: 229, scope: !146)
!160 = !DILocation(line: 231, column: 9, scope: !146)
!161 = !DILocation(line: 231, scope: !146)
!162 = !DILocation(line: 234, column: 18, scope: !146)
!163 = !DILocation(line: 235, column: 18, scope: !146)
!164 = !DILocation(line: 237, column: 9, scope: !146)
!165 = !DILocation(line: 237, scope: !146)
!166 = !DILocation(line: 240, column: 18, scope: !146)
!167 = !DILocation(line: 243, column: 5, scope: !146)
!168 = !DILocation(line: 243, scope: !146)
!169 = !DILocation(line: 244, column: 5, scope: !146)
!170 = !DILocation(line: 245, column: 9, scope: !146)
!171 = !DILocation(line: 245, scope: !146)
!172 = !DILocation(line: 255, column: 12, scope: !146)
!173 = !DILocation(line: 248, column: 13, scope: !146)
!174 = !DILocation(line: 248, scope: !146)
!175 = !DILocation(line: 249, column: 13, scope: !146)
!176 = !DILocation(line: 249, scope: !146)
!177 = distinct !DISubprogram(name: "ffi_int_to_ptr", linkageName: "ffi_int_to_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!178 = !DILocation(line: 263, column: 5, scope: !177)
