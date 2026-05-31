; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/json_config.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/json_config.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naive\00" }>
@.vstr.1 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Vela JSON parser\00" }>

declare i64 @println(i64)

define i64 @json_backend_name() !dbg !2 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !5
}

define i64 @json_backend_info() !dbg !6 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !7
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/json/json_config.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_backend_name", linkageName: "json_backend_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 36, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "json_backend_info", linkageName: "json_backend_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 47, column: 5, scope: !6)
