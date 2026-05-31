; ModuleID = 'bootstrap/stage2/src/runtime/security/seccomp.vl'
source_filename = "bootstrap/stage2/src/runtime/security/seccomp.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ARG_OP_EQ = constant i64 0
@ARG_OP_NE = constant i64 1
@ARG_OP_LT = constant i64 2
@ARG_OP_GT = constant i64 3
@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"allow\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"deny\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"log\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trap\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"errno\00" }>
@.vstr.5 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"linux_aarch64\00" }>
@.vstr.7 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"linux_riscv64\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"generic\00" }>
@.vstr.9 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"DeniedSyscall\00" }>
@.vstr.10 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"NoProfile\00" }>
@.vstr.11 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"ProfileConflict\00" }>
@.vstr.12 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"UnsupportedPlatform\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"allowed\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"denied\00" }>
@.vstr.15 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"conditional\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"open\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"connect\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"accept\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sendto\00" }>
@.vstr.27 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"recvfrom\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"openat\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.34 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"connect\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"accept\00" }>
@.vstr.39 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"no registered profile named: \00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"syscall \00" }>
@.vstr.45 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c" invoked with no active sandbox profile\00" }>
@.vstr.46 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"active profile not found in registered profiles (internal error)\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"syscall \00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" (num \00" }>
@.vstr.49 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c") denied by profile \00" }>
@.vstr.50 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" (default: \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.52 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"duplicate sandbox profile name: \00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"conflicting rules for syscall \00" }>
@.vstr.55 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" in profile \00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" vs \00" }>
@.vstr.58 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"seccomp: riscv64 syscall table not yet implemented\00" }>
@.vstr.59 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.60 = internal constant <{ i64, [66 x i8] }> <{ i64 65, [66 x i8] c"seccomp filtering requires a specific Linux platform, not Generic\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"(none)\00" }>
@.vstr.63 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"SeccompChecker(platform=\00" }>
@.vstr.64 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", profiles=\00" }>
@.vstr.65 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", active=\00" }>
@.vstr.66 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", violations=\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.68 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"compute_only\00" }>
@.vstr.69 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.70 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.72 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.75 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.76 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.77 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"network_server\00" }>
@.vstr.78 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.79 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.80 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.81 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.82 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.83 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.84 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.85 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.86 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.87 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.88 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.90 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.91 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.92 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"connect\00" }>
@.vstr.93 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"connect\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"accept\00" }>
@.vstr.95 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"accept\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sendto\00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sendto\00" }>
@.vstr.98 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"recvfrom\00" }>
@.vstr.99 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"recvfrom\00" }>
@.vstr.100 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.101 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.102 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"file_processor\00" }>
@.vstr.103 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.104 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.105 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.106 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.107 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.108 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.109 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"open\00" }>
@.vstr.110 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"open\00" }>
@.vstr.111 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.112 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.113 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.114 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.115 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.116 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.117 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.118 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

define i64 @SyscallAction.Allow() {
entry:
  ret i64 0
}

define i64 @SyscallAction.Deny() {
entry:
  ret i64 1
}

define i64 @SyscallAction.Log() {
entry:
  ret i64 2
}

define i64 @SyscallAction.Trap() {
entry:
  ret i64 3
}

define i64 @SyscallAction.Errno() {
entry:
  ret i64 4
}

define i64 @PlatformSyscalls.Linux_x86_64() {
entry:
  ret i64 0
}

define i64 @PlatformSyscalls.Linux_aarch64() {
entry:
  ret i64 1
}

define i64 @PlatformSyscalls.Linux_riscv64() {
entry:
  ret i64 2
}

define i64 @PlatformSyscalls.Generic() {
entry:
  ret i64 3
}

define i64 @SeccompViolationKind.DeniedSyscall() {
entry:
  ret i64 0
}

define i64 @SeccompViolationKind.NoProfile() {
entry:
  ret i64 1
}

define i64 @SeccompViolationKind.ProfileConflict() {
entry:
  ret i64 2
}

define i64 @SeccompViolationKind.UnsupportedPlatform() {
entry:
  ret i64 3
}

define i64 @AllowResult.Allowed() {
entry:
  ret i64 0
}

define i64 @AllowResult.Denied() {
entry:
  ret i64 1
}

define i64 @AllowResult.Conditional() {
entry:
  ret i64 2
}

define i64 @SyscallRule.__field_get_syscall_num(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %syscall_num = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_num
}

define i64 @SyscallRule.__field_set_syscall_num(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_syscall_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %syscall_name = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_name
}

define i64 @SyscallRule.__field_set_syscall_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_action(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %action = load i64, ptr %f.ptr, align 8
  ret i64 %action
}

define i64 @SyscallRule.__field_set_action(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_has_arg_filter(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_arg_filter = load i64, ptr %f.ptr, align 8
  ret i64 %has_arg_filter
}

define i64 @SyscallRule.__field_set_has_arg_filter(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %arg_index = load i64, ptr %f.ptr, align 8
  ret i64 %arg_index
}

define i64 @SyscallRule.__field_set_arg_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %arg_value = load i64, ptr %f.ptr, align 8
  ret i64 %arg_value
}

define i64 @SyscallRule.__field_set_arg_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %arg_op = load i64, ptr %f.ptr, align 8
  ret i64 %arg_op
}

define i64 @SyscallRule.__field_set_arg_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_errno_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %errno_value = load i64, ptr %f.ptr, align 8
  ret i64 %errno_value
}

define i64 @SyscallRule.__field_set_errno_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SandboxProfile.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_syscall_num(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %rules_syscall_num = load i64, ptr %f.ptr, align 8
  ret i64 %rules_syscall_num
}

define i64 @SandboxProfile.__field_set_rules_syscall_num(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_syscall_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %rules_syscall_name = load i64, ptr %f.ptr, align 8
  ret i64 %rules_syscall_name
}

define i64 @SandboxProfile.__field_set_rules_syscall_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_action(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %rules_action = load i64, ptr %f.ptr, align 8
  ret i64 %rules_action
}

define i64 @SandboxProfile.__field_set_rules_action(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_has_arg_filter(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %rules_has_arg_filter = load i64, ptr %f.ptr, align 8
  ret i64 %rules_has_arg_filter
}

define i64 @SandboxProfile.__field_set_rules_has_arg_filter(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_arg_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %rules_arg_index = load i64, ptr %f.ptr, align 8
  ret i64 %rules_arg_index
}

define i64 @SandboxProfile.__field_set_rules_arg_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_arg_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %rules_arg_value = load i64, ptr %f.ptr, align 8
  ret i64 %rules_arg_value
}

define i64 @SandboxProfile.__field_set_rules_arg_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_arg_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %rules_arg_op = load i64, ptr %f.ptr, align 8
  ret i64 %rules_arg_op
}

define i64 @SandboxProfile.__field_set_rules_arg_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_errno_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %rules_errno_value = load i64, ptr %f.ptr, align 8
  ret i64 %rules_errno_value
}

define i64 @SandboxProfile.__field_set_rules_errno_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_default_action(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %default_action = load i64, ptr %f.ptr, align 8
  ret i64 %default_action
}

define i64 @SandboxProfile.__field_set_default_action(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_is_strict(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %is_strict = load i64, ptr %f.ptr, align 8
  ret i64 %is_strict
}

define i64 @SandboxProfile.__field_set_is_strict(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @action_to_code(i64 %0) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %a1 = load i64, ptr %a, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %a1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !9
}

define i64 @code_to_action(i64 %0) !dbg !14 {
entry:
  %c = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %c, align 8, !dbg !9
  %c1 = load i64, ptr %c, align 8, !dbg !9, !tbaa !5
  %eq = icmp eq i64 %c1, 1, !dbg !9
  %eq.i64 = zext i1 %eq to i64, !dbg !9
  %cond = trunc i64 %eq.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret i64 1, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !15, !tbaa !5
  %eq3 = icmp eq i64 %c2, 2, !dbg !15
  %eq.i644 = zext i1 %eq3 to i64, !dbg !15
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !15
  br i1 %cond5, label %then6, label %else7, !dbg !15

then6:                                            ; preds = %merge
  ret i64 2, !dbg !16

else7:                                            ; preds = %merge
  br label %merge8, !dbg !16

merge8:                                           ; preds = %else7
  %c9 = load i64, ptr %c, align 8, !dbg !16, !tbaa !5
  %eq10 = icmp eq i64 %c9, 3, !dbg !16
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !16
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !16
  br i1 %cond12, label %then13, label %else14, !dbg !16

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !17

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !17

merge15:                                          ; preds = %else14
  %c16 = load i64, ptr %c, align 8, !dbg !17, !tbaa !5
  %eq17 = icmp eq i64 %c16, 4, !dbg !17
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !17
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !17
  br i1 %cond19, label %then20, label %else21, !dbg !17

then20:                                           ; preds = %merge15
  ret i64 4, !dbg !18

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !18

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !19
}

define i64 @SeccompViolation.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %kind = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %kind, !dbg !19
}

define i64 @SeccompViolation.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompViolation.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %message = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %message, !dbg !19
}

define i64 @SeccompViolation.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompViolation.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %source_line = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %source_line, !dbg !19
}

define i64 @SeccompViolation.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompViolation.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %source_col = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %source_col, !dbg !19
}

define i64 @SeccompViolation.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompViolation.__field_get_syscall_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  %syscall_name = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %syscall_name, !dbg !19
}

define i64 @SeccompViolation.__field_set_syscall_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompChecker.__field_get_profiles(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %profiles = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %profiles, !dbg !19
}

define i64 @SeccompChecker.__field_set_profiles(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompChecker.__field_get_active_profile(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %active_profile = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %active_profile, !dbg !19
}

define i64 @SeccompChecker.__field_set_active_profile(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompChecker.__field_get_has_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %has_active = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %has_active, !dbg !19
}

define i64 @SeccompChecker.__field_set_has_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompChecker.__field_get_violations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %violations = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %violations, !dbg !19
}

define i64 @SeccompChecker.__field_set_violations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @SeccompChecker.__field_get_platform(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  %platform = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %platform, !dbg !19
}

define i64 @SeccompChecker.__field_set_platform(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @FilterDescriptor.__field_get_profile_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %profile_name = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %profile_name, !dbg !19
}

define i64 @FilterDescriptor.__field_set_profile_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @FilterDescriptor.__field_get_rule_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %rule_count = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %rule_count, !dbg !19
}

define i64 @FilterDescriptor.__field_set_rule_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @FilterDescriptor.__field_get_has_default_deny(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %has_default_deny = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %has_default_deny, !dbg !19
}

define i64 @FilterDescriptor.__field_set_has_default_deny(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @FilterDescriptor.__field_get_platform(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %platform = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %platform, !dbg !19
}

define i64 @FilterDescriptor.__field_set_platform(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @FilterDescriptor.__field_get_needs_arg_filtering(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  %needs_arg_filtering = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %needs_arg_filtering, !dbg !19
}

define i64 @FilterDescriptor.__field_set_needs_arg_filtering(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @syscall_action_name(i64 %0) !dbg !20 {
entry:
  %action = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %action, align 8, !dbg !19
  %action1 = load i64, ptr %action, align 8, !dbg !19, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %action1, 255, !dbg !19
  %match.cmp = icmp eq i64 %tag, 0, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 %match.val, !dbg !21

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !25

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !25
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !25

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !21
}

define i64 @platform_syscalls_name(i64 %0) !dbg !26 {
entry:
  %platform = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %platform, align 8, !dbg !21
  %platform1 = load i64, ptr %platform, align 8, !dbg !21, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %platform1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !27
  ret i64 %match.val, !dbg !27

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !28

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !28
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !28

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !29

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !29
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !29

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !30

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !30
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !30

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !27
}

define i64 @seccomp_violation_kind_name(i64 %0) !dbg !31 {
entry:
  %kind = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %kind, align 8, !dbg !27
  %kind1 = load i64, ptr %kind, align 8, !dbg !27, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !27
  store i64 0, ptr %match.res, align 8, !dbg !27
  %tag = and i64 %kind1, 255, !dbg !27
  %match.cmp = icmp eq i64 %tag, 0, !dbg !27
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !27

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  ret i64 %match.val, !dbg !32

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !33

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !33
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !33

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !34

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !34
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !34

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !35

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !35
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !35

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !32
}

define i64 @allow_result_name(i64 %0) !dbg !36 {
entry:
  %result = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %result, align 8, !dbg !32
  %result1 = load i64, ptr %result, align 8, !dbg !32, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %tag = and i64 %result1, 255, !dbg !32
  %match.cmp = icmp eq i64 %tag, 0, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  ret i64 %match.val, !dbg !37

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !38

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !39

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !39
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !39

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !37
}

define i64 @platform_syscall_num(i64 %0, i64 %1) !dbg !40 {
entry:
  %platform = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %platform, align 8, !dbg !37
  %name = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %name, align 8, !dbg !37
  %platform1 = load i64, ptr %platform, align 8, !dbg !37, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %platform1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 0, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  ret i64 %match.val, !dbg !41

match.arm:                                        ; preds = %entry
  %name2 = load i64, ptr %name, align 8, !dbg !42, !tbaa !5
  %call = call i64 @x86_64_syscall_num(i64 %name2), !dbg !42
  ret i64 %call, !dbg !42

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !42
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !42

match.arm3:                                       ; preds = %match.next
  %name6 = load i64, ptr %name, align 8, !dbg !43, !tbaa !5
  %call7 = call i64 @aarch64_syscall_num(i64 %name6), !dbg !43
  ret i64 %call7, !dbg !43

match.next5:                                      ; preds = %match.next
  br label %match.arm8, !dbg !43

match.arm8:                                       ; preds = %match.next5
  ret i64 9999, !dbg !41
}

define internal i64 @x86_64_syscall_num(i64 %0) !dbg !44 {
entry:
  %name = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %name, align 8, !dbg !41
  %name1 = load i64, ptr %name, align 8, !dbg !41, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !41
  %cond = trunc i64 %streq to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 0, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !45, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !45
  %cond4 = trunc i64 %streq3 to i1, !dbg !45
  br i1 %cond4, label %then5, label %else6, !dbg !45

then5:                                            ; preds = %merge
  ret i64 1, !dbg !46

else6:                                            ; preds = %merge
  br label %merge7, !dbg !46

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !46, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !46
  %cond10 = trunc i64 %streq9 to i1, !dbg !46
  br i1 %cond10, label %then11, label %else12, !dbg !46

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !47

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !47

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !47, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !47
  %cond16 = trunc i64 %streq15 to i1, !dbg !47
  br i1 %cond16, label %then17, label %else18, !dbg !47

then17:                                           ; preds = %merge13
  ret i64 3, !dbg !48

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !48

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !48, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !48
  %cond22 = trunc i64 %streq21 to i1, !dbg !48
  br i1 %cond22, label %then23, label %else24, !dbg !48

then23:                                           ; preds = %merge19
  ret i64 9, !dbg !49

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !49

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !49, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !49
  %cond28 = trunc i64 %streq27 to i1, !dbg !49
  br i1 %cond28, label %then29, label %else30, !dbg !49

then29:                                           ; preds = %merge25
  ret i64 10, !dbg !50

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !50

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !50, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !50
  %cond34 = trunc i64 %streq33 to i1, !dbg !50
  br i1 %cond34, label %then35, label %else36, !dbg !50

then35:                                           ; preds = %merge31
  ret i64 11, !dbg !51

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !51

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !51, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !51
  %cond40 = trunc i64 %streq39 to i1, !dbg !51
  br i1 %cond40, label %then41, label %else42, !dbg !51

then41:                                           ; preds = %merge37
  ret i64 41, !dbg !52

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !52

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !52, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !52
  %cond46 = trunc i64 %streq45 to i1, !dbg !52
  br i1 %cond46, label %then47, label %else48, !dbg !52

then47:                                           ; preds = %merge43
  ret i64 42, !dbg !53

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !53

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !53, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !53
  %cond52 = trunc i64 %streq51 to i1, !dbg !53
  br i1 %cond52, label %then53, label %else54, !dbg !53

then53:                                           ; preds = %merge49
  ret i64 43, !dbg !54

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !54

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !54, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !54
  %cond58 = trunc i64 %streq57 to i1, !dbg !54
  br i1 %cond58, label %then59, label %else60, !dbg !54

then59:                                           ; preds = %merge55
  ret i64 44, !dbg !55

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !55

merge61:                                          ; preds = %else60
  %name62 = load i64, ptr %name, align 8, !dbg !55, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !55
  %cond64 = trunc i64 %streq63 to i1, !dbg !55
  br i1 %cond64, label %then65, label %else66, !dbg !55

then65:                                           ; preds = %merge61
  ret i64 45, !dbg !56

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !56

merge67:                                          ; preds = %else66
  %name68 = load i64, ptr %name, align 8, !dbg !56, !tbaa !5
  %streq69 = call i64 @str_eq(i64 %name68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !56
  %cond70 = trunc i64 %streq69 to i1, !dbg !56
  br i1 %cond70, label %then71, label %else72, !dbg !56

then71:                                           ; preds = %merge67
  ret i64 231, !dbg !57

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !57

merge73:                                          ; preds = %else72
  ret i64 9999, !dbg !58
}

define internal i64 @aarch64_syscall_num(i64 %0) !dbg !59 {
entry:
  %name = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %name, align 8, !dbg !58
  %name1 = load i64, ptr %name, align 8, !dbg !58, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !58
  %cond = trunc i64 %streq to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret i64 63, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !60, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !60
  %cond4 = trunc i64 %streq3 to i1, !dbg !60
  br i1 %cond4, label %then5, label %else6, !dbg !60

then5:                                            ; preds = %merge
  ret i64 64, !dbg !61

else6:                                            ; preds = %merge
  br label %merge7, !dbg !61

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !61, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !61
  %cond10 = trunc i64 %streq9 to i1, !dbg !61
  br i1 %cond10, label %then11, label %else12, !dbg !61

then11:                                           ; preds = %merge7
  ret i64 56, !dbg !62

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !62

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !62, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !62
  %cond16 = trunc i64 %streq15 to i1, !dbg !62
  br i1 %cond16, label %then17, label %else18, !dbg !62

then17:                                           ; preds = %merge13
  ret i64 57, !dbg !63

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !63

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !63, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !63
  %cond22 = trunc i64 %streq21 to i1, !dbg !63
  br i1 %cond22, label %then23, label %else24, !dbg !63

then23:                                           ; preds = %merge19
  ret i64 222, !dbg !64

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !64

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !64, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !64
  %cond28 = trunc i64 %streq27 to i1, !dbg !64
  br i1 %cond28, label %then29, label %else30, !dbg !64

then29:                                           ; preds = %merge25
  ret i64 226, !dbg !65

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !65

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !65, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !65
  %cond34 = trunc i64 %streq33 to i1, !dbg !65
  br i1 %cond34, label %then35, label %else36, !dbg !65

then35:                                           ; preds = %merge31
  ret i64 215, !dbg !66

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !66

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !66, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !66
  %cond40 = trunc i64 %streq39 to i1, !dbg !66
  br i1 %cond40, label %then41, label %else42, !dbg !66

then41:                                           ; preds = %merge37
  ret i64 198, !dbg !67

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !67

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !67, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !67
  %cond46 = trunc i64 %streq45 to i1, !dbg !67
  br i1 %cond46, label %then47, label %else48, !dbg !67

then47:                                           ; preds = %merge43
  ret i64 203, !dbg !68

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !68

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !68, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !68
  %cond52 = trunc i64 %streq51 to i1, !dbg !68
  br i1 %cond52, label %then53, label %else54, !dbg !68

then53:                                           ; preds = %merge49
  ret i64 202, !dbg !69

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !69

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !69, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !69
  %cond58 = trunc i64 %streq57 to i1, !dbg !69
  br i1 %cond58, label %then59, label %else60, !dbg !69

then59:                                           ; preds = %merge55
  ret i64 94, !dbg !70

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !70

merge61:                                          ; preds = %else60
  ret i64 9999, !dbg !71
}

declare i64 @str_eq(i64, i64)

define i64 @syscall_rule_new(i64 %0, i64 %1, i64 %2) !dbg !72 {
entry:
  %syscall_name = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %syscall_name, align 8, !dbg !71
  %syscall_num = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %syscall_num, align 8, !dbg !71
  %action = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %action, align 8, !dbg !71
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %syscall_num1 = load i64, ptr %syscall_num, align 8, !dbg !73, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 %syscall_num1, ptr %field, align 8, !dbg !73
  %syscall_name2 = load i64, ptr %syscall_name, align 8, !dbg !73, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 %syscall_name2, ptr %field3, align 8, !dbg !73
  %action4 = load i64, ptr %action, align 8, !dbg !73, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %action4, ptr %field5, align 8, !dbg !73
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 0, ptr %field6, align 8, !dbg !73
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !73
  store i64 0, ptr %field7, align 8, !dbg !73
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !73
  store i64 0, ptr %field8, align 8, !dbg !73
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !73
  store i64 0, ptr %field9, align 8, !dbg !73
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !73
  store i64 0, ptr %field10, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  ret i64 %struct.i64, !dbg !73
}

declare noalias ptr @malloc(i32)

define i64 @syscall_rule_with_arg(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !74 {
entry:
  %syscall_name = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %syscall_name, align 8, !dbg !73
  %syscall_num = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %syscall_num, align 8, !dbg !73
  %action = alloca i64, align 8, !dbg !73
  store i64 %2, ptr %action, align 8, !dbg !73
  %arg_index = alloca i64, align 8, !dbg !73
  store i64 %3, ptr %arg_index, align 8, !dbg !73
  %arg_value = alloca i64, align 8, !dbg !73
  store i64 %4, ptr %arg_value, align 8, !dbg !73
  %arg_op = alloca i64, align 8, !dbg !73
  store i64 %5, ptr %arg_op, align 8, !dbg !73
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %syscall_num1 = load i64, ptr %syscall_num, align 8, !dbg !75, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 %syscall_num1, ptr %field, align 8, !dbg !75
  %syscall_name2 = load i64, ptr %syscall_name, align 8, !dbg !75, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 %syscall_name2, ptr %field3, align 8, !dbg !75
  %action4 = load i64, ptr %action, align 8, !dbg !75, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !75
  store i64 %action4, ptr %field5, align 8, !dbg !75
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !75
  store i64 1, ptr %field6, align 8, !dbg !75
  %arg_index7 = load i64, ptr %arg_index, align 8, !dbg !75, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !75
  store i64 %arg_index7, ptr %field8, align 8, !dbg !75
  %arg_value9 = load i64, ptr %arg_value, align 8, !dbg !75, !tbaa !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !75
  store i64 %arg_value9, ptr %field10, align 8, !dbg !75
  %arg_op11 = load i64, ptr %arg_op, align 8, !dbg !75, !tbaa !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !75
  store i64 %arg_op11, ptr %field12, align 8, !dbg !75
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !75
  store i64 0, ptr %field13, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  ret i64 %struct.i64, !dbg !75
}

define i64 @syscall_rule_syscall_name(i64 %0) !dbg !76 {
entry:
  %rule = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %rule, align 8, !dbg !75
  %rule1 = load i64, ptr %rule, align 8, !dbg !77, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %syscall_name = load i64, ptr %field, align 8, !dbg !77
  ret i64 %syscall_name, !dbg !77
}

define i64 @syscall_rule_syscall_num(i64 %0) !dbg !78 {
entry:
  %rule = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %rule, align 8, !dbg !77
  %rule1 = load i64, ptr %rule, align 8, !dbg !79, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %syscall_num = load i64, ptr %field, align 8, !dbg !79
  ret i64 %syscall_num, !dbg !79
}

define i64 @syscall_rule_action(i64 %0) !dbg !80 {
entry:
  %rule = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %rule, align 8, !dbg !79
  %rule1 = load i64, ptr %rule, align 8, !dbg !81, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !81
  %action = load i64, ptr %field, align 8, !dbg !81
  ret i64 %action, !dbg !81
}

define i64 @syscall_rule_has_arg_filter(i64 %0) !dbg !82 {
entry:
  %rule = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %rule, align 8, !dbg !81
  %rule1 = load i64, ptr %rule, align 8, !dbg !83, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !83
  %has_arg_filter = load i64, ptr %field, align 8, !dbg !83
  ret i64 %has_arg_filter, !dbg !83
}

define i64 @syscall_rule_arg_index(i64 %0) !dbg !84 {
entry:
  %rule = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %rule, align 8, !dbg !83
  %rule1 = load i64, ptr %rule, align 8, !dbg !85, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !85
  %arg_index = load i64, ptr %field, align 8, !dbg !85
  ret i64 %arg_index, !dbg !85
}

define i64 @syscall_rule_arg_value(i64 %0) !dbg !86 {
entry:
  %rule = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %rule, align 8, !dbg !85
  %rule1 = load i64, ptr %rule, align 8, !dbg !87, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !87
  %arg_value = load i64, ptr %field, align 8, !dbg !87
  ret i64 %arg_value, !dbg !87
}

define i64 @syscall_rule_errno_value(i64 %0) !dbg !88 {
entry:
  %rule = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %rule, align 8, !dbg !87
  %rule1 = load i64, ptr %rule, align 8, !dbg !89, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !89
  %errno_value = load i64, ptr %field, align 8, !dbg !89
  ret i64 %errno_value, !dbg !89
}

define i64 @sandbox_profile_new(i64 %0, i64 %1) !dbg !90 {
entry:
  %name = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %name, align 8, !dbg !89
  %default_action = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %default_action, align 8, !dbg !89
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %name1 = load i64, ptr %name, align 8, !dbg !91, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !91
  store i64 %name1, ptr %field, align 8, !dbg !91
  %call = call i64 @List.new(), !dbg !91
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !91
  store i64 %call, ptr %field2, align 8, !dbg !91
  %call3 = call i64 @List.new(), !dbg !91
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !91
  store i64 %call3, ptr %field4, align 8, !dbg !91
  %call5 = call i64 @List.new(), !dbg !91
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !91
  store i64 %call5, ptr %field6, align 8, !dbg !91
  %call7 = call i64 @List.new(), !dbg !91
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !91
  store i64 %call7, ptr %field8, align 8, !dbg !91
  %call9 = call i64 @List.new(), !dbg !91
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !91
  store i64 %call9, ptr %field10, align 8, !dbg !91
  %call11 = call i64 @List.new(), !dbg !91
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !91
  store i64 %call11, ptr %field12, align 8, !dbg !91
  %call13 = call i64 @List.new(), !dbg !91
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !91
  store i64 %call13, ptr %field14, align 8, !dbg !91
  %call15 = call i64 @List.new(), !dbg !91
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !91
  store i64 %call15, ptr %field16, align 8, !dbg !91
  %default_action17 = load i64, ptr %default_action, align 8, !dbg !91, !tbaa !5
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !91
  store i64 %default_action17, ptr %field18, align 8, !dbg !91
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !91
  store i64 0, ptr %field19, align 8, !dbg !91
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !91
  ret i64 %struct.i64, !dbg !91
}

declare i64 @List.new()

define i64 @sandbox_profile_allow(i64 %0, i64 %1, i64 %2) !dbg !92 {
entry:
  %profile = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %profile, align 8, !dbg !91
  %syscall_name = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %syscall_name, align 8, !dbg !91
  %syscall_num = alloca i64, align 8, !dbg !91
  store i64 %2, ptr %syscall_num, align 8, !dbg !91
  %profile1 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !91
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !91, !tbaa !5
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !91
  %profile3 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !91
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !91
  %rules_syscall_name = load i64, ptr %field5, align 8, !dbg !91
  %syscall_name6 = load i64, ptr %syscall_name, align 8, !dbg !91, !tbaa !5
  %call7 = call i64 @List.push(i64 %rules_syscall_name, i64 %syscall_name6), !dbg !91
  %profile8 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr9 = inttoptr i64 %profile8 to ptr, !dbg !91
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !91
  %rules_action = load i64, ptr %field10, align 8, !dbg !91
  %call11 = call i64 @action_to_code(i64 0), !dbg !91
  %call12 = call i64 @List.push(i64 %rules_action, i64 %call11), !dbg !91
  %profile13 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr14 = inttoptr i64 %profile13 to ptr, !dbg !91
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !91
  %rules_has_arg_filter = load i64, ptr %field15, align 8, !dbg !91
  %call16 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !91
  %profile17 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr18 = inttoptr i64 %profile17 to ptr, !dbg !91
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !91
  %rules_arg_index = load i64, ptr %field19, align 8, !dbg !91
  %call20 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !91
  %profile21 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr22 = inttoptr i64 %profile21 to ptr, !dbg !91
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !91
  %rules_arg_value = load i64, ptr %field23, align 8, !dbg !91
  %call24 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !91
  %profile25 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr26 = inttoptr i64 %profile25 to ptr, !dbg !91
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 7, !dbg !91
  %rules_arg_op = load i64, ptr %field27, align 8, !dbg !91
  %call28 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !91
  %profile29 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr30 = inttoptr i64 %profile29 to ptr, !dbg !91
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 8, !dbg !91
  %rules_errno_value = load i64, ptr %field31, align 8, !dbg !91
  %call32 = call i64 @List.push(i64 %rules_errno_value, i64 0), !dbg !91
  ret i64 %call32, !dbg !91
}

declare i64 @List.push(i64, i64)

define i64 @sandbox_profile_deny(i64 %0, i64 %1, i64 %2) !dbg !93 {
entry:
  %profile = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %profile, align 8, !dbg !91
  %syscall_name = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %syscall_name, align 8, !dbg !91
  %syscall_num = alloca i64, align 8, !dbg !91
  store i64 %2, ptr %syscall_num, align 8, !dbg !91
  %profile1 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !91
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !91, !tbaa !5
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !91
  %profile3 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !91
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !91
  %rules_syscall_name = load i64, ptr %field5, align 8, !dbg !91
  %syscall_name6 = load i64, ptr %syscall_name, align 8, !dbg !91, !tbaa !5
  %call7 = call i64 @List.push(i64 %rules_syscall_name, i64 %syscall_name6), !dbg !91
  %profile8 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr9 = inttoptr i64 %profile8 to ptr, !dbg !91
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !91
  %rules_action = load i64, ptr %field10, align 8, !dbg !91
  %call11 = call i64 @action_to_code(i64 1), !dbg !91
  %call12 = call i64 @List.push(i64 %rules_action, i64 %call11), !dbg !91
  %profile13 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr14 = inttoptr i64 %profile13 to ptr, !dbg !91
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !91
  %rules_has_arg_filter = load i64, ptr %field15, align 8, !dbg !91
  %call16 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !91
  %profile17 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr18 = inttoptr i64 %profile17 to ptr, !dbg !91
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !91
  %rules_arg_index = load i64, ptr %field19, align 8, !dbg !91
  %call20 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !91
  %profile21 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr22 = inttoptr i64 %profile21 to ptr, !dbg !91
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !91
  %rules_arg_value = load i64, ptr %field23, align 8, !dbg !91
  %call24 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !91
  %profile25 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr26 = inttoptr i64 %profile25 to ptr, !dbg !91
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 7, !dbg !91
  %rules_arg_op = load i64, ptr %field27, align 8, !dbg !91
  %call28 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !91
  %profile29 = load i64, ptr %profile, align 8, !dbg !91, !tbaa !5
  %s.ptr30 = inttoptr i64 %profile29 to ptr, !dbg !91
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 8, !dbg !91
  %rules_errno_value = load i64, ptr %field31, align 8, !dbg !91
  %call32 = call i64 @List.push(i64 %rules_errno_value, i64 0), !dbg !91
  ret i64 %call32, !dbg !91
}

define i64 @sandbox_profile_add_rule(i64 %0, i64 %1) !dbg !94 {
entry:
  %profile = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %profile, align 8, !dbg !91
  %rule = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %rule, align 8, !dbg !91
  %rule1 = load i64, ptr %rule, align 8, !dbg !105, !tbaa !5
  %s.ptr = inttoptr i64 %rule1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %syscall_num = load i64, ptr %field, align 8, !dbg !105
  %sn = alloca i64, align 8, !dbg !105
  store i64 %syscall_num, ptr %sn, align 8, !dbg !105
    #dbg_declare(ptr %sn, !96, !DIExpression(), !106)
  %rule2 = load i64, ptr %rule, align 8, !dbg !107, !tbaa !5
  %s.ptr3 = inttoptr i64 %rule2 to ptr, !dbg !107
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !107
  %syscall_name = load i64, ptr %field4, align 8, !dbg !107
  %nm = alloca i64, align 8, !dbg !107
  store i64 %syscall_name, ptr %nm, align 8, !dbg !107
    #dbg_declare(ptr %nm, !98, !DIExpression(), !108)
  %rule5 = load i64, ptr %rule, align 8, !dbg !109, !tbaa !5
  %s.ptr6 = inttoptr i64 %rule5 to ptr, !dbg !109
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !109
  %action = load i64, ptr %field7, align 8, !dbg !109
  %call = call i64 @action_to_code(i64 %action), !dbg !109
  %ac = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %ac, align 8, !dbg !109
    #dbg_declare(ptr %ac, !99, !DIExpression(), !110)
  %af = alloca i64, align 8, !dbg !111
  store i64 0, ptr %af, align 8, !dbg !111, !tbaa !5
    #dbg_declare(ptr %af, !100, !DIExpression(), !112)
  %rule8 = load i64, ptr %rule, align 8, !dbg !111, !tbaa !5
  %s.ptr9 = inttoptr i64 %rule8 to ptr, !dbg !111
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !111
  %has_arg_filter = load i64, ptr %field10, align 8, !dbg !111
  %cond = trunc i64 %has_arg_filter to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  store i64 1, ptr %af, align 8, !dbg !113, !tbaa !5
  br label %merge, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !113
  %rule11 = load i64, ptr %rule, align 8, !dbg !114, !tbaa !5
  %s.ptr12 = inttoptr i64 %rule11 to ptr, !dbg !114
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !114
  %arg_index = load i64, ptr %field13, align 8, !dbg !114
  %ai = alloca i64, align 8, !dbg !114
  store i64 %arg_index, ptr %ai, align 8, !dbg !114
    #dbg_declare(ptr %ai, !101, !DIExpression(), !115)
  %rule14 = load i64, ptr %rule, align 8, !dbg !116, !tbaa !5
  %s.ptr15 = inttoptr i64 %rule14 to ptr, !dbg !116
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 5, !dbg !116
  %arg_value = load i64, ptr %field16, align 8, !dbg !116
  %av = alloca i64, align 8, !dbg !116
  store i64 %arg_value, ptr %av, align 8, !dbg !116
    #dbg_declare(ptr %av, !102, !DIExpression(), !117)
  %rule17 = load i64, ptr %rule, align 8, !dbg !118, !tbaa !5
  %s.ptr18 = inttoptr i64 %rule17 to ptr, !dbg !118
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 6, !dbg !118
  %arg_op = load i64, ptr %field19, align 8, !dbg !118
  %ao = alloca i64, align 8, !dbg !118
  store i64 %arg_op, ptr %ao, align 8, !dbg !118
    #dbg_declare(ptr %ao, !103, !DIExpression(), !119)
  %rule20 = load i64, ptr %rule, align 8, !dbg !120, !tbaa !5
  %s.ptr21 = inttoptr i64 %rule20 to ptr, !dbg !120
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 7, !dbg !120
  %errno_value = load i64, ptr %field22, align 8, !dbg !120
  %ev = alloca i64, align 8, !dbg !120
  store i64 %errno_value, ptr %ev, align 8, !dbg !120
    #dbg_declare(ptr %ev, !104, !DIExpression(), !121)
  %profile23 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr24 = inttoptr i64 %profile23 to ptr, !dbg !120
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !120
  %rules_syscall_num = load i64, ptr %field25, align 8, !dbg !120
  %call26 = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num), !dbg !120
  %profile27 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr28 = inttoptr i64 %profile27 to ptr, !dbg !120
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !120
  %rules_syscall_name = load i64, ptr %field29, align 8, !dbg !120
  %call30 = call i64 @List.push(i64 %rules_syscall_name, i64 %syscall_name), !dbg !120
  %profile31 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr32 = inttoptr i64 %profile31 to ptr, !dbg !120
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !120
  %rules_action = load i64, ptr %field33, align 8, !dbg !120
  %call34 = call i64 @List.push(i64 %rules_action, i64 %call), !dbg !120
  %profile35 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr36 = inttoptr i64 %profile35 to ptr, !dbg !120
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 4, !dbg !120
  %rules_has_arg_filter = load i64, ptr %field37, align 8, !dbg !120
  %af38 = load i64, ptr %af, align 8, !dbg !120, !tbaa !5
  %call39 = call i64 @List.push(i64 %rules_has_arg_filter, i64 %af38), !dbg !120
  %profile40 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr41 = inttoptr i64 %profile40 to ptr, !dbg !120
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 5, !dbg !120
  %rules_arg_index = load i64, ptr %field42, align 8, !dbg !120
  %call43 = call i64 @List.push(i64 %rules_arg_index, i64 %arg_index), !dbg !120
  %profile44 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr45 = inttoptr i64 %profile44 to ptr, !dbg !120
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 6, !dbg !120
  %rules_arg_value = load i64, ptr %field46, align 8, !dbg !120
  %call47 = call i64 @List.push(i64 %rules_arg_value, i64 %arg_value), !dbg !120
  %profile48 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr49 = inttoptr i64 %profile48 to ptr, !dbg !120
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 7, !dbg !120
  %rules_arg_op = load i64, ptr %field50, align 8, !dbg !120
  %call51 = call i64 @List.push(i64 %rules_arg_op, i64 %arg_op), !dbg !120
  %profile52 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr53 = inttoptr i64 %profile52 to ptr, !dbg !120
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 8, !dbg !120
  %rules_errno_value = load i64, ptr %field54, align 8, !dbg !120
  %call55 = call i64 @List.push(i64 %rules_errno_value, i64 %errno_value), !dbg !120
  ret i64 %call55, !dbg !120
}

define i64 @sandbox_profile_trap_syscall(i64 %0, i64 %1, i64 %2) !dbg !122 {
entry:
  %profile = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %profile, align 8, !dbg !120
  %syscall_name = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %syscall_name, align 8, !dbg !120
  %syscall_num = alloca i64, align 8, !dbg !120
  store i64 %2, ptr %syscall_num, align 8, !dbg !120
  %profile1 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !120
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !120
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !120, !tbaa !5
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !120
  %profile3 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !120
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !120
  %rules_syscall_name = load i64, ptr %field5, align 8, !dbg !120
  %syscall_name6 = load i64, ptr %syscall_name, align 8, !dbg !120, !tbaa !5
  %call7 = call i64 @List.push(i64 %rules_syscall_name, i64 %syscall_name6), !dbg !120
  %profile8 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr9 = inttoptr i64 %profile8 to ptr, !dbg !120
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !120
  %rules_action = load i64, ptr %field10, align 8, !dbg !120
  %call11 = call i64 @action_to_code(i64 3), !dbg !120
  %call12 = call i64 @List.push(i64 %rules_action, i64 %call11), !dbg !120
  %profile13 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr14 = inttoptr i64 %profile13 to ptr, !dbg !120
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !120
  %rules_has_arg_filter = load i64, ptr %field15, align 8, !dbg !120
  %call16 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !120
  %profile17 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr18 = inttoptr i64 %profile17 to ptr, !dbg !120
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !120
  %rules_arg_index = load i64, ptr %field19, align 8, !dbg !120
  %call20 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !120
  %profile21 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr22 = inttoptr i64 %profile21 to ptr, !dbg !120
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !120
  %rules_arg_value = load i64, ptr %field23, align 8, !dbg !120
  %call24 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !120
  %profile25 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr26 = inttoptr i64 %profile25 to ptr, !dbg !120
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 7, !dbg !120
  %rules_arg_op = load i64, ptr %field27, align 8, !dbg !120
  %call28 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !120
  %profile29 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr30 = inttoptr i64 %profile29 to ptr, !dbg !120
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 8, !dbg !120
  %rules_errno_value = load i64, ptr %field31, align 8, !dbg !120
  %call32 = call i64 @List.push(i64 %rules_errno_value, i64 0), !dbg !120
  ret i64 %call32, !dbg !120
}

define i64 @sandbox_profile_errno_syscall(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !123 {
entry:
  %profile = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %profile, align 8, !dbg !120
  %syscall_name = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %syscall_name, align 8, !dbg !120
  %syscall_num = alloca i64, align 8, !dbg !120
  store i64 %2, ptr %syscall_num, align 8, !dbg !120
  %errno = alloca i64, align 8, !dbg !120
  store i64 %3, ptr %errno, align 8, !dbg !120
  %profile1 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !120
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !120
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !120, !tbaa !5
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !120
  %profile3 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !120
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !120
  %rules_syscall_name = load i64, ptr %field5, align 8, !dbg !120
  %syscall_name6 = load i64, ptr %syscall_name, align 8, !dbg !120, !tbaa !5
  %call7 = call i64 @List.push(i64 %rules_syscall_name, i64 %syscall_name6), !dbg !120
  %profile8 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr9 = inttoptr i64 %profile8 to ptr, !dbg !120
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !120
  %rules_action = load i64, ptr %field10, align 8, !dbg !120
  %call11 = call i64 @action_to_code(i64 4), !dbg !120
  %call12 = call i64 @List.push(i64 %rules_action, i64 %call11), !dbg !120
  %profile13 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr14 = inttoptr i64 %profile13 to ptr, !dbg !120
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !120
  %rules_has_arg_filter = load i64, ptr %field15, align 8, !dbg !120
  %call16 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !120
  %profile17 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr18 = inttoptr i64 %profile17 to ptr, !dbg !120
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !120
  %rules_arg_index = load i64, ptr %field19, align 8, !dbg !120
  %call20 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !120
  %profile21 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr22 = inttoptr i64 %profile21 to ptr, !dbg !120
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !120
  %rules_arg_value = load i64, ptr %field23, align 8, !dbg !120
  %call24 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !120
  %profile25 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr26 = inttoptr i64 %profile25 to ptr, !dbg !120
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 7, !dbg !120
  %rules_arg_op = load i64, ptr %field27, align 8, !dbg !120
  %call28 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !120
  %profile29 = load i64, ptr %profile, align 8, !dbg !120, !tbaa !5
  %s.ptr30 = inttoptr i64 %profile29 to ptr, !dbg !120
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 8, !dbg !120
  %rules_errno_value = load i64, ptr %field31, align 8, !dbg !120
  %errno32 = load i64, ptr %errno, align 8, !dbg !120, !tbaa !5
  %and = and i64 %errno32, 65535, !dbg !120
  %call33 = call i64 @List.push(i64 %rules_errno_value, i64 %and), !dbg !120
  ret i64 %call33, !dbg !120
}

define i64 @sandbox_profile_set_strict(i64 %0) !dbg !124 {
entry:
  %profile = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %profile, align 8, !dbg !120
  %profile1 = load i64, ptr %profile, align 8, !dbg !125, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !125
  store i64 1, ptr %field, align 8, !dbg !125
  %profile2 = load i64, ptr %profile, align 8, !dbg !126, !tbaa !5
  %s.ptr3 = inttoptr i64 %profile2 to ptr, !dbg !126
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 9, !dbg !126
  store i64 1, ptr %field4, align 8, !dbg !126
  ret i64 1, !dbg !126
}

define i64 @sandbox_profile_is_allowed(i64 %0, i64 %1) !dbg !127 {
entry:
  %profile = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %profile, align 8, !dbg !126
  %syscall_num = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %syscall_num, align 8, !dbg !126
  %profile1 = load i64, ptr %profile, align 8, !dbg !131, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !131
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !131
  %call = call i64 @List.len(i64 %rules_syscall_num), !dbg !131
  %n = alloca i64, align 8, !dbg !131
  store i64 %call, ptr %n, align 8, !dbg !131
    #dbg_declare(ptr %n, !129, !DIExpression(), !132)
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133
  br label %for.cond, !dbg !133

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !133
  %cmp = icmp slt i64 %i2, %call, !dbg !133
  br i1 %cmp, label %for.body, label %for.end, !dbg !133

for.body:                                         ; preds = %for.cond
  %profile3 = load i64, ptr %profile, align 8, !dbg !133, !tbaa !5
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !133
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !133
  %rules_syscall_num6 = load i64, ptr %field5, align 8, !dbg !133
  %i7 = load i64, ptr %i, align 8, !dbg !133, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_syscall_num6, i64 %i7), !dbg !133
  %syscall_num8 = load i64, ptr %syscall_num, align 8, !dbg !133, !tbaa !5
  %eq = icmp eq i64 %tget, %syscall_num8, !dbg !133
  %eq.i64 = zext i1 %eq to i64, !dbg !133
  %cond = trunc i64 %eq.i64 to i1, !dbg !133
  br i1 %cond, label %then, label %else, !dbg !133

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !134
  %i.next = add i64 %i.cur, 1, !dbg !134
  store i64 %i.next, ptr %i, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.end:                                          ; preds = %for.cond
  %profile28 = load i64, ptr %profile, align 8, !dbg !134, !tbaa !5
  %s.ptr29 = inttoptr i64 %profile28 to ptr, !dbg !134
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 9, !dbg !134
  %default_action = load i64, ptr %field30, align 8, !dbg !134
  %match.res31 = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res31, align 8, !dbg !134
  %tag32 = and i64 %default_action, 255, !dbg !134
  %match.cmp35 = icmp eq i64 %tag32, 0, !dbg !134
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !134

then:                                             ; preds = %for.body
  %profile9 = load i64, ptr %profile, align 8, !dbg !133, !tbaa !5
  %s.ptr10 = inttoptr i64 %profile9 to ptr, !dbg !133
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !133
  %rules_has_arg_filter = load i64, ptr %field11, align 8, !dbg !133
  %i12 = load i64, ptr %i, align 8, !dbg !133, !tbaa !5
  %tget13 = call i64 @__typed_list_get_8(i64 %rules_has_arg_filter, i64 %i12), !dbg !133
  %ne = icmp ne i64 %tget13, 0, !dbg !133
  %ne.i64 = zext i1 %ne to i64, !dbg !133
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !133
  br i1 %cond14, label %then15, label %else16, !dbg !133

else:                                             ; preds = %for.body
  br label %merge, !dbg !134

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !134
  br label %for.inc, !dbg !134

then15:                                           ; preds = %then
  ret i64 2, !dbg !135

else16:                                           ; preds = %then
  br label %merge17, !dbg !135

merge17:                                          ; preds = %else16
  %profile18 = load i64, ptr %profile, align 8, !dbg !136, !tbaa !5
  %s.ptr19 = inttoptr i64 %profile18 to ptr, !dbg !136
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !136
  %rules_action = load i64, ptr %field20, align 8, !dbg !136
  %i21 = load i64, ptr %i, align 8, !dbg !136, !tbaa !5
  %tget22 = call i64 @__typed_list_get_8(i64 %rules_action, i64 %i21), !dbg !136
  %call23 = call i64 @code_to_action(i64 %tget22), !dbg !136
  %act = alloca i64, align 8, !dbg !136
  store i64 %call23, ptr %act, align 8, !dbg !136
    #dbg_declare(ptr %act, !130, !DIExpression(), !137)
  %match.res = alloca i64, align 8, !dbg !136
  store i64 0, ptr %match.res, align 8, !dbg !136
  %tag = and i64 %call23, 255, !dbg !136
  %match.cmp = icmp eq i64 %tag, 0, !dbg !136
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !136

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !134
  br label %merge, !dbg !134

match.arm:                                        ; preds = %merge17
  ret i64 0, !dbg !138

match.next:                                       ; preds = %merge17
  %match.cmp25 = icmp eq i64 %tag, 1, !dbg !138
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !138

match.arm24:                                      ; preds = %match.next
  ret i64 1, !dbg !139

match.next26:                                     ; preds = %match.next
  br label %match.arm27, !dbg !139

match.arm27:                                      ; preds = %match.next26
  ret i64 1, !dbg !134

match.end33:                                      ; No predecessors!
  %match.val38 = load i64, ptr %match.res31, align 8, !dbg !140
  ret i64 %match.val38, !dbg !140

match.arm34:                                      ; preds = %for.end
  ret i64 0, !dbg !141

match.next36:                                     ; preds = %for.end
  br label %match.arm37, !dbg !141

match.arm37:                                      ; preds = %match.next36
  ret i64 1, !dbg !140
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @sandbox_profile_rule_count(i64 %0) !dbg !142 {
entry:
  %profile = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %profile, align 8, !dbg !140
  %profile1 = load i64, ptr %profile, align 8, !dbg !143, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !143
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !143
  %call = call i64 @List.len(i64 %rules_syscall_num), !dbg !143
  ret i64 %call, !dbg !143
}

define i64 @sandbox_profile_rule_syscall_num(i64 %0, i64 %1) !dbg !144 {
entry:
  %p = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %p, align 8, !dbg !143
  %i = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %i, align 8, !dbg !143
  %p1 = load i64, ptr %p, align 8, !dbg !145, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !145
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !145
  %i2 = load i64, ptr %i, align 8, !dbg !145, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_syscall_num, i64 %i2), !dbg !145
  ret i64 %tget, !dbg !145
}

define i64 @sandbox_profile_rule_syscall_name(i64 %0, i64 %1) !dbg !146 {
entry:
  %p = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %p, align 8, !dbg !145
  %i = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %i, align 8, !dbg !145
  %p1 = load i64, ptr %p, align 8, !dbg !147, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !147
  %rules_syscall_name = load i64, ptr %field, align 8, !dbg !147
  %i2 = load i64, ptr %i, align 8, !dbg !147, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_syscall_name, i64 %i2), !dbg !147
  ret i64 %tget, !dbg !147
}

define i64 @sandbox_profile_rule_action(i64 %0, i64 %1) !dbg !148 {
entry:
  %p = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %p, align 8, !dbg !147
  %i = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %i, align 8, !dbg !147
  %p1 = load i64, ptr %p, align 8, !dbg !149, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !149
  %rules_action = load i64, ptr %field, align 8, !dbg !149
  %i2 = load i64, ptr %i, align 8, !dbg !149, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_action, i64 %i2), !dbg !149
  %call = call i64 @code_to_action(i64 %tget), !dbg !149
  ret i64 %call, !dbg !149
}

define i64 @sandbox_profile_rule_has_arg_filter(i64 %0, i64 %1) !dbg !150 {
entry:
  %p = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %p, align 8, !dbg !149
  %i = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %i, align 8, !dbg !149
  %p1 = load i64, ptr %p, align 8, !dbg !151, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !151
  %rules_has_arg_filter = load i64, ptr %field, align 8, !dbg !151
  %i2 = load i64, ptr %i, align 8, !dbg !151, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_has_arg_filter, i64 %i2), !dbg !151
  %ne = icmp ne i64 %tget, 0, !dbg !151
  %ne.i64 = zext i1 %ne to i64, !dbg !151
  ret i64 %ne.i64, !dbg !151
}

define i64 @sandbox_profile_rule_arg_index(i64 %0, i64 %1) !dbg !152 {
entry:
  %p = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %p, align 8, !dbg !151
  %i = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %i, align 8, !dbg !151
  %p1 = load i64, ptr %p, align 8, !dbg !153, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !153
  %rules_arg_index = load i64, ptr %field, align 8, !dbg !153
  %i2 = load i64, ptr %i, align 8, !dbg !153, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_arg_index, i64 %i2), !dbg !153
  ret i64 %tget, !dbg !153
}

define i64 @sandbox_profile_rule_arg_value(i64 %0, i64 %1) !dbg !154 {
entry:
  %p = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %p, align 8, !dbg !153
  %i = alloca i64, align 8, !dbg !153
  store i64 %1, ptr %i, align 8, !dbg !153
  %p1 = load i64, ptr %p, align 8, !dbg !155, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !155
  %rules_arg_value = load i64, ptr %field, align 8, !dbg !155
  %i2 = load i64, ptr %i, align 8, !dbg !155, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_arg_value, i64 %i2), !dbg !155
  ret i64 %tget, !dbg !155
}

define i64 @sandbox_profile_rule_arg_op(i64 %0, i64 %1) !dbg !156 {
entry:
  %p = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %p, align 8, !dbg !155
  %i = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %i, align 8, !dbg !155
  %p1 = load i64, ptr %p, align 8, !dbg !157, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !157
  %rules_arg_op = load i64, ptr %field, align 8, !dbg !157
  %i2 = load i64, ptr %i, align 8, !dbg !157, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_arg_op, i64 %i2), !dbg !157
  ret i64 %tget, !dbg !157
}

define i64 @sandbox_profile_rule_errno_value(i64 %0, i64 %1) !dbg !158 {
entry:
  %p = alloca i64, align 8, !dbg !157
  store i64 %0, ptr %p, align 8, !dbg !157
  %i = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %i, align 8, !dbg !157
  %p1 = load i64, ptr %p, align 8, !dbg !159, !tbaa !5
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !159
  %rules_errno_value = load i64, ptr %field, align 8, !dbg !159
  %i2 = load i64, ptr %i, align 8, !dbg !159, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_errno_value, i64 %i2), !dbg !159
  ret i64 %tget, !dbg !159
}

define i64 @sandbox_profile_has_arg_filtering(i64 %0) !dbg !160 {
entry:
  %profile = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %profile, align 8, !dbg !159
  %profile1 = load i64, ptr %profile, align 8, !dbg !163, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !163
  %rules_has_arg_filter = load i64, ptr %field, align 8, !dbg !163
  %call = call i64 @List.len(i64 %rules_has_arg_filter), !dbg !163
  %n = alloca i64, align 8, !dbg !163
  store i64 %call, ptr %n, align 8, !dbg !163
    #dbg_declare(ptr %n, !162, !DIExpression(), !164)
  %i = alloca i64, align 8, !dbg !165
  store i64 0, ptr %i, align 8, !dbg !165
  br label %for.cond, !dbg !165

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !165
  %cmp = icmp slt i64 %i2, %call, !dbg !165
  br i1 %cmp, label %for.body, label %for.end, !dbg !165

for.body:                                         ; preds = %for.cond
  %profile3 = load i64, ptr %profile, align 8, !dbg !165, !tbaa !5
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !165
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !165
  %rules_has_arg_filter6 = load i64, ptr %field5, align 8, !dbg !165
  %i7 = load i64, ptr %i, align 8, !dbg !165, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %rules_has_arg_filter6, i64 %i7), !dbg !165
  %ne = icmp ne i64 %tget, 0, !dbg !165
  %ne.i64 = zext i1 %ne to i64, !dbg !165
  %cond = trunc i64 %ne.i64 to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !166
  %i.next = add i64 %i.cur, 1, !dbg !166
  store i64 %i.next, ptr %i, align 8, !dbg !166
  br label %for.cond, !dbg !166

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !167

then:                                             ; preds = %for.body
  ret i64 1, !dbg !166

else:                                             ; preds = %for.body
  br label %merge, !dbg !166

merge:                                            ; preds = %else
  br label %for.inc, !dbg !166
}

define internal i64 @make_violation(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !168 {
entry:
  %kind = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %kind, align 8, !dbg !167
  %message = alloca i64, align 8, !dbg !167
  store i64 %1, ptr %message, align 8, !dbg !167
  %line = alloca i64, align 8, !dbg !167
  store i64 %2, ptr %line, align 8, !dbg !167
  %col = alloca i64, align 8, !dbg !167
  store i64 %3, ptr %col, align 8, !dbg !167
  %syscall_name = alloca i64, align 8, !dbg !167
  store i64 %4, ptr %syscall_name, align 8, !dbg !167
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !169
  %kind1 = load i64, ptr %kind, align 8, !dbg !169, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !169
  store i64 %kind1, ptr %field, align 8, !dbg !169
  %message2 = load i64, ptr %message, align 8, !dbg !169, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !169
  store i64 %message2, ptr %field3, align 8, !dbg !169
  %line4 = load i64, ptr %line, align 8, !dbg !169, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !169
  store i64 %line4, ptr %field5, align 8, !dbg !169
  %col6 = load i64, ptr %col, align 8, !dbg !169, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !169
  store i64 %col6, ptr %field7, align 8, !dbg !169
  %syscall_name8 = load i64, ptr %syscall_name, align 8, !dbg !169, !tbaa !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !169
  store i64 %syscall_name8, ptr %field9, align 8, !dbg !169
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !169
  ret i64 %struct.i64, !dbg !169
}

define i64 @seccomp_checker_new(i64 %0) !dbg !170 {
entry:
  %platform = alloca i64, align 8, !dbg !169
  store i64 %0, ptr %platform, align 8, !dbg !169
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !171
  %call = call i64 @List.new(), !dbg !171
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !171
  store i64 %call, ptr %field, align 8, !dbg !171
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !171
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !171
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !171
  store i64 0, ptr %field2, align 8, !dbg !171
  %call3 = call i64 @List.new(), !dbg !171
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !171
  store i64 %call3, ptr %field4, align 8, !dbg !171
  %platform5 = load i64, ptr %platform, align 8, !dbg !171, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !171
  store i64 %platform5, ptr %field6, align 8, !dbg !171
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !171
  ret i64 %struct.i64, !dbg !171
}

define i64 @seccomp_checker_register_profile(i64 %0, i64 %1) !dbg !172 {
entry:
  %checker = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %checker, align 8, !dbg !171
  %profile = alloca i64, align 8, !dbg !171
  store i64 %1, ptr %profile, align 8, !dbg !171
  %checker1 = load i64, ptr %checker, align 8, !dbg !171, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !171
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !171
  %profiles = load i64, ptr %field, align 8, !dbg !171
  %profile2 = load i64, ptr %profile, align 8, !dbg !171, !tbaa !5
  %call = call i64 @List.push(i64 %profiles, i64 %profile2), !dbg !171
  ret i64 %call, !dbg !171
}

define i64 @seccomp_checker_activate_profile(i64 %0, i64 %1) !dbg !173 {
entry:
  %checker = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %checker, align 8, !dbg !171
  %name = alloca i64, align 8, !dbg !171
  store i64 %1, ptr %name, align 8, !dbg !171
  %checker1 = load i64, ptr %checker, align 8, !dbg !174, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !174
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !174
  %profiles = load i64, ptr %field, align 8, !dbg !174
  %call = call i64 @List.len(i64 %profiles), !dbg !174
  %i = alloca i64, align 8, !dbg !174
  store i64 0, ptr %i, align 8, !dbg !174
  br label %for.cond, !dbg !174

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !174
  %cmp = icmp slt i64 %i2, %call, !dbg !174
  br i1 %cmp, label %for.body, label %for.end, !dbg !174

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !174, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !174
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !174
  %profiles6 = load i64, ptr %field5, align 8, !dbg !174
  %i7 = load i64, ptr %i, align 8, !dbg !174, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %profiles6, i64 %i7), !dbg !174
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !174
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !174
  %name10 = load i64, ptr %field9, align 8, !dbg !174
  %name11 = load i64, ptr %name, align 8, !dbg !174, !tbaa !5
  %streq = call i64 @str_eq(i64 %name10, i64 %name11), !dbg !174
  %cond = trunc i64 %streq to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !175
  %i.next = add i64 %i.cur, 1, !dbg !175
  store i64 %i.next, ptr %i, align 8, !dbg !175
  br label %for.cond, !dbg !175

for.end:                                          ; preds = %for.cond
  %checker19 = load i64, ptr %checker, align 8, !dbg !175, !tbaa !5
  %s.ptr20 = inttoptr i64 %checker19 to ptr, !dbg !175
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !175
  %violations = load i64, ptr %field21, align 8, !dbg !175
  %name22 = load i64, ptr %name, align 8, !dbg !175, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %name22), !dbg !175
  %call23 = call i64 @make_violation(i64 1, i64 %concat, i64 0, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !175
  %call24 = call i64 @List.push(i64 %violations, i64 %call23), !dbg !175
  ret i64 %call24, !dbg !175

then:                                             ; preds = %for.body
  %name12 = load i64, ptr %name, align 8, !dbg !176, !tbaa !5
  %checker13 = load i64, ptr %checker, align 8, !dbg !176, !tbaa !5
  %s.ptr14 = inttoptr i64 %checker13 to ptr, !dbg !176
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !176
  store i64 %name12, ptr %field15, align 8, !dbg !176
  %checker16 = load i64, ptr %checker, align 8, !dbg !177, !tbaa !5
  %s.ptr17 = inttoptr i64 %checker16 to ptr, !dbg !177
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !177
  store i64 1, ptr %field18, align 8, !dbg !177
  ret i64 0, !dbg !175

else:                                             ; preds = %for.body
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  br label %for.inc, !dbg !175
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @seccomp_checker_deactivate(i64 %0) !dbg !178 {
entry:
  %checker = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %checker, align 8, !dbg !175
  %checker1 = load i64, ptr %checker, align 8, !dbg !179, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !179
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !179
  %checker2 = load i64, ptr %checker, align 8, !dbg !180, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !180
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !180
  store i64 0, ptr %field4, align 8, !dbg !180
  ret i64 0, !dbg !180
}

define internal i64 @find_active_profile(i64 %0) !dbg !181 {
entry:
  %checker = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %checker, align 8, !dbg !180
  %checker1 = load i64, ptr %checker, align 8, !dbg !180, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !180
  %has_active = load i64, ptr %field, align 8, !dbg !180
  %not.cmp = icmp eq i64 %has_active, 0, !dbg !180
  %not = zext i1 %not.cmp to i64, !dbg !180
  %cond = trunc i64 %not to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

then:                                             ; preds = %entry
  ret i64 9999, !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  %checker2 = load i64, ptr %checker, align 8, !dbg !183, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !183
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !183
  %profiles = load i64, ptr %field4, align 8, !dbg !183
  %call = call i64 @List.len(i64 %profiles), !dbg !183
  %i = alloca i64, align 8, !dbg !183
  store i64 0, ptr %i, align 8, !dbg !183
  br label %for.cond, !dbg !183

for.cond:                                         ; preds = %for.inc, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !183
  %cmp = icmp slt i64 %i5, %call, !dbg !183
  br i1 %cmp, label %for.body, label %for.end, !dbg !183

for.body:                                         ; preds = %for.cond
  %checker6 = load i64, ptr %checker, align 8, !dbg !183, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !183
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !183
  %profiles9 = load i64, ptr %field8, align 8, !dbg !183
  %i10 = load i64, ptr %i, align 8, !dbg !183, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %profiles9, i64 %i10), !dbg !183
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !183
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !183
  %name = load i64, ptr %field12, align 8, !dbg !183
  %checker13 = load i64, ptr %checker, align 8, !dbg !183, !tbaa !5
  %s.ptr14 = inttoptr i64 %checker13 to ptr, !dbg !183
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !183
  %active_profile = load i64, ptr %field15, align 8, !dbg !183
  %streq = call i64 @str_eq(i64 %name, i64 %active_profile), !dbg !183
  %cond16 = trunc i64 %streq to i1, !dbg !183
  br i1 %cond16, label %then17, label %else18, !dbg !183

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %i, align 8, !dbg !184
  %i.next = add i64 %i.cur, 1, !dbg !184
  store i64 %i.next, ptr %i, align 8, !dbg !184
  br label %for.cond, !dbg !184

for.end:                                          ; preds = %for.cond
  ret i64 9999, !dbg !185

then17:                                           ; preds = %for.body
  %i20 = load i64, ptr %i, align 8, !dbg !184, !tbaa !5
  ret i64 %i20, !dbg !184

else18:                                           ; preds = %for.body
  br label %merge19, !dbg !184

merge19:                                          ; preds = %else18
  br label %for.inc, !dbg !184
}

define i64 @seccomp_checker_check_syscall(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !186 {
entry:
  %checker = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %checker, align 8, !dbg !185
  %syscall_name = alloca i64, align 8, !dbg !185
  store i64 %1, ptr %syscall_name, align 8, !dbg !185
  %syscall_num = alloca i64, align 8, !dbg !185
  store i64 %2, ptr %syscall_num, align 8, !dbg !185
  %line = alloca i64, align 8, !dbg !185
  store i64 %3, ptr %line, align 8, !dbg !185
  %col = alloca i64, align 8, !dbg !185
  store i64 %4, ptr %col, align 8, !dbg !185
  %checker1 = load i64, ptr %checker, align 8, !dbg !185, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !185
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !185
  %has_active = load i64, ptr %field, align 8, !dbg !185
  %not.cmp = icmp eq i64 %has_active, 0, !dbg !185
  %not = zext i1 %not.cmp to i64, !dbg !185
  %cond = trunc i64 %not to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !185, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !185
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !185
  %violations = load i64, ptr %field4, align 8, !dbg !185
  %syscall_name5 = load i64, ptr %syscall_name, align 8, !dbg !185, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %syscall_name5), !dbg !185
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !185
  %line7 = load i64, ptr %line, align 8, !dbg !185, !tbaa !5
  %col8 = load i64, ptr %col, align 8, !dbg !185, !tbaa !5
  %syscall_name9 = load i64, ptr %syscall_name, align 8, !dbg !185, !tbaa !5
  %call = call i64 @make_violation(i64 1, i64 %concat6, i64 %line7, i64 %col8, i64 %syscall_name9), !dbg !185
  %call10 = call i64 @List.push(i64 %violations, i64 %call), !dbg !185
  ret i64 0, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %checker11 = load i64, ptr %checker, align 8, !dbg !193, !tbaa !5
  %call12 = call i64 @find_active_profile(i64 %checker11), !dbg !193
  %idx = alloca i64, align 8, !dbg !193
  store i64 %call12, ptr %idx, align 8, !dbg !193
    #dbg_declare(ptr %idx, !188, !DIExpression(), !194)
  %eq = icmp eq i64 %call12, 9999, !dbg !193
  %eq.i64 = zext i1 %eq to i64, !dbg !193
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !193
  br i1 %cond13, label %then14, label %else15, !dbg !193

then14:                                           ; preds = %merge
  %checker17 = load i64, ptr %checker, align 8, !dbg !193, !tbaa !5
  %s.ptr18 = inttoptr i64 %checker17 to ptr, !dbg !193
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !193
  %violations20 = load i64, ptr %field19, align 8, !dbg !193
  %line21 = load i64, ptr %line, align 8, !dbg !193, !tbaa !5
  %col22 = load i64, ptr %col, align 8, !dbg !193, !tbaa !5
  %syscall_name23 = load i64, ptr %syscall_name, align 8, !dbg !193, !tbaa !5
  %call24 = call i64 @make_violation(i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %line21, i64 %col22, i64 %syscall_name23), !dbg !193
  %call25 = call i64 @List.push(i64 %violations20, i64 %call24), !dbg !193
  ret i64 0, !dbg !195

else15:                                           ; preds = %merge
  br label %merge16, !dbg !195

merge16:                                          ; preds = %else15
  %checker26 = load i64, ptr %checker, align 8, !dbg !196, !tbaa !5
  %s.ptr27 = inttoptr i64 %checker26 to ptr, !dbg !196
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !196
  %profiles = load i64, ptr %field28, align 8, !dbg !196
  %tget = call i64 @__typed_list_get_8(i64 %profiles, i64 %call12), !dbg !196
  %profile = alloca i64, align 8, !dbg !196
  store i64 %tget, ptr %profile, align 8, !dbg !196
    #dbg_declare(ptr %profile, !189, !DIExpression(), !197)
  %syscall_num29 = load i64, ptr %syscall_num, align 8, !dbg !198, !tbaa !5
  %call30 = call i64 @sandbox_profile_is_allowed(i64 %tget, i64 %syscall_num29), !dbg !198
  %result = alloca i64, align 8, !dbg !198
  store i64 %call30, ptr %result, align 8, !dbg !198
    #dbg_declare(ptr %result, !190, !DIExpression(), !199)
  %match.res = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res, align 8, !dbg !198
  %tag = and i64 %call30, 255, !dbg !198
  %match.cmp = icmp eq i64 %tag, 1, !dbg !198
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !198

match.end:                                        ; preds = %match.arm55, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !200
  ret i64 %match.val, !dbg !200

match.arm:                                        ; preds = %merge16
  %s.ptr31 = inttoptr i64 %tget to ptr, !dbg !200
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 9, !dbg !200
  %default_action = load i64, ptr %field32, align 8, !dbg !200
  %call33 = call i64 @syscall_action_name(i64 %default_action), !dbg !200
  %action_name = alloca i64, align 8, !dbg !200
  store i64 %call33, ptr %action_name, align 8, !dbg !200
    #dbg_declare(ptr %action_name, !191, !DIExpression(), !201)
  %checker34 = load i64, ptr %checker, align 8, !dbg !200, !tbaa !5
  %s.ptr35 = inttoptr i64 %checker34 to ptr, !dbg !200
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !200
  %violations37 = load i64, ptr %field36, align 8, !dbg !200
  %syscall_name38 = load i64, ptr %syscall_name, align 8, !dbg !200, !tbaa !5
  %concat39 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %syscall_name38), !dbg !200
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !200
  %syscall_num41 = load i64, ptr %syscall_num, align 8, !dbg !200, !tbaa !5
  %istr = call i64 @__vela_i64_to_string(i64 %syscall_num41), !dbg !200
  %concat42 = call i64 @__vela_string_concat(i64 %concat40, i64 %istr), !dbg !200
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !200
  %s.ptr44 = inttoptr i64 %tget to ptr, !dbg !200
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !200
  %name = load i64, ptr %field45, align 8, !dbg !200
  %concat46 = call i64 @__vela_string_concat(i64 %concat43, i64 %name), !dbg !200
  %concat47 = call i64 @__vela_string_concat(i64 %concat46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !200
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 %call33), !dbg !200
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !200
  %line50 = load i64, ptr %line, align 8, !dbg !200, !tbaa !5
  %col51 = load i64, ptr %col, align 8, !dbg !200, !tbaa !5
  %syscall_name52 = load i64, ptr %syscall_name, align 8, !dbg !200, !tbaa !5
  %call53 = call i64 @make_violation(i64 0, i64 %concat49, i64 %line50, i64 %col51, i64 %syscall_name52), !dbg !200
  %call54 = call i64 @List.push(i64 %violations37, i64 %call53), !dbg !200
  store i64 %call54, ptr %match.res, align 8, !dbg !200
  br label %match.end, !dbg !200

match.next:                                       ; preds = %merge16
  br label %match.arm55, !dbg !200

match.arm55:                                      ; preds = %match.next
  br label %match.end, !dbg !200
}

declare i64 @__vela_i64_to_string(i64)

define i64 @seccomp_checker_validate(i64 %0) !dbg !202 {
entry:
  %checker = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %checker, align 8, !dbg !200
  %checker1 = load i64, ptr %checker, align 8, !dbg !210, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !210
  %profiles = load i64, ptr %field, align 8, !dbg !210
  %call = call i64 @List.len(i64 %profiles), !dbg !210
  %i = alloca i64, align 8, !dbg !210
  store i64 0, ptr %i, align 8, !dbg !210
  br label %for.cond, !dbg !210

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !210
  %cmp = icmp slt i64 %i2, %call, !dbg !210
  br i1 %cmp, label %for.body, label %for.end, !dbg !210

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !211, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !211
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !211
  %profiles6 = load i64, ptr %field5, align 8, !dbg !211
  %call7 = call i64 @List.len(i64 %profiles6), !dbg !211
  %j = alloca i64, align 8, !dbg !211
  store i64 0, ptr %j, align 8, !dbg !211
  br label %for.cond8, !dbg !211

for.inc:                                          ; preds = %for.end11
  %i.cur51 = load i64, ptr %i, align 8, !dbg !212
  %i.next52 = add i64 %i.cur51, 1, !dbg !212
  store i64 %i.next52, ptr %i, align 8, !dbg !212
  br label %for.cond, !dbg !212

for.end:                                          ; preds = %for.cond
  %checker53 = load i64, ptr %checker, align 8, !dbg !213, !tbaa !5
  %s.ptr54 = inttoptr i64 %checker53 to ptr, !dbg !213
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !213
  %profiles56 = load i64, ptr %field55, align 8, !dbg !213
  %call57 = call i64 @List.len(i64 %profiles56), !dbg !213
  %pi = alloca i64, align 8, !dbg !213
  store i64 0, ptr %pi, align 8, !dbg !213
  br label %for.cond58, !dbg !213

for.cond8:                                        ; preds = %for.inc10, %for.body
  %i12 = load i64, ptr %j, align 8, !dbg !211
  %cmp13 = icmp slt i64 %i12, %call7, !dbg !211
  br i1 %cmp13, label %for.body9, label %for.end11, !dbg !211

for.body9:                                        ; preds = %for.cond8
  %j14 = load i64, ptr %j, align 8, !dbg !211, !tbaa !5
  %i15 = load i64, ptr %i, align 8, !dbg !211, !tbaa !5
  %gt = icmp sgt i64 %j14, %i15, !dbg !211
  %gt.i64 = zext i1 %gt to i64, !dbg !211
  %cond = trunc i64 %gt.i64 to i1, !dbg !211
  br i1 %cond, label %then, label %else, !dbg !211

for.inc10:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !212
  %i.next = add i64 %i.cur, 1, !dbg !212
  store i64 %i.next, ptr %j, align 8, !dbg !212
  br label %for.cond8, !dbg !212

for.end11:                                        ; preds = %for.cond8
  br label %for.inc, !dbg !212

then:                                             ; preds = %for.body9
  %checker16 = load i64, ptr %checker, align 8, !dbg !211, !tbaa !5
  %s.ptr17 = inttoptr i64 %checker16 to ptr, !dbg !211
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !211
  %profiles19 = load i64, ptr %field18, align 8, !dbg !211
  %i20 = load i64, ptr %i, align 8, !dbg !211, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %profiles19, i64 %i20), !dbg !211
  %s.ptr21 = inttoptr i64 %tget to ptr, !dbg !211
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !211
  %name = load i64, ptr %field22, align 8, !dbg !211
  %checker23 = load i64, ptr %checker, align 8, !dbg !211, !tbaa !5
  %s.ptr24 = inttoptr i64 %checker23 to ptr, !dbg !211
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !211
  %profiles26 = load i64, ptr %field25, align 8, !dbg !211
  %j27 = load i64, ptr %j, align 8, !dbg !211, !tbaa !5
  %tget28 = call i64 @__typed_list_get_8(i64 %profiles26, i64 %j27), !dbg !211
  %s.ptr29 = inttoptr i64 %tget28 to ptr, !dbg !211
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !211
  %name31 = load i64, ptr %field30, align 8, !dbg !211
  %streq = call i64 @str_eq(i64 %name, i64 %name31), !dbg !211
  %cond32 = trunc i64 %streq to i1, !dbg !211
  br i1 %cond32, label %then33, label %else34, !dbg !211

else:                                             ; preds = %for.body9
  br label %merge, !dbg !212

merge:                                            ; preds = %else, %merge35
  %ifval50 = phi i64 [ %ifval, %merge35 ], [ 0, %else ], !dbg !212
  br label %for.inc10, !dbg !212

then33:                                           ; preds = %then
  %checker36 = load i64, ptr %checker, align 8, !dbg !212, !tbaa !5
  %s.ptr37 = inttoptr i64 %checker36 to ptr, !dbg !212
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !212
  %profiles39 = load i64, ptr %field38, align 8, !dbg !212
  %i40 = load i64, ptr %i, align 8, !dbg !212, !tbaa !5
  %tget41 = call i64 @__typed_list_get_8(i64 %profiles39, i64 %i40), !dbg !212
  %s.ptr42 = inttoptr i64 %tget41 to ptr, !dbg !212
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !212
  %name44 = load i64, ptr %field43, align 8, !dbg !212
  %pname = alloca i64, align 8, !dbg !212
  store i64 %name44, ptr %pname, align 8, !dbg !212
    #dbg_declare(ptr %pname, !204, !DIExpression(), !214)
  %checker45 = load i64, ptr %checker, align 8, !dbg !212, !tbaa !5
  %s.ptr46 = inttoptr i64 %checker45 to ptr, !dbg !212
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !212
  %violations = load i64, ptr %field47, align 8, !dbg !212
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %name44), !dbg !212
  %call48 = call i64 @make_violation(i64 2, i64 %concat, i64 0, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !212
  %call49 = call i64 @List.push(i64 %violations, i64 %call48), !dbg !212
  br label %merge35, !dbg !212

else34:                                           ; preds = %then
  br label %merge35, !dbg !212

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %call49, %then33 ], [ 0, %else34 ], !dbg !212
  br label %merge, !dbg !212

for.cond58:                                       ; preds = %for.inc60, %for.end
  %i62 = load i64, ptr %pi, align 8, !dbg !213
  %cmp63 = icmp slt i64 %i62, %call57, !dbg !213
  br i1 %cmp63, label %for.body59, label %for.end61, !dbg !213

for.body59:                                       ; preds = %for.cond58
  %checker64 = load i64, ptr %checker, align 8, !dbg !215, !tbaa !5
  %s.ptr65 = inttoptr i64 %checker64 to ptr, !dbg !215
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !215
  %profiles67 = load i64, ptr %field66, align 8, !dbg !215
  %pi68 = load i64, ptr %pi, align 8, !dbg !215, !tbaa !5
  %tget69 = call i64 @__typed_list_get_8(i64 %profiles67, i64 %pi68), !dbg !215
  %prof = alloca i64, align 8, !dbg !215
  store i64 %tget69, ptr %prof, align 8, !dbg !215
    #dbg_declare(ptr %prof, !205, !DIExpression(), !216)
  %call70 = call i64 @sandbox_profile_rule_count(i64 %tget69), !dbg !217
  %rn = alloca i64, align 8, !dbg !217
  store i64 %call70, ptr %rn, align 8, !dbg !217
    #dbg_declare(ptr %rn, !206, !DIExpression(), !218)
  %ri = alloca i64, align 8, !dbg !219
  store i64 0, ptr %ri, align 8, !dbg !219
  br label %for.cond71, !dbg !219

for.inc60:                                        ; preds = %for.end74
  %i.cur151 = load i64, ptr %pi, align 8, !dbg !220
  %i.next152 = add i64 %i.cur151, 1, !dbg !220
  store i64 %i.next152, ptr %pi, align 8, !dbg !220
  br label %for.cond58, !dbg !220

for.end61:                                        ; preds = %for.cond58
  %checker153 = load i64, ptr %checker, align 8, !dbg !220, !tbaa !5
  %s.ptr154 = inttoptr i64 %checker153 to ptr, !dbg !220
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 4, !dbg !220
  %platform = load i64, ptr %field155, align 8, !dbg !220
  %match.res = alloca i64, align 8, !dbg !220
  store i64 0, ptr %match.res, align 8, !dbg !220
  %tag = and i64 %platform, 255, !dbg !220
  %match.cmp = icmp eq i64 %tag, 0, !dbg !220
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !220

for.cond71:                                       ; preds = %for.inc73, %for.body59
  %i75 = load i64, ptr %ri, align 8, !dbg !219
  %cmp76 = icmp slt i64 %i75, %call70, !dbg !219
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !219

for.body72:                                       ; preds = %for.cond71
  %rj = alloca i64, align 8, !dbg !221
  store i64 0, ptr %rj, align 8, !dbg !221
  br label %for.cond77, !dbg !221

for.inc73:                                        ; preds = %for.end80
  %i.cur149 = load i64, ptr %ri, align 8, !dbg !220
  %i.next150 = add i64 %i.cur149, 1, !dbg !220
  store i64 %i.next150, ptr %ri, align 8, !dbg !220
  br label %for.cond71, !dbg !220

for.end74:                                        ; preds = %for.cond71
  br label %for.inc60, !dbg !220

for.cond77:                                       ; preds = %for.inc79, %for.body72
  %i81 = load i64, ptr %rj, align 8, !dbg !221
  %cmp82 = icmp slt i64 %i81, %call70, !dbg !221
  br i1 %cmp82, label %for.body78, label %for.end80, !dbg !221

for.body78:                                       ; preds = %for.cond77
  %rj83 = load i64, ptr %rj, align 8, !dbg !221, !tbaa !5
  %ri84 = load i64, ptr %ri, align 8, !dbg !221, !tbaa !5
  %gt85 = icmp sgt i64 %rj83, %ri84, !dbg !221
  %gt.i6486 = zext i1 %gt85 to i64, !dbg !221
  %cond87 = trunc i64 %gt.i6486 to i1, !dbg !221
  br i1 %cond87, label %then88, label %else89, !dbg !221

for.inc79:                                        ; preds = %merge90
  %i.cur147 = load i64, ptr %rj, align 8, !dbg !220
  %i.next148 = add i64 %i.cur147, 1, !dbg !220
  store i64 %i.next148, ptr %rj, align 8, !dbg !220
  br label %for.cond77, !dbg !220

for.end80:                                        ; preds = %for.cond77
  br label %for.inc73, !dbg !220

then88:                                           ; preds = %for.body78
  %ri91 = load i64, ptr %ri, align 8, !dbg !221, !tbaa !5
  %call92 = call i64 @sandbox_profile_rule_syscall_num(i64 %tget69, i64 %ri91), !dbg !221
  %rj93 = load i64, ptr %rj, align 8, !dbg !221, !tbaa !5
  %call94 = call i64 @sandbox_profile_rule_syscall_num(i64 %tget69, i64 %rj93), !dbg !221
  %eq = icmp eq i64 %call92, %call94, !dbg !221
  %eq.i64 = zext i1 %eq to i64, !dbg !221
  %cond95 = trunc i64 %eq.i64 to i1, !dbg !221
  br i1 %cond95, label %then96, label %else97, !dbg !221

else89:                                           ; preds = %for.body78
  br label %merge90, !dbg !220

merge90:                                          ; preds = %else89, %merge98
  %ifval146 = phi i64 [ %ifval145, %merge98 ], [ 0, %else89 ], !dbg !220
  br label %for.inc79, !dbg !220

then96:                                           ; preds = %then88
  %ri99 = load i64, ptr %ri, align 8, !dbg !221, !tbaa !5
  %call100 = call i64 @sandbox_profile_rule_has_arg_filter(i64 %tget69, i64 %ri99), !dbg !221
  %not.cmp = icmp eq i64 %call100, 0, !dbg !221
  %not = zext i1 %not.cmp to i64, !dbg !221
  %cond101 = trunc i64 %not to i1, !dbg !221
  br i1 %cond101, label %then102, label %else103, !dbg !221

else97:                                           ; preds = %then88
  br label %merge98, !dbg !220

merge98:                                          ; preds = %else97, %merge104
  %ifval145 = phi i64 [ %ifval144, %merge104 ], [ 0, %else97 ], !dbg !220
  br label %merge90, !dbg !220

then102:                                          ; preds = %then96
  %rj105 = load i64, ptr %rj, align 8, !dbg !221, !tbaa !5
  %call106 = call i64 @sandbox_profile_rule_has_arg_filter(i64 %tget69, i64 %rj105), !dbg !221
  %not.cmp107 = icmp eq i64 %call106, 0, !dbg !221
  %not108 = zext i1 %not.cmp107 to i64, !dbg !221
  %cond109 = trunc i64 %not108 to i1, !dbg !221
  br i1 %cond109, label %then110, label %else111, !dbg !221

else103:                                          ; preds = %then96
  br label %merge104, !dbg !220

merge104:                                         ; preds = %else103, %merge112
  %ifval144 = phi i64 [ %ifval143, %merge112 ], [ 0, %else103 ], !dbg !220
  br label %merge98, !dbg !220

then110:                                          ; preds = %then102
  %ri113 = load i64, ptr %ri, align 8, !dbg !222, !tbaa !5
  %call114 = call i64 @sandbox_profile_rule_action(i64 %tget69, i64 %ri113), !dbg !222
  %call115 = call i64 @syscall_action_name(i64 %call114), !dbg !222
  %a_act = alloca i64, align 8, !dbg !222
  store i64 %call115, ptr %a_act, align 8, !dbg !222
    #dbg_declare(ptr %a_act, !207, !DIExpression(), !223)
  %rj116 = load i64, ptr %rj, align 8, !dbg !224, !tbaa !5
  %call117 = call i64 @sandbox_profile_rule_action(i64 %tget69, i64 %rj116), !dbg !224
  %call118 = call i64 @syscall_action_name(i64 %call117), !dbg !224
  %b_act = alloca i64, align 8, !dbg !224
  store i64 %call118, ptr %b_act, align 8, !dbg !224
    #dbg_declare(ptr %b_act, !208, !DIExpression(), !225)
  %streq119 = call i64 @str_eq(i64 %call115, i64 %call118), !dbg !224
  %strne.cmp = icmp eq i64 %streq119, 0, !dbg !224
  %strne = zext i1 %strne.cmp to i64, !dbg !224
  %cond120 = trunc i64 %strne to i1, !dbg !224
  br i1 %cond120, label %then121, label %else122, !dbg !224

else111:                                          ; preds = %then102
  br label %merge112, !dbg !220

merge112:                                         ; preds = %else111, %merge123
  %ifval143 = phi i64 [ %ifval142, %merge123 ], [ 0, %else111 ], !dbg !220
  br label %merge104, !dbg !220

then121:                                          ; preds = %then110
  %ri124 = load i64, ptr %ri, align 8, !dbg !220, !tbaa !5
  %call125 = call i64 @sandbox_profile_rule_syscall_name(i64 %tget69, i64 %ri124), !dbg !220
  %sname = alloca i64, align 8, !dbg !220
  store i64 %call125, ptr %sname, align 8, !dbg !220
    #dbg_declare(ptr %sname, !209, !DIExpression(), !226)
  %checker126 = load i64, ptr %checker, align 8, !dbg !220, !tbaa !5
  %s.ptr127 = inttoptr i64 %checker126 to ptr, !dbg !220
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 3, !dbg !220
  %violations129 = load i64, ptr %field128, align 8, !dbg !220
  %concat130 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %call125), !dbg !220
  %concat131 = call i64 @__vela_string_concat(i64 %concat130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !220
  %s.ptr132 = inttoptr i64 %tget69 to ptr, !dbg !220
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 0, !dbg !220
  %name134 = load i64, ptr %field133, align 8, !dbg !220
  %concat135 = call i64 @__vela_string_concat(i64 %concat131, i64 %name134), !dbg !220
  %concat136 = call i64 @__vela_string_concat(i64 %concat135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !220
  %concat137 = call i64 @__vela_string_concat(i64 %concat136, i64 %call115), !dbg !220
  %concat138 = call i64 @__vela_string_concat(i64 %concat137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !220
  %concat139 = call i64 @__vela_string_concat(i64 %concat138, i64 %call118), !dbg !220
  %call140 = call i64 @make_violation(i64 2, i64 %concat139, i64 0, i64 0, i64 %call125), !dbg !220
  %call141 = call i64 @List.push(i64 %violations129, i64 %call140), !dbg !220
  br label %merge123, !dbg !220

else122:                                          ; preds = %then110
  br label %merge123, !dbg !220

merge123:                                         ; preds = %else122, %then121
  %ifval142 = phi i64 [ %call141, %then121 ], [ 0, %else122 ], !dbg !220
  br label %merge112, !dbg !220

match.end:                                        ; preds = %match.arm168, %match.next161, %match.arm159, %match.arm156, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !220
  ret i64 %match.val, !dbg !220

match.arm:                                        ; preds = %for.end61
  br label %match.end, !dbg !220

match.next:                                       ; preds = %for.end61
  %match.cmp157 = icmp eq i64 %tag, 1, !dbg !220
  br i1 %match.cmp157, label %match.arm156, label %match.next158, !dbg !220

match.arm156:                                     ; preds = %match.next
  br label %match.end, !dbg !220

match.next158:                                    ; preds = %match.next
  %match.cmp160 = icmp eq i64 %tag, 2, !dbg !220
  br i1 %match.cmp160, label %match.arm159, label %match.next161, !dbg !220

match.arm159:                                     ; preds = %match.next158
  %checker162 = load i64, ptr %checker, align 8, !dbg !220, !tbaa !5
  %s.ptr163 = inttoptr i64 %checker162 to ptr, !dbg !220
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 3, !dbg !220
  %violations165 = load i64, ptr %field164, align 8, !dbg !220
  %call166 = call i64 @make_violation(i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 0, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !220
  %call167 = call i64 @List.push(i64 %violations165, i64 %call166), !dbg !220
  store i64 %call167, ptr %match.res, align 8, !dbg !220
  br label %match.end, !dbg !220

match.next161:                                    ; preds = %match.next158
  %match.cmp169 = icmp eq i64 %tag, 3, !dbg !220
  br i1 %match.cmp169, label %match.arm168, label %match.end, !dbg !220

match.arm168:                                     ; preds = %match.next161
  %checker170 = load i64, ptr %checker, align 8, !dbg !220, !tbaa !5
  %s.ptr171 = inttoptr i64 %checker170 to ptr, !dbg !220
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 3, !dbg !220
  %violations173 = load i64, ptr %field172, align 8, !dbg !220
  %call174 = call i64 @make_violation(i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [66 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 0, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !220
  %call175 = call i64 @List.push(i64 %violations173, i64 %call174), !dbg !220
  store i64 %call175, ptr %match.res, align 8, !dbg !220
  br label %match.end, !dbg !220
}

define i64 @seccomp_checker_get_filter(i64 %0, i64 %1) !dbg !227 {
entry:
  %checker = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %checker, align 8, !dbg !220
  %profile_name = alloca i64, align 8, !dbg !220
  store i64 %1, ptr %profile_name, align 8, !dbg !220
  %checker1 = load i64, ptr %checker, align 8, !dbg !231, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !231
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !231
  %profiles = load i64, ptr %field, align 8, !dbg !231
  %call = call i64 @List.len(i64 %profiles), !dbg !231
  %i = alloca i64, align 8, !dbg !231
  store i64 0, ptr %i, align 8, !dbg !231
  br label %for.cond, !dbg !231

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !231
  %cmp = icmp slt i64 %i2, %call, !dbg !231
  br i1 %cmp, label %for.body, label %for.end, !dbg !231

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !231, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !231
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !231
  %profiles6 = load i64, ptr %field5, align 8, !dbg !231
  %i7 = load i64, ptr %i, align 8, !dbg !231, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %profiles6, i64 %i7), !dbg !231
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !231
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !231
  %name = load i64, ptr %field9, align 8, !dbg !231
  %profile_name10 = load i64, ptr %profile_name, align 8, !dbg !231, !tbaa !5
  %streq = call i64 @str_eq(i64 %name, i64 %profile_name10), !dbg !231
  %cond = trunc i64 %streq to i1, !dbg !231
  br i1 %cond, label %then, label %else, !dbg !231

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !232
  %i.next = add i64 %i.cur, 1, !dbg !232
  store i64 %i.next, ptr %i, align 8, !dbg !232
  br label %for.cond, !dbg !232

for.end:                                          ; preds = %for.cond
  %struct34 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !233
  %profile_name35 = load i64, ptr %profile_name, align 8, !dbg !233, !tbaa !5
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 0, !dbg !233
  store i64 %profile_name35, ptr %field36, align 8, !dbg !233
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 1, !dbg !233
  store i64 0, ptr %field37, align 8, !dbg !233
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 2, !dbg !233
  store i64 0, ptr %field38, align 8, !dbg !233
  %checker39 = load i64, ptr %checker, align 8, !dbg !233, !tbaa !5
  %s.ptr40 = inttoptr i64 %checker39 to ptr, !dbg !233
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !233
  %platform42 = load i64, ptr %field41, align 8, !dbg !233
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 3, !dbg !233
  store i64 %platform42, ptr %field43, align 8, !dbg !233
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 4, !dbg !233
  store i64 0, ptr %field44, align 8, !dbg !233
  %struct.i6445 = ptrtoint ptr %struct34 to i64, !dbg !233
  ret i64 %struct.i6445, !dbg !233

then:                                             ; preds = %for.body
  %checker11 = load i64, ptr %checker, align 8, !dbg !234, !tbaa !5
  %s.ptr12 = inttoptr i64 %checker11 to ptr, !dbg !234
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !234
  %profiles14 = load i64, ptr %field13, align 8, !dbg !234
  %i15 = load i64, ptr %i, align 8, !dbg !234, !tbaa !5
  %tget16 = call i64 @__typed_list_get_8(i64 %profiles14, i64 %i15), !dbg !234
  %profile = alloca i64, align 8, !dbg !234
  store i64 %tget16, ptr %profile, align 8, !dbg !234
    #dbg_declare(ptr %profile, !229, !DIExpression(), !235)
  %has_deny = alloca i64, align 8, !dbg !236
  store i64 0, ptr %has_deny, align 8, !dbg !236, !tbaa !5
    #dbg_declare(ptr %has_deny, !230, !DIExpression(), !237)
  %s.ptr17 = inttoptr i64 %tget16 to ptr, !dbg !236
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 9, !dbg !236
  %default_action = load i64, ptr %field18, align 8, !dbg !236
  %match.res = alloca i64, align 8, !dbg !236
  store i64 0, ptr %match.res, align 8, !dbg !236
  %tag = and i64 %default_action, 255, !dbg !236
  %match.cmp = icmp eq i64 %tag, 1, !dbg !236
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !236

else:                                             ; preds = %for.body
  br label %merge, !dbg !232

merge:                                            ; preds = %else
  br label %for.inc, !dbg !232

match.end:                                        ; preds = %match.arm19, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !238
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !232
  %s.ptr20 = inttoptr i64 %tget16 to ptr, !dbg !232
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !232
  %name22 = load i64, ptr %field21, align 8, !dbg !232
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !232
  store i64 %name22, ptr %field23, align 8, !dbg !232
  %call24 = call i64 @sandbox_profile_rule_count(i64 %tget16), !dbg !232
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !232
  store i64 %call24, ptr %field25, align 8, !dbg !232
  %has_deny26 = load i64, ptr %has_deny, align 8, !dbg !232, !tbaa !5
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !232
  store i64 %has_deny26, ptr %field27, align 8, !dbg !232
  %checker28 = load i64, ptr %checker, align 8, !dbg !232, !tbaa !5
  %s.ptr29 = inttoptr i64 %checker28 to ptr, !dbg !232
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !232
  %platform = load i64, ptr %field30, align 8, !dbg !232
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !232
  store i64 %platform, ptr %field31, align 8, !dbg !232
  %call32 = call i64 @sandbox_profile_has_arg_filtering(i64 %tget16), !dbg !232
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !232
  store i64 %call32, ptr %field33, align 8, !dbg !232
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !232
  ret i64 %struct.i64, !dbg !232

match.arm:                                        ; preds = %then
  store i64 1, ptr %has_deny, align 8, !dbg !238, !tbaa !5
  store i64 1, ptr %match.res, align 8, !dbg !238
  br label %match.end, !dbg !238

match.next:                                       ; preds = %then
  br label %match.arm19, !dbg !238

match.arm19:                                      ; preds = %match.next
  br label %match.end, !dbg !238
}

define i64 @filter_descriptor_profile_name(i64 %0) !dbg !239 {
entry:
  %desc = alloca i64, align 8, !dbg !233
  store i64 %0, ptr %desc, align 8, !dbg !233
  %desc1 = load i64, ptr %desc, align 8, !dbg !240, !tbaa !5
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !240
  %profile_name = load i64, ptr %field, align 8, !dbg !240
  ret i64 %profile_name, !dbg !240
}

define i64 @filter_descriptor_rule_count(i64 %0) !dbg !241 {
entry:
  %desc = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %desc, align 8, !dbg !240
  %desc1 = load i64, ptr %desc, align 8, !dbg !242, !tbaa !5
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !242
  %rule_count = load i64, ptr %field, align 8, !dbg !242
  ret i64 %rule_count, !dbg !242
}

define i64 @filter_descriptor_has_default_deny(i64 %0) !dbg !243 {
entry:
  %desc = alloca i64, align 8, !dbg !242
  store i64 %0, ptr %desc, align 8, !dbg !242
  %desc1 = load i64, ptr %desc, align 8, !dbg !244, !tbaa !5
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !244
  %has_default_deny = load i64, ptr %field, align 8, !dbg !244
  ret i64 %has_default_deny, !dbg !244
}

define i64 @filter_descriptor_platform(i64 %0) !dbg !245 {
entry:
  %desc = alloca i64, align 8, !dbg !244
  store i64 %0, ptr %desc, align 8, !dbg !244
  %desc1 = load i64, ptr %desc, align 8, !dbg !246, !tbaa !5
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !246
  %platform = load i64, ptr %field, align 8, !dbg !246
  ret i64 %platform, !dbg !246
}

define i64 @filter_descriptor_needs_arg_filtering(i64 %0) !dbg !247 {
entry:
  %desc = alloca i64, align 8, !dbg !246
  store i64 %0, ptr %desc, align 8, !dbg !246
  %desc1 = load i64, ptr %desc, align 8, !dbg !248, !tbaa !5
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !248
  %needs_arg_filtering = load i64, ptr %field, align 8, !dbg !248
  ret i64 %needs_arg_filtering, !dbg !248
}

define i64 @seccomp_checker_violation_count(i64 %0) !dbg !249 {
entry:
  %checker = alloca i64, align 8, !dbg !248
  store i64 %0, ptr %checker, align 8, !dbg !248
  %checker1 = load i64, ptr %checker, align 8, !dbg !250, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !250
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !250
  %violations = load i64, ptr %field, align 8, !dbg !250
  %call = call i64 @List.len(i64 %violations), !dbg !250
  ret i64 %call, !dbg !250
}

define i64 @seccomp_checker_violation_kind_at(i64 %0, i64 %1) !dbg !251 {
entry:
  %checker = alloca i64, align 8, !dbg !250
  store i64 %0, ptr %checker, align 8, !dbg !250
  %index = alloca i64, align 8, !dbg !250
  store i64 %1, ptr %index, align 8, !dbg !250
  %index1 = load i64, ptr %index, align 8, !dbg !250, !tbaa !5
  %checker2 = load i64, ptr %checker, align 8, !dbg !250, !tbaa !5
  %s.ptr = inttoptr i64 %checker2 to ptr, !dbg !250
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !250
  %violations = load i64, ptr %field, align 8, !dbg !250
  %call = call i64 @List.len(i64 %violations), !dbg !250
  %ge = icmp sge i64 %index1, %call, !dbg !250
  %ge.i64 = zext i1 %ge to i64, !dbg !250
  %cond = trunc i64 %ge.i64 to i1, !dbg !250
  br i1 %cond, label %then, label %else, !dbg !250

then:                                             ; preds = %entry
  ret i64 1, !dbg !252

else:                                             ; preds = %entry
  br label %merge, !dbg !252

merge:                                            ; preds = %else
  %checker3 = load i64, ptr %checker, align 8, !dbg !253, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !253
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !253
  %violations6 = load i64, ptr %field5, align 8, !dbg !253
  %index7 = load i64, ptr %index, align 8, !dbg !253, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %violations6, i64 %index7), !dbg !253
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !253
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !253
  %kind = load i64, ptr %field9, align 8, !dbg !253
  ret i64 %kind, !dbg !253
}

define i64 @seccomp_checker_has_violations(i64 %0) !dbg !254 {
entry:
  %checker = alloca i64, align 8, !dbg !253
  store i64 %0, ptr %checker, align 8, !dbg !253
  %checker1 = load i64, ptr %checker, align 8, !dbg !253, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !253
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !253
  %violations = load i64, ptr %field, align 8, !dbg !253
  %call = call i64 @List.len(i64 %violations), !dbg !253
  %gt = icmp sgt i64 %call, 0, !dbg !253
  %gt.i64 = zext i1 %gt to i64, !dbg !253
  %cond = trunc i64 %gt.i64 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  ret i64 1, !dbg !255

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else
  ret i64 0, !dbg !256
}

define i64 @seccomp_checker_summary(i64 %0) !dbg !257 {
entry:
  %checker = alloca i64, align 8, !dbg !256
  store i64 %0, ptr %checker, align 8, !dbg !256
  %checker1 = load i64, ptr %checker, align 8, !dbg !263, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !263
  %profiles = load i64, ptr %field, align 8, !dbg !263
  %call = call i64 @List.len(i64 %profiles), !dbg !263
  %p_count = alloca i64, align 8, !dbg !263
  store i64 %call, ptr %p_count, align 8, !dbg !263
    #dbg_declare(ptr %p_count, !259, !DIExpression(), !264)
  %checker2 = load i64, ptr %checker, align 8, !dbg !265, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !265
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !265
  %violations = load i64, ptr %field4, align 8, !dbg !265
  %call5 = call i64 @List.len(i64 %violations), !dbg !265
  %v_count = alloca i64, align 8, !dbg !265
  store i64 %call5, ptr %v_count, align 8, !dbg !265
    #dbg_declare(ptr %v_count, !260, !DIExpression(), !266)
  %checker6 = load i64, ptr %checker, align 8, !dbg !267, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !267
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !267
  %platform = load i64, ptr %field8, align 8, !dbg !267
  %call9 = call i64 @platform_syscalls_name(i64 %platform), !dbg !267
  %plat = alloca i64, align 8, !dbg !267
  store i64 %call9, ptr %plat, align 8, !dbg !267
    #dbg_declare(ptr %plat, !261, !DIExpression(), !268)
  %active_str = alloca i64, align 8, !dbg !269
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %active_str, align 8, !dbg !269, !tbaa !5
    #dbg_declare(ptr %active_str, !262, !DIExpression(), !270)
  %checker10 = load i64, ptr %checker, align 8, !dbg !269, !tbaa !5
  %s.ptr11 = inttoptr i64 %checker10 to ptr, !dbg !269
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !269
  %has_active = load i64, ptr %field12, align 8, !dbg !269
  %cond = trunc i64 %has_active to i1, !dbg !269
  br i1 %cond, label %then, label %else, !dbg !269

then:                                             ; preds = %entry
  %checker13 = load i64, ptr %checker, align 8, !dbg !271, !tbaa !5
  %s.ptr14 = inttoptr i64 %checker13 to ptr, !dbg !271
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !271
  %active_profile = load i64, ptr %field15, align 8, !dbg !271
  store i64 %active_profile, ptr %active_str, align 8, !dbg !271, !tbaa !5
  br label %merge, !dbg !271

else:                                             ; preds = %entry
  br label %merge, !dbg !271

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %active_profile, %then ], [ 0, %else ], !dbg !271
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %call9), !dbg !272
  %concat16 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !272
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !272
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr), !dbg !272
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !272
  %active_str19 = load i64, ptr %active_str, align 8, !dbg !272, !tbaa !5
  %concat20 = call i64 @__vela_string_concat(i64 %concat18, i64 %active_str19), !dbg !272
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !272
  %istr22 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !272
  %concat23 = call i64 @__vela_string_concat(i64 %concat21, i64 %istr22), !dbg !272
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !272
  ret i64 %concat24, !dbg !272
}

define i64 @seccomp_profile_compute_only(i64 %0) !dbg !273 {
entry:
  %platform = alloca i64, align 8, !dbg !272
  store i64 %0, ptr %platform, align 8, !dbg !272
  %profile = alloca i64, align 8, !dbg !276
  %call = call i64 @sandbox_profile_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 1), !dbg !276
  store i64 %call, ptr %profile, align 8, !dbg !276, !tbaa !5
    #dbg_declare(ptr %profile, !275, !DIExpression(), !277)
  %profile1 = load i64, ptr %profile, align 8, !dbg !278, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !278
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !278
  store i64 1, ptr %field, align 8, !dbg !278
  %profile2 = load i64, ptr %profile, align 8, !dbg !278, !tbaa !5
  %ref = load ptr, ptr %profile, align 8, !dbg !278, !tbaa !279
  %platform3 = load i64, ptr %platform, align 8, !dbg !278, !tbaa !5
  %call4 = call i64 @platform_syscall_num(i64 %platform3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !278
  %call5 = call i64 @sandbox_profile_allow(ptr %ref, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 %call4), !dbg !278
  %profile6 = load i64, ptr %profile, align 8, !dbg !278, !tbaa !5
  %ref7 = load ptr, ptr %profile, align 8, !dbg !278, !tbaa !279
  %platform8 = load i64, ptr %platform, align 8, !dbg !278, !tbaa !5
  %call9 = call i64 @platform_syscall_num(i64 %platform8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !278
  %call10 = call i64 @sandbox_profile_allow(ptr %ref7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 %call9), !dbg !278
  %profile11 = load i64, ptr %profile, align 8, !dbg !278, !tbaa !5
  %ref12 = load ptr, ptr %profile, align 8, !dbg !278, !tbaa !279
  %platform13 = load i64, ptr %platform, align 8, !dbg !278, !tbaa !5
  %call14 = call i64 @platform_syscall_num(i64 %platform13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !278
  %call15 = call i64 @sandbox_profile_allow(ptr %ref12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 %call14), !dbg !278
  %profile16 = load i64, ptr %profile, align 8, !dbg !278, !tbaa !5
  %ref17 = load ptr, ptr %profile, align 8, !dbg !278, !tbaa !279
  %platform18 = load i64, ptr %platform, align 8, !dbg !278, !tbaa !5
  %call19 = call i64 @platform_syscall_num(i64 %platform18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !278
  %call20 = call i64 @sandbox_profile_allow(ptr %ref17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 %call19), !dbg !278
  %profile21 = load i64, ptr %profile, align 8, !dbg !281, !tbaa !5
  ret i64 %profile21, !dbg !281
}

define i64 @seccomp_profile_network_server(i64 %0) !dbg !282 {
entry:
  %platform = alloca i64, align 8, !dbg !281
  store i64 %0, ptr %platform, align 8, !dbg !281
  %profile = alloca i64, align 8, !dbg !285
  %call = call i64 @sandbox_profile_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 1), !dbg !285
  store i64 %call, ptr %profile, align 8, !dbg !285, !tbaa !5
    #dbg_declare(ptr %profile, !284, !DIExpression(), !286)
  %profile1 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !287
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !287
  store i64 1, ptr %field, align 8, !dbg !287
  %profile2 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform3 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call4 = call i64 @platform_syscall_num(i64 %platform3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !287
  %call5 = call i64 @sandbox_profile_allow(ptr %ref, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 %call4), !dbg !287
  %profile6 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref7 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform8 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call9 = call i64 @platform_syscall_num(i64 %platform8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !287
  %call10 = call i64 @sandbox_profile_allow(ptr %ref7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 %call9), !dbg !287
  %profile11 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref12 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform13 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call14 = call i64 @platform_syscall_num(i64 %platform13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !287
  %call15 = call i64 @sandbox_profile_allow(ptr %ref12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), i64 %call14), !dbg !287
  %profile16 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref17 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform18 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call19 = call i64 @platform_syscall_num(i64 %platform18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !287
  %call20 = call i64 @sandbox_profile_allow(ptr %ref17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), i64 %call19), !dbg !287
  %profile21 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref22 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform23 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call24 = call i64 @platform_syscall_num(i64 %platform23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !287
  %call25 = call i64 @sandbox_profile_allow(ptr %ref22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), i64 %call24), !dbg !287
  %profile26 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref27 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform28 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call29 = call i64 @platform_syscall_num(i64 %platform28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !287
  %call30 = call i64 @sandbox_profile_allow(ptr %ref27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 %call29), !dbg !287
  %profile31 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref32 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform33 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call34 = call i64 @platform_syscall_num(i64 %platform33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !287
  %call35 = call i64 @sandbox_profile_allow(ptr %ref32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), i64 %call34), !dbg !287
  %profile36 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref37 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform38 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call39 = call i64 @platform_syscall_num(i64 %platform38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !287
  %call40 = call i64 @sandbox_profile_allow(ptr %ref37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 %call39), !dbg !287
  %profile41 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref42 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform43 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call44 = call i64 @platform_syscall_num(i64 %platform43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !287
  %call45 = call i64 @sandbox_profile_allow(ptr %ref42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), i64 %call44), !dbg !287
  %profile46 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref47 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform48 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call49 = call i64 @platform_syscall_num(i64 %platform48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !287
  %call50 = call i64 @sandbox_profile_allow(ptr %ref47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 %call49), !dbg !287
  %profile51 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref52 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform53 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call54 = call i64 @platform_syscall_num(i64 %platform53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !287
  %call55 = call i64 @sandbox_profile_allow(ptr %ref52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), i64 %call54), !dbg !287
  %profile56 = load i64, ptr %profile, align 8, !dbg !287, !tbaa !5
  %ref57 = load ptr, ptr %profile, align 8, !dbg !287, !tbaa !279
  %platform58 = load i64, ptr %platform, align 8, !dbg !287, !tbaa !5
  %call59 = call i64 @platform_syscall_num(i64 %platform58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !287
  %call60 = call i64 @sandbox_profile_allow(ptr %ref57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), i64 %call59), !dbg !287
  %profile61 = load i64, ptr %profile, align 8, !dbg !288, !tbaa !5
  ret i64 %profile61, !dbg !288
}

define i64 @seccomp_profile_file_processor(i64 %0) !dbg !289 {
entry:
  %platform = alloca i64, align 8, !dbg !288
  store i64 %0, ptr %platform, align 8, !dbg !288
  %profile = alloca i64, align 8, !dbg !292
  %call = call i64 @sandbox_profile_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 1), !dbg !292
  store i64 %call, ptr %profile, align 8, !dbg !292, !tbaa !5
    #dbg_declare(ptr %profile, !291, !DIExpression(), !293)
  %profile1 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !294
  store i64 1, ptr %field, align 8, !dbg !294
  %profile2 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform3 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call4 = call i64 @platform_syscall_num(i64 %platform3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !294
  %call5 = call i64 @sandbox_profile_allow(ptr %ref, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), i64 %call4), !dbg !294
  %profile6 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref7 = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform8 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call9 = call i64 @platform_syscall_num(i64 %platform8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !294
  %call10 = call i64 @sandbox_profile_allow(ptr %ref7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64), i64 %call9), !dbg !294
  %profile11 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref12 = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform13 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call14 = call i64 @platform_syscall_num(i64 %platform13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !294
  %call15 = call i64 @sandbox_profile_allow(ptr %ref12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), i64 %call14), !dbg !294
  %profile16 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref17 = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform18 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call19 = call i64 @platform_syscall_num(i64 %platform18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !294
  %call20 = call i64 @sandbox_profile_allow(ptr %ref17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), i64 %call19), !dbg !294
  %profile21 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref22 = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform23 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call24 = call i64 @platform_syscall_num(i64 %platform23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !294
  %call25 = call i64 @sandbox_profile_allow(ptr %ref22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), i64 %call24), !dbg !294
  %profile26 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref27 = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform28 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call29 = call i64 @platform_syscall_num(i64 %platform28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !294
  %call30 = call i64 @sandbox_profile_allow(ptr %ref27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), i64 %call29), !dbg !294
  %profile31 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref32 = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform33 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call34 = call i64 @platform_syscall_num(i64 %platform33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !294
  %call35 = call i64 @sandbox_profile_allow(ptr %ref32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), i64 %call34), !dbg !294
  %profile36 = load i64, ptr %profile, align 8, !dbg !294, !tbaa !5
  %ref37 = load ptr, ptr %profile, align 8, !dbg !294, !tbaa !279
  %platform38 = load i64, ptr %platform, align 8, !dbg !294, !tbaa !5
  %call39 = call i64 @platform_syscall_num(i64 %platform38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !294
  %call40 = call i64 @sandbox_profile_allow(ptr %ref37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), i64 %call39), !dbg !294
  %profile41 = load i64, ptr %profile, align 8, !dbg !295, !tbaa !5
  ret i64 %profile41, !dbg !295
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/seccomp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "action_to_code", linkageName: "action_to_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 70, column: 34, scope: !2)
!10 = !DILocation(line: 66, column: 34, scope: !2)
!11 = !DILocation(line: 67, column: 34, scope: !2)
!12 = !DILocation(line: 68, column: 34, scope: !2)
!13 = !DILocation(line: 69, column: 34, scope: !2)
!14 = distinct !DISubprogram(name: "code_to_action", linkageName: "code_to_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 75, column: 17, scope: !14)
!16 = !DILocation(line: 76, column: 17, scope: !14)
!17 = !DILocation(line: 77, column: 17, scope: !14)
!18 = !DILocation(line: 78, column: 17, scope: !14)
!19 = !DILocation(line: 79, column: 5, scope: !14)
!20 = distinct !DISubprogram(name: "syscall_action_name", linkageName: "syscall_action_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 108, column: 34, scope: !20)
!22 = !DILocation(line: 104, column: 34, scope: !20)
!23 = !DILocation(line: 105, column: 33, scope: !20)
!24 = !DILocation(line: 106, column: 32, scope: !20)
!25 = !DILocation(line: 107, column: 33, scope: !20)
!26 = distinct !DISubprogram(name: "platform_syscalls_name", linkageName: "platform_syscalls_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 116, column: 39, scope: !26)
!28 = !DILocation(line: 113, column: 44, scope: !26)
!29 = !DILocation(line: 114, column: 45, scope: !26)
!30 = !DILocation(line: 115, column: 45, scope: !26)
!31 = distinct !DISubprogram(name: "seccomp_violation_kind_name", linkageName: "seccomp_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 124, column: 55, scope: !31)
!33 = !DILocation(line: 121, column: 49, scope: !31)
!34 = !DILocation(line: 122, column: 45, scope: !31)
!35 = !DILocation(line: 123, column: 51, scope: !31)
!36 = distinct !DISubprogram(name: "allow_result_name", linkageName: "allow_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 131, column: 38, scope: !36)
!38 = !DILocation(line: 129, column: 34, scope: !36)
!39 = !DILocation(line: 130, column: 33, scope: !36)
!40 = distinct !DISubprogram(name: "platform_syscall_num", linkageName: "platform_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 143, column: 13, scope: !40)
!42 = !DILocation(line: 137, column: 13, scope: !40)
!43 = !DILocation(line: 140, column: 13, scope: !40)
!44 = distinct !DISubprogram(name: "x86_64_syscall_num", linkageName: "x86_64_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 148, column: 25, scope: !44)
!46 = !DILocation(line: 149, column: 26, scope: !44)
!47 = !DILocation(line: 150, column: 25, scope: !44)
!48 = !DILocation(line: 151, column: 26, scope: !44)
!49 = !DILocation(line: 152, column: 25, scope: !44)
!50 = !DILocation(line: 153, column: 29, scope: !44)
!51 = !DILocation(line: 154, column: 27, scope: !44)
!52 = !DILocation(line: 155, column: 27, scope: !44)
!53 = !DILocation(line: 156, column: 28, scope: !44)
!54 = !DILocation(line: 157, column: 27, scope: !44)
!55 = !DILocation(line: 158, column: 27, scope: !44)
!56 = !DILocation(line: 159, column: 29, scope: !44)
!57 = !DILocation(line: 160, column: 31, scope: !44)
!58 = !DILocation(line: 161, column: 5, scope: !44)
!59 = distinct !DISubprogram(name: "aarch64_syscall_num", linkageName: "aarch64_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 164, column: 25, scope: !59)
!61 = !DILocation(line: 165, column: 26, scope: !59)
!62 = !DILocation(line: 166, column: 27, scope: !59)
!63 = !DILocation(line: 167, column: 26, scope: !59)
!64 = !DILocation(line: 168, column: 25, scope: !59)
!65 = !DILocation(line: 169, column: 29, scope: !59)
!66 = !DILocation(line: 170, column: 27, scope: !59)
!67 = !DILocation(line: 171, column: 27, scope: !59)
!68 = !DILocation(line: 172, column: 28, scope: !59)
!69 = !DILocation(line: 173, column: 27, scope: !59)
!70 = !DILocation(line: 174, column: 31, scope: !59)
!71 = !DILocation(line: 175, column: 5, scope: !59)
!72 = distinct !DISubprogram(name: "syscall_rule_new", linkageName: "syscall_rule_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 178, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "syscall_rule_with_arg", linkageName: "syscall_rule_with_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 190, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "syscall_rule_syscall_name", linkageName: "syscall_rule_syscall_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 202, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "syscall_rule_syscall_num", linkageName: "syscall_rule_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 205, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "syscall_rule_action", linkageName: "syscall_rule_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 208, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "syscall_rule_has_arg_filter", linkageName: "syscall_rule_has_arg_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 211, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "syscall_rule_arg_index", linkageName: "syscall_rule_arg_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 214, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "syscall_rule_arg_value", linkageName: "syscall_rule_arg_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 217, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "syscall_rule_errno_value", linkageName: "syscall_rule_errno_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 220, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "sandbox_profile_new", linkageName: "sandbox_profile_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 223, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "sandbox_profile_allow", linkageName: "sandbox_profile_allow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = distinct !DISubprogram(name: "sandbox_profile_deny", linkageName: "sandbox_profile_deny", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = distinct !DISubprogram(name: "sandbox_profile_add_rule", linkageName: "sandbox_profile_add_rule", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !98, !99, !100, !101, !102, !103, !104}
!96 = !DILocalVariable(name: "sn", scope: !94, file: !1, line: 261, type: !97)
!97 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!98 = !DILocalVariable(name: "nm", scope: !94, file: !1, line: 262, type: !97)
!99 = !DILocalVariable(name: "ac", scope: !94, file: !1, line: 263, type: !97)
!100 = !DILocalVariable(name: "af", scope: !94, file: !1, line: 264, type: !97)
!101 = !DILocalVariable(name: "ai", scope: !94, file: !1, line: 266, type: !97)
!102 = !DILocalVariable(name: "av", scope: !94, file: !1, line: 267, type: !97)
!103 = !DILocalVariable(name: "ao", scope: !94, file: !1, line: 268, type: !97)
!104 = !DILocalVariable(name: "ev", scope: !94, file: !1, line: 269, type: !97)
!105 = !DILocation(line: 261, column: 5, scope: !94)
!106 = !DILocation(line: 261, scope: !94)
!107 = !DILocation(line: 262, column: 5, scope: !94)
!108 = !DILocation(line: 262, scope: !94)
!109 = !DILocation(line: 263, column: 5, scope: !94)
!110 = !DILocation(line: 263, scope: !94)
!111 = !DILocation(line: 264, column: 5, scope: !94)
!112 = !DILocation(line: 264, scope: !94)
!113 = !DILocation(line: 265, column: 33, scope: !94)
!114 = !DILocation(line: 266, column: 5, scope: !94)
!115 = !DILocation(line: 266, scope: !94)
!116 = !DILocation(line: 267, column: 5, scope: !94)
!117 = !DILocation(line: 267, scope: !94)
!118 = !DILocation(line: 268, column: 5, scope: !94)
!119 = !DILocation(line: 268, scope: !94)
!120 = !DILocation(line: 269, column: 5, scope: !94)
!121 = !DILocation(line: 269, scope: !94)
!122 = distinct !DISubprogram(name: "sandbox_profile_trap_syscall", linkageName: "sandbox_profile_trap_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = distinct !DISubprogram(name: "sandbox_profile_errno_syscall", linkageName: "sandbox_profile_errno_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = distinct !DISubprogram(name: "sandbox_profile_set_strict", linkageName: "sandbox_profile_set_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 300, column: 23, scope: !124)
!126 = !DILocation(line: 301, column: 28, scope: !124)
!127 = distinct !DISubprogram(name: "sandbox_profile_is_allowed", linkageName: "sandbox_profile_is_allowed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130}
!129 = !DILocalVariable(name: "n", scope: !127, file: !1, line: 304, type: !97)
!130 = !DILocalVariable(name: "act", scope: !127, file: !1, line: 310, type: !97)
!131 = !DILocation(line: 304, column: 5, scope: !127)
!132 = !DILocation(line: 304, scope: !127)
!133 = !DILocation(line: 305, column: 5, scope: !127)
!134 = !DILocation(line: 314, column: 24, scope: !127)
!135 = !DILocation(line: 308, column: 17, scope: !127)
!136 = !DILocation(line: 310, column: 13, scope: !127)
!137 = !DILocation(line: 310, scope: !127)
!138 = !DILocation(line: 312, column: 42, scope: !127)
!139 = !DILocation(line: 313, column: 41, scope: !127)
!140 = !DILocation(line: 320, column: 16, scope: !127)
!141 = !DILocation(line: 319, column: 34, scope: !127)
!142 = distinct !DISubprogram(name: "sandbox_profile_rule_count", linkageName: "sandbox_profile_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 324, column: 5, scope: !142)
!144 = distinct !DISubprogram(name: "sandbox_profile_rule_syscall_num", linkageName: "sandbox_profile_rule_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 327, column: 5, scope: !144)
!146 = distinct !DISubprogram(name: "sandbox_profile_rule_syscall_name", linkageName: "sandbox_profile_rule_syscall_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 330, column: 5, scope: !146)
!148 = distinct !DISubprogram(name: "sandbox_profile_rule_action", linkageName: "sandbox_profile_rule_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 333, column: 5, scope: !148)
!150 = distinct !DISubprogram(name: "sandbox_profile_rule_has_arg_filter", linkageName: "sandbox_profile_rule_has_arg_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = !DILocation(line: 336, column: 5, scope: !150)
!152 = distinct !DISubprogram(name: "sandbox_profile_rule_arg_index", linkageName: "sandbox_profile_rule_arg_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 339, column: 5, scope: !152)
!154 = distinct !DISubprogram(name: "sandbox_profile_rule_arg_value", linkageName: "sandbox_profile_rule_arg_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 342, column: 5, scope: !154)
!156 = distinct !DISubprogram(name: "sandbox_profile_rule_arg_op", linkageName: "sandbox_profile_rule_arg_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 345, column: 5, scope: !156)
!158 = distinct !DISubprogram(name: "sandbox_profile_rule_errno_value", linkageName: "sandbox_profile_rule_errno_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 348, column: 5, scope: !158)
!160 = distinct !DISubprogram(name: "sandbox_profile_has_arg_filtering", linkageName: "sandbox_profile_has_arg_filtering", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162}
!162 = !DILocalVariable(name: "n", scope: !160, file: !1, line: 351, type: !97)
!163 = !DILocation(line: 351, column: 5, scope: !160)
!164 = !DILocation(line: 351, scope: !160)
!165 = !DILocation(line: 352, column: 5, scope: !160)
!166 = !DILocation(line: 354, column: 13, scope: !160)
!167 = !DILocation(line: 357, column: 5, scope: !160)
!168 = distinct !DISubprogram(name: "make_violation", linkageName: "make_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!169 = !DILocation(line: 360, column: 5, scope: !168)
!170 = distinct !DISubprogram(name: "seccomp_checker_new", linkageName: "seccomp_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!171 = !DILocation(line: 369, column: 5, scope: !170)
!172 = distinct !DISubprogram(name: "seccomp_checker_register_profile", linkageName: "seccomp_checker_register_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!173 = distinct !DISubprogram(name: "seccomp_checker_activate_profile", linkageName: "seccomp_checker_activate_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!174 = !DILocation(line: 381, column: 5, scope: !173)
!175 = !DILocation(line: 385, column: 13, scope: !173)
!176 = !DILocation(line: 383, column: 36, scope: !173)
!177 = !DILocation(line: 384, column: 32, scope: !173)
!178 = distinct !DISubprogram(name: "seccomp_checker_deactivate", linkageName: "seccomp_checker_deactivate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!179 = !DILocation(line: 393, column: 28, scope: !178)
!180 = !DILocation(line: 394, column: 24, scope: !178)
!181 = distinct !DISubprogram(name: "find_active_profile", linkageName: "find_active_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!182 = !DILocation(line: 398, column: 9, scope: !181)
!183 = !DILocation(line: 400, column: 5, scope: !181)
!184 = !DILocation(line: 402, column: 13, scope: !181)
!185 = !DILocation(line: 405, column: 5, scope: !181)
!186 = distinct !DISubprogram(name: "seccomp_checker_check_syscall", linkageName: "seccomp_checker_check_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190, !191}
!188 = !DILocalVariable(name: "idx", scope: !186, file: !1, line: 415, type: !97)
!189 = !DILocalVariable(name: "profile", scope: !186, file: !1, line: 423, type: !97)
!190 = !DILocalVariable(name: "result", scope: !186, file: !1, line: 424, type: !97)
!191 = !DILocalVariable(name: "action_name", scope: !186, file: !1, line: 427, type: !97)
!192 = !DILocation(line: 413, column: 9, scope: !186)
!193 = !DILocation(line: 415, column: 5, scope: !186)
!194 = !DILocation(line: 415, scope: !186)
!195 = !DILocation(line: 421, column: 9, scope: !186)
!196 = !DILocation(line: 423, column: 5, scope: !186)
!197 = !DILocation(line: 423, scope: !186)
!198 = !DILocation(line: 424, column: 5, scope: !186)
!199 = !DILocation(line: 424, scope: !186)
!200 = !DILocation(line: 427, column: 13, scope: !186)
!201 = !DILocation(line: 427, scope: !186)
!202 = distinct !DISubprogram(name: "seccomp_checker_validate", linkageName: "seccomp_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206, !207, !208, !209}
!204 = !DILocalVariable(name: "pname", scope: !202, file: !1, line: 441, type: !97)
!205 = !DILocalVariable(name: "prof", scope: !202, file: !1, line: 450, type: !97)
!206 = !DILocalVariable(name: "rn", scope: !202, file: !1, line: 451, type: !97)
!207 = !DILocalVariable(name: "a_act", scope: !202, file: !1, line: 458, type: !97)
!208 = !DILocalVariable(name: "b_act", scope: !202, file: !1, line: 459, type: !97)
!209 = !DILocalVariable(name: "sname", scope: !202, file: !1, line: 461, type: !97)
!210 = !DILocation(line: 437, column: 5, scope: !202)
!211 = !DILocation(line: 438, column: 9, scope: !202)
!212 = !DILocation(line: 441, column: 21, scope: !202)
!213 = !DILocation(line: 449, column: 5, scope: !202)
!214 = !DILocation(line: 441, scope: !202)
!215 = !DILocation(line: 450, column: 9, scope: !202)
!216 = !DILocation(line: 450, scope: !202)
!217 = !DILocation(line: 451, column: 9, scope: !202)
!218 = !DILocation(line: 451, scope: !202)
!219 = !DILocation(line: 452, column: 9, scope: !202)
!220 = !DILocation(line: 461, column: 37, scope: !202)
!221 = !DILocation(line: 453, column: 13, scope: !202)
!222 = !DILocation(line: 458, column: 33, scope: !202)
!223 = !DILocation(line: 458, scope: !202)
!224 = !DILocation(line: 459, column: 33, scope: !202)
!225 = !DILocation(line: 459, scope: !202)
!226 = !DILocation(line: 461, scope: !202)
!227 = distinct !DISubprogram(name: "seccomp_checker_get_filter", linkageName: "seccomp_checker_get_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !228)
!228 = !{!229, !230}
!229 = !DILocalVariable(name: "profile", scope: !227, file: !1, line: 494, type: !97)
!230 = !DILocalVariable(name: "has_deny", scope: !227, file: !1, line: 495, type: !97)
!231 = !DILocation(line: 492, column: 5, scope: !227)
!232 = !DILocation(line: 500, column: 13, scope: !227)
!233 = !DILocation(line: 509, column: 5, scope: !227)
!234 = !DILocation(line: 494, column: 13, scope: !227)
!235 = !DILocation(line: 494, scope: !227)
!236 = !DILocation(line: 495, column: 13, scope: !227)
!237 = !DILocation(line: 495, scope: !227)
!238 = !DILocation(line: 497, column: 50, scope: !227)
!239 = distinct !DISubprogram(name: "filter_descriptor_profile_name", linkageName: "filter_descriptor_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 518, column: 5, scope: !239)
!241 = distinct !DISubprogram(name: "filter_descriptor_rule_count", linkageName: "filter_descriptor_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!242 = !DILocation(line: 521, column: 5, scope: !241)
!243 = distinct !DISubprogram(name: "filter_descriptor_has_default_deny", linkageName: "filter_descriptor_has_default_deny", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!244 = !DILocation(line: 524, column: 5, scope: !243)
!245 = distinct !DISubprogram(name: "filter_descriptor_platform", linkageName: "filter_descriptor_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!246 = !DILocation(line: 527, column: 5, scope: !245)
!247 = distinct !DISubprogram(name: "filter_descriptor_needs_arg_filtering", linkageName: "filter_descriptor_needs_arg_filtering", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!248 = !DILocation(line: 530, column: 5, scope: !247)
!249 = distinct !DISubprogram(name: "seccomp_checker_violation_count", linkageName: "seccomp_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = !DILocation(line: 533, column: 5, scope: !249)
!251 = distinct !DISubprogram(name: "seccomp_checker_violation_kind_at", linkageName: "seccomp_checker_violation_kind_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!252 = !DILocation(line: 537, column: 9, scope: !251)
!253 = !DILocation(line: 539, column: 5, scope: !251)
!254 = distinct !DISubprogram(name: "seccomp_checker_has_violations", linkageName: "seccomp_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 543, column: 9, scope: !254)
!256 = !DILocation(line: 545, column: 5, scope: !254)
!257 = distinct !DISubprogram(name: "seccomp_checker_summary", linkageName: "seccomp_checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !258)
!258 = !{!259, !260, !261, !262}
!259 = !DILocalVariable(name: "p_count", scope: !257, file: !1, line: 548, type: !97)
!260 = !DILocalVariable(name: "v_count", scope: !257, file: !1, line: 549, type: !97)
!261 = !DILocalVariable(name: "plat", scope: !257, file: !1, line: 550, type: !97)
!262 = !DILocalVariable(name: "active_str", scope: !257, file: !1, line: 551, type: !97)
!263 = !DILocation(line: 548, column: 5, scope: !257)
!264 = !DILocation(line: 548, scope: !257)
!265 = !DILocation(line: 549, column: 5, scope: !257)
!266 = !DILocation(line: 549, scope: !257)
!267 = !DILocation(line: 550, column: 5, scope: !257)
!268 = !DILocation(line: 550, scope: !257)
!269 = !DILocation(line: 551, column: 5, scope: !257)
!270 = !DILocation(line: 551, scope: !257)
!271 = !DILocation(line: 553, column: 20, scope: !257)
!272 = !DILocation(line: 555, column: 5, scope: !257)
!273 = distinct !DISubprogram(name: "seccomp_profile_compute_only", linkageName: "seccomp_profile_compute_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !274)
!274 = !{!275}
!275 = !DILocalVariable(name: "profile", scope: !273, file: !1, line: 558, type: !97)
!276 = !DILocation(line: 558, column: 5, scope: !273)
!277 = !DILocation(line: 558, scope: !273)
!278 = !DILocation(line: 559, column: 23, scope: !273)
!279 = !{!280, !280, i64 0}
!280 = !{!"vela_ptr", !7, i64 0}
!281 = !DILocation(line: 564, column: 5, scope: !273)
!282 = distinct !DISubprogram(name: "seccomp_profile_network_server", linkageName: "seccomp_profile_network_server", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !283)
!283 = !{!284}
!284 = !DILocalVariable(name: "profile", scope: !282, file: !1, line: 567, type: !97)
!285 = !DILocation(line: 567, column: 5, scope: !282)
!286 = !DILocation(line: 567, scope: !282)
!287 = !DILocation(line: 568, column: 23, scope: !282)
!288 = !DILocation(line: 581, column: 5, scope: !282)
!289 = distinct !DISubprogram(name: "seccomp_profile_file_processor", linkageName: "seccomp_profile_file_processor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !290)
!290 = !{!291}
!291 = !DILocalVariable(name: "profile", scope: !289, file: !1, line: 584, type: !97)
!292 = !DILocation(line: 584, column: 5, scope: !289)
!293 = !DILocation(line: 584, scope: !289)
!294 = !DILocation(line: 585, column: 23, scope: !289)
!295 = !DILocation(line: 594, column: 5, scope: !289)
