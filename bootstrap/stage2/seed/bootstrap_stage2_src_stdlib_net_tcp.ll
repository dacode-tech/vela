; ModuleID = 'bootstrap/stage2/src/stdlib/net_tcp.vl'
source_filename = "bootstrap/stage2/src/stdlib/net_tcp.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @print(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @__vela_page_alloc(i64)

declare i64 @net_tcp_listen(i64, i64, i64)

declare i64 @net_tcp_accept(i64)

declare i64 @net_tcp_connect(i64, i64)

declare i64 @net_send(i64, i64, i64)

declare i64 @net_recv(i64, i64, i64)

declare i64 @net_close(i64)

declare i64 @net_shutdown(i64, i64)

declare i64 @net_get_port(i64)

declare void @net_sleep_ms(i64)

declare i64 @net_inaddr_any()

declare i64 @net_inaddr_loopback()

define ptr @tcp_scat(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define i64 @tcp_listen(i64 %0, i64 %1) !dbg !6 {
entry:
  %ip = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ip, align 8, !dbg !5
  %port = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %port, align 8, !dbg !5
  %ip1 = load i64, ptr %ip, align 8, !dbg !7
  %port2 = load i64, ptr %port, align 8, !dbg !7
  %call = call i64 @net_tcp_listen(i64 %ip1, i64 %port2, i64 16), !dbg !7
  ret i64 %call, !dbg !7
}

define i64 @tcp_listen_any(i64 %0) !dbg !8 {
entry:
  %port = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %port, align 8, !dbg !7
  %call = call i64 @net_inaddr_any(), !dbg !9
  %port1 = load i64, ptr %port, align 8, !dbg !9
  %call2 = call i64 @net_tcp_listen(i64 %call, i64 %port1, i64 16), !dbg !9
  ret i64 %call2, !dbg !9
}

define i64 @tcp_listen_loopback(i64 %0) !dbg !10 {
entry:
  %port = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %port, align 8, !dbg !9
  %call = call i64 @net_inaddr_loopback(), !dbg !11
  %port1 = load i64, ptr %port, align 8, !dbg !11
  %call2 = call i64 @net_tcp_listen(i64 %call, i64 %port1, i64 16), !dbg !11
  ret i64 %call2, !dbg !11
}

define i64 @tcp_accept(i64 %0) !dbg !12 {
entry:
  %server_fd = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %server_fd, align 8, !dbg !11
  %server_fd1 = load i64, ptr %server_fd, align 8, !dbg !13
  %call = call i64 @net_tcp_accept(i64 %server_fd1), !dbg !13
  ret i64 %call, !dbg !13
}

define i64 @tcp_get_port(i64 %0) !dbg !14 {
entry:
  %fd = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %fd, align 8, !dbg !13
  %fd1 = load i64, ptr %fd, align 8, !dbg !15
  %call = call i64 @net_get_port(i64 %fd1), !dbg !15
  ret i64 %call, !dbg !15
}

define i64 @tcp_connect(i64 %0, i64 %1) !dbg !16 {
entry:
  %ip = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %ip, align 8, !dbg !15
  %port = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %port, align 8, !dbg !15
  %ip1 = load i64, ptr %ip, align 8, !dbg !17
  %port2 = load i64, ptr %port, align 8, !dbg !17
  %call = call i64 @net_tcp_connect(i64 %ip1, i64 %port2), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @tcp_connect_loopback(i64 %0) !dbg !18 {
entry:
  %port = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %port, align 8, !dbg !17
  %call = call i64 @net_inaddr_loopback(), !dbg !19
  %port1 = load i64, ptr %port, align 8, !dbg !19
  %call2 = call i64 @net_tcp_connect(i64 %call, i64 %port1), !dbg !19
  ret i64 %call2, !dbg !19
}

define i64 @tcp_send_str(i64 %0, ptr %1) !dbg !20 {
entry:
  %fd = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %fd, align 8, !dbg !19
  %msg = alloca ptr, align 8, !dbg !19
  store ptr %1, ptr %msg, align 8, !dbg !19
  %msg1 = load ptr, ptr %msg, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !24
  %call = call i64 @len(i64 %v.i64), !dbg !24
  %len = alloca i64, align 8, !dbg !24
  store i64 %call, ptr %len, align 8, !dbg !24
    #dbg_declare(ptr %len, !22, !DIExpression(), !25)
  %eq = icmp eq i64 %call, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 0, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %fd2 = load i64, ptr %fd, align 8, !dbg !27
  %msg3 = load ptr, ptr %msg, align 8, !dbg !27
  %v.i644 = ptrtoint ptr %msg3 to i64, !dbg !27
  %call5 = call i64 @net_send(i64 %fd2, i64 %v.i644, i64 %call), !dbg !27
  ret i64 %call5, !dbg !27
}

declare i64 @len(ptr)

define ptr @tcp_recv_str(i64 %0, i64 %1) !dbg !28 {
entry:
  %fd = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %fd, align 8, !dbg !27
  %max_len = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %max_len, align 8, !dbg !27
  %max_len1 = load i64, ptr %max_len, align 8, !dbg !27
  %le = icmp sle i64 %max_len1, 0, !dbg !27
  %le.i64 = zext i1 %le to i64, !dbg !27
  %cond = trunc i64 %le.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %max_len2 = load i64, ptr %max_len, align 8, !dbg !33
  %add = add i64 %max_len2, 1, !dbg !33
  %call = call i64 @__vela_page_alloc(i64 %add), !dbg !33
  %buf = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %buf, align 8, !dbg !33
    #dbg_declare(ptr %buf, !30, !DIExpression(), !34)
  %eq = icmp eq i64 %call, 0, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond3, label %then4, label %else5, !dbg !33

then4:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !35

else5:                                            ; preds = %merge
  br label %merge6, !dbg !35

merge6:                                           ; preds = %else5
  %fd7 = load i64, ptr %fd, align 8, !dbg !36
  %max_len8 = load i64, ptr %max_len, align 8, !dbg !36
  %call9 = call i64 @net_recv(i64 %fd7, i64 %call, i64 %max_len8), !dbg !36
  %n = alloca i64, align 8, !dbg !36
  store i64 %call9, ptr %n, align 8, !dbg !36
    #dbg_declare(ptr %n, !31, !DIExpression(), !37)
  %le10 = icmp sle i64 %call9, 0, !dbg !36
  %le.i6411 = zext i1 %le10 to i64, !dbg !36
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !36
  br i1 %cond12, label %then13, label %else14, !dbg !36

then13:                                           ; preds = %merge6
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !38

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !38

merge15:                                          ; preds = %else14
  %add16 = add i64 %call, %call9, !dbg !38
  call void @tcp_store_byte_at(i64 %add16, i64 0), !dbg !38
  %call17 = call ptr @tcp_ptr_to_string(i64 %call), !dbg !39
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !39
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39
}

declare void @tcp_store_byte_at(i64, i64)

declare ptr @tcp_ptr_to_string(i64)

define i64 @tcp_close(i64 %0) !dbg !40 {
entry:
  %fd = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %fd, align 8, !dbg !39
  %fd1 = load i64, ptr %fd, align 8, !dbg !39
  %call = call i64 @net_shutdown(i64 %fd1, i64 1), !dbg !39
  %fd2 = load i64, ptr %fd, align 8, !dbg !41
  %call3 = call i64 @net_close(i64 %fd2), !dbg !41
  ret i64 %call3, !dbg !41
}

define i64 @tcp_close_now(i64 %0) !dbg !42 {
entry:
  %fd = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %fd, align 8, !dbg !41
  %fd1 = load i64, ptr %fd, align 8, !dbg !43
  %call = call i64 @net_close(i64 %fd1), !dbg !43
  ret i64 %call, !dbg !43
}

define i64 @tcp_echo_once(i64 %0) !dbg !44 {
entry:
  %server_fd = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %server_fd, align 8, !dbg !43
  %server_fd1 = load i64, ptr %server_fd, align 8, !dbg !49
  %call = call i64 @tcp_accept(i64 %server_fd1), !dbg !49
  %client = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %client, align 8, !dbg !49
    #dbg_declare(ptr %client, !46, !DIExpression(), !50)
  %lt = icmp slt i64 %call, 0, !dbg !49
  %lt.i64 = zext i1 %lt to i64, !dbg !49
  %cond = trunc i64 %lt.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret i64 -1, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %call2 = call i64 @__vela_page_alloc(i64 4096), !dbg !52
  %buf = alloca i64, align 8, !dbg !52
  store i64 %call2, ptr %buf, align 8, !dbg !52
    #dbg_declare(ptr %buf, !47, !DIExpression(), !53)
  %eq = icmp eq i64 %call2, 0, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond3, label %then4, label %else5, !dbg !52

then4:                                            ; preds = %merge
  %call7 = call i64 @tcp_close_now(i64 %call), !dbg !52
  ret i64 -1, !dbg !54

else5:                                            ; preds = %merge
  br label %merge6, !dbg !54

merge6:                                           ; preds = %else5
  %call8 = call i64 @net_recv(i64 %call, i64 %call2, i64 4095), !dbg !55
  %n = alloca i64, align 8, !dbg !55
  store i64 %call8, ptr %n, align 8, !dbg !55
    #dbg_declare(ptr %n, !48, !DIExpression(), !56)
  %gt = icmp sgt i64 %call8, 0, !dbg !55
  %gt.i64 = zext i1 %gt to i64, !dbg !55
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !55
  br i1 %cond9, label %then10, label %else11, !dbg !55

then10:                                           ; preds = %merge6
  %call13 = call i64 @net_send(i64 %call, i64 %call2, i64 %call8), !dbg !55
  br label %merge12, !dbg !55

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !55

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call13, %then10 ], [ 0, %else11 ], !dbg !55
  %call14 = call i64 @tcp_close_now(i64 %call), !dbg !55
  %lt15 = icmp slt i64 %call8, 0, !dbg !55
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !55
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !55
  br i1 %cond17, label %then18, label %else19, !dbg !55

then18:                                           ; preds = %merge12
  ret i64 -1, !dbg !57

else19:                                           ; preds = %merge12
  br label %merge20, !dbg !57

merge20:                                          ; preds = %else19
  ret i64 0, !dbg !58
}

define ptr @tcp_echo_client(i64 %0, ptr %1) !dbg !59 {
entry:
  %port = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %port, align 8, !dbg !58
  %msg = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %msg, align 8, !dbg !58
  %port1 = load i64, ptr %port, align 8, !dbg !64
  %call = call i64 @tcp_connect_loopback(i64 %port1), !dbg !64
  %fd = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %fd, align 8, !dbg !64
    #dbg_declare(ptr %fd, !61, !DIExpression(), !65)
  %lt = icmp slt i64 %call, 0, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %msg2 = load ptr, ptr %msg, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %msg2 to i64, !dbg !67
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %call3 = call i64 @tcp_send_str(i64 %call, ptr %a.ptr), !dbg !67
  %sent = alloca i64, align 8, !dbg !67
  store i64 %call3, ptr %sent, align 8, !dbg !67
    #dbg_declare(ptr %sent, !62, !DIExpression(), !68)
  %lt4 = icmp slt i64 %call3, 0, !dbg !67
  %lt.i645 = zext i1 %lt4 to i64, !dbg !67
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !67
  br i1 %cond6, label %then7, label %else8, !dbg !67

then7:                                            ; preds = %merge
  %call10 = call i64 @tcp_close_now(i64 %call), !dbg !67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !69

else8:                                            ; preds = %merge
  br label %merge9, !dbg !69

merge9:                                           ; preds = %else8
  %call11 = call i64 @net_shutdown(i64 %call, i64 1), !dbg !69
  %call12 = call ptr @tcp_recv_str(i64 %call, i64 4096), !dbg !70
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !70
  %response = alloca i64, align 8, !dbg !70
  store i64 %r.nat, ptr %response, align 8, !dbg !70
    #dbg_declare(ptr %response, !63, !DIExpression(), !71)
  %call13 = call i64 @tcp_close_now(i64 %call), !dbg !70
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !72
  ret ptr %ret.ptr, !dbg !72
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/net_tcp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tcp_scat", linkageName: "tcp_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "tcp_listen", linkageName: "tcp_listen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 34, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "tcp_listen_any", linkageName: "tcp_listen_any", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 39, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "tcp_listen_loopback", linkageName: "tcp_listen_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 44, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "tcp_accept", linkageName: "tcp_accept", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 49, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "tcp_get_port", linkageName: "tcp_get_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 54, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "tcp_connect", linkageName: "tcp_connect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 61, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "tcp_connect_loopback", linkageName: "tcp_connect_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 66, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "tcp_send_str", linkageName: "tcp_send_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "len", scope: !20, file: !1, line: 74, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocation(line: 74, column: 5, scope: !20)
!25 = !DILocation(line: 74, scope: !20)
!26 = !DILocation(line: 75, column: 19, scope: !20)
!27 = !DILocation(line: 77, column: 5, scope: !20)
!28 = distinct !DISubprogram(name: "tcp_recv_str", linkageName: "tcp_recv_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31}
!30 = !DILocalVariable(name: "buf", scope: !28, file: !1, line: 83, type: !23)
!31 = !DILocalVariable(name: "n", scope: !28, file: !1, line: 85, type: !23)
!32 = !DILocation(line: 82, column: 23, scope: !28)
!33 = !DILocation(line: 83, column: 5, scope: !28)
!34 = !DILocation(line: 83, scope: !28)
!35 = !DILocation(line: 84, column: 19, scope: !28)
!36 = !DILocation(line: 85, column: 5, scope: !28)
!37 = !DILocation(line: 85, scope: !28)
!38 = !DILocation(line: 86, column: 17, scope: !28)
!39 = !DILocation(line: 90, column: 5, scope: !28)
!40 = distinct !DISubprogram(name: "tcp_close", linkageName: "tcp_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 102, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "tcp_close_now", linkageName: "tcp_close_now", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 107, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "tcp_echo_once", linkageName: "tcp_echo_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48}
!46 = !DILocalVariable(name: "client", scope: !44, file: !1, line: 114, type: !23)
!47 = !DILocalVariable(name: "buf", scope: !44, file: !1, line: 116, type: !23)
!48 = !DILocalVariable(name: "n", scope: !44, file: !1, line: 121, type: !23)
!49 = !DILocation(line: 114, column: 5, scope: !44)
!50 = !DILocation(line: 114, scope: !44)
!51 = !DILocation(line: 115, column: 21, scope: !44)
!52 = !DILocation(line: 116, column: 5, scope: !44)
!53 = !DILocation(line: 116, scope: !44)
!54 = !DILocation(line: 119, column: 9, scope: !44)
!55 = !DILocation(line: 121, column: 5, scope: !44)
!56 = !DILocation(line: 121, scope: !44)
!57 = !DILocation(line: 126, column: 16, scope: !44)
!58 = !DILocation(line: 127, column: 5, scope: !44)
!59 = distinct !DISubprogram(name: "tcp_echo_client", linkageName: "tcp_echo_client", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63}
!61 = !DILocalVariable(name: "fd", scope: !59, file: !1, line: 132, type: !23)
!62 = !DILocalVariable(name: "sent", scope: !59, file: !1, line: 134, type: !23)
!63 = !DILocalVariable(name: "response", scope: !59, file: !1, line: 140, type: !23)
!64 = !DILocation(line: 132, column: 5, scope: !59)
!65 = !DILocation(line: 132, scope: !59)
!66 = !DILocation(line: 133, column: 17, scope: !59)
!67 = !DILocation(line: 134, column: 5, scope: !59)
!68 = !DILocation(line: 134, scope: !59)
!69 = !DILocation(line: 137, column: 9, scope: !59)
!70 = !DILocation(line: 140, column: 5, scope: !59)
!71 = !DILocation(line: 140, scope: !59)
!72 = !DILocation(line: 142, column: 5, scope: !59)
