; ModuleID = 'bootstrap/stage2/src/parser/pattern.vl'
source_filename = "bootstrap/stage2/src/parser/pattern.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define i64 @Parser.parse_pattern(i64 %0) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !5, !tbaa !6
  %call = call i64 @Parser.parse_expr(i64 %self1), !dbg !5
  ret i64 %call, !dbg !5
}

declare i64 @Parser.parse_expr(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/pattern.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_pattern", linkageName: "Parser.parse_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 13, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
