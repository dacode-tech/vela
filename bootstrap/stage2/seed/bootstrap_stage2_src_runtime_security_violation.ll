; ModuleID = 'bootstrap/stage2/src/runtime/security/violation.vl'
source_filename = "bootstrap/stage2/src/runtime/security/violation.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define i64 @SandboxViolation.__field_get_syscall_nr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %syscall_nr = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_nr
}

define i64 @SandboxViolation.__field_set_syscall_nr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxViolation.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @SandboxViolation.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @sandbox_violation_none() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 -1, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field1, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define i1 @sandbox_violation_is_some(ptr %0) !dbg !6 {
entry:
  %v = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %v, align 8, !dbg !5
  %v1 = load ptr, ptr %v, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  %syscall_nr = load i64, ptr %field, align 8, !dbg !7
  %ne = icmp ne i64 %syscall_nr, -1, !dbg !7
  %ne.i64 = zext i1 %ne to i64, !dbg !7
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !7
  ret i1 %r.i1, !dbg !7
}

define ptr @take_sandbox_violation() !dbg !8 {
entry:
  %call = call i64 @__vela_sigsys_check_violation(), !dbg !12
  %syscall_nr = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %syscall_nr, align 8, !dbg !12
    #dbg_declare(ptr %syscall_nr, !10, !DIExpression(), !13)
  %eq = icmp eq i64 %call, -1, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  %call1 = call ptr @sandbox_violation_none(), !dbg !14
  %r.nat = ptrtoint ptr %call1 to i64, !dbg !14
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !14
  ret ptr %ret.ptr, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %call, ptr %field, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  %ret.ptr3 = inttoptr i64 %struct.i64 to ptr, !dbg !15
  ret ptr %ret.ptr3, !dbg !15
}

declare i64 @__vela_sigsys_check_violation()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/violation.vl", directory: ".")
!2 = distinct !DISubprogram(name: "sandbox_violation_none", linkageName: "sandbox_violation_none", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 15, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "sandbox_violation_is_some", linkageName: "sandbox_violation_is_some", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 22, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "take_sandbox_violation", linkageName: "take_sandbox_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !9)
!9 = !{!10}
!10 = !DILocalVariable(name: "syscall_nr", scope: !8, file: !1, line: 31, type: !11)
!11 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!12 = !DILocation(line: 31, column: 5, scope: !8)
!13 = !DILocation(line: 31, scope: !8)
!14 = !DILocation(line: 33, column: 9, scope: !8)
!15 = !DILocation(line: 35, column: 5, scope: !8)
