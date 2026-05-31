; ModuleID = 'bootstrap/stage2/src/codegen/tbaa.vl'
source_filename = "bootstrap/stage2/src/codegen/tbaa.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>

declare i64 @println(i64)

declare i64 @vela_tbaa_init(i64)

declare i64 @vela_tbaa_tag_i64(i64)

declare i64 @vela_tbaa_tag_f64(i64)

declare i64 @vela_tbaa_tag_ptr(i64)

declare i64 @is_ptr_type(i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @__tbaa_str_eq(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @str_eq(i64 %a1, i64 %b2), !dbg !5
  %ne = icmp ne i64 %call, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  ret i64 %ne.i64, !dbg !5
}

define i64 @tbaa_init(i64 %0) !dbg !10 {
entry:
  %llvm_ctx = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %llvm_ctx, align 8, !dbg !5
  %llvm_ctx1 = load i64, ptr %llvm_ctx, align 8, !dbg !5, !tbaa !6
  %call = call i64 @vela_tbaa_init(i64 %llvm_ctx1), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @tbaa_tag_load_i64(i64 %0) !dbg !11 {
entry:
  %instr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %instr, align 8, !dbg !5
  %instr1 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %ne = icmp ne i64 %instr1, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %cond = trunc i64 %ne.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %instr2 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @vela_tbaa_tag_i64(i64 %instr2), !dbg !5
  br label %merge, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !5
  ret i64 %ifval, !dbg !5
}

define i64 @tbaa_tag_store_i64(i64 %0) !dbg !12 {
entry:
  %instr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %instr, align 8, !dbg !5
  %instr1 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %ne = icmp ne i64 %instr1, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %cond = trunc i64 %ne.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %instr2 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @vela_tbaa_tag_i64(i64 %instr2), !dbg !5
  br label %merge, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !5
  ret i64 %ifval, !dbg !5
}

define i64 @tbaa_tag_load_ptr(i64 %0) !dbg !13 {
entry:
  %instr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %instr, align 8, !dbg !5
  %instr1 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %ne = icmp ne i64 %instr1, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %cond = trunc i64 %ne.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %instr2 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @vela_tbaa_tag_ptr(i64 %instr2), !dbg !5
  br label %merge, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !5
  ret i64 %ifval, !dbg !5
}

define i64 @tbaa_tag_store_ptr(i64 %0) !dbg !14 {
entry:
  %instr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %instr, align 8, !dbg !5
  %instr1 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %ne = icmp ne i64 %instr1, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %cond = trunc i64 %ne.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %instr2 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @vela_tbaa_tag_ptr(i64 %instr2), !dbg !5
  br label %merge, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !5
  ret i64 %ifval, !dbg !5
}

define i64 @tbaa_tag_load_f64(i64 %0) !dbg !15 {
entry:
  %instr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %instr, align 8, !dbg !5
  %instr1 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %ne = icmp ne i64 %instr1, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %cond = trunc i64 %ne.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %instr2 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @vela_tbaa_tag_f64(i64 %instr2), !dbg !5
  br label %merge, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !5
  ret i64 %ifval, !dbg !5
}

define i64 @tbaa_tag_store_f64(i64 %0) !dbg !16 {
entry:
  %instr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %instr, align 8, !dbg !5
  %instr1 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %ne = icmp ne i64 %instr1, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %cond = trunc i64 %ne.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %instr2 = load i64, ptr %instr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @vela_tbaa_tag_f64(i64 %instr2), !dbg !5
  br label %merge, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !5
  ret i64 %ifval, !dbg !5
}

define i64 @tbaa_classify_type(i64 %0) !dbg !17 {
entry:
  %type_name = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %type_name, align 8, !dbg !5
  %type_name1 = load i64, ptr %type_name, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__tbaa_str_eq(i64 %type_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !5
  %cond = trunc i64 %call to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 1, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !18, !tbaa !6
  %call3 = call i64 @__tbaa_str_eq(i64 %type_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !18
  %cond4 = trunc i64 %call3 to i1, !dbg !18
  br i1 %cond4, label %then5, label %else6, !dbg !18

then5:                                            ; preds = %merge
  ret i64 1, !dbg !19

else6:                                            ; preds = %merge
  br label %merge7, !dbg !19

merge7:                                           ; preds = %else6
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !19, !tbaa !6
  %call9 = call i64 @is_ptr_type(i64 %type_name8), !dbg !19
  %cond10 = trunc i64 %call9 to i1, !dbg !19
  br i1 %cond10, label %then11, label %else12, !dbg !19

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !20

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !20

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !21
}

define i64 @tbaa_tag_load(i64 %0, i64 %1) !dbg !22 {
entry:
  %instr = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %instr, align 8, !dbg !21
  %type_name = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %type_name, align 8, !dbg !21
  %instr1 = load i64, ptr %instr, align 8, !dbg !21, !tbaa !6
  %eq = icmp eq i64 %instr1, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 0, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !27, !tbaa !6
  %call = call i64 @tbaa_classify_type(i64 %type_name2), !dbg !27
  %cat = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %cat, align 8, !dbg !27
    #dbg_declare(ptr %cat, !24, !DIExpression(), !28)
  %eq3 = icmp eq i64 %call, 1, !dbg !27
  %eq.i644 = zext i1 %eq3 to i64, !dbg !27
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !27
  br i1 %cond5, label %then6, label %else7, !dbg !27

then6:                                            ; preds = %merge
  %instr9 = load i64, ptr %instr, align 8, !dbg !27, !tbaa !6
  %call10 = call i64 @vela_tbaa_tag_f64(i64 %instr9), !dbg !27
  br label %merge8, !dbg !27

else7:                                            ; preds = %merge
  %eq11 = icmp eq i64 %call, 2, !dbg !27
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !27
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !27
  br i1 %cond13, label %then14, label %else15, !dbg !27

merge8:                                           ; preds = %merge16, %then6
  %ifval21 = phi i64 [ %call10, %then6 ], [ %ifval, %merge16 ], !dbg !27
  ret i64 %ifval21, !dbg !27

then14:                                           ; preds = %else7
  %instr17 = load i64, ptr %instr, align 8, !dbg !27, !tbaa !6
  %call18 = call i64 @vela_tbaa_tag_ptr(i64 %instr17), !dbg !27
  br label %merge16, !dbg !27

else15:                                           ; preds = %else7
  %instr19 = load i64, ptr %instr, align 8, !dbg !27, !tbaa !6
  %call20 = call i64 @vela_tbaa_tag_i64(i64 %instr19), !dbg !27
  br label %merge16, !dbg !27

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call18, %then14 ], [ %call20, %else15 ], !dbg !27
  br label %merge8, !dbg !27
}

define i64 @tbaa_tag_store(i64 %0, i64 %1) !dbg !29 {
entry:
  %instr = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %instr, align 8, !dbg !27
  %type_name = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %type_name, align 8, !dbg !27
  %instr1 = load i64, ptr %instr, align 8, !dbg !27, !tbaa !6
  %eq = icmp eq i64 %instr1, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i64 0, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !33, !tbaa !6
  %call = call i64 @tbaa_classify_type(i64 %type_name2), !dbg !33
  %cat = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %cat, align 8, !dbg !33
    #dbg_declare(ptr %cat, !31, !DIExpression(), !34)
  %eq3 = icmp eq i64 %call, 1, !dbg !33
  %eq.i644 = zext i1 %eq3 to i64, !dbg !33
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !33
  br i1 %cond5, label %then6, label %else7, !dbg !33

then6:                                            ; preds = %merge
  %instr9 = load i64, ptr %instr, align 8, !dbg !33, !tbaa !6
  %call10 = call i64 @vela_tbaa_tag_f64(i64 %instr9), !dbg !33
  br label %merge8, !dbg !33

else7:                                            ; preds = %merge
  %eq11 = icmp eq i64 %call, 2, !dbg !33
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !33
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !33
  br i1 %cond13, label %then14, label %else15, !dbg !33

merge8:                                           ; preds = %merge16, %then6
  %ifval21 = phi i64 [ %call10, %then6 ], [ %ifval, %merge16 ], !dbg !33
  ret i64 %ifval21, !dbg !33

then14:                                           ; preds = %else7
  %instr17 = load i64, ptr %instr, align 8, !dbg !33, !tbaa !6
  %call18 = call i64 @vela_tbaa_tag_ptr(i64 %instr17), !dbg !33
  br label %merge16, !dbg !33

else15:                                           ; preds = %else7
  %instr19 = load i64, ptr %instr, align 8, !dbg !33, !tbaa !6
  %call20 = call i64 @vela_tbaa_tag_i64(i64 %instr19), !dbg !33
  br label %merge16, !dbg !33

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call18, %then14 ], [ %call20, %else15 ], !dbg !33
  br label %merge8, !dbg !33
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/tbaa.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__tbaa_str_eq", linkageName: "__tbaa_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 37, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "tbaa_init", linkageName: "tbaa_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "tbaa_tag_load_i64", linkageName: "tbaa_tag_load_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "tbaa_tag_store_i64", linkageName: "tbaa_tag_store_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = distinct !DISubprogram(name: "tbaa_tag_load_ptr", linkageName: "tbaa_tag_load_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = distinct !DISubprogram(name: "tbaa_tag_store_ptr", linkageName: "tbaa_tag_store_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = distinct !DISubprogram(name: "tbaa_tag_load_f64", linkageName: "tbaa_tag_load_f64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = distinct !DISubprogram(name: "tbaa_tag_store_f64", linkageName: "tbaa_tag_store_f64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = distinct !DISubprogram(name: "tbaa_classify_type", linkageName: "tbaa_classify_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 82, column: 42, scope: !17)
!19 = !DILocation(line: 83, column: 42, scope: !17)
!20 = !DILocation(line: 84, column: 33, scope: !17)
!21 = !DILocation(line: 85, column: 5, scope: !17)
!22 = distinct !DISubprogram(name: "tbaa_tag_load", linkageName: "tbaa_tag_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "cat", scope: !22, file: !1, line: 91, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocation(line: 90, column: 21, scope: !22)
!27 = !DILocation(line: 91, column: 5, scope: !22)
!28 = !DILocation(line: 91, scope: !22)
!29 = distinct !DISubprogram(name: "tbaa_tag_store", linkageName: "tbaa_tag_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "cat", scope: !29, file: !1, line: 104, type: !25)
!32 = !DILocation(line: 103, column: 21, scope: !29)
!33 = !DILocation(line: 104, column: 5, scope: !29)
!34 = !DILocation(line: 104, scope: !29)
