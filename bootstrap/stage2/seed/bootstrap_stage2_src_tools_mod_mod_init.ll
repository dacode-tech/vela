; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_init.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_init.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"[project]\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"name    = \00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"version = \00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"0.1.0\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"edition = \00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"2026\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"license = \00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"MIT\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"[deps]\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"[deps.dev]\00" }>
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"[registries]\00" }>
@.vstr.11 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"default = \00" }>
@.vstr.12 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"https://registry.vela-lang.org\00" }>

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @fmt_newline_str()

declare ptr @fmt_dquote_str()

define internal ptr @scat_init(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.i64 = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @quoted(ptr %0) !dbg !6 {
entry:
  %value = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %value, align 8, !dbg !5
  %call = call ptr @fmt_dquote_str(), !dbg !11
  %r.i64 = ptrtoint ptr %call to i64, !dbg !11
  %dq = alloca i64, align 8, !dbg !11
  store i64 %r.i64, ptr %dq, align 8, !dbg !11
    #dbg_declare(ptr %dq, !8, !DIExpression(), !12)
  %r = alloca ptr, align 8, !dbg !13
  store i64 %r.i64, ptr %r, align 8, !dbg !13
    #dbg_declare(ptr %r, !10, !DIExpression(), !14)
  %r1 = load ptr, ptr %r, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !15
  %value2 = load ptr, ptr %value, align 8, !dbg !15
  %v.i643 = ptrtoint ptr %value2 to i64, !dbg !15
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !15
  %call5 = call ptr @scat_init(ptr %a.ptr, ptr %a.ptr4), !dbg !15
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !15
  store i64 %r.i646, ptr %r, align 8, !dbg !15
  %r7 = load ptr, ptr %r, align 8, !dbg !16
  %v.i648 = ptrtoint ptr %r7 to i64, !dbg !16
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !16
  %a.ptr10 = inttoptr i64 %r.i64 to ptr, !dbg !16
  %call11 = call ptr @scat_init(ptr %a.ptr9, ptr %a.ptr10), !dbg !16
  %r.i6412 = ptrtoint ptr %call11 to i64, !dbg !16
  store i64 %r.i6412, ptr %r, align 8, !dbg !16
  %r13 = load ptr, ptr %r, align 8, !dbg !17
  %v.i6414 = ptrtoint ptr %r13 to i64, !dbg !17
  %ret.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

define ptr @mod_init(ptr %0) !dbg !18 {
entry:
  %name = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %name, align 8, !dbg !17
  %call = call ptr @fmt_newline_str(), !dbg !22
  %r.i64 = ptrtoint ptr %call to i64, !dbg !22
  %nl = alloca i64, align 8, !dbg !22
  store i64 %r.i64, ptr %nl, align 8, !dbg !22
    #dbg_declare(ptr %nl, !20, !DIExpression(), !23)
  %out = alloca ptr, align 8, !dbg !24
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !24
  %call1 = call ptr @scat_init(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !24
  %r.i642 = ptrtoint ptr %call1 to i64, !dbg !24
  store i64 %r.i642, ptr %out, align 8, !dbg !24
    #dbg_declare(ptr %out, !21, !DIExpression(), !25)
  %out3 = load ptr, ptr %out, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %out3 to i64, !dbg !26
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %call5 = call ptr @scat_init(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !26
  store i64 %r.i646, ptr %out, align 8, !dbg !26
  %out7 = load ptr, ptr %out, align 8, !dbg !27
  %v.i648 = ptrtoint ptr %out7 to i64, !dbg !27
  %name9 = load ptr, ptr %name, align 8, !dbg !27
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !27
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !27
  %call12 = call ptr @quoted(ptr %a.ptr11), !dbg !27
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !27
  %a.ptr14 = inttoptr i64 %v.i648 to ptr, !dbg !27
  %a.ptr15 = inttoptr i64 %r.i6413 to ptr, !dbg !27
  %call16 = call ptr @scat_init(ptr %a.ptr14, ptr %a.ptr15), !dbg !27
  %r.i6417 = ptrtoint ptr %call16 to i64, !dbg !27
  store i64 %r.i6417, ptr %out, align 8, !dbg !27
  %out18 = load ptr, ptr %out, align 8, !dbg !28
  %v.i6419 = ptrtoint ptr %out18 to i64, !dbg !28
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !28
  %a.ptr21 = inttoptr i64 %r.i64 to ptr, !dbg !28
  %call22 = call ptr @scat_init(ptr %a.ptr20, ptr %a.ptr21), !dbg !28
  %r.i6423 = ptrtoint ptr %call22 to i64, !dbg !28
  store i64 %r.i6423, ptr %out, align 8, !dbg !28
  %out24 = load ptr, ptr %out, align 8, !dbg !29
  %v.i6425 = ptrtoint ptr %out24 to i64, !dbg !29
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !29
  %call27 = call ptr @scat_init(ptr %a.ptr26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !29
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !29
  store i64 %r.i6428, ptr %out, align 8, !dbg !29
  %out29 = load ptr, ptr %out, align 8, !dbg !30
  %v.i6430 = ptrtoint ptr %out29 to i64, !dbg !30
  %call31 = call ptr @quoted(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !30
  %r.i6432 = ptrtoint ptr %call31 to i64, !dbg !30
  %a.ptr33 = inttoptr i64 %v.i6430 to ptr, !dbg !30
  %a.ptr34 = inttoptr i64 %r.i6432 to ptr, !dbg !30
  %call35 = call ptr @scat_init(ptr %a.ptr33, ptr %a.ptr34), !dbg !30
  %r.i6436 = ptrtoint ptr %call35 to i64, !dbg !30
  store i64 %r.i6436, ptr %out, align 8, !dbg !30
  %out37 = load ptr, ptr %out, align 8, !dbg !31
  %v.i6438 = ptrtoint ptr %out37 to i64, !dbg !31
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !31
  %a.ptr40 = inttoptr i64 %r.i64 to ptr, !dbg !31
  %call41 = call ptr @scat_init(ptr %a.ptr39, ptr %a.ptr40), !dbg !31
  %r.i6442 = ptrtoint ptr %call41 to i64, !dbg !31
  store i64 %r.i6442, ptr %out, align 8, !dbg !31
  %out43 = load ptr, ptr %out, align 8, !dbg !32
  %v.i6444 = ptrtoint ptr %out43 to i64, !dbg !32
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !32
  %call46 = call ptr @scat_init(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !32
  %r.i6447 = ptrtoint ptr %call46 to i64, !dbg !32
  store i64 %r.i6447, ptr %out, align 8, !dbg !32
  %out48 = load ptr, ptr %out, align 8, !dbg !33
  %v.i6449 = ptrtoint ptr %out48 to i64, !dbg !33
  %call50 = call ptr @quoted(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !33
  %a.ptr52 = inttoptr i64 %v.i6449 to ptr, !dbg !33
  %a.ptr53 = inttoptr i64 %r.i6451 to ptr, !dbg !33
  %call54 = call ptr @scat_init(ptr %a.ptr52, ptr %a.ptr53), !dbg !33
  %r.i6455 = ptrtoint ptr %call54 to i64, !dbg !33
  store i64 %r.i6455, ptr %out, align 8, !dbg !33
  %out56 = load ptr, ptr %out, align 8, !dbg !34
  %v.i6457 = ptrtoint ptr %out56 to i64, !dbg !34
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !34
  %a.ptr59 = inttoptr i64 %r.i64 to ptr, !dbg !34
  %call60 = call ptr @scat_init(ptr %a.ptr58, ptr %a.ptr59), !dbg !34
  %r.i6461 = ptrtoint ptr %call60 to i64, !dbg !34
  store i64 %r.i6461, ptr %out, align 8, !dbg !34
  %out62 = load ptr, ptr %out, align 8, !dbg !35
  %v.i6463 = ptrtoint ptr %out62 to i64, !dbg !35
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !35
  %call65 = call ptr @scat_init(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !35
  %r.i6466 = ptrtoint ptr %call65 to i64, !dbg !35
  store i64 %r.i6466, ptr %out, align 8, !dbg !35
  %out67 = load ptr, ptr %out, align 8, !dbg !36
  %v.i6468 = ptrtoint ptr %out67 to i64, !dbg !36
  %call69 = call ptr @quoted(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %r.i6470 = ptrtoint ptr %call69 to i64, !dbg !36
  %a.ptr71 = inttoptr i64 %v.i6468 to ptr, !dbg !36
  %a.ptr72 = inttoptr i64 %r.i6470 to ptr, !dbg !36
  %call73 = call ptr @scat_init(ptr %a.ptr71, ptr %a.ptr72), !dbg !36
  %r.i6474 = ptrtoint ptr %call73 to i64, !dbg !36
  store i64 %r.i6474, ptr %out, align 8, !dbg !36
  %out75 = load ptr, ptr %out, align 8, !dbg !37
  %v.i6476 = ptrtoint ptr %out75 to i64, !dbg !37
  %a.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !37
  %a.ptr78 = inttoptr i64 %r.i64 to ptr, !dbg !37
  %call79 = call ptr @scat_init(ptr %a.ptr77, ptr %a.ptr78), !dbg !37
  %r.i6480 = ptrtoint ptr %call79 to i64, !dbg !37
  store i64 %r.i6480, ptr %out, align 8, !dbg !37
  %out81 = load ptr, ptr %out, align 8, !dbg !38
  %v.i6482 = ptrtoint ptr %out81 to i64, !dbg !38
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !38
  %a.ptr84 = inttoptr i64 %r.i64 to ptr, !dbg !38
  %call85 = call ptr @scat_init(ptr %a.ptr83, ptr %a.ptr84), !dbg !38
  %r.i6486 = ptrtoint ptr %call85 to i64, !dbg !38
  store i64 %r.i6486, ptr %out, align 8, !dbg !38
  %out87 = load ptr, ptr %out, align 8, !dbg !39
  %v.i6488 = ptrtoint ptr %out87 to i64, !dbg !39
  %a.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !39
  %call90 = call ptr @scat_init(ptr %a.ptr89, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !39
  %r.i6491 = ptrtoint ptr %call90 to i64, !dbg !39
  store i64 %r.i6491, ptr %out, align 8, !dbg !39
  %out92 = load ptr, ptr %out, align 8, !dbg !40
  %v.i6493 = ptrtoint ptr %out92 to i64, !dbg !40
  %a.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !40
  %a.ptr95 = inttoptr i64 %r.i64 to ptr, !dbg !40
  %call96 = call ptr @scat_init(ptr %a.ptr94, ptr %a.ptr95), !dbg !40
  %r.i6497 = ptrtoint ptr %call96 to i64, !dbg !40
  store i64 %r.i6497, ptr %out, align 8, !dbg !40
  %out98 = load ptr, ptr %out, align 8, !dbg !41
  %v.i6499 = ptrtoint ptr %out98 to i64, !dbg !41
  %a.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !41
  %a.ptr101 = inttoptr i64 %r.i64 to ptr, !dbg !41
  %call102 = call ptr @scat_init(ptr %a.ptr100, ptr %a.ptr101), !dbg !41
  %r.i64103 = ptrtoint ptr %call102 to i64, !dbg !41
  store i64 %r.i64103, ptr %out, align 8, !dbg !41
  %out104 = load ptr, ptr %out, align 8, !dbg !42
  %v.i64105 = ptrtoint ptr %out104 to i64, !dbg !42
  %a.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !42
  %call107 = call ptr @scat_init(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %r.i64108 = ptrtoint ptr %call107 to i64, !dbg !42
  store i64 %r.i64108, ptr %out, align 8, !dbg !42
  %out109 = load ptr, ptr %out, align 8, !dbg !43
  %v.i64110 = ptrtoint ptr %out109 to i64, !dbg !43
  %a.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !43
  %a.ptr112 = inttoptr i64 %r.i64 to ptr, !dbg !43
  %call113 = call ptr @scat_init(ptr %a.ptr111, ptr %a.ptr112), !dbg !43
  %r.i64114 = ptrtoint ptr %call113 to i64, !dbg !43
  store i64 %r.i64114, ptr %out, align 8, !dbg !43
  %out115 = load ptr, ptr %out, align 8, !dbg !44
  %v.i64116 = ptrtoint ptr %out115 to i64, !dbg !44
  %a.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !44
  %a.ptr118 = inttoptr i64 %r.i64 to ptr, !dbg !44
  %call119 = call ptr @scat_init(ptr %a.ptr117, ptr %a.ptr118), !dbg !44
  %r.i64120 = ptrtoint ptr %call119 to i64, !dbg !44
  store i64 %r.i64120, ptr %out, align 8, !dbg !44
  %out121 = load ptr, ptr %out, align 8, !dbg !45
  %v.i64122 = ptrtoint ptr %out121 to i64, !dbg !45
  %a.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !45
  %call124 = call ptr @scat_init(ptr %a.ptr123, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %r.i64125 = ptrtoint ptr %call124 to i64, !dbg !45
  store i64 %r.i64125, ptr %out, align 8, !dbg !45
  %out126 = load ptr, ptr %out, align 8, !dbg !46
  %v.i64127 = ptrtoint ptr %out126 to i64, !dbg !46
  %a.ptr128 = inttoptr i64 %v.i64127 to ptr, !dbg !46
  %a.ptr129 = inttoptr i64 %r.i64 to ptr, !dbg !46
  %call130 = call ptr @scat_init(ptr %a.ptr128, ptr %a.ptr129), !dbg !46
  %r.i64131 = ptrtoint ptr %call130 to i64, !dbg !46
  store i64 %r.i64131, ptr %out, align 8, !dbg !46
  %out132 = load ptr, ptr %out, align 8, !dbg !47
  %v.i64133 = ptrtoint ptr %out132 to i64, !dbg !47
  %a.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !47
  %call135 = call ptr @scat_init(ptr %a.ptr134, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !47
  %r.i64136 = ptrtoint ptr %call135 to i64, !dbg !47
  store i64 %r.i64136, ptr %out, align 8, !dbg !47
  %out137 = load ptr, ptr %out, align 8, !dbg !48
  %v.i64138 = ptrtoint ptr %out137 to i64, !dbg !48
  %call139 = call ptr @quoted(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !48
  %r.i64140 = ptrtoint ptr %call139 to i64, !dbg !48
  %a.ptr141 = inttoptr i64 %v.i64138 to ptr, !dbg !48
  %a.ptr142 = inttoptr i64 %r.i64140 to ptr, !dbg !48
  %call143 = call ptr @scat_init(ptr %a.ptr141, ptr %a.ptr142), !dbg !48
  %r.i64144 = ptrtoint ptr %call143 to i64, !dbg !48
  store i64 %r.i64144, ptr %out, align 8, !dbg !48
  %out145 = load ptr, ptr %out, align 8, !dbg !49
  %v.i64146 = ptrtoint ptr %out145 to i64, !dbg !49
  %a.ptr147 = inttoptr i64 %v.i64146 to ptr, !dbg !49
  %a.ptr148 = inttoptr i64 %r.i64 to ptr, !dbg !49
  %call149 = call ptr @scat_init(ptr %a.ptr147, ptr %a.ptr148), !dbg !49
  %r.i64150 = ptrtoint ptr %call149 to i64, !dbg !49
  store i64 %r.i64150, ptr %out, align 8, !dbg !49
  %out151 = load ptr, ptr %out, align 8, !dbg !50
  %v.i64152 = ptrtoint ptr %out151 to i64, !dbg !50
  %ret.ptr = inttoptr i64 %v.i64152 to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_init.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat_init", linkageName: "scat_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 11, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "quoted", linkageName: "quoted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "dq", scope: !6, file: !1, line: 16, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "r", scope: !6, file: !1, line: 17, type: !9)
!11 = !DILocation(line: 16, column: 5, scope: !6)
!12 = !DILocation(line: 16, scope: !6)
!13 = !DILocation(line: 17, column: 5, scope: !6)
!14 = !DILocation(line: 17, scope: !6)
!15 = !DILocation(line: 18, column: 7, scope: !6)
!16 = !DILocation(line: 19, column: 7, scope: !6)
!17 = !DILocation(line: 20, column: 5, scope: !6)
!18 = distinct !DISubprogram(name: "mod_init", linkageName: "mod_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21}
!20 = !DILocalVariable(name: "nl", scope: !18, file: !1, line: 26, type: !9)
!21 = !DILocalVariable(name: "out", scope: !18, file: !1, line: 29, type: !9)
!22 = !DILocation(line: 26, column: 5, scope: !18)
!23 = !DILocation(line: 26, scope: !18)
!24 = !DILocation(line: 29, column: 5, scope: !18)
!25 = !DILocation(line: 29, scope: !18)
!26 = !DILocation(line: 30, column: 9, scope: !18)
!27 = !DILocation(line: 31, column: 9, scope: !18)
!28 = !DILocation(line: 32, column: 9, scope: !18)
!29 = !DILocation(line: 33, column: 9, scope: !18)
!30 = !DILocation(line: 34, column: 9, scope: !18)
!31 = !DILocation(line: 35, column: 9, scope: !18)
!32 = !DILocation(line: 36, column: 9, scope: !18)
!33 = !DILocation(line: 37, column: 9, scope: !18)
!34 = !DILocation(line: 38, column: 9, scope: !18)
!35 = !DILocation(line: 39, column: 9, scope: !18)
!36 = !DILocation(line: 40, column: 9, scope: !18)
!37 = !DILocation(line: 41, column: 9, scope: !18)
!38 = !DILocation(line: 42, column: 9, scope: !18)
!39 = !DILocation(line: 45, column: 9, scope: !18)
!40 = !DILocation(line: 46, column: 9, scope: !18)
!41 = !DILocation(line: 47, column: 9, scope: !18)
!42 = !DILocation(line: 50, column: 9, scope: !18)
!43 = !DILocation(line: 51, column: 9, scope: !18)
!44 = !DILocation(line: 52, column: 9, scope: !18)
!45 = !DILocation(line: 55, column: 9, scope: !18)
!46 = !DILocation(line: 56, column: 9, scope: !18)
!47 = !DILocation(line: 57, column: 9, scope: !18)
!48 = !DILocation(line: 58, column: 9, scope: !18)
!49 = !DILocation(line: 59, column: 9, scope: !18)
!50 = !DILocation(line: 61, column: 5, scope: !18)
