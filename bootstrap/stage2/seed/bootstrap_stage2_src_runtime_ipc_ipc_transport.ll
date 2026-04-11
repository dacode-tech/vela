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

declare void @println(ptr)

declare void @eprintln(ptr)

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

define ptr @ipc_transport_error_name(i64 %0) !dbg !2 {
entry:
  %e = alloca i64, align 8
  store i64 %0, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %e1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next28
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !10
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !10

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !11
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !11

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !12
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !12

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !13
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !13

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !14
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !14

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !15
  br i1 %match.cmp30, label %match.arm29, label %match.end, !dbg !15

match.arm29:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define i64 @PipeMode.ReadOnly() {
entry:
  ret i64 0, !dbg !5
}

define i64 @PipeMode.WriteOnly() {
entry:
  ret i64 1, !dbg !5
}

define i64 @PipeMode.ReadWrite() {
entry:
  ret i64 2, !dbg !5
}

define ptr @pipe_mode_name(i64 %0) !dbg !16 {
entry:
  %m = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %m, align 8, !dbg !5
  %m1 = load i64, ptr %m, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %m1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !17
}

define i64 @PipeState.Created() {
entry:
  ret i64 0, !dbg !17
}

define i64 @PipeState.Open() {
entry:
  ret i64 1, !dbg !17
}

define i64 @PipeState.Closed() {
entry:
  ret i64 2, !dbg !17
}

define i64 @PipeState.Broken() {
entry:
  ret i64 3, !dbg !17
}

define ptr @pipe_state_name(i64 %0) !dbg !20 {
entry:
  %s = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %s, align 8, !dbg !17
  %s1 = load i64, ptr %s, align 8, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %s1, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !21
}

define i64 @PipeConfig.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %name, !dbg !21
}

define i64 @PipeConfig.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeConfig.__field_get_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %mode = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %mode, !dbg !21
}

define i64 @PipeConfig.__field_set_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeConfig.__field_get_buffer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  %buffer_size = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %buffer_size, !dbg !21
}

define i64 @PipeConfig.__field_set_buffer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeConfig.__field_get_blocking(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %blocking, !dbg !21
}

define i64 @PipeConfig.__field_set_blocking(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeConfig.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %timeout_ms, !dbg !21
}

define i64 @PipeConfig.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeHandle.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %config = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %config, !dbg !21
}

define i64 @PipeHandle.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeHandle.__field_get_handle_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %handle_id = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %handle_id, !dbg !21
}

define i64 @PipeHandle.__field_set_handle_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeHandle.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  %state = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %state, !dbg !21
}

define i64 @PipeHandle.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeHandle.__field_get_bytes_written(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  %bytes_written = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %bytes_written, !dbg !21
}

define i64 @PipeHandle.__field_set_bytes_written(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @PipeHandle.__field_get_bytes_read(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  %bytes_read = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %bytes_read, !dbg !21
}

define i64 @PipeHandle.__field_set_bytes_read(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define ptr @pipe_config_default(ptr %0) !dbg !25 {
entry:
  %name = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %name, align 8, !dbg !21
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %name1 = load ptr, ptr %name, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %v.i64, ptr %field, align 8, !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 2, ptr %field2, align 8, !dbg !26
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 4096, ptr %field3, align 8, !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 1, ptr %field4, align 8, !dbg !26
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !26
  store i64 5000, ptr %field5, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26
}

declare noalias ptr @malloc(i32)

define ptr @pipe_config_with_buffer_size(ptr %0, i64 %1) !dbg !27 {
entry:
  %config = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %config, align 8, !dbg !26
  %buffer_size = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %buffer_size, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %config1 = load ptr, ptr %config, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %name = load i64, ptr %field, align 8, !dbg !28
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %name, ptr %field2, align 8, !dbg !28
  %config3 = load ptr, ptr %config, align 8, !dbg !28
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !28
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !28
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !28
  %mode = load i64, ptr %field6, align 8, !dbg !28
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %mode, ptr %field7, align 8, !dbg !28
  %buffer_size8 = load i64, ptr %buffer_size, align 8, !dbg !28
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 %buffer_size8, ptr %field9, align 8, !dbg !28
  %config10 = load ptr, ptr %config, align 8, !dbg !28
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !28
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !28
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !28
  %blocking = load i64, ptr %field13, align 8, !dbg !28
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 %blocking, ptr %field14, align 8, !dbg !28
  %config15 = load ptr, ptr %config, align 8, !dbg !28
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !28
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !28
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !28
  %timeout_ms = load i64, ptr %field18, align 8, !dbg !28
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 %timeout_ms, ptr %field19, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

define ptr @pipe_handle_new(ptr %0, i64 %1) !dbg !29 {
entry:
  %config = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %config, align 8, !dbg !28
  %id = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %id, align 8, !dbg !28
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %config1 = load ptr, ptr %config, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %v.i64, ptr %field, align 8, !dbg !30
  %id2 = load i64, ptr %id, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %id2, ptr %field3, align 8, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 0, ptr %field4, align 8, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 0, ptr %field5, align 8, !dbg !30
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 0, ptr %field6, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

define i64 @pipe_handle_state(ptr %0) !dbg !31 {
entry:
  %handle = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %handle, align 8, !dbg !30
  %handle1 = load ptr, ptr %handle, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !32
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !32
  %state = load i64, ptr %field, align 8, !dbg !32
  ret i64 %state, !dbg !32
}

define void @pipe_handle_force_state(ptr %0, i64 %1) !dbg !33 {
entry:
  %handle = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %handle, align 8, !dbg !32
  %state = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %state, align 8, !dbg !32
  %state1 = load i64, ptr %state, align 8, !dbg !34
  %handle2 = load ptr, ptr %handle, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %handle2 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !34
  store i64 %state1, ptr %field, align 8, !dbg !34
  ret void, !dbg !34
}

define i64 @pipe_open(ptr %0) !dbg !35 {
entry:
  %handle = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %handle, align 8, !dbg !34
  %handle1 = load ptr, ptr %handle, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !34
  %state = load i64, ptr %field, align 8, !dbg !34
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %tag = and i64 %state, 255, !dbg !34
  %match.cmp = icmp eq i64 %tag, 0, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  ret i64 %match.val, !dbg !36

match.arm:                                        ; preds = %entry
  %handle2 = load ptr, ptr %handle, align 8, !dbg !37
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !37
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !37
  store i64 1, ptr %field5, align 8, !dbg !37
  ret i64 0, !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !38

match.arm6:                                       ; preds = %match.next
  ret i64 2, !dbg !39

match.next8:                                      ; preds = %match.next
  br label %match.arm9, !dbg !39

match.arm9:                                       ; preds = %match.next8
  ret i64 1, !dbg !36
}

define i64 @pipe_close(ptr %0) !dbg !40 {
entry:
  %handle = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %handle, align 8, !dbg !36
  %handle1 = load ptr, ptr %handle, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !36
  %state = load i64, ptr %field, align 8, !dbg !36
  %match.res = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res, align 8, !dbg !36
  %tag = and i64 %state, 255, !dbg !36
  %match.cmp = icmp eq i64 %tag, 1, !dbg !36
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !36

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  ret i64 %match.val, !dbg !41

match.arm:                                        ; preds = %entry
  %handle2 = load ptr, ptr %handle, align 8, !dbg !42
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !42
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !42
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !42
  store i64 2, ptr %field5, align 8, !dbg !42
  ret i64 0, !dbg !43

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 3, !dbg !43
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !43

match.arm6:                                       ; preds = %match.next
  %handle9 = load ptr, ptr %handle, align 8, !dbg !44
  %v.i6410 = ptrtoint ptr %handle9 to i64, !dbg !44
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !44
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !44
  store i64 2, ptr %field12, align 8, !dbg !44
  ret i64 0, !dbg !45

match.next8:                                      ; preds = %match.next
  %match.cmp14 = icmp eq i64 %tag, 2, !dbg !45
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !45

match.arm13:                                      ; preds = %match.next8
  ret i64 3, !dbg !46

match.next15:                                     ; preds = %match.next8
  br label %match.arm16, !dbg !46

match.arm16:                                      ; preds = %match.next15
  ret i64 1, !dbg !41
}

define i64 @pipe_validate(ptr %0) !dbg !47 {
entry:
  %config = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %config, align 8, !dbg !41
  %config1 = load ptr, ptr %config, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !41
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %name = load i64, ptr %field, align 8, !dbg !41
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !41
  %cond = trunc i64 %streq to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 5, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !48
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !48
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !48
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !48
  %name6 = load i64, ptr %field5, align 8, !dbg !48
  %call = call i64 @len(i64 %name6), !dbg !48
  %gt = icmp sgt i64 %call, 255, !dbg !48
  %gt.i64 = zext i1 %gt to i64, !dbg !48
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !48
  br i1 %cond7, label %then8, label %else9, !dbg !48

then8:                                            ; preds = %merge
  ret i64 6, !dbg !49

else9:                                            ; preds = %merge
  br label %merge10, !dbg !49

merge10:                                          ; preds = %else9
  %config11 = load ptr, ptr %config, align 8, !dbg !49
  %v.i6412 = ptrtoint ptr %config11 to i64, !dbg !49
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !49
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !49
  %buffer_size = load i64, ptr %field14, align 8, !dbg !49
  %eq = icmp eq i64 %buffer_size, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond15, label %then16, label %else17, !dbg !49

then16:                                           ; preds = %merge10
  ret i64 7, !dbg !50

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !50

merge18:                                          ; preds = %else17
  ret i64 0, !dbg !51
}

declare i64 @str_eq(ptr, ptr)

declare i64 @len(ptr)

define i64 @SocketKind.Stream() {
entry:
  ret i64 0, !dbg !51
}

define i64 @SocketKind.Datagram() {
entry:
  ret i64 1, !dbg !51
}

define ptr @socket_kind_name(i64 %0) !dbg !52 {
entry:
  %k = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %k, align 8, !dbg !51
  %k1 = load i64, ptr %k, align 8, !dbg !51
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %k1, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 0, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !54

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !54
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !54

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !53
}

define i64 @SocketState.Unbound() {
entry:
  ret i64 0, !dbg !53
}

define i64 @SocketState.Bound() {
entry:
  ret i64 1, !dbg !53
}

define i64 @SocketState.Listening() {
entry:
  ret i64 2, !dbg !53
}

define i64 @SocketState.Connected() {
entry:
  ret i64 3, !dbg !53
}

define i64 @SocketState.Closed() {
entry:
  ret i64 4, !dbg !53
}

define ptr @socket_state_name(i64 %0) !dbg !55 {
entry:
  %s = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %s, align 8, !dbg !53
  %s1 = load i64, ptr %s, align 8, !dbg !53
  %match.res = alloca i64, align 8, !dbg !53
  store i64 0, ptr %match.res, align 8, !dbg !53
  %tag = and i64 %s1, 255, !dbg !53
  %match.cmp = icmp eq i64 %tag, 0, !dbg !53
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !53

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !56
  ret ptr %ret.ptr, !dbg !56

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !57

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !57
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !57

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !58

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !58
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !58

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !59

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !59
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !59

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !60

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !60
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !60

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !56
}

define i64 @UnixSocketConfig.__field_get_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !56
  %path = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %path, !dbg !56
}

define i64 @UnixSocketConfig.__field_set_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketConfig.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !56
  %kind = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %kind, !dbg !56
}

define i64 @UnixSocketConfig.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketConfig.__field_get_backlog(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !56
  %backlog = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %backlog, !dbg !56
}

define i64 @UnixSocketConfig.__field_set_backlog(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketConfig.__field_get_buffer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !56
  %buffer_size = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %buffer_size, !dbg !56
}

define i64 @UnixSocketConfig.__field_set_buffer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketConfig.__field_get_blocking(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !56
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %blocking, !dbg !56
}

define i64 @UnixSocketConfig.__field_set_blocking(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketConfig.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !56
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %timeout_ms, !dbg !56
}

define i64 @UnixSocketConfig.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketHandle.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !56
  %config = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %config, !dbg !56
}

define i64 @UnixSocketHandle.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketHandle.__field_get_handle_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !56
  %handle_id = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %handle_id, !dbg !56
}

define i64 @UnixSocketHandle.__field_set_handle_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketHandle.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !56
  %state = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %state, !dbg !56
}

define i64 @UnixSocketHandle.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketHandle.__field_get_peer_connected(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !56
  %peer_connected = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %peer_connected, !dbg !56
}

define i64 @UnixSocketHandle.__field_set_peer_connected(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketHandle.__field_get_messages_sent(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !56
  %messages_sent = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %messages_sent, !dbg !56
}

define i64 @UnixSocketHandle.__field_set_messages_sent(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define i64 @UnixSocketHandle.__field_get_messages_received(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !56
  %messages_received = load i64, ptr %f.ptr, align 8, !dbg !56
  ret i64 %messages_received, !dbg !56
}

define i64 @UnixSocketHandle.__field_set_messages_received(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !56
  store i64 %1, ptr %f.ptr, align 8, !dbg !56
  ret i64 0, !dbg !56
}

define ptr @unix_socket_config_default(ptr %0) !dbg !61 {
entry:
  %path = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %path, align 8, !dbg !56
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %path1 = load ptr, ptr %path, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !62
  store i64 %v.i64, ptr %field, align 8, !dbg !62
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !62
  store i64 0, ptr %field2, align 8, !dbg !62
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !62
  store i64 128, ptr %field3, align 8, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !62
  store i64 8192, ptr %field4, align 8, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !62
  store i64 1, ptr %field5, align 8, !dbg !62
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !62
  store i64 10000, ptr %field6, align 8, !dbg !62
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !62
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !62
  ret ptr %ret.ptr, !dbg !62
}

define ptr @unix_socket_config_with_kind(ptr %0, i64 %1) !dbg !63 {
entry:
  %config = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %config, align 8, !dbg !62
  %kind = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %kind, align 8, !dbg !62
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %config1 = load ptr, ptr %config, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  %path = load i64, ptr %field, align 8, !dbg !64
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %path, ptr %field2, align 8, !dbg !64
  %kind3 = load i64, ptr %kind, align 8, !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 %kind3, ptr %field4, align 8, !dbg !64
  %config5 = load ptr, ptr %config, align 8, !dbg !64
  %v.i646 = ptrtoint ptr %config5 to i64, !dbg !64
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !64
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !64
  %backlog = load i64, ptr %field8, align 8, !dbg !64
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 %backlog, ptr %field9, align 8, !dbg !64
  %config10 = load ptr, ptr %config, align 8, !dbg !64
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !64
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !64
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !64
  %buffer_size = load i64, ptr %field13, align 8, !dbg !64
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 %buffer_size, ptr %field14, align 8, !dbg !64
  %config15 = load ptr, ptr %config, align 8, !dbg !64
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !64
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !64
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !64
  %blocking = load i64, ptr %field18, align 8, !dbg !64
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !64
  store i64 %blocking, ptr %field19, align 8, !dbg !64
  %config20 = load ptr, ptr %config, align 8, !dbg !64
  %v.i6421 = ptrtoint ptr %config20 to i64, !dbg !64
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !64
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !64
  %timeout_ms = load i64, ptr %field23, align 8, !dbg !64
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !64
  store i64 %timeout_ms, ptr %field24, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !64
  ret ptr %ret.ptr, !dbg !64
}

define ptr @unix_socket_new(ptr %0, i64 %1) !dbg !65 {
entry:
  %config = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %config, align 8, !dbg !64
  %id = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %id, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %config1 = load ptr, ptr %config, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %v.i64, ptr %field, align 8, !dbg !66
  %id2 = load i64, ptr %id, align 8, !dbg !66
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %id2, ptr %field3, align 8, !dbg !66
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 0, ptr %field4, align 8, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 0, ptr %field5, align 8, !dbg !66
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !66
  store i64 0, ptr %field6, align 8, !dbg !66
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !66
  store i64 0, ptr %field7, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66
}

define i64 @unix_socket_state(ptr %0) !dbg !67 {
entry:
  %handle = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %handle, align 8, !dbg !66
  %handle1 = load ptr, ptr %handle, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  %state = load i64, ptr %field, align 8, !dbg !68
  ret i64 %state, !dbg !68
}

define i64 @unix_socket_bind(ptr %0) !dbg !69 {
entry:
  %handle = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %handle, align 8, !dbg !68
  %handle1 = load ptr, ptr %handle, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  %state = load i64, ptr %field, align 8, !dbg !68
  %match.res = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res, align 8, !dbg !68
  %tag = and i64 %state, 255, !dbg !68
  %match.cmp = icmp eq i64 %tag, 0, !dbg !68
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !68

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !70
  ret i64 %match.val, !dbg !70

match.arm:                                        ; preds = %entry
  %handle2 = load ptr, ptr %handle, align 8, !dbg !71
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !71
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !71
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !71
  store i64 1, ptr %field5, align 8, !dbg !71
  ret i64 0, !dbg !72

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !72

match.arm6:                                       ; preds = %match.next
  ret i64 1, !dbg !70
}

define i64 @unix_socket_listen(ptr %0) !dbg !73 {
entry:
  %handle = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %handle, align 8, !dbg !70
  %handle1 = load ptr, ptr %handle, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !70
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  %config = load i64, ptr %field, align 8, !dbg !70
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !70
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !70
  %kind = load i64, ptr %field3, align 8, !dbg !70
  %match.res = alloca i64, align 8, !dbg !70
  store i64 0, ptr %match.res, align 8, !dbg !70
  %tag = and i64 %kind, 255, !dbg !70
  %match.cmp = icmp eq i64 %tag, 1, !dbg !70
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !70

match.end:                                        ; preds = %match.arm4
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  %handle5 = load ptr, ptr %handle, align 8, !dbg !74
  %v.i646 = ptrtoint ptr %handle5 to i64, !dbg !74
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !74
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !74
  %state = load i64, ptr %field8, align 8, !dbg !74
  %match.res9 = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res9, align 8, !dbg !74
  %tag10 = and i64 %state, 255, !dbg !74
  %match.cmp13 = icmp eq i64 %tag10, 1, !dbg !74
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !74

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !74

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !74

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !74

match.end11:                                      ; No predecessors!
  %match.val20 = load i64, ptr %match.res9, align 8, !dbg !75
  ret i64 %match.val20, !dbg !75

match.arm12:                                      ; preds = %match.end
  %handle15 = load ptr, ptr %handle, align 8, !dbg !76
  %v.i6416 = ptrtoint ptr %handle15 to i64, !dbg !76
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !76
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !76
  store i64 2, ptr %field18, align 8, !dbg !76
  ret i64 0, !dbg !77

match.next14:                                     ; preds = %match.end
  br label %match.arm19, !dbg !77

match.arm19:                                      ; preds = %match.next14
  ret i64 1, !dbg !75
}

define i64 @unix_socket_accept(ptr %0) !dbg !78 {
entry:
  %handle = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %handle, align 8, !dbg !75
  %handle1 = load ptr, ptr %handle, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !75
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !75
  %state = load i64, ptr %field, align 8, !dbg !75
  %match.res = alloca i64, align 8, !dbg !75
  store i64 0, ptr %match.res, align 8, !dbg !75
  %tag = and i64 %state, 255, !dbg !75
  %match.cmp = icmp eq i64 %tag, 2, !dbg !75
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !75

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !79
  ret i64 %match.val, !dbg !79

match.arm:                                        ; preds = %entry
  %handle2 = load ptr, ptr %handle, align 8, !dbg !80
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !80
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !80
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !80
  store i64 3, ptr %field5, align 8, !dbg !80
  %handle6 = load ptr, ptr %handle, align 8, !dbg !81
  %v.i647 = ptrtoint ptr %handle6 to i64, !dbg !81
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !81
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !81
  store i64 1, ptr %field9, align 8, !dbg !81
  ret i64 0, !dbg !82

match.next:                                       ; preds = %entry
  br label %match.arm10, !dbg !82

match.arm10:                                      ; preds = %match.next
  ret i64 1, !dbg !79
}

define i64 @unix_socket_connect(ptr %0) !dbg !83 {
entry:
  %handle = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %handle, align 8, !dbg !79
  %handle1 = load ptr, ptr %handle, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %state = load i64, ptr %field, align 8, !dbg !79
  %match.res = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res, align 8, !dbg !79
  %tag = and i64 %state, 255, !dbg !79
  %match.cmp = icmp eq i64 %tag, 0, !dbg !79
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !79

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  ret i64 %match.val, !dbg !84

match.arm:                                        ; preds = %entry
  %handle2 = load ptr, ptr %handle, align 8, !dbg !85
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !85
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !85
  store i64 3, ptr %field5, align 8, !dbg !85
  %handle6 = load ptr, ptr %handle, align 8, !dbg !86
  %v.i647 = ptrtoint ptr %handle6 to i64, !dbg !86
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !86
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !86
  store i64 1, ptr %field9, align 8, !dbg !86
  ret i64 0, !dbg !87

match.next:                                       ; preds = %entry
  %match.cmp11 = icmp eq i64 %tag, 1, !dbg !87
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !87

match.arm10:                                      ; preds = %match.next
  %handle13 = load ptr, ptr %handle, align 8, !dbg !88
  %v.i6414 = ptrtoint ptr %handle13 to i64, !dbg !88
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !88
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !88
  store i64 3, ptr %field16, align 8, !dbg !88
  %handle17 = load ptr, ptr %handle, align 8, !dbg !89
  %v.i6418 = ptrtoint ptr %handle17 to i64, !dbg !89
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !89
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !89
  store i64 1, ptr %field20, align 8, !dbg !89
  ret i64 0, !dbg !90

match.next12:                                     ; preds = %match.next
  %match.cmp22 = icmp eq i64 %tag, 3, !dbg !90
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !90

match.arm21:                                      ; preds = %match.next12
  ret i64 2, !dbg !91

match.next23:                                     ; preds = %match.next12
  br label %match.arm24, !dbg !91

match.arm24:                                      ; preds = %match.next23
  ret i64 1, !dbg !84
}

define i64 @unix_socket_close(ptr %0) !dbg !92 {
entry:
  %handle = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %handle, align 8, !dbg !84
  %handle1 = load ptr, ptr %handle, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !84
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !84
  %state = load i64, ptr %field, align 8, !dbg !84
  %match.res = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res, align 8, !dbg !84
  %tag = and i64 %state, 255, !dbg !84
  %match.cmp = icmp eq i64 %tag, 4, !dbg !84
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !84

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !93
  ret i64 %match.val, !dbg !93

match.arm:                                        ; preds = %entry
  ret i64 3, !dbg !94

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !94

match.arm2:                                       ; preds = %match.next
  %handle3 = load ptr, ptr %handle, align 8, !dbg !95
  %v.i644 = ptrtoint ptr %handle3 to i64, !dbg !95
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !95
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !95
  store i64 4, ptr %field6, align 8, !dbg !95
  %handle7 = load ptr, ptr %handle, align 8, !dbg !96
  %v.i648 = ptrtoint ptr %handle7 to i64, !dbg !96
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !96
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !96
  store i64 0, ptr %field10, align 8, !dbg !96
  ret i64 0, !dbg !93
}

define i64 @MessagePriority.Low() {
entry:
  ret i64 0, !dbg !93
}

define i64 @MessagePriority.Normal() {
entry:
  ret i64 1, !dbg !93
}

define i64 @MessagePriority.High() {
entry:
  ret i64 2, !dbg !93
}

define i64 @MessagePriority.Critical() {
entry:
  ret i64 3, !dbg !93
}

define ptr @message_priority_name(i64 %0) !dbg !97 {
entry:
  %p = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %p, align 8, !dbg !93
  %p1 = load i64, ptr %p, align 8, !dbg !93
  %match.res = alloca i64, align 8, !dbg !93
  store i64 0, ptr %match.res, align 8, !dbg !93
  %tag = and i64 %p1, 255, !dbg !93
  %match.cmp = icmp eq i64 %tag, 0, !dbg !93
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !93

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !98
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !98
  ret ptr %ret.ptr, !dbg !98

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !99

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !99
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !99

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !100

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !100
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !100

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !101

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !101
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !101

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !98
}

define i64 @MessageQueueConfig.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !98
  %name = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %name, !dbg !98
}

define i64 @MessageQueueConfig.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueConfig.__field_get_max_messages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !98
  %max_messages = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %max_messages, !dbg !98
}

define i64 @MessageQueueConfig.__field_set_max_messages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueConfig.__field_get_max_message_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !98
  %max_message_size = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %max_message_size, !dbg !98
}

define i64 @MessageQueueConfig.__field_set_max_message_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueConfig.__field_get_blocking(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !98
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %blocking, !dbg !98
}

define i64 @MessageQueueConfig.__field_set_blocking(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueConfig.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !98
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %timeout_ms, !dbg !98
}

define i64 @MessageQueueConfig.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueHandle.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !98
  %config = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %config, !dbg !98
}

define i64 @MessageQueueHandle.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueHandle.__field_get_handle_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !98
  %handle_id = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %handle_id, !dbg !98
}

define i64 @MessageQueueHandle.__field_set_handle_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueHandle.__field_get_is_open(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !98
  %is_open = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %is_open, !dbg !98
}

define i64 @MessageQueueHandle.__field_set_is_open(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueHandle.__field_get_was_closed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !98
  %was_closed = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %was_closed, !dbg !98
}

define i64 @MessageQueueHandle.__field_set_was_closed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueHandle.__field_get_current_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !98
  %current_depth = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %current_depth, !dbg !98
}

define i64 @MessageQueueHandle.__field_set_current_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueHandle.__field_get_total_sent(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !98
  %total_sent = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %total_sent, !dbg !98
}

define i64 @MessageQueueHandle.__field_set_total_sent(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define i64 @MessageQueueHandle.__field_get_total_received(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !98
  %total_received = load i64, ptr %f.ptr, align 8, !dbg !98
  ret i64 %total_received, !dbg !98
}

define i64 @MessageQueueHandle.__field_set_total_received(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !98
  store i64 %1, ptr %f.ptr, align 8, !dbg !98
  ret i64 0, !dbg !98
}

define ptr @message_queue_config_default(ptr %0) !dbg !102 {
entry:
  %name = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %name, align 8, !dbg !98
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %name1 = load ptr, ptr %name, align 8, !dbg !103
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !103
  store i64 %v.i64, ptr %field, align 8, !dbg !103
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !103
  store i64 256, ptr %field2, align 8, !dbg !103
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !103
  store i64 8192, ptr %field3, align 8, !dbg !103
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !103
  store i64 1, ptr %field4, align 8, !dbg !103
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !103
  store i64 5000, ptr %field5, align 8, !dbg !103
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !103
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !103
  ret ptr %ret.ptr, !dbg !103
}

define ptr @message_queue_config_with_max_messages(ptr %0, i64 %1) !dbg !104 {
entry:
  %config = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %config, align 8, !dbg !103
  %max_messages = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %max_messages, align 8, !dbg !103
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %config1 = load ptr, ptr %config, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !105
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %name = load i64, ptr %field, align 8, !dbg !105
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 %name, ptr %field2, align 8, !dbg !105
  %max_messages3 = load i64, ptr %max_messages, align 8, !dbg !105
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 %max_messages3, ptr %field4, align 8, !dbg !105
  %config5 = load ptr, ptr %config, align 8, !dbg !105
  %v.i646 = ptrtoint ptr %config5 to i64, !dbg !105
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !105
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !105
  %max_message_size = load i64, ptr %field8, align 8, !dbg !105
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !105
  store i64 %max_message_size, ptr %field9, align 8, !dbg !105
  %config10 = load ptr, ptr %config, align 8, !dbg !105
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !105
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !105
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !105
  %blocking = load i64, ptr %field13, align 8, !dbg !105
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !105
  store i64 %blocking, ptr %field14, align 8, !dbg !105
  %config15 = load ptr, ptr %config, align 8, !dbg !105
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !105
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !105
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !105
  %timeout_ms = load i64, ptr %field18, align 8, !dbg !105
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !105
  store i64 %timeout_ms, ptr %field19, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !105
  ret ptr %ret.ptr, !dbg !105
}

define ptr @message_queue_config_with_max_message_size(ptr %0, i64 %1) !dbg !106 {
entry:
  %config = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %config, align 8, !dbg !105
  %max_message_size = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %max_message_size, align 8, !dbg !105
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %config1 = load ptr, ptr %config, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !107
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %name = load i64, ptr %field, align 8, !dbg !107
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !107
  store i64 %name, ptr %field2, align 8, !dbg !107
  %config3 = load ptr, ptr %config, align 8, !dbg !107
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !107
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !107
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !107
  %max_messages = load i64, ptr %field6, align 8, !dbg !107
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !107
  store i64 %max_messages, ptr %field7, align 8, !dbg !107
  %max_message_size8 = load i64, ptr %max_message_size, align 8, !dbg !107
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !107
  store i64 %max_message_size8, ptr %field9, align 8, !dbg !107
  %config10 = load ptr, ptr %config, align 8, !dbg !107
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !107
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !107
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !107
  %blocking = load i64, ptr %field13, align 8, !dbg !107
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !107
  store i64 %blocking, ptr %field14, align 8, !dbg !107
  %config15 = load ptr, ptr %config, align 8, !dbg !107
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !107
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !107
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !107
  %timeout_ms = load i64, ptr %field18, align 8, !dbg !107
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !107
  store i64 %timeout_ms, ptr %field19, align 8, !dbg !107
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !107
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !107
  ret ptr %ret.ptr, !dbg !107
}

define ptr @message_queue_new(ptr %0, i64 %1) !dbg !108 {
entry:
  %config = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %config, align 8, !dbg !107
  %id = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %id, align 8, !dbg !107
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %config1 = load ptr, ptr %config, align 8, !dbg !109
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !109
  store i64 %v.i64, ptr %field, align 8, !dbg !109
  %id2 = load i64, ptr %id, align 8, !dbg !109
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !109
  store i64 %id2, ptr %field3, align 8, !dbg !109
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !109
  store i64 0, ptr %field4, align 8, !dbg !109
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !109
  store i64 0, ptr %field5, align 8, !dbg !109
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !109
  store i64 0, ptr %field6, align 8, !dbg !109
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !109
  store i64 0, ptr %field7, align 8, !dbg !109
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !109
  store i64 0, ptr %field8, align 8, !dbg !109
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !109
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !109
  ret ptr %ret.ptr, !dbg !109
}

define i1 @message_queue_is_open(ptr %0) !dbg !110 {
entry:
  %handle = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %handle, align 8, !dbg !109
  %handle1 = load ptr, ptr %handle, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !111
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !111
  %is_open = load i64, ptr %field, align 8, !dbg !111
  %r.i1 = trunc i64 %is_open to i1, !dbg !111
  ret i1 %r.i1, !dbg !111
}

define i1 @message_queue_was_closed(ptr %0) !dbg !112 {
entry:
  %handle = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %handle, align 8, !dbg !111
  %handle1 = load ptr, ptr %handle, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !113
  %was_closed = load i64, ptr %field, align 8, !dbg !113
  %r.i1 = trunc i64 %was_closed to i1, !dbg !113
  ret i1 %r.i1, !dbg !113
}

define i64 @message_queue_open(ptr %0) !dbg !114 {
entry:
  %handle = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %handle, align 8, !dbg !113
  %handle1 = load ptr, ptr %handle, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !113
  %is_open = load i64, ptr %field, align 8, !dbg !113
  %cond = trunc i64 %is_open to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i64 2, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %handle2 = load ptr, ptr %handle, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !115
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !115
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !115
  %was_closed = load i64, ptr %field5, align 8, !dbg !115
  %cond6 = trunc i64 %was_closed to i1, !dbg !115
  br i1 %cond6, label %then7, label %else8, !dbg !115

then7:                                            ; preds = %merge
  ret i64 3, !dbg !116

else8:                                            ; preds = %merge
  br label %merge9, !dbg !116

merge9:                                           ; preds = %else8
  %handle10 = load ptr, ptr %handle, align 8, !dbg !117
  %v.i6411 = ptrtoint ptr %handle10 to i64, !dbg !117
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !117
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !117
  store i64 1, ptr %field13, align 8, !dbg !117
  ret i64 0, !dbg !118
}

define i64 @message_queue_close(ptr %0) !dbg !119 {
entry:
  %handle = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %handle, align 8, !dbg !118
  %handle1 = load ptr, ptr %handle, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !118
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !118
  %is_open = load i64, ptr %field, align 8, !dbg !118
  %not.cmp = icmp eq i64 %is_open, 0, !dbg !118
  %not = zext i1 %not.cmp to i64, !dbg !118
  %cond = trunc i64 %not to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  ret i64 3, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %handle2 = load ptr, ptr %handle, align 8, !dbg !121
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !121
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !121
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !121
  store i64 0, ptr %field5, align 8, !dbg !121
  %handle6 = load ptr, ptr %handle, align 8, !dbg !122
  %v.i647 = ptrtoint ptr %handle6 to i64, !dbg !122
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !122
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !122
  store i64 1, ptr %field9, align 8, !dbg !122
  ret i64 0, !dbg !123
}

define i64 @message_queue_validate(ptr %0) !dbg !124 {
entry:
  %config = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %config, align 8, !dbg !123
  %config1 = load ptr, ptr %config, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %name = load i64, ptr %field, align 8, !dbg !123
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !123
  %cond = trunc i64 %streq to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 5, !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !125
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !125
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !125
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !125
  %max_messages = load i64, ptr %field5, align 8, !dbg !125
  %eq = icmp eq i64 %max_messages, 0, !dbg !125
  %eq.i64 = zext i1 %eq to i64, !dbg !125
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !125
  br i1 %cond6, label %then7, label %else8, !dbg !125

then7:                                            ; preds = %merge
  ret i64 5, !dbg !126

else8:                                            ; preds = %merge
  br label %merge9, !dbg !126

merge9:                                           ; preds = %else8
  %config10 = load ptr, ptr %config, align 8, !dbg !126
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !126
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !126
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !126
  %max_message_size = load i64, ptr %field13, align 8, !dbg !126
  %eq14 = icmp eq i64 %max_message_size, 0, !dbg !126
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !126
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !126
  br i1 %cond16, label %then17, label %else18, !dbg !126

then17:                                           ; preds = %merge9
  ret i64 7, !dbg !127

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !127

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !128
}

define i64 @SignalKind.Interrupt() {
entry:
  ret i64 0, !dbg !128
}

define i64 @SignalKind.Terminate() {
entry:
  ret i64 1, !dbg !128
}

define i64 @SignalKind.UserDefined1() {
entry:
  ret i64 2, !dbg !128
}

define i64 @SignalKind.UserDefined2() {
entry:
  ret i64 3, !dbg !128
}

define i64 @SignalKind.Child() {
entry:
  ret i64 4, !dbg !128
}

define i64 @SignalKind.Alarm() {
entry:
  ret i64 5, !dbg !128
}

define i64 @SignalKind.Hangup() {
entry:
  ret i64 6, !dbg !128
}

define i64 @SignalKind.Pipe() {
entry:
  ret i64 7, !dbg !128
}

define ptr @signal_kind_name(i64 %0) !dbg !129 {
entry:
  %kind = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %kind, align 8, !dbg !128
  %kind1 = load i64, ptr %kind, align 8, !dbg !128
  %match.res = alloca i64, align 8, !dbg !128
  store i64 0, ptr %match.res, align 8, !dbg !128
  %tag = and i64 %kind1, 255, !dbg !128
  %match.cmp = icmp eq i64 %tag, 0, !dbg !128
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !128

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !130
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !130
  ret ptr %ret.ptr, !dbg !130

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !131

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !131
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !131

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !132

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !132
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !132

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !133

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !133
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !133

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !134

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !134
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !134

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !135

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !135
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !135

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !136

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !136
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !136

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !137

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !137
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !137

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !130
}

define i64 @SignalDisposition.Default() {
entry:
  ret i64 0, !dbg !130
}

define i64 @SignalDisposition.Ignore() {
entry:
  ret i64 1, !dbg !130
}

define i64 @SignalDisposition.Handle() {
entry:
  ret i64 2, !dbg !130
}

define i64 @SignalDisposition.Block() {
entry:
  ret i64 3, !dbg !130
}

define ptr @signal_disposition_name(i64 %0) !dbg !138 {
entry:
  %d = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %d, align 8, !dbg !130
  %d1 = load i64, ptr %d, align 8, !dbg !130
  %match.res = alloca i64, align 8, !dbg !130
  store i64 0, ptr %match.res, align 8, !dbg !130
  %tag = and i64 %d1, 255, !dbg !130
  %match.cmp = icmp eq i64 %tag, 0, !dbg !130
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !130

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !139
  ret ptr %ret.ptr, !dbg !139

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !140

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !140
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !140

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !141

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !141
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !141

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !142

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !142
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !142

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !139
}

define i64 @SignalHandler.__field_get_signal(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !139
  %signal = load i64, ptr %f.ptr, align 8, !dbg !139
  ret i64 %signal, !dbg !139
}

define i64 @SignalHandler.__field_set_signal(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !139
  store i64 %1, ptr %f.ptr, align 8, !dbg !139
  ret i64 0, !dbg !139
}

define i64 @SignalHandler.__field_get_disposition(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !139
  %disposition = load i64, ptr %f.ptr, align 8, !dbg !139
  ret i64 %disposition, !dbg !139
}

define i64 @SignalHandler.__field_set_disposition(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !139
  store i64 %1, ptr %f.ptr, align 8, !dbg !139
  ret i64 0, !dbg !139
}

define i64 @SignalHandler.__field_get_handler_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !139
  %handler_name = load i64, ptr %f.ptr, align 8, !dbg !139
  ret i64 %handler_name, !dbg !139
}

define i64 @SignalHandler.__field_set_handler_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !139
  store i64 %1, ptr %f.ptr, align 8, !dbg !139
  ret i64 0, !dbg !139
}

define i64 @SignalHandler.__field_get_registered(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !139
  %registered = load i64, ptr %f.ptr, align 8, !dbg !139
  ret i64 %registered, !dbg !139
}

define i64 @SignalHandler.__field_set_registered(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !139
  store i64 %1, ptr %f.ptr, align 8, !dbg !139
  ret i64 0, !dbg !139
}

define ptr @signal_handler_new(i64 %0, i64 %1, ptr %2) !dbg !143 {
entry:
  %signal = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %signal, align 8, !dbg !139
  %disposition = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %disposition, align 8, !dbg !139
  %name = alloca ptr, align 8, !dbg !139
  store ptr %2, ptr %name, align 8, !dbg !139
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !144
  %signal1 = load i64, ptr %signal, align 8, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !144
  store i64 %signal1, ptr %field, align 8, !dbg !144
  %disposition2 = load i64, ptr %disposition, align 8, !dbg !144
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !144
  store i64 %disposition2, ptr %field3, align 8, !dbg !144
  %name4 = load ptr, ptr %name, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %name4 to i64, !dbg !144
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !144
  store i64 %v.i64, ptr %field5, align 8, !dbg !144
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !144
  store i64 0, ptr %field6, align 8, !dbg !144
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !144
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !144
  ret ptr %ret.ptr, !dbg !144
}

define i1 @signal_handler_registered(ptr %0) !dbg !145 {
entry:
  %handler = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %handler, align 8, !dbg !144
  %handler1 = load ptr, ptr %handler, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %handler1 to i64, !dbg !146
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !146
  %registered = load i64, ptr %field, align 8, !dbg !146
  %r.i1 = trunc i64 %registered to i1, !dbg !146
  ret i1 %r.i1, !dbg !146
}

define i64 @signal_register(ptr %0) !dbg !147 {
entry:
  %handler = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %handler, align 8, !dbg !146
  %handler1 = load ptr, ptr %handler, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %handler1 to i64, !dbg !146
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !146
  %registered = load i64, ptr %field, align 8, !dbg !146
  %cond = trunc i64 %registered to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  ret i64 2, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %handler2 = load ptr, ptr %handler, align 8, !dbg !148
  %v.i643 = ptrtoint ptr %handler2 to i64, !dbg !148
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !148
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !148
  %disposition = load i64, ptr %field5, align 8, !dbg !148
  %match.res = alloca i64, align 8, !dbg !148
  store i64 0, ptr %match.res, align 8, !dbg !148
  %tag = and i64 %disposition, 255, !dbg !148
  %match.cmp = icmp eq i64 %tag, 3, !dbg !148
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !148

match.end:                                        ; preds = %match.arm6
  %match.val = load i64, ptr %match.res, align 8, !dbg !149
  %handler7 = load ptr, ptr %handler, align 8, !dbg !150
  %v.i648 = ptrtoint ptr %handler7 to i64, !dbg !150
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !150
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !150
  store i64 1, ptr %field10, align 8, !dbg !150
  ret i64 0, !dbg !151

match.arm:                                        ; preds = %merge
  ret i64 9, !dbg !149

match.next:                                       ; preds = %merge
  br label %match.arm6, !dbg !149

match.arm6:                                       ; preds = %match.next
  br label %match.end, !dbg !149
}

define i64 @signal_unregister(ptr %0) !dbg !152 {
entry:
  %handler = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %handler, align 8, !dbg !151
  %handler1 = load ptr, ptr %handler, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %handler1 to i64, !dbg !151
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !151
  %registered = load i64, ptr %field, align 8, !dbg !151
  %not.cmp = icmp eq i64 %registered, 0, !dbg !151
  %not = zext i1 %not.cmp to i64, !dbg !151
  %cond = trunc i64 %not to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  ret i64 1, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %handler2 = load ptr, ptr %handler, align 8, !dbg !154
  %v.i643 = ptrtoint ptr %handler2 to i64, !dbg !154
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !154
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !154
  store i64 0, ptr %field5, align 8, !dbg !154
  ret i64 0, !dbg !155
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/ipc/ipc_transport.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ipc_transport_error_name", linkageName: "ipc_transport_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 36, column: 52, scope: !2)
!6 = !DILocation(line: 26, column: 37, scope: !2)
!7 = !DILocation(line: 27, column: 45, scope: !2)
!8 = !DILocation(line: 28, column: 44, scope: !2)
!9 = !DILocation(line: 29, column: 46, scope: !2)
!10 = !DILocation(line: 30, column: 45, scope: !2)
!11 = !DILocation(line: 31, column: 46, scope: !2)
!12 = !DILocation(line: 32, column: 44, scope: !2)
!13 = !DILocation(line: 33, column: 47, scope: !2)
!14 = !DILocation(line: 34, column: 42, scope: !2)
!15 = !DILocation(line: 35, column: 46, scope: !2)
!16 = distinct !DISubprogram(name: "pipe_mode_name", linkageName: "pipe_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 54, column: 33, scope: !16)
!18 = !DILocation(line: 52, column: 32, scope: !16)
!19 = !DILocation(line: 53, column: 33, scope: !16)
!20 = distinct !DISubprogram(name: "pipe_state_name", linkageName: "pipe_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 70, column: 31, scope: !20)
!22 = !DILocation(line: 67, column: 32, scope: !20)
!23 = !DILocation(line: 68, column: 29, scope: !20)
!24 = !DILocation(line: 69, column: 31, scope: !20)
!25 = distinct !DISubprogram(name: "pipe_config_default", linkageName: "pipe_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 91, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "pipe_config_with_buffer_size", linkageName: "pipe_config_with_buffer_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 97, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "pipe_handle_new", linkageName: "pipe_handle_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 103, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "pipe_handle_state", linkageName: "pipe_handle_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 109, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "pipe_handle_force_state", linkageName: "pipe_handle_force_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 113, column: 18, scope: !33)
!35 = distinct !DISubprogram(name: "pipe_open", linkageName: "pipe_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 123, column: 16, scope: !35)
!37 = !DILocation(line: 119, column: 26, scope: !35)
!38 = !DILocation(line: 120, column: 13, scope: !35)
!39 = !DILocation(line: 122, column: 29, scope: !35)
!40 = distinct !DISubprogram(name: "pipe_close", linkageName: "pipe_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 138, column: 16, scope: !40)
!42 = !DILocation(line: 130, column: 26, scope: !40)
!43 = !DILocation(line: 131, column: 13, scope: !40)
!44 = !DILocation(line: 134, column: 26, scope: !40)
!45 = !DILocation(line: 135, column: 13, scope: !40)
!46 = !DILocation(line: 137, column: 31, scope: !40)
!47 = distinct !DISubprogram(name: "pipe_validate", linkageName: "pipe_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 144, column: 9, scope: !47)
!49 = !DILocation(line: 147, column: 9, scope: !47)
!50 = !DILocation(line: 150, column: 9, scope: !47)
!51 = !DILocation(line: 152, column: 5, scope: !47)
!52 = distinct !DISubprogram(name: "socket_kind_name", linkageName: "socket_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 167, column: 34, scope: !52)
!54 = !DILocation(line: 166, column: 32, scope: !52)
!55 = distinct !DISubprogram(name: "socket_state_name", linkageName: "socket_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 185, column: 33, scope: !55)
!57 = !DILocation(line: 181, column: 34, scope: !55)
!58 = !DILocation(line: 182, column: 32, scope: !55)
!59 = !DILocation(line: 183, column: 36, scope: !55)
!60 = !DILocation(line: 184, column: 36, scope: !55)
!61 = distinct !DISubprogram(name: "unix_socket_config_default", linkageName: "unix_socket_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 208, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "unix_socket_config_with_kind", linkageName: "unix_socket_config_with_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 215, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "unix_socket_new", linkageName: "unix_socket_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 222, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "unix_socket_state", linkageName: "unix_socket_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 228, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "unix_socket_bind", linkageName: "unix_socket_bind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 237, column: 16, scope: !69)
!71 = !DILocation(line: 234, column: 26, scope: !69)
!72 = !DILocation(line: 235, column: 13, scope: !69)
!73 = distinct !DISubprogram(name: "unix_socket_listen", linkageName: "unix_socket_listen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 243, column: 34, scope: !73)
!75 = !DILocation(line: 251, column: 16, scope: !73)
!76 = !DILocation(line: 248, column: 26, scope: !73)
!77 = !DILocation(line: 249, column: 13, scope: !73)
!78 = distinct !DISubprogram(name: "unix_socket_accept", linkageName: "unix_socket_accept", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 262, column: 16, scope: !78)
!80 = !DILocation(line: 258, column: 26, scope: !78)
!81 = !DILocation(line: 259, column: 35, scope: !78)
!82 = !DILocation(line: 260, column: 13, scope: !78)
!83 = distinct !DISubprogram(name: "unix_socket_connect", linkageName: "unix_socket_connect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 279, column: 16, scope: !83)
!85 = !DILocation(line: 269, column: 26, scope: !83)
!86 = !DILocation(line: 270, column: 35, scope: !83)
!87 = !DILocation(line: 271, column: 13, scope: !83)
!88 = !DILocation(line: 274, column: 26, scope: !83)
!89 = !DILocation(line: 275, column: 35, scope: !83)
!90 = !DILocation(line: 276, column: 13, scope: !83)
!91 = !DILocation(line: 278, column: 36, scope: !83)
!92 = distinct !DISubprogram(name: "unix_socket_close", linkageName: "unix_socket_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 289, column: 13, scope: !92)
!94 = !DILocation(line: 285, column: 33, scope: !92)
!95 = !DILocation(line: 287, column: 26, scope: !92)
!96 = !DILocation(line: 288, column: 35, scope: !92)
!97 = distinct !DISubprogram(name: "message_priority_name", linkageName: "message_priority_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 310, column: 39, scope: !97)
!99 = !DILocation(line: 307, column: 34, scope: !97)
!100 = !DILocation(line: 308, column: 37, scope: !97)
!101 = !DILocation(line: 309, column: 35, scope: !97)
!102 = distinct !DISubprogram(name: "message_queue_config_default", linkageName: "message_queue_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 333, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "message_queue_config_with_max_messages", linkageName: "message_queue_config_with_max_messages", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 340, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "message_queue_config_with_max_message_size", linkageName: "message_queue_config_with_max_message_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 348, column: 5, scope: !106)
!108 = distinct !DISubprogram(name: "message_queue_new", linkageName: "message_queue_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 355, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "message_queue_is_open", linkageName: "message_queue_is_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 361, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "message_queue_was_closed", linkageName: "message_queue_was_closed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 365, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "message_queue_open", linkageName: "message_queue_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 370, column: 9, scope: !114)
!116 = !DILocation(line: 373, column: 9, scope: !114)
!117 = !DILocation(line: 375, column: 20, scope: !114)
!118 = !DILocation(line: 376, column: 5, scope: !114)
!119 = distinct !DISubprogram(name: "message_queue_close", linkageName: "message_queue_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = !DILocation(line: 381, column: 9, scope: !119)
!121 = !DILocation(line: 383, column: 20, scope: !119)
!122 = !DILocation(line: 384, column: 23, scope: !119)
!123 = !DILocation(line: 385, column: 5, scope: !119)
!124 = distinct !DISubprogram(name: "message_queue_validate", linkageName: "message_queue_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 390, column: 9, scope: !124)
!126 = !DILocation(line: 393, column: 9, scope: !124)
!127 = !DILocation(line: 396, column: 9, scope: !124)
!128 = !DILocation(line: 398, column: 5, scope: !124)
!129 = distinct !DISubprogram(name: "signal_kind_name", linkageName: "signal_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 425, column: 30, scope: !129)
!131 = !DILocation(line: 418, column: 35, scope: !129)
!132 = !DILocation(line: 419, column: 35, scope: !129)
!133 = !DILocation(line: 420, column: 38, scope: !129)
!134 = !DILocation(line: 421, column: 38, scope: !129)
!135 = !DILocation(line: 422, column: 31, scope: !129)
!136 = !DILocation(line: 423, column: 31, scope: !129)
!137 = !DILocation(line: 424, column: 32, scope: !129)
!138 = distinct !DISubprogram(name: "signal_disposition_name", linkageName: "signal_disposition_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 441, column: 38, scope: !138)
!140 = !DILocation(line: 438, column: 40, scope: !138)
!141 = !DILocation(line: 439, column: 39, scope: !138)
!142 = !DILocation(line: 440, column: 39, scope: !138)
!143 = distinct !DISubprogram(name: "signal_handler_new", linkageName: "signal_handler_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 454, column: 5, scope: !143)
!145 = distinct !DISubprogram(name: "signal_handler_registered", linkageName: "signal_handler_registered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = !DILocation(line: 460, column: 5, scope: !145)
!147 = distinct !DISubprogram(name: "signal_register", linkageName: "signal_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 465, column: 9, scope: !147)
!149 = !DILocation(line: 468, column: 38, scope: !147)
!150 = !DILocation(line: 471, column: 24, scope: !147)
!151 = !DILocation(line: 472, column: 5, scope: !147)
!152 = distinct !DISubprogram(name: "signal_unregister", linkageName: "signal_unregister", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 477, column: 9, scope: !152)
!154 = !DILocation(line: 479, column: 24, scope: !152)
!155 = !DILocation(line: 480, column: 5, scope: !152)
