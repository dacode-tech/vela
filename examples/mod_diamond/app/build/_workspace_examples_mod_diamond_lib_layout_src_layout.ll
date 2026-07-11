; ModuleID = '/workspace/examples/mod_diamond/lib_layout/src/layout.vl'
source_filename = "/workspace/examples/mod_diamond/lib_layout/src/layout.vl"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

define i64 @create_frame(i64 %0, i64 %1) !dbg !2 {
entry:
  %width = alloca i64, align 8
  store i64 %0, ptr %width, align 8
  %height = alloca i64, align 8
  store i64 %1, ptr %height, align 8
  %call = call i64 @default_width(), !dbg !8
  %dw = alloca i64, align 8, !dbg !8
  store i64 %call, ptr %dw, align 8, !dbg !8
    #dbg_declare(ptr %dw, !6, !DIExpression(), !9)
  %width1 = load i64, ptr %width, align 8, !dbg !10, !tbaa !11
  %height2 = load i64, ptr %height, align 8, !dbg !10, !tbaa !11
  %mul = mul i64 %width1, %height2, !dbg !10
  ret i64 %mul, !dbg !10
}

declare i64 @default_width()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "/workspace/examples/mod_diamond/lib_layout/src/layout.vl", directory: ".")
!2 = distinct !DISubprogram(name: "create_frame", linkageName: "create_frame", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "dw", scope: !2, file: !1, line: 5, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 5, column: 5, scope: !2)
!9 = !DILocation(line: 5, scope: !2)
!10 = !DILocation(line: 6, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
