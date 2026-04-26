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

declare void @println(ptr)

declare void @eprintln(ptr)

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

define ptr @ipc_error_name(i64 %0) !dbg !2 {
entry:
  %e = alloca i64, align 8
  store i64 %0, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %e1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next34
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !10
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !10

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !11
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !11

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !12
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !12

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !13
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !13

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !14
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !14

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !15
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !15

match.arm29:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !16
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !16

match.arm32:                                      ; preds = %match.next31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !17
  br i1 %match.cmp36, label %match.arm35, label %match.end, !dbg !17

match.arm35:                                      ; preds = %match.next34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define i1 @ipc_error_is_fatal(i64 %0) !dbg !18 {
entry:
  %e = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %e, align 8, !dbg !5
  %e1 = load i64, ptr %e, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %e1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  %r.i1 = trunc i64 %match.val to i1, !dbg !19
  ret i1 %r.i1, !dbg !19

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 7, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 8, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret i1 false, !dbg !23

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !23
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !23

match.arm11:                                      ; preds = %match.next10
  ret i1 false, !dbg !24

match.next13:                                     ; preds = %match.next10
  br label %match.arm14, !dbg !24

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !19
}

define i64 @SharedMemoryMode.ReadOnly() {
entry:
  ret i64 0, !dbg !19
}

define i64 @SharedMemoryMode.ReadWrite() {
entry:
  ret i64 1, !dbg !19
}

define i64 @SharedMemoryMode.CopyOnWrite() {
entry:
  ret i64 2, !dbg !19
}

define ptr @shared_memory_mode_name(i64 %0) !dbg !25 {
entry:
  %m = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %m, align 8, !dbg !19
  %m1 = load i64, ptr %m, align 8, !dbg !19
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %m1, 255, !dbg !19
  %match.cmp = icmp eq i64 %tag, 0, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !26
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !27

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !27
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !27

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !28

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !28

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !26
}

define i64 @SharedMemoryConfig.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  %name = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %name, !dbg !26
}

define i64 @SharedMemoryConfig.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryConfig.__field_get_size_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  %size_bytes = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %size_bytes, !dbg !26
}

define i64 @SharedMemoryConfig.__field_set_size_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryConfig.__field_get_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  %mode = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %mode, !dbg !26
}

define i64 @SharedMemoryConfig.__field_set_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryConfig.__field_get_arena_backed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  %arena_backed = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %arena_backed, !dbg !26
}

define i64 @SharedMemoryConfig.__field_set_arena_backed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryConfig.__field_get_max_readers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  %max_readers = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %max_readers, !dbg !26
}

define i64 @SharedMemoryConfig.__field_set_max_readers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryConfig.__field_get_max_writers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  %max_writers = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %max_writers, !dbg !26
}

define i64 @SharedMemoryConfig.__field_set_max_writers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryRegion.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  %config = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %config, !dbg !26
}

define i64 @SharedMemoryRegion.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryRegion.__field_get_region_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  %region_id = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %region_id, !dbg !26
}

define i64 @SharedMemoryRegion.__field_set_region_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryRegion.__field_get_ref_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  %ref_count = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %ref_count, !dbg !26
}

define i64 @SharedMemoryRegion.__field_set_ref_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryRegion.__field_get_is_mapped(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  %is_mapped = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %is_mapped, !dbg !26
}

define i64 @SharedMemoryRegion.__field_set_is_mapped(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryRegion.__field_get_write_locked(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  %write_locked = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %write_locked, !dbg !26
}

define i64 @SharedMemoryRegion.__field_set_write_locked(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @SharedMemoryRegion.__field_get_validated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  %validated = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %validated, !dbg !26
}

define i64 @SharedMemoryRegion.__field_set_validated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define ptr @shared_memory_config_default() !dbg !29 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !30
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 4096, ptr %field1, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 1, ptr %field2, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 0, ptr %field3, align 8, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 8, ptr %field4, align 8, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !30
  store i64 1, ptr %field5, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

declare noalias ptr @malloc(i32)

define ptr @shared_memory_region_new(ptr %0, i64 %1) !dbg !31 {
entry:
  %config = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %config, align 8, !dbg !30
  %id = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %id, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %config1 = load ptr, ptr %config, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %v.i64, ptr %field, align 8, !dbg !32
  %id2 = load i64, ptr %id, align 8, !dbg !32
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %id2, ptr %field3, align 8, !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 0, ptr %field4, align 8, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 0, ptr %field5, align 8, !dbg !32
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !32
  store i64 0, ptr %field6, align 8, !dbg !32
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !32
  store i64 0, ptr %field7, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

define i64 @shared_memory_validate(ptr %0) !dbg !33 {
entry:
  %region = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %region, align 8, !dbg !32
  %region1 = load ptr, ptr %region, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %region1 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !34
  store i64 0, ptr %field, align 8, !dbg !34
  %region2 = load ptr, ptr %region, align 8, !dbg !34
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !34
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !34
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !34
  %config = load i64, ptr %field5, align 8, !dbg !34
  %s.ptr6 = inttoptr i64 %config to ptr, !dbg !34
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !34
  %size_bytes = load i64, ptr %field7, align 8, !dbg !34
  %eq = icmp eq i64 %size_bytes, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 3, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %region8 = load ptr, ptr %region, align 8, !dbg !35
  %v.i649 = ptrtoint ptr %region8 to i64, !dbg !35
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !35
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !35
  %config12 = load i64, ptr %field11, align 8, !dbg !35
  %s.ptr13 = inttoptr i64 %config12 to ptr, !dbg !35
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !35
  %mode = load i64, ptr %field14, align 8, !dbg !35
  %match.res = alloca i64, align 8, !dbg !35
  store i64 0, ptr %match.res, align 8, !dbg !35
  %tag = and i64 %mode, 255, !dbg !35
  %match.cmp = icmp eq i64 %tag, 0, !dbg !35
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !35

match.end:                                        ; preds = %match.arm43, %merge42, %merge25
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  %region44 = load ptr, ptr %region, align 8, !dbg !36
  %v.i6445 = ptrtoint ptr %region44 to i64, !dbg !36
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !36
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !36
  %config48 = load i64, ptr %field47, align 8, !dbg !36
  %s.ptr49 = inttoptr i64 %config48 to ptr, !dbg !36
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 4, !dbg !36
  %max_readers = load i64, ptr %field50, align 8, !dbg !36
  %eq51 = icmp eq i64 %max_readers, 0, !dbg !36
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !36
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !36
  br i1 %cond53, label %then54, label %else55, !dbg !36

match.arm:                                        ; preds = %merge
  %region15 = load ptr, ptr %region, align 8, !dbg !35
  %v.i6416 = ptrtoint ptr %region15 to i64, !dbg !35
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !35
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !35
  %config19 = load i64, ptr %field18, align 8, !dbg !35
  %s.ptr20 = inttoptr i64 %config19 to ptr, !dbg !35
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 5, !dbg !35
  %max_writers = load i64, ptr %field21, align 8, !dbg !35
  %gt = icmp sgt i64 %max_writers, 0, !dbg !35
  %gt.i64 = zext i1 %gt to i64, !dbg !35
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !35
  br i1 %cond22, label %then23, label %else24, !dbg !35

match.next:                                       ; preds = %merge
  %match.cmp27 = icmp eq i64 %tag, 2, !dbg !37
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !37

then23:                                           ; preds = %match.arm
  ret i64 3, !dbg !37

else24:                                           ; preds = %match.arm
  br label %merge25, !dbg !37

merge25:                                          ; preds = %else24
  store i64 0, ptr %match.res, align 8, !dbg !37
  br label %match.end, !dbg !37

match.arm26:                                      ; preds = %match.next
  %region29 = load ptr, ptr %region, align 8, !dbg !37
  %v.i6430 = ptrtoint ptr %region29 to i64, !dbg !37
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !37
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !37
  %config33 = load i64, ptr %field32, align 8, !dbg !37
  %s.ptr34 = inttoptr i64 %config33 to ptr, !dbg !37
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !37
  %max_writers36 = load i64, ptr %field35, align 8, !dbg !37
  %gt37 = icmp sgt i64 %max_writers36, 1, !dbg !37
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !37
  %cond39 = trunc i64 %gt.i6438 to i1, !dbg !37
  br i1 %cond39, label %then40, label %else41, !dbg !37

match.next28:                                     ; preds = %match.next
  br label %match.arm43, !dbg !36

then40:                                           ; preds = %match.arm26
  ret i64 3, !dbg !36

else41:                                           ; preds = %match.arm26
  br label %merge42, !dbg !36

merge42:                                          ; preds = %else41
  store i64 0, ptr %match.res, align 8, !dbg !36
  br label %match.end, !dbg !36

match.arm43:                                      ; preds = %match.next28
  br label %match.end, !dbg !36

then54:                                           ; preds = %match.end
  ret i64 3, !dbg !38

else55:                                           ; preds = %match.end
  br label %merge56, !dbg !38

merge56:                                          ; preds = %else55
  %region57 = load ptr, ptr %region, align 8, !dbg !39
  %v.i6458 = ptrtoint ptr %region57 to i64, !dbg !39
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !39
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !39
  store i64 1, ptr %field60, align 8, !dbg !39
  ret i64 0, !dbg !40
}

define i64 @shared_memory_map(ptr %0) !dbg !41 {
entry:
  %region = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %region, align 8, !dbg !40
  %region1 = load ptr, ptr %region, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %region1 to i64, !dbg !40
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  %validated = load i64, ptr %field, align 8, !dbg !40
  %not.cmp = icmp eq i64 %validated, 0, !dbg !40
  %not = zext i1 %not.cmp to i64, !dbg !40
  %cond = trunc i64 %not to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 3, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %region2 = load ptr, ptr %region, align 8, !dbg !46
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !46
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !46
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !46
  %config = load i64, ptr %field5, align 8, !dbg !46
  %s.ptr6 = inttoptr i64 %config to ptr, !dbg !46
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !46
  %max_readers = load i64, ptr %field7, align 8, !dbg !46
  %region8 = load ptr, ptr %region, align 8, !dbg !46
  %v.i649 = ptrtoint ptr %region8 to i64, !dbg !46
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !46
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !46
  %config12 = load i64, ptr %field11, align 8, !dbg !46
  %s.ptr13 = inttoptr i64 %config12 to ptr, !dbg !46
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !46
  %max_writers = load i64, ptr %field14, align 8, !dbg !46
  %add = add i64 %max_readers, %max_writers, !dbg !46
  %max_maps = alloca i64, align 8, !dbg !46
  store i64 %add, ptr %max_maps, align 8, !dbg !46
    #dbg_declare(ptr %max_maps, !43, !DIExpression(), !47)
  %region15 = load ptr, ptr %region, align 8, !dbg !46
  %v.i6416 = ptrtoint ptr %region15 to i64, !dbg !46
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !46
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !46
  %ref_count = load i64, ptr %field18, align 8, !dbg !46
  %ge = icmp sge i64 %ref_count, %add, !dbg !46
  %ge.i64 = zext i1 %ge to i64, !dbg !46
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !46
  br i1 %cond19, label %then20, label %else21, !dbg !46

then20:                                           ; preds = %merge
  ret i64 4, !dbg !48

else21:                                           ; preds = %merge
  br label %merge22, !dbg !48

merge22:                                          ; preds = %else21
  %region23 = load ptr, ptr %region, align 8, !dbg !49
  %v.i6424 = ptrtoint ptr %region23 to i64, !dbg !49
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !49
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !49
  %ref_count27 = load i64, ptr %field26, align 8, !dbg !49
  %add28 = add i64 %ref_count27, 1, !dbg !49
  %region29 = load ptr, ptr %region, align 8, !dbg !49
  %v.i6430 = ptrtoint ptr %region29 to i64, !dbg !49
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !49
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !49
  store i64 %add28, ptr %field32, align 8, !dbg !49
  %region33 = load ptr, ptr %region, align 8, !dbg !49
  %v.i6434 = ptrtoint ptr %region33 to i64, !dbg !49
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !49
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !49
  %ref_count37 = load i64, ptr %field36, align 8, !dbg !49
  %gt = icmp sgt i64 %ref_count37, 0, !dbg !49
  %gt.i64 = zext i1 %gt to i64, !dbg !49
  %cond38 = trunc i64 %gt.i64 to i1, !dbg !49
  br i1 %cond38, label %then39, label %else40, !dbg !49

then39:                                           ; preds = %merge22
  %region42 = load ptr, ptr %region, align 8, !dbg !50
  %v.i6443 = ptrtoint ptr %region42 to i64, !dbg !50
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !50
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 3, !dbg !50
  store i64 1, ptr %field45, align 8, !dbg !50
  br label %merge41, !dbg !50

else40:                                           ; preds = %merge22
  br label %merge41, !dbg !50

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ 1, %then39 ], [ 0, %else40 ], !dbg !50
  ret i64 0, !dbg !51
}

define i64 @shared_memory_unmap(ptr %0) !dbg !52 {
entry:
  %region = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %region, align 8, !dbg !51
  %region1 = load ptr, ptr %region, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %region1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !51
  %is_mapped = load i64, ptr %field, align 8, !dbg !51
  %not.cmp = icmp eq i64 %is_mapped, 0, !dbg !51
  %not = zext i1 %not.cmp to i64, !dbg !51
  %cond = trunc i64 %not to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i64 1, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %region2 = load ptr, ptr %region, align 8, !dbg !53
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !53
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !53
  %write_locked = load i64, ptr %field5, align 8, !dbg !53
  %cond6 = trunc i64 %write_locked to i1, !dbg !53
  br i1 %cond6, label %then7, label %else8, !dbg !53

then7:                                            ; preds = %merge
  ret i64 2, !dbg !54

else8:                                            ; preds = %merge
  br label %merge9, !dbg !54

merge9:                                           ; preds = %else8
  %region10 = load ptr, ptr %region, align 8, !dbg !54
  %v.i6411 = ptrtoint ptr %region10 to i64, !dbg !54
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !54
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !54
  %ref_count = load i64, ptr %field13, align 8, !dbg !54
  %gt = icmp sgt i64 %ref_count, 0, !dbg !54
  %gt.i64 = zext i1 %gt to i64, !dbg !54
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !54
  br i1 %cond14, label %then15, label %else16, !dbg !54

then15:                                           ; preds = %merge9
  %region18 = load ptr, ptr %region, align 8, !dbg !55
  %v.i6419 = ptrtoint ptr %region18 to i64, !dbg !55
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !55
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !55
  %ref_count22 = load i64, ptr %field21, align 8, !dbg !55
  %sub = sub i64 %ref_count22, 1, !dbg !55
  %region23 = load ptr, ptr %region, align 8, !dbg !55
  %v.i6424 = ptrtoint ptr %region23 to i64, !dbg !55
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !55
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !55
  store i64 %sub, ptr %field26, align 8, !dbg !55
  br label %merge17, !dbg !55

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !55

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %sub, %then15 ], [ 0, %else16 ], !dbg !55
  %region27 = load ptr, ptr %region, align 8, !dbg !55
  %v.i6428 = ptrtoint ptr %region27 to i64, !dbg !55
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !55
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !55
  %ref_count31 = load i64, ptr %field30, align 8, !dbg !55
  %eq = icmp eq i64 %ref_count31, 0, !dbg !55
  %eq.i64 = zext i1 %eq to i64, !dbg !55
  %cond32 = trunc i64 %eq.i64 to i1, !dbg !55
  br i1 %cond32, label %then33, label %else34, !dbg !55

then33:                                           ; preds = %merge17
  %region36 = load ptr, ptr %region, align 8, !dbg !56
  %v.i6437 = ptrtoint ptr %region36 to i64, !dbg !56
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !56
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !56
  store i64 0, ptr %field39, align 8, !dbg !56
  br label %merge35, !dbg !56

else34:                                           ; preds = %merge17
  br label %merge35, !dbg !56

merge35:                                          ; preds = %else34, %then33
  %ifval40 = phi i64 [ 0, %then33 ], [ 0, %else34 ], !dbg !56
  ret i64 0, !dbg !57
}

define i64 @shared_memory_lock_write(ptr %0) !dbg !58 {
entry:
  %region = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %region, align 8, !dbg !57
  %region1 = load ptr, ptr %region, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %region1 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !57
  %is_mapped = load i64, ptr %field, align 8, !dbg !57
  %not.cmp = icmp eq i64 %is_mapped, 0, !dbg !57
  %not = zext i1 %not.cmp to i64, !dbg !57
  %cond = trunc i64 %not to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i64 1, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %region2 = load ptr, ptr %region, align 8, !dbg !59
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !59
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !59
  %write_locked = load i64, ptr %field5, align 8, !dbg !59
  %cond6 = trunc i64 %write_locked to i1, !dbg !59
  br i1 %cond6, label %then7, label %else8, !dbg !59

then7:                                            ; preds = %merge
  ret i64 4, !dbg !60

else8:                                            ; preds = %merge
  br label %merge9, !dbg !60

merge9:                                           ; preds = %else8
  %region10 = load ptr, ptr %region, align 8, !dbg !60
  %v.i6411 = ptrtoint ptr %region10 to i64, !dbg !60
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !60
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !60
  %config = load i64, ptr %field13, align 8, !dbg !60
  %s.ptr14 = inttoptr i64 %config to ptr, !dbg !60
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !60
  %mode = load i64, ptr %field15, align 8, !dbg !60
  %match.res = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res, align 8, !dbg !60
  %tag = and i64 %mode, 255, !dbg !60
  %match.cmp = icmp eq i64 %tag, 0, !dbg !60
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !60

match.end:                                        ; preds = %match.arm16
  %match.val = load i64, ptr %match.res, align 8, !dbg !61
  %region17 = load ptr, ptr %region, align 8, !dbg !62
  %v.i6418 = ptrtoint ptr %region17 to i64, !dbg !62
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !62
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !62
  store i64 1, ptr %field20, align 8, !dbg !62
  ret i64 0, !dbg !63

match.arm:                                        ; preds = %merge9
  ret i64 2, !dbg !61

match.next:                                       ; preds = %merge9
  br label %match.arm16, !dbg !61

match.arm16:                                      ; preds = %match.next
  br label %match.end, !dbg !61
}

define i64 @shared_memory_unlock_write(ptr %0) !dbg !64 {
entry:
  %region = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %region, align 8, !dbg !63
  %region1 = load ptr, ptr %region, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %region1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !63
  %write_locked = load i64, ptr %field, align 8, !dbg !63
  %not.cmp = icmp eq i64 %write_locked, 0, !dbg !63
  %not = zext i1 %not.cmp to i64, !dbg !63
  %cond = trunc i64 %not to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i64 1, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %region2 = load ptr, ptr %region, align 8, !dbg !66
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !66
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !66
  store i64 0, ptr %field5, align 8, !dbg !66
  ret i64 0, !dbg !67
}

define ptr @shared_memory_region_status(ptr %0) !dbg !68 {
entry:
  %region = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %region, align 8, !dbg !67
  %region1 = load ptr, ptr %region, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %region1 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !67
  %is_mapped = load i64, ptr %field, align 8, !dbg !67
  %not.cmp = icmp eq i64 %is_mapped, 0, !dbg !67
  %not = zext i1 %not.cmp to i64, !dbg !67
  %cond = trunc i64 %not to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %region2 = load ptr, ptr %region, align 8, !dbg !69
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !69
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !69
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !69
  %write_locked = load i64, ptr %field5, align 8, !dbg !69
  %cond6 = trunc i64 %write_locked to i1, !dbg !69
  br i1 %cond6, label %then7, label %else8, !dbg !69

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !70

else8:                                            ; preds = %merge
  br label %merge9, !dbg !70

merge9:                                           ; preds = %else8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !71
}

define i64 @IpcChannelKind.SharedMemory() {
entry:
  ret i64 0, !dbg !71
}

define i64 @IpcChannelKind.NamedPipe() {
entry:
  ret i64 1, !dbg !71
}

define i64 @IpcChannelKind.UnixSocket() {
entry:
  ret i64 2, !dbg !71
}

define i64 @IpcChannelKind.MessageQueue() {
entry:
  ret i64 3, !dbg !71
}

define i64 @IpcChannelKind.HardwareMailbox() {
entry:
  ret i64 4, !dbg !71
}

define ptr @ipc_channel_kind_name(i64 %0) !dbg !72 {
entry:
  %k = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %k, align 8, !dbg !71
  %k1 = load i64, ptr %k, align 8, !dbg !71
  %match.res = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res, align 8, !dbg !71
  %tag = and i64 %k1, 255, !dbg !71
  %match.cmp = icmp eq i64 %tag, 0, !dbg !71
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !71

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !73
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !74

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !74
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !74

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !75

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !75
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !75

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !76

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !76
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !76

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !77

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !77
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !77

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !73
}

define i64 @IpcChannelConfig.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !73
  %kind = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %kind, !dbg !73
}

define i64 @IpcChannelConfig.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcChannelConfig.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !73
  %name = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %name, !dbg !73
}

define i64 @IpcChannelConfig.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcChannelConfig.__field_get_buffer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !73
  %buffer_size = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %buffer_size, !dbg !73
}

define i64 @IpcChannelConfig.__field_set_buffer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcChannelConfig.__field_get_max_message_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !73
  %max_message_size = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %max_message_size, !dbg !73
}

define i64 @IpcChannelConfig.__field_set_max_message_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcChannelConfig.__field_get_blocking(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !73
  %blocking = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %blocking, !dbg !73
}

define i64 @IpcChannelConfig.__field_set_blocking(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcChannelConfig.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !73
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %timeout_ms, !dbg !73
}

define i64 @IpcChannelConfig.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcChannelConfig.__field_get_bidirectional(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !73
  %bidirectional = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %bidirectional, !dbg !73
}

define i64 @IpcChannelConfig.__field_set_bidirectional(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_channel_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !73
  %channel_config = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %channel_config, !dbg !73
}

define i64 @IpcEndpoint.__field_set_channel_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_endpoint_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !73
  %endpoint_id = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %endpoint_id, !dbg !73
}

define i64 @IpcEndpoint.__field_set_endpoint_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_is_sender(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !73
  %is_sender = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %is_sender, !dbg !73
}

define i64 @IpcEndpoint.__field_set_is_sender(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_is_connected(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !73
  %is_connected = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %is_connected, !dbg !73
}

define i64 @IpcEndpoint.__field_set_is_connected(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_messages_sent(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !73
  %messages_sent = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %messages_sent, !dbg !73
}

define i64 @IpcEndpoint.__field_set_messages_sent(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_messages_received(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !73
  %messages_received = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %messages_received, !dbg !73
}

define i64 @IpcEndpoint.__field_set_messages_received(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_bytes_transferred(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !73
  %bytes_transferred = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %bytes_transferred, !dbg !73
}

define i64 @IpcEndpoint.__field_set_bytes_transferred(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @IpcEndpoint.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !73
  %errors = load i64, ptr %f.ptr, align 8, !dbg !73
  ret i64 %errors, !dbg !73
}

define i64 @IpcEndpoint.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !73
  store i64 %1, ptr %f.ptr, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define ptr @ipc_channel_config_default(i64 %0) !dbg !78 {
entry:
  %kind = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %kind, align 8, !dbg !73
  %buf_size = alloca i64, align 8, !dbg !85
  store i64 4096, ptr %buf_size, align 8, !dbg !85
    #dbg_declare(ptr %buf_size, !80, !DIExpression(), !86)
  %max_msg = alloca i64, align 8, !dbg !87
  store i64 1024, ptr %max_msg, align 8, !dbg !87
    #dbg_declare(ptr %max_msg, !81, !DIExpression(), !88)
  %blocking = alloca i64, align 8, !dbg !89
  store i64 1, ptr %blocking, align 8, !dbg !89
    #dbg_declare(ptr %blocking, !82, !DIExpression(), !90)
  %timeout = alloca i64, align 8, !dbg !91
  store i64 5000, ptr %timeout, align 8, !dbg !91
    #dbg_declare(ptr %timeout, !83, !DIExpression(), !92)
  %bidir = alloca i64, align 8, !dbg !93
  store i64 0, ptr %bidir, align 8, !dbg !93
    #dbg_declare(ptr %bidir, !84, !DIExpression(), !94)
  %kind1 = load i64, ptr %kind, align 8, !dbg !93
  %match.res = alloca i64, align 8, !dbg !93
  store i64 0, ptr %match.res, align 8, !dbg !93
  %tag = and i64 %kind1, 255, !dbg !93
  %match.cmp = icmp eq i64 %tag, 0, !dbg !93
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !93

match.end:                                        ; preds = %match.arm11, %match.next10, %match.arm8, %match.arm5, %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !95
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %kind13 = load i64, ptr %kind, align 8, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !96
  store i64 %kind13, ptr %field, align 8, !dbg !96
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !96
  %buf_size15 = load i64, ptr %buf_size, align 8, !dbg !96
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !96
  store i64 %buf_size15, ptr %field16, align 8, !dbg !96
  %max_msg17 = load i64, ptr %max_msg, align 8, !dbg !96
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !96
  store i64 %max_msg17, ptr %field18, align 8, !dbg !96
  %blocking19 = load i64, ptr %blocking, align 8, !dbg !96
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !96
  store i64 %blocking19, ptr %field20, align 8, !dbg !96
  %timeout21 = load i64, ptr %timeout, align 8, !dbg !96
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !96
  store i64 %timeout21, ptr %field22, align 8, !dbg !96
  %bidir23 = load i64, ptr %bidir, align 8, !dbg !96
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !96
  store i64 %bidir23, ptr %field24, align 8, !dbg !96
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !96
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !96
  ret ptr %ret.ptr, !dbg !96

match.arm:                                        ; preds = %entry
  store i64 65536, ptr %buf_size, align 8, !dbg !97
  store i64 65536, ptr %max_msg, align 8, !dbg !98
  store i64 1, ptr %bidir, align 8, !dbg !99
  store i64 1, ptr %match.res, align 8, !dbg !99
  br label %match.end, !dbg !99

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !99
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !99

match.arm2:                                       ; preds = %match.next
  store i64 4096, ptr %buf_size, align 8, !dbg !100
  store i64 0, ptr %bidir, align 8, !dbg !101
  store i64 0, ptr %match.res, align 8, !dbg !101
  br label %match.end, !dbg !101

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !101
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !101

match.arm5:                                       ; preds = %match.next4
  store i64 8192, ptr %buf_size, align 8, !dbg !102
  store i64 1, ptr %bidir, align 8, !dbg !103
  store i64 1, ptr %match.res, align 8, !dbg !103
  br label %match.end, !dbg !103

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !103
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !103

match.arm8:                                       ; preds = %match.next7
  store i64 4096, ptr %buf_size, align 8, !dbg !104
  store i64 4096, ptr %max_msg, align 8, !dbg !105
  store i64 4096, ptr %match.res, align 8, !dbg !105
  br label %match.end, !dbg !105

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !105
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !105

match.arm11:                                      ; preds = %match.next10
  store i64 256, ptr %buf_size, align 8, !dbg !106
  store i64 256, ptr %max_msg, align 8, !dbg !107
  store i64 1000, ptr %timeout, align 8, !dbg !95
  store i64 1000, ptr %match.res, align 8, !dbg !95
  br label %match.end, !dbg !95
}

define ptr @ipc_endpoint_new(ptr %0, i64 %1, i1 %2) !dbg !108 {
entry:
  %config = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %config, align 8, !dbg !96
  %id = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %id, align 8, !dbg !96
  %is_sender = alloca i64, align 8, !dbg !96
  %p.nat = zext i1 %2 to i64, !dbg !96
  store i64 %p.nat, ptr %is_sender, align 8, !dbg !96
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %config1 = load ptr, ptr %config, align 8, !dbg !109
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !109
  store i64 %v.i64, ptr %field, align 8, !dbg !109
  %id2 = load i64, ptr %id, align 8, !dbg !109
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !109
  store i64 %id2, ptr %field3, align 8, !dbg !109
  %is_sender4 = load i64, ptr %is_sender, align 8, !dbg !109
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !109
  store i64 %is_sender4, ptr %field5, align 8, !dbg !109
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !109
  store i64 0, ptr %field6, align 8, !dbg !109
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !109
  store i64 0, ptr %field7, align 8, !dbg !109
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !109
  store i64 0, ptr %field8, align 8, !dbg !109
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !109
  store i64 0, ptr %field9, align 8, !dbg !109
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !109
  store i64 0, ptr %field10, align 8, !dbg !109
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !109
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !109
  ret ptr %ret.ptr, !dbg !109
}

define i64 @ipc_endpoint_connect(ptr %0) !dbg !110 {
entry:
  %ep = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %ep, align 8, !dbg !109
  %ep1 = load ptr, ptr %ep, align 8, !dbg !109
  %v.i64 = ptrtoint ptr %ep1 to i64, !dbg !109
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !109
  %is_connected = load i64, ptr %field, align 8, !dbg !109
  %cond = trunc i64 %is_connected to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  ret i64 4, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %ep2 = load ptr, ptr %ep, align 8, !dbg !112
  %v.i643 = ptrtoint ptr %ep2 to i64, !dbg !112
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !112
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !112
  store i64 1, ptr %field5, align 8, !dbg !112
  ret i64 0, !dbg !113
}

define i64 @ipc_endpoint_disconnect(ptr %0) !dbg !114 {
entry:
  %ep = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %ep, align 8, !dbg !113
  %ep1 = load ptr, ptr %ep, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %ep1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !113
  %is_connected = load i64, ptr %field, align 8, !dbg !113
  %not.cmp = icmp eq i64 %is_connected, 0, !dbg !113
  %not = zext i1 %not.cmp to i64, !dbg !113
  %cond = trunc i64 %not to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i64 6, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %ep2 = load ptr, ptr %ep, align 8, !dbg !116
  %v.i643 = ptrtoint ptr %ep2 to i64, !dbg !116
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !116
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !116
  store i64 0, ptr %field5, align 8, !dbg !116
  ret i64 0, !dbg !117
}

define ptr @ipc_endpoint_status(ptr %0) !dbg !118 {
entry:
  %ep = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %ep, align 8, !dbg !117
  %ep1 = load ptr, ptr %ep, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %ep1 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !117
  %is_connected = load i64, ptr %field, align 8, !dbg !117
  %not.cmp = icmp eq i64 %is_connected, 0, !dbg !117
  %not = zext i1 %not.cmp to i64, !dbg !117
  %cond = trunc i64 %not to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %ep2 = load ptr, ptr %ep, align 8, !dbg !119
  %v.i643 = ptrtoint ptr %ep2 to i64, !dbg !119
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !119
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !119
  %is_sender = load i64, ptr %field5, align 8, !dbg !119
  %cond6 = trunc i64 %is_sender to i1, !dbg !119
  br i1 %cond6, label %then7, label %else8, !dbg !119

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !120

else8:                                            ; preds = %merge
  br label %merge9, !dbg !120

merge9:                                           ; preds = %else8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !121
}

define i64 @IpcPlatformMapping.__field_get_channel_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !121
  %channel_kind = load i64, ptr %f.ptr, align 8, !dbg !121
  ret i64 %channel_kind, !dbg !121
}

define i64 @IpcPlatformMapping.__field_set_channel_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !121
  store i64 %1, ptr %f.ptr, align 8, !dbg !121
  ret i64 0, !dbg !121
}

define i64 @IpcPlatformMapping.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !121
  %platform = load i64, ptr %f.ptr, align 8, !dbg !121
  ret i64 %platform, !dbg !121
}

define i64 @IpcPlatformMapping.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !121
  store i64 %1, ptr %f.ptr, align 8, !dbg !121
  ret i64 0, !dbg !121
}

define i64 @IpcPlatformMapping.__field_get_supported(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !121
  %supported = load i64, ptr %f.ptr, align 8, !dbg !121
  ret i64 %supported, !dbg !121
}

define i64 @IpcPlatformMapping.__field_set_supported(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !121
  store i64 %1, ptr %f.ptr, align 8, !dbg !121
  ret i64 0, !dbg !121
}

define i64 @IpcPlatformMapping.__field_get_syscall_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !121
  %syscall_name = load i64, ptr %f.ptr, align 8, !dbg !121
  ret i64 %syscall_name, !dbg !121
}

define i64 @IpcPlatformMapping.__field_set_syscall_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !121
  store i64 %1, ptr %f.ptr, align 8, !dbg !121
  ret i64 0, !dbg !121
}

define i64 @IpcPlatformMapping.__field_get_requires_capability(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !121
  %requires_capability = load i64, ptr %f.ptr, align 8, !dbg !121
  ret i64 %requires_capability, !dbg !121
}

define i64 @IpcPlatformMapping.__field_set_requires_capability(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !121
  store i64 %1, ptr %f.ptr, align 8, !dbg !121
  ret i64 0, !dbg !121
}

define i64 @IpcPlatformTable.__field_get_mappings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !121
  %mappings = load i64, ptr %f.ptr, align 8, !dbg !121
  ret i64 %mappings, !dbg !121
}

define i64 @IpcPlatformTable.__field_set_mappings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !121
  store i64 %1, ptr %f.ptr, align 8, !dbg !121
  ret i64 0, !dbg !121
}

define internal void @add_mapping(ptr %0, i64 %1, ptr %2, i1 %3, ptr %4, ptr %5) !dbg !122 {
entry:
  %table = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %table, align 8, !dbg !121
  %kind = alloca i64, align 8, !dbg !121
  store i64 %1, ptr %kind, align 8, !dbg !121
  %platform = alloca ptr, align 8, !dbg !121
  store ptr %2, ptr %platform, align 8, !dbg !121
  %supported = alloca i64, align 8, !dbg !121
  %p.nat = zext i1 %3 to i64, !dbg !121
  store i64 %p.nat, ptr %supported, align 8, !dbg !121
  %syscall_name = alloca ptr, align 8, !dbg !121
  store ptr %4, ptr %syscall_name, align 8, !dbg !121
  %cap = alloca ptr, align 8, !dbg !121
  store ptr %5, ptr %cap, align 8, !dbg !121
  %table1 = load ptr, ptr %table, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %table1 to i64, !dbg !121
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !121
  %mappings = load i64, ptr %field, align 8, !dbg !121
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !121
  %kind2 = load i64, ptr %kind, align 8, !dbg !121
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !121
  store i64 %kind2, ptr %field3, align 8, !dbg !121
  %platform4 = load ptr, ptr %platform, align 8, !dbg !121
  %v.i645 = ptrtoint ptr %platform4 to i64, !dbg !121
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !121
  store i64 %v.i645, ptr %field6, align 8, !dbg !121
  %supported7 = load i64, ptr %supported, align 8, !dbg !121
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !121
  store i64 %supported7, ptr %field8, align 8, !dbg !121
  %syscall_name9 = load ptr, ptr %syscall_name, align 8, !dbg !121
  %v.i6410 = ptrtoint ptr %syscall_name9 to i64, !dbg !121
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !121
  store i64 %v.i6410, ptr %field11, align 8, !dbg !121
  %cap12 = load ptr, ptr %cap, align 8, !dbg !121
  %v.i6413 = ptrtoint ptr %cap12 to i64, !dbg !121
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !121
  store i64 %v.i6413, ptr %field14, align 8, !dbg !121
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !121
  %call = call i64 @List.push(i64 %mappings, i64 %struct.i64), !dbg !121
  ret void, !dbg !121
}

declare i64 @List.push(i64, i64)

define ptr @ipc_platform_mappings() !dbg !123 {
entry:
  %table = alloca ptr, align 8, !dbg !126
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !126
  %call = call i64 @List.new(), !dbg !126
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !126
  store i64 %call, ptr %field, align 8, !dbg !126
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !126
  store i64 %struct.i64, ptr %table, align 8, !dbg !126
    #dbg_declare(ptr %table, !125, !DIExpression(), !127)
  %table1 = load ptr, ptr %table, align 8, !dbg !126
  %v.i64 = ptrtoint ptr %table1 to i64, !dbg !126
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr, ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table2 = load ptr, ptr %table, align 8, !dbg !126
  %v.i643 = ptrtoint ptr %table2 to i64, !dbg !126
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr4, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table5 = load ptr, ptr %table, align 8, !dbg !126
  %v.i646 = ptrtoint ptr %table5 to i64, !dbg !126
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr7, ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table8 = load ptr, ptr %table, align 8, !dbg !126
  %v.i649 = ptrtoint ptr %table8 to i64, !dbg !126
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr10, ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table11 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6412 = ptrtoint ptr %table11 to i64, !dbg !126
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr13, ptr inttoptr (i64 4 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table14 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6415 = ptrtoint ptr %table14 to i64, !dbg !126
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr16, ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table17 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6418 = ptrtoint ptr %table17 to i64, !dbg !126
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr19, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table20 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6421 = ptrtoint ptr %table20 to i64, !dbg !126
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr22, ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table23 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6424 = ptrtoint ptr %table23 to i64, !dbg !126
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr25, ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table26 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6427 = ptrtoint ptr %table26 to i64, !dbg !126
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr28, ptr inttoptr (i64 4 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table29 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6430 = ptrtoint ptr %table29 to i64, !dbg !126
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr31, ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table32 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6433 = ptrtoint ptr %table32 to i64, !dbg !126
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr34, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table35 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6436 = ptrtoint ptr %table35 to i64, !dbg !126
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr37, ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table38 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6439 = ptrtoint ptr %table38 to i64, !dbg !126
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr40, ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table41 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6442 = ptrtoint ptr %table41 to i64, !dbg !126
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr43, ptr inttoptr (i64 4 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table44 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6445 = ptrtoint ptr %table44 to i64, !dbg !126
  %a.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr46, ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table47 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6448 = ptrtoint ptr %table47 to i64, !dbg !126
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr49, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table50 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6451 = ptrtoint ptr %table50 to i64, !dbg !126
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr52, ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table53 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6454 = ptrtoint ptr %table53 to i64, !dbg !126
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr55, ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table56 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6457 = ptrtoint ptr %table56 to i64, !dbg !126
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr58, ptr inttoptr (i64 4 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), i1 true, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table59 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6460 = ptrtoint ptr %table59 to i64, !dbg !126
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr61, ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table62 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6463 = ptrtoint ptr %table62 to i64, !dbg !126
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr64, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table65 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6466 = ptrtoint ptr %table65 to i64, !dbg !126
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr67, ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table68 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6469 = ptrtoint ptr %table68 to i64, !dbg !126
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr70, ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table71 = load ptr, ptr %table, align 8, !dbg !126
  %v.i6472 = ptrtoint ptr %table71 to i64, !dbg !126
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !126
  call void @add_mapping(ptr %a.ptr73, ptr inttoptr (i64 4 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), i1 false, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %table74 = load ptr, ptr %table, align 8, !dbg !128
  %v.i6475 = ptrtoint ptr %table74 to i64, !dbg !128
  %ret.ptr = inttoptr i64 %v.i6475 to ptr, !dbg !128
  ret ptr %ret.ptr, !dbg !128
}

declare i64 @List.new()

define i1 @ipc_platform_supported(i64 %0, ptr %1) !dbg !129 {
entry:
  %kind = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %kind, align 8, !dbg !128
  %platform = alloca ptr, align 8, !dbg !128
  store ptr %1, ptr %platform, align 8, !dbg !128
  %call = call ptr @ipc_platform_mappings(), !dbg !136
  %r.nat = ptrtoint ptr %call to i64, !dbg !136
  %table = alloca i64, align 8, !dbg !136
  store i64 %r.nat, ptr %table, align 8, !dbg !136
    #dbg_declare(ptr %table, !131, !DIExpression(), !137)
  %kind1 = load i64, ptr %kind, align 8, !dbg !138
  %a.ptr = inttoptr i64 %kind1 to ptr, !dbg !138
  %call2 = call ptr @ipc_channel_kind_name(ptr %a.ptr), !dbg !138
  %r.nat3 = ptrtoint ptr %call2 to i64, !dbg !138
  %kind_name = alloca i64, align 8, !dbg !138
  store i64 %r.nat3, ptr %kind_name, align 8, !dbg !138
    #dbg_declare(ptr %kind_name, !132, !DIExpression(), !139)
  %i = alloca i64, align 8, !dbg !140
  store i64 0, ptr %i, align 8, !dbg !140
    #dbg_declare(ptr %i, !133, !DIExpression(), !141)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !142
  %mappings = load i64, ptr %field, align 8, !dbg !142
  %call4 = call i64 @List.len(i64 %mappings), !dbg !142
  %len = alloca i64, align 8, !dbg !142
  store i64 %call4, ptr %len, align 8, !dbg !142
    #dbg_declare(ptr %len, !134, !DIExpression(), !143)
  br label %while.cond, !dbg !144

while.cond:                                       ; preds = %merge, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !144
  %lt = icmp slt i64 %i5, %call4, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond, label %while.body, label %while.end, !dbg !144

while.body:                                       ; preds = %while.cond
  %s.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !145
  %field7 = getelementptr inbounds nuw { i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !145
  %mappings8 = load i64, ptr %field7, align 8, !dbg !145
  %i9 = load i64, ptr %i, align 8, !dbg !145
  %idx = call i64 @List.__index(i64 %mappings8, i64 %i9), !dbg !145
  %m = alloca i64, align 8, !dbg !145
  store i64 %idx, ptr %m, align 8, !dbg !145
    #dbg_declare(ptr %m, !135, !DIExpression(), !146)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !145
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !145
  %platform12 = load i64, ptr %field11, align 8, !dbg !145
  %platform13 = load ptr, ptr %platform, align 8, !dbg !145
  %v.i64 = ptrtoint ptr %platform13 to i64, !dbg !145
  %streq = call i64 @str_eq(i64 %platform12, i64 %v.i64), !dbg !145
  %cond14 = trunc i64 %streq to i1, !dbg !145
  br i1 %cond14, label %then, label %else, !dbg !145

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !147

then:                                             ; preds = %while.body
  %s.ptr15 = inttoptr i64 %idx to ptr, !dbg !145
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !145
  %channel_kind = load i64, ptr %field16, align 8, !dbg !145
  %a.ptr17 = inttoptr i64 %channel_kind to ptr, !dbg !145
  %call18 = call ptr @ipc_channel_kind_name(ptr %a.ptr17), !dbg !145
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !145
  %streq20 = call i64 @str_eq(i64 %r.nat19, i64 %r.nat3), !dbg !145
  %cond21 = trunc i64 %streq20 to i1, !dbg !145
  br i1 %cond21, label %then22, label %else23, !dbg !145

else:                                             ; preds = %while.body
  br label %merge, !dbg !148

merge:                                            ; preds = %else, %merge24
  %ifval = phi i64 [ 0, %merge24 ], [ 0, %else ], !dbg !148
  %i27 = load i64, ptr %i, align 8, !dbg !149
  %add = add i64 %i27, 1, !dbg !149
  store i64 %add, ptr %i, align 8, !dbg !149
  br label %while.cond, !dbg !149

then22:                                           ; preds = %then
  %s.ptr25 = inttoptr i64 %idx to ptr, !dbg !148
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !148
  %supported = load i64, ptr %field26, align 8, !dbg !148
  %r.i1 = trunc i64 %supported to i1, !dbg !148
  ret i1 %r.i1, !dbg !148

else23:                                           ; preds = %then
  br label %merge24, !dbg !148

merge24:                                          ; preds = %else23
  br label %merge, !dbg !148
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/ipc/ipc_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ipc_error_name", linkageName: "ipc_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 38, column: 43, scope: !2)
!6 = !DILocation(line: 26, column: 28, scope: !2)
!7 = !DILocation(line: 27, column: 32, scope: !2)
!8 = !DILocation(line: 28, column: 40, scope: !2)
!9 = !DILocation(line: 29, column: 39, scope: !2)
!10 = !DILocation(line: 30, column: 37, scope: !2)
!11 = !DILocation(line: 31, column: 35, scope: !2)
!12 = !DILocation(line: 32, column: 40, scope: !2)
!13 = !DILocation(line: 33, column: 31, scope: !2)
!14 = !DILocation(line: 34, column: 35, scope: !2)
!15 = !DILocation(line: 35, column: 31, scope: !2)
!16 = !DILocation(line: 36, column: 44, scope: !2)
!17 = !DILocation(line: 37, column: 38, scope: !2)
!18 = distinct !DISubprogram(name: "ipc_error_is_fatal", linkageName: "ipc_error_is_fatal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 49, column: 16, scope: !18)
!20 = !DILocation(line: 44, column: 28, scope: !18)
!21 = !DILocation(line: 45, column: 32, scope: !18)
!22 = !DILocation(line: 46, column: 31, scope: !18)
!23 = !DILocation(line: 47, column: 35, scope: !18)
!24 = !DILocation(line: 48, column: 37, scope: !18)
!25 = distinct !DISubprogram(name: "shared_memory_mode_name", linkageName: "shared_memory_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 65, column: 43, scope: !25)
!27 = !DILocation(line: 63, column: 40, scope: !25)
!28 = !DILocation(line: 64, column: 41, scope: !25)
!29 = distinct !DISubprogram(name: "shared_memory_config_default", linkageName: "shared_memory_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 88, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "shared_memory_region_new", linkageName: "shared_memory_region_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 99, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "shared_memory_validate", linkageName: "shared_memory_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 110, column: 22, scope: !33)
!35 = !DILocation(line: 112, column: 9, scope: !33)
!36 = !DILocation(line: 119, column: 48, scope: !33)
!37 = !DILocation(line: 116, column: 48, scope: !33)
!38 = !DILocation(line: 124, column: 9, scope: !33)
!39 = !DILocation(line: 126, column: 22, scope: !33)
!40 = !DILocation(line: 127, column: 5, scope: !33)
!41 = distinct !DISubprogram(name: "shared_memory_map", linkageName: "shared_memory_map", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "max_maps", scope: !41, file: !1, line: 134, type: !44)
!44 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!45 = !DILocation(line: 132, column: 9, scope: !41)
!46 = !DILocation(line: 134, column: 5, scope: !41)
!47 = !DILocation(line: 134, scope: !41)
!48 = !DILocation(line: 136, column: 9, scope: !41)
!49 = !DILocation(line: 138, column: 22, scope: !41)
!50 = !DILocation(line: 139, column: 48, scope: !41)
!51 = !DILocation(line: 140, column: 5, scope: !41)
!52 = distinct !DISubprogram(name: "shared_memory_unmap", linkageName: "shared_memory_unmap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 145, column: 9, scope: !52)
!54 = !DILocation(line: 148, column: 9, scope: !52)
!55 = !DILocation(line: 151, column: 26, scope: !52)
!56 = !DILocation(line: 153, column: 49, scope: !52)
!57 = !DILocation(line: 154, column: 5, scope: !52)
!58 = distinct !DISubprogram(name: "shared_memory_lock_write", linkageName: "shared_memory_lock_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 159, column: 9, scope: !58)
!60 = !DILocation(line: 162, column: 9, scope: !58)
!61 = !DILocation(line: 165, column: 40, scope: !58)
!62 = !DILocation(line: 168, column: 25, scope: !58)
!63 = !DILocation(line: 169, column: 5, scope: !58)
!64 = distinct !DISubprogram(name: "shared_memory_unlock_write", linkageName: "shared_memory_unlock_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 174, column: 9, scope: !64)
!66 = !DILocation(line: 176, column: 25, scope: !64)
!67 = !DILocation(line: 177, column: 5, scope: !64)
!68 = distinct !DISubprogram(name: "shared_memory_region_status", linkageName: "shared_memory_region_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 182, column: 9, scope: !68)
!70 = !DILocation(line: 185, column: 9, scope: !68)
!71 = !DILocation(line: 187, column: 5, scope: !68)
!72 = distinct !DISubprogram(name: "ipc_channel_kind_name", linkageName: "ipc_channel_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 206, column: 45, scope: !72)
!74 = !DILocation(line: 202, column: 42, scope: !72)
!75 = !DILocation(line: 203, column: 39, scope: !72)
!76 = !DILocation(line: 204, column: 40, scope: !72)
!77 = !DILocation(line: 205, column: 42, scope: !72)
!78 = distinct !DISubprogram(name: "ipc_channel_config_default", linkageName: "ipc_channel_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83, !84}
!80 = !DILocalVariable(name: "buf_size", scope: !78, file: !1, line: 232, type: !44)
!81 = !DILocalVariable(name: "max_msg", scope: !78, file: !1, line: 233, type: !44)
!82 = !DILocalVariable(name: "blocking", scope: !78, file: !1, line: 234, type: !44)
!83 = !DILocalVariable(name: "timeout", scope: !78, file: !1, line: 235, type: !44)
!84 = !DILocalVariable(name: "bidir", scope: !78, file: !1, line: 236, type: !44)
!85 = !DILocation(line: 232, column: 5, scope: !78)
!86 = !DILocation(line: 232, scope: !78)
!87 = !DILocation(line: 233, column: 5, scope: !78)
!88 = !DILocation(line: 233, scope: !78)
!89 = !DILocation(line: 234, column: 5, scope: !78)
!90 = !DILocation(line: 234, scope: !78)
!91 = !DILocation(line: 235, column: 5, scope: !78)
!92 = !DILocation(line: 235, scope: !78)
!93 = !DILocation(line: 236, column: 5, scope: !78)
!94 = !DILocation(line: 236, scope: !78)
!95 = !DILocation(line: 258, column: 21, scope: !78)
!96 = !DILocation(line: 261, column: 5, scope: !78)
!97 = !DILocation(line: 239, column: 22, scope: !78)
!98 = !DILocation(line: 240, column: 21, scope: !78)
!99 = !DILocation(line: 241, column: 19, scope: !78)
!100 = !DILocation(line: 244, column: 22, scope: !78)
!101 = !DILocation(line: 245, column: 19, scope: !78)
!102 = !DILocation(line: 248, column: 22, scope: !78)
!103 = !DILocation(line: 249, column: 19, scope: !78)
!104 = !DILocation(line: 252, column: 22, scope: !78)
!105 = !DILocation(line: 253, column: 21, scope: !78)
!106 = !DILocation(line: 256, column: 22, scope: !78)
!107 = !DILocation(line: 257, column: 21, scope: !78)
!108 = distinct !DISubprogram(name: "ipc_endpoint_new", linkageName: "ipc_endpoint_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 273, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "ipc_endpoint_connect", linkageName: "ipc_endpoint_connect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 287, column: 9, scope: !110)
!112 = !DILocation(line: 289, column: 21, scope: !110)
!113 = !DILocation(line: 290, column: 5, scope: !110)
!114 = distinct !DISubprogram(name: "ipc_endpoint_disconnect", linkageName: "ipc_endpoint_disconnect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 295, column: 9, scope: !114)
!116 = !DILocation(line: 297, column: 21, scope: !114)
!117 = !DILocation(line: 298, column: 5, scope: !114)
!118 = distinct !DISubprogram(name: "ipc_endpoint_status", linkageName: "ipc_endpoint_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 303, column: 9, scope: !118)
!120 = !DILocation(line: 306, column: 9, scope: !118)
!121 = !DILocation(line: 308, column: 5, scope: !118)
!122 = distinct !DISubprogram(name: "add_mapping", linkageName: "add_mapping", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = distinct !DISubprogram(name: "ipc_platform_mappings", linkageName: "ipc_platform_mappings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "table", scope: !123, file: !1, line: 336, type: !44)
!126 = !DILocation(line: 336, column: 5, scope: !123)
!127 = !DILocation(line: 336, scope: !123)
!128 = !DILocation(line: 367, column: 5, scope: !123)
!129 = distinct !DISubprogram(name: "ipc_platform_supported", linkageName: "ipc_platform_supported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133, !134, !135}
!131 = !DILocalVariable(name: "table", scope: !129, file: !1, line: 371, type: !44)
!132 = !DILocalVariable(name: "kind_name", scope: !129, file: !1, line: 372, type: !44)
!133 = !DILocalVariable(name: "i", scope: !129, file: !1, line: 373, type: !44)
!134 = !DILocalVariable(name: "len", scope: !129, file: !1, line: 374, type: !44)
!135 = !DILocalVariable(name: "m", scope: !129, file: !1, line: 376, type: !44)
!136 = !DILocation(line: 371, column: 5, scope: !129)
!137 = !DILocation(line: 371, scope: !129)
!138 = !DILocation(line: 372, column: 5, scope: !129)
!139 = !DILocation(line: 372, scope: !129)
!140 = !DILocation(line: 373, column: 5, scope: !129)
!141 = !DILocation(line: 373, scope: !129)
!142 = !DILocation(line: 374, column: 5, scope: !129)
!143 = !DILocation(line: 374, scope: !129)
!144 = !DILocation(line: 375, column: 5, scope: !129)
!145 = !DILocation(line: 376, column: 9, scope: !129)
!146 = !DILocation(line: 376, scope: !129)
!147 = !DILocation(line: 384, column: 5, scope: !129)
!148 = !DILocation(line: 379, column: 17, scope: !129)
!149 = !DILocation(line: 382, column: 11, scope: !129)
