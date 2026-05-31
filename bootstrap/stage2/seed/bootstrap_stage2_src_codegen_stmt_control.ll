; ModuleID = 'bootstrap/stage2/src/codegen/stmt_control.vl'
source_filename = "bootstrap/stage2/src/codegen/stmt_control.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"for.cond\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"for.body\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"for.inc\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"for.end\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cmp\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.cur\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"i.next\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"List.len\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlen\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"__iter_i\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"iter.cond\00" }>
@.vstr.21 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"iter.body\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"iter.inc\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"iter.end\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cmp\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.cur\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"List.__index\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"elem\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"elem\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.inc\00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"i.next\00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"while.cond\00" }>
@.vstr.36 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"while.body\00" }>
@.vstr.37 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"while.end\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"cond\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop.body\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"loop.end\00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"post.break\00" }>
@.vstr.42 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"post.cont\00" }>
@.vstr.43 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"defer: only 0-1 args supported, skipping\00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"defer: method with extra args not supported, skipping\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"d.recv\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.49 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"defer: only 0-1 args supported, skipping\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"d.arg\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"rv.ptr\00" }>
@.vstr.52 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"ed.tag.i8\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ed.tag\00" }>
@.vstr.54 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"rv.int\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"errtag\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"iserr\00" }>
@.vstr.57 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ed.run\00" }>
@.vstr.58 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ed.skip\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"d.ld\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"d.call\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @byte_at(i64, i64)

declare i64 @push_loop(i64, i64, i64)

declare i64 @pop_loop(i64)

declare i64 @loop_break_bb(i64)

declare i64 @loop_cont_bb(i64)

declare i64 @push_defer(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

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

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @abi_is_typed()

declare i64 @abi_get_fn_ret()

declare i64 @i64_to_typed_ret(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @pos_line(i64)

declare i64 @pos_col(i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @lookup_sym_list_elem_type(i64, i64)

declare i64 @lookup_struct_field_list_elem_type(i64, i64, i64)

declare i64 @lookup_fn_ret_list_elem_type(i64, i64)

declare i64 @detect_callee_name(i64, i64)

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @codegen_typed_list_len(i64, i64)

declare i64 @codegen_typed_list_get(i64, i64, i64, i64)

define internal i64 @infer_iter_elem_type(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %expr = alloca i64, align 8
  store i64 %1, ptr %expr, align 8
  %expr1 = load i64, ptr %expr, align 8, !tbaa !11
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %expr1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm30, %merge27, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !16

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !17, !tbaa !11
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !17
  %call3 = call i64 @lookup_sym_list_elem_type(i64 %ctx2, i64 %call), !dbg !17
  ret i64 %call3, !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 8, !dbg !17
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !17

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %expr1, 8, !dbg !17
  %call8 = call i64 @FieldExpr.__field_get_x(i64 %payload7), !dbg !18
  %fx = alloca i64, align 8, !dbg !18
  store i64 %call8, ptr %fx, align 8, !dbg !18
    #dbg_declare(ptr %fx, !6, !DIExpression(), !19)
  %call9 = call i64 @FieldExpr.__field_get_field(i64 %payload7), !dbg !20
  %ff = alloca i64, align 8, !dbg !20
  store i64 %call9, ptr %ff, align 8, !dbg !20
    #dbg_declare(ptr %ff, !8, !DIExpression(), !21)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !11
  %call11 = call i64 @infer_field_expr_type(i64 %ctx10, i64 %call8), !dbg !22
  %recv_type = alloca i64, align 8, !dbg !22
  store i64 %call11, ptr %recv_type, align 8, !dbg !22
    #dbg_declare(ptr %recv_type, !9, !DIExpression(), !23)
  %call12 = call i64 @__expr_str_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !22
  %not.cmp = icmp eq i64 %call12, 0, !dbg !22
  %not = zext i1 %not.cmp to i64, !dbg !22
  %cond = trunc i64 %not to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

match.next6:                                      ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 7, !dbg !24
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !24

then:                                             ; preds = %match.arm4
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !11
  %call14 = call i64 @lookup_struct_field_list_elem_type(i64 %ctx13, i64 %call11, i64 %call9), !dbg !24
  ret i64 %call14, !dbg !24

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !24
  br label %match.end, !dbg !24

match.arm15:                                      ; preds = %match.next6
  %payload18 = ashr i64 %expr1, 8, !dbg !24
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !11
  %call20 = call i64 @detect_callee_name(i64 %ctx19, i64 %payload18), !dbg !25
  %cn = alloca i64, align 8, !dbg !25
  store i64 %call20, ptr %cn, align 8, !dbg !25
    #dbg_declare(ptr %cn, !10, !DIExpression(), !26)
  %call21 = call i64 @__expr_str_eq(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !25
  %not.cmp22 = icmp eq i64 %call21, 0, !dbg !25
  %not23 = zext i1 %not.cmp22 to i64, !dbg !25
  %cond24 = trunc i64 %not23 to i1, !dbg !25
  br i1 %cond24, label %then25, label %else26, !dbg !25

match.next17:                                     ; preds = %match.next6
  br label %match.arm30, !dbg !15

then25:                                           ; preds = %match.arm15
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !11
  %call29 = call i64 @lookup_fn_ret_list_elem_type(i64 %ctx28, i64 %call20), !dbg !15
  ret i64 %call29, !dbg !15

else26:                                           ; preds = %match.arm15
  br label %merge27, !dbg !15

merge27:                                          ; preds = %else26
  store i64 0, ptr %match.res, align 8, !dbg !15
  br label %match.end, !dbg !15

match.arm30:                                      ; preds = %match.next17
  br label %match.end, !dbg !15
}

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @push_scope(i64)

declare i64 @pop_scope(i64)

declare i64 @define_sym(i64, i64, i64, i64)

declare i64 @define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @lookup_sym_type(i64, i64)

define i64 @codegen_for(i64 %0, i64 %1) !dbg !27 {
entry:
  %ctx = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %ctx, align 8, !dbg !16
  %s = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %s, align 8, !dbg !16
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !30
  %current_fn = load i64, ptr %field, align 8, !dbg !30
  %fn_val = alloca i64, align 8, !dbg !30
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !30
    #dbg_declare(ptr %fn_val, !29, !DIExpression(), !31)
  %s2 = load i64, ptr %s, align 8, !dbg !30, !tbaa !11
  %s.ptr3 = inttoptr i64 %s2 to ptr, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !30
  %range = load i64, ptr %field4, align 8, !dbg !30
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %range, 255, !dbg !30
  %tag.val = call i64 @Option.Some(), !dbg !30
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.arm9, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  %s12 = load i64, ptr %s, align 8, !dbg !32, !tbaa !11
  %s.ptr13 = inttoptr i64 %s12 to ptr, !dbg !32
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !32
  %cond = load i64, ptr %field14, align 8, !dbg !32
  %match.res15 = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res15, align 8, !dbg !32
  %tag16 = and i64 %cond, 255, !dbg !32
  %tag.val19 = call i64 @Option.Some(), !dbg !32
  %match.cmp20 = icmp eq i64 %tag16, %tag.val19, !dbg !32
  br i1 %match.cmp20, label %match.arm18, label %match.next21, !dbg !32

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %range, 8, !dbg !30
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !32, !tbaa !11
  %s6 = load i64, ptr %s, align 8, !dbg !32, !tbaa !11
  %s.ptr7 = inttoptr i64 %s6 to ptr, !dbg !32
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !32
  %body = load i64, ptr %field8, align 8, !dbg !32
  %call = call i64 @codegen_for_range(i64 %ctx5, i64 %payload, i64 %body), !dbg !32
  ret i64 %call, !dbg !32

match.next:                                       ; preds = %entry
  %tag.val10 = call i64 @Option.None(), !dbg !32
  %match.cmp11 = icmp eq i64 %tag, %tag.val10, !dbg !32
  br i1 %match.cmp11, label %match.arm9, label %match.end, !dbg !32

match.arm9:                                       ; preds = %match.next
  br label %match.end, !dbg !32

match.end17:                                      ; preds = %match.arm29, %match.next21
  %match.val32 = load i64, ptr %match.res15, align 8, !dbg !33
  %s33 = load i64, ptr %s, align 8, !dbg !33, !tbaa !11
  %s.ptr34 = inttoptr i64 %s33 to ptr, !dbg !33
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !33
  %iter = load i64, ptr %field35, align 8, !dbg !33
  %match.res36 = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res36, align 8, !dbg !33
  %tag37 = and i64 %iter, 255, !dbg !33
  %tag.val40 = call i64 @Option.Some(), !dbg !33
  %match.cmp41 = icmp eq i64 %tag37, %tag.val40, !dbg !33
  br i1 %match.cmp41, label %match.arm39, label %match.next42, !dbg !33

match.arm18:                                      ; preds = %match.end
  %payload22 = ashr i64 %cond, 8, !dbg !32
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !33, !tbaa !11
  %s24 = load i64, ptr %s, align 8, !dbg !33, !tbaa !11
  %s.ptr25 = inttoptr i64 %s24 to ptr, !dbg !33
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !33
  %body27 = load i64, ptr %field26, align 8, !dbg !33
  %call28 = call i64 @codegen_for_cond(i64 %ctx23, i64 %payload22, i64 %body27), !dbg !33
  ret i64 %call28, !dbg !33

match.next21:                                     ; preds = %match.end
  %tag.val30 = call i64 @Option.None(), !dbg !33
  %match.cmp31 = icmp eq i64 %tag16, %tag.val30, !dbg !33
  br i1 %match.cmp31, label %match.arm29, label %match.end17, !dbg !33

match.arm29:                                      ; preds = %match.next21
  br label %match.end17, !dbg !33

match.end38:                                      ; preds = %match.arm50, %match.next42
  %match.val53 = load i64, ptr %match.res36, align 8, !dbg !34
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !35, !tbaa !11
  %s55 = load i64, ptr %s, align 8, !dbg !35, !tbaa !11
  %s.ptr56 = inttoptr i64 %s55 to ptr, !dbg !35
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 4, !dbg !35
  %body58 = load i64, ptr %field57, align 8, !dbg !35
  %call59 = call i64 @codegen_for_cond_infinite(i64 %ctx54, i64 %body58), !dbg !35
  ret i64 %call59, !dbg !35

match.arm39:                                      ; preds = %match.end17
  %payload43 = ashr i64 %iter, 8, !dbg !33
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !11
  %s45 = load i64, ptr %s, align 8, !dbg !34, !tbaa !11
  %s.ptr46 = inttoptr i64 %s45 to ptr, !dbg !34
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 4, !dbg !34
  %body48 = load i64, ptr %field47, align 8, !dbg !34
  %call49 = call i64 @codegen_for_iter(i64 %ctx44, i64 %payload43, i64 %body48), !dbg !34
  ret i64 %call49, !dbg !34

match.next42:                                     ; preds = %match.end17
  %tag.val51 = call i64 @Option.None(), !dbg !34
  %match.cmp52 = icmp eq i64 %tag37, %tag.val51, !dbg !34
  br i1 %match.cmp52, label %match.arm50, label %match.end38, !dbg !34

match.arm50:                                      ; preds = %match.next42
  br label %match.end38, !dbg !34
}

declare i64 @Option.Some()

define internal i64 @codegen_for_range(i64 %0, i64 %1, i64 %2) !dbg !36 {
entry:
  %ctx = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %ctx, align 8, !dbg !35
  %range = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %range, align 8, !dbg !35
  %body = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %body, align 8, !dbg !35
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !53
  %current_fn = load i64, ptr %field, align 8, !dbg !53
  %fn_val = alloca i64, align 8, !dbg !53
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !53
    #dbg_declare(ptr %fn_val, !38, !DIExpression(), !54)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !55, !tbaa !11
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !55
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !55
  %builder = load i64, ptr %field4, align 8, !dbg !55
  %b = alloca i64, align 8, !dbg !55
  store i64 %builder, ptr %b, align 8, !dbg !55
    #dbg_declare(ptr %b, !39, !DIExpression(), !56)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !57, !tbaa !11
  %range6 = load i64, ptr %range, align 8, !dbg !57, !tbaa !11
  %s.ptr7 = inttoptr i64 %range6 to ptr, !dbg !57
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !57
  %start = load i64, ptr %field8, align 8, !dbg !57
  %call = call i64 @codegen_expr(i64 %ctx5, i64 %start), !dbg !57
  %start_val = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %start_val, align 8, !dbg !57
    #dbg_declare(ptr %start_val, !40, !DIExpression(), !58)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !59, !tbaa !11
  %range10 = load i64, ptr %range, align 8, !dbg !59, !tbaa !11
  %s.ptr11 = inttoptr i64 %range10 to ptr, !dbg !59
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !59
  %end = load i64, ptr %field12, align 8, !dbg !59
  %call13 = call i64 @codegen_expr(i64 %ctx9, i64 %end), !dbg !59
  %end_val = alloca i64, align 8, !dbg !59
  store i64 %call13, ptr %end_val, align 8, !dbg !59
    #dbg_declare(ptr %end_val, !41, !DIExpression(), !60)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !61, !tbaa !11
  %call15 = call i64 @codegen_target_ty_size(i64 %ctx14), !dbg !61
  %range16 = load i64, ptr %range, align 8, !dbg !61, !tbaa !11
  %s.ptr17 = inttoptr i64 %range16 to ptr, !dbg !61
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !61
  %name = load i64, ptr %field18, align 8, !dbg !61
  %call19 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %call15, i64 %name), !dbg !61
  %i_alloca = alloca i64, align 8, !dbg !61
  store i64 %call19, ptr %i_alloca, align 8, !dbg !61
    #dbg_declare(ptr %i_alloca, !42, !DIExpression(), !62)
  %call20 = call i64 @LLVMBuildStore(i64 %builder, i64 %call, i64 %call19), !dbg !61
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !63, !tbaa !11
  %s.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !63
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !63
  %llvm_ctx = load i64, ptr %field23, align 8, !dbg !63
  %call24 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !63
  %cond_bb = alloca i64, align 8, !dbg !63
  store i64 %call24, ptr %cond_bb, align 8, !dbg !63
    #dbg_declare(ptr %cond_bb, !43, !DIExpression(), !64)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !65, !tbaa !11
  %s.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !65
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !65
  %llvm_ctx28 = load i64, ptr %field27, align 8, !dbg !65
  %call29 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx28, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !65
  %body_bb = alloca i64, align 8, !dbg !65
  store i64 %call29, ptr %body_bb, align 8, !dbg !65
    #dbg_declare(ptr %body_bb, !44, !DIExpression(), !66)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !67, !tbaa !11
  %s.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !67
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !67
  %llvm_ctx33 = load i64, ptr %field32, align 8, !dbg !67
  %call34 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx33, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !67
  %inc_bb = alloca i64, align 8, !dbg !67
  store i64 %call34, ptr %inc_bb, align 8, !dbg !67
    #dbg_declare(ptr %inc_bb, !45, !DIExpression(), !68)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !69, !tbaa !11
  %s.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !69
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !69
  %llvm_ctx38 = load i64, ptr %field37, align 8, !dbg !69
  %call39 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx38, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !69
  %end_bb = alloca i64, align 8, !dbg !69
  store i64 %call39, ptr %end_bb, align 8, !dbg !69
    #dbg_declare(ptr %end_bb, !46, !DIExpression(), !70)
  %call40 = call i64 @LLVMBuildBr(i64 %builder, i64 %call24), !dbg !69
  %call41 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call24), !dbg !69
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !71, !tbaa !11
  %call43 = call i64 @codegen_target_ty_size(i64 %ctx42), !dbg !71
  %call44 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call43, i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !71
  %i_val = alloca i64, align 8, !dbg !71
  store i64 %call44, ptr %i_val, align 8, !dbg !71
    #dbg_declare(ptr %i_val, !47, !DIExpression(), !72)
  %call45 = call i64 @LLVMBuildICmp(i64 %builder, i64 40, i64 %call44, i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !73
  %cmp = alloca i64, align 8, !dbg !73
  store i64 %call45, ptr %cmp, align 8, !dbg !73
    #dbg_declare(ptr %cmp, !48, !DIExpression(), !74)
  %call46 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call45, i64 %call29, i64 %call39), !dbg !73
  %call47 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call29), !dbg !73
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !73, !tbaa !11
  %call49 = call i64 @push_scope(i64 %ctx48), !dbg !73
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !73, !tbaa !11
  %range51 = load i64, ptr %range, align 8, !dbg !73, !tbaa !11
  %s.ptr52 = inttoptr i64 %range51 to ptr, !dbg !73
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !73
  %name54 = load i64, ptr %field53, align 8, !dbg !73
  %call55 = call i64 @define_sym(i64 %ctx50, i64 %name54, i64 %call19, i64 1), !dbg !73
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !11
  %body57 = load i64, ptr %body, align 8, !dbg !75, !tbaa !11
  %call58 = call i64 @codegen_block(i64 %ctx56, i64 %body57), !dbg !75
  %_body_val = alloca i64, align 8, !dbg !75
  store i64 %call58, ptr %_body_val, align 8, !dbg !75
    #dbg_declare(ptr %_body_val, !49, !DIExpression(), !76)
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !11
  %call60 = call i64 @pop_scope(i64 %ctx59), !dbg !75
  %call61 = call i64 @LLVMBuildBr(i64 %builder, i64 %call34), !dbg !75
  %call62 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call34), !dbg !75
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !77, !tbaa !11
  %call64 = call i64 @codegen_target_ty_size(i64 %ctx63), !dbg !77
  %call65 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call64, i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !77
  %i_curr = alloca i64, align 8, !dbg !77
  store i64 %call65, ptr %i_curr, align 8, !dbg !77
    #dbg_declare(ptr %i_curr, !50, !DIExpression(), !78)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !79, !tbaa !11
  %call67 = call i64 @codegen_target_ty_size(i64 %ctx66), !dbg !79
  %call68 = call i64 @LLVMConstInt(i64 %call67, i64 1, i64 0), !dbg !79
  %one = alloca i64, align 8, !dbg !79
  store i64 %call68, ptr %one, align 8, !dbg !79
    #dbg_declare(ptr %one, !51, !DIExpression(), !80)
  %call69 = call i64 @LLVMBuildAdd(i64 %builder, i64 %call65, i64 %call68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !81
  %i_next = alloca i64, align 8, !dbg !81
  store i64 %call69, ptr %i_next, align 8, !dbg !81
    #dbg_declare(ptr %i_next, !52, !DIExpression(), !82)
  %call70 = call i64 @LLVMBuildStore(i64 %builder, i64 %call69, i64 %call19), !dbg !81
  %call71 = call i64 @LLVMBuildBr(i64 %builder, i64 %call24), !dbg !81
  %call72 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call39), !dbg !81
  ret i64 0, !dbg !83
}

declare i64 @Option.None()

define internal i64 @codegen_for_cond(i64 %0, i64 %1, i64 %2) !dbg !84 {
entry:
  %ctx = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %ctx, align 8, !dbg !95
  %cond = alloca i64, align 8, !dbg !95
  store i64 %1, ptr %cond, align 8, !dbg !95
  %body = alloca i64, align 8, !dbg !95
  store i64 %2, ptr %body, align 8, !dbg !95
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !138, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !138
  %current_fn = load i64, ptr %field, align 8, !dbg !138
  %fn_val = alloca i64, align 8, !dbg !138
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !138
    #dbg_declare(ptr %fn_val, !86, !DIExpression(), !139)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !11
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !140
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !140
  %builder = load i64, ptr %field4, align 8, !dbg !140
  %b = alloca i64, align 8, !dbg !140
  store i64 %builder, ptr %b, align 8, !dbg !140
    #dbg_declare(ptr %b, !87, !DIExpression(), !141)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !142, !tbaa !11
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !142
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !142
  %llvm_ctx = load i64, ptr %field7, align 8, !dbg !142
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !142
  %cond_bb = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %cond_bb, align 8, !dbg !142
    #dbg_declare(ptr %cond_bb, !88, !DIExpression(), !143)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !144, !tbaa !11
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !144
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !144
  %llvm_ctx11 = load i64, ptr %field10, align 8, !dbg !144
  %call12 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx11, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !144
  %body_bb = alloca i64, align 8, !dbg !144
  store i64 %call12, ptr %body_bb, align 8, !dbg !144
    #dbg_declare(ptr %body_bb, !89, !DIExpression(), !145)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !11
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !146
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !146
  %llvm_ctx16 = load i64, ptr %field15, align 8, !dbg !146
  %call17 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx16, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !146
  %end_bb = alloca i64, align 8, !dbg !146
  store i64 %call17, ptr %end_bb, align 8, !dbg !146
    #dbg_declare(ptr %end_bb, !90, !DIExpression(), !147)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !11
  %call19 = call i64 @push_loop(i64 %ctx18, i64 %call17, i64 %call), !dbg !146
  %call20 = call i64 @LLVMBuildBr(i64 %builder, i64 %call), !dbg !146
  %call21 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call), !dbg !146
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !148, !tbaa !11
  %cond23 = load i64, ptr %cond, align 8, !dbg !148, !tbaa !11
  %call24 = call i64 @codegen_expr(i64 %ctx22, i64 %cond23), !dbg !148
  %cond_raw = alloca i64, align 8, !dbg !148
  store i64 %call24, ptr %cond_raw, align 8, !dbg !148
    #dbg_declare(ptr %cond_raw, !91, !DIExpression(), !149)
  %eq = icmp eq i64 %call24, 0, !dbg !148
  %eq.i64 = zext i1 %eq to i64, !dbg !148
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !148
  br i1 %cond25, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  %call26 = call i64 @LLVMBuildBr(i64 %builder, i64 %call17), !dbg !148
  br label %merge, !dbg !148

else:                                             ; preds = %entry
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !150
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !150
  %ty_i1 = load i64, ptr %field29, align 8, !dbg !150
  %call30 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call24, i64 %ty_i1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !150
  %cond_val = alloca i64, align 8, !dbg !150
  store i64 %call30, ptr %cond_val, align 8, !dbg !150
    #dbg_declare(ptr %cond_val, !92, !DIExpression(), !151)
  %call31 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call30, i64 %call12, i64 %call17), !dbg !150
  br label %merge, !dbg !150

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call26, %then ], [ %call31, %else ], !dbg !150
  %call32 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call12), !dbg !150
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call34 = call i64 @push_scope(i64 %ctx33), !dbg !150
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !152, !tbaa !11
  %body36 = load i64, ptr %body, align 8, !dbg !152, !tbaa !11
  %call37 = call i64 @codegen_block(i64 %ctx35, i64 %body36), !dbg !152
  %_body_val = alloca i64, align 8, !dbg !152
  store i64 %call37, ptr %_body_val, align 8, !dbg !152
    #dbg_declare(ptr %_body_val, !93, !DIExpression(), !153)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !152, !tbaa !11
  %call39 = call i64 @pop_scope(i64 %ctx38), !dbg !152
  %call40 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !154
  %cur_bb2 = alloca i64, align 8, !dbg !154
  store i64 %call40, ptr %cur_bb2, align 8, !dbg !154
    #dbg_declare(ptr %cur_bb2, !94, !DIExpression(), !155)
  %call41 = call i64 @LLVMGetBasicBlockTerminator(i64 %call40), !dbg !154
  %eq42 = icmp eq i64 %call41, 0, !dbg !154
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !154
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !154
  br i1 %cond44, label %then45, label %else46, !dbg !154

then45:                                           ; preds = %merge
  %call48 = call i64 @LLVMBuildBr(i64 %builder, i64 %call), !dbg !154
  br label %merge47, !dbg !154

else46:                                           ; preds = %merge
  br label %merge47, !dbg !154

merge47:                                          ; preds = %else46, %then45
  %ifval49 = phi i64 [ %call48, %then45 ], [ 0, %else46 ], !dbg !154
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !11
  %call51 = call i64 @pop_loop(i64 %ctx50), !dbg !154
  %call52 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call17), !dbg !154
  ret i64 0, !dbg !156
}

define internal i64 @codegen_for_iter(i64 %0, i64 %1, i64 %2) !dbg !96 {
entry:
  %ctx = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %ctx, align 8, !dbg !83
  %iter = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %iter, align 8, !dbg !83
  %body = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %body, align 8, !dbg !83
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !157, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !157
  %current_fn = load i64, ptr %field, align 8, !dbg !157
  %fn_val = alloca i64, align 8, !dbg !157
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !157
    #dbg_declare(ptr %fn_val, !98, !DIExpression(), !158)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !159, !tbaa !11
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !159
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !159
  %builder = load i64, ptr %field4, align 8, !dbg !159
  %b = alloca i64, align 8, !dbg !159
  store i64 %builder, ptr %b, align 8, !dbg !159
    #dbg_declare(ptr %b, !99, !DIExpression(), !160)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !161, !tbaa !11
  %iter6 = load i64, ptr %iter, align 8, !dbg !161, !tbaa !11
  %s.ptr7 = inttoptr i64 %iter6 to ptr, !dbg !161
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !161
  %expr = load i64, ptr %field8, align 8, !dbg !161
  %call = call i64 @codegen_expr(i64 %ctx5, i64 %expr), !dbg !161
  %coll_val = alloca i64, align 8, !dbg !161
  store i64 %call, ptr %coll_val, align 8, !dbg !161
    #dbg_declare(ptr %coll_val, !100, !DIExpression(), !162)
  %coll_is_str = alloca i64, align 8, !dbg !163
  store i64 0, ptr %coll_is_str, align 8, !dbg !163, !tbaa !11
    #dbg_declare(ptr %coll_is_str, !101, !DIExpression(), !164)
  %iter9 = load i64, ptr %iter, align 8, !dbg !163, !tbaa !11
  %s.ptr10 = inttoptr i64 %iter9 to ptr, !dbg !163
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !163
  %expr12 = load i64, ptr %field11, align 8, !dbg !163
  %match.res = alloca i64, align 8, !dbg !163
  store i64 0, ptr %match.res, align 8, !dbg !163
  %tag = and i64 %expr12, 255, !dbg !163
  %match.cmp = icmp eq i64 %tag, 3, !dbg !163
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !163

match.end:                                        ; preds = %match.arm20, %merge, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !165
  %coll_elem_type = alloca i64, align 8, !dbg !166
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %coll_elem_type, align 8, !dbg !166, !tbaa !11
    #dbg_declare(ptr %coll_elem_type, !103, !DIExpression(), !167)
  %coll_is_str21 = load i64, ptr %coll_is_str, align 8, !dbg !166, !tbaa !11
  %not.cmp = icmp eq i64 %coll_is_str21, 0, !dbg !166
  %not = zext i1 %not.cmp to i64, !dbg !166
  %cond22 = trunc i64 %not to i1, !dbg !166
  br i1 %cond22, label %then23, label %else24, !dbg !166

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr12, 8, !dbg !163
  store i64 1, ptr %coll_is_str, align 8, !dbg !168, !tbaa !11
  store i64 1, ptr %match.res, align 8, !dbg !168
  br label %match.end, !dbg !168

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 0, !dbg !168
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !168

match.arm13:                                      ; preds = %match.next
  %payload16 = ashr i64 %expr12, 8, !dbg !168
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !169, !tbaa !11
  %call18 = call i64 @IdentExpr.__field_get_name(i64 %payload16), !dbg !169
  %call19 = call i64 @lookup_sym_type(i64 %ctx17, i64 %call18), !dbg !169
  %t = alloca i64, align 8, !dbg !169
  store i64 %call19, ptr %t, align 8, !dbg !169
    #dbg_declare(ptr %t, !102, !DIExpression(), !170)
  %streq = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !169
  %cond = trunc i64 %streq to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

match.next15:                                     ; preds = %match.next
  br label %match.arm20, !dbg !165

then:                                             ; preds = %match.arm13
  store i64 1, ptr %coll_is_str, align 8, !dbg !165, !tbaa !11
  br label %merge, !dbg !165

else:                                             ; preds = %match.arm13
  br label %merge, !dbg !165

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !165
  store i64 %ifval, ptr %match.res, align 8, !dbg !165
  br label %match.end, !dbg !165

match.arm20:                                      ; preds = %match.next15
  br label %match.end, !dbg !165

then23:                                           ; preds = %match.end
  %iter26 = load i64, ptr %iter, align 8, !dbg !166, !tbaa !11
  %s.ptr27 = inttoptr i64 %iter26 to ptr, !dbg !166
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !166
  %expr29 = load i64, ptr %field28, align 8, !dbg !166
  %match.res30 = alloca i64, align 8, !dbg !166
  store i64 0, ptr %match.res30, align 8, !dbg !166
  %tag31 = and i64 %expr29, 255, !dbg !166
  %match.cmp34 = icmp eq i64 %tag31, 0, !dbg !166
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !166

else24:                                           ; preds = %match.end
  br label %merge25, !dbg !171

merge25:                                          ; preds = %else24, %match.end32
  %ifval68 = phi i64 [ %match.val67, %match.end32 ], [ 0, %else24 ], !dbg !171
  %len_val = alloca i64, align 8, !dbg !172
  store i64 0, ptr %len_val, align 8, !dbg !172, !tbaa !11
    #dbg_declare(ptr %len_val, !108, !DIExpression(), !173)
  %coll_elem_type69 = load i64, ptr %coll_elem_type, align 8, !dbg !172, !tbaa !11
  %streq70 = call i64 @str_eq(i64 %coll_elem_type69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !172
  %strne.cmp71 = icmp eq i64 %streq70, 0, !dbg !172
  %strne72 = zext i1 %strne.cmp71 to i64, !dbg !172
  %cond73 = trunc i64 %strne72 to i1, !dbg !172
  br i1 %cond73, label %then74, label %else75, !dbg !172

match.end32:                                      ; preds = %match.arm66, %match.end48, %match.arm33
  %match.val67 = load i64, ptr %match.res30, align 8, !dbg !171
  br label %merge25, !dbg !171

match.arm33:                                      ; preds = %then23
  %payload36 = ashr i64 %expr29, 8, !dbg !166
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !174, !tbaa !11
  %call38 = call i64 @IdentExpr.__field_get_name(i64 %payload36), !dbg !174
  %call39 = call i64 @lookup_sym_list_elem_type(i64 %ctx37, i64 %call38), !dbg !174
  store i64 %call39, ptr %coll_elem_type, align 8, !dbg !174, !tbaa !11
  store i64 %call39, ptr %match.res30, align 8, !dbg !174
  br label %match.end32, !dbg !174

match.next35:                                     ; preds = %then23
  %match.cmp41 = icmp eq i64 %tag31, 8, !dbg !174
  br i1 %match.cmp41, label %match.arm40, label %match.next42, !dbg !174

match.arm40:                                      ; preds = %match.next35
  %payload43 = ashr i64 %expr29, 8, !dbg !174
  %call44 = call i64 @FieldExpr.__field_get_x(i64 %payload43), !dbg !175
  %fx = alloca i64, align 8, !dbg !175
  store i64 %call44, ptr %fx, align 8, !dbg !175
    #dbg_declare(ptr %fx, !104, !DIExpression(), !176)
  %call45 = call i64 @FieldExpr.__field_get_field(i64 %payload43), !dbg !177
  %ff = alloca i64, align 8, !dbg !177
  store i64 %call45, ptr %ff, align 8, !dbg !177
    #dbg_declare(ptr %ff, !105, !DIExpression(), !178)
  %match.res46 = alloca i64, align 8, !dbg !177
  store i64 0, ptr %match.res46, align 8, !dbg !177
  %tag47 = and i64 %call44, 255, !dbg !177
  %match.cmp50 = icmp eq i64 %tag47, 0, !dbg !177
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !177

match.next42:                                     ; preds = %match.next35
  br label %match.arm66, !dbg !171

match.end48:                                      ; preds = %match.arm64, %merge60
  %match.val65 = load i64, ptr %match.res46, align 8, !dbg !171
  store i64 %match.val65, ptr %match.res30, align 8, !dbg !171
  br label %match.end32, !dbg !171

match.arm49:                                      ; preds = %match.arm40
  %payload52 = ashr i64 %call44, 8, !dbg !177
  %call53 = call i64 @IdentExpr.__field_get_name(i64 %payload52), !dbg !179
  %recv_name = alloca i64, align 8, !dbg !179
  store i64 %call53, ptr %recv_name, align 8, !dbg !179
    #dbg_declare(ptr %recv_name, !106, !DIExpression(), !180)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !181, !tbaa !11
  %call55 = call i64 @lookup_sym_type(i64 %ctx54, i64 %call53), !dbg !181
  %recv_type = alloca i64, align 8, !dbg !181
  store i64 %call55, ptr %recv_type, align 8, !dbg !181
    #dbg_declare(ptr %recv_type, !107, !DIExpression(), !182)
  %streq56 = call i64 @str_eq(i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !181
  %strne.cmp = icmp eq i64 %streq56, 0, !dbg !181
  %strne = zext i1 %strne.cmp to i64, !dbg !181
  %cond57 = trunc i64 %strne to i1, !dbg !181
  br i1 %cond57, label %then58, label %else59, !dbg !181

match.next51:                                     ; preds = %match.arm40
  br label %match.arm64, !dbg !171

then58:                                           ; preds = %match.arm49
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !171, !tbaa !11
  %call62 = call i64 @lookup_struct_field_list_elem_type(i64 %ctx61, i64 %call55, i64 %call45), !dbg !171
  store i64 %call62, ptr %coll_elem_type, align 8, !dbg !171, !tbaa !11
  br label %merge60, !dbg !171

else59:                                           ; preds = %match.arm49
  br label %merge60, !dbg !171

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %call62, %then58 ], [ 0, %else59 ], !dbg !171
  store i64 %ifval63, ptr %match.res46, align 8, !dbg !171
  br label %match.end48, !dbg !171

match.arm64:                                      ; preds = %match.next51
  br label %match.end48, !dbg !171

match.arm66:                                      ; preds = %match.next42
  br label %match.end32, !dbg !171

then74:                                           ; preds = %merge25
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !183, !tbaa !11
  %call78 = call i64 @codegen_typed_list_len(i64 %ctx77, i64 %call), !dbg !183
  store i64 %call78, ptr %len_val, align 8, !dbg !183, !tbaa !11
  br label %merge76, !dbg !183

else75:                                           ; preds = %merge25
  %len_fn_name = alloca i64, align 8, !dbg !184
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %len_fn_name, align 8, !dbg !184, !tbaa !11
    #dbg_declare(ptr %len_fn_name, !109, !DIExpression(), !185)
  %coll_is_str79 = load i64, ptr %coll_is_str, align 8, !dbg !184, !tbaa !11
  %cond80 = trunc i64 %coll_is_str79 to i1, !dbg !184
  br i1 %cond80, label %then81, label %else82, !dbg !184

merge76:                                          ; preds = %merge114, %then74
  %ifval123 = phi i64 [ %call78, %then74 ], [ %ifval122, %merge114 ], !dbg !186
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !187, !tbaa !11
  %call125 = call i64 @codegen_target_ty_size(i64 %ctx124), !dbg !187
  %call126 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %call125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !187
  %i_alloca = alloca i64, align 8, !dbg !187
  store i64 %call126, ptr %i_alloca, align 8, !dbg !187
    #dbg_declare(ptr %i_alloca, !115, !DIExpression(), !188)
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !11
  %call128 = call i64 @codegen_target_ty_size(i64 %ctx127), !dbg !189
  %iter129 = load i64, ptr %iter, align 8, !dbg !189, !tbaa !11
  %s.ptr130 = inttoptr i64 %iter129 to ptr, !dbg !189
  %field131 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 0, !dbg !189
  %name = load i64, ptr %field131, align 8, !dbg !189
  %call132 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %call128, i64 %name), !dbg !189
  %item_alloca = alloca i64, align 8, !dbg !189
  store i64 %call132, ptr %item_alloca, align 8, !dbg !189
    #dbg_declare(ptr %item_alloca, !116, !DIExpression(), !190)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !191, !tbaa !11
  %call134 = call i64 @codegen_target_ty_size(i64 %ctx133), !dbg !191
  %call135 = call i64 @LLVMConstInt(i64 %call134, i64 0, i64 0), !dbg !191
  %zero = alloca i64, align 8, !dbg !191
  store i64 %call135, ptr %zero, align 8, !dbg !191
    #dbg_declare(ptr %zero, !117, !DIExpression(), !192)
  %call136 = call i64 @LLVMBuildStore(i64 %builder, i64 %call135, i64 %call126), !dbg !191
  %ctx137 = load i64, ptr %ctx, align 8, !dbg !193, !tbaa !11
  %s.ptr138 = inttoptr i64 %ctx137 to ptr, !dbg !193
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 0, !dbg !193
  %llvm_ctx = load i64, ptr %field139, align 8, !dbg !193
  %call140 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !193
  %cond_bb = alloca i64, align 8, !dbg !193
  store i64 %call140, ptr %cond_bb, align 8, !dbg !193
    #dbg_declare(ptr %cond_bb, !118, !DIExpression(), !194)
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !195, !tbaa !11
  %s.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !195
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 0, !dbg !195
  %llvm_ctx144 = load i64, ptr %field143, align 8, !dbg !195
  %call145 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx144, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !195
  %body_bb = alloca i64, align 8, !dbg !195
  store i64 %call145, ptr %body_bb, align 8, !dbg !195
    #dbg_declare(ptr %body_bb, !119, !DIExpression(), !196)
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !11
  %s.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !197
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 0, !dbg !197
  %llvm_ctx149 = load i64, ptr %field148, align 8, !dbg !197
  %call150 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx149, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !197
  %inc_bb = alloca i64, align 8, !dbg !197
  store i64 %call150, ptr %inc_bb, align 8, !dbg !197
    #dbg_declare(ptr %inc_bb, !120, !DIExpression(), !198)
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !11
  %s.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !199
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 0, !dbg !199
  %llvm_ctx154 = load i64, ptr %field153, align 8, !dbg !199
  %call155 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx154, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !199
  %end_bb = alloca i64, align 8, !dbg !199
  store i64 %call155, ptr %end_bb, align 8, !dbg !199
    #dbg_declare(ptr %end_bb, !121, !DIExpression(), !200)
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !11
  %call157 = call i64 @push_loop(i64 %ctx156, i64 %call155, i64 %call150), !dbg !199
  %call158 = call i64 @LLVMBuildBr(i64 %builder, i64 %call140), !dbg !199
  %call159 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call140), !dbg !199
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !201, !tbaa !11
  %call161 = call i64 @codegen_target_ty_size(i64 %ctx160), !dbg !201
  %call162 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call161, i64 %call126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !201
  %i_val = alloca i64, align 8, !dbg !201
  store i64 %call162, ptr %i_val, align 8, !dbg !201
    #dbg_declare(ptr %i_val, !122, !DIExpression(), !202)
  %len_val163 = load i64, ptr %len_val, align 8, !dbg !203, !tbaa !11
  %call164 = call i64 @LLVMBuildICmp(i64 %builder, i64 40, i64 %call162, i64 %len_val163, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !203
  %cmp = alloca i64, align 8, !dbg !203
  store i64 %call164, ptr %cmp, align 8, !dbg !203
    #dbg_declare(ptr %cmp, !123, !DIExpression(), !204)
  %call165 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call164, i64 %call145, i64 %call155), !dbg !203
  %call166 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call145), !dbg !203
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !203, !tbaa !11
  %call168 = call i64 @push_scope(i64 %ctx167), !dbg !203
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !205, !tbaa !11
  %call170 = call i64 @codegen_target_ty_size(i64 %ctx169), !dbg !205
  %call171 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call170, i64 %call126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !205
  %i_cur = alloca i64, align 8, !dbg !205
  store i64 %call171, ptr %i_cur, align 8, !dbg !205
    #dbg_declare(ptr %i_cur, !124, !DIExpression(), !206)
  %elem_val = alloca i64, align 8, !dbg !207
  store i64 0, ptr %elem_val, align 8, !dbg !207, !tbaa !11
    #dbg_declare(ptr %elem_val, !125, !DIExpression(), !208)
  %coll_elem_type172 = load i64, ptr %coll_elem_type, align 8, !dbg !207, !tbaa !11
  %streq173 = call i64 @str_eq(i64 %coll_elem_type172, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !207
  %strne.cmp174 = icmp eq i64 %streq173, 0, !dbg !207
  %strne175 = zext i1 %strne.cmp174 to i64, !dbg !207
  %cond176 = trunc i64 %strne175 to i1, !dbg !207
  br i1 %cond176, label %then177, label %else178, !dbg !207

then81:                                           ; preds = %else75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %len_fn_name, align 8, !dbg !209, !tbaa !11
  br label %merge83, !dbg !209

else82:                                           ; preds = %else75
  br label %merge83, !dbg !209

merge83:                                          ; preds = %else82, %then81
  %ifval84 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), %then81 ], [ 0, %else82 ], !dbg !209
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !210, !tbaa !11
  %len_fn_name86 = load i64, ptr %len_fn_name, align 8, !dbg !210, !tbaa !11
  %call87 = call i64 @stmt_get_or_declare_fn(i64 %ctx85, i64 %len_fn_name86, i64 1), !dbg !210
  %len_fn = alloca i64, align 8, !dbg !210
  store i64 %call87, ptr %len_fn, align 8, !dbg !210
    #dbg_declare(ptr %len_fn, !110, !DIExpression(), !211)
  %len_args = alloca i64, align 8, !dbg !212
  %call88 = call i64 @List.new(), !dbg !212
  store i64 %call88, ptr %len_args, align 8, !dbg !212, !tbaa !11
    #dbg_declare(ptr %len_args, !111, !DIExpression(), !213)
  %len_args89 = load i64, ptr %len_args, align 8, !dbg !212, !tbaa !11
  %call90 = call i64 @List.push(i64 %len_args89, i64 %call), !dbg !212
  %coll_is_str91 = load i64, ptr %coll_is_str, align 8, !dbg !212, !tbaa !11
  %and.l = trunc i64 %coll_is_str91 to i1, !dbg !212
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !212

and.rhs:                                          ; preds = %merge83
  %call92 = call i64 @abi_is_typed(), !dbg !212
  %ne = icmp ne i64 %call92, 0, !dbg !212
  %ne.i64 = zext i1 %ne to i64, !dbg !212
  %and.r = trunc i64 %ne.i64 to i1, !dbg !212
  br label %and.merge, !dbg !212

and.merge:                                        ; preds = %and.rhs, %merge83
  %and = phi i64 [ 0, %merge83 ], [ %ne.i64, %and.rhs ], !dbg !212
  %cond93 = trunc i64 %and to i1, !dbg !212
  br i1 %cond93, label %then94, label %else95, !dbg !212

then94:                                           ; preds = %and.merge
  %len_ptypes = alloca i64, align 8, !dbg !214
  %call97 = call i64 @List.new(), !dbg !214
  store i64 %call97, ptr %len_ptypes, align 8, !dbg !214, !tbaa !11
    #dbg_declare(ptr %len_ptypes, !112, !DIExpression(), !215)
  %len_ptypes98 = load i64, ptr %len_ptypes, align 8, !dbg !214, !tbaa !11
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !214, !tbaa !11
  %s.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !214
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 13, !dbg !214
  %ty_ptr = load i64, ptr %field101, align 8, !dbg !214
  %call102 = call i64 @List.push(i64 %len_ptypes98, i64 %ty_ptr), !dbg !214
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !216, !tbaa !11
  %call104 = call i64 @codegen_target_ty_size(i64 %ctx103), !dbg !216
  %len_ptypes105 = load i64, ptr %len_ptypes, align 8, !dbg !216, !tbaa !11
  %call106 = call i64 @vela_make_fn_type_typed(i64 %call104, i64 %len_ptypes105, i64 0), !dbg !216
  %typed_len_ty = alloca i64, align 8, !dbg !216
  store i64 %call106, ptr %typed_len_ty, align 8, !dbg !216
    #dbg_declare(ptr %typed_len_ty, !113, !DIExpression(), !217)
  %len_args107 = load i64, ptr %len_args, align 8, !dbg !218, !tbaa !11
  %call108 = call i64 @vela_build_call(i64 %builder, i64 %call106, i64 %call87, i64 %len_args107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !218
  store i64 %call108, ptr %len_val, align 8, !dbg !218, !tbaa !11
  br label %merge96, !dbg !218

else95:                                           ; preds = %and.merge
  br label %merge96, !dbg !218

merge96:                                          ; preds = %else95, %then94
  %ifval109 = phi i64 [ %call108, %then94 ], [ 0, %else95 ], !dbg !218
  %len_val110 = load i64, ptr %len_val, align 8, !dbg !218, !tbaa !11
  %eq = icmp eq i64 %len_val110, 0, !dbg !218
  %eq.i64 = zext i1 %eq to i64, !dbg !218
  %cond111 = trunc i64 %eq.i64 to i1, !dbg !218
  br i1 %cond111, label %then112, label %else113, !dbg !218

then112:                                          ; preds = %merge96
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !219, !tbaa !11
  %call116 = call i64 @codegen_target_ty_size(i64 %ctx115), !dbg !219
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !219, !tbaa !11
  %call118 = call i64 @codegen_target_ty_size(i64 %ctx117), !dbg !219
  %call119 = call i64 @vela_make_fn_type_i64(i64 %call116, i64 %call118, i64 1, i64 0), !dbg !219
  %len_ty = alloca i64, align 8, !dbg !219
  store i64 %call119, ptr %len_ty, align 8, !dbg !219
    #dbg_declare(ptr %len_ty, !114, !DIExpression(), !220)
  %len_args120 = load i64, ptr %len_args, align 8, !dbg !186, !tbaa !11
  %call121 = call i64 @vela_build_call(i64 %builder, i64 %call119, i64 %call87, i64 %len_args120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !186
  store i64 %call121, ptr %len_val, align 8, !dbg !186, !tbaa !11
  br label %merge114, !dbg !186

else113:                                          ; preds = %merge96
  br label %merge114, !dbg !186

merge114:                                         ; preds = %else113, %then112
  %ifval122 = phi i64 [ %call121, %then112 ], [ 0, %else113 ], !dbg !186
  br label %merge76, !dbg !186

then177:                                          ; preds = %merge76
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !221, !tbaa !11
  %coll_elem_type181 = load i64, ptr %coll_elem_type, align 8, !dbg !221, !tbaa !11
  %call182 = call i64 @codegen_typed_list_get(i64 %ctx180, i64 %call, i64 %call171, i64 %coll_elem_type181), !dbg !221
  store i64 %call182, ptr %elem_val, align 8, !dbg !221, !tbaa !11
  br label %merge179, !dbg !221

else178:                                          ; preds = %merge76
  %idx_fn_name = alloca i64, align 8, !dbg !222
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %idx_fn_name, align 8, !dbg !222, !tbaa !11
    #dbg_declare(ptr %idx_fn_name, !126, !DIExpression(), !223)
  %coll_is_str183 = load i64, ptr %coll_is_str, align 8, !dbg !222, !tbaa !11
  %cond184 = trunc i64 %coll_is_str183 to i1, !dbg !222
  br i1 %cond184, label %then185, label %else186, !dbg !222

merge179:                                         ; preds = %merge234, %then177
  %ifval243 = phi i64 [ %call182, %then177 ], [ %ifval242, %merge234 ], !dbg !224
  %elem_val244 = load i64, ptr %elem_val, align 8, !dbg !224, !tbaa !11
  %call245 = call i64 @LLVMBuildStore(i64 %builder, i64 %elem_val244, i64 %call132), !dbg !224
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !11
  %iter247 = load i64, ptr %iter, align 8, !dbg !225, !tbaa !11
  %s.ptr248 = inttoptr i64 %iter247 to ptr, !dbg !225
  %field249 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 2, !dbg !225
  %expr250 = load i64, ptr %field249, align 8, !dbg !225
  %call251 = call i64 @infer_iter_elem_type(i64 %ctx246, i64 %expr250), !dbg !225
  %elem_ty_name = alloca i64, align 8, !dbg !225
  store i64 %call251, ptr %elem_ty_name, align 8, !dbg !225
    #dbg_declare(ptr %elem_ty_name, !132, !DIExpression(), !226)
  %call252 = call i64 @__expr_str_eq(i64 %call251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !225
  %not.cmp253 = icmp eq i64 %call252, 0, !dbg !225
  %not254 = zext i1 %not.cmp253 to i64, !dbg !225
  %cond255 = trunc i64 %not254 to i1, !dbg !225
  br i1 %cond255, label %then256, label %else257, !dbg !225

then185:                                          ; preds = %else178
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %idx_fn_name, align 8, !dbg !227, !tbaa !11
  br label %merge187, !dbg !227

else186:                                          ; preds = %else178
  br label %merge187, !dbg !227

merge187:                                         ; preds = %else186, %then185
  %ifval188 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), %then185 ], [ 0, %else186 ], !dbg !227
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !11
  %idx_fn_name190 = load i64, ptr %idx_fn_name, align 8, !dbg !228, !tbaa !11
  %call191 = call i64 @stmt_get_or_declare_fn(i64 %ctx189, i64 %idx_fn_name190, i64 2), !dbg !228
  %idx_fn = alloca i64, align 8, !dbg !228
  store i64 %call191, ptr %idx_fn, align 8, !dbg !228
    #dbg_declare(ptr %idx_fn, !127, !DIExpression(), !229)
  %idx_args = alloca i64, align 8, !dbg !230
  %call192 = call i64 @List.new(), !dbg !230
  store i64 %call192, ptr %idx_args, align 8, !dbg !230, !tbaa !11
    #dbg_declare(ptr %idx_args, !128, !DIExpression(), !231)
  %idx_args193 = load i64, ptr %idx_args, align 8, !dbg !230, !tbaa !11
  %call194 = call i64 @List.push(i64 %idx_args193, i64 %call), !dbg !230
  %idx_args195 = load i64, ptr %idx_args, align 8, !dbg !230, !tbaa !11
  %call196 = call i64 @List.push(i64 %idx_args195, i64 %call171), !dbg !230
  %coll_is_str197 = load i64, ptr %coll_is_str, align 8, !dbg !230, !tbaa !11
  %and.l198 = trunc i64 %coll_is_str197 to i1, !dbg !230
  br i1 %and.l198, label %and.rhs199, label %and.merge200, !dbg !230

and.rhs199:                                       ; preds = %merge187
  %call201 = call i64 @abi_is_typed(), !dbg !230
  %ne202 = icmp ne i64 %call201, 0, !dbg !230
  %ne.i64203 = zext i1 %ne202 to i64, !dbg !230
  %and.r204 = trunc i64 %ne.i64203 to i1, !dbg !230
  br label %and.merge200, !dbg !230

and.merge200:                                     ; preds = %and.rhs199, %merge187
  %and205 = phi i64 [ 0, %merge187 ], [ %ne.i64203, %and.rhs199 ], !dbg !230
  %cond206 = trunc i64 %and205 to i1, !dbg !230
  br i1 %cond206, label %then207, label %else208, !dbg !230

then207:                                          ; preds = %and.merge200
  %ba_ptypes = alloca i64, align 8, !dbg !232
  %call210 = call i64 @List.new(), !dbg !232
  store i64 %call210, ptr %ba_ptypes, align 8, !dbg !232, !tbaa !11
    #dbg_declare(ptr %ba_ptypes, !129, !DIExpression(), !233)
  %ba_ptypes211 = load i64, ptr %ba_ptypes, align 8, !dbg !232, !tbaa !11
  %ctx212 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !11
  %s.ptr213 = inttoptr i64 %ctx212 to ptr, !dbg !232
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr213, i32 0, i32 13, !dbg !232
  %ty_ptr215 = load i64, ptr %field214, align 8, !dbg !232
  %call216 = call i64 @List.push(i64 %ba_ptypes211, i64 %ty_ptr215), !dbg !232
  %ba_ptypes217 = load i64, ptr %ba_ptypes, align 8, !dbg !232, !tbaa !11
  %ctx218 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !11
  %call219 = call i64 @codegen_target_ty_size(i64 %ctx218), !dbg !232
  %call220 = call i64 @List.push(i64 %ba_ptypes217, i64 %call219), !dbg !232
  %ctx221 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !11
  %call222 = call i64 @codegen_target_ty_size(i64 %ctx221), !dbg !234
  %ba_ptypes223 = load i64, ptr %ba_ptypes, align 8, !dbg !234, !tbaa !11
  %call224 = call i64 @vela_make_fn_type_typed(i64 %call222, i64 %ba_ptypes223, i64 0), !dbg !234
  %typed_ba_ty = alloca i64, align 8, !dbg !234
  store i64 %call224, ptr %typed_ba_ty, align 8, !dbg !234
    #dbg_declare(ptr %typed_ba_ty, !130, !DIExpression(), !235)
  %idx_args225 = load i64, ptr %idx_args, align 8, !dbg !236, !tbaa !11
  %call226 = call i64 @vela_build_call(i64 %builder, i64 %call224, i64 %call191, i64 %idx_args225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !236
  store i64 %call226, ptr %elem_val, align 8, !dbg !236, !tbaa !11
  br label %merge209, !dbg !236

else208:                                          ; preds = %and.merge200
  br label %merge209, !dbg !236

merge209:                                         ; preds = %else208, %then207
  %ifval227 = phi i64 [ %call226, %then207 ], [ 0, %else208 ], !dbg !236
  %elem_val228 = load i64, ptr %elem_val, align 8, !dbg !236, !tbaa !11
  %eq229 = icmp eq i64 %elem_val228, 0, !dbg !236
  %eq.i64230 = zext i1 %eq229 to i64, !dbg !236
  %cond231 = trunc i64 %eq.i64230 to i1, !dbg !236
  br i1 %cond231, label %then232, label %else233, !dbg !236

then232:                                          ; preds = %merge209
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !237, !tbaa !11
  %call236 = call i64 @codegen_target_ty_size(i64 %ctx235), !dbg !237
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !237, !tbaa !11
  %call238 = call i64 @codegen_target_ty_size(i64 %ctx237), !dbg !237
  %call239 = call i64 @vela_make_fn_type_i64(i64 %call236, i64 %call238, i64 2, i64 0), !dbg !237
  %idx_ty = alloca i64, align 8, !dbg !237
  store i64 %call239, ptr %idx_ty, align 8, !dbg !237
    #dbg_declare(ptr %idx_ty, !131, !DIExpression(), !238)
  %idx_args240 = load i64, ptr %idx_args, align 8, !dbg !224, !tbaa !11
  %call241 = call i64 @vela_build_call(i64 %builder, i64 %call239, i64 %call191, i64 %idx_args240, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !224
  store i64 %call241, ptr %elem_val, align 8, !dbg !224, !tbaa !11
  br label %merge234, !dbg !224

else233:                                          ; preds = %merge209
  br label %merge234, !dbg !224

merge234:                                         ; preds = %else233, %then232
  %ifval242 = phi i64 [ %call241, %then232 ], [ 0, %else233 ], !dbg !224
  br label %merge179, !dbg !224

then256:                                          ; preds = %merge179
  %ctx259 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !11
  %iter260 = load i64, ptr %iter, align 8, !dbg !225, !tbaa !11
  %s.ptr261 = inttoptr i64 %iter260 to ptr, !dbg !225
  %field262 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 0, !dbg !225
  %name263 = load i64, ptr %field262, align 8, !dbg !225
  %call264 = call i64 @define_sym_typed(i64 %ctx259, i64 %name263, i64 %call132, i64 1, i64 %call251), !dbg !225
  br label %merge258, !dbg !225

else257:                                          ; preds = %merge179
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !11
  %iter266 = load i64, ptr %iter, align 8, !dbg !225, !tbaa !11
  %s.ptr267 = inttoptr i64 %iter266 to ptr, !dbg !225
  %field268 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr267, i32 0, i32 0, !dbg !225
  %name269 = load i64, ptr %field268, align 8, !dbg !225
  %call270 = call i64 @define_sym(i64 %ctx265, i64 %name269, i64 %call132, i64 1), !dbg !225
  br label %merge258, !dbg !225

merge258:                                         ; preds = %else257, %then256
  %ifval271 = phi i64 [ %call264, %then256 ], [ %call270, %else257 ], !dbg !225
  %ctx272 = load i64, ptr %ctx, align 8, !dbg !239, !tbaa !11
  %body273 = load i64, ptr %body, align 8, !dbg !239, !tbaa !11
  %call274 = call i64 @codegen_block(i64 %ctx272, i64 %body273), !dbg !239
  %_body_val = alloca i64, align 8, !dbg !239
  store i64 %call274, ptr %_body_val, align 8, !dbg !239
    #dbg_declare(ptr %_body_val, !133, !DIExpression(), !240)
  %ctx275 = load i64, ptr %ctx, align 8, !dbg !239, !tbaa !11
  %call276 = call i64 @pop_scope(i64 %ctx275), !dbg !239
  %call277 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !241
  %cur_bb = alloca i64, align 8, !dbg !241
  store i64 %call277, ptr %cur_bb, align 8, !dbg !241
    #dbg_declare(ptr %cur_bb, !134, !DIExpression(), !242)
  %call278 = call i64 @LLVMGetBasicBlockTerminator(i64 %call277), !dbg !241
  %eq279 = icmp eq i64 %call278, 0, !dbg !241
  %eq.i64280 = zext i1 %eq279 to i64, !dbg !241
  %cond281 = trunc i64 %eq.i64280 to i1, !dbg !241
  br i1 %cond281, label %then282, label %else283, !dbg !241

then282:                                          ; preds = %merge258
  %call285 = call i64 @LLVMBuildBr(i64 %builder, i64 %call150), !dbg !241
  br label %merge284, !dbg !241

else283:                                          ; preds = %merge258
  br label %merge284, !dbg !241

merge284:                                         ; preds = %else283, %then282
  %ifval286 = phi i64 [ %call285, %then282 ], [ 0, %else283 ], !dbg !241
  %call287 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call150), !dbg !241
  %ctx288 = load i64, ptr %ctx, align 8, !dbg !243, !tbaa !11
  %call289 = call i64 @codegen_target_ty_size(i64 %ctx288), !dbg !243
  %call290 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call289, i64 %call126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !243
  %i_inc = alloca i64, align 8, !dbg !243
  store i64 %call290, ptr %i_inc, align 8, !dbg !243
    #dbg_declare(ptr %i_inc, !135, !DIExpression(), !244)
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !245, !tbaa !11
  %call292 = call i64 @codegen_target_ty_size(i64 %ctx291), !dbg !245
  %call293 = call i64 @LLVMConstInt(i64 %call292, i64 1, i64 0), !dbg !245
  %one = alloca i64, align 8, !dbg !245
  store i64 %call293, ptr %one, align 8, !dbg !245
    #dbg_declare(ptr %one, !136, !DIExpression(), !246)
  %call294 = call i64 @LLVMBuildAdd(i64 %builder, i64 %call290, i64 %call293, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !247
  %i_next = alloca i64, align 8, !dbg !247
  store i64 %call294, ptr %i_next, align 8, !dbg !247
    #dbg_declare(ptr %i_next, !137, !DIExpression(), !248)
  %call295 = call i64 @LLVMBuildStore(i64 %builder, i64 %call294, i64 %call126), !dbg !247
  %call296 = call i64 @LLVMBuildBr(i64 %builder, i64 %call140), !dbg !247
  %call297 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call155), !dbg !247
  %ctx298 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !11
  %call299 = call i64 @pop_loop(i64 %ctx298), !dbg !247
  ret i64 0, !dbg !95
}

define internal i64 @codegen_for_cond_infinite(i64 %0, i64 %1) !dbg !249 {
entry:
  %ctx = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %ctx, align 8, !dbg !156
  %body = alloca i64, align 8, !dbg !156
  store i64 %1, ptr %body, align 8, !dbg !156
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !257, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !257
  %current_fn = load i64, ptr %field, align 8, !dbg !257
  %fn_val = alloca i64, align 8, !dbg !257
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !257
    #dbg_declare(ptr %fn_val, !251, !DIExpression(), !258)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !259, !tbaa !11
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !259
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !259
  %builder = load i64, ptr %field4, align 8, !dbg !259
  %b = alloca i64, align 8, !dbg !259
  store i64 %builder, ptr %b, align 8, !dbg !259
    #dbg_declare(ptr %b, !252, !DIExpression(), !260)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !11
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !261
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !261
  %llvm_ctx = load i64, ptr %field7, align 8, !dbg !261
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !261
  %body_bb = alloca i64, align 8, !dbg !261
  store i64 %call, ptr %body_bb, align 8, !dbg !261
    #dbg_declare(ptr %body_bb, !253, !DIExpression(), !262)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !11
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !263
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !263
  %llvm_ctx11 = load i64, ptr %field10, align 8, !dbg !263
  %call12 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx11, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !263
  %end_bb = alloca i64, align 8, !dbg !263
  store i64 %call12, ptr %end_bb, align 8, !dbg !263
    #dbg_declare(ptr %end_bb, !254, !DIExpression(), !264)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !11
  %call14 = call i64 @push_loop(i64 %ctx13, i64 %call12, i64 %call), !dbg !263
  %call15 = call i64 @LLVMBuildBr(i64 %builder, i64 %call), !dbg !263
  %call16 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call), !dbg !263
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !11
  %call18 = call i64 @push_scope(i64 %ctx17), !dbg !263
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !11
  %body20 = load i64, ptr %body, align 8, !dbg !265, !tbaa !11
  %call21 = call i64 @codegen_block(i64 %ctx19, i64 %body20), !dbg !265
  %_val = alloca i64, align 8, !dbg !265
  store i64 %call21, ptr %_val, align 8, !dbg !265
    #dbg_declare(ptr %_val, !255, !DIExpression(), !266)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !11
  %call23 = call i64 @pop_scope(i64 %ctx22), !dbg !265
  %call24 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !267
  %cur_bb = alloca i64, align 8, !dbg !267
  store i64 %call24, ptr %cur_bb, align 8, !dbg !267
    #dbg_declare(ptr %cur_bb, !256, !DIExpression(), !268)
  %call25 = call i64 @LLVMGetBasicBlockTerminator(i64 %call24), !dbg !267
  %eq = icmp eq i64 %call25, 0, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %cond = trunc i64 %eq.i64 to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

then:                                             ; preds = %entry
  %call26 = call i64 @LLVMBuildBr(i64 %builder, i64 %call), !dbg !267
  br label %merge, !dbg !267

else:                                             ; preds = %entry
  br label %merge, !dbg !267

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call26, %then ], [ 0, %else ], !dbg !267
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !267, !tbaa !11
  %call28 = call i64 @pop_loop(i64 %ctx27), !dbg !267
  %call29 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call12), !dbg !267
  ret i64 0, !dbg !269
}

declare i64 @codegen_expr(i64, i64)

declare i64 @codegen_block(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @stmt_get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @codegen_break(i64 %0) !dbg !270 {
entry:
  %ctx = alloca i64, align 8, !dbg !269
  store i64 %0, ptr %ctx, align 8, !dbg !269
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !274, !tbaa !11
  %call = call i64 @loop_break_bb(i64 %ctx1), !dbg !274
  %bb = alloca i64, align 8, !dbg !274
  store i64 %call, ptr %bb, align 8, !dbg !274
    #dbg_declare(ptr %bb, !272, !DIExpression(), !275)
  %ne = icmp ne i64 %call, 0, !dbg !274
  %ne.i64 = zext i1 %ne to i64, !dbg !274
  %cond = trunc i64 %ne.i64 to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !274, !tbaa !11
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !274
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !274
  %builder = load i64, ptr %field, align 8, !dbg !274
  %call3 = call i64 @LLVMBuildBr(i64 %builder, i64 %call), !dbg !274
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !276, !tbaa !11
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !276
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !276
  %llvm_ctx = load i64, ptr %field6, align 8, !dbg !276
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !276, !tbaa !11
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !276
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 22, !dbg !276
  %current_fn = load i64, ptr %field9, align 8, !dbg !276
  %call10 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !276
  %dead_bb = alloca i64, align 8, !dbg !276
  store i64 %call10, ptr %dead_bb, align 8, !dbg !276
    #dbg_declare(ptr %dead_bb, !273, !DIExpression(), !277)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !276, !tbaa !11
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !276
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !276
  %builder14 = load i64, ptr %field13, align 8, !dbg !276
  %call15 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder14, i64 %call10), !dbg !276
  br label %merge, !dbg !276

else:                                             ; preds = %entry
  br label %merge, !dbg !276

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !276
  ret i64 0, !dbg !278
}

define i64 @codegen_continue(i64 %0) !dbg !279 {
entry:
  %ctx = alloca i64, align 8, !dbg !278
  store i64 %0, ptr %ctx, align 8, !dbg !278
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !11
  %call = call i64 @loop_cont_bb(i64 %ctx1), !dbg !283
  %bb = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %bb, align 8, !dbg !283
    #dbg_declare(ptr %bb, !281, !DIExpression(), !284)
  %ne = icmp ne i64 %call, 0, !dbg !283
  %ne.i64 = zext i1 %ne to i64, !dbg !283
  %cond = trunc i64 %ne.i64 to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !11
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !283
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !283
  %builder = load i64, ptr %field, align 8, !dbg !283
  %call3 = call i64 @LLVMBuildBr(i64 %builder, i64 %call), !dbg !283
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !11
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !285
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !285
  %llvm_ctx = load i64, ptr %field6, align 8, !dbg !285
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !11
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !285
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 22, !dbg !285
  %current_fn = load i64, ptr %field9, align 8, !dbg !285
  %call10 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !285
  %dead_bb = alloca i64, align 8, !dbg !285
  store i64 %call10, ptr %dead_bb, align 8, !dbg !285
    #dbg_declare(ptr %dead_bb, !282, !DIExpression(), !286)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !11
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !285
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !285
  %builder14 = load i64, ptr %field13, align 8, !dbg !285
  %call15 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder14, i64 %call10), !dbg !285
  br label %merge, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !285
  ret i64 0, !dbg !287
}

define i64 @codegen_defer_call(i64 %0, i64 %1, i64 %2) !dbg !288 {
entry:
  %ctx = alloca i64, align 8, !dbg !287
  store i64 %0, ptr %ctx, align 8, !dbg !287
  %expr = alloca i64, align 8, !dbg !287
  store i64 %1, ptr %expr, align 8, !dbg !287
  %is_err = alloca i64, align 8, !dbg !287
  store i64 %2, ptr %is_err, align 8, !dbg !287
  %expr1 = load i64, ptr %expr, align 8, !dbg !287, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !287
  store i64 0, ptr %match.res, align 8, !dbg !287
  %tag = and i64 %expr1, 255, !dbg !287
  %match.cmp = icmp eq i64 %tag, 7, !dbg !287
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !287

match.end:                                        ; preds = %match.arm4
  %match.val = load i64, ptr %match.res, align 8, !dbg !289
  ret i64 0, !dbg !290

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !287
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !289, !tbaa !11
  %is_err3 = load i64, ptr %is_err, align 8, !dbg !289, !tbaa !11
  %call = call i64 @register_defer(i64 %ctx2, i64 %payload, i64 %is_err3), !dbg !289
  ret i64 %call, !dbg !289

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !289

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !289
}

define i64 @register_defer(i64 %0, i64 %1, i64 %2) !dbg !291 {
entry:
  %ctx = alloca i64, align 8, !dbg !290
  store i64 %0, ptr %ctx, align 8, !dbg !290
  %c = alloca i64, align 8, !dbg !290
  store i64 %1, ptr %c, align 8, !dbg !290
  %is_err = alloca i64, align 8, !dbg !290
  store i64 %2, ptr %is_err, align 8, !dbg !290
  %fn_val = alloca i64, align 8, !dbg !305
  store i64 0, ptr %fn_val, align 8, !dbg !305, !tbaa !11
    #dbg_declare(ptr %fn_val, !293, !DIExpression(), !306)
  %arg_al = alloca i64, align 8, !dbg !307
  store i64 0, ptr %arg_al, align 8, !dbg !307, !tbaa !11
    #dbg_declare(ptr %arg_al, !294, !DIExpression(), !308)
  %n_args = alloca i64, align 8, !dbg !309
  store i64 0, ptr %n_args, align 8, !dbg !309, !tbaa !11
    #dbg_declare(ptr %n_args, !295, !DIExpression(), !310)
  %c1 = load i64, ptr %c, align 8, !dbg !309, !tbaa !11
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !309
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !309
  %func = load i64, ptr %field, align 8, !dbg !309
  %match.res = alloca i64, align 8, !dbg !309
  store i64 0, ptr %match.res, align 8, !dbg !309
  %tag = and i64 %func, 255, !dbg !309
  %match.cmp = icmp eq i64 %tag, 0, !dbg !309
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !309

match.end:                                        ; preds = %match.end20, %merge
  %match.val91 = load i64, ptr %match.res, align 8, !dbg !311
  %fn_val92 = load i64, ptr %fn_val, align 8, !dbg !311, !tbaa !11
  %eq = icmp eq i64 %fn_val92, 0, !dbg !311
  %eq.i64 = zext i1 %eq to i64, !dbg !311
  %cond93 = trunc i64 %eq.i64 to i1, !dbg !311
  br i1 %cond93, label %then94, label %else95, !dbg !311

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %func, 8, !dbg !309
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !312
  %name = alloca i64, align 8, !dbg !312
  store i64 %call, ptr %name, align 8, !dbg !312
    #dbg_declare(ptr %name, !296, !DIExpression(), !313)
  %c2 = load i64, ptr %c, align 8, !dbg !314, !tbaa !11
  %s.ptr3 = inttoptr i64 %c2 to ptr, !dbg !314
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !314
  %args = load i64, ptr %field4, align 8, !dbg !314
  %call5 = call i64 @List.len(i64 %args), !dbg !314
  store i64 %call5, ptr %n_args, align 8, !dbg !314, !tbaa !11
  %n_args6 = load i64, ptr %n_args, align 8, !dbg !314, !tbaa !11
  %gt = icmp sgt i64 %n_args6, 1, !dbg !314
  %gt.i64 = zext i1 %gt to i64, !dbg !314
  %cond = trunc i64 %gt.i64 to i1, !dbg !314
  br i1 %cond, label %then, label %else, !dbg !314

match.next:                                       ; preds = %entry
  %match.cmp12 = icmp eq i64 %tag, 8, !dbg !315
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !315

then:                                             ; preds = %match.arm
  %call7 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !314
  ret i64 0, !dbg !316

else:                                             ; preds = %match.arm
  br label %merge, !dbg !316

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !315, !tbaa !11
  %n_args9 = load i64, ptr %n_args, align 8, !dbg !315, !tbaa !11
  %call10 = call i64 @stmt_get_or_declare_fn(i64 %ctx8, i64 %call, i64 %n_args9), !dbg !315
  store i64 %call10, ptr %fn_val, align 8, !dbg !315, !tbaa !11
  store i64 %call10, ptr %match.res, align 8, !dbg !315
  br label %match.end, !dbg !315

match.arm11:                                      ; preds = %match.next
  %payload14 = ashr i64 %func, 8, !dbg !315
  %call15 = call i64 @FieldExpr.__field_get_field(i64 %payload14), !dbg !317
  %field16 = alloca i64, align 8, !dbg !317
  store i64 %call15, ptr %field16, align 8, !dbg !317
    #dbg_declare(ptr %field16, !297, !DIExpression(), !318)
  %call17 = call i64 @FieldExpr.__field_get_x(i64 %payload14), !dbg !319
  %rx = alloca i64, align 8, !dbg !319
  store i64 %call17, ptr %rx, align 8, !dbg !319
    #dbg_declare(ptr %rx, !298, !DIExpression(), !320)
  %match.res18 = alloca i64, align 8, !dbg !319
  store i64 0, ptr %match.res18, align 8, !dbg !319
  %tag19 = and i64 %call17, 255, !dbg !319
  %match.cmp22 = icmp eq i64 %tag19, 0, !dbg !319
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !319

match.next13:                                     ; preds = %match.next
  br label %match.arm90, !dbg !321

match.end20:                                      ; preds = %merge84
  %match.val = load i64, ptr %match.res18, align 8, !dbg !321
  store i64 %match.val, ptr %match.res, align 8, !dbg !321
  br label %match.end, !dbg !321

match.arm21:                                      ; preds = %match.arm11
  %payload24 = ashr i64 %call17, 8, !dbg !319
  %call25 = call i64 @IdentExpr.__field_get_name(i64 %payload24), !dbg !322
  %rn = alloca i64, align 8, !dbg !322
  store i64 %call25, ptr %rn, align 8, !dbg !322
    #dbg_declare(ptr %rn, !299, !DIExpression(), !323)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !11
  %call27 = call i64 @lookup_sym_type(i64 %ctx26, i64 %call25), !dbg !324
  %st = alloca i64, align 8, !dbg !324
  store i64 %call27, ptr %st, align 8, !dbg !324
    #dbg_declare(ptr %st, !300, !DIExpression(), !325)
  %streq = call i64 @str_eq(i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !324
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !324
  %strne = zext i1 %strne.cmp to i64, !dbg !324
  %cond28 = trunc i64 %strne to i1, !dbg !324
  br i1 %cond28, label %then29, label %else30, !dbg !324

match.next23:                                     ; preds = %match.arm11
  br label %match.arm89, !dbg !326

then29:                                           ; preds = %match.arm21
  %c32 = load i64, ptr %c, align 8, !dbg !324, !tbaa !11
  %s.ptr33 = inttoptr i64 %c32 to ptr, !dbg !324
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !324
  %args35 = load i64, ptr %field34, align 8, !dbg !324
  %call36 = call i64 @List.len(i64 %args35), !dbg !324
  %gt37 = icmp sgt i64 %call36, 0, !dbg !324
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !324
  %cond39 = trunc i64 %gt.i6438 to i1, !dbg !324
  br i1 %cond39, label %then40, label %else41, !dbg !324

else30:                                           ; preds = %match.arm21
  br label %merge31, !dbg !327

merge31:                                          ; preds = %else30
  %call72 = call i64 @vela_str_concat3(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %call15), !dbg !328
  %qn = alloca i64, align 8, !dbg !328
  store i64 %call72, ptr %qn, align 8, !dbg !328
    #dbg_declare(ptr %qn, !303, !DIExpression(), !329)
  %c73 = load i64, ptr %c, align 8, !dbg !330, !tbaa !11
  %s.ptr74 = inttoptr i64 %c73 to ptr, !dbg !330
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !330
  %args76 = load i64, ptr %field75, align 8, !dbg !330
  %call77 = call i64 @List.len(i64 %args76), !dbg !330
  store i64 %call77, ptr %n_args, align 8, !dbg !330, !tbaa !11
  %n_args78 = load i64, ptr %n_args, align 8, !dbg !330, !tbaa !11
  %gt79 = icmp sgt i64 %n_args78, 1, !dbg !330
  %gt.i6480 = zext i1 %gt79 to i64, !dbg !330
  %cond81 = trunc i64 %gt.i6480 to i1, !dbg !330
  br i1 %cond81, label %then82, label %else83, !dbg !330

then40:                                           ; preds = %then29
  %call43 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !324
  ret i64 0, !dbg !331

else41:                                           ; preds = %then29
  br label %merge42, !dbg !331

merge42:                                          ; preds = %else41
  %call44 = call i64 @vela_str_concat3(i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %call15), !dbg !332
  %mn = alloca i64, align 8, !dbg !332
  store i64 %call44, ptr %mn, align 8, !dbg !332
    #dbg_declare(ptr %mn, !301, !DIExpression(), !333)
  %c45 = load i64, ptr %c, align 8, !dbg !334, !tbaa !11
  %s.ptr46 = inttoptr i64 %c45 to ptr, !dbg !334
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !334
  %args48 = load i64, ptr %field47, align 8, !dbg !334
  %call49 = call i64 @List.len(i64 %args48), !dbg !334
  %add = add i64 %call49, 1, !dbg !334
  store i64 %add, ptr %n_args, align 8, !dbg !334, !tbaa !11
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !335, !tbaa !11
  %n_args51 = load i64, ptr %n_args, align 8, !dbg !335, !tbaa !11
  %call52 = call i64 @stmt_get_or_declare_fn(i64 %ctx50, i64 %call44, i64 %n_args51), !dbg !335
  store i64 %call52, ptr %fn_val, align 8, !dbg !335, !tbaa !11
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !336, !tbaa !11
  %call54 = call i64 @codegen_expr(i64 %ctx53, i64 %call17), !dbg !336
  %rv = alloca i64, align 8, !dbg !336
  store i64 %call54, ptr %rv, align 8, !dbg !336
    #dbg_declare(ptr %rv, !302, !DIExpression(), !337)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !338, !tbaa !11
  %s.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !338
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !338
  %builder = load i64, ptr %field57, align 8, !dbg !338
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !338, !tbaa !11
  %call59 = call i64 @codegen_target_ty_size(i64 %ctx58), !dbg !338
  %call60 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %call59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !338
  store i64 %call60, ptr %arg_al, align 8, !dbg !338, !tbaa !11
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !338, !tbaa !11
  %s.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !338
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !338
  %builder64 = load i64, ptr %field63, align 8, !dbg !338
  %arg_al65 = load i64, ptr %arg_al, align 8, !dbg !338, !tbaa !11
  %call66 = call i64 @LLVMBuildStore(i64 %builder64, i64 %call54, i64 %arg_al65), !dbg !338
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !338, !tbaa !11
  %fn_val68 = load i64, ptr %fn_val, align 8, !dbg !338, !tbaa !11
  %arg_al69 = load i64, ptr %arg_al, align 8, !dbg !338, !tbaa !11
  %is_err70 = load i64, ptr %is_err, align 8, !dbg !338, !tbaa !11
  %call71 = call i64 @push_defer(i64 %ctx67, i64 %fn_val68, i64 %arg_al69, i64 1, i64 %is_err70), !dbg !338
  ret i64 0, !dbg !327

then82:                                           ; preds = %merge31
  %call85 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !330
  ret i64 0, !dbg !339

else83:                                           ; preds = %merge31
  br label %merge84, !dbg !339

merge84:                                          ; preds = %else83
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !11
  %n_args87 = load i64, ptr %n_args, align 8, !dbg !326, !tbaa !11
  %call88 = call i64 @stmt_get_or_declare_fn(i64 %ctx86, i64 %call72, i64 %n_args87), !dbg !326
  store i64 %call88, ptr %fn_val, align 8, !dbg !326, !tbaa !11
  store i64 %call88, ptr %match.res18, align 8, !dbg !326
  br label %match.end20, !dbg !326

match.arm89:                                      ; preds = %match.next23
  ret i64 0, !dbg !321

match.arm90:                                      ; preds = %match.next13
  ret i64 0, !dbg !311

then94:                                           ; preds = %match.end
  ret i64 0, !dbg !340

else95:                                           ; preds = %match.end
  br label %merge96, !dbg !340

merge96:                                          ; preds = %else95
  %n_args97 = load i64, ptr %n_args, align 8, !dbg !340, !tbaa !11
  %gt98 = icmp sgt i64 %n_args97, 0, !dbg !340
  %gt.i6499 = zext i1 %gt98 to i64, !dbg !340
  %and.l = trunc i64 %gt.i6499 to i1, !dbg !340
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !340

and.rhs:                                          ; preds = %merge96
  %c100 = load i64, ptr %c, align 8, !dbg !340, !tbaa !11
  %s.ptr101 = inttoptr i64 %c100 to ptr, !dbg !340
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 2, !dbg !340
  %args103 = load i64, ptr %field102, align 8, !dbg !340
  %call104 = call i64 @List.len(i64 %args103), !dbg !340
  %gt105 = icmp sgt i64 %call104, 0, !dbg !340
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !340
  %and.r = trunc i64 %gt.i64106 to i1, !dbg !340
  br label %and.merge, !dbg !340

and.merge:                                        ; preds = %and.rhs, %merge96
  %and = phi i64 [ 0, %merge96 ], [ %gt.i64106, %and.rhs ], !dbg !340
  %cond107 = trunc i64 %and to i1, !dbg !340
  br i1 %cond107, label %then108, label %else109, !dbg !340

then108:                                          ; preds = %and.merge
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !11
  %c112 = load i64, ptr %c, align 8, !dbg !341, !tbaa !11
  %s.ptr113 = inttoptr i64 %c112 to ptr, !dbg !341
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 2, !dbg !341
  %args115 = load i64, ptr %field114, align 8, !dbg !341
  %idx = call i64 @List.__index(i64 %args115, i64 0), !dbg !341
  %call116 = call i64 @codegen_expr(i64 %ctx111, i64 %idx), !dbg !341
  %av = alloca i64, align 8, !dbg !341
  store i64 %call116, ptr %av, align 8, !dbg !341
    #dbg_declare(ptr %av, !304, !DIExpression(), !342)
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !11
  %s.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !343
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 2, !dbg !343
  %builder120 = load i64, ptr %field119, align 8, !dbg !343
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !11
  %call122 = call i64 @codegen_target_ty_size(i64 %ctx121), !dbg !343
  %call123 = call i64 @LLVMBuildAlloca(i64 %builder120, i64 %call122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !343
  store i64 %call123, ptr %arg_al, align 8, !dbg !343, !tbaa !11
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !11
  %s.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !343
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 2, !dbg !343
  %builder127 = load i64, ptr %field126, align 8, !dbg !343
  %arg_al128 = load i64, ptr %arg_al, align 8, !dbg !343, !tbaa !11
  %call129 = call i64 @LLVMBuildStore(i64 %builder127, i64 %call116, i64 %arg_al128), !dbg !343
  br label %merge110, !dbg !343

else109:                                          ; preds = %and.merge
  br label %merge110, !dbg !343

merge110:                                         ; preds = %else109, %then108
  %ifval = phi i64 [ %call129, %then108 ], [ 0, %else109 ], !dbg !343
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !11
  %fn_val131 = load i64, ptr %fn_val, align 8, !dbg !343, !tbaa !11
  %arg_al132 = load i64, ptr %arg_al, align 8, !dbg !343, !tbaa !11
  %n_args133 = load i64, ptr %n_args, align 8, !dbg !343, !tbaa !11
  %is_err134 = load i64, ptr %is_err, align 8, !dbg !343, !tbaa !11
  %call135 = call i64 @push_defer(i64 %ctx130, i64 %fn_val131, i64 %arg_al132, i64 %n_args133, i64 %is_err134), !dbg !343
  ret i64 0, !dbg !344
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @emit_defer_cleanup(i64 %0, i64 %1) !dbg !345 {
entry:
  %ctx = alloca i64, align 8, !dbg !344
  store i64 %0, ptr %ctx, align 8, !dbg !344
  %ret_val = alloca i64, align 8, !dbg !344
  store i64 %1, ptr %ret_val, align 8, !dbg !344
  %i = alloca i64, align 8, !dbg !360
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !360, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !360
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 56, !dbg !360
  %defer_fn_values = load i64, ptr %field, align 8, !dbg !360
  %call = call i64 @List.len(i64 %defer_fn_values), !dbg !360
  store i64 %call, ptr %i, align 8, !dbg !360, !tbaa !11
    #dbg_declare(ptr %i, !347, !DIExpression(), !361)
  %i2 = load i64, ptr %i, align 8, !dbg !360, !tbaa !11
  %eq = icmp eq i64 %i2, 0, !dbg !360
  %eq.i64 = zext i1 %eq to i64, !dbg !360
  %cond = trunc i64 %eq.i64 to i1, !dbg !360
  br i1 %cond, label %then, label %else, !dbg !360

then:                                             ; preds = %entry
  ret i64 0, !dbg !362

else:                                             ; preds = %entry
  br label %merge, !dbg !362

merge:                                            ; preds = %else
  %fn_ret_is_ptr = alloca i64, align 8, !dbg !363
  store i64 0, ptr %fn_ret_is_ptr, align 8, !dbg !363, !tbaa !11
    #dbg_declare(ptr %fn_ret_is_ptr, !348, !DIExpression(), !364)
  %call3 = call i64 @abi_is_typed(), !dbg !363
  %ne = icmp ne i64 %call3, 0, !dbg !363
  %ne.i64 = zext i1 %ne to i64, !dbg !363
  %and.l = trunc i64 %ne.i64 to i1, !dbg !363
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !363

and.rhs:                                          ; preds = %merge
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !363, !tbaa !11
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !363
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 22, !dbg !363
  %current_fn = load i64, ptr %field6, align 8, !dbg !363
  %ne7 = icmp ne i64 %current_fn, 0, !dbg !363
  %ne.i648 = zext i1 %ne7 to i64, !dbg !363
  %and.r = trunc i64 %ne.i648 to i1, !dbg !363
  br label %and.merge, !dbg !363

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i648, %and.rhs ], !dbg !363
  %cond9 = trunc i64 %and to i1, !dbg !363
  br i1 %cond9, label %then10, label %else11, !dbg !363

then10:                                           ; preds = %and.merge
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !365, !tbaa !11
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !365
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 22, !dbg !365
  %current_fn16 = load i64, ptr %field15, align 8, !dbg !365
  %call17 = call i64 @LLVMGlobalGetValueType(i64 %current_fn16), !dbg !365
  %fn_llvm_ty = alloca i64, align 8, !dbg !365
  store i64 %call17, ptr %fn_llvm_ty, align 8, !dbg !365
    #dbg_declare(ptr %fn_llvm_ty, !349, !DIExpression(), !366)
  %call18 = call i64 @LLVMGetReturnType(i64 %call17), !dbg !367
  %fn_ret_llvm = alloca i64, align 8, !dbg !367
  store i64 %call18, ptr %fn_ret_llvm, align 8, !dbg !367
    #dbg_declare(ptr %fn_ret_llvm, !350, !DIExpression(), !368)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !369, !tbaa !11
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !369
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 13, !dbg !369
  %ty_ptr = load i64, ptr %field21, align 8, !dbg !369
  %eq22 = icmp eq i64 %call18, %ty_ptr, !dbg !369
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !369
  store i64 %eq.i6423, ptr %fn_ret_is_ptr, align 8, !dbg !369, !tbaa !11
  br label %merge12, !dbg !369

else11:                                           ; preds = %and.merge
  br label %merge12, !dbg !369

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %eq.i6423, %then10 ], [ 0, %else11 ], !dbg !369
  br label %while.cond, !dbg !370

while.cond:                                       ; preds = %merge36, %merge12
  %i24 = load i64, ptr %i, align 8, !dbg !370, !tbaa !11
  %gt = icmp sgt i64 %i24, 0, !dbg !370
  %gt.i64 = zext i1 %gt to i64, !dbg !370
  %cond25 = trunc i64 %gt.i64 to i1, !dbg !370
  br i1 %cond25, label %while.body, label %while.end, !dbg !370

while.body:                                       ; preds = %while.cond
  %i26 = load i64, ptr %i, align 8, !dbg !371, !tbaa !11
  %sub = sub i64 %i26, 1, !dbg !371
  store i64 %sub, ptr %i, align 8, !dbg !371, !tbaa !11
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !371, !tbaa !11
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !371
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 59, !dbg !371
  %defer_is_errdefer = load i64, ptr %field29, align 8, !dbg !371
  %i30 = load i64, ptr %i, align 8, !dbg !371, !tbaa !11
  %idx = call i64 @List.__index(i64 %defer_is_errdefer, i64 %i30), !dbg !371
  %ne31 = icmp ne i64 %idx, 0, !dbg !371
  %ne.i6432 = zext i1 %ne31 to i64, !dbg !371
  %cond33 = trunc i64 %ne.i6432 to i1, !dbg !371
  br i1 %cond33, label %then34, label %else35, !dbg !371

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !372

then34:                                           ; preds = %while.body
  %tag = alloca i64, align 8, !dbg !373
  store i64 0, ptr %tag, align 8, !dbg !373, !tbaa !11
    #dbg_declare(ptr %tag, !351, !DIExpression(), !374)
  %call37 = call i64 @abi_is_typed(), !dbg !373
  %ne38 = icmp ne i64 %call37, 0, !dbg !373
  %ne.i6439 = zext i1 %ne38 to i64, !dbg !373
  %and.l40 = trunc i64 %ne.i6439 to i1, !dbg !373
  br i1 %and.l40, label %and.rhs41, label %and.merge42, !dbg !373

else35:                                           ; preds = %while.body
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %i172 = load i64, ptr %i, align 8, !dbg !372, !tbaa !11
  %call173 = call i64 @emit_one_defer(i64 %ctx171, i64 %i172), !dbg !372
  br label %merge36, !dbg !372

merge36:                                          ; preds = %else35, %merge49
  %ifval174 = phi i64 [ %call170, %merge49 ], [ %call173, %else35 ], !dbg !372
  br label %while.cond, !dbg !372

and.rhs41:                                        ; preds = %then34
  %fn_ret_is_ptr43 = load i64, ptr %fn_ret_is_ptr, align 8, !dbg !373, !tbaa !11
  %and.r44 = trunc i64 %fn_ret_is_ptr43 to i1, !dbg !373
  br label %and.merge42, !dbg !373

and.merge42:                                      ; preds = %and.rhs41, %then34
  %and45 = phi i64 [ 0, %then34 ], [ %fn_ret_is_ptr43, %and.rhs41 ], !dbg !373
  %cond46 = trunc i64 %and45 to i1, !dbg !373
  br i1 %cond46, label %then47, label %else48, !dbg !373

then47:                                           ; preds = %and.merge42
  %rv_ptr = alloca i64, align 8, !dbg !375
  store i64 0, ptr %rv_ptr, align 8, !dbg !375, !tbaa !11
    #dbg_declare(ptr %rv_ptr, !352, !DIExpression(), !376)
  %ret_val50 = load i64, ptr %ret_val, align 8, !dbg !375, !tbaa !11
  %call51 = call i64 @LLVMTypeOf(i64 %ret_val50), !dbg !375
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !375, !tbaa !11
  %s.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !375
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 13, !dbg !375
  %ty_ptr55 = load i64, ptr %field54, align 8, !dbg !375
  %eq56 = icmp eq i64 %call51, %ty_ptr55, !dbg !375
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !375
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !375
  br i1 %cond58, label %then59, label %else60, !dbg !375

else48:                                           ; preds = %and.merge42
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !377, !tbaa !11
  %call90 = call i64 @codegen_target_ty_size(i64 %ctx89), !dbg !377
  %call91 = call i64 @LLVMConstInt(i64 %call90, i64 255, i64 0), !dbg !377
  %mask = alloca i64, align 8, !dbg !377
  store i64 %call91, ptr %mask, align 8, !dbg !377
    #dbg_declare(ptr %mask, !354, !DIExpression(), !378)
  %and_subj = alloca i64, align 8, !dbg !379
  store i64 0, ptr %and_subj, align 8, !dbg !379, !tbaa !11
    #dbg_declare(ptr %and_subj, !355, !DIExpression(), !380)
  %ret_val92 = load i64, ptr %ret_val, align 8, !dbg !379, !tbaa !11
  %call93 = call i64 @LLVMTypeOf(i64 %ret_val92), !dbg !379
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !379, !tbaa !11
  %s.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !379
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 13, !dbg !379
  %ty_ptr97 = load i64, ptr %field96, align 8, !dbg !379
  %eq98 = icmp eq i64 %call93, %ty_ptr97, !dbg !379
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !379
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !379
  br i1 %cond100, label %then101, label %else102, !dbg !379

merge49:                                          ; preds = %merge103, %merge61
  %ifval120 = phi i64 [ %call88, %merge61 ], [ %call119, %merge103 ], !dbg !381
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !382, !tbaa !11
  %call122 = call i64 @codegen_target_ty_size(i64 %ctx121), !dbg !382
  %call123 = call i64 @LLVMConstInt(i64 %call122, i64 0, i64 0), !dbg !382
  %zero = alloca i64, align 8, !dbg !382
  store i64 %call123, ptr %zero, align 8, !dbg !382
    #dbg_declare(ptr %zero, !356, !DIExpression(), !383)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !11
  %s.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !384
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 2, !dbg !384
  %builder127 = load i64, ptr %field126, align 8, !dbg !384
  %tag128 = load i64, ptr %tag, align 8, !dbg !384, !tbaa !11
  %call129 = call i64 @LLVMBuildICmp(i64 %builder127, i64 33, i64 %tag128, i64 %call123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !384
  %cond130 = alloca i64, align 8, !dbg !384
  store i64 %call129, ptr %cond130, align 8, !dbg !384
    #dbg_declare(ptr %cond130, !357, !DIExpression(), !385)
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !386, !tbaa !11
  %s.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !386
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 0, !dbg !386
  %llvm_ctx = load i64, ptr %field133, align 8, !dbg !386
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !386, !tbaa !11
  %s.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !386
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 22, !dbg !386
  %current_fn137 = load i64, ptr %field136, align 8, !dbg !386
  %call138 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !386
  %run_bb = alloca i64, align 8, !dbg !386
  store i64 %call138, ptr %run_bb, align 8, !dbg !386
    #dbg_declare(ptr %run_bb, !358, !DIExpression(), !387)
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %s.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !372
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !372
  %llvm_ctx142 = load i64, ptr %field141, align 8, !dbg !372
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %s.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !372
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 22, !dbg !372
  %current_fn146 = load i64, ptr %field145, align 8, !dbg !372
  %call147 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx142, i64 %current_fn146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !372
  %skip_bb = alloca i64, align 8, !dbg !372
  store i64 %call147, ptr %skip_bb, align 8, !dbg !372
    #dbg_declare(ptr %skip_bb, !359, !DIExpression(), !388)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %s.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !372
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 2, !dbg !372
  %builder151 = load i64, ptr %field150, align 8, !dbg !372
  %call152 = call i64 @LLVMBuildCondBr(i64 %builder151, i64 %call129, i64 %call138, i64 %call147), !dbg !372
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %s.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !372
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 2, !dbg !372
  %builder156 = load i64, ptr %field155, align 8, !dbg !372
  %call157 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder156, i64 %call138), !dbg !372
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %i159 = load i64, ptr %i, align 8, !dbg !372, !tbaa !11
  %call160 = call i64 @emit_one_defer(i64 %ctx158, i64 %i159), !dbg !372
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %s.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !372
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 2, !dbg !372
  %builder164 = load i64, ptr %field163, align 8, !dbg !372
  %call165 = call i64 @LLVMBuildBr(i64 %builder164, i64 %call147), !dbg !372
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !11
  %s.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !372
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 2, !dbg !372
  %builder169 = load i64, ptr %field168, align 8, !dbg !372
  %call170 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder169, i64 %call147), !dbg !372
  br label %merge36, !dbg !372

then59:                                           ; preds = %then47
  %ret_val62 = load i64, ptr %ret_val, align 8, !dbg !389, !tbaa !11
  store i64 %ret_val62, ptr %rv_ptr, align 8, !dbg !389, !tbaa !11
  br label %merge61, !dbg !389

else60:                                           ; preds = %then47
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !390, !tbaa !11
  %s.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !390
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !390
  %builder = load i64, ptr %field65, align 8, !dbg !390
  %ret_val66 = load i64, ptr %ret_val, align 8, !dbg !390, !tbaa !11
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !390, !tbaa !11
  %s.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !390
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 13, !dbg !390
  %ty_ptr70 = load i64, ptr %field69, align 8, !dbg !390
  %call71 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %ret_val66, i64 %ty_ptr70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !390
  store i64 %call71, ptr %rv_ptr, align 8, !dbg !390, !tbaa !11
  br label %merge61, !dbg !390

merge61:                                          ; preds = %else60, %then59
  %ifval72 = phi i64 [ %ret_val62, %then59 ], [ %call71, %else60 ], !dbg !390
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !11
  %s.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !391
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !391
  %builder76 = load i64, ptr %field75, align 8, !dbg !391
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !11
  %s.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !391
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 7, !dbg !391
  %ty_i8 = load i64, ptr %field79, align 8, !dbg !391
  %rv_ptr80 = load i64, ptr %rv_ptr, align 8, !dbg !391, !tbaa !11
  %call81 = call i64 @LLVMBuildLoad2(i64 %builder76, i64 %ty_i8, i64 %rv_ptr80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !391
  %tag_i8 = alloca i64, align 8, !dbg !391
  store i64 %call81, ptr %tag_i8, align 8, !dbg !391
    #dbg_declare(ptr %tag_i8, !353, !DIExpression(), !392)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !11
  %s.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !393
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 2, !dbg !393
  %builder85 = load i64, ptr %field84, align 8, !dbg !393
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !11
  %call87 = call i64 @codegen_target_ty_size(i64 %ctx86), !dbg !393
  %call88 = call i64 @LLVMBuildZExt(i64 %builder85, i64 %call81, i64 %call87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !393
  store i64 %call88, ptr %tag, align 8, !dbg !393, !tbaa !11
  br label %merge49, !dbg !393

then101:                                          ; preds = %else48
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !394, !tbaa !11
  %s.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !394
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !394
  %builder107 = load i64, ptr %field106, align 8, !dbg !394
  %ret_val108 = load i64, ptr %ret_val, align 8, !dbg !394, !tbaa !11
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !394, !tbaa !11
  %call110 = call i64 @codegen_target_ty_size(i64 %ctx109), !dbg !394
  %call111 = call i64 @LLVMBuildPtrToInt(i64 %builder107, i64 %ret_val108, i64 %call110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !394
  store i64 %call111, ptr %and_subj, align 8, !dbg !394, !tbaa !11
  br label %merge103, !dbg !394

else102:                                          ; preds = %else48
  %ret_val112 = load i64, ptr %ret_val, align 8, !dbg !395, !tbaa !11
  store i64 %ret_val112, ptr %and_subj, align 8, !dbg !395, !tbaa !11
  br label %merge103, !dbg !395

merge103:                                         ; preds = %else102, %then101
  %ifval113 = phi i64 [ %call111, %then101 ], [ %ret_val112, %else102 ], !dbg !395
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !381, !tbaa !11
  %s.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !381
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 2, !dbg !381
  %builder117 = load i64, ptr %field116, align 8, !dbg !381
  %and_subj118 = load i64, ptr %and_subj, align 8, !dbg !381, !tbaa !11
  %call119 = call i64 @LLVMBuildAnd(i64 %builder117, i64 %and_subj118, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !381
  store i64 %call119, ptr %tag, align 8, !dbg !381, !tbaa !11
  br label %merge49, !dbg !381
}

declare i64 @LLVMTypeOf(i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

define i64 @emit_one_defer(i64 %0, i64 %1) !dbg !396 {
entry:
  %ctx = alloca i64, align 8, !dbg !372
  store i64 %0, ptr %ctx, align 8, !dbg !372
  %idx = alloca i64, align 8, !dbg !372
  store i64 %1, ptr %idx, align 8, !dbg !372
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !11
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !404
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 56, !dbg !404
  %defer_fn_values = load i64, ptr %field, align 8, !dbg !404
  %idx2 = load i64, ptr %idx, align 8, !dbg !404, !tbaa !11
  %idx3 = call i64 @List.__index(i64 %defer_fn_values, i64 %idx2), !dbg !404
  %fn_val = alloca i64, align 8, !dbg !404
  store i64 %idx3, ptr %fn_val, align 8, !dbg !404
    #dbg_declare(ptr %fn_val, !398, !DIExpression(), !405)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !406, !tbaa !11
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !406
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 58, !dbg !406
  %defer_arg_counts = load i64, ptr %field6, align 8, !dbg !406
  %idx7 = load i64, ptr %idx, align 8, !dbg !406, !tbaa !11
  %idx8 = call i64 @List.__index(i64 %defer_arg_counts, i64 %idx7), !dbg !406
  %ac = alloca i64, align 8, !dbg !406
  store i64 %idx8, ptr %ac, align 8, !dbg !406
    #dbg_declare(ptr %ac, !399, !DIExpression(), !407)
  %args = alloca i64, align 8, !dbg !408
  %call = call i64 @List.new(), !dbg !408
  store i64 %call, ptr %args, align 8, !dbg !408, !tbaa !11
    #dbg_declare(ptr %args, !400, !DIExpression(), !409)
  %gt = icmp sgt i64 %idx8, 0, !dbg !408
  %gt.i64 = zext i1 %gt to i64, !dbg !408
  %cond = trunc i64 %gt.i64 to i1, !dbg !408
  br i1 %cond, label %then, label %else, !dbg !408

then:                                             ; preds = %entry
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !410, !tbaa !11
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !410
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 57, !dbg !410
  %defer_arg_allocas = load i64, ptr %field11, align 8, !dbg !410
  %idx12 = load i64, ptr %idx, align 8, !dbg !410, !tbaa !11
  %idx13 = call i64 @List.__index(i64 %defer_arg_allocas, i64 %idx12), !dbg !410
  %ap = alloca i64, align 8, !dbg !410
  store i64 %idx13, ptr %ap, align 8, !dbg !410
    #dbg_declare(ptr %ap, !401, !DIExpression(), !411)
  %ne = icmp ne i64 %idx13, 0, !dbg !410
  %ne.i64 = zext i1 %ne to i64, !dbg !410
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !410
  br i1 %cond14, label %then15, label %else16, !dbg !410

else:                                             ; preds = %entry
  br label %merge, !dbg !412

merge:                                            ; preds = %else, %merge17
  %ifval26 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !412
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !413, !tbaa !11
  %call28 = call i64 @codegen_target_ty_size(i64 %ctx27), !dbg !413
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !413, !tbaa !11
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !413
  %call31 = call i64 @vela_make_fn_type_i64(i64 %call28, i64 %call30, i64 %idx8, i64 0), !dbg !413
  %ft = alloca i64, align 8, !dbg !413
  store i64 %call31, ptr %ft, align 8, !dbg !413
    #dbg_declare(ptr %ft, !403, !DIExpression(), !414)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !413, !tbaa !11
  %s.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !413
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !413
  %builder35 = load i64, ptr %field34, align 8, !dbg !413
  %args36 = load i64, ptr %args, align 8, !dbg !413, !tbaa !11
  %call37 = call i64 @vela_build_call(i64 %builder35, i64 %call31, i64 %idx3, i64 %args36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !413
  ret i64 %call37, !dbg !413

then15:                                           ; preds = %then
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !412, !tbaa !11
  %s.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !412
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !412
  %builder = load i64, ptr %field20, align 8, !dbg !412
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !412, !tbaa !11
  %call22 = call i64 @codegen_target_ty_size(i64 %ctx21), !dbg !412
  %call23 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call22, i64 %idx13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !412
  %ld = alloca i64, align 8, !dbg !412
  store i64 %call23, ptr %ld, align 8, !dbg !412
    #dbg_declare(ptr %ld, !402, !DIExpression(), !415)
  %args24 = load i64, ptr %args, align 8, !dbg !412, !tbaa !11
  %call25 = call i64 @List.push(i64 %args24, i64 %call23), !dbg !412
  br label %merge17, !dbg !412

else16:                                           ; preds = %then
  br label %merge17, !dbg !412

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call25, %then15 ], [ 0, %else16 ], !dbg !412
  br label %merge, !dbg !412
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stmt_control.vl", directory: ".")
!2 = distinct !DISubprogram(name: "infer_iter_elem_type", linkageName: "infer_iter_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "fx", scope: !2, file: !1, line: 110, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "ff", scope: !2, file: !1, line: 111, type: !7)
!9 = !DILocalVariable(name: "recv_type", scope: !2, file: !1, line: 112, type: !7)
!10 = !DILocalVariable(name: "cn", scope: !2, file: !1, line: 118, type: !7)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 120, column: 17, scope: !2)
!16 = !DILocation(line: 125, column: 5, scope: !2)
!17 = !DILocation(line: 107, column: 13, scope: !2)
!18 = !DILocation(line: 110, column: 13, scope: !2)
!19 = !DILocation(line: 110, scope: !2)
!20 = !DILocation(line: 111, column: 13, scope: !2)
!21 = !DILocation(line: 111, scope: !2)
!22 = !DILocation(line: 112, column: 13, scope: !2)
!23 = !DILocation(line: 112, scope: !2)
!24 = !DILocation(line: 114, column: 17, scope: !2)
!25 = !DILocation(line: 118, column: 13, scope: !2)
!26 = !DILocation(line: 118, scope: !2)
!27 = distinct !DISubprogram(name: "codegen_for", linkageName: "codegen_for", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "fn_val", scope: !27, file: !1, line: 141, type: !7)
!30 = !DILocation(line: 141, column: 5, scope: !27)
!31 = !DILocation(line: 141, scope: !27)
!32 = !DILocation(line: 146, column: 13, scope: !27)
!33 = !DILocation(line: 154, column: 13, scope: !27)
!34 = !DILocation(line: 162, column: 13, scope: !27)
!35 = !DILocation(line: 168, column: 5, scope: !27)
!36 = distinct !DISubprogram(name: "codegen_for_range", linkageName: "codegen_for_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52}
!38 = !DILocalVariable(name: "fn_val", scope: !36, file: !1, line: 172, type: !7)
!39 = !DILocalVariable(name: "b", scope: !36, file: !1, line: 173, type: !7)
!40 = !DILocalVariable(name: "start_val", scope: !36, file: !1, line: 176, type: !7)
!41 = !DILocalVariable(name: "end_val", scope: !36, file: !1, line: 177, type: !7)
!42 = !DILocalVariable(name: "i_alloca", scope: !36, file: !1, line: 180, type: !7)
!43 = !DILocalVariable(name: "cond_bb", scope: !36, file: !1, line: 184, type: !7)
!44 = !DILocalVariable(name: "body_bb", scope: !36, file: !1, line: 185, type: !7)
!45 = !DILocalVariable(name: "inc_bb", scope: !36, file: !1, line: 186, type: !7)
!46 = !DILocalVariable(name: "end_bb", scope: !36, file: !1, line: 187, type: !7)
!47 = !DILocalVariable(name: "i_val", scope: !36, file: !1, line: 193, type: !7)
!48 = !DILocalVariable(name: "cmp", scope: !36, file: !1, line: 194, type: !7)
!49 = !DILocalVariable(name: "_body_val", scope: !36, file: !1, line: 201, type: !7)
!50 = !DILocalVariable(name: "i_curr", scope: !36, file: !1, line: 207, type: !7)
!51 = !DILocalVariable(name: "one", scope: !36, file: !1, line: 208, type: !7)
!52 = !DILocalVariable(name: "i_next", scope: !36, file: !1, line: 209, type: !7)
!53 = !DILocation(line: 172, column: 5, scope: !36)
!54 = !DILocation(line: 172, scope: !36)
!55 = !DILocation(line: 173, column: 5, scope: !36)
!56 = !DILocation(line: 173, scope: !36)
!57 = !DILocation(line: 176, column: 5, scope: !36)
!58 = !DILocation(line: 176, scope: !36)
!59 = !DILocation(line: 177, column: 5, scope: !36)
!60 = !DILocation(line: 177, scope: !36)
!61 = !DILocation(line: 180, column: 5, scope: !36)
!62 = !DILocation(line: 180, scope: !36)
!63 = !DILocation(line: 184, column: 5, scope: !36)
!64 = !DILocation(line: 184, scope: !36)
!65 = !DILocation(line: 185, column: 5, scope: !36)
!66 = !DILocation(line: 185, scope: !36)
!67 = !DILocation(line: 186, column: 5, scope: !36)
!68 = !DILocation(line: 186, scope: !36)
!69 = !DILocation(line: 187, column: 5, scope: !36)
!70 = !DILocation(line: 187, scope: !36)
!71 = !DILocation(line: 193, column: 5, scope: !36)
!72 = !DILocation(line: 193, scope: !36)
!73 = !DILocation(line: 194, column: 5, scope: !36)
!74 = !DILocation(line: 194, scope: !36)
!75 = !DILocation(line: 201, column: 5, scope: !36)
!76 = !DILocation(line: 201, scope: !36)
!77 = !DILocation(line: 207, column: 5, scope: !36)
!78 = !DILocation(line: 207, scope: !36)
!79 = !DILocation(line: 208, column: 5, scope: !36)
!80 = !DILocation(line: 208, scope: !36)
!81 = !DILocation(line: 209, column: 5, scope: !36)
!82 = !DILocation(line: 209, scope: !36)
!83 = !DILocation(line: 215, column: 5, scope: !36)
!84 = distinct !DISubprogram(name: "codegen_for_cond", linkageName: "codegen_for_cond", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89, !90, !91, !92, !93, !94}
!86 = !DILocalVariable(name: "fn_val", scope: !84, file: !1, line: 374, type: !7)
!87 = !DILocalVariable(name: "b", scope: !84, file: !1, line: 375, type: !7)
!88 = !DILocalVariable(name: "cond_bb", scope: !84, file: !1, line: 377, type: !7)
!89 = !DILocalVariable(name: "body_bb", scope: !84, file: !1, line: 378, type: !7)
!90 = !DILocalVariable(name: "end_bb", scope: !84, file: !1, line: 379, type: !7)
!91 = !DILocalVariable(name: "cond_raw", scope: !84, file: !1, line: 385, type: !7)
!92 = !DILocalVariable(name: "cond_val", scope: !84, file: !1, line: 389, type: !7)
!93 = !DILocalVariable(name: "_body_val", scope: !84, file: !1, line: 395, type: !7)
!94 = !DILocalVariable(name: "cur_bb2", scope: !84, file: !1, line: 398, type: !7)
!95 = !DILocation(line: 370, column: 5, scope: !96)
!96 = distinct !DISubprogram(name: "codegen_for_iter", linkageName: "codegen_for_iter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137}
!98 = !DILocalVariable(name: "fn_val", scope: !96, file: !1, line: 221, type: !7)
!99 = !DILocalVariable(name: "b", scope: !96, file: !1, line: 222, type: !7)
!100 = !DILocalVariable(name: "coll_val", scope: !96, file: !1, line: 225, type: !7)
!101 = !DILocalVariable(name: "coll_is_str", scope: !96, file: !1, line: 228, type: !7)
!102 = !DILocalVariable(name: "t", scope: !96, file: !1, line: 232, type: !7)
!103 = !DILocalVariable(name: "coll_elem_type", scope: !96, file: !1, line: 239, type: !7)
!104 = !DILocalVariable(name: "fx", scope: !96, file: !1, line: 246, type: !7)
!105 = !DILocalVariable(name: "ff", scope: !96, file: !1, line: 247, type: !7)
!106 = !DILocalVariable(name: "recv_name", scope: !96, file: !1, line: 250, type: !7)
!107 = !DILocalVariable(name: "recv_type", scope: !96, file: !1, line: 251, type: !7)
!108 = !DILocalVariable(name: "len_val", scope: !96, file: !1, line: 264, type: !7)
!109 = !DILocalVariable(name: "len_fn_name", scope: !96, file: !1, line: 269, type: !7)
!110 = !DILocalVariable(name: "len_fn", scope: !96, file: !1, line: 271, type: !7)
!111 = !DILocalVariable(name: "len_args", scope: !96, file: !1, line: 272, type: !7)
!112 = !DILocalVariable(name: "len_ptypes", scope: !96, file: !1, line: 275, type: !7)
!113 = !DILocalVariable(name: "typed_len_ty", scope: !96, file: !1, line: 277, type: !7)
!114 = !DILocalVariable(name: "len_ty", scope: !96, file: !1, line: 281, type: !7)
!115 = !DILocalVariable(name: "i_alloca", scope: !96, file: !1, line: 287, type: !7)
!116 = !DILocalVariable(name: "item_alloca", scope: !96, file: !1, line: 288, type: !7)
!117 = !DILocalVariable(name: "zero", scope: !96, file: !1, line: 289, type: !7)
!118 = !DILocalVariable(name: "cond_bb", scope: !96, file: !1, line: 293, type: !7)
!119 = !DILocalVariable(name: "body_bb", scope: !96, file: !1, line: 294, type: !7)
!120 = !DILocalVariable(name: "inc_bb", scope: !96, file: !1, line: 295, type: !7)
!121 = !DILocalVariable(name: "end_bb", scope: !96, file: !1, line: 296, type: !7)
!122 = !DILocalVariable(name: "i_val", scope: !96, file: !1, line: 303, type: !7)
!123 = !DILocalVariable(name: "cmp", scope: !96, file: !1, line: 304, type: !7)
!124 = !DILocalVariable(name: "i_cur", scope: !96, file: !1, line: 311, type: !7)
!125 = !DILocalVariable(name: "elem_val", scope: !96, file: !1, line: 312, type: !7)
!126 = !DILocalVariable(name: "idx_fn_name", scope: !96, file: !1, line: 317, type: !7)
!127 = !DILocalVariable(name: "idx_fn", scope: !96, file: !1, line: 319, type: !7)
!128 = !DILocalVariable(name: "idx_args", scope: !96, file: !1, line: 320, type: !7)
!129 = !DILocalVariable(name: "ba_ptypes", scope: !96, file: !1, line: 324, type: !7)
!130 = !DILocalVariable(name: "typed_ba_ty", scope: !96, file: !1, line: 327, type: !7)
!131 = !DILocalVariable(name: "idx_ty", scope: !96, file: !1, line: 331, type: !7)
!132 = !DILocalVariable(name: "elem_ty_name", scope: !96, file: !1, line: 343, type: !7)
!133 = !DILocalVariable(name: "_body_val", scope: !96, file: !1, line: 350, type: !7)
!134 = !DILocalVariable(name: "cur_bb", scope: !96, file: !1, line: 354, type: !7)
!135 = !DILocalVariable(name: "i_inc", scope: !96, file: !1, line: 361, type: !7)
!136 = !DILocalVariable(name: "one", scope: !96, file: !1, line: 362, type: !7)
!137 = !DILocalVariable(name: "i_next", scope: !96, file: !1, line: 363, type: !7)
!138 = !DILocation(line: 374, column: 5, scope: !84)
!139 = !DILocation(line: 374, scope: !84)
!140 = !DILocation(line: 375, column: 5, scope: !84)
!141 = !DILocation(line: 375, scope: !84)
!142 = !DILocation(line: 377, column: 5, scope: !84)
!143 = !DILocation(line: 377, scope: !84)
!144 = !DILocation(line: 378, column: 5, scope: !84)
!145 = !DILocation(line: 378, scope: !84)
!146 = !DILocation(line: 379, column: 5, scope: !84)
!147 = !DILocation(line: 379, scope: !84)
!148 = !DILocation(line: 385, column: 5, scope: !84)
!149 = !DILocation(line: 385, scope: !84)
!150 = !DILocation(line: 389, column: 9, scope: !84)
!151 = !DILocation(line: 389, scope: !84)
!152 = !DILocation(line: 395, column: 5, scope: !84)
!153 = !DILocation(line: 395, scope: !84)
!154 = !DILocation(line: 398, column: 5, scope: !84)
!155 = !DILocation(line: 398, scope: !84)
!156 = !DILocation(line: 405, column: 5, scope: !84)
!157 = !DILocation(line: 221, column: 5, scope: !96)
!158 = !DILocation(line: 221, scope: !96)
!159 = !DILocation(line: 222, column: 5, scope: !96)
!160 = !DILocation(line: 222, scope: !96)
!161 = !DILocation(line: 225, column: 5, scope: !96)
!162 = !DILocation(line: 225, scope: !96)
!163 = !DILocation(line: 228, column: 5, scope: !96)
!164 = !DILocation(line: 228, scope: !96)
!165 = !DILocation(line: 233, column: 44, scope: !96)
!166 = !DILocation(line: 239, column: 5, scope: !96)
!167 = !DILocation(line: 239, scope: !96)
!168 = !DILocation(line: 230, column: 44, scope: !96)
!169 = !DILocation(line: 232, column: 13, scope: !96)
!170 = !DILocation(line: 232, scope: !96)
!171 = !DILocation(line: 253, column: 44, scope: !96)
!172 = !DILocation(line: 264, column: 5, scope: !96)
!173 = !DILocation(line: 264, scope: !96)
!174 = !DILocation(line: 243, column: 32, scope: !96)
!175 = !DILocation(line: 246, column: 17, scope: !96)
!176 = !DILocation(line: 246, scope: !96)
!177 = !DILocation(line: 247, column: 17, scope: !96)
!178 = !DILocation(line: 247, scope: !96)
!179 = !DILocation(line: 250, column: 25, scope: !96)
!180 = !DILocation(line: 250, scope: !96)
!181 = !DILocation(line: 251, column: 25, scope: !96)
!182 = !DILocation(line: 251, scope: !96)
!183 = !DILocation(line: 267, column: 17, scope: !96)
!184 = !DILocation(line: 269, column: 9, scope: !96)
!185 = !DILocation(line: 269, scope: !96)
!186 = !DILocation(line: 282, column: 21, scope: !96)
!187 = !DILocation(line: 287, column: 5, scope: !96)
!188 = !DILocation(line: 287, scope: !96)
!189 = !DILocation(line: 288, column: 5, scope: !96)
!190 = !DILocation(line: 288, scope: !96)
!191 = !DILocation(line: 289, column: 5, scope: !96)
!192 = !DILocation(line: 289, scope: !96)
!193 = !DILocation(line: 293, column: 5, scope: !96)
!194 = !DILocation(line: 293, scope: !96)
!195 = !DILocation(line: 294, column: 5, scope: !96)
!196 = !DILocation(line: 294, scope: !96)
!197 = !DILocation(line: 295, column: 5, scope: !96)
!198 = !DILocation(line: 295, scope: !96)
!199 = !DILocation(line: 296, column: 5, scope: !96)
!200 = !DILocation(line: 296, scope: !96)
!201 = !DILocation(line: 303, column: 5, scope: !96)
!202 = !DILocation(line: 303, scope: !96)
!203 = !DILocation(line: 304, column: 5, scope: !96)
!204 = !DILocation(line: 304, scope: !96)
!205 = !DILocation(line: 311, column: 5, scope: !96)
!206 = !DILocation(line: 311, scope: !96)
!207 = !DILocation(line: 312, column: 5, scope: !96)
!208 = !DILocation(line: 312, scope: !96)
!209 = !DILocation(line: 270, column: 38, scope: !96)
!210 = !DILocation(line: 271, column: 9, scope: !96)
!211 = !DILocation(line: 271, scope: !96)
!212 = !DILocation(line: 272, column: 9, scope: !96)
!213 = !DILocation(line: 272, scope: !96)
!214 = !DILocation(line: 275, column: 13, scope: !96)
!215 = !DILocation(line: 275, scope: !96)
!216 = !DILocation(line: 277, column: 13, scope: !96)
!217 = !DILocation(line: 277, scope: !96)
!218 = !DILocation(line: 278, column: 21, scope: !96)
!219 = !DILocation(line: 281, column: 13, scope: !96)
!220 = !DILocation(line: 281, scope: !96)
!221 = !DILocation(line: 315, column: 18, scope: !96)
!222 = !DILocation(line: 317, column: 9, scope: !96)
!223 = !DILocation(line: 317, scope: !96)
!224 = !DILocation(line: 332, column: 22, scope: !96)
!225 = !DILocation(line: 343, column: 5, scope: !96)
!226 = !DILocation(line: 343, scope: !96)
!227 = !DILocation(line: 318, column: 38, scope: !96)
!228 = !DILocation(line: 319, column: 9, scope: !96)
!229 = !DILocation(line: 319, scope: !96)
!230 = !DILocation(line: 320, column: 9, scope: !96)
!231 = !DILocation(line: 320, scope: !96)
!232 = !DILocation(line: 324, column: 13, scope: !96)
!233 = !DILocation(line: 324, scope: !96)
!234 = !DILocation(line: 327, column: 13, scope: !96)
!235 = !DILocation(line: 327, scope: !96)
!236 = !DILocation(line: 328, column: 22, scope: !96)
!237 = !DILocation(line: 331, column: 13, scope: !96)
!238 = !DILocation(line: 331, scope: !96)
!239 = !DILocation(line: 350, column: 5, scope: !96)
!240 = !DILocation(line: 350, scope: !96)
!241 = !DILocation(line: 354, column: 5, scope: !96)
!242 = !DILocation(line: 354, scope: !96)
!243 = !DILocation(line: 361, column: 5, scope: !96)
!244 = !DILocation(line: 361, scope: !96)
!245 = !DILocation(line: 362, column: 5, scope: !96)
!246 = !DILocation(line: 362, scope: !96)
!247 = !DILocation(line: 363, column: 5, scope: !96)
!248 = !DILocation(line: 363, scope: !96)
!249 = distinct !DISubprogram(name: "codegen_for_cond_infinite", linkageName: "codegen_for_cond_infinite", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !250)
!250 = !{!251, !252, !253, !254, !255, !256}
!251 = !DILocalVariable(name: "fn_val", scope: !249, file: !1, line: 409, type: !7)
!252 = !DILocalVariable(name: "b", scope: !249, file: !1, line: 410, type: !7)
!253 = !DILocalVariable(name: "body_bb", scope: !249, file: !1, line: 412, type: !7)
!254 = !DILocalVariable(name: "end_bb", scope: !249, file: !1, line: 413, type: !7)
!255 = !DILocalVariable(name: "_val", scope: !249, file: !1, line: 419, type: !7)
!256 = !DILocalVariable(name: "cur_bb", scope: !249, file: !1, line: 422, type: !7)
!257 = !DILocation(line: 409, column: 5, scope: !249)
!258 = !DILocation(line: 409, scope: !249)
!259 = !DILocation(line: 410, column: 5, scope: !249)
!260 = !DILocation(line: 410, scope: !249)
!261 = !DILocation(line: 412, column: 5, scope: !249)
!262 = !DILocation(line: 412, scope: !249)
!263 = !DILocation(line: 413, column: 5, scope: !249)
!264 = !DILocation(line: 413, scope: !249)
!265 = !DILocation(line: 419, column: 5, scope: !249)
!266 = !DILocation(line: 419, scope: !249)
!267 = !DILocation(line: 422, column: 5, scope: !249)
!268 = !DILocation(line: 422, scope: !249)
!269 = !DILocation(line: 429, column: 5, scope: !249)
!270 = distinct !DISubprogram(name: "codegen_break", linkageName: "codegen_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !271)
!271 = !{!272, !273}
!272 = !DILocalVariable(name: "bb", scope: !270, file: !1, line: 437, type: !7)
!273 = !DILocalVariable(name: "dead_bb", scope: !270, file: !1, line: 441, type: !7)
!274 = !DILocation(line: 437, column: 5, scope: !270)
!275 = !DILocation(line: 437, scope: !270)
!276 = !DILocation(line: 441, column: 9, scope: !270)
!277 = !DILocation(line: 441, scope: !270)
!278 = !DILocation(line: 444, column: 5, scope: !270)
!279 = distinct !DISubprogram(name: "codegen_continue", linkageName: "codegen_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !280)
!280 = !{!281, !282}
!281 = !DILocalVariable(name: "bb", scope: !279, file: !1, line: 448, type: !7)
!282 = !DILocalVariable(name: "dead_bb", scope: !279, file: !1, line: 452, type: !7)
!283 = !DILocation(line: 448, column: 5, scope: !279)
!284 = !DILocation(line: 448, scope: !279)
!285 = !DILocation(line: 452, column: 9, scope: !279)
!286 = !DILocation(line: 452, scope: !279)
!287 = !DILocation(line: 455, column: 5, scope: !279)
!288 = distinct !DISubprogram(name: "codegen_defer_call", linkageName: "codegen_defer_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!289 = !DILocation(line: 467, column: 13, scope: !288)
!290 = !DILocation(line: 471, column: 5, scope: !288)
!291 = distinct !DISubprogram(name: "register_defer", linkageName: "register_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !292)
!292 = !{!293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304}
!293 = !DILocalVariable(name: "fn_val", scope: !291, file: !1, line: 477, type: !7)
!294 = !DILocalVariable(name: "arg_al", scope: !291, file: !1, line: 478, type: !7)
!295 = !DILocalVariable(name: "n_args", scope: !291, file: !1, line: 479, type: !7)
!296 = !DILocalVariable(name: "name", scope: !291, file: !1, line: 482, type: !7)
!297 = !DILocalVariable(name: "field", scope: !291, file: !1, line: 491, type: !7)
!298 = !DILocalVariable(name: "rx", scope: !291, file: !1, line: 492, type: !7)
!299 = !DILocalVariable(name: "rn", scope: !291, file: !1, line: 495, type: !7)
!300 = !DILocalVariable(name: "st", scope: !291, file: !1, line: 496, type: !7)
!301 = !DILocalVariable(name: "mn", scope: !291, file: !1, line: 503, type: !7)
!302 = !DILocalVariable(name: "rv", scope: !291, file: !1, line: 506, type: !7)
!303 = !DILocalVariable(name: "qn", scope: !291, file: !1, line: 513, type: !7)
!304 = !DILocalVariable(name: "av", scope: !291, file: !1, line: 528, type: !7)
!305 = !DILocation(line: 477, column: 5, scope: !291)
!306 = !DILocation(line: 477, scope: !291)
!307 = !DILocation(line: 478, column: 5, scope: !291)
!308 = !DILocation(line: 478, scope: !291)
!309 = !DILocation(line: 479, column: 5, scope: !291)
!310 = !DILocation(line: 479, scope: !291)
!311 = !DILocation(line: 524, column: 16, scope: !291)
!312 = !DILocation(line: 482, column: 13, scope: !291)
!313 = !DILocation(line: 482, scope: !291)
!314 = !DILocation(line: 483, column: 20, scope: !291)
!315 = !DILocation(line: 488, column: 20, scope: !291)
!316 = !DILocation(line: 486, column: 17, scope: !291)
!317 = !DILocation(line: 491, column: 13, scope: !291)
!318 = !DILocation(line: 491, scope: !291)
!319 = !DILocation(line: 492, column: 13, scope: !291)
!320 = !DILocation(line: 492, scope: !291)
!321 = !DILocation(line: 521, column: 24, scope: !291)
!322 = !DILocation(line: 495, column: 21, scope: !291)
!323 = !DILocation(line: 495, scope: !291)
!324 = !DILocation(line: 496, column: 21, scope: !291)
!325 = !DILocation(line: 496, scope: !291)
!326 = !DILocation(line: 519, column: 28, scope: !291)
!327 = !DILocation(line: 510, column: 25, scope: !291)
!328 = !DILocation(line: 513, column: 21, scope: !291)
!329 = !DILocation(line: 513, scope: !291)
!330 = !DILocation(line: 514, column: 28, scope: !291)
!331 = !DILocation(line: 501, column: 29, scope: !291)
!332 = !DILocation(line: 503, column: 25, scope: !291)
!333 = !DILocation(line: 503, scope: !291)
!334 = !DILocation(line: 504, column: 32, scope: !291)
!335 = !DILocation(line: 505, column: 32, scope: !291)
!336 = !DILocation(line: 506, column: 25, scope: !291)
!337 = !DILocation(line: 506, scope: !291)
!338 = !DILocation(line: 507, column: 32, scope: !291)
!339 = !DILocation(line: 517, column: 25, scope: !291)
!340 = !DILocation(line: 526, column: 22, scope: !291)
!341 = !DILocation(line: 528, column: 9, scope: !291)
!342 = !DILocation(line: 528, scope: !291)
!343 = !DILocation(line: 529, column: 16, scope: !291)
!344 = !DILocation(line: 533, column: 5, scope: !291)
!345 = distinct !DISubprogram(name: "emit_defer_cleanup", linkageName: "emit_defer_cleanup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !346)
!346 = !{!347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359}
!347 = !DILocalVariable(name: "i", scope: !345, file: !1, line: 540, type: !7)
!348 = !DILocalVariable(name: "fn_ret_is_ptr", scope: !345, file: !1, line: 543, type: !7)
!349 = !DILocalVariable(name: "fn_llvm_ty", scope: !345, file: !1, line: 545, type: !7)
!350 = !DILocalVariable(name: "fn_ret_llvm", scope: !345, file: !1, line: 546, type: !7)
!351 = !DILocalVariable(name: "tag", scope: !345, file: !1, line: 553, type: !7)
!352 = !DILocalVariable(name: "rv_ptr", scope: !345, file: !1, line: 556, type: !7)
!353 = !DILocalVariable(name: "tag_i8", scope: !345, file: !1, line: 562, type: !7)
!354 = !DILocalVariable(name: "mask", scope: !345, file: !1, line: 566, type: !7)
!355 = !DILocalVariable(name: "and_subj", scope: !345, file: !1, line: 567, type: !7)
!356 = !DILocalVariable(name: "zero", scope: !345, file: !1, line: 575, type: !7)
!357 = !DILocalVariable(name: "cond", scope: !345, file: !1, line: 576, type: !7)
!358 = !DILocalVariable(name: "run_bb", scope: !345, file: !1, line: 577, type: !7)
!359 = !DILocalVariable(name: "skip_bb", scope: !345, file: !1, line: 578, type: !7)
!360 = !DILocation(line: 540, column: 5, scope: !345)
!361 = !DILocation(line: 540, scope: !345)
!362 = !DILocation(line: 541, column: 17, scope: !345)
!363 = !DILocation(line: 543, column: 5, scope: !345)
!364 = !DILocation(line: 543, scope: !345)
!365 = !DILocation(line: 545, column: 9, scope: !345)
!366 = !DILocation(line: 545, scope: !345)
!367 = !DILocation(line: 546, column: 9, scope: !345)
!368 = !DILocation(line: 546, scope: !345)
!369 = !DILocation(line: 547, column: 23, scope: !345)
!370 = !DILocation(line: 549, column: 5, scope: !345)
!371 = !DILocation(line: 550, column: 11, scope: !345)
!372 = !DILocation(line: 578, column: 13, scope: !345)
!373 = !DILocation(line: 553, column: 13, scope: !345)
!374 = !DILocation(line: 553, scope: !345)
!375 = !DILocation(line: 556, column: 17, scope: !345)
!376 = !DILocation(line: 556, scope: !345)
!377 = !DILocation(line: 566, column: 17, scope: !345)
!378 = !DILocation(line: 566, scope: !345)
!379 = !DILocation(line: 567, column: 17, scope: !345)
!380 = !DILocation(line: 567, scope: !345)
!381 = !DILocation(line: 573, column: 21, scope: !345)
!382 = !DILocation(line: 575, column: 13, scope: !345)
!383 = !DILocation(line: 575, scope: !345)
!384 = !DILocation(line: 576, column: 13, scope: !345)
!385 = !DILocation(line: 576, scope: !345)
!386 = !DILocation(line: 577, column: 13, scope: !345)
!387 = !DILocation(line: 577, scope: !345)
!388 = !DILocation(line: 578, scope: !345)
!389 = !DILocation(line: 558, column: 28, scope: !345)
!390 = !DILocation(line: 560, column: 28, scope: !345)
!391 = !DILocation(line: 562, column: 17, scope: !345)
!392 = !DILocation(line: 562, scope: !345)
!393 = !DILocation(line: 563, column: 21, scope: !345)
!394 = !DILocation(line: 569, column: 30, scope: !345)
!395 = !DILocation(line: 571, column: 30, scope: !345)
!396 = distinct !DISubprogram(name: "emit_one_defer", linkageName: "emit_one_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !397)
!397 = !{!398, !399, !400, !401, !402, !403}
!398 = !DILocalVariable(name: "fn_val", scope: !396, file: !1, line: 592, type: !7)
!399 = !DILocalVariable(name: "ac", scope: !396, file: !1, line: 593, type: !7)
!400 = !DILocalVariable(name: "args", scope: !396, file: !1, line: 594, type: !7)
!401 = !DILocalVariable(name: "ap", scope: !396, file: !1, line: 596, type: !7)
!402 = !DILocalVariable(name: "ld", scope: !396, file: !1, line: 598, type: !7)
!403 = !DILocalVariable(name: "ft", scope: !396, file: !1, line: 602, type: !7)
!404 = !DILocation(line: 592, column: 5, scope: !396)
!405 = !DILocation(line: 592, scope: !396)
!406 = !DILocation(line: 593, column: 5, scope: !396)
!407 = !DILocation(line: 593, scope: !396)
!408 = !DILocation(line: 594, column: 5, scope: !396)
!409 = !DILocation(line: 594, scope: !396)
!410 = !DILocation(line: 596, column: 9, scope: !396)
!411 = !DILocation(line: 596, scope: !396)
!412 = !DILocation(line: 598, column: 13, scope: !396)
!413 = !DILocation(line: 602, column: 5, scope: !396)
!414 = !DILocation(line: 602, scope: !396)
!415 = !DILocation(line: 598, scope: !396)
