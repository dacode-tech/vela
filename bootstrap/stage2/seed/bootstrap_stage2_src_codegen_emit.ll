; ModuleID = 'bootstrap/stage2/src/codegen/emit.vl'
source_filename = "bootstrap/stage2/src/codegen/emit.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@OUTPUT_ASSEMBLY = constant i64 0
@OUTPUT_OBJECT = constant i64 1
@VERIFY_ABORT = constant i64 0
@VERIFY_PRINT = constant i64 1
@VERIFY_RETURN = constant i64 2
@.vstr = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"emit: failed to write IR to \00" }>
@.vstr.1 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"emit: module verification failed\00" }>
@.vstr.2 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"emit: target machine emit failed for \00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMTargetMachineEmitToFile(i64, i64, ptr, i64, i64)

declare i64 @LLVMPrintModuleToString(i64)

declare i64 @LLVMPrintModuleToFile(i64, ptr, i64)

declare void @LLVMDisposeMessage(i64)

declare i64 @LLVMVerifyModule(i64, i64, i64)

define i64 @FileEmitter.__field_get_tm(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %tm = load i64, ptr %f.ptr, align 8
  ret i64 %tm
}

define i64 @FileEmitter.__field_set_tm(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileEmitter.__field_get_verify_before_emit(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %verify_before_emit = load i64, ptr %f.ptr, align 8
  ret i64 %verify_before_emit
}

define i64 @FileEmitter.__field_set_verify_before_emit(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @FileEmitter.new(i64 %0) !dbg !2 {
entry:
  %tm = alloca i64, align 8
  store i64 %0, ptr %tm, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %tm1 = load i64, ptr %tm, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %tm1, ptr %field, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 1, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define void @FileEmitter.skip_verify(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !7
  store i64 0, ptr %field, align 8, !dbg !7
  ret void, !dbg !7
}

define i64 @FileEmitter.emit_object(ptr %0, i64 %1, ptr %2) !dbg !8 {
entry:
  %self = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %self, align 8, !dbg !7
  %module = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %module, align 8, !dbg !7
  %path = alloca ptr, align 8, !dbg !7
  store ptr %2, ptr %path, align 8, !dbg !7
  %self1 = load ptr, ptr %self, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !7
  %verify_before_emit = load i64, ptr %field, align 8, !dbg !7
  %cond = trunc i64 %verify_before_emit to i1, !dbg !7
  br i1 %cond, label %then, label %else, !dbg !7

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !12
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !12
  %module4 = load i64, ptr %module, align 8, !dbg !12
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !12
  %call = call i64 @FileEmitter.verify(ptr %a.ptr, i64 %module4), !dbg !12
  %vr = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %vr, align 8, !dbg !12
    #dbg_declare(ptr %vr, !10, !DIExpression(), !13)
  %ne = icmp ne i64 %call, 0, !dbg !12
  %ne.i64 = zext i1 %ne to i64, !dbg !12
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !12
  br i1 %cond5, label %then6, label %else7, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else, %merge8
  %ifval = phi i64 [ 0, %merge8 ], [ 0, %else ], !dbg !14
  %self9 = load ptr, ptr %self, align 8, !dbg !15
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !15
  %module11 = load i64, ptr %module, align 8, !dbg !15
  %path12 = load ptr, ptr %path, align 8, !dbg !15
  %v.i6413 = ptrtoint ptr %path12 to i64, !dbg !15
  %a.ptr14 = inttoptr i64 %v.i6410 to ptr, !dbg !15
  %a.ptr15 = inttoptr i64 %v.i6413 to ptr, !dbg !15
  %call16 = call i64 @FileEmitter.emit_to_file(ptr %a.ptr14, i64 %module11, ptr %a.ptr15, i64 1), !dbg !15
  ret i64 %call16, !dbg !15

then6:                                            ; preds = %then
  ret i64 %call, !dbg !14

else7:                                            ; preds = %then
  br label %merge8, !dbg !14

merge8:                                           ; preds = %else7
  br label %merge, !dbg !14
}

define i64 @FileEmitter.verify(ptr %0, i64 %1) !dbg !16 {
entry:
  %self = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %self, align 8, !dbg !19
  %module = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %module, align 8, !dbg !19
  %module1 = load i64, ptr %module, align 8, !dbg !21
  %call = call i64 @LLVMVerifyModule(i64 %module1, i64 2, i64 0), !dbg !21
  %result = alloca i64, align 8, !dbg !21
  store i64 %call, ptr %result, align 8, !dbg !21
    #dbg_declare(ptr %result, !18, !DIExpression(), !22)
  %ne = icmp ne i64 %call, 0, !dbg !21
  %ne.i64 = zext i1 %ne to i64, !dbg !21
  %cond = trunc i64 %ne.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !21
  ret i64 1, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  ret i64 0, !dbg !24
}

define i64 @FileEmitter.emit_to_file(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !25 {
entry:
  %self = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %self, align 8, !dbg !24
  %module = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %module, align 8, !dbg !24
  %path = alloca ptr, align 8, !dbg !24
  store ptr %2, ptr %path, align 8, !dbg !24
  %codegen = alloca i64, align 8, !dbg !24
  store i64 %3, ptr %codegen, align 8, !dbg !24
  %self1 = load ptr, ptr %self, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %tm = load i64, ptr %field, align 8, !dbg !28
  %module2 = load i64, ptr %module, align 8, !dbg !28
  %path3 = load ptr, ptr %path, align 8, !dbg !28
  %v.i644 = ptrtoint ptr %path3 to i64, !dbg !28
  %codegen5 = load i64, ptr %codegen, align 8, !dbg !28
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !28
  %call = call i64 @LLVMTargetMachineEmitToFile(i64 %tm, i64 %module2, ptr %a.ptr, i64 %codegen5, i64 0), !dbg !28
  %result = alloca i64, align 8, !dbg !28
  store i64 %call, ptr %result, align 8, !dbg !28
    #dbg_declare(ptr %result, !27, !DIExpression(), !29)
  %ne = icmp ne i64 %call, 0, !dbg !28
  %ne.i64 = zext i1 %ne to i64, !dbg !28
  %cond = trunc i64 %ne.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  %path6 = load ptr, ptr %path, align 8, !dbg !28
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %path6), !dbg !28
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !28
  %a.ptr7 = inttoptr i64 %concat.i64 to ptr, !dbg !28
  call void @eprintln(ptr %a.ptr7), !dbg !28
  ret i64 1, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  ret i64 0, !dbg !31
}

define i64 @FileEmitter.emit_assembly(ptr %0, i64 %1, ptr %2) !dbg !32 {
entry:
  %self = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %self, align 8, !dbg !15
  %module = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %module, align 8, !dbg !15
  %path = alloca ptr, align 8, !dbg !15
  store ptr %2, ptr %path, align 8, !dbg !15
  %self1 = load ptr, ptr %self, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %verify_before_emit = load i64, ptr %field, align 8, !dbg !15
  %cond = trunc i64 %verify_before_emit to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !35
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !35
  %module4 = load i64, ptr %module, align 8, !dbg !35
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !35
  %call = call i64 @FileEmitter.verify(ptr %a.ptr, i64 %module4), !dbg !35
  %vr = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %vr, align 8, !dbg !35
    #dbg_declare(ptr %vr, !34, !DIExpression(), !36)
  %ne = icmp ne i64 %call, 0, !dbg !35
  %ne.i64 = zext i1 %ne to i64, !dbg !35
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !35
  br i1 %cond5, label %then6, label %else7, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %merge8
  %ifval = phi i64 [ 0, %merge8 ], [ 0, %else ], !dbg !37
  %self9 = load ptr, ptr %self, align 8, !dbg !38
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !38
  %module11 = load i64, ptr %module, align 8, !dbg !38
  %path12 = load ptr, ptr %path, align 8, !dbg !38
  %v.i6413 = ptrtoint ptr %path12 to i64, !dbg !38
  %a.ptr14 = inttoptr i64 %v.i6410 to ptr, !dbg !38
  %a.ptr15 = inttoptr i64 %v.i6413 to ptr, !dbg !38
  %call16 = call i64 @FileEmitter.emit_to_file(ptr %a.ptr14, i64 %module11, ptr %a.ptr15, i64 0), !dbg !38
  ret i64 %call16, !dbg !38

then6:                                            ; preds = %then
  ret i64 %call, !dbg !37

else7:                                            ; preds = %then
  br label %merge8, !dbg !37

merge8:                                           ; preds = %else7
  br label %merge, !dbg !37
}

define i64 @FileEmitter.emit_ir_file(ptr %0, i64 %1, ptr %2) !dbg !39 {
entry:
  %self = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %self, align 8, !dbg !38
  %module = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %module, align 8, !dbg !38
  %path = alloca ptr, align 8, !dbg !38
  store ptr %2, ptr %path, align 8, !dbg !38
  %module1 = load i64, ptr %module, align 8, !dbg !42
  %path2 = load ptr, ptr %path, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %path2 to i64, !dbg !42
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %call = call i64 @LLVMPrintModuleToFile(i64 %module1, ptr %a.ptr, i64 0), !dbg !42
  %result = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %result, align 8, !dbg !42
    #dbg_declare(ptr %result, !41, !DIExpression(), !43)
  %ne = icmp ne i64 %call, 0, !dbg !42
  %ne.i64 = zext i1 %ne to i64, !dbg !42
  %cond = trunc i64 %ne.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  %path3 = load ptr, ptr %path, align 8, !dbg !42
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %path3), !dbg !42
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !42
  %a.ptr4 = inttoptr i64 %concat.i64 to ptr, !dbg !42
  call void @eprintln(ptr %a.ptr4), !dbg !42
  ret i64 1, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  ret i64 0, !dbg !45
}

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @FileEmitter.emit_ir_string(ptr %0, i64 %1) !dbg !20 {
entry:
  %self = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %self, align 8, !dbg !45
  %module = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %module, align 8, !dbg !45
  %module1 = load i64, ptr %module, align 8, !dbg !19
  %call = call i64 @LLVMPrintModuleToString(i64 %module1), !dbg !19
  ret i64 %call, !dbg !19
}

define i64 @emit_object_file(i64 %0, i64 %1, ptr %2) !dbg !46 {
entry:
  %module = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %module, align 8, !dbg !31
  %tm = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %tm, align 8, !dbg !31
  %path = alloca ptr, align 8, !dbg !31
  store ptr %2, ptr %path, align 8, !dbg !31
  %tm1 = load i64, ptr %tm, align 8, !dbg !49
  %call = call ptr @FileEmitter.new(i64 %tm1), !dbg !49
  %r.i64 = ptrtoint ptr %call to i64, !dbg !49
  %emitter = alloca i64, align 8, !dbg !49
  store i64 %r.i64, ptr %emitter, align 8, !dbg !49
    #dbg_declare(ptr %emitter, !48, !DIExpression(), !50)
  %module2 = load i64, ptr %module, align 8, !dbg !51
  %path3 = load ptr, ptr %path, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %path3 to i64, !dbg !51
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !51
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !51
  %call5 = call i64 @FileEmitter.emit_object(ptr %a.ptr, i64 %module2, ptr %a.ptr4), !dbg !51
  ret i64 %call5, !dbg !51
}

define i64 @emit_assembly_file(i64 %0, i64 %1, ptr %2) !dbg !52 {
entry:
  %module = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %module, align 8, !dbg !51
  %tm = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %tm, align 8, !dbg !51
  %path = alloca ptr, align 8, !dbg !51
  store ptr %2, ptr %path, align 8, !dbg !51
  %tm1 = load i64, ptr %tm, align 8, !dbg !55
  %call = call ptr @FileEmitter.new(i64 %tm1), !dbg !55
  %r.i64 = ptrtoint ptr %call to i64, !dbg !55
  %emitter = alloca i64, align 8, !dbg !55
  store i64 %r.i64, ptr %emitter, align 8, !dbg !55
    #dbg_declare(ptr %emitter, !54, !DIExpression(), !56)
  %module2 = load i64, ptr %module, align 8, !dbg !57
  %path3 = load ptr, ptr %path, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %path3 to i64, !dbg !57
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !57
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !57
  %call5 = call i64 @FileEmitter.emit_assembly(ptr %a.ptr, i64 %module2, ptr %a.ptr4), !dbg !57
  ret i64 %call5, !dbg !57
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/emit.vl", directory: ".")
!2 = distinct !DISubprogram(name: "FileEmitter.new", linkageName: "FileEmitter.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 42, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "FileEmitter.skip_verify", linkageName: "FileEmitter.skip_verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 50, column: 33, scope: !6)
!8 = distinct !DISubprogram(name: "FileEmitter.emit_object", linkageName: "FileEmitter.emit_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !9)
!9 = !{!10}
!10 = !DILocalVariable(name: "vr", scope: !8, file: !1, line: 57, type: !11)
!11 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!12 = !DILocation(line: 57, column: 13, scope: !8)
!13 = !DILocation(line: 57, scope: !8)
!14 = !DILocation(line: 58, column: 26, scope: !8)
!15 = !DILocation(line: 60, column: 9, scope: !8)
!16 = distinct !DISubprogram(name: "FileEmitter.verify", linkageName: "FileEmitter.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "result", scope: !16, file: !1, line: 91, type: !11)
!19 = !DILocation(line: 86, column: 9, scope: !20)
!20 = distinct !DISubprogram(name: "FileEmitter.emit_ir_string", linkageName: "FileEmitter.emit_ir_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 91, column: 9, scope: !16)
!22 = !DILocation(line: 91, scope: !16)
!23 = !DILocation(line: 94, column: 13, scope: !16)
!24 = !DILocation(line: 96, column: 9, scope: !16)
!25 = distinct !DISubprogram(name: "FileEmitter.emit_to_file", linkageName: "FileEmitter.emit_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "result", scope: !25, file: !1, line: 101, type: !11)
!28 = !DILocation(line: 101, column: 9, scope: !25)
!29 = !DILocation(line: 101, scope: !25)
!30 = !DILocation(line: 104, column: 13, scope: !25)
!31 = !DILocation(line: 106, column: 9, scope: !25)
!32 = distinct !DISubprogram(name: "FileEmitter.emit_assembly", linkageName: "FileEmitter.emit_assembly", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34}
!34 = !DILocalVariable(name: "vr", scope: !32, file: !1, line: 67, type: !11)
!35 = !DILocation(line: 67, column: 13, scope: !32)
!36 = !DILocation(line: 67, scope: !32)
!37 = !DILocation(line: 68, column: 26, scope: !32)
!38 = !DILocation(line: 70, column: 9, scope: !32)
!39 = distinct !DISubprogram(name: "FileEmitter.emit_ir_file", linkageName: "FileEmitter.emit_ir_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "result", scope: !39, file: !1, line: 76, type: !11)
!42 = !DILocation(line: 76, column: 9, scope: !39)
!43 = !DILocation(line: 76, scope: !39)
!44 = !DILocation(line: 79, column: 13, scope: !39)
!45 = !DILocation(line: 81, column: 9, scope: !39)
!46 = distinct !DISubprogram(name: "emit_object_file", linkageName: "emit_object_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "emitter", scope: !46, file: !1, line: 116, type: !11)
!49 = !DILocation(line: 116, column: 5, scope: !46)
!50 = !DILocation(line: 116, scope: !46)
!51 = !DILocation(line: 117, column: 5, scope: !46)
!52 = distinct !DISubprogram(name: "emit_assembly_file", linkageName: "emit_assembly_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54}
!54 = !DILocalVariable(name: "emitter", scope: !52, file: !1, line: 122, type: !11)
!55 = !DILocation(line: 122, column: 5, scope: !52)
!56 = !DILocation(line: 122, scope: !52)
!57 = !DILocation(line: 123, column: 5, scope: !52)
