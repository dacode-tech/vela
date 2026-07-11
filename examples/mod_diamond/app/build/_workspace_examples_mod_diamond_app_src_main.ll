; ModuleID = '/workspace/examples/mod_diamond/app/src/main.vl'
source_filename = "/workspace/examples/mod_diamond/app/src/main.vl"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"hello\00" }>

define i32 @__vela_user_main() !dbg !2 {
entry:
  %call = call i64 @create_frame(i64 80, i64 24), !dbg !8
  %frame = alloca i64, align 8, !dbg !8
  store i64 %call, ptr %frame, align 8, !dbg !8
    #dbg_declare(ptr %frame, !6, !DIExpression(), !9)
  call void @draw_text(i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !8
  ret i32 0, !dbg !10
}

declare i64 @create_frame(i64, i64)

declare void @draw_text(i64, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "/workspace/examples/mod_diamond/app/src/main.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__vela_user_main", linkageName: "__vela_user_main", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "frame", scope: !2, file: !1, line: 6, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 6, column: 5, scope: !2)
!9 = !DILocation(line: 6, scope: !2)
!10 = !DILocation(line: 8, column: 5, scope: !2)
