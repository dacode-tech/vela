; ModuleID = 'bootstrap/stage2/src/codegen/list_typed.vl'
source_filename = "bootstrap/stage2/src/codegen/list_typed.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.3 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__typed_list_new\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"tlist\00" }>
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"tget\00" }>
@.vstr.8 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__typed_list_len\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"tlen\00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__typed_list_push_1\00" }>
@.vstr.11 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__typed_list_push_4\00" }>
@.vstr.12 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__typed_list_push_8\00" }>
@.vstr.13 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__typed_list_get_1\00" }>
@.vstr.14 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__typed_list_get_4\00" }>
@.vstr.15 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__typed_list_get_8\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @prim_byte_size(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

define i64 @typed_list_elem_size(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %elem_type = alloca i64, align 8
  store i64 %1, ptr %elem_type, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !9, !tbaa !10
  %call = call i64 @codegen_target_ptr_bits(i64 %ctx1), !dbg !9
  %div = sdiv i64 %call, 8, !dbg !9
  %ptr_bytes = alloca i64, align 8, !dbg !9
  store i64 %div, ptr %ptr_bytes, align 8, !dbg !9
    #dbg_declare(ptr %ptr_bytes, !6, !DIExpression(), !14)
  %elem_type2 = load i64, ptr %elem_type, align 8, !dbg !15, !tbaa !10
  %call3 = call i64 @prim_byte_size(i64 %elem_type2, i64 %div), !dbg !15
  %sz = alloca i64, align 8, !dbg !15
  store i64 %call3, ptr %sz, align 8, !dbg !15
    #dbg_declare(ptr %sz, !8, !DIExpression(), !16)
  %eq = icmp eq i64 %call3, 0, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 8, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %eq4 = icmp eq i64 %call3, 2, !dbg !17
  %eq.i645 = zext i1 %eq4 to i64, !dbg !17
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !17
  br i1 %cond6, label %then7, label %else8, !dbg !17

then7:                                            ; preds = %merge
  ret i64 4, !dbg !18

else8:                                            ; preds = %merge
  br label %merge9, !dbg !18

merge9:                                           ; preds = %else8
  ret i64 %call3, !dbg !19
}

define internal i64 @typed_list_size_suffix(i64 %0) !dbg !20 {
entry:
  %elem_size = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %elem_size, align 8, !dbg !19
  %elem_size1 = load i64, ptr %elem_size, align 8, !dbg !19, !tbaa !10
  %eq = icmp eq i64 %elem_size1, 1, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %elem_size2 = load i64, ptr %elem_size, align 8, !dbg !21, !tbaa !10
  %eq3 = icmp eq i64 %elem_size2, 4, !dbg !21
  %eq.i644 = zext i1 %eq3 to i64, !dbg !21
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !21
  br i1 %cond5, label %then6, label %else7, !dbg !21

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !22

else7:                                            ; preds = %merge
  br label %merge8, !dbg !22

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !23
}

define i64 @codegen_typed_array_lit(i64 %0, i64 %1, i64 %2) !dbg !24 {
entry:
  %ctx = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %ctx, align 8, !dbg !23
  %e = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %e, align 8, !dbg !23
  %elem_type = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %elem_type, align 8, !dbg !23
  %e1 = load i64, ptr %e, align 8, !dbg !39, !tbaa !10
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  %elems = load i64, ptr %field, align 8, !dbg !39
  %elems2 = alloca i64, align 8, !dbg !39
  store i64 %elems, ptr %elems2, align 8, !dbg !39
    #dbg_declare(ptr %elems2, !26, !DIExpression(), !40)
  %call = call i64 @List.len(i64 %elems), !dbg !41
  %count = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %count, align 8, !dbg !41
    #dbg_declare(ptr %count, !27, !DIExpression(), !42)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !43, !tbaa !10
  %elem_type4 = load i64, ptr %elem_type, align 8, !dbg !43, !tbaa !10
  %call5 = call i64 @typed_list_elem_size(i64 %ctx3, i64 %elem_type4), !dbg !43
  %elem_size = alloca i64, align 8, !dbg !43
  store i64 %call5, ptr %elem_size, align 8, !dbg !43
    #dbg_declare(ptr %elem_size, !28, !DIExpression(), !44)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !10
  %call7 = call i64 @get_or_declare_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 2), !dbg !45
  %new_fn = alloca i64, align 8, !dbg !45
  store i64 %call7, ptr %new_fn, align 8, !dbg !45
    #dbg_declare(ptr %new_fn, !29, !DIExpression(), !46)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !10
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !47
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !10
  %call11 = call i64 @codegen_target_ty_size(i64 %ctx10), !dbg !47
  %call12 = call i64 @vela_make_fn_type_i64(i64 %call9, i64 %call11, i64 2, i64 0), !dbg !47
  %fn_ty = alloca i64, align 8, !dbg !47
  store i64 %call12, ptr %fn_ty, align 8, !dbg !47
    #dbg_declare(ptr %fn_ty, !30, !DIExpression(), !48)
  %new_args = alloca i64, align 8, !dbg !49
  %call13 = call i64 @List.new(), !dbg !49
  store i64 %call13, ptr %new_args, align 8, !dbg !49, !tbaa !10
    #dbg_declare(ptr %new_args, !31, !DIExpression(), !50)
  %new_args14 = load i64, ptr %new_args, align 8, !dbg !49, !tbaa !10
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !49, !tbaa !10
  %call16 = call i64 @codegen_target_ty_size(i64 %ctx15), !dbg !49
  %call17 = call i64 @LLVMConstInt(i64 %call16, i64 %call5, i64 0), !dbg !49
  %call18 = call i64 @List.push(i64 %new_args14, i64 %call17), !dbg !49
  %new_args19 = load i64, ptr %new_args, align 8, !dbg !49, !tbaa !10
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !49, !tbaa !10
  %call21 = call i64 @codegen_target_ty_size(i64 %ctx20), !dbg !49
  %call22 = call i64 @LLVMConstInt(i64 %call21, i64 %call, i64 0), !dbg !49
  %call23 = call i64 @List.push(i64 %new_args19, i64 %call22), !dbg !49
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !51, !tbaa !10
  %s.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !51
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !51
  %builder = load i64, ptr %field26, align 8, !dbg !51
  %new_args27 = load i64, ptr %new_args, align 8, !dbg !51, !tbaa !10
  %call28 = call i64 @vela_build_call(i64 %builder, i64 %call12, i64 %call7, i64 %new_args27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !51
  %list_val = alloca i64, align 8, !dbg !51
  store i64 %call28, ptr %list_val, align 8, !dbg !51
    #dbg_declare(ptr %list_val, !32, !DIExpression(), !52)
  %eq = icmp eq i64 %call, 0, !dbg !51
  %eq.i64 = zext i1 %eq to i64, !dbg !51
  %cond = trunc i64 %eq.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i64 %call28, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %call29 = call i64 @typed_list_push_fn_name(i64 %call5), !dbg !54
  %push_name = alloca i64, align 8, !dbg !54
  store i64 %call29, ptr %push_name, align 8, !dbg !54
    #dbg_declare(ptr %push_name, !33, !DIExpression(), !55)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !10
  %call31 = call i64 @get_or_declare_fn(i64 %ctx30, i64 %call29, i64 2), !dbg !56
  %push_fn = alloca i64, align 8, !dbg !56
  store i64 %call31, ptr %push_fn, align 8, !dbg !56
    #dbg_declare(ptr %push_fn, !34, !DIExpression(), !57)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !58, !tbaa !10
  %call33 = call i64 @codegen_target_ty_size(i64 %ctx32), !dbg !58
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !58, !tbaa !10
  %call35 = call i64 @codegen_target_ty_size(i64 %ctx34), !dbg !58
  %call36 = call i64 @vela_make_fn_type_i64(i64 %call33, i64 %call35, i64 2, i64 0), !dbg !58
  %push_ty = alloca i64, align 8, !dbg !58
  store i64 %call36, ptr %push_ty, align 8, !dbg !58
    #dbg_declare(ptr %push_ty, !35, !DIExpression(), !59)
  %ei = alloca i64, align 8, !dbg !60
  store i64 0, ptr %ei, align 8, !dbg !60
  br label %for.cond, !dbg !60

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ei, align 8, !dbg !60
  %cmp = icmp slt i64 %i, %call, !dbg !60
  br i1 %cmp, label %for.body, label %for.end, !dbg !60

for.body:                                         ; preds = %for.cond
  %elem_val = alloca i64, align 8, !dbg !61
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !61, !tbaa !10
  %ei38 = load i64, ptr %ei, align 8, !dbg !61, !tbaa !10
  %idx = call i64 @List.__index(i64 %elems, i64 %ei38), !dbg !61
  %call39 = call i64 @codegen_expr(i64 %ctx37, i64 %idx), !dbg !61
  store i64 %call39, ptr %elem_val, align 8, !dbg !61, !tbaa !10
    #dbg_declare(ptr %elem_val, !36, !DIExpression(), !62)
  %elem_val40 = load i64, ptr %elem_val, align 8, !dbg !61, !tbaa !10
  %eq41 = icmp eq i64 %elem_val40, 0, !dbg !61
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !61
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !61
  br i1 %cond43, label %then44, label %else45, !dbg !61

for.inc:                                          ; preds = %merge46
  %i.cur = load i64, ptr %ei, align 8, !dbg !63
  %i.next = add i64 %i.cur, 1, !dbg !63
  store i64 %i.next, ptr %ei, align 8, !dbg !63
  br label %for.cond, !dbg !63

for.end:                                          ; preds = %for.cond
  ret i64 %call28, !dbg !64

then44:                                           ; preds = %for.body
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !65, !tbaa !10
  %call48 = call i64 @codegen_target_ty_size(i64 %ctx47), !dbg !65
  %call49 = call i64 @LLVMConstInt(i64 %call48, i64 0, i64 0), !dbg !65
  store i64 %call49, ptr %elem_val, align 8, !dbg !65, !tbaa !10
  br label %merge46, !dbg !65

else45:                                           ; preds = %for.body
  br label %merge46, !dbg !65

merge46:                                          ; preds = %else45, %then44
  %ifval = phi i64 [ %call49, %then44 ], [ 0, %else45 ], !dbg !65
  %push_args = alloca i64, align 8, !dbg !66
  %call50 = call i64 @List.new(), !dbg !66
  store i64 %call50, ptr %push_args, align 8, !dbg !66, !tbaa !10
    #dbg_declare(ptr %push_args, !37, !DIExpression(), !67)
  %push_args51 = load i64, ptr %push_args, align 8, !dbg !66, !tbaa !10
  %call52 = call i64 @List.push(i64 %push_args51, i64 %call28), !dbg !66
  %push_args53 = load i64, ptr %push_args, align 8, !dbg !66, !tbaa !10
  %elem_val54 = load i64, ptr %elem_val, align 8, !dbg !66, !tbaa !10
  %call55 = call i64 @List.push(i64 %push_args53, i64 %elem_val54), !dbg !66
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !63, !tbaa !10
  %s.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !63
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 2, !dbg !63
  %builder59 = load i64, ptr %field58, align 8, !dbg !63
  %push_args60 = load i64, ptr %push_args, align 8, !dbg !63, !tbaa !10
  %call61 = call i64 @vela_build_call(i64 %builder59, i64 %call36, i64 %call31, i64 %push_args60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !63
  %_p = alloca i64, align 8, !dbg !63
  store i64 %call61, ptr %_p, align 8, !dbg !63
    #dbg_declare(ptr %_p, !38, !DIExpression(), !68)
  br label %for.inc, !dbg !63
}

declare i64 @List.len(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @typed_list_push_fn_name(i64 %0) !dbg !69 {
entry:
  %elem_size = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %elem_size, align 8, !dbg !70
  %elem_size1 = load i64, ptr %elem_size, align 8, !dbg !70, !tbaa !10
  %eq = icmp eq i64 %elem_size1, 1, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %elem_size2 = load i64, ptr %elem_size, align 8, !dbg !76, !tbaa !10
  %eq3 = icmp eq i64 %elem_size2, 4, !dbg !76
  %eq.i644 = zext i1 %eq3 to i64, !dbg !76
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !76
  br i1 %cond5, label %then6, label %else7, !dbg !76

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !77

else7:                                            ; preds = %merge
  br label %merge8, !dbg !77

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !78
}

declare i64 @List.__index(i64, i64)

define i64 @codegen_typed_list_push(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !79 {
entry:
  %ctx = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %ctx, align 8, !dbg !64
  %list_val = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %list_val, align 8, !dbg !64
  %arg_val = alloca i64, align 8, !dbg !64
  store i64 %2, ptr %arg_val, align 8, !dbg !64
  %elem_type = alloca i64, align 8, !dbg !64
  store i64 %3, ptr %elem_type, align 8, !dbg !64
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !86, !tbaa !10
  %elem_type2 = load i64, ptr %elem_type, align 8, !dbg !86, !tbaa !10
  %call = call i64 @typed_list_elem_size(i64 %ctx1, i64 %elem_type2), !dbg !86
  %elem_size = alloca i64, align 8, !dbg !86
  store i64 %call, ptr %elem_size, align 8, !dbg !86
    #dbg_declare(ptr %elem_size, !81, !DIExpression(), !87)
  %call3 = call i64 @typed_list_push_fn_name(i64 %call), !dbg !88
  %push_name = alloca i64, align 8, !dbg !88
  store i64 %call3, ptr %push_name, align 8, !dbg !88
    #dbg_declare(ptr %push_name, !82, !DIExpression(), !89)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !90, !tbaa !10
  %call5 = call i64 @get_or_declare_fn(i64 %ctx4, i64 %call3, i64 2), !dbg !90
  %push_fn = alloca i64, align 8, !dbg !90
  store i64 %call5, ptr %push_fn, align 8, !dbg !90
    #dbg_declare(ptr %push_fn, !83, !DIExpression(), !91)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !92, !tbaa !10
  %call7 = call i64 @codegen_target_ty_size(i64 %ctx6), !dbg !92
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !92, !tbaa !10
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !92
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call7, i64 %call9, i64 2, i64 0), !dbg !92
  %push_ty = alloca i64, align 8, !dbg !92
  store i64 %call10, ptr %push_ty, align 8, !dbg !92
    #dbg_declare(ptr %push_ty, !84, !DIExpression(), !93)
  %push_args = alloca i64, align 8, !dbg !94
  %call11 = call i64 @List.new(), !dbg !94
  store i64 %call11, ptr %push_args, align 8, !dbg !94, !tbaa !10
    #dbg_declare(ptr %push_args, !85, !DIExpression(), !95)
  %push_args12 = load i64, ptr %push_args, align 8, !dbg !94, !tbaa !10
  %list_val13 = load i64, ptr %list_val, align 8, !dbg !94, !tbaa !10
  %call14 = call i64 @List.push(i64 %push_args12, i64 %list_val13), !dbg !94
  %push_args15 = load i64, ptr %push_args, align 8, !dbg !94, !tbaa !10
  %arg_val16 = load i64, ptr %arg_val, align 8, !dbg !94, !tbaa !10
  %call17 = call i64 @List.push(i64 %push_args15, i64 %arg_val16), !dbg !94
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !96, !tbaa !10
  %s.ptr = inttoptr i64 %ctx18 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !96
  %builder = load i64, ptr %field, align 8, !dbg !96
  %push_args19 = load i64, ptr %push_args, align 8, !dbg !96, !tbaa !10
  %call20 = call i64 @vela_build_call(i64 %builder, i64 %call10, i64 %call5, i64 %push_args19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !96
  ret i64 %call20, !dbg !96
}

define i64 @codegen_typed_list_get(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !97 {
entry:
  %ctx = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %ctx, align 8, !dbg !96
  %list_val = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %list_val, align 8, !dbg !96
  %idx_val = alloca i64, align 8, !dbg !96
  store i64 %2, ptr %idx_val, align 8, !dbg !96
  %elem_type = alloca i64, align 8, !dbg !96
  store i64 %3, ptr %elem_type, align 8, !dbg !96
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !104, !tbaa !10
  %elem_type2 = load i64, ptr %elem_type, align 8, !dbg !104, !tbaa !10
  %call = call i64 @typed_list_elem_size(i64 %ctx1, i64 %elem_type2), !dbg !104
  %elem_size = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %elem_size, align 8, !dbg !104
    #dbg_declare(ptr %elem_size, !99, !DIExpression(), !105)
  %call3 = call i64 @typed_list_get_fn_name(i64 %call), !dbg !106
  %get_name = alloca i64, align 8, !dbg !106
  store i64 %call3, ptr %get_name, align 8, !dbg !106
    #dbg_declare(ptr %get_name, !100, !DIExpression(), !107)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !10
  %call5 = call i64 @get_or_declare_fn(i64 %ctx4, i64 %call3, i64 2), !dbg !108
  %get_fn = alloca i64, align 8, !dbg !108
  store i64 %call5, ptr %get_fn, align 8, !dbg !108
    #dbg_declare(ptr %get_fn, !101, !DIExpression(), !109)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !10
  %call7 = call i64 @codegen_target_ty_size(i64 %ctx6), !dbg !110
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !10
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !110
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call7, i64 %call9, i64 2, i64 0), !dbg !110
  %get_ty = alloca i64, align 8, !dbg !110
  store i64 %call10, ptr %get_ty, align 8, !dbg !110
    #dbg_declare(ptr %get_ty, !102, !DIExpression(), !111)
  %get_args = alloca i64, align 8, !dbg !112
  %call11 = call i64 @List.new(), !dbg !112
  store i64 %call11, ptr %get_args, align 8, !dbg !112, !tbaa !10
    #dbg_declare(ptr %get_args, !103, !DIExpression(), !113)
  %get_args12 = load i64, ptr %get_args, align 8, !dbg !112, !tbaa !10
  %list_val13 = load i64, ptr %list_val, align 8, !dbg !112, !tbaa !10
  %call14 = call i64 @List.push(i64 %get_args12, i64 %list_val13), !dbg !112
  %get_args15 = load i64, ptr %get_args, align 8, !dbg !112, !tbaa !10
  %idx_val16 = load i64, ptr %idx_val, align 8, !dbg !112, !tbaa !10
  %call17 = call i64 @List.push(i64 %get_args15, i64 %idx_val16), !dbg !112
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !10
  %s.ptr = inttoptr i64 %ctx18 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !114
  %builder = load i64, ptr %field, align 8, !dbg !114
  %get_args19 = load i64, ptr %get_args, align 8, !dbg !114, !tbaa !10
  %call20 = call i64 @vela_build_call(i64 %builder, i64 %call10, i64 %call5, i64 %get_args19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !114
  ret i64 %call20, !dbg !114
}

define internal i64 @typed_list_get_fn_name(i64 %0) !dbg !115 {
entry:
  %elem_size = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %elem_size, align 8, !dbg !78
  %elem_size1 = load i64, ptr %elem_size, align 8, !dbg !78, !tbaa !10
  %eq = icmp eq i64 %elem_size1, 1, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  %elem_size2 = load i64, ptr %elem_size, align 8, !dbg !116, !tbaa !10
  %eq3 = icmp eq i64 %elem_size2, 4, !dbg !116
  %eq.i644 = zext i1 %eq3 to i64, !dbg !116
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !116
  br i1 %cond5, label %then6, label %else7, !dbg !116

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !117

else7:                                            ; preds = %merge
  br label %merge8, !dbg !117

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !118
}

define i64 @codegen_typed_list_len(i64 %0, i64 %1) !dbg !71 {
entry:
  %ctx = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %ctx, align 8, !dbg !114
  %list_val = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %list_val, align 8, !dbg !114
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !119, !tbaa !10
  %call = call i64 @get_or_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 1), !dbg !119
  %len_fn = alloca i64, align 8, !dbg !119
  store i64 %call, ptr %len_fn, align 8, !dbg !119
    #dbg_declare(ptr %len_fn, !73, !DIExpression(), !120)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !121, !tbaa !10
  %call3 = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !121
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !121, !tbaa !10
  %call5 = call i64 @codegen_target_ty_size(i64 %ctx4), !dbg !121
  %call6 = call i64 @vela_make_fn_type_i64(i64 %call3, i64 %call5, i64 1, i64 0), !dbg !121
  %len_ty = alloca i64, align 8, !dbg !121
  store i64 %call6, ptr %len_ty, align 8, !dbg !121
    #dbg_declare(ptr %len_ty, !74, !DIExpression(), !122)
  %len_args = alloca i64, align 8, !dbg !123
  %call7 = call i64 @List.new(), !dbg !123
  store i64 %call7, ptr %len_args, align 8, !dbg !123, !tbaa !10
    #dbg_declare(ptr %len_args, !75, !DIExpression(), !124)
  %len_args8 = load i64, ptr %len_args, align 8, !dbg !123, !tbaa !10
  %list_val9 = load i64, ptr %list_val, align 8, !dbg !123, !tbaa !10
  %call10 = call i64 @List.push(i64 %len_args8, i64 %list_val9), !dbg !123
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !70, !tbaa !10
  %s.ptr = inttoptr i64 %ctx11 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !70
  %builder = load i64, ptr %field, align 8, !dbg !70
  %len_args12 = load i64, ptr %len_args, align 8, !dbg !70, !tbaa !10
  %call13 = call i64 @vela_build_call(i64 %builder, i64 %call6, i64 %call, i64 %len_args12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !70
  ret i64 %call13, !dbg !70
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/list_typed.vl", directory: ".")
!2 = distinct !DISubprogram(name: "typed_list_elem_size", linkageName: "typed_list_elem_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "ptr_bytes", scope: !2, file: !1, line: 55, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "sz", scope: !2, file: !1, line: 56, type: !7)
!9 = !DILocation(line: 55, column: 5, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 55, scope: !2)
!15 = !DILocation(line: 56, column: 5, scope: !2)
!16 = !DILocation(line: 56, scope: !2)
!17 = !DILocation(line: 57, column: 18, scope: !2)
!18 = !DILocation(line: 59, column: 18, scope: !2)
!19 = !DILocation(line: 60, column: 5, scope: !2)
!20 = distinct !DISubprogram(name: "typed_list_size_suffix", linkageName: "typed_list_size_suffix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 65, column: 25, scope: !20)
!22 = !DILocation(line: 66, column: 25, scope: !20)
!23 = !DILocation(line: 67, column: 5, scope: !20)
!24 = distinct !DISubprogram(name: "codegen_typed_array_lit", linkageName: "codegen_typed_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38}
!26 = !DILocalVariable(name: "elems", scope: !24, file: !1, line: 77, type: !7)
!27 = !DILocalVariable(name: "count", scope: !24, file: !1, line: 78, type: !7)
!28 = !DILocalVariable(name: "elem_size", scope: !24, file: !1, line: 79, type: !7)
!29 = !DILocalVariable(name: "new_fn", scope: !24, file: !1, line: 82, type: !7)
!30 = !DILocalVariable(name: "fn_ty", scope: !24, file: !1, line: 83, type: !7)
!31 = !DILocalVariable(name: "new_args", scope: !24, file: !1, line: 84, type: !7)
!32 = !DILocalVariable(name: "list_val", scope: !24, file: !1, line: 87, type: !7)
!33 = !DILocalVariable(name: "push_name", scope: !24, file: !1, line: 92, type: !7)
!34 = !DILocalVariable(name: "push_fn", scope: !24, file: !1, line: 93, type: !7)
!35 = !DILocalVariable(name: "push_ty", scope: !24, file: !1, line: 94, type: !7)
!36 = !DILocalVariable(name: "elem_val", scope: !24, file: !1, line: 97, type: !7)
!37 = !DILocalVariable(name: "push_args", scope: !24, file: !1, line: 101, type: !7)
!38 = !DILocalVariable(name: "_p", scope: !24, file: !1, line: 104, type: !7)
!39 = !DILocation(line: 77, column: 5, scope: !24)
!40 = !DILocation(line: 77, scope: !24)
!41 = !DILocation(line: 78, column: 5, scope: !24)
!42 = !DILocation(line: 78, scope: !24)
!43 = !DILocation(line: 79, column: 5, scope: !24)
!44 = !DILocation(line: 79, scope: !24)
!45 = !DILocation(line: 82, column: 5, scope: !24)
!46 = !DILocation(line: 82, scope: !24)
!47 = !DILocation(line: 83, column: 5, scope: !24)
!48 = !DILocation(line: 83, scope: !24)
!49 = !DILocation(line: 84, column: 5, scope: !24)
!50 = !DILocation(line: 84, scope: !24)
!51 = !DILocation(line: 87, column: 5, scope: !24)
!52 = !DILocation(line: 87, scope: !24)
!53 = !DILocation(line: 89, column: 21, scope: !24)
!54 = !DILocation(line: 92, column: 5, scope: !24)
!55 = !DILocation(line: 92, scope: !24)
!56 = !DILocation(line: 93, column: 5, scope: !24)
!57 = !DILocation(line: 93, scope: !24)
!58 = !DILocation(line: 94, column: 5, scope: !24)
!59 = !DILocation(line: 94, scope: !24)
!60 = !DILocation(line: 96, column: 5, scope: !24)
!61 = !DILocation(line: 97, column: 9, scope: !24)
!62 = !DILocation(line: 97, scope: !24)
!63 = !DILocation(line: 104, column: 9, scope: !24)
!64 = !DILocation(line: 106, column: 5, scope: !24)
!65 = !DILocation(line: 99, column: 22, scope: !24)
!66 = !DILocation(line: 101, column: 9, scope: !24)
!67 = !DILocation(line: 101, scope: !24)
!68 = !DILocation(line: 104, scope: !24)
!69 = distinct !DISubprogram(name: "typed_list_push_fn_name", linkageName: "typed_list_push_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 151, column: 5, scope: !71)
!71 = distinct !DISubprogram(name: "codegen_typed_list_len", linkageName: "codegen_typed_list_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75}
!73 = !DILocalVariable(name: "len_fn", scope: !71, file: !1, line: 147, type: !7)
!74 = !DILocalVariable(name: "len_ty", scope: !71, file: !1, line: 148, type: !7)
!75 = !DILocalVariable(name: "len_args", scope: !71, file: !1, line: 149, type: !7)
!76 = !DILocation(line: 159, column: 25, scope: !69)
!77 = !DILocation(line: 160, column: 25, scope: !69)
!78 = !DILocation(line: 161, column: 5, scope: !69)
!79 = distinct !DISubprogram(name: "codegen_typed_list_push", linkageName: "codegen_typed_list_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84, !85}
!81 = !DILocalVariable(name: "elem_size", scope: !79, file: !1, line: 115, type: !7)
!82 = !DILocalVariable(name: "push_name", scope: !79, file: !1, line: 116, type: !7)
!83 = !DILocalVariable(name: "push_fn", scope: !79, file: !1, line: 117, type: !7)
!84 = !DILocalVariable(name: "push_ty", scope: !79, file: !1, line: 118, type: !7)
!85 = !DILocalVariable(name: "push_args", scope: !79, file: !1, line: 119, type: !7)
!86 = !DILocation(line: 115, column: 5, scope: !79)
!87 = !DILocation(line: 115, scope: !79)
!88 = !DILocation(line: 116, column: 5, scope: !79)
!89 = !DILocation(line: 116, scope: !79)
!90 = !DILocation(line: 117, column: 5, scope: !79)
!91 = !DILocation(line: 117, scope: !79)
!92 = !DILocation(line: 118, column: 5, scope: !79)
!93 = !DILocation(line: 118, scope: !79)
!94 = !DILocation(line: 119, column: 5, scope: !79)
!95 = !DILocation(line: 119, scope: !79)
!96 = !DILocation(line: 122, column: 5, scope: !79)
!97 = distinct !DISubprogram(name: "codegen_typed_list_get", linkageName: "codegen_typed_list_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103}
!99 = !DILocalVariable(name: "elem_size", scope: !97, file: !1, line: 131, type: !7)
!100 = !DILocalVariable(name: "get_name", scope: !97, file: !1, line: 132, type: !7)
!101 = !DILocalVariable(name: "get_fn", scope: !97, file: !1, line: 133, type: !7)
!102 = !DILocalVariable(name: "get_ty", scope: !97, file: !1, line: 134, type: !7)
!103 = !DILocalVariable(name: "get_args", scope: !97, file: !1, line: 135, type: !7)
!104 = !DILocation(line: 131, column: 5, scope: !97)
!105 = !DILocation(line: 131, scope: !97)
!106 = !DILocation(line: 132, column: 5, scope: !97)
!107 = !DILocation(line: 132, scope: !97)
!108 = !DILocation(line: 133, column: 5, scope: !97)
!109 = !DILocation(line: 133, scope: !97)
!110 = !DILocation(line: 134, column: 5, scope: !97)
!111 = !DILocation(line: 134, scope: !97)
!112 = !DILocation(line: 135, column: 5, scope: !97)
!113 = !DILocation(line: 135, scope: !97)
!114 = !DILocation(line: 138, column: 5, scope: !97)
!115 = distinct !DISubprogram(name: "typed_list_get_fn_name", linkageName: "typed_list_get_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 165, column: 25, scope: !115)
!117 = !DILocation(line: 166, column: 25, scope: !115)
!118 = !DILocation(line: 167, column: 5, scope: !115)
!119 = !DILocation(line: 147, column: 5, scope: !71)
!120 = !DILocation(line: 147, scope: !71)
!121 = !DILocation(line: 148, column: 5, scope: !71)
!122 = !DILocation(line: 148, scope: !71)
!123 = !DILocation(line: 149, column: 5, scope: !71)
!124 = !DILocation(line: 149, scope: !71)
