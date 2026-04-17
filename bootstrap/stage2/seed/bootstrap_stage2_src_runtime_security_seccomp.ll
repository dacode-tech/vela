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
@.vstr.50 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"profile.name}\00" }>
@.vstr.51 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" (default: \00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.53 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"duplicate sandbox profile name: \00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"conflicting rules for syscall \00" }>
@.vstr.56 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" in profile \00" }>
@.vstr.57 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"prof.name}\00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" vs \00" }>
@.vstr.60 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"seccomp: riscv64 syscall table not yet implemented\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [66 x i8] }> <{ i64 65, [66 x i8] c"seccomp filtering requires a specific Linux platform, not Generic\00" }>
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"(none)\00" }>
@.vstr.65 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"SeccompChecker(platform=\00" }>
@.vstr.66 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", profiles=\00" }>
@.vstr.67 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", active=\00" }>
@.vstr.68 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", violations=\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.70 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"compute_only\00" }>
@.vstr.71 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.72 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.74 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.75 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.76 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.77 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.78 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.79 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"network_server\00" }>
@.vstr.80 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.81 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.82 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.83 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.84 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.85 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.86 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.87 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.88 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.90 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.91 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.93 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.94 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"connect\00" }>
@.vstr.95 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"connect\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"accept\00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"accept\00" }>
@.vstr.98 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sendto\00" }>
@.vstr.99 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sendto\00" }>
@.vstr.100 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"recvfrom\00" }>
@.vstr.101 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"recvfrom\00" }>
@.vstr.102 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.103 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.104 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"file_processor\00" }>
@.vstr.105 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.106 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mmap\00" }>
@.vstr.107 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.108 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"munmap\00" }>
@.vstr.109 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.110 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mprotect\00" }>
@.vstr.111 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"open\00" }>
@.vstr.112 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"open\00" }>
@.vstr.113 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.114 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.115 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.116 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.117 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.118 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"close\00" }>
@.vstr.119 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>
@.vstr.120 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"exit_group\00" }>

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
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %syscall_num = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_num
}

define i64 @SyscallRule.__field_set_syscall_num(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_syscall_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %syscall_name = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_name
}

define i64 @SyscallRule.__field_set_syscall_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_action(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %action = load i64, ptr %f.ptr, align 8
  ret i64 %action
}

define i64 @SyscallRule.__field_set_action(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_has_arg_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_arg_filter = load i64, ptr %f.ptr, align 8
  ret i64 %has_arg_filter
}

define i64 @SyscallRule.__field_set_has_arg_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %arg_index = load i64, ptr %f.ptr, align 8
  ret i64 %arg_index
}

define i64 @SyscallRule.__field_set_arg_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %arg_value = load i64, ptr %f.ptr, align 8
  ret i64 %arg_value
}

define i64 @SyscallRule.__field_set_arg_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SyscallRule.__field_get_arg_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %arg_op = load i64, ptr %f.ptr, align 8
  ret i64 %arg_op
}

define i64 @SyscallRule.__field_set_arg_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SandboxProfile.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_rules(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %rules = load i64, ptr %f.ptr, align 8
  ret i64 %rules
}

define i64 @SandboxProfile.__field_set_rules(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_default_action(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %default_action = load i64, ptr %f.ptr, align 8
  ret i64 %default_action
}

define i64 @SandboxProfile.__field_set_default_action(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SandboxProfile.__field_get_is_strict(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_strict = load i64, ptr %f.ptr, align 8
  ret i64 %is_strict
}

define i64 @SandboxProfile.__field_set_is_strict(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompViolation.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @SeccompViolation.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompViolation.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @SeccompViolation.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompViolation.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @SeccompViolation.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompViolation.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @SeccompViolation.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompViolation.__field_get_syscall_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %syscall_name = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_name
}

define i64 @SeccompViolation.__field_set_syscall_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompChecker.__field_get_profiles(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %profiles = load i64, ptr %f.ptr, align 8
  ret i64 %profiles
}

define i64 @SeccompChecker.__field_set_profiles(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompChecker.__field_get_active_profile(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %active_profile = load i64, ptr %f.ptr, align 8
  ret i64 %active_profile
}

define i64 @SeccompChecker.__field_set_active_profile(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompChecker.__field_get_has_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_active = load i64, ptr %f.ptr, align 8
  ret i64 %has_active
}

define i64 @SeccompChecker.__field_set_has_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompChecker.__field_get_violations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @SeccompChecker.__field_set_violations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SeccompChecker.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @SeccompChecker.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FilterDescriptor.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @FilterDescriptor.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FilterDescriptor.__field_get_rule_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %rule_count = load i64, ptr %f.ptr, align 8
  ret i64 %rule_count
}

define i64 @FilterDescriptor.__field_set_rule_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FilterDescriptor.__field_get_has_default_deny(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_default_deny = load i64, ptr %f.ptr, align 8
  ret i64 %has_default_deny
}

define i64 @FilterDescriptor.__field_set_has_default_deny(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FilterDescriptor.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @FilterDescriptor.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FilterDescriptor.__field_get_needs_arg_filtering(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %needs_arg_filtering = load i64, ptr %f.ptr, align 8
  ret i64 %needs_arg_filtering
}

define i64 @FilterDescriptor.__field_set_needs_arg_filtering(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @syscall_action_name(i64 %0) !dbg !2 {
entry:
  %action = alloca i64, align 8
  store i64 %0, ptr %action, align 8
  %action1 = load i64, ptr %action, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %action1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @platform_syscalls_name(i64 %0) !dbg !10 {
entry:
  %platform = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %platform, align 8, !dbg !5
  %platform1 = load i64, ptr %platform, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %platform1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !12
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !12

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !13
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !13

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !14
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !14

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define ptr @seccomp_violation_kind_name(i64 %0) !dbg !15 {
entry:
  %kind = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %kind, align 8, !dbg !11
  %kind1 = load i64, ptr %kind, align 8, !dbg !11
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %kind1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !16
}

define ptr @allow_result_name(i64 %0) !dbg !20 {
entry:
  %result = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %result, align 8, !dbg !16
  %result1 = load i64, ptr %result, align 8, !dbg !16
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %result1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !21
}

define i64 @platform_syscall_num(i64 %0, ptr %1) !dbg !24 {
entry:
  %platform = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %platform, align 8, !dbg !21
  %name = alloca ptr, align 8, !dbg !21
  store ptr %1, ptr %name, align 8, !dbg !21
  %platform1 = load i64, ptr %platform, align 8, !dbg !21
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %platform1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 %match.val, !dbg !25

match.arm:                                        ; preds = %entry
  %name2 = load ptr, ptr %name, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !26
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %call = call i64 @x86_64_syscall_num(ptr %a.ptr), !dbg !26
  ret i64 %call, !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !26

match.arm3:                                       ; preds = %match.next
  %name6 = load ptr, ptr %name, align 8, !dbg !27
  %v.i647 = ptrtoint ptr %name6 to i64, !dbg !27
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !27
  %call9 = call i64 @aarch64_syscall_num(ptr %a.ptr8), !dbg !27
  ret i64 %call9, !dbg !27

match.next5:                                      ; preds = %match.next
  br label %match.arm10, !dbg !27

match.arm10:                                      ; preds = %match.next5
  ret i64 9999, !dbg !25
}

define internal i64 @x86_64_syscall_num(ptr %0) !dbg !28 {
entry:
  %name = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %name, align 8, !dbg !25
  %name1 = load ptr, ptr %name, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !25
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !25
  %cond = trunc i64 %streq to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 0, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !29
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !29
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !29
  %cond5 = trunc i64 %streq4 to i1, !dbg !29
  br i1 %cond5, label %then6, label %else7, !dbg !29

then6:                                            ; preds = %merge
  ret i64 1, !dbg !30

else7:                                            ; preds = %merge
  br label %merge8, !dbg !30

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !30
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !30
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !30
  %cond12 = trunc i64 %streq11 to i1, !dbg !30
  br i1 %cond12, label %then13, label %else14, !dbg !30

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !31

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !31

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !31
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !31
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !31
  %cond19 = trunc i64 %streq18 to i1, !dbg !31
  br i1 %cond19, label %then20, label %else21, !dbg !31

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !32

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !32

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !32
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !32
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !32
  %cond26 = trunc i64 %streq25 to i1, !dbg !32
  br i1 %cond26, label %then27, label %else28, !dbg !32

then27:                                           ; preds = %merge22
  ret i64 9, !dbg !33

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !33

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !33
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !33
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !33
  %cond33 = trunc i64 %streq32 to i1, !dbg !33
  br i1 %cond33, label %then34, label %else35, !dbg !33

then34:                                           ; preds = %merge29
  ret i64 10, !dbg !34

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !34

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !34
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !34
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !34
  %cond40 = trunc i64 %streq39 to i1, !dbg !34
  br i1 %cond40, label %then41, label %else42, !dbg !34

then41:                                           ; preds = %merge36
  ret i64 11, !dbg !35

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !35

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !35
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !35
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !35
  %cond47 = trunc i64 %streq46 to i1, !dbg !35
  br i1 %cond47, label %then48, label %else49, !dbg !35

then48:                                           ; preds = %merge43
  ret i64 41, !dbg !36

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !36

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !36
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !36
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !36
  %cond54 = trunc i64 %streq53 to i1, !dbg !36
  br i1 %cond54, label %then55, label %else56, !dbg !36

then55:                                           ; preds = %merge50
  ret i64 42, !dbg !37

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !37

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !37
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !37
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !37
  %cond61 = trunc i64 %streq60 to i1, !dbg !37
  br i1 %cond61, label %then62, label %else63, !dbg !37

then62:                                           ; preds = %merge57
  ret i64 43, !dbg !38

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !38

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !38
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !38
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !38
  %cond68 = trunc i64 %streq67 to i1, !dbg !38
  br i1 %cond68, label %then69, label %else70, !dbg !38

then69:                                           ; preds = %merge64
  ret i64 44, !dbg !39

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !39

merge71:                                          ; preds = %else70
  %name72 = load ptr, ptr %name, align 8, !dbg !39
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !39
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !39
  %cond75 = trunc i64 %streq74 to i1, !dbg !39
  br i1 %cond75, label %then76, label %else77, !dbg !39

then76:                                           ; preds = %merge71
  ret i64 45, !dbg !40

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !40

merge78:                                          ; preds = %else77
  %name79 = load ptr, ptr %name, align 8, !dbg !40
  %v.i6480 = ptrtoint ptr %name79 to i64, !dbg !40
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !40
  %cond82 = trunc i64 %streq81 to i1, !dbg !40
  br i1 %cond82, label %then83, label %else84, !dbg !40

then83:                                           ; preds = %merge78
  ret i64 231, !dbg !41

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !41

merge85:                                          ; preds = %else84
  ret i64 9999, !dbg !42
}

define internal i64 @aarch64_syscall_num(ptr %0) !dbg !43 {
entry:
  %name = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %name, align 8, !dbg !42
  %name1 = load ptr, ptr %name, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !42
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !42
  %cond = trunc i64 %streq to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 63, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !44
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !44
  %cond5 = trunc i64 %streq4 to i1, !dbg !44
  br i1 %cond5, label %then6, label %else7, !dbg !44

then6:                                            ; preds = %merge
  ret i64 64, !dbg !45

else7:                                            ; preds = %merge
  br label %merge8, !dbg !45

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !45
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !45
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !45
  %cond12 = trunc i64 %streq11 to i1, !dbg !45
  br i1 %cond12, label %then13, label %else14, !dbg !45

then13:                                           ; preds = %merge8
  ret i64 56, !dbg !46

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !46

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !46
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !46
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !46
  %cond19 = trunc i64 %streq18 to i1, !dbg !46
  br i1 %cond19, label %then20, label %else21, !dbg !46

then20:                                           ; preds = %merge15
  ret i64 57, !dbg !47

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !47

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !47
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !47
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !47
  %cond26 = trunc i64 %streq25 to i1, !dbg !47
  br i1 %cond26, label %then27, label %else28, !dbg !47

then27:                                           ; preds = %merge22
  ret i64 222, !dbg !48

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !48

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !48
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !48
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !48
  %cond33 = trunc i64 %streq32 to i1, !dbg !48
  br i1 %cond33, label %then34, label %else35, !dbg !48

then34:                                           ; preds = %merge29
  ret i64 226, !dbg !49

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !49

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !49
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !49
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !49
  %cond40 = trunc i64 %streq39 to i1, !dbg !49
  br i1 %cond40, label %then41, label %else42, !dbg !49

then41:                                           ; preds = %merge36
  ret i64 215, !dbg !50

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !50

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !50
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !50
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !50
  %cond47 = trunc i64 %streq46 to i1, !dbg !50
  br i1 %cond47, label %then48, label %else49, !dbg !50

then48:                                           ; preds = %merge43
  ret i64 198, !dbg !51

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !51

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !51
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !51
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !51
  %cond54 = trunc i64 %streq53 to i1, !dbg !51
  br i1 %cond54, label %then55, label %else56, !dbg !51

then55:                                           ; preds = %merge50
  ret i64 203, !dbg !52

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !52

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !52
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !52
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !52
  %cond61 = trunc i64 %streq60 to i1, !dbg !52
  br i1 %cond61, label %then62, label %else63, !dbg !52

then62:                                           ; preds = %merge57
  ret i64 202, !dbg !53

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !53

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !53
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !53
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !53
  %cond68 = trunc i64 %streq67 to i1, !dbg !53
  br i1 %cond68, label %then69, label %else70, !dbg !53

then69:                                           ; preds = %merge64
  ret i64 94, !dbg !54

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !54

merge71:                                          ; preds = %else70
  ret i64 9999, !dbg !55
}

declare i64 @str_eq(ptr, ptr)

define ptr @syscall_rule_new(ptr %0, i64 %1, i64 %2) !dbg !56 {
entry:
  %syscall_name = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %syscall_name, align 8, !dbg !55
  %syscall_num = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %syscall_num, align 8, !dbg !55
  %action = alloca i64, align 8, !dbg !55
  store i64 %2, ptr %action, align 8, !dbg !55
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %syscall_num1 = load i64, ptr %syscall_num, align 8, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !57
  store i64 %syscall_num1, ptr %field, align 8, !dbg !57
  %syscall_name2 = load ptr, ptr %syscall_name, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %syscall_name2 to i64, !dbg !57
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !57
  store i64 %v.i64, ptr %field3, align 8, !dbg !57
  %action4 = load i64, ptr %action, align 8, !dbg !57
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !57
  store i64 %action4, ptr %field5, align 8, !dbg !57
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !57
  store i64 0, ptr %field6, align 8, !dbg !57
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !57
  store i64 0, ptr %field7, align 8, !dbg !57
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !57
  store i64 0, ptr %field8, align 8, !dbg !57
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !57
  store i64 0, ptr %field9, align 8, !dbg !57
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !57
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !57
  ret ptr %ret.ptr, !dbg !57
}

declare noalias ptr @malloc(i32)

define ptr @syscall_rule_with_arg(ptr %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !58 {
entry:
  %syscall_name = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %syscall_name, align 8, !dbg !57
  %syscall_num = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %syscall_num, align 8, !dbg !57
  %action = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %action, align 8, !dbg !57
  %arg_index = alloca i64, align 8, !dbg !57
  store i64 %3, ptr %arg_index, align 8, !dbg !57
  %arg_value = alloca i64, align 8, !dbg !57
  store i64 %4, ptr %arg_value, align 8, !dbg !57
  %arg_op = alloca i64, align 8, !dbg !57
  store i64 %5, ptr %arg_op, align 8, !dbg !57
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %syscall_num1 = load i64, ptr %syscall_num, align 8, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %syscall_num1, ptr %field, align 8, !dbg !59
  %syscall_name2 = load ptr, ptr %syscall_name, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %syscall_name2 to i64, !dbg !59
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %v.i64, ptr %field3, align 8, !dbg !59
  %action4 = load i64, ptr %action, align 8, !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %action4, ptr %field5, align 8, !dbg !59
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 1, ptr %field6, align 8, !dbg !59
  %arg_index7 = load i64, ptr %arg_index, align 8, !dbg !59
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 %arg_index7, ptr %field8, align 8, !dbg !59
  %arg_value9 = load i64, ptr %arg_value, align 8, !dbg !59
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 %arg_value9, ptr %field10, align 8, !dbg !59
  %arg_op11 = load i64, ptr %arg_op, align 8, !dbg !59
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !59
  store i64 %arg_op11, ptr %field12, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59
}

define ptr @syscall_rule_syscall_name(ptr %0) !dbg !60 {
entry:
  %rule = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %rule, align 8, !dbg !59
  %rule1 = load ptr, ptr %rule, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !61
  %syscall_name = load i64, ptr %field, align 8, !dbg !61
  %ret.ptr = inttoptr i64 %syscall_name to ptr, !dbg !61
  ret ptr %ret.ptr, !dbg !61
}

define i64 @syscall_rule_syscall_num(ptr %0) !dbg !62 {
entry:
  %rule = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %rule, align 8, !dbg !61
  %rule1 = load ptr, ptr %rule, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %syscall_num = load i64, ptr %field, align 8, !dbg !63
  ret i64 %syscall_num, !dbg !63
}

define i64 @syscall_rule_action(ptr %0) !dbg !64 {
entry:
  %rule = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %rule, align 8, !dbg !63
  %rule1 = load ptr, ptr %rule, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !65
  %action = load i64, ptr %field, align 8, !dbg !65
  ret i64 %action, !dbg !65
}

define i1 @syscall_rule_has_arg_filter(ptr %0) !dbg !66 {
entry:
  %rule = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %rule, align 8, !dbg !65
  %rule1 = load ptr, ptr %rule, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !67
  %has_arg_filter = load i64, ptr %field, align 8, !dbg !67
  %r.i1 = trunc i64 %has_arg_filter to i1, !dbg !67
  ret i1 %r.i1, !dbg !67
}

define i64 @syscall_rule_arg_index(ptr %0) !dbg !68 {
entry:
  %rule = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %rule, align 8, !dbg !67
  %rule1 = load ptr, ptr %rule, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !69
  %arg_index = load i64, ptr %field, align 8, !dbg !69
  ret i64 %arg_index, !dbg !69
}

define i64 @syscall_rule_arg_value(ptr %0) !dbg !70 {
entry:
  %rule = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %rule, align 8, !dbg !69
  %rule1 = load ptr, ptr %rule, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %rule1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !71
  %arg_value = load i64, ptr %field, align 8, !dbg !71
  ret i64 %arg_value, !dbg !71
}

define ptr @sandbox_profile_new(ptr %0, i64 %1) !dbg !72 {
entry:
  %name = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %name, align 8, !dbg !71
  %default_action = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %default_action, align 8, !dbg !71
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %name1 = load ptr, ptr %name, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 %v.i64, ptr %field, align 8, !dbg !73
  %call = call i64 @List.new(), !dbg !73
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 %call, ptr %field2, align 8, !dbg !73
  %default_action3 = load i64, ptr %default_action, align 8, !dbg !73
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %default_action3, ptr %field4, align 8, !dbg !73
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 0, ptr %field5, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

declare i64 @List.new()

define void @sandbox_profile_allow(ptr %0, ptr %1, i64 %2) !dbg !74 {
entry:
  %profile = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %profile, align 8, !dbg !73
  %syscall_name = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %syscall_name, align 8, !dbg !73
  %syscall_num = alloca i64, align 8, !dbg !73
  store i64 %2, ptr %syscall_num, align 8, !dbg !73
  %syscall_name1 = load ptr, ptr %syscall_name, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %syscall_name1 to i64, !dbg !78
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !78
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %call = call ptr @syscall_rule_new(ptr %a.ptr, i64 %syscall_num2, ptr null), !dbg !78
  %r.nat = ptrtoint ptr %call to i64, !dbg !78
  %rule = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %rule, align 8, !dbg !78
    #dbg_declare(ptr %rule, !76, !DIExpression(), !79)
  %profile3 = load ptr, ptr %profile, align 8, !dbg !78
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !78
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !78
  %rules = load i64, ptr %field, align 8, !dbg !78
  %call5 = call i64 @List.push(i64 %rules, i64 %r.nat), !dbg !78
  ret void, !dbg !78
}

declare i64 @List.push(i64, i64)

define void @sandbox_profile_deny(ptr %0, ptr %1, i64 %2) !dbg !80 {
entry:
  %profile = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %profile, align 8, !dbg !78
  %syscall_name = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %syscall_name, align 8, !dbg !78
  %syscall_num = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %syscall_num, align 8, !dbg !78
  %syscall_name1 = load ptr, ptr %syscall_name, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %syscall_name1 to i64, !dbg !83
  %syscall_num2 = load i64, ptr %syscall_num, align 8, !dbg !83
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %call = call ptr @syscall_rule_new(ptr %a.ptr, i64 %syscall_num2, ptr inttoptr (i64 1 to ptr)), !dbg !83
  %r.nat = ptrtoint ptr %call to i64, !dbg !83
  %rule = alloca i64, align 8, !dbg !83
  store i64 %r.nat, ptr %rule, align 8, !dbg !83
    #dbg_declare(ptr %rule, !82, !DIExpression(), !84)
  %profile3 = load ptr, ptr %profile, align 8, !dbg !83
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !83
  %rules = load i64, ptr %field, align 8, !dbg !83
  %call5 = call i64 @List.push(i64 %rules, i64 %r.nat), !dbg !83
  ret void, !dbg !83
}

define void @sandbox_profile_add_rule(ptr %0, ptr %1) !dbg !85 {
entry:
  %profile = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %profile, align 8, !dbg !83
  %rule = alloca ptr, align 8, !dbg !83
  store ptr %1, ptr %rule, align 8, !dbg !83
  %profile1 = load ptr, ptr %profile, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !83
  %rules = load i64, ptr %field, align 8, !dbg !83
  %rule2 = load ptr, ptr %rule, align 8, !dbg !83
  %v.i643 = ptrtoint ptr %rule2 to i64, !dbg !83
  %call = call i64 @List.push(i64 %rules, i64 %v.i643), !dbg !83
  ret void, !dbg !83
}

define void @sandbox_profile_set_strict(ptr %0) !dbg !86 {
entry:
  %profile = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %profile, align 8, !dbg !83
  %profile1 = load ptr, ptr %profile, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !87
  store i64 1, ptr %field, align 8, !dbg !87
  %profile2 = load ptr, ptr %profile, align 8, !dbg !88
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !88
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !88
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !88
  store i64 1, ptr %field5, align 8, !dbg !88
  ret void, !dbg !88
}

define i64 @sandbox_profile_is_allowed(ptr %0, i64 %1) !dbg !89 {
entry:
  %profile = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %profile, align 8, !dbg !88
  %syscall_num = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %syscall_num, align 8, !dbg !88
  %profile1 = load ptr, ptr %profile, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !92
  %rules = load i64, ptr %field, align 8, !dbg !92
  %call = call i64 @List.len(i64 %rules), !dbg !92
  %i = alloca i64, align 8, !dbg !92
  store i64 0, ptr %i, align 8, !dbg !92
  br label %for.cond, !dbg !92

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !92
  %cmp = icmp slt i64 %i2, %call, !dbg !92
  br i1 %cmp, label %for.body, label %for.end, !dbg !92

for.body:                                         ; preds = %for.cond
  %profile3 = load ptr, ptr %profile, align 8, !dbg !93
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !93
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !93
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !93
  %rules7 = load i64, ptr %field6, align 8, !dbg !93
  %i8 = load i64, ptr %i, align 8, !dbg !93
  %idx = call i64 @List.__index(i64 %rules7, i64 %i8), !dbg !93
  %rule = alloca i64, align 8, !dbg !93
  store i64 %idx, ptr %rule, align 8, !dbg !93
    #dbg_declare(ptr %rule, !91, !DIExpression(), !94)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !93
  %fget = call i64 @SyscallRule.__field_get_syscall_num(ptr %f.ptr), !dbg !93
  %syscall_num9 = load i64, ptr %syscall_num, align 8, !dbg !93
  %eq = icmp eq i64 %fget, %syscall_num9, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !95
  %i.next = add i64 %i.cur, 1, !dbg !95
  store i64 %i.next, ptr %i, align 8, !dbg !95
  br label %for.cond, !dbg !95

for.end:                                          ; preds = %for.cond
  %profile22 = load ptr, ptr %profile, align 8, !dbg !95
  %v.i6423 = ptrtoint ptr %profile22 to i64, !dbg !95
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !95
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !95
  %default_action = load i64, ptr %field25, align 8, !dbg !95
  %match.res26 = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res26, align 8, !dbg !95
  %tag27 = and i64 %default_action, 255, !dbg !95
  %match.cmp30 = icmp eq i64 %tag27, 0, !dbg !95
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !95

then:                                             ; preds = %for.body
  %f.ptr10 = inttoptr i64 %idx to ptr, !dbg !93
  %fget11 = call i64 @SyscallRule.__field_get_has_arg_filter(ptr %f.ptr10), !dbg !93
  %cond12 = trunc i64 %fget11 to i1, !dbg !93
  br i1 %cond12, label %then13, label %else14, !dbg !93

else:                                             ; preds = %for.body
  br label %merge, !dbg !95

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !95
  br label %for.inc, !dbg !95

then13:                                           ; preds = %then
  ret i64 2, !dbg !96

else14:                                           ; preds = %then
  br label %merge15, !dbg !96

merge15:                                          ; preds = %else14
  %f.ptr16 = inttoptr i64 %idx to ptr, !dbg !96
  %fget17 = call i64 @SyscallRule.__field_get_action(ptr %f.ptr16), !dbg !96
  %match.res = alloca i64, align 8, !dbg !96
  store i64 0, ptr %match.res, align 8, !dbg !96
  %tag = and i64 %fget17, 255, !dbg !96
  %match.cmp = icmp eq i64 %tag, 0, !dbg !96
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !96

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !95
  br label %merge, !dbg !95

match.arm:                                        ; preds = %merge15
  ret i64 0, !dbg !97

match.next:                                       ; preds = %merge15
  %match.cmp19 = icmp eq i64 %tag, 1, !dbg !97
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !97

match.arm18:                                      ; preds = %match.next
  ret i64 1, !dbg !98

match.next20:                                     ; preds = %match.next
  br label %match.arm21, !dbg !98

match.arm21:                                      ; preds = %match.next20
  ret i64 1, !dbg !95

match.end28:                                      ; No predecessors!
  %match.val33 = load i64, ptr %match.res26, align 8, !dbg !99
  ret i64 %match.val33, !dbg !99

match.arm29:                                      ; preds = %for.end
  ret i64 0, !dbg !100

match.next31:                                     ; preds = %for.end
  br label %match.arm32, !dbg !100

match.arm32:                                      ; preds = %match.next31
  ret i64 1, !dbg !99
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @sandbox_profile_rule_count(ptr %0) !dbg !101 {
entry:
  %profile = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %profile, align 8, !dbg !99
  %profile1 = load ptr, ptr %profile, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !102
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !102
  %rules = load i64, ptr %field, align 8, !dbg !102
  %call = call i64 @List.len(i64 %rules), !dbg !102
  ret i64 %call, !dbg !102
}

define i1 @sandbox_profile_has_arg_filtering(ptr %0) !dbg !103 {
entry:
  %profile = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %profile, align 8, !dbg !102
  %profile1 = load ptr, ptr %profile, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !104
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !104
  %rules = load i64, ptr %field, align 8, !dbg !104
  %call = call i64 @List.len(i64 %rules), !dbg !104
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104
  br label %for.cond, !dbg !104

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !104
  %cmp = icmp slt i64 %i2, %call, !dbg !104
  br i1 %cmp, label %for.body, label %for.end, !dbg !104

for.body:                                         ; preds = %for.cond
  %profile3 = load ptr, ptr %profile, align 8, !dbg !104
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !104
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !104
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !104
  %rules7 = load i64, ptr %field6, align 8, !dbg !104
  %i8 = load i64, ptr %i, align 8, !dbg !104
  %idx = call i64 @List.__index(i64 %rules7, i64 %i8), !dbg !104
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !104
  %fget = call i64 @SyscallRule.__field_get_has_arg_filter(ptr %f.ptr), !dbg !104
  %cond = trunc i64 %fget to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !105
  %i.next = add i64 %i.cur, 1, !dbg !105
  store i64 %i.next, ptr %i, align 8, !dbg !105
  br label %for.cond, !dbg !105

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !106

then:                                             ; preds = %for.body
  ret i1 true, !dbg !105

else:                                             ; preds = %for.body
  br label %merge, !dbg !105

merge:                                            ; preds = %else
  br label %for.inc, !dbg !105
}

define internal ptr @make_violation(i64 %0, ptr %1, i64 %2, i64 %3, ptr %4) !dbg !107 {
entry:
  %kind = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %kind, align 8, !dbg !106
  %message = alloca ptr, align 8, !dbg !106
  store ptr %1, ptr %message, align 8, !dbg !106
  %line = alloca i64, align 8, !dbg !106
  store i64 %2, ptr %line, align 8, !dbg !106
  %col = alloca i64, align 8, !dbg !106
  store i64 %3, ptr %col, align 8, !dbg !106
  %syscall_name = alloca ptr, align 8, !dbg !106
  store ptr %4, ptr %syscall_name, align 8, !dbg !106
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !108
  %kind1 = load i64, ptr %kind, align 8, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !108
  store i64 %kind1, ptr %field, align 8, !dbg !108
  %message2 = load ptr, ptr %message, align 8, !dbg !108
  %v.i64 = ptrtoint ptr %message2 to i64, !dbg !108
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !108
  store i64 %v.i64, ptr %field3, align 8, !dbg !108
  %line4 = load i64, ptr %line, align 8, !dbg !108
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !108
  store i64 %line4, ptr %field5, align 8, !dbg !108
  %col6 = load i64, ptr %col, align 8, !dbg !108
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !108
  store i64 %col6, ptr %field7, align 8, !dbg !108
  %syscall_name8 = load ptr, ptr %syscall_name, align 8, !dbg !108
  %v.i649 = ptrtoint ptr %syscall_name8 to i64, !dbg !108
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !108
  store i64 %v.i649, ptr %field10, align 8, !dbg !108
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !108
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !108
  ret ptr %ret.ptr, !dbg !108
}

define ptr @seccomp_checker_new(i64 %0) !dbg !109 {
entry:
  %platform = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %platform, align 8, !dbg !108
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %call = call i64 @List.new(), !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 %call, ptr %field, align 8, !dbg !110
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !110
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !110
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !110
  store i64 0, ptr %field2, align 8, !dbg !110
  %call3 = call i64 @List.new(), !dbg !110
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !110
  store i64 %call3, ptr %field4, align 8, !dbg !110
  %platform5 = load i64, ptr %platform, align 8, !dbg !110
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !110
  store i64 %platform5, ptr %field6, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !110
  ret ptr %ret.ptr, !dbg !110
}

define void @seccomp_checker_register_profile(ptr %0, ptr %1) !dbg !111 {
entry:
  %checker = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %checker, align 8, !dbg !110
  %profile = alloca ptr, align 8, !dbg !110
  store ptr %1, ptr %profile, align 8, !dbg !110
  %checker1 = load ptr, ptr %checker, align 8, !dbg !110
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !110
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !110
  %profiles = load i64, ptr %field, align 8, !dbg !110
  %profile2 = load ptr, ptr %profile, align 8, !dbg !110
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !110
  %call = call i64 @List.push(i64 %profiles, i64 %v.i643), !dbg !110
  ret void, !dbg !110
}

define void @seccomp_checker_activate_profile(ptr %0, ptr %1) !dbg !112 {
entry:
  %checker = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %checker, align 8, !dbg !110
  %name = alloca ptr, align 8, !dbg !110
  store ptr %1, ptr %name, align 8, !dbg !110
  %checker1 = load ptr, ptr %checker, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !113
  %profiles = load i64, ptr %field, align 8, !dbg !113
  %call = call i64 @List.len(i64 %profiles), !dbg !113
  %i = alloca i64, align 8, !dbg !113
  store i64 0, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !113
  %cmp = icmp slt i64 %i2, %call, !dbg !113
  br i1 %cmp, label %for.body, label %for.end, !dbg !113

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !113
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !113
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !113
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !113
  %profiles7 = load i64, ptr %field6, align 8, !dbg !113
  %i8 = load i64, ptr %i, align 8, !dbg !113
  %idx = call i64 @List.__index(i64 %profiles7, i64 %i8), !dbg !113
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !113
  %fget = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr), !dbg !113
  %name9 = load ptr, ptr %name, align 8, !dbg !113
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !113
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6410), !dbg !113
  %cond = trunc i64 %streq to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !114
  %i.next = add i64 %i.cur, 1, !dbg !114
  store i64 %i.next, ptr %i, align 8, !dbg !114
  br label %for.cond, !dbg !114

for.end:                                          ; preds = %for.cond
  %checker21 = load ptr, ptr %checker, align 8, !dbg !114
  %v.i6422 = ptrtoint ptr %checker21 to i64, !dbg !114
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !114
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !114
  %violations = load i64, ptr %field24, align 8, !dbg !114
  %name25 = load ptr, ptr %name, align 8, !dbg !114
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %name25), !dbg !114
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !114
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !114
  %call26 = call ptr @make_violation(ptr inttoptr (i64 1 to ptr), ptr %a.ptr, i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !114
  %call27 = call i64 @List.push(i64 %violations, i64 %r.nat), !dbg !114
  ret void, !dbg !114

then:                                             ; preds = %for.body
  %name11 = load ptr, ptr %name, align 8, !dbg !115
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !115
  %checker13 = load ptr, ptr %checker, align 8, !dbg !115
  %v.i6414 = ptrtoint ptr %checker13 to i64, !dbg !115
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !115
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !115
  store i64 %v.i6412, ptr %field16, align 8, !dbg !115
  %checker17 = load ptr, ptr %checker, align 8, !dbg !116
  %v.i6418 = ptrtoint ptr %checker17 to i64, !dbg !116
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !116
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !116
  store i64 1, ptr %field20, align 8, !dbg !116
  ret void, !dbg !114

else:                                             ; preds = %for.body
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  br label %for.inc, !dbg !114
}

declare ptr @__vela_string_concat(ptr, ptr)

define void @seccomp_checker_deactivate(ptr %0) !dbg !117 {
entry:
  %checker = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %checker, align 8, !dbg !114
  %checker1 = load ptr, ptr %checker, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !118
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !118
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !118
  %checker2 = load ptr, ptr %checker, align 8, !dbg !119
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !119
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !119
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !119
  store i64 0, ptr %field5, align 8, !dbg !119
  ret void, !dbg !119
}

define internal i64 @find_active_profile(ptr %0) !dbg !120 {
entry:
  %checker = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %checker, align 8, !dbg !119
  %checker1 = load ptr, ptr %checker, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !119
  %has_active = load i64, ptr %field, align 8, !dbg !119
  %not.cmp = icmp eq i64 %has_active, 0, !dbg !119
  %not = zext i1 %not.cmp to i64, !dbg !119
  %cond = trunc i64 %not to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  ret i64 9999, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %checker2 = load ptr, ptr %checker, align 8, !dbg !122
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !122
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !122
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !122
  %profiles = load i64, ptr %field5, align 8, !dbg !122
  %call = call i64 @List.len(i64 %profiles), !dbg !122
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
  br label %for.cond, !dbg !122

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !122
  %cmp = icmp slt i64 %i6, %call, !dbg !122
  br i1 %cmp, label %for.body, label %for.end, !dbg !122

for.body:                                         ; preds = %for.cond
  %checker7 = load ptr, ptr %checker, align 8, !dbg !122
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !122
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !122
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !122
  %profiles11 = load i64, ptr %field10, align 8, !dbg !122
  %i12 = load i64, ptr %i, align 8, !dbg !122
  %idx = call i64 @List.__index(i64 %profiles11, i64 %i12), !dbg !122
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !122
  %fget = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr), !dbg !122
  %checker13 = load ptr, ptr %checker, align 8, !dbg !122
  %v.i6414 = ptrtoint ptr %checker13 to i64, !dbg !122
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !122
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !122
  %active_profile = load i64, ptr %field16, align 8, !dbg !122
  %streq = call i64 @str_eq(i64 %fget, i64 %active_profile), !dbg !122
  %cond17 = trunc i64 %streq to i1, !dbg !122
  br i1 %cond17, label %then18, label %else19, !dbg !122

for.inc:                                          ; preds = %merge20
  %i.cur = load i64, ptr %i, align 8, !dbg !123
  %i.next = add i64 %i.cur, 1, !dbg !123
  store i64 %i.next, ptr %i, align 8, !dbg !123
  br label %for.cond, !dbg !123

for.end:                                          ; preds = %for.cond
  ret i64 9999, !dbg !124

then18:                                           ; preds = %for.body
  %i21 = load i64, ptr %i, align 8, !dbg !123
  ret i64 %i21, !dbg !123

else19:                                           ; preds = %for.body
  br label %merge20, !dbg !123

merge20:                                          ; preds = %else19
  br label %for.inc, !dbg !123
}

define void @seccomp_checker_check_syscall(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) !dbg !125 {
entry:
  %checker = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %checker, align 8, !dbg !124
  %syscall_name = alloca ptr, align 8, !dbg !124
  store ptr %1, ptr %syscall_name, align 8, !dbg !124
  %syscall_num = alloca i64, align 8, !dbg !124
  store i64 %2, ptr %syscall_num, align 8, !dbg !124
  %line = alloca i64, align 8, !dbg !124
  store i64 %3, ptr %line, align 8, !dbg !124
  %col = alloca i64, align 8, !dbg !124
  store i64 %4, ptr %col, align 8, !dbg !124
  %checker1 = load ptr, ptr %checker, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !124
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !124
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !124
  %has_active = load i64, ptr %field, align 8, !dbg !124
  %not.cmp = icmp eq i64 %has_active, 0, !dbg !124
  %not = zext i1 %not.cmp to i64, !dbg !124
  %cond = trunc i64 %not to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !124
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !124
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !124
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !124
  %violations = load i64, ptr %field5, align 8, !dbg !124
  %syscall_name6 = load ptr, ptr %syscall_name, align 8, !dbg !124
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %syscall_name6), !dbg !124
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !124
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !124
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !124
  %line9 = load i64, ptr %line, align 8, !dbg !124
  %col10 = load i64, ptr %col, align 8, !dbg !124
  %syscall_name11 = load ptr, ptr %syscall_name, align 8, !dbg !124
  %v.i6412 = ptrtoint ptr %syscall_name11 to i64, !dbg !124
  %a.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !124
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !124
  %call = call ptr @make_violation(ptr inttoptr (i64 1 to ptr), ptr %a.ptr, i64 %line9, i64 %col10, ptr %a.ptr13), !dbg !124
  %r.nat = ptrtoint ptr %call to i64, !dbg !124
  %call14 = call i64 @List.push(i64 %violations, i64 %r.nat), !dbg !124
  ret void, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %checker15 = load ptr, ptr %checker, align 8, !dbg !132
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !132
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !132
  %call18 = call i64 @find_active_profile(ptr %a.ptr17), !dbg !132
  %idx = alloca i64, align 8, !dbg !132
  store i64 %call18, ptr %idx, align 8, !dbg !132
    #dbg_declare(ptr %idx, !127, !DIExpression(), !133)
  %eq = icmp eq i64 %call18, 9999, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !132
  br i1 %cond19, label %then20, label %else21, !dbg !132

then20:                                           ; preds = %merge
  %checker23 = load ptr, ptr %checker, align 8, !dbg !132
  %v.i6424 = ptrtoint ptr %checker23 to i64, !dbg !132
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !132
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !132
  %violations27 = load i64, ptr %field26, align 8, !dbg !132
  %line28 = load i64, ptr %line, align 8, !dbg !132
  %col29 = load i64, ptr %col, align 8, !dbg !132
  %syscall_name30 = load ptr, ptr %syscall_name, align 8, !dbg !132
  %v.i6431 = ptrtoint ptr %syscall_name30 to i64, !dbg !132
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !132
  %call33 = call ptr @make_violation(ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), i64 %line28, i64 %col29, ptr %a.ptr32), !dbg !132
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !132
  %call35 = call i64 @List.push(i64 %violations27, i64 %r.nat34), !dbg !132
  ret void, !dbg !134

else21:                                           ; preds = %merge
  br label %merge22, !dbg !134

merge22:                                          ; preds = %else21
  %checker36 = load ptr, ptr %checker, align 8, !dbg !135
  %v.i6437 = ptrtoint ptr %checker36 to i64, !dbg !135
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !135
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !135
  %profiles = load i64, ptr %field39, align 8, !dbg !135
  %idx40 = call i64 @List.__index(i64 %profiles, i64 %call18), !dbg !135
  %profile = alloca i64, align 8, !dbg !135
  store i64 %idx40, ptr %profile, align 8, !dbg !135
    #dbg_declare(ptr %profile, !128, !DIExpression(), !136)
  %syscall_num41 = load i64, ptr %syscall_num, align 8, !dbg !137
  %a.ptr42 = inttoptr i64 %idx40 to ptr, !dbg !137
  %call43 = call i64 @sandbox_profile_is_allowed(ptr %a.ptr42, i64 %syscall_num41), !dbg !137
  %result = alloca i64, align 8, !dbg !137
  store i64 %call43, ptr %result, align 8, !dbg !137
    #dbg_declare(ptr %result, !129, !DIExpression(), !138)
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %call43, 255, !dbg !137
  %match.cmp = icmp eq i64 %tag, 1, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.arm79, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  ret void, !dbg !139

match.arm:                                        ; preds = %merge22
  %f.ptr = inttoptr i64 %idx40 to ptr, !dbg !139
  %fget = call i64 @SandboxProfile.__field_get_default_action(ptr %f.ptr), !dbg !139
  %a.ptr44 = inttoptr i64 %fget to ptr, !dbg !139
  %call45 = call ptr @syscall_action_name(ptr %a.ptr44), !dbg !139
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !139
  %action_name = alloca i64, align 8, !dbg !139
  store i64 %r.nat46, ptr %action_name, align 8, !dbg !139
    #dbg_declare(ptr %action_name, !130, !DIExpression(), !140)
  %checker47 = load ptr, ptr %checker, align 8, !dbg !139
  %v.i6448 = ptrtoint ptr %checker47 to i64, !dbg !139
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !139
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !139
  %violations51 = load i64, ptr %field50, align 8, !dbg !139
  %syscall_name52 = load ptr, ptr %syscall_name, align 8, !dbg !139
  %concat53 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %syscall_name52), !dbg !139
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !139
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !139
  %syscall_num57 = load i64, ptr %syscall_num, align 8, !dbg !139
  %istr = call ptr @__vela_i64_to_string(i64 %syscall_num57), !dbg !139
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !139
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 %istr.i64), !dbg !139
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !139
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !139
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !139
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !139
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 %r.nat46), !dbg !139
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !139
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !139
  %line70 = load i64, ptr %line, align 8, !dbg !139
  %col71 = load i64, ptr %col, align 8, !dbg !139
  %syscall_name72 = load ptr, ptr %syscall_name, align 8, !dbg !139
  %v.i6473 = ptrtoint ptr %syscall_name72 to i64, !dbg !139
  %a.ptr74 = inttoptr i64 %concat.i6469 to ptr, !dbg !139
  %a.ptr75 = inttoptr i64 %v.i6473 to ptr, !dbg !139
  %call76 = call ptr @make_violation(ptr null, ptr %a.ptr74, i64 %line70, i64 %col71, ptr %a.ptr75), !dbg !139
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !139
  %call78 = call i64 @List.push(i64 %violations51, i64 %r.nat77), !dbg !139
  store i64 %call78, ptr %match.res, align 8, !dbg !139
  br label %match.end, !dbg !139

match.next:                                       ; preds = %merge22
  br label %match.arm79, !dbg !139

match.arm79:                                      ; preds = %match.next
  br label %match.end, !dbg !139
}

declare ptr @__vela_i64_to_string(i64)

define void @seccomp_checker_validate(ptr %0) !dbg !141 {
entry:
  %checker = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %checker, align 8, !dbg !139
  %checker1 = load ptr, ptr %checker, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !148
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !148
  %profiles = load i64, ptr %field, align 8, !dbg !148
  %call = call i64 @List.len(i64 %profiles), !dbg !148
  %i = alloca i64, align 8, !dbg !148
  store i64 0, ptr %i, align 8, !dbg !148
  br label %for.cond, !dbg !148

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !148
  %cmp = icmp slt i64 %i2, %call, !dbg !148
  br i1 %cmp, label %for.body, label %for.end, !dbg !148

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !149
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !149
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !149
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !149
  %profiles7 = load i64, ptr %field6, align 8, !dbg !149
  %call8 = call i64 @List.len(i64 %profiles7), !dbg !149
  %j = alloca i64, align 8, !dbg !149
  store i64 0, ptr %j, align 8, !dbg !149
  br label %for.cond9, !dbg !149

for.inc:                                          ; preds = %for.end12
  %i.cur52 = load i64, ptr %i, align 8, !dbg !150
  %i.next53 = add i64 %i.cur52, 1, !dbg !150
  store i64 %i.next53, ptr %i, align 8, !dbg !150
  br label %for.cond, !dbg !150

for.end:                                          ; preds = %for.cond
  %checker54 = load ptr, ptr %checker, align 8, !dbg !151
  %v.i6455 = ptrtoint ptr %checker54 to i64, !dbg !151
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !151
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !151
  %profiles58 = load i64, ptr %field57, align 8, !dbg !151
  %call59 = call i64 @List.len(i64 %profiles58), !dbg !151
  %pi = alloca i64, align 8, !dbg !151
  store i64 0, ptr %pi, align 8, !dbg !151
  br label %for.cond60, !dbg !151

for.cond9:                                        ; preds = %for.inc11, %for.body
  %i13 = load i64, ptr %j, align 8, !dbg !149
  %cmp14 = icmp slt i64 %i13, %call8, !dbg !149
  br i1 %cmp14, label %for.body10, label %for.end12, !dbg !149

for.body10:                                       ; preds = %for.cond9
  %j15 = load i64, ptr %j, align 8, !dbg !149
  %i16 = load i64, ptr %i, align 8, !dbg !149
  %gt = icmp sgt i64 %j15, %i16, !dbg !149
  %gt.i64 = zext i1 %gt to i64, !dbg !149
  %cond = trunc i64 %gt.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

for.inc11:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !150
  %i.next = add i64 %i.cur, 1, !dbg !150
  store i64 %i.next, ptr %j, align 8, !dbg !150
  br label %for.cond9, !dbg !150

for.end12:                                        ; preds = %for.cond9
  br label %for.inc, !dbg !150

then:                                             ; preds = %for.body10
  %checker17 = load ptr, ptr %checker, align 8, !dbg !149
  %v.i6418 = ptrtoint ptr %checker17 to i64, !dbg !149
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !149
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !149
  %profiles21 = load i64, ptr %field20, align 8, !dbg !149
  %i22 = load i64, ptr %i, align 8, !dbg !149
  %idx = call i64 @List.__index(i64 %profiles21, i64 %i22), !dbg !149
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !149
  %fget = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr), !dbg !149
  %checker23 = load ptr, ptr %checker, align 8, !dbg !149
  %v.i6424 = ptrtoint ptr %checker23 to i64, !dbg !149
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !149
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !149
  %profiles27 = load i64, ptr %field26, align 8, !dbg !149
  %j28 = load i64, ptr %j, align 8, !dbg !149
  %idx29 = call i64 @List.__index(i64 %profiles27, i64 %j28), !dbg !149
  %f.ptr30 = inttoptr i64 %idx29 to ptr, !dbg !149
  %fget31 = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr30), !dbg !149
  %streq = call i64 @str_eq(i64 %fget, i64 %fget31), !dbg !149
  %cond32 = trunc i64 %streq to i1, !dbg !149
  br i1 %cond32, label %then33, label %else34, !dbg !149

else:                                             ; preds = %for.body10
  br label %merge, !dbg !150

merge:                                            ; preds = %else, %merge35
  %ifval51 = phi i64 [ %ifval, %merge35 ], [ 0, %else ], !dbg !150
  br label %for.inc11, !dbg !150

then33:                                           ; preds = %then
  %checker36 = load ptr, ptr %checker, align 8, !dbg !150
  %v.i6437 = ptrtoint ptr %checker36 to i64, !dbg !150
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !150
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !150
  %profiles40 = load i64, ptr %field39, align 8, !dbg !150
  %i41 = load i64, ptr %i, align 8, !dbg !150
  %idx42 = call i64 @List.__index(i64 %profiles40, i64 %i41), !dbg !150
  %f.ptr43 = inttoptr i64 %idx42 to ptr, !dbg !150
  %fget44 = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr43), !dbg !150
  %pname = alloca i64, align 8, !dbg !150
  store i64 %fget44, ptr %pname, align 8, !dbg !150
    #dbg_declare(ptr %pname, !143, !DIExpression(), !152)
  %checker45 = load ptr, ptr %checker, align 8, !dbg !150
  %v.i6446 = ptrtoint ptr %checker45 to i64, !dbg !150
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !150
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !150
  %violations = load i64, ptr %field48, align 8, !dbg !150
  %istr = call ptr @__vela_i64_to_string(i64 %fget44), !dbg !150
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !150
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !150
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !150
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !150
  %call49 = call ptr @make_violation(ptr inttoptr (i64 2 to ptr), ptr %a.ptr, i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !150
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !150
  %call50 = call i64 @List.push(i64 %violations, i64 %r.nat), !dbg !150
  br label %merge35, !dbg !150

else34:                                           ; preds = %then
  br label %merge35, !dbg !150

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %call50, %then33 ], [ 0, %else34 ], !dbg !150
  br label %merge, !dbg !150

for.cond60:                                       ; preds = %for.inc62, %for.end
  %i64 = load i64, ptr %pi, align 8, !dbg !151
  %cmp65 = icmp slt i64 %i64, %call59, !dbg !151
  br i1 %cmp65, label %for.body61, label %for.end63, !dbg !151

for.body61:                                       ; preds = %for.cond60
  %checker66 = load ptr, ptr %checker, align 8, !dbg !153
  %v.i6467 = ptrtoint ptr %checker66 to i64, !dbg !153
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !153
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !153
  %profiles70 = load i64, ptr %field69, align 8, !dbg !153
  %pi71 = load i64, ptr %pi, align 8, !dbg !153
  %idx72 = call i64 @List.__index(i64 %profiles70, i64 %pi71), !dbg !153
  %prof = alloca i64, align 8, !dbg !153
  store i64 %idx72, ptr %prof, align 8, !dbg !153
    #dbg_declare(ptr %prof, !144, !DIExpression(), !154)
  %f.ptr73 = inttoptr i64 %idx72 to ptr, !dbg !155
  %fget74 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr73), !dbg !155
  %call75 = call i64 @List.len(i64 %fget74), !dbg !155
  %ri = alloca i64, align 8, !dbg !155
  store i64 0, ptr %ri, align 8, !dbg !155
  br label %for.cond76, !dbg !155

for.inc62:                                        ; preds = %for.end79
  %i.cur201 = load i64, ptr %pi, align 8, !dbg !156
  %i.next202 = add i64 %i.cur201, 1, !dbg !156
  store i64 %i.next202, ptr %pi, align 8, !dbg !156
  br label %for.cond60, !dbg !156

for.end63:                                        ; preds = %for.cond60
  %checker203 = load ptr, ptr %checker, align 8, !dbg !156
  %v.i64204 = ptrtoint ptr %checker203 to i64, !dbg !156
  %s.ptr205 = inttoptr i64 %v.i64204 to ptr, !dbg !156
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 4, !dbg !156
  %platform = load i64, ptr %field206, align 8, !dbg !156
  %match.res = alloca i64, align 8, !dbg !156
  store i64 0, ptr %match.res, align 8, !dbg !156
  %tag = and i64 %platform, 255, !dbg !156
  %match.cmp = icmp eq i64 %tag, 0, !dbg !156
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !156

for.cond76:                                       ; preds = %for.inc78, %for.body61
  %i80 = load i64, ptr %ri, align 8, !dbg !155
  %cmp81 = icmp slt i64 %i80, %call75, !dbg !155
  br i1 %cmp81, label %for.body77, label %for.end79, !dbg !155

for.body77:                                       ; preds = %for.cond76
  %f.ptr82 = inttoptr i64 %idx72 to ptr, !dbg !157
  %fget83 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr82), !dbg !157
  %call84 = call i64 @List.len(i64 %fget83), !dbg !157
  %rj = alloca i64, align 8, !dbg !157
  store i64 0, ptr %rj, align 8, !dbg !157
  br label %for.cond85, !dbg !157

for.inc78:                                        ; preds = %for.end88
  %i.cur199 = load i64, ptr %ri, align 8, !dbg !156
  %i.next200 = add i64 %i.cur199, 1, !dbg !156
  store i64 %i.next200, ptr %ri, align 8, !dbg !156
  br label %for.cond76, !dbg !156

for.end79:                                        ; preds = %for.cond76
  br label %for.inc62, !dbg !156

for.cond85:                                       ; preds = %for.inc87, %for.body77
  %i89 = load i64, ptr %rj, align 8, !dbg !157
  %cmp90 = icmp slt i64 %i89, %call84, !dbg !157
  br i1 %cmp90, label %for.body86, label %for.end88, !dbg !157

for.body86:                                       ; preds = %for.cond85
  %rj91 = load i64, ptr %rj, align 8, !dbg !157
  %ri92 = load i64, ptr %ri, align 8, !dbg !157
  %gt93 = icmp sgt i64 %rj91, %ri92, !dbg !157
  %gt.i6494 = zext i1 %gt93 to i64, !dbg !157
  %cond95 = trunc i64 %gt.i6494 to i1, !dbg !157
  br i1 %cond95, label %then96, label %else97, !dbg !157

for.inc87:                                        ; preds = %merge98
  %i.cur197 = load i64, ptr %rj, align 8, !dbg !156
  %i.next198 = add i64 %i.cur197, 1, !dbg !156
  store i64 %i.next198, ptr %rj, align 8, !dbg !156
  br label %for.cond85, !dbg !156

for.end88:                                        ; preds = %for.cond85
  br label %for.inc78, !dbg !156

then96:                                           ; preds = %for.body86
  %f.ptr99 = inttoptr i64 %idx72 to ptr, !dbg !157
  %fget100 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr99), !dbg !157
  %ri101 = load i64, ptr %ri, align 8, !dbg !157
  %idx102 = call i64 @List.__index(i64 %fget100, i64 %ri101), !dbg !157
  %f.ptr103 = inttoptr i64 %idx102 to ptr, !dbg !157
  %fget104 = call i64 @SyscallRule.__field_get_syscall_num(ptr %f.ptr103), !dbg !157
  %f.ptr105 = inttoptr i64 %idx72 to ptr, !dbg !157
  %fget106 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr105), !dbg !157
  %rj107 = load i64, ptr %rj, align 8, !dbg !157
  %idx108 = call i64 @List.__index(i64 %fget106, i64 %rj107), !dbg !157
  %f.ptr109 = inttoptr i64 %idx108 to ptr, !dbg !157
  %fget110 = call i64 @SyscallRule.__field_get_syscall_num(ptr %f.ptr109), !dbg !157
  %eq = icmp eq i64 %fget104, %fget110, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond111 = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond111, label %then112, label %else113, !dbg !157

else97:                                           ; preds = %for.body86
  br label %merge98, !dbg !156

merge98:                                          ; preds = %else97, %merge114
  %ifval196 = phi i64 [ %ifval195, %merge114 ], [ 0, %else97 ], !dbg !156
  br label %for.inc87, !dbg !156

then112:                                          ; preds = %then96
  %f.ptr115 = inttoptr i64 %idx72 to ptr, !dbg !157
  %fget116 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr115), !dbg !157
  %ri117 = load i64, ptr %ri, align 8, !dbg !157
  %idx118 = call i64 @List.__index(i64 %fget116, i64 %ri117), !dbg !157
  %f.ptr119 = inttoptr i64 %idx118 to ptr, !dbg !157
  %fget120 = call i64 @SyscallRule.__field_get_has_arg_filter(ptr %f.ptr119), !dbg !157
  %not.cmp = icmp eq i64 %fget120, 0, !dbg !157
  %not = zext i1 %not.cmp to i64, !dbg !157
  %cond121 = trunc i64 %not to i1, !dbg !157
  br i1 %cond121, label %then122, label %else123, !dbg !157

else113:                                          ; preds = %then96
  br label %merge114, !dbg !156

merge114:                                         ; preds = %else113, %merge124
  %ifval195 = phi i64 [ %ifval194, %merge124 ], [ 0, %else113 ], !dbg !156
  br label %merge98, !dbg !156

then122:                                          ; preds = %then112
  %f.ptr125 = inttoptr i64 %idx72 to ptr, !dbg !157
  %fget126 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr125), !dbg !157
  %rj127 = load i64, ptr %rj, align 8, !dbg !157
  %idx128 = call i64 @List.__index(i64 %fget126, i64 %rj127), !dbg !157
  %f.ptr129 = inttoptr i64 %idx128 to ptr, !dbg !157
  %fget130 = call i64 @SyscallRule.__field_get_has_arg_filter(ptr %f.ptr129), !dbg !157
  %not.cmp131 = icmp eq i64 %fget130, 0, !dbg !157
  %not132 = zext i1 %not.cmp131 to i64, !dbg !157
  %cond133 = trunc i64 %not132 to i1, !dbg !157
  br i1 %cond133, label %then134, label %else135, !dbg !157

else123:                                          ; preds = %then112
  br label %merge124, !dbg !156

merge124:                                         ; preds = %else123, %merge136
  %ifval194 = phi i64 [ %ifval193, %merge136 ], [ 0, %else123 ], !dbg !156
  br label %merge114, !dbg !156

then134:                                          ; preds = %then122
  %f.ptr137 = inttoptr i64 %idx72 to ptr, !dbg !158
  %fget138 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr137), !dbg !158
  %ri139 = load i64, ptr %ri, align 8, !dbg !158
  %idx140 = call i64 @List.__index(i64 %fget138, i64 %ri139), !dbg !158
  %f.ptr141 = inttoptr i64 %idx140 to ptr, !dbg !158
  %fget142 = call i64 @SyscallRule.__field_get_action(ptr %f.ptr141), !dbg !158
  %a.ptr143 = inttoptr i64 %fget142 to ptr, !dbg !158
  %call144 = call ptr @syscall_action_name(ptr %a.ptr143), !dbg !158
  %r.nat145 = ptrtoint ptr %call144 to i64, !dbg !158
  %a_act = alloca i64, align 8, !dbg !158
  store i64 %r.nat145, ptr %a_act, align 8, !dbg !158
    #dbg_declare(ptr %a_act, !145, !DIExpression(), !159)
  %f.ptr146 = inttoptr i64 %idx72 to ptr, !dbg !160
  %fget147 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr146), !dbg !160
  %rj148 = load i64, ptr %rj, align 8, !dbg !160
  %idx149 = call i64 @List.__index(i64 %fget147, i64 %rj148), !dbg !160
  %f.ptr150 = inttoptr i64 %idx149 to ptr, !dbg !160
  %fget151 = call i64 @SyscallRule.__field_get_action(ptr %f.ptr150), !dbg !160
  %a.ptr152 = inttoptr i64 %fget151 to ptr, !dbg !160
  %call153 = call ptr @syscall_action_name(ptr %a.ptr152), !dbg !160
  %r.nat154 = ptrtoint ptr %call153 to i64, !dbg !160
  %b_act = alloca i64, align 8, !dbg !160
  store i64 %r.nat154, ptr %b_act, align 8, !dbg !160
    #dbg_declare(ptr %b_act, !146, !DIExpression(), !161)
  %streq155 = call i64 @str_eq(i64 %r.nat145, i64 %r.nat154), !dbg !160
  %strne.cmp = icmp eq i64 %streq155, 0, !dbg !160
  %strne = zext i1 %strne.cmp to i64, !dbg !160
  %cond156 = trunc i64 %strne to i1, !dbg !160
  br i1 %cond156, label %then157, label %else158, !dbg !160

else135:                                          ; preds = %then122
  br label %merge136, !dbg !156

merge136:                                         ; preds = %else135, %merge159
  %ifval193 = phi i64 [ %ifval192, %merge159 ], [ 0, %else135 ], !dbg !156
  br label %merge124, !dbg !156

then157:                                          ; preds = %then134
  %f.ptr160 = inttoptr i64 %idx72 to ptr, !dbg !156
  %fget161 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr160), !dbg !156
  %ri162 = load i64, ptr %ri, align 8, !dbg !156
  %idx163 = call i64 @List.__index(i64 %fget161, i64 %ri162), !dbg !156
  %f.ptr164 = inttoptr i64 %idx163 to ptr, !dbg !156
  %fget165 = call i64 @SeccompViolation.__field_get_syscall_name(ptr %f.ptr164), !dbg !156
  %sname = alloca i64, align 8, !dbg !156
  store i64 %fget165, ptr %sname, align 8, !dbg !156
    #dbg_declare(ptr %sname, !147, !DIExpression(), !162)
  %checker166 = load ptr, ptr %checker, align 8, !dbg !156
  %v.i64167 = ptrtoint ptr %checker166 to i64, !dbg !156
  %s.ptr168 = inttoptr i64 %v.i64167 to ptr, !dbg !156
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr168, i32 0, i32 3, !dbg !156
  %violations170 = load i64, ptr %field169, align 8, !dbg !156
  %istr171 = call ptr @__vela_i64_to_string(i64 %fget165), !dbg !156
  %istr.i64172 = ptrtoint ptr %istr171 to i64, !dbg !156
  %concat173 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %istr.i64172), !dbg !156
  %concat.i64174 = ptrtoint ptr %concat173 to i64, !dbg !156
  %concat175 = call ptr @__vela_string_concat(i64 %concat.i64174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !156
  %concat.i64176 = ptrtoint ptr %concat175 to i64, !dbg !156
  %concat177 = call ptr @__vela_string_concat(i64 %concat.i64176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !156
  %concat.i64178 = ptrtoint ptr %concat177 to i64, !dbg !156
  %concat179 = call ptr @__vela_string_concat(i64 %concat.i64178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !156
  %concat.i64180 = ptrtoint ptr %concat179 to i64, !dbg !156
  %concat181 = call ptr @__vela_string_concat(i64 %concat.i64180, i64 %r.nat145), !dbg !156
  %concat.i64182 = ptrtoint ptr %concat181 to i64, !dbg !156
  %concat183 = call ptr @__vela_string_concat(i64 %concat.i64182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !156
  %concat.i64184 = ptrtoint ptr %concat183 to i64, !dbg !156
  %concat185 = call ptr @__vela_string_concat(i64 %concat.i64184, i64 %r.nat154), !dbg !156
  %concat.i64186 = ptrtoint ptr %concat185 to i64, !dbg !156
  %a.ptr187 = inttoptr i64 %concat.i64186 to ptr, !dbg !156
  %a.ptr188 = inttoptr i64 %fget165 to ptr, !dbg !156
  %call189 = call ptr @make_violation(ptr inttoptr (i64 2 to ptr), ptr %a.ptr187, i64 0, i64 0, ptr %a.ptr188), !dbg !156
  %r.nat190 = ptrtoint ptr %call189 to i64, !dbg !156
  %call191 = call i64 @List.push(i64 %violations170, i64 %r.nat190), !dbg !156
  br label %merge159, !dbg !156

else158:                                          ; preds = %then134
  br label %merge159, !dbg !156

merge159:                                         ; preds = %else158, %then157
  %ifval192 = phi i64 [ %call191, %then157 ], [ 0, %else158 ], !dbg !156
  br label %merge136, !dbg !156

match.end:                                        ; preds = %match.arm221, %match.next212, %match.arm210, %match.arm207, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !156
  ret void, !dbg !156

match.arm:                                        ; preds = %for.end63
  br label %match.end, !dbg !156

match.next:                                       ; preds = %for.end63
  %match.cmp208 = icmp eq i64 %tag, 1, !dbg !156
  br i1 %match.cmp208, label %match.arm207, label %match.next209, !dbg !156

match.arm207:                                     ; preds = %match.next
  br label %match.end, !dbg !156

match.next209:                                    ; preds = %match.next
  %match.cmp211 = icmp eq i64 %tag, 2, !dbg !156
  br i1 %match.cmp211, label %match.arm210, label %match.next212, !dbg !156

match.arm210:                                     ; preds = %match.next209
  %checker213 = load ptr, ptr %checker, align 8, !dbg !156
  %v.i64214 = ptrtoint ptr %checker213 to i64, !dbg !156
  %s.ptr215 = inttoptr i64 %v.i64214 to ptr, !dbg !156
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 3, !dbg !156
  %violations217 = load i64, ptr %field216, align 8, !dbg !156
  %call218 = call ptr @make_violation(ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !156
  %r.nat219 = ptrtoint ptr %call218 to i64, !dbg !156
  %call220 = call i64 @List.push(i64 %violations217, i64 %r.nat219), !dbg !156
  store i64 %call220, ptr %match.res, align 8, !dbg !156
  br label %match.end, !dbg !156

match.next212:                                    ; preds = %match.next209
  %match.cmp222 = icmp eq i64 %tag, 3, !dbg !156
  br i1 %match.cmp222, label %match.arm221, label %match.end, !dbg !156

match.arm221:                                     ; preds = %match.next212
  %checker223 = load ptr, ptr %checker, align 8, !dbg !156
  %v.i64224 = ptrtoint ptr %checker223 to i64, !dbg !156
  %s.ptr225 = inttoptr i64 %v.i64224 to ptr, !dbg !156
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr225, i32 0, i32 3, !dbg !156
  %violations227 = load i64, ptr %field226, align 8, !dbg !156
  %call228 = call ptr @make_violation(ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [66 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), i64 0, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !156
  %r.nat229 = ptrtoint ptr %call228 to i64, !dbg !156
  %call230 = call i64 @List.push(i64 %violations227, i64 %r.nat229), !dbg !156
  store i64 %call230, ptr %match.res, align 8, !dbg !156
  br label %match.end, !dbg !156
}

define ptr @seccomp_checker_get_filter(ptr %0, ptr %1) !dbg !163 {
entry:
  %checker = alloca ptr, align 8, !dbg !156
  store ptr %0, ptr %checker, align 8, !dbg !156
  %profile_name = alloca ptr, align 8, !dbg !156
  store ptr %1, ptr %profile_name, align 8, !dbg !156
  %checker1 = load ptr, ptr %checker, align 8, !dbg !167
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !167
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !167
  %profiles = load i64, ptr %field, align 8, !dbg !167
  %call = call i64 @List.len(i64 %profiles), !dbg !167
  %i = alloca i64, align 8, !dbg !167
  store i64 0, ptr %i, align 8, !dbg !167
  br label %for.cond, !dbg !167

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !167
  %cmp = icmp slt i64 %i2, %call, !dbg !167
  br i1 %cmp, label %for.body, label %for.end, !dbg !167

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !167
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !167
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !167
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !167
  %profiles7 = load i64, ptr %field6, align 8, !dbg !167
  %i8 = load i64, ptr %i, align 8, !dbg !167
  %idx = call i64 @List.__index(i64 %profiles7, i64 %i8), !dbg !167
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !167
  %fget = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr), !dbg !167
  %profile_name9 = load ptr, ptr %profile_name, align 8, !dbg !167
  %v.i6410 = ptrtoint ptr %profile_name9 to i64, !dbg !167
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6410), !dbg !167
  %cond = trunc i64 %streq to i1, !dbg !167
  br i1 %cond, label %then, label %else, !dbg !167

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !168
  %i.next = add i64 %i.cur, 1, !dbg !168
  store i64 %i.next, ptr %i, align 8, !dbg !168
  br label %for.cond, !dbg !168

for.end:                                          ; preds = %for.cond
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !169
  %profile_name38 = load ptr, ptr %profile_name, align 8, !dbg !169
  %v.i6439 = ptrtoint ptr %profile_name38 to i64, !dbg !169
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !169
  store i64 %v.i6439, ptr %field40, align 8, !dbg !169
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !169
  store i64 0, ptr %field41, align 8, !dbg !169
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !169
  store i64 0, ptr %field42, align 8, !dbg !169
  %checker43 = load ptr, ptr %checker, align 8, !dbg !169
  %v.i6444 = ptrtoint ptr %checker43 to i64, !dbg !169
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !169
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !169
  %platform47 = load i64, ptr %field46, align 8, !dbg !169
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 3, !dbg !169
  store i64 %platform47, ptr %field48, align 8, !dbg !169
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 4, !dbg !169
  store i64 0, ptr %field49, align 8, !dbg !169
  %struct.i6450 = ptrtoint ptr %struct37 to i64, !dbg !169
  %ret.ptr51 = inttoptr i64 %struct.i6450 to ptr, !dbg !169
  ret ptr %ret.ptr51, !dbg !169

then:                                             ; preds = %for.body
  %checker11 = load ptr, ptr %checker, align 8, !dbg !170
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !170
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !170
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !170
  %profiles15 = load i64, ptr %field14, align 8, !dbg !170
  %i16 = load i64, ptr %i, align 8, !dbg !170
  %idx17 = call i64 @List.__index(i64 %profiles15, i64 %i16), !dbg !170
  %profile = alloca i64, align 8, !dbg !170
  store i64 %idx17, ptr %profile, align 8, !dbg !170
    #dbg_declare(ptr %profile, !165, !DIExpression(), !171)
  %has_deny = alloca i64, align 8, !dbg !172
  store i64 0, ptr %has_deny, align 8, !dbg !172
    #dbg_declare(ptr %has_deny, !166, !DIExpression(), !173)
  %f.ptr18 = inttoptr i64 %idx17 to ptr, !dbg !172
  %fget19 = call i64 @SandboxProfile.__field_get_default_action(ptr %f.ptr18), !dbg !172
  %match.res = alloca i64, align 8, !dbg !172
  store i64 0, ptr %match.res, align 8, !dbg !172
  %tag = and i64 %fget19, 255, !dbg !172
  %match.cmp = icmp eq i64 %tag, 1, !dbg !172
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !172

else:                                             ; preds = %for.body
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  br label %for.inc, !dbg !168

match.end:                                        ; preds = %match.arm20, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !174
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !168
  %f.ptr21 = inttoptr i64 %idx17 to ptr, !dbg !168
  %fget22 = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr21), !dbg !168
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !168
  store i64 %fget22, ptr %field23, align 8, !dbg !168
  %f.ptr24 = inttoptr i64 %idx17 to ptr, !dbg !168
  %fget25 = call i64 @SandboxProfile.__field_get_rules(ptr %f.ptr24), !dbg !168
  %call26 = call i64 @List.len(i64 %fget25), !dbg !168
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !168
  store i64 %call26, ptr %field27, align 8, !dbg !168
  %has_deny28 = load i64, ptr %has_deny, align 8, !dbg !168
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !168
  store i64 %has_deny28, ptr %field29, align 8, !dbg !168
  %checker30 = load ptr, ptr %checker, align 8, !dbg !168
  %v.i6431 = ptrtoint ptr %checker30 to i64, !dbg !168
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !168
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 4, !dbg !168
  %platform = load i64, ptr %field33, align 8, !dbg !168
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !168
  store i64 %platform, ptr %field34, align 8, !dbg !168
  %a.ptr = inttoptr i64 %idx17 to ptr, !dbg !168
  %call35 = call i1 @sandbox_profile_has_arg_filtering(ptr %a.ptr), !dbg !168
  %p.nat = zext i1 %call35 to i64, !dbg !168
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !168
  store i64 %p.nat, ptr %field36, align 8, !dbg !168
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !168
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !168
  ret ptr %ret.ptr, !dbg !168

match.arm:                                        ; preds = %then
  store i64 1, ptr %has_deny, align 8, !dbg !174
  store i64 1, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next:                                       ; preds = %then
  br label %match.arm20, !dbg !174

match.arm20:                                      ; preds = %match.next
  br label %match.end, !dbg !174
}

define ptr @filter_descriptor_profile_name(ptr %0) !dbg !175 {
entry:
  %desc = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %desc, align 8, !dbg !169
  %desc1 = load ptr, ptr %desc, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !176
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !176
  %profile_name = load i64, ptr %field, align 8, !dbg !176
  %ret.ptr = inttoptr i64 %profile_name to ptr, !dbg !176
  ret ptr %ret.ptr, !dbg !176
}

define i64 @filter_descriptor_rule_count(ptr %0) !dbg !177 {
entry:
  %desc = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %desc, align 8, !dbg !176
  %desc1 = load ptr, ptr %desc, align 8, !dbg !178
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !178
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !178
  %rule_count = load i64, ptr %field, align 8, !dbg !178
  ret i64 %rule_count, !dbg !178
}

define i1 @filter_descriptor_has_default_deny(ptr %0) !dbg !179 {
entry:
  %desc = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %desc, align 8, !dbg !178
  %desc1 = load ptr, ptr %desc, align 8, !dbg !180
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !180
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !180
  %has_default_deny = load i64, ptr %field, align 8, !dbg !180
  %r.i1 = trunc i64 %has_default_deny to i1, !dbg !180
  ret i1 %r.i1, !dbg !180
}

define i64 @filter_descriptor_platform(ptr %0) !dbg !181 {
entry:
  %desc = alloca ptr, align 8, !dbg !180
  store ptr %0, ptr %desc, align 8, !dbg !180
  %desc1 = load ptr, ptr %desc, align 8, !dbg !182
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !182
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !182
  %platform = load i64, ptr %field, align 8, !dbg !182
  ret i64 %platform, !dbg !182
}

define i1 @filter_descriptor_needs_arg_filtering(ptr %0) !dbg !183 {
entry:
  %desc = alloca ptr, align 8, !dbg !182
  store ptr %0, ptr %desc, align 8, !dbg !182
  %desc1 = load ptr, ptr %desc, align 8, !dbg !184
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !184
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !184
  %needs_arg_filtering = load i64, ptr %field, align 8, !dbg !184
  %r.i1 = trunc i64 %needs_arg_filtering to i1, !dbg !184
  ret i1 %r.i1, !dbg !184
}

define i64 @seccomp_checker_violation_count(ptr %0) !dbg !185 {
entry:
  %checker = alloca ptr, align 8, !dbg !184
  store ptr %0, ptr %checker, align 8, !dbg !184
  %checker1 = load ptr, ptr %checker, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !186
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !186
  %violations = load i64, ptr %field, align 8, !dbg !186
  %call = call i64 @List.len(i64 %violations), !dbg !186
  ret i64 %call, !dbg !186
}

define i64 @seccomp_checker_violation_kind_at(ptr %0, i64 %1) !dbg !187 {
entry:
  %checker = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %checker, align 8, !dbg !186
  %index = alloca i64, align 8, !dbg !186
  store i64 %1, ptr %index, align 8, !dbg !186
  %index1 = load i64, ptr %index, align 8, !dbg !186
  %checker2 = load ptr, ptr %checker, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %checker2 to i64, !dbg !186
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !186
  %violations = load i64, ptr %field, align 8, !dbg !186
  %call = call i64 @List.len(i64 %violations), !dbg !186
  %ge = icmp sge i64 %index1, %call, !dbg !186
  %ge.i64 = zext i1 %ge to i64, !dbg !186
  %cond = trunc i64 %ge.i64 to i1, !dbg !186
  br i1 %cond, label %then, label %else, !dbg !186

then:                                             ; preds = %entry
  ret i64 1, !dbg !188

else:                                             ; preds = %entry
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %checker3 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !189
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !189
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !189
  %violations7 = load i64, ptr %field6, align 8, !dbg !189
  %index8 = load i64, ptr %index, align 8, !dbg !189
  %idx = call i64 @List.__index(i64 %violations7, i64 %index8), !dbg !189
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !189
  %fget = call i64 @SeccompViolation.__field_get_kind(ptr %f.ptr), !dbg !189
  ret i64 %fget, !dbg !189
}

define i1 @seccomp_checker_has_violations(ptr %0) !dbg !190 {
entry:
  %checker = alloca ptr, align 8, !dbg !189
  store ptr %0, ptr %checker, align 8, !dbg !189
  %checker1 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !189
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !189
  %violations = load i64, ptr %field, align 8, !dbg !189
  %call = call i64 @List.len(i64 %violations), !dbg !189
  %gt = icmp sgt i64 %call, 0, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  ret i1 true, !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  ret i1 false, !dbg !192
}

define ptr @seccomp_checker_summary(ptr %0) !dbg !193 {
entry:
  %checker = alloca ptr, align 8, !dbg !192
  store ptr %0, ptr %checker, align 8, !dbg !192
  %checker1 = load ptr, ptr %checker, align 8, !dbg !199
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !199
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !199
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !199
  %profiles = load i64, ptr %field, align 8, !dbg !199
  %call = call i64 @List.len(i64 %profiles), !dbg !199
  %p_count = alloca i64, align 8, !dbg !199
  store i64 %call, ptr %p_count, align 8, !dbg !199
    #dbg_declare(ptr %p_count, !195, !DIExpression(), !200)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !201
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !201
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !201
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !201
  %violations = load i64, ptr %field5, align 8, !dbg !201
  %call6 = call i64 @List.len(i64 %violations), !dbg !201
  %v_count = alloca i64, align 8, !dbg !201
  store i64 %call6, ptr %v_count, align 8, !dbg !201
    #dbg_declare(ptr %v_count, !196, !DIExpression(), !202)
  %checker7 = load ptr, ptr %checker, align 8, !dbg !203
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !203
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !203
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !203
  %platform = load i64, ptr %field10, align 8, !dbg !203
  %a.ptr = inttoptr i64 %platform to ptr, !dbg !203
  %call11 = call ptr @platform_syscalls_name(ptr %a.ptr), !dbg !203
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !203
  %plat = alloca i64, align 8, !dbg !203
  store i64 %r.nat, ptr %plat, align 8, !dbg !203
    #dbg_declare(ptr %plat, !197, !DIExpression(), !204)
  %active_str = alloca ptr, align 8, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %active_str, align 8, !dbg !205
    #dbg_declare(ptr %active_str, !198, !DIExpression(), !206)
  %checker12 = load ptr, ptr %checker, align 8, !dbg !205
  %v.i6413 = ptrtoint ptr %checker12 to i64, !dbg !205
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !205
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !205
  %has_active = load i64, ptr %field15, align 8, !dbg !205
  %cond = trunc i64 %has_active to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  %checker16 = load ptr, ptr %checker, align 8, !dbg !207
  %v.i6417 = ptrtoint ptr %checker16 to i64, !dbg !207
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !207
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !207
  %active_profile = load i64, ptr %field19, align 8, !dbg !207
  store i64 %active_profile, ptr %active_str, align 8, !dbg !207
  br label %merge, !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %active_profile, %then ], [ 0, %else ], !dbg !207
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 %r.nat), !dbg !208
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !208
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !208
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !208
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !208
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !208
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %istr.i64), !dbg !208
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !208
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !208
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !208
  %active_str26 = load ptr, ptr %active_str, align 8, !dbg !208
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6425, ptr %active_str26), !dbg !208
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !208
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !208
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !208
  %istr31 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !208
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !208
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %istr.i6432), !dbg !208
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !208
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !208
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !208
  %ret.ptr = inttoptr i64 %concat.i6436 to ptr, !dbg !208
  ret ptr %ret.ptr, !dbg !208
}

define ptr @seccomp_profile_compute_only(i64 %0) !dbg !209 {
entry:
  %platform = alloca i64, align 8, !dbg !208
  store i64 %0, ptr %platform, align 8, !dbg !208
  %profile = alloca ptr, align 8, !dbg !212
  %call = call ptr @sandbox_profile_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !212
  %r.nat = ptrtoint ptr %call to i64, !dbg !212
  store i64 %r.nat, ptr %profile, align 8, !dbg !212
    #dbg_declare(ptr %profile, !211, !DIExpression(), !213)
  %profile1 = load ptr, ptr %profile, align 8, !dbg !214
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !214
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !214
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !214
  store i64 1, ptr %field, align 8, !dbg !214
  %profile2 = load ptr, ptr %profile, align 8, !dbg !214
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !214
  %platform4 = load i64, ptr %platform, align 8, !dbg !214
  %a.ptr = inttoptr i64 %platform4 to ptr, !dbg !214
  %call5 = call i64 @platform_syscall_num(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !214
  call void @sandbox_profile_allow(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i64 %call5), !dbg !214
  %profile7 = load ptr, ptr %profile, align 8, !dbg !214
  %v.i648 = ptrtoint ptr %profile7 to i64, !dbg !214
  %platform9 = load i64, ptr %platform, align 8, !dbg !214
  %a.ptr10 = inttoptr i64 %platform9 to ptr, !dbg !214
  %call11 = call i64 @platform_syscall_num(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %a.ptr12 = inttoptr i64 %v.i648 to ptr, !dbg !214
  call void @sandbox_profile_allow(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), i64 %call11), !dbg !214
  %profile13 = load ptr, ptr %profile, align 8, !dbg !214
  %v.i6414 = ptrtoint ptr %profile13 to i64, !dbg !214
  %platform15 = load i64, ptr %platform, align 8, !dbg !214
  %a.ptr16 = inttoptr i64 %platform15 to ptr, !dbg !214
  %call17 = call i64 @platform_syscall_num(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !214
  call void @sandbox_profile_allow(ptr %a.ptr18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), i64 %call17), !dbg !214
  %profile19 = load ptr, ptr %profile, align 8, !dbg !214
  %v.i6420 = ptrtoint ptr %profile19 to i64, !dbg !214
  %platform21 = load i64, ptr %platform, align 8, !dbg !214
  %a.ptr22 = inttoptr i64 %platform21 to ptr, !dbg !214
  %call23 = call i64 @platform_syscall_num(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !214
  call void @sandbox_profile_allow(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), i64 %call23), !dbg !214
  %profile25 = load ptr, ptr %profile, align 8, !dbg !215
  %v.i6426 = ptrtoint ptr %profile25 to i64, !dbg !215
  %ret.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !215
  ret ptr %ret.ptr, !dbg !215
}

define ptr @seccomp_profile_network_server(i64 %0) !dbg !216 {
entry:
  %platform = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %platform, align 8, !dbg !215
  %profile = alloca ptr, align 8, !dbg !219
  %call = call ptr @sandbox_profile_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !219
  %r.nat = ptrtoint ptr %call to i64, !dbg !219
  store i64 %r.nat, ptr %profile, align 8, !dbg !219
    #dbg_declare(ptr %profile, !218, !DIExpression(), !220)
  %profile1 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !221
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !221
  store i64 1, ptr %field, align 8, !dbg !221
  %profile2 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !221
  %platform4 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr = inttoptr i64 %platform4 to ptr, !dbg !221
  %call5 = call i64 @platform_syscall_num(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i64 %call5), !dbg !221
  %profile7 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i648 = ptrtoint ptr %profile7 to i64, !dbg !221
  %platform9 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr10 = inttoptr i64 %platform9 to ptr, !dbg !221
  %call11 = call i64 @platform_syscall_num(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr12 = inttoptr i64 %v.i648 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), i64 %call11), !dbg !221
  %profile13 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6414 = ptrtoint ptr %profile13 to i64, !dbg !221
  %platform15 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr16 = inttoptr i64 %platform15 to ptr, !dbg !221
  %call17 = call i64 @platform_syscall_num(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), i64 %call17), !dbg !221
  %profile19 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6420 = ptrtoint ptr %profile19 to i64, !dbg !221
  %platform21 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr22 = inttoptr i64 %platform21 to ptr, !dbg !221
  %call23 = call i64 @platform_syscall_num(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), i64 %call23), !dbg !221
  %profile25 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6426 = ptrtoint ptr %profile25 to i64, !dbg !221
  %platform27 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr28 = inttoptr i64 %platform27 to ptr, !dbg !221
  %call29 = call i64 @platform_syscall_num(ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr30 = inttoptr i64 %v.i6426 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), i64 %call29), !dbg !221
  %profile31 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !221
  %platform33 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr34 = inttoptr i64 %platform33 to ptr, !dbg !221
  %call35 = call i64 @platform_syscall_num(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr36 = inttoptr i64 %v.i6432 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), i64 %call35), !dbg !221
  %profile37 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6438 = ptrtoint ptr %profile37 to i64, !dbg !221
  %platform39 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr40 = inttoptr i64 %platform39 to ptr, !dbg !221
  %call41 = call i64 @platform_syscall_num(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr42 = inttoptr i64 %v.i6438 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), i64 %call41), !dbg !221
  %profile43 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6444 = ptrtoint ptr %profile43 to i64, !dbg !221
  %platform45 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr46 = inttoptr i64 %platform45 to ptr, !dbg !221
  %call47 = call i64 @platform_syscall_num(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr48 = inttoptr i64 %v.i6444 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), i64 %call47), !dbg !221
  %profile49 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6450 = ptrtoint ptr %profile49 to i64, !dbg !221
  %platform51 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr52 = inttoptr i64 %platform51 to ptr, !dbg !221
  %call53 = call i64 @platform_syscall_num(ptr %a.ptr52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr54 = inttoptr i64 %v.i6450 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), i64 %call53), !dbg !221
  %profile55 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6456 = ptrtoint ptr %profile55 to i64, !dbg !221
  %platform57 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr58 = inttoptr i64 %platform57 to ptr, !dbg !221
  %call59 = call i64 @platform_syscall_num(ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr60 = inttoptr i64 %v.i6456 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), i64 %call59), !dbg !221
  %profile61 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6462 = ptrtoint ptr %profile61 to i64, !dbg !221
  %platform63 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr64 = inttoptr i64 %platform63 to ptr, !dbg !221
  %call65 = call i64 @platform_syscall_num(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr66 = inttoptr i64 %v.i6462 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), i64 %call65), !dbg !221
  %profile67 = load ptr, ptr %profile, align 8, !dbg !221
  %v.i6468 = ptrtoint ptr %profile67 to i64, !dbg !221
  %platform69 = load i64, ptr %platform, align 8, !dbg !221
  %a.ptr70 = inttoptr i64 %platform69 to ptr, !dbg !221
  %call71 = call i64 @platform_syscall_num(ptr %a.ptr70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %a.ptr72 = inttoptr i64 %v.i6468 to ptr, !dbg !221
  call void @sandbox_profile_allow(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), i64 %call71), !dbg !221
  %profile73 = load ptr, ptr %profile, align 8, !dbg !222
  %v.i6474 = ptrtoint ptr %profile73 to i64, !dbg !222
  %ret.ptr = inttoptr i64 %v.i6474 to ptr, !dbg !222
  ret ptr %ret.ptr, !dbg !222
}

define ptr @seccomp_profile_file_processor(i64 %0) !dbg !223 {
entry:
  %platform = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %platform, align 8, !dbg !222
  %profile = alloca ptr, align 8, !dbg !226
  %call = call ptr @sandbox_profile_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !226
  %r.nat = ptrtoint ptr %call to i64, !dbg !226
  store i64 %r.nat, ptr %profile, align 8, !dbg !226
    #dbg_declare(ptr %profile, !225, !DIExpression(), !227)
  %profile1 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !228
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !228
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !228
  store i64 1, ptr %field, align 8, !dbg !228
  %profile2 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !228
  %platform4 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr = inttoptr i64 %platform4 to ptr, !dbg !228
  %call5 = call i64 @platform_syscall_num(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), i64 %call5), !dbg !228
  %profile7 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i648 = ptrtoint ptr %profile7 to i64, !dbg !228
  %platform9 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr10 = inttoptr i64 %platform9 to ptr, !dbg !228
  %call11 = call i64 @platform_syscall_num(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr12 = inttoptr i64 %v.i648 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr), i64 %call11), !dbg !228
  %profile13 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i6414 = ptrtoint ptr %profile13 to i64, !dbg !228
  %platform15 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr16 = inttoptr i64 %platform15 to ptr, !dbg !228
  %call17 = call i64 @platform_syscall_num(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr), i64 %call17), !dbg !228
  %profile19 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i6420 = ptrtoint ptr %profile19 to i64, !dbg !228
  %platform21 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr22 = inttoptr i64 %platform21 to ptr, !dbg !228
  %call23 = call i64 @platform_syscall_num(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr), i64 %call23), !dbg !228
  %profile25 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i6426 = ptrtoint ptr %profile25 to i64, !dbg !228
  %platform27 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr28 = inttoptr i64 %platform27 to ptr, !dbg !228
  %call29 = call i64 @platform_syscall_num(ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr30 = inttoptr i64 %v.i6426 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), i64 %call29), !dbg !228
  %profile31 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !228
  %platform33 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr34 = inttoptr i64 %platform33 to ptr, !dbg !228
  %call35 = call i64 @platform_syscall_num(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr36 = inttoptr i64 %v.i6432 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), i64 %call35), !dbg !228
  %profile37 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i6438 = ptrtoint ptr %profile37 to i64, !dbg !228
  %platform39 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr40 = inttoptr i64 %platform39 to ptr, !dbg !228
  %call41 = call i64 @platform_syscall_num(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr42 = inttoptr i64 %v.i6438 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), i64 %call41), !dbg !228
  %profile43 = load ptr, ptr %profile, align 8, !dbg !228
  %v.i6444 = ptrtoint ptr %profile43 to i64, !dbg !228
  %platform45 = load i64, ptr %platform, align 8, !dbg !228
  %a.ptr46 = inttoptr i64 %platform45 to ptr, !dbg !228
  %call47 = call i64 @platform_syscall_num(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %a.ptr48 = inttoptr i64 %v.i6444 to ptr, !dbg !228
  call void @sandbox_profile_allow(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr), i64 %call47), !dbg !228
  %profile49 = load ptr, ptr %profile, align 8, !dbg !229
  %v.i6450 = ptrtoint ptr %profile49 to i64, !dbg !229
  %ret.ptr = inttoptr i64 %v.i6450 to ptr, !dbg !229
  ret ptr %ret.ptr, !dbg !229
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/seccomp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "syscall_action_name", linkageName: "syscall_action_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 75, column: 34, scope: !2)
!6 = !DILocation(line: 71, column: 34, scope: !2)
!7 = !DILocation(line: 72, column: 33, scope: !2)
!8 = !DILocation(line: 73, column: 32, scope: !2)
!9 = !DILocation(line: 74, column: 33, scope: !2)
!10 = distinct !DISubprogram(name: "platform_syscalls_name", linkageName: "platform_syscalls_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 83, column: 39, scope: !10)
!12 = !DILocation(line: 80, column: 44, scope: !10)
!13 = !DILocation(line: 81, column: 45, scope: !10)
!14 = !DILocation(line: 82, column: 45, scope: !10)
!15 = distinct !DISubprogram(name: "seccomp_violation_kind_name", linkageName: "seccomp_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 91, column: 55, scope: !15)
!17 = !DILocation(line: 88, column: 49, scope: !15)
!18 = !DILocation(line: 89, column: 45, scope: !15)
!19 = !DILocation(line: 90, column: 51, scope: !15)
!20 = distinct !DISubprogram(name: "allow_result_name", linkageName: "allow_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 98, column: 38, scope: !20)
!22 = !DILocation(line: 96, column: 34, scope: !20)
!23 = !DILocation(line: 97, column: 33, scope: !20)
!24 = distinct !DISubprogram(name: "platform_syscall_num", linkageName: "platform_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 110, column: 13, scope: !24)
!26 = !DILocation(line: 104, column: 13, scope: !24)
!27 = !DILocation(line: 107, column: 13, scope: !24)
!28 = distinct !DISubprogram(name: "x86_64_syscall_num", linkageName: "x86_64_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 115, column: 25, scope: !28)
!30 = !DILocation(line: 116, column: 26, scope: !28)
!31 = !DILocation(line: 117, column: 25, scope: !28)
!32 = !DILocation(line: 118, column: 26, scope: !28)
!33 = !DILocation(line: 119, column: 25, scope: !28)
!34 = !DILocation(line: 120, column: 29, scope: !28)
!35 = !DILocation(line: 121, column: 27, scope: !28)
!36 = !DILocation(line: 122, column: 27, scope: !28)
!37 = !DILocation(line: 123, column: 28, scope: !28)
!38 = !DILocation(line: 124, column: 27, scope: !28)
!39 = !DILocation(line: 125, column: 27, scope: !28)
!40 = !DILocation(line: 126, column: 29, scope: !28)
!41 = !DILocation(line: 127, column: 31, scope: !28)
!42 = !DILocation(line: 128, column: 5, scope: !28)
!43 = distinct !DISubprogram(name: "aarch64_syscall_num", linkageName: "aarch64_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 131, column: 25, scope: !43)
!45 = !DILocation(line: 132, column: 26, scope: !43)
!46 = !DILocation(line: 133, column: 27, scope: !43)
!47 = !DILocation(line: 134, column: 26, scope: !43)
!48 = !DILocation(line: 135, column: 25, scope: !43)
!49 = !DILocation(line: 136, column: 29, scope: !43)
!50 = !DILocation(line: 137, column: 27, scope: !43)
!51 = !DILocation(line: 138, column: 27, scope: !43)
!52 = !DILocation(line: 139, column: 28, scope: !43)
!53 = !DILocation(line: 140, column: 27, scope: !43)
!54 = !DILocation(line: 141, column: 31, scope: !43)
!55 = !DILocation(line: 142, column: 5, scope: !43)
!56 = distinct !DISubprogram(name: "syscall_rule_new", linkageName: "syscall_rule_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 145, column: 5, scope: !56)
!58 = distinct !DISubprogram(name: "syscall_rule_with_arg", linkageName: "syscall_rule_with_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 156, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "syscall_rule_syscall_name", linkageName: "syscall_rule_syscall_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 167, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "syscall_rule_syscall_num", linkageName: "syscall_rule_syscall_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 170, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "syscall_rule_action", linkageName: "syscall_rule_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 173, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "syscall_rule_has_arg_filter", linkageName: "syscall_rule_has_arg_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 176, column: 5, scope: !66)
!68 = distinct !DISubprogram(name: "syscall_rule_arg_index", linkageName: "syscall_rule_arg_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 179, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "syscall_rule_arg_value", linkageName: "syscall_rule_arg_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 182, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "sandbox_profile_new", linkageName: "sandbox_profile_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 185, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "sandbox_profile_allow", linkageName: "sandbox_profile_allow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "rule", scope: !74, file: !1, line: 193, type: !77)
!77 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!78 = !DILocation(line: 193, column: 5, scope: !74)
!79 = !DILocation(line: 193, scope: !74)
!80 = distinct !DISubprogram(name: "sandbox_profile_deny", linkageName: "sandbox_profile_deny", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82}
!82 = !DILocalVariable(name: "rule", scope: !80, file: !1, line: 197, type: !77)
!83 = !DILocation(line: 197, column: 5, scope: !80)
!84 = !DILocation(line: 197, scope: !80)
!85 = distinct !DISubprogram(name: "sandbox_profile_add_rule", linkageName: "sandbox_profile_add_rule", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = distinct !DISubprogram(name: "sandbox_profile_set_strict", linkageName: "sandbox_profile_set_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 204, column: 23, scope: !86)
!88 = !DILocation(line: 205, column: 28, scope: !86)
!89 = distinct !DISubprogram(name: "sandbox_profile_is_allowed", linkageName: "sandbox_profile_is_allowed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91}
!91 = !DILocalVariable(name: "rule", scope: !89, file: !1, line: 209, type: !77)
!92 = !DILocation(line: 208, column: 5, scope: !89)
!93 = !DILocation(line: 209, column: 9, scope: !89)
!94 = !DILocation(line: 209, scope: !89)
!95 = !DILocation(line: 217, column: 24, scope: !89)
!96 = !DILocation(line: 212, column: 17, scope: !89)
!97 = !DILocation(line: 215, column: 42, scope: !89)
!98 = !DILocation(line: 216, column: 41, scope: !89)
!99 = !DILocation(line: 223, column: 16, scope: !89)
!100 = !DILocation(line: 222, column: 34, scope: !89)
!101 = distinct !DISubprogram(name: "sandbox_profile_rule_count", linkageName: "sandbox_profile_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 227, column: 5, scope: !101)
!103 = distinct !DISubprogram(name: "sandbox_profile_has_arg_filtering", linkageName: "sandbox_profile_has_arg_filtering", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 230, column: 5, scope: !103)
!105 = !DILocation(line: 232, column: 13, scope: !103)
!106 = !DILocation(line: 235, column: 5, scope: !103)
!107 = distinct !DISubprogram(name: "make_violation", linkageName: "make_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!108 = !DILocation(line: 238, column: 5, scope: !107)
!109 = distinct !DISubprogram(name: "seccomp_checker_new", linkageName: "seccomp_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 247, column: 5, scope: !109)
!111 = distinct !DISubprogram(name: "seccomp_checker_register_profile", linkageName: "seccomp_checker_register_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = distinct !DISubprogram(name: "seccomp_checker_activate_profile", linkageName: "seccomp_checker_activate_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 259, column: 5, scope: !112)
!114 = !DILocation(line: 263, column: 13, scope: !112)
!115 = !DILocation(line: 261, column: 36, scope: !112)
!116 = !DILocation(line: 262, column: 32, scope: !112)
!117 = distinct !DISubprogram(name: "seccomp_checker_deactivate", linkageName: "seccomp_checker_deactivate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 271, column: 28, scope: !117)
!119 = !DILocation(line: 272, column: 24, scope: !117)
!120 = distinct !DISubprogram(name: "find_active_profile", linkageName: "find_active_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 276, column: 9, scope: !120)
!122 = !DILocation(line: 278, column: 5, scope: !120)
!123 = !DILocation(line: 280, column: 13, scope: !120)
!124 = !DILocation(line: 283, column: 5, scope: !120)
!125 = distinct !DISubprogram(name: "seccomp_checker_check_syscall", linkageName: "seccomp_checker_check_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128, !129, !130}
!127 = !DILocalVariable(name: "idx", scope: !125, file: !1, line: 293, type: !77)
!128 = !DILocalVariable(name: "profile", scope: !125, file: !1, line: 301, type: !77)
!129 = !DILocalVariable(name: "result", scope: !125, file: !1, line: 302, type: !77)
!130 = !DILocalVariable(name: "action_name", scope: !125, file: !1, line: 305, type: !77)
!131 = !DILocation(line: 291, column: 9, scope: !125)
!132 = !DILocation(line: 293, column: 5, scope: !125)
!133 = !DILocation(line: 293, scope: !125)
!134 = !DILocation(line: 299, column: 9, scope: !125)
!135 = !DILocation(line: 301, column: 5, scope: !125)
!136 = !DILocation(line: 301, scope: !125)
!137 = !DILocation(line: 302, column: 5, scope: !125)
!138 = !DILocation(line: 302, scope: !125)
!139 = !DILocation(line: 305, column: 13, scope: !125)
!140 = !DILocation(line: 305, scope: !125)
!141 = distinct !DISubprogram(name: "seccomp_checker_validate", linkageName: "seccomp_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144, !145, !146, !147}
!143 = !DILocalVariable(name: "pname", scope: !141, file: !1, line: 319, type: !77)
!144 = !DILocalVariable(name: "prof", scope: !141, file: !1, line: 328, type: !77)
!145 = !DILocalVariable(name: "a_act", scope: !141, file: !1, line: 335, type: !77)
!146 = !DILocalVariable(name: "b_act", scope: !141, file: !1, line: 336, type: !77)
!147 = !DILocalVariable(name: "sname", scope: !141, file: !1, line: 338, type: !77)
!148 = !DILocation(line: 315, column: 5, scope: !141)
!149 = !DILocation(line: 316, column: 9, scope: !141)
!150 = !DILocation(line: 319, column: 21, scope: !141)
!151 = !DILocation(line: 327, column: 5, scope: !141)
!152 = !DILocation(line: 319, scope: !141)
!153 = !DILocation(line: 328, column: 9, scope: !141)
!154 = !DILocation(line: 328, scope: !141)
!155 = !DILocation(line: 329, column: 9, scope: !141)
!156 = !DILocation(line: 338, column: 37, scope: !141)
!157 = !DILocation(line: 330, column: 13, scope: !141)
!158 = !DILocation(line: 335, column: 33, scope: !141)
!159 = !DILocation(line: 335, scope: !141)
!160 = !DILocation(line: 336, column: 33, scope: !141)
!161 = !DILocation(line: 336, scope: !141)
!162 = !DILocation(line: 338, scope: !141)
!163 = distinct !DISubprogram(name: "seccomp_checker_get_filter", linkageName: "seccomp_checker_get_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166}
!165 = !DILocalVariable(name: "profile", scope: !163, file: !1, line: 371, type: !77)
!166 = !DILocalVariable(name: "has_deny", scope: !163, file: !1, line: 372, type: !77)
!167 = !DILocation(line: 369, column: 5, scope: !163)
!168 = !DILocation(line: 377, column: 13, scope: !163)
!169 = !DILocation(line: 386, column: 5, scope: !163)
!170 = !DILocation(line: 371, column: 13, scope: !163)
!171 = !DILocation(line: 371, scope: !163)
!172 = !DILocation(line: 372, column: 13, scope: !163)
!173 = !DILocation(line: 372, scope: !163)
!174 = !DILocation(line: 374, column: 50, scope: !163)
!175 = distinct !DISubprogram(name: "filter_descriptor_profile_name", linkageName: "filter_descriptor_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 395, column: 5, scope: !175)
!177 = distinct !DISubprogram(name: "filter_descriptor_rule_count", linkageName: "filter_descriptor_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!178 = !DILocation(line: 398, column: 5, scope: !177)
!179 = distinct !DISubprogram(name: "filter_descriptor_has_default_deny", linkageName: "filter_descriptor_has_default_deny", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!180 = !DILocation(line: 401, column: 5, scope: !179)
!181 = distinct !DISubprogram(name: "filter_descriptor_platform", linkageName: "filter_descriptor_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!182 = !DILocation(line: 404, column: 5, scope: !181)
!183 = distinct !DISubprogram(name: "filter_descriptor_needs_arg_filtering", linkageName: "filter_descriptor_needs_arg_filtering", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!184 = !DILocation(line: 407, column: 5, scope: !183)
!185 = distinct !DISubprogram(name: "seccomp_checker_violation_count", linkageName: "seccomp_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 410, column: 5, scope: !185)
!187 = distinct !DISubprogram(name: "seccomp_checker_violation_kind_at", linkageName: "seccomp_checker_violation_kind_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!188 = !DILocation(line: 414, column: 9, scope: !187)
!189 = !DILocation(line: 416, column: 5, scope: !187)
!190 = distinct !DISubprogram(name: "seccomp_checker_has_violations", linkageName: "seccomp_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!191 = !DILocation(line: 420, column: 9, scope: !190)
!192 = !DILocation(line: 422, column: 5, scope: !190)
!193 = distinct !DISubprogram(name: "seccomp_checker_summary", linkageName: "seccomp_checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197, !198}
!195 = !DILocalVariable(name: "p_count", scope: !193, file: !1, line: 425, type: !77)
!196 = !DILocalVariable(name: "v_count", scope: !193, file: !1, line: 426, type: !77)
!197 = !DILocalVariable(name: "plat", scope: !193, file: !1, line: 427, type: !77)
!198 = !DILocalVariable(name: "active_str", scope: !193, file: !1, line: 428, type: !77)
!199 = !DILocation(line: 425, column: 5, scope: !193)
!200 = !DILocation(line: 425, scope: !193)
!201 = !DILocation(line: 426, column: 5, scope: !193)
!202 = !DILocation(line: 426, scope: !193)
!203 = !DILocation(line: 427, column: 5, scope: !193)
!204 = !DILocation(line: 427, scope: !193)
!205 = !DILocation(line: 428, column: 5, scope: !193)
!206 = !DILocation(line: 428, scope: !193)
!207 = !DILocation(line: 430, column: 20, scope: !193)
!208 = !DILocation(line: 432, column: 5, scope: !193)
!209 = distinct !DISubprogram(name: "seccomp_profile_compute_only", linkageName: "seccomp_profile_compute_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211}
!211 = !DILocalVariable(name: "profile", scope: !209, file: !1, line: 435, type: !77)
!212 = !DILocation(line: 435, column: 5, scope: !209)
!213 = !DILocation(line: 435, scope: !209)
!214 = !DILocation(line: 436, column: 23, scope: !209)
!215 = !DILocation(line: 441, column: 5, scope: !209)
!216 = distinct !DISubprogram(name: "seccomp_profile_network_server", linkageName: "seccomp_profile_network_server", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218}
!218 = !DILocalVariable(name: "profile", scope: !216, file: !1, line: 444, type: !77)
!219 = !DILocation(line: 444, column: 5, scope: !216)
!220 = !DILocation(line: 444, scope: !216)
!221 = !DILocation(line: 445, column: 23, scope: !216)
!222 = !DILocation(line: 458, column: 5, scope: !216)
!223 = distinct !DISubprogram(name: "seccomp_profile_file_processor", linkageName: "seccomp_profile_file_processor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225}
!225 = !DILocalVariable(name: "profile", scope: !223, file: !1, line: 461, type: !77)
!226 = !DILocation(line: 461, column: 5, scope: !223)
!227 = !DILocation(line: 461, scope: !223)
!228 = !DILocation(line: 462, column: 23, scope: !223)
!229 = !DILocation(line: 471, column: 5, scope: !223)
