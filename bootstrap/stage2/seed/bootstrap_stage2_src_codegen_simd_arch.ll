; ModuleID = 'bootstrap/stage2/src/codegen/simd_arch.vl'
source_filename = "bootstrap/stage2/src/codegen/simd_arch.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@SIMD_LLVM_INT_SLT = constant i64 40
@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mm_cmp\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"mm_bits\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"mm_result\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mm1_bits\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"mm1_result\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"sext_mask\00" }>

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildBitCast(i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMVectorType(i64, i64)

declare i64 @LLVMInt1TypeInContext(i64)

declare i64 @LLVMInt8TypeInContext(i64)

declare i64 @LLVMInt16TypeInContext(i64)

declare i64 @LLVMInt64TypeInContext(i64)

declare i64 @__simd_cttz(i64)

declare i64 @__simd_popcount(i64)

declare i64 @__simd_clear_lowest_bit(i64)

define i64 @simd_cttz(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %val1 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__simd_cttz(i64 %val1), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @simd_popcount(i64 %0) !dbg !10 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !11, !tbaa !6
  %call = call i64 @__simd_popcount(i64 %val1), !dbg !11
  ret i64 %call, !dbg !11
}

define i64 @simd_clear_lowest_bit(i64 %0) !dbg !12 {
entry:
  %val = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %val, align 8, !dbg !11
  %val1 = load i64, ptr %val, align 8, !dbg !13, !tbaa !6
  %call = call i64 @__simd_clear_lowest_bit(i64 %val1), !dbg !13
  ret i64 %call, !dbg !13
}

define i64 @simd_emit_movemask_i8(i64 %0, i64 %1, i64 %2) !dbg !14 {
entry:
  %builder = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %builder, align 8, !dbg !13
  %ctx = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %ctx, align 8, !dbg !13
  %vec = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %vec, align 8, !dbg !13
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !26, !tbaa !6
  %call = call i64 @LLVMInt8TypeInContext(i64 %ctx1), !dbg !26
  %i8_ty = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %i8_ty, align 8, !dbg !26
    #dbg_declare(ptr %i8_ty, !16, !DIExpression(), !27)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !28, !tbaa !6
  %call3 = call i64 @LLVMInt1TypeInContext(i64 %ctx2), !dbg !28
  %i1_ty = alloca i64, align 8, !dbg !28
  store i64 %call3, ptr %i1_ty, align 8, !dbg !28
    #dbg_declare(ptr %i1_ty, !18, !DIExpression(), !29)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !6
  %call5 = call i64 @LLVMInt16TypeInContext(i64 %ctx4), !dbg !30
  %i16_ty = alloca i64, align 8, !dbg !30
  store i64 %call5, ptr %i16_ty, align 8, !dbg !30
    #dbg_declare(ptr %i16_ty, !19, !DIExpression(), !31)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !32, !tbaa !6
  %call7 = call i64 @LLVMInt64TypeInContext(i64 %ctx6), !dbg !32
  %i64_ty = alloca i64, align 8, !dbg !32
  store i64 %call7, ptr %i64_ty, align 8, !dbg !32
    #dbg_declare(ptr %i64_ty, !20, !DIExpression(), !33)
  %call8 = call i64 @LLVMVectorType(i64 %call, i64 16), !dbg !34
  %vec_i8_ty = alloca i64, align 8, !dbg !34
  store i64 %call8, ptr %vec_i8_ty, align 8, !dbg !34
    #dbg_declare(ptr %vec_i8_ty, !21, !DIExpression(), !35)
  %call9 = call i64 @LLVMConstNull(i64 %call8), !dbg !36
  %zero_vec = alloca i64, align 8, !dbg !36
  store i64 %call9, ptr %zero_vec, align 8, !dbg !36
    #dbg_declare(ptr %zero_vec, !22, !DIExpression(), !37)
  %builder10 = load i64, ptr %builder, align 8, !dbg !38, !tbaa !6
  %vec11 = load i64, ptr %vec, align 8, !dbg !38, !tbaa !6
  %call12 = call i64 @LLVMBuildICmp(i64 %builder10, i64 40, i64 %vec11, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !38
  %cmp = alloca i64, align 8, !dbg !38
  store i64 %call12, ptr %cmp, align 8, !dbg !38
    #dbg_declare(ptr %cmp, !23, !DIExpression(), !39)
  %builder13 = load i64, ptr %builder, align 8, !dbg !40, !tbaa !6
  %call14 = call i64 @LLVMBuildBitCast(i64 %builder13, i64 %call12, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !40
  %bits = alloca i64, align 8, !dbg !40
  store i64 %call14, ptr %bits, align 8, !dbg !40
    #dbg_declare(ptr %bits, !24, !DIExpression(), !41)
  %builder15 = load i64, ptr %builder, align 8, !dbg !42, !tbaa !6
  %call16 = call i64 @LLVMBuildZExt(i64 %builder15, i64 %call14, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !42
  %result = alloca i64, align 8, !dbg !42
  store i64 %call16, ptr %result, align 8, !dbg !42
    #dbg_declare(ptr %result, !25, !DIExpression(), !43)
  ret i64 %call16, !dbg !44
}

define i64 @simd_emit_movemask_i1(i64 %0, i64 %1, i64 %2) !dbg !45 {
entry:
  %builder = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %builder, align 8, !dbg !44
  %ctx = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %ctx, align 8, !dbg !44
  %mask = alloca i64, align 8, !dbg !44
  store i64 %2, ptr %mask, align 8, !dbg !44
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !51, !tbaa !6
  %call = call i64 @LLVMInt16TypeInContext(i64 %ctx1), !dbg !51
  %i16_ty = alloca i64, align 8, !dbg !51
  store i64 %call, ptr %i16_ty, align 8, !dbg !51
    #dbg_declare(ptr %i16_ty, !47, !DIExpression(), !52)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %call3 = call i64 @LLVMInt64TypeInContext(i64 %ctx2), !dbg !53
  %i64_ty = alloca i64, align 8, !dbg !53
  store i64 %call3, ptr %i64_ty, align 8, !dbg !53
    #dbg_declare(ptr %i64_ty, !48, !DIExpression(), !54)
  %builder4 = load i64, ptr %builder, align 8, !dbg !55, !tbaa !6
  %mask5 = load i64, ptr %mask, align 8, !dbg !55, !tbaa !6
  %call6 = call i64 @LLVMBuildBitCast(i64 %builder4, i64 %mask5, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !55
  %bits = alloca i64, align 8, !dbg !55
  store i64 %call6, ptr %bits, align 8, !dbg !55
    #dbg_declare(ptr %bits, !49, !DIExpression(), !56)
  %builder7 = load i64, ptr %builder, align 8, !dbg !57, !tbaa !6
  %call8 = call i64 @LLVMBuildZExt(i64 %builder7, i64 %call6, i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !57
  %result = alloca i64, align 8, !dbg !57
  store i64 %call8, ptr %result, align 8, !dbg !57
    #dbg_declare(ptr %result, !50, !DIExpression(), !58)
  ret i64 %call8, !dbg !59
}

define i64 @simd_emit_sext_i1_to_i8(i64 %0, i64 %1, i64 %2) !dbg !60 {
entry:
  %builder = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %builder, align 8, !dbg !59
  %ctx = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %ctx, align 8, !dbg !59
  %mask = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %mask, align 8, !dbg !59
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !64, !tbaa !6
  %call = call i64 @LLVMInt8TypeInContext(i64 %ctx1), !dbg !64
  %i8_ty = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %i8_ty, align 8, !dbg !64
    #dbg_declare(ptr %i8_ty, !62, !DIExpression(), !65)
  %call2 = call i64 @LLVMVectorType(i64 %call, i64 16), !dbg !66
  %vec_i8_ty = alloca i64, align 8, !dbg !66
  store i64 %call2, ptr %vec_i8_ty, align 8, !dbg !66
    #dbg_declare(ptr %vec_i8_ty, !63, !DIExpression(), !67)
  %builder3 = load i64, ptr %builder, align 8, !dbg !68, !tbaa !6
  %mask4 = load i64, ptr %mask, align 8, !dbg !68, !tbaa !6
  %call5 = call i64 @LLVMBuildSExt(i64 %builder3, i64 %mask4, i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !68
  ret i64 %call5, !dbg !68
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/simd_arch.vl", directory: ".")
!2 = distinct !DISubprogram(name: "simd_cttz", linkageName: "simd_cttz", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "simd_popcount", linkageName: "simd_popcount", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 48, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "simd_clear_lowest_bit", linkageName: "simd_clear_lowest_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 53, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "simd_emit_movemask_i8", linkageName: "simd_emit_movemask_i8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !18, !19, !20, !21, !22, !23, !24, !25}
!16 = !DILocalVariable(name: "i8_ty", scope: !14, file: !1, line: 71, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "i1_ty", scope: !14, file: !1, line: 72, type: !17)
!19 = !DILocalVariable(name: "i16_ty", scope: !14, file: !1, line: 73, type: !17)
!20 = !DILocalVariable(name: "i64_ty", scope: !14, file: !1, line: 74, type: !17)
!21 = !DILocalVariable(name: "vec_i8_ty", scope: !14, file: !1, line: 75, type: !17)
!22 = !DILocalVariable(name: "zero_vec", scope: !14, file: !1, line: 76, type: !17)
!23 = !DILocalVariable(name: "cmp", scope: !14, file: !1, line: 78, type: !17)
!24 = !DILocalVariable(name: "bits", scope: !14, file: !1, line: 80, type: !17)
!25 = !DILocalVariable(name: "result", scope: !14, file: !1, line: 82, type: !17)
!26 = !DILocation(line: 71, column: 5, scope: !14)
!27 = !DILocation(line: 71, scope: !14)
!28 = !DILocation(line: 72, column: 5, scope: !14)
!29 = !DILocation(line: 72, scope: !14)
!30 = !DILocation(line: 73, column: 5, scope: !14)
!31 = !DILocation(line: 73, scope: !14)
!32 = !DILocation(line: 74, column: 5, scope: !14)
!33 = !DILocation(line: 74, scope: !14)
!34 = !DILocation(line: 75, column: 5, scope: !14)
!35 = !DILocation(line: 75, scope: !14)
!36 = !DILocation(line: 76, column: 5, scope: !14)
!37 = !DILocation(line: 76, scope: !14)
!38 = !DILocation(line: 78, column: 5, scope: !14)
!39 = !DILocation(line: 78, scope: !14)
!40 = !DILocation(line: 80, column: 5, scope: !14)
!41 = !DILocation(line: 80, scope: !14)
!42 = !DILocation(line: 82, column: 5, scope: !14)
!43 = !DILocation(line: 82, scope: !14)
!44 = !DILocation(line: 83, column: 5, scope: !14)
!45 = distinct !DISubprogram(name: "simd_emit_movemask_i1", linkageName: "simd_emit_movemask_i1", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49, !50}
!47 = !DILocalVariable(name: "i16_ty", scope: !45, file: !1, line: 90, type: !17)
!48 = !DILocalVariable(name: "i64_ty", scope: !45, file: !1, line: 91, type: !17)
!49 = !DILocalVariable(name: "bits", scope: !45, file: !1, line: 92, type: !17)
!50 = !DILocalVariable(name: "result", scope: !45, file: !1, line: 93, type: !17)
!51 = !DILocation(line: 90, column: 5, scope: !45)
!52 = !DILocation(line: 90, scope: !45)
!53 = !DILocation(line: 91, column: 5, scope: !45)
!54 = !DILocation(line: 91, scope: !45)
!55 = !DILocation(line: 92, column: 5, scope: !45)
!56 = !DILocation(line: 92, scope: !45)
!57 = !DILocation(line: 93, column: 5, scope: !45)
!58 = !DILocation(line: 93, scope: !45)
!59 = !DILocation(line: 94, column: 5, scope: !45)
!60 = distinct !DISubprogram(name: "simd_emit_sext_i1_to_i8", linkageName: "simd_emit_sext_i1_to_i8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63}
!62 = !DILocalVariable(name: "i8_ty", scope: !60, file: !1, line: 101, type: !17)
!63 = !DILocalVariable(name: "vec_i8_ty", scope: !60, file: !1, line: 102, type: !17)
!64 = !DILocation(line: 101, column: 5, scope: !60)
!65 = !DILocation(line: 101, scope: !60)
!66 = !DILocation(line: 102, column: 5, scope: !60)
!67 = !DILocation(line: 102, scope: !60)
!68 = !DILocation(line: 103, column: 5, scope: !60)
