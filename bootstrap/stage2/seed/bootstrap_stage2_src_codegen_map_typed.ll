; ModuleID = 'bootstrap/stage2/src/codegen/map_typed.vl'
source_filename = "bootstrap/stage2/src/codegen/map_typed.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__typed_map_set_1\00" }>
@.vstr.1 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__typed_map_set_4\00" }>
@.vstr.2 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__typed_map_set_8\00" }>
@.vstr.3 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__typed_map_get_1\00" }>
@.vstr.4 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__typed_map_get_4\00" }>
@.vstr.5 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__typed_map_get_8\00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"__typed_map_new\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"tmap\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mget\00" }>
@.vstr.10 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"__typed_map_has\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mhas\00" }>
@.vstr.12 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__typed_map_delete\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mdel\00" }>
@.vstr.14 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"__typed_map_len\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mlen\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @prim_byte_size(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

define i64 @typed_map_value_size(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %val_type = alloca i64, align 8
  store i64 %1, ptr %val_type, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !9, !tbaa !10
  %call = call i64 @codegen_target_ptr_bits(i64 %ctx1), !dbg !9
  %div = sdiv i64 %call, 8, !dbg !9
  %ptr_bytes = alloca i64, align 8, !dbg !9
  store i64 %div, ptr %ptr_bytes, align 8, !dbg !9
    #dbg_declare(ptr %ptr_bytes, !6, !DIExpression(), !14)
  %val_type2 = load i64, ptr %val_type, align 8, !dbg !15, !tbaa !10
  %call3 = call i64 @prim_byte_size(i64 %val_type2, i64 %div), !dbg !15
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

define internal i64 @typed_map_set_fn_name(i64 %0) !dbg !20 {
entry:
  %val_size = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %val_size, align 8, !dbg !19
  %val_size1 = load i64, ptr %val_size, align 8, !dbg !19, !tbaa !10
  %eq = icmp eq i64 %val_size1, 1, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %val_size2 = load i64, ptr %val_size, align 8, !dbg !21, !tbaa !10
  %eq3 = icmp eq i64 %val_size2, 4, !dbg !21
  %eq.i644 = zext i1 %eq3 to i64, !dbg !21
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !21
  br i1 %cond5, label %then6, label %else7, !dbg !21

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !22

else7:                                            ; preds = %merge
  br label %merge8, !dbg !22

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !23
}

define internal i64 @typed_map_get_fn_name(i64 %0) !dbg !24 {
entry:
  %val_size = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %val_size, align 8, !dbg !23
  %val_size1 = load i64, ptr %val_size, align 8, !dbg !23, !tbaa !10
  %eq = icmp eq i64 %val_size1, 1, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %cond = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %val_size2 = load i64, ptr %val_size, align 8, !dbg !25, !tbaa !10
  %eq3 = icmp eq i64 %val_size2, 4, !dbg !25
  %eq.i644 = zext i1 %eq3 to i64, !dbg !25
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !25
  br i1 %cond5, label %then6, label %else7, !dbg !25

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !26

else7:                                            ; preds = %merge
  br label %merge8, !dbg !26

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !27
}

define i64 @codegen_typed_map_new(i64 %0, i64 %1) !dbg !28 {
entry:
  %ctx = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %ctx, align 8, !dbg !27
  %val_type = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %val_type, align 8, !dbg !27
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !10
  %val_type2 = load i64, ptr %val_type, align 8, !dbg !34, !tbaa !10
  %call = call i64 @typed_map_value_size(i64 %ctx1, i64 %val_type2), !dbg !34
  %val_size = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %val_size, align 8, !dbg !34
    #dbg_declare(ptr %val_size, !30, !DIExpression(), !35)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !10
  %call4 = call i64 @get_or_declare_fn(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 2), !dbg !36
  %new_fn = alloca i64, align 8, !dbg !36
  store i64 %call4, ptr %new_fn, align 8, !dbg !36
    #dbg_declare(ptr %new_fn, !31, !DIExpression(), !37)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !38, !tbaa !10
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !38
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !38, !tbaa !10
  %call8 = call i64 @codegen_target_ty_size(i64 %ctx7), !dbg !38
  %call9 = call i64 @vela_make_fn_type_i64(i64 %call6, i64 %call8, i64 2, i64 0), !dbg !38
  %fn_ty = alloca i64, align 8, !dbg !38
  store i64 %call9, ptr %fn_ty, align 8, !dbg !38
    #dbg_declare(ptr %fn_ty, !32, !DIExpression(), !39)
  %new_args = alloca i64, align 8, !dbg !40
  %call10 = call i64 @List.new(), !dbg !40
  store i64 %call10, ptr %new_args, align 8, !dbg !40, !tbaa !10
    #dbg_declare(ptr %new_args, !33, !DIExpression(), !41)
  %new_args11 = load i64, ptr %new_args, align 8, !dbg !40, !tbaa !10
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !40, !tbaa !10
  %call13 = call i64 @codegen_target_ty_size(i64 %ctx12), !dbg !40
  %call14 = call i64 @LLVMConstInt(i64 %call13, i64 %call, i64 0), !dbg !40
  %call15 = call i64 @List.push(i64 %new_args11, i64 %call14), !dbg !40
  %new_args16 = load i64, ptr %new_args, align 8, !dbg !40, !tbaa !10
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !40, !tbaa !10
  %call18 = call i64 @codegen_target_ty_size(i64 %ctx17), !dbg !40
  %call19 = call i64 @LLVMConstInt(i64 %call18, i64 8, i64 0), !dbg !40
  %call20 = call i64 @List.push(i64 %new_args16, i64 %call19), !dbg !40
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !42, !tbaa !10
  %s.ptr = inttoptr i64 %ctx21 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !42
  %builder = load i64, ptr %field, align 8, !dbg !42
  %new_args22 = load i64, ptr %new_args, align 8, !dbg !42, !tbaa !10
  %call23 = call i64 @vela_build_call(i64 %builder, i64 %call9, i64 %call4, i64 %new_args22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !42
  ret i64 %call23, !dbg !42
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @codegen_typed_map_set(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !43 {
entry:
  %ctx = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %ctx, align 8, !dbg !42
  %map_val = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %map_val, align 8, !dbg !42
  %key_val = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %key_val, align 8, !dbg !42
  %arg_val = alloca i64, align 8, !dbg !42
  store i64 %3, ptr %arg_val, align 8, !dbg !42
  %val_type = alloca i64, align 8, !dbg !42
  store i64 %4, ptr %val_type, align 8, !dbg !42
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !50, !tbaa !10
  %val_type2 = load i64, ptr %val_type, align 8, !dbg !50, !tbaa !10
  %call = call i64 @typed_map_value_size(i64 %ctx1, i64 %val_type2), !dbg !50
  %val_size = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %val_size, align 8, !dbg !50
    #dbg_declare(ptr %val_size, !45, !DIExpression(), !51)
  %call3 = call i64 @typed_map_set_fn_name(i64 %call), !dbg !52
  %set_name = alloca i64, align 8, !dbg !52
  store i64 %call3, ptr %set_name, align 8, !dbg !52
    #dbg_declare(ptr %set_name, !46, !DIExpression(), !53)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !10
  %call5 = call i64 @get_or_declare_fn(i64 %ctx4, i64 %call3, i64 3), !dbg !54
  %set_fn = alloca i64, align 8, !dbg !54
  store i64 %call5, ptr %set_fn, align 8, !dbg !54
    #dbg_declare(ptr %set_fn, !47, !DIExpression(), !55)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !10
  %call7 = call i64 @codegen_target_ty_size(i64 %ctx6), !dbg !56
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !10
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !56
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call7, i64 %call9, i64 3, i64 0), !dbg !56
  %set_ty = alloca i64, align 8, !dbg !56
  store i64 %call10, ptr %set_ty, align 8, !dbg !56
    #dbg_declare(ptr %set_ty, !48, !DIExpression(), !57)
  %set_args = alloca i64, align 8, !dbg !58
  %call11 = call i64 @List.new(), !dbg !58
  store i64 %call11, ptr %set_args, align 8, !dbg !58, !tbaa !10
    #dbg_declare(ptr %set_args, !49, !DIExpression(), !59)
  %set_args12 = load i64, ptr %set_args, align 8, !dbg !58, !tbaa !10
  %map_val13 = load i64, ptr %map_val, align 8, !dbg !58, !tbaa !10
  %call14 = call i64 @List.push(i64 %set_args12, i64 %map_val13), !dbg !58
  %set_args15 = load i64, ptr %set_args, align 8, !dbg !58, !tbaa !10
  %key_val16 = load i64, ptr %key_val, align 8, !dbg !58, !tbaa !10
  %call17 = call i64 @List.push(i64 %set_args15, i64 %key_val16), !dbg !58
  %set_args18 = load i64, ptr %set_args, align 8, !dbg !58, !tbaa !10
  %arg_val19 = load i64, ptr %arg_val, align 8, !dbg !58, !tbaa !10
  %call20 = call i64 @List.push(i64 %set_args18, i64 %arg_val19), !dbg !58
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !60, !tbaa !10
  %s.ptr = inttoptr i64 %ctx21 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !60
  %builder = load i64, ptr %field, align 8, !dbg !60
  %set_args22 = load i64, ptr %set_args, align 8, !dbg !60, !tbaa !10
  %call23 = call i64 @vela_build_call(i64 %builder, i64 %call10, i64 %call5, i64 %set_args22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !60
  ret i64 %call23, !dbg !60
}

define i64 @codegen_typed_map_get(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !61 {
entry:
  %ctx = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %ctx, align 8, !dbg !60
  %map_val = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %map_val, align 8, !dbg !60
  %key_val = alloca i64, align 8, !dbg !60
  store i64 %2, ptr %key_val, align 8, !dbg !60
  %val_type = alloca i64, align 8, !dbg !60
  store i64 %3, ptr %val_type, align 8, !dbg !60
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !68, !tbaa !10
  %val_type2 = load i64, ptr %val_type, align 8, !dbg !68, !tbaa !10
  %call = call i64 @typed_map_value_size(i64 %ctx1, i64 %val_type2), !dbg !68
  %val_size = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %val_size, align 8, !dbg !68
    #dbg_declare(ptr %val_size, !63, !DIExpression(), !69)
  %call3 = call i64 @typed_map_get_fn_name(i64 %call), !dbg !70
  %get_name = alloca i64, align 8, !dbg !70
  store i64 %call3, ptr %get_name, align 8, !dbg !70
    #dbg_declare(ptr %get_name, !64, !DIExpression(), !71)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !72, !tbaa !10
  %call5 = call i64 @get_or_declare_fn(i64 %ctx4, i64 %call3, i64 2), !dbg !72
  %get_fn = alloca i64, align 8, !dbg !72
  store i64 %call5, ptr %get_fn, align 8, !dbg !72
    #dbg_declare(ptr %get_fn, !65, !DIExpression(), !73)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !74, !tbaa !10
  %call7 = call i64 @codegen_target_ty_size(i64 %ctx6), !dbg !74
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !74, !tbaa !10
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !74
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call7, i64 %call9, i64 2, i64 0), !dbg !74
  %get_ty = alloca i64, align 8, !dbg !74
  store i64 %call10, ptr %get_ty, align 8, !dbg !74
    #dbg_declare(ptr %get_ty, !66, !DIExpression(), !75)
  %get_args = alloca i64, align 8, !dbg !76
  %call11 = call i64 @List.new(), !dbg !76
  store i64 %call11, ptr %get_args, align 8, !dbg !76, !tbaa !10
    #dbg_declare(ptr %get_args, !67, !DIExpression(), !77)
  %get_args12 = load i64, ptr %get_args, align 8, !dbg !76, !tbaa !10
  %map_val13 = load i64, ptr %map_val, align 8, !dbg !76, !tbaa !10
  %call14 = call i64 @List.push(i64 %get_args12, i64 %map_val13), !dbg !76
  %get_args15 = load i64, ptr %get_args, align 8, !dbg !76, !tbaa !10
  %key_val16 = load i64, ptr %key_val, align 8, !dbg !76, !tbaa !10
  %call17 = call i64 @List.push(i64 %get_args15, i64 %key_val16), !dbg !76
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !78, !tbaa !10
  %s.ptr = inttoptr i64 %ctx18 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !78
  %builder = load i64, ptr %field, align 8, !dbg !78
  %get_args19 = load i64, ptr %get_args, align 8, !dbg !78, !tbaa !10
  %call20 = call i64 @vela_build_call(i64 %builder, i64 %call10, i64 %call5, i64 %get_args19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !78
  ret i64 %call20, !dbg !78
}

define i64 @codegen_typed_map_has(i64 %0, i64 %1, i64 %2) !dbg !79 {
entry:
  %ctx = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %ctx, align 8, !dbg !78
  %map_val = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %map_val, align 8, !dbg !78
  %key_val = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %key_val, align 8, !dbg !78
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !84, !tbaa !10
  %call = call i64 @get_or_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 2), !dbg !84
  %has_fn = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %has_fn, align 8, !dbg !84
    #dbg_declare(ptr %has_fn, !81, !DIExpression(), !85)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !86, !tbaa !10
  %call3 = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !86
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !86, !tbaa !10
  %call5 = call i64 @codegen_target_ty_size(i64 %ctx4), !dbg !86
  %call6 = call i64 @vela_make_fn_type_i64(i64 %call3, i64 %call5, i64 2, i64 0), !dbg !86
  %has_ty = alloca i64, align 8, !dbg !86
  store i64 %call6, ptr %has_ty, align 8, !dbg !86
    #dbg_declare(ptr %has_ty, !82, !DIExpression(), !87)
  %has_args = alloca i64, align 8, !dbg !88
  %call7 = call i64 @List.new(), !dbg !88
  store i64 %call7, ptr %has_args, align 8, !dbg !88, !tbaa !10
    #dbg_declare(ptr %has_args, !83, !DIExpression(), !89)
  %has_args8 = load i64, ptr %has_args, align 8, !dbg !88, !tbaa !10
  %map_val9 = load i64, ptr %map_val, align 8, !dbg !88, !tbaa !10
  %call10 = call i64 @List.push(i64 %has_args8, i64 %map_val9), !dbg !88
  %has_args11 = load i64, ptr %has_args, align 8, !dbg !88, !tbaa !10
  %key_val12 = load i64, ptr %key_val, align 8, !dbg !88, !tbaa !10
  %call13 = call i64 @List.push(i64 %has_args11, i64 %key_val12), !dbg !88
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !90, !tbaa !10
  %s.ptr = inttoptr i64 %ctx14 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !90
  %builder = load i64, ptr %field, align 8, !dbg !90
  %has_args15 = load i64, ptr %has_args, align 8, !dbg !90, !tbaa !10
  %call16 = call i64 @vela_build_call(i64 %builder, i64 %call6, i64 %call, i64 %has_args15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !90
  ret i64 %call16, !dbg !90
}

define i64 @codegen_typed_map_delete(i64 %0, i64 %1, i64 %2) !dbg !91 {
entry:
  %ctx = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %ctx, align 8, !dbg !90
  %map_val = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %map_val, align 8, !dbg !90
  %key_val = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %key_val, align 8, !dbg !90
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !96, !tbaa !10
  %call = call i64 @get_or_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 2), !dbg !96
  %del_fn = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %del_fn, align 8, !dbg !96
    #dbg_declare(ptr %del_fn, !93, !DIExpression(), !97)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !10
  %call3 = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !98
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !10
  %call5 = call i64 @codegen_target_ty_size(i64 %ctx4), !dbg !98
  %call6 = call i64 @vela_make_fn_type_i64(i64 %call3, i64 %call5, i64 2, i64 0), !dbg !98
  %del_ty = alloca i64, align 8, !dbg !98
  store i64 %call6, ptr %del_ty, align 8, !dbg !98
    #dbg_declare(ptr %del_ty, !94, !DIExpression(), !99)
  %del_args = alloca i64, align 8, !dbg !100
  %call7 = call i64 @List.new(), !dbg !100
  store i64 %call7, ptr %del_args, align 8, !dbg !100, !tbaa !10
    #dbg_declare(ptr %del_args, !95, !DIExpression(), !101)
  %del_args8 = load i64, ptr %del_args, align 8, !dbg !100, !tbaa !10
  %map_val9 = load i64, ptr %map_val, align 8, !dbg !100, !tbaa !10
  %call10 = call i64 @List.push(i64 %del_args8, i64 %map_val9), !dbg !100
  %del_args11 = load i64, ptr %del_args, align 8, !dbg !100, !tbaa !10
  %key_val12 = load i64, ptr %key_val, align 8, !dbg !100, !tbaa !10
  %call13 = call i64 @List.push(i64 %del_args11, i64 %key_val12), !dbg !100
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !102, !tbaa !10
  %s.ptr = inttoptr i64 %ctx14 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !102
  %builder = load i64, ptr %field, align 8, !dbg !102
  %del_args15 = load i64, ptr %del_args, align 8, !dbg !102, !tbaa !10
  %call16 = call i64 @vela_build_call(i64 %builder, i64 %call6, i64 %call, i64 %del_args15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !102
  ret i64 %call16, !dbg !102
}

define i64 @codegen_typed_map_len(i64 %0, i64 %1) !dbg !103 {
entry:
  %ctx = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %ctx, align 8, !dbg !102
  %map_val = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %map_val, align 8, !dbg !102
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !10
  %call = call i64 @get_or_declare_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 1), !dbg !108
  %len_fn = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %len_fn, align 8, !dbg !108
    #dbg_declare(ptr %len_fn, !105, !DIExpression(), !109)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !10
  %call3 = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !110
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !10
  %call5 = call i64 @codegen_target_ty_size(i64 %ctx4), !dbg !110
  %call6 = call i64 @vela_make_fn_type_i64(i64 %call3, i64 %call5, i64 1, i64 0), !dbg !110
  %len_ty = alloca i64, align 8, !dbg !110
  store i64 %call6, ptr %len_ty, align 8, !dbg !110
    #dbg_declare(ptr %len_ty, !106, !DIExpression(), !111)
  %len_args = alloca i64, align 8, !dbg !112
  %call7 = call i64 @List.new(), !dbg !112
  store i64 %call7, ptr %len_args, align 8, !dbg !112, !tbaa !10
    #dbg_declare(ptr %len_args, !107, !DIExpression(), !113)
  %len_args8 = load i64, ptr %len_args, align 8, !dbg !112, !tbaa !10
  %map_val9 = load i64, ptr %map_val, align 8, !dbg !112, !tbaa !10
  %call10 = call i64 @List.push(i64 %len_args8, i64 %map_val9), !dbg !112
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !10
  %s.ptr = inttoptr i64 %ctx11 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !114
  %builder = load i64, ptr %field, align 8, !dbg !114
  %len_args12 = load i64, ptr %len_args, align 8, !dbg !114, !tbaa !10
  %call13 = call i64 @vela_build_call(i64 %builder, i64 %call6, i64 %call, i64 %len_args12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !114
  ret i64 %call13, !dbg !114
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/map_typed.vl", directory: ".")
!2 = distinct !DISubprogram(name: "typed_map_value_size", linkageName: "typed_map_value_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "ptr_bytes", scope: !2, file: !1, line: 44, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "sz", scope: !2, file: !1, line: 45, type: !7)
!9 = !DILocation(line: 44, column: 5, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 44, scope: !2)
!15 = !DILocation(line: 45, column: 5, scope: !2)
!16 = !DILocation(line: 45, scope: !2)
!17 = !DILocation(line: 46, column: 18, scope: !2)
!18 = !DILocation(line: 47, column: 18, scope: !2)
!19 = !DILocation(line: 48, column: 5, scope: !2)
!20 = distinct !DISubprogram(name: "typed_map_set_fn_name", linkageName: "typed_map_set_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 52, column: 24, scope: !20)
!22 = !DILocation(line: 53, column: 24, scope: !20)
!23 = !DILocation(line: 54, column: 5, scope: !20)
!24 = distinct !DISubprogram(name: "typed_map_get_fn_name", linkageName: "typed_map_get_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 58, column: 24, scope: !24)
!26 = !DILocation(line: 59, column: 24, scope: !24)
!27 = !DILocation(line: 60, column: 5, scope: !24)
!28 = distinct !DISubprogram(name: "codegen_typed_map_new", linkageName: "codegen_typed_map_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32, !33}
!30 = !DILocalVariable(name: "val_size", scope: !28, file: !1, line: 69, type: !7)
!31 = !DILocalVariable(name: "new_fn", scope: !28, file: !1, line: 70, type: !7)
!32 = !DILocalVariable(name: "fn_ty", scope: !28, file: !1, line: 71, type: !7)
!33 = !DILocalVariable(name: "new_args", scope: !28, file: !1, line: 72, type: !7)
!34 = !DILocation(line: 69, column: 5, scope: !28)
!35 = !DILocation(line: 69, scope: !28)
!36 = !DILocation(line: 70, column: 5, scope: !28)
!37 = !DILocation(line: 70, scope: !28)
!38 = !DILocation(line: 71, column: 5, scope: !28)
!39 = !DILocation(line: 71, scope: !28)
!40 = !DILocation(line: 72, column: 5, scope: !28)
!41 = !DILocation(line: 72, scope: !28)
!42 = !DILocation(line: 75, column: 5, scope: !28)
!43 = distinct !DISubprogram(name: "codegen_typed_map_set", linkageName: "codegen_typed_map_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47, !48, !49}
!45 = !DILocalVariable(name: "val_size", scope: !43, file: !1, line: 84, type: !7)
!46 = !DILocalVariable(name: "set_name", scope: !43, file: !1, line: 85, type: !7)
!47 = !DILocalVariable(name: "set_fn", scope: !43, file: !1, line: 86, type: !7)
!48 = !DILocalVariable(name: "set_ty", scope: !43, file: !1, line: 87, type: !7)
!49 = !DILocalVariable(name: "set_args", scope: !43, file: !1, line: 88, type: !7)
!50 = !DILocation(line: 84, column: 5, scope: !43)
!51 = !DILocation(line: 84, scope: !43)
!52 = !DILocation(line: 85, column: 5, scope: !43)
!53 = !DILocation(line: 85, scope: !43)
!54 = !DILocation(line: 86, column: 5, scope: !43)
!55 = !DILocation(line: 86, scope: !43)
!56 = !DILocation(line: 87, column: 5, scope: !43)
!57 = !DILocation(line: 87, scope: !43)
!58 = !DILocation(line: 88, column: 5, scope: !43)
!59 = !DILocation(line: 88, scope: !43)
!60 = !DILocation(line: 92, column: 5, scope: !43)
!61 = distinct !DISubprogram(name: "codegen_typed_map_get", linkageName: "codegen_typed_map_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65, !66, !67}
!63 = !DILocalVariable(name: "val_size", scope: !61, file: !1, line: 101, type: !7)
!64 = !DILocalVariable(name: "get_name", scope: !61, file: !1, line: 102, type: !7)
!65 = !DILocalVariable(name: "get_fn", scope: !61, file: !1, line: 103, type: !7)
!66 = !DILocalVariable(name: "get_ty", scope: !61, file: !1, line: 104, type: !7)
!67 = !DILocalVariable(name: "get_args", scope: !61, file: !1, line: 105, type: !7)
!68 = !DILocation(line: 101, column: 5, scope: !61)
!69 = !DILocation(line: 101, scope: !61)
!70 = !DILocation(line: 102, column: 5, scope: !61)
!71 = !DILocation(line: 102, scope: !61)
!72 = !DILocation(line: 103, column: 5, scope: !61)
!73 = !DILocation(line: 103, scope: !61)
!74 = !DILocation(line: 104, column: 5, scope: !61)
!75 = !DILocation(line: 104, scope: !61)
!76 = !DILocation(line: 105, column: 5, scope: !61)
!77 = !DILocation(line: 105, scope: !61)
!78 = !DILocation(line: 108, column: 5, scope: !61)
!79 = distinct !DISubprogram(name: "codegen_typed_map_has", linkageName: "codegen_typed_map_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83}
!81 = !DILocalVariable(name: "has_fn", scope: !79, file: !1, line: 117, type: !7)
!82 = !DILocalVariable(name: "has_ty", scope: !79, file: !1, line: 118, type: !7)
!83 = !DILocalVariable(name: "has_args", scope: !79, file: !1, line: 119, type: !7)
!84 = !DILocation(line: 117, column: 5, scope: !79)
!85 = !DILocation(line: 117, scope: !79)
!86 = !DILocation(line: 118, column: 5, scope: !79)
!87 = !DILocation(line: 118, scope: !79)
!88 = !DILocation(line: 119, column: 5, scope: !79)
!89 = !DILocation(line: 119, scope: !79)
!90 = !DILocation(line: 122, column: 5, scope: !79)
!91 = distinct !DISubprogram(name: "codegen_typed_map_delete", linkageName: "codegen_typed_map_delete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95}
!93 = !DILocalVariable(name: "del_fn", scope: !91, file: !1, line: 131, type: !7)
!94 = !DILocalVariable(name: "del_ty", scope: !91, file: !1, line: 132, type: !7)
!95 = !DILocalVariable(name: "del_args", scope: !91, file: !1, line: 133, type: !7)
!96 = !DILocation(line: 131, column: 5, scope: !91)
!97 = !DILocation(line: 131, scope: !91)
!98 = !DILocation(line: 132, column: 5, scope: !91)
!99 = !DILocation(line: 132, scope: !91)
!100 = !DILocation(line: 133, column: 5, scope: !91)
!101 = !DILocation(line: 133, scope: !91)
!102 = !DILocation(line: 136, column: 5, scope: !91)
!103 = distinct !DISubprogram(name: "codegen_typed_map_len", linkageName: "codegen_typed_map_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106, !107}
!105 = !DILocalVariable(name: "len_fn", scope: !103, file: !1, line: 145, type: !7)
!106 = !DILocalVariable(name: "len_ty", scope: !103, file: !1, line: 146, type: !7)
!107 = !DILocalVariable(name: "len_args", scope: !103, file: !1, line: 147, type: !7)
!108 = !DILocation(line: 145, column: 5, scope: !103)
!109 = !DILocation(line: 145, scope: !103)
!110 = !DILocation(line: 146, column: 5, scope: !103)
!111 = !DILocation(line: 146, scope: !103)
!112 = !DILocation(line: 147, column: 5, scope: !103)
!113 = !DILocation(line: 147, scope: !103)
!114 = !DILocation(line: 149, column: 5, scope: !103)
