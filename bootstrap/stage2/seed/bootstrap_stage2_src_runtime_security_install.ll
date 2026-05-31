; ModuleID = 'bootstrap/stage2/src/runtime/security/install.vl'
source_filename = "bootstrap/stage2/src/runtime/security/install.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @__vela_seccomp_install(i64, i64)

declare i64 @__vela_sigsys_install_handler()

declare i64 @__vela_sigsys_check_violation()

declare i64 @__vela_list_data_ptr(i64)

define i64 @install_seccomp_filter(i64 %0) !dbg !2 {
entry:
  %filter = alloca i64, align 8
  store i64 %0, ptr %filter, align 8
  %filter1 = load i64, ptr %filter, align 8, !dbg !10, !tbaa !11
  %call = call i64 @bpf_filter_pack(i64 %filter1), !dbg !10
  %packed = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %packed, align 8, !dbg !10
    #dbg_declare(ptr %packed, !6, !DIExpression(), !15)
  %call2 = call i64 @__vela_list_data_ptr(i64 %call), !dbg !16
  %data = alloca i64, align 8, !dbg !16
  store i64 %call2, ptr %data, align 8, !dbg !16
    #dbg_declare(ptr %data, !8, !DIExpression(), !17)
  %call3 = call i64 @List.len(i64 %call), !dbg !18
  %n = alloca i64, align 8, !dbg !18
  store i64 %call3, ptr %n, align 8, !dbg !18
    #dbg_declare(ptr %n, !9, !DIExpression(), !19)
  %call4 = call i64 @__vela_seccomp_install(i64 %call2, i64 %call3), !dbg !20
  ret i64 %call4, !dbg !20
}

declare i64 @bpf_filter_pack(i64)

declare i64 @List.len(i64)

define i64 @install_sigsys_handler() !dbg !21 {
entry:
  %call = call i64 @__vela_sigsys_install_handler(), !dbg !22
  ret i64 %call, !dbg !22
}

define i64 @last_seccomp_violation() !dbg !23 {
entry:
  %call = call i64 @__vela_sigsys_check_violation(), !dbg !24
  ret i64 %call, !dbg !24
}

define i64 @current_platform() !dbg !25 {
entry:
  ret i64 3, !dbg !26
}

define i64 @__vela_install_sandbox(i64 %0) !dbg !27 {
entry:
  %profile = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %profile, align 8, !dbg !26
  %profile1 = load i64, ptr %profile, align 8, !dbg !31, !tbaa !11
  %ref = load ptr, ptr %profile, align 8, !dbg !31, !tbaa !32
  %call = call i64 @current_platform(), !dbg !31
  %call2 = call i64 @bpf_encode_profile(ptr %ref, i64 %call), !dbg !31
  %filter = alloca i64, align 8, !dbg !31
  store i64 %call2, ptr %filter, align 8, !dbg !31
    #dbg_declare(ptr %filter, !29, !DIExpression(), !34)
  %call3 = call i64 @install_seccomp_filter(i64 %call2), !dbg !35
  %r = alloca i64, align 8, !dbg !35
  store i64 %call3, ptr %r, align 8, !dbg !35
    #dbg_declare(ptr %r, !30, !DIExpression(), !36)
  %call4 = call i64 @install_sigsys_handler(), !dbg !35
  ret i64 %call3, !dbg !37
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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 18, scope: !2)
!16 = !DILocation(line: 19, column: 5, scope: !2)
!17 = !DILocation(line: 19, scope: !2)
!18 = !DILocation(line: 20, column: 5, scope: !2)
!19 = !DILocation(line: 20, scope: !2)
!20 = !DILocation(line: 21, column: 5, scope: !2)
!21 = distinct !DISubprogram(name: "install_sigsys_handler", linkageName: "install_sigsys_handler", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 25, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "last_seccomp_violation", linkageName: "last_seccomp_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 29, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "current_platform", linkageName: "current_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 39, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "__vela_install_sandbox", linkageName: "__vela_install_sandbox", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30}
!29 = !DILocalVariable(name: "filter", scope: !27, file: !1, line: 54, type: !7)
!30 = !DILocalVariable(name: "r", scope: !27, file: !1, line: 55, type: !7)
!31 = !DILocation(line: 54, column: 5, scope: !27)
!32 = !{!33, !33, i64 0}
!33 = !{!"vela_ptr", !13, i64 0}
!34 = !DILocation(line: 54, scope: !27)
!35 = !DILocation(line: 55, column: 5, scope: !27)
!36 = !DILocation(line: 55, scope: !27)
!37 = !DILocation(line: 57, column: 5, scope: !27)
