; ModuleID = 'bootstrap/stage2/src/runtime/security/install.vl'
source_filename = "bootstrap/stage2/src/runtime/security/install.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

declare i32 @__vela_seccomp_install(i64, i64)

declare i32 @__vela_sigsys_install_handler()

declare i64 @__vela_sigsys_check_violation()

declare i64 @__vela_list_data_ptr(i64)

define i32 @install_seccomp_filter(ptr %0) !dbg !2 {
entry:
  %filter = alloca ptr, align 8
  store ptr %0, ptr %filter, align 8
  %filter1 = load i64, ptr %filter, align 8, !dbg !10
  %call = call i64 @bpf_filter_pack(i64 %filter1), !dbg !10
  %packed = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %packed, align 8, !dbg !10
    #dbg_declare(ptr %packed, !6, !DIExpression(), !11)
  %call2 = call i64 @__vela_list_data_ptr(i64 %call), !dbg !12
  %data = alloca i64, align 8, !dbg !12
  store i64 %call2, ptr %data, align 8, !dbg !12
    #dbg_declare(ptr %data, !8, !DIExpression(), !13)
  %call3 = call i64 @List.len(i64 %call), !dbg !14
  %n = alloca i64, align 8, !dbg !14
  store i64 %call3, ptr %n, align 8, !dbg !14
    #dbg_declare(ptr %n, !9, !DIExpression(), !15)
  %call4 = call i32 @__vela_seccomp_install(i64 %call2, i64 %call3), !dbg !16
  %p.nat = sext i32 %call4 to i64, !dbg !16
  %r.i32 = trunc i64 %p.nat to i32, !dbg !16
  ret i32 %r.i32, !dbg !16
}

declare i64 @bpf_filter_pack(i64)

declare i64 @List.len(i64)

define i32 @install_sigsys_handler() !dbg !17 {
entry:
  %call = call i32 @__vela_sigsys_install_handler(), !dbg !18
  %p.nat = sext i32 %call to i64, !dbg !18
  %r.i32 = trunc i64 %p.nat to i32, !dbg !18
  ret i32 %r.i32, !dbg !18
}

define i64 @last_seccomp_violation() !dbg !19 {
entry:
  %call = call i64 @__vela_sigsys_check_violation(), !dbg !20
  ret i64 %call, !dbg !20
}

define i64 @current_platform() !dbg !21 {
entry:
  %etag = call i64 @PlatformSyscalls.Generic(), !dbg !22
  ret i64 %etag, !dbg !22
}

declare i64 @PlatformSyscalls.Generic()

define i32 @__vela_install_sandbox(i64 %0) !dbg !23 {
entry:
  %profile = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %profile, align 8, !dbg !22
  %profile1 = load i64, ptr %profile, align 8, !dbg !27
  %call = call i64 @current_platform(), !dbg !27
  %call2 = call i64 @bpf_encode_profile(i64 %profile1, i64 %call), !dbg !27
  %filter = alloca i64, align 8, !dbg !27
  store i64 %call2, ptr %filter, align 8, !dbg !27
    #dbg_declare(ptr %filter, !25, !DIExpression(), !28)
  %a.ptr = inttoptr i64 %call2 to ptr, !dbg !29
  %call3 = call i32 @install_seccomp_filter(ptr %a.ptr), !dbg !29
  %p.nat = sext i32 %call3 to i64, !dbg !29
  %r = alloca i64, align 8, !dbg !29
  store i64 %p.nat, ptr %r, align 8, !dbg !29
    #dbg_declare(ptr %r, !26, !DIExpression(), !30)
  %call4 = call i32 @install_sigsys_handler(), !dbg !29
  %p.nat5 = sext i32 %call4 to i64, !dbg !29
  %r.i32 = trunc i64 %p.nat to i32, !dbg !31
  ret i32 %r.i32, !dbg !31
}

declare i64 @bpf_encode_profile(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/install.vl", directory: ".")
!2 = distinct !DISubprogram(name: "install_seccomp_filter", linkageName: "install_seccomp_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "packed", scope: !2, file: !1, line: 18, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "data", scope: !2, file: !1, line: 19, type: !7)
!9 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 20, type: !7)
!10 = !DILocation(line: 18, column: 5, scope: !2)
!11 = !DILocation(line: 18, scope: !2)
!12 = !DILocation(line: 19, column: 5, scope: !2)
!13 = !DILocation(line: 19, scope: !2)
!14 = !DILocation(line: 20, column: 5, scope: !2)
!15 = !DILocation(line: 20, scope: !2)
!16 = !DILocation(line: 21, column: 5, scope: !2)
!17 = distinct !DISubprogram(name: "install_sigsys_handler", linkageName: "install_sigsys_handler", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 25, column: 5, scope: !17)
!19 = distinct !DISubprogram(name: "last_seccomp_violation", linkageName: "last_seccomp_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 29, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "current_platform", linkageName: "current_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 39, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "__vela_install_sandbox", linkageName: "__vela_install_sandbox", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26}
!25 = !DILocalVariable(name: "filter", scope: !23, file: !1, line: 54, type: !7)
!26 = !DILocalVariable(name: "r", scope: !23, file: !1, line: 55, type: !7)
!27 = !DILocation(line: 54, column: 5, scope: !23)
!28 = !DILocation(line: 54, scope: !23)
!29 = !DILocation(line: 55, column: 5, scope: !23)
!30 = !DILocation(line: 55, scope: !23)
!31 = !DILocation(line: 57, column: 5, scope: !23)
