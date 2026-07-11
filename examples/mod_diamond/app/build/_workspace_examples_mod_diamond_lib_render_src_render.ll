; ModuleID = '/workspace/examples/mod_diamond/lib_render/src/render.vl'
source_filename = "/workspace/examples/mod_diamond/lib_render/src/render.vl"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

define void @draw_text(i64 %0, ptr %1) !dbg !2 {
entry:
  %frame = alloca i64, align 8
  store i64 %0, ptr %frame, align 8
  %text = alloca ptr, align 8
  store ptr %1, ptr %text, align 8
  %call = call i64 @default_width(), !dbg !8
  %w = alloca i64, align 8, !dbg !8
  store i64 %call, ptr %w, align 8, !dbg !8
    #dbg_declare(ptr %w, !6, !DIExpression(), !9)
  ret void, !dbg !8
}

declare i64 @default_width()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "/workspace/examples/mod_diamond/lib_render/src/render.vl", directory: ".")
!2 = distinct !DISubprogram(name: "draw_text", linkageName: "draw_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "w", scope: !2, file: !1, line: 6, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 6, column: 5, scope: !2)
!9 = !DILocation(line: 6, scope: !2)
