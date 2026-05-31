; ModuleID = 'bootstrap/stage2/src/codegen/simd.vl'
source_filename = "bootstrap/stage2/src/codegen/simd.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat0\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat1\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat2\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat3\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat4\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat5\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat6\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat7\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat8\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"splat9\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"splat10\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"splat11\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"splat12\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"splat13\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"splat14\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"splat15\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMVectorType(i64, i64)

declare i64 @LLVMGetVectorSize(i64)

declare i64 @LLVMGetElementType(i64)

declare i64 @LLVMInt1TypeInContext(i64)

declare i64 @LLVMInt8TypeInContext(i64)

declare i64 @LLVMInt16TypeInContext(i64)

declare i64 @LLVMInt32TypeInContext(i64)

declare i64 @LLVMInt64TypeInContext(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMGetUndef(i64)

declare i64 @LLVMConstInsertElement(i64, i64, i64)

declare i64 @LLVMConstExtractElement(i64, i64)

declare i64 @LLVMBuildInsertElement(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildExtractElement(i64, i64, i64, i64)

declare i64 @LLVMBuildShuffleVector(i64, i64, i64, i64, i64)

define i64 @simd_vector_type(i64 %0, i64 %1) !dbg !2 {
entry:
  %elem_type = alloca i64, align 8
  store i64 %0, ptr %elem_type, align 8
  %num_elems = alloca i64, align 8
  store i64 %1, ptr %num_elems, align 8
  %elem_type1 = load i64, ptr %elem_type, align 8, !dbg !5, !tbaa !6
  %num_elems2 = load i64, ptr %num_elems, align 8, !dbg !5, !tbaa !6
  %call = call i64 @LLVMVectorType(i64 %elem_type1, i64 %num_elems2), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @simd_vector_size(i64 %0) !dbg !10 {
entry:
  %vec_ty = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %vec_ty, align 8, !dbg !5
  %vec_ty1 = load i64, ptr %vec_ty, align 8, !dbg !11, !tbaa !6
  %call = call i64 @LLVMGetVectorSize(i64 %vec_ty1), !dbg !11
  ret i64 %call, !dbg !11
}

define i64 @simd_elem_type(i64 %0) !dbg !12 {
entry:
  %vec_ty = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %vec_ty, align 8, !dbg !11
  %vec_ty1 = load i64, ptr %vec_ty, align 8, !dbg !13, !tbaa !6
  %call = call i64 @LLVMGetElementType(i64 %vec_ty1), !dbg !13
  ret i64 %call, !dbg !13
}

define i64 @simd_v128_i8_type(i64 %0) !dbg !14 {
entry:
  %ctx = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %ctx, align 8, !dbg !13
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %call = call i64 @LLVMInt8TypeInContext(i64 %ctx1), !dbg !18
  %i8_ty = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %i8_ty, align 8, !dbg !18
    #dbg_declare(ptr %i8_ty, !16, !DIExpression(), !19)
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 16), !dbg !20
  ret i64 %call2, !dbg !20
}

define i64 @simd_v128_i16_type(i64 %0) !dbg !21 {
entry:
  %ctx = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %ctx, align 8, !dbg !20
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !6
  %call = call i64 @LLVMInt16TypeInContext(i64 %ctx1), !dbg !24
  %i16_ty = alloca i64, align 8, !dbg !24
  store i64 %call, ptr %i16_ty, align 8, !dbg !24
    #dbg_declare(ptr %i16_ty, !23, !DIExpression(), !25)
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 8), !dbg !26
  ret i64 %call2, !dbg !26
}

define i64 @simd_v128_i32_type(i64 %0) !dbg !27 {
entry:
  %ctx = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %ctx, align 8, !dbg !26
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !6
  %call = call i64 @LLVMInt32TypeInContext(i64 %ctx1), !dbg !30
  %i32_ty = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %i32_ty, align 8, !dbg !30
    #dbg_declare(ptr %i32_ty, !29, !DIExpression(), !31)
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 4), !dbg !32
  ret i64 %call2, !dbg !32
}

define i64 @simd_v128_i64_type(i64 %0) !dbg !33 {
entry:
  %ctx = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %ctx, align 8, !dbg !32
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !6
  %call = call i64 @LLVMInt64TypeInContext(i64 %ctx1), !dbg !36
  %i64_ty = alloca i64, align 8, !dbg !36
  store i64 %call, ptr %i64_ty, align 8, !dbg !36
    #dbg_declare(ptr %i64_ty, !35, !DIExpression(), !37)
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 2), !dbg !38
  ret i64 %call2, !dbg !38
}

define i64 @simd_v256_i8_type(i64 %0) !dbg !39 {
entry:
  %ctx = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %ctx, align 8, !dbg !38
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !42, !tbaa !6
  %call = call i64 @LLVMInt8TypeInContext(i64 %ctx1), !dbg !42
  %i8_ty = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %i8_ty, align 8, !dbg !42
    #dbg_declare(ptr %i8_ty, !41, !DIExpression(), !43)
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 32), !dbg !44
  ret i64 %call2, !dbg !44
}

define i64 @simd_const_splat_i8(i64 %0, i64 %1) !dbg !45 {
entry:
  %ctx = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %ctx, align 8, !dbg !44
  %val = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %val, align 8, !dbg !44
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !52, !tbaa !6
  %call = call i64 @LLVMInt8TypeInContext(i64 %ctx1), !dbg !52
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 16), !dbg !52
  %vec_ty = alloca i64, align 8, !dbg !52
  store i64 %call2, ptr %vec_ty, align 8, !dbg !52
    #dbg_declare(ptr %vec_ty, !47, !DIExpression(), !53)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !6
  %call4 = call i64 @LLVMInt8TypeInContext(i64 %ctx3), !dbg !54
  %i8_ty = alloca i64, align 8, !dbg !54
  store i64 %call4, ptr %i8_ty, align 8, !dbg !54
    #dbg_declare(ptr %i8_ty, !48, !DIExpression(), !55)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !6
  %call6 = call i64 @LLVMInt32TypeInContext(i64 %ctx5), !dbg !56
  %i32_ty = alloca i64, align 8, !dbg !56
  store i64 %call6, ptr %i32_ty, align 8, !dbg !56
    #dbg_declare(ptr %i32_ty, !49, !DIExpression(), !57)
  %val7 = load i64, ptr %val, align 8, !dbg !58, !tbaa !6
  %call8 = call i64 @LLVMConstInt(i64 %call4, i64 %val7, i64 0), !dbg !58
  %scalar = alloca i64, align 8, !dbg !58
  store i64 %call8, ptr %scalar, align 8, !dbg !58
    #dbg_declare(ptr %scalar, !50, !DIExpression(), !59)
  %vec = alloca i64, align 8, !dbg !60
  %call9 = call i64 @LLVMGetUndef(i64 %call2), !dbg !60
  store i64 %call9, ptr %vec, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %vec, !51, !DIExpression(), !61)
  %vec10 = load i64, ptr %vec, align 8, !dbg !60, !tbaa !6
  %eq = icmp eq i64 %vec10, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i64 0, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %vec11 = load i64, ptr %vec, align 8, !dbg !63, !tbaa !6
  %call12 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !63
  %call13 = call i64 @LLVMConstInsertElement(i64 %vec11, i64 %call8, i64 %call12), !dbg !63
  store i64 %call13, ptr %vec, align 8, !dbg !63, !tbaa !6
  %vec14 = load i64, ptr %vec, align 8, !dbg !64, !tbaa !6
  %call15 = call i64 @LLVMConstInt(i64 %call6, i64 1, i64 0), !dbg !64
  %call16 = call i64 @LLVMConstInsertElement(i64 %vec14, i64 %call8, i64 %call15), !dbg !64
  store i64 %call16, ptr %vec, align 8, !dbg !64, !tbaa !6
  %vec17 = load i64, ptr %vec, align 8, !dbg !65, !tbaa !6
  %call18 = call i64 @LLVMConstInt(i64 %call6, i64 2, i64 0), !dbg !65
  %call19 = call i64 @LLVMConstInsertElement(i64 %vec17, i64 %call8, i64 %call18), !dbg !65
  store i64 %call19, ptr %vec, align 8, !dbg !65, !tbaa !6
  %vec20 = load i64, ptr %vec, align 8, !dbg !66, !tbaa !6
  %call21 = call i64 @LLVMConstInt(i64 %call6, i64 3, i64 0), !dbg !66
  %call22 = call i64 @LLVMConstInsertElement(i64 %vec20, i64 %call8, i64 %call21), !dbg !66
  store i64 %call22, ptr %vec, align 8, !dbg !66, !tbaa !6
  %vec23 = load i64, ptr %vec, align 8, !dbg !67, !tbaa !6
  %call24 = call i64 @LLVMConstInt(i64 %call6, i64 4, i64 0), !dbg !67
  %call25 = call i64 @LLVMConstInsertElement(i64 %vec23, i64 %call8, i64 %call24), !dbg !67
  store i64 %call25, ptr %vec, align 8, !dbg !67, !tbaa !6
  %vec26 = load i64, ptr %vec, align 8, !dbg !68, !tbaa !6
  %call27 = call i64 @LLVMConstInt(i64 %call6, i64 5, i64 0), !dbg !68
  %call28 = call i64 @LLVMConstInsertElement(i64 %vec26, i64 %call8, i64 %call27), !dbg !68
  store i64 %call28, ptr %vec, align 8, !dbg !68, !tbaa !6
  %vec29 = load i64, ptr %vec, align 8, !dbg !69, !tbaa !6
  %call30 = call i64 @LLVMConstInt(i64 %call6, i64 6, i64 0), !dbg !69
  %call31 = call i64 @LLVMConstInsertElement(i64 %vec29, i64 %call8, i64 %call30), !dbg !69
  store i64 %call31, ptr %vec, align 8, !dbg !69, !tbaa !6
  %vec32 = load i64, ptr %vec, align 8, !dbg !70, !tbaa !6
  %call33 = call i64 @LLVMConstInt(i64 %call6, i64 7, i64 0), !dbg !70
  %call34 = call i64 @LLVMConstInsertElement(i64 %vec32, i64 %call8, i64 %call33), !dbg !70
  store i64 %call34, ptr %vec, align 8, !dbg !70, !tbaa !6
  %vec35 = load i64, ptr %vec, align 8, !dbg !71, !tbaa !6
  %call36 = call i64 @LLVMConstInt(i64 %call6, i64 8, i64 0), !dbg !71
  %call37 = call i64 @LLVMConstInsertElement(i64 %vec35, i64 %call8, i64 %call36), !dbg !71
  store i64 %call37, ptr %vec, align 8, !dbg !71, !tbaa !6
  %vec38 = load i64, ptr %vec, align 8, !dbg !72, !tbaa !6
  %call39 = call i64 @LLVMConstInt(i64 %call6, i64 9, i64 0), !dbg !72
  %call40 = call i64 @LLVMConstInsertElement(i64 %vec38, i64 %call8, i64 %call39), !dbg !72
  store i64 %call40, ptr %vec, align 8, !dbg !72, !tbaa !6
  %vec41 = load i64, ptr %vec, align 8, !dbg !73, !tbaa !6
  %call42 = call i64 @LLVMConstInt(i64 %call6, i64 10, i64 0), !dbg !73
  %call43 = call i64 @LLVMConstInsertElement(i64 %vec41, i64 %call8, i64 %call42), !dbg !73
  store i64 %call43, ptr %vec, align 8, !dbg !73, !tbaa !6
  %vec44 = load i64, ptr %vec, align 8, !dbg !74, !tbaa !6
  %call45 = call i64 @LLVMConstInt(i64 %call6, i64 11, i64 0), !dbg !74
  %call46 = call i64 @LLVMConstInsertElement(i64 %vec44, i64 %call8, i64 %call45), !dbg !74
  store i64 %call46, ptr %vec, align 8, !dbg !74, !tbaa !6
  %vec47 = load i64, ptr %vec, align 8, !dbg !75, !tbaa !6
  %call48 = call i64 @LLVMConstInt(i64 %call6, i64 12, i64 0), !dbg !75
  %call49 = call i64 @LLVMConstInsertElement(i64 %vec47, i64 %call8, i64 %call48), !dbg !75
  store i64 %call49, ptr %vec, align 8, !dbg !75, !tbaa !6
  %vec50 = load i64, ptr %vec, align 8, !dbg !76, !tbaa !6
  %call51 = call i64 @LLVMConstInt(i64 %call6, i64 13, i64 0), !dbg !76
  %call52 = call i64 @LLVMConstInsertElement(i64 %vec50, i64 %call8, i64 %call51), !dbg !76
  store i64 %call52, ptr %vec, align 8, !dbg !76, !tbaa !6
  %vec53 = load i64, ptr %vec, align 8, !dbg !77, !tbaa !6
  %call54 = call i64 @LLVMConstInt(i64 %call6, i64 14, i64 0), !dbg !77
  %call55 = call i64 @LLVMConstInsertElement(i64 %vec53, i64 %call8, i64 %call54), !dbg !77
  store i64 %call55, ptr %vec, align 8, !dbg !77, !tbaa !6
  %vec56 = load i64, ptr %vec, align 8, !dbg !78, !tbaa !6
  %call57 = call i64 @LLVMConstInt(i64 %call6, i64 15, i64 0), !dbg !78
  %call58 = call i64 @LLVMConstInsertElement(i64 %vec56, i64 %call8, i64 %call57), !dbg !78
  store i64 %call58, ptr %vec, align 8, !dbg !78, !tbaa !6
  %vec59 = load i64, ptr %vec, align 8, !dbg !79, !tbaa !6
  ret i64 %vec59, !dbg !79
}

define i64 @simd_build_splat_i8(i64 %0, i64 %1, i64 %2) !dbg !80 {
entry:
  %builder = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %builder, align 8, !dbg !79
  %ctx = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %ctx, align 8, !dbg !79
  %val = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %val, align 8, !dbg !79
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !85, !tbaa !6
  %call = call i64 @LLVMInt8TypeInContext(i64 %ctx1), !dbg !85
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 16), !dbg !85
  %vec_ty = alloca i64, align 8, !dbg !85
  store i64 %call2, ptr %vec_ty, align 8, !dbg !85
    #dbg_declare(ptr %vec_ty, !82, !DIExpression(), !86)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !6
  %call4 = call i64 @LLVMInt32TypeInContext(i64 %ctx3), !dbg !87
  %i32_ty = alloca i64, align 8, !dbg !87
  store i64 %call4, ptr %i32_ty, align 8, !dbg !87
    #dbg_declare(ptr %i32_ty, !83, !DIExpression(), !88)
  %vec = alloca i64, align 8, !dbg !89
  %call5 = call i64 @LLVMGetUndef(i64 %call2), !dbg !89
  store i64 %call5, ptr %vec, align 8, !dbg !89, !tbaa !6
    #dbg_declare(ptr %vec, !84, !DIExpression(), !90)
  %vec6 = load i64, ptr %vec, align 8, !dbg !89, !tbaa !6
  %eq = icmp eq i64 %vec6, 0, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i64 0, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %builder7 = load i64, ptr %builder, align 8, !dbg !92, !tbaa !6
  %vec8 = load i64, ptr %vec, align 8, !dbg !92, !tbaa !6
  %val9 = load i64, ptr %val, align 8, !dbg !92, !tbaa !6
  %call10 = call i64 @LLVMConstInt(i64 %call4, i64 0, i64 0), !dbg !92
  %call11 = call i64 @LLVMBuildInsertElement(i64 %builder7, i64 %vec8, i64 %val9, i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !92
  store i64 %call11, ptr %vec, align 8, !dbg !92, !tbaa !6
  %builder12 = load i64, ptr %builder, align 8, !dbg !93, !tbaa !6
  %vec13 = load i64, ptr %vec, align 8, !dbg !93, !tbaa !6
  %val14 = load i64, ptr %val, align 8, !dbg !93, !tbaa !6
  %call15 = call i64 @LLVMConstInt(i64 %call4, i64 1, i64 0), !dbg !93
  %call16 = call i64 @LLVMBuildInsertElement(i64 %builder12, i64 %vec13, i64 %val14, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !93
  store i64 %call16, ptr %vec, align 8, !dbg !93, !tbaa !6
  %builder17 = load i64, ptr %builder, align 8, !dbg !94, !tbaa !6
  %vec18 = load i64, ptr %vec, align 8, !dbg !94, !tbaa !6
  %val19 = load i64, ptr %val, align 8, !dbg !94, !tbaa !6
  %call20 = call i64 @LLVMConstInt(i64 %call4, i64 2, i64 0), !dbg !94
  %call21 = call i64 @LLVMBuildInsertElement(i64 %builder17, i64 %vec18, i64 %val19, i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !94
  store i64 %call21, ptr %vec, align 8, !dbg !94, !tbaa !6
  %builder22 = load i64, ptr %builder, align 8, !dbg !95, !tbaa !6
  %vec23 = load i64, ptr %vec, align 8, !dbg !95, !tbaa !6
  %val24 = load i64, ptr %val, align 8, !dbg !95, !tbaa !6
  %call25 = call i64 @LLVMConstInt(i64 %call4, i64 3, i64 0), !dbg !95
  %call26 = call i64 @LLVMBuildInsertElement(i64 %builder22, i64 %vec23, i64 %val24, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !95
  store i64 %call26, ptr %vec, align 8, !dbg !95, !tbaa !6
  %builder27 = load i64, ptr %builder, align 8, !dbg !96, !tbaa !6
  %vec28 = load i64, ptr %vec, align 8, !dbg !96, !tbaa !6
  %val29 = load i64, ptr %val, align 8, !dbg !96, !tbaa !6
  %call30 = call i64 @LLVMConstInt(i64 %call4, i64 4, i64 0), !dbg !96
  %call31 = call i64 @LLVMBuildInsertElement(i64 %builder27, i64 %vec28, i64 %val29, i64 %call30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !96
  store i64 %call31, ptr %vec, align 8, !dbg !96, !tbaa !6
  %builder32 = load i64, ptr %builder, align 8, !dbg !97, !tbaa !6
  %vec33 = load i64, ptr %vec, align 8, !dbg !97, !tbaa !6
  %val34 = load i64, ptr %val, align 8, !dbg !97, !tbaa !6
  %call35 = call i64 @LLVMConstInt(i64 %call4, i64 5, i64 0), !dbg !97
  %call36 = call i64 @LLVMBuildInsertElement(i64 %builder32, i64 %vec33, i64 %val34, i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !97
  store i64 %call36, ptr %vec, align 8, !dbg !97, !tbaa !6
  %builder37 = load i64, ptr %builder, align 8, !dbg !98, !tbaa !6
  %vec38 = load i64, ptr %vec, align 8, !dbg !98, !tbaa !6
  %val39 = load i64, ptr %val, align 8, !dbg !98, !tbaa !6
  %call40 = call i64 @LLVMConstInt(i64 %call4, i64 6, i64 0), !dbg !98
  %call41 = call i64 @LLVMBuildInsertElement(i64 %builder37, i64 %vec38, i64 %val39, i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !98
  store i64 %call41, ptr %vec, align 8, !dbg !98, !tbaa !6
  %builder42 = load i64, ptr %builder, align 8, !dbg !99, !tbaa !6
  %vec43 = load i64, ptr %vec, align 8, !dbg !99, !tbaa !6
  %val44 = load i64, ptr %val, align 8, !dbg !99, !tbaa !6
  %call45 = call i64 @LLVMConstInt(i64 %call4, i64 7, i64 0), !dbg !99
  %call46 = call i64 @LLVMBuildInsertElement(i64 %builder42, i64 %vec43, i64 %val44, i64 %call45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !99
  store i64 %call46, ptr %vec, align 8, !dbg !99, !tbaa !6
  %builder47 = load i64, ptr %builder, align 8, !dbg !100, !tbaa !6
  %vec48 = load i64, ptr %vec, align 8, !dbg !100, !tbaa !6
  %val49 = load i64, ptr %val, align 8, !dbg !100, !tbaa !6
  %call50 = call i64 @LLVMConstInt(i64 %call4, i64 8, i64 0), !dbg !100
  %call51 = call i64 @LLVMBuildInsertElement(i64 %builder47, i64 %vec48, i64 %val49, i64 %call50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !100
  store i64 %call51, ptr %vec, align 8, !dbg !100, !tbaa !6
  %builder52 = load i64, ptr %builder, align 8, !dbg !101, !tbaa !6
  %vec53 = load i64, ptr %vec, align 8, !dbg !101, !tbaa !6
  %val54 = load i64, ptr %val, align 8, !dbg !101, !tbaa !6
  %call55 = call i64 @LLVMConstInt(i64 %call4, i64 9, i64 0), !dbg !101
  %call56 = call i64 @LLVMBuildInsertElement(i64 %builder52, i64 %vec53, i64 %val54, i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !101
  store i64 %call56, ptr %vec, align 8, !dbg !101, !tbaa !6
  %builder57 = load i64, ptr %builder, align 8, !dbg !102, !tbaa !6
  %vec58 = load i64, ptr %vec, align 8, !dbg !102, !tbaa !6
  %val59 = load i64, ptr %val, align 8, !dbg !102, !tbaa !6
  %call60 = call i64 @LLVMConstInt(i64 %call4, i64 10, i64 0), !dbg !102
  %call61 = call i64 @LLVMBuildInsertElement(i64 %builder57, i64 %vec58, i64 %val59, i64 %call60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !102
  store i64 %call61, ptr %vec, align 8, !dbg !102, !tbaa !6
  %builder62 = load i64, ptr %builder, align 8, !dbg !103, !tbaa !6
  %vec63 = load i64, ptr %vec, align 8, !dbg !103, !tbaa !6
  %val64 = load i64, ptr %val, align 8, !dbg !103, !tbaa !6
  %call65 = call i64 @LLVMConstInt(i64 %call4, i64 11, i64 0), !dbg !103
  %call66 = call i64 @LLVMBuildInsertElement(i64 %builder62, i64 %vec63, i64 %val64, i64 %call65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !103
  store i64 %call66, ptr %vec, align 8, !dbg !103, !tbaa !6
  %builder67 = load i64, ptr %builder, align 8, !dbg !104, !tbaa !6
  %vec68 = load i64, ptr %vec, align 8, !dbg !104, !tbaa !6
  %val69 = load i64, ptr %val, align 8, !dbg !104, !tbaa !6
  %call70 = call i64 @LLVMConstInt(i64 %call4, i64 12, i64 0), !dbg !104
  %call71 = call i64 @LLVMBuildInsertElement(i64 %builder67, i64 %vec68, i64 %val69, i64 %call70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !104
  store i64 %call71, ptr %vec, align 8, !dbg !104, !tbaa !6
  %builder72 = load i64, ptr %builder, align 8, !dbg !105, !tbaa !6
  %vec73 = load i64, ptr %vec, align 8, !dbg !105, !tbaa !6
  %val74 = load i64, ptr %val, align 8, !dbg !105, !tbaa !6
  %call75 = call i64 @LLVMConstInt(i64 %call4, i64 13, i64 0), !dbg !105
  %call76 = call i64 @LLVMBuildInsertElement(i64 %builder72, i64 %vec73, i64 %val74, i64 %call75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !105
  store i64 %call76, ptr %vec, align 8, !dbg !105, !tbaa !6
  %builder77 = load i64, ptr %builder, align 8, !dbg !106, !tbaa !6
  %vec78 = load i64, ptr %vec, align 8, !dbg !106, !tbaa !6
  %val79 = load i64, ptr %val, align 8, !dbg !106, !tbaa !6
  %call80 = call i64 @LLVMConstInt(i64 %call4, i64 14, i64 0), !dbg !106
  %call81 = call i64 @LLVMBuildInsertElement(i64 %builder77, i64 %vec78, i64 %val79, i64 %call80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !106
  store i64 %call81, ptr %vec, align 8, !dbg !106, !tbaa !6
  %builder82 = load i64, ptr %builder, align 8, !dbg !107, !tbaa !6
  %vec83 = load i64, ptr %vec, align 8, !dbg !107, !tbaa !6
  %val84 = load i64, ptr %val, align 8, !dbg !107, !tbaa !6
  %call85 = call i64 @LLVMConstInt(i64 %call4, i64 15, i64 0), !dbg !107
  %call86 = call i64 @LLVMBuildInsertElement(i64 %builder82, i64 %vec83, i64 %val84, i64 %call85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !107
  store i64 %call86, ptr %vec, align 8, !dbg !107, !tbaa !6
  %vec87 = load i64, ptr %vec, align 8, !dbg !108, !tbaa !6
  ret i64 %vec87, !dbg !108
}

define i64 @simd_build_insert(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !109 {
entry:
  %builder = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %builder, align 8, !dbg !108
  %vec = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %vec, align 8, !dbg !108
  %val = alloca i64, align 8, !dbg !108
  store i64 %2, ptr %val, align 8, !dbg !108
  %idx = alloca i64, align 8, !dbg !108
  store i64 %3, ptr %idx, align 8, !dbg !108
  %name = alloca i64, align 8, !dbg !108
  store i64 %4, ptr %name, align 8, !dbg !108
  %builder1 = load i64, ptr %builder, align 8, !dbg !110, !tbaa !6
  %vec2 = load i64, ptr %vec, align 8, !dbg !110, !tbaa !6
  %val3 = load i64, ptr %val, align 8, !dbg !110, !tbaa !6
  %idx4 = load i64, ptr %idx, align 8, !dbg !110, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !110, !tbaa !6
  %call = call i64 @LLVMBuildInsertElement(i64 %builder1, i64 %vec2, i64 %val3, i64 %idx4, i64 %name5), !dbg !110
  ret i64 %call, !dbg !110
}

define i64 @simd_build_extract(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !111 {
entry:
  %builder = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %builder, align 8, !dbg !110
  %vec = alloca i64, align 8, !dbg !110
  store i64 %1, ptr %vec, align 8, !dbg !110
  %idx = alloca i64, align 8, !dbg !110
  store i64 %2, ptr %idx, align 8, !dbg !110
  %name = alloca i64, align 8, !dbg !110
  store i64 %3, ptr %name, align 8, !dbg !110
  %builder1 = load i64, ptr %builder, align 8, !dbg !112, !tbaa !6
  %vec2 = load i64, ptr %vec, align 8, !dbg !112, !tbaa !6
  %idx3 = load i64, ptr %idx, align 8, !dbg !112, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !112, !tbaa !6
  %call = call i64 @LLVMBuildExtractElement(i64 %builder1, i64 %vec2, i64 %idx3, i64 %name4), !dbg !112
  ret i64 %call, !dbg !112
}

define i64 @simd_build_shuffle(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !113 {
entry:
  %builder = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %builder, align 8, !dbg !112
  %v1 = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %v1, align 8, !dbg !112
  %v2 = alloca i64, align 8, !dbg !112
  store i64 %2, ptr %v2, align 8, !dbg !112
  %mask = alloca i64, align 8, !dbg !112
  store i64 %3, ptr %mask, align 8, !dbg !112
  %name = alloca i64, align 8, !dbg !112
  store i64 %4, ptr %name, align 8, !dbg !112
  %builder1 = load i64, ptr %builder, align 8, !dbg !114, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !114, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !114, !tbaa !6
  %mask4 = load i64, ptr %mask, align 8, !dbg !114, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !114, !tbaa !6
  %call = call i64 @LLVMBuildShuffleVector(i64 %builder1, i64 %v12, i64 %v23, i64 %mask4, i64 %name5), !dbg !114
  ret i64 %call, !dbg !114
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/simd.vl", directory: ".")
!2 = distinct !DISubprogram(name: "simd_vector_type", linkageName: "simd_vector_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 44, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "simd_vector_size", linkageName: "simd_vector_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 49, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "simd_elem_type", linkageName: "simd_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 54, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "simd_v128_i8_type", linkageName: "simd_v128_i8_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "i8_ty", scope: !14, file: !1, line: 63, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocation(line: 63, column: 5, scope: !14)
!19 = !DILocation(line: 63, scope: !14)
!20 = !DILocation(line: 64, column: 5, scope: !14)
!21 = distinct !DISubprogram(name: "simd_v128_i16_type", linkageName: "simd_v128_i16_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "i16_ty", scope: !21, file: !1, line: 69, type: !17)
!24 = !DILocation(line: 69, column: 5, scope: !21)
!25 = !DILocation(line: 69, scope: !21)
!26 = !DILocation(line: 70, column: 5, scope: !21)
!27 = distinct !DISubprogram(name: "simd_v128_i32_type", linkageName: "simd_v128_i32_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "i32_ty", scope: !27, file: !1, line: 75, type: !17)
!30 = !DILocation(line: 75, column: 5, scope: !27)
!31 = !DILocation(line: 75, scope: !27)
!32 = !DILocation(line: 76, column: 5, scope: !27)
!33 = distinct !DISubprogram(name: "simd_v128_i64_type", linkageName: "simd_v128_i64_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "i64_ty", scope: !33, file: !1, line: 81, type: !17)
!36 = !DILocation(line: 81, column: 5, scope: !33)
!37 = !DILocation(line: 81, scope: !33)
!38 = !DILocation(line: 82, column: 5, scope: !33)
!39 = distinct !DISubprogram(name: "simd_v256_i8_type", linkageName: "simd_v256_i8_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "i8_ty", scope: !39, file: !1, line: 91, type: !17)
!42 = !DILocation(line: 91, column: 5, scope: !39)
!43 = !DILocation(line: 91, scope: !39)
!44 = !DILocation(line: 92, column: 5, scope: !39)
!45 = distinct !DISubprogram(name: "simd_const_splat_i8", linkageName: "simd_const_splat_i8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49, !50, !51}
!47 = !DILocalVariable(name: "vec_ty", scope: !45, file: !1, line: 103, type: !17)
!48 = !DILocalVariable(name: "i8_ty", scope: !45, file: !1, line: 104, type: !17)
!49 = !DILocalVariable(name: "i32_ty", scope: !45, file: !1, line: 105, type: !17)
!50 = !DILocalVariable(name: "scalar", scope: !45, file: !1, line: 106, type: !17)
!51 = !DILocalVariable(name: "vec", scope: !45, file: !1, line: 107, type: !17)
!52 = !DILocation(line: 103, column: 5, scope: !45)
!53 = !DILocation(line: 103, scope: !45)
!54 = !DILocation(line: 104, column: 5, scope: !45)
!55 = !DILocation(line: 104, scope: !45)
!56 = !DILocation(line: 105, column: 5, scope: !45)
!57 = !DILocation(line: 105, scope: !45)
!58 = !DILocation(line: 106, column: 5, scope: !45)
!59 = !DILocation(line: 106, scope: !45)
!60 = !DILocation(line: 107, column: 5, scope: !45)
!61 = !DILocation(line: 107, scope: !45)
!62 = !DILocation(line: 108, column: 19, scope: !45)
!63 = !DILocation(line: 109, column: 9, scope: !45)
!64 = !DILocation(line: 110, column: 9, scope: !45)
!65 = !DILocation(line: 111, column: 9, scope: !45)
!66 = !DILocation(line: 112, column: 9, scope: !45)
!67 = !DILocation(line: 113, column: 9, scope: !45)
!68 = !DILocation(line: 114, column: 9, scope: !45)
!69 = !DILocation(line: 115, column: 9, scope: !45)
!70 = !DILocation(line: 116, column: 9, scope: !45)
!71 = !DILocation(line: 117, column: 9, scope: !45)
!72 = !DILocation(line: 118, column: 9, scope: !45)
!73 = !DILocation(line: 119, column: 9, scope: !45)
!74 = !DILocation(line: 120, column: 9, scope: !45)
!75 = !DILocation(line: 121, column: 9, scope: !45)
!76 = !DILocation(line: 122, column: 9, scope: !45)
!77 = !DILocation(line: 123, column: 9, scope: !45)
!78 = !DILocation(line: 124, column: 9, scope: !45)
!79 = !DILocation(line: 125, column: 5, scope: !45)
!80 = distinct !DISubprogram(name: "simd_build_splat_i8", linkageName: "simd_build_splat_i8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84}
!82 = !DILocalVariable(name: "vec_ty", scope: !80, file: !1, line: 136, type: !17)
!83 = !DILocalVariable(name: "i32_ty", scope: !80, file: !1, line: 137, type: !17)
!84 = !DILocalVariable(name: "vec", scope: !80, file: !1, line: 138, type: !17)
!85 = !DILocation(line: 136, column: 5, scope: !80)
!86 = !DILocation(line: 136, scope: !80)
!87 = !DILocation(line: 137, column: 5, scope: !80)
!88 = !DILocation(line: 137, scope: !80)
!89 = !DILocation(line: 138, column: 5, scope: !80)
!90 = !DILocation(line: 138, scope: !80)
!91 = !DILocation(line: 139, column: 19, scope: !80)
!92 = !DILocation(line: 140, column: 9, scope: !80)
!93 = !DILocation(line: 141, column: 9, scope: !80)
!94 = !DILocation(line: 142, column: 9, scope: !80)
!95 = !DILocation(line: 143, column: 9, scope: !80)
!96 = !DILocation(line: 144, column: 9, scope: !80)
!97 = !DILocation(line: 145, column: 9, scope: !80)
!98 = !DILocation(line: 146, column: 9, scope: !80)
!99 = !DILocation(line: 147, column: 9, scope: !80)
!100 = !DILocation(line: 148, column: 9, scope: !80)
!101 = !DILocation(line: 149, column: 9, scope: !80)
!102 = !DILocation(line: 150, column: 9, scope: !80)
!103 = !DILocation(line: 151, column: 9, scope: !80)
!104 = !DILocation(line: 152, column: 9, scope: !80)
!105 = !DILocation(line: 153, column: 9, scope: !80)
!106 = !DILocation(line: 154, column: 9, scope: !80)
!107 = !DILocation(line: 155, column: 9, scope: !80)
!108 = !DILocation(line: 156, column: 5, scope: !80)
!109 = distinct !DISubprogram(name: "simd_build_insert", linkageName: "simd_build_insert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 165, column: 5, scope: !109)
!111 = distinct !DISubprogram(name: "simd_build_extract", linkageName: "simd_build_extract", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = !DILocation(line: 170, column: 5, scope: !111)
!113 = distinct !DISubprogram(name: "simd_build_shuffle", linkageName: "simd_build_shuffle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 175, column: 5, scope: !113)
