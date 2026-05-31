; ModuleID = 'bootstrap/stage2/src/codegen/simd_ops.vl'
source_filename = "bootstrap/stage2/src/codegen/simd_ops.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@SIMD_LLVM_INT_EQ = constant i64 32
@SIMD_LLVM_INT_NE = constant i64 33
@SIMD_LLVM_INT_UGT = constant i64 34
@SIMD_LLVM_INT_ULT = constant i64 36

declare i64 @LLVMBuildAnd(i64, i64, i64, i64)

declare i64 @LLVMBuildOr(i64, i64, i64, i64)

declare i64 @LLVMBuildXor(i64, i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildBitCast(i64, i64, i64, i64)

declare i64 @LLVMBuildNot(i64, i64, i64)

declare i64 @LLVMBuildSelect(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildSub(i64, i64, i64, i64)

define i64 @simd_build_and(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %builder = alloca i64, align 8
  store i64 %0, ptr %builder, align 8
  %v1 = alloca i64, align 8
  store i64 %1, ptr %v1, align 8
  %v2 = alloca i64, align 8
  store i64 %2, ptr %v2, align 8
  %name = alloca i64, align 8
  store i64 %3, ptr %name, align 8
  %builder1 = load i64, ptr %builder, align 8, !dbg !5, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !5, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !5, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !5, !tbaa !6
  %call = call i64 @LLVMBuildAnd(i64 %builder1, i64 %v12, i64 %v23, i64 %name4), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @simd_build_or(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !10 {
entry:
  %builder = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %builder, align 8, !dbg !5
  %v1 = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %v1, align 8, !dbg !5
  %v2 = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %v2, align 8, !dbg !5
  %name = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %name, align 8, !dbg !5
  %builder1 = load i64, ptr %builder, align 8, !dbg !11, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !11, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !11, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !11, !tbaa !6
  %call = call i64 @LLVMBuildOr(i64 %builder1, i64 %v12, i64 %v23, i64 %name4), !dbg !11
  ret i64 %call, !dbg !11
}

define i64 @simd_build_xor(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !12 {
entry:
  %builder = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %builder, align 8, !dbg !11
  %v1 = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %v1, align 8, !dbg !11
  %v2 = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %v2, align 8, !dbg !11
  %name = alloca i64, align 8, !dbg !11
  store i64 %3, ptr %name, align 8, !dbg !11
  %builder1 = load i64, ptr %builder, align 8, !dbg !13, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !13, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !13, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !13, !tbaa !6
  %call = call i64 @LLVMBuildXor(i64 %builder1, i64 %v12, i64 %v23, i64 %name4), !dbg !13
  ret i64 %call, !dbg !13
}

define i64 @simd_build_not(i64 %0, i64 %1, i64 %2) !dbg !14 {
entry:
  %builder = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %builder, align 8, !dbg !13
  %v = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %v, align 8, !dbg !13
  %name = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %name, align 8, !dbg !13
  %builder1 = load i64, ptr %builder, align 8, !dbg !15, !tbaa !6
  %v2 = load i64, ptr %v, align 8, !dbg !15, !tbaa !6
  %name3 = load i64, ptr %name, align 8, !dbg !15, !tbaa !6
  %call = call i64 @LLVMBuildNot(i64 %builder1, i64 %v2, i64 %name3), !dbg !15
  ret i64 %call, !dbg !15
}

define i64 @simd_build_add(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !16 {
entry:
  %builder = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %builder, align 8, !dbg !15
  %v1 = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %v1, align 8, !dbg !15
  %v2 = alloca i64, align 8, !dbg !15
  store i64 %2, ptr %v2, align 8, !dbg !15
  %name = alloca i64, align 8, !dbg !15
  store i64 %3, ptr %name, align 8, !dbg !15
  %builder1 = load i64, ptr %builder, align 8, !dbg !17, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !17, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !17, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !17, !tbaa !6
  %call = call i64 @LLVMBuildAdd(i64 %builder1, i64 %v12, i64 %v23, i64 %name4), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @simd_build_sub(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !18 {
entry:
  %builder = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %builder, align 8, !dbg !17
  %v1 = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %v1, align 8, !dbg !17
  %v2 = alloca i64, align 8, !dbg !17
  store i64 %2, ptr %v2, align 8, !dbg !17
  %name = alloca i64, align 8, !dbg !17
  store i64 %3, ptr %name, align 8, !dbg !17
  %builder1 = load i64, ptr %builder, align 8, !dbg !19, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !19, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !19, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !19, !tbaa !6
  %call = call i64 @LLVMBuildSub(i64 %builder1, i64 %v12, i64 %v23, i64 %name4), !dbg !19
  ret i64 %call, !dbg !19
}

define i64 @simd_build_icmp_eq(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !20 {
entry:
  %builder = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %builder, align 8, !dbg !19
  %v1 = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %v1, align 8, !dbg !19
  %v2 = alloca i64, align 8, !dbg !19
  store i64 %2, ptr %v2, align 8, !dbg !19
  %name = alloca i64, align 8, !dbg !19
  store i64 %3, ptr %name, align 8, !dbg !19
  %builder1 = load i64, ptr %builder, align 8, !dbg !21, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !21, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !21, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !21, !tbaa !6
  %call = call i64 @LLVMBuildICmp(i64 %builder1, i64 32, i64 %v12, i64 %v23, i64 %name4), !dbg !21
  ret i64 %call, !dbg !21
}

define i64 @simd_build_icmp_ne(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !22 {
entry:
  %builder = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %builder, align 8, !dbg !21
  %v1 = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %v1, align 8, !dbg !21
  %v2 = alloca i64, align 8, !dbg !21
  store i64 %2, ptr %v2, align 8, !dbg !21
  %name = alloca i64, align 8, !dbg !21
  store i64 %3, ptr %name, align 8, !dbg !21
  %builder1 = load i64, ptr %builder, align 8, !dbg !23, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !23, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !23, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !23, !tbaa !6
  %call = call i64 @LLVMBuildICmp(i64 %builder1, i64 33, i64 %v12, i64 %v23, i64 %name4), !dbg !23
  ret i64 %call, !dbg !23
}

define i64 @simd_build_icmp_ult(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !24 {
entry:
  %builder = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %builder, align 8, !dbg !23
  %v1 = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %v1, align 8, !dbg !23
  %v2 = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %v2, align 8, !dbg !23
  %name = alloca i64, align 8, !dbg !23
  store i64 %3, ptr %name, align 8, !dbg !23
  %builder1 = load i64, ptr %builder, align 8, !dbg !25, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !25, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !25, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !25, !tbaa !6
  %call = call i64 @LLVMBuildICmp(i64 %builder1, i64 36, i64 %v12, i64 %v23, i64 %name4), !dbg !25
  ret i64 %call, !dbg !25
}

define i64 @simd_build_icmp_ugt(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !26 {
entry:
  %builder = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %builder, align 8, !dbg !25
  %v1 = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %v1, align 8, !dbg !25
  %v2 = alloca i64, align 8, !dbg !25
  store i64 %2, ptr %v2, align 8, !dbg !25
  %name = alloca i64, align 8, !dbg !25
  store i64 %3, ptr %name, align 8, !dbg !25
  %builder1 = load i64, ptr %builder, align 8, !dbg !27, !tbaa !6
  %v12 = load i64, ptr %v1, align 8, !dbg !27, !tbaa !6
  %v23 = load i64, ptr %v2, align 8, !dbg !27, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !27, !tbaa !6
  %call = call i64 @LLVMBuildICmp(i64 %builder1, i64 34, i64 %v12, i64 %v23, i64 %name4), !dbg !27
  ret i64 %call, !dbg !27
}

define i64 @simd_build_load(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !28 {
entry:
  %builder = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %builder, align 8, !dbg !27
  %vec_ty = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %vec_ty, align 8, !dbg !27
  %ptr = alloca i64, align 8, !dbg !27
  store i64 %2, ptr %ptr, align 8, !dbg !27
  %name = alloca i64, align 8, !dbg !27
  store i64 %3, ptr %name, align 8, !dbg !27
  %builder1 = load i64, ptr %builder, align 8, !dbg !29, !tbaa !6
  %vec_ty2 = load i64, ptr %vec_ty, align 8, !dbg !29, !tbaa !6
  %ptr3 = load i64, ptr %ptr, align 8, !dbg !29, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !29, !tbaa !6
  %call = call i64 @LLVMBuildLoad2(i64 %builder1, i64 %vec_ty2, i64 %ptr3, i64 %name4), !dbg !29
  ret i64 %call, !dbg !29
}

define i64 @simd_build_store(i64 %0, i64 %1, i64 %2) !dbg !30 {
entry:
  %builder = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %builder, align 8, !dbg !29
  %vec = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %vec, align 8, !dbg !29
  %ptr = alloca i64, align 8, !dbg !29
  store i64 %2, ptr %ptr, align 8, !dbg !29
  %builder1 = load i64, ptr %builder, align 8, !dbg !31, !tbaa !6
  %vec2 = load i64, ptr %vec, align 8, !dbg !31, !tbaa !6
  %ptr3 = load i64, ptr %ptr, align 8, !dbg !31, !tbaa !6
  %call = call i64 @LLVMBuildStore(i64 %builder1, i64 %vec2, i64 %ptr3), !dbg !31
  ret i64 %call, !dbg !31
}

define i64 @simd_build_bitcast(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !32 {
entry:
  %builder = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %builder, align 8, !dbg !31
  %val = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %val, align 8, !dbg !31
  %dest_ty = alloca i64, align 8, !dbg !31
  store i64 %2, ptr %dest_ty, align 8, !dbg !31
  %name = alloca i64, align 8, !dbg !31
  store i64 %3, ptr %name, align 8, !dbg !31
  %builder1 = load i64, ptr %builder, align 8, !dbg !33, !tbaa !6
  %val2 = load i64, ptr %val, align 8, !dbg !33, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !33, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !33, !tbaa !6
  %call = call i64 @LLVMBuildBitCast(i64 %builder1, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !33
  ret i64 %call, !dbg !33
}

define i64 @simd_build_select(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !34 {
entry:
  %builder = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %builder, align 8, !dbg !33
  %mask = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %mask, align 8, !dbg !33
  %v_true = alloca i64, align 8, !dbg !33
  store i64 %2, ptr %v_true, align 8, !dbg !33
  %v_false = alloca i64, align 8, !dbg !33
  store i64 %3, ptr %v_false, align 8, !dbg !33
  %name = alloca i64, align 8, !dbg !33
  store i64 %4, ptr %name, align 8, !dbg !33
  %builder1 = load i64, ptr %builder, align 8, !dbg !35, !tbaa !6
  %mask2 = load i64, ptr %mask, align 8, !dbg !35, !tbaa !6
  %v_true3 = load i64, ptr %v_true, align 8, !dbg !35, !tbaa !6
  %v_false4 = load i64, ptr %v_false, align 8, !dbg !35, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !35, !tbaa !6
  %call = call i64 @LLVMBuildSelect(i64 %builder1, i64 %mask2, i64 %v_true3, i64 %v_false4, i64 %name5), !dbg !35
  ret i64 %call, !dbg !35
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/simd_ops.vl", directory: ".")
!2 = distinct !DISubprogram(name: "simd_build_and", linkageName: "simd_build_and", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 32, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "simd_build_or", linkageName: "simd_build_or", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 37, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "simd_build_xor", linkageName: "simd_build_xor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 42, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "simd_build_not", linkageName: "simd_build_not", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 47, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "simd_build_add", linkageName: "simd_build_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 56, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "simd_build_sub", linkageName: "simd_build_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 61, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "simd_build_icmp_eq", linkageName: "simd_build_icmp_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 70, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "simd_build_icmp_ne", linkageName: "simd_build_icmp_ne", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 75, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "simd_build_icmp_ult", linkageName: "simd_build_icmp_ult", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 80, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "simd_build_icmp_ugt", linkageName: "simd_build_icmp_ugt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 85, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "simd_build_load", linkageName: "simd_build_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 94, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "simd_build_store", linkageName: "simd_build_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 99, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "simd_build_bitcast", linkageName: "simd_build_bitcast", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 104, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "simd_build_select", linkageName: "simd_build_select", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 109, column: 5, scope: !34)
