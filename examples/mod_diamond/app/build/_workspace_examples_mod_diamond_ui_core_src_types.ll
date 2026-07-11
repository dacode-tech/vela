; ModuleID = '/workspace/examples/mod_diamond/ui_core/src/types.vl'
source_filename = "/workspace/examples/mod_diamond/ui_core/src/types.vl"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

define i64 @default_width() !dbg !2 {
entry:
  ret i64 80, !dbg !5
}

define i64 @default_height() !dbg !6 {
entry:
  ret i64 24, !dbg !7
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "/workspace/examples/mod_diamond/ui_core/src/types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "default_width", linkageName: "default_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 4, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "default_height", linkageName: "default_height", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 8, column: 5, scope: !6)
