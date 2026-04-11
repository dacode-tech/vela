; ModuleID = 'bootstrap/stage2/src/stdlib/net_udp.vl'
source_filename = "bootstrap/stage2/src/stdlib/net_udp.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @print(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @__vela_page_alloc(i64)

declare i64 @net_udp_bind(i64, i64)

declare i64 @net_udp_sendto(i64, i64, i64, i64, i64)

declare i64 @net_udp_recvfrom(i64, i64, i64)

declare i64 @net_close(i64)

declare i64 @net_get_port(i64)

declare i64 @net_inaddr_any()

declare i64 @net_inaddr_loopback()

declare void @udp_store_byte_at(i64, i64)

declare ptr @udp_ptr_to_string(i64)

define ptr @udp_scat(ptr %0, ptr %1) !dbg !2 {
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
  %r.i64 = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define i64 @udp_bind(i64 %0, i64 %1) !dbg !6 {
entry:
  %ip = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ip, align 8, !dbg !5
  %port = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %port, align 8, !dbg !5
  %ip1 = load i64, ptr %ip, align 8, !dbg !7
  %port2 = load i64, ptr %port, align 8, !dbg !7
  %call = call i64 @net_udp_bind(i64 %ip1, i64 %port2), !dbg !7
  ret i64 %call, !dbg !7
}

define i64 @udp_bind_any(i64 %0) !dbg !8 {
entry:
  %port = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %port, align 8, !dbg !7
  %call = call i64 @net_inaddr_any(), !dbg !9
  %port1 = load i64, ptr %port, align 8, !dbg !9
  %call2 = call i64 @net_udp_bind(i64 %call, i64 %port1), !dbg !9
  ret i64 %call2, !dbg !9
}

define i64 @udp_bind_loopback(i64 %0) !dbg !10 {
entry:
  %port = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %port, align 8, !dbg !9
  %call = call i64 @net_inaddr_loopback(), !dbg !11
  %port1 = load i64, ptr %port, align 8, !dbg !11
  %call2 = call i64 @net_udp_bind(i64 %call, i64 %port1), !dbg !11
  ret i64 %call2, !dbg !11
}

define i64 @udp_get_port(i64 %0) !dbg !12 {
entry:
  %fd = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %fd, align 8, !dbg !11
  %fd1 = load i64, ptr %fd, align 8, !dbg !13
  %call = call i64 @net_get_port(i64 %fd1), !dbg !13
  ret i64 %call, !dbg !13
}

define i64 @udp_send_str(i64 %0, ptr %1, i64 %2, i64 %3) !dbg !14 {
entry:
  %fd = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %fd, align 8, !dbg !13
  %msg = alloca ptr, align 8, !dbg !13
  store ptr %1, ptr %msg, align 8, !dbg !13
  %ip = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %ip, align 8, !dbg !13
  %port = alloca i64, align 8, !dbg !13
  store i64 %3, ptr %port, align 8, !dbg !13
  %msg1 = load ptr, ptr %msg, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !18
  %call = call i64 @len(i64 %v.i64), !dbg !18
  %len = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %len, align 8, !dbg !18
    #dbg_declare(ptr %len, !16, !DIExpression(), !19)
  %eq = icmp eq i64 %call, 0, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 0, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %fd2 = load i64, ptr %fd, align 8, !dbg !21
  %msg3 = load ptr, ptr %msg, align 8, !dbg !21
  %v.i644 = ptrtoint ptr %msg3 to i64, !dbg !21
  %ip5 = load i64, ptr %ip, align 8, !dbg !21
  %port6 = load i64, ptr %port, align 8, !dbg !21
  %call7 = call i64 @net_udp_sendto(i64 %fd2, i64 %v.i644, i64 %call, i64 %ip5, i64 %port6), !dbg !21
  ret i64 %call7, !dbg !21
}

declare i64 @len(ptr)

define ptr @udp_recv_str(i64 %0, i64 %1) !dbg !22 {
entry:
  %fd = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %fd, align 8, !dbg !21
  %max_len = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %max_len, align 8, !dbg !21
  %max_len1 = load i64, ptr %max_len, align 8, !dbg !21
  %le = icmp sle i64 %max_len1, 0, !dbg !21
  %le.i64 = zext i1 %le to i64, !dbg !21
  %cond = trunc i64 %le.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %max_len2 = load i64, ptr %max_len, align 8, !dbg !27
  %add = add i64 %max_len2, 1, !dbg !27
  %call = call i64 @__vela_page_alloc(i64 %add), !dbg !27
  %buf = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %buf, align 8, !dbg !27
    #dbg_declare(ptr %buf, !24, !DIExpression(), !28)
  %eq = icmp eq i64 %call, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond3, label %then4, label %else5, !dbg !27

then4:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !29

else5:                                            ; preds = %merge
  br label %merge6, !dbg !29

merge6:                                           ; preds = %else5
  %fd7 = load i64, ptr %fd, align 8, !dbg !30
  %max_len8 = load i64, ptr %max_len, align 8, !dbg !30
  %call9 = call i64 @net_udp_recvfrom(i64 %fd7, i64 %call, i64 %max_len8), !dbg !30
  %n = alloca i64, align 8, !dbg !30
  store i64 %call9, ptr %n, align 8, !dbg !30
    #dbg_declare(ptr %n, !25, !DIExpression(), !31)
  %le10 = icmp sle i64 %call9, 0, !dbg !30
  %le.i6411 = zext i1 %le10 to i64, !dbg !30
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !30
  br i1 %cond12, label %then13, label %else14, !dbg !30

then13:                                           ; preds = %merge6
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !32

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !32

merge15:                                          ; preds = %else14
  %add16 = add i64 %call, %call9, !dbg !32
  call void @udp_store_byte_at(i64 %add16, i64 0), !dbg !32
  %call17 = call ptr @udp_ptr_to_string(i64 %call), !dbg !33
  %r.i64 = ptrtoint ptr %call17 to i64, !dbg !33
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !33
  ret ptr %ret.ptr, !dbg !33
}

define i64 @udp_close(i64 %0) !dbg !34 {
entry:
  %fd = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %fd, align 8, !dbg !33
  %fd1 = load i64, ptr %fd, align 8, !dbg !35
  %call = call i64 @net_close(i64 %fd1), !dbg !35
  ret i64 %call, !dbg !35
}

define i64 @udp_recv_once(i64 %0) !dbg !36 {
entry:
  %fd = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %fd, align 8, !dbg !35
  %call = call i64 @__vela_page_alloc(i64 4096), !dbg !40
  %buf = alloca i64, align 8, !dbg !40
  store i64 %call, ptr %buf, align 8, !dbg !40
    #dbg_declare(ptr %buf, !38, !DIExpression(), !41)
  %eq = icmp eq i64 %call, 0, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 -1, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %fd1 = load i64, ptr %fd, align 8, !dbg !43
  %call2 = call i64 @net_udp_recvfrom(i64 %fd1, i64 %call, i64 4095), !dbg !43
  %n = alloca i64, align 8, !dbg !43
  store i64 %call2, ptr %n, align 8, !dbg !43
    #dbg_declare(ptr %n, !39, !DIExpression(), !44)
  %le = icmp sle i64 %call2, 0, !dbg !43
  %le.i64 = zext i1 %le to i64, !dbg !43
  %cond3 = trunc i64 %le.i64 to i1, !dbg !43
  br i1 %cond3, label %then4, label %else5, !dbg !43

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !45

else5:                                            ; preds = %merge
  br label %merge6, !dbg !45

merge6:                                           ; preds = %else5
  ret i64 %call2, !dbg !46
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/net_udp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "udp_scat", linkageName: "udp_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 25, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "udp_bind", linkageName: "udp_bind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 33, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "udp_bind_any", linkageName: "udp_bind_any", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 38, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "udp_bind_loopback", linkageName: "udp_bind_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 43, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "udp_get_port", linkageName: "udp_get_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 48, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "udp_send_str", linkageName: "udp_send_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "len", scope: !14, file: !1, line: 55, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocation(line: 55, column: 5, scope: !14)
!19 = !DILocation(line: 55, scope: !14)
!20 = !DILocation(line: 56, column: 19, scope: !14)
!21 = !DILocation(line: 58, column: 5, scope: !14)
!22 = distinct !DISubprogram(name: "udp_recv_str", linkageName: "udp_recv_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "buf", scope: !22, file: !1, line: 64, type: !17)
!25 = !DILocalVariable(name: "n", scope: !22, file: !1, line: 66, type: !17)
!26 = !DILocation(line: 63, column: 23, scope: !22)
!27 = !DILocation(line: 64, column: 5, scope: !22)
!28 = !DILocation(line: 64, scope: !22)
!29 = !DILocation(line: 65, column: 19, scope: !22)
!30 = !DILocation(line: 66, column: 5, scope: !22)
!31 = !DILocation(line: 66, scope: !22)
!32 = !DILocation(line: 67, column: 17, scope: !22)
!33 = !DILocation(line: 70, column: 5, scope: !22)
!34 = distinct !DISubprogram(name: "udp_close", linkageName: "udp_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 75, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "udp_recv_once", linkageName: "udp_recv_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "buf", scope: !36, file: !1, line: 83, type: !17)
!39 = !DILocalVariable(name: "n", scope: !36, file: !1, line: 85, type: !17)
!40 = !DILocation(line: 83, column: 5, scope: !36)
!41 = !DILocation(line: 83, scope: !36)
!42 = !DILocation(line: 84, column: 19, scope: !36)
!43 = !DILocation(line: 85, column: 5, scope: !36)
!44 = !DILocation(line: 85, scope: !36)
!45 = !DILocation(line: 86, column: 17, scope: !36)
!46 = !DILocation(line: 91, column: 5, scope: !36)
