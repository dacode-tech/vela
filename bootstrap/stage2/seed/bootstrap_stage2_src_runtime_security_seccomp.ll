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

declare void @println(ptr)

declare void @eprintln(ptr)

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

define i64 @SyscallRule.__field_get_syscall_num(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %syscall_num = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_num
}

define i64 @SyscallRule.__field_set_syscall_num(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_syscall_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %syscall_name = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_name
}

define i64 @SyscallRule.__field_set_syscall_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_action(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %action = load i64, ptr %f.ptr, align 8
  ret i64 %action
}

define i64 @SyscallRule.__field_set_action(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_has_arg_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_arg_filter = load i64, ptr %f.ptr, align 8
  ret i64 %has_arg_filter
}

define i64 @SyscallRule.__field_set_has_arg_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %arg_index = load i64, ptr %f.ptr, align 8
  ret i64 %arg_index
}

define i64 @SyscallRule.__field_set_arg_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %arg_value = load i64, ptr %f.ptr, align 8
  ret i64 %arg_value
}

define i64 @SyscallRule.__field_set_arg_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %arg_op = load i64, ptr %f.ptr, align 8
  ret i64 %arg_op
}

define i64 @SyscallRule.__field_set_arg_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_errno_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %errno_value = load i64, ptr %f.ptr, align 8
  ret i64 %errno_value
}

define i64 @SyscallRule.__field_set_errno_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SandboxProfile.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_syscall_num(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %rules_syscall_num = load i64, ptr %f.ptr, align 8
  ret i64 %rules_syscall_num
}

define i64 @SandboxProfile.__field_set_rules_syscall_num(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_syscall_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %rules_syscall_name = load i64, ptr %f.ptr, align 8
  ret i64 %rules_syscall_name
}

define i64 @SandboxProfile.__field_set_rules_syscall_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_action(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %rules_action = load i64, ptr %f.ptr, align 8
  ret i64 %rules_action
}

define i64 @SandboxProfile.__field_set_rules_action(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_has_arg_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %rules_has_arg_filter = load i64, ptr %f.ptr, align 8
  ret i64 %rules_has_arg_filter
}

define i64 @SandboxProfile.__field_set_rules_has_arg_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_arg_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %rules_arg_index = load i64, ptr %f.ptr, align 8
  ret i64 %rules_arg_index
}

define i64 @SandboxProfile.__field_set_rules_arg_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_arg_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %rules_arg_value = load i64, ptr %f.ptr, align 8
  ret i64 %rules_arg_value
}

define i64 @SandboxProfile.__field_set_rules_arg_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_arg_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %rules_arg_op = load i64, ptr %f.ptr, align 8
  ret i64 %rules_arg_op
}

define i64 @SandboxProfile.__field_set_rules_arg_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules_errno_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %rules_errno_value = load i64, ptr %f.ptr, align 8
  ret i64 %rules_errno_value
}

define i64 @SandboxProfile.__field_set_rules_errno_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_default_action(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %default_action = load i64, ptr %f.ptr, align 8
  ret i64 %default_action
}

define i64 @SandboxProfile.__field_set_default_action(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_is_strict(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %is_strict = load i64, ptr %f.ptr, align 8
  ret i64 %is_strict
}

define i64 @SandboxProfile.__field_set_is_strict(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @action_to_code(i64 %0) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %a1 = load i64, ptr %a, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %a1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 %match.val, !dbg !5

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !5
}

define i64 @code_to_action(i64 %0) !dbg !10 {
entry:
  %c = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %c, align 8, !dbg !5
  %c1 = load i64, ptr %c, align 8, !dbg !5
  %eq = icmp eq i64 %c1, 1, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 1, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !11
  %eq3 = icmp eq i64 %c2, 2, !dbg !11
  %eq.i644 = zext i1 %eq3 to i64, !dbg !11
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !11
  br i1 %cond5, label %then6, label %else7, !dbg !11

then6:                                            ; preds = %merge
  ret i64 2, !dbg !12

else7:                                            ; preds = %merge
  br label %merge8, !dbg !12

merge8:                                           ; preds = %else7
  %c9 = load i64, ptr %c, align 8, !dbg !12
  %eq10 = icmp eq i64 %c9, 3, !dbg !12
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !12
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !12
  br i1 %cond12, label %then13, label %else14, !dbg !12

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !13

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !13

merge15:                                          ; preds = %else14
  %c16 = load i64, ptr %c, align 8, !dbg !13
  %eq17 = icmp eq i64 %c16, 4, !dbg !13
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !13
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !13
  br i1 %cond19, label %then20, label %else21, !dbg !13

then20:                                           ; preds = %merge15
  ret i64 4, !dbg !14

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !14

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !15
}

define i64 @SeccompViolation.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  %kind = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %kind, !dbg !15
}

define i64 @SeccompViolation.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompViolation.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  %message = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %message, !dbg !15
}

define i64 @SeccompViolation.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompViolation.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  %source_line = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %source_line, !dbg !15
}

define i64 @SeccompViolation.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompViolation.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  %source_col = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %source_col, !dbg !15
}

define i64 @SeccompViolation.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompViolation.__field_get_syscall_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  %syscall_name = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %syscall_name, !dbg !15
}

define i64 @SeccompViolation.__field_set_syscall_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompChecker.__field_get_profiles(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  %profiles = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %profiles, !dbg !15
}

define i64 @SeccompChecker.__field_set_profiles(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompChecker.__field_get_active_profile(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  %active_profile = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %active_profile, !dbg !15
}

define i64 @SeccompChecker.__field_set_active_profile(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompChecker.__field_get_has_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  %has_active = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %has_active, !dbg !15
}

define i64 @SeccompChecker.__field_set_has_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompChecker.__field_get_violations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  %violations = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %violations, !dbg !15
}

define i64 @SeccompChecker.__field_set_violations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @SeccompChecker.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  %platform = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %platform, !dbg !15
}

define i64 @SeccompChecker.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @FilterDescriptor.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  %profile_name = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %profile_name, !dbg !15
}

define i64 @FilterDescriptor.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @FilterDescriptor.__field_get_rule_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  %rule_count = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %rule_count, !dbg !15
}

define i64 @FilterDescriptor.__field_set_rule_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @FilterDescriptor.__field_get_has_default_deny(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  %has_default_deny = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %has_default_deny, !dbg !15
}

define i64 @FilterDescriptor.__field_set_has_default_deny(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @FilterDescriptor.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  %platform = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %platform, !dbg !15
}

define i64 @FilterDescriptor.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @FilterDescriptor.__field_get_needs_arg_filtering(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  %needs_arg_filtering = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %needs_arg_filtering, !dbg !15
}

define i64 @FilterDescriptor.__field_set_needs_arg_filtering(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define ptr @syscall_action_name(i64 %0) !dbg !16 {
entry:
  %action = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %action, align 8, !dbg !15
  %action1 = load i64, ptr %action, align 8, !dbg !15
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %action1, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 0, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !20
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !20

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !21
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !21

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !17
}

define ptr @platform_syscalls_name(i64 %0) !dbg !22 {
entry:
  %platform = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %platform, align 8, !dbg !17
  %platform1 = load i64, ptr %platform, align 8, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %platform1, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !23
  ret ptr %ret.ptr, !dbg !23

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !24
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !24

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !25

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !25
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !25

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !26

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !26
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !26

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !23
}

define ptr @seccomp_violation_kind_name(i64 %0) !dbg !27 {
entry:
  %kind = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %kind, align 8, !dbg !23
  %kind1 = load i64, ptr %kind, align 8, !dbg !23
  %match.res = alloca i64, align 8, !dbg !23
  store i64 0, ptr %match.res, align 8, !dbg !23
  %tag = and i64 %kind1, 255, !dbg !23
  %match.cmp = icmp eq i64 %tag, 0, !dbg !23
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !23

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !28
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !29

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !29
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !29

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !30

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !30
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !30

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !31

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !31
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !31

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !28
}

define ptr @allow_result_name(i64 %0) !dbg !32 {
entry:
  %result = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %result, align 8, !dbg !28
  %result1 = load i64, ptr %result, align 8, !dbg !28
  %match.res = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res, align 8, !dbg !28
  %tag = and i64 %result1, 255, !dbg !28
  %match.cmp = icmp eq i64 %tag, 0, !dbg !28
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !28

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !33
  ret ptr %ret.ptr, !dbg !33

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !34

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !35

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !35
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !35

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !33
}

define i64 @platform_syscall_num(i64 %0, ptr %1) !dbg !36 {
entry:
  %platform = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %platform, align 8, !dbg !33
  %name = alloca ptr, align 8, !dbg !33
  store ptr %1, ptr %name, align 8, !dbg !33
  %platform1 = load i64, ptr %platform, align 8, !dbg !33
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %platform1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  ret i64 %match.val, !dbg !37

match.arm:                                        ; preds = %entry
  %name2 = load ptr, ptr %name, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !38
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !38
  %call = call i64 @x86_64_syscall_num(ptr %a.ptr), !dbg !38
  ret i64 %call, !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !38

match.arm3:                                       ; preds = %match.next
  %name6 = load ptr, ptr %name, align 8, !dbg !39
  %v.i647 = ptrtoint ptr %name6 to i64, !dbg !39
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !39
  %call9 = call i64 @aarch64_syscall_num(ptr %a.ptr8), !dbg !39
  ret i64 %call9, !dbg !39

match.next5:                                      ; preds = %match.next
  br label %match.arm10, !dbg !39

match.arm10:                                      ; preds = %match.next5
  ret i64 9999, !dbg !37
}

define internal i64 @x86_64_syscall_num(ptr %0) !dbg !40 {
entry:
  %name = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %name, align 8, !dbg !37
  %name1 = load ptr, ptr %name, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !37
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !37
  %cond = trunc i64 %streq to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i64 0, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !41
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !41
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !41
  %cond5 = trunc i64 %streq4 to i1, !dbg !41
  br i1 %cond5, label %then6, label %else7, !dbg !41

then6:                                            ; preds = %merge
  ret i64 1, !dbg !42

else7:                                            ; preds = %merge
  br label %merge8, !dbg !42

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !42
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !42
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !42
  %cond12 = trunc i64 %streq11 to i1, !dbg !42
  br i1 %cond12, label %then13, label %else14, !dbg !42

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !43

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !43

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !43
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !43
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !43
  %cond19 = trunc i64 %streq18 to i1, !dbg !43
  br i1 %cond19, label %then20, label %else21, !dbg !43

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !44

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !44

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !44
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !44
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !44
  %cond26 = trunc i64 %streq25 to i1, !dbg !44
  br i1 %cond26, label %then27, label %else28, !dbg !44

then27:                                           ; preds = %merge22
  ret i64 9, !dbg !45

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !45

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !45
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !45
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !45
  %cond33 = trunc i64 %streq32 to i1, !dbg !45
  br i1 %cond33, label %then34, label %else35, !dbg !45

then34:                                           ; preds = %merge29
  ret i64 10, !dbg !46

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !46

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !46
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !46
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !46
  %cond40 = trunc i64 %streq39 to i1, !dbg !46
  br i1 %cond40, label %then41, label %else42, !dbg !46

then41:                                           ; preds = %merge36
  ret i64 11, !dbg !47

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !47

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !47
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !47
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !47
  %cond47 = trunc i64 %streq46 to i1, !dbg !47
  br i1 %cond47, label %then48, label %else49, !dbg !47

then48:                                           ; preds = %merge43
  ret i64 41, !dbg !48

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !48

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !48
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !48
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !48
  %cond54 = trunc i64 %streq53 to i1, !dbg !48
  br i1 %cond54, label %then55, label %else56, !dbg !48

then55:                                           ; preds = %merge50
  ret i64 42, !dbg !49

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !49

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !49
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !49
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !49
  %cond61 = trunc i64 %streq60 to i1, !dbg !49
  br i1 %cond61, label %then62, label %else63, !dbg !49

then62:                                           ; preds = %merge57
  ret i64 43, !dbg !50

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !50

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !50
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !50
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !50
  %cond68 = trunc i64 %streq67 to i1, !dbg !50
  br i1 %cond68, label %then69, label %else70, !dbg !50

then69:                                           ; preds = %merge64
  ret i64 44, !dbg !51

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !51

merge71:                                          ; preds = %else70
  %name72 = load ptr, ptr %name, align 8, !dbg !51
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !51
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !51
  %cond75 = trunc i64 %streq74 to i1, !dbg !51
  br i1 %cond75, label %then76, label %else77, !dbg !51

then76:                                           ; preds = %merge71
  ret i64 45, !dbg !52

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !52

merge78:                                          ; preds = %else77
  %name79 = load ptr, ptr %name, align 8, !dbg !52
  %v.i6480 = ptrtoint ptr %name79 to i64, !dbg !52
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !52
  %cond82 = trunc i64 %streq81 to i1, !dbg !52
  br i1 %cond82, label %then83, label %else84, !dbg !52

then83:                                           ; preds = %merge78
  ret i64 231, !dbg !53

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !53

merge85:                                          ; preds = %else84
  ret i64 9999, !dbg !54
}

define internal i64 @aarch64_syscall_num(ptr %0) !dbg !55 {
entry:
  %name = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %name, align 8, !dbg !54
  %name1 = load ptr, ptr %name, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !54
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !54
  %cond = trunc i64 %streq to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret i64 63, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !56
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !56
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !56
  %cond5 = trunc i64 %streq4 to i1, !dbg !56
  br i1 %cond5, label %then6, label %else7, !dbg !56

then6:                                            ; preds = %merge
  ret i64 64, !dbg !57

else7:                                            ; preds = %merge
  br label %merge8, !dbg !57

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !57
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !57
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !57
  %cond12 = trunc i64 %streq11 to i1, !dbg !57
  br i1 %cond12, label %then13, label %else14, !dbg !57

then13:                                           ; preds = %merge8
  ret i64 56, !dbg !58

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !58

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !58
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !58
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !58
  %cond19 = trunc i64 %streq18 to i1, !dbg !58
  br i1 %cond19, label %then20, label %else21, !dbg !58

then20:                                           ; preds = %merge15
  ret i64 57, !dbg !59

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !59

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !59
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !59
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !59
  %cond26 = trunc i64 %streq25 to i1, !dbg !59
  br i1 %cond26, label %then27, label %else28, !dbg !59

then27:                                           ; preds = %merge22
  ret i64 222, !dbg !60

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !60

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !60
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !60
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !60
  %cond33 = trunc i64 %streq32 to i1, !dbg !60
  br i1 %cond33, label %then34, label %else35, !dbg !60

then34:                                           ; preds = %merge29
  ret i64 226, !dbg !61

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !61

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !61
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !61
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !61
  %cond40 = trunc i64 %streq39 to i1, !dbg !61
  br i1 %cond40, label %then41, label %else42, !dbg !61

then41:                                           ; preds = %merge36
  ret i64 215, !dbg !62

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !62

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !62
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !62
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !62
  %cond47 = trunc i64 %streq46 to i1, !dbg !62
  br i1 %cond47, label %then48, label %else49, !dbg !62

then48:                                           ; preds = %merge43
  ret i64 198, !dbg !63

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !63

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !63
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !63
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !63
  %cond54 = trunc i64 %streq53 to i1, !dbg !63
  br i1 %cond54, label %then55, label %else56, !dbg !63

then55:                                           ; preds = %merge50
  ret i64 203, !dbg !64

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !64

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !64
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !64
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !64
  %cond61 = trunc i64 %streq60 to i1, !dbg !64
  br i1 %cond61, label %then62, label %else63, !dbg !64

then62:                                           ; preds = %merge57
  ret i64 202, !dbg !65

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !65

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !65
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !65
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !65
  %cond68 = trunc i64 %streq67 to i1, !dbg !65
  br i1 %cond68, label %then69, label %else70, !dbg !65

then69:                                           ; preds = %merge64
  ret i64 94, !dbg !66

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !66

merge71:                                          ; preds = %else70
  ret i64 9999, !dbg !67
}

declare i64 @str_eq(ptr, ptr)

define ptr @syscall_rule_new(ptr %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %syscall_name = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %syscall_name, align 8, !dbg !67
  %syscall_num = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %syscall_num, align 8, !dbg !67
  %action = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %action, align 8, !dbg !67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %syscall_num1 = load i64, ptr %syscall_num, align 8, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !69
  store i64 %syscall_num1, ptr %field, align 8, !dbg !69
  %syscall_name2 = load ptr, ptr %syscall_name, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %syscall_name2 to i64, !dbg !69
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !69
  store i64 %v.i64, ptr %field3, align 8, !dbg !69
  %action4 = load i64, ptr %action, align 8, !dbg !69
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !69
  store i64 %action4, ptr %field5, align 8, !dbg !69
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !69
  store i64 0, ptr %field6, align 8, !dbg !69
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !69
  store i64 0, ptr %field7, align 8, !dbg !69
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !69
  store i64 0, ptr %field8, align 8, !dbg !69
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !69
  store i64 0, ptr %field9, align 8, !dbg !69
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !69
  store i64 0, ptr %field10, align 8, !dbg !69
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !69
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !69
  ret ptr %ret.ptr, !dbg !69
}

declare noalias ptr @malloc(i32)

define ptr @syscall_rule_with_arg(ptr %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !70 {
entry:
  %syscall_name = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %syscall_name, align 8, !dbg !69
  %syscall_num = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %syscall_num, align 8, !dbg !69
  %action = alloca i64, align 8, !dbg !69
  store i64 %2, ptr %action, align 8, !dbg !69
  %arg_index = alloca i64, align 8, !dbg !69
  store i64 %3, ptr %arg_index, align 8, !dbg !69
  %arg_value = alloca i64, align 8, !dbg !69
  store i64 %4, ptr %arg_value, align 8, !dbg !69
  %arg_op = alloca i64, align 8, !dbg !69
  store i64 %5, ptr %arg_op, align 8, !dbg !69
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %syscall_num1 = load i64, ptr %syscall_num, align 8, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 %syscall_num1, ptr %field, align 8, !dbg !71
  %syscall_name2 = load ptr, ptr %syscall_name, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %syscall_name2 to i64, !dbg !71
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 %v.i64, ptr %field3, align 8, !dbg !71
  %action4 = load i64, ptr %action, align 8, !dbg !71
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !71
  store i64 %action4, ptr %field5, align 8, !dbg !71
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !71
  store i64 1, ptr %field6, align 8, !dbg !71
  %arg_index7 = load i64, ptr %arg_index, align 8, !dbg !71
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !71
  store i64 %arg_index7, ptr %field8, align 8, !dbg !71
  %arg_value9 = load i64, ptr %arg_value, align 8, !dbg !71
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !71
  store i64 %arg_value9, ptr %field10, align 8, !dbg !71
  %arg_op11 = load i64, ptr %arg_op, align 8, !dbg !71
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !71
  store i64 %arg_op11, ptr %field12, align 8, !dbg !71
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !71
  store i64 0, ptr %field13, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !71
  ret ptr %ret.ptr, !dbg !71
}

define ptr @syscall_rule_syscall_name(ptr %0) !dbg !72 {
entry:
  %rule = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %rule, align 8, !dbg !71
  %rule1 = load ptr, ptr %rule, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %syscall_name = load i64, ptr %field, align 8, !dbg !73
  %ret.ptr = inttoptr i64 %syscall_name to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

define i64 @syscall_rule_syscall_num(ptr %0) !dbg !74 {
entry:
  %rule = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %rule, align 8, !dbg !73
  %rule1 = load ptr, ptr %rule, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !75
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %syscall_num = load i64, ptr %field, align 8, !dbg !75
  ret i64 %syscall_num, !dbg !75
}

define i64 @syscall_rule_action(ptr %0) !dbg !76 {
entry:
  %rule = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %rule, align 8, !dbg !75
  %rule1 = load ptr, ptr %rule, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  %action = load i64, ptr %field, align 8, !dbg !77
  ret i64 %action, !dbg !77
}

define i1 @syscall_rule_has_arg_filter(ptr %0) !dbg !78 {
entry:
  %rule = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %rule, align 8, !dbg !77
  %rule1 = load ptr, ptr %rule, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %has_arg_filter = load i64, ptr %field, align 8, !dbg !79
  %r.i1 = trunc i64 %has_arg_filter to i1, !dbg !79
  ret i1 %r.i1, !dbg !79
}

define i64 @syscall_rule_arg_index(ptr %0) !dbg !80 {
entry:
  %rule = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %rule, align 8, !dbg !79
  %rule1 = load ptr, ptr %rule, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !81
  %arg_index = load i64, ptr %field, align 8, !dbg !81
  ret i64 %arg_index, !dbg !81
}

define i64 @syscall_rule_arg_value(ptr %0) !dbg !82 {
entry:
  %rule = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %rule, align 8, !dbg !81
  %rule1 = load ptr, ptr %rule, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !83
  %arg_value = load i64, ptr %field, align 8, !dbg !83
  ret i64 %arg_value, !dbg !83
}

define i64 @syscall_rule_errno_value(ptr %0) !dbg !84 {
entry:
  %rule = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %rule, align 8, !dbg !83
  %rule1 = load ptr, ptr %rule, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !85
  %errno_value = load i64, ptr %field, align 8, !dbg !85
  ret i64 %errno_value, !dbg !85
}

define ptr @sandbox_profile_new(ptr %0, i64 %1) !dbg !86 {
entry:
  %name = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %name, align 8, !dbg !85
  %default_action = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %default_action, align 8, !dbg !85
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %name1 = load ptr, ptr %name, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !87
  store i64 %v.i64, ptr %field, align 8, !dbg !87
  %call = call i64 @List.new(), !dbg !87
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !87
  store i64 %call, ptr %field2, align 8, !dbg !87
  %call3 = call i64 @List.new(), !dbg !87
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !87
  store i64 %call3, ptr %field4, align 8, !dbg !87
  %call5 = call i64 @List.new(), !dbg !87
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !87
  store i64 %call5, ptr %field6, align 8, !dbg !87
  %call7 = call i64 @List.new(), !dbg !87
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !87
  store i64 %call7, ptr %field8, align 8, !dbg !87
  %call9 = call i64 @List.new(), !dbg !87
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !87
  store i64 %call9, ptr %field10, align 8, !dbg !87
  %call11 = call i64 @List.new(), !dbg !87
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !87
  store i64 %call11, ptr %field12, align 8, !dbg !87
  %call13 = call i64 @List.new(), !dbg !87
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !87
  store i64 %call13, ptr %field14, align 8, !dbg !87
  %call15 = call i64 @List.new(), !dbg !87
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !87
  store i64 %call15, ptr %field16, align 8, !dbg !87
  %default_action17 = load i64, ptr %default_action, align 8, !dbg !87
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !87
  store i64 %default_action17, ptr %field18, align 8, !dbg !87
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !87
  store i64 0, ptr %field19, align 8, !dbg !87
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !87
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87
}

declare i64 @List.new()

define void @sandbox_profile_allow(ptr %0, ptr %1, i64 %2) !dbg !88 {
entry:
  %profile = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %profile, align 8, !dbg !87
  %syscall_name = alloca ptr, align 8, !dbg !87
  store ptr %1, ptr %syscall_name, align 8, !dbg !87
  %syscall_num = alloca i64, align 8, !dbg !87
  store i64 %2, ptr %syscall_num, align 8, !dbg !87
  %profile1 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !87
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !87
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !87
  %profile3 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !87
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !87
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !87
  %rules_syscall_name = load i64, ptr %field6, align 8, !dbg !87
  %syscall_name7 = load ptr, ptr %syscall_name, align 8, !dbg !87
  %v.i648 = ptrtoint ptr %syscall_name7 to i64, !dbg !87
  %call9 = call i64 @List.push(i64 %rules_syscall_name, i64 %v.i648), !dbg !87
  %profile10 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6411 = ptrtoint ptr %profile10 to i64, !dbg !87
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !87
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !87
  %rules_action = load i64, ptr %field13, align 8, !dbg !87
  %call14 = call i64 @action_to_code(ptr null), !dbg !87
  %call15 = call i64 @List.push(i64 %rules_action, i64 %call14), !dbg !87
  %profile16 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6417 = ptrtoint ptr %profile16 to i64, !dbg !87
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !87
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !87
  %rules_has_arg_filter = load i64, ptr %field19, align 8, !dbg !87
  %call20 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !87
  %profile21 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6422 = ptrtoint ptr %profile21 to i64, !dbg !87
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !87
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !87
  %rules_arg_index = load i64, ptr %field24, align 8, !dbg !87
  %call25 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !87
  %profile26 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6427 = ptrtoint ptr %profile26 to i64, !dbg !87
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !87
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !87
  %rules_arg_value = load i64, ptr %field29, align 8, !dbg !87
  %call30 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !87
  %profile31 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !87
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !87
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 7, !dbg !87
  %rules_arg_op = load i64, ptr %field34, align 8, !dbg !87
  %call35 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !87
  %profile36 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6437 = ptrtoint ptr %profile36 to i64, !dbg !87
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !87
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 8, !dbg !87
  %rules_errno_value = load i64, ptr %field39, align 8, !dbg !87
  %call40 = call i64 @List.push(i64 %rules_errno_value, i64 0), !dbg !87
  ret void, !dbg !87
}

declare i64 @List.push(i64, i64)

define void @sandbox_profile_deny(ptr %0, ptr %1, i64 %2) !dbg !89 {
entry:
  %profile = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %profile, align 8, !dbg !87
  %syscall_name = alloca ptr, align 8, !dbg !87
  store ptr %1, ptr %syscall_name, align 8, !dbg !87
  %syscall_num = alloca i64, align 8, !dbg !87
  store i64 %2, ptr %syscall_num, align 8, !dbg !87
  %profile1 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !87
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !87
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !87
  %profile3 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !87
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !87
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !87
  %rules_syscall_name = load i64, ptr %field6, align 8, !dbg !87
  %syscall_name7 = load ptr, ptr %syscall_name, align 8, !dbg !87
  %v.i648 = ptrtoint ptr %syscall_name7 to i64, !dbg !87
  %call9 = call i64 @List.push(i64 %rules_syscall_name, i64 %v.i648), !dbg !87
  %profile10 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6411 = ptrtoint ptr %profile10 to i64, !dbg !87
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !87
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !87
  %rules_action = load i64, ptr %field13, align 8, !dbg !87
  %call14 = call i64 @action_to_code(ptr inttoptr (i64 1 to ptr)), !dbg !87
  %call15 = call i64 @List.push(i64 %rules_action, i64 %call14), !dbg !87
  %profile16 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6417 = ptrtoint ptr %profile16 to i64, !dbg !87
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !87
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !87
  %rules_has_arg_filter = load i64, ptr %field19, align 8, !dbg !87
  %call20 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !87
  %profile21 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6422 = ptrtoint ptr %profile21 to i64, !dbg !87
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !87
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !87
  %rules_arg_index = load i64, ptr %field24, align 8, !dbg !87
  %call25 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !87
  %profile26 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6427 = ptrtoint ptr %profile26 to i64, !dbg !87
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !87
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !87
  %rules_arg_value = load i64, ptr %field29, align 8, !dbg !87
  %call30 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !87
  %profile31 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !87
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !87
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 7, !dbg !87
  %rules_arg_op = load i64, ptr %field34, align 8, !dbg !87
  %call35 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !87
  %profile36 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i6437 = ptrtoint ptr %profile36 to i64, !dbg !87
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !87
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 8, !dbg !87
  %rules_errno_value = load i64, ptr %field39, align 8, !dbg !87
  %call40 = call i64 @List.push(i64 %rules_errno_value, i64 0), !dbg !87
  ret void, !dbg !87
}

define void @sandbox_profile_add_rule(ptr %0, ptr %1) !dbg !90 {
entry:
  %profile = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %profile, align 8, !dbg !87
  %rule = alloca ptr, align 8, !dbg !87
  store ptr %1, ptr %rule, align 8, !dbg !87
  %rule1 = load ptr, ptr %rule, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !101
  %syscall_num = load i64, ptr %field, align 8, !dbg !101
  %sn = alloca i64, align 8, !dbg !101
  store i64 %syscall_num, ptr %sn, align 8, !dbg !101
    #dbg_declare(ptr %sn, !92, !DIExpression(), !102)
  %rule2 = load ptr, ptr %rule, align 8, !dbg !103
  %v.i643 = ptrtoint ptr %rule2 to i64, !dbg !103
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !103
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !103
  %syscall_name = load i64, ptr %field5, align 8, !dbg !103
  %nm = alloca i64, align 8, !dbg !103
  store i64 %syscall_name, ptr %nm, align 8, !dbg !103
    #dbg_declare(ptr %nm, !94, !DIExpression(), !104)
  %rule6 = load ptr, ptr %rule, align 8, !dbg !105
  %v.i647 = ptrtoint ptr %rule6 to i64, !dbg !105
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !105
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !105
  %action = load i64, ptr %field9, align 8, !dbg !105
  %a.ptr = inttoptr i64 %action to ptr, !dbg !105
  %call = call i64 @action_to_code(ptr %a.ptr), !dbg !105
  %ac = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %ac, align 8, !dbg !105
    #dbg_declare(ptr %ac, !95, !DIExpression(), !106)
  %af = alloca i64, align 8, !dbg !107
  store i64 0, ptr %af, align 8, !dbg !107
    #dbg_declare(ptr %af, !96, !DIExpression(), !108)
  %rule10 = load ptr, ptr %rule, align 8, !dbg !107
  %v.i6411 = ptrtoint ptr %rule10 to i64, !dbg !107
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !107
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !107
  %has_arg_filter = load i64, ptr %field13, align 8, !dbg !107
  %cond = trunc i64 %has_arg_filter to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  store i64 1, ptr %af, align 8, !dbg !109
  br label %merge, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !109
  %rule14 = load ptr, ptr %rule, align 8, !dbg !110
  %v.i6415 = ptrtoint ptr %rule14 to i64, !dbg !110
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !110
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !110
  %arg_index = load i64, ptr %field17, align 8, !dbg !110
  %ai = alloca i64, align 8, !dbg !110
  store i64 %arg_index, ptr %ai, align 8, !dbg !110
    #dbg_declare(ptr %ai, !97, !DIExpression(), !111)
  %rule18 = load ptr, ptr %rule, align 8, !dbg !112
  %v.i6419 = ptrtoint ptr %rule18 to i64, !dbg !112
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !112
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 5, !dbg !112
  %arg_value = load i64, ptr %field21, align 8, !dbg !112
  %av = alloca i64, align 8, !dbg !112
  store i64 %arg_value, ptr %av, align 8, !dbg !112
    #dbg_declare(ptr %av, !98, !DIExpression(), !113)
  %rule22 = load ptr, ptr %rule, align 8, !dbg !114
  %v.i6423 = ptrtoint ptr %rule22 to i64, !dbg !114
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !114
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !114
  %arg_op = load i64, ptr %field25, align 8, !dbg !114
  %ao = alloca i64, align 8, !dbg !114
  store i64 %arg_op, ptr %ao, align 8, !dbg !114
    #dbg_declare(ptr %ao, !99, !DIExpression(), !115)
  %rule26 = load ptr, ptr %rule, align 8, !dbg !116
  %v.i6427 = ptrtoint ptr %rule26 to i64, !dbg !116
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !116
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 7, !dbg !116
  %errno_value = load i64, ptr %field29, align 8, !dbg !116
  %ev = alloca i64, align 8, !dbg !116
  store i64 %errno_value, ptr %ev, align 8, !dbg !116
    #dbg_declare(ptr %ev, !100, !DIExpression(), !117)
  %profile30 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6431 = ptrtoint ptr %profile30 to i64, !dbg !116
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !116
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !116
  %rules_syscall_num = load i64, ptr %field33, align 8, !dbg !116
  %call34 = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num), !dbg !116
  %profile35 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6436 = ptrtoint ptr %profile35 to i64, !dbg !116
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !116
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 2, !dbg !116
  %rules_syscall_name = load i64, ptr %field38, align 8, !dbg !116
  %call39 = call i64 @List.push(i64 %rules_syscall_name, i64 %syscall_name), !dbg !116
  %profile40 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6441 = ptrtoint ptr %profile40 to i64, !dbg !116
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !116
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !116
  %rules_action = load i64, ptr %field43, align 8, !dbg !116
  %call44 = call i64 @List.push(i64 %rules_action, i64 %call), !dbg !116
  %profile45 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6446 = ptrtoint ptr %profile45 to i64, !dbg !116
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !116
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 4, !dbg !116
  %rules_has_arg_filter = load i64, ptr %field48, align 8, !dbg !116
  %af49 = load i64, ptr %af, align 8, !dbg !116
  %call50 = call i64 @List.push(i64 %rules_has_arg_filter, i64 %af49), !dbg !116
  %profile51 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6452 = ptrtoint ptr %profile51 to i64, !dbg !116
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !116
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 5, !dbg !116
  %rules_arg_index = load i64, ptr %field54, align 8, !dbg !116
  %call55 = call i64 @List.push(i64 %rules_arg_index, i64 %arg_index), !dbg !116
  %profile56 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6457 = ptrtoint ptr %profile56 to i64, !dbg !116
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !116
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 6, !dbg !116
  %rules_arg_value = load i64, ptr %field59, align 8, !dbg !116
  %call60 = call i64 @List.push(i64 %rules_arg_value, i64 %arg_value), !dbg !116
  %profile61 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6462 = ptrtoint ptr %profile61 to i64, !dbg !116
  %s.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !116
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 7, !dbg !116
  %rules_arg_op = load i64, ptr %field64, align 8, !dbg !116
  %call65 = call i64 @List.push(i64 %rules_arg_op, i64 %arg_op), !dbg !116
  %profile66 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6467 = ptrtoint ptr %profile66 to i64, !dbg !116
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !116
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 8, !dbg !116
  %rules_errno_value = load i64, ptr %field69, align 8, !dbg !116
  %call70 = call i64 @List.push(i64 %rules_errno_value, i64 %errno_value), !dbg !116
  ret void, !dbg !116
}

define void @sandbox_profile_trap_syscall(ptr %0, ptr %1, i64 %2) !dbg !118 {
entry:
  %profile = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %profile, align 8, !dbg !116
  %syscall_name = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %syscall_name, align 8, !dbg !116
  %syscall_num = alloca i64, align 8, !dbg !116
  store i64 %2, ptr %syscall_num, align 8, !dbg !116
  %profile1 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !116
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !116
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !116
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !116
  %profile3 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !116
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !116
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !116
  %rules_syscall_name = load i64, ptr %field6, align 8, !dbg !116
  %syscall_name7 = load ptr, ptr %syscall_name, align 8, !dbg !116
  %v.i648 = ptrtoint ptr %syscall_name7 to i64, !dbg !116
  %call9 = call i64 @List.push(i64 %rules_syscall_name, i64 %v.i648), !dbg !116
  %profile10 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6411 = ptrtoint ptr %profile10 to i64, !dbg !116
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !116
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !116
  %rules_action = load i64, ptr %field13, align 8, !dbg !116
  %call14 = call i64 @action_to_code(ptr inttoptr (i64 3 to ptr)), !dbg !116
  %call15 = call i64 @List.push(i64 %rules_action, i64 %call14), !dbg !116
  %profile16 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6417 = ptrtoint ptr %profile16 to i64, !dbg !116
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !116
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !116
  %rules_has_arg_filter = load i64, ptr %field19, align 8, !dbg !116
  %call20 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !116
  %profile21 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6422 = ptrtoint ptr %profile21 to i64, !dbg !116
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !116
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !116
  %rules_arg_index = load i64, ptr %field24, align 8, !dbg !116
  %call25 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !116
  %profile26 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6427 = ptrtoint ptr %profile26 to i64, !dbg !116
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !116
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !116
  %rules_arg_value = load i64, ptr %field29, align 8, !dbg !116
  %call30 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !116
  %profile31 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !116
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !116
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 7, !dbg !116
  %rules_arg_op = load i64, ptr %field34, align 8, !dbg !116
  %call35 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !116
  %profile36 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6437 = ptrtoint ptr %profile36 to i64, !dbg !116
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !116
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 8, !dbg !116
  %rules_errno_value = load i64, ptr %field39, align 8, !dbg !116
  %call40 = call i64 @List.push(i64 %rules_errno_value, i64 0), !dbg !116
  ret void, !dbg !116
}

define void @sandbox_profile_errno_syscall(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !119 {
entry:
  %profile = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %profile, align 8, !dbg !116
  %syscall_name = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %syscall_name, align 8, !dbg !116
  %syscall_num = alloca i64, align 8, !dbg !116
  store i64 %2, ptr %syscall_num, align 8, !dbg !116
  %errno = alloca i64, align 8, !dbg !116
  store i64 %3, ptr %errno, align 8, !dbg !116
  %profile1 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !116
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !116
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !116
  %call = call i64 @List.push(i64 %rules_syscall_num, i64 %syscall_num2), !dbg !116
  %profile3 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !116
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !116
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !116
  %rules_syscall_name = load i64, ptr %field6, align 8, !dbg !116
  %syscall_name7 = load ptr, ptr %syscall_name, align 8, !dbg !116
  %v.i648 = ptrtoint ptr %syscall_name7 to i64, !dbg !116
  %call9 = call i64 @List.push(i64 %rules_syscall_name, i64 %v.i648), !dbg !116
  %profile10 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6411 = ptrtoint ptr %profile10 to i64, !dbg !116
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !116
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !116
  %rules_action = load i64, ptr %field13, align 8, !dbg !116
  %call14 = call i64 @action_to_code(ptr inttoptr (i64 4 to ptr)), !dbg !116
  %call15 = call i64 @List.push(i64 %rules_action, i64 %call14), !dbg !116
  %profile16 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6417 = ptrtoint ptr %profile16 to i64, !dbg !116
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !116
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !116
  %rules_has_arg_filter = load i64, ptr %field19, align 8, !dbg !116
  %call20 = call i64 @List.push(i64 %rules_has_arg_filter, i64 0), !dbg !116
  %profile21 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6422 = ptrtoint ptr %profile21 to i64, !dbg !116
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !116
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !116
  %rules_arg_index = load i64, ptr %field24, align 8, !dbg !116
  %call25 = call i64 @List.push(i64 %rules_arg_index, i64 0), !dbg !116
  %profile26 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6427 = ptrtoint ptr %profile26 to i64, !dbg !116
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !116
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !116
  %rules_arg_value = load i64, ptr %field29, align 8, !dbg !116
  %call30 = call i64 @List.push(i64 %rules_arg_value, i64 0), !dbg !116
  %profile31 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !116
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !116
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 7, !dbg !116
  %rules_arg_op = load i64, ptr %field34, align 8, !dbg !116
  %call35 = call i64 @List.push(i64 %rules_arg_op, i64 0), !dbg !116
  %profile36 = load ptr, ptr %profile, align 8, !dbg !116
  %v.i6437 = ptrtoint ptr %profile36 to i64, !dbg !116
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !116
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 8, !dbg !116
  %rules_errno_value = load i64, ptr %field39, align 8, !dbg !116
  %errno40 = load i64, ptr %errno, align 8, !dbg !116
  %and = and i64 %errno40, 65535, !dbg !116
  %call41 = call i64 @List.push(i64 %rules_errno_value, i64 %and), !dbg !116
  ret void, !dbg !116
}

define void @sandbox_profile_set_strict(ptr %0) !dbg !120 {
entry:
  %profile = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %profile, align 8, !dbg !116
  %profile1 = load ptr, ptr %profile, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !121
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !121
  store i64 1, ptr %field, align 8, !dbg !121
  %profile2 = load ptr, ptr %profile, align 8, !dbg !122
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !122
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !122
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 9, !dbg !122
  store i64 1, ptr %field5, align 8, !dbg !122
  ret void, !dbg !122
}

define i64 @sandbox_profile_is_allowed(ptr %0, i64 %1) !dbg !123 {
entry:
  %profile = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %profile, align 8, !dbg !122
  %syscall_num = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %syscall_num, align 8, !dbg !122
  %profile1 = load ptr, ptr %profile, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !127
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !127
  %call = call i64 @List.len(i64 %rules_syscall_num), !dbg !127
  %n = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %n, align 8, !dbg !127
    #dbg_declare(ptr %n, !125, !DIExpression(), !128)
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
  br label %for.cond, !dbg !129

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !129
  %cmp = icmp slt i64 %i2, %call, !dbg !129
  br i1 %cmp, label %for.body, label %for.end, !dbg !129

for.body:                                         ; preds = %for.cond
  %profile3 = load ptr, ptr %profile, align 8, !dbg !129
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !129
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !129
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !129
  %rules_syscall_num7 = load i64, ptr %field6, align 8, !dbg !129
  %i8 = load i64, ptr %i, align 8, !dbg !129
  %idx = call i64 @List.__index(i64 %rules_syscall_num7, i64 %i8), !dbg !129
  %syscall_num9 = load i64, ptr %syscall_num, align 8, !dbg !129
  %eq = icmp eq i64 %idx, %syscall_num9, !dbg !129
  %eq.i64 = zext i1 %eq to i64, !dbg !129
  %cond = trunc i64 %eq.i64 to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !130
  %i.next = add i64 %i.cur, 1, !dbg !130
  store i64 %i.next, ptr %i, align 8, !dbg !130
  br label %for.cond, !dbg !130

for.end:                                          ; preds = %for.cond
  %profile31 = load ptr, ptr %profile, align 8, !dbg !130
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !130
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !130
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 9, !dbg !130
  %default_action = load i64, ptr %field34, align 8, !dbg !130
  %match.res35 = alloca i64, align 8, !dbg !130
  store i64 0, ptr %match.res35, align 8, !dbg !130
  %tag36 = and i64 %default_action, 255, !dbg !130
  %match.cmp39 = icmp eq i64 %tag36, 0, !dbg !130
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !130

then:                                             ; preds = %for.body
  %profile10 = load ptr, ptr %profile, align 8, !dbg !129
  %v.i6411 = ptrtoint ptr %profile10 to i64, !dbg !129
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !129
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !129
  %rules_has_arg_filter = load i64, ptr %field13, align 8, !dbg !129
  %i14 = load i64, ptr %i, align 8, !dbg !129
  %idx15 = call i64 @List.__index(i64 %rules_has_arg_filter, i64 %i14), !dbg !129
  %ne = icmp ne i64 %idx15, 0, !dbg !129
  %ne.i64 = zext i1 %ne to i64, !dbg !129
  %cond16 = trunc i64 %ne.i64 to i1, !dbg !129
  br i1 %cond16, label %then17, label %else18, !dbg !129

else:                                             ; preds = %for.body
  br label %merge, !dbg !130

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !130
  br label %for.inc, !dbg !130

then17:                                           ; preds = %then
  ret i64 2, !dbg !131

else18:                                           ; preds = %then
  br label %merge19, !dbg !131

merge19:                                          ; preds = %else18
  %profile20 = load ptr, ptr %profile, align 8, !dbg !132
  %v.i6421 = ptrtoint ptr %profile20 to i64, !dbg !132
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !132
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 3, !dbg !132
  %rules_action = load i64, ptr %field23, align 8, !dbg !132
  %i24 = load i64, ptr %i, align 8, !dbg !132
  %idx25 = call i64 @List.__index(i64 %rules_action, i64 %i24), !dbg !132
  %call26 = call i64 @code_to_action(i64 %idx25), !dbg !132
  %act = alloca i64, align 8, !dbg !132
  store i64 %call26, ptr %act, align 8, !dbg !132
    #dbg_declare(ptr %act, !126, !DIExpression(), !133)
  %match.res = alloca i64, align 8, !dbg !132
  store i64 0, ptr %match.res, align 8, !dbg !132
  %tag = and i64 %call26, 255, !dbg !132
  %match.cmp = icmp eq i64 %tag, 0, !dbg !132
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !132

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !130
  br label %merge, !dbg !130

match.arm:                                        ; preds = %merge19
  ret i64 0, !dbg !134

match.next:                                       ; preds = %merge19
  %match.cmp28 = icmp eq i64 %tag, 1, !dbg !134
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !134

match.arm27:                                      ; preds = %match.next
  ret i64 1, !dbg !135

match.next29:                                     ; preds = %match.next
  br label %match.arm30, !dbg !135

match.arm30:                                      ; preds = %match.next29
  ret i64 1, !dbg !130

match.end37:                                      ; No predecessors!
  %match.val42 = load i64, ptr %match.res35, align 8, !dbg !136
  ret i64 %match.val42, !dbg !136

match.arm38:                                      ; preds = %for.end
  ret i64 0, !dbg !137

match.next40:                                     ; preds = %for.end
  br label %match.arm41, !dbg !137

match.arm41:                                      ; preds = %match.next40
  ret i64 1, !dbg !136
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @sandbox_profile_rule_count(ptr %0) !dbg !138 {
entry:
  %profile = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %profile, align 8, !dbg !136
  %profile1 = load ptr, ptr %profile, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !139
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !139
  %call = call i64 @List.len(i64 %rules_syscall_num), !dbg !139
  ret i64 %call, !dbg !139
}

define i64 @sandbox_profile_rule_syscall_num(ptr %0, i64 %1) !dbg !140 {
entry:
  %p = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %p, align 8, !dbg !139
  %i = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %i, align 8, !dbg !139
  %p1 = load ptr, ptr %p, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
  %rules_syscall_num = load i64, ptr %field, align 8, !dbg !141
  %i2 = load i64, ptr %i, align 8, !dbg !141
  %idx = call i64 @List.__index(i64 %rules_syscall_num, i64 %i2), !dbg !141
  ret i64 %idx, !dbg !141
}

define ptr @sandbox_profile_rule_syscall_name(ptr %0, i64 %1) !dbg !142 {
entry:
  %p = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %p, align 8, !dbg !141
  %i = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %i, align 8, !dbg !141
  %p1 = load ptr, ptr %p, align 8, !dbg !143
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !143
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !143
  %rules_syscall_name = load i64, ptr %field, align 8, !dbg !143
  %i2 = load i64, ptr %i, align 8, !dbg !143
  %idx = call i64 @List.__index(i64 %rules_syscall_name, i64 %i2), !dbg !143
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !143
  ret ptr %ret.ptr, !dbg !143
}

define i64 @sandbox_profile_rule_action(ptr %0, i64 %1) !dbg !144 {
entry:
  %p = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %p, align 8, !dbg !143
  %i = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %i, align 8, !dbg !143
  %p1 = load ptr, ptr %p, align 8, !dbg !145
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !145
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !145
  %rules_action = load i64, ptr %field, align 8, !dbg !145
  %i2 = load i64, ptr %i, align 8, !dbg !145
  %idx = call i64 @List.__index(i64 %rules_action, i64 %i2), !dbg !145
  %call = call i64 @code_to_action(i64 %idx), !dbg !145
  ret i64 %call, !dbg !145
}

define i1 @sandbox_profile_rule_has_arg_filter(ptr %0, i64 %1) !dbg !146 {
entry:
  %p = alloca ptr, align 8, !dbg !145
  store ptr %0, ptr %p, align 8, !dbg !145
  %i = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %i, align 8, !dbg !145
  %p1 = load ptr, ptr %p, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !147
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !147
  %rules_has_arg_filter = load i64, ptr %field, align 8, !dbg !147
  %i2 = load i64, ptr %i, align 8, !dbg !147
  %idx = call i64 @List.__index(i64 %rules_has_arg_filter, i64 %i2), !dbg !147
  %ne = icmp ne i64 %idx, 0, !dbg !147
  %ne.i64 = zext i1 %ne to i64, !dbg !147
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !147
  ret i1 %r.i1, !dbg !147
}

define i64 @sandbox_profile_rule_arg_index(ptr %0, i64 %1) !dbg !148 {
entry:
  %p = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %p, align 8, !dbg !147
  %i = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %i, align 8, !dbg !147
  %p1 = load ptr, ptr %p, align 8, !dbg !149
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !149
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !149
  %rules_arg_index = load i64, ptr %field, align 8, !dbg !149
  %i2 = load i64, ptr %i, align 8, !dbg !149
  %idx = call i64 @List.__index(i64 %rules_arg_index, i64 %i2), !dbg !149
  ret i64 %idx, !dbg !149
}

define i64 @sandbox_profile_rule_arg_value(ptr %0, i64 %1) !dbg !150 {
entry:
  %p = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %p, align 8, !dbg !149
  %i = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %i, align 8, !dbg !149
  %p1 = load ptr, ptr %p, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !151
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !151
  %rules_arg_value = load i64, ptr %field, align 8, !dbg !151
  %i2 = load i64, ptr %i, align 8, !dbg !151
  %idx = call i64 @List.__index(i64 %rules_arg_value, i64 %i2), !dbg !151
  ret i64 %idx, !dbg !151
}

define i64 @sandbox_profile_rule_arg_op(ptr %0, i64 %1) !dbg !152 {
entry:
  %p = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %p, align 8, !dbg !151
  %i = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %i, align 8, !dbg !151
  %p1 = load ptr, ptr %p, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !153
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !153
  %rules_arg_op = load i64, ptr %field, align 8, !dbg !153
  %i2 = load i64, ptr %i, align 8, !dbg !153
  %idx = call i64 @List.__index(i64 %rules_arg_op, i64 %i2), !dbg !153
  ret i64 %idx, !dbg !153
}

define i64 @sandbox_profile_rule_errno_value(ptr %0, i64 %1) !dbg !154 {
entry:
  %p = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %p, align 8, !dbg !153
  %i = alloca i64, align 8, !dbg !153
  store i64 %1, ptr %i, align 8, !dbg !153
  %p1 = load ptr, ptr %p, align 8, !dbg !155
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !155
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !155
  %rules_errno_value = load i64, ptr %field, align 8, !dbg !155
  %i2 = load i64, ptr %i, align 8, !dbg !155
  %idx = call i64 @List.__index(i64 %rules_errno_value, i64 %i2), !dbg !155
  ret i64 %idx, !dbg !155
}

define i1 @sandbox_profile_has_arg_filtering(ptr %0) !dbg !156 {
entry:
  %profile = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %profile, align 8, !dbg !155
  %profile1 = load ptr, ptr %profile, align 8, !dbg !159
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !159
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !159
  %rules_has_arg_filter = load i64, ptr %field, align 8, !dbg !159
  %call = call i64 @List.len(i64 %rules_has_arg_filter), !dbg !159
  %n = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %n, align 8, !dbg !159
    #dbg_declare(ptr %n, !158, !DIExpression(), !160)
  %i = alloca i64, align 8, !dbg !161
  store i64 0, ptr %i, align 8, !dbg !161
  br label %for.cond, !dbg !161

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !161
  %cmp = icmp slt i64 %i2, %call, !dbg !161
  br i1 %cmp, label %for.body, label %for.end, !dbg !161

for.body:                                         ; preds = %for.cond
  %profile3 = load ptr, ptr %profile, align 8, !dbg !161
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !161
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !161
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !161
  %rules_has_arg_filter7 = load i64, ptr %field6, align 8, !dbg !161
  %i8 = load i64, ptr %i, align 8, !dbg !161
  %idx = call i64 @List.__index(i64 %rules_has_arg_filter7, i64 %i8), !dbg !161
  %ne = icmp ne i64 %idx, 0, !dbg !161
  %ne.i64 = zext i1 %ne to i64, !dbg !161
  %cond = trunc i64 %ne.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !162
  %i.next = add i64 %i.cur, 1, !dbg !162
  store i64 %i.next, ptr %i, align 8, !dbg !162
  br label %for.cond, !dbg !162

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !163

then:                                             ; preds = %for.body
  ret i1 true, !dbg !162

else:                                             ; preds = %for.body
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  br label %for.inc, !dbg !162
}

define internal ptr @make_violation(i64 %0, ptr %1, i64 %2, i64 %3, ptr %4) !dbg !164 {
entry:
  %kind = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %kind, align 8, !dbg !163
  %message = alloca ptr, align 8, !dbg !163
  store ptr %1, ptr %message, align 8, !dbg !163
  %line = alloca i64, align 8, !dbg !163
  store i64 %2, ptr %line, align 8, !dbg !163
  %col = alloca i64, align 8, !dbg !163
  store i64 %3, ptr %col, align 8, !dbg !163
  %syscall_name = alloca ptr, align 8, !dbg !163
  store ptr %4, ptr %syscall_name, align 8, !dbg !163
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !165
  %kind1 = load i64, ptr %kind, align 8, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !165
  store i64 %kind1, ptr %field, align 8, !dbg !165
  %message2 = load ptr, ptr %message, align 8, !dbg !165
  %v.i64 = ptrtoint ptr %message2 to i64, !dbg !165
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !165
  store i64 %v.i64, ptr %field3, align 8, !dbg !165
  %line4 = load i64, ptr %line, align 8, !dbg !165
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !165
  store i64 %line4, ptr %field5, align 8, !dbg !165
  %col6 = load i64, ptr %col, align 8, !dbg !165
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !165
  store i64 %col6, ptr %field7, align 8, !dbg !165
  %syscall_name8 = load ptr, ptr %syscall_name, align 8, !dbg !165
  %v.i649 = ptrtoint ptr %syscall_name8 to i64, !dbg !165
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !165
  store i64 %v.i649, ptr %field10, align 8, !dbg !165
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !165
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !165
  ret ptr %ret.ptr, !dbg !165
}

define ptr @seccomp_checker_new(i64 %0) !dbg !166 {
entry:
  %platform = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %platform, align 8, !dbg !165
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !167
  %call = call i64 @List.new(), !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !167
  store i64 %call, ptr %field, align 8, !dbg !167
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !167
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !167
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !167
  store i64 0, ptr %field2, align 8, !dbg !167
  %call3 = call i64 @List.new(), !dbg !167
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !167
  store i64 %call3, ptr %field4, align 8, !dbg !167
  %platform5 = load i64, ptr %platform, align 8, !dbg !167
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !167
  store i64 %platform5, ptr %field6, align 8, !dbg !167
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !167
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !167
  ret ptr %ret.ptr, !dbg !167
}

define void @seccomp_checker_register_profile(ptr %0, ptr %1) !dbg !168 {
entry:
  %checker = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %checker, align 8, !dbg !167
  %profile = alloca ptr, align 8, !dbg !167
  store ptr %1, ptr %profile, align 8, !dbg !167
  %checker1 = load ptr, ptr %checker, align 8, !dbg !167
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !167
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !167
  %profiles = load i64, ptr %field, align 8, !dbg !167
  %profile2 = load ptr, ptr %profile, align 8, !dbg !167
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !167
  %call = call i64 @List.push(i64 %profiles, i64 %v.i643), !dbg !167
  ret void, !dbg !167
}

define void @seccomp_checker_activate_profile(ptr %0, ptr %1) !dbg !169 {
entry:
  %checker = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %checker, align 8, !dbg !167
  %name = alloca ptr, align 8, !dbg !167
  store ptr %1, ptr %name, align 8, !dbg !167
  %checker1 = load ptr, ptr %checker, align 8, !dbg !170
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !170
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !170
  %profiles = load i64, ptr %field, align 8, !dbg !170
  %call = call i64 @List.len(i64 %profiles), !dbg !170
  %i = alloca i64, align 8, !dbg !170
  store i64 0, ptr %i, align 8, !dbg !170
  br label %for.cond, !dbg !170

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !170
  %cmp = icmp slt i64 %i2, %call, !dbg !170
  br i1 %cmp, label %for.body, label %for.end, !dbg !170

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !170
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !170
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !170
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !170
  %profiles7 = load i64, ptr %field6, align 8, !dbg !170
  %i8 = load i64, ptr %i, align 8, !dbg !170
  %idx = call i64 @List.__index(i64 %profiles7, i64 %i8), !dbg !170
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !170
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !170
  %name11 = load i64, ptr %field10, align 8, !dbg !170
  %name12 = load ptr, ptr %name, align 8, !dbg !170
  %v.i6413 = ptrtoint ptr %name12 to i64, !dbg !170
  %streq = call i64 @str_eq(i64 %name11, i64 %v.i6413), !dbg !170
  %cond = trunc i64 %streq to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !171
  %i.next = add i64 %i.cur, 1, !dbg !171
  store i64 %i.next, ptr %i, align 8, !dbg !171
  br label %for.cond, !dbg !171

for.end:                                          ; preds = %for.cond
  %checker24 = load ptr, ptr %checker, align 8, !dbg !171
  %v.i6425 = ptrtoint ptr %checker24 to i64, !dbg !171
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !171
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !171
  %violations = load i64, ptr %field27, align 8, !dbg !171
  %name28 = load ptr, ptr %name, align 8, !dbg !171
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %name28), !dbg !171
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !171
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !171
  %call29 = call ptr @make_violation(ptr inttoptr (i64 1 to ptr), ptr %a.ptr, i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !171
  %r.nat = ptrtoint ptr %call29 to i64, !dbg !171
  %call30 = call i64 @List.push(i64 %violations, i64 %r.nat), !dbg !171
  ret void, !dbg !171

then:                                             ; preds = %for.body
  %name14 = load ptr, ptr %name, align 8, !dbg !172
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !172
  %checker16 = load ptr, ptr %checker, align 8, !dbg !172
  %v.i6417 = ptrtoint ptr %checker16 to i64, !dbg !172
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !172
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !172
  store i64 %v.i6415, ptr %field19, align 8, !dbg !172
  %checker20 = load ptr, ptr %checker, align 8, !dbg !173
  %v.i6421 = ptrtoint ptr %checker20 to i64, !dbg !173
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !173
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !173
  store i64 1, ptr %field23, align 8, !dbg !173
  ret void, !dbg !171

else:                                             ; preds = %for.body
  br label %merge, !dbg !171

merge:                                            ; preds = %else
  br label %for.inc, !dbg !171
}

declare ptr @__vela_string_concat(ptr, ptr)

define void @seccomp_checker_deactivate(ptr %0) !dbg !174 {
entry:
  %checker = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %checker, align 8, !dbg !171
  %checker1 = load ptr, ptr %checker, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !175
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !175
  %checker2 = load ptr, ptr %checker, align 8, !dbg !176
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !176
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !176
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !176
  store i64 0, ptr %field5, align 8, !dbg !176
  ret void, !dbg !176
}

define internal i64 @find_active_profile(ptr %0) !dbg !177 {
entry:
  %checker = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %checker, align 8, !dbg !176
  %checker1 = load ptr, ptr %checker, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !176
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !176
  %has_active = load i64, ptr %field, align 8, !dbg !176
  %not.cmp = icmp eq i64 %has_active, 0, !dbg !176
  %not = zext i1 %not.cmp to i64, !dbg !176
  %cond = trunc i64 %not to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  ret i64 9999, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else
  %checker2 = load ptr, ptr %checker, align 8, !dbg !179
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !179
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !179
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !179
  %profiles = load i64, ptr %field5, align 8, !dbg !179
  %call = call i64 @List.len(i64 %profiles), !dbg !179
  %i = alloca i64, align 8, !dbg !179
  store i64 0, ptr %i, align 8, !dbg !179
  br label %for.cond, !dbg !179

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !179
  %cmp = icmp slt i64 %i6, %call, !dbg !179
  br i1 %cmp, label %for.body, label %for.end, !dbg !179

for.body:                                         ; preds = %for.cond
  %checker7 = load ptr, ptr %checker, align 8, !dbg !179
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !179
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !179
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !179
  %profiles11 = load i64, ptr %field10, align 8, !dbg !179
  %i12 = load i64, ptr %i, align 8, !dbg !179
  %idx = call i64 @List.__index(i64 %profiles11, i64 %i12), !dbg !179
  %s.ptr13 = inttoptr i64 %idx to ptr, !dbg !179
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !179
  %name = load i64, ptr %field14, align 8, !dbg !179
  %checker15 = load ptr, ptr %checker, align 8, !dbg !179
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !179
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !179
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !179
  %active_profile = load i64, ptr %field18, align 8, !dbg !179
  %streq = call i64 @str_eq(i64 %name, i64 %active_profile), !dbg !179
  %cond19 = trunc i64 %streq to i1, !dbg !179
  br i1 %cond19, label %then20, label %else21, !dbg !179

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %i, align 8, !dbg !180
  %i.next = add i64 %i.cur, 1, !dbg !180
  store i64 %i.next, ptr %i, align 8, !dbg !180
  br label %for.cond, !dbg !180

for.end:                                          ; preds = %for.cond
  ret i64 9999, !dbg !181

then20:                                           ; preds = %for.body
  %i23 = load i64, ptr %i, align 8, !dbg !180
  ret i64 %i23, !dbg !180

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !180

merge22:                                          ; preds = %else21
  br label %for.inc, !dbg !180
}

define void @seccomp_checker_check_syscall(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) !dbg !182 {
entry:
  %checker = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %checker, align 8, !dbg !181
  %syscall_name = alloca ptr, align 8, !dbg !181
  store ptr %1, ptr %syscall_name, align 8, !dbg !181
  %syscall_num = alloca i64, align 8, !dbg !181
  store i64 %2, ptr %syscall_num, align 8, !dbg !181
  %line = alloca i64, align 8, !dbg !181
  store i64 %3, ptr %line, align 8, !dbg !181
  %col = alloca i64, align 8, !dbg !181
  store i64 %4, ptr %col, align 8, !dbg !181
  %checker1 = load ptr, ptr %checker, align 8, !dbg !181
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !181
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !181
  %has_active = load i64, ptr %field, align 8, !dbg !181
  %not.cmp = icmp eq i64 %has_active, 0, !dbg !181
  %not = zext i1 %not.cmp to i64, !dbg !181
  %cond = trunc i64 %not to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !181
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !181
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !181
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !181
  %violations = load i64, ptr %field5, align 8, !dbg !181
  %syscall_name6 = load ptr, ptr %syscall_name, align 8, !dbg !181
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %syscall_name6), !dbg !181
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !181
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !181
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !181
  %line9 = load i64, ptr %line, align 8, !dbg !181
  %col10 = load i64, ptr %col, align 8, !dbg !181
  %syscall_name11 = load ptr, ptr %syscall_name, align 8, !dbg !181
  %v.i6412 = ptrtoint ptr %syscall_name11 to i64, !dbg !181
  %a.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !181
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !181
  %call = call ptr @make_violation(ptr inttoptr (i64 1 to ptr), ptr %a.ptr, i64 %line9, i64 %col10, ptr %a.ptr13), !dbg !181
  %r.nat = ptrtoint ptr %call to i64, !dbg !181
  %call14 = call i64 @List.push(i64 %violations, i64 %r.nat), !dbg !181
  ret void, !dbg !188

else:                                             ; preds = %entry
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %checker15 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !189
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !189
  %call18 = call i64 @find_active_profile(ptr %a.ptr17), !dbg !189
  %idx = alloca i64, align 8, !dbg !189
  store i64 %call18, ptr %idx, align 8, !dbg !189
    #dbg_declare(ptr %idx, !184, !DIExpression(), !190)
  %eq = icmp eq i64 %call18, 9999, !dbg !189
  %eq.i64 = zext i1 %eq to i64, !dbg !189
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !189
  br i1 %cond19, label %then20, label %else21, !dbg !189

then20:                                           ; preds = %merge
  %checker23 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i6424 = ptrtoint ptr %checker23 to i64, !dbg !189
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !189
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !189
  %violations27 = load i64, ptr %field26, align 8, !dbg !189
  %line28 = load i64, ptr %line, align 8, !dbg !189
  %col29 = load i64, ptr %col, align 8, !dbg !189
  %syscall_name30 = load ptr, ptr %syscall_name, align 8, !dbg !189
  %v.i6431 = ptrtoint ptr %syscall_name30 to i64, !dbg !189
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !189
  %call33 = call ptr @make_violation(ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), i64 %line28, i64 %col29, ptr %a.ptr32), !dbg !189
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !189
  %call35 = call i64 @List.push(i64 %violations27, i64 %r.nat34), !dbg !189
  ret void, !dbg !191

else21:                                           ; preds = %merge
  br label %merge22, !dbg !191

merge22:                                          ; preds = %else21
  %checker36 = load ptr, ptr %checker, align 8, !dbg !192
  %v.i6437 = ptrtoint ptr %checker36 to i64, !dbg !192
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !192
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !192
  %profiles = load i64, ptr %field39, align 8, !dbg !192
  %idx40 = call i64 @List.__index(i64 %profiles, i64 %call18), !dbg !192
  %profile = alloca i64, align 8, !dbg !192
  store i64 %idx40, ptr %profile, align 8, !dbg !192
    #dbg_declare(ptr %profile, !185, !DIExpression(), !193)
  %syscall_num41 = load i64, ptr %syscall_num, align 8, !dbg !194
  %a.ptr42 = inttoptr i64 %idx40 to ptr, !dbg !194
  %call43 = call i64 @sandbox_profile_is_allowed(ptr %a.ptr42, i64 %syscall_num41), !dbg !194
  %result = alloca i64, align 8, !dbg !194
  store i64 %call43, ptr %result, align 8, !dbg !194
    #dbg_declare(ptr %result, !186, !DIExpression(), !195)
  %match.res = alloca i64, align 8, !dbg !194
  store i64 0, ptr %match.res, align 8, !dbg !194
  %tag = and i64 %call43, 255, !dbg !194
  %match.cmp = icmp eq i64 %tag, 1, !dbg !194
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !194

match.end:                                        ; preds = %match.arm82, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !196
  ret void, !dbg !196

match.arm:                                        ; preds = %merge22
  %s.ptr44 = inttoptr i64 %idx40 to ptr, !dbg !196
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 9, !dbg !196
  %default_action = load i64, ptr %field45, align 8, !dbg !196
  %a.ptr46 = inttoptr i64 %default_action to ptr, !dbg !196
  %call47 = call ptr @syscall_action_name(ptr %a.ptr46), !dbg !196
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !196
  %action_name = alloca i64, align 8, !dbg !196
  store i64 %r.nat48, ptr %action_name, align 8, !dbg !196
    #dbg_declare(ptr %action_name, !187, !DIExpression(), !197)
  %checker49 = load ptr, ptr %checker, align 8, !dbg !196
  %v.i6450 = ptrtoint ptr %checker49 to i64, !dbg !196
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !196
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !196
  %violations53 = load i64, ptr %field52, align 8, !dbg !196
  %syscall_name54 = load ptr, ptr %syscall_name, align 8, !dbg !196
  %concat55 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %syscall_name54), !dbg !196
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !196
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !196
  %syscall_num59 = load i64, ptr %syscall_num, align 8, !dbg !196
  %istr = call ptr @__vela_i64_to_string(i64 %syscall_num59), !dbg !196
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !196
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 %istr.i64), !dbg !196
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !196
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !196
  %field64 = call i64 @SandboxProfile.__field_get_name(i64 %idx40), !dbg !196
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 %field64), !dbg !196
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !196
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !196
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 %r.nat48), !dbg !196
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !196
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !196
  %line73 = load i64, ptr %line, align 8, !dbg !196
  %col74 = load i64, ptr %col, align 8, !dbg !196
  %syscall_name75 = load ptr, ptr %syscall_name, align 8, !dbg !196
  %v.i6476 = ptrtoint ptr %syscall_name75 to i64, !dbg !196
  %a.ptr77 = inttoptr i64 %concat.i6472 to ptr, !dbg !196
  %a.ptr78 = inttoptr i64 %v.i6476 to ptr, !dbg !196
  %call79 = call ptr @make_violation(ptr null, ptr %a.ptr77, i64 %line73, i64 %col74, ptr %a.ptr78), !dbg !196
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !196
  %call81 = call i64 @List.push(i64 %violations53, i64 %r.nat80), !dbg !196
  store i64 %call81, ptr %match.res, align 8, !dbg !196
  br label %match.end, !dbg !196

match.next:                                       ; preds = %merge22
  br label %match.arm82, !dbg !196

match.arm82:                                      ; preds = %match.next
  br label %match.end, !dbg !196
}

declare ptr @__vela_i64_to_string(i64)

define void @seccomp_checker_validate(ptr %0) !dbg !198 {
entry:
  %checker = alloca ptr, align 8, !dbg !196
  store ptr %0, ptr %checker, align 8, !dbg !196
  %checker1 = load ptr, ptr %checker, align 8, !dbg !206
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !206
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !206
  %profiles = load i64, ptr %field, align 8, !dbg !206
  %call = call i64 @List.len(i64 %profiles), !dbg !206
  %i = alloca i64, align 8, !dbg !206
  store i64 0, ptr %i, align 8, !dbg !206
  br label %for.cond, !dbg !206

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !206
  %cmp = icmp slt i64 %i2, %call, !dbg !206
  br i1 %cmp, label %for.body, label %for.end, !dbg !206

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !207
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !207
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !207
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !207
  %profiles7 = load i64, ptr %field6, align 8, !dbg !207
  %call8 = call i64 @List.len(i64 %profiles7), !dbg !207
  %j = alloca i64, align 8, !dbg !207
  store i64 0, ptr %j, align 8, !dbg !207
  br label %for.cond9, !dbg !207

for.inc:                                          ; preds = %for.end12
  %i.cur56 = load i64, ptr %i, align 8, !dbg !208
  %i.next57 = add i64 %i.cur56, 1, !dbg !208
  store i64 %i.next57, ptr %i, align 8, !dbg !208
  br label %for.cond, !dbg !208

for.end:                                          ; preds = %for.cond
  %checker58 = load ptr, ptr %checker, align 8, !dbg !209
  %v.i6459 = ptrtoint ptr %checker58 to i64, !dbg !209
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !209
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !209
  %profiles62 = load i64, ptr %field61, align 8, !dbg !209
  %call63 = call i64 @List.len(i64 %profiles62), !dbg !209
  %pi = alloca i64, align 8, !dbg !209
  store i64 0, ptr %pi, align 8, !dbg !209
  br label %for.cond64, !dbg !209

for.cond9:                                        ; preds = %for.inc11, %for.body
  %i13 = load i64, ptr %j, align 8, !dbg !207
  %cmp14 = icmp slt i64 %i13, %call8, !dbg !207
  br i1 %cmp14, label %for.body10, label %for.end12, !dbg !207

for.body10:                                       ; preds = %for.cond9
  %j15 = load i64, ptr %j, align 8, !dbg !207
  %i16 = load i64, ptr %i, align 8, !dbg !207
  %gt = icmp sgt i64 %j15, %i16, !dbg !207
  %gt.i64 = zext i1 %gt to i64, !dbg !207
  %cond = trunc i64 %gt.i64 to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

for.inc11:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !208
  %i.next = add i64 %i.cur, 1, !dbg !208
  store i64 %i.next, ptr %j, align 8, !dbg !208
  br label %for.cond9, !dbg !208

for.end12:                                        ; preds = %for.cond9
  br label %for.inc, !dbg !208

then:                                             ; preds = %for.body10
  %checker17 = load ptr, ptr %checker, align 8, !dbg !207
  %v.i6418 = ptrtoint ptr %checker17 to i64, !dbg !207
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !207
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !207
  %profiles21 = load i64, ptr %field20, align 8, !dbg !207
  %i22 = load i64, ptr %i, align 8, !dbg !207
  %idx = call i64 @List.__index(i64 %profiles21, i64 %i22), !dbg !207
  %s.ptr23 = inttoptr i64 %idx to ptr, !dbg !207
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !207
  %name = load i64, ptr %field24, align 8, !dbg !207
  %checker25 = load ptr, ptr %checker, align 8, !dbg !207
  %v.i6426 = ptrtoint ptr %checker25 to i64, !dbg !207
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !207
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !207
  %profiles29 = load i64, ptr %field28, align 8, !dbg !207
  %j30 = load i64, ptr %j, align 8, !dbg !207
  %idx31 = call i64 @List.__index(i64 %profiles29, i64 %j30), !dbg !207
  %s.ptr32 = inttoptr i64 %idx31 to ptr, !dbg !207
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !207
  %name34 = load i64, ptr %field33, align 8, !dbg !207
  %streq = call i64 @str_eq(i64 %name, i64 %name34), !dbg !207
  %cond35 = trunc i64 %streq to i1, !dbg !207
  br i1 %cond35, label %then36, label %else37, !dbg !207

else:                                             ; preds = %for.body10
  br label %merge, !dbg !208

merge:                                            ; preds = %else, %merge38
  %ifval55 = phi i64 [ %ifval, %merge38 ], [ 0, %else ], !dbg !208
  br label %for.inc11, !dbg !208

then36:                                           ; preds = %then
  %checker39 = load ptr, ptr %checker, align 8, !dbg !208
  %v.i6440 = ptrtoint ptr %checker39 to i64, !dbg !208
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !208
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !208
  %profiles43 = load i64, ptr %field42, align 8, !dbg !208
  %i44 = load i64, ptr %i, align 8, !dbg !208
  %idx45 = call i64 @List.__index(i64 %profiles43, i64 %i44), !dbg !208
  %s.ptr46 = inttoptr i64 %idx45 to ptr, !dbg !208
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !208
  %name48 = load i64, ptr %field47, align 8, !dbg !208
  %pname = alloca i64, align 8, !dbg !208
  store i64 %name48, ptr %pname, align 8, !dbg !208
    #dbg_declare(ptr %pname, !200, !DIExpression(), !210)
  %checker49 = load ptr, ptr %checker, align 8, !dbg !208
  %v.i6450 = ptrtoint ptr %checker49 to i64, !dbg !208
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !208
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !208
  %violations = load i64, ptr %field52, align 8, !dbg !208
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %name48), !dbg !208
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !208
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !208
  %call53 = call ptr @make_violation(ptr inttoptr (i64 2 to ptr), ptr %a.ptr, i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !208
  %r.nat = ptrtoint ptr %call53 to i64, !dbg !208
  %call54 = call i64 @List.push(i64 %violations, i64 %r.nat), !dbg !208
  br label %merge38, !dbg !208

else37:                                           ; preds = %then
  br label %merge38, !dbg !208

merge38:                                          ; preds = %else37, %then36
  %ifval = phi i64 [ %call54, %then36 ], [ 0, %else37 ], !dbg !208
  br label %merge, !dbg !208

for.cond64:                                       ; preds = %for.inc66, %for.end
  %i68 = load i64, ptr %pi, align 8, !dbg !209
  %cmp69 = icmp slt i64 %i68, %call63, !dbg !209
  br i1 %cmp69, label %for.body65, label %for.end67, !dbg !209

for.body65:                                       ; preds = %for.cond64
  %checker70 = load ptr, ptr %checker, align 8, !dbg !211
  %v.i6471 = ptrtoint ptr %checker70 to i64, !dbg !211
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !211
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !211
  %profiles74 = load i64, ptr %field73, align 8, !dbg !211
  %pi75 = load i64, ptr %pi, align 8, !dbg !211
  %idx76 = call i64 @List.__index(i64 %profiles74, i64 %pi75), !dbg !211
  %prof = alloca i64, align 8, !dbg !211
  store i64 %idx76, ptr %prof, align 8, !dbg !211
    #dbg_declare(ptr %prof, !201, !DIExpression(), !212)
  %a.ptr77 = inttoptr i64 %idx76 to ptr, !dbg !213
  %call78 = call i64 @sandbox_profile_rule_count(ptr %a.ptr77), !dbg !213
  %rn = alloca i64, align 8, !dbg !213
  store i64 %call78, ptr %rn, align 8, !dbg !213
    #dbg_declare(ptr %rn, !202, !DIExpression(), !214)
  %ri = alloca i64, align 8, !dbg !215
  store i64 0, ptr %ri, align 8, !dbg !215
  br label %for.cond79, !dbg !215

for.inc66:                                        ; preds = %for.end82
  %i.cur181 = load i64, ptr %pi, align 8, !dbg !216
  %i.next182 = add i64 %i.cur181, 1, !dbg !216
  store i64 %i.next182, ptr %pi, align 8, !dbg !216
  br label %for.cond64, !dbg !216

for.end67:                                        ; preds = %for.cond64
  %checker183 = load ptr, ptr %checker, align 8, !dbg !216
  %v.i64184 = ptrtoint ptr %checker183 to i64, !dbg !216
  %s.ptr185 = inttoptr i64 %v.i64184 to ptr, !dbg !216
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 4, !dbg !216
  %platform = load i64, ptr %field186, align 8, !dbg !216
  %match.res = alloca i64, align 8, !dbg !216
  store i64 0, ptr %match.res, align 8, !dbg !216
  %tag = and i64 %platform, 255, !dbg !216
  %match.cmp = icmp eq i64 %tag, 0, !dbg !216
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !216

for.cond79:                                       ; preds = %for.inc81, %for.body65
  %i83 = load i64, ptr %ri, align 8, !dbg !215
  %cmp84 = icmp slt i64 %i83, %call78, !dbg !215
  br i1 %cmp84, label %for.body80, label %for.end82, !dbg !215

for.body80:                                       ; preds = %for.cond79
  %rj = alloca i64, align 8, !dbg !217
  store i64 0, ptr %rj, align 8, !dbg !217
  br label %for.cond85, !dbg !217

for.inc81:                                        ; preds = %for.end88
  %i.cur179 = load i64, ptr %ri, align 8, !dbg !216
  %i.next180 = add i64 %i.cur179, 1, !dbg !216
  store i64 %i.next180, ptr %ri, align 8, !dbg !216
  br label %for.cond79, !dbg !216

for.end82:                                        ; preds = %for.cond79
  br label %for.inc66, !dbg !216

for.cond85:                                       ; preds = %for.inc87, %for.body80
  %i89 = load i64, ptr %rj, align 8, !dbg !217
  %cmp90 = icmp slt i64 %i89, %call78, !dbg !217
  br i1 %cmp90, label %for.body86, label %for.end88, !dbg !217

for.body86:                                       ; preds = %for.cond85
  %rj91 = load i64, ptr %rj, align 8, !dbg !217
  %ri92 = load i64, ptr %ri, align 8, !dbg !217
  %gt93 = icmp sgt i64 %rj91, %ri92, !dbg !217
  %gt.i6494 = zext i1 %gt93 to i64, !dbg !217
  %cond95 = trunc i64 %gt.i6494 to i1, !dbg !217
  br i1 %cond95, label %then96, label %else97, !dbg !217

for.inc87:                                        ; preds = %merge98
  %i.cur177 = load i64, ptr %rj, align 8, !dbg !216
  %i.next178 = add i64 %i.cur177, 1, !dbg !216
  store i64 %i.next178, ptr %rj, align 8, !dbg !216
  br label %for.cond85, !dbg !216

for.end88:                                        ; preds = %for.cond85
  br label %for.inc81, !dbg !216

then96:                                           ; preds = %for.body86
  %ri99 = load i64, ptr %ri, align 8, !dbg !217
  %a.ptr100 = inttoptr i64 %idx76 to ptr, !dbg !217
  %call101 = call i64 @sandbox_profile_rule_syscall_num(ptr %a.ptr100, i64 %ri99), !dbg !217
  %rj102 = load i64, ptr %rj, align 8, !dbg !217
  %a.ptr103 = inttoptr i64 %idx76 to ptr, !dbg !217
  %call104 = call i64 @sandbox_profile_rule_syscall_num(ptr %a.ptr103, i64 %rj102), !dbg !217
  %eq = icmp eq i64 %call101, %call104, !dbg !217
  %eq.i64 = zext i1 %eq to i64, !dbg !217
  %cond105 = trunc i64 %eq.i64 to i1, !dbg !217
  br i1 %cond105, label %then106, label %else107, !dbg !217

else97:                                           ; preds = %for.body86
  br label %merge98, !dbg !216

merge98:                                          ; preds = %else97, %merge108
  %ifval176 = phi i64 [ %ifval175, %merge108 ], [ 0, %else97 ], !dbg !216
  br label %for.inc87, !dbg !216

then106:                                          ; preds = %then96
  %ri109 = load i64, ptr %ri, align 8, !dbg !217
  %a.ptr110 = inttoptr i64 %idx76 to ptr, !dbg !217
  %call111 = call i1 @sandbox_profile_rule_has_arg_filter(ptr %a.ptr110, i64 %ri109), !dbg !217
  %p.nat = zext i1 %call111 to i64, !dbg !217
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !217
  %not = zext i1 %not.cmp to i64, !dbg !217
  %cond112 = trunc i64 %not to i1, !dbg !217
  br i1 %cond112, label %then113, label %else114, !dbg !217

else107:                                          ; preds = %then96
  br label %merge108, !dbg !216

merge108:                                         ; preds = %else107, %merge115
  %ifval175 = phi i64 [ %ifval174, %merge115 ], [ 0, %else107 ], !dbg !216
  br label %merge98, !dbg !216

then113:                                          ; preds = %then106
  %rj116 = load i64, ptr %rj, align 8, !dbg !217
  %a.ptr117 = inttoptr i64 %idx76 to ptr, !dbg !217
  %call118 = call i1 @sandbox_profile_rule_has_arg_filter(ptr %a.ptr117, i64 %rj116), !dbg !217
  %p.nat119 = zext i1 %call118 to i64, !dbg !217
  %not.cmp120 = icmp eq i64 %p.nat119, 0, !dbg !217
  %not121 = zext i1 %not.cmp120 to i64, !dbg !217
  %cond122 = trunc i64 %not121 to i1, !dbg !217
  br i1 %cond122, label %then123, label %else124, !dbg !217

else114:                                          ; preds = %then106
  br label %merge115, !dbg !216

merge115:                                         ; preds = %else114, %merge125
  %ifval174 = phi i64 [ %ifval173, %merge125 ], [ 0, %else114 ], !dbg !216
  br label %merge108, !dbg !216

then123:                                          ; preds = %then113
  %ri126 = load i64, ptr %ri, align 8, !dbg !218
  %a.ptr127 = inttoptr i64 %idx76 to ptr, !dbg !218
  %call128 = call i64 @sandbox_profile_rule_action(ptr %a.ptr127, i64 %ri126), !dbg !218
  %a.ptr129 = inttoptr i64 %call128 to ptr, !dbg !218
  %call130 = call ptr @syscall_action_name(ptr %a.ptr129), !dbg !218
  %r.nat131 = ptrtoint ptr %call130 to i64, !dbg !218
  %a_act = alloca i64, align 8, !dbg !218
  store i64 %r.nat131, ptr %a_act, align 8, !dbg !218
    #dbg_declare(ptr %a_act, !203, !DIExpression(), !219)
  %rj132 = load i64, ptr %rj, align 8, !dbg !220
  %a.ptr133 = inttoptr i64 %idx76 to ptr, !dbg !220
  %call134 = call i64 @sandbox_profile_rule_action(ptr %a.ptr133, i64 %rj132), !dbg !220
  %a.ptr135 = inttoptr i64 %call134 to ptr, !dbg !220
  %call136 = call ptr @syscall_action_name(ptr %a.ptr135), !dbg !220
  %r.nat137 = ptrtoint ptr %call136 to i64, !dbg !220
  %b_act = alloca i64, align 8, !dbg !220
  store i64 %r.nat137, ptr %b_act, align 8, !dbg !220
    #dbg_declare(ptr %b_act, !204, !DIExpression(), !221)
  %streq138 = call i64 @str_eq(i64 %r.nat131, i64 %r.nat137), !dbg !220
  %strne.cmp = icmp eq i64 %streq138, 0, !dbg !220
  %strne = zext i1 %strne.cmp to i64, !dbg !220
  %cond139 = trunc i64 %strne to i1, !dbg !220
  br i1 %cond139, label %then140, label %else141, !dbg !220

else124:                                          ; preds = %then113
  br label %merge125, !dbg !216

merge125:                                         ; preds = %else124, %merge142
  %ifval173 = phi i64 [ %ifval172, %merge142 ], [ 0, %else124 ], !dbg !216
  br label %merge115, !dbg !216

then140:                                          ; preds = %then123
  %ri143 = load i64, ptr %ri, align 8, !dbg !216
  %a.ptr144 = inttoptr i64 %idx76 to ptr, !dbg !216
  %call145 = call ptr @sandbox_profile_rule_syscall_name(ptr %a.ptr144, i64 %ri143), !dbg !216
  %r.nat146 = ptrtoint ptr %call145 to i64, !dbg !216
  %sname = alloca i64, align 8, !dbg !216
  store i64 %r.nat146, ptr %sname, align 8, !dbg !216
    #dbg_declare(ptr %sname, !205, !DIExpression(), !222)
  %checker147 = load ptr, ptr %checker, align 8, !dbg !216
  %v.i64148 = ptrtoint ptr %checker147 to i64, !dbg !216
  %s.ptr149 = inttoptr i64 %v.i64148 to ptr, !dbg !216
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 3, !dbg !216
  %violations151 = load i64, ptr %field150, align 8, !dbg !216
  %concat152 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %r.nat146), !dbg !216
  %concat.i64153 = ptrtoint ptr %concat152 to i64, !dbg !216
  %concat154 = call ptr @__vela_string_concat(i64 %concat.i64153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !216
  %concat.i64155 = ptrtoint ptr %concat154 to i64, !dbg !216
  %field156 = call i64 @SandboxProfile.__field_get_name(i64 %idx76), !dbg !216
  %concat157 = call ptr @__vela_string_concat(i64 %concat.i64155, i64 %field156), !dbg !216
  %concat.i64158 = ptrtoint ptr %concat157 to i64, !dbg !216
  %concat159 = call ptr @__vela_string_concat(i64 %concat.i64158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !216
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !216
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64160, i64 %r.nat131), !dbg !216
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !216
  %concat163 = call ptr @__vela_string_concat(i64 %concat.i64162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !216
  %concat.i64164 = ptrtoint ptr %concat163 to i64, !dbg !216
  %concat165 = call ptr @__vela_string_concat(i64 %concat.i64164, i64 %r.nat137), !dbg !216
  %concat.i64166 = ptrtoint ptr %concat165 to i64, !dbg !216
  %a.ptr167 = inttoptr i64 %concat.i64166 to ptr, !dbg !216
  %a.ptr168 = inttoptr i64 %r.nat146 to ptr, !dbg !216
  %call169 = call ptr @make_violation(ptr inttoptr (i64 2 to ptr), ptr %a.ptr167, i64 0, i64 0, ptr %a.ptr168), !dbg !216
  %r.nat170 = ptrtoint ptr %call169 to i64, !dbg !216
  %call171 = call i64 @List.push(i64 %violations151, i64 %r.nat170), !dbg !216
  br label %merge142, !dbg !216

else141:                                          ; preds = %then123
  br label %merge142, !dbg !216

merge142:                                         ; preds = %else141, %then140
  %ifval172 = phi i64 [ %call171, %then140 ], [ 0, %else141 ], !dbg !216
  br label %merge125, !dbg !216

match.end:                                        ; preds = %match.arm201, %match.next192, %match.arm190, %match.arm187, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !216
  ret void, !dbg !216

match.arm:                                        ; preds = %for.end67
  br label %match.end, !dbg !216

match.next:                                       ; preds = %for.end67
  %match.cmp188 = icmp eq i64 %tag, 1, !dbg !216
  br i1 %match.cmp188, label %match.arm187, label %match.next189, !dbg !216

match.arm187:                                     ; preds = %match.next
  br label %match.end, !dbg !216

match.next189:                                    ; preds = %match.next
  %match.cmp191 = icmp eq i64 %tag, 2, !dbg !216
  br i1 %match.cmp191, label %match.arm190, label %match.next192, !dbg !216

match.arm190:                                     ; preds = %match.next189
  %checker193 = load ptr, ptr %checker, align 8, !dbg !216
  %v.i64194 = ptrtoint ptr %checker193 to i64, !dbg !216
  %s.ptr195 = inttoptr i64 %v.i64194 to ptr, !dbg !216
  %field196 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr195, i32 0, i32 3, !dbg !216
  %violations197 = load i64, ptr %field196, align 8, !dbg !216
  %call198 = call ptr @make_violation(ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !216
  %r.nat199 = ptrtoint ptr %call198 to i64, !dbg !216
  %call200 = call i64 @List.push(i64 %violations197, i64 %r.nat199), !dbg !216
  store i64 %call200, ptr %match.res, align 8, !dbg !216
  br label %match.end, !dbg !216

match.next192:                                    ; preds = %match.next189
  %match.cmp202 = icmp eq i64 %tag, 3, !dbg !216
  br i1 %match.cmp202, label %match.arm201, label %match.end, !dbg !216

match.arm201:                                     ; preds = %match.next192
  %checker203 = load ptr, ptr %checker, align 8, !dbg !216
  %v.i64204 = ptrtoint ptr %checker203 to i64, !dbg !216
  %s.ptr205 = inttoptr i64 %v.i64204 to ptr, !dbg !216
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 3, !dbg !216
  %violations207 = load i64, ptr %field206, align 8, !dbg !216
  %call208 = call ptr @make_violation(ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [66 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !216
  %r.nat209 = ptrtoint ptr %call208 to i64, !dbg !216
  %call210 = call i64 @List.push(i64 %violations207, i64 %r.nat209), !dbg !216
  store i64 %call210, ptr %match.res, align 8, !dbg !216
  br label %match.end, !dbg !216
}

define ptr @seccomp_checker_get_filter(ptr %0, ptr %1) !dbg !223 {
entry:
  %checker = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %checker, align 8, !dbg !216
  %profile_name = alloca ptr, align 8, !dbg !216
  store ptr %1, ptr %profile_name, align 8, !dbg !216
  %checker1 = load ptr, ptr %checker, align 8, !dbg !227
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !227
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !227
  %profiles = load i64, ptr %field, align 8, !dbg !227
  %call = call i64 @List.len(i64 %profiles), !dbg !227
  %i = alloca i64, align 8, !dbg !227
  store i64 0, ptr %i, align 8, !dbg !227
  br label %for.cond, !dbg !227

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !227
  %cmp = icmp slt i64 %i2, %call, !dbg !227
  br i1 %cmp, label %for.body, label %for.end, !dbg !227

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !227
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !227
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !227
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !227
  %profiles7 = load i64, ptr %field6, align 8, !dbg !227
  %i8 = load i64, ptr %i, align 8, !dbg !227
  %idx = call i64 @List.__index(i64 %profiles7, i64 %i8), !dbg !227
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !227
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !227
  %name = load i64, ptr %field10, align 8, !dbg !227
  %profile_name11 = load ptr, ptr %profile_name, align 8, !dbg !227
  %v.i6412 = ptrtoint ptr %profile_name11 to i64, !dbg !227
  %streq = call i64 @str_eq(i64 %name, i64 %v.i6412), !dbg !227
  %cond = trunc i64 %streq to i1, !dbg !227
  br i1 %cond, label %then, label %else, !dbg !227

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !228
  %i.next = add i64 %i.cur, 1, !dbg !228
  store i64 %i.next, ptr %i, align 8, !dbg !228
  br label %for.cond, !dbg !228

for.end:                                          ; preds = %for.cond
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !229
  %profile_name40 = load ptr, ptr %profile_name, align 8, !dbg !229
  %v.i6441 = ptrtoint ptr %profile_name40 to i64, !dbg !229
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !229
  store i64 %v.i6441, ptr %field42, align 8, !dbg !229
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !229
  store i64 0, ptr %field43, align 8, !dbg !229
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 2, !dbg !229
  store i64 0, ptr %field44, align 8, !dbg !229
  %checker45 = load ptr, ptr %checker, align 8, !dbg !229
  %v.i6446 = ptrtoint ptr %checker45 to i64, !dbg !229
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !229
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 4, !dbg !229
  %platform49 = load i64, ptr %field48, align 8, !dbg !229
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 3, !dbg !229
  store i64 %platform49, ptr %field50, align 8, !dbg !229
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 4, !dbg !229
  store i64 0, ptr %field51, align 8, !dbg !229
  %struct.i6452 = ptrtoint ptr %struct39 to i64, !dbg !229
  %ret.ptr53 = inttoptr i64 %struct.i6452 to ptr, !dbg !229
  ret ptr %ret.ptr53, !dbg !229

then:                                             ; preds = %for.body
  %checker13 = load ptr, ptr %checker, align 8, !dbg !230
  %v.i6414 = ptrtoint ptr %checker13 to i64, !dbg !230
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !230
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !230
  %profiles17 = load i64, ptr %field16, align 8, !dbg !230
  %i18 = load i64, ptr %i, align 8, !dbg !230
  %idx19 = call i64 @List.__index(i64 %profiles17, i64 %i18), !dbg !230
  %profile = alloca i64, align 8, !dbg !230
  store i64 %idx19, ptr %profile, align 8, !dbg !230
    #dbg_declare(ptr %profile, !225, !DIExpression(), !231)
  %has_deny = alloca i64, align 8, !dbg !232
  store i64 0, ptr %has_deny, align 8, !dbg !232
    #dbg_declare(ptr %has_deny, !226, !DIExpression(), !233)
  %s.ptr20 = inttoptr i64 %idx19 to ptr, !dbg !232
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 9, !dbg !232
  %default_action = load i64, ptr %field21, align 8, !dbg !232
  %match.res = alloca i64, align 8, !dbg !232
  store i64 0, ptr %match.res, align 8, !dbg !232
  %tag = and i64 %default_action, 255, !dbg !232
  %match.cmp = icmp eq i64 %tag, 1, !dbg !232
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !232

else:                                             ; preds = %for.body
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  br label %for.inc, !dbg !228

match.end:                                        ; preds = %match.arm22, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !234
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !228
  %s.ptr23 = inttoptr i64 %idx19 to ptr, !dbg !228
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !228
  %name25 = load i64, ptr %field24, align 8, !dbg !228
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !228
  store i64 %name25, ptr %field26, align 8, !dbg !228
  %a.ptr = inttoptr i64 %idx19 to ptr, !dbg !228
  %call27 = call i64 @sandbox_profile_rule_count(ptr %a.ptr), !dbg !228
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !228
  store i64 %call27, ptr %field28, align 8, !dbg !228
  %has_deny29 = load i64, ptr %has_deny, align 8, !dbg !228
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !228
  store i64 %has_deny29, ptr %field30, align 8, !dbg !228
  %checker31 = load ptr, ptr %checker, align 8, !dbg !228
  %v.i6432 = ptrtoint ptr %checker31 to i64, !dbg !228
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !228
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !228
  %platform = load i64, ptr %field34, align 8, !dbg !228
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !228
  store i64 %platform, ptr %field35, align 8, !dbg !228
  %a.ptr36 = inttoptr i64 %idx19 to ptr, !dbg !228
  %call37 = call i1 @sandbox_profile_has_arg_filtering(ptr %a.ptr36), !dbg !228
  %p.nat = zext i1 %call37 to i64, !dbg !228
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !228
  store i64 %p.nat, ptr %field38, align 8, !dbg !228
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !228
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !228
  ret ptr %ret.ptr, !dbg !228

match.arm:                                        ; preds = %then
  store i64 1, ptr %has_deny, align 8, !dbg !234
  store i64 1, ptr %match.res, align 8, !dbg !234
  br label %match.end, !dbg !234

match.next:                                       ; preds = %then
  br label %match.arm22, !dbg !234

match.arm22:                                      ; preds = %match.next
  br label %match.end, !dbg !234
}

define ptr @filter_descriptor_profile_name(ptr %0) !dbg !235 {
entry:
  %desc = alloca ptr, align 8, !dbg !229
  store ptr %0, ptr %desc, align 8, !dbg !229
  %desc1 = load ptr, ptr %desc, align 8, !dbg !236
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !236
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !236
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !236
  %profile_name = load i64, ptr %field, align 8, !dbg !236
  %ret.ptr = inttoptr i64 %profile_name to ptr, !dbg !236
  ret ptr %ret.ptr, !dbg !236
}

define i64 @filter_descriptor_rule_count(ptr %0) !dbg !237 {
entry:
  %desc = alloca ptr, align 8, !dbg !236
  store ptr %0, ptr %desc, align 8, !dbg !236
  %desc1 = load ptr, ptr %desc, align 8, !dbg !238
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !238
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !238
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !238
  %rule_count = load i64, ptr %field, align 8, !dbg !238
  ret i64 %rule_count, !dbg !238
}

define i1 @filter_descriptor_has_default_deny(ptr %0) !dbg !239 {
entry:
  %desc = alloca ptr, align 8, !dbg !238
  store ptr %0, ptr %desc, align 8, !dbg !238
  %desc1 = load ptr, ptr %desc, align 8, !dbg !240
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !240
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !240
  %has_default_deny = load i64, ptr %field, align 8, !dbg !240
  %r.i1 = trunc i64 %has_default_deny to i1, !dbg !240
  ret i1 %r.i1, !dbg !240
}

define i64 @filter_descriptor_platform(ptr %0) !dbg !241 {
entry:
  %desc = alloca ptr, align 8, !dbg !240
  store ptr %0, ptr %desc, align 8, !dbg !240
  %desc1 = load ptr, ptr %desc, align 8, !dbg !242
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !242
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !242
  %platform = load i64, ptr %field, align 8, !dbg !242
  ret i64 %platform, !dbg !242
}

define i1 @filter_descriptor_needs_arg_filtering(ptr %0) !dbg !243 {
entry:
  %desc = alloca ptr, align 8, !dbg !242
  store ptr %0, ptr %desc, align 8, !dbg !242
  %desc1 = load ptr, ptr %desc, align 8, !dbg !244
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !244
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !244
  %needs_arg_filtering = load i64, ptr %field, align 8, !dbg !244
  %r.i1 = trunc i64 %needs_arg_filtering to i1, !dbg !244
  ret i1 %r.i1, !dbg !244
}

define i64 @seccomp_checker_violation_count(ptr %0) !dbg !245 {
entry:
  %checker = alloca ptr, align 8, !dbg !244
  store ptr %0, ptr %checker, align 8, !dbg !244
  %checker1 = load ptr, ptr %checker, align 8, !dbg !246
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !246
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !246
  %violations = load i64, ptr %field, align 8, !dbg !246
  %call = call i64 @List.len(i64 %violations), !dbg !246
  ret i64 %call, !dbg !246
}

define i64 @seccomp_checker_violation_kind_at(ptr %0, i64 %1) !dbg !247 {
entry:
  %checker = alloca ptr, align 8, !dbg !246
  store ptr %0, ptr %checker, align 8, !dbg !246
  %index = alloca i64, align 8, !dbg !246
  store i64 %1, ptr %index, align 8, !dbg !246
  %index1 = load i64, ptr %index, align 8, !dbg !246
  %checker2 = load ptr, ptr %checker, align 8, !dbg !246
  %v.i64 = ptrtoint ptr %checker2 to i64, !dbg !246
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !246
  %violations = load i64, ptr %field, align 8, !dbg !246
  %call = call i64 @List.len(i64 %violations), !dbg !246
  %ge = icmp sge i64 %index1, %call, !dbg !246
  %ge.i64 = zext i1 %ge to i64, !dbg !246
  %cond = trunc i64 %ge.i64 to i1, !dbg !246
  br i1 %cond, label %then, label %else, !dbg !246

then:                                             ; preds = %entry
  ret i64 1, !dbg !248

else:                                             ; preds = %entry
  br label %merge, !dbg !248

merge:                                            ; preds = %else
  %checker3 = load ptr, ptr %checker, align 8, !dbg !249
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !249
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !249
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !249
  %violations7 = load i64, ptr %field6, align 8, !dbg !249
  %index8 = load i64, ptr %index, align 8, !dbg !249
  %idx = call i64 @List.__index(i64 %violations7, i64 %index8), !dbg !249
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !249
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !249
  %kind = load i64, ptr %field10, align 8, !dbg !249
  ret i64 %kind, !dbg !249
}

define i1 @seccomp_checker_has_violations(ptr %0) !dbg !250 {
entry:
  %checker = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %checker, align 8, !dbg !249
  %checker1 = load ptr, ptr %checker, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !249
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !249
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !249
  %violations = load i64, ptr %field, align 8, !dbg !249
  %call = call i64 @List.len(i64 %violations), !dbg !249
  %gt = icmp sgt i64 %call, 0, !dbg !249
  %gt.i64 = zext i1 %gt to i64, !dbg !249
  %cond = trunc i64 %gt.i64 to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

then:                                             ; preds = %entry
  ret i1 true, !dbg !251

else:                                             ; preds = %entry
  br label %merge, !dbg !251

merge:                                            ; preds = %else
  ret i1 false, !dbg !252
}

define ptr @seccomp_checker_summary(ptr %0) !dbg !253 {
entry:
  %checker = alloca ptr, align 8, !dbg !252
  store ptr %0, ptr %checker, align 8, !dbg !252
  %checker1 = load ptr, ptr %checker, align 8, !dbg !259
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !259
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !259
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !259
  %profiles = load i64, ptr %field, align 8, !dbg !259
  %call = call i64 @List.len(i64 %profiles), !dbg !259
  %p_count = alloca i64, align 8, !dbg !259
  store i64 %call, ptr %p_count, align 8, !dbg !259
    #dbg_declare(ptr %p_count, !255, !DIExpression(), !260)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !261
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !261
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !261
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !261
  %violations = load i64, ptr %field5, align 8, !dbg !261
  %call6 = call i64 @List.len(i64 %violations), !dbg !261
  %v_count = alloca i64, align 8, !dbg !261
  store i64 %call6, ptr %v_count, align 8, !dbg !261
    #dbg_declare(ptr %v_count, !256, !DIExpression(), !262)
  %checker7 = load ptr, ptr %checker, align 8, !dbg !263
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !263
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !263
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !263
  %platform = load i64, ptr %field10, align 8, !dbg !263
  %a.ptr = inttoptr i64 %platform to ptr, !dbg !263
  %call11 = call ptr @platform_syscalls_name(ptr %a.ptr), !dbg !263
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !263
  %plat = alloca i64, align 8, !dbg !263
  store i64 %r.nat, ptr %plat, align 8, !dbg !263
    #dbg_declare(ptr %plat, !257, !DIExpression(), !264)
  %active_str = alloca ptr, align 8, !dbg !265
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %active_str, align 8, !dbg !265
    #dbg_declare(ptr %active_str, !258, !DIExpression(), !266)
  %checker12 = load ptr, ptr %checker, align 8, !dbg !265
  %v.i6413 = ptrtoint ptr %checker12 to i64, !dbg !265
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !265
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !265
  %has_active = load i64, ptr %field15, align 8, !dbg !265
  %cond = trunc i64 %has_active to i1, !dbg !265
  br i1 %cond, label %then, label %else, !dbg !265

then:                                             ; preds = %entry
  %checker16 = load ptr, ptr %checker, align 8, !dbg !267
  %v.i6417 = ptrtoint ptr %checker16 to i64, !dbg !267
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !267
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !267
  %active_profile = load i64, ptr %field19, align 8, !dbg !267
  store i64 %active_profile, ptr %active_str, align 8, !dbg !267
  br label %merge, !dbg !267

else:                                             ; preds = %entry
  br label %merge, !dbg !267

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %active_profile, %then ], [ 0, %else ], !dbg !267
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %r.nat), !dbg !268
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !268
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !268
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !268
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !268
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !268
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %istr.i64), !dbg !268
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !268
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !268
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !268
  %active_str26 = load ptr, ptr %active_str, align 8, !dbg !268
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6425, ptr %active_str26), !dbg !268
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !268
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !268
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !268
  %istr31 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !268
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !268
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %istr.i6432), !dbg !268
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !268
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !268
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !268
  %ret.ptr = inttoptr i64 %concat.i6436 to ptr, !dbg !268
  ret ptr %ret.ptr, !dbg !268
}

define ptr @seccomp_profile_compute_only(i64 %0) !dbg !269 {
entry:
  %platform = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %platform, align 8, !dbg !268
  %profile = alloca ptr, align 8, !dbg !272
  %call = call ptr @sandbox_profile_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !272
  %r.nat = ptrtoint ptr %call to i64, !dbg !272
  store i64 %r.nat, ptr %profile, align 8, !dbg !272
    #dbg_declare(ptr %profile, !271, !DIExpression(), !273)
  %profile1 = load ptr, ptr %profile, align 8, !dbg !274
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !274
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !274
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !274
  store i64 1, ptr %field, align 8, !dbg !274
  %profile2 = load ptr, ptr %profile, align 8, !dbg !274
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !274
  %platform4 = load i64, ptr %platform, align 8, !dbg !274
  %a.ptr = inttoptr i64 %platform4 to ptr, !dbg !274
  %call5 = call i64 @platform_syscall_num(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !274
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !274
  call void @sandbox_profile_allow(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), i64 %call5), !dbg !274
  %profile7 = load ptr, ptr %profile, align 8, !dbg !274
  %v.i648 = ptrtoint ptr %profile7 to i64, !dbg !274
  %platform9 = load i64, ptr %platform, align 8, !dbg !274
  %a.ptr10 = inttoptr i64 %platform9 to ptr, !dbg !274
  %call11 = call i64 @platform_syscall_num(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !274
  %a.ptr12 = inttoptr i64 %v.i648 to ptr, !dbg !274
  call void @sandbox_profile_allow(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i64 %call11), !dbg !274
  %profile13 = load ptr, ptr %profile, align 8, !dbg !274
  %v.i6414 = ptrtoint ptr %profile13 to i64, !dbg !274
  %platform15 = load i64, ptr %platform, align 8, !dbg !274
  %a.ptr16 = inttoptr i64 %platform15 to ptr, !dbg !274
  %call17 = call i64 @platform_syscall_num(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !274
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !274
  call void @sandbox_profile_allow(ptr %a.ptr18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), i64 %call17), !dbg !274
  %profile19 = load ptr, ptr %profile, align 8, !dbg !274
  %v.i6420 = ptrtoint ptr %profile19 to i64, !dbg !274
  %platform21 = load i64, ptr %platform, align 8, !dbg !274
  %a.ptr22 = inttoptr i64 %platform21 to ptr, !dbg !274
  %call23 = call i64 @platform_syscall_num(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !274
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !274
  call void @sandbox_profile_allow(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), i64 %call23), !dbg !274
  %profile25 = load ptr, ptr %profile, align 8, !dbg !275
  %v.i6426 = ptrtoint ptr %profile25 to i64, !dbg !275
  %ret.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !275
  ret ptr %ret.ptr, !dbg !275
}

define ptr @seccomp_profile_network_server(i64 %0) !dbg !276 {
entry:
  %platform = alloca i64, align 8, !dbg !275
  store i64 %0, ptr %platform, align 8, !dbg !275
  %profile = alloca ptr, align 8, !dbg !279
  %call = call ptr @sandbox_profile_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !279
  %r.nat = ptrtoint ptr %call to i64, !dbg !279
  store i64 %r.nat, ptr %profile, align 8, !dbg !279
    #dbg_declare(ptr %profile, !278, !DIExpression(), !280)
  %profile1 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !281
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !281
  store i64 1, ptr %field, align 8, !dbg !281
  %profile2 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !281
  %platform4 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr = inttoptr i64 %platform4 to ptr, !dbg !281
  %call5 = call i64 @platform_syscall_num(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), i64 %call5), !dbg !281
  %profile7 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i648 = ptrtoint ptr %profile7 to i64, !dbg !281
  %platform9 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr10 = inttoptr i64 %platform9 to ptr, !dbg !281
  %call11 = call i64 @platform_syscall_num(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr12 = inttoptr i64 %v.i648 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i64 %call11), !dbg !281
  %profile13 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6414 = ptrtoint ptr %profile13 to i64, !dbg !281
  %platform15 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr16 = inttoptr i64 %platform15 to ptr, !dbg !281
  %call17 = call i64 @platform_syscall_num(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), i64 %call17), !dbg !281
  %profile19 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6420 = ptrtoint ptr %profile19 to i64, !dbg !281
  %platform21 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr22 = inttoptr i64 %platform21 to ptr, !dbg !281
  %call23 = call i64 @platform_syscall_num(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), i64 %call23), !dbg !281
  %profile25 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6426 = ptrtoint ptr %profile25 to i64, !dbg !281
  %platform27 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr28 = inttoptr i64 %platform27 to ptr, !dbg !281
  %call29 = call i64 @platform_syscall_num(ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr30 = inttoptr i64 %v.i6426 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), i64 %call29), !dbg !281
  %profile31 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !281
  %platform33 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr34 = inttoptr i64 %platform33 to ptr, !dbg !281
  %call35 = call i64 @platform_syscall_num(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr36 = inttoptr i64 %v.i6432 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), i64 %call35), !dbg !281
  %profile37 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6438 = ptrtoint ptr %profile37 to i64, !dbg !281
  %platform39 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr40 = inttoptr i64 %platform39 to ptr, !dbg !281
  %call41 = call i64 @platform_syscall_num(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr42 = inttoptr i64 %v.i6438 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), i64 %call41), !dbg !281
  %profile43 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6444 = ptrtoint ptr %profile43 to i64, !dbg !281
  %platform45 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr46 = inttoptr i64 %platform45 to ptr, !dbg !281
  %call47 = call i64 @platform_syscall_num(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr48 = inttoptr i64 %v.i6444 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), i64 %call47), !dbg !281
  %profile49 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6450 = ptrtoint ptr %profile49 to i64, !dbg !281
  %platform51 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr52 = inttoptr i64 %platform51 to ptr, !dbg !281
  %call53 = call i64 @platform_syscall_num(ptr %a.ptr52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr54 = inttoptr i64 %v.i6450 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), i64 %call53), !dbg !281
  %profile55 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6456 = ptrtoint ptr %profile55 to i64, !dbg !281
  %platform57 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr58 = inttoptr i64 %platform57 to ptr, !dbg !281
  %call59 = call i64 @platform_syscall_num(ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr60 = inttoptr i64 %v.i6456 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), i64 %call59), !dbg !281
  %profile61 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6462 = ptrtoint ptr %profile61 to i64, !dbg !281
  %platform63 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr64 = inttoptr i64 %platform63 to ptr, !dbg !281
  %call65 = call i64 @platform_syscall_num(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr66 = inttoptr i64 %v.i6462 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), i64 %call65), !dbg !281
  %profile67 = load ptr, ptr %profile, align 8, !dbg !281
  %v.i6468 = ptrtoint ptr %profile67 to i64, !dbg !281
  %platform69 = load i64, ptr %platform, align 8, !dbg !281
  %a.ptr70 = inttoptr i64 %platform69 to ptr, !dbg !281
  %call71 = call i64 @platform_syscall_num(ptr %a.ptr70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %a.ptr72 = inttoptr i64 %v.i6468 to ptr, !dbg !281
  call void @sandbox_profile_allow(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), i64 %call71), !dbg !281
  %profile73 = load ptr, ptr %profile, align 8, !dbg !282
  %v.i6474 = ptrtoint ptr %profile73 to i64, !dbg !282
  %ret.ptr = inttoptr i64 %v.i6474 to ptr, !dbg !282
  ret ptr %ret.ptr, !dbg !282
}

define ptr @seccomp_profile_file_processor(i64 %0) !dbg !283 {
entry:
  %platform = alloca i64, align 8, !dbg !282
  store i64 %0, ptr %platform, align 8, !dbg !282
  %profile = alloca ptr, align 8, !dbg !286
  %call = call ptr @sandbox_profile_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !286
  %r.nat = ptrtoint ptr %call to i64, !dbg !286
  store i64 %r.nat, ptr %profile, align 8, !dbg !286
    #dbg_declare(ptr %profile, !285, !DIExpression(), !287)
  %profile1 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !288
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !288
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !288
  store i64 1, ptr %field, align 8, !dbg !288
  %profile2 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !288
  %platform4 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr = inttoptr i64 %platform4 to ptr, !dbg !288
  %call5 = call i64 @platform_syscall_num(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), i64 %call5), !dbg !288
  %profile7 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i648 = ptrtoint ptr %profile7 to i64, !dbg !288
  %platform9 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr10 = inttoptr i64 %platform9 to ptr, !dbg !288
  %call11 = call i64 @platform_syscall_num(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr12 = inttoptr i64 %v.i648 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), i64 %call11), !dbg !288
  %profile13 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i6414 = ptrtoint ptr %profile13 to i64, !dbg !288
  %platform15 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr16 = inttoptr i64 %platform15 to ptr, !dbg !288
  %call17 = call i64 @platform_syscall_num(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr), i64 %call17), !dbg !288
  %profile19 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i6420 = ptrtoint ptr %profile19 to i64, !dbg !288
  %platform21 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr22 = inttoptr i64 %platform21 to ptr, !dbg !288
  %call23 = call i64 @platform_syscall_num(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr), i64 %call23), !dbg !288
  %profile25 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i6426 = ptrtoint ptr %profile25 to i64, !dbg !288
  %platform27 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr28 = inttoptr i64 %platform27 to ptr, !dbg !288
  %call29 = call i64 @platform_syscall_num(ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr30 = inttoptr i64 %v.i6426 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr), i64 %call29), !dbg !288
  %profile31 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !288
  %platform33 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr34 = inttoptr i64 %platform33 to ptr, !dbg !288
  %call35 = call i64 @platform_syscall_num(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr36 = inttoptr i64 %v.i6432 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), i64 %call35), !dbg !288
  %profile37 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i6438 = ptrtoint ptr %profile37 to i64, !dbg !288
  %platform39 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr40 = inttoptr i64 %platform39 to ptr, !dbg !288
  %call41 = call i64 @platform_syscall_num(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr42 = inttoptr i64 %v.i6438 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), i64 %call41), !dbg !288
  %profile43 = load ptr, ptr %profile, align 8, !dbg !288
  %v.i6444 = ptrtoint ptr %profile43 to i64, !dbg !288
  %platform45 = load i64, ptr %platform, align 8, !dbg !288
  %a.ptr46 = inttoptr i64 %platform45 to ptr, !dbg !288
  %call47 = call i64 @platform_syscall_num(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %a.ptr48 = inttoptr i64 %v.i6444 to ptr, !dbg !288
  call void @sandbox_profile_allow(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), i64 %call47), !dbg !288
  %profile49 = load ptr, ptr %profile, align 8, !dbg !289
  %v.i6450 = ptrtoint ptr %profile49 to i64, !dbg !289
  %ret.ptr = inttoptr i64 %v.i6450 to ptr, !dbg !289
  ret ptr %ret.ptr, !dbg !289
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/seccomp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "action_to_code", linkageName: "action_to_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 70, column: 34, scope: !2)
!6 = !DILocation(line: 66, column: 34, scope: !2)
!7 = !DILocation(line: 67, column: 34, scope: !2)
!8 = !DILocation(line: 68, column: 34, scope: !2)
!9 = !DILocation(line: 69, column: 34, scope: !2)
!10 = distinct !DISubprogram(name: "code_to_action", linkageName: "code_to_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 75, column: 17, scope: !10)
!12 = !DILocation(line: 76, column: 17, scope: !10)
!13 = !DILocation(line: 77, column: 17, scope: !10)
!14 = !DILocation(line: 78, column: 17, scope: !10)
!15 = !DILocation(line: 79, column: 5, scope: !10)
!16 = distinct !DISubprogram(name: "syscall_action_name", linkageName: "syscall_action_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 108, column: 34, scope: !16)
!18 = !DILocation(line: 104, column: 34, scope: !16)
!19 = !DILocation(line: 105, column: 33, scope: !16)
!20 = !DILocation(line: 106, column: 32, scope: !16)
!21 = !DILocation(line: 107, column: 33, scope: !16)
!22 = distinct !DISubprogram(name: "platform_syscalls_name", linkageName: "platform_syscalls_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 116, column: 39, scope: !22)
!24 = !DILocation(line: 113, column: 44, scope: !22)
!25 = !DILocation(line: 114, column: 45, scope: !22)
!26 = !DILocation(line: 115, column: 45, scope: !22)
!27 = distinct !DISubprogram(name: "seccomp_violation_kind_name", linkageName: "seccomp_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 124, column: 55, scope: !27)
!29 = !DILocation(line: 121, column: 49, scope: !27)
!30 = !DILocation(line: 122, column: 45, scope: !27)
!31 = !DILocation(line: 123, column: 51, scope: !27)
!32 = distinct !DISubprogram(name: "allow_result_name", linkageName: "allow_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 131, column: 38, scope: !32)
!34 = !DILocation(line: 129, column: 34, scope: !32)
!35 = !DILocation(line: 130, column: 33, scope: !32)
!36 = distinct !DISubprogram(name: "platform_syscall_num", linkageName: "platform_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 143, column: 13, scope: !36)
!38 = !DILocation(line: 137, column: 13, scope: !36)
!39 = !DILocation(line: 140, column: 13, scope: !36)
!40 = distinct !DISubprogram(name: "x86_64_syscall_num", linkageName: "x86_64_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 148, column: 25, scope: !40)
!42 = !DILocation(line: 149, column: 26, scope: !40)
!43 = !DILocation(line: 150, column: 25, scope: !40)
!44 = !DILocation(line: 151, column: 26, scope: !40)
!45 = !DILocation(line: 152, column: 25, scope: !40)
!46 = !DILocation(line: 153, column: 29, scope: !40)
!47 = !DILocation(line: 154, column: 27, scope: !40)
!48 = !DILocation(line: 155, column: 27, scope: !40)
!49 = !DILocation(line: 156, column: 28, scope: !40)
!50 = !DILocation(line: 157, column: 27, scope: !40)
!51 = !DILocation(line: 158, column: 27, scope: !40)
!52 = !DILocation(line: 159, column: 29, scope: !40)
!53 = !DILocation(line: 160, column: 31, scope: !40)
!54 = !DILocation(line: 161, column: 5, scope: !40)
!55 = distinct !DISubprogram(name: "aarch64_syscall_num", linkageName: "aarch64_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 164, column: 25, scope: !55)
!57 = !DILocation(line: 165, column: 26, scope: !55)
!58 = !DILocation(line: 166, column: 27, scope: !55)
!59 = !DILocation(line: 167, column: 26, scope: !55)
!60 = !DILocation(line: 168, column: 25, scope: !55)
!61 = !DILocation(line: 169, column: 29, scope: !55)
!62 = !DILocation(line: 170, column: 27, scope: !55)
!63 = !DILocation(line: 171, column: 27, scope: !55)
!64 = !DILocation(line: 172, column: 28, scope: !55)
!65 = !DILocation(line: 173, column: 27, scope: !55)
!66 = !DILocation(line: 174, column: 31, scope: !55)
!67 = !DILocation(line: 175, column: 5, scope: !55)
!68 = distinct !DISubprogram(name: "syscall_rule_new", linkageName: "syscall_rule_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 178, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "syscall_rule_with_arg", linkageName: "syscall_rule_with_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 190, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "syscall_rule_syscall_name", linkageName: "syscall_rule_syscall_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 202, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "syscall_rule_syscall_num", linkageName: "syscall_rule_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 205, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "syscall_rule_action", linkageName: "syscall_rule_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 208, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "syscall_rule_has_arg_filter", linkageName: "syscall_rule_has_arg_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 211, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "syscall_rule_arg_index", linkageName: "syscall_rule_arg_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 214, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "syscall_rule_arg_value", linkageName: "syscall_rule_arg_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 217, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "syscall_rule_errno_value", linkageName: "syscall_rule_errno_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 220, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "sandbox_profile_new", linkageName: "sandbox_profile_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 223, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "sandbox_profile_allow", linkageName: "sandbox_profile_allow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = distinct !DISubprogram(name: "sandbox_profile_deny", linkageName: "sandbox_profile_deny", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = distinct !DISubprogram(name: "sandbox_profile_add_rule", linkageName: "sandbox_profile_add_rule", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !94, !95, !96, !97, !98, !99, !100}
!92 = !DILocalVariable(name: "sn", scope: !90, file: !1, line: 261, type: !93)
!93 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!94 = !DILocalVariable(name: "nm", scope: !90, file: !1, line: 262, type: !93)
!95 = !DILocalVariable(name: "ac", scope: !90, file: !1, line: 263, type: !93)
!96 = !DILocalVariable(name: "af", scope: !90, file: !1, line: 264, type: !93)
!97 = !DILocalVariable(name: "ai", scope: !90, file: !1, line: 266, type: !93)
!98 = !DILocalVariable(name: "av", scope: !90, file: !1, line: 267, type: !93)
!99 = !DILocalVariable(name: "ao", scope: !90, file: !1, line: 268, type: !93)
!100 = !DILocalVariable(name: "ev", scope: !90, file: !1, line: 269, type: !93)
!101 = !DILocation(line: 261, column: 5, scope: !90)
!102 = !DILocation(line: 261, scope: !90)
!103 = !DILocation(line: 262, column: 5, scope: !90)
!104 = !DILocation(line: 262, scope: !90)
!105 = !DILocation(line: 263, column: 5, scope: !90)
!106 = !DILocation(line: 263, scope: !90)
!107 = !DILocation(line: 264, column: 5, scope: !90)
!108 = !DILocation(line: 264, scope: !90)
!109 = !DILocation(line: 265, column: 33, scope: !90)
!110 = !DILocation(line: 266, column: 5, scope: !90)
!111 = !DILocation(line: 266, scope: !90)
!112 = !DILocation(line: 267, column: 5, scope: !90)
!113 = !DILocation(line: 267, scope: !90)
!114 = !DILocation(line: 268, column: 5, scope: !90)
!115 = !DILocation(line: 268, scope: !90)
!116 = !DILocation(line: 269, column: 5, scope: !90)
!117 = !DILocation(line: 269, scope: !90)
!118 = distinct !DISubprogram(name: "sandbox_profile_trap_syscall", linkageName: "sandbox_profile_trap_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = distinct !DISubprogram(name: "sandbox_profile_errno_syscall", linkageName: "sandbox_profile_errno_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = distinct !DISubprogram(name: "sandbox_profile_set_strict", linkageName: "sandbox_profile_set_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 300, column: 23, scope: !120)
!122 = !DILocation(line: 301, column: 28, scope: !120)
!123 = distinct !DISubprogram(name: "sandbox_profile_is_allowed", linkageName: "sandbox_profile_is_allowed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126}
!125 = !DILocalVariable(name: "n", scope: !123, file: !1, line: 304, type: !93)
!126 = !DILocalVariable(name: "act", scope: !123, file: !1, line: 310, type: !93)
!127 = !DILocation(line: 304, column: 5, scope: !123)
!128 = !DILocation(line: 304, scope: !123)
!129 = !DILocation(line: 305, column: 5, scope: !123)
!130 = !DILocation(line: 314, column: 24, scope: !123)
!131 = !DILocation(line: 308, column: 17, scope: !123)
!132 = !DILocation(line: 310, column: 13, scope: !123)
!133 = !DILocation(line: 310, scope: !123)
!134 = !DILocation(line: 312, column: 42, scope: !123)
!135 = !DILocation(line: 313, column: 41, scope: !123)
!136 = !DILocation(line: 320, column: 16, scope: !123)
!137 = !DILocation(line: 319, column: 34, scope: !123)
!138 = distinct !DISubprogram(name: "sandbox_profile_rule_count", linkageName: "sandbox_profile_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 324, column: 5, scope: !138)
!140 = distinct !DISubprogram(name: "sandbox_profile_rule_syscall_num", linkageName: "sandbox_profile_rule_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 327, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "sandbox_profile_rule_syscall_name", linkageName: "sandbox_profile_rule_syscall_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 330, column: 5, scope: !142)
!144 = distinct !DISubprogram(name: "sandbox_profile_rule_action", linkageName: "sandbox_profile_rule_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 333, column: 5, scope: !144)
!146 = distinct !DISubprogram(name: "sandbox_profile_rule_has_arg_filter", linkageName: "sandbox_profile_rule_has_arg_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 336, column: 5, scope: !146)
!148 = distinct !DISubprogram(name: "sandbox_profile_rule_arg_index", linkageName: "sandbox_profile_rule_arg_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 339, column: 5, scope: !148)
!150 = distinct !DISubprogram(name: "sandbox_profile_rule_arg_value", linkageName: "sandbox_profile_rule_arg_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = !DILocation(line: 342, column: 5, scope: !150)
!152 = distinct !DISubprogram(name: "sandbox_profile_rule_arg_op", linkageName: "sandbox_profile_rule_arg_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 345, column: 5, scope: !152)
!154 = distinct !DISubprogram(name: "sandbox_profile_rule_errno_value", linkageName: "sandbox_profile_rule_errno_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 348, column: 5, scope: !154)
!156 = distinct !DISubprogram(name: "sandbox_profile_has_arg_filtering", linkageName: "sandbox_profile_has_arg_filtering", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158}
!158 = !DILocalVariable(name: "n", scope: !156, file: !1, line: 351, type: !93)
!159 = !DILocation(line: 351, column: 5, scope: !156)
!160 = !DILocation(line: 351, scope: !156)
!161 = !DILocation(line: 352, column: 5, scope: !156)
!162 = !DILocation(line: 354, column: 13, scope: !156)
!163 = !DILocation(line: 357, column: 5, scope: !156)
!164 = distinct !DISubprogram(name: "make_violation", linkageName: "make_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!165 = !DILocation(line: 360, column: 5, scope: !164)
!166 = distinct !DISubprogram(name: "seccomp_checker_new", linkageName: "seccomp_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!167 = !DILocation(line: 369, column: 5, scope: !166)
!168 = distinct !DISubprogram(name: "seccomp_checker_register_profile", linkageName: "seccomp_checker_register_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!169 = distinct !DISubprogram(name: "seccomp_checker_activate_profile", linkageName: "seccomp_checker_activate_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!170 = !DILocation(line: 381, column: 5, scope: !169)
!171 = !DILocation(line: 385, column: 13, scope: !169)
!172 = !DILocation(line: 383, column: 36, scope: !169)
!173 = !DILocation(line: 384, column: 32, scope: !169)
!174 = distinct !DISubprogram(name: "seccomp_checker_deactivate", linkageName: "seccomp_checker_deactivate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!175 = !DILocation(line: 393, column: 28, scope: !174)
!176 = !DILocation(line: 394, column: 24, scope: !174)
!177 = distinct !DISubprogram(name: "find_active_profile", linkageName: "find_active_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!178 = !DILocation(line: 398, column: 9, scope: !177)
!179 = !DILocation(line: 400, column: 5, scope: !177)
!180 = !DILocation(line: 402, column: 13, scope: !177)
!181 = !DILocation(line: 405, column: 5, scope: !177)
!182 = distinct !DISubprogram(name: "seccomp_checker_check_syscall", linkageName: "seccomp_checker_check_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184, !185, !186, !187}
!184 = !DILocalVariable(name: "idx", scope: !182, file: !1, line: 415, type: !93)
!185 = !DILocalVariable(name: "profile", scope: !182, file: !1, line: 423, type: !93)
!186 = !DILocalVariable(name: "result", scope: !182, file: !1, line: 424, type: !93)
!187 = !DILocalVariable(name: "action_name", scope: !182, file: !1, line: 427, type: !93)
!188 = !DILocation(line: 413, column: 9, scope: !182)
!189 = !DILocation(line: 415, column: 5, scope: !182)
!190 = !DILocation(line: 415, scope: !182)
!191 = !DILocation(line: 421, column: 9, scope: !182)
!192 = !DILocation(line: 423, column: 5, scope: !182)
!193 = !DILocation(line: 423, scope: !182)
!194 = !DILocation(line: 424, column: 5, scope: !182)
!195 = !DILocation(line: 424, scope: !182)
!196 = !DILocation(line: 427, column: 13, scope: !182)
!197 = !DILocation(line: 427, scope: !182)
!198 = distinct !DISubprogram(name: "seccomp_checker_validate", linkageName: "seccomp_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203, !204, !205}
!200 = !DILocalVariable(name: "pname", scope: !198, file: !1, line: 441, type: !93)
!201 = !DILocalVariable(name: "prof", scope: !198, file: !1, line: 450, type: !93)
!202 = !DILocalVariable(name: "rn", scope: !198, file: !1, line: 451, type: !93)
!203 = !DILocalVariable(name: "a_act", scope: !198, file: !1, line: 458, type: !93)
!204 = !DILocalVariable(name: "b_act", scope: !198, file: !1, line: 459, type: !93)
!205 = !DILocalVariable(name: "sname", scope: !198, file: !1, line: 461, type: !93)
!206 = !DILocation(line: 437, column: 5, scope: !198)
!207 = !DILocation(line: 438, column: 9, scope: !198)
!208 = !DILocation(line: 441, column: 21, scope: !198)
!209 = !DILocation(line: 449, column: 5, scope: !198)
!210 = !DILocation(line: 441, scope: !198)
!211 = !DILocation(line: 450, column: 9, scope: !198)
!212 = !DILocation(line: 450, scope: !198)
!213 = !DILocation(line: 451, column: 9, scope: !198)
!214 = !DILocation(line: 451, scope: !198)
!215 = !DILocation(line: 452, column: 9, scope: !198)
!216 = !DILocation(line: 461, column: 37, scope: !198)
!217 = !DILocation(line: 453, column: 13, scope: !198)
!218 = !DILocation(line: 458, column: 33, scope: !198)
!219 = !DILocation(line: 458, scope: !198)
!220 = !DILocation(line: 459, column: 33, scope: !198)
!221 = !DILocation(line: 459, scope: !198)
!222 = !DILocation(line: 461, scope: !198)
!223 = distinct !DISubprogram(name: "seccomp_checker_get_filter", linkageName: "seccomp_checker_get_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225, !226}
!225 = !DILocalVariable(name: "profile", scope: !223, file: !1, line: 494, type: !93)
!226 = !DILocalVariable(name: "has_deny", scope: !223, file: !1, line: 495, type: !93)
!227 = !DILocation(line: 492, column: 5, scope: !223)
!228 = !DILocation(line: 500, column: 13, scope: !223)
!229 = !DILocation(line: 509, column: 5, scope: !223)
!230 = !DILocation(line: 494, column: 13, scope: !223)
!231 = !DILocation(line: 494, scope: !223)
!232 = !DILocation(line: 495, column: 13, scope: !223)
!233 = !DILocation(line: 495, scope: !223)
!234 = !DILocation(line: 497, column: 50, scope: !223)
!235 = distinct !DISubprogram(name: "filter_descriptor_profile_name", linkageName: "filter_descriptor_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!236 = !DILocation(line: 518, column: 5, scope: !235)
!237 = distinct !DISubprogram(name: "filter_descriptor_rule_count", linkageName: "filter_descriptor_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!238 = !DILocation(line: 521, column: 5, scope: !237)
!239 = distinct !DISubprogram(name: "filter_descriptor_has_default_deny", linkageName: "filter_descriptor_has_default_deny", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 524, column: 5, scope: !239)
!241 = distinct !DISubprogram(name: "filter_descriptor_platform", linkageName: "filter_descriptor_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!242 = !DILocation(line: 527, column: 5, scope: !241)
!243 = distinct !DISubprogram(name: "filter_descriptor_needs_arg_filtering", linkageName: "filter_descriptor_needs_arg_filtering", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!244 = !DILocation(line: 530, column: 5, scope: !243)
!245 = distinct !DISubprogram(name: "seccomp_checker_violation_count", linkageName: "seccomp_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!246 = !DILocation(line: 533, column: 5, scope: !245)
!247 = distinct !DISubprogram(name: "seccomp_checker_violation_kind_at", linkageName: "seccomp_checker_violation_kind_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!248 = !DILocation(line: 537, column: 9, scope: !247)
!249 = !DILocation(line: 539, column: 5, scope: !247)
!250 = distinct !DISubprogram(name: "seccomp_checker_has_violations", linkageName: "seccomp_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!251 = !DILocation(line: 543, column: 9, scope: !250)
!252 = !DILocation(line: 545, column: 5, scope: !250)
!253 = distinct !DISubprogram(name: "seccomp_checker_summary", linkageName: "seccomp_checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255, !256, !257, !258}
!255 = !DILocalVariable(name: "p_count", scope: !253, file: !1, line: 548, type: !93)
!256 = !DILocalVariable(name: "v_count", scope: !253, file: !1, line: 549, type: !93)
!257 = !DILocalVariable(name: "plat", scope: !253, file: !1, line: 550, type: !93)
!258 = !DILocalVariable(name: "active_str", scope: !253, file: !1, line: 551, type: !93)
!259 = !DILocation(line: 548, column: 5, scope: !253)
!260 = !DILocation(line: 548, scope: !253)
!261 = !DILocation(line: 549, column: 5, scope: !253)
!262 = !DILocation(line: 549, scope: !253)
!263 = !DILocation(line: 550, column: 5, scope: !253)
!264 = !DILocation(line: 550, scope: !253)
!265 = !DILocation(line: 551, column: 5, scope: !253)
!266 = !DILocation(line: 551, scope: !253)
!267 = !DILocation(line: 553, column: 20, scope: !253)
!268 = !DILocation(line: 555, column: 5, scope: !253)
!269 = distinct !DISubprogram(name: "seccomp_profile_compute_only", linkageName: "seccomp_profile_compute_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271}
!271 = !DILocalVariable(name: "profile", scope: !269, file: !1, line: 558, type: !93)
!272 = !DILocation(line: 558, column: 5, scope: !269)
!273 = !DILocation(line: 558, scope: !269)
!274 = !DILocation(line: 559, column: 23, scope: !269)
!275 = !DILocation(line: 564, column: 5, scope: !269)
!276 = distinct !DISubprogram(name: "seccomp_profile_network_server", linkageName: "seccomp_profile_network_server", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278}
!278 = !DILocalVariable(name: "profile", scope: !276, file: !1, line: 567, type: !93)
!279 = !DILocation(line: 567, column: 5, scope: !276)
!280 = !DILocation(line: 567, scope: !276)
!281 = !DILocation(line: 568, column: 23, scope: !276)
!282 = !DILocation(line: 581, column: 5, scope: !276)
!283 = distinct !DISubprogram(name: "seccomp_profile_file_processor", linkageName: "seccomp_profile_file_processor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285}
!285 = !DILocalVariable(name: "profile", scope: !283, file: !1, line: 584, type: !93)
!286 = !DILocation(line: 584, column: 5, scope: !283)
!287 = !DILocation(line: 584, scope: !283)
!288 = !DILocation(line: 585, column: 23, scope: !283)
!289 = !DILocation(line: 594, column: 5, scope: !283)
