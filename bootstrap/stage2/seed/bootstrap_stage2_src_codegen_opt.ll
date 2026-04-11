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

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMCreatePassBuilderOptions()

declare void @LLVMPassBuilderOptionsSetVerifyEach(i64, i64)

declare void @LLVMPassBuilderOptionsSetDebugLogging(i64, i64)

declare void @LLVMDisposePassBuilderOptions(i64)

declare i64 @LLVMRunPasses(i64, ptr, i64, i64)

declare i64 @LLVMGetErrorMessage(i64)

declare void @LLVMDisposeErrorMessage(i64)

define i64 @OptPipeline.__field_get_tm(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %tm = load i64, ptr %f.ptr, align 8
  ret i64 %tm
}

define i64 @OptPipeline.__field_set_tm(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @OptPipeline.__field_get_verify_each(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %verify_each = load i64, ptr %f.ptr, align 8
  ret i64 %verify_each
}

define i64 @OptPipeline.__field_set_verify_each(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @OptPipeline.__field_get_debug_log(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %debug_log = load i64, ptr %f.ptr, align 8
  ret i64 %debug_log
}

define i64 @OptPipeline.__field_set_debug_log(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @OptPipeline.new(i64 %0) !dbg !2 {
entry:
  %tm = alloca i64, align 8
  store i64 %0, ptr %tm, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %tm1 = load i64, ptr %tm, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %tm1, ptr %field, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define void @OptPipeline.with_verify(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !7
  store i64 1, ptr %field, align 8, !dbg !7
  ret void, !dbg !7
}

define void @OptPipeline.with_debug(ptr %0) !dbg !8 {
entry:
  %self = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %self, align 8, !dbg !7
  %self1 = load ptr, ptr %self, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !9
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !9
  store i64 1, ptr %field, align 8, !dbg !9
  ret void, !dbg !9
}

define i64 @OptPipeline.run(ptr %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %self = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %self, align 8, !dbg !9
  %module = alloca i64, align 8, !dbg !9
  store i64 %1, ptr %module, align 8, !dbg !9
  %level = alloca i64, align 8, !dbg !9
  store i64 %2, ptr %level, align 8, !dbg !9
  %level1 = load i64, ptr %level, align 8, !dbg !14
  %call = call ptr @opt_level_to_passes(i64 %level1), !dbg !14
  %r.i64 = ptrtoint ptr %call to i64, !dbg !14
  %passes = alloca i64, align 8, !dbg !14
  store i64 %r.i64, ptr %passes, align 8, !dbg !14
    #dbg_declare(ptr %passes, !12, !DIExpression(), !15)
  %self2 = load ptr, ptr %self, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !16
  %module3 = load i64, ptr %module, align 8, !dbg !16
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !16
  %a.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !16
  %call5 = call i64 @OptPipeline.run_custom(ptr %a.ptr, i64 %module3, ptr %a.ptr4), !dbg !16
  ret i64 %call5, !dbg !16
}

define internal ptr @opt_level_to_passes(i64 %0) !dbg !17 {
entry:
  %level = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %level, align 8, !dbg !18
  %level1 = load i64, ptr %level, align 8, !dbg !18
  %eq = icmp eq i64 %level1, 0, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !20
  %eq3 = icmp eq i64 %level2, 1, !dbg !20
  %eq.i644 = zext i1 %eq3 to i64, !dbg !20
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !20
  br i1 %cond5, label %then6, label %else7, !dbg !20

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !21

else7:                                            ; preds = %merge
  br label %merge8, !dbg !21

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !21
  %eq10 = icmp eq i64 %level9, 2, !dbg !21
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !21
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !21
  br i1 %cond12, label %then13, label %else14, !dbg !21

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !22

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !22

merge15:                                          ; preds = %else14
  %level16 = load i64, ptr %level, align 8, !dbg !22
  %eq17 = icmp eq i64 %level16, 3, !dbg !22
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !22
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !22
  br i1 %cond19, label %then20, label %else21, !dbg !22

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !23

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !23

merge22:                                          ; preds = %else21
  %level23 = load i64, ptr %level, align 8, !dbg !23
  %eq24 = icmp eq i64 %level23, 4, !dbg !23
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !23
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !23
  br i1 %cond26, label %then27, label %else28, !dbg !23

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !24

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !24

merge29:                                          ; preds = %else28
  %level30 = load i64, ptr %level, align 8, !dbg !24
  %eq31 = icmp eq i64 %level30, 5, !dbg !24
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !24
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !24
  br i1 %cond33, label %then34, label %else35, !dbg !24

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !25

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !25

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !26
}

define i64 @OptPipeline.run_custom(ptr %0, i64 %1, ptr %2) !dbg !27 {
entry:
  %self = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %self, align 8, !dbg !16
  %module = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %module, align 8, !dbg !16
  %passes = alloca ptr, align 8, !dbg !16
  store ptr %2, ptr %passes, align 8, !dbg !16
  %call = call i64 @LLVMCreatePassBuilderOptions(), !dbg !32
  %opts = alloca i64, align 8, !dbg !32
  store i64 %call, ptr %opts, align 8, !dbg !32
    #dbg_declare(ptr %opts, !29, !DIExpression(), !33)
  %self1 = load ptr, ptr %self, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !32
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !32
  %verify_each = load i64, ptr %field, align 8, !dbg !32
  %cond = trunc i64 %verify_each to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  call void @LLVMPassBuilderOptionsSetVerifyEach(i64 %call, i64 1), !dbg !32
  br label %merge, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !32
  %self2 = load ptr, ptr %self, align 8, !dbg !32
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !32
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !32
  %debug_log = load i64, ptr %field5, align 8, !dbg !32
  %cond6 = trunc i64 %debug_log to i1, !dbg !32
  br i1 %cond6, label %then7, label %else8, !dbg !32

then7:                                            ; preds = %merge
  call void @LLVMPassBuilderOptionsSetDebugLogging(i64 %call, i64 1), !dbg !32
  br label %merge9, !dbg !32

else8:                                            ; preds = %merge
  br label %merge9, !dbg !32

merge9:                                           ; preds = %else8, %then7
  %ifval10 = phi i64 [ 0, %then7 ], [ 0, %else8 ], !dbg !32
  %module11 = load i64, ptr %module, align 8, !dbg !34
  %passes12 = load ptr, ptr %passes, align 8, !dbg !34
  %v.i6413 = ptrtoint ptr %passes12 to i64, !dbg !34
  %self14 = load ptr, ptr %self, align 8, !dbg !34
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !34
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !34
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !34
  %tm = load i64, ptr %field17, align 8, !dbg !34
  %a.ptr = inttoptr i64 %v.i6413 to ptr, !dbg !34
  %call18 = call i64 @LLVMRunPasses(i64 %module11, ptr %a.ptr, i64 %tm, i64 %call), !dbg !34
  %err = alloca i64, align 8, !dbg !34
  store i64 %call18, ptr %err, align 8, !dbg !34
    #dbg_declare(ptr %err, !30, !DIExpression(), !35)
  call void @LLVMDisposePassBuilderOptions(i64 %call), !dbg !34
  %ne = icmp ne i64 %call18, 0, !dbg !34
  %ne.i64 = zext i1 %ne to i64, !dbg !34
  %cond19 = trunc i64 %ne.i64 to i1, !dbg !34
  br i1 %cond19, label %then20, label %else21, !dbg !34

then20:                                           ; preds = %merge9
  %call23 = call i64 @LLVMGetErrorMessage(i64 %call18), !dbg !36
  %msg = alloca i64, align 8, !dbg !36
  store i64 %call23, ptr %msg, align 8, !dbg !36
    #dbg_declare(ptr %msg, !31, !DIExpression(), !37)
  %ne24 = icmp ne i64 %call23, 0, !dbg !36
  %ne.i6425 = zext i1 %ne24 to i64, !dbg !36
  %cond26 = trunc i64 %ne.i6425 to i1, !dbg !36
  br i1 %cond26, label %then27, label %else28, !dbg !36

else21:                                           ; preds = %merge9
  br label %merge22, !dbg !38

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !39

then27:                                           ; preds = %then20
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !36
  call void @LLVMDisposeErrorMessage(i64 %call23), !dbg !36
  br label %merge29, !dbg !36

else28:                                           ; preds = %then20
  br label %merge29, !dbg !36

merge29:                                          ; preds = %else28, %then27
  %ifval30 = phi i64 [ 0, %then27 ], [ 0, %else28 ], !dbg !36
  ret i64 1, !dbg !38
}

define i64 @OptPipeline.verify_only(ptr %0, i64 %1) !dbg !19 {
entry:
  %self = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %self, align 8, !dbg !39
  %module = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %module, align 8, !dbg !39
  %self1 = load ptr, ptr %self, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !18
  %module2 = load i64, ptr %module, align 8, !dbg !18
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %call = call i64 @OptPipeline.run_custom(ptr %a.ptr, i64 %module2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !18
  ret i64 %call, !dbg !18
}

define i64 @optimize_module(i64 %0, i64 %1, i64 %2) !dbg !40 {
entry:
  %module = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %module, align 8, !dbg !26
  %tm = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %tm, align 8, !dbg !26
  %level = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %level, align 8, !dbg !26
  %tm1 = load i64, ptr %tm, align 8, !dbg !43
  %call = call ptr @OptPipeline.new(i64 %tm1), !dbg !43
  %r.i64 = ptrtoint ptr %call to i64, !dbg !43
  %pipeline = alloca i64, align 8, !dbg !43
  store i64 %r.i64, ptr %pipeline, align 8, !dbg !43
    #dbg_declare(ptr %pipeline, !42, !DIExpression(), !44)
  %module2 = load i64, ptr %module, align 8, !dbg !45
  %level3 = load i64, ptr %level, align 8, !dbg !45
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !45
  %call4 = call i64 @OptPipeline.run(ptr %a.ptr, i64 %module2, i64 %level3), !dbg !45
  ret i64 %call4, !dbg !45
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/opt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "OptPipeline.new", linkageName: "OptPipeline.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "OptPipeline.with_verify", linkageName: "OptPipeline.with_verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 52, column: 26, scope: !6)
!8 = distinct !DISubprogram(name: "OptPipeline.with_debug", linkageName: "OptPipeline.with_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 57, column: 24, scope: !8)
!10 = distinct !DISubprogram(name: "OptPipeline.run", linkageName: "OptPipeline.run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "passes", scope: !10, file: !1, line: 63, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 63, column: 9, scope: !10)
!15 = !DILocation(line: 63, scope: !10)
!16 = !DILocation(line: 64, column: 9, scope: !10)
!17 = distinct !DISubprogram(name: "opt_level_to_passes", linkageName: "opt_level_to_passes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 96, column: 9, scope: !19)
!19 = distinct !DISubprogram(name: "OptPipeline.verify_only", linkageName: "OptPipeline.verify_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 106, column: 28, scope: !17)
!21 = !DILocation(line: 107, column: 28, scope: !17)
!22 = !DILocation(line: 108, column: 31, scope: !17)
!23 = !DILocation(line: 109, column: 34, scope: !17)
!24 = !DILocation(line: 110, column: 28, scope: !17)
!25 = !DILocation(line: 111, column: 32, scope: !17)
!26 = !DILocation(line: 112, column: 5, scope: !17)
!27 = distinct !DISubprogram(name: "OptPipeline.run_custom", linkageName: "OptPipeline.run_custom", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30, !31}
!29 = !DILocalVariable(name: "opts", scope: !27, file: !1, line: 71, type: !13)
!30 = !DILocalVariable(name: "err", scope: !27, file: !1, line: 80, type: !13)
!31 = !DILocalVariable(name: "msg", scope: !27, file: !1, line: 84, type: !13)
!32 = !DILocation(line: 71, column: 9, scope: !27)
!33 = !DILocation(line: 71, scope: !27)
!34 = !DILocation(line: 80, column: 9, scope: !27)
!35 = !DILocation(line: 80, scope: !27)
!36 = !DILocation(line: 84, column: 13, scope: !27)
!37 = !DILocation(line: 84, scope: !27)
!38 = !DILocation(line: 89, column: 13, scope: !27)
!39 = !DILocation(line: 91, column: 9, scope: !27)
!40 = distinct !DISubprogram(name: "optimize_module", linkageName: "optimize_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "pipeline", scope: !40, file: !1, line: 121, type: !13)
!43 = !DILocation(line: 121, column: 5, scope: !40)
!44 = !DILocation(line: 121, scope: !40)
!45 = !DILocation(line: 122, column: 5, scope: !40)
