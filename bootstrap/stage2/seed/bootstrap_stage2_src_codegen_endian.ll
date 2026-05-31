; ModuleID = 'bootstrap/stage2/src/codegen/endian.vl'
source_filename = "bootstrap/stage2/src/codegen/endian.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"llvm.bswap.i16\00" }>
@.vstr.2 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"llvm.bswap.i32\00" }>
@.vstr.3 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"llvm.bswap.i64\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"bswap\00" }>

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

define i64 @endian_swap_on_load(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %val = alloca i64, align 8
  store i64 %1, ptr %val, align 8
  %sname = alloca i64, align 8
  store i64 %2, ptr %sname, align 8
  %field_ty = alloca i64, align 8
  store i64 %3, ptr %field_ty, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !8, !tbaa !9
  %sname2 = load i64, ptr %sname, align 8, !dbg !8, !tbaa !9
  %call = call i64 @CodegenCtx.lookup_struct_endianness(i64 %ctx1, i64 %sname2), !dbg !8
  %endian = alloca i64, align 8, !dbg !8
  store i64 %call, ptr %endian, align 8, !dbg !8
    #dbg_declare(ptr %endian, !6, !DIExpression(), !13)
  %eq = icmp eq i64 %call, 0, !dbg !8
  %eq.i64 = zext i1 %eq to i64, !dbg !8
  %cond = trunc i64 %eq.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  %val3 = load i64, ptr %val, align 8, !dbg !14, !tbaa !9
  ret i64 %val3, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %eq4 = icmp eq i64 %call, 2, !dbg !14
  %eq.i645 = zext i1 %eq4 to i64, !dbg !14
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !14
  br i1 %cond6, label %then7, label %else8, !dbg !14

then7:                                            ; preds = %merge
  %val10 = load i64, ptr %val, align 8, !dbg !15, !tbaa !9
  ret i64 %val10, !dbg !15

else8:                                            ; preds = %merge
  br label %merge9, !dbg !15

merge9:                                           ; preds = %else8
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !16, !tbaa !9
  %val12 = load i64, ptr %val, align 8, !dbg !16, !tbaa !9
  %field_ty13 = load i64, ptr %field_ty, align 8, !dbg !16, !tbaa !9
  %call14 = call i64 @emit_bswap(i64 %ctx11, i64 %val12, i64 %field_ty13), !dbg !16
  ret i64 %call14, !dbg !16
}

declare i64 @CodegenCtx.lookup_struct_endianness(i64, i64)

define internal i64 @emit_bswap(i64 %0, i64 %1, i64 %2) !dbg !17 {
entry:
  %ctx = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %ctx, align 8, !dbg !26
  %val = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %val, align 8, !dbg !26
  %field_ty = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %field_ty, align 8, !dbg !26
  %field_ty1 = load i64, ptr %field_ty, align 8, !dbg !26, !tbaa !9
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !26, !tbaa !9
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !26
  %ty_i8 = load i64, ptr %field, align 8, !dbg !26
  %eq = icmp eq i64 %field_ty1, %ty_i8, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %val3 = load i64, ptr %val, align 8, !dbg !30, !tbaa !9
  ret i64 %val3, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %field_ty4 = load i64, ptr %field_ty, align 8, !dbg !30, !tbaa !9
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !9
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !30
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 13, !dbg !30
  %ty_ptr = load i64, ptr %field7, align 8, !dbg !30
  %eq8 = icmp eq i64 %field_ty4, %ty_ptr, !dbg !30
  %eq.i649 = zext i1 %eq8 to i64, !dbg !30
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !30
  br i1 %cond10, label %then11, label %else12, !dbg !30

then11:                                           ; preds = %merge
  %val14 = load i64, ptr %val, align 8, !dbg !31, !tbaa !9
  ret i64 %val14, !dbg !31

else12:                                           ; preds = %merge
  br label %merge13, !dbg !31

merge13:                                          ; preds = %else12
  %field_ty15 = load i64, ptr %field_ty, align 8, !dbg !31, !tbaa !9
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !31, !tbaa !9
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !31
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 6, !dbg !31
  %ty_i1 = load i64, ptr %field18, align 8, !dbg !31
  %eq19 = icmp eq i64 %field_ty15, %ty_i1, !dbg !31
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !31
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !31
  br i1 %cond21, label %then22, label %else23, !dbg !31

then22:                                           ; preds = %merge13
  %val25 = load i64, ptr %val, align 8, !dbg !32, !tbaa !9
  ret i64 %val25, !dbg !32

else23:                                           ; preds = %merge13
  br label %merge24, !dbg !32

merge24:                                          ; preds = %else23
  %intrinsic_name = alloca i64, align 8, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %intrinsic_name, align 8, !dbg !33, !tbaa !9
    #dbg_declare(ptr %intrinsic_name, !19, !DIExpression(), !34)
  %field_ty26 = load i64, ptr %field_ty, align 8, !dbg !33, !tbaa !9
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !33, !tbaa !9
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !33
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 8, !dbg !33
  %ty_i16 = load i64, ptr %field29, align 8, !dbg !33
  %eq30 = icmp eq i64 %field_ty26, %ty_i16, !dbg !33
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !33
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !33
  br i1 %cond32, label %then33, label %else34, !dbg !33

then33:                                           ; preds = %merge24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %intrinsic_name, align 8, !dbg !35, !tbaa !9
  br label %merge35, !dbg !35

else34:                                           ; preds = %merge24
  br label %merge35, !dbg !35

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), %then33 ], [ 0, %else34 ], !dbg !35
  %field_ty36 = load i64, ptr %field_ty, align 8, !dbg !35, !tbaa !9
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !35, !tbaa !9
  %s.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !35
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 9, !dbg !35
  %ty_i32 = load i64, ptr %field39, align 8, !dbg !35
  %eq40 = icmp eq i64 %field_ty36, %ty_i32, !dbg !35
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !35
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !35
  br i1 %cond42, label %then43, label %else44, !dbg !35

then43:                                           ; preds = %merge35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %intrinsic_name, align 8, !dbg !36, !tbaa !9
  br label %merge45, !dbg !36

else44:                                           ; preds = %merge35
  br label %merge45, !dbg !36

merge45:                                          ; preds = %else44, %then43
  %ifval46 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), %then43 ], [ 0, %else44 ], !dbg !36
  %field_ty47 = load i64, ptr %field_ty, align 8, !dbg !36, !tbaa !9
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !9
  %s.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !36
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 10, !dbg !36
  %ty_i64 = load i64, ptr %field50, align 8, !dbg !36
  %eq51 = icmp eq i64 %field_ty47, %ty_i64, !dbg !36
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !36
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !36
  br i1 %cond53, label %then54, label %else55, !dbg !36

then54:                                           ; preds = %merge45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %intrinsic_name, align 8, !dbg !37, !tbaa !9
  br label %merge56, !dbg !37

else55:                                           ; preds = %merge45
  br label %merge56, !dbg !37

merge56:                                          ; preds = %else55, %then54
  %ifval57 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), %then54 ], [ 0, %else55 ], !dbg !37
  %intrinsic_name58 = load i64, ptr %intrinsic_name, align 8, !dbg !37, !tbaa !9
  %streq = call i64 @str_eq(i64 %intrinsic_name58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !37
  %cond59 = trunc i64 %streq to i1, !dbg !37
  br i1 %cond59, label %then60, label %else61, !dbg !37

then60:                                           ; preds = %merge56
  %val63 = load i64, ptr %val, align 8, !dbg !38, !tbaa !9
  ret i64 %val63, !dbg !38

else61:                                           ; preds = %merge56
  br label %merge62, !dbg !38

merge62:                                          ; preds = %else61
  %fn_val = alloca i64, align 8, !dbg !39
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !39, !tbaa !9
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !39
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !39
  %module = load i64, ptr %field66, align 8, !dbg !39
  %intrinsic_name67 = load i64, ptr %intrinsic_name, align 8, !dbg !39, !tbaa !9
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %intrinsic_name67), !dbg !39
  store i64 %call, ptr %fn_val, align 8, !dbg !39, !tbaa !9
    #dbg_declare(ptr %fn_val, !20, !DIExpression(), !40)
  %fn_val68 = load i64, ptr %fn_val, align 8, !dbg !39, !tbaa !9
  %eq69 = icmp eq i64 %fn_val68, 0, !dbg !39
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !39
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !39
  br i1 %cond71, label %then72, label %else73, !dbg !39

then72:                                           ; preds = %merge62
  %params = alloca i64, align 8, !dbg !41
  %call75 = call i64 @List.new(), !dbg !41
  store i64 %call75, ptr %params, align 8, !dbg !41, !tbaa !9
    #dbg_declare(ptr %params, !21, !DIExpression(), !42)
  %params76 = load i64, ptr %params, align 8, !dbg !41, !tbaa !9
  %field_ty77 = load i64, ptr %field_ty, align 8, !dbg !41, !tbaa !9
  %call78 = call i64 @List.push(i64 %params76, i64 %field_ty77), !dbg !41
  %field_ty79 = load i64, ptr %field_ty, align 8, !dbg !43, !tbaa !9
  %params80 = load i64, ptr %params, align 8, !dbg !43, !tbaa !9
  %call81 = call i64 @vela_make_fn_type_typed(i64 %field_ty79, i64 %params80, i64 0), !dbg !43
  %fn_ty = alloca i64, align 8, !dbg !43
  store i64 %call81, ptr %fn_ty, align 8, !dbg !43
    #dbg_declare(ptr %fn_ty, !22, !DIExpression(), !44)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !9
  %s.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !45
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !45
  %module85 = load i64, ptr %field84, align 8, !dbg !45
  %intrinsic_name86 = load i64, ptr %intrinsic_name, align 8, !dbg !45, !tbaa !9
  %call87 = call i64 @LLVMAddFunction(i64 %module85, i64 %intrinsic_name86, i64 %call81), !dbg !45
  store i64 %call87, ptr %fn_val, align 8, !dbg !45, !tbaa !9
  br label %merge74, !dbg !45

else73:                                           ; preds = %merge62
  br label %merge74, !dbg !45

merge74:                                          ; preds = %else73, %then72
  %ifval88 = phi i64 [ %call87, %then72 ], [ 0, %else73 ], !dbg !45
  %params89 = alloca i64, align 8, !dbg !46
  %call90 = call i64 @List.new(), !dbg !46
  store i64 %call90, ptr %params89, align 8, !dbg !46, !tbaa !9
    #dbg_declare(ptr %params89, !23, !DIExpression(), !47)
  %params91 = load i64, ptr %params89, align 8, !dbg !46, !tbaa !9
  %field_ty92 = load i64, ptr %field_ty, align 8, !dbg !46, !tbaa !9
  %call93 = call i64 @List.push(i64 %params91, i64 %field_ty92), !dbg !46
  %field_ty94 = load i64, ptr %field_ty, align 8, !dbg !48, !tbaa !9
  %params95 = load i64, ptr %params89, align 8, !dbg !48, !tbaa !9
  %call96 = call i64 @vela_make_fn_type_typed(i64 %field_ty94, i64 %params95, i64 0), !dbg !48
  %fn_ty97 = alloca i64, align 8, !dbg !48
  store i64 %call96, ptr %fn_ty97, align 8, !dbg !48
    #dbg_declare(ptr %fn_ty97, !24, !DIExpression(), !49)
  %args = alloca i64, align 8, !dbg !50
  %call98 = call i64 @List.new(), !dbg !50
  store i64 %call98, ptr %args, align 8, !dbg !50, !tbaa !9
    #dbg_declare(ptr %args, !25, !DIExpression(), !51)
  %args99 = load i64, ptr %args, align 8, !dbg !50, !tbaa !9
  %val100 = load i64, ptr %val, align 8, !dbg !50, !tbaa !9
  %call101 = call i64 @List.push(i64 %args99, i64 %val100), !dbg !50
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !52, !tbaa !9
  %s.ptr103 = inttoptr i64 %ctx102 to ptr, !dbg !52
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 2, !dbg !52
  %builder = load i64, ptr %field104, align 8, !dbg !52
  %fn_val105 = load i64, ptr %fn_val, align 8, !dbg !52, !tbaa !9
  %args106 = load i64, ptr %args, align 8, !dbg !52, !tbaa !9
  %call107 = call i64 @vela_build_call(i64 %builder, i64 %call96, i64 %fn_val105, i64 %args106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !52
  ret i64 %call107, !dbg !52
}

define i64 @endian_swap_on_store(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !27 {
entry:
  %ctx = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %ctx, align 8, !dbg !16
  %val = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %val, align 8, !dbg !16
  %sname = alloca i64, align 8, !dbg !16
  store i64 %2, ptr %sname, align 8, !dbg !16
  %field_ty = alloca i64, align 8, !dbg !16
  store i64 %3, ptr %field_ty, align 8, !dbg !16
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !9
  %sname2 = load i64, ptr %sname, align 8, !dbg !53, !tbaa !9
  %call = call i64 @CodegenCtx.lookup_struct_endianness(i64 %ctx1, i64 %sname2), !dbg !53
  %endian = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %endian, align 8, !dbg !53
    #dbg_declare(ptr %endian, !29, !DIExpression(), !54)
  %eq = icmp eq i64 %call, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %val3 = load i64, ptr %val, align 8, !dbg !55, !tbaa !9
  ret i64 %val3, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %eq4 = icmp eq i64 %call, 2, !dbg !55
  %eq.i645 = zext i1 %eq4 to i64, !dbg !55
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !55
  br i1 %cond6, label %then7, label %else8, !dbg !55

then7:                                            ; preds = %merge
  %val10 = load i64, ptr %val, align 8, !dbg !56, !tbaa !9
  ret i64 %val10, !dbg !56

else8:                                            ; preds = %merge
  br label %merge9, !dbg !56

merge9:                                           ; preds = %else8
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !26, !tbaa !9
  %val12 = load i64, ptr %val, align 8, !dbg !26, !tbaa !9
  %field_ty13 = load i64, ptr %field_ty, align 8, !dbg !26, !tbaa !9
  %call14 = call i64 @emit_bswap(i64 %ctx11, i64 %val12, i64 %field_ty13), !dbg !26
  ret i64 %call14, !dbg !26
}

declare i64 @str_eq(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/endian.vl", directory: ".")
!2 = distinct !DISubprogram(name: "endian_swap_on_load", linkageName: "endian_swap_on_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "endian", scope: !2, file: !1, line: 24, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 24, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 24, scope: !2)
!14 = !DILocation(line: 25, column: 22, scope: !2)
!15 = !DILocation(line: 26, column: 22, scope: !2)
!16 = !DILocation(line: 28, column: 5, scope: !2)
!17 = distinct !DISubprogram(name: "emit_bswap", linkageName: "emit_bswap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !20, !21, !22, !23, !24, !25}
!19 = !DILocalVariable(name: "intrinsic_name", scope: !17, file: !1, line: 46, type: !7)
!20 = !DILocalVariable(name: "fn_val", scope: !17, file: !1, line: 59, type: !7)
!21 = !DILocalVariable(name: "params", scope: !17, file: !1, line: 61, type: !7)
!22 = !DILocalVariable(name: "fn_ty", scope: !17, file: !1, line: 63, type: !7)
!23 = !DILocalVariable(name: "params", scope: !17, file: !1, line: 68, type: !7)
!24 = !DILocalVariable(name: "fn_ty", scope: !17, file: !1, line: 70, type: !7)
!25 = !DILocalVariable(name: "args", scope: !17, file: !1, line: 71, type: !7)
!26 = !DILocation(line: 36, column: 5, scope: !27)
!27 = distinct !DISubprogram(name: "endian_swap_on_store", linkageName: "endian_swap_on_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "endian", scope: !27, file: !1, line: 33, type: !7)
!30 = !DILocation(line: 42, column: 32, scope: !17)
!31 = !DILocation(line: 43, column: 33, scope: !17)
!32 = !DILocation(line: 44, column: 32, scope: !17)
!33 = !DILocation(line: 46, column: 5, scope: !17)
!34 = !DILocation(line: 46, scope: !17)
!35 = !DILocation(line: 48, column: 24, scope: !17)
!36 = !DILocation(line: 51, column: 24, scope: !17)
!37 = !DILocation(line: 54, column: 24, scope: !17)
!38 = !DILocation(line: 56, column: 31, scope: !17)
!39 = !DILocation(line: 59, column: 5, scope: !17)
!40 = !DILocation(line: 59, scope: !17)
!41 = !DILocation(line: 61, column: 9, scope: !17)
!42 = !DILocation(line: 61, scope: !17)
!43 = !DILocation(line: 63, column: 9, scope: !17)
!44 = !DILocation(line: 63, scope: !17)
!45 = !DILocation(line: 64, column: 16, scope: !17)
!46 = !DILocation(line: 68, column: 5, scope: !17)
!47 = !DILocation(line: 68, scope: !17)
!48 = !DILocation(line: 70, column: 5, scope: !17)
!49 = !DILocation(line: 70, scope: !17)
!50 = !DILocation(line: 71, column: 5, scope: !17)
!51 = !DILocation(line: 71, scope: !17)
!52 = !DILocation(line: 73, column: 5, scope: !17)
!53 = !DILocation(line: 33, column: 5, scope: !27)
!54 = !DILocation(line: 33, scope: !27)
!55 = !DILocation(line: 34, column: 22, scope: !27)
!56 = !DILocation(line: 35, column: 22, scope: !27)
