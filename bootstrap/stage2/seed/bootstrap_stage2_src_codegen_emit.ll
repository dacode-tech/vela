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

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMTargetMachineEmitToFile(i64, i64, i64, i64, i64)

declare i64 @LLVMPrintModuleToString(i64)

declare i64 @LLVMPrintModuleToFile(i64, i64, i64)

declare i64 @LLVMDisposeMessage(i64)

declare i64 @LLVMVerifyModule(i64, i64, i64)

define i64 @FileEmitter.__field_get_tm(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %tm = load i64, ptr %f.ptr, align 8
  ret i64 %tm
}

define i64 @FileEmitter.__field_set_tm(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileEmitter.__field_get_verify_before_emit(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %verify_before_emit = load i64, ptr %f.ptr, align 8
  ret i64 %verify_before_emit
}

define i64 @FileEmitter.__field_set_verify_before_emit(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileEmitter.new(i64 %0) !dbg !2 {
entry:
  %tm = alloca i64, align 8
  store i64 %0, ptr %tm, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %tm1 = load i64, ptr %tm, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %tm1, ptr %field, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 1, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @FileEmitter.skip_verify(i64 %0) !dbg !10 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  store i64 0, ptr %field, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @FileEmitter.emit_object(i64 %0, i64 %1, i64 %2) !dbg !12 {
entry:
  %self = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %self, align 8, !dbg !11
  %module = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %module, align 8, !dbg !11
  %path = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %path, align 8, !dbg !11
  %self1 = load i64, ptr %self, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %verify_before_emit = load i64, ptr %field, align 8, !dbg !11
  %cond = trunc i64 %verify_before_emit to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !16, !tbaa !6
  %module3 = load i64, ptr %module, align 8, !dbg !16, !tbaa !6
  %call = call i64 @FileEmitter.verify(i64 %self2, i64 %module3), !dbg !16
  %vr = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %vr, align 8, !dbg !16
    #dbg_declare(ptr %vr, !14, !DIExpression(), !17)
  %ne = icmp ne i64 %call, 0, !dbg !16
  %ne.i64 = zext i1 %ne to i64, !dbg !16
  %cond4 = trunc i64 %ne.i64 to i1, !dbg !16
  br i1 %cond4, label %then5, label %else6, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !18
  %self8 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %module9 = load i64, ptr %module, align 8, !dbg !19, !tbaa !6
  %path10 = load i64, ptr %path, align 8, !dbg !19, !tbaa !6
  %call11 = call i64 @FileEmitter.emit_to_file(i64 %self8, i64 %module9, i64 %path10, i64 1), !dbg !19
  ret i64 %call11, !dbg !19

then5:                                            ; preds = %then
  ret i64 %call, !dbg !18

else6:                                            ; preds = %then
  br label %merge7, !dbg !18

merge7:                                           ; preds = %else6
  br label %merge, !dbg !18
}

define i64 @FileEmitter.verify(i64 %0, i64 %1) !dbg !20 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %module = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %module, align 8, !dbg !23
  %module1 = load i64, ptr %module, align 8, !dbg !25, !tbaa !6
  %call = call i64 @LLVMVerifyModule(i64 %module1, i64 2, i64 0), !dbg !25
  %result = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %result, align 8, !dbg !25
    #dbg_declare(ptr %result, !22, !DIExpression(), !26)
  %ne = icmp ne i64 %call, 0, !dbg !25
  %ne.i64 = zext i1 %ne to i64, !dbg !25
  %cond = trunc i64 %ne.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !25
  ret i64 1, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  ret i64 0, !dbg !28
}

define i64 @FileEmitter.emit_to_file(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !29 {
entry:
  %self = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %self, align 8, !dbg !28
  %module = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %module, align 8, !dbg !28
  %path = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %path, align 8, !dbg !28
  %codegen = alloca i64, align 8, !dbg !28
  store i64 %3, ptr %codegen, align 8, !dbg !28
  %self1 = load i64, ptr %self, align 8, !dbg !32, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !32
  %tm = load i64, ptr %field, align 8, !dbg !32
  %module2 = load i64, ptr %module, align 8, !dbg !32, !tbaa !6
  %path3 = load i64, ptr %path, align 8, !dbg !32, !tbaa !6
  %codegen4 = load i64, ptr %codegen, align 8, !dbg !32, !tbaa !6
  %call = call i64 @LLVMTargetMachineEmitToFile(i64 %tm, i64 %module2, i64 %path3, i64 %codegen4, i64 0), !dbg !32
  %result = alloca i64, align 8, !dbg !32
  store i64 %call, ptr %result, align 8, !dbg !32
    #dbg_declare(ptr %result, !31, !DIExpression(), !33)
  %ne = icmp ne i64 %call, 0, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %cond = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  %path5 = load i64, ptr %path, align 8, !dbg !32, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %path5), !dbg !32
  %call6 = call i64 @eprintln(i64 %concat), !dbg !32
  ret i64 1, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  ret i64 0, !dbg !35
}

define i64 @FileEmitter.emit_assembly(i64 %0, i64 %1, i64 %2) !dbg !36 {
entry:
  %self = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %self, align 8, !dbg !19
  %module = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %module, align 8, !dbg !19
  %path = alloca i64, align 8, !dbg !19
  store i64 %2, ptr %path, align 8, !dbg !19
  %self1 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %verify_before_emit = load i64, ptr %field, align 8, !dbg !19
  %cond = trunc i64 %verify_before_emit to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !39, !tbaa !6
  %module3 = load i64, ptr %module, align 8, !dbg !39, !tbaa !6
  %call = call i64 @FileEmitter.verify(i64 %self2, i64 %module3), !dbg !39
  %vr = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %vr, align 8, !dbg !39
    #dbg_declare(ptr %vr, !38, !DIExpression(), !40)
  %ne = icmp ne i64 %call, 0, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %cond4 = trunc i64 %ne.i64 to i1, !dbg !39
  br i1 %cond4, label %then5, label %else6, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !41
  %self8 = load i64, ptr %self, align 8, !dbg !42, !tbaa !6
  %module9 = load i64, ptr %module, align 8, !dbg !42, !tbaa !6
  %path10 = load i64, ptr %path, align 8, !dbg !42, !tbaa !6
  %call11 = call i64 @FileEmitter.emit_to_file(i64 %self8, i64 %module9, i64 %path10, i64 0), !dbg !42
  ret i64 %call11, !dbg !42

then5:                                            ; preds = %then
  ret i64 %call, !dbg !41

else6:                                            ; preds = %then
  br label %merge7, !dbg !41

merge7:                                           ; preds = %else6
  br label %merge, !dbg !41
}

define i64 @FileEmitter.emit_ir_file(i64 %0, i64 %1, i64 %2) !dbg !43 {
entry:
  %self = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %self, align 8, !dbg !42
  %module = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %module, align 8, !dbg !42
  %path = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %path, align 8, !dbg !42
  %module1 = load i64, ptr %module, align 8, !dbg !46, !tbaa !6
  %path2 = load i64, ptr %path, align 8, !dbg !46, !tbaa !6
  %call = call i64 @LLVMPrintModuleToFile(i64 %module1, i64 %path2, i64 0), !dbg !46
  %result = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %result, align 8, !dbg !46
    #dbg_declare(ptr %result, !45, !DIExpression(), !47)
  %ne = icmp ne i64 %call, 0, !dbg !46
  %ne.i64 = zext i1 %ne to i64, !dbg !46
  %cond = trunc i64 %ne.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  %path3 = load i64, ptr %path, align 8, !dbg !46, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %path3), !dbg !46
  %call4 = call i64 @eprintln(i64 %concat), !dbg !46
  ret i64 1, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  ret i64 0, !dbg !49
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @FileEmitter.emit_ir_string(i64 %0, i64 %1) !dbg !24 {
entry:
  %self = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %self, align 8, !dbg !49
  %module = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %module, align 8, !dbg !49
  %module1 = load i64, ptr %module, align 8, !dbg !23, !tbaa !6
  %call = call i64 @LLVMPrintModuleToString(i64 %module1), !dbg !23
  ret i64 %call, !dbg !23
}

define i64 @emit_object_file(i64 %0, i64 %1, i64 %2) !dbg !50 {
entry:
  %module = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %module, align 8, !dbg !35
  %tm = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %tm, align 8, !dbg !35
  %path = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %path, align 8, !dbg !35
  %tm1 = load i64, ptr %tm, align 8, !dbg !53, !tbaa !6
  %call = call i64 @FileEmitter.new(i64 %tm1), !dbg !53
  %emitter = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %emitter, align 8, !dbg !53
    #dbg_declare(ptr %emitter, !52, !DIExpression(), !54)
  %module2 = load i64, ptr %module, align 8, !dbg !55, !tbaa !6
  %path3 = load i64, ptr %path, align 8, !dbg !55, !tbaa !6
  %call4 = call i64 @FileEmitter.emit_object(i64 %call, i64 %module2, i64 %path3), !dbg !55
  ret i64 %call4, !dbg !55
}

define i64 @emit_assembly_file(i64 %0, i64 %1, i64 %2) !dbg !56 {
entry:
  %module = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %module, align 8, !dbg !55
  %tm = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %tm, align 8, !dbg !55
  %path = alloca i64, align 8, !dbg !55
  store i64 %2, ptr %path, align 8, !dbg !55
  %tm1 = load i64, ptr %tm, align 8, !dbg !59, !tbaa !6
  %call = call i64 @FileEmitter.new(i64 %tm1), !dbg !59
  %emitter = alloca i64, align 8, !dbg !59
  store i64 %call, ptr %emitter, align 8, !dbg !59
    #dbg_declare(ptr %emitter, !58, !DIExpression(), !60)
  %module2 = load i64, ptr %module, align 8, !dbg !61, !tbaa !6
  %path3 = load i64, ptr %path, align 8, !dbg !61, !tbaa !6
  %call4 = call i64 @FileEmitter.emit_assembly(i64 %call, i64 %module2, i64 %path3), !dbg !61
  ret i64 %call4, !dbg !61
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/emit.vl", directory: ".")
!2 = distinct !DISubprogram(name: "FileEmitter.new", linkageName: "FileEmitter.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 42, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "FileEmitter.skip_verify", linkageName: "FileEmitter.skip_verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 50, column: 33, scope: !10)
!12 = distinct !DISubprogram(name: "FileEmitter.emit_object", linkageName: "FileEmitter.emit_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "vr", scope: !12, file: !1, line: 57, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 57, column: 13, scope: !12)
!17 = !DILocation(line: 57, scope: !12)
!18 = !DILocation(line: 58, column: 26, scope: !12)
!19 = !DILocation(line: 60, column: 9, scope: !12)
!20 = distinct !DISubprogram(name: "FileEmitter.verify", linkageName: "FileEmitter.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "result", scope: !20, file: !1, line: 91, type: !15)
!23 = !DILocation(line: 86, column: 9, scope: !24)
!24 = distinct !DISubprogram(name: "FileEmitter.emit_ir_string", linkageName: "FileEmitter.emit_ir_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 91, column: 9, scope: !20)
!26 = !DILocation(line: 91, scope: !20)
!27 = !DILocation(line: 94, column: 13, scope: !20)
!28 = !DILocation(line: 96, column: 9, scope: !20)
!29 = distinct !DISubprogram(name: "FileEmitter.emit_to_file", linkageName: "FileEmitter.emit_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "result", scope: !29, file: !1, line: 101, type: !15)
!32 = !DILocation(line: 101, column: 9, scope: !29)
!33 = !DILocation(line: 101, scope: !29)
!34 = !DILocation(line: 104, column: 13, scope: !29)
!35 = !DILocation(line: 106, column: 9, scope: !29)
!36 = distinct !DISubprogram(name: "FileEmitter.emit_assembly", linkageName: "FileEmitter.emit_assembly", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38}
!38 = !DILocalVariable(name: "vr", scope: !36, file: !1, line: 67, type: !15)
!39 = !DILocation(line: 67, column: 13, scope: !36)
!40 = !DILocation(line: 67, scope: !36)
!41 = !DILocation(line: 68, column: 26, scope: !36)
!42 = !DILocation(line: 70, column: 9, scope: !36)
!43 = distinct !DISubprogram(name: "FileEmitter.emit_ir_file", linkageName: "FileEmitter.emit_ir_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "result", scope: !43, file: !1, line: 76, type: !15)
!46 = !DILocation(line: 76, column: 9, scope: !43)
!47 = !DILocation(line: 76, scope: !43)
!48 = !DILocation(line: 79, column: 13, scope: !43)
!49 = !DILocation(line: 81, column: 9, scope: !43)
!50 = distinct !DISubprogram(name: "emit_object_file", linkageName: "emit_object_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "emitter", scope: !50, file: !1, line: 116, type: !15)
!53 = !DILocation(line: 116, column: 5, scope: !50)
!54 = !DILocation(line: 116, scope: !50)
!55 = !DILocation(line: 117, column: 5, scope: !50)
!56 = distinct !DISubprogram(name: "emit_assembly_file", linkageName: "emit_assembly_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58}
!58 = !DILocalVariable(name: "emitter", scope: !56, file: !1, line: 122, type: !15)
!59 = !DILocation(line: 122, column: 5, scope: !56)
!60 = !DILocation(line: 122, scope: !56)
!61 = !DILocation(line: 123, column: 5, scope: !56)
