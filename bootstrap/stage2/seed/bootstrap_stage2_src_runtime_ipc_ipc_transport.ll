; ModuleID = 'bootstrap/stage2/src/runtime/ipc/ipc_transport.vl'
source_filename = "bootstrap/stage2/src/runtime/ipc/ipc_transport.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.1 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"invalid_state\00" }>
@.vstr.2 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"already_open\00" }>
@.vstr.3 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"already_closed\00" }>
@.vstr.4 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"not_connected\00" }>
@.vstr.5 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"invalid_config\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"name_too_long\00" }>
@.vstr.7 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"buffer_too_small\00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"queue_full\00" }>
@.vstr.9 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"signal_blocked\00" }>
@.vstr.10 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"platform_unsupported\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"read_only\00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"write_only\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"read_write\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"created\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"open\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"closed\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"broken\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"stream\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"datagram\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unbound\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"bound\00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"listening\00" }>
@.vstr.24 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"connected\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"closed\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"low\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"normal\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"high\00" }>
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"critical\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.33 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"user_defined_1\00" }>
@.vstr.34 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"user_defined_2\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"child\00" }>
@.vstr.36 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alarm\00" }>
@.vstr.37 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"hangup\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pipe\00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.40 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ignore\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"handle\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"block\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

define i64 @IpcTransportError.None() {
entry:
  ret i64 0
}

define i64 @IpcTransportError.InvalidState() {
entry:
  ret i64 1
}

define i64 @IpcTransportError.AlreadyOpen() {
entry:
  ret i64 2
}

define i64 @IpcTransportError.AlreadyClosed() {
entry:
  ret i64 3
}

define i64 @IpcTransportError.NotConnected() {
entry:
  ret i64 4
}

define i64 @IpcTransportError.InvalidConfig() {
entry:
  ret i64 5
}

define i64 @IpcTransportError.NameTooLong() {
entry:
  ret i64 6
}

define i64 @IpcTransportError.BufferTooSmall() {
entry:
  ret i64 7
}

define i64 @IpcTransportError.QueueFull() {
entry:
  ret i64 8
}

define i64 @IpcTransportError.SignalBlocked() {
entry:
  ret i64 9
}

define i64 @IpcTransportError.PlatformUnsupported() {
entry:
  ret i64 10
}

define i64 @ipc_transport_error_name(i64 %0) !dbg !2 {
entry:
  %e = alloca i64, align 8
  store i64 %0, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %e1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next28
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !14

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !14
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !14

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !15

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !15
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !15

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !16

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !16
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !16

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !17

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !17
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !17

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !18

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !18
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !18

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !19

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !19
  br i1 %match.cmp30, label %match.arm29, label %match.end, !dbg !19

match.arm29:                                      ; preds = %match.next28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !9
}

define i64 @PipeMode.ReadOnly() {
entry:
  ret i64 0, !dbg !9
}

define i64 @PipeMode.WriteOnly() {
entry:
  ret i64 1, !dbg !9
}

define i64 @PipeMode.ReadWrite() {
entry:
  ret i64 2, !dbg !9
}

define i64 @pipe_mode_name(i64 %0) !dbg !20 {
entry:
  %m = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %m, align 8, !dbg !9
  %m1 = load i64, ptr %m, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %m1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 %match.val, !dbg !21

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !21
}

define i64 @PipeState.Created() {
entry:
  ret i64 0, !dbg !21
}

define i64 @PipeState.Open() {
entry:
  ret i64 1, !dbg !21
}

define i64 @PipeState.Closed() {
entry:
  ret i64 2, !dbg !21
}

define i64 @PipeState.Broken() {
entry:
  ret i64 3, !dbg !21
}

define i64 @pipe_state_name(i64 %0) !dbg !24 {
entry:
  %s = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %s, align 8, !dbg !21
  %s1 = load i64, ptr %s, align 8, !dbg !21, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %s1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 %match.val, !dbg !25

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !28

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !28
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !28

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !25
}

define i64 @PipeConfig.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %name = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %name, !dbg !25
}

define i64 @PipeConfig.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeConfig.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %mode = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %mode, !dbg !25
}

define i64 @PipeConfig.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeConfig.__field_get_buffer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %buffer_size = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %buffer_size, !dbg !25
}

define i64 @PipeConfig.__field_set_buffer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeConfig.__field_get_blocking(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %blocking, !dbg !25
}

define i64 @PipeConfig.__field_set_blocking(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeConfig.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %timeout_ms, !dbg !25
}

define i64 @PipeConfig.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeHandle.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %config = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %config, !dbg !25
}

define i64 @PipeHandle.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeHandle.__field_get_handle_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %handle_id = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %handle_id, !dbg !25
}

define i64 @PipeHandle.__field_set_handle_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeHandle.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %state = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %state, !dbg !25
}

define i64 @PipeHandle.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeHandle.__field_get_bytes_written(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %bytes_written = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %bytes_written, !dbg !25
}

define i64 @PipeHandle.__field_set_bytes_written(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @PipeHandle.__field_get_bytes_read(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  %bytes_read = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %bytes_read, !dbg !25
}

define i64 @PipeHandle.__field_set_bytes_read(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @pipe_config_default(i64 %0) !dbg !29 {
entry:
  %name = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %name, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %name1 = load i64, ptr %name, align 8, !dbg !30, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %name1, ptr %field, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 2, ptr %field2, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 4096, ptr %field3, align 8, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 1, ptr %field4, align 8, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 5000, ptr %field5, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  ret i64 %struct.i64, !dbg !30
}

declare noalias ptr @malloc(i32)

define i64 @pipe_config_with_buffer_size(i64 %0, i64 %1) !dbg !31 {
entry:
  %config = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %config, align 8, !dbg !30
  %buffer_size = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %buffer_size, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %config1 = load i64, ptr %config, align 8, !dbg !32, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !32
  %name = load i64, ptr %field, align 8, !dbg !32
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %name, ptr %field2, align 8, !dbg !32
  %config3 = load i64, ptr %config, align 8, !dbg !32, !tbaa !5
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !32
  %mode = load i64, ptr %field5, align 8, !dbg !32
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %mode, ptr %field6, align 8, !dbg !32
  %buffer_size7 = load i64, ptr %buffer_size, align 8, !dbg !32, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 %buffer_size7, ptr %field8, align 8, !dbg !32
  %config9 = load i64, ptr %config, align 8, !dbg !32, !tbaa !5
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !32
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !32
  %blocking = load i64, ptr %field11, align 8, !dbg !32
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 %blocking, ptr %field12, align 8, !dbg !32
  %config13 = load i64, ptr %config, align 8, !dbg !32, !tbaa !5
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !32
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !32
  %timeout_ms = load i64, ptr %field15, align 8, !dbg !32
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !32
  store i64 %timeout_ms, ptr %field16, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  ret i64 %struct.i64, !dbg !32
}

define i64 @pipe_handle_new(i64 %0, i64 %1) !dbg !33 {
entry:
  %config = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %config, align 8, !dbg !32
  %id = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %id, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %config1 = load i64, ptr %config, align 8, !dbg !34, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %config1, ptr %field, align 8, !dbg !34
  %id2 = load i64, ptr %id, align 8, !dbg !34, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %id2, ptr %field3, align 8, !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 0, ptr %field4, align 8, !dbg !34
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 0, ptr %field5, align 8, !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 0, ptr %field6, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  ret i64 %struct.i64, !dbg !34
}

define i64 @pipe_handle_state(i64 %0) !dbg !35 {
entry:
  %handle = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %handle, align 8, !dbg !34
  %handle1 = load i64, ptr %handle, align 8, !dbg !36, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !36
  %state = load i64, ptr %field, align 8, !dbg !36
  ret i64 %state, !dbg !36
}

define i64 @pipe_handle_force_state(i64 %0, i64 %1) !dbg !37 {
entry:
  %handle = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %handle, align 8, !dbg !36
  %state = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %state, align 8, !dbg !36
  %state1 = load i64, ptr %state, align 8, !dbg !38, !tbaa !5
  %handle2 = load i64, ptr %handle, align 8, !dbg !38, !tbaa !5
  %s.ptr = inttoptr i64 %handle2 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !38
  store i64 %state1, ptr %field, align 8, !dbg !38
  ret i64 %state1, !dbg !38
}

define i64 @pipe_open(i64 %0) !dbg !39 {
entry:
  %handle = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %handle, align 8, !dbg !38
  %handle1 = load i64, ptr %handle, align 8, !dbg !38, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !38
  %state = load i64, ptr %field, align 8, !dbg !38
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %state, 255, !dbg !38
  %match.cmp = icmp eq i64 %tag, 0, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  ret i64 %match.val, !dbg !40

match.arm:                                        ; preds = %entry
  %handle2 = load i64, ptr %handle, align 8, !dbg !41, !tbaa !5
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !41
  store i64 1, ptr %field4, align 8, !dbg !41
  ret i64 0, !dbg !42

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !42
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !42

match.arm5:                                       ; preds = %match.next
  ret i64 2, !dbg !43

match.next7:                                      ; preds = %match.next
  br label %match.arm8, !dbg !43

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !40
}

define i64 @pipe_close(i64 %0) !dbg !44 {
entry:
  %handle = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %handle, align 8, !dbg !40
  %handle1 = load i64, ptr %handle, align 8, !dbg !40, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %state = load i64, ptr %field, align 8, !dbg !40
  %match.res = alloca i64, align 8, !dbg !40
  store i64 0, ptr %match.res, align 8, !dbg !40
  %tag = and i64 %state, 255, !dbg !40
  %match.cmp = icmp eq i64 %tag, 1, !dbg !40
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !40

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  ret i64 %match.val, !dbg !45

match.arm:                                        ; preds = %entry
  %handle2 = load i64, ptr %handle, align 8, !dbg !46, !tbaa !5
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !46
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !46
  store i64 2, ptr %field4, align 8, !dbg !46
  ret i64 0, !dbg !47

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !47
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !47

match.arm5:                                       ; preds = %match.next
  %handle8 = load i64, ptr %handle, align 8, !dbg !48, !tbaa !5
  %s.ptr9 = inttoptr i64 %handle8 to ptr, !dbg !48
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !48
  store i64 2, ptr %field10, align 8, !dbg !48
  ret i64 0, !dbg !49

match.next7:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 2, !dbg !49
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !49

match.arm11:                                      ; preds = %match.next7
  ret i64 3, !dbg !50

match.next13:                                     ; preds = %match.next7
  br label %match.arm14, !dbg !50

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !45
}

define i64 @pipe_validate(i64 %0) !dbg !51 {
entry:
  %config = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %config, align 8, !dbg !45
  %config1 = load i64, ptr %config, align 8, !dbg !45, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %name = load i64, ptr %field, align 8, !dbg !45
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !45
  %cond = trunc i64 %streq to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 5, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !52, !tbaa !5
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !52
  %name5 = load i64, ptr %field4, align 8, !dbg !52
  %call = call i64 @len(i64 %name5), !dbg !52
  %gt = icmp sgt i64 %call, 255, !dbg !52
  %gt.i64 = zext i1 %gt to i64, !dbg !52
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !52
  br i1 %cond6, label %then7, label %else8, !dbg !52

then7:                                            ; preds = %merge
  ret i64 6, !dbg !53

else8:                                            ; preds = %merge
  br label %merge9, !dbg !53

merge9:                                           ; preds = %else8
  %config10 = load i64, ptr %config, align 8, !dbg !53, !tbaa !5
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !53
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !53
  %buffer_size = load i64, ptr %field12, align 8, !dbg !53
  %eq = icmp eq i64 %buffer_size, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond13, label %then14, label %else15, !dbg !53

then14:                                           ; preds = %merge9
  ret i64 7, !dbg !54

else15:                                           ; preds = %merge9
  br label %merge16, !dbg !54

merge16:                                          ; preds = %else15
  ret i64 0, !dbg !55
}

declare i64 @str_eq(i64, i64)

declare i64 @len(i64)

define i64 @SocketKind.Stream() {
entry:
  ret i64 0, !dbg !55
}

define i64 @SocketKind.Datagram() {
entry:
  ret i64 1, !dbg !55
}

define i64 @socket_kind_name(i64 %0) !dbg !56 {
entry:
  %k = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %k, align 8, !dbg !55
  %k1 = load i64, ptr %k, align 8, !dbg !55, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !55
  store i64 0, ptr %match.res, align 8, !dbg !55
  %tag = and i64 %k1, 255, !dbg !55
  %match.cmp = icmp eq i64 %tag, 0, !dbg !55
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !55

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  ret i64 %match.val, !dbg !57

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !58

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !58
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !58

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !57
}

define i64 @SocketState.Unbound() {
entry:
  ret i64 0, !dbg !57
}

define i64 @SocketState.Bound() {
entry:
  ret i64 1, !dbg !57
}

define i64 @SocketState.Listening() {
entry:
  ret i64 2, !dbg !57
}

define i64 @SocketState.Connected() {
entry:
  ret i64 3, !dbg !57
}

define i64 @SocketState.Closed() {
entry:
  ret i64 4, !dbg !57
}

define i64 @socket_state_name(i64 %0) !dbg !59 {
entry:
  %s = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %s, align 8, !dbg !57
  %s1 = load i64, ptr %s, align 8, !dbg !57, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !57
  store i64 0, ptr %match.res, align 8, !dbg !57
  %tag = and i64 %s1, 255, !dbg !57
  %match.cmp = icmp eq i64 %tag, 0, !dbg !57
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !57

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !60
  ret i64 %match.val, !dbg !60

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !61

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !61
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !61

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !62

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !62
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !62

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !63

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !63
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !63

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !64

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !64
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !64

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !60
}

define i64 @UnixSocketConfig.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %path = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %path, !dbg !60
}

define i64 @UnixSocketConfig.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketConfig.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !60
  %kind = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %kind, !dbg !60
}

define i64 @UnixSocketConfig.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketConfig.__field_get_backlog(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !60
  %backlog = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %backlog, !dbg !60
}

define i64 @UnixSocketConfig.__field_set_backlog(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketConfig.__field_get_buffer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !60
  %buffer_size = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %buffer_size, !dbg !60
}

define i64 @UnixSocketConfig.__field_set_buffer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketConfig.__field_get_blocking(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !60
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %blocking, !dbg !60
}

define i64 @UnixSocketConfig.__field_set_blocking(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketConfig.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !60
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %timeout_ms, !dbg !60
}

define i64 @UnixSocketConfig.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketHandle.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %config = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %config, !dbg !60
}

define i64 @UnixSocketHandle.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketHandle.__field_get_handle_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !60
  %handle_id = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %handle_id, !dbg !60
}

define i64 @UnixSocketHandle.__field_set_handle_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketHandle.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !60
  %state = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %state, !dbg !60
}

define i64 @UnixSocketHandle.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketHandle.__field_get_peer_connected(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !60
  %peer_connected = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %peer_connected, !dbg !60
}

define i64 @UnixSocketHandle.__field_set_peer_connected(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketHandle.__field_get_messages_sent(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !60
  %messages_sent = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %messages_sent, !dbg !60
}

define i64 @UnixSocketHandle.__field_set_messages_sent(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @UnixSocketHandle.__field_get_messages_received(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !60
  %messages_received = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %messages_received, !dbg !60
}

define i64 @UnixSocketHandle.__field_set_messages_received(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !60
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @unix_socket_config_default(i64 %0) !dbg !65 {
entry:
  %path = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %path, align 8, !dbg !60
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %path1 = load i64, ptr %path, align 8, !dbg !66, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %path1, ptr %field, align 8, !dbg !66
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 0, ptr %field2, align 8, !dbg !66
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 128, ptr %field3, align 8, !dbg !66
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 8192, ptr %field4, align 8, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !66
  store i64 1, ptr %field5, align 8, !dbg !66
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !66
  store i64 10000, ptr %field6, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  ret i64 %struct.i64, !dbg !66
}

define i64 @unix_socket_config_with_kind(i64 %0, i64 %1) !dbg !67 {
entry:
  %config = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %config, align 8, !dbg !66
  %kind = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %kind, align 8, !dbg !66
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %config1 = load i64, ptr %config, align 8, !dbg !68, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %path = load i64, ptr %field, align 8, !dbg !68
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !68
  store i64 %path, ptr %field2, align 8, !dbg !68
  %kind3 = load i64, ptr %kind, align 8, !dbg !68, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !68
  store i64 %kind3, ptr %field4, align 8, !dbg !68
  %config5 = load i64, ptr %config, align 8, !dbg !68, !tbaa !5
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !68
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !68
  %backlog = load i64, ptr %field7, align 8, !dbg !68
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !68
  store i64 %backlog, ptr %field8, align 8, !dbg !68
  %config9 = load i64, ptr %config, align 8, !dbg !68, !tbaa !5
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !68
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !68
  %buffer_size = load i64, ptr %field11, align 8, !dbg !68
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !68
  store i64 %buffer_size, ptr %field12, align 8, !dbg !68
  %config13 = load i64, ptr %config, align 8, !dbg !68, !tbaa !5
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !68
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !68
  %blocking = load i64, ptr %field15, align 8, !dbg !68
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !68
  store i64 %blocking, ptr %field16, align 8, !dbg !68
  %config17 = load i64, ptr %config, align 8, !dbg !68, !tbaa !5
  %s.ptr18 = inttoptr i64 %config17 to ptr, !dbg !68
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !68
  %timeout_ms = load i64, ptr %field19, align 8, !dbg !68
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !68
  store i64 %timeout_ms, ptr %field20, align 8, !dbg !68
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !68
  ret i64 %struct.i64, !dbg !68
}

define i64 @unix_socket_new(i64 %0, i64 %1) !dbg !69 {
entry:
  %config = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %config, align 8, !dbg !68
  %id = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %id, align 8, !dbg !68
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %config1 = load i64, ptr %config, align 8, !dbg !70, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %config1, ptr %field, align 8, !dbg !70
  %id2 = load i64, ptr %id, align 8, !dbg !70, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 %id2, ptr %field3, align 8, !dbg !70
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !70
  store i64 0, ptr %field4, align 8, !dbg !70
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !70
  store i64 0, ptr %field5, align 8, !dbg !70
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !70
  store i64 0, ptr %field6, align 8, !dbg !70
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !70
  store i64 0, ptr %field7, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  ret i64 %struct.i64, !dbg !70
}

define i64 @unix_socket_state(i64 %0) !dbg !71 {
entry:
  %handle = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %handle, align 8, !dbg !70
  %handle1 = load i64, ptr %handle, align 8, !dbg !72, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !72
  %state = load i64, ptr %field, align 8, !dbg !72
  ret i64 %state, !dbg !72
}

define i64 @unix_socket_bind(i64 %0) !dbg !73 {
entry:
  %handle = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %handle, align 8, !dbg !72
  %handle1 = load i64, ptr %handle, align 8, !dbg !72, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !72
  %state = load i64, ptr %field, align 8, !dbg !72
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %tag = and i64 %state, 255, !dbg !72
  %match.cmp = icmp eq i64 %tag, 0, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  ret i64 %match.val, !dbg !74

match.arm:                                        ; preds = %entry
  %handle2 = load i64, ptr %handle, align 8, !dbg !75, !tbaa !5
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !75
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !75
  store i64 1, ptr %field4, align 8, !dbg !75
  ret i64 0, !dbg !76

match.next:                                       ; preds = %entry
  br label %match.arm5, !dbg !76

match.arm5:                                       ; preds = %match.next
  ret i64 1, !dbg !74
}

define i64 @unix_socket_listen(i64 %0) !dbg !77 {
entry:
  %handle = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %handle, align 8, !dbg !74
  %handle1 = load i64, ptr %handle, align 8, !dbg !74, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !74
  %config = load i64, ptr %field, align 8, !dbg !74
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !74
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !74
  %kind = load i64, ptr %field3, align 8, !dbg !74
  %match.res = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res, align 8, !dbg !74
  %tag = and i64 %kind, 255, !dbg !74
  %match.cmp = icmp eq i64 %tag, 1, !dbg !74
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !74

match.end:                                        ; preds = %match.arm4
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  %handle5 = load i64, ptr %handle, align 8, !dbg !78, !tbaa !5
  %s.ptr6 = inttoptr i64 %handle5 to ptr, !dbg !78
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !78
  %state = load i64, ptr %field7, align 8, !dbg !78
  %match.res8 = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res8, align 8, !dbg !78
  %tag9 = and i64 %state, 255, !dbg !78
  %match.cmp12 = icmp eq i64 %tag9, 1, !dbg !78
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !78

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !78

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !78

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !78

match.end10:                                      ; No predecessors!
  %match.val18 = load i64, ptr %match.res8, align 8, !dbg !79
  ret i64 %match.val18, !dbg !79

match.arm11:                                      ; preds = %match.end
  %handle14 = load i64, ptr %handle, align 8, !dbg !80, !tbaa !5
  %s.ptr15 = inttoptr i64 %handle14 to ptr, !dbg !80
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !80
  store i64 2, ptr %field16, align 8, !dbg !80
  ret i64 0, !dbg !81

match.next13:                                     ; preds = %match.end
  br label %match.arm17, !dbg !81

match.arm17:                                      ; preds = %match.next13
  ret i64 1, !dbg !79
}

define i64 @unix_socket_accept(i64 %0) !dbg !82 {
entry:
  %handle = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %handle, align 8, !dbg !79
  %handle1 = load i64, ptr %handle, align 8, !dbg !79, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %state = load i64, ptr %field, align 8, !dbg !79
  %match.res = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res, align 8, !dbg !79
  %tag = and i64 %state, 255, !dbg !79
  %match.cmp = icmp eq i64 %tag, 2, !dbg !79
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !79

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  ret i64 %match.val, !dbg !83

match.arm:                                        ; preds = %entry
  %handle2 = load i64, ptr %handle, align 8, !dbg !84, !tbaa !5
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !84
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !84
  store i64 3, ptr %field4, align 8, !dbg !84
  %handle5 = load i64, ptr %handle, align 8, !dbg !85, !tbaa !5
  %s.ptr6 = inttoptr i64 %handle5 to ptr, !dbg !85
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !85
  store i64 1, ptr %field7, align 8, !dbg !85
  ret i64 0, !dbg !86

match.next:                                       ; preds = %entry
  br label %match.arm8, !dbg !86

match.arm8:                                       ; preds = %match.next
  ret i64 1, !dbg !83
}

define i64 @unix_socket_connect(i64 %0) !dbg !87 {
entry:
  %handle = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %handle, align 8, !dbg !83
  %handle1 = load i64, ptr %handle, align 8, !dbg !83, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !83
  %state = load i64, ptr %field, align 8, !dbg !83
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %state, 255, !dbg !83
  %match.cmp = icmp eq i64 %tag, 0, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !88
  ret i64 %match.val, !dbg !88

match.arm:                                        ; preds = %entry
  %handle2 = load i64, ptr %handle, align 8, !dbg !89, !tbaa !5
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !89
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !89
  store i64 3, ptr %field4, align 8, !dbg !89
  %handle5 = load i64, ptr %handle, align 8, !dbg !90, !tbaa !5
  %s.ptr6 = inttoptr i64 %handle5 to ptr, !dbg !90
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !90
  store i64 1, ptr %field7, align 8, !dbg !90
  ret i64 0, !dbg !91

match.next:                                       ; preds = %entry
  %match.cmp9 = icmp eq i64 %tag, 1, !dbg !91
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !91

match.arm8:                                       ; preds = %match.next
  %handle11 = load i64, ptr %handle, align 8, !dbg !92, !tbaa !5
  %s.ptr12 = inttoptr i64 %handle11 to ptr, !dbg !92
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !92
  store i64 3, ptr %field13, align 8, !dbg !92
  %handle14 = load i64, ptr %handle, align 8, !dbg !93, !tbaa !5
  %s.ptr15 = inttoptr i64 %handle14 to ptr, !dbg !93
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !93
  store i64 1, ptr %field16, align 8, !dbg !93
  ret i64 0, !dbg !94

match.next10:                                     ; preds = %match.next
  %match.cmp18 = icmp eq i64 %tag, 3, !dbg !94
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !94

match.arm17:                                      ; preds = %match.next10
  ret i64 2, !dbg !95

match.next19:                                     ; preds = %match.next10
  br label %match.arm20, !dbg !95

match.arm20:                                      ; preds = %match.next19
  ret i64 1, !dbg !88
}

define i64 @unix_socket_close(i64 %0) !dbg !96 {
entry:
  %handle = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %handle, align 8, !dbg !88
  %handle1 = load i64, ptr %handle, align 8, !dbg !88, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !88
  %state = load i64, ptr %field, align 8, !dbg !88
  %match.res = alloca i64, align 8, !dbg !88
  store i64 0, ptr %match.res, align 8, !dbg !88
  %tag = and i64 %state, 255, !dbg !88
  %match.cmp = icmp eq i64 %tag, 4, !dbg !88
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !88

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !97
  ret i64 %match.val, !dbg !97

match.arm:                                        ; preds = %entry
  ret i64 3, !dbg !98

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !98

match.arm2:                                       ; preds = %match.next
  %handle3 = load i64, ptr %handle, align 8, !dbg !99, !tbaa !5
  %s.ptr4 = inttoptr i64 %handle3 to ptr, !dbg !99
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !99
  store i64 4, ptr %field5, align 8, !dbg !99
  %handle6 = load i64, ptr %handle, align 8, !dbg !100, !tbaa !5
  %s.ptr7 = inttoptr i64 %handle6 to ptr, !dbg !100
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !100
  store i64 0, ptr %field8, align 8, !dbg !100
  ret i64 0, !dbg !97
}

define i64 @MessagePriority.Low() {
entry:
  ret i64 0, !dbg !97
}

define i64 @MessagePriority.Normal() {
entry:
  ret i64 1, !dbg !97
}

define i64 @MessagePriority.High() {
entry:
  ret i64 2, !dbg !97
}

define i64 @MessagePriority.Critical() {
entry:
  ret i64 3, !dbg !97
}

define i64 @message_priority_name(i64 %0) !dbg !101 {
entry:
  %p = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %p, align 8, !dbg !97
  %p1 = load i64, ptr %p, align 8, !dbg !97, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res, align 8, !dbg !97
  %tag = and i64 %p1, 255, !dbg !97
  %match.cmp = icmp eq i64 %tag, 0, !dbg !97
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !97

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !102
  ret i64 %match.val, !dbg !102

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !103

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !103
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !103

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !104

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !104
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !104

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !105

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !105
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !105

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !102
}

define i64 @MessageQueueConfig.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !102
  %name = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %name, !dbg !102
}

define i64 @MessageQueueConfig.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueConfig.__field_get_max_messages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !102
  %max_messages = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %max_messages, !dbg !102
}

define i64 @MessageQueueConfig.__field_set_max_messages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueConfig.__field_get_max_message_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !102
  %max_message_size = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %max_message_size, !dbg !102
}

define i64 @MessageQueueConfig.__field_set_max_message_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueConfig.__field_get_blocking(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !102
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %blocking, !dbg !102
}

define i64 @MessageQueueConfig.__field_set_blocking(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueConfig.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !102
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %timeout_ms, !dbg !102
}

define i64 @MessageQueueConfig.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueHandle.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !102
  %config = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %config, !dbg !102
}

define i64 @MessageQueueHandle.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueHandle.__field_get_handle_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !102
  %handle_id = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %handle_id, !dbg !102
}

define i64 @MessageQueueHandle.__field_set_handle_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueHandle.__field_get_is_open(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !102
  %is_open = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %is_open, !dbg !102
}

define i64 @MessageQueueHandle.__field_set_is_open(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueHandle.__field_get_was_closed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !102
  %was_closed = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %was_closed, !dbg !102
}

define i64 @MessageQueueHandle.__field_set_was_closed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueHandle.__field_get_current_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !102
  %current_depth = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %current_depth, !dbg !102
}

define i64 @MessageQueueHandle.__field_set_current_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueHandle.__field_get_total_sent(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !102
  %total_sent = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %total_sent, !dbg !102
}

define i64 @MessageQueueHandle.__field_set_total_sent(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @MessageQueueHandle.__field_get_total_received(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !102
  %total_received = load i64, ptr %f.ptr, align 8, !dbg !102
  ret i64 %total_received, !dbg !102
}

define i64 @MessageQueueHandle.__field_set_total_received(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !102
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !102
  store i64 %1, ptr %f.ptr, align 8, !dbg !102
  ret i64 0, !dbg !102
}

define i64 @message_queue_config_default(i64 %0) !dbg !106 {
entry:
  %name = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %name, align 8, !dbg !102
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %name1 = load i64, ptr %name, align 8, !dbg !107, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !107
  store i64 %name1, ptr %field, align 8, !dbg !107
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !107
  store i64 256, ptr %field2, align 8, !dbg !107
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !107
  store i64 8192, ptr %field3, align 8, !dbg !107
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !107
  store i64 1, ptr %field4, align 8, !dbg !107
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !107
  store i64 5000, ptr %field5, align 8, !dbg !107
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !107
  ret i64 %struct.i64, !dbg !107
}

define i64 @message_queue_config_with_max_messages(i64 %0, i64 %1) !dbg !108 {
entry:
  %config = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %config, align 8, !dbg !107
  %max_messages = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %max_messages, align 8, !dbg !107
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %config1 = load i64, ptr %config, align 8, !dbg !109, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !109
  %name = load i64, ptr %field, align 8, !dbg !109
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !109
  store i64 %name, ptr %field2, align 8, !dbg !109
  %max_messages3 = load i64, ptr %max_messages, align 8, !dbg !109, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !109
  store i64 %max_messages3, ptr %field4, align 8, !dbg !109
  %config5 = load i64, ptr %config, align 8, !dbg !109, !tbaa !5
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !109
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !109
  %max_message_size = load i64, ptr %field7, align 8, !dbg !109
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !109
  store i64 %max_message_size, ptr %field8, align 8, !dbg !109
  %config9 = load i64, ptr %config, align 8, !dbg !109, !tbaa !5
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !109
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !109
  %blocking = load i64, ptr %field11, align 8, !dbg !109
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !109
  store i64 %blocking, ptr %field12, align 8, !dbg !109
  %config13 = load i64, ptr %config, align 8, !dbg !109, !tbaa !5
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !109
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !109
  %timeout_ms = load i64, ptr %field15, align 8, !dbg !109
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !109
  store i64 %timeout_ms, ptr %field16, align 8, !dbg !109
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !109
  ret i64 %struct.i64, !dbg !109
}

define i64 @message_queue_config_with_max_message_size(i64 %0, i64 %1) !dbg !110 {
entry:
  %config = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %config, align 8, !dbg !109
  %max_message_size = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %max_message_size, align 8, !dbg !109
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %config1 = load i64, ptr %config, align 8, !dbg !111, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !111
  %name = load i64, ptr %field, align 8, !dbg !111
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !111
  store i64 %name, ptr %field2, align 8, !dbg !111
  %config3 = load i64, ptr %config, align 8, !dbg !111, !tbaa !5
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !111
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !111
  %max_messages = load i64, ptr %field5, align 8, !dbg !111
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !111
  store i64 %max_messages, ptr %field6, align 8, !dbg !111
  %max_message_size7 = load i64, ptr %max_message_size, align 8, !dbg !111, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !111
  store i64 %max_message_size7, ptr %field8, align 8, !dbg !111
  %config9 = load i64, ptr %config, align 8, !dbg !111, !tbaa !5
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !111
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !111
  %blocking = load i64, ptr %field11, align 8, !dbg !111
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !111
  store i64 %blocking, ptr %field12, align 8, !dbg !111
  %config13 = load i64, ptr %config, align 8, !dbg !111, !tbaa !5
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !111
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !111
  %timeout_ms = load i64, ptr %field15, align 8, !dbg !111
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !111
  store i64 %timeout_ms, ptr %field16, align 8, !dbg !111
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !111
  ret i64 %struct.i64, !dbg !111
}

define i64 @message_queue_new(i64 %0, i64 %1) !dbg !112 {
entry:
  %config = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %config, align 8, !dbg !111
  %id = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %id, align 8, !dbg !111
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %config1 = load i64, ptr %config, align 8, !dbg !113, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !113
  store i64 %config1, ptr %field, align 8, !dbg !113
  %id2 = load i64, ptr %id, align 8, !dbg !113, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !113
  store i64 %id2, ptr %field3, align 8, !dbg !113
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !113
  store i64 0, ptr %field4, align 8, !dbg !113
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !113
  store i64 0, ptr %field5, align 8, !dbg !113
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !113
  store i64 0, ptr %field6, align 8, !dbg !113
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !113
  store i64 0, ptr %field7, align 8, !dbg !113
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !113
  store i64 0, ptr %field8, align 8, !dbg !113
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !113
  ret i64 %struct.i64, !dbg !113
}

define i64 @message_queue_is_open(i64 %0) !dbg !114 {
entry:
  %handle = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %handle, align 8, !dbg !113
  %handle1 = load i64, ptr %handle, align 8, !dbg !115, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !115
  %is_open = load i64, ptr %field, align 8, !dbg !115
  ret i64 %is_open, !dbg !115
}

define i64 @message_queue_was_closed(i64 %0) !dbg !116 {
entry:
  %handle = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %handle, align 8, !dbg !115
  %handle1 = load i64, ptr %handle, align 8, !dbg !117, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !117
  %was_closed = load i64, ptr %field, align 8, !dbg !117
  ret i64 %was_closed, !dbg !117
}

define i64 @message_queue_open(i64 %0) !dbg !118 {
entry:
  %handle = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %handle, align 8, !dbg !117
  %handle1 = load i64, ptr %handle, align 8, !dbg !117, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !117
  %is_open = load i64, ptr %field, align 8, !dbg !117
  %cond = trunc i64 %is_open to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret i64 2, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %handle2 = load i64, ptr %handle, align 8, !dbg !119, !tbaa !5
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !119
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !119
  %was_closed = load i64, ptr %field4, align 8, !dbg !119
  %cond5 = trunc i64 %was_closed to i1, !dbg !119
  br i1 %cond5, label %then6, label %else7, !dbg !119

then6:                                            ; preds = %merge
  ret i64 3, !dbg !120

else7:                                            ; preds = %merge
  br label %merge8, !dbg !120

merge8:                                           ; preds = %else7
  %handle9 = load i64, ptr %handle, align 8, !dbg !121, !tbaa !5
  %s.ptr10 = inttoptr i64 %handle9 to ptr, !dbg !121
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !121
  store i64 1, ptr %field11, align 8, !dbg !121
  ret i64 0, !dbg !122
}

define i64 @message_queue_close(i64 %0) !dbg !123 {
entry:
  %handle = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %handle, align 8, !dbg !122
  %handle1 = load i64, ptr %handle, align 8, !dbg !122, !tbaa !5
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !122
  %is_open = load i64, ptr %field, align 8, !dbg !122
  %not.cmp = icmp eq i64 %is_open, 0, !dbg !122
  %not = zext i1 %not.cmp to i64, !dbg !122
  %cond = trunc i64 %not to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  ret i64 3, !dbg !124

else:                                             ; preds = %entry
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  %handle2 = load i64, ptr %handle, align 8, !dbg !125, !tbaa !5
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !125
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !125
  store i64 0, ptr %field4, align 8, !dbg !125
  %handle5 = load i64, ptr %handle, align 8, !dbg !126, !tbaa !5
  %s.ptr6 = inttoptr i64 %handle5 to ptr, !dbg !126
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !126
  store i64 1, ptr %field7, align 8, !dbg !126
  ret i64 0, !dbg !127
}

define i64 @message_queue_validate(i64 %0) !dbg !128 {
entry:
  %config = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %config, align 8, !dbg !127
  %config1 = load i64, ptr %config, align 8, !dbg !127, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %name = load i64, ptr %field, align 8, !dbg !127
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !127
  %cond = trunc i64 %streq to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 5, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !129, !tbaa !5
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !129
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !129
  %max_messages = load i64, ptr %field4, align 8, !dbg !129
  %eq = icmp eq i64 %max_messages, 0, !dbg !129
  %eq.i64 = zext i1 %eq to i64, !dbg !129
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !129
  br i1 %cond5, label %then6, label %else7, !dbg !129

then6:                                            ; preds = %merge
  ret i64 5, !dbg !130

else7:                                            ; preds = %merge
  br label %merge8, !dbg !130

merge8:                                           ; preds = %else7
  %config9 = load i64, ptr %config, align 8, !dbg !130, !tbaa !5
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !130
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !130
  %max_message_size = load i64, ptr %field11, align 8, !dbg !130
  %eq12 = icmp eq i64 %max_message_size, 0, !dbg !130
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !130
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !130
  br i1 %cond14, label %then15, label %else16, !dbg !130

then15:                                           ; preds = %merge8
  ret i64 7, !dbg !131

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !131

merge17:                                          ; preds = %else16
  ret i64 0, !dbg !132
}

define i64 @SignalKind.Interrupt() {
entry:
  ret i64 0, !dbg !132
}

define i64 @SignalKind.Terminate() {
entry:
  ret i64 1, !dbg !132
}

define i64 @SignalKind.UserDefined1() {
entry:
  ret i64 2, !dbg !132
}

define i64 @SignalKind.UserDefined2() {
entry:
  ret i64 3, !dbg !132
}

define i64 @SignalKind.Child() {
entry:
  ret i64 4, !dbg !132
}

define i64 @SignalKind.Alarm() {
entry:
  ret i64 5, !dbg !132
}

define i64 @SignalKind.Hangup() {
entry:
  ret i64 6, !dbg !132
}

define i64 @SignalKind.Pipe() {
entry:
  ret i64 7, !dbg !132
}

define i64 @signal_kind_name(i64 %0) !dbg !133 {
entry:
  %kind = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %kind, align 8, !dbg !132
  %kind1 = load i64, ptr %kind, align 8, !dbg !132, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !132
  store i64 0, ptr %match.res, align 8, !dbg !132
  %tag = and i64 %kind1, 255, !dbg !132
  %match.cmp = icmp eq i64 %tag, 0, !dbg !132
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !132

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !134
  ret i64 %match.val, !dbg !134

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !135

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !135
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !135

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !136

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !136
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !136

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !137

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !137
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !137

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !138

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !138
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !138

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !139

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !139
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !139

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !140

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !140
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !140

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !141

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !141
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !141

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !134
}

define i64 @SignalDisposition.Default() {
entry:
  ret i64 0, !dbg !134
}

define i64 @SignalDisposition.Ignore() {
entry:
  ret i64 1, !dbg !134
}

define i64 @SignalDisposition.Handle() {
entry:
  ret i64 2, !dbg !134
}

define i64 @SignalDisposition.Block() {
entry:
  ret i64 3, !dbg !134
}

define i64 @signal_disposition_name(i64 %0) !dbg !142 {
entry:
  %d = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %d, align 8, !dbg !134
  %d1 = load i64, ptr %d, align 8, !dbg !134, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res, align 8, !dbg !134
  %tag = and i64 %d1, 255, !dbg !134
  %match.cmp = icmp eq i64 %tag, 0, !dbg !134
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !134

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !143
  ret i64 %match.val, !dbg !143

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !144

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !144
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !144

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !145

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !145
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !145

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !146

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !146
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !146

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !143
}

define i64 @SignalHandler.__field_get_signal(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  %signal = load i64, ptr %f.ptr, align 8, !dbg !143
  ret i64 %signal, !dbg !143
}

define i64 @SignalHandler.__field_set_signal(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  store i64 %1, ptr %f.ptr, align 8, !dbg !143
  ret i64 0, !dbg !143
}

define i64 @SignalHandler.__field_get_disposition(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !143
  %disposition = load i64, ptr %f.ptr, align 8, !dbg !143
  ret i64 %disposition, !dbg !143
}

define i64 @SignalHandler.__field_set_disposition(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !143
  store i64 %1, ptr %f.ptr, align 8, !dbg !143
  ret i64 0, !dbg !143
}

define i64 @SignalHandler.__field_get_handler_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !143
  %handler_name = load i64, ptr %f.ptr, align 8, !dbg !143
  ret i64 %handler_name, !dbg !143
}

define i64 @SignalHandler.__field_set_handler_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !143
  store i64 %1, ptr %f.ptr, align 8, !dbg !143
  ret i64 0, !dbg !143
}

define i64 @SignalHandler.__field_get_registered(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !143
  %registered = load i64, ptr %f.ptr, align 8, !dbg !143
  ret i64 %registered, !dbg !143
}

define i64 @SignalHandler.__field_set_registered(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !143
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !143
  store i64 %1, ptr %f.ptr, align 8, !dbg !143
  ret i64 0, !dbg !143
}

define i64 @signal_handler_new(i64 %0, i64 %1, i64 %2) !dbg !147 {
entry:
  %signal = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %signal, align 8, !dbg !143
  %disposition = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %disposition, align 8, !dbg !143
  %name = alloca i64, align 8, !dbg !143
  store i64 %2, ptr %name, align 8, !dbg !143
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !148
  %signal1 = load i64, ptr %signal, align 8, !dbg !148, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !148
  store i64 %signal1, ptr %field, align 8, !dbg !148
  %disposition2 = load i64, ptr %disposition, align 8, !dbg !148, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !148
  store i64 %disposition2, ptr %field3, align 8, !dbg !148
  %name4 = load i64, ptr %name, align 8, !dbg !148, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !148
  store i64 %name4, ptr %field5, align 8, !dbg !148
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !148
  store i64 0, ptr %field6, align 8, !dbg !148
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !148
  ret i64 %struct.i64, !dbg !148
}

define i64 @signal_handler_registered(i64 %0) !dbg !149 {
entry:
  %handler = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %handler, align 8, !dbg !148
  %handler1 = load i64, ptr %handler, align 8, !dbg !150, !tbaa !5
  %s.ptr = inttoptr i64 %handler1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !150
  %registered = load i64, ptr %field, align 8, !dbg !150
  ret i64 %registered, !dbg !150
}

define i64 @signal_register(i64 %0) !dbg !151 {
entry:
  %handler = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %handler, align 8, !dbg !150
  %handler1 = load i64, ptr %handler, align 8, !dbg !150, !tbaa !5
  %s.ptr = inttoptr i64 %handler1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !150
  %registered = load i64, ptr %field, align 8, !dbg !150
  %cond = trunc i64 %registered to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  ret i64 2, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %handler2 = load i64, ptr %handler, align 8, !dbg !152, !tbaa !5
  %s.ptr3 = inttoptr i64 %handler2 to ptr, !dbg !152
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !152
  %disposition = load i64, ptr %field4, align 8, !dbg !152
  %match.res = alloca i64, align 8, !dbg !152
  store i64 0, ptr %match.res, align 8, !dbg !152
  %tag = and i64 %disposition, 255, !dbg !152
  %match.cmp = icmp eq i64 %tag, 3, !dbg !152
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !152

match.end:                                        ; preds = %match.arm5
  %match.val = load i64, ptr %match.res, align 8, !dbg !153
  %handler6 = load i64, ptr %handler, align 8, !dbg !154, !tbaa !5
  %s.ptr7 = inttoptr i64 %handler6 to ptr, !dbg !154
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !154
  store i64 1, ptr %field8, align 8, !dbg !154
  ret i64 0, !dbg !155

match.arm:                                        ; preds = %merge
  ret i64 9, !dbg !153

match.next:                                       ; preds = %merge
  br label %match.arm5, !dbg !153

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !153
}

define i64 @signal_unregister(i64 %0) !dbg !156 {
entry:
  %handler = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %handler, align 8, !dbg !155
  %handler1 = load i64, ptr %handler, align 8, !dbg !155, !tbaa !5
  %s.ptr = inttoptr i64 %handler1 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !155
  %registered = load i64, ptr %field, align 8, !dbg !155
  %not.cmp = icmp eq i64 %registered, 0, !dbg !155
  %not = zext i1 %not.cmp to i64, !dbg !155
  %cond = trunc i64 %not to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  ret i64 1, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %handler2 = load i64, ptr %handler, align 8, !dbg !158, !tbaa !5
  %s.ptr3 = inttoptr i64 %handler2 to ptr, !dbg !158
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !158
  store i64 0, ptr %field4, align 8, !dbg !158
  ret i64 0, !dbg !159
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/ipc/ipc_transport.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ipc_transport_error_name", linkageName: "ipc_transport_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 36, column: 52, scope: !2)
!10 = !DILocation(line: 26, column: 37, scope: !2)
!11 = !DILocation(line: 27, column: 45, scope: !2)
!12 = !DILocation(line: 28, column: 44, scope: !2)
!13 = !DILocation(line: 29, column: 46, scope: !2)
!14 = !DILocation(line: 30, column: 45, scope: !2)
!15 = !DILocation(line: 31, column: 46, scope: !2)
!16 = !DILocation(line: 32, column: 44, scope: !2)
!17 = !DILocation(line: 33, column: 47, scope: !2)
!18 = !DILocation(line: 34, column: 42, scope: !2)
!19 = !DILocation(line: 35, column: 46, scope: !2)
!20 = distinct !DISubprogram(name: "pipe_mode_name", linkageName: "pipe_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 54, column: 33, scope: !20)
!22 = !DILocation(line: 52, column: 32, scope: !20)
!23 = !DILocation(line: 53, column: 33, scope: !20)
!24 = distinct !DISubprogram(name: "pipe_state_name", linkageName: "pipe_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 70, column: 31, scope: !24)
!26 = !DILocation(line: 67, column: 32, scope: !24)
!27 = !DILocation(line: 68, column: 29, scope: !24)
!28 = !DILocation(line: 69, column: 31, scope: !24)
!29 = distinct !DISubprogram(name: "pipe_config_default", linkageName: "pipe_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 91, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "pipe_config_with_buffer_size", linkageName: "pipe_config_with_buffer_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 97, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "pipe_handle_new", linkageName: "pipe_handle_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 103, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "pipe_handle_state", linkageName: "pipe_handle_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 109, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "pipe_handle_force_state", linkageName: "pipe_handle_force_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 113, column: 18, scope: !37)
!39 = distinct !DISubprogram(name: "pipe_open", linkageName: "pipe_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 123, column: 16, scope: !39)
!41 = !DILocation(line: 119, column: 26, scope: !39)
!42 = !DILocation(line: 120, column: 13, scope: !39)
!43 = !DILocation(line: 122, column: 29, scope: !39)
!44 = distinct !DISubprogram(name: "pipe_close", linkageName: "pipe_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 138, column: 16, scope: !44)
!46 = !DILocation(line: 130, column: 26, scope: !44)
!47 = !DILocation(line: 131, column: 13, scope: !44)
!48 = !DILocation(line: 134, column: 26, scope: !44)
!49 = !DILocation(line: 135, column: 13, scope: !44)
!50 = !DILocation(line: 137, column: 31, scope: !44)
!51 = distinct !DISubprogram(name: "pipe_validate", linkageName: "pipe_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 144, column: 9, scope: !51)
!53 = !DILocation(line: 147, column: 9, scope: !51)
!54 = !DILocation(line: 150, column: 9, scope: !51)
!55 = !DILocation(line: 152, column: 5, scope: !51)
!56 = distinct !DISubprogram(name: "socket_kind_name", linkageName: "socket_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 167, column: 34, scope: !56)
!58 = !DILocation(line: 166, column: 32, scope: !56)
!59 = distinct !DISubprogram(name: "socket_state_name", linkageName: "socket_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 185, column: 33, scope: !59)
!61 = !DILocation(line: 181, column: 34, scope: !59)
!62 = !DILocation(line: 182, column: 32, scope: !59)
!63 = !DILocation(line: 183, column: 36, scope: !59)
!64 = !DILocation(line: 184, column: 36, scope: !59)
!65 = distinct !DISubprogram(name: "unix_socket_config_default", linkageName: "unix_socket_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 208, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "unix_socket_config_with_kind", linkageName: "unix_socket_config_with_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 215, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "unix_socket_new", linkageName: "unix_socket_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 222, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "unix_socket_state", linkageName: "unix_socket_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 228, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "unix_socket_bind", linkageName: "unix_socket_bind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 237, column: 16, scope: !73)
!75 = !DILocation(line: 234, column: 26, scope: !73)
!76 = !DILocation(line: 235, column: 13, scope: !73)
!77 = distinct !DISubprogram(name: "unix_socket_listen", linkageName: "unix_socket_listen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 243, column: 34, scope: !77)
!79 = !DILocation(line: 251, column: 16, scope: !77)
!80 = !DILocation(line: 248, column: 26, scope: !77)
!81 = !DILocation(line: 249, column: 13, scope: !77)
!82 = distinct !DISubprogram(name: "unix_socket_accept", linkageName: "unix_socket_accept", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 262, column: 16, scope: !82)
!84 = !DILocation(line: 258, column: 26, scope: !82)
!85 = !DILocation(line: 259, column: 35, scope: !82)
!86 = !DILocation(line: 260, column: 13, scope: !82)
!87 = distinct !DISubprogram(name: "unix_socket_connect", linkageName: "unix_socket_connect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 279, column: 16, scope: !87)
!89 = !DILocation(line: 269, column: 26, scope: !87)
!90 = !DILocation(line: 270, column: 35, scope: !87)
!91 = !DILocation(line: 271, column: 13, scope: !87)
!92 = !DILocation(line: 274, column: 26, scope: !87)
!93 = !DILocation(line: 275, column: 35, scope: !87)
!94 = !DILocation(line: 276, column: 13, scope: !87)
!95 = !DILocation(line: 278, column: 36, scope: !87)
!96 = distinct !DISubprogram(name: "unix_socket_close", linkageName: "unix_socket_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 289, column: 13, scope: !96)
!98 = !DILocation(line: 285, column: 33, scope: !96)
!99 = !DILocation(line: 287, column: 26, scope: !96)
!100 = !DILocation(line: 288, column: 35, scope: !96)
!101 = distinct !DISubprogram(name: "message_priority_name", linkageName: "message_priority_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 310, column: 39, scope: !101)
!103 = !DILocation(line: 307, column: 34, scope: !101)
!104 = !DILocation(line: 308, column: 37, scope: !101)
!105 = !DILocation(line: 309, column: 35, scope: !101)
!106 = distinct !DISubprogram(name: "message_queue_config_default", linkageName: "message_queue_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 333, column: 5, scope: !106)
!108 = distinct !DISubprogram(name: "message_queue_config_with_max_messages", linkageName: "message_queue_config_with_max_messages", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 340, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "message_queue_config_with_max_message_size", linkageName: "message_queue_config_with_max_message_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 348, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "message_queue_new", linkageName: "message_queue_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 355, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "message_queue_is_open", linkageName: "message_queue_is_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 361, column: 5, scope: !114)
!116 = distinct !DISubprogram(name: "message_queue_was_closed", linkageName: "message_queue_was_closed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 365, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "message_queue_open", linkageName: "message_queue_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 370, column: 9, scope: !118)
!120 = !DILocation(line: 373, column: 9, scope: !118)
!121 = !DILocation(line: 375, column: 20, scope: !118)
!122 = !DILocation(line: 376, column: 5, scope: !118)
!123 = distinct !DISubprogram(name: "message_queue_close", linkageName: "message_queue_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = !DILocation(line: 381, column: 9, scope: !123)
!125 = !DILocation(line: 383, column: 20, scope: !123)
!126 = !DILocation(line: 384, column: 23, scope: !123)
!127 = !DILocation(line: 385, column: 5, scope: !123)
!128 = distinct !DISubprogram(name: "message_queue_validate", linkageName: "message_queue_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 390, column: 9, scope: !128)
!130 = !DILocation(line: 393, column: 9, scope: !128)
!131 = !DILocation(line: 396, column: 9, scope: !128)
!132 = !DILocation(line: 398, column: 5, scope: !128)
!133 = distinct !DISubprogram(name: "signal_kind_name", linkageName: "signal_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 425, column: 30, scope: !133)
!135 = !DILocation(line: 418, column: 35, scope: !133)
!136 = !DILocation(line: 419, column: 35, scope: !133)
!137 = !DILocation(line: 420, column: 38, scope: !133)
!138 = !DILocation(line: 421, column: 38, scope: !133)
!139 = !DILocation(line: 422, column: 31, scope: !133)
!140 = !DILocation(line: 423, column: 31, scope: !133)
!141 = !DILocation(line: 424, column: 32, scope: !133)
!142 = distinct !DISubprogram(name: "signal_disposition_name", linkageName: "signal_disposition_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 441, column: 38, scope: !142)
!144 = !DILocation(line: 438, column: 40, scope: !142)
!145 = !DILocation(line: 439, column: 39, scope: !142)
!146 = !DILocation(line: 440, column: 39, scope: !142)
!147 = distinct !DISubprogram(name: "signal_handler_new", linkageName: "signal_handler_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 454, column: 5, scope: !147)
!149 = distinct !DISubprogram(name: "signal_handler_registered", linkageName: "signal_handler_registered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 460, column: 5, scope: !149)
!151 = distinct !DISubprogram(name: "signal_register", linkageName: "signal_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 465, column: 9, scope: !151)
!153 = !DILocation(line: 468, column: 38, scope: !151)
!154 = !DILocation(line: 471, column: 24, scope: !151)
!155 = !DILocation(line: 472, column: 5, scope: !151)
!156 = distinct !DISubprogram(name: "signal_unregister", linkageName: "signal_unregister", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 477, column: 9, scope: !156)
!158 = !DILocation(line: 479, column: 24, scope: !156)
!159 = !DILocation(line: 480, column: 5, scope: !156)
