; ModuleID = 'bootstrap/stage2/src/stdlib/net_tcp.vl'
source_filename = "bootstrap/stage2/src/stdlib/net_tcp.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @print(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @net_tcp_listen(i64, i64, i64)

declare i64 @net_tcp_accept(i64)

declare i64 @net_tcp_connect(i64, i64)

declare i64 @net_send(i64, i64, i64)

declare i64 @net_recv(i64, i64, i64)

declare i64 @net_close(i64)

declare i64 @net_shutdown(i64, i64)

declare i64 @net_get_port(i64)

declare i64 @net_sleep_ms(i64)

declare i64 @net_inaddr_any()

declare i64 @net_inaddr_loopback()

define i64 @tcp_scat(i64 %0, i64 %1) !dbg !2 {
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

define i64 @tcp_listen(i64 %0, i64 %1) !dbg !10 {
entry:
  %ip = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ip, align 8, !dbg !5
  %port = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %port, align 8, !dbg !5
  %ip1 = load i64, ptr %ip, align 8, !dbg !11, !tbaa !6
  %port2 = load i64, ptr %port, align 8, !dbg !11, !tbaa !6
  %call = call i64 @net_tcp_listen(i64 %ip1, i64 %port2, i64 16), !dbg !11
  ret i64 %call, !dbg !11
}

define i64 @tcp_listen_any(i64 %0) !dbg !12 {
entry:
  %port = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %port, align 8, !dbg !11
  %call = call i64 @net_inaddr_any(), !dbg !13
  %port1 = load i64, ptr %port, align 8, !dbg !13, !tbaa !6
  %call2 = call i64 @net_tcp_listen(i64 %call, i64 %port1, i64 16), !dbg !13
  ret i64 %call2, !dbg !13
}

define i64 @tcp_listen_loopback(i64 %0) !dbg !14 {
entry:
  %port = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %port, align 8, !dbg !13
  %call = call i64 @net_inaddr_loopback(), !dbg !15
  %port1 = load i64, ptr %port, align 8, !dbg !15, !tbaa !6
  %call2 = call i64 @net_tcp_listen(i64 %call, i64 %port1, i64 16), !dbg !15
  ret i64 %call2, !dbg !15
}

define i64 @tcp_accept(i64 %0) !dbg !16 {
entry:
  %server_fd = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %server_fd, align 8, !dbg !15
  %server_fd1 = load i64, ptr %server_fd, align 8, !dbg !17, !tbaa !6
  %call = call i64 @net_tcp_accept(i64 %server_fd1), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @tcp_get_port(i64 %0) !dbg !18 {
entry:
  %fd = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %fd, align 8, !dbg !17
  %fd1 = load i64, ptr %fd, align 8, !dbg !19, !tbaa !6
  %call = call i64 @net_get_port(i64 %fd1), !dbg !19
  ret i64 %call, !dbg !19
}

define i64 @tcp_connect(i64 %0, i64 %1) !dbg !20 {
entry:
  %ip = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %ip, align 8, !dbg !19
  %port = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %port, align 8, !dbg !19
  %ip1 = load i64, ptr %ip, align 8, !dbg !21, !tbaa !6
  %port2 = load i64, ptr %port, align 8, !dbg !21, !tbaa !6
  %call = call i64 @net_tcp_connect(i64 %ip1, i64 %port2), !dbg !21
  ret i64 %call, !dbg !21
}

define i64 @tcp_connect_loopback(i64 %0) !dbg !22 {
entry:
  %port = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %port, align 8, !dbg !21
  %call = call i64 @net_inaddr_loopback(), !dbg !23
  %port1 = load i64, ptr %port, align 8, !dbg !23, !tbaa !6
  %call2 = call i64 @net_tcp_connect(i64 %call, i64 %port1), !dbg !23
  ret i64 %call2, !dbg !23
}

define i64 @tcp_send_str(i64 %0, i64 %1) !dbg !24 {
entry:
  %fd = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %fd, align 8, !dbg !23
  %msg = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %msg, align 8, !dbg !23
  %msg1 = load i64, ptr %msg, align 8, !dbg !28, !tbaa !6
  %call = call i64 @len(i64 %msg1), !dbg !28
  %len = alloca i64, align 8, !dbg !28
  store i64 %call, ptr %len, align 8, !dbg !28
    #dbg_declare(ptr %len, !26, !DIExpression(), !29)
  %eq = icmp eq i64 %call, 0, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  %cond = trunc i64 %eq.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i64 0, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %fd2 = load i64, ptr %fd, align 8, !dbg !31, !tbaa !6
  %msg3 = load i64, ptr %msg, align 8, !dbg !31, !tbaa !6
  %call4 = call i64 @net_send(i64 %fd2, i64 %msg3, i64 %call), !dbg !31
  ret i64 %call4, !dbg !31
}

declare i64 @len(i64)

define i64 @tcp_recv_str(i64 %0, i64 %1) !dbg !32 {
entry:
  %fd = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %fd, align 8, !dbg !31
  %max_len = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %max_len, align 8, !dbg !31
  %max_len1 = load i64, ptr %max_len, align 8, !dbg !31, !tbaa !6
  %le = icmp sle i64 %max_len1, 0, !dbg !31
  %le.i64 = zext i1 %le to i64, !dbg !31
  %cond = trunc i64 %le.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %max_len2 = load i64, ptr %max_len, align 8, !dbg !37, !tbaa !6
  %add = add i64 %max_len2, 1, !dbg !37
  %call = call i64 @__vela_page_alloc(i64 %add), !dbg !37
  %buf = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %buf, align 8, !dbg !37
    #dbg_declare(ptr %buf, !34, !DIExpression(), !38)
  %eq = icmp eq i64 %call, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond3, label %then4, label %else5, !dbg !37

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !39

else5:                                            ; preds = %merge
  br label %merge6, !dbg !39

merge6:                                           ; preds = %else5
  %fd7 = load i64, ptr %fd, align 8, !dbg !40, !tbaa !6
  %max_len8 = load i64, ptr %max_len, align 8, !dbg !40, !tbaa !6
  %call9 = call i64 @net_recv(i64 %fd7, i64 %call, i64 %max_len8), !dbg !40
  %n = alloca i64, align 8, !dbg !40
  store i64 %call9, ptr %n, align 8, !dbg !40
    #dbg_declare(ptr %n, !35, !DIExpression(), !41)
  %le10 = icmp sle i64 %call9, 0, !dbg !40
  %le.i6411 = zext i1 %le10 to i64, !dbg !40
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !40
  br i1 %cond12, label %then13, label %else14, !dbg !40

then13:                                           ; preds = %merge6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !42

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !42

merge15:                                          ; preds = %else14
  %add16 = add i64 %call, %call9, !dbg !42
  %call17 = call i64 @tcp_store_byte_at(i64 %add16, i64 0), !dbg !42
  %call18 = call i64 @tcp_ptr_to_string(i64 %call), !dbg !43
  ret i64 %call18, !dbg !43
}

declare i64 @tcp_store_byte_at(i64, i64)

declare i64 @tcp_ptr_to_string(i64)

define i64 @tcp_close(i64 %0) !dbg !44 {
entry:
  %fd = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %fd, align 8, !dbg !43
  %fd1 = load i64, ptr %fd, align 8, !dbg !43, !tbaa !6
  %call = call i64 @net_shutdown(i64 %fd1, i64 1), !dbg !43
  %fd2 = load i64, ptr %fd, align 8, !dbg !45, !tbaa !6
  %call3 = call i64 @net_close(i64 %fd2), !dbg !45
  ret i64 %call3, !dbg !45
}

define i64 @tcp_close_now(i64 %0) !dbg !46 {
entry:
  %fd = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %fd, align 8, !dbg !45
  %fd1 = load i64, ptr %fd, align 8, !dbg !47, !tbaa !6
  %call = call i64 @net_close(i64 %fd1), !dbg !47
  ret i64 %call, !dbg !47
}

define i64 @tcp_echo_once(i64 %0) !dbg !48 {
entry:
  %server_fd = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %server_fd, align 8, !dbg !47
  %server_fd1 = load i64, ptr %server_fd, align 8, !dbg !53, !tbaa !6
  %call = call i64 @tcp_accept(i64 %server_fd1), !dbg !53
  %client = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %client, align 8, !dbg !53
    #dbg_declare(ptr %client, !50, !DIExpression(), !54)
  %lt = icmp slt i64 %call, 0, !dbg !53
  %lt.i64 = zext i1 %lt to i64, !dbg !53
  %cond = trunc i64 %lt.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i64 -1, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %call2 = call i64 @__vela_page_alloc(i64 4096), !dbg !56
  %buf = alloca i64, align 8, !dbg !56
  store i64 %call2, ptr %buf, align 8, !dbg !56
    #dbg_declare(ptr %buf, !51, !DIExpression(), !57)
  %eq = icmp eq i64 %call2, 0, !dbg !56
  %eq.i64 = zext i1 %eq to i64, !dbg !56
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !56
  br i1 %cond3, label %then4, label %else5, !dbg !56

then4:                                            ; preds = %merge
  %call7 = call i64 @tcp_close_now(i64 %call), !dbg !56
  ret i64 -1, !dbg !58

else5:                                            ; preds = %merge
  br label %merge6, !dbg !58

merge6:                                           ; preds = %else5
  %call8 = call i64 @net_recv(i64 %call, i64 %call2, i64 4095), !dbg !59
  %n = alloca i64, align 8, !dbg !59
  store i64 %call8, ptr %n, align 8, !dbg !59
    #dbg_declare(ptr %n, !52, !DIExpression(), !60)
  %gt = icmp sgt i64 %call8, 0, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond9, label %then10, label %else11, !dbg !59

then10:                                           ; preds = %merge6
  %call13 = call i64 @net_send(i64 %call, i64 %call2, i64 %call8), !dbg !59
  br label %merge12, !dbg !59

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !59

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call13, %then10 ], [ 0, %else11 ], !dbg !59
  %call14 = call i64 @tcp_close_now(i64 %call), !dbg !59
  %lt15 = icmp slt i64 %call8, 0, !dbg !59
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !59
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !59
  br i1 %cond17, label %then18, label %else19, !dbg !59

then18:                                           ; preds = %merge12
  ret i64 -1, !dbg !61

else19:                                           ; preds = %merge12
  br label %merge20, !dbg !61

merge20:                                          ; preds = %else19
  ret i64 0, !dbg !62
}

define i64 @tcp_echo_client(i64 %0, i64 %1) !dbg !63 {
entry:
  %port = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %port, align 8, !dbg !62
  %msg = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %msg, align 8, !dbg !62
  %port1 = load i64, ptr %port, align 8, !dbg !68, !tbaa !6
  %call = call i64 @tcp_connect_loopback(i64 %port1), !dbg !68
  %fd = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %fd, align 8, !dbg !68
    #dbg_declare(ptr %fd, !65, !DIExpression(), !69)
  %lt = icmp slt i64 %call, 0, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %msg2 = load i64, ptr %msg, align 8, !dbg !71, !tbaa !6
  %call3 = call i64 @tcp_send_str(i64 %call, i64 %msg2), !dbg !71
  %sent = alloca i64, align 8, !dbg !71
  store i64 %call3, ptr %sent, align 8, !dbg !71
    #dbg_declare(ptr %sent, !66, !DIExpression(), !72)
  %lt4 = icmp slt i64 %call3, 0, !dbg !71
  %lt.i645 = zext i1 %lt4 to i64, !dbg !71
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !71
  br i1 %cond6, label %then7, label %else8, !dbg !71

then7:                                            ; preds = %merge
  %call10 = call i64 @tcp_close_now(i64 %call), !dbg !71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !73

else8:                                            ; preds = %merge
  br label %merge9, !dbg !73

merge9:                                           ; preds = %else8
  %call11 = call i64 @net_shutdown(i64 %call, i64 1), !dbg !73
  %call12 = call i64 @tcp_recv_str(i64 %call, i64 4096), !dbg !74
  %response = alloca i64, align 8, !dbg !74
  store i64 %call12, ptr %response, align 8, !dbg !74
    #dbg_declare(ptr %response, !67, !DIExpression(), !75)
  %call13 = call i64 @tcp_close_now(i64 %call), !dbg !74
  ret i64 %call12, !dbg !76
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/net_tcp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tcp_scat", linkageName: "tcp_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "tcp_listen", linkageName: "tcp_listen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 34, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "tcp_listen_any", linkageName: "tcp_listen_any", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 39, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "tcp_listen_loopback", linkageName: "tcp_listen_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 44, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "tcp_accept", linkageName: "tcp_accept", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 49, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "tcp_get_port", linkageName: "tcp_get_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 54, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "tcp_connect", linkageName: "tcp_connect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 61, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "tcp_connect_loopback", linkageName: "tcp_connect_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 66, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "tcp_send_str", linkageName: "tcp_send_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "len", scope: !24, file: !1, line: 74, type: !27)
!27 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!28 = !DILocation(line: 74, column: 5, scope: !24)
!29 = !DILocation(line: 74, scope: !24)
!30 = !DILocation(line: 75, column: 19, scope: !24)
!31 = !DILocation(line: 77, column: 5, scope: !24)
!32 = distinct !DISubprogram(name: "tcp_recv_str", linkageName: "tcp_recv_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35}
!34 = !DILocalVariable(name: "buf", scope: !32, file: !1, line: 83, type: !27)
!35 = !DILocalVariable(name: "n", scope: !32, file: !1, line: 85, type: !27)
!36 = !DILocation(line: 82, column: 23, scope: !32)
!37 = !DILocation(line: 83, column: 5, scope: !32)
!38 = !DILocation(line: 83, scope: !32)
!39 = !DILocation(line: 84, column: 19, scope: !32)
!40 = !DILocation(line: 85, column: 5, scope: !32)
!41 = !DILocation(line: 85, scope: !32)
!42 = !DILocation(line: 86, column: 17, scope: !32)
!43 = !DILocation(line: 90, column: 5, scope: !32)
!44 = distinct !DISubprogram(name: "tcp_close", linkageName: "tcp_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 102, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "tcp_close_now", linkageName: "tcp_close_now", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 107, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "tcp_echo_once", linkageName: "tcp_echo_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52}
!50 = !DILocalVariable(name: "client", scope: !48, file: !1, line: 114, type: !27)
!51 = !DILocalVariable(name: "buf", scope: !48, file: !1, line: 116, type: !27)
!52 = !DILocalVariable(name: "n", scope: !48, file: !1, line: 121, type: !27)
!53 = !DILocation(line: 114, column: 5, scope: !48)
!54 = !DILocation(line: 114, scope: !48)
!55 = !DILocation(line: 115, column: 21, scope: !48)
!56 = !DILocation(line: 116, column: 5, scope: !48)
!57 = !DILocation(line: 116, scope: !48)
!58 = !DILocation(line: 119, column: 9, scope: !48)
!59 = !DILocation(line: 121, column: 5, scope: !48)
!60 = !DILocation(line: 121, scope: !48)
!61 = !DILocation(line: 126, column: 16, scope: !48)
!62 = !DILocation(line: 127, column: 5, scope: !48)
!63 = distinct !DISubprogram(name: "tcp_echo_client", linkageName: "tcp_echo_client", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67}
!65 = !DILocalVariable(name: "fd", scope: !63, file: !1, line: 132, type: !27)
!66 = !DILocalVariable(name: "sent", scope: !63, file: !1, line: 134, type: !27)
!67 = !DILocalVariable(name: "response", scope: !63, file: !1, line: 140, type: !27)
!68 = !DILocation(line: 132, column: 5, scope: !63)
!69 = !DILocation(line: 132, scope: !63)
!70 = !DILocation(line: 133, column: 17, scope: !63)
!71 = !DILocation(line: 134, column: 5, scope: !63)
!72 = !DILocation(line: 134, scope: !63)
!73 = !DILocation(line: 137, column: 9, scope: !63)
!74 = !DILocation(line: 140, column: 5, scope: !63)
!75 = !DILocation(line: 140, scope: !63)
!76 = !DILocation(line: 142, column: 5, scope: !63)
