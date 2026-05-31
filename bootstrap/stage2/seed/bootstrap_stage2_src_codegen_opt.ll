; ModuleID = 'bootstrap/stage2/src/codegen/opt.vl'
source_filename = "bootstrap/stage2/src/codegen/opt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@OPT_NONE = constant i64 0
@OPT_LESS = constant i64 1
@OPT_DEFAULT = constant i64 2
@OPT_AGGRESSIVE = constant i64 3
@OPT_SIZE = constant i64 4
@OPT_MIN_SIZE = constant i64 5
@.vstr = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"opt: pass pipeline error (pass pipeline failed)\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"verify\00" }>
@.vstr.2 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"default<O0>\00" }>
@.vstr.3 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"default<O1>\00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"default<O2>\00" }>
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"default<O3>\00" }>
@.vstr.6 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"default<Os>\00" }>
@.vstr.7 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"default<Oz>\00" }>
@.vstr.8 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"default<O0>\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMCreatePassBuilderOptions()

declare i64 @LLVMPassBuilderOptionsSetVerifyEach(i64, i64)

declare i64 @LLVMPassBuilderOptionsSetDebugLogging(i64, i64)

declare i64 @LLVMDisposePassBuilderOptions(i64)

declare i64 @LLVMRunPasses(i64, i64, i64, i64)

declare i64 @LLVMGetErrorMessage(i64)

declare i64 @LLVMDisposeErrorMessage(i64)

define i64 @OptPipeline.__field_get_tm(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %tm = load i64, ptr %f.ptr, align 8
  ret i64 %tm
}

define i64 @OptPipeline.__field_set_tm(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @OptPipeline.__field_get_verify_each(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %verify_each = load i64, ptr %f.ptr, align 8
  ret i64 %verify_each
}

define i64 @OptPipeline.__field_set_verify_each(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @OptPipeline.__field_get_debug_log(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %debug_log = load i64, ptr %f.ptr, align 8
  ret i64 %debug_log
}

define i64 @OptPipeline.__field_set_debug_log(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @OptPipeline.new(i64 %0) !dbg !2 {
entry:
  %tm = alloca i64, align 8
  store i64 %0, ptr %tm, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %tm1 = load i64, ptr %tm, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %tm1, ptr %field, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @OptPipeline.with_verify(i64 %0) !dbg !10 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  store i64 1, ptr %field, align 8, !dbg !11
  ret i64 1, !dbg !11
}

define i64 @OptPipeline.with_debug(i64 %0) !dbg !12 {
entry:
  %self = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %self, align 8, !dbg !11
  %self1 = load i64, ptr %self, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  store i64 1, ptr %field, align 8, !dbg !13
  ret i64 1, !dbg !13
}

define i64 @OptPipeline.run(i64 %0, i64 %1, i64 %2) !dbg !14 {
entry:
  %self = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %self, align 8, !dbg !13
  %module = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %module, align 8, !dbg !13
  %level = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %level, align 8, !dbg !13
  %level1 = load i64, ptr %level, align 8, !dbg !18, !tbaa !6
  %call = call i64 @opt_level_to_passes(i64 %level1), !dbg !18
  %passes = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %passes, align 8, !dbg !18
    #dbg_declare(ptr %passes, !16, !DIExpression(), !19)
  %self2 = load i64, ptr %self, align 8, !dbg !20, !tbaa !6
  %module3 = load i64, ptr %module, align 8, !dbg !20, !tbaa !6
  %call4 = call i64 @OptPipeline.run_custom(i64 %self2, i64 %module3, i64 %call), !dbg !20
  ret i64 %call4, !dbg !20
}

define internal i64 @opt_level_to_passes(i64 %0) !dbg !21 {
entry:
  %level = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %level, align 8, !dbg !22
  %level1 = load i64, ptr %level, align 8, !dbg !22, !tbaa !6
  %eq = icmp eq i64 %level1, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !24, !tbaa !6
  %eq3 = icmp eq i64 %level2, 1, !dbg !24
  %eq.i644 = zext i1 %eq3 to i64, !dbg !24
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !24
  br i1 %cond5, label %then6, label %else7, !dbg !24

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !25

else7:                                            ; preds = %merge
  br label %merge8, !dbg !25

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !25, !tbaa !6
  %eq10 = icmp eq i64 %level9, 2, !dbg !25
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !25
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !25
  br i1 %cond12, label %then13, label %else14, !dbg !25

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !26

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !26

merge15:                                          ; preds = %else14
  %level16 = load i64, ptr %level, align 8, !dbg !26, !tbaa !6
  %eq17 = icmp eq i64 %level16, 3, !dbg !26
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !26
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !26
  br i1 %cond19, label %then20, label %else21, !dbg !26

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !27

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !27

merge22:                                          ; preds = %else21
  %level23 = load i64, ptr %level, align 8, !dbg !27, !tbaa !6
  %eq24 = icmp eq i64 %level23, 4, !dbg !27
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !27
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !27
  br i1 %cond26, label %then27, label %else28, !dbg !27

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !28

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !28

merge29:                                          ; preds = %else28
  %level30 = load i64, ptr %level, align 8, !dbg !28, !tbaa !6
  %eq31 = icmp eq i64 %level30, 5, !dbg !28
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !28
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !28
  br i1 %cond33, label %then34, label %else35, !dbg !28

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !29

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !29

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !30
}

define i64 @OptPipeline.run_custom(i64 %0, i64 %1, i64 %2) !dbg !31 {
entry:
  %self = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %self, align 8, !dbg !20
  %module = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %module, align 8, !dbg !20
  %passes = alloca i64, align 8, !dbg !20
  store i64 %2, ptr %passes, align 8, !dbg !20
  %call = call i64 @LLVMCreatePassBuilderOptions(), !dbg !36
  %opts = alloca i64, align 8, !dbg !36
  store i64 %call, ptr %opts, align 8, !dbg !36
    #dbg_declare(ptr %opts, !33, !DIExpression(), !37)
  %self1 = load i64, ptr %self, align 8, !dbg !36, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !36
  %verify_each = load i64, ptr %field, align 8, !dbg !36
  %cond = trunc i64 %verify_each to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  %call2 = call i64 @LLVMPassBuilderOptionsSetVerifyEach(i64 %call, i64 1), !dbg !36
  br label %merge, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !36
  %self3 = load i64, ptr %self, align 8, !dbg !36, !tbaa !6
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !36
  %debug_log = load i64, ptr %field5, align 8, !dbg !36
  %cond6 = trunc i64 %debug_log to i1, !dbg !36
  br i1 %cond6, label %then7, label %else8, !dbg !36

then7:                                            ; preds = %merge
  %call10 = call i64 @LLVMPassBuilderOptionsSetDebugLogging(i64 %call, i64 1), !dbg !36
  br label %merge9, !dbg !36

else8:                                            ; preds = %merge
  br label %merge9, !dbg !36

merge9:                                           ; preds = %else8, %then7
  %ifval11 = phi i64 [ %call10, %then7 ], [ 0, %else8 ], !dbg !36
  %module12 = load i64, ptr %module, align 8, !dbg !38, !tbaa !6
  %passes13 = load i64, ptr %passes, align 8, !dbg !38, !tbaa !6
  %self14 = load i64, ptr %self, align 8, !dbg !38, !tbaa !6
  %s.ptr15 = inttoptr i64 %self14 to ptr, !dbg !38
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !38
  %tm = load i64, ptr %field16, align 8, !dbg !38
  %call17 = call i64 @LLVMRunPasses(i64 %module12, i64 %passes13, i64 %tm, i64 %call), !dbg !38
  %err = alloca i64, align 8, !dbg !38
  store i64 %call17, ptr %err, align 8, !dbg !38
    #dbg_declare(ptr %err, !34, !DIExpression(), !39)
  %call18 = call i64 @LLVMDisposePassBuilderOptions(i64 %call), !dbg !38
  %ne = icmp ne i64 %call17, 0, !dbg !38
  %ne.i64 = zext i1 %ne to i64, !dbg !38
  %cond19 = trunc i64 %ne.i64 to i1, !dbg !38
  br i1 %cond19, label %then20, label %else21, !dbg !38

then20:                                           ; preds = %merge9
  %call23 = call i64 @LLVMGetErrorMessage(i64 %call17), !dbg !40
  %msg = alloca i64, align 8, !dbg !40
  store i64 %call23, ptr %msg, align 8, !dbg !40
    #dbg_declare(ptr %msg, !35, !DIExpression(), !41)
  %ne24 = icmp ne i64 %call23, 0, !dbg !40
  %ne.i6425 = zext i1 %ne24 to i64, !dbg !40
  %cond26 = trunc i64 %ne.i6425 to i1, !dbg !40
  br i1 %cond26, label %then27, label %else28, !dbg !40

else21:                                           ; preds = %merge9
  br label %merge22, !dbg !42

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !43

then27:                                           ; preds = %then20
  %call30 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !40
  %call31 = call i64 @LLVMDisposeErrorMessage(i64 %call23), !dbg !40
  br label %merge29, !dbg !40

else28:                                           ; preds = %then20
  br label %merge29, !dbg !40

merge29:                                          ; preds = %else28, %then27
  %ifval32 = phi i64 [ %call31, %then27 ], [ 0, %else28 ], !dbg !40
  ret i64 1, !dbg !42
}

define i64 @OptPipeline.verify_only(i64 %0, i64 %1) !dbg !23 {
entry:
  %self = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %self, align 8, !dbg !43
  %module = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %module, align 8, !dbg !43
  %self1 = load i64, ptr %self, align 8, !dbg !22, !tbaa !6
  %module2 = load i64, ptr %module, align 8, !dbg !22, !tbaa !6
  %call = call i64 @OptPipeline.run_custom(i64 %self1, i64 %module2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !22
  ret i64 %call, !dbg !22
}

define i64 @optimize_module(i64 %0, i64 %1, i64 %2) !dbg !44 {
entry:
  %module = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %module, align 8, !dbg !30
  %tm = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %tm, align 8, !dbg !30
  %level = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %level, align 8, !dbg !30
  %tm1 = load i64, ptr %tm, align 8, !dbg !47, !tbaa !6
  %call = call i64 @OptPipeline.new(i64 %tm1), !dbg !47
  %pipeline = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %pipeline, align 8, !dbg !47
    #dbg_declare(ptr %pipeline, !46, !DIExpression(), !48)
  %module2 = load i64, ptr %module, align 8, !dbg !49, !tbaa !6
  %level3 = load i64, ptr %level, align 8, !dbg !49, !tbaa !6
  %call4 = call i64 @OptPipeline.run(i64 %call, i64 %module2, i64 %level3), !dbg !49
  ret i64 %call4, !dbg !49
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/opt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "OptPipeline.new", linkageName: "OptPipeline.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "OptPipeline.with_verify", linkageName: "OptPipeline.with_verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 52, column: 26, scope: !10)
!12 = distinct !DISubprogram(name: "OptPipeline.with_debug", linkageName: "OptPipeline.with_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 57, column: 24, scope: !12)
!14 = distinct !DISubprogram(name: "OptPipeline.run", linkageName: "OptPipeline.run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "passes", scope: !14, file: !1, line: 63, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocation(line: 63, column: 9, scope: !14)
!19 = !DILocation(line: 63, scope: !14)
!20 = !DILocation(line: 64, column: 9, scope: !14)
!21 = distinct !DISubprogram(name: "opt_level_to_passes", linkageName: "opt_level_to_passes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 96, column: 9, scope: !23)
!23 = distinct !DISubprogram(name: "OptPipeline.verify_only", linkageName: "OptPipeline.verify_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 106, column: 28, scope: !21)
!25 = !DILocation(line: 107, column: 28, scope: !21)
!26 = !DILocation(line: 108, column: 31, scope: !21)
!27 = !DILocation(line: 109, column: 34, scope: !21)
!28 = !DILocation(line: 110, column: 28, scope: !21)
!29 = !DILocation(line: 111, column: 32, scope: !21)
!30 = !DILocation(line: 112, column: 5, scope: !21)
!31 = distinct !DISubprogram(name: "OptPipeline.run_custom", linkageName: "OptPipeline.run_custom", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34, !35}
!33 = !DILocalVariable(name: "opts", scope: !31, file: !1, line: 71, type: !17)
!34 = !DILocalVariable(name: "err", scope: !31, file: !1, line: 80, type: !17)
!35 = !DILocalVariable(name: "msg", scope: !31, file: !1, line: 84, type: !17)
!36 = !DILocation(line: 71, column: 9, scope: !31)
!37 = !DILocation(line: 71, scope: !31)
!38 = !DILocation(line: 80, column: 9, scope: !31)
!39 = !DILocation(line: 80, scope: !31)
!40 = !DILocation(line: 84, column: 13, scope: !31)
!41 = !DILocation(line: 84, scope: !31)
!42 = !DILocation(line: 89, column: 13, scope: !31)
!43 = !DILocation(line: 91, column: 9, scope: !31)
!44 = distinct !DISubprogram(name: "optimize_module", linkageName: "optimize_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "pipeline", scope: !44, file: !1, line: 121, type: !17)
!47 = !DILocation(line: 121, column: 5, scope: !44)
!48 = !DILocation(line: 121, scope: !44)
!49 = !DILocation(line: 122, column: 5, scope: !44)
