; ModuleID = 'bootstrap/stage2/src/codegen/utils.vl'
source_filename = "bootstrap/stage2/src/codegen/utils.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define i64 @list_remove_at_str(i64 %0, i64 %1) !dbg !2 {
entry:
  %list = alloca i64, align 8
  store i64 %0, ptr %list, align 8
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 8
  %result = alloca i64, align 8, !dbg !8
  %call = call i64 @List.new(), !dbg !8
  store i64 %call, ptr %result, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %result, !6, !DIExpression(), !13)
  %list1 = load i64, ptr %list, align 8, !dbg !14, !tbaa !9
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !14
  %i = alloca i64, align 8, !dbg !14
  store i64 0, ptr %i, align 8, !dbg !14
  br label %for.cond, !dbg !14

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !14
  %cmp = icmp slt i64 %i2, %tlen, !dbg !14
  br i1 %cmp, label %for.body, label %for.end, !dbg !14

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !14, !tbaa !9
  %idx4 = load i64, ptr %idx, align 8, !dbg !14, !tbaa !9
  %ne = icmp ne i64 %i3, %idx4, !dbg !14
  %ne.i64 = zext i1 %ne to i64, !dbg !14
  %cond = trunc i64 %ne.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !14
  %i.next = add i64 %i.cur, 1, !dbg !14
  store i64 %i.next, ptr %i, align 8, !dbg !14
  br label %for.cond, !dbg !14

for.end:                                          ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !15, !tbaa !9
  ret i64 %result9, !dbg !15

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !14, !tbaa !9
  %list6 = load i64, ptr %list, align 8, !dbg !14, !tbaa !9
  %i7 = load i64, ptr %i, align 8, !dbg !14, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %list6, i64 %i7), !dbg !14
  %call8 = call i64 @List.push(i64 %result5, i64 %tget), !dbg !14
  br label %merge, !dbg !14

else:                                             ; preds = %for.body
  br label %merge, !dbg !14

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !14
  br label %for.inc, !dbg !14
}

declare i64 @List.new()

declare i64 @__typed_list_len(i64)

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @list_remove_at_u64(i64 %0, i64 %1) !dbg !16 {
entry:
  %list = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %list, align 8, !dbg !15
  %idx = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %idx, align 8, !dbg !15
  %result = alloca i64, align 8, !dbg !19
  %call = call i64 @List.new(), !dbg !19
  store i64 %call, ptr %result, align 8, !dbg !19, !tbaa !9
    #dbg_declare(ptr %result, !18, !DIExpression(), !20)
  %list1 = load i64, ptr %list, align 8, !dbg !21, !tbaa !9
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !21
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21
  br label %for.cond, !dbg !21

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !21
  %cmp = icmp slt i64 %i2, %tlen, !dbg !21
  br i1 %cmp, label %for.body, label %for.end, !dbg !21

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !21, !tbaa !9
  %idx4 = load i64, ptr %idx, align 8, !dbg !21, !tbaa !9
  %ne = icmp ne i64 %i3, %idx4, !dbg !21
  %ne.i64 = zext i1 %ne to i64, !dbg !21
  %cond = trunc i64 %ne.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !21
  %i.next = add i64 %i.cur, 1, !dbg !21
  store i64 %i.next, ptr %i, align 8, !dbg !21
  br label %for.cond, !dbg !21

for.end:                                          ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !22, !tbaa !9
  ret i64 %result9, !dbg !22

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !21, !tbaa !9
  %list6 = load i64, ptr %list, align 8, !dbg !21, !tbaa !9
  %i7 = load i64, ptr %i, align 8, !dbg !21, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %list6, i64 %i7), !dbg !21
  %call8 = call i64 @List.push(i64 %result5, i64 %tget), !dbg !21
  br label %merge, !dbg !21

else:                                             ; preds = %for.body
  br label %merge, !dbg !21

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !21
  br label %for.inc, !dbg !21
}

define i64 @list_remove_at_bool(i64 %0, i64 %1) !dbg !23 {
entry:
  %list = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %list, align 8, !dbg !22
  %idx = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %idx, align 8, !dbg !22
  %result = alloca i64, align 8, !dbg !26
  %call = call i64 @List.new(), !dbg !26
  store i64 %call, ptr %result, align 8, !dbg !26, !tbaa !9
    #dbg_declare(ptr %result, !25, !DIExpression(), !27)
  %list1 = load i64, ptr %list, align 8, !dbg !28, !tbaa !9
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !28
  %i = alloca i64, align 8, !dbg !28
  store i64 0, ptr %i, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !28
  %cmp = icmp slt i64 %i2, %tlen, !dbg !28
  br i1 %cmp, label %for.body, label %for.end, !dbg !28

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !28, !tbaa !9
  %idx4 = load i64, ptr %idx, align 8, !dbg !28, !tbaa !9
  %ne = icmp ne i64 %i3, %idx4, !dbg !28
  %ne.i64 = zext i1 %ne to i64, !dbg !28
  %cond = trunc i64 %ne.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !28
  %i.next = add i64 %i.cur, 1, !dbg !28
  store i64 %i.next, ptr %i, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.end:                                          ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !29, !tbaa !9
  ret i64 %result9, !dbg !29

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !28, !tbaa !9
  %list6 = load i64, ptr %list, align 8, !dbg !28, !tbaa !9
  %i7 = load i64, ptr %i, align 8, !dbg !28, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %list6, i64 %i7), !dbg !28
  %call8 = call i64 @List.push(i64 %result5, i64 %tget), !dbg !28
  br label %merge, !dbg !28

else:                                             ; preds = %for.body
  br label %merge, !dbg !28

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !28
  br label %for.inc, !dbg !28
}

define i64 @list_set_at_str(i64 %0, i64 %1, i64 %2) !dbg !30 {
entry:
  %list = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %list, align 8, !dbg !29
  %idx = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %idx, align 8, !dbg !29
  %val = alloca i64, align 8, !dbg !29
  store i64 %2, ptr %val, align 8, !dbg !29
  %result = alloca i64, align 8, !dbg !33
  %call = call i64 @List.new(), !dbg !33
  store i64 %call, ptr %result, align 8, !dbg !33, !tbaa !9
    #dbg_declare(ptr %result, !32, !DIExpression(), !34)
  %list1 = load i64, ptr %list, align 8, !dbg !35, !tbaa !9
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !35
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !35
  %cmp = icmp slt i64 %i2, %tlen, !dbg !35
  br i1 %cmp, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !35, !tbaa !9
  %idx4 = load i64, ptr %idx, align 8, !dbg !35, !tbaa !9
  %eq = icmp eq i64 %i3, %idx4, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !35
  %i.next = add i64 %i.cur, 1, !dbg !35
  store i64 %i.next, ptr %i, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.end:                                          ; preds = %for.cond
  %result12 = load i64, ptr %result, align 8, !dbg !36, !tbaa !9
  ret i64 %result12, !dbg !36

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !35, !tbaa !9
  %val6 = load i64, ptr %val, align 8, !dbg !35, !tbaa !9
  %call7 = call i64 @List.push(i64 %result5, i64 %val6), !dbg !35
  br label %merge, !dbg !35

else:                                             ; preds = %for.body
  %result8 = load i64, ptr %result, align 8, !dbg !35, !tbaa !9
  %list9 = load i64, ptr %list, align 8, !dbg !35, !tbaa !9
  %i10 = load i64, ptr %i, align 8, !dbg !35, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %list9, i64 %i10), !dbg !35
  %call11 = call i64 @List.push(i64 %result8, i64 %tget), !dbg !35
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call11, %else ], !dbg !35
  br label %for.inc, !dbg !35
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/utils.vl", directory: ".")
!2 = distinct !DISubprogram(name: "list_remove_at_str", linkageName: "list_remove_at_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 8, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 8, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 8, scope: !2)
!14 = !DILocation(line: 9, column: 5, scope: !2)
!15 = !DILocation(line: 14, column: 5, scope: !2)
!16 = distinct !DISubprogram(name: "list_remove_at_u64", linkageName: "list_remove_at_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "result", scope: !16, file: !1, line: 19, type: !7)
!19 = !DILocation(line: 19, column: 5, scope: !16)
!20 = !DILocation(line: 19, scope: !16)
!21 = !DILocation(line: 20, column: 5, scope: !16)
!22 = !DILocation(line: 25, column: 5, scope: !16)
!23 = distinct !DISubprogram(name: "list_remove_at_bool", linkageName: "list_remove_at_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25}
!25 = !DILocalVariable(name: "result", scope: !23, file: !1, line: 30, type: !7)
!26 = !DILocation(line: 30, column: 5, scope: !23)
!27 = !DILocation(line: 30, scope: !23)
!28 = !DILocation(line: 31, column: 5, scope: !23)
!29 = !DILocation(line: 36, column: 5, scope: !23)
!30 = distinct !DISubprogram(name: "list_set_at_str", linkageName: "list_set_at_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "result", scope: !30, file: !1, line: 46, type: !7)
!33 = !DILocation(line: 46, column: 5, scope: !30)
!34 = !DILocation(line: 46, scope: !30)
!35 = !DILocation(line: 47, column: 5, scope: !30)
!36 = !DILocation(line: 54, column: 5, scope: !30)
