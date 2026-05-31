; ModuleID = 'bootstrap/stage2/src/runtime/ipc/ipc_types.vl'
source_filename = "bootstrap/stage2/src/runtime/ipc/ipc_types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"not_found\00" }>
@.vstr.2 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"permission_denied\00" }>
@.vstr.3 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"invalid_argument\00" }>
@.vstr.4 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"already_exists\00" }>
@.vstr.5 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"out_of_memory\00" }>
@.vstr.6 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"connection_closed\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"timeout\00" }>
@.vstr.8 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"interrupted\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"io_error\00" }>
@.vstr.10 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"platform_not_supported\00" }>
@.vstr.11 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"buffer_overflow\00" }>
@.vstr.12 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"serialization_failed\00" }>
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"read_only\00" }>
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"read_write\00" }>
@.vstr.15 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"copy_on_write\00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"unnamed_shm\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"unmapped\00" }>
@.vstr.18 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"mapped_locked\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mapped\00" }>
@.vstr.20 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"shared_memory\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"named_pipe\00" }>
@.vstr.22 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"unix_socket\00" }>
@.vstr.23 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"message_queue\00" }>
@.vstr.24 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"hardware_mailbox\00" }>
@.vstr.25 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unnamed_channel\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"disconnected\00" }>
@.vstr.27 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"connected_sender\00" }>
@.vstr.28 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"connected_receiver\00" }>
@.vstr.29 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"shm_open\00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Fs\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mkfifo\00" }>
@.vstr.34 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Fs\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Net\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"mq_open\00" }>
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Syscall\00" }>
@.vstr.41 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.45 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"shm_open\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Fs\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mkfifo\00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Fs\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Net\00" }>
@.vstr.53 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.60 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"CreateFileMapping\00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Fs\00" }>
@.vstr.62 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.63 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"CreateNamedPipe\00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Fs\00" }>
@.vstr.65 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.66 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.69 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.72 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.73 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.74 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bare_metal\00" }>
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.77 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bare_metal\00" }>
@.vstr.78 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.79 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.80 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bare_metal\00" }>
@.vstr.81 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.82 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.83 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bare_metal\00" }>
@.vstr.84 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.85 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.86 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bare_metal\00" }>
@.vstr.87 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"mailbox_send\00" }>
@.vstr.88 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Syscall\00" }>
@.vstr.89 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.90 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.91 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.92 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.93 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.94 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.95 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.96 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.97 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.99 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.100 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.102 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.103 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @eprintln(i64)

define i64 @IpcError.None() {
entry:
  ret i64 0
}

define i64 @IpcError.NotFound() {
entry:
  ret i64 1
}

define i64 @IpcError.PermissionDenied() {
entry:
  ret i64 2
}

define i64 @IpcError.InvalidArgument() {
entry:
  ret i64 3
}

define i64 @IpcError.AlreadyExists() {
entry:
  ret i64 4
}

define i64 @IpcError.OutOfMemory() {
entry:
  ret i64 5
}

define i64 @IpcError.ConnectionClosed() {
entry:
  ret i64 6
}

define i64 @IpcError.Timeout() {
entry:
  ret i64 7
}

define i64 @IpcError.Interrupted() {
entry:
  ret i64 8
}

define i64 @IpcError.IoError() {
entry:
  ret i64 9
}

define i64 @IpcError.PlatformNotSupported() {
entry:
  ret i64 10
}

define i64 @IpcError.BufferOverflow() {
entry:
  ret i64 11
}

define i64 @IpcError.SerializationFailed() {
entry:
  ret i64 12
}

define i64 @ipc_error_name(i64 %0) !dbg !2 {
entry:
  %e = alloca i64, align 8
  store i64 %0, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %e1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next34
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !14

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !14
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !14

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !15

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !15
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !15

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !16

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !16
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !16

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !17

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !17
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !17

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !18

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !18
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !18

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !19

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !19
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !19

match.arm29:                                      ; preds = %match.next28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !20

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !20
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !20

match.arm32:                                      ; preds = %match.next31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !21

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !21
  br i1 %match.cmp36, label %match.arm35, label %match.end, !dbg !21

match.arm35:                                      ; preds = %match.next34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !9
}

define i64 @ipc_error_is_fatal(i64 %0) !dbg !22 {
entry:
  %e = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %e, align 8, !dbg !9
  %e1 = load i64, ptr %e, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %e1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 %match.val, !dbg !23

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !24

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !24
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !24

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !25

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 7, !dbg !25
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !25

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !26

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 8, !dbg !26
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !26

match.arm8:                                       ; preds = %match.next7
  ret i64 0, !dbg !27

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !27
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !27

match.arm11:                                      ; preds = %match.next10
  ret i64 0, !dbg !28

match.next13:                                     ; preds = %match.next10
  br label %match.arm14, !dbg !28

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !23
}

define i64 @SharedMemoryMode.ReadOnly() {
entry:
  ret i64 0, !dbg !23
}

define i64 @SharedMemoryMode.ReadWrite() {
entry:
  ret i64 1, !dbg !23
}

define i64 @SharedMemoryMode.CopyOnWrite() {
entry:
  ret i64 2, !dbg !23
}

define i64 @shared_memory_mode_name(i64 %0) !dbg !29 {
entry:
  %m = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %m, align 8, !dbg !23
  %m1 = load i64, ptr %m, align 8, !dbg !23, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !23
  store i64 0, ptr %match.res, align 8, !dbg !23
  %tag = and i64 %m1, 255, !dbg !23
  %match.cmp = icmp eq i64 %tag, 0, !dbg !23
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !23

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !30
  ret i64 %match.val, !dbg !30

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !31

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !31

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !32

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !32

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !30
}

define i64 @SharedMemoryConfig.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %name = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %name, !dbg !30
}

define i64 @SharedMemoryConfig.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryConfig.__field_get_size_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  %size_bytes = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %size_bytes, !dbg !30
}

define i64 @SharedMemoryConfig.__field_set_size_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryConfig.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  %mode = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %mode, !dbg !30
}

define i64 @SharedMemoryConfig.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryConfig.__field_get_arena_backed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  %arena_backed = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %arena_backed, !dbg !30
}

define i64 @SharedMemoryConfig.__field_set_arena_backed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryConfig.__field_get_max_readers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  %max_readers = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %max_readers, !dbg !30
}

define i64 @SharedMemoryConfig.__field_set_max_readers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryConfig.__field_get_max_writers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  %max_writers = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %max_writers, !dbg !30
}

define i64 @SharedMemoryConfig.__field_set_max_writers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryRegion.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %config = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %config, !dbg !30
}

define i64 @SharedMemoryRegion.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryRegion.__field_get_region_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  %region_id = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %region_id, !dbg !30
}

define i64 @SharedMemoryRegion.__field_set_region_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryRegion.__field_get_ref_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  %ref_count = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %ref_count, !dbg !30
}

define i64 @SharedMemoryRegion.__field_set_ref_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryRegion.__field_get_is_mapped(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  %is_mapped = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %is_mapped, !dbg !30
}

define i64 @SharedMemoryRegion.__field_set_is_mapped(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryRegion.__field_get_write_locked(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  %write_locked = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %write_locked, !dbg !30
}

define i64 @SharedMemoryRegion.__field_set_write_locked(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @SharedMemoryRegion.__field_get_validated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  %validated = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %validated, !dbg !30
}

define i64 @SharedMemoryRegion.__field_set_validated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @shared_memory_config_default() !dbg !33 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !34
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 4096, ptr %field1, align 8, !dbg !34
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 1, ptr %field2, align 8, !dbg !34
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 0, ptr %field3, align 8, !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 8, ptr %field4, align 8, !dbg !34
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !34
  store i64 1, ptr %field5, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  ret i64 %struct.i64, !dbg !34
}

declare noalias ptr @malloc(i32)

define i64 @shared_memory_region_new(i64 %0, i64 %1) !dbg !35 {
entry:
  %config = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %config, align 8, !dbg !34
  %id = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %id, align 8, !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %config1 = load i64, ptr %config, align 8, !dbg !36, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %config1, ptr %field, align 8, !dbg !36
  %id2 = load i64, ptr %id, align 8, !dbg !36, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 %id2, ptr %field3, align 8, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 0, ptr %field4, align 8, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !36
  store i64 0, ptr %field5, align 8, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !36
  store i64 0, ptr %field6, align 8, !dbg !36
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !36
  store i64 0, ptr %field7, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  ret i64 %struct.i64, !dbg !36
}

define i64 @shared_memory_validate(i64 %0) !dbg !37 {
entry:
  %region = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %region, align 8, !dbg !36
  %region1 = load i64, ptr %region, align 8, !dbg !38, !tbaa !5
  %s.ptr = inttoptr i64 %region1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !38
  store i64 0, ptr %field, align 8, !dbg !38
  %region2 = load i64, ptr %region, align 8, !dbg !38, !tbaa !5
  %s.ptr3 = inttoptr i64 %region2 to ptr, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !38
  %config = load i64, ptr %field4, align 8, !dbg !38
  %s.ptr5 = inttoptr i64 %config to ptr, !dbg !38
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !38
  %size_bytes = load i64, ptr %field6, align 8, !dbg !38
  %eq = icmp eq i64 %size_bytes, 0, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 3, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %region7 = load i64, ptr %region, align 8, !dbg !39, !tbaa !5
  %s.ptr8 = inttoptr i64 %region7 to ptr, !dbg !39
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !39
  %config10 = load i64, ptr %field9, align 8, !dbg !39
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !39
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !39
  %mode = load i64, ptr %field12, align 8, !dbg !39
  %match.res = alloca i64, align 8, !dbg !39
  store i64 0, ptr %match.res, align 8, !dbg !39
  %tag = and i64 %mode, 255, !dbg !39
  %match.cmp = icmp eq i64 %tag, 0, !dbg !39
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !39

match.end:                                        ; preds = %match.arm39, %merge38, %merge22
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  %region40 = load i64, ptr %region, align 8, !dbg !40, !tbaa !5
  %s.ptr41 = inttoptr i64 %region40 to ptr, !dbg !40
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !40
  %config43 = load i64, ptr %field42, align 8, !dbg !40
  %s.ptr44 = inttoptr i64 %config43 to ptr, !dbg !40
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !40
  %max_readers = load i64, ptr %field45, align 8, !dbg !40
  %eq46 = icmp eq i64 %max_readers, 0, !dbg !40
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !40
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !40
  br i1 %cond48, label %then49, label %else50, !dbg !40

match.arm:                                        ; preds = %merge
  %region13 = load i64, ptr %region, align 8, !dbg !39, !tbaa !5
  %s.ptr14 = inttoptr i64 %region13 to ptr, !dbg !39
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !39
  %config16 = load i64, ptr %field15, align 8, !dbg !39
  %s.ptr17 = inttoptr i64 %config16 to ptr, !dbg !39
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 5, !dbg !39
  %max_writers = load i64, ptr %field18, align 8, !dbg !39
  %gt = icmp sgt i64 %max_writers, 0, !dbg !39
  %gt.i64 = zext i1 %gt to i64, !dbg !39
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !39
  br i1 %cond19, label %then20, label %else21, !dbg !39

match.next:                                       ; preds = %merge
  %match.cmp24 = icmp eq i64 %tag, 2, !dbg !41
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !41

then20:                                           ; preds = %match.arm
  ret i64 3, !dbg !41

else21:                                           ; preds = %match.arm
  br label %merge22, !dbg !41

merge22:                                          ; preds = %else21
  store i64 0, ptr %match.res, align 8, !dbg !41
  br label %match.end, !dbg !41

match.arm23:                                      ; preds = %match.next
  %region26 = load i64, ptr %region, align 8, !dbg !41, !tbaa !5
  %s.ptr27 = inttoptr i64 %region26 to ptr, !dbg !41
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !41
  %config29 = load i64, ptr %field28, align 8, !dbg !41
  %s.ptr30 = inttoptr i64 %config29 to ptr, !dbg !41
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 5, !dbg !41
  %max_writers32 = load i64, ptr %field31, align 8, !dbg !41
  %gt33 = icmp sgt i64 %max_writers32, 1, !dbg !41
  %gt.i6434 = zext i1 %gt33 to i64, !dbg !41
  %cond35 = trunc i64 %gt.i6434 to i1, !dbg !41
  br i1 %cond35, label %then36, label %else37, !dbg !41

match.next25:                                     ; preds = %match.next
  br label %match.arm39, !dbg !40

then36:                                           ; preds = %match.arm23
  ret i64 3, !dbg !40

else37:                                           ; preds = %match.arm23
  br label %merge38, !dbg !40

merge38:                                          ; preds = %else37
  store i64 0, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.arm39:                                      ; preds = %match.next25
  br label %match.end, !dbg !40

then49:                                           ; preds = %match.end
  ret i64 3, !dbg !42

else50:                                           ; preds = %match.end
  br label %merge51, !dbg !42

merge51:                                          ; preds = %else50
  %region52 = load i64, ptr %region, align 8, !dbg !43, !tbaa !5
  %s.ptr53 = inttoptr i64 %region52 to ptr, !dbg !43
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 5, !dbg !43
  store i64 1, ptr %field54, align 8, !dbg !43
  ret i64 0, !dbg !44
}

define i64 @shared_memory_map(i64 %0) !dbg !45 {
entry:
  %region = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %region, align 8, !dbg !44
  %region1 = load i64, ptr %region, align 8, !dbg !44, !tbaa !5
  %s.ptr = inttoptr i64 %region1 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !44
  %validated = load i64, ptr %field, align 8, !dbg !44
  %not.cmp = icmp eq i64 %validated, 0, !dbg !44
  %not = zext i1 %not.cmp to i64, !dbg !44
  %cond = trunc i64 %not to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret i64 3, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %region2 = load i64, ptr %region, align 8, !dbg !50, !tbaa !5
  %s.ptr3 = inttoptr i64 %region2 to ptr, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !50
  %config = load i64, ptr %field4, align 8, !dbg !50
  %s.ptr5 = inttoptr i64 %config to ptr, !dbg !50
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !50
  %max_readers = load i64, ptr %field6, align 8, !dbg !50
  %region7 = load i64, ptr %region, align 8, !dbg !50, !tbaa !5
  %s.ptr8 = inttoptr i64 %region7 to ptr, !dbg !50
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !50
  %config10 = load i64, ptr %field9, align 8, !dbg !50
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !50
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !50
  %max_writers = load i64, ptr %field12, align 8, !dbg !50
  %add = add i64 %max_readers, %max_writers, !dbg !50
  %max_maps = alloca i64, align 8, !dbg !50
  store i64 %add, ptr %max_maps, align 8, !dbg !50
    #dbg_declare(ptr %max_maps, !47, !DIExpression(), !51)
  %region13 = load i64, ptr %region, align 8, !dbg !50, !tbaa !5
  %s.ptr14 = inttoptr i64 %region13 to ptr, !dbg !50
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !50
  %ref_count = load i64, ptr %field15, align 8, !dbg !50
  %ge = icmp sge i64 %ref_count, %add, !dbg !50
  %ge.i64 = zext i1 %ge to i64, !dbg !50
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !50
  br i1 %cond16, label %then17, label %else18, !dbg !50

then17:                                           ; preds = %merge
  ret i64 4, !dbg !52

else18:                                           ; preds = %merge
  br label %merge19, !dbg !52

merge19:                                          ; preds = %else18
  %region20 = load i64, ptr %region, align 8, !dbg !53, !tbaa !5
  %s.ptr21 = inttoptr i64 %region20 to ptr, !dbg !53
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !53
  %ref_count23 = load i64, ptr %field22, align 8, !dbg !53
  %add24 = add i64 %ref_count23, 1, !dbg !53
  %region25 = load i64, ptr %region, align 8, !dbg !53, !tbaa !5
  %s.ptr26 = inttoptr i64 %region25 to ptr, !dbg !53
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !53
  store i64 %add24, ptr %field27, align 8, !dbg !53
  %region28 = load i64, ptr %region, align 8, !dbg !53, !tbaa !5
  %s.ptr29 = inttoptr i64 %region28 to ptr, !dbg !53
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !53
  %ref_count31 = load i64, ptr %field30, align 8, !dbg !53
  %gt = icmp sgt i64 %ref_count31, 0, !dbg !53
  %gt.i64 = zext i1 %gt to i64, !dbg !53
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !53
  br i1 %cond32, label %then33, label %else34, !dbg !53

then33:                                           ; preds = %merge19
  %region36 = load i64, ptr %region, align 8, !dbg !54, !tbaa !5
  %s.ptr37 = inttoptr i64 %region36 to ptr, !dbg !54
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !54
  store i64 1, ptr %field38, align 8, !dbg !54
  br label %merge35, !dbg !54

else34:                                           ; preds = %merge19
  br label %merge35, !dbg !54

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !54
  ret i64 0, !dbg !55
}

define i64 @shared_memory_unmap(i64 %0) !dbg !56 {
entry:
  %region = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %region, align 8, !dbg !55
  %region1 = load i64, ptr %region, align 8, !dbg !55, !tbaa !5
  %s.ptr = inttoptr i64 %region1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !55
  %is_mapped = load i64, ptr %field, align 8, !dbg !55
  %not.cmp = icmp eq i64 %is_mapped, 0, !dbg !55
  %not = zext i1 %not.cmp to i64, !dbg !55
  %cond = trunc i64 %not to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret i64 1, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %region2 = load i64, ptr %region, align 8, !dbg !57, !tbaa !5
  %s.ptr3 = inttoptr i64 %region2 to ptr, !dbg !57
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !57
  %write_locked = load i64, ptr %field4, align 8, !dbg !57
  %cond5 = trunc i64 %write_locked to i1, !dbg !57
  br i1 %cond5, label %then6, label %else7, !dbg !57

then6:                                            ; preds = %merge
  ret i64 2, !dbg !58

else7:                                            ; preds = %merge
  br label %merge8, !dbg !58

merge8:                                           ; preds = %else7
  %region9 = load i64, ptr %region, align 8, !dbg !58, !tbaa !5
  %s.ptr10 = inttoptr i64 %region9 to ptr, !dbg !58
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !58
  %ref_count = load i64, ptr %field11, align 8, !dbg !58
  %gt = icmp sgt i64 %ref_count, 0, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond12, label %then13, label %else14, !dbg !58

then13:                                           ; preds = %merge8
  %region16 = load i64, ptr %region, align 8, !dbg !59, !tbaa !5
  %s.ptr17 = inttoptr i64 %region16 to ptr, !dbg !59
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !59
  %ref_count19 = load i64, ptr %field18, align 8, !dbg !59
  %sub = sub i64 %ref_count19, 1, !dbg !59
  %region20 = load i64, ptr %region, align 8, !dbg !59, !tbaa !5
  %s.ptr21 = inttoptr i64 %region20 to ptr, !dbg !59
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !59
  store i64 %sub, ptr %field22, align 8, !dbg !59
  br label %merge15, !dbg !59

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !59

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %sub, %then13 ], [ 0, %else14 ], !dbg !59
  %region23 = load i64, ptr %region, align 8, !dbg !59, !tbaa !5
  %s.ptr24 = inttoptr i64 %region23 to ptr, !dbg !59
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !59
  %ref_count26 = load i64, ptr %field25, align 8, !dbg !59
  %eq = icmp eq i64 %ref_count26, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond27, label %then28, label %else29, !dbg !59

then28:                                           ; preds = %merge15
  %region31 = load i64, ptr %region, align 8, !dbg !60, !tbaa !5
  %s.ptr32 = inttoptr i64 %region31 to ptr, !dbg !60
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !60
  store i64 0, ptr %field33, align 8, !dbg !60
  br label %merge30, !dbg !60

else29:                                           ; preds = %merge15
  br label %merge30, !dbg !60

merge30:                                          ; preds = %else29, %then28
  %ifval34 = phi i64 [ 0, %then28 ], [ 0, %else29 ], !dbg !60
  ret i64 0, !dbg !61
}

define i64 @shared_memory_lock_write(i64 %0) !dbg !62 {
entry:
  %region = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %region, align 8, !dbg !61
  %region1 = load i64, ptr %region, align 8, !dbg !61, !tbaa !5
  %s.ptr = inttoptr i64 %region1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !61
  %is_mapped = load i64, ptr %field, align 8, !dbg !61
  %not.cmp = icmp eq i64 %is_mapped, 0, !dbg !61
  %not = zext i1 %not.cmp to i64, !dbg !61
  %cond = trunc i64 %not to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 1, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %region2 = load i64, ptr %region, align 8, !dbg !63, !tbaa !5
  %s.ptr3 = inttoptr i64 %region2 to ptr, !dbg !63
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !63
  %write_locked = load i64, ptr %field4, align 8, !dbg !63
  %cond5 = trunc i64 %write_locked to i1, !dbg !63
  br i1 %cond5, label %then6, label %else7, !dbg !63

then6:                                            ; preds = %merge
  ret i64 4, !dbg !64

else7:                                            ; preds = %merge
  br label %merge8, !dbg !64

merge8:                                           ; preds = %else7
  %region9 = load i64, ptr %region, align 8, !dbg !64, !tbaa !5
  %s.ptr10 = inttoptr i64 %region9 to ptr, !dbg !64
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !64
  %config = load i64, ptr %field11, align 8, !dbg !64
  %s.ptr12 = inttoptr i64 %config to ptr, !dbg !64
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !64
  %mode = load i64, ptr %field13, align 8, !dbg !64
  %match.res = alloca i64, align 8, !dbg !64
  store i64 0, ptr %match.res, align 8, !dbg !64
  %tag = and i64 %mode, 255, !dbg !64
  %match.cmp = icmp eq i64 %tag, 0, !dbg !64
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !64

match.end:                                        ; preds = %match.arm14
  %match.val = load i64, ptr %match.res, align 8, !dbg !65
  %region15 = load i64, ptr %region, align 8, !dbg !66, !tbaa !5
  %s.ptr16 = inttoptr i64 %region15 to ptr, !dbg !66
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !66
  store i64 1, ptr %field17, align 8, !dbg !66
  ret i64 0, !dbg !67

match.arm:                                        ; preds = %merge8
  ret i64 2, !dbg !65

match.next:                                       ; preds = %merge8
  br label %match.arm14, !dbg !65

match.arm14:                                      ; preds = %match.next
  br label %match.end, !dbg !65
}

define i64 @shared_memory_unlock_write(i64 %0) !dbg !68 {
entry:
  %region = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %region, align 8, !dbg !67
  %region1 = load i64, ptr %region, align 8, !dbg !67, !tbaa !5
  %s.ptr = inttoptr i64 %region1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !67
  %write_locked = load i64, ptr %field, align 8, !dbg !67
  %not.cmp = icmp eq i64 %write_locked, 0, !dbg !67
  %not = zext i1 %not.cmp to i64, !dbg !67
  %cond = trunc i64 %not to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret i64 1, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %region2 = load i64, ptr %region, align 8, !dbg !70, !tbaa !5
  %s.ptr3 = inttoptr i64 %region2 to ptr, !dbg !70
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !70
  store i64 0, ptr %field4, align 8, !dbg !70
  ret i64 0, !dbg !71
}

define i64 @shared_memory_region_status(i64 %0) !dbg !72 {
entry:
  %region = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %region, align 8, !dbg !71
  %region1 = load i64, ptr %region, align 8, !dbg !71, !tbaa !5
  %s.ptr = inttoptr i64 %region1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !71
  %is_mapped = load i64, ptr %field, align 8, !dbg !71
  %not.cmp = icmp eq i64 %is_mapped, 0, !dbg !71
  %not = zext i1 %not.cmp to i64, !dbg !71
  %cond = trunc i64 %not to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %region2 = load i64, ptr %region, align 8, !dbg !73, !tbaa !5
  %s.ptr3 = inttoptr i64 %region2 to ptr, !dbg !73
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !73
  %write_locked = load i64, ptr %field4, align 8, !dbg !73
  %cond5 = trunc i64 %write_locked to i1, !dbg !73
  br i1 %cond5, label %then6, label %else7, !dbg !73

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !74

else7:                                            ; preds = %merge
  br label %merge8, !dbg !74

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !75
}

define i64 @IpcChannelKind.SharedMemory() {
entry:
  ret i64 0, !dbg !75
}

define i64 @IpcChannelKind.NamedPipe() {
entry:
  ret i64 1, !dbg !75
}

define i64 @IpcChannelKind.UnixSocket() {
entry:
  ret i64 2, !dbg !75
}

define i64 @IpcChannelKind.MessageQueue() {
entry:
  ret i64 3, !dbg !75
}

define i64 @IpcChannelKind.HardwareMailbox() {
entry:
  ret i64 4, !dbg !75
}

define i64 @ipc_channel_kind_name(i64 %0) !dbg !76 {
entry:
  %k = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %k, align 8, !dbg !75
  %k1 = load i64, ptr %k, align 8, !dbg !75, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !75
  store i64 0, ptr %match.res, align 8, !dbg !75
  %tag = and i64 %k1, 255, !dbg !75
  %match.cmp = icmp eq i64 %tag, 0, !dbg !75
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !75

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !77
  ret i64 %match.val, !dbg !77

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !78

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !78
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !78

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !79

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !79
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !79

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !80

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !80
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !80

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !81

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !81
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !81

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !77
}

define i64 @IpcChannelConfig.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %kind = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %kind, !dbg !77
}

define i64 @IpcChannelConfig.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcChannelConfig.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %name = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %name, !dbg !77
}

define i64 @IpcChannelConfig.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcChannelConfig.__field_get_buffer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  %buffer_size = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %buffer_size, !dbg !77
}

define i64 @IpcChannelConfig.__field_set_buffer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcChannelConfig.__field_get_max_message_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  %max_message_size = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %max_message_size, !dbg !77
}

define i64 @IpcChannelConfig.__field_set_max_message_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcChannelConfig.__field_get_blocking(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !77
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %blocking, !dbg !77
}

define i64 @IpcChannelConfig.__field_set_blocking(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcChannelConfig.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !77
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %timeout_ms, !dbg !77
}

define i64 @IpcChannelConfig.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcChannelConfig.__field_get_bidirectional(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !77
  %bidirectional = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %bidirectional, !dbg !77
}

define i64 @IpcChannelConfig.__field_set_bidirectional(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_channel_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %channel_config = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %channel_config, !dbg !77
}

define i64 @IpcEndpoint.__field_set_channel_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_endpoint_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %endpoint_id = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %endpoint_id, !dbg !77
}

define i64 @IpcEndpoint.__field_set_endpoint_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_is_sender(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  %is_sender = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %is_sender, !dbg !77
}

define i64 @IpcEndpoint.__field_set_is_sender(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_is_connected(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  %is_connected = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %is_connected, !dbg !77
}

define i64 @IpcEndpoint.__field_set_is_connected(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_messages_sent(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !77
  %messages_sent = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %messages_sent, !dbg !77
}

define i64 @IpcEndpoint.__field_set_messages_sent(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_messages_received(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !77
  %messages_received = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %messages_received, !dbg !77
}

define i64 @IpcEndpoint.__field_set_messages_received(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_bytes_transferred(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !77
  %bytes_transferred = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %bytes_transferred, !dbg !77
}

define i64 @IpcEndpoint.__field_set_bytes_transferred(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @IpcEndpoint.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !77
  %errors = load i64, ptr %f.ptr, align 8, !dbg !77
  ret i64 %errors, !dbg !77
}

define i64 @IpcEndpoint.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !77
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !77
  store i64 %1, ptr %f.ptr, align 8, !dbg !77
  ret i64 0, !dbg !77
}

define i64 @ipc_channel_config_default(i64 %0) !dbg !82 {
entry:
  %kind = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %kind, align 8, !dbg !77
  %buf_size = alloca i64, align 8, !dbg !89
  store i64 4096, ptr %buf_size, align 8, !dbg !89, !tbaa !5
    #dbg_declare(ptr %buf_size, !84, !DIExpression(), !90)
  %max_msg = alloca i64, align 8, !dbg !91
  store i64 1024, ptr %max_msg, align 8, !dbg !91, !tbaa !5
    #dbg_declare(ptr %max_msg, !85, !DIExpression(), !92)
  %blocking = alloca i64, align 8, !dbg !93
  store i64 1, ptr %blocking, align 8, !dbg !93, !tbaa !5
    #dbg_declare(ptr %blocking, !86, !DIExpression(), !94)
  %timeout = alloca i64, align 8, !dbg !95
  store i64 5000, ptr %timeout, align 8, !dbg !95, !tbaa !5
    #dbg_declare(ptr %timeout, !87, !DIExpression(), !96)
  %bidir = alloca i64, align 8, !dbg !97
  store i64 0, ptr %bidir, align 8, !dbg !97, !tbaa !5
    #dbg_declare(ptr %bidir, !88, !DIExpression(), !98)
  %kind1 = load i64, ptr %kind, align 8, !dbg !97, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res, align 8, !dbg !97
  %tag = and i64 %kind1, 255, !dbg !97
  %match.cmp = icmp eq i64 %tag, 0, !dbg !97
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !97

match.end:                                        ; preds = %match.arm11, %match.next10, %match.arm8, %match.arm5, %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !99
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %kind13 = load i64, ptr %kind, align 8, !dbg !100, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 %kind13, ptr %field, align 8, !dbg !100
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !100
  %buf_size15 = load i64, ptr %buf_size, align 8, !dbg !100, !tbaa !5
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !100
  store i64 %buf_size15, ptr %field16, align 8, !dbg !100
  %max_msg17 = load i64, ptr %max_msg, align 8, !dbg !100, !tbaa !5
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !100
  store i64 %max_msg17, ptr %field18, align 8, !dbg !100
  %blocking19 = load i64, ptr %blocking, align 8, !dbg !100, !tbaa !5
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !100
  store i64 %blocking19, ptr %field20, align 8, !dbg !100
  %timeout21 = load i64, ptr %timeout, align 8, !dbg !100, !tbaa !5
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !100
  store i64 %timeout21, ptr %field22, align 8, !dbg !100
  %bidir23 = load i64, ptr %bidir, align 8, !dbg !100, !tbaa !5
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !100
  store i64 %bidir23, ptr %field24, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  ret i64 %struct.i64, !dbg !100

match.arm:                                        ; preds = %entry
  store i64 65536, ptr %buf_size, align 8, !dbg !101, !tbaa !5
  store i64 65536, ptr %max_msg, align 8, !dbg !102, !tbaa !5
  store i64 1, ptr %bidir, align 8, !dbg !103, !tbaa !5
  store i64 1, ptr %match.res, align 8, !dbg !103
  br label %match.end, !dbg !103

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !103
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !103

match.arm2:                                       ; preds = %match.next
  store i64 4096, ptr %buf_size, align 8, !dbg !104, !tbaa !5
  store i64 0, ptr %bidir, align 8, !dbg !105, !tbaa !5
  store i64 0, ptr %match.res, align 8, !dbg !105
  br label %match.end, !dbg !105

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !105
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !105

match.arm5:                                       ; preds = %match.next4
  store i64 8192, ptr %buf_size, align 8, !dbg !106, !tbaa !5
  store i64 1, ptr %bidir, align 8, !dbg !107, !tbaa !5
  store i64 1, ptr %match.res, align 8, !dbg !107
  br label %match.end, !dbg !107

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !107
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !107

match.arm8:                                       ; preds = %match.next7
  store i64 4096, ptr %buf_size, align 8, !dbg !108, !tbaa !5
  store i64 4096, ptr %max_msg, align 8, !dbg !109, !tbaa !5
  store i64 4096, ptr %match.res, align 8, !dbg !109
  br label %match.end, !dbg !109

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !109
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !109

match.arm11:                                      ; preds = %match.next10
  store i64 256, ptr %buf_size, align 8, !dbg !110, !tbaa !5
  store i64 256, ptr %max_msg, align 8, !dbg !111, !tbaa !5
  store i64 1000, ptr %timeout, align 8, !dbg !99, !tbaa !5
  store i64 1000, ptr %match.res, align 8, !dbg !99
  br label %match.end, !dbg !99
}

define i64 @ipc_endpoint_new(i64 %0, i64 %1, i64 %2) !dbg !112 {
entry:
  %config = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %config, align 8, !dbg !100
  %id = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %id, align 8, !dbg !100
  %is_sender = alloca i64, align 8, !dbg !100
  store i64 %2, ptr %is_sender, align 8, !dbg !100
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %config1 = load i64, ptr %config, align 8, !dbg !113, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !113
  store i64 %config1, ptr %field, align 8, !dbg !113
  %id2 = load i64, ptr %id, align 8, !dbg !113, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !113
  store i64 %id2, ptr %field3, align 8, !dbg !113
  %is_sender4 = load i64, ptr %is_sender, align 8, !dbg !113, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !113
  store i64 %is_sender4, ptr %field5, align 8, !dbg !113
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !113
  store i64 0, ptr %field6, align 8, !dbg !113
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !113
  store i64 0, ptr %field7, align 8, !dbg !113
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !113
  store i64 0, ptr %field8, align 8, !dbg !113
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !113
  store i64 0, ptr %field9, align 8, !dbg !113
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !113
  store i64 0, ptr %field10, align 8, !dbg !113
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !113
  ret i64 %struct.i64, !dbg !113
}

define i64 @ipc_endpoint_connect(i64 %0) !dbg !114 {
entry:
  %ep = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %ep, align 8, !dbg !113
  %ep1 = load i64, ptr %ep, align 8, !dbg !113, !tbaa !5
  %s.ptr = inttoptr i64 %ep1 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !113
  %is_connected = load i64, ptr %field, align 8, !dbg !113
  %cond = trunc i64 %is_connected to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i64 4, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %ep2 = load i64, ptr %ep, align 8, !dbg !116, !tbaa !5
  %s.ptr3 = inttoptr i64 %ep2 to ptr, !dbg !116
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !116
  store i64 1, ptr %field4, align 8, !dbg !116
  ret i64 0, !dbg !117
}

define i64 @ipc_endpoint_disconnect(i64 %0) !dbg !118 {
entry:
  %ep = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %ep, align 8, !dbg !117
  %ep1 = load i64, ptr %ep, align 8, !dbg !117, !tbaa !5
  %s.ptr = inttoptr i64 %ep1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !117
  %is_connected = load i64, ptr %field, align 8, !dbg !117
  %not.cmp = icmp eq i64 %is_connected, 0, !dbg !117
  %not = zext i1 %not.cmp to i64, !dbg !117
  %cond = trunc i64 %not to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret i64 6, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %ep2 = load i64, ptr %ep, align 8, !dbg !120, !tbaa !5
  %s.ptr3 = inttoptr i64 %ep2 to ptr, !dbg !120
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !120
  store i64 0, ptr %field4, align 8, !dbg !120
  ret i64 0, !dbg !121
}

define i64 @ipc_endpoint_status(i64 %0) !dbg !122 {
entry:
  %ep = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %ep, align 8, !dbg !121
  %ep1 = load i64, ptr %ep, align 8, !dbg !121, !tbaa !5
  %s.ptr = inttoptr i64 %ep1 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !121
  %is_connected = load i64, ptr %field, align 8, !dbg !121
  %not.cmp = icmp eq i64 %is_connected, 0, !dbg !121
  %not = zext i1 %not.cmp to i64, !dbg !121
  %cond = trunc i64 %not to i1, !dbg !121
  br i1 %cond, label %then, label %else, !dbg !121

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else
  %ep2 = load i64, ptr %ep, align 8, !dbg !123, !tbaa !5
  %s.ptr3 = inttoptr i64 %ep2 to ptr, !dbg !123
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !123
  %is_sender = load i64, ptr %field4, align 8, !dbg !123
  %cond5 = trunc i64 %is_sender to i1, !dbg !123
  br i1 %cond5, label %then6, label %else7, !dbg !123

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !124

else7:                                            ; preds = %merge
  br label %merge8, !dbg !124

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !125
}

define i64 @IpcPlatformMapping.__field_get_channel_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  %channel_kind = load i64, ptr %f.ptr, align 8, !dbg !125
  ret i64 %channel_kind, !dbg !125
}

define i64 @IpcPlatformMapping.__field_set_channel_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  store i64 %1, ptr %f.ptr, align 8, !dbg !125
  ret i64 0, !dbg !125
}

define i64 @IpcPlatformMapping.__field_get_platform(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !125
  %platform = load i64, ptr %f.ptr, align 8, !dbg !125
  ret i64 %platform, !dbg !125
}

define i64 @IpcPlatformMapping.__field_set_platform(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !125
  store i64 %1, ptr %f.ptr, align 8, !dbg !125
  ret i64 0, !dbg !125
}

define i64 @IpcPlatformMapping.__field_get_supported(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !125
  %supported = load i64, ptr %f.ptr, align 8, !dbg !125
  ret i64 %supported, !dbg !125
}

define i64 @IpcPlatformMapping.__field_set_supported(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !125
  store i64 %1, ptr %f.ptr, align 8, !dbg !125
  ret i64 0, !dbg !125
}

define i64 @IpcPlatformMapping.__field_get_syscall_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !125
  %syscall_name = load i64, ptr %f.ptr, align 8, !dbg !125
  ret i64 %syscall_name, !dbg !125
}

define i64 @IpcPlatformMapping.__field_set_syscall_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !125
  store i64 %1, ptr %f.ptr, align 8, !dbg !125
  ret i64 0, !dbg !125
}

define i64 @IpcPlatformMapping.__field_get_requires_capability(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !125
  %requires_capability = load i64, ptr %f.ptr, align 8, !dbg !125
  ret i64 %requires_capability, !dbg !125
}

define i64 @IpcPlatformMapping.__field_set_requires_capability(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !125
  store i64 %1, ptr %f.ptr, align 8, !dbg !125
  ret i64 0, !dbg !125
}

define i64 @IpcPlatformTable.__field_get_mappings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  %mappings = load i64, ptr %f.ptr, align 8, !dbg !125
  ret i64 %mappings, !dbg !125
}

define i64 @IpcPlatformTable.__field_set_mappings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !125
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  store i64 %1, ptr %f.ptr, align 8, !dbg !125
  ret i64 0, !dbg !125
}

define internal i64 @add_mapping(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !126 {
entry:
  %table = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %table, align 8, !dbg !125
  %kind = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %kind, align 8, !dbg !125
  %platform = alloca i64, align 8, !dbg !125
  store i64 %2, ptr %platform, align 8, !dbg !125
  %supported = alloca i64, align 8, !dbg !125
  store i64 %3, ptr %supported, align 8, !dbg !125
  %syscall_name = alloca i64, align 8, !dbg !125
  store i64 %4, ptr %syscall_name, align 8, !dbg !125
  %cap = alloca i64, align 8, !dbg !125
  store i64 %5, ptr %cap, align 8, !dbg !125
  %table1 = load i64, ptr %table, align 8, !dbg !125, !tbaa !5
  %s.ptr = inttoptr i64 %table1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  %mappings = load i64, ptr %field, align 8, !dbg !125
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %kind2 = load i64, ptr %kind, align 8, !dbg !125, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %kind2, ptr %field3, align 8, !dbg !125
  %platform4 = load i64, ptr %platform, align 8, !dbg !125, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %platform4, ptr %field5, align 8, !dbg !125
  %supported6 = load i64, ptr %supported, align 8, !dbg !125, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !125
  store i64 %supported6, ptr %field7, align 8, !dbg !125
  %syscall_name8 = load i64, ptr %syscall_name, align 8, !dbg !125, !tbaa !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !125
  store i64 %syscall_name8, ptr %field9, align 8, !dbg !125
  %cap10 = load i64, ptr %cap, align 8, !dbg !125, !tbaa !5
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !125
  store i64 %cap10, ptr %field11, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  %call = call i64 @List.push(i64 %mappings, i64 %struct.i64), !dbg !125
  ret i64 %call, !dbg !125
}

declare i64 @List.push(i64, i64)

define i64 @ipc_platform_mappings() !dbg !127 {
entry:
  %table = alloca i64, align 8, !dbg !130
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !130
  %call = call i64 @List.new(), !dbg !130
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !130
  store i64 %call, ptr %field, align 8, !dbg !130
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !130
  store i64 %struct.i64, ptr %table, align 8, !dbg !130, !tbaa !5
    #dbg_declare(ptr %table, !129, !DIExpression(), !131)
  %table1 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call2 = call i64 @add_mapping(ptr %ref, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !130
  %table3 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref4 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call5 = call i64 @add_mapping(ptr %ref4, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !130
  %table6 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref7 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call8 = call i64 @add_mapping(ptr %ref7, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !130
  %table9 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref10 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call11 = call i64 @add_mapping(ptr %ref10, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !130
  %table12 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref13 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call14 = call i64 @add_mapping(ptr %ref13, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !130
  %table15 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref16 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call17 = call i64 @add_mapping(ptr %ref16, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !130
  %table18 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref19 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call20 = call i64 @add_mapping(ptr %ref19, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !130
  %table21 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref22 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call23 = call i64 @add_mapping(ptr %ref22, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !130
  %table24 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref25 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call26 = call i64 @add_mapping(ptr %ref25, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !130
  %table27 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref28 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call29 = call i64 @add_mapping(ptr %ref28, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !130
  %table30 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref31 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call32 = call i64 @add_mapping(ptr %ref31, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !130
  %table33 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref34 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call35 = call i64 @add_mapping(ptr %ref34, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !130
  %table36 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref37 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call38 = call i64 @add_mapping(ptr %ref37, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !130
  %table39 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref40 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call41 = call i64 @add_mapping(ptr %ref40, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !130
  %table42 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref43 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call44 = call i64 @add_mapping(ptr %ref43, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !130
  %table45 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref46 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call47 = call i64 @add_mapping(ptr %ref46, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !130
  %table48 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref49 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call50 = call i64 @add_mapping(ptr %ref49, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !130
  %table51 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref52 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call53 = call i64 @add_mapping(ptr %ref52, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !130
  %table54 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref55 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call56 = call i64 @add_mapping(ptr %ref55, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !130
  %table57 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref58 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call59 = call i64 @add_mapping(ptr %ref58, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !130
  %table60 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref61 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call62 = call i64 @add_mapping(ptr %ref61, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !130
  %table63 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref64 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call65 = call i64 @add_mapping(ptr %ref64, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !130
  %table66 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref67 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call68 = call i64 @add_mapping(ptr %ref67, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !130
  %table69 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref70 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call71 = call i64 @add_mapping(ptr %ref70, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !130
  %table72 = load i64, ptr %table, align 8, !dbg !130, !tbaa !5
  %ref73 = load ptr, ptr %table, align 8, !dbg !130, !tbaa !132
  %call74 = call i64 @add_mapping(ptr %ref73, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !130
  %table75 = load i64, ptr %table, align 8, !dbg !134, !tbaa !5
  ret i64 %table75, !dbg !134
}

declare i64 @List.new()

define i64 @ipc_platform_supported(i64 %0, i64 %1) !dbg !135 {
entry:
  %kind = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %kind, align 8, !dbg !134
  %platform = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %platform, align 8, !dbg !134
  %call = call i64 @ipc_platform_mappings(), !dbg !142
  %table = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %table, align 8, !dbg !142
    #dbg_declare(ptr %table, !137, !DIExpression(), !143)
  %kind1 = load i64, ptr %kind, align 8, !dbg !144, !tbaa !5
  %call2 = call i64 @ipc_channel_kind_name(i64 %kind1), !dbg !144
  %kind_name = alloca i64, align 8, !dbg !144
  store i64 %call2, ptr %kind_name, align 8, !dbg !144
    #dbg_declare(ptr %kind_name, !138, !DIExpression(), !145)
  %i = alloca i64, align 8, !dbg !146
  store i64 0, ptr %i, align 8, !dbg !146, !tbaa !5
    #dbg_declare(ptr %i, !139, !DIExpression(), !147)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !148
  %mappings = load i64, ptr %field, align 8, !dbg !148
  %call3 = call i64 @List.len(i64 %mappings), !dbg !148
  %len = alloca i64, align 8, !dbg !148
  store i64 %call3, ptr %len, align 8, !dbg !148
    #dbg_declare(ptr %len, !140, !DIExpression(), !149)
  br label %while.cond, !dbg !150

while.cond:                                       ; preds = %merge, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !150, !tbaa !5
  %lt = icmp slt i64 %i4, %call3, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond, label %while.body, label %while.end, !dbg !150

while.body:                                       ; preds = %while.cond
  %s.ptr5 = inttoptr i64 %call to ptr, !dbg !151
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !151
  %mappings7 = load i64, ptr %field6, align 8, !dbg !151
  %i8 = load i64, ptr %i, align 8, !dbg !151, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %mappings7, i64 %i8), !dbg !151
  %m = alloca i64, align 8, !dbg !151
  store i64 %tget, ptr %m, align 8, !dbg !151
    #dbg_declare(ptr %m, !141, !DIExpression(), !152)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !151
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !151
  %platform11 = load i64, ptr %field10, align 8, !dbg !151
  %platform12 = load i64, ptr %platform, align 8, !dbg !151, !tbaa !5
  %streq = call i64 @str_eq(i64 %platform11, i64 %platform12), !dbg !151
  %cond13 = trunc i64 %streq to i1, !dbg !151
  br i1 %cond13, label %then, label %else, !dbg !151

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !153

then:                                             ; preds = %while.body
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !151
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !151
  %channel_kind = load i64, ptr %field15, align 8, !dbg !151
  %call16 = call i64 @ipc_channel_kind_name(i64 %channel_kind), !dbg !151
  %streq17 = call i64 @str_eq(i64 %call16, i64 %call2), !dbg !151
  %cond18 = trunc i64 %streq17 to i1, !dbg !151
  br i1 %cond18, label %then19, label %else20, !dbg !151

else:                                             ; preds = %while.body
  br label %merge, !dbg !154

merge:                                            ; preds = %else, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else ], !dbg !154
  %i24 = load i64, ptr %i, align 8, !dbg !155, !tbaa !5
  %add = add i64 %i24, 1, !dbg !155
  store i64 %add, ptr %i, align 8, !dbg !155, !tbaa !5
  br label %while.cond, !dbg !155

then19:                                           ; preds = %then
  %s.ptr22 = inttoptr i64 %tget to ptr, !dbg !154
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !154
  %supported = load i64, ptr %field23, align 8, !dbg !154
  ret i64 %supported, !dbg !154

else20:                                           ; preds = %then
  br label %merge21, !dbg !154

merge21:                                          ; preds = %else20
  br label %merge, !dbg !154
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/ipc/ipc_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ipc_error_name", linkageName: "ipc_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 38, column: 43, scope: !2)
!10 = !DILocation(line: 26, column: 28, scope: !2)
!11 = !DILocation(line: 27, column: 32, scope: !2)
!12 = !DILocation(line: 28, column: 40, scope: !2)
!13 = !DILocation(line: 29, column: 39, scope: !2)
!14 = !DILocation(line: 30, column: 37, scope: !2)
!15 = !DILocation(line: 31, column: 35, scope: !2)
!16 = !DILocation(line: 32, column: 40, scope: !2)
!17 = !DILocation(line: 33, column: 31, scope: !2)
!18 = !DILocation(line: 34, column: 35, scope: !2)
!19 = !DILocation(line: 35, column: 31, scope: !2)
!20 = !DILocation(line: 36, column: 44, scope: !2)
!21 = !DILocation(line: 37, column: 38, scope: !2)
!22 = distinct !DISubprogram(name: "ipc_error_is_fatal", linkageName: "ipc_error_is_fatal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 49, column: 16, scope: !22)
!24 = !DILocation(line: 44, column: 28, scope: !22)
!25 = !DILocation(line: 45, column: 32, scope: !22)
!26 = !DILocation(line: 46, column: 31, scope: !22)
!27 = !DILocation(line: 47, column: 35, scope: !22)
!28 = !DILocation(line: 48, column: 37, scope: !22)
!29 = distinct !DISubprogram(name: "shared_memory_mode_name", linkageName: "shared_memory_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 65, column: 43, scope: !29)
!31 = !DILocation(line: 63, column: 40, scope: !29)
!32 = !DILocation(line: 64, column: 41, scope: !29)
!33 = distinct !DISubprogram(name: "shared_memory_config_default", linkageName: "shared_memory_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 88, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "shared_memory_region_new", linkageName: "shared_memory_region_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 99, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "shared_memory_validate", linkageName: "shared_memory_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 110, column: 22, scope: !37)
!39 = !DILocation(line: 112, column: 9, scope: !37)
!40 = !DILocation(line: 119, column: 48, scope: !37)
!41 = !DILocation(line: 116, column: 48, scope: !37)
!42 = !DILocation(line: 124, column: 9, scope: !37)
!43 = !DILocation(line: 126, column: 22, scope: !37)
!44 = !DILocation(line: 127, column: 5, scope: !37)
!45 = distinct !DISubprogram(name: "shared_memory_map", linkageName: "shared_memory_map", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47}
!47 = !DILocalVariable(name: "max_maps", scope: !45, file: !1, line: 134, type: !48)
!48 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!49 = !DILocation(line: 132, column: 9, scope: !45)
!50 = !DILocation(line: 134, column: 5, scope: !45)
!51 = !DILocation(line: 134, scope: !45)
!52 = !DILocation(line: 136, column: 9, scope: !45)
!53 = !DILocation(line: 138, column: 22, scope: !45)
!54 = !DILocation(line: 139, column: 48, scope: !45)
!55 = !DILocation(line: 140, column: 5, scope: !45)
!56 = distinct !DISubprogram(name: "shared_memory_unmap", linkageName: "shared_memory_unmap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 145, column: 9, scope: !56)
!58 = !DILocation(line: 148, column: 9, scope: !56)
!59 = !DILocation(line: 151, column: 26, scope: !56)
!60 = !DILocation(line: 153, column: 49, scope: !56)
!61 = !DILocation(line: 154, column: 5, scope: !56)
!62 = distinct !DISubprogram(name: "shared_memory_lock_write", linkageName: "shared_memory_lock_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 159, column: 9, scope: !62)
!64 = !DILocation(line: 162, column: 9, scope: !62)
!65 = !DILocation(line: 165, column: 40, scope: !62)
!66 = !DILocation(line: 168, column: 25, scope: !62)
!67 = !DILocation(line: 169, column: 5, scope: !62)
!68 = distinct !DISubprogram(name: "shared_memory_unlock_write", linkageName: "shared_memory_unlock_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 174, column: 9, scope: !68)
!70 = !DILocation(line: 176, column: 25, scope: !68)
!71 = !DILocation(line: 177, column: 5, scope: !68)
!72 = distinct !DISubprogram(name: "shared_memory_region_status", linkageName: "shared_memory_region_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 182, column: 9, scope: !72)
!74 = !DILocation(line: 185, column: 9, scope: !72)
!75 = !DILocation(line: 187, column: 5, scope: !72)
!76 = distinct !DISubprogram(name: "ipc_channel_kind_name", linkageName: "ipc_channel_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 206, column: 45, scope: !76)
!78 = !DILocation(line: 202, column: 42, scope: !76)
!79 = !DILocation(line: 203, column: 39, scope: !76)
!80 = !DILocation(line: 204, column: 40, scope: !76)
!81 = !DILocation(line: 205, column: 42, scope: !76)
!82 = distinct !DISubprogram(name: "ipc_channel_config_default", linkageName: "ipc_channel_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87, !88}
!84 = !DILocalVariable(name: "buf_size", scope: !82, file: !1, line: 232, type: !48)
!85 = !DILocalVariable(name: "max_msg", scope: !82, file: !1, line: 233, type: !48)
!86 = !DILocalVariable(name: "blocking", scope: !82, file: !1, line: 234, type: !48)
!87 = !DILocalVariable(name: "timeout", scope: !82, file: !1, line: 235, type: !48)
!88 = !DILocalVariable(name: "bidir", scope: !82, file: !1, line: 236, type: !48)
!89 = !DILocation(line: 232, column: 5, scope: !82)
!90 = !DILocation(line: 232, scope: !82)
!91 = !DILocation(line: 233, column: 5, scope: !82)
!92 = !DILocation(line: 233, scope: !82)
!93 = !DILocation(line: 234, column: 5, scope: !82)
!94 = !DILocation(line: 234, scope: !82)
!95 = !DILocation(line: 235, column: 5, scope: !82)
!96 = !DILocation(line: 235, scope: !82)
!97 = !DILocation(line: 236, column: 5, scope: !82)
!98 = !DILocation(line: 236, scope: !82)
!99 = !DILocation(line: 258, column: 21, scope: !82)
!100 = !DILocation(line: 261, column: 5, scope: !82)
!101 = !DILocation(line: 239, column: 22, scope: !82)
!102 = !DILocation(line: 240, column: 21, scope: !82)
!103 = !DILocation(line: 241, column: 19, scope: !82)
!104 = !DILocation(line: 244, column: 22, scope: !82)
!105 = !DILocation(line: 245, column: 19, scope: !82)
!106 = !DILocation(line: 248, column: 22, scope: !82)
!107 = !DILocation(line: 249, column: 19, scope: !82)
!108 = !DILocation(line: 252, column: 22, scope: !82)
!109 = !DILocation(line: 253, column: 21, scope: !82)
!110 = !DILocation(line: 256, column: 22, scope: !82)
!111 = !DILocation(line: 257, column: 21, scope: !82)
!112 = distinct !DISubprogram(name: "ipc_endpoint_new", linkageName: "ipc_endpoint_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 273, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "ipc_endpoint_connect", linkageName: "ipc_endpoint_connect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 287, column: 9, scope: !114)
!116 = !DILocation(line: 289, column: 21, scope: !114)
!117 = !DILocation(line: 290, column: 5, scope: !114)
!118 = distinct !DISubprogram(name: "ipc_endpoint_disconnect", linkageName: "ipc_endpoint_disconnect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 295, column: 9, scope: !118)
!120 = !DILocation(line: 297, column: 21, scope: !118)
!121 = !DILocation(line: 298, column: 5, scope: !118)
!122 = distinct !DISubprogram(name: "ipc_endpoint_status", linkageName: "ipc_endpoint_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 303, column: 9, scope: !122)
!124 = !DILocation(line: 306, column: 9, scope: !122)
!125 = !DILocation(line: 308, column: 5, scope: !122)
!126 = distinct !DISubprogram(name: "add_mapping", linkageName: "add_mapping", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = distinct !DISubprogram(name: "ipc_platform_mappings", linkageName: "ipc_platform_mappings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129}
!129 = !DILocalVariable(name: "table", scope: !127, file: !1, line: 336, type: !48)
!130 = !DILocation(line: 336, column: 5, scope: !127)
!131 = !DILocation(line: 336, scope: !127)
!132 = !{!133, !133, i64 0}
!133 = !{!"vela_ptr", !7, i64 0}
!134 = !DILocation(line: 367, column: 5, scope: !127)
!135 = distinct !DISubprogram(name: "ipc_platform_supported", linkageName: "ipc_platform_supported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140, !141}
!137 = !DILocalVariable(name: "table", scope: !135, file: !1, line: 371, type: !48)
!138 = !DILocalVariable(name: "kind_name", scope: !135, file: !1, line: 372, type: !48)
!139 = !DILocalVariable(name: "i", scope: !135, file: !1, line: 373, type: !48)
!140 = !DILocalVariable(name: "len", scope: !135, file: !1, line: 374, type: !48)
!141 = !DILocalVariable(name: "m", scope: !135, file: !1, line: 376, type: !48)
!142 = !DILocation(line: 371, column: 5, scope: !135)
!143 = !DILocation(line: 371, scope: !135)
!144 = !DILocation(line: 372, column: 5, scope: !135)
!145 = !DILocation(line: 372, scope: !135)
!146 = !DILocation(line: 373, column: 5, scope: !135)
!147 = !DILocation(line: 373, scope: !135)
!148 = !DILocation(line: 374, column: 5, scope: !135)
!149 = !DILocation(line: 374, scope: !135)
!150 = !DILocation(line: 375, column: 5, scope: !135)
!151 = !DILocation(line: 376, column: 9, scope: !135)
!152 = !DILocation(line: 376, scope: !135)
!153 = !DILocation(line: 384, column: 5, scope: !135)
!154 = !DILocation(line: 379, column: 17, scope: !135)
!155 = !DILocation(line: 382, column: 11, scope: !135)
