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

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fmt_newline_str()

declare i64 @fmt_dquote_str()

define internal i64 @scat_init(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @quoted(i64 %0) !dbg !10 {
entry:
  %value = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %value, align 8, !dbg !5
  %call = call i64 @fmt_dquote_str(), !dbg !15
  %dq = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %dq, align 8, !dbg !15
    #dbg_declare(ptr %dq, !12, !DIExpression(), !16)
  %r = alloca i64, align 8, !dbg !17
  store i64 %call, ptr %r, align 8, !dbg !17, !tbaa !6
    #dbg_declare(ptr %r, !14, !DIExpression(), !18)
  %r1 = load i64, ptr %r, align 8, !dbg !19, !tbaa !6
  %value2 = load i64, ptr %value, align 8, !dbg !19, !tbaa !6
  %call3 = call i64 @scat_init(i64 %r1, i64 %value2), !dbg !19
  store i64 %call3, ptr %r, align 8, !dbg !19, !tbaa !6
  %r4 = load i64, ptr %r, align 8, !dbg !20, !tbaa !6
  %call5 = call i64 @scat_init(i64 %r4, i64 %call), !dbg !20
  store i64 %call5, ptr %r, align 8, !dbg !20, !tbaa !6
  %r6 = load i64, ptr %r, align 8, !dbg !21, !tbaa !6
  ret i64 %r6, !dbg !21
}

define i64 @mod_init(i64 %0) !dbg !22 {
entry:
  %name = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %name, align 8, !dbg !21
  %call = call i64 @fmt_newline_str(), !dbg !26
  %nl = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %nl, align 8, !dbg !26
    #dbg_declare(ptr %nl, !24, !DIExpression(), !27)
  %out = alloca i64, align 8, !dbg !28
  %call1 = call i64 @scat_init(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call), !dbg !28
  store i64 %call1, ptr %out, align 8, !dbg !28, !tbaa !6
    #dbg_declare(ptr %out, !25, !DIExpression(), !29)
  %out2 = load i64, ptr %out, align 8, !dbg !30, !tbaa !6
  %call3 = call i64 @scat_init(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !30
  store i64 %call3, ptr %out, align 8, !dbg !30, !tbaa !6
  %out4 = load i64, ptr %out, align 8, !dbg !31, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !31, !tbaa !6
  %call6 = call i64 @quoted(i64 %name5), !dbg !31
  %call7 = call i64 @scat_init(i64 %out4, i64 %call6), !dbg !31
  store i64 %call7, ptr %out, align 8, !dbg !31, !tbaa !6
  %out8 = load i64, ptr %out, align 8, !dbg !32, !tbaa !6
  %call9 = call i64 @scat_init(i64 %out8, i64 %call), !dbg !32
  store i64 %call9, ptr %out, align 8, !dbg !32, !tbaa !6
  %out10 = load i64, ptr %out, align 8, !dbg !33, !tbaa !6
  %call11 = call i64 @scat_init(i64 %out10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !33
  store i64 %call11, ptr %out, align 8, !dbg !33, !tbaa !6
  %out12 = load i64, ptr %out, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @quoted(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !34
  %call14 = call i64 @scat_init(i64 %out12, i64 %call13), !dbg !34
  store i64 %call14, ptr %out, align 8, !dbg !34, !tbaa !6
  %out15 = load i64, ptr %out, align 8, !dbg !35, !tbaa !6
  %call16 = call i64 @scat_init(i64 %out15, i64 %call), !dbg !35
  store i64 %call16, ptr %out, align 8, !dbg !35, !tbaa !6
  %out17 = load i64, ptr %out, align 8, !dbg !36, !tbaa !6
  %call18 = call i64 @scat_init(i64 %out17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !36
  store i64 %call18, ptr %out, align 8, !dbg !36, !tbaa !6
  %out19 = load i64, ptr %out, align 8, !dbg !37, !tbaa !6
  %call20 = call i64 @quoted(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !37
  %call21 = call i64 @scat_init(i64 %out19, i64 %call20), !dbg !37
  store i64 %call21, ptr %out, align 8, !dbg !37, !tbaa !6
  %out22 = load i64, ptr %out, align 8, !dbg !38, !tbaa !6
  %call23 = call i64 @scat_init(i64 %out22, i64 %call), !dbg !38
  store i64 %call23, ptr %out, align 8, !dbg !38, !tbaa !6
  %out24 = load i64, ptr %out, align 8, !dbg !39, !tbaa !6
  %call25 = call i64 @scat_init(i64 %out24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !39
  store i64 %call25, ptr %out, align 8, !dbg !39, !tbaa !6
  %out26 = load i64, ptr %out, align 8, !dbg !40, !tbaa !6
  %call27 = call i64 @quoted(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !40
  %call28 = call i64 @scat_init(i64 %out26, i64 %call27), !dbg !40
  store i64 %call28, ptr %out, align 8, !dbg !40, !tbaa !6
  %out29 = load i64, ptr %out, align 8, !dbg !41, !tbaa !6
  %call30 = call i64 @scat_init(i64 %out29, i64 %call), !dbg !41
  store i64 %call30, ptr %out, align 8, !dbg !41, !tbaa !6
  %out31 = load i64, ptr %out, align 8, !dbg !42, !tbaa !6
  %call32 = call i64 @scat_init(i64 %out31, i64 %call), !dbg !42
  store i64 %call32, ptr %out, align 8, !dbg !42, !tbaa !6
  %out33 = load i64, ptr %out, align 8, !dbg !43, !tbaa !6
  %call34 = call i64 @scat_init(i64 %out33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !43
  store i64 %call34, ptr %out, align 8, !dbg !43, !tbaa !6
  %out35 = load i64, ptr %out, align 8, !dbg !44, !tbaa !6
  %call36 = call i64 @scat_init(i64 %out35, i64 %call), !dbg !44
  store i64 %call36, ptr %out, align 8, !dbg !44, !tbaa !6
  %out37 = load i64, ptr %out, align 8, !dbg !45, !tbaa !6
  %call38 = call i64 @scat_init(i64 %out37, i64 %call), !dbg !45
  store i64 %call38, ptr %out, align 8, !dbg !45, !tbaa !6
  %out39 = load i64, ptr %out, align 8, !dbg !46, !tbaa !6
  %call40 = call i64 @scat_init(i64 %out39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !46
  store i64 %call40, ptr %out, align 8, !dbg !46, !tbaa !6
  %out41 = load i64, ptr %out, align 8, !dbg !47, !tbaa !6
  %call42 = call i64 @scat_init(i64 %out41, i64 %call), !dbg !47
  store i64 %call42, ptr %out, align 8, !dbg !47, !tbaa !6
  %out43 = load i64, ptr %out, align 8, !dbg !48, !tbaa !6
  %call44 = call i64 @scat_init(i64 %out43, i64 %call), !dbg !48
  store i64 %call44, ptr %out, align 8, !dbg !48, !tbaa !6
  %out45 = load i64, ptr %out, align 8, !dbg !49, !tbaa !6
  %call46 = call i64 @scat_init(i64 %out45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !49
  store i64 %call46, ptr %out, align 8, !dbg !49, !tbaa !6
  %out47 = load i64, ptr %out, align 8, !dbg !50, !tbaa !6
  %call48 = call i64 @scat_init(i64 %out47, i64 %call), !dbg !50
  store i64 %call48, ptr %out, align 8, !dbg !50, !tbaa !6
  %out49 = load i64, ptr %out, align 8, !dbg !51, !tbaa !6
  %call50 = call i64 @scat_init(i64 %out49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !51
  store i64 %call50, ptr %out, align 8, !dbg !51, !tbaa !6
  %out51 = load i64, ptr %out, align 8, !dbg !52, !tbaa !6
  %call52 = call i64 @quoted(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !52
  %call53 = call i64 @scat_init(i64 %out51, i64 %call52), !dbg !52
  store i64 %call53, ptr %out, align 8, !dbg !52, !tbaa !6
  %out54 = load i64, ptr %out, align 8, !dbg !53, !tbaa !6
  %call55 = call i64 @scat_init(i64 %out54, i64 %call), !dbg !53
  store i64 %call55, ptr %out, align 8, !dbg !53, !tbaa !6
  %out56 = load i64, ptr %out, align 8, !dbg !54, !tbaa !6
  ret i64 %out56, !dbg !54
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_init.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat_init", linkageName: "scat_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 11, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "quoted", linkageName: "quoted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "dq", scope: !10, file: !1, line: 16, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "r", scope: !10, file: !1, line: 17, type: !13)
!15 = !DILocation(line: 16, column: 5, scope: !10)
!16 = !DILocation(line: 16, scope: !10)
!17 = !DILocation(line: 17, column: 5, scope: !10)
!18 = !DILocation(line: 17, scope: !10)
!19 = !DILocation(line: 18, column: 7, scope: !10)
!20 = !DILocation(line: 19, column: 7, scope: !10)
!21 = !DILocation(line: 20, column: 5, scope: !10)
!22 = distinct !DISubprogram(name: "mod_init", linkageName: "mod_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "nl", scope: !22, file: !1, line: 26, type: !13)
!25 = !DILocalVariable(name: "out", scope: !22, file: !1, line: 29, type: !13)
!26 = !DILocation(line: 26, column: 5, scope: !22)
!27 = !DILocation(line: 26, scope: !22)
!28 = !DILocation(line: 29, column: 5, scope: !22)
!29 = !DILocation(line: 29, scope: !22)
!30 = !DILocation(line: 30, column: 9, scope: !22)
!31 = !DILocation(line: 31, column: 9, scope: !22)
!32 = !DILocation(line: 32, column: 9, scope: !22)
!33 = !DILocation(line: 33, column: 9, scope: !22)
!34 = !DILocation(line: 34, column: 9, scope: !22)
!35 = !DILocation(line: 35, column: 9, scope: !22)
!36 = !DILocation(line: 36, column: 9, scope: !22)
!37 = !DILocation(line: 37, column: 9, scope: !22)
!38 = !DILocation(line: 38, column: 9, scope: !22)
!39 = !DILocation(line: 39, column: 9, scope: !22)
!40 = !DILocation(line: 40, column: 9, scope: !22)
!41 = !DILocation(line: 41, column: 9, scope: !22)
!42 = !DILocation(line: 42, column: 9, scope: !22)
!43 = !DILocation(line: 45, column: 9, scope: !22)
!44 = !DILocation(line: 46, column: 9, scope: !22)
!45 = !DILocation(line: 47, column: 9, scope: !22)
!46 = !DILocation(line: 50, column: 9, scope: !22)
!47 = !DILocation(line: 51, column: 9, scope: !22)
!48 = !DILocation(line: 52, column: 9, scope: !22)
!49 = !DILocation(line: 55, column: 9, scope: !22)
!50 = !DILocation(line: 56, column: 9, scope: !22)
!51 = !DILocation(line: 57, column: 9, scope: !22)
!52 = !DILocation(line: 58, column: 9, scope: !22)
!53 = !DILocation(line: 59, column: 9, scope: !22)
!54 = !DILocation(line: 61, column: 5, scope: !22)
