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

declare i1 @validate_isolated_foreign_block(ptr, ptr)

declare i1 @is_capabilities_trap_foreign_fn(ptr)

declare i64 @caps_lower_inner_t_to_llvm(ptr, ptr)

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

declare ptr @TypeExpr.Ref(i64)

declare ptr @TypeExpr.Slice(i64)

declare ptr @TypeExpr.Named(i64)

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
  %fn_decl1 = load i64, ptr %fn_decl, align 8, !dbg !33
  %call = call i64 @ForeignFnDecl.__field_get_name(i64 %fn_decl1), !dbg !33
  %fname = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %fname, align 8, !dbg !33
    #dbg_declare(ptr %fname, !20, !DIExpression(), !34)
  %fn_decl2 = load i64, ptr %fn_decl, align 8, !dbg !35
  %call3 = call i64 @ForeignFnDecl.__field_get_params(i64 %fn_decl2), !dbg !35
  %fparams = alloca i64, align 8, !dbg !35
  store i64 %call3, ptr %fparams, align 8, !dbg !35
    #dbg_declare(ptr %fparams, !22, !DIExpression(), !36)
  %fn_decl4 = load i64, ptr %fn_decl, align 8, !dbg !37
  %call5 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %fn_decl4), !dbg !37
  %fret = alloca i64, align 8, !dbg !37
  store i64 %call5, ptr %fret, align 8, !dbg !37
    #dbg_declare(ptr %fret, !23, !DIExpression(), !38)
  %ret_ty = alloca i64, align 8, !dbg !39
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr = inttoptr i64 %ctx6 to ptr, !dbg !39
  %fget = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr), !dbg !39
  store i64 %fget, ptr %ret_ty, align 8, !dbg !39
    #dbg_declare(ptr %ret_ty, !24, !DIExpression(), !40)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !39
  %call7 = call i1 @is_capabilities_trap_foreign_fn(ptr %a.ptr), !dbg !39
  %p.nat = zext i1 %call7 to i64, !dbg !39
  %cond = trunc i64 %p.nat to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %match.res = alloca i64, align 8, !dbg !39
  store i64 0, ptr %match.res, align 8, !dbg !39
  %tag = and i64 %call5, 255, !dbg !39
  %tag.val = call i64 @Option.Some(), !dbg !39
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !39
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !39

else:                                             ; preds = %entry
  %match.res22 = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res22, align 8, !dbg !41
  %tag23 = and i64 %call5, 255, !dbg !41
  %tag.val26 = call i64 @Option.Some(), !dbg !41
  %match.cmp27 = icmp eq i64 %tag23, %tag.val26, !dbg !41
  br i1 %match.cmp27, label %match.arm25, label %match.next28, !dbg !41

merge:                                            ; preds = %match.end24, %match.end
  %ifval38 = phi i64 [ %match.val, %match.end ], [ %match.val37, %match.end24 ], !dbg !42
  %param_types = alloca i64, align 8, !dbg !43
  %call39 = call i64 @List.new(), !dbg !43
  store i64 %call39, ptr %param_types, align 8, !dbg !43
    #dbg_declare(ptr %param_types, !26, !DIExpression(), !44)
  %call40 = call i64 @List.len(i64 %call3), !dbg !45
  %pc = alloca i64, align 8, !dbg !45
  store i64 %call40, ptr %pc, align 8, !dbg !45
    #dbg_declare(ptr %pc, !27, !DIExpression(), !46)
  %pi = alloca i64, align 8, !dbg !47
  store i64 0, ptr %pi, align 8, !dbg !47
    #dbg_declare(ptr %pi, !28, !DIExpression(), !48)
  br label %while.cond, !dbg !49

match.end:                                        ; preds = %match.arm19, %match.next, %merge15
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  br label %merge, !dbg !41

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call5, 8, !dbg !39
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !50
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !50
  %a.ptr10 = inttoptr i64 %payload to ptr, !dbg !50
  %call11 = call i64 @caps_lower_inner_t_to_llvm(ptr %a.ptr9, ptr %a.ptr10), !dbg !50
  %inner_ty = alloca i64, align 8, !dbg !50
  store i64 %call11, ptr %inner_ty, align 8, !dbg !50
    #dbg_declare(ptr %inner_ty, !25, !DIExpression(), !51)
  %ne = icmp ne i64 %call11, 0, !dbg !50
  %ne.i64 = zext i1 %ne to i64, !dbg !50
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !50
  br i1 %cond12, label %then13, label %else14, !dbg !50

match.next:                                       ; preds = %then
  %tag.val20 = call i64 @Option.None(), !dbg !41
  %match.cmp21 = icmp eq i64 %tag, %tag.val20, !dbg !41
  br i1 %match.cmp21, label %match.arm19, label %match.end, !dbg !41

then13:                                           ; preds = %match.arm
  store i64 %call11, ptr %ret_ty, align 8, !dbg !52
  br label %merge15, !dbg !52

else14:                                           ; preds = %match.arm
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !41
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !41
  %fget18 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr17), !dbg !41
  store i64 %fget18, ptr %ret_ty, align 8, !dbg !41
  br label %merge15, !dbg !41

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %call11, %then13 ], [ %fget18, %else14 ], !dbg !41
  store i64 %ifval, ptr %match.res, align 8, !dbg !41
  br label %match.end, !dbg !41

match.arm19:                                      ; preds = %match.next
  br label %match.end, !dbg !41

match.end24:                                      ; preds = %match.arm34, %match.next28, %match.arm25
  %match.val37 = load i64, ptr %match.res22, align 8, !dbg !42
  br label %merge, !dbg !42

match.arm25:                                      ; preds = %else
  %payload29 = ashr i64 %call5, 8, !dbg !41
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !42
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !42
  %a.ptr32 = inttoptr i64 %payload29 to ptr, !dbg !42
  %call33 = call i64 @ffi_lower_type(ptr %a.ptr31, ptr %a.ptr32), !dbg !42
  store i64 %call33, ptr %ret_ty, align 8, !dbg !42
  store i64 %call33, ptr %match.res22, align 8, !dbg !42
  br label %match.end24, !dbg !42

match.next28:                                     ; preds = %else
  %tag.val35 = call i64 @Option.None(), !dbg !42
  %match.cmp36 = icmp eq i64 %tag23, %tag.val35, !dbg !42
  br i1 %match.cmp36, label %match.arm34, label %match.end24, !dbg !42

match.arm34:                                      ; preds = %match.next28
  br label %match.end24, !dbg !42

while.cond:                                       ; preds = %while.body, %merge
  %pi41 = load i64, ptr %pi, align 8, !dbg !49
  %lt = icmp slt i64 %pi41, %call40, !dbg !49
  %lt.i64 = zext i1 %lt to i64, !dbg !49
  %cond42 = trunc i64 %lt.i64 to i1, !dbg !49
  br i1 %cond42, label %while.body, label %while.end, !dbg !49

while.body:                                       ; preds = %while.cond
  %pi43 = load i64, ptr %pi, align 8, !dbg !53
  %idx = call i64 @List.__index(i64 %call3, i64 %pi43), !dbg !53
  %p = alloca i64, align 8, !dbg !53
  store i64 %idx, ptr %p, align 8, !dbg !53
    #dbg_declare(ptr %p, !29, !DIExpression(), !54)
  %call44 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !55
  %pte = alloca i64, align 8, !dbg !55
  store i64 %call44, ptr %pte, align 8, !dbg !55
    #dbg_declare(ptr %pte, !30, !DIExpression(), !56)
  %param_types45 = load i64, ptr %param_types, align 8, !dbg !55
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !55
  %a.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !55
  %a.ptr48 = inttoptr i64 %call44 to ptr, !dbg !55
  %call49 = call i64 @ffi_lower_type(ptr %a.ptr47, ptr %a.ptr48), !dbg !55
  %call50 = call i64 @List.push(i64 %param_types45, i64 %call49), !dbg !55
  %pi51 = load i64, ptr %pi, align 8, !dbg !57
  %add = add i64 %pi51, 1, !dbg !57
  store i64 %add, ptr %pi, align 8, !dbg !57
  br label %while.cond, !dbg !57

while.end:                                        ; preds = %while.cond
  %fn_ty = alloca i64, align 8, !dbg !58
  store i64 0, ptr %fn_ty, align 8, !dbg !58
    #dbg_declare(ptr %fn_ty, !31, !DIExpression(), !59)
  %eq = icmp eq i64 %call40, 0, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond52 = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond52, label %then53, label %else54, !dbg !58

then53:                                           ; preds = %while.end
  %ret_ty56 = load i64, ptr %ret_ty, align 8, !dbg !60
  %call57 = call i64 @vela_make_fn_type_typed(i64 %ret_ty56, i64 0, i64 0), !dbg !60
  store i64 %call57, ptr %fn_ty, align 8, !dbg !60
  br label %merge55, !dbg !60

else54:                                           ; preds = %while.end
  %ret_ty58 = load i64, ptr %ret_ty, align 8, !dbg !61
  %param_types59 = load i64, ptr %param_types, align 8, !dbg !61
  %call60 = call i64 @vela_make_fn_type_typed(i64 %ret_ty58, i64 %param_types59, i64 0), !dbg !61
  store i64 %call60, ptr %fn_ty, align 8, !dbg !61
  br label %merge55, !dbg !61

merge55:                                          ; preds = %else54, %then53
  %ifval61 = phi i64 [ %call57, %then53 ], [ %call60, %else54 ], !dbg !61
  %fn_val = alloca i64, align 8, !dbg !62
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !62
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !62
  %fget64 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr63), !dbg !62
  %a.ptr65 = inttoptr i64 %call to ptr, !dbg !62
  %call66 = call i64 @LLVMGetNamedFunction(i64 %fget64, ptr %a.ptr65), !dbg !62
  store i64 %call66, ptr %fn_val, align 8, !dbg !62
    #dbg_declare(ptr %fn_val, !32, !DIExpression(), !63)
  %fn_val67 = load i64, ptr %fn_val, align 8, !dbg !62
  %eq68 = icmp eq i64 %fn_val67, 0, !dbg !62
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !62
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !62
  br i1 %cond70, label %then71, label %else72, !dbg !62

then71:                                           ; preds = %merge55
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !64
  %xm.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !64
  %fget76 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr75), !dbg !64
  %fn_ty77 = load i64, ptr %fn_ty, align 8, !dbg !64
  %a.ptr78 = inttoptr i64 %call to ptr, !dbg !64
  %call79 = call i64 @LLVMAddFunction(i64 %fget76, ptr %a.ptr78, i64 %fn_ty77), !dbg !64
  store i64 %call79, ptr %fn_val, align 8, !dbg !64
  br label %merge73, !dbg !64

else72:                                           ; preds = %merge55
  br label %merge73, !dbg !64

merge73:                                          ; preds = %else72, %then71
  %ifval80 = phi i64 [ %call79, %then71 ], [ 0, %else72 ], !dbg !64
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !64
  %fn_val82 = load i64, ptr %fn_val, align 8, !dbg !64
  %fn_ty83 = load i64, ptr %fn_ty, align 8, !dbg !64
  %call84 = call i64 @CodegenCtx.register_foreign_fn(i64 %ctx81, i64 %call, i64 %fn_val82, i64 %fn_ty83), !dbg !64
  ret void, !dbg !64
}

declare i64 @ForeignFnDecl.__field_get_name(i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @Option.Some()

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @Option.None()

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.register_foreign_fn(i64, i64, i64, i64)

define void @codegen_foreign_block(ptr %0, ptr %1) !dbg !65 {
entry:
  %ctx = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %ctx, align 8, !dbg !64
  %fb = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %fb, align 8, !dbg !64
  %fb1 = load i64, ptr %fb, align 8, !dbg !71
  %call = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb1), !dbg !71
  %funcs = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %funcs, align 8, !dbg !71
    #dbg_declare(ptr %funcs, !67, !DIExpression(), !72)
  %call2 = call i64 @List.len(i64 %call), !dbg !73
  %n = alloca i64, align 8, !dbg !73
  store i64 %call2, ptr %n, align 8, !dbg !73
    #dbg_declare(ptr %n, !68, !DIExpression(), !74)
  %i = alloca i64, align 8, !dbg !75
  store i64 0, ptr %i, align 8, !dbg !75
    #dbg_declare(ptr %i, !69, !DIExpression(), !76)
  br label %while.cond, !dbg !77

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !77
  %lt = icmp slt i64 %i3, %call2, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond, label %while.body, label %while.end, !dbg !77

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !78
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !78
  %fd = alloca i64, align 8, !dbg !78
  store i64 %idx, ptr %fd, align 8, !dbg !78
    #dbg_declare(ptr %fd, !70, !DIExpression(), !79)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !78
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !78
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !78
  call void @codegen_foreign_fn(ptr %a.ptr, ptr %a.ptr6), !dbg !78
  %i7 = load i64, ptr %i, align 8, !dbg !80
  %add = add i64 %i7, 1, !dbg !80
  store i64 %add, ptr %i, align 8, !dbg !80
  br label %while.cond, !dbg !80

while.end:                                        ; preds = %while.cond
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !80
  %fb9 = load i64, ptr %fb, align 8, !dbg !80
  %call10 = call i64 @CodegenCtx.register_isolated_foreign_block(i64 %ctx8, i64 %fb9), !dbg !80
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !80
  %fb12 = load i64, ptr %fb, align 8, !dbg !80
  %a.ptr13 = inttoptr i64 %ctx11 to ptr, !dbg !80
  %a.ptr14 = inttoptr i64 %fb12 to ptr, !dbg !80
  %call15 = call i1 @validate_isolated_foreign_block(ptr %a.ptr13, ptr %a.ptr14), !dbg !80
  %p.nat = zext i1 %call15 to i64, !dbg !80
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !80
  %fb17 = load i64, ptr %fb, align 8, !dbg !80
  %call18 = call i64 @CodegenCtx.register_capabilities_foreign_block(i64 %ctx16, i64 %fb17), !dbg !80
  ret void, !dbg !80
}

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @CodegenCtx.register_isolated_foreign_block(i64, i64)

declare i64 @CodegenCtx.register_capabilities_foreign_block(i64, i64)

define i64 @codegen_ffi_call(ptr %0, ptr %1, ptr %2) !dbg !81 {
entry:
  %ctx = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %ctx, align 8, !dbg !80
  %fname = alloca ptr, align 8, !dbg !80
  store ptr %1, ptr %fname, align 8, !dbg !80
  %e = alloca ptr, align 8, !dbg !80
  store ptr %2, ptr %e, align 8, !dbg !80
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !90
  %fname2 = load ptr, ptr %fname, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %fname2 to i64, !dbg !90
  %call = call i64 @CodegenCtx.lookup_foreign_fn_val(i64 %ctx1, i64 %v.i64), !dbg !90
  %fn_val = alloca i64, align 8, !dbg !90
  store i64 %call, ptr %fn_val, align 8, !dbg !90
    #dbg_declare(ptr %fn_val, !83, !DIExpression(), !91)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !92
  %fname4 = load ptr, ptr %fname, align 8, !dbg !92
  %v.i645 = ptrtoint ptr %fname4 to i64, !dbg !92
  %call6 = call i64 @CodegenCtx.lookup_foreign_fn_ty(i64 %ctx3, i64 %v.i645), !dbg !92
  %fn_ty = alloca i64, align 8, !dbg !92
  store i64 %call6, ptr %fn_ty, align 8, !dbg !92
    #dbg_declare(ptr %fn_ty, !84, !DIExpression(), !93)
  %eq = icmp eq i64 %call, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %or.l = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !92

or.rhs:                                           ; preds = %entry
  %eq7 = icmp eq i64 %call6, 0, !dbg !92
  %eq.i648 = zext i1 %eq7 to i64, !dbg !92
  br label %or.merge, !dbg !92

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i648, %or.rhs ], !dbg !92
  %cond = trunc i64 %or to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %or.merge
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !94
  %fname10 = load ptr, ptr %fname, align 8, !dbg !94
  %v.i6411 = ptrtoint ptr %fname10 to i64, !dbg !94
  %e12 = load i64, ptr %e, align 8, !dbg !94
  %a.ptr = inttoptr i64 %ctx9 to ptr, !dbg !94
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !94
  %a.ptr14 = inttoptr i64 %e12 to ptr, !dbg !94
  %call15 = call i64 @ffi_call_fallback(ptr %a.ptr, ptr %a.ptr13, ptr %a.ptr14), !dbg !94
  ret i64 %call15, !dbg !94

else:                                             ; preds = %or.merge
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %e16 = load i64, ptr %e, align 8, !dbg !95
  %xm.ptr = inttoptr i64 %e16 to ptr, !dbg !95
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !95
  %args = alloca i64, align 8, !dbg !95
  store i64 %fget, ptr %args, align 8, !dbg !95
    #dbg_declare(ptr %args, !85, !DIExpression(), !96)
  %call17 = call i64 @List.len(i64 %fget), !dbg !97
  %arg_count = alloca i64, align 8, !dbg !97
  store i64 %call17, ptr %arg_count, align 8, !dbg !97
    #dbg_declare(ptr %arg_count, !86, !DIExpression(), !98)
  %arg_vals = alloca i64, align 8, !dbg !99
  %call18 = call i64 @List.new(), !dbg !99
  store i64 %call18, ptr %arg_vals, align 8, !dbg !99
    #dbg_declare(ptr %arg_vals, !87, !DIExpression(), !100)
  %ai = alloca i64, align 8, !dbg !101
  store i64 0, ptr %ai, align 8, !dbg !101
    #dbg_declare(ptr %ai, !88, !DIExpression(), !102)
  br label %while.cond, !dbg !103

while.cond:                                       ; preds = %merge32, %merge
  %ai19 = load i64, ptr %ai, align 8, !dbg !103
  %lt = icmp slt i64 %ai19, %call17, !dbg !103
  %lt.i64 = zext i1 %lt to i64, !dbg !103
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !103
  br i1 %cond20, label %while.body, label %while.end, !dbg !103

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !104
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !104
  %ai22 = load i64, ptr %ai, align 8, !dbg !104
  %idx = call i64 @List.__index(i64 %fget, i64 %ai22), !dbg !104
  %a.ptr23 = inttoptr i64 %ctx21 to ptr, !dbg !104
  %a.ptr24 = inttoptr i64 %idx to ptr, !dbg !104
  %call25 = call i64 @codegen_expr(ptr %a.ptr23, ptr %a.ptr24), !dbg !104
  store i64 %call25, ptr %v, align 8, !dbg !104
    #dbg_declare(ptr %v, !89, !DIExpression(), !105)
  %v26 = load i64, ptr %v, align 8, !dbg !104
  %eq27 = icmp eq i64 %v26, 0, !dbg !104
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !104
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !104
  br i1 %cond29, label %then30, label %else31, !dbg !104

while.end:                                        ; preds = %while.cond
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !106
  %arg_vals42 = load i64, ptr %arg_vals, align 8, !dbg !106
  %a.ptr43 = inttoptr i64 %ctx41 to ptr, !dbg !106
  %a.ptr44 = inttoptr i64 %arg_vals42 to ptr, !dbg !106
  call void @ffi_emit_boundary_checks(ptr %a.ptr43, i64 %call6, ptr %a.ptr44, i64 %call17), !dbg !106
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !107
  %arg_vals46 = load i64, ptr %arg_vals, align 8, !dbg !107
  %a.ptr47 = inttoptr i64 %ctx45 to ptr, !dbg !107
  %a.ptr48 = inttoptr i64 %arg_vals46 to ptr, !dbg !107
  %call49 = call i64 @call_with_actual_fn_type(ptr %a.ptr47, i64 %call, i64 %call6, ptr %a.ptr48, i64 %call17), !dbg !107
  ret i64 %call49, !dbg !107

then30:                                           ; preds = %while.body
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !108
  %a.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !108
  %call35 = call i64 @codegen_target_ty_size(ptr %a.ptr34), !dbg !108
  %call36 = call i64 @LLVMConstInt(i64 %call35, i64 0, i64 0), !dbg !108
  store i64 %call36, ptr %v, align 8, !dbg !108
  br label %merge32, !dbg !108

else31:                                           ; preds = %while.body
  br label %merge32, !dbg !108

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %call36, %then30 ], [ 0, %else31 ], !dbg !108
  %arg_vals37 = load i64, ptr %arg_vals, align 8, !dbg !108
  %v38 = load i64, ptr %v, align 8, !dbg !108
  %call39 = call i64 @List.push(i64 %arg_vals37, i64 %v38), !dbg !108
  %ai40 = load i64, ptr %ai, align 8, !dbg !106
  %add = add i64 %ai40, 1, !dbg !106
  store i64 %add, ptr %ai, align 8, !dbg !106
  br label %while.cond, !dbg !106
}

declare i64 @CodegenCtx.lookup_foreign_fn_val(i64, i64)

declare i64 @CodegenCtx.lookup_foreign_fn_ty(i64, i64)

define internal i64 @ffi_call_fallback(ptr %0, ptr %1, ptr %2) !dbg !109 {
entry:
  %ctx = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %ctx, align 8, !dbg !107
  %fname = alloca ptr, align 8, !dbg !107
  store ptr %1, ptr %fname, align 8, !dbg !107
  %e = alloca ptr, align 8, !dbg !107
  store ptr %2, ptr %e, align 8, !dbg !107
  %e1 = load i64, ptr %e, align 8, !dbg !119
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !119
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !119
  %args = alloca i64, align 8, !dbg !119
  store i64 %fget, ptr %args, align 8, !dbg !119
    #dbg_declare(ptr %args, !111, !DIExpression(), !120)
  %call = call i64 @List.len(i64 %fget), !dbg !121
  %arg_count = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %arg_count, align 8, !dbg !121
    #dbg_declare(ptr %arg_count, !112, !DIExpression(), !122)
  %arg_vals = alloca i64, align 8, !dbg !123
  %call2 = call i64 @List.new(), !dbg !123
  store i64 %call2, ptr %arg_vals, align 8, !dbg !123
    #dbg_declare(ptr %arg_vals, !113, !DIExpression(), !124)
  %ai = alloca i64, align 8, !dbg !125
  store i64 0, ptr %ai, align 8, !dbg !125
    #dbg_declare(ptr %ai, !114, !DIExpression(), !126)
  br label %while.cond, !dbg !127

while.cond:                                       ; preds = %merge, %entry
  %ai3 = load i64, ptr %ai, align 8, !dbg !127
  %lt = icmp slt i64 %ai3, %call, !dbg !127
  %lt.i64 = zext i1 %lt to i64, !dbg !127
  %cond = trunc i64 %lt.i64 to i1, !dbg !127
  br i1 %cond, label %while.body, label %while.end, !dbg !127

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !128
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !128
  %ai5 = load i64, ptr %ai, align 8, !dbg !128
  %idx = call i64 @List.__index(i64 %fget, i64 %ai5), !dbg !128
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !128
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !128
  %call7 = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr6), !dbg !128
  store i64 %call7, ptr %v, align 8, !dbg !128
    #dbg_declare(ptr %v, !115, !DIExpression(), !129)
  %v8 = load i64, ptr %v, align 8, !dbg !128
  %eq = icmp eq i64 %v8, 0, !dbg !128
  %eq.i64 = zext i1 %eq to i64, !dbg !128
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !128
  br i1 %cond9, label %then, label %else, !dbg !128

while.end:                                        ; preds = %while.cond
  %existing = alloca i64, align 8, !dbg !130
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !130
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !130
  %fget20 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr19), !dbg !130
  %fname21 = load ptr, ptr %fname, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %fname21 to i64, !dbg !130
  %a.ptr22 = inttoptr i64 %v.i64 to ptr, !dbg !130
  %call23 = call i64 @LLVMGetNamedFunction(i64 %fget20, ptr %a.ptr22), !dbg !130
  store i64 %call23, ptr %existing, align 8, !dbg !130
    #dbg_declare(ptr %existing, !116, !DIExpression(), !131)
  %existing24 = load i64, ptr %existing, align 8, !dbg !130
  %eq25 = icmp eq i64 %existing24, 0, !dbg !130
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !130
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !130
  br i1 %cond27, label %then28, label %else29, !dbg !130

then:                                             ; preds = %while.body
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !132
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !132
  %call12 = call i64 @codegen_target_ty_size(ptr %a.ptr11), !dbg !132
  %call13 = call i64 @LLVMConstInt(i64 %call12, i64 0, i64 0), !dbg !132
  store i64 %call13, ptr %v, align 8, !dbg !132
  br label %merge, !dbg !132

else:                                             ; preds = %while.body
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ], !dbg !132
  %arg_vals14 = load i64, ptr %arg_vals, align 8, !dbg !132
  %v15 = load i64, ptr %v, align 8, !dbg !132
  %call16 = call i64 @List.push(i64 %arg_vals14, i64 %v15), !dbg !132
  %ai17 = load i64, ptr %ai, align 8, !dbg !133
  %add = add i64 %ai17, 1, !dbg !133
  store i64 %add, ptr %ai, align 8, !dbg !133
  br label %while.cond, !dbg !133

then28:                                           ; preds = %while.end
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !134
  %a.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !134
  %call33 = call i64 @codegen_target_ty_size(ptr %a.ptr32), !dbg !134
  %call34 = call i64 @LLVMFunctionType(i64 %call33, i64 0, i64 0, i64 1), !dbg !134
  %ty = alloca i64, align 8, !dbg !134
  store i64 %call34, ptr %ty, align 8, !dbg !134
    #dbg_declare(ptr %ty, !117, !DIExpression(), !135)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !136
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !136
  %fget37 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr36), !dbg !136
  %fname38 = load ptr, ptr %fname, align 8, !dbg !136
  %v.i6439 = ptrtoint ptr %fname38 to i64, !dbg !136
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !136
  %call41 = call i64 @LLVMAddFunction(i64 %fget37, ptr %a.ptr40, i64 %call34), !dbg !136
  store i64 %call41, ptr %existing, align 8, !dbg !136
  br label %merge30, !dbg !136

else29:                                           ; preds = %while.end
  br label %merge30, !dbg !136

merge30:                                          ; preds = %else29, %then28
  %ifval42 = phi i64 [ %call41, %then28 ], [ 0, %else29 ], !dbg !136
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !137
  %a.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !137
  %call45 = call i64 @codegen_target_ty_size(ptr %a.ptr44), !dbg !137
  %call46 = call i64 @LLVMFunctionType(i64 %call45, i64 0, i64 0, i64 1), !dbg !137
  %fn_ty2 = alloca i64, align 8, !dbg !137
  store i64 %call46, ptr %fn_ty2, align 8, !dbg !137
    #dbg_declare(ptr %fn_ty2, !118, !DIExpression(), !138)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !139
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !139
  %fget49 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr48), !dbg !139
  %existing50 = load i64, ptr %existing, align 8, !dbg !139
  %arg_vals51 = load i64, ptr %arg_vals, align 8, !dbg !139
  %call52 = call i64 @vela_build_call(i64 %fget49, i64 %call46, i64 %existing50, i64 %arg_vals51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !139
  ret i64 %call52, !dbg !139
}

declare i64 @CallExpr.__field_get_args(i64)

define internal void @ffi_emit_boundary_checks(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !140 {
entry:
  %ctx = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %ctx, align 8, !dbg !139
  %fn_ty = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %fn_ty, align 8, !dbg !139
  %arg_vals = alloca ptr, align 8, !dbg !139
  store ptr %2, ptr %arg_vals, align 8, !dbg !139
  %total = alloca i64, align 8, !dbg !139
  store i64 %3, ptr %total, align 8, !dbg !139
  %check_fn = alloca i64, align 8, !dbg !150
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !150
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !150
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !150
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !150
  store i64 %call, ptr %check_fn, align 8, !dbg !150
    #dbg_declare(ptr %check_fn, !142, !DIExpression(), !151)
  %check_ty = alloca i64, align 8, !dbg !152
  store i64 0, ptr %check_ty, align 8, !dbg !152
    #dbg_declare(ptr %check_ty, !143, !DIExpression(), !153)
  %check_fn2 = load i64, ptr %check_fn, align 8, !dbg !152
  %eq = icmp eq i64 %check_fn2, 0, !dbg !152
  %eq.i64 = zext i1 %eq to i64, !dbg !152
  %cond = trunc i64 %eq.i64 to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

then:                                             ; preds = %entry
  %cparams = alloca i64, align 8, !dbg !154
  %call3 = call i64 @List.new(), !dbg !154
  store i64 %call3, ptr %cparams, align 8, !dbg !154
    #dbg_declare(ptr %cparams, !144, !DIExpression(), !155)
  %cparams4 = load i64, ptr %cparams, align 8, !dbg !154
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !154
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !154
  %fget7 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr6), !dbg !154
  %call8 = call i64 @List.push(i64 %cparams4, i64 %fget7), !dbg !154
  %cparams9 = load i64, ptr %cparams, align 8, !dbg !154
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !154
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !154
  %fget12 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr11), !dbg !154
  %call13 = call i64 @List.push(i64 %cparams9, i64 %fget12), !dbg !154
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !156
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !156
  %fget16 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr15), !dbg !156
  %cparams17 = load i64, ptr %cparams, align 8, !dbg !156
  %call18 = call i64 @vela_make_fn_type_typed(i64 %fget16, i64 %cparams17, i64 0), !dbg !156
  store i64 %call18, ptr %check_ty, align 8, !dbg !156
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !157
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !157
  %fget21 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr20), !dbg !157
  %check_ty22 = load i64, ptr %check_ty, align 8, !dbg !157
  %call23 = call i64 @LLVMAddFunction(i64 %fget21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), i64 %check_ty22), !dbg !157
  store i64 %call23, ptr %check_fn, align 8, !dbg !157
  br label %merge, !dbg !157

else:                                             ; preds = %entry
  %cparams24 = alloca i64, align 8, !dbg !158
  %call25 = call i64 @List.new(), !dbg !158
  store i64 %call25, ptr %cparams24, align 8, !dbg !158
    #dbg_declare(ptr %cparams24, !145, !DIExpression(), !159)
  %cparams26 = load i64, ptr %cparams24, align 8, !dbg !158
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !158
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !158
  %fget29 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr28), !dbg !158
  %call30 = call i64 @List.push(i64 %cparams26, i64 %fget29), !dbg !158
  %cparams31 = load i64, ptr %cparams24, align 8, !dbg !158
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !158
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !158
  %fget34 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr33), !dbg !158
  %call35 = call i64 @List.push(i64 %cparams31, i64 %fget34), !dbg !158
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !160
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !160
  %fget38 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr37), !dbg !160
  %cparams39 = load i64, ptr %cparams24, align 8, !dbg !160
  %call40 = call i64 @vela_make_fn_type_typed(i64 %fget38, i64 %cparams39, i64 0), !dbg !160
  store i64 %call40, ptr %check_ty, align 8, !dbg !160
  br label %merge, !dbg !160

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ %call40, %else ], !dbg !160
  %ai = alloca i64, align 8, !dbg !161
  store i64 0, ptr %ai, align 8, !dbg !161
    #dbg_declare(ptr %ai, !146, !DIExpression(), !162)
  br label %while.cond, !dbg !163

while.cond:                                       ; preds = %merge55, %merge
  %ai41 = load i64, ptr %ai, align 8, !dbg !163
  %total42 = load i64, ptr %total, align 8, !dbg !163
  %lt = icmp slt i64 %ai41, %total42, !dbg !163
  %lt.i64 = zext i1 %lt to i64, !dbg !163
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !163
  br i1 %cond43, label %while.body, label %while.end, !dbg !163

while.body:                                       ; preds = %while.cond
  %fn_ty44 = load i64, ptr %fn_ty, align 8, !dbg !164
  %ai45 = load i64, ptr %ai, align 8, !dbg !164
  %call46 = call i64 @vela_fn_type_get_param_type(i64 %fn_ty44, i64 %ai45), !dbg !164
  %pty = alloca i64, align 8, !dbg !164
  store i64 %call46, ptr %pty, align 8, !dbg !164
    #dbg_declare(ptr %pty, !147, !DIExpression(), !165)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !164
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !164
  %fget49 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr48), !dbg !164
  %eq50 = icmp eq i64 %call46, %fget49, !dbg !164
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !164
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !164
  br i1 %cond52, label %then53, label %else54, !dbg !164

while.end:                                        ; preds = %while.cond
  ret void, !dbg !166

then53:                                           ; preds = %while.body
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !167
  %arg_vals57 = load i64, ptr %arg_vals, align 8, !dbg !167
  %ai58 = load i64, ptr %ai, align 8, !dbg !167
  %idx = call i64 @List.__index(i64 %arg_vals57, i64 %ai58), !dbg !167
  %a.ptr = inttoptr i64 %ctx56 to ptr, !dbg !167
  %call59 = call i64 @ffi_int_to_ptr(ptr %a.ptr, i64 %idx), !dbg !167
  %arg_ptr = alloca i64, align 8, !dbg !167
  store i64 %call59, ptr %arg_ptr, align 8, !dbg !167
    #dbg_declare(ptr %arg_ptr, !148, !DIExpression(), !168)
  %cargs = alloca i64, align 8, !dbg !169
  %call60 = call i64 @List.new(), !dbg !169
  store i64 %call60, ptr %cargs, align 8, !dbg !169
    #dbg_declare(ptr %cargs, !149, !DIExpression(), !170)
  %cargs61 = load i64, ptr %cargs, align 8, !dbg !169
  %call62 = call i64 @List.push(i64 %cargs61, i64 %call59), !dbg !169
  %cargs63 = load i64, ptr %cargs, align 8, !dbg !169
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !169
  %fget66 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr65), !dbg !169
  %call67 = call i64 @LLVMConstInt(i64 %fget66, i64 1, i64 0), !dbg !169
  %call68 = call i64 @List.push(i64 %cargs63, i64 %call67), !dbg !169
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !169
  %fget71 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr70), !dbg !169
  %check_ty72 = load i64, ptr %check_ty, align 8, !dbg !169
  %check_fn73 = load i64, ptr %check_fn, align 8, !dbg !169
  %cargs74 = load i64, ptr %cargs, align 8, !dbg !169
  %call75 = call i64 @vela_build_call(i64 %fget71, i64 %check_ty72, i64 %check_fn73, i64 %cargs74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !169
  br label %merge55, !dbg !169

else54:                                           ; preds = %while.body
  br label %merge55, !dbg !169

merge55:                                          ; preds = %else54, %then53
  %ifval76 = phi i64 [ %call75, %then53 ], [ 0, %else54 ], !dbg !169
  %ai77 = load i64, ptr %ai, align 8, !dbg !166
  %add = add i64 %ai77, 1, !dbg !166
  store i64 %add, ptr %ai, align 8, !dbg !166
  br label %while.cond, !dbg !166
}

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

define internal i64 @ffi_int_to_ptr(ptr %0, i64 %1) !dbg !171 {
entry:
  %ctx = alloca ptr, align 8, !dbg !166
  store ptr %0, ptr %ctx, align 8, !dbg !166
  %v = alloca i64, align 8, !dbg !166
  store i64 %1, ptr %v, align 8, !dbg !166
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !172
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !172
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !172
  %v2 = load i64, ptr %v, align 8, !dbg !172
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !172
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !172
  %fget5 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr4), !dbg !172
  %call = call i64 @LLVMBuildIntToPtr(i64 %fget, i64 %v2, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !172
  ret i64 %call, !dbg !172
}

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ffi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ffi_lower_type", linkageName: "ffi_lower_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 58, column: 16, scope: !2)
!6 = !DILocation(line: 60, column: 5, scope: !2)
!7 = !DILocation(line: 49, column: 33, scope: !2)
!8 = !DILocation(line: 50, column: 30, scope: !2)
!9 = !DILocation(line: 51, column: 32, scope: !2)
!10 = !DILocation(line: 56, column: 13, scope: !2)
!11 = !DILocation(line: 54, column: 17, scope: !2)
!12 = distinct !DISubprogram(name: "ffi_param_is_pointer", linkageName: "ffi_param_is_pointer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 71, column: 16, scope: !12)
!14 = !DILocation(line: 73, column: 5, scope: !12)
!15 = !DILocation(line: 68, column: 33, scope: !12)
!16 = !DILocation(line: 69, column: 30, scope: !12)
!17 = !DILocation(line: 70, column: 32, scope: !12)
!18 = distinct !DISubprogram(name: "codegen_foreign_fn", linkageName: "codegen_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32}
!20 = !DILocalVariable(name: "fname", scope: !18, file: !1, line: 79, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocalVariable(name: "fparams", scope: !18, file: !1, line: 80, type: !21)
!23 = !DILocalVariable(name: "fret", scope: !18, file: !1, line: 81, type: !21)
!24 = !DILocalVariable(name: "ret_ty", scope: !18, file: !1, line: 86, type: !21)
!25 = !DILocalVariable(name: "inner_ty", scope: !18, file: !1, line: 90, type: !21)
!26 = !DILocalVariable(name: "param_types", scope: !18, file: !1, line: 107, type: !21)
!27 = !DILocalVariable(name: "pc", scope: !18, file: !1, line: 108, type: !21)
!28 = !DILocalVariable(name: "pi", scope: !18, file: !1, line: 109, type: !21)
!29 = !DILocalVariable(name: "p", scope: !18, file: !1, line: 111, type: !21)
!30 = !DILocalVariable(name: "pte", scope: !18, file: !1, line: 112, type: !21)
!31 = !DILocalVariable(name: "fn_ty", scope: !18, file: !1, line: 120, type: !21)
!32 = !DILocalVariable(name: "fn_val", scope: !18, file: !1, line: 127, type: !21)
!33 = !DILocation(line: 79, column: 5, scope: !18)
!34 = !DILocation(line: 79, scope: !18)
!35 = !DILocation(line: 80, column: 5, scope: !18)
!36 = !DILocation(line: 80, scope: !18)
!37 = !DILocation(line: 81, column: 5, scope: !18)
!38 = !DILocation(line: 81, scope: !18)
!39 = !DILocation(line: 86, column: 5, scope: !18)
!40 = !DILocation(line: 86, scope: !18)
!41 = !DILocation(line: 94, column: 28, scope: !18)
!42 = !DILocation(line: 101, column: 41, scope: !18)
!43 = !DILocation(line: 107, column: 5, scope: !18)
!44 = !DILocation(line: 107, scope: !18)
!45 = !DILocation(line: 108, column: 5, scope: !18)
!46 = !DILocation(line: 108, scope: !18)
!47 = !DILocation(line: 109, column: 5, scope: !18)
!48 = !DILocation(line: 109, scope: !18)
!49 = !DILocation(line: 110, column: 5, scope: !18)
!50 = !DILocation(line: 90, column: 17, scope: !18)
!51 = !DILocation(line: 90, scope: !18)
!52 = !DILocation(line: 92, column: 28, scope: !18)
!53 = !DILocation(line: 111, column: 9, scope: !18)
!54 = !DILocation(line: 111, scope: !18)
!55 = !DILocation(line: 112, column: 9, scope: !18)
!56 = !DILocation(line: 112, scope: !18)
!57 = !DILocation(line: 114, column: 12, scope: !18)
!58 = !DILocation(line: 120, column: 5, scope: !18)
!59 = !DILocation(line: 120, scope: !18)
!60 = !DILocation(line: 122, column: 15, scope: !18)
!61 = !DILocation(line: 124, column: 15, scope: !18)
!62 = !DILocation(line: 127, column: 5, scope: !18)
!63 = !DILocation(line: 127, scope: !18)
!64 = !DILocation(line: 129, column: 16, scope: !18)
!65 = distinct !DISubprogram(name: "codegen_foreign_block", linkageName: "codegen_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69, !70}
!67 = !DILocalVariable(name: "funcs", scope: !65, file: !1, line: 137, type: !21)
!68 = !DILocalVariable(name: "n", scope: !65, file: !1, line: 138, type: !21)
!69 = !DILocalVariable(name: "i", scope: !65, file: !1, line: 139, type: !21)
!70 = !DILocalVariable(name: "fd", scope: !65, file: !1, line: 141, type: !21)
!71 = !DILocation(line: 137, column: 5, scope: !65)
!72 = !DILocation(line: 137, scope: !65)
!73 = !DILocation(line: 138, column: 5, scope: !65)
!74 = !DILocation(line: 138, scope: !65)
!75 = !DILocation(line: 139, column: 5, scope: !65)
!76 = !DILocation(line: 139, scope: !65)
!77 = !DILocation(line: 140, column: 5, scope: !65)
!78 = !DILocation(line: 141, column: 9, scope: !65)
!79 = !DILocation(line: 141, scope: !65)
!80 = !DILocation(line: 143, column: 11, scope: !65)
!81 = distinct !DISubprogram(name: "codegen_ffi_call", linkageName: "codegen_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86, !87, !88, !89}
!83 = !DILocalVariable(name: "fn_val", scope: !81, file: !1, line: 165, type: !21)
!84 = !DILocalVariable(name: "fn_ty", scope: !81, file: !1, line: 166, type: !21)
!85 = !DILocalVariable(name: "args", scope: !81, file: !1, line: 176, type: !21)
!86 = !DILocalVariable(name: "arg_count", scope: !81, file: !1, line: 177, type: !21)
!87 = !DILocalVariable(name: "arg_vals", scope: !81, file: !1, line: 178, type: !21)
!88 = !DILocalVariable(name: "ai", scope: !81, file: !1, line: 179, type: !21)
!89 = !DILocalVariable(name: "v", scope: !81, file: !1, line: 181, type: !21)
!90 = !DILocation(line: 165, column: 5, scope: !81)
!91 = !DILocation(line: 165, scope: !81)
!92 = !DILocation(line: 166, column: 5, scope: !81)
!93 = !DILocation(line: 166, scope: !81)
!94 = !DILocation(line: 172, column: 9, scope: !81)
!95 = !DILocation(line: 176, column: 5, scope: !81)
!96 = !DILocation(line: 176, scope: !81)
!97 = !DILocation(line: 177, column: 5, scope: !81)
!98 = !DILocation(line: 177, scope: !81)
!99 = !DILocation(line: 178, column: 5, scope: !81)
!100 = !DILocation(line: 178, scope: !81)
!101 = !DILocation(line: 179, column: 5, scope: !81)
!102 = !DILocation(line: 179, scope: !81)
!103 = !DILocation(line: 180, column: 5, scope: !81)
!104 = !DILocation(line: 181, column: 9, scope: !81)
!105 = !DILocation(line: 181, scope: !81)
!106 = !DILocation(line: 184, column: 12, scope: !81)
!107 = !DILocation(line: 196, column: 5, scope: !81)
!108 = !DILocation(line: 182, column: 23, scope: !81)
!109 = distinct !DISubprogram(name: "ffi_call_fallback", linkageName: "ffi_call_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114, !115, !116, !117, !118}
!111 = !DILocalVariable(name: "args", scope: !109, file: !1, line: 202, type: !21)
!112 = !DILocalVariable(name: "arg_count", scope: !109, file: !1, line: 203, type: !21)
!113 = !DILocalVariable(name: "arg_vals", scope: !109, file: !1, line: 204, type: !21)
!114 = !DILocalVariable(name: "ai", scope: !109, file: !1, line: 205, type: !21)
!115 = !DILocalVariable(name: "v", scope: !109, file: !1, line: 207, type: !21)
!116 = !DILocalVariable(name: "existing", scope: !109, file: !1, line: 212, type: !21)
!117 = !DILocalVariable(name: "ty", scope: !109, file: !1, line: 214, type: !21)
!118 = !DILocalVariable(name: "fn_ty2", scope: !109, file: !1, line: 217, type: !21)
!119 = !DILocation(line: 202, column: 5, scope: !109)
!120 = !DILocation(line: 202, scope: !109)
!121 = !DILocation(line: 203, column: 5, scope: !109)
!122 = !DILocation(line: 203, scope: !109)
!123 = !DILocation(line: 204, column: 5, scope: !109)
!124 = !DILocation(line: 204, scope: !109)
!125 = !DILocation(line: 205, column: 5, scope: !109)
!126 = !DILocation(line: 205, scope: !109)
!127 = !DILocation(line: 206, column: 5, scope: !109)
!128 = !DILocation(line: 207, column: 9, scope: !109)
!129 = !DILocation(line: 207, scope: !109)
!130 = !DILocation(line: 212, column: 5, scope: !109)
!131 = !DILocation(line: 212, scope: !109)
!132 = !DILocation(line: 208, column: 23, scope: !109)
!133 = !DILocation(line: 210, column: 12, scope: !109)
!134 = !DILocation(line: 214, column: 9, scope: !109)
!135 = !DILocation(line: 214, scope: !109)
!136 = !DILocation(line: 215, column: 18, scope: !109)
!137 = !DILocation(line: 217, column: 5, scope: !109)
!138 = !DILocation(line: 217, scope: !109)
!139 = !DILocation(line: 218, column: 5, scope: !109)
!140 = distinct !DISubprogram(name: "ffi_emit_boundary_checks", linkageName: "ffi_emit_boundary_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149}
!142 = !DILocalVariable(name: "check_fn", scope: !140, file: !1, line: 228, type: !21)
!143 = !DILocalVariable(name: "check_ty", scope: !140, file: !1, line: 229, type: !21)
!144 = !DILocalVariable(name: "cparams", scope: !140, file: !1, line: 231, type: !21)
!145 = !DILocalVariable(name: "cparams", scope: !140, file: !1, line: 237, type: !21)
!146 = !DILocalVariable(name: "ai", scope: !140, file: !1, line: 243, type: !21)
!147 = !DILocalVariable(name: "pty", scope: !140, file: !1, line: 245, type: !21)
!148 = !DILocalVariable(name: "arg_ptr", scope: !140, file: !1, line: 248, type: !21)
!149 = !DILocalVariable(name: "cargs", scope: !140, file: !1, line: 249, type: !21)
!150 = !DILocation(line: 228, column: 5, scope: !140)
!151 = !DILocation(line: 228, scope: !140)
!152 = !DILocation(line: 229, column: 5, scope: !140)
!153 = !DILocation(line: 229, scope: !140)
!154 = !DILocation(line: 231, column: 9, scope: !140)
!155 = !DILocation(line: 231, scope: !140)
!156 = !DILocation(line: 234, column: 18, scope: !140)
!157 = !DILocation(line: 235, column: 18, scope: !140)
!158 = !DILocation(line: 237, column: 9, scope: !140)
!159 = !DILocation(line: 237, scope: !140)
!160 = !DILocation(line: 240, column: 18, scope: !140)
!161 = !DILocation(line: 243, column: 5, scope: !140)
!162 = !DILocation(line: 243, scope: !140)
!163 = !DILocation(line: 244, column: 5, scope: !140)
!164 = !DILocation(line: 245, column: 9, scope: !140)
!165 = !DILocation(line: 245, scope: !140)
!166 = !DILocation(line: 255, column: 12, scope: !140)
!167 = !DILocation(line: 248, column: 13, scope: !140)
!168 = !DILocation(line: 248, scope: !140)
!169 = !DILocation(line: 249, column: 13, scope: !140)
!170 = !DILocation(line: 249, scope: !140)
!171 = distinct !DISubprogram(name: "ffi_int_to_ptr", linkageName: "ffi_int_to_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!172 = !DILocation(line: 263, column: 5, scope: !171)
