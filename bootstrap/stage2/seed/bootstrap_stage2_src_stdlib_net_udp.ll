; ModuleID = 'bootstrap/stage2/src/stdlib/net_udp.vl'
source_filename = "bootstrap/stage2/src/stdlib/net_udp.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @print(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @net_udp_bind(i64, i64)

declare i64 @net_udp_sendto(i64, i64, i64, i64, i64)

declare i64 @net_udp_recvfrom(i64, i64, i64)

declare i64 @net_close(i64)

declare i64 @net_get_port(i64)

declare i64 @net_inaddr_any()

declare i64 @net_inaddr_loopback()

declare i64 @udp_store_byte_at(i64, i64)

declare i64 @udp_ptr_to_string(i64)

define i64 @udp_scat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @udp_bind(i64 %0, i64 %1) !dbg !10 {
entry:
  %ip = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ip, align 8, !dbg !5
  %port = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %port, align 8, !dbg !5
  %ip1 = load i64, ptr %ip, align 8, !dbg !11, !tbaa !6
  %port2 = load i64, ptr %port, align 8, !dbg !11, !tbaa !6
  %call = call i64 @net_udp_bind(i64 %ip1, i64 %port2), !dbg !11
  ret i64 %call, !dbg !11
}

define i64 @udp_bind_any(i64 %0) !dbg !12 {
entry:
  %port = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %port, align 8, !dbg !11
  %call = call i64 @net_inaddr_any(), !dbg !13
  %port1 = load i64, ptr %port, align 8, !dbg !13, !tbaa !6
  %call2 = call i64 @net_udp_bind(i64 %call, i64 %port1), !dbg !13
  ret i64 %call2, !dbg !13
}

define i64 @udp_bind_loopback(i64 %0) !dbg !14 {
entry:
  %port = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %port, align 8, !dbg !13
  %call = call i64 @net_inaddr_loopback(), !dbg !15
  %port1 = load i64, ptr %port, align 8, !dbg !15, !tbaa !6
  %call2 = call i64 @net_udp_bind(i64 %call, i64 %port1), !dbg !15
  ret i64 %call2, !dbg !15
}

define i64 @udp_get_port(i64 %0) !dbg !16 {
entry:
  %fd = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %fd, align 8, !dbg !15
  %fd1 = load i64, ptr %fd, align 8, !dbg !17, !tbaa !6
  %call = call i64 @net_get_port(i64 %fd1), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @udp_send_str(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !18 {
entry:
  %fd = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %fd, align 8, !dbg !17
  %msg = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %msg, align 8, !dbg !17
  %ip = alloca i64, align 8, !dbg !17
  store i64 %2, ptr %ip, align 8, !dbg !17
  %port = alloca i64, align 8, !dbg !17
  store i64 %3, ptr %port, align 8, !dbg !17
  %msg1 = load i64, ptr %msg, align 8, !dbg !22, !tbaa !6
  %call = call i64 @len(i64 %msg1), !dbg !22
  %len = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %len, align 8, !dbg !22
    #dbg_declare(ptr %len, !20, !DIExpression(), !23)
  %eq = icmp eq i64 %call, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 0, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %fd2 = load i64, ptr %fd, align 8, !dbg !25, !tbaa !6
  %msg3 = load i64, ptr %msg, align 8, !dbg !25, !tbaa !6
  %ip4 = load i64, ptr %ip, align 8, !dbg !25, !tbaa !6
  %port5 = load i64, ptr %port, align 8, !dbg !25, !tbaa !6
  %call6 = call i64 @net_udp_sendto(i64 %fd2, i64 %msg3, i64 %call, i64 %ip4, i64 %port5), !dbg !25
  ret i64 %call6, !dbg !25
}

declare i64 @len(i64)

define i64 @udp_recv_str(i64 %0, i64 %1) !dbg !26 {
entry:
  %fd = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %fd, align 8, !dbg !25
  %max_len = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %max_len, align 8, !dbg !25
  %max_len1 = load i64, ptr %max_len, align 8, !dbg !25, !tbaa !6
  %le = icmp sle i64 %max_len1, 0, !dbg !25
  %le.i64 = zext i1 %le to i64, !dbg !25
  %cond = trunc i64 %le.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %max_len2 = load i64, ptr %max_len, align 8, !dbg !31, !tbaa !6
  %add = add i64 %max_len2, 1, !dbg !31
  %call = call i64 @__vela_page_alloc(i64 %add), !dbg !31
  %buf = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %buf, align 8, !dbg !31
    #dbg_declare(ptr %buf, !28, !DIExpression(), !32)
  %eq = icmp eq i64 %call, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond3, label %then4, label %else5, !dbg !31

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !33

else5:                                            ; preds = %merge
  br label %merge6, !dbg !33

merge6:                                           ; preds = %else5
  %fd7 = load i64, ptr %fd, align 8, !dbg !34, !tbaa !6
  %max_len8 = load i64, ptr %max_len, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @net_udp_recvfrom(i64 %fd7, i64 %call, i64 %max_len8), !dbg !34
  %n = alloca i64, align 8, !dbg !34
  store i64 %call9, ptr %n, align 8, !dbg !34
    #dbg_declare(ptr %n, !29, !DIExpression(), !35)
  %le10 = icmp sle i64 %call9, 0, !dbg !34
  %le.i6411 = zext i1 %le10 to i64, !dbg !34
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !34
  br i1 %cond12, label %then13, label %else14, !dbg !34

then13:                                           ; preds = %merge6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !36

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !36

merge15:                                          ; preds = %else14
  %add16 = add i64 %call, %call9, !dbg !36
  %call17 = call i64 @udp_store_byte_at(i64 %add16, i64 0), !dbg !36
  %call18 = call i64 @udp_ptr_to_string(i64 %call), !dbg !37
  ret i64 %call18, !dbg !37
}

define i64 @udp_close(i64 %0) !dbg !38 {
entry:
  %fd = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %fd, align 8, !dbg !37
  %fd1 = load i64, ptr %fd, align 8, !dbg !39, !tbaa !6
  %call = call i64 @net_close(i64 %fd1), !dbg !39
  ret i64 %call, !dbg !39
}

define i64 @udp_recv_once(i64 %0) !dbg !40 {
entry:
  %fd = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %fd, align 8, !dbg !39
  %call = call i64 @__vela_page_alloc(i64 4096), !dbg !44
  %buf = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %buf, align 8, !dbg !44
    #dbg_declare(ptr %buf, !42, !DIExpression(), !45)
  %eq = icmp eq i64 %call, 0, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret i64 -1, !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %fd1 = load i64, ptr %fd, align 8, !dbg !47, !tbaa !6
  %call2 = call i64 @net_udp_recvfrom(i64 %fd1, i64 %call, i64 4095), !dbg !47
  %n = alloca i64, align 8, !dbg !47
  store i64 %call2, ptr %n, align 8, !dbg !47
    #dbg_declare(ptr %n, !43, !DIExpression(), !48)
  %le = icmp sle i64 %call2, 0, !dbg !47
  %le.i64 = zext i1 %le to i64, !dbg !47
  %cond3 = trunc i64 %le.i64 to i1, !dbg !47
  br i1 %cond3, label %then4, label %else5, !dbg !47

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !49

else5:                                            ; preds = %merge
  br label %merge6, !dbg !49

merge6:                                           ; preds = %else5
  ret i64 %call2, !dbg !50
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/net_udp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "udp_scat", linkageName: "udp_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 25, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "udp_bind", linkageName: "udp_bind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 33, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "udp_bind_any", linkageName: "udp_bind_any", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 38, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "udp_bind_loopback", linkageName: "udp_bind_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 43, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "udp_get_port", linkageName: "udp_get_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 48, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "udp_send_str", linkageName: "udp_send_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "len", scope: !18, file: !1, line: 55, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocation(line: 55, column: 5, scope: !18)
!23 = !DILocation(line: 55, scope: !18)
!24 = !DILocation(line: 56, column: 19, scope: !18)
!25 = !DILocation(line: 58, column: 5, scope: !18)
!26 = distinct !DISubprogram(name: "udp_recv_str", linkageName: "udp_recv_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29}
!28 = !DILocalVariable(name: "buf", scope: !26, file: !1, line: 64, type: !21)
!29 = !DILocalVariable(name: "n", scope: !26, file: !1, line: 66, type: !21)
!30 = !DILocation(line: 63, column: 23, scope: !26)
!31 = !DILocation(line: 64, column: 5, scope: !26)
!32 = !DILocation(line: 64, scope: !26)
!33 = !DILocation(line: 65, column: 19, scope: !26)
!34 = !DILocation(line: 66, column: 5, scope: !26)
!35 = !DILocation(line: 66, scope: !26)
!36 = !DILocation(line: 67, column: 17, scope: !26)
!37 = !DILocation(line: 70, column: 5, scope: !26)
!38 = distinct !DISubprogram(name: "udp_close", linkageName: "udp_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 75, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "udp_recv_once", linkageName: "udp_recv_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43}
!42 = !DILocalVariable(name: "buf", scope: !40, file: !1, line: 83, type: !21)
!43 = !DILocalVariable(name: "n", scope: !40, file: !1, line: 85, type: !21)
!44 = !DILocation(line: 83, column: 5, scope: !40)
!45 = !DILocation(line: 83, scope: !40)
!46 = !DILocation(line: 84, column: 19, scope: !40)
!47 = !DILocation(line: 85, column: 5, scope: !40)
!48 = !DILocation(line: 85, scope: !40)
!49 = !DILocation(line: 86, column: 17, scope: !40)
!50 = !DILocation(line: 91, column: 5, scope: !40)
