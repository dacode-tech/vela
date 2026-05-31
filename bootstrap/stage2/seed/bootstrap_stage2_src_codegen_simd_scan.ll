; ModuleID = 'bootstrap/stage2/src/codegen/simd_scan.vl'
source_filename = "bootstrap/stage2/src/codegen/simd_scan.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@SIMD_SCAN_LBRACE = constant i64 123
@SIMD_SCAN_RBRACE = constant i64 125
@SIMD_SCAN_LBRACKET = constant i64 91
@SIMD_SCAN_RBRACKET = constant i64 93
@SIMD_SCAN_COLON = constant i64 58
@SIMD_SCAN_COMMA = constant i64 44
@SIMD_SCAN_QUOTE = constant i64 34
@SIMD_SCAN_BACKSLASH = constant i64 92
@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"scan_load\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"scan_cmpeq\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"scan_or\00" }>
@.vstr.3 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"scan_multi_or\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct_or1\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct_or2\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct_or3\00" }>
@.vstr.7 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct_or4\00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct_or5\00" }>

declare i64 @simd_v128_i8_type(i64)

declare i64 @simd_build_splat_i8(i64, i64, i64)

declare i64 @simd_build_load(i64, i64, i64, i64)

declare i64 @simd_build_icmp_eq(i64, i64, i64, i64)

declare i64 @simd_build_or(i64, i64, i64, i64)

declare i64 @simd_emit_movemask_i1(i64, i64, i64)

declare i64 @simd_emit_movemask_i8(i64, i64, i64)

declare i64 @simd_emit_sext_i1_to_i8(i64, i64, i64)

declare i64 @LLVMInt8TypeInContext(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

define i64 @simd_scan_load(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %builder = alloca i64, align 8
  store i64 %0, ptr %builder, align 8
  %ctx = alloca i64, align 8
  store i64 %1, ptr %ctx, align 8
  %ptr = alloca i64, align 8
  store i64 %2, ptr %ptr, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !8, !tbaa !9
  %call = call i64 @simd_v128_i8_type(i64 %ctx1), !dbg !8
  %vec_ty = alloca i64, align 8, !dbg !8
  store i64 %call, ptr %vec_ty, align 8, !dbg !8
    #dbg_declare(ptr %vec_ty, !6, !DIExpression(), !13)
  %builder2 = load i64, ptr %builder, align 8, !dbg !14, !tbaa !9
  %ptr3 = load i64, ptr %ptr, align 8, !dbg !14, !tbaa !9
  %call4 = call i64 @simd_build_load(i64 %builder2, i64 %call, i64 %ptr3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !14
  ret i64 %call4, !dbg !14
}

define i64 @simd_scan_cmpeq(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !15 {
entry:
  %builder = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %builder, align 8, !dbg !14
  %ctx = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %ctx, align 8, !dbg !14
  %vec = alloca i64, align 8, !dbg !14
  store i64 %2, ptr %vec, align 8, !dbg !14
  %byte_val = alloca i64, align 8, !dbg !14
  store i64 %3, ptr %byte_val, align 8, !dbg !14
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !20, !tbaa !9
  %call = call i64 @LLVMInt8TypeInContext(i64 %ctx1), !dbg !20
  %i8_ty = alloca i64, align 8, !dbg !20
  store i64 %call, ptr %i8_ty, align 8, !dbg !20
    #dbg_declare(ptr %i8_ty, !17, !DIExpression(), !21)
  %byte_val2 = load i64, ptr %byte_val, align 8, !dbg !22, !tbaa !9
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 %byte_val2, i64 0), !dbg !22
  %scalar = alloca i64, align 8, !dbg !22
  store i64 %call3, ptr %scalar, align 8, !dbg !22
    #dbg_declare(ptr %scalar, !18, !DIExpression(), !23)
  %builder4 = load i64, ptr %builder, align 8, !dbg !24, !tbaa !9
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !9
  %call6 = call i64 @simd_build_splat_i8(i64 %builder4, i64 %ctx5, i64 %call3), !dbg !24
  %splat = alloca i64, align 8, !dbg !24
  store i64 %call6, ptr %splat, align 8, !dbg !24
    #dbg_declare(ptr %splat, !19, !DIExpression(), !25)
  %builder7 = load i64, ptr %builder, align 8, !dbg !26, !tbaa !9
  %vec8 = load i64, ptr %vec, align 8, !dbg !26, !tbaa !9
  %call9 = call i64 @simd_build_icmp_eq(i64 %builder7, i64 %vec8, i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !26
  ret i64 %call9, !dbg !26
}

define i64 @simd_scan_cmpeq_mask(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !27 {
entry:
  %builder = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %builder, align 8, !dbg !26
  %ctx = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %ctx, align 8, !dbg !26
  %vec = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %vec, align 8, !dbg !26
  %byte_val = alloca i64, align 8, !dbg !26
  store i64 %3, ptr %byte_val, align 8, !dbg !26
  %builder1 = load i64, ptr %builder, align 8, !dbg !30, !tbaa !9
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !9
  %vec3 = load i64, ptr %vec, align 8, !dbg !30, !tbaa !9
  %byte_val4 = load i64, ptr %byte_val, align 8, !dbg !30, !tbaa !9
  %call = call i64 @simd_scan_cmpeq(i64 %builder1, i64 %ctx2, i64 %vec3, i64 %byte_val4), !dbg !30
  %cmp = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %cmp, align 8, !dbg !30
    #dbg_declare(ptr %cmp, !29, !DIExpression(), !31)
  %builder5 = load i64, ptr %builder, align 8, !dbg !32, !tbaa !9
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !32, !tbaa !9
  %call7 = call i64 @simd_emit_movemask_i1(i64 %builder5, i64 %ctx6, i64 %call), !dbg !32
  ret i64 %call7, !dbg !32
}

define i64 @simd_scan_or_v128(i64 %0, i64 %1, i64 %2) !dbg !33 {
entry:
  %builder = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %builder, align 8, !dbg !32
  %v1 = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %v1, align 8, !dbg !32
  %v2 = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %v2, align 8, !dbg !32
  %builder1 = load i64, ptr %builder, align 8, !dbg !34, !tbaa !9
  %v12 = load i64, ptr %v1, align 8, !dbg !34, !tbaa !9
  %v23 = load i64, ptr %v2, align 8, !dbg !34, !tbaa !9
  %call = call i64 @simd_build_or(i64 %builder1, i64 %v12, i64 %v23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !34
  ret i64 %call, !dbg !34
}

define i64 @simd_scan_multi_cmpeq_mask(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !35 {
entry:
  %builder = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %builder, align 8, !dbg !34
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %ctx, align 8, !dbg !34
  %vec = alloca i64, align 8, !dbg !34
  store i64 %2, ptr %vec, align 8, !dbg !34
  %byte1 = alloca i64, align 8, !dbg !34
  store i64 %3, ptr %byte1, align 8, !dbg !34
  %byte2 = alloca i64, align 8, !dbg !34
  store i64 %4, ptr %byte2, align 8, !dbg !34
  %builder1 = load i64, ptr %builder, align 8, !dbg !42, !tbaa !9
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !42, !tbaa !9
  %vec3 = load i64, ptr %vec, align 8, !dbg !42, !tbaa !9
  %byte14 = load i64, ptr %byte1, align 8, !dbg !42, !tbaa !9
  %call = call i64 @simd_scan_cmpeq(i64 %builder1, i64 %ctx2, i64 %vec3, i64 %byte14), !dbg !42
  %cmp1 = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %cmp1, align 8, !dbg !42
    #dbg_declare(ptr %cmp1, !37, !DIExpression(), !43)
  %builder5 = load i64, ptr %builder, align 8, !dbg !44, !tbaa !9
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !44, !tbaa !9
  %vec7 = load i64, ptr %vec, align 8, !dbg !44, !tbaa !9
  %byte28 = load i64, ptr %byte2, align 8, !dbg !44, !tbaa !9
  %call9 = call i64 @simd_scan_cmpeq(i64 %builder5, i64 %ctx6, i64 %vec7, i64 %byte28), !dbg !44
  %cmp2 = alloca i64, align 8, !dbg !44
  store i64 %call9, ptr %cmp2, align 8, !dbg !44
    #dbg_declare(ptr %cmp2, !38, !DIExpression(), !45)
  %builder10 = load i64, ptr %builder, align 8, !dbg !46, !tbaa !9
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !46, !tbaa !9
  %call12 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder10, i64 %ctx11, i64 %call), !dbg !46
  %ext1 = alloca i64, align 8, !dbg !46
  store i64 %call12, ptr %ext1, align 8, !dbg !46
    #dbg_declare(ptr %ext1, !39, !DIExpression(), !47)
  %builder13 = load i64, ptr %builder, align 8, !dbg !48, !tbaa !9
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !9
  %call15 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder13, i64 %ctx14, i64 %call9), !dbg !48
  %ext2 = alloca i64, align 8, !dbg !48
  store i64 %call15, ptr %ext2, align 8, !dbg !48
    #dbg_declare(ptr %ext2, !40, !DIExpression(), !49)
  %builder16 = load i64, ptr %builder, align 8, !dbg !50, !tbaa !9
  %call17 = call i64 @simd_build_or(i64 %builder16, i64 %call12, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !50
  %combined = alloca i64, align 8, !dbg !50
  store i64 %call17, ptr %combined, align 8, !dbg !50
    #dbg_declare(ptr %combined, !41, !DIExpression(), !51)
  %builder18 = load i64, ptr %builder, align 8, !dbg !52, !tbaa !9
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !52, !tbaa !9
  %call20 = call i64 @simd_emit_movemask_i8(i64 %builder18, i64 %ctx19, i64 %call17), !dbg !52
  ret i64 %call20, !dbg !52
}

define i64 @simd_scan_classify_structural(i64 %0, i64 %1, i64 %2) !dbg !53 {
entry:
  %builder = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %builder, align 8, !dbg !52
  %ctx = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %ctx, align 8, !dbg !52
  %vec = alloca i64, align 8, !dbg !52
  store i64 %2, ptr %vec, align 8, !dbg !52
  %builder1 = load i64, ptr %builder, align 8, !dbg !72, !tbaa !9
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !72, !tbaa !9
  %vec3 = load i64, ptr %vec, align 8, !dbg !72, !tbaa !9
  %call = call i64 @simd_scan_cmpeq(i64 %builder1, i64 %ctx2, i64 %vec3, i64 123), !dbg !72
  %cmp_lbrace = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %cmp_lbrace, align 8, !dbg !72
    #dbg_declare(ptr %cmp_lbrace, !55, !DIExpression(), !73)
  %builder4 = load i64, ptr %builder, align 8, !dbg !74, !tbaa !9
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !74, !tbaa !9
  %vec6 = load i64, ptr %vec, align 8, !dbg !74, !tbaa !9
  %call7 = call i64 @simd_scan_cmpeq(i64 %builder4, i64 %ctx5, i64 %vec6, i64 125), !dbg !74
  %cmp_rbrace = alloca i64, align 8, !dbg !74
  store i64 %call7, ptr %cmp_rbrace, align 8, !dbg !74
    #dbg_declare(ptr %cmp_rbrace, !56, !DIExpression(), !75)
  %builder8 = load i64, ptr %builder, align 8, !dbg !76, !tbaa !9
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !76, !tbaa !9
  %vec10 = load i64, ptr %vec, align 8, !dbg !76, !tbaa !9
  %call11 = call i64 @simd_scan_cmpeq(i64 %builder8, i64 %ctx9, i64 %vec10, i64 91), !dbg !76
  %cmp_lbracket = alloca i64, align 8, !dbg !76
  store i64 %call11, ptr %cmp_lbracket, align 8, !dbg !76
    #dbg_declare(ptr %cmp_lbracket, !57, !DIExpression(), !77)
  %builder12 = load i64, ptr %builder, align 8, !dbg !78, !tbaa !9
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !78, !tbaa !9
  %vec14 = load i64, ptr %vec, align 8, !dbg !78, !tbaa !9
  %call15 = call i64 @simd_scan_cmpeq(i64 %builder12, i64 %ctx13, i64 %vec14, i64 93), !dbg !78
  %cmp_rbracket = alloca i64, align 8, !dbg !78
  store i64 %call15, ptr %cmp_rbracket, align 8, !dbg !78
    #dbg_declare(ptr %cmp_rbracket, !58, !DIExpression(), !79)
  %builder16 = load i64, ptr %builder, align 8, !dbg !80, !tbaa !9
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !9
  %vec18 = load i64, ptr %vec, align 8, !dbg !80, !tbaa !9
  %call19 = call i64 @simd_scan_cmpeq(i64 %builder16, i64 %ctx17, i64 %vec18, i64 58), !dbg !80
  %cmp_colon = alloca i64, align 8, !dbg !80
  store i64 %call19, ptr %cmp_colon, align 8, !dbg !80
    #dbg_declare(ptr %cmp_colon, !59, !DIExpression(), !81)
  %builder20 = load i64, ptr %builder, align 8, !dbg !82, !tbaa !9
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !82, !tbaa !9
  %vec22 = load i64, ptr %vec, align 8, !dbg !82, !tbaa !9
  %call23 = call i64 @simd_scan_cmpeq(i64 %builder20, i64 %ctx21, i64 %vec22, i64 44), !dbg !82
  %cmp_comma = alloca i64, align 8, !dbg !82
  store i64 %call23, ptr %cmp_comma, align 8, !dbg !82
    #dbg_declare(ptr %cmp_comma, !60, !DIExpression(), !83)
  %builder24 = load i64, ptr %builder, align 8, !dbg !84, !tbaa !9
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !84, !tbaa !9
  %call26 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder24, i64 %ctx25, i64 %call), !dbg !84
  %ext_lbrace = alloca i64, align 8, !dbg !84
  store i64 %call26, ptr %ext_lbrace, align 8, !dbg !84
    #dbg_declare(ptr %ext_lbrace, !61, !DIExpression(), !85)
  %builder27 = load i64, ptr %builder, align 8, !dbg !86, !tbaa !9
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !86, !tbaa !9
  %call29 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder27, i64 %ctx28, i64 %call7), !dbg !86
  %ext_rbrace = alloca i64, align 8, !dbg !86
  store i64 %call29, ptr %ext_rbrace, align 8, !dbg !86
    #dbg_declare(ptr %ext_rbrace, !62, !DIExpression(), !87)
  %builder30 = load i64, ptr %builder, align 8, !dbg !88, !tbaa !9
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !88, !tbaa !9
  %call32 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder30, i64 %ctx31, i64 %call11), !dbg !88
  %ext_lbracket = alloca i64, align 8, !dbg !88
  store i64 %call32, ptr %ext_lbracket, align 8, !dbg !88
    #dbg_declare(ptr %ext_lbracket, !63, !DIExpression(), !89)
  %builder33 = load i64, ptr %builder, align 8, !dbg !90, !tbaa !9
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !90, !tbaa !9
  %call35 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder33, i64 %ctx34, i64 %call15), !dbg !90
  %ext_rbracket = alloca i64, align 8, !dbg !90
  store i64 %call35, ptr %ext_rbracket, align 8, !dbg !90
    #dbg_declare(ptr %ext_rbracket, !64, !DIExpression(), !91)
  %builder36 = load i64, ptr %builder, align 8, !dbg !92, !tbaa !9
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !92, !tbaa !9
  %call38 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder36, i64 %ctx37, i64 %call19), !dbg !92
  %ext_colon = alloca i64, align 8, !dbg !92
  store i64 %call38, ptr %ext_colon, align 8, !dbg !92
    #dbg_declare(ptr %ext_colon, !65, !DIExpression(), !93)
  %builder39 = load i64, ptr %builder, align 8, !dbg !94, !tbaa !9
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !94, !tbaa !9
  %call41 = call i64 @simd_emit_sext_i1_to_i8(i64 %builder39, i64 %ctx40, i64 %call23), !dbg !94
  %ext_comma = alloca i64, align 8, !dbg !94
  store i64 %call41, ptr %ext_comma, align 8, !dbg !94
    #dbg_declare(ptr %ext_comma, !66, !DIExpression(), !95)
  %builder42 = load i64, ptr %builder, align 8, !dbg !96, !tbaa !9
  %call43 = call i64 @simd_build_or(i64 %builder42, i64 %call26, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !96
  %or1 = alloca i64, align 8, !dbg !96
  store i64 %call43, ptr %or1, align 8, !dbg !96
    #dbg_declare(ptr %or1, !67, !DIExpression(), !97)
  %builder44 = load i64, ptr %builder, align 8, !dbg !98, !tbaa !9
  %call45 = call i64 @simd_build_or(i64 %builder44, i64 %call43, i64 %call32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !98
  %or2 = alloca i64, align 8, !dbg !98
  store i64 %call45, ptr %or2, align 8, !dbg !98
    #dbg_declare(ptr %or2, !68, !DIExpression(), !99)
  %builder46 = load i64, ptr %builder, align 8, !dbg !100, !tbaa !9
  %call47 = call i64 @simd_build_or(i64 %builder46, i64 %call45, i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !100
  %or3 = alloca i64, align 8, !dbg !100
  store i64 %call47, ptr %or3, align 8, !dbg !100
    #dbg_declare(ptr %or3, !69, !DIExpression(), !101)
  %builder48 = load i64, ptr %builder, align 8, !dbg !102, !tbaa !9
  %call49 = call i64 @simd_build_or(i64 %builder48, i64 %call47, i64 %call38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !102
  %or4 = alloca i64, align 8, !dbg !102
  store i64 %call49, ptr %or4, align 8, !dbg !102
    #dbg_declare(ptr %or4, !70, !DIExpression(), !103)
  %builder50 = load i64, ptr %builder, align 8, !dbg !104, !tbaa !9
  %call51 = call i64 @simd_build_or(i64 %builder50, i64 %call49, i64 %call41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !104
  %or5 = alloca i64, align 8, !dbg !104
  store i64 %call51, ptr %or5, align 8, !dbg !104
    #dbg_declare(ptr %or5, !71, !DIExpression(), !105)
  %builder52 = load i64, ptr %builder, align 8, !dbg !106, !tbaa !9
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !106, !tbaa !9
  %call54 = call i64 @simd_emit_movemask_i8(i64 %builder52, i64 %ctx53, i64 %call51), !dbg !106
  ret i64 %call54, !dbg !106
}

define i64 @simd_scan_find_quotes(i64 %0, i64 %1, i64 %2) !dbg !107 {
entry:
  %builder = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %builder, align 8, !dbg !106
  %ctx = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %ctx, align 8, !dbg !106
  %vec = alloca i64, align 8, !dbg !106
  store i64 %2, ptr %vec, align 8, !dbg !106
  %builder1 = load i64, ptr %builder, align 8, !dbg !108, !tbaa !9
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !9
  %vec3 = load i64, ptr %vec, align 8, !dbg !108, !tbaa !9
  %call = call i64 @simd_scan_cmpeq_mask(i64 %builder1, i64 %ctx2, i64 %vec3, i64 34), !dbg !108
  ret i64 %call, !dbg !108
}

define i64 @simd_scan_find_backslash(i64 %0, i64 %1, i64 %2) !dbg !109 {
entry:
  %builder = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %builder, align 8, !dbg !108
  %ctx = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %ctx, align 8, !dbg !108
  %vec = alloca i64, align 8, !dbg !108
  store i64 %2, ptr %vec, align 8, !dbg !108
  %builder1 = load i64, ptr %builder, align 8, !dbg !110, !tbaa !9
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !9
  %vec3 = load i64, ptr %vec, align 8, !dbg !110, !tbaa !9
  %call = call i64 @simd_scan_cmpeq_mask(i64 %builder1, i64 %ctx2, i64 %vec3, i64 92), !dbg !110
  ret i64 %call, !dbg !110
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/simd_scan.vl", directory: ".")
!2 = distinct !DISubprogram(name: "simd_scan_load", linkageName: "simd_scan_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "vec_ty", scope: !2, file: !1, line: 58, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 58, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 58, scope: !2)
!14 = !DILocation(line: 59, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "simd_scan_cmpeq", linkageName: "simd_scan_cmpeq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !18, !19}
!17 = !DILocalVariable(name: "i8_ty", scope: !15, file: !1, line: 64, type: !7)
!18 = !DILocalVariable(name: "scalar", scope: !15, file: !1, line: 65, type: !7)
!19 = !DILocalVariable(name: "splat", scope: !15, file: !1, line: 66, type: !7)
!20 = !DILocation(line: 64, column: 5, scope: !15)
!21 = !DILocation(line: 64, scope: !15)
!22 = !DILocation(line: 65, column: 5, scope: !15)
!23 = !DILocation(line: 65, scope: !15)
!24 = !DILocation(line: 66, column: 5, scope: !15)
!25 = !DILocation(line: 66, scope: !15)
!26 = !DILocation(line: 67, column: 5, scope: !15)
!27 = distinct !DISubprogram(name: "simd_scan_cmpeq_mask", linkageName: "simd_scan_cmpeq_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "cmp", scope: !27, file: !1, line: 72, type: !7)
!30 = !DILocation(line: 72, column: 5, scope: !27)
!31 = !DILocation(line: 72, scope: !27)
!32 = !DILocation(line: 73, column: 5, scope: !27)
!33 = distinct !DISubprogram(name: "simd_scan_or_v128", linkageName: "simd_scan_or_v128", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 78, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "simd_scan_multi_cmpeq_mask", linkageName: "simd_scan_multi_cmpeq_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38, !39, !40, !41}
!37 = !DILocalVariable(name: "cmp1", scope: !35, file: !1, line: 84, type: !7)
!38 = !DILocalVariable(name: "cmp2", scope: !35, file: !1, line: 85, type: !7)
!39 = !DILocalVariable(name: "ext1", scope: !35, file: !1, line: 86, type: !7)
!40 = !DILocalVariable(name: "ext2", scope: !35, file: !1, line: 87, type: !7)
!41 = !DILocalVariable(name: "combined", scope: !35, file: !1, line: 88, type: !7)
!42 = !DILocation(line: 84, column: 5, scope: !35)
!43 = !DILocation(line: 84, scope: !35)
!44 = !DILocation(line: 85, column: 5, scope: !35)
!45 = !DILocation(line: 85, scope: !35)
!46 = !DILocation(line: 86, column: 5, scope: !35)
!47 = !DILocation(line: 86, scope: !35)
!48 = !DILocation(line: 87, column: 5, scope: !35)
!49 = !DILocation(line: 87, scope: !35)
!50 = !DILocation(line: 88, column: 5, scope: !35)
!51 = !DILocation(line: 88, scope: !35)
!52 = !DILocation(line: 89, column: 5, scope: !35)
!53 = distinct !DISubprogram(name: "simd_scan_classify_structural", linkageName: "simd_scan_classify_structural", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71}
!55 = !DILocalVariable(name: "cmp_lbrace", scope: !53, file: !1, line: 96, type: !7)
!56 = !DILocalVariable(name: "cmp_rbrace", scope: !53, file: !1, line: 97, type: !7)
!57 = !DILocalVariable(name: "cmp_lbracket", scope: !53, file: !1, line: 98, type: !7)
!58 = !DILocalVariable(name: "cmp_rbracket", scope: !53, file: !1, line: 99, type: !7)
!59 = !DILocalVariable(name: "cmp_colon", scope: !53, file: !1, line: 100, type: !7)
!60 = !DILocalVariable(name: "cmp_comma", scope: !53, file: !1, line: 101, type: !7)
!61 = !DILocalVariable(name: "ext_lbrace", scope: !53, file: !1, line: 104, type: !7)
!62 = !DILocalVariable(name: "ext_rbrace", scope: !53, file: !1, line: 105, type: !7)
!63 = !DILocalVariable(name: "ext_lbracket", scope: !53, file: !1, line: 106, type: !7)
!64 = !DILocalVariable(name: "ext_rbracket", scope: !53, file: !1, line: 107, type: !7)
!65 = !DILocalVariable(name: "ext_colon", scope: !53, file: !1, line: 108, type: !7)
!66 = !DILocalVariable(name: "ext_comma", scope: !53, file: !1, line: 109, type: !7)
!67 = !DILocalVariable(name: "or1", scope: !53, file: !1, line: 112, type: !7)
!68 = !DILocalVariable(name: "or2", scope: !53, file: !1, line: 113, type: !7)
!69 = !DILocalVariable(name: "or3", scope: !53, file: !1, line: 114, type: !7)
!70 = !DILocalVariable(name: "or4", scope: !53, file: !1, line: 115, type: !7)
!71 = !DILocalVariable(name: "or5", scope: !53, file: !1, line: 116, type: !7)
!72 = !DILocation(line: 96, column: 5, scope: !53)
!73 = !DILocation(line: 96, scope: !53)
!74 = !DILocation(line: 97, column: 5, scope: !53)
!75 = !DILocation(line: 97, scope: !53)
!76 = !DILocation(line: 98, column: 5, scope: !53)
!77 = !DILocation(line: 98, scope: !53)
!78 = !DILocation(line: 99, column: 5, scope: !53)
!79 = !DILocation(line: 99, scope: !53)
!80 = !DILocation(line: 100, column: 5, scope: !53)
!81 = !DILocation(line: 100, scope: !53)
!82 = !DILocation(line: 101, column: 5, scope: !53)
!83 = !DILocation(line: 101, scope: !53)
!84 = !DILocation(line: 104, column: 5, scope: !53)
!85 = !DILocation(line: 104, scope: !53)
!86 = !DILocation(line: 105, column: 5, scope: !53)
!87 = !DILocation(line: 105, scope: !53)
!88 = !DILocation(line: 106, column: 5, scope: !53)
!89 = !DILocation(line: 106, scope: !53)
!90 = !DILocation(line: 107, column: 5, scope: !53)
!91 = !DILocation(line: 107, scope: !53)
!92 = !DILocation(line: 108, column: 5, scope: !53)
!93 = !DILocation(line: 108, scope: !53)
!94 = !DILocation(line: 109, column: 5, scope: !53)
!95 = !DILocation(line: 109, scope: !53)
!96 = !DILocation(line: 112, column: 5, scope: !53)
!97 = !DILocation(line: 112, scope: !53)
!98 = !DILocation(line: 113, column: 5, scope: !53)
!99 = !DILocation(line: 113, scope: !53)
!100 = !DILocation(line: 114, column: 5, scope: !53)
!101 = !DILocation(line: 114, scope: !53)
!102 = !DILocation(line: 115, column: 5, scope: !53)
!103 = !DILocation(line: 115, scope: !53)
!104 = !DILocation(line: 116, column: 5, scope: !53)
!105 = !DILocation(line: 116, scope: !53)
!106 = !DILocation(line: 119, column: 5, scope: !53)
!107 = distinct !DISubprogram(name: "simd_scan_find_quotes", linkageName: "simd_scan_find_quotes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!108 = !DILocation(line: 124, column: 5, scope: !107)
!109 = distinct !DISubprogram(name: "simd_scan_find_backslash", linkageName: "simd_scan_find_backslash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 129, column: 5, scope: !109)
