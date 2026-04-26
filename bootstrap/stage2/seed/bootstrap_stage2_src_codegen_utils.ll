; ModuleID = 'bootstrap/stage2/src/codegen/utils.vl'
source_filename = "bootstrap/stage2/src/codegen/utils.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define ptr @list_remove_at_str(ptr %0, i64 %1) !dbg !2 {
entry:
  %list = alloca i64, align 8
  store ptr %0, ptr %list, align 8
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 8
  %result = alloca i64, align 8, !dbg !8
  %call = call i64 @List.new(), !dbg !8
  store i64 %call, ptr %result, align 8, !dbg !8
    #dbg_declare(ptr %result, !6, !DIExpression(), !9)
  %list1 = load i64, ptr %list, align 8, !dbg !10
  %call2 = call i64 @List.len(i64 %list1), !dbg !10
  %i = alloca i64, align 8, !dbg !10
  store i64 0, ptr %i, align 8, !dbg !10
  br label %for.cond, !dbg !10

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !10
  %cmp = icmp slt i64 %i3, %call2, !dbg !10
  br i1 %cmp, label %for.body, label %for.end, !dbg !10

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !10
  %idx5 = load i64, ptr %idx, align 8, !dbg !10
  %ne = icmp ne i64 %i4, %idx5, !dbg !10
  %ne.i64 = zext i1 %ne to i64, !dbg !10
  %cond = trunc i64 %ne.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !10
  %i.next = add i64 %i.cur, 1, !dbg !10
  store i64 %i.next, ptr %i, align 8, !dbg !10
  br label %for.cond, !dbg !10

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !11
  %ret.ptr = inttoptr i64 %result11 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11

then:                                             ; preds = %for.body
  %result6 = load i64, ptr %result, align 8, !dbg !10
  %list7 = load i64, ptr %list, align 8, !dbg !10
  %i8 = load i64, ptr %i, align 8, !dbg !10
  %idx9 = call i64 @List.__index(i64 %list7, i64 %i8), !dbg !10
  %call10 = call i64 @List.push(i64 %result6, i64 %idx9), !dbg !10
  br label %merge, !dbg !10

else:                                             ; preds = %for.body
  br label %merge, !dbg !10

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !10
  br label %for.inc, !dbg !10
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define ptr @list_remove_at_u64(ptr %0, i64 %1) !dbg !12 {
entry:
  %list = alloca i64, align 8, !dbg !11
  store ptr %0, ptr %list, align 8, !dbg !11
  %idx = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %idx, align 8, !dbg !11
  %result = alloca i64, align 8, !dbg !15
  %call = call i64 @List.new(), !dbg !15
  store i64 %call, ptr %result, align 8, !dbg !15
    #dbg_declare(ptr %result, !14, !DIExpression(), !16)
  %list1 = load i64, ptr %list, align 8, !dbg !17
  %call2 = call i64 @List.len(i64 %list1), !dbg !17
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17
  br label %for.cond, !dbg !17

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !17
  %cmp = icmp slt i64 %i3, %call2, !dbg !17
  br i1 %cmp, label %for.body, label %for.end, !dbg !17

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !17
  %idx5 = load i64, ptr %idx, align 8, !dbg !17
  %ne = icmp ne i64 %i4, %idx5, !dbg !17
  %ne.i64 = zext i1 %ne to i64, !dbg !17
  %cond = trunc i64 %ne.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !17
  %i.next = add i64 %i.cur, 1, !dbg !17
  store i64 %i.next, ptr %i, align 8, !dbg !17
  br label %for.cond, !dbg !17

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !18
  %ret.ptr = inttoptr i64 %result11 to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18

then:                                             ; preds = %for.body
  %result6 = load i64, ptr %result, align 8, !dbg !17
  %list7 = load i64, ptr %list, align 8, !dbg !17
  %i8 = load i64, ptr %i, align 8, !dbg !17
  %idx9 = call i64 @List.__index(i64 %list7, i64 %i8), !dbg !17
  %call10 = call i64 @List.push(i64 %result6, i64 %idx9), !dbg !17
  br label %merge, !dbg !17

else:                                             ; preds = %for.body
  br label %merge, !dbg !17

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !17
  br label %for.inc, !dbg !17
}

define ptr @list_remove_at_bool(ptr %0, i64 %1) !dbg !19 {
entry:
  %list = alloca i64, align 8, !dbg !18
  store ptr %0, ptr %list, align 8, !dbg !18
  %idx = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %idx, align 8, !dbg !18
  %result = alloca i64, align 8, !dbg !22
  %call = call i64 @List.new(), !dbg !22
  store i64 %call, ptr %result, align 8, !dbg !22
    #dbg_declare(ptr %result, !21, !DIExpression(), !23)
  %list1 = load i64, ptr %list, align 8, !dbg !24
  %call2 = call i64 @List.len(i64 %list1), !dbg !24
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !24
  %cmp = icmp slt i64 %i3, %call2, !dbg !24
  br i1 %cmp, label %for.body, label %for.end, !dbg !24

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !24
  %idx5 = load i64, ptr %idx, align 8, !dbg !24
  %ne = icmp ne i64 %i4, %idx5, !dbg !24
  %ne.i64 = zext i1 %ne to i64, !dbg !24
  %cond = trunc i64 %ne.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !24
  %i.next = add i64 %i.cur, 1, !dbg !24
  store i64 %i.next, ptr %i, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !25
  %ret.ptr = inttoptr i64 %result11 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25

then:                                             ; preds = %for.body
  %result6 = load i64, ptr %result, align 8, !dbg !24
  %list7 = load i64, ptr %list, align 8, !dbg !24
  %i8 = load i64, ptr %i, align 8, !dbg !24
  %idx9 = call i64 @List.__index(i64 %list7, i64 %i8), !dbg !24
  %call10 = call i64 @List.push(i64 %result6, i64 %idx9), !dbg !24
  br label %merge, !dbg !24

else:                                             ; preds = %for.body
  br label %merge, !dbg !24

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !24
  br label %for.inc, !dbg !24
}

define ptr @list_set_at_str(ptr %0, i64 %1, ptr %2) !dbg !26 {
entry:
  %list = alloca i64, align 8, !dbg !25
  store ptr %0, ptr %list, align 8, !dbg !25
  %idx = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %idx, align 8, !dbg !25
  %val = alloca ptr, align 8, !dbg !25
  store ptr %2, ptr %val, align 8, !dbg !25
  %result = alloca i64, align 8, !dbg !29
  %call = call i64 @List.new(), !dbg !29
  store i64 %call, ptr %result, align 8, !dbg !29
    #dbg_declare(ptr %result, !28, !DIExpression(), !30)
  %list1 = load i64, ptr %list, align 8, !dbg !31
  %call2 = call i64 @List.len(i64 %list1), !dbg !31
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !31
  %cmp = icmp slt i64 %i3, %call2, !dbg !31
  br i1 %cmp, label %for.body, label %for.end, !dbg !31

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !31
  %idx5 = load i64, ptr %idx, align 8, !dbg !31
  %eq = icmp eq i64 %i4, %idx5, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  %result14 = load i64, ptr %result, align 8, !dbg !32
  %ret.ptr = inttoptr i64 %result14 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32

then:                                             ; preds = %for.body
  %result6 = load i64, ptr %result, align 8, !dbg !31
  %val7 = load ptr, ptr %val, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %val7 to i64, !dbg !31
  %call8 = call i64 @List.push(i64 %result6, i64 %v.i64), !dbg !31
  br label %merge, !dbg !31

else:                                             ; preds = %for.body
  %result9 = load i64, ptr %result, align 8, !dbg !31
  %list10 = load i64, ptr %list, align 8, !dbg !31
  %i11 = load i64, ptr %i, align 8, !dbg !31
  %idx12 = call i64 @List.__index(i64 %list10, i64 %i11), !dbg !31
  %call13 = call i64 @List.push(i64 %result9, i64 %idx12), !dbg !31
  br label %merge, !dbg !31

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call13, %else ], !dbg !31
  br label %for.inc, !dbg !31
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
!9 = !DILocation(line: 8, scope: !2)
!10 = !DILocation(line: 9, column: 5, scope: !2)
!11 = !DILocation(line: 14, column: 5, scope: !2)
!12 = distinct !DISubprogram(name: "list_remove_at_u64", linkageName: "list_remove_at_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "result", scope: !12, file: !1, line: 19, type: !7)
!15 = !DILocation(line: 19, column: 5, scope: !12)
!16 = !DILocation(line: 19, scope: !12)
!17 = !DILocation(line: 20, column: 5, scope: !12)
!18 = !DILocation(line: 25, column: 5, scope: !12)
!19 = distinct !DISubprogram(name: "list_remove_at_bool", linkageName: "list_remove_at_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21}
!21 = !DILocalVariable(name: "result", scope: !19, file: !1, line: 30, type: !7)
!22 = !DILocation(line: 30, column: 5, scope: !19)
!23 = !DILocation(line: 30, scope: !19)
!24 = !DILocation(line: 31, column: 5, scope: !19)
!25 = !DILocation(line: 36, column: 5, scope: !19)
!26 = distinct !DISubprogram(name: "list_set_at_str", linkageName: "list_set_at_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "result", scope: !26, file: !1, line: 46, type: !7)
!29 = !DILocation(line: 46, column: 5, scope: !26)
!30 = !DILocation(line: 46, scope: !26)
!31 = !DILocation(line: 47, column: 5, scope: !26)
!32 = !DILocation(line: 54, column: 5, scope: !26)
