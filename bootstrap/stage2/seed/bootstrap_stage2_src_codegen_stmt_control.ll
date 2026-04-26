; ModuleID = 'bootstrap/stage2/src/codegen/stmt_control.vl'
source_filename = "bootstrap/stage2/src/codegen/stmt_control.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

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
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"List.len\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlen\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"__iter_i\00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"iter.cond\00" }>
@.vstr.18 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"iter.body\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"iter.inc\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"iter.end\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cmp\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.cur\00" }>
@.vstr.24 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"List.__index\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"elem\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"elem\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.inc\00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"i.next\00" }>
@.vstr.31 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"while.cond\00" }>
@.vstr.32 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"while.body\00" }>
@.vstr.33 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"while.end\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"cond\00" }>
@.vstr.35 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop.body\00" }>
@.vstr.36 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"loop.end\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"post.break\00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"post.cont\00" }>
@.vstr.39 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"defer: only 0-1 args supported, skipping\00" }>
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"defer: method with extra args not supported, skipping\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"d.recv\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.45 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"defer: only 0-1 args supported, skipping\00" }>
@.vstr.46 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"d.arg\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"rv.ptr\00" }>
@.vstr.48 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"ed.tag.i8\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ed.tag\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"errtag\00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"iserr\00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ed.run\00" }>
@.vstr.53 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ed.skip\00" }>
@.vstr.54 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"d.ld\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"d.call\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMBuildZExt(i64, i64, i64, ptr)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @byte_at(ptr, i64)

declare i64 @LLVMBuildAlloca(i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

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

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMBuildTrunc(i64, i64, i64, ptr)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @abi_is_typed()

declare ptr @abi_get_fn_ret()

declare i64 @i64_to_typed_ret(i64, i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @pos_line(i64)

declare i64 @pos_col(i64)

declare i64 @codegen_target_ty_size(ptr)

declare ptr @lookup_sym_list_elem_type(ptr, ptr)

declare ptr @lookup_struct_field_list_elem_type(ptr, ptr, ptr)

declare ptr @lookup_fn_ret_list_elem_type(ptr, ptr)

declare ptr @detect_callee_name(ptr, ptr)

declare ptr @infer_field_expr_type(ptr, ptr)

declare i1 @__expr_str_eq(ptr, ptr)

define internal ptr @infer_iter_elem_type(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %expr = alloca ptr, align 8
  store ptr %1, ptr %expr, align 8
  %expr1 = load ptr, ptr %expr, align 8
  %v.i64 = ptrtoint ptr %expr1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Expr.Ident()
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm61, %merge54, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !12

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !13
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !13
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !13
  %a.ptr3 = inttoptr i64 %call to ptr, !dbg !13
  %call4 = call ptr @lookup_sym_list_elem_type(ptr %a.ptr, ptr %a.ptr3), !dbg !13
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !13
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @Expr.Field(), !dbg !13
  %ctag.ptr7 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !13
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !13
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !13
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !13
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !13

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr13 = getelementptr inbounds nuw %Expr, ptr %subj.ptr212, i32 0, i32 1, !dbg !13
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !13
  %call15 = call i64 @FieldExpr.__field_get_x(i64 %payload14), !dbg !14
  %fx = alloca i64, align 8, !dbg !14
  store i64 %call15, ptr %fx, align 8, !dbg !14
    #dbg_declare(ptr %fx, !6, !DIExpression(), !15)
  %call16 = call i64 @FieldExpr.__field_get_field(i64 %payload14), !dbg !16
  %ff = alloca i64, align 8, !dbg !16
  store i64 %call16, ptr %ff, align 8, !dbg !16
    #dbg_declare(ptr %ff, !8, !DIExpression(), !17)
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !18
  %a.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !18
  %a.ptr19 = inttoptr i64 %call15 to ptr, !dbg !18
  %call20 = call ptr @infer_field_expr_type(ptr %a.ptr18, ptr %a.ptr19), !dbg !18
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !18
  %recv_type = alloca i64, align 8, !dbg !18
  store i64 %r.nat21, ptr %recv_type, align 8, !dbg !18
    #dbg_declare(ptr %recv_type, !9, !DIExpression(), !19)
  %a.ptr22 = inttoptr i64 %r.nat21 to ptr, !dbg !18
  %call23 = call i1 @__expr_str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !18
  %p.nat = zext i1 %call23 to i64, !dbg !18
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !18
  %not = zext i1 %not.cmp to i64, !dbg !18
  %cond = trunc i64 %not to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

match.next11:                                     ; preds = %match.next
  %ctor.ptr32 = call ptr @Expr.Call(), !dbg !20
  %ctag.ptr33 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr32, i32 0, i32 0, !dbg !20
  %ctag.i834 = load i8, ptr %ctag.ptr33, align 1, !dbg !20
  %ctag35 = zext i8 %ctag.i834 to i64, !dbg !20
  %match.cmp36 = icmp eq i64 %tag, %ctag35, !dbg !20
  br i1 %match.cmp36, label %match.arm31, label %match.next37, !dbg !20

then:                                             ; preds = %match.arm5
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !20
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !20
  %a.ptr26 = inttoptr i64 %r.nat21 to ptr, !dbg !20
  %a.ptr27 = inttoptr i64 %call16 to ptr, !dbg !20
  %call28 = call ptr @lookup_struct_field_list_elem_type(ptr %a.ptr25, ptr %a.ptr26, ptr %a.ptr27), !dbg !20
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !20
  %ret.ptr30 = inttoptr i64 %r.nat29 to ptr, !dbg !20
  ret ptr %ret.ptr30, !dbg !20

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !20
  br label %match.end, !dbg !20

match.arm31:                                      ; preds = %match.next11
  %subj.ptr238 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr39 = getelementptr inbounds nuw %Expr, ptr %subj.ptr238, i32 0, i32 1, !dbg !20
  %payload40 = load i64, ptr %pay.ptr39, align 8, !dbg !20
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !21
  %a.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !21
  %a.ptr43 = inttoptr i64 %payload40 to ptr, !dbg !21
  %call44 = call ptr @detect_callee_name(ptr %a.ptr42, ptr %a.ptr43), !dbg !21
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !21
  %cn = alloca i64, align 8, !dbg !21
  store i64 %r.nat45, ptr %cn, align 8, !dbg !21
    #dbg_declare(ptr %cn, !10, !DIExpression(), !22)
  %a.ptr46 = inttoptr i64 %r.nat45 to ptr, !dbg !21
  %call47 = call i1 @__expr_str_eq(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !21
  %p.nat48 = zext i1 %call47 to i64, !dbg !21
  %not.cmp49 = icmp eq i64 %p.nat48, 0, !dbg !21
  %not50 = zext i1 %not.cmp49 to i64, !dbg !21
  %cond51 = trunc i64 %not50 to i1, !dbg !21
  br i1 %cond51, label %then52, label %else53, !dbg !21

match.next37:                                     ; preds = %match.next11
  br label %match.arm61, !dbg !11

then52:                                           ; preds = %match.arm31
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !11
  %a.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !11
  %a.ptr57 = inttoptr i64 %r.nat45 to ptr, !dbg !11
  %call58 = call ptr @lookup_fn_ret_list_elem_type(ptr %a.ptr56, ptr %a.ptr57), !dbg !11
  %r.nat59 = ptrtoint ptr %call58 to i64, !dbg !11
  %ret.ptr60 = inttoptr i64 %r.nat59 to ptr, !dbg !11
  ret ptr %ret.ptr60, !dbg !11

else53:                                           ; preds = %match.arm31
  br label %merge54, !dbg !11

merge54:                                          ; preds = %else53
  store i64 0, ptr %match.res, align 8, !dbg !11
  br label %match.end, !dbg !11

match.arm61:                                      ; preds = %match.next37
  br label %match.end, !dbg !11
}

declare ptr @Expr.Ident(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare ptr @Expr.Field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare ptr @Expr.Call(i64)

define i64 @codegen_for(ptr %0, ptr %1) !dbg !23 {
entry:
  %ctx = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %ctx, align 8, !dbg !12
  %s = alloca ptr, align 8, !dbg !12
  store ptr %1, ptr %s, align 8, !dbg !12
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !26
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !26
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !26
  %fn_val = alloca i64, align 8, !dbg !26
  store i64 %fget, ptr %fn_val, align 8, !dbg !26
    #dbg_declare(ptr %fn_val, !25, !DIExpression(), !27)
  %s2 = load i64, ptr %s, align 8, !dbg !26
  %xm.ptr3 = inttoptr i64 %s2 to ptr, !dbg !26
  %fget4 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr3), !dbg !26
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %tag = and i64 %fget4, 255, !dbg !26
  %tag.val = call i64 @Option.Some(), !dbg !26
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; preds = %match.arm11, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !28
  %s14 = load i64, ptr %s, align 8, !dbg !28
  %xm.ptr15 = inttoptr i64 %s14 to ptr, !dbg !28
  %fget16 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr15), !dbg !28
  %match.res17 = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res17, align 8, !dbg !28
  %tag18 = and i64 %fget16, 255, !dbg !28
  %tag.val21 = call i64 @Option.Some(), !dbg !28
  %match.cmp22 = icmp eq i64 %tag18, %tag.val21, !dbg !28
  br i1 %match.cmp22, label %match.arm20, label %match.next23, !dbg !28

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget4, 8, !dbg !26
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !28
  %s6 = load i64, ptr %s, align 8, !dbg !28
  %xm.ptr7 = inttoptr i64 %s6 to ptr, !dbg !28
  %fget8 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr7), !dbg !28
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !28
  %a.ptr9 = inttoptr i64 %payload to ptr, !dbg !28
  %a.ptr10 = inttoptr i64 %fget8 to ptr, !dbg !28
  %call = call i64 @codegen_for_range(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !28
  ret i64 %call, !dbg !28

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @Option.None(), !dbg !28
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !28
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !28

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !28

match.end19:                                      ; preds = %match.arm33, %match.next23
  %match.val36 = load i64, ptr %match.res17, align 8, !dbg !29
  %s37 = load i64, ptr %s, align 8, !dbg !29
  %xm.ptr38 = inttoptr i64 %s37 to ptr, !dbg !29
  %fget39 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr38), !dbg !29
  %match.res40 = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res40, align 8, !dbg !29
  %tag41 = and i64 %fget39, 255, !dbg !29
  %tag.val44 = call i64 @Option.Some(), !dbg !29
  %match.cmp45 = icmp eq i64 %tag41, %tag.val44, !dbg !29
  br i1 %match.cmp45, label %match.arm43, label %match.next46, !dbg !29

match.arm20:                                      ; preds = %match.end
  %payload24 = ashr i64 %fget16, 8, !dbg !28
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !29
  %s26 = load i64, ptr %s, align 8, !dbg !29
  %xm.ptr27 = inttoptr i64 %s26 to ptr, !dbg !29
  %fget28 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr27), !dbg !29
  %a.ptr29 = inttoptr i64 %ctx25 to ptr, !dbg !29
  %a.ptr30 = inttoptr i64 %payload24 to ptr, !dbg !29
  %a.ptr31 = inttoptr i64 %fget28 to ptr, !dbg !29
  %call32 = call i64 @codegen_for_cond(ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !29
  ret i64 %call32, !dbg !29

match.next23:                                     ; preds = %match.end
  %tag.val34 = call i64 @Option.None(), !dbg !29
  %match.cmp35 = icmp eq i64 %tag18, %tag.val34, !dbg !29
  br i1 %match.cmp35, label %match.arm33, label %match.end19, !dbg !29

match.arm33:                                      ; preds = %match.next23
  br label %match.end19, !dbg !29

match.end42:                                      ; preds = %match.arm56, %match.next46
  %match.val59 = load i64, ptr %match.res40, align 8, !dbg !30
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !31
  %s61 = load i64, ptr %s, align 8, !dbg !31
  %xm.ptr62 = inttoptr i64 %s61 to ptr, !dbg !31
  %fget63 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr62), !dbg !31
  %a.ptr64 = inttoptr i64 %ctx60 to ptr, !dbg !31
  %a.ptr65 = inttoptr i64 %fget63 to ptr, !dbg !31
  %call66 = call i64 @codegen_for_cond_infinite(ptr %a.ptr64, ptr %a.ptr65), !dbg !31
  ret i64 %call66, !dbg !31

match.arm43:                                      ; preds = %match.end19
  %payload47 = ashr i64 %fget39, 8, !dbg !29
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !30
  %s49 = load i64, ptr %s, align 8, !dbg !30
  %xm.ptr50 = inttoptr i64 %s49 to ptr, !dbg !30
  %fget51 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr50), !dbg !30
  %a.ptr52 = inttoptr i64 %ctx48 to ptr, !dbg !30
  %a.ptr53 = inttoptr i64 %payload47 to ptr, !dbg !30
  %a.ptr54 = inttoptr i64 %fget51 to ptr, !dbg !30
  %call55 = call i64 @codegen_for_iter(ptr %a.ptr52, ptr %a.ptr53, ptr %a.ptr54), !dbg !30
  ret i64 %call55, !dbg !30

match.next46:                                     ; preds = %match.end19
  %tag.val57 = call i64 @Option.None(), !dbg !30
  %match.cmp58 = icmp eq i64 %tag41, %tag.val57, !dbg !30
  br i1 %match.cmp58, label %match.arm56, label %match.end42, !dbg !30

match.arm56:                                      ; preds = %match.next46
  br label %match.end42, !dbg !30
}

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @Option.Some()

define internal i64 @codegen_for_range(ptr %0, ptr %1, ptr %2) !dbg !32 {
entry:
  %ctx = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %ctx, align 8, !dbg !31
  %range = alloca ptr, align 8, !dbg !31
  store ptr %1, ptr %range, align 8, !dbg !31
  %body = alloca ptr, align 8, !dbg !31
  store ptr %2, ptr %body, align 8, !dbg !31
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !49
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !49
  %fn_val = alloca i64, align 8, !dbg !49
  store i64 %fget, ptr %fn_val, align 8, !dbg !49
    #dbg_declare(ptr %fn_val, !34, !DIExpression(), !50)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !51
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !51
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !51
  %b = alloca i64, align 8, !dbg !51
  store i64 %fget4, ptr %b, align 8, !dbg !51
    #dbg_declare(ptr %b, !35, !DIExpression(), !52)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !53
  %range6 = load i64, ptr %range, align 8, !dbg !53
  %xm.ptr7 = inttoptr i64 %range6 to ptr, !dbg !53
  %fget8 = call i64 @ForRange.__field_get_start(ptr %xm.ptr7), !dbg !53
  %call = call i64 @codegen_expr(i64 %ctx5, i64 %fget8), !dbg !53
  %start_val = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %start_val, align 8, !dbg !53
    #dbg_declare(ptr %start_val, !36, !DIExpression(), !54)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !55
  %range10 = load i64, ptr %range, align 8, !dbg !55
  %xm.ptr11 = inttoptr i64 %range10 to ptr, !dbg !55
  %fget12 = call i64 @ForRange.__field_get_end(ptr %xm.ptr11), !dbg !55
  %call13 = call i64 @codegen_expr(i64 %ctx9, i64 %fget12), !dbg !55
  %end_val = alloca i64, align 8, !dbg !55
  store i64 %call13, ptr %end_val, align 8, !dbg !55
    #dbg_declare(ptr %end_val, !37, !DIExpression(), !56)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !57
  %a.ptr = inttoptr i64 %ctx14 to ptr, !dbg !57
  %call15 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !57
  %range16 = load i64, ptr %range, align 8, !dbg !57
  %xm.ptr17 = inttoptr i64 %range16 to ptr, !dbg !57
  %fget18 = call i64 @ForRange.__field_get_name(ptr %xm.ptr17), !dbg !57
  %a.ptr19 = inttoptr i64 %fget18 to ptr, !dbg !57
  %call20 = call i64 @LLVMBuildAlloca(i64 %fget4, i64 %call15, ptr %a.ptr19), !dbg !57
  %i_alloca = alloca i64, align 8, !dbg !57
  store i64 %call20, ptr %i_alloca, align 8, !dbg !57
    #dbg_declare(ptr %i_alloca, !38, !DIExpression(), !58)
  %call21 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call, i64 %call20), !dbg !57
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !59
  %fget24 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr23), !dbg !59
  %call25 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget24, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !59
  %cond_bb = alloca i64, align 8, !dbg !59
  store i64 %call25, ptr %cond_bb, align 8, !dbg !59
    #dbg_declare(ptr %cond_bb, !39, !DIExpression(), !60)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !61
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !61
  %fget28 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr27), !dbg !61
  %call29 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget28, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !61
  %body_bb = alloca i64, align 8, !dbg !61
  store i64 %call29, ptr %body_bb, align 8, !dbg !61
    #dbg_declare(ptr %body_bb, !40, !DIExpression(), !62)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !63
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !63
  %fget32 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr31), !dbg !63
  %call33 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget32, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !63
  %inc_bb = alloca i64, align 8, !dbg !63
  store i64 %call33, ptr %inc_bb, align 8, !dbg !63
    #dbg_declare(ptr %inc_bb, !41, !DIExpression(), !64)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !65
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !65
  %fget36 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr35), !dbg !65
  %call37 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget36, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !65
  %end_bb = alloca i64, align 8, !dbg !65
  store i64 %call37, ptr %end_bb, align 8, !dbg !65
    #dbg_declare(ptr %end_bb, !42, !DIExpression(), !66)
  %call38 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call25), !dbg !65
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call25), !dbg !65
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !67
  %a.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !67
  %call41 = call i64 @codegen_target_ty_size(ptr %a.ptr40), !dbg !67
  %call42 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %call41, i64 %call20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !67
  %i_val = alloca i64, align 8, !dbg !67
  store i64 %call42, ptr %i_val, align 8, !dbg !67
    #dbg_declare(ptr %i_val, !43, !DIExpression(), !68)
  %call43 = call i64 @LLVMBuildICmp(i64 %fget4, i64 40, i64 %call42, i64 %call13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %cmp = alloca i64, align 8, !dbg !69
  store i64 %call43, ptr %cmp, align 8, !dbg !69
    #dbg_declare(ptr %cmp, !44, !DIExpression(), !70)
  %call44 = call i64 @LLVMBuildCondBr(i64 %fget4, i64 %call43, i64 %call29, i64 %call37), !dbg !69
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call29), !dbg !69
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !69
  %call46 = call i64 @CodegenCtx.push_scope(i64 %ctx45), !dbg !69
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !69
  %range48 = load i64, ptr %range, align 8, !dbg !69
  %xm.ptr49 = inttoptr i64 %range48 to ptr, !dbg !69
  %fget50 = call i64 @ForRange.__field_get_name(ptr %xm.ptr49), !dbg !69
  %call51 = call i64 @CodegenCtx.define_sym(i64 %ctx47, i64 %fget50, i64 %call20, i64 1), !dbg !69
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !71
  %body53 = load i64, ptr %body, align 8, !dbg !71
  %call54 = call i64 @codegen_block(i64 %ctx52, i64 %body53), !dbg !71
  %_body_val = alloca i64, align 8, !dbg !71
  store i64 %call54, ptr %_body_val, align 8, !dbg !71
    #dbg_declare(ptr %_body_val, !45, !DIExpression(), !72)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !71
  %call56 = call i64 @CodegenCtx.pop_scope(i64 %ctx55), !dbg !71
  %call57 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call33), !dbg !71
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call33), !dbg !71
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !73
  %a.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !73
  %call60 = call i64 @codegen_target_ty_size(ptr %a.ptr59), !dbg !73
  %call61 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %call60, i64 %call20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !73
  %i_curr = alloca i64, align 8, !dbg !73
  store i64 %call61, ptr %i_curr, align 8, !dbg !73
    #dbg_declare(ptr %i_curr, !46, !DIExpression(), !74)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !75
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !75
  %call64 = call i64 @codegen_target_ty_size(ptr %a.ptr63), !dbg !75
  %call65 = call i64 @LLVMConstInt(i64 %call64, i64 1, i64 0), !dbg !75
  %one = alloca i64, align 8, !dbg !75
  store i64 %call65, ptr %one, align 8, !dbg !75
    #dbg_declare(ptr %one, !47, !DIExpression(), !76)
  %call66 = call i64 @LLVMBuildAdd(i64 %fget4, i64 %call61, i64 %call65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !77
  %i_next = alloca i64, align 8, !dbg !77
  store i64 %call66, ptr %i_next, align 8, !dbg !77
    #dbg_declare(ptr %i_next, !48, !DIExpression(), !78)
  %call67 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call66, i64 %call20), !dbg !77
  %call68 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call25), !dbg !77
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call37), !dbg !77
  ret i64 0, !dbg !79
}

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @Option.None()

declare i64 @ForStmt.__field_get_cond(i64)

define internal i64 @codegen_for_cond(ptr %0, ptr %1, ptr %2) !dbg !80 {
entry:
  %ctx = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %ctx, align 8, !dbg !91
  %cond = alloca ptr, align 8, !dbg !91
  store ptr %1, ptr %cond, align 8, !dbg !91
  %body = alloca ptr, align 8, !dbg !91
  store ptr %2, ptr %body, align 8, !dbg !91
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !129
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !129
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !129
  %fn_val = alloca i64, align 8, !dbg !129
  store i64 %fget, ptr %fn_val, align 8, !dbg !129
    #dbg_declare(ptr %fn_val, !82, !DIExpression(), !130)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !131
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !131
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !131
  %b = alloca i64, align 8, !dbg !131
  store i64 %fget4, ptr %b, align 8, !dbg !131
    #dbg_declare(ptr %b, !83, !DIExpression(), !132)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !133
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !133
  %fget7 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr6), !dbg !133
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %fget7, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !133
  %cond_bb = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %cond_bb, align 8, !dbg !133
    #dbg_declare(ptr %cond_bb, !84, !DIExpression(), !134)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !135
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !135
  %fget10 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr9), !dbg !135
  %call11 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget10, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !135
  %body_bb = alloca i64, align 8, !dbg !135
  store i64 %call11, ptr %body_bb, align 8, !dbg !135
    #dbg_declare(ptr %body_bb, !85, !DIExpression(), !136)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !137
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !137
  %fget14 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr13), !dbg !137
  %call15 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget14, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !137
  %end_bb = alloca i64, align 8, !dbg !137
  store i64 %call15, ptr %end_bb, align 8, !dbg !137
    #dbg_declare(ptr %end_bb, !86, !DIExpression(), !138)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !137
  %call17 = call i64 @CodegenCtx.push_loop(i64 %ctx16, i64 %call15, i64 %call), !dbg !137
  %call18 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !137
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call), !dbg !137
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !139
  %cond20 = load ptr, ptr %cond, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %cond20 to i64, !dbg !139
  %call21 = call i64 @codegen_expr(i64 %ctx19, i64 %v.i64), !dbg !139
  %cond_raw = alloca i64, align 8, !dbg !139
  store i64 %call21, ptr %cond_raw, align 8, !dbg !139
    #dbg_declare(ptr %cond_raw, !87, !DIExpression(), !140)
  %eq = icmp eq i64 %call21, 0, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond22, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  %call23 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call15), !dbg !139
  br label %merge, !dbg !139

else:                                             ; preds = %entry
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !141
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !141
  %fget26 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr25), !dbg !141
  %call27 = call i64 @LLVMBuildTrunc(i64 %fget4, i64 %call21, i64 %fget26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !141
  %cond_val = alloca i64, align 8, !dbg !141
  store i64 %call27, ptr %cond_val, align 8, !dbg !141
    #dbg_declare(ptr %cond_val, !88, !DIExpression(), !142)
  %call28 = call i64 @LLVMBuildCondBr(i64 %fget4, i64 %call27, i64 %call11, i64 %call15), !dbg !141
  br label %merge, !dbg !141

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ %call28, %else ], !dbg !141
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call11), !dbg !141
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !141
  %call30 = call i64 @CodegenCtx.push_scope(i64 %ctx29), !dbg !141
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !143
  %body32 = load i64, ptr %body, align 8, !dbg !143
  %call33 = call i64 @codegen_block(i64 %ctx31, i64 %body32), !dbg !143
  %_body_val = alloca i64, align 8, !dbg !143
  store i64 %call33, ptr %_body_val, align 8, !dbg !143
    #dbg_declare(ptr %_body_val, !89, !DIExpression(), !144)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !143
  %call35 = call i64 @CodegenCtx.pop_scope(i64 %ctx34), !dbg !143
  %call36 = call i64 @LLVMGetInsertBlock(i64 %fget4), !dbg !145
  %cur_bb2 = alloca i64, align 8, !dbg !145
  store i64 %call36, ptr %cur_bb2, align 8, !dbg !145
    #dbg_declare(ptr %cur_bb2, !90, !DIExpression(), !146)
  %call37 = call i64 @LLVMGetBasicBlockTerminator(i64 %call36), !dbg !145
  %eq38 = icmp eq i64 %call37, 0, !dbg !145
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !145
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !145
  br i1 %cond40, label %then41, label %else42, !dbg !145

then41:                                           ; preds = %merge
  %call44 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !145
  br label %merge43, !dbg !145

else42:                                           ; preds = %merge
  br label %merge43, !dbg !145

merge43:                                          ; preds = %else42, %then41
  %ifval45 = phi i64 [ %call44, %then41 ], [ 0, %else42 ], !dbg !145
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !145
  %call47 = call i64 @CodegenCtx.pop_loop(i64 %ctx46), !dbg !145
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call15), !dbg !145
  ret i64 0, !dbg !147
}

declare i64 @ForStmt.__field_get_iter(i64)

define internal i64 @codegen_for_iter(ptr %0, ptr %1, ptr %2) !dbg !92 {
entry:
  %ctx = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %ctx, align 8, !dbg !79
  %iter = alloca ptr, align 8, !dbg !79
  store ptr %1, ptr %iter, align 8, !dbg !79
  %body = alloca ptr, align 8, !dbg !79
  store ptr %2, ptr %body, align 8, !dbg !79
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !148
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !148
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !148
  %fn_val = alloca i64, align 8, !dbg !148
  store i64 %fget, ptr %fn_val, align 8, !dbg !148
    #dbg_declare(ptr %fn_val, !94, !DIExpression(), !149)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !150
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !150
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !150
  %b = alloca i64, align 8, !dbg !150
  store i64 %fget4, ptr %b, align 8, !dbg !150
    #dbg_declare(ptr %b, !95, !DIExpression(), !151)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !152
  %iter6 = load i64, ptr %iter, align 8, !dbg !152
  %xm.ptr7 = inttoptr i64 %iter6 to ptr, !dbg !152
  %fget8 = call i64 @ForIter.__field_get_expr(ptr %xm.ptr7), !dbg !152
  %call = call i64 @codegen_expr(i64 %ctx5, i64 %fget8), !dbg !152
  %coll_val = alloca i64, align 8, !dbg !152
  store i64 %call, ptr %coll_val, align 8, !dbg !152
    #dbg_declare(ptr %coll_val, !96, !DIExpression(), !153)
  %coll_is_str = alloca i64, align 8, !dbg !154
  store i64 0, ptr %coll_is_str, align 8, !dbg !154
    #dbg_declare(ptr %coll_is_str, !97, !DIExpression(), !155)
  %iter9 = load i64, ptr %iter, align 8, !dbg !154
  %xm.ptr10 = inttoptr i64 %iter9 to ptr, !dbg !154
  %fget11 = call i64 @ForIter.__field_get_expr(ptr %xm.ptr10), !dbg !154
  %match.res = alloca i64, align 8, !dbg !154
  store i64 0, ptr %match.res, align 8, !dbg !154
  %is.null = icmp eq i64 %fget11, 0, !dbg !154
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !154

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget11 to ptr, !dbg !154
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !154
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !154
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !154
  br label %tag.done, !dbg !154

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget11, 255, !dbg !154
  br label %tag.done, !dbg !154

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !154
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !154
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !154
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !154
  %ctag = zext i8 %ctag.i8 to i64, !dbg !154
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !154
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !154

match.end:                                        ; preds = %match.arm25, %merge, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !156
  %len_fn_name = alloca ptr, align 8, !dbg !157
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %len_fn_name, align 8, !dbg !157
    #dbg_declare(ptr %len_fn_name, !99, !DIExpression(), !158)
  %coll_is_str26 = load i64, ptr %coll_is_str, align 8, !dbg !157
  %cond27 = trunc i64 %coll_is_str26 to i1, !dbg !157
  br i1 %cond27, label %then28, label %else29, !dbg !157

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget11 to ptr, !dbg !154
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !154
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !154
  store i64 1, ptr %coll_is_str, align 8, !dbg !159
  store i64 1, ptr %match.res, align 8, !dbg !159
  br label %match.end, !dbg !159

match.next:                                       ; preds = %tag.done
  %ctor.ptr13 = call ptr @Expr.Ident(), !dbg !159
  %ctag.ptr14 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !159
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !159
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !159
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !159
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !159

match.arm12:                                      ; preds = %match.next
  %subj.ptr219 = inttoptr i64 %fget11 to ptr, !dbg !159
  %pay.ptr20 = getelementptr inbounds nuw %Expr, ptr %subj.ptr219, i32 0, i32 1, !dbg !159
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !159
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !160
  %call23 = call i64 @IdentExpr.__field_get_name(i64 %payload21), !dbg !160
  %call24 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx22, i64 %call23), !dbg !160
  %t = alloca i64, align 8, !dbg !160
  store i64 %call24, ptr %t, align 8, !dbg !160
    #dbg_declare(ptr %t, !98, !DIExpression(), !161)
  %streq = call i64 @str_eq(i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !160
  %cond = trunc i64 %streq to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

match.next18:                                     ; preds = %match.next
  br label %match.arm25, !dbg !156

then:                                             ; preds = %match.arm12
  store i64 1, ptr %coll_is_str, align 8, !dbg !156
  br label %merge, !dbg !156

else:                                             ; preds = %match.arm12
  br label %merge, !dbg !156

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !156
  store i64 %ifval, ptr %match.res, align 8, !dbg !156
  br label %match.end, !dbg !156

match.arm25:                                      ; preds = %match.next18
  br label %match.end, !dbg !156

then28:                                           ; preds = %match.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %len_fn_name, align 8, !dbg !162
  br label %merge30, !dbg !162

else29:                                           ; preds = %match.end
  br label %merge30, !dbg !162

merge30:                                          ; preds = %else29, %then28
  %ifval31 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), %then28 ], [ 0, %else29 ], !dbg !162
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !163
  %len_fn_name33 = load ptr, ptr %len_fn_name, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %len_fn_name33 to i64, !dbg !163
  %call34 = call i64 @stmt_get_or_declare_fn(i64 %ctx32, i64 %v.i64, i64 1), !dbg !163
  %len_fn = alloca i64, align 8, !dbg !163
  store i64 %call34, ptr %len_fn, align 8, !dbg !163
    #dbg_declare(ptr %len_fn, !100, !DIExpression(), !164)
  %len_args = alloca i64, align 8, !dbg !165
  %call35 = call i64 @List.new(), !dbg !165
  store i64 %call35, ptr %len_args, align 8, !dbg !165
    #dbg_declare(ptr %len_args, !101, !DIExpression(), !166)
  %len_args36 = load i64, ptr %len_args, align 8, !dbg !165
  %call37 = call i64 @List.push(i64 %len_args36, i64 %call), !dbg !165
  %len_val = alloca i64, align 8, !dbg !167
  store i64 0, ptr %len_val, align 8, !dbg !167
    #dbg_declare(ptr %len_val, !102, !DIExpression(), !168)
  %coll_is_str38 = load i64, ptr %coll_is_str, align 8, !dbg !167
  %and.l = trunc i64 %coll_is_str38 to i1, !dbg !167
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !167

and.rhs:                                          ; preds = %merge30
  %call39 = call i64 @abi_is_typed(), !dbg !167
  %ne = icmp ne i64 %call39, 0, !dbg !167
  %ne.i64 = zext i1 %ne to i64, !dbg !167
  %and.r = trunc i64 %ne.i64 to i1, !dbg !167
  br label %and.merge, !dbg !167

and.merge:                                        ; preds = %and.rhs, %merge30
  %and = phi i64 [ 0, %merge30 ], [ %ne.i64, %and.rhs ], !dbg !167
  %cond40 = trunc i64 %and to i1, !dbg !167
  br i1 %cond40, label %then41, label %else42, !dbg !167

then41:                                           ; preds = %and.merge
  %len_ptypes = alloca i64, align 8, !dbg !169
  %call44 = call i64 @List.new(), !dbg !169
  store i64 %call44, ptr %len_ptypes, align 8, !dbg !169
    #dbg_declare(ptr %len_ptypes, !103, !DIExpression(), !170)
  %len_ptypes45 = load i64, ptr %len_ptypes, align 8, !dbg !169
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !169
  %fget48 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr47), !dbg !169
  %call49 = call i64 @List.push(i64 %len_ptypes45, i64 %fget48), !dbg !169
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !171
  %a.ptr = inttoptr i64 %ctx50 to ptr, !dbg !171
  %call51 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !171
  %len_ptypes52 = load i64, ptr %len_ptypes, align 8, !dbg !171
  %call53 = call i64 @vela_make_fn_type_typed(i64 %call51, i64 %len_ptypes52, i64 0), !dbg !171
  %typed_len_ty = alloca i64, align 8, !dbg !171
  store i64 %call53, ptr %typed_len_ty, align 8, !dbg !171
    #dbg_declare(ptr %typed_len_ty, !104, !DIExpression(), !172)
  %len_args54 = load i64, ptr %len_args, align 8, !dbg !173
  %call55 = call i64 @vela_build_call(i64 %fget4, i64 %call53, i64 %call34, i64 %len_args54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !173
  store i64 %call55, ptr %len_val, align 8, !dbg !173
  br label %merge43, !dbg !173

else42:                                           ; preds = %and.merge
  br label %merge43, !dbg !173

merge43:                                          ; preds = %else42, %then41
  %ifval56 = phi i64 [ %call55, %then41 ], [ 0, %else42 ], !dbg !173
  %len_val57 = load i64, ptr %len_val, align 8, !dbg !173
  %eq = icmp eq i64 %len_val57, 0, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %cond58 = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %cond58, label %then59, label %else60, !dbg !173

then59:                                           ; preds = %merge43
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !174
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !174
  %call64 = call i64 @codegen_target_ty_size(ptr %a.ptr63), !dbg !174
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !174
  %a.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !174
  %call67 = call i64 @codegen_target_ty_size(ptr %a.ptr66), !dbg !174
  %call68 = call i64 @vela_make_fn_type_i64(i64 %call64, i64 %call67, i64 1, i64 0), !dbg !174
  %len_ty = alloca i64, align 8, !dbg !174
  store i64 %call68, ptr %len_ty, align 8, !dbg !174
    #dbg_declare(ptr %len_ty, !105, !DIExpression(), !175)
  %len_args69 = load i64, ptr %len_args, align 8, !dbg !176
  %call70 = call i64 @vela_build_call(i64 %fget4, i64 %call68, i64 %call34, i64 %len_args69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !176
  store i64 %call70, ptr %len_val, align 8, !dbg !176
  br label %merge61, !dbg !176

else60:                                           ; preds = %merge43
  br label %merge61, !dbg !176

merge61:                                          ; preds = %else60, %then59
  %ifval71 = phi i64 [ %call70, %then59 ], [ 0, %else60 ], !dbg !176
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !177
  %a.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !177
  %call74 = call i64 @codegen_target_ty_size(ptr %a.ptr73), !dbg !177
  %call75 = call i64 @LLVMBuildAlloca(i64 %fget4, i64 %call74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !177
  %i_alloca = alloca i64, align 8, !dbg !177
  store i64 %call75, ptr %i_alloca, align 8, !dbg !177
    #dbg_declare(ptr %i_alloca, !106, !DIExpression(), !178)
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !179
  %a.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !179
  %call78 = call i64 @codegen_target_ty_size(ptr %a.ptr77), !dbg !179
  %iter79 = load i64, ptr %iter, align 8, !dbg !179
  %xm.ptr80 = inttoptr i64 %iter79 to ptr, !dbg !179
  %fget81 = call i64 @ForIter.__field_get_name(ptr %xm.ptr80), !dbg !179
  %a.ptr82 = inttoptr i64 %fget81 to ptr, !dbg !179
  %call83 = call i64 @LLVMBuildAlloca(i64 %fget4, i64 %call78, ptr %a.ptr82), !dbg !179
  %item_alloca = alloca i64, align 8, !dbg !179
  store i64 %call83, ptr %item_alloca, align 8, !dbg !179
    #dbg_declare(ptr %item_alloca, !107, !DIExpression(), !180)
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !181
  %a.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !181
  %call86 = call i64 @codegen_target_ty_size(ptr %a.ptr85), !dbg !181
  %call87 = call i64 @LLVMConstInt(i64 %call86, i64 0, i64 0), !dbg !181
  %zero = alloca i64, align 8, !dbg !181
  store i64 %call87, ptr %zero, align 8, !dbg !181
    #dbg_declare(ptr %zero, !108, !DIExpression(), !182)
  %call88 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call87, i64 %call75), !dbg !181
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !183
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !183
  %fget91 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr90), !dbg !183
  %call92 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget91, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !183
  %cond_bb = alloca i64, align 8, !dbg !183
  store i64 %call92, ptr %cond_bb, align 8, !dbg !183
    #dbg_declare(ptr %cond_bb, !109, !DIExpression(), !184)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !185
  %fget95 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr94), !dbg !185
  %call96 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget95, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %body_bb = alloca i64, align 8, !dbg !185
  store i64 %call96, ptr %body_bb, align 8, !dbg !185
    #dbg_declare(ptr %body_bb, !110, !DIExpression(), !186)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !187
  %fget99 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr98), !dbg !187
  %call100 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget99, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !187
  %inc_bb = alloca i64, align 8, !dbg !187
  store i64 %call100, ptr %inc_bb, align 8, !dbg !187
    #dbg_declare(ptr %inc_bb, !111, !DIExpression(), !188)
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !189
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !189
  %fget103 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr102), !dbg !189
  %call104 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget103, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !189
  %end_bb = alloca i64, align 8, !dbg !189
  store i64 %call104, ptr %end_bb, align 8, !dbg !189
    #dbg_declare(ptr %end_bb, !112, !DIExpression(), !190)
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !189
  %call106 = call i64 @CodegenCtx.push_loop(i64 %ctx105, i64 %call104, i64 %call100), !dbg !189
  %call107 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call92), !dbg !189
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call92), !dbg !189
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !191
  %a.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !191
  %call110 = call i64 @codegen_target_ty_size(ptr %a.ptr109), !dbg !191
  %call111 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %call110, i64 %call75, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !191
  %i_val = alloca i64, align 8, !dbg !191
  store i64 %call111, ptr %i_val, align 8, !dbg !191
    #dbg_declare(ptr %i_val, !113, !DIExpression(), !192)
  %len_val112 = load i64, ptr %len_val, align 8, !dbg !193
  %call113 = call i64 @LLVMBuildICmp(i64 %fget4, i64 40, i64 %call111, i64 %len_val112, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %cmp = alloca i64, align 8, !dbg !193
  store i64 %call113, ptr %cmp, align 8, !dbg !193
    #dbg_declare(ptr %cmp, !114, !DIExpression(), !194)
  %call114 = call i64 @LLVMBuildCondBr(i64 %fget4, i64 %call113, i64 %call96, i64 %call104), !dbg !193
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call96), !dbg !193
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !193
  %call116 = call i64 @CodegenCtx.push_scope(i64 %ctx115), !dbg !193
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !195
  %a.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !195
  %call119 = call i64 @codegen_target_ty_size(ptr %a.ptr118), !dbg !195
  %call120 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %call119, i64 %call75, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !195
  %i_cur = alloca i64, align 8, !dbg !195
  store i64 %call120, ptr %i_cur, align 8, !dbg !195
    #dbg_declare(ptr %i_cur, !115, !DIExpression(), !196)
  %idx_fn_name = alloca ptr, align 8, !dbg !197
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %idx_fn_name, align 8, !dbg !197
    #dbg_declare(ptr %idx_fn_name, !116, !DIExpression(), !198)
  %coll_is_str121 = load i64, ptr %coll_is_str, align 8, !dbg !197
  %cond122 = trunc i64 %coll_is_str121 to i1, !dbg !197
  br i1 %cond122, label %then123, label %else124, !dbg !197

then123:                                          ; preds = %merge61
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %idx_fn_name, align 8, !dbg !199
  br label %merge125, !dbg !199

else124:                                          ; preds = %merge61
  br label %merge125, !dbg !199

merge125:                                         ; preds = %else124, %then123
  %ifval126 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), %then123 ], [ 0, %else124 ], !dbg !199
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !200
  %idx_fn_name128 = load ptr, ptr %idx_fn_name, align 8, !dbg !200
  %v.i64129 = ptrtoint ptr %idx_fn_name128 to i64, !dbg !200
  %call130 = call i64 @stmt_get_or_declare_fn(i64 %ctx127, i64 %v.i64129, i64 2), !dbg !200
  %idx_fn = alloca i64, align 8, !dbg !200
  store i64 %call130, ptr %idx_fn, align 8, !dbg !200
    #dbg_declare(ptr %idx_fn, !117, !DIExpression(), !201)
  %idx_args = alloca i64, align 8, !dbg !202
  %call131 = call i64 @List.new(), !dbg !202
  store i64 %call131, ptr %idx_args, align 8, !dbg !202
    #dbg_declare(ptr %idx_args, !118, !DIExpression(), !203)
  %idx_args132 = load i64, ptr %idx_args, align 8, !dbg !202
  %call133 = call i64 @List.push(i64 %idx_args132, i64 %call), !dbg !202
  %idx_args134 = load i64, ptr %idx_args, align 8, !dbg !202
  %call135 = call i64 @List.push(i64 %idx_args134, i64 %call120), !dbg !202
  %elem_val = alloca i64, align 8, !dbg !204
  store i64 0, ptr %elem_val, align 8, !dbg !204
    #dbg_declare(ptr %elem_val, !119, !DIExpression(), !205)
  %coll_is_str136 = load i64, ptr %coll_is_str, align 8, !dbg !204
  %and.l137 = trunc i64 %coll_is_str136 to i1, !dbg !204
  br i1 %and.l137, label %and.rhs138, label %and.merge139, !dbg !204

and.rhs138:                                       ; preds = %merge125
  %call140 = call i64 @abi_is_typed(), !dbg !204
  %ne141 = icmp ne i64 %call140, 0, !dbg !204
  %ne.i64142 = zext i1 %ne141 to i64, !dbg !204
  %and.r143 = trunc i64 %ne.i64142 to i1, !dbg !204
  br label %and.merge139, !dbg !204

and.merge139:                                     ; preds = %and.rhs138, %merge125
  %and144 = phi i64 [ 0, %merge125 ], [ %ne.i64142, %and.rhs138 ], !dbg !204
  %cond145 = trunc i64 %and144 to i1, !dbg !204
  br i1 %cond145, label %then146, label %else147, !dbg !204

then146:                                          ; preds = %and.merge139
  %ba_ptypes = alloca i64, align 8, !dbg !206
  %call149 = call i64 @List.new(), !dbg !206
  store i64 %call149, ptr %ba_ptypes, align 8, !dbg !206
    #dbg_declare(ptr %ba_ptypes, !120, !DIExpression(), !207)
  %ba_ptypes150 = load i64, ptr %ba_ptypes, align 8, !dbg !206
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !206
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !206
  %fget153 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr152), !dbg !206
  %call154 = call i64 @List.push(i64 %ba_ptypes150, i64 %fget153), !dbg !206
  %ba_ptypes155 = load i64, ptr %ba_ptypes, align 8, !dbg !206
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !206
  %a.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !206
  %call158 = call i64 @codegen_target_ty_size(ptr %a.ptr157), !dbg !206
  %call159 = call i64 @List.push(i64 %ba_ptypes155, i64 %call158), !dbg !206
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !208
  %a.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !208
  %call162 = call i64 @codegen_target_ty_size(ptr %a.ptr161), !dbg !208
  %ba_ptypes163 = load i64, ptr %ba_ptypes, align 8, !dbg !208
  %call164 = call i64 @vela_make_fn_type_typed(i64 %call162, i64 %ba_ptypes163, i64 0), !dbg !208
  %typed_ba_ty = alloca i64, align 8, !dbg !208
  store i64 %call164, ptr %typed_ba_ty, align 8, !dbg !208
    #dbg_declare(ptr %typed_ba_ty, !121, !DIExpression(), !209)
  %idx_args165 = load i64, ptr %idx_args, align 8, !dbg !210
  %call166 = call i64 @vela_build_call(i64 %fget4, i64 %call164, i64 %call130, i64 %idx_args165, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !210
  store i64 %call166, ptr %elem_val, align 8, !dbg !210
  br label %merge148, !dbg !210

else147:                                          ; preds = %and.merge139
  br label %merge148, !dbg !210

merge148:                                         ; preds = %else147, %then146
  %ifval167 = phi i64 [ %call166, %then146 ], [ 0, %else147 ], !dbg !210
  %elem_val168 = load i64, ptr %elem_val, align 8, !dbg !210
  %eq169 = icmp eq i64 %elem_val168, 0, !dbg !210
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !210
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !210
  br i1 %cond171, label %then172, label %else173, !dbg !210

then172:                                          ; preds = %merge148
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !211
  %a.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !211
  %call177 = call i64 @codegen_target_ty_size(ptr %a.ptr176), !dbg !211
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !211
  %a.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !211
  %call180 = call i64 @codegen_target_ty_size(ptr %a.ptr179), !dbg !211
  %call181 = call i64 @vela_make_fn_type_i64(i64 %call177, i64 %call180, i64 2, i64 0), !dbg !211
  %idx_ty = alloca i64, align 8, !dbg !211
  store i64 %call181, ptr %idx_ty, align 8, !dbg !211
    #dbg_declare(ptr %idx_ty, !122, !DIExpression(), !212)
  %idx_args182 = load i64, ptr %idx_args, align 8, !dbg !213
  %call183 = call i64 @vela_build_call(i64 %fget4, i64 %call181, i64 %call130, i64 %idx_args182, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !213
  store i64 %call183, ptr %elem_val, align 8, !dbg !213
  br label %merge174, !dbg !213

else173:                                          ; preds = %merge148
  br label %merge174, !dbg !213

merge174:                                         ; preds = %else173, %then172
  %ifval184 = phi i64 [ %call183, %then172 ], [ 0, %else173 ], !dbg !213
  %elem_val185 = load i64, ptr %elem_val, align 8, !dbg !213
  %call186 = call i64 @LLVMBuildStore(i64 %fget4, i64 %elem_val185, i64 %call83), !dbg !213
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !214
  %iter188 = load i64, ptr %iter, align 8, !dbg !214
  %xm.ptr189 = inttoptr i64 %iter188 to ptr, !dbg !214
  %fget190 = call i64 @ForIter.__field_get_expr(ptr %xm.ptr189), !dbg !214
  %a.ptr191 = inttoptr i64 %ctx187 to ptr, !dbg !214
  %a.ptr192 = inttoptr i64 %fget190 to ptr, !dbg !214
  %call193 = call ptr @infer_iter_elem_type(ptr %a.ptr191, ptr %a.ptr192), !dbg !214
  %r.nat = ptrtoint ptr %call193 to i64, !dbg !214
  %elem_ty_name = alloca i64, align 8, !dbg !214
  store i64 %r.nat, ptr %elem_ty_name, align 8, !dbg !214
    #dbg_declare(ptr %elem_ty_name, !123, !DIExpression(), !215)
  %a.ptr194 = inttoptr i64 %r.nat to ptr, !dbg !214
  %call195 = call i1 @__expr_str_eq(ptr %a.ptr194, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %p.nat = zext i1 %call195 to i64, !dbg !214
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !214
  %not = zext i1 %not.cmp to i64, !dbg !214
  %cond196 = trunc i64 %not to i1, !dbg !214
  br i1 %cond196, label %then197, label %else198, !dbg !214

then197:                                          ; preds = %merge174
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !214
  %iter201 = load i64, ptr %iter, align 8, !dbg !214
  %xm.ptr202 = inttoptr i64 %iter201 to ptr, !dbg !214
  %fget203 = call i64 @ForIter.__field_get_name(ptr %xm.ptr202), !dbg !214
  %call204 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx200, i64 %fget203, i64 %call83, i64 1, i64 %r.nat), !dbg !214
  br label %merge199, !dbg !214

else198:                                          ; preds = %merge174
  %ctx205 = load i64, ptr %ctx, align 8, !dbg !214
  %iter206 = load i64, ptr %iter, align 8, !dbg !214
  %xm.ptr207 = inttoptr i64 %iter206 to ptr, !dbg !214
  %fget208 = call i64 @ForIter.__field_get_name(ptr %xm.ptr207), !dbg !214
  %call209 = call i64 @CodegenCtx.define_sym(i64 %ctx205, i64 %fget208, i64 %call83, i64 1), !dbg !214
  br label %merge199, !dbg !214

merge199:                                         ; preds = %else198, %then197
  %ifval210 = phi i64 [ %call204, %then197 ], [ %call209, %else198 ], !dbg !214
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !216
  %body212 = load i64, ptr %body, align 8, !dbg !216
  %call213 = call i64 @codegen_block(i64 %ctx211, i64 %body212), !dbg !216
  %_body_val = alloca i64, align 8, !dbg !216
  store i64 %call213, ptr %_body_val, align 8, !dbg !216
    #dbg_declare(ptr %_body_val, !124, !DIExpression(), !217)
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !216
  %call215 = call i64 @CodegenCtx.pop_scope(i64 %ctx214), !dbg !216
  %call216 = call i64 @LLVMGetInsertBlock(i64 %fget4), !dbg !218
  %cur_bb = alloca i64, align 8, !dbg !218
  store i64 %call216, ptr %cur_bb, align 8, !dbg !218
    #dbg_declare(ptr %cur_bb, !125, !DIExpression(), !219)
  %call217 = call i64 @LLVMGetBasicBlockTerminator(i64 %call216), !dbg !218
  %eq218 = icmp eq i64 %call217, 0, !dbg !218
  %eq.i64219 = zext i1 %eq218 to i64, !dbg !218
  %cond220 = trunc i64 %eq.i64219 to i1, !dbg !218
  br i1 %cond220, label %then221, label %else222, !dbg !218

then221:                                          ; preds = %merge199
  %call224 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call100), !dbg !218
  br label %merge223, !dbg !218

else222:                                          ; preds = %merge199
  br label %merge223, !dbg !218

merge223:                                         ; preds = %else222, %then221
  %ifval225 = phi i64 [ %call224, %then221 ], [ 0, %else222 ], !dbg !218
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call100), !dbg !218
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !220
  %a.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !220
  %call228 = call i64 @codegen_target_ty_size(ptr %a.ptr227), !dbg !220
  %call229 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %call228, i64 %call75, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !220
  %i_inc = alloca i64, align 8, !dbg !220
  store i64 %call229, ptr %i_inc, align 8, !dbg !220
    #dbg_declare(ptr %i_inc, !126, !DIExpression(), !221)
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !222
  %a.ptr231 = inttoptr i64 %ctx230 to ptr, !dbg !222
  %call232 = call i64 @codegen_target_ty_size(ptr %a.ptr231), !dbg !222
  %call233 = call i64 @LLVMConstInt(i64 %call232, i64 1, i64 0), !dbg !222
  %one = alloca i64, align 8, !dbg !222
  store i64 %call233, ptr %one, align 8, !dbg !222
    #dbg_declare(ptr %one, !127, !DIExpression(), !223)
  %call234 = call i64 @LLVMBuildAdd(i64 %fget4, i64 %call229, i64 %call233, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !224
  %i_next = alloca i64, align 8, !dbg !224
  store i64 %call234, ptr %i_next, align 8, !dbg !224
    #dbg_declare(ptr %i_next, !128, !DIExpression(), !225)
  %call235 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call234, i64 %call75), !dbg !224
  %call236 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call92), !dbg !224
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call104), !dbg !224
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !224
  %call238 = call i64 @CodegenCtx.pop_loop(i64 %ctx237), !dbg !224
  ret i64 0, !dbg !91
}

define internal i64 @codegen_for_cond_infinite(ptr %0, ptr %1) !dbg !226 {
entry:
  %ctx = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %ctx, align 8, !dbg !147
  %body = alloca ptr, align 8, !dbg !147
  store ptr %1, ptr %body, align 8, !dbg !147
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !234
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !234
  %fn_val = alloca i64, align 8, !dbg !234
  store i64 %fget, ptr %fn_val, align 8, !dbg !234
    #dbg_declare(ptr %fn_val, !228, !DIExpression(), !235)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !236
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !236
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !236
  %b = alloca i64, align 8, !dbg !236
  store i64 %fget4, ptr %b, align 8, !dbg !236
    #dbg_declare(ptr %b, !229, !DIExpression(), !237)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !238
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !238
  %fget7 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr6), !dbg !238
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %fget7, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !238
  %body_bb = alloca i64, align 8, !dbg !238
  store i64 %call, ptr %body_bb, align 8, !dbg !238
    #dbg_declare(ptr %body_bb, !230, !DIExpression(), !239)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !240
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !240
  %fget10 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr9), !dbg !240
  %call11 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget10, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !240
  %end_bb = alloca i64, align 8, !dbg !240
  store i64 %call11, ptr %end_bb, align 8, !dbg !240
    #dbg_declare(ptr %end_bb, !231, !DIExpression(), !241)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !240
  %call13 = call i64 @CodegenCtx.push_loop(i64 %ctx12, i64 %call11, i64 %call), !dbg !240
  %call14 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !240
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call), !dbg !240
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !240
  %call16 = call i64 @CodegenCtx.push_scope(i64 %ctx15), !dbg !240
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !242
  %body18 = load i64, ptr %body, align 8, !dbg !242
  %call19 = call i64 @codegen_block(i64 %ctx17, i64 %body18), !dbg !242
  %_val = alloca i64, align 8, !dbg !242
  store i64 %call19, ptr %_val, align 8, !dbg !242
    #dbg_declare(ptr %_val, !232, !DIExpression(), !243)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !242
  %call21 = call i64 @CodegenCtx.pop_scope(i64 %ctx20), !dbg !242
  %call22 = call i64 @LLVMGetInsertBlock(i64 %fget4), !dbg !244
  %cur_bb = alloca i64, align 8, !dbg !244
  store i64 %call22, ptr %cur_bb, align 8, !dbg !244
    #dbg_declare(ptr %cur_bb, !233, !DIExpression(), !245)
  %call23 = call i64 @LLVMGetBasicBlockTerminator(i64 %call22), !dbg !244
  %eq = icmp eq i64 %call23, 0, !dbg !244
  %eq.i64 = zext i1 %eq to i64, !dbg !244
  %cond = trunc i64 %eq.i64 to i1, !dbg !244
  br i1 %cond, label %then, label %else, !dbg !244

then:                                             ; preds = %entry
  %call24 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !244
  br label %merge, !dbg !244

else:                                             ; preds = %entry
  br label %merge, !dbg !244

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ], !dbg !244
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !244
  %call26 = call i64 @CodegenCtx.pop_loop(i64 %ctx25), !dbg !244
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call11), !dbg !244
  ret i64 0, !dbg !246
}

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @ForRange.__field_get_name(i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @CodegenCtx.define_sym(i64, i64, i64, i64)

declare i64 @codegen_block(i64, i64)

declare i64 @CodegenCtx.pop_scope(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare ptr @Expr.StringLit(i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @stmt_get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @ForIter.__field_get_name(i64)

declare i64 @CodegenCtx.push_loop(i64, i64, i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.pop_loop(i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

define i64 @codegen_break(ptr %0) !dbg !247 {
entry:
  %ctx = alloca ptr, align 8, !dbg !246
  store ptr %0, ptr %ctx, align 8, !dbg !246
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !251
  %call = call i64 @CodegenCtx.loop_break_bb(i64 %ctx1), !dbg !251
  %bb = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %bb, align 8, !dbg !251
    #dbg_declare(ptr %bb, !249, !DIExpression(), !252)
  %ne = icmp ne i64 %call, 0, !dbg !251
  %ne.i64 = zext i1 %ne to i64, !dbg !251
  %cond = trunc i64 %ne.i64 to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !251
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !251
  %call3 = call i64 @LLVMBuildBr(i64 %fget, i64 %call), !dbg !251
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !253
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !253
  %fget6 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr5), !dbg !253
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !253
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !253
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !253
  %call10 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !253
  %dead_bb = alloca i64, align 8, !dbg !253
  store i64 %call10, ptr %dead_bb, align 8, !dbg !253
    #dbg_declare(ptr %dead_bb, !250, !DIExpression(), !254)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !253
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !253
  %fget13 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr12), !dbg !253
  call void @LLVMPositionBuilderAtEnd(i64 %fget13, i64 %call10), !dbg !253
  br label %merge, !dbg !253

else:                                             ; preds = %entry
  br label %merge, !dbg !253

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !253
  ret i64 0, !dbg !255
}

declare i64 @CodegenCtx.loop_break_bb(i64)

define i64 @codegen_continue(ptr %0) !dbg !256 {
entry:
  %ctx = alloca ptr, align 8, !dbg !255
  store ptr %0, ptr %ctx, align 8, !dbg !255
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !260
  %call = call i64 @CodegenCtx.loop_cont_bb(i64 %ctx1), !dbg !260
  %bb = alloca i64, align 8, !dbg !260
  store i64 %call, ptr %bb, align 8, !dbg !260
    #dbg_declare(ptr %bb, !258, !DIExpression(), !261)
  %ne = icmp ne i64 %call, 0, !dbg !260
  %ne.i64 = zext i1 %ne to i64, !dbg !260
  %cond = trunc i64 %ne.i64 to i1, !dbg !260
  br i1 %cond, label %then, label %else, !dbg !260

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !260
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !260
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !260
  %call3 = call i64 @LLVMBuildBr(i64 %fget, i64 %call), !dbg !260
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !262
  %fget6 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr5), !dbg !262
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !262
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !262
  %call10 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !262
  %dead_bb = alloca i64, align 8, !dbg !262
  store i64 %call10, ptr %dead_bb, align 8, !dbg !262
    #dbg_declare(ptr %dead_bb, !259, !DIExpression(), !263)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !262
  %fget13 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr12), !dbg !262
  call void @LLVMPositionBuilderAtEnd(i64 %fget13, i64 %call10), !dbg !262
  br label %merge, !dbg !262

else:                                             ; preds = %entry
  br label %merge, !dbg !262

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !262
  ret i64 0, !dbg !264
}

declare i64 @CodegenCtx.loop_cont_bb(i64)

define i64 @codegen_defer_call(ptr %0, ptr %1, i1 %2) !dbg !265 {
entry:
  %ctx = alloca ptr, align 8, !dbg !264
  store ptr %0, ptr %ctx, align 8, !dbg !264
  %expr = alloca ptr, align 8, !dbg !264
  store ptr %1, ptr %expr, align 8, !dbg !264
  %is_err = alloca i64, align 8, !dbg !264
  %p.nat = zext i1 %2 to i64, !dbg !264
  store i64 %p.nat, ptr %is_err, align 8, !dbg !264
  %expr1 = load ptr, ptr %expr, align 8, !dbg !264
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !264
  %match.res = alloca i64, align 8, !dbg !264
  store i64 0, ptr %match.res, align 8, !dbg !264
  %is.null = icmp eq i64 %v.i64, 0, !dbg !264
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !264

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !264
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !264
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !264
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !264
  br label %tag.done, !dbg !264

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !264
  br label %tag.done, !dbg !264

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !264
  %ctor.ptr = call ptr @Expr.Call(), !dbg !264
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !264
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !264
  %ctag = zext i8 %ctag.i8 to i64, !dbg !264
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !264
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !264

match.end:                                        ; preds = %match.arm5
  %match.val = load i64, ptr %match.res, align 8, !dbg !266
  ret i64 0, !dbg !267

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !264
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !264
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !264
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !266
  %is_err3 = load i64, ptr %is_err, align 8, !dbg !266
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !266
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !266
  %a.i1 = trunc i64 %is_err3 to i1, !dbg !266
  %call = call i64 @register_defer(ptr %a.ptr, ptr %a.ptr4, i1 %a.i1), !dbg !266
  ret i64 %call, !dbg !266

match.next:                                       ; preds = %tag.done
  br label %match.arm5, !dbg !266

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !266
}

define i64 @register_defer(ptr %0, ptr %1, i1 %2) !dbg !268 {
entry:
  %ctx = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %ctx, align 8, !dbg !267
  %c = alloca ptr, align 8, !dbg !267
  store ptr %1, ptr %c, align 8, !dbg !267
  %is_err = alloca i64, align 8, !dbg !267
  %p.nat = zext i1 %2 to i64, !dbg !267
  store i64 %p.nat, ptr %is_err, align 8, !dbg !267
  %fn_val = alloca i64, align 8, !dbg !282
  store i64 0, ptr %fn_val, align 8, !dbg !282
    #dbg_declare(ptr %fn_val, !270, !DIExpression(), !283)
  %arg_al = alloca i64, align 8, !dbg !284
  store i64 0, ptr %arg_al, align 8, !dbg !284
    #dbg_declare(ptr %arg_al, !271, !DIExpression(), !285)
  %n_args = alloca i64, align 8, !dbg !286
  store i64 0, ptr %n_args, align 8, !dbg !286
    #dbg_declare(ptr %n_args, !272, !DIExpression(), !287)
  %c1 = load i64, ptr %c, align 8, !dbg !286
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !286
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !286
  %match.res = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res, align 8, !dbg !286
  %is.null = icmp eq i64 %fget, 0, !dbg !286
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !286

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !286
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !286
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !286
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !286
  br label %tag.done, !dbg !286

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !286
  br label %tag.done, !dbg !286

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !286
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !286
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !286
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !286
  %ctag = zext i8 %ctag.i8 to i64, !dbg !286
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !286
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !286

match.end:                                        ; preds = %match.end33, %merge
  %match.val109 = load i64, ptr %match.res, align 8, !dbg !288
  %fn_val110 = load i64, ptr %fn_val, align 8, !dbg !288
  %eq = icmp eq i64 %fn_val110, 0, !dbg !288
  %eq.i64 = zext i1 %eq to i64, !dbg !288
  %cond111 = trunc i64 %eq.i64 to i1, !dbg !288
  br i1 %cond111, label %then112, label %else113, !dbg !288

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !286
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !286
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !286
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !289
  %name = alloca i64, align 8, !dbg !289
  store i64 %call, ptr %name, align 8, !dbg !289
    #dbg_declare(ptr %name, !273, !DIExpression(), !290)
  %c2 = load i64, ptr %c, align 8, !dbg !291
  %xm.ptr3 = inttoptr i64 %c2 to ptr, !dbg !291
  %fget4 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr3), !dbg !291
  %call5 = call i64 @List.len(i64 %fget4), !dbg !291
  store i64 %call5, ptr %n_args, align 8, !dbg !291
  %n_args6 = load i64, ptr %n_args, align 8, !dbg !291
  %gt = icmp sgt i64 %n_args6, 1, !dbg !291
  %gt.i64 = zext i1 %gt to i64, !dbg !291
  %cond = trunc i64 %gt.i64 to i1, !dbg !291
  br i1 %cond, label %then, label %else, !dbg !291

match.next:                                       ; preds = %tag.done
  %ctor.ptr11 = call ptr @Expr.Field(), !dbg !292
  %ctag.ptr12 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr11, i32 0, i32 0, !dbg !292
  %ctag.i813 = load i8, ptr %ctag.ptr12, align 1, !dbg !292
  %ctag14 = zext i8 %ctag.i813 to i64, !dbg !292
  %match.cmp15 = icmp eq i64 %tag, %ctag14, !dbg !292
  br i1 %match.cmp15, label %match.arm10, label %match.next16, !dbg !292

then:                                             ; preds = %match.arm
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !291
  ret i64 0, !dbg !293

else:                                             ; preds = %match.arm
  br label %merge, !dbg !293

merge:                                            ; preds = %else
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !292
  %n_args8 = load i64, ptr %n_args, align 8, !dbg !292
  %call9 = call i64 @stmt_get_or_declare_fn(i64 %ctx7, i64 %call, i64 %n_args8), !dbg !292
  store i64 %call9, ptr %fn_val, align 8, !dbg !292
  store i64 %call9, ptr %match.res, align 8, !dbg !292
  br label %match.end, !dbg !292

match.arm10:                                      ; preds = %match.next
  %subj.ptr217 = inttoptr i64 %fget to ptr, !dbg !292
  %pay.ptr18 = getelementptr inbounds nuw %Expr, ptr %subj.ptr217, i32 0, i32 1, !dbg !292
  %payload19 = load i64, ptr %pay.ptr18, align 8, !dbg !292
  %call20 = call i64 @FieldExpr.__field_get_field(i64 %payload19), !dbg !294
  %field = alloca i64, align 8, !dbg !294
  store i64 %call20, ptr %field, align 8, !dbg !294
    #dbg_declare(ptr %field, !274, !DIExpression(), !295)
  %call21 = call i64 @FieldExpr.__field_get_x(i64 %payload19), !dbg !296
  %rx = alloca i64, align 8, !dbg !296
  store i64 %call21, ptr %rx, align 8, !dbg !296
    #dbg_declare(ptr %rx, !275, !DIExpression(), !297)
  %match.res22 = alloca i64, align 8, !dbg !296
  store i64 0, ptr %match.res22, align 8, !dbg !296
  %is.null23 = icmp eq i64 %call21, 0, !dbg !296
  br i1 %is.null23, label %tag.null25, label %tag.gep24, !dbg !296

match.next16:                                     ; preds = %match.next
  br label %match.arm108, !dbg !298

tag.gep24:                                        ; preds = %match.arm10
  %subj.ptr27 = inttoptr i64 %call21 to ptr, !dbg !296
  %tag.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr27, i32 0, i32 0, !dbg !296
  %tag.i829 = load i8, ptr %tag.ptr28, align 1, !dbg !296
  %tag.ext30 = zext i8 %tag.i829 to i64, !dbg !296
  br label %tag.done26, !dbg !296

tag.null25:                                       ; preds = %match.arm10
  %tag.mask31 = and i64 %call21, 255, !dbg !296
  br label %tag.done26, !dbg !296

tag.done26:                                       ; preds = %tag.null25, %tag.gep24
  %tag32 = phi i64 [ %tag.ext30, %tag.gep24 ], [ %tag.mask31, %tag.null25 ], !dbg !296
  %ctor.ptr35 = call ptr @Expr.Ident(), !dbg !296
  %ctag.ptr36 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !296
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !296
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !296
  %match.cmp39 = icmp eq i64 %tag32, %ctag38, !dbg !296
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !296

match.end33:                                      ; preds = %merge103
  %match.val = load i64, ptr %match.res22, align 8, !dbg !298
  store i64 %match.val, ptr %match.res, align 8, !dbg !298
  br label %match.end, !dbg !298

match.arm34:                                      ; preds = %tag.done26
  %subj.ptr241 = inttoptr i64 %call21 to ptr, !dbg !296
  %pay.ptr42 = getelementptr inbounds nuw %Expr, ptr %subj.ptr241, i32 0, i32 1, !dbg !296
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !296
  %call44 = call i64 @IdentExpr.__field_get_name(i64 %payload43), !dbg !299
  %rn = alloca i64, align 8, !dbg !299
  store i64 %call44, ptr %rn, align 8, !dbg !299
    #dbg_declare(ptr %rn, !276, !DIExpression(), !300)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !301
  %call46 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx45, i64 %call44), !dbg !301
  %st = alloca i64, align 8, !dbg !301
  store i64 %call46, ptr %st, align 8, !dbg !301
    #dbg_declare(ptr %st, !277, !DIExpression(), !302)
  %streq = call i64 @str_eq(i64 %call46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !301
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !301
  %strne = zext i1 %strne.cmp to i64, !dbg !301
  %cond47 = trunc i64 %strne to i1, !dbg !301
  br i1 %cond47, label %then48, label %else49, !dbg !301

match.next40:                                     ; preds = %tag.done26
  br label %match.arm107, !dbg !303

then48:                                           ; preds = %match.arm34
  %c51 = load i64, ptr %c, align 8, !dbg !301
  %xm.ptr52 = inttoptr i64 %c51 to ptr, !dbg !301
  %fget53 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr52), !dbg !301
  %call54 = call i64 @List.len(i64 %fget53), !dbg !301
  %gt55 = icmp sgt i64 %call54, 0, !dbg !301
  %gt.i6456 = zext i1 %gt55 to i64, !dbg !301
  %cond57 = trunc i64 %gt.i6456 to i1, !dbg !301
  br i1 %cond57, label %then58, label %else59, !dbg !301

else49:                                           ; preds = %match.arm34
  br label %merge50, !dbg !304

merge50:                                          ; preds = %else49
  %a.ptr89 = inttoptr i64 %call44 to ptr, !dbg !305
  %a.ptr90 = inttoptr i64 %call20 to ptr, !dbg !305
  %call91 = call ptr @vela_str_concat3(ptr %a.ptr89, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), ptr %a.ptr90), !dbg !305
  %r.nat92 = ptrtoint ptr %call91 to i64, !dbg !305
  %qn = alloca i64, align 8, !dbg !305
  store i64 %r.nat92, ptr %qn, align 8, !dbg !305
    #dbg_declare(ptr %qn, !280, !DIExpression(), !306)
  %c93 = load i64, ptr %c, align 8, !dbg !307
  %xm.ptr94 = inttoptr i64 %c93 to ptr, !dbg !307
  %fget95 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr94), !dbg !307
  %call96 = call i64 @List.len(i64 %fget95), !dbg !307
  store i64 %call96, ptr %n_args, align 8, !dbg !307
  %n_args97 = load i64, ptr %n_args, align 8, !dbg !307
  %gt98 = icmp sgt i64 %n_args97, 1, !dbg !307
  %gt.i6499 = zext i1 %gt98 to i64, !dbg !307
  %cond100 = trunc i64 %gt.i6499 to i1, !dbg !307
  br i1 %cond100, label %then101, label %else102, !dbg !307

then58:                                           ; preds = %then48
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !301
  ret i64 0, !dbg !308

else59:                                           ; preds = %then48
  br label %merge60, !dbg !308

merge60:                                          ; preds = %else59
  %a.ptr = inttoptr i64 %call46 to ptr, !dbg !309
  %a.ptr61 = inttoptr i64 %call20 to ptr, !dbg !309
  %call62 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr %a.ptr61), !dbg !309
  %r.nat = ptrtoint ptr %call62 to i64, !dbg !309
  %mn = alloca i64, align 8, !dbg !309
  store i64 %r.nat, ptr %mn, align 8, !dbg !309
    #dbg_declare(ptr %mn, !278, !DIExpression(), !310)
  %c63 = load i64, ptr %c, align 8, !dbg !311
  %xm.ptr64 = inttoptr i64 %c63 to ptr, !dbg !311
  %fget65 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr64), !dbg !311
  %call66 = call i64 @List.len(i64 %fget65), !dbg !311
  %add = add i64 %call66, 1, !dbg !311
  store i64 %add, ptr %n_args, align 8, !dbg !311
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !312
  %n_args68 = load i64, ptr %n_args, align 8, !dbg !312
  %call69 = call i64 @stmt_get_or_declare_fn(i64 %ctx67, i64 %r.nat, i64 %n_args68), !dbg !312
  store i64 %call69, ptr %fn_val, align 8, !dbg !312
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !313
  %call71 = call i64 @codegen_expr(i64 %ctx70, i64 %call21), !dbg !313
  %rv = alloca i64, align 8, !dbg !313
  store i64 %call71, ptr %rv, align 8, !dbg !313
    #dbg_declare(ptr %rv, !279, !DIExpression(), !314)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !315
  %fget74 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr73), !dbg !315
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !315
  %a.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !315
  %call77 = call i64 @codegen_target_ty_size(ptr %a.ptr76), !dbg !315
  %call78 = call i64 @LLVMBuildAlloca(i64 %fget74, i64 %call77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !315
  store i64 %call78, ptr %arg_al, align 8, !dbg !315
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !315
  %fget81 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr80), !dbg !315
  %arg_al82 = load i64, ptr %arg_al, align 8, !dbg !315
  %call83 = call i64 @LLVMBuildStore(i64 %fget81, i64 %call71, i64 %arg_al82), !dbg !315
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !315
  %fn_val85 = load i64, ptr %fn_val, align 8, !dbg !315
  %arg_al86 = load i64, ptr %arg_al, align 8, !dbg !315
  %is_err87 = load i64, ptr %is_err, align 8, !dbg !315
  %call88 = call i64 @CodegenCtx.push_defer(i64 %ctx84, i64 %fn_val85, i64 %arg_al86, i64 1, i64 %is_err87), !dbg !315
  ret i64 0, !dbg !304

then101:                                          ; preds = %merge50
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !307
  ret i64 0, !dbg !316

else102:                                          ; preds = %merge50
  br label %merge103, !dbg !316

merge103:                                         ; preds = %else102
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !303
  %n_args105 = load i64, ptr %n_args, align 8, !dbg !303
  %call106 = call i64 @stmt_get_or_declare_fn(i64 %ctx104, i64 %r.nat92, i64 %n_args105), !dbg !303
  store i64 %call106, ptr %fn_val, align 8, !dbg !303
  store i64 %call106, ptr %match.res22, align 8, !dbg !303
  br label %match.end33, !dbg !303

match.arm107:                                     ; preds = %match.next40
  ret i64 0, !dbg !298

match.arm108:                                     ; preds = %match.next16
  ret i64 0, !dbg !288

then112:                                          ; preds = %match.end
  ret i64 0, !dbg !317

else113:                                          ; preds = %match.end
  br label %merge114, !dbg !317

merge114:                                         ; preds = %else113
  %n_args115 = load i64, ptr %n_args, align 8, !dbg !317
  %gt116 = icmp sgt i64 %n_args115, 0, !dbg !317
  %gt.i64117 = zext i1 %gt116 to i64, !dbg !317
  %and.l = trunc i64 %gt.i64117 to i1, !dbg !317
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !317

and.rhs:                                          ; preds = %merge114
  %c118 = load i64, ptr %c, align 8, !dbg !317
  %xm.ptr119 = inttoptr i64 %c118 to ptr, !dbg !317
  %fget120 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr119), !dbg !317
  %call121 = call i64 @List.len(i64 %fget120), !dbg !317
  %gt122 = icmp sgt i64 %call121, 0, !dbg !317
  %gt.i64123 = zext i1 %gt122 to i64, !dbg !317
  %and.r = trunc i64 %gt.i64123 to i1, !dbg !317
  br label %and.merge, !dbg !317

and.merge:                                        ; preds = %and.rhs, %merge114
  %and = phi i64 [ 0, %merge114 ], [ %gt.i64123, %and.rhs ], !dbg !317
  %cond124 = trunc i64 %and to i1, !dbg !317
  br i1 %cond124, label %then125, label %else126, !dbg !317

then125:                                          ; preds = %and.merge
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !318
  %c129 = load i64, ptr %c, align 8, !dbg !318
  %xm.ptr130 = inttoptr i64 %c129 to ptr, !dbg !318
  %fget131 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr130), !dbg !318
  %idx = call i64 @List.__index(i64 %fget131, i64 0), !dbg !318
  %call132 = call i64 @codegen_expr(i64 %ctx128, i64 %idx), !dbg !318
  %av = alloca i64, align 8, !dbg !318
  store i64 %call132, ptr %av, align 8, !dbg !318
    #dbg_declare(ptr %av, !281, !DIExpression(), !319)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !320
  %xm.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !320
  %fget135 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr134), !dbg !320
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !320
  %a.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !320
  %call138 = call i64 @codegen_target_ty_size(ptr %a.ptr137), !dbg !320
  %call139 = call i64 @LLVMBuildAlloca(i64 %fget135, i64 %call138, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !320
  store i64 %call139, ptr %arg_al, align 8, !dbg !320
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !320
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !320
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !320
  %arg_al143 = load i64, ptr %arg_al, align 8, !dbg !320
  %call144 = call i64 @LLVMBuildStore(i64 %fget142, i64 %call132, i64 %arg_al143), !dbg !320
  br label %merge127, !dbg !320

else126:                                          ; preds = %and.merge
  br label %merge127, !dbg !320

merge127:                                         ; preds = %else126, %then125
  %ifval = phi i64 [ %call144, %then125 ], [ 0, %else126 ], !dbg !320
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !320
  %fn_val146 = load i64, ptr %fn_val, align 8, !dbg !320
  %arg_al147 = load i64, ptr %arg_al, align 8, !dbg !320
  %n_args148 = load i64, ptr %n_args, align 8, !dbg !320
  %is_err149 = load i64, ptr %is_err, align 8, !dbg !320
  %call150 = call i64 @CodegenCtx.push_defer(i64 %ctx145, i64 %fn_val146, i64 %arg_al147, i64 %n_args148, i64 %is_err149), !dbg !320
  ret i64 0, !dbg !321
}

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @List.len(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @CodegenCtx.push_defer(i64, i64, i64, i64, i64)

declare i64 @List.__index(i64, i64)

define void @emit_defer_cleanup(ptr %0, i64 %1) !dbg !322 {
entry:
  %ctx = alloca ptr, align 8, !dbg !321
  store ptr %0, ptr %ctx, align 8, !dbg !321
  %ret_val = alloca i64, align 8, !dbg !321
  store i64 %1, ptr %ret_val, align 8, !dbg !321
  %i = alloca i64, align 8, !dbg !336
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !336
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !336
  %fget = call i64 @CodegenCtx.__field_get_defer_fn_values(ptr %xm.ptr), !dbg !336
  %call = call i64 @List.len(i64 %fget), !dbg !336
  store i64 %call, ptr %i, align 8, !dbg !336
    #dbg_declare(ptr %i, !324, !DIExpression(), !337)
  %i2 = load i64, ptr %i, align 8, !dbg !336
  %eq = icmp eq i64 %i2, 0, !dbg !336
  %eq.i64 = zext i1 %eq to i64, !dbg !336
  %cond = trunc i64 %eq.i64 to i1, !dbg !336
  br i1 %cond, label %then, label %else, !dbg !336

then:                                             ; preds = %entry
  ret void, !dbg !338

else:                                             ; preds = %entry
  br label %merge, !dbg !338

merge:                                            ; preds = %else
  %fn_ret_is_ptr = alloca i64, align 8, !dbg !339
  store i64 0, ptr %fn_ret_is_ptr, align 8, !dbg !339
    #dbg_declare(ptr %fn_ret_is_ptr, !325, !DIExpression(), !340)
  %call3 = call i64 @abi_is_typed(), !dbg !339
  %ne = icmp ne i64 %call3, 0, !dbg !339
  %ne.i64 = zext i1 %ne to i64, !dbg !339
  %and.l = trunc i64 %ne.i64 to i1, !dbg !339
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !339

and.rhs:                                          ; preds = %merge
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !339
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !339
  %fget6 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr5), !dbg !339
  %ne7 = icmp ne i64 %fget6, 0, !dbg !339
  %ne.i648 = zext i1 %ne7 to i64, !dbg !339
  %and.r = trunc i64 %ne.i648 to i1, !dbg !339
  br label %and.merge, !dbg !339

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i648, %and.rhs ], !dbg !339
  %cond9 = trunc i64 %and to i1, !dbg !339
  br i1 %cond9, label %then10, label %else11, !dbg !339

then10:                                           ; preds = %and.merge
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !341
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !341
  %fget15 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr14), !dbg !341
  %call16 = call i64 @LLVMGlobalGetValueType(i64 %fget15), !dbg !341
  %fn_llvm_ty = alloca i64, align 8, !dbg !341
  store i64 %call16, ptr %fn_llvm_ty, align 8, !dbg !341
    #dbg_declare(ptr %fn_llvm_ty, !326, !DIExpression(), !342)
  %call17 = call i64 @LLVMGetReturnType(i64 %call16), !dbg !343
  %fn_ret_llvm = alloca i64, align 8, !dbg !343
  store i64 %call17, ptr %fn_ret_llvm, align 8, !dbg !343
    #dbg_declare(ptr %fn_ret_llvm, !327, !DIExpression(), !344)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !345
  %fget20 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr19), !dbg !345
  %eq21 = icmp eq i64 %call17, %fget20, !dbg !345
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !345
  store i64 %eq.i6422, ptr %fn_ret_is_ptr, align 8, !dbg !345
  br label %merge12, !dbg !345

else11:                                           ; preds = %and.merge
  br label %merge12, !dbg !345

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %eq.i6422, %then10 ], [ 0, %else11 ], !dbg !345
  br label %while.cond, !dbg !346

while.cond:                                       ; preds = %merge33, %merge12
  %i23 = load i64, ptr %i, align 8, !dbg !346
  %gt = icmp sgt i64 %i23, 0, !dbg !346
  %gt.i64 = zext i1 %gt to i64, !dbg !346
  %cond24 = trunc i64 %gt.i64 to i1, !dbg !346
  br i1 %cond24, label %while.body, label %while.end, !dbg !346

while.body:                                       ; preds = %while.cond
  %i25 = load i64, ptr %i, align 8, !dbg !347
  %sub = sub i64 %i25, 1, !dbg !347
  store i64 %sub, ptr %i, align 8, !dbg !347
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !347
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !347
  %fget28 = call i64 @CodegenCtx.__field_get_defer_is_errdefer(ptr %xm.ptr27), !dbg !347
  %i29 = load i64, ptr %i, align 8, !dbg !347
  %idx = call i64 @List.__index(i64 %fget28, i64 %i29), !dbg !347
  %cond30 = trunc i64 %idx to i1, !dbg !347
  br i1 %cond30, label %then31, label %else32, !dbg !347

while.end:                                        ; preds = %while.cond
  ret void, !dbg !348

then31:                                           ; preds = %while.body
  %tag = alloca i64, align 8, !dbg !349
  store i64 0, ptr %tag, align 8, !dbg !349
    #dbg_declare(ptr %tag, !328, !DIExpression(), !350)
  %call34 = call i64 @abi_is_typed(), !dbg !349
  %ne35 = icmp ne i64 %call34, 0, !dbg !349
  %ne.i6436 = zext i1 %ne35 to i64, !dbg !349
  %and.l37 = trunc i64 %ne.i6436 to i1, !dbg !349
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !349

else32:                                           ; preds = %while.body
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !348
  %i120 = load i64, ptr %i, align 8, !dbg !348
  %a.ptr121 = inttoptr i64 %ctx119 to ptr, !dbg !348
  call void @emit_one_defer(ptr %a.ptr121, i64 %i120), !dbg !348
  br label %merge33, !dbg !348

merge33:                                          ; preds = %else32, %merge46
  %ifval122 = phi i64 [ 0, %merge46 ], [ 0, %else32 ], !dbg !348
  br label %while.cond, !dbg !348

and.rhs38:                                        ; preds = %then31
  %fn_ret_is_ptr40 = load i64, ptr %fn_ret_is_ptr, align 8, !dbg !349
  %and.r41 = trunc i64 %fn_ret_is_ptr40 to i1, !dbg !349
  br label %and.merge39, !dbg !349

and.merge39:                                      ; preds = %and.rhs38, %then31
  %and42 = phi i64 [ 0, %then31 ], [ %fn_ret_is_ptr40, %and.rhs38 ], !dbg !349
  %cond43 = trunc i64 %and42 to i1, !dbg !349
  br i1 %cond43, label %then44, label %else45, !dbg !349

then44:                                           ; preds = %and.merge39
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !351
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !351
  %fget49 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr48), !dbg !351
  %ret_val50 = load i64, ptr %ret_val, align 8, !dbg !351
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !351
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !351
  %fget53 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr52), !dbg !351
  %call54 = call i64 @LLVMBuildIntToPtr(i64 %fget49, i64 %ret_val50, i64 %fget53, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %rv_ptr = alloca i64, align 8, !dbg !351
  store i64 %call54, ptr %rv_ptr, align 8, !dbg !351
    #dbg_declare(ptr %rv_ptr, !329, !DIExpression(), !352)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !353
  %fget57 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr56), !dbg !353
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !353
  %fget60 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr59), !dbg !353
  %call61 = call i64 @LLVMBuildLoad2(i64 %fget57, i64 %fget60, i64 %call54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !353
  %tag_i8 = alloca i64, align 8, !dbg !353
  store i64 %call61, ptr %tag_i8, align 8, !dbg !353
    #dbg_declare(ptr %tag_i8, !330, !DIExpression(), !354)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !355
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !355
  %fget64 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr63), !dbg !355
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !355
  %a.ptr = inttoptr i64 %ctx65 to ptr, !dbg !355
  %call66 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !355
  %call67 = call i64 @LLVMBuildZExt(i64 %fget64, i64 %call61, i64 %call66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !355
  store i64 %call67, ptr %tag, align 8, !dbg !355
  br label %merge46, !dbg !355

else45:                                           ; preds = %and.merge39
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !356
  %a.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !356
  %call70 = call i64 @codegen_target_ty_size(ptr %a.ptr69), !dbg !356
  %call71 = call i64 @LLVMConstInt(i64 %call70, i64 255, i64 0), !dbg !356
  %mask = alloca i64, align 8, !dbg !356
  store i64 %call71, ptr %mask, align 8, !dbg !356
    #dbg_declare(ptr %mask, !331, !DIExpression(), !357)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !358
  %xm.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !358
  %fget74 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr73), !dbg !358
  %ret_val75 = load i64, ptr %ret_val, align 8, !dbg !358
  %call76 = call i64 @LLVMBuildAnd(i64 %fget74, i64 %ret_val75, i64 %call71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !358
  store i64 %call76, ptr %tag, align 8, !dbg !358
  br label %merge46, !dbg !358

merge46:                                          ; preds = %else45, %then44
  %ifval77 = phi i64 [ %call67, %then44 ], [ %call76, %else45 ], !dbg !358
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !359
  %a.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !359
  %call80 = call i64 @codegen_target_ty_size(ptr %a.ptr79), !dbg !359
  %call81 = call i64 @LLVMConstInt(i64 %call80, i64 0, i64 0), !dbg !359
  %zero = alloca i64, align 8, !dbg !359
  store i64 %call81, ptr %zero, align 8, !dbg !359
    #dbg_declare(ptr %zero, !332, !DIExpression(), !360)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !361
  %fget84 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr83), !dbg !361
  %tag85 = load i64, ptr %tag, align 8, !dbg !361
  %call86 = call i64 @LLVMBuildICmp(i64 %fget84, i64 33, i64 %tag85, i64 %call81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %cond87 = alloca i64, align 8, !dbg !361
  store i64 %call86, ptr %cond87, align 8, !dbg !361
    #dbg_declare(ptr %cond87, !333, !DIExpression(), !362)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !363
  %fget90 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr89), !dbg !363
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !363
  %fget93 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr92), !dbg !363
  %call94 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget90, i64 %fget93, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %run_bb = alloca i64, align 8, !dbg !363
  store i64 %call94, ptr %run_bb, align 8, !dbg !363
    #dbg_declare(ptr %run_bb, !334, !DIExpression(), !364)
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !348
  %fget97 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr96), !dbg !348
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !348
  %fget100 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr99), !dbg !348
  %call101 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget97, i64 %fget100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !348
  %skip_bb = alloca i64, align 8, !dbg !348
  store i64 %call101, ptr %skip_bb, align 8, !dbg !348
    #dbg_declare(ptr %skip_bb, !335, !DIExpression(), !365)
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr103 = inttoptr i64 %ctx102 to ptr, !dbg !348
  %fget104 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr103), !dbg !348
  %call105 = call i64 @LLVMBuildCondBr(i64 %fget104, i64 %call86, i64 %call94, i64 %call101), !dbg !348
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !348
  %fget108 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr107), !dbg !348
  call void @LLVMPositionBuilderAtEnd(i64 %fget108, i64 %call94), !dbg !348
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !348
  %i110 = load i64, ptr %i, align 8, !dbg !348
  %a.ptr111 = inttoptr i64 %ctx109 to ptr, !dbg !348
  call void @emit_one_defer(ptr %a.ptr111, i64 %i110), !dbg !348
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !348
  %fget114 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr113), !dbg !348
  %call115 = call i64 @LLVMBuildBr(i64 %fget114, i64 %call101), !dbg !348
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !348
  %fget118 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr117), !dbg !348
  call void @LLVMPositionBuilderAtEnd(i64 %fget118, i64 %call101), !dbg !348
  br label %merge33, !dbg !348
}

declare i64 @CodegenCtx.__field_get_defer_fn_values(i64)

declare i64 @CodegenCtx.__field_get_defer_is_errdefer(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

define void @emit_one_defer(ptr %0, i64 %1) !dbg !366 {
entry:
  %ctx = alloca ptr, align 8, !dbg !348
  store ptr %0, ptr %ctx, align 8, !dbg !348
  %idx = alloca i64, align 8, !dbg !348
  store i64 %1, ptr %idx, align 8, !dbg !348
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !374
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !374
  %fget = call i64 @CodegenCtx.__field_get_defer_fn_values(ptr %xm.ptr), !dbg !374
  %idx2 = load i64, ptr %idx, align 8, !dbg !374
  %idx3 = call i64 @List.__index(i64 %fget, i64 %idx2), !dbg !374
  %fn_val = alloca i64, align 8, !dbg !374
  store i64 %idx3, ptr %fn_val, align 8, !dbg !374
    #dbg_declare(ptr %fn_val, !368, !DIExpression(), !375)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !376
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !376
  %fget6 = call i64 @CodegenCtx.__field_get_defer_arg_counts(ptr %xm.ptr5), !dbg !376
  %idx7 = load i64, ptr %idx, align 8, !dbg !376
  %idx8 = call i64 @List.__index(i64 %fget6, i64 %idx7), !dbg !376
  %ac = alloca i64, align 8, !dbg !376
  store i64 %idx8, ptr %ac, align 8, !dbg !376
    #dbg_declare(ptr %ac, !369, !DIExpression(), !377)
  %args = alloca i64, align 8, !dbg !378
  %call = call i64 @List.new(), !dbg !378
  store i64 %call, ptr %args, align 8, !dbg !378
    #dbg_declare(ptr %args, !370, !DIExpression(), !379)
  %gt = icmp sgt i64 %idx8, 0, !dbg !378
  %gt.i64 = zext i1 %gt to i64, !dbg !378
  %cond = trunc i64 %gt.i64 to i1, !dbg !378
  br i1 %cond, label %then, label %else, !dbg !378

then:                                             ; preds = %entry
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !380
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !380
  %fget11 = call i64 @CodegenCtx.__field_get_defer_arg_allocas(ptr %xm.ptr10), !dbg !380
  %idx12 = load i64, ptr %idx, align 8, !dbg !380
  %idx13 = call i64 @List.__index(i64 %fget11, i64 %idx12), !dbg !380
  %ap = alloca i64, align 8, !dbg !380
  store i64 %idx13, ptr %ap, align 8, !dbg !380
    #dbg_declare(ptr %ap, !371, !DIExpression(), !381)
  %ne = icmp ne i64 %idx13, 0, !dbg !380
  %ne.i64 = zext i1 %ne to i64, !dbg !380
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !380
  br i1 %cond14, label %then15, label %else16, !dbg !380

else:                                             ; preds = %entry
  br label %merge, !dbg !382

merge:                                            ; preds = %else, %merge17
  %ifval26 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !382
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !383
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !383
  %call29 = call i64 @codegen_target_ty_size(ptr %a.ptr28), !dbg !383
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !383
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !383
  %call32 = call i64 @codegen_target_ty_size(ptr %a.ptr31), !dbg !383
  %call33 = call i64 @vela_make_fn_type_i64(i64 %call29, i64 %call32, i64 %idx8, i64 0), !dbg !383
  %ft = alloca i64, align 8, !dbg !383
  store i64 %call33, ptr %ft, align 8, !dbg !383
    #dbg_declare(ptr %ft, !373, !DIExpression(), !384)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !383
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !383
  %fget36 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr35), !dbg !383
  %args37 = load i64, ptr %args, align 8, !dbg !383
  %call38 = call i64 @vela_build_call(i64 %fget36, i64 %call33, i64 %idx3, i64 %args37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !383
  ret void, !dbg !383

then15:                                           ; preds = %then
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !382
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !382
  %fget20 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr19), !dbg !382
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !382
  %a.ptr = inttoptr i64 %ctx21 to ptr, !dbg !382
  %call22 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !382
  %call23 = call i64 @LLVMBuildLoad2(i64 %fget20, i64 %call22, i64 %idx13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !382
  %ld = alloca i64, align 8, !dbg !382
  store i64 %call23, ptr %ld, align 8, !dbg !382
    #dbg_declare(ptr %ld, !372, !DIExpression(), !385)
  %args24 = load i64, ptr %args, align 8, !dbg !382
  %call25 = call i64 @List.push(i64 %args24, i64 %call23), !dbg !382
  br label %merge17, !dbg !382

else16:                                           ; preds = %then
  br label %merge17, !dbg !382

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call25, %then15 ], [ 0, %else16 ], !dbg !382
  br label %merge, !dbg !382
}

declare i64 @CodegenCtx.__field_get_defer_arg_counts(i64)

declare i64 @CodegenCtx.__field_get_defer_arg_allocas(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stmt_control.vl", directory: ".")
!2 = distinct !DISubprogram(name: "infer_iter_elem_type", linkageName: "infer_iter_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "fx", scope: !2, file: !1, line: 99, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "ff", scope: !2, file: !1, line: 100, type: !7)
!9 = !DILocalVariable(name: "recv_type", scope: !2, file: !1, line: 101, type: !7)
!10 = !DILocalVariable(name: "cn", scope: !2, file: !1, line: 107, type: !7)
!11 = !DILocation(line: 109, column: 17, scope: !2)
!12 = !DILocation(line: 114, column: 5, scope: !2)
!13 = !DILocation(line: 96, column: 13, scope: !2)
!14 = !DILocation(line: 99, column: 13, scope: !2)
!15 = !DILocation(line: 99, scope: !2)
!16 = !DILocation(line: 100, column: 13, scope: !2)
!17 = !DILocation(line: 100, scope: !2)
!18 = !DILocation(line: 101, column: 13, scope: !2)
!19 = !DILocation(line: 101, scope: !2)
!20 = !DILocation(line: 103, column: 17, scope: !2)
!21 = !DILocation(line: 107, column: 13, scope: !2)
!22 = !DILocation(line: 107, scope: !2)
!23 = distinct !DISubprogram(name: "codegen_for", linkageName: "codegen_for", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25}
!25 = !DILocalVariable(name: "fn_val", scope: !23, file: !1, line: 122, type: !7)
!26 = !DILocation(line: 122, column: 5, scope: !23)
!27 = !DILocation(line: 122, scope: !23)
!28 = !DILocation(line: 127, column: 13, scope: !23)
!29 = !DILocation(line: 135, column: 13, scope: !23)
!30 = !DILocation(line: 143, column: 13, scope: !23)
!31 = !DILocation(line: 149, column: 5, scope: !23)
!32 = distinct !DISubprogram(name: "codegen_for_range", linkageName: "codegen_for_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48}
!34 = !DILocalVariable(name: "fn_val", scope: !32, file: !1, line: 153, type: !7)
!35 = !DILocalVariable(name: "b", scope: !32, file: !1, line: 154, type: !7)
!36 = !DILocalVariable(name: "start_val", scope: !32, file: !1, line: 157, type: !7)
!37 = !DILocalVariable(name: "end_val", scope: !32, file: !1, line: 158, type: !7)
!38 = !DILocalVariable(name: "i_alloca", scope: !32, file: !1, line: 161, type: !7)
!39 = !DILocalVariable(name: "cond_bb", scope: !32, file: !1, line: 165, type: !7)
!40 = !DILocalVariable(name: "body_bb", scope: !32, file: !1, line: 166, type: !7)
!41 = !DILocalVariable(name: "inc_bb", scope: !32, file: !1, line: 167, type: !7)
!42 = !DILocalVariable(name: "end_bb", scope: !32, file: !1, line: 168, type: !7)
!43 = !DILocalVariable(name: "i_val", scope: !32, file: !1, line: 174, type: !7)
!44 = !DILocalVariable(name: "cmp", scope: !32, file: !1, line: 175, type: !7)
!45 = !DILocalVariable(name: "_body_val", scope: !32, file: !1, line: 182, type: !7)
!46 = !DILocalVariable(name: "i_curr", scope: !32, file: !1, line: 188, type: !7)
!47 = !DILocalVariable(name: "one", scope: !32, file: !1, line: 189, type: !7)
!48 = !DILocalVariable(name: "i_next", scope: !32, file: !1, line: 190, type: !7)
!49 = !DILocation(line: 153, column: 5, scope: !32)
!50 = !DILocation(line: 153, scope: !32)
!51 = !DILocation(line: 154, column: 5, scope: !32)
!52 = !DILocation(line: 154, scope: !32)
!53 = !DILocation(line: 157, column: 5, scope: !32)
!54 = !DILocation(line: 157, scope: !32)
!55 = !DILocation(line: 158, column: 5, scope: !32)
!56 = !DILocation(line: 158, scope: !32)
!57 = !DILocation(line: 161, column: 5, scope: !32)
!58 = !DILocation(line: 161, scope: !32)
!59 = !DILocation(line: 165, column: 5, scope: !32)
!60 = !DILocation(line: 165, scope: !32)
!61 = !DILocation(line: 166, column: 5, scope: !32)
!62 = !DILocation(line: 166, scope: !32)
!63 = !DILocation(line: 167, column: 5, scope: !32)
!64 = !DILocation(line: 167, scope: !32)
!65 = !DILocation(line: 168, column: 5, scope: !32)
!66 = !DILocation(line: 168, scope: !32)
!67 = !DILocation(line: 174, column: 5, scope: !32)
!68 = !DILocation(line: 174, scope: !32)
!69 = !DILocation(line: 175, column: 5, scope: !32)
!70 = !DILocation(line: 175, scope: !32)
!71 = !DILocation(line: 182, column: 5, scope: !32)
!72 = !DILocation(line: 182, scope: !32)
!73 = !DILocation(line: 188, column: 5, scope: !32)
!74 = !DILocation(line: 188, scope: !32)
!75 = !DILocation(line: 189, column: 5, scope: !32)
!76 = !DILocation(line: 189, scope: !32)
!77 = !DILocation(line: 190, column: 5, scope: !32)
!78 = !DILocation(line: 190, scope: !32)
!79 = !DILocation(line: 196, column: 5, scope: !32)
!80 = distinct !DISubprogram(name: "codegen_for_cond", linkageName: "codegen_for_cond", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84, !85, !86, !87, !88, !89, !90}
!82 = !DILocalVariable(name: "fn_val", scope: !80, file: !1, line: 320, type: !7)
!83 = !DILocalVariable(name: "b", scope: !80, file: !1, line: 321, type: !7)
!84 = !DILocalVariable(name: "cond_bb", scope: !80, file: !1, line: 323, type: !7)
!85 = !DILocalVariable(name: "body_bb", scope: !80, file: !1, line: 324, type: !7)
!86 = !DILocalVariable(name: "end_bb", scope: !80, file: !1, line: 325, type: !7)
!87 = !DILocalVariable(name: "cond_raw", scope: !80, file: !1, line: 331, type: !7)
!88 = !DILocalVariable(name: "cond_val", scope: !80, file: !1, line: 335, type: !7)
!89 = !DILocalVariable(name: "_body_val", scope: !80, file: !1, line: 341, type: !7)
!90 = !DILocalVariable(name: "cur_bb2", scope: !80, file: !1, line: 344, type: !7)
!91 = !DILocation(line: 316, column: 5, scope: !92)
!92 = distinct !DISubprogram(name: "codegen_for_iter", linkageName: "codegen_for_iter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128}
!94 = !DILocalVariable(name: "fn_val", scope: !92, file: !1, line: 202, type: !7)
!95 = !DILocalVariable(name: "b", scope: !92, file: !1, line: 203, type: !7)
!96 = !DILocalVariable(name: "coll_val", scope: !92, file: !1, line: 206, type: !7)
!97 = !DILocalVariable(name: "coll_is_str", scope: !92, file: !1, line: 209, type: !7)
!98 = !DILocalVariable(name: "t", scope: !92, file: !1, line: 213, type: !7)
!99 = !DILocalVariable(name: "len_fn_name", scope: !92, file: !1, line: 220, type: !7)
!100 = !DILocalVariable(name: "len_fn", scope: !92, file: !1, line: 222, type: !7)
!101 = !DILocalVariable(name: "len_args", scope: !92, file: !1, line: 223, type: !7)
!102 = !DILocalVariable(name: "len_val", scope: !92, file: !1, line: 225, type: !7)
!103 = !DILocalVariable(name: "len_ptypes", scope: !92, file: !1, line: 227, type: !7)
!104 = !DILocalVariable(name: "typed_len_ty", scope: !92, file: !1, line: 229, type: !7)
!105 = !DILocalVariable(name: "len_ty", scope: !92, file: !1, line: 233, type: !7)
!106 = !DILocalVariable(name: "i_alloca", scope: !92, file: !1, line: 238, type: !7)
!107 = !DILocalVariable(name: "item_alloca", scope: !92, file: !1, line: 239, type: !7)
!108 = !DILocalVariable(name: "zero", scope: !92, file: !1, line: 240, type: !7)
!109 = !DILocalVariable(name: "cond_bb", scope: !92, file: !1, line: 244, type: !7)
!110 = !DILocalVariable(name: "body_bb", scope: !92, file: !1, line: 245, type: !7)
!111 = !DILocalVariable(name: "inc_bb", scope: !92, file: !1, line: 246, type: !7)
!112 = !DILocalVariable(name: "end_bb", scope: !92, file: !1, line: 247, type: !7)
!113 = !DILocalVariable(name: "i_val", scope: !92, file: !1, line: 254, type: !7)
!114 = !DILocalVariable(name: "cmp", scope: !92, file: !1, line: 255, type: !7)
!115 = !DILocalVariable(name: "i_cur", scope: !92, file: !1, line: 262, type: !7)
!116 = !DILocalVariable(name: "idx_fn_name", scope: !92, file: !1, line: 263, type: !7)
!117 = !DILocalVariable(name: "idx_fn", scope: !92, file: !1, line: 265, type: !7)
!118 = !DILocalVariable(name: "idx_args", scope: !92, file: !1, line: 266, type: !7)
!119 = !DILocalVariable(name: "elem_val", scope: !92, file: !1, line: 269, type: !7)
!120 = !DILocalVariable(name: "ba_ptypes", scope: !92, file: !1, line: 271, type: !7)
!121 = !DILocalVariable(name: "typed_ba_ty", scope: !92, file: !1, line: 274, type: !7)
!122 = !DILocalVariable(name: "idx_ty", scope: !92, file: !1, line: 278, type: !7)
!123 = !DILocalVariable(name: "elem_ty_name", scope: !92, file: !1, line: 289, type: !7)
!124 = !DILocalVariable(name: "_body_val", scope: !92, file: !1, line: 296, type: !7)
!125 = !DILocalVariable(name: "cur_bb", scope: !92, file: !1, line: 300, type: !7)
!126 = !DILocalVariable(name: "i_inc", scope: !92, file: !1, line: 307, type: !7)
!127 = !DILocalVariable(name: "one", scope: !92, file: !1, line: 308, type: !7)
!128 = !DILocalVariable(name: "i_next", scope: !92, file: !1, line: 309, type: !7)
!129 = !DILocation(line: 320, column: 5, scope: !80)
!130 = !DILocation(line: 320, scope: !80)
!131 = !DILocation(line: 321, column: 5, scope: !80)
!132 = !DILocation(line: 321, scope: !80)
!133 = !DILocation(line: 323, column: 5, scope: !80)
!134 = !DILocation(line: 323, scope: !80)
!135 = !DILocation(line: 324, column: 5, scope: !80)
!136 = !DILocation(line: 324, scope: !80)
!137 = !DILocation(line: 325, column: 5, scope: !80)
!138 = !DILocation(line: 325, scope: !80)
!139 = !DILocation(line: 331, column: 5, scope: !80)
!140 = !DILocation(line: 331, scope: !80)
!141 = !DILocation(line: 335, column: 9, scope: !80)
!142 = !DILocation(line: 335, scope: !80)
!143 = !DILocation(line: 341, column: 5, scope: !80)
!144 = !DILocation(line: 341, scope: !80)
!145 = !DILocation(line: 344, column: 5, scope: !80)
!146 = !DILocation(line: 344, scope: !80)
!147 = !DILocation(line: 351, column: 5, scope: !80)
!148 = !DILocation(line: 202, column: 5, scope: !92)
!149 = !DILocation(line: 202, scope: !92)
!150 = !DILocation(line: 203, column: 5, scope: !92)
!151 = !DILocation(line: 203, scope: !92)
!152 = !DILocation(line: 206, column: 5, scope: !92)
!153 = !DILocation(line: 206, scope: !92)
!154 = !DILocation(line: 209, column: 5, scope: !92)
!155 = !DILocation(line: 209, scope: !92)
!156 = !DILocation(line: 214, column: 44, scope: !92)
!157 = !DILocation(line: 220, column: 5, scope: !92)
!158 = !DILocation(line: 220, scope: !92)
!159 = !DILocation(line: 211, column: 44, scope: !92)
!160 = !DILocation(line: 213, column: 13, scope: !92)
!161 = !DILocation(line: 213, scope: !92)
!162 = !DILocation(line: 221, column: 34, scope: !92)
!163 = !DILocation(line: 222, column: 5, scope: !92)
!164 = !DILocation(line: 222, scope: !92)
!165 = !DILocation(line: 223, column: 5, scope: !92)
!166 = !DILocation(line: 223, scope: !92)
!167 = !DILocation(line: 225, column: 5, scope: !92)
!168 = !DILocation(line: 225, scope: !92)
!169 = !DILocation(line: 227, column: 9, scope: !92)
!170 = !DILocation(line: 227, scope: !92)
!171 = !DILocation(line: 229, column: 9, scope: !92)
!172 = !DILocation(line: 229, scope: !92)
!173 = !DILocation(line: 230, column: 17, scope: !92)
!174 = !DILocation(line: 233, column: 9, scope: !92)
!175 = !DILocation(line: 233, scope: !92)
!176 = !DILocation(line: 234, column: 17, scope: !92)
!177 = !DILocation(line: 238, column: 5, scope: !92)
!178 = !DILocation(line: 238, scope: !92)
!179 = !DILocation(line: 239, column: 5, scope: !92)
!180 = !DILocation(line: 239, scope: !92)
!181 = !DILocation(line: 240, column: 5, scope: !92)
!182 = !DILocation(line: 240, scope: !92)
!183 = !DILocation(line: 244, column: 5, scope: !92)
!184 = !DILocation(line: 244, scope: !92)
!185 = !DILocation(line: 245, column: 5, scope: !92)
!186 = !DILocation(line: 245, scope: !92)
!187 = !DILocation(line: 246, column: 5, scope: !92)
!188 = !DILocation(line: 246, scope: !92)
!189 = !DILocation(line: 247, column: 5, scope: !92)
!190 = !DILocation(line: 247, scope: !92)
!191 = !DILocation(line: 254, column: 5, scope: !92)
!192 = !DILocation(line: 254, scope: !92)
!193 = !DILocation(line: 255, column: 5, scope: !92)
!194 = !DILocation(line: 255, scope: !92)
!195 = !DILocation(line: 262, column: 5, scope: !92)
!196 = !DILocation(line: 262, scope: !92)
!197 = !DILocation(line: 263, column: 5, scope: !92)
!198 = !DILocation(line: 263, scope: !92)
!199 = !DILocation(line: 264, column: 34, scope: !92)
!200 = !DILocation(line: 265, column: 5, scope: !92)
!201 = !DILocation(line: 265, scope: !92)
!202 = !DILocation(line: 266, column: 5, scope: !92)
!203 = !DILocation(line: 266, scope: !92)
!204 = !DILocation(line: 269, column: 5, scope: !92)
!205 = !DILocation(line: 269, scope: !92)
!206 = !DILocation(line: 271, column: 9, scope: !92)
!207 = !DILocation(line: 271, scope: !92)
!208 = !DILocation(line: 274, column: 9, scope: !92)
!209 = !DILocation(line: 274, scope: !92)
!210 = !DILocation(line: 275, column: 18, scope: !92)
!211 = !DILocation(line: 278, column: 9, scope: !92)
!212 = !DILocation(line: 278, scope: !92)
!213 = !DILocation(line: 279, column: 18, scope: !92)
!214 = !DILocation(line: 289, column: 5, scope: !92)
!215 = !DILocation(line: 289, scope: !92)
!216 = !DILocation(line: 296, column: 5, scope: !92)
!217 = !DILocation(line: 296, scope: !92)
!218 = !DILocation(line: 300, column: 5, scope: !92)
!219 = !DILocation(line: 300, scope: !92)
!220 = !DILocation(line: 307, column: 5, scope: !92)
!221 = !DILocation(line: 307, scope: !92)
!222 = !DILocation(line: 308, column: 5, scope: !92)
!223 = !DILocation(line: 308, scope: !92)
!224 = !DILocation(line: 309, column: 5, scope: !92)
!225 = !DILocation(line: 309, scope: !92)
!226 = distinct !DISubprogram(name: "codegen_for_cond_infinite", linkageName: "codegen_for_cond_infinite", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228, !229, !230, !231, !232, !233}
!228 = !DILocalVariable(name: "fn_val", scope: !226, file: !1, line: 355, type: !7)
!229 = !DILocalVariable(name: "b", scope: !226, file: !1, line: 356, type: !7)
!230 = !DILocalVariable(name: "body_bb", scope: !226, file: !1, line: 358, type: !7)
!231 = !DILocalVariable(name: "end_bb", scope: !226, file: !1, line: 359, type: !7)
!232 = !DILocalVariable(name: "_val", scope: !226, file: !1, line: 365, type: !7)
!233 = !DILocalVariable(name: "cur_bb", scope: !226, file: !1, line: 368, type: !7)
!234 = !DILocation(line: 355, column: 5, scope: !226)
!235 = !DILocation(line: 355, scope: !226)
!236 = !DILocation(line: 356, column: 5, scope: !226)
!237 = !DILocation(line: 356, scope: !226)
!238 = !DILocation(line: 358, column: 5, scope: !226)
!239 = !DILocation(line: 358, scope: !226)
!240 = !DILocation(line: 359, column: 5, scope: !226)
!241 = !DILocation(line: 359, scope: !226)
!242 = !DILocation(line: 365, column: 5, scope: !226)
!243 = !DILocation(line: 365, scope: !226)
!244 = !DILocation(line: 368, column: 5, scope: !226)
!245 = !DILocation(line: 368, scope: !226)
!246 = !DILocation(line: 375, column: 5, scope: !226)
!247 = distinct !DISubprogram(name: "codegen_break", linkageName: "codegen_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250}
!249 = !DILocalVariable(name: "bb", scope: !247, file: !1, line: 383, type: !7)
!250 = !DILocalVariable(name: "dead_bb", scope: !247, file: !1, line: 387, type: !7)
!251 = !DILocation(line: 383, column: 5, scope: !247)
!252 = !DILocation(line: 383, scope: !247)
!253 = !DILocation(line: 387, column: 9, scope: !247)
!254 = !DILocation(line: 387, scope: !247)
!255 = !DILocation(line: 390, column: 5, scope: !247)
!256 = distinct !DISubprogram(name: "codegen_continue", linkageName: "codegen_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !257)
!257 = !{!258, !259}
!258 = !DILocalVariable(name: "bb", scope: !256, file: !1, line: 394, type: !7)
!259 = !DILocalVariable(name: "dead_bb", scope: !256, file: !1, line: 398, type: !7)
!260 = !DILocation(line: 394, column: 5, scope: !256)
!261 = !DILocation(line: 394, scope: !256)
!262 = !DILocation(line: 398, column: 9, scope: !256)
!263 = !DILocation(line: 398, scope: !256)
!264 = !DILocation(line: 401, column: 5, scope: !256)
!265 = distinct !DISubprogram(name: "codegen_defer_call", linkageName: "codegen_defer_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!266 = !DILocation(line: 413, column: 13, scope: !265)
!267 = !DILocation(line: 417, column: 5, scope: !265)
!268 = distinct !DISubprogram(name: "register_defer", linkageName: "register_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281}
!270 = !DILocalVariable(name: "fn_val", scope: !268, file: !1, line: 423, type: !7)
!271 = !DILocalVariable(name: "arg_al", scope: !268, file: !1, line: 424, type: !7)
!272 = !DILocalVariable(name: "n_args", scope: !268, file: !1, line: 425, type: !7)
!273 = !DILocalVariable(name: "name", scope: !268, file: !1, line: 428, type: !7)
!274 = !DILocalVariable(name: "field", scope: !268, file: !1, line: 437, type: !7)
!275 = !DILocalVariable(name: "rx", scope: !268, file: !1, line: 438, type: !7)
!276 = !DILocalVariable(name: "rn", scope: !268, file: !1, line: 441, type: !7)
!277 = !DILocalVariable(name: "st", scope: !268, file: !1, line: 442, type: !7)
!278 = !DILocalVariable(name: "mn", scope: !268, file: !1, line: 449, type: !7)
!279 = !DILocalVariable(name: "rv", scope: !268, file: !1, line: 452, type: !7)
!280 = !DILocalVariable(name: "qn", scope: !268, file: !1, line: 459, type: !7)
!281 = !DILocalVariable(name: "av", scope: !268, file: !1, line: 474, type: !7)
!282 = !DILocation(line: 423, column: 5, scope: !268)
!283 = !DILocation(line: 423, scope: !268)
!284 = !DILocation(line: 424, column: 5, scope: !268)
!285 = !DILocation(line: 424, scope: !268)
!286 = !DILocation(line: 425, column: 5, scope: !268)
!287 = !DILocation(line: 425, scope: !268)
!288 = !DILocation(line: 470, column: 16, scope: !268)
!289 = !DILocation(line: 428, column: 13, scope: !268)
!290 = !DILocation(line: 428, scope: !268)
!291 = !DILocation(line: 429, column: 20, scope: !268)
!292 = !DILocation(line: 434, column: 20, scope: !268)
!293 = !DILocation(line: 432, column: 17, scope: !268)
!294 = !DILocation(line: 437, column: 13, scope: !268)
!295 = !DILocation(line: 437, scope: !268)
!296 = !DILocation(line: 438, column: 13, scope: !268)
!297 = !DILocation(line: 438, scope: !268)
!298 = !DILocation(line: 467, column: 24, scope: !268)
!299 = !DILocation(line: 441, column: 21, scope: !268)
!300 = !DILocation(line: 441, scope: !268)
!301 = !DILocation(line: 442, column: 21, scope: !268)
!302 = !DILocation(line: 442, scope: !268)
!303 = !DILocation(line: 465, column: 28, scope: !268)
!304 = !DILocation(line: 456, column: 25, scope: !268)
!305 = !DILocation(line: 459, column: 21, scope: !268)
!306 = !DILocation(line: 459, scope: !268)
!307 = !DILocation(line: 460, column: 28, scope: !268)
!308 = !DILocation(line: 447, column: 29, scope: !268)
!309 = !DILocation(line: 449, column: 25, scope: !268)
!310 = !DILocation(line: 449, scope: !268)
!311 = !DILocation(line: 450, column: 32, scope: !268)
!312 = !DILocation(line: 451, column: 32, scope: !268)
!313 = !DILocation(line: 452, column: 25, scope: !268)
!314 = !DILocation(line: 452, scope: !268)
!315 = !DILocation(line: 453, column: 32, scope: !268)
!316 = !DILocation(line: 463, column: 25, scope: !268)
!317 = !DILocation(line: 472, column: 22, scope: !268)
!318 = !DILocation(line: 474, column: 9, scope: !268)
!319 = !DILocation(line: 474, scope: !268)
!320 = !DILocation(line: 475, column: 16, scope: !268)
!321 = !DILocation(line: 479, column: 5, scope: !268)
!322 = distinct !DISubprogram(name: "emit_defer_cleanup", linkageName: "emit_defer_cleanup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !323)
!323 = !{!324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335}
!324 = !DILocalVariable(name: "i", scope: !322, file: !1, line: 486, type: !7)
!325 = !DILocalVariable(name: "fn_ret_is_ptr", scope: !322, file: !1, line: 489, type: !7)
!326 = !DILocalVariable(name: "fn_llvm_ty", scope: !322, file: !1, line: 491, type: !7)
!327 = !DILocalVariable(name: "fn_ret_llvm", scope: !322, file: !1, line: 492, type: !7)
!328 = !DILocalVariable(name: "tag", scope: !322, file: !1, line: 499, type: !7)
!329 = !DILocalVariable(name: "rv_ptr", scope: !322, file: !1, line: 502, type: !7)
!330 = !DILocalVariable(name: "tag_i8", scope: !322, file: !1, line: 503, type: !7)
!331 = !DILocalVariable(name: "mask", scope: !322, file: !1, line: 507, type: !7)
!332 = !DILocalVariable(name: "zero", scope: !322, file: !1, line: 510, type: !7)
!333 = !DILocalVariable(name: "cond", scope: !322, file: !1, line: 511, type: !7)
!334 = !DILocalVariable(name: "run_bb", scope: !322, file: !1, line: 512, type: !7)
!335 = !DILocalVariable(name: "skip_bb", scope: !322, file: !1, line: 513, type: !7)
!336 = !DILocation(line: 486, column: 5, scope: !322)
!337 = !DILocation(line: 486, scope: !322)
!338 = !DILocation(line: 487, column: 17, scope: !322)
!339 = !DILocation(line: 489, column: 5, scope: !322)
!340 = !DILocation(line: 489, scope: !322)
!341 = !DILocation(line: 491, column: 9, scope: !322)
!342 = !DILocation(line: 491, scope: !322)
!343 = !DILocation(line: 492, column: 9, scope: !322)
!344 = !DILocation(line: 492, scope: !322)
!345 = !DILocation(line: 493, column: 23, scope: !322)
!346 = !DILocation(line: 495, column: 5, scope: !322)
!347 = !DILocation(line: 496, column: 11, scope: !322)
!348 = !DILocation(line: 513, column: 13, scope: !322)
!349 = !DILocation(line: 499, column: 13, scope: !322)
!350 = !DILocation(line: 499, scope: !322)
!351 = !DILocation(line: 502, column: 17, scope: !322)
!352 = !DILocation(line: 502, scope: !322)
!353 = !DILocation(line: 503, column: 17, scope: !322)
!354 = !DILocation(line: 503, scope: !322)
!355 = !DILocation(line: 504, column: 21, scope: !322)
!356 = !DILocation(line: 507, column: 17, scope: !322)
!357 = !DILocation(line: 507, scope: !322)
!358 = !DILocation(line: 508, column: 21, scope: !322)
!359 = !DILocation(line: 510, column: 13, scope: !322)
!360 = !DILocation(line: 510, scope: !322)
!361 = !DILocation(line: 511, column: 13, scope: !322)
!362 = !DILocation(line: 511, scope: !322)
!363 = !DILocation(line: 512, column: 13, scope: !322)
!364 = !DILocation(line: 512, scope: !322)
!365 = !DILocation(line: 513, scope: !322)
!366 = distinct !DISubprogram(name: "emit_one_defer", linkageName: "emit_one_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !367)
!367 = !{!368, !369, !370, !371, !372, !373}
!368 = !DILocalVariable(name: "fn_val", scope: !366, file: !1, line: 527, type: !7)
!369 = !DILocalVariable(name: "ac", scope: !366, file: !1, line: 528, type: !7)
!370 = !DILocalVariable(name: "args", scope: !366, file: !1, line: 529, type: !7)
!371 = !DILocalVariable(name: "ap", scope: !366, file: !1, line: 531, type: !7)
!372 = !DILocalVariable(name: "ld", scope: !366, file: !1, line: 533, type: !7)
!373 = !DILocalVariable(name: "ft", scope: !366, file: !1, line: 537, type: !7)
!374 = !DILocation(line: 527, column: 5, scope: !366)
!375 = !DILocation(line: 527, scope: !366)
!376 = !DILocation(line: 528, column: 5, scope: !366)
!377 = !DILocation(line: 528, scope: !366)
!378 = !DILocation(line: 529, column: 5, scope: !366)
!379 = !DILocation(line: 529, scope: !366)
!380 = !DILocation(line: 531, column: 9, scope: !366)
!381 = !DILocation(line: 531, scope: !366)
!382 = !DILocation(line: 533, column: 13, scope: !366)
!383 = !DILocation(line: 537, column: 5, scope: !366)
!384 = !DILocation(line: 537, scope: !366)
!385 = !DILocation(line: 533, scope: !366)
