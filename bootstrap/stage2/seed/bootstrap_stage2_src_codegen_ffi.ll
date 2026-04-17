; ModuleID = 'bootstrap/stage2/src/codegen/ffi.vl'
source_filename = "bootstrap/stage2/src/codegen/ffi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"ffi.result\00" }>
@.vstr.2 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_check_ptr_readable\00" }>
@.vstr.3 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_check_ptr_readable\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"ffi.arg.ptr\00" }>

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_expr(ptr, ptr)

declare i64 @call_with_actual_fn_type(ptr, i64, i64, ptr, i64)

define internal i64 @ffi_lower_type(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %te = alloca ptr, align 8
  store ptr %1, ptr %te, align 8
  %te1 = load ptr, ptr %te, align 8
  %v.i64 = ptrtoint ptr %te1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @TypeExpr.RawPtr()
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !6
  %a.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !6
  %call52 = call i64 @codegen_target_ty_size(ptr %a.ptr51), !dbg !6
  ret i64 %call52, !dbg !6

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !7
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !7
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !7
  ret i64 %fget, !dbg !7

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @TypeExpr.Ref(), !dbg !7
  %ctag.ptr5 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !7
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !7
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !7
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !7
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !7

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !7
  %pay.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr210, i32 0, i32 1, !dbg !7
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !7
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !8
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !8
  %fget15 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr14), !dbg !8
  ret i64 %fget15, !dbg !8

match.next9:                                      ; preds = %match.next
  %ctor.ptr17 = call ptr @TypeExpr.Slice(), !dbg !8
  %ctag.ptr18 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !8
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !8
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !8
  %match.cmp21 = icmp eq i64 %tag, %ctag20, !dbg !8
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !8

match.arm16:                                      ; preds = %match.next9
  %subj.ptr223 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr24 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !8
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !8
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !9
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !9
  %fget28 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr27), !dbg !9
  ret i64 %fget28, !dbg !9

match.next22:                                     ; preds = %match.next9
  %ctor.ptr30 = call ptr @TypeExpr.Named(), !dbg !9
  %ctag.ptr31 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr30, i32 0, i32 0, !dbg !9
  %ctag.i832 = load i8, ptr %ctag.ptr31, align 1, !dbg !9
  %ctag33 = zext i8 %ctag.i832 to i64, !dbg !9
  %match.cmp34 = icmp eq i64 %tag, %ctag33, !dbg !9
  br i1 %match.cmp34, label %match.arm29, label %match.next35, !dbg !9

match.arm29:                                      ; preds = %match.next22
  %subj.ptr236 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr37 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr236, i32 0, i32 1, !dbg !9
  %payload38 = load i64, ptr %pay.ptr37, align 8, !dbg !9
  %xm.ptr39 = inttoptr i64 %payload38 to ptr, !dbg !9
  %fget40 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr39), !dbg !9
  %streq = call i64 @str_eq(i64 %fget40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !9
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !9
  %strne = zext i1 %strne.cmp to i64, !dbg !9
  %cond = trunc i64 %strne to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

match.next35:                                     ; preds = %match.next22
  br label %match.arm46, !dbg !10

then:                                             ; preds = %match.arm29
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !11
  %xm.ptr42 = inttoptr i64 %payload38 to ptr, !dbg !11
  %fget43 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr42), !dbg !11
  %call = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx41, i64 %fget43), !dbg !11
  ret i64 %call, !dbg !11

else:                                             ; preds = %match.arm29
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !10
  %a.ptr = inttoptr i64 %ctx44 to ptr, !dbg !10
  %call45 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !10
  ret i64 %call45, !dbg !10

match.arm46:                                      ; preds = %match.next35
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !5
  %a.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !5
  %call49 = call i64 @codegen_target_ty_size(ptr %a.ptr48), !dbg !5
  ret i64 %call49, !dbg !5
}

declare i64 @TypeExpr.RawPtr()

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @TypeExpr.Ref()

declare i64 @TypeExpr.Slice()

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

define i1 @ffi_param_is_pointer(ptr %0) !dbg !12 {
entry:
  %te = alloca ptr, align 8, !dbg !6
  store ptr %0, ptr %te, align 8, !dbg !6
  %te1 = load ptr, ptr %te, align 8, !dbg !6
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %is.null = icmp eq i64 %v.i64, 0, !dbg !6
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !6

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !6
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !6
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !6
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !6
  br label %tag.done, !dbg !6

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !6
  br label %tag.done, !dbg !6

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !6
  %ctor.ptr = call ptr @TypeExpr.RawPtr(), !dbg !6
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !6
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !6
  %ctag = zext i8 %ctag.i8 to i64, !dbg !6
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i1 false, !dbg !14

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !6
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !6
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !6
  ret i1 true, !dbg !15

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Ref(), !dbg !15
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !15
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !15
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !15
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !15
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !15

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !15
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !15
  ret i1 true, !dbg !16

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @TypeExpr.Slice(), !dbg !16
  %ctag.ptr14 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !16
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !16
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !16
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !16
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !16

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !16
  %pay.ptr20 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr219, i32 0, i32 1, !dbg !16
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !16
  ret i1 true, !dbg !17

match.next18:                                     ; preds = %match.next8
  br label %match.arm22, !dbg !17

match.arm22:                                      ; preds = %match.next18
  ret i1 false, !dbg !13
}

define internal void @codegen_foreign_fn(ptr %0, ptr %1) !dbg !18 {
entry:
  %ctx = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %ctx, align 8, !dbg !14
  %fn_decl = alloca ptr, align 8, !dbg !14
  store ptr %1, ptr %fn_decl, align 8, !dbg !14
  %fn_decl1 = load i64, ptr %fn_decl, align 8, !dbg !32
  %call = call i64 @ForeignFnDecl.__field_get_name(i64 %fn_decl1), !dbg !32
  %fname = alloca i64, align 8, !dbg !32
  store i64 %call, ptr %fname, align 8, !dbg !32
    #dbg_declare(ptr %fname, !20, !DIExpression(), !33)
  %fn_decl2 = load i64, ptr %fn_decl, align 8, !dbg !34
  %call3 = call i64 @ForeignFnDecl.__field_get_params(i64 %fn_decl2), !dbg !34
  %fparams = alloca i64, align 8, !dbg !34
  store i64 %call3, ptr %fparams, align 8, !dbg !34
    #dbg_declare(ptr %fparams, !22, !DIExpression(), !35)
  %fn_decl4 = load i64, ptr %fn_decl, align 8, !dbg !36
  %call5 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %fn_decl4), !dbg !36
  %fret = alloca i64, align 8, !dbg !36
  store i64 %call5, ptr %fret, align 8, !dbg !36
    #dbg_declare(ptr %fret, !23, !DIExpression(), !37)
  %ret_ty = alloca i64, align 8, !dbg !38
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !38
  %xm.ptr = inttoptr i64 %ctx6 to ptr, !dbg !38
  %fget = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr), !dbg !38
  store i64 %fget, ptr %ret_ty, align 8, !dbg !38
    #dbg_declare(ptr %ret_ty, !24, !DIExpression(), !39)
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %call5, 255, !dbg !38
  %tag.val = call i64 @Option.Some(), !dbg !38
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; preds = %match.arm10, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  %param_types = alloca i64, align 8, !dbg !41
  %call13 = call i64 @List.new(), !dbg !41
  store i64 %call13, ptr %param_types, align 8, !dbg !41
    #dbg_declare(ptr %param_types, !25, !DIExpression(), !42)
  %call14 = call i64 @List.len(i64 %call3), !dbg !43
  %pc = alloca i64, align 8, !dbg !43
  store i64 %call14, ptr %pc, align 8, !dbg !43
    #dbg_declare(ptr %pc, !26, !DIExpression(), !44)
  %pi = alloca i64, align 8, !dbg !45
  store i64 0, ptr %pi, align 8, !dbg !45
    #dbg_declare(ptr %pi, !27, !DIExpression(), !46)
  br label %while.cond, !dbg !47

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call5, 8, !dbg !38
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !40
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !40
  %a.ptr8 = inttoptr i64 %payload to ptr, !dbg !40
  %call9 = call i64 @ffi_lower_type(ptr %a.ptr, ptr %a.ptr8), !dbg !40
  store i64 %call9, ptr %ret_ty, align 8, !dbg !40
  store i64 %call9, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next:                                       ; preds = %entry
  %tag.val11 = call i64 @Option.None(), !dbg !40
  %match.cmp12 = icmp eq i64 %tag, %tag.val11, !dbg !40
  br i1 %match.cmp12, label %match.arm10, label %match.end, !dbg !40

match.arm10:                                      ; preds = %match.next
  br label %match.end, !dbg !40

while.cond:                                       ; preds = %while.body, %match.end
  %pi15 = load i64, ptr %pi, align 8, !dbg !47
  %lt = icmp slt i64 %pi15, %call14, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %pi16 = load i64, ptr %pi, align 8, !dbg !48
  %idx = call i64 @List.__index(i64 %call3, i64 %pi16), !dbg !48
  %p = alloca i64, align 8, !dbg !48
  store i64 %idx, ptr %p, align 8, !dbg !48
    #dbg_declare(ptr %p, !28, !DIExpression(), !49)
  %call17 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !50
  %pte = alloca i64, align 8, !dbg !50
  store i64 %call17, ptr %pte, align 8, !dbg !50
    #dbg_declare(ptr %pte, !29, !DIExpression(), !51)
  %param_types18 = load i64, ptr %param_types, align 8, !dbg !50
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !50
  %a.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !50
  %a.ptr21 = inttoptr i64 %call17 to ptr, !dbg !50
  %call22 = call i64 @ffi_lower_type(ptr %a.ptr20, ptr %a.ptr21), !dbg !50
  %call23 = call i64 @List.push(i64 %param_types18, i64 %call22), !dbg !50
  %pi24 = load i64, ptr %pi, align 8, !dbg !52
  %add = add i64 %pi24, 1, !dbg !52
  store i64 %add, ptr %pi, align 8, !dbg !52
  br label %while.cond, !dbg !52

while.end:                                        ; preds = %while.cond
  %fn_ty = alloca i64, align 8, !dbg !53
  store i64 0, ptr %fn_ty, align 8, !dbg !53
    #dbg_declare(ptr %fn_ty, !30, !DIExpression(), !54)
  %eq = icmp eq i64 %call14, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond25, label %then, label %else, !dbg !53

then:                                             ; preds = %while.end
  %ret_ty26 = load i64, ptr %ret_ty, align 8, !dbg !55
  %call27 = call i64 @vela_make_fn_type_typed(i64 %ret_ty26, i64 0, i64 0), !dbg !55
  store i64 %call27, ptr %fn_ty, align 8, !dbg !55
  br label %merge, !dbg !55

else:                                             ; preds = %while.end
  %ret_ty28 = load i64, ptr %ret_ty, align 8, !dbg !56
  %param_types29 = load i64, ptr %param_types, align 8, !dbg !56
  %call30 = call i64 @vela_make_fn_type_typed(i64 %ret_ty28, i64 %param_types29, i64 0), !dbg !56
  store i64 %call30, ptr %fn_ty, align 8, !dbg !56
  br label %merge, !dbg !56

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call27, %then ], [ %call30, %else ], !dbg !56
  %fn_val = alloca i64, align 8, !dbg !57
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !57
  %fget33 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr32), !dbg !57
  %a.ptr34 = inttoptr i64 %call to ptr, !dbg !57
  %call35 = call i64 @LLVMGetNamedFunction(i64 %fget33, ptr %a.ptr34), !dbg !57
  store i64 %call35, ptr %fn_val, align 8, !dbg !57
    #dbg_declare(ptr %fn_val, !31, !DIExpression(), !58)
  %fn_val36 = load i64, ptr %fn_val, align 8, !dbg !57
  %eq37 = icmp eq i64 %fn_val36, 0, !dbg !57
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !57
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !57
  br i1 %cond39, label %then40, label %else41, !dbg !57

then40:                                           ; preds = %merge
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !59
  %fget45 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr44), !dbg !59
  %fn_ty46 = load i64, ptr %fn_ty, align 8, !dbg !59
  %a.ptr47 = inttoptr i64 %call to ptr, !dbg !59
  %call48 = call i64 @LLVMAddFunction(i64 %fget45, ptr %a.ptr47, i64 %fn_ty46), !dbg !59
  store i64 %call48, ptr %fn_val, align 8, !dbg !59
  br label %merge42, !dbg !59

else41:                                           ; preds = %merge
  br label %merge42, !dbg !59

merge42:                                          ; preds = %else41, %then40
  %ifval49 = phi i64 [ %call48, %then40 ], [ 0, %else41 ], !dbg !59
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !59
  %fn_val51 = load i64, ptr %fn_val, align 8, !dbg !59
  %fn_ty52 = load i64, ptr %fn_ty, align 8, !dbg !59
  %call53 = call i64 @CodegenCtx.register_foreign_fn(i64 %ctx50, i64 %call, i64 %fn_val51, i64 %fn_ty52), !dbg !59
  ret void, !dbg !59
}

declare i64 @ForeignFnDecl.__field_get_name(i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.register_foreign_fn(i64, i64, i64, i64)

define void @codegen_foreign_block(ptr %0, ptr %1) !dbg !60 {
entry:
  %ctx = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %ctx, align 8, !dbg !59
  %fb = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %fb, align 8, !dbg !59
  %fb1 = load i64, ptr %fb, align 8, !dbg !66
  %call = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb1), !dbg !66
  %funcs = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %funcs, align 8, !dbg !66
    #dbg_declare(ptr %funcs, !62, !DIExpression(), !67)
  %call2 = call i64 @List.len(i64 %call), !dbg !68
  %n = alloca i64, align 8, !dbg !68
  store i64 %call2, ptr %n, align 8, !dbg !68
    #dbg_declare(ptr %n, !63, !DIExpression(), !69)
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70
    #dbg_declare(ptr %i, !64, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !72
  %lt = icmp slt i64 %i3, %call2, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !73
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !73
  %fd = alloca i64, align 8, !dbg !73
  store i64 %idx, ptr %fd, align 8, !dbg !73
    #dbg_declare(ptr %fd, !65, !DIExpression(), !74)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !73
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !73
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !73
  call void @codegen_foreign_fn(ptr %a.ptr, ptr %a.ptr6), !dbg !73
  %i7 = load i64, ptr %i, align 8, !dbg !75
  %add = add i64 %i7, 1, !dbg !75
  store i64 %add, ptr %i, align 8, !dbg !75
  br label %while.cond, !dbg !75

while.end:                                        ; preds = %while.cond
  ret void, !dbg !75
}

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

define i64 @codegen_ffi_call(ptr %0, ptr %1, ptr %2) !dbg !76 {
entry:
  %ctx = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %ctx, align 8, !dbg !75
  %fname = alloca ptr, align 8, !dbg !75
  store ptr %1, ptr %fname, align 8, !dbg !75
  %e = alloca ptr, align 8, !dbg !75
  store ptr %2, ptr %e, align 8, !dbg !75
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !85
  %fname2 = load ptr, ptr %fname, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %fname2 to i64, !dbg !85
  %call = call i64 @CodegenCtx.lookup_foreign_fn_val(i64 %ctx1, i64 %v.i64), !dbg !85
  %fn_val = alloca i64, align 8, !dbg !85
  store i64 %call, ptr %fn_val, align 8, !dbg !85
    #dbg_declare(ptr %fn_val, !78, !DIExpression(), !86)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !87
  %fname4 = load ptr, ptr %fname, align 8, !dbg !87
  %v.i645 = ptrtoint ptr %fname4 to i64, !dbg !87
  %call6 = call i64 @CodegenCtx.lookup_foreign_fn_ty(i64 %ctx3, i64 %v.i645), !dbg !87
  %fn_ty = alloca i64, align 8, !dbg !87
  store i64 %call6, ptr %fn_ty, align 8, !dbg !87
    #dbg_declare(ptr %fn_ty, !79, !DIExpression(), !88)
  %eq = icmp eq i64 %call, 0, !dbg !87
  %eq.i64 = zext i1 %eq to i64, !dbg !87
  %or.l = trunc i64 %eq.i64 to i1, !dbg !87
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !87

or.rhs:                                           ; preds = %entry
  %eq7 = icmp eq i64 %call6, 0, !dbg !87
  %eq.i648 = zext i1 %eq7 to i64, !dbg !87
  br label %or.merge, !dbg !87

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i648, %or.rhs ], !dbg !87
  %cond = trunc i64 %or to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %or.merge
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !89
  %fname10 = load ptr, ptr %fname, align 8, !dbg !89
  %v.i6411 = ptrtoint ptr %fname10 to i64, !dbg !89
  %e12 = load i64, ptr %e, align 8, !dbg !89
  %a.ptr = inttoptr i64 %ctx9 to ptr, !dbg !89
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !89
  %a.ptr14 = inttoptr i64 %e12 to ptr, !dbg !89
  %call15 = call i64 @ffi_call_fallback(ptr %a.ptr, ptr %a.ptr13, ptr %a.ptr14), !dbg !89
  ret i64 %call15, !dbg !89

else:                                             ; preds = %or.merge
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %e16 = load i64, ptr %e, align 8, !dbg !90
  %xm.ptr = inttoptr i64 %e16 to ptr, !dbg !90
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !90
  %args = alloca i64, align 8, !dbg !90
  store i64 %fget, ptr %args, align 8, !dbg !90
    #dbg_declare(ptr %args, !80, !DIExpression(), !91)
  %call17 = call i64 @List.len(i64 %fget), !dbg !92
  %arg_count = alloca i64, align 8, !dbg !92
  store i64 %call17, ptr %arg_count, align 8, !dbg !92
    #dbg_declare(ptr %arg_count, !81, !DIExpression(), !93)
  %arg_vals = alloca i64, align 8, !dbg !94
  %call18 = call i64 @List.new(), !dbg !94
  store i64 %call18, ptr %arg_vals, align 8, !dbg !94
    #dbg_declare(ptr %arg_vals, !82, !DIExpression(), !95)
  %ai = alloca i64, align 8, !dbg !96
  store i64 0, ptr %ai, align 8, !dbg !96
    #dbg_declare(ptr %ai, !83, !DIExpression(), !97)
  br label %while.cond, !dbg !98

while.cond:                                       ; preds = %merge32, %merge
  %ai19 = load i64, ptr %ai, align 8, !dbg !98
  %lt = icmp slt i64 %ai19, %call17, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond20, label %while.body, label %while.end, !dbg !98

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !99
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !99
  %ai22 = load i64, ptr %ai, align 8, !dbg !99
  %idx = call i64 @List.__index(i64 %fget, i64 %ai22), !dbg !99
  %a.ptr23 = inttoptr i64 %ctx21 to ptr, !dbg !99
  %a.ptr24 = inttoptr i64 %idx to ptr, !dbg !99
  %call25 = call i64 @codegen_expr(ptr %a.ptr23, ptr %a.ptr24), !dbg !99
  store i64 %call25, ptr %v, align 8, !dbg !99
    #dbg_declare(ptr %v, !84, !DIExpression(), !100)
  %v26 = load i64, ptr %v, align 8, !dbg !99
  %eq27 = icmp eq i64 %v26, 0, !dbg !99
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !99
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !99
  br i1 %cond29, label %then30, label %else31, !dbg !99

while.end:                                        ; preds = %while.cond
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !101
  %arg_vals42 = load i64, ptr %arg_vals, align 8, !dbg !101
  %a.ptr43 = inttoptr i64 %ctx41 to ptr, !dbg !101
  %a.ptr44 = inttoptr i64 %arg_vals42 to ptr, !dbg !101
  call void @ffi_emit_boundary_checks(ptr %a.ptr43, i64 %call6, ptr %a.ptr44, i64 %call17), !dbg !101
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !102
  %arg_vals46 = load i64, ptr %arg_vals, align 8, !dbg !102
  %a.ptr47 = inttoptr i64 %ctx45 to ptr, !dbg !102
  %a.ptr48 = inttoptr i64 %arg_vals46 to ptr, !dbg !102
  %call49 = call i64 @call_with_actual_fn_type(ptr %a.ptr47, i64 %call, i64 %call6, ptr %a.ptr48, i64 %call17), !dbg !102
  ret i64 %call49, !dbg !102

then30:                                           ; preds = %while.body
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !103
  %a.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !103
  %call35 = call i64 @codegen_target_ty_size(ptr %a.ptr34), !dbg !103
  %call36 = call i64 @LLVMConstInt(i64 %call35, i64 0, i64 0), !dbg !103
  store i64 %call36, ptr %v, align 8, !dbg !103
  br label %merge32, !dbg !103

else31:                                           ; preds = %while.body
  br label %merge32, !dbg !103

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %call36, %then30 ], [ 0, %else31 ], !dbg !103
  %arg_vals37 = load i64, ptr %arg_vals, align 8, !dbg !103
  %v38 = load i64, ptr %v, align 8, !dbg !103
  %call39 = call i64 @List.push(i64 %arg_vals37, i64 %v38), !dbg !103
  %ai40 = load i64, ptr %ai, align 8, !dbg !101
  %add = add i64 %ai40, 1, !dbg !101
  store i64 %add, ptr %ai, align 8, !dbg !101
  br label %while.cond, !dbg !101
}

declare i64 @CodegenCtx.lookup_foreign_fn_val(i64, i64)

declare i64 @CodegenCtx.lookup_foreign_fn_ty(i64, i64)

define internal i64 @ffi_call_fallback(ptr %0, ptr %1, ptr %2) !dbg !104 {
entry:
  %ctx = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %ctx, align 8, !dbg !102
  %fname = alloca ptr, align 8, !dbg !102
  store ptr %1, ptr %fname, align 8, !dbg !102
  %e = alloca ptr, align 8, !dbg !102
  store ptr %2, ptr %e, align 8, !dbg !102
  %e1 = load i64, ptr %e, align 8, !dbg !114
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !114
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !114
  %args = alloca i64, align 8, !dbg !114
  store i64 %fget, ptr %args, align 8, !dbg !114
    #dbg_declare(ptr %args, !106, !DIExpression(), !115)
  %call = call i64 @List.len(i64 %fget), !dbg !116
  %arg_count = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %arg_count, align 8, !dbg !116
    #dbg_declare(ptr %arg_count, !107, !DIExpression(), !117)
  %arg_vals = alloca i64, align 8, !dbg !118
  %call2 = call i64 @List.new(), !dbg !118
  store i64 %call2, ptr %arg_vals, align 8, !dbg !118
    #dbg_declare(ptr %arg_vals, !108, !DIExpression(), !119)
  %ai = alloca i64, align 8, !dbg !120
  store i64 0, ptr %ai, align 8, !dbg !120
    #dbg_declare(ptr %ai, !109, !DIExpression(), !121)
  br label %while.cond, !dbg !122

while.cond:                                       ; preds = %merge, %entry
  %ai3 = load i64, ptr %ai, align 8, !dbg !122
  %lt = icmp slt i64 %ai3, %call, !dbg !122
  %lt.i64 = zext i1 %lt to i64, !dbg !122
  %cond = trunc i64 %lt.i64 to i1, !dbg !122
  br i1 %cond, label %while.body, label %while.end, !dbg !122

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !123
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !123
  %ai5 = load i64, ptr %ai, align 8, !dbg !123
  %idx = call i64 @List.__index(i64 %fget, i64 %ai5), !dbg !123
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !123
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !123
  %call7 = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr6), !dbg !123
  store i64 %call7, ptr %v, align 8, !dbg !123
    #dbg_declare(ptr %v, !110, !DIExpression(), !124)
  %v8 = load i64, ptr %v, align 8, !dbg !123
  %eq = icmp eq i64 %v8, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond9, label %then, label %else, !dbg !123

while.end:                                        ; preds = %while.cond
  %existing = alloca i64, align 8, !dbg !125
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !125
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !125
  %fget20 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr19), !dbg !125
  %fname21 = load ptr, ptr %fname, align 8, !dbg !125
  %v.i64 = ptrtoint ptr %fname21 to i64, !dbg !125
  %a.ptr22 = inttoptr i64 %v.i64 to ptr, !dbg !125
  %call23 = call i64 @LLVMGetNamedFunction(i64 %fget20, ptr %a.ptr22), !dbg !125
  store i64 %call23, ptr %existing, align 8, !dbg !125
    #dbg_declare(ptr %existing, !111, !DIExpression(), !126)
  %existing24 = load i64, ptr %existing, align 8, !dbg !125
  %eq25 = icmp eq i64 %existing24, 0, !dbg !125
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !125
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !125
  br i1 %cond27, label %then28, label %else29, !dbg !125

then:                                             ; preds = %while.body
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !127
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !127
  %call12 = call i64 @codegen_target_ty_size(ptr %a.ptr11), !dbg !127
  %call13 = call i64 @LLVMConstInt(i64 %call12, i64 0, i64 0), !dbg !127
  store i64 %call13, ptr %v, align 8, !dbg !127
  br label %merge, !dbg !127

else:                                             ; preds = %while.body
  br label %merge, !dbg !127

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ], !dbg !127
  %arg_vals14 = load i64, ptr %arg_vals, align 8, !dbg !127
  %v15 = load i64, ptr %v, align 8, !dbg !127
  %call16 = call i64 @List.push(i64 %arg_vals14, i64 %v15), !dbg !127
  %ai17 = load i64, ptr %ai, align 8, !dbg !128
  %add = add i64 %ai17, 1, !dbg !128
  store i64 %add, ptr %ai, align 8, !dbg !128
  br label %while.cond, !dbg !128

then28:                                           ; preds = %while.end
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !129
  %a.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !129
  %call33 = call i64 @codegen_target_ty_size(ptr %a.ptr32), !dbg !129
  %call34 = call i64 @LLVMFunctionType(i64 %call33, i64 0, i64 0, i64 1), !dbg !129
  %ty = alloca i64, align 8, !dbg !129
  store i64 %call34, ptr %ty, align 8, !dbg !129
    #dbg_declare(ptr %ty, !112, !DIExpression(), !130)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !131
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !131
  %fget37 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr36), !dbg !131
  %fname38 = load ptr, ptr %fname, align 8, !dbg !131
  %v.i6439 = ptrtoint ptr %fname38 to i64, !dbg !131
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !131
  %call41 = call i64 @LLVMAddFunction(i64 %fget37, ptr %a.ptr40, i64 %call34), !dbg !131
  store i64 %call41, ptr %existing, align 8, !dbg !131
  br label %merge30, !dbg !131

else29:                                           ; preds = %while.end
  br label %merge30, !dbg !131

merge30:                                          ; preds = %else29, %then28
  %ifval42 = phi i64 [ %call41, %then28 ], [ 0, %else29 ], !dbg !131
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !132
  %a.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !132
  %call45 = call i64 @codegen_target_ty_size(ptr %a.ptr44), !dbg !132
  %call46 = call i64 @LLVMFunctionType(i64 %call45, i64 0, i64 0, i64 1), !dbg !132
  %fn_ty2 = alloca i64, align 8, !dbg !132
  store i64 %call46, ptr %fn_ty2, align 8, !dbg !132
    #dbg_declare(ptr %fn_ty2, !113, !DIExpression(), !133)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !134
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !134
  %fget49 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr48), !dbg !134
  %existing50 = load i64, ptr %existing, align 8, !dbg !134
  %arg_vals51 = load i64, ptr %arg_vals, align 8, !dbg !134
  %call52 = call i64 @vela_build_call(i64 %fget49, i64 %call46, i64 %existing50, i64 %arg_vals51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !134
  ret i64 %call52, !dbg !134
}

declare i64 @CallExpr.__field_get_args(i64)

define internal void @ffi_emit_boundary_checks(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !135 {
entry:
  %ctx = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %ctx, align 8, !dbg !134
  %fn_ty = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %fn_ty, align 8, !dbg !134
  %arg_vals = alloca ptr, align 8, !dbg !134
  store ptr %2, ptr %arg_vals, align 8, !dbg !134
  %total = alloca i64, align 8, !dbg !134
  store i64 %3, ptr %total, align 8, !dbg !134
  %check_fn = alloca i64, align 8, !dbg !145
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !145
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !145
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !145
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !145
  store i64 %call, ptr %check_fn, align 8, !dbg !145
    #dbg_declare(ptr %check_fn, !137, !DIExpression(), !146)
  %check_ty = alloca i64, align 8, !dbg !147
  store i64 0, ptr %check_ty, align 8, !dbg !147
    #dbg_declare(ptr %check_ty, !138, !DIExpression(), !148)
  %check_fn2 = load i64, ptr %check_fn, align 8, !dbg !147
  %eq = icmp eq i64 %check_fn2, 0, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  %cparams = alloca i64, align 8, !dbg !149
  %call3 = call i64 @List.new(), !dbg !149
  store i64 %call3, ptr %cparams, align 8, !dbg !149
    #dbg_declare(ptr %cparams, !139, !DIExpression(), !150)
  %cparams4 = load i64, ptr %cparams, align 8, !dbg !149
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !149
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !149
  %fget7 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr6), !dbg !149
  %call8 = call i64 @List.push(i64 %cparams4, i64 %fget7), !dbg !149
  %cparams9 = load i64, ptr %cparams, align 8, !dbg !149
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !149
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !149
  %fget12 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr11), !dbg !149
  %call13 = call i64 @List.push(i64 %cparams9, i64 %fget12), !dbg !149
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !151
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !151
  %fget16 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr15), !dbg !151
  %cparams17 = load i64, ptr %cparams, align 8, !dbg !151
  %call18 = call i64 @vela_make_fn_type_typed(i64 %fget16, i64 %cparams17, i64 0), !dbg !151
  store i64 %call18, ptr %check_ty, align 8, !dbg !151
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !152
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !152
  %fget21 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr20), !dbg !152
  %check_ty22 = load i64, ptr %check_ty, align 8, !dbg !152
  %call23 = call i64 @LLVMAddFunction(i64 %fget21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), i64 %check_ty22), !dbg !152
  store i64 %call23, ptr %check_fn, align 8, !dbg !152
  br label %merge, !dbg !152

else:                                             ; preds = %entry
  %cparams24 = alloca i64, align 8, !dbg !153
  %call25 = call i64 @List.new(), !dbg !153
  store i64 %call25, ptr %cparams24, align 8, !dbg !153
    #dbg_declare(ptr %cparams24, !140, !DIExpression(), !154)
  %cparams26 = load i64, ptr %cparams24, align 8, !dbg !153
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !153
  %fget29 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr28), !dbg !153
  %call30 = call i64 @List.push(i64 %cparams26, i64 %fget29), !dbg !153
  %cparams31 = load i64, ptr %cparams24, align 8, !dbg !153
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !153
  %fget34 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr33), !dbg !153
  %call35 = call i64 @List.push(i64 %cparams31, i64 %fget34), !dbg !153
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !155
  %fget38 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr37), !dbg !155
  %cparams39 = load i64, ptr %cparams24, align 8, !dbg !155
  %call40 = call i64 @vela_make_fn_type_typed(i64 %fget38, i64 %cparams39, i64 0), !dbg !155
  store i64 %call40, ptr %check_ty, align 8, !dbg !155
  br label %merge, !dbg !155

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ %call40, %else ], !dbg !155
  %ai = alloca i64, align 8, !dbg !156
  store i64 0, ptr %ai, align 8, !dbg !156
    #dbg_declare(ptr %ai, !141, !DIExpression(), !157)
  br label %while.cond, !dbg !158

while.cond:                                       ; preds = %merge55, %merge
  %ai41 = load i64, ptr %ai, align 8, !dbg !158
  %total42 = load i64, ptr %total, align 8, !dbg !158
  %lt = icmp slt i64 %ai41, %total42, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !158
  br i1 %cond43, label %while.body, label %while.end, !dbg !158

while.body:                                       ; preds = %while.cond
  %fn_ty44 = load i64, ptr %fn_ty, align 8, !dbg !159
  %ai45 = load i64, ptr %ai, align 8, !dbg !159
  %call46 = call i64 @vela_fn_type_get_param_type(i64 %fn_ty44, i64 %ai45), !dbg !159
  %pty = alloca i64, align 8, !dbg !159
  store i64 %call46, ptr %pty, align 8, !dbg !159
    #dbg_declare(ptr %pty, !142, !DIExpression(), !160)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !159
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !159
  %fget49 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr48), !dbg !159
  %eq50 = icmp eq i64 %call46, %fget49, !dbg !159
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !159
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !159
  br i1 %cond52, label %then53, label %else54, !dbg !159

while.end:                                        ; preds = %while.cond
  ret void, !dbg !161

then53:                                           ; preds = %while.body
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !162
  %arg_vals57 = load i64, ptr %arg_vals, align 8, !dbg !162
  %ai58 = load i64, ptr %ai, align 8, !dbg !162
  %idx = call i64 @List.__index(i64 %arg_vals57, i64 %ai58), !dbg !162
  %a.ptr = inttoptr i64 %ctx56 to ptr, !dbg !162
  %call59 = call i64 @ffi_int_to_ptr(ptr %a.ptr, i64 %idx), !dbg !162
  %arg_ptr = alloca i64, align 8, !dbg !162
  store i64 %call59, ptr %arg_ptr, align 8, !dbg !162
    #dbg_declare(ptr %arg_ptr, !143, !DIExpression(), !163)
  %cargs = alloca i64, align 8, !dbg !164
  %call60 = call i64 @List.new(), !dbg !164
  store i64 %call60, ptr %cargs, align 8, !dbg !164
    #dbg_declare(ptr %cargs, !144, !DIExpression(), !165)
  %cargs61 = load i64, ptr %cargs, align 8, !dbg !164
  %call62 = call i64 @List.push(i64 %cargs61, i64 %call59), !dbg !164
  %cargs63 = load i64, ptr %cargs, align 8, !dbg !164
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !164
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !164
  %fget66 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr65), !dbg !164
  %call67 = call i64 @LLVMConstInt(i64 %fget66, i64 1, i64 0), !dbg !164
  %call68 = call i64 @List.push(i64 %cargs63, i64 %call67), !dbg !164
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !164
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !164
  %fget71 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr70), !dbg !164
  %check_ty72 = load i64, ptr %check_ty, align 8, !dbg !164
  %check_fn73 = load i64, ptr %check_fn, align 8, !dbg !164
  %cargs74 = load i64, ptr %cargs, align 8, !dbg !164
  %call75 = call i64 @vela_build_call(i64 %fget71, i64 %check_ty72, i64 %check_fn73, i64 %cargs74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !164
  br label %merge55, !dbg !164

else54:                                           ; preds = %while.body
  br label %merge55, !dbg !164

merge55:                                          ; preds = %else54, %then53
  %ifval76 = phi i64 [ %call75, %then53 ], [ 0, %else54 ], !dbg !164
  %ai77 = load i64, ptr %ai, align 8, !dbg !161
  %add = add i64 %ai77, 1, !dbg !161
  store i64 %add, ptr %ai, align 8, !dbg !161
  br label %while.cond, !dbg !161
}

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

define internal i64 @ffi_int_to_ptr(ptr %0, i64 %1) !dbg !166 {
entry:
  %ctx = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %ctx, align 8, !dbg !161
  %v = alloca i64, align 8, !dbg !161
  store i64 %1, ptr %v, align 8, !dbg !161
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !167
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !167
  %v2 = load i64, ptr %v, align 8, !dbg !167
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !167
  %fget5 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr4), !dbg !167
  %call = call i64 @LLVMBuildIntToPtr(i64 %fget, i64 %v2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !167
  ret i64 %call, !dbg !167
}

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ffi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ffi_lower_type", linkageName: "ffi_lower_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 51, column: 16, scope: !2)
!6 = !DILocation(line: 53, column: 5, scope: !2)
!7 = !DILocation(line: 42, column: 33, scope: !2)
!8 = !DILocation(line: 43, column: 30, scope: !2)
!9 = !DILocation(line: 44, column: 32, scope: !2)
!10 = !DILocation(line: 49, column: 13, scope: !2)
!11 = !DILocation(line: 47, column: 17, scope: !2)
!12 = distinct !DISubprogram(name: "ffi_param_is_pointer", linkageName: "ffi_param_is_pointer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 64, column: 16, scope: !12)
!14 = !DILocation(line: 66, column: 5, scope: !12)
!15 = !DILocation(line: 61, column: 33, scope: !12)
!16 = !DILocation(line: 62, column: 30, scope: !12)
!17 = !DILocation(line: 63, column: 32, scope: !12)
!18 = distinct !DISubprogram(name: "codegen_foreign_fn", linkageName: "codegen_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31}
!20 = !DILocalVariable(name: "fname", scope: !18, file: !1, line: 72, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocalVariable(name: "fparams", scope: !18, file: !1, line: 73, type: !21)
!23 = !DILocalVariable(name: "fret", scope: !18, file: !1, line: 74, type: !21)
!24 = !DILocalVariable(name: "ret_ty", scope: !18, file: !1, line: 77, type: !21)
!25 = !DILocalVariable(name: "param_types", scope: !18, file: !1, line: 84, type: !21)
!26 = !DILocalVariable(name: "pc", scope: !18, file: !1, line: 85, type: !21)
!27 = !DILocalVariable(name: "pi", scope: !18, file: !1, line: 86, type: !21)
!28 = !DILocalVariable(name: "p", scope: !18, file: !1, line: 88, type: !21)
!29 = !DILocalVariable(name: "pte", scope: !18, file: !1, line: 89, type: !21)
!30 = !DILocalVariable(name: "fn_ty", scope: !18, file: !1, line: 97, type: !21)
!31 = !DILocalVariable(name: "fn_val", scope: !18, file: !1, line: 104, type: !21)
!32 = !DILocation(line: 72, column: 5, scope: !18)
!33 = !DILocation(line: 72, scope: !18)
!34 = !DILocation(line: 73, column: 5, scope: !18)
!35 = !DILocation(line: 73, scope: !18)
!36 = !DILocation(line: 74, column: 5, scope: !18)
!37 = !DILocation(line: 74, scope: !18)
!38 = !DILocation(line: 77, column: 5, scope: !18)
!39 = !DILocation(line: 77, scope: !18)
!40 = !DILocation(line: 79, column: 37, scope: !18)
!41 = !DILocation(line: 84, column: 5, scope: !18)
!42 = !DILocation(line: 84, scope: !18)
!43 = !DILocation(line: 85, column: 5, scope: !18)
!44 = !DILocation(line: 85, scope: !18)
!45 = !DILocation(line: 86, column: 5, scope: !18)
!46 = !DILocation(line: 86, scope: !18)
!47 = !DILocation(line: 87, column: 5, scope: !18)
!48 = !DILocation(line: 88, column: 9, scope: !18)
!49 = !DILocation(line: 88, scope: !18)
!50 = !DILocation(line: 89, column: 9, scope: !18)
!51 = !DILocation(line: 89, scope: !18)
!52 = !DILocation(line: 91, column: 12, scope: !18)
!53 = !DILocation(line: 97, column: 5, scope: !18)
!54 = !DILocation(line: 97, scope: !18)
!55 = !DILocation(line: 99, column: 15, scope: !18)
!56 = !DILocation(line: 101, column: 15, scope: !18)
!57 = !DILocation(line: 104, column: 5, scope: !18)
!58 = !DILocation(line: 104, scope: !18)
!59 = !DILocation(line: 106, column: 16, scope: !18)
!60 = distinct !DISubprogram(name: "codegen_foreign_block", linkageName: "codegen_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65}
!62 = !DILocalVariable(name: "funcs", scope: !60, file: !1, line: 114, type: !21)
!63 = !DILocalVariable(name: "n", scope: !60, file: !1, line: 115, type: !21)
!64 = !DILocalVariable(name: "i", scope: !60, file: !1, line: 116, type: !21)
!65 = !DILocalVariable(name: "fd", scope: !60, file: !1, line: 118, type: !21)
!66 = !DILocation(line: 114, column: 5, scope: !60)
!67 = !DILocation(line: 114, scope: !60)
!68 = !DILocation(line: 115, column: 5, scope: !60)
!69 = !DILocation(line: 115, scope: !60)
!70 = !DILocation(line: 116, column: 5, scope: !60)
!71 = !DILocation(line: 116, scope: !60)
!72 = !DILocation(line: 117, column: 5, scope: !60)
!73 = !DILocation(line: 118, column: 9, scope: !60)
!74 = !DILocation(line: 118, scope: !60)
!75 = !DILocation(line: 120, column: 11, scope: !60)
!76 = distinct !DISubprogram(name: "codegen_ffi_call", linkageName: "codegen_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79, !80, !81, !82, !83, !84}
!78 = !DILocalVariable(name: "fn_val", scope: !76, file: !1, line: 135, type: !21)
!79 = !DILocalVariable(name: "fn_ty", scope: !76, file: !1, line: 136, type: !21)
!80 = !DILocalVariable(name: "args", scope: !76, file: !1, line: 146, type: !21)
!81 = !DILocalVariable(name: "arg_count", scope: !76, file: !1, line: 147, type: !21)
!82 = !DILocalVariable(name: "arg_vals", scope: !76, file: !1, line: 148, type: !21)
!83 = !DILocalVariable(name: "ai", scope: !76, file: !1, line: 149, type: !21)
!84 = !DILocalVariable(name: "v", scope: !76, file: !1, line: 151, type: !21)
!85 = !DILocation(line: 135, column: 5, scope: !76)
!86 = !DILocation(line: 135, scope: !76)
!87 = !DILocation(line: 136, column: 5, scope: !76)
!88 = !DILocation(line: 136, scope: !76)
!89 = !DILocation(line: 142, column: 9, scope: !76)
!90 = !DILocation(line: 146, column: 5, scope: !76)
!91 = !DILocation(line: 146, scope: !76)
!92 = !DILocation(line: 147, column: 5, scope: !76)
!93 = !DILocation(line: 147, scope: !76)
!94 = !DILocation(line: 148, column: 5, scope: !76)
!95 = !DILocation(line: 148, scope: !76)
!96 = !DILocation(line: 149, column: 5, scope: !76)
!97 = !DILocation(line: 149, scope: !76)
!98 = !DILocation(line: 150, column: 5, scope: !76)
!99 = !DILocation(line: 151, column: 9, scope: !76)
!100 = !DILocation(line: 151, scope: !76)
!101 = !DILocation(line: 154, column: 12, scope: !76)
!102 = !DILocation(line: 166, column: 5, scope: !76)
!103 = !DILocation(line: 152, column: 23, scope: !76)
!104 = distinct !DISubprogram(name: "ffi_call_fallback", linkageName: "ffi_call_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108, !109, !110, !111, !112, !113}
!106 = !DILocalVariable(name: "args", scope: !104, file: !1, line: 172, type: !21)
!107 = !DILocalVariable(name: "arg_count", scope: !104, file: !1, line: 173, type: !21)
!108 = !DILocalVariable(name: "arg_vals", scope: !104, file: !1, line: 174, type: !21)
!109 = !DILocalVariable(name: "ai", scope: !104, file: !1, line: 175, type: !21)
!110 = !DILocalVariable(name: "v", scope: !104, file: !1, line: 177, type: !21)
!111 = !DILocalVariable(name: "existing", scope: !104, file: !1, line: 182, type: !21)
!112 = !DILocalVariable(name: "ty", scope: !104, file: !1, line: 184, type: !21)
!113 = !DILocalVariable(name: "fn_ty2", scope: !104, file: !1, line: 187, type: !21)
!114 = !DILocation(line: 172, column: 5, scope: !104)
!115 = !DILocation(line: 172, scope: !104)
!116 = !DILocation(line: 173, column: 5, scope: !104)
!117 = !DILocation(line: 173, scope: !104)
!118 = !DILocation(line: 174, column: 5, scope: !104)
!119 = !DILocation(line: 174, scope: !104)
!120 = !DILocation(line: 175, column: 5, scope: !104)
!121 = !DILocation(line: 175, scope: !104)
!122 = !DILocation(line: 176, column: 5, scope: !104)
!123 = !DILocation(line: 177, column: 9, scope: !104)
!124 = !DILocation(line: 177, scope: !104)
!125 = !DILocation(line: 182, column: 5, scope: !104)
!126 = !DILocation(line: 182, scope: !104)
!127 = !DILocation(line: 178, column: 23, scope: !104)
!128 = !DILocation(line: 180, column: 12, scope: !104)
!129 = !DILocation(line: 184, column: 9, scope: !104)
!130 = !DILocation(line: 184, scope: !104)
!131 = !DILocation(line: 185, column: 18, scope: !104)
!132 = !DILocation(line: 187, column: 5, scope: !104)
!133 = !DILocation(line: 187, scope: !104)
!134 = !DILocation(line: 188, column: 5, scope: !104)
!135 = distinct !DISubprogram(name: "ffi_emit_boundary_checks", linkageName: "ffi_emit_boundary_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140, !141, !142, !143, !144}
!137 = !DILocalVariable(name: "check_fn", scope: !135, file: !1, line: 198, type: !21)
!138 = !DILocalVariable(name: "check_ty", scope: !135, file: !1, line: 199, type: !21)
!139 = !DILocalVariable(name: "cparams", scope: !135, file: !1, line: 201, type: !21)
!140 = !DILocalVariable(name: "cparams", scope: !135, file: !1, line: 207, type: !21)
!141 = !DILocalVariable(name: "ai", scope: !135, file: !1, line: 213, type: !21)
!142 = !DILocalVariable(name: "pty", scope: !135, file: !1, line: 215, type: !21)
!143 = !DILocalVariable(name: "arg_ptr", scope: !135, file: !1, line: 218, type: !21)
!144 = !DILocalVariable(name: "cargs", scope: !135, file: !1, line: 219, type: !21)
!145 = !DILocation(line: 198, column: 5, scope: !135)
!146 = !DILocation(line: 198, scope: !135)
!147 = !DILocation(line: 199, column: 5, scope: !135)
!148 = !DILocation(line: 199, scope: !135)
!149 = !DILocation(line: 201, column: 9, scope: !135)
!150 = !DILocation(line: 201, scope: !135)
!151 = !DILocation(line: 204, column: 18, scope: !135)
!152 = !DILocation(line: 205, column: 18, scope: !135)
!153 = !DILocation(line: 207, column: 9, scope: !135)
!154 = !DILocation(line: 207, scope: !135)
!155 = !DILocation(line: 210, column: 18, scope: !135)
!156 = !DILocation(line: 213, column: 5, scope: !135)
!157 = !DILocation(line: 213, scope: !135)
!158 = !DILocation(line: 214, column: 5, scope: !135)
!159 = !DILocation(line: 215, column: 9, scope: !135)
!160 = !DILocation(line: 215, scope: !135)
!161 = !DILocation(line: 225, column: 12, scope: !135)
!162 = !DILocation(line: 218, column: 13, scope: !135)
!163 = !DILocation(line: 218, scope: !135)
!164 = !DILocation(line: 219, column: 13, scope: !135)
!165 = !DILocation(line: 219, scope: !135)
!166 = distinct !DISubprogram(name: "ffi_int_to_ptr", linkageName: "ffi_int_to_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!167 = !DILocation(line: 233, column: 5, scope: !166)
