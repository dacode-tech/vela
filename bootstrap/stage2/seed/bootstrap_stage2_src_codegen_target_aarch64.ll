; ModuleID = 'bootstrap/stage2/src/codegen/target/aarch64.vl'
source_filename = "bootstrap/stage2/src/codegen/target/aarch64.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"aarch64-unknown-linux-gnu\00" }>
@.vstr.1 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"aarch64-unknown-linux-musl\00" }>
@.vstr.2 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"arm64-apple-macosx14.0.0\00" }>
@.vstr.3 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"arm64-apple-ios17.0.0\00" }>
@.vstr.4 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"aarch64-linux-android\00" }>
@.vstr.5 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"aarch64-unknown-freebsd\00" }>
@.vstr.6 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"aarch64-none-elf\00" }>
@.vstr.7 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"aarch64-unknown-linux-gnu\00" }>
@.vstr.8 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"linux-gnu\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"linux-musl\00" }>
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin-macos\00" }>
@.vstr.11 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"darwin-ios\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"android\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"freebsd\00" }>
@.vstr.14 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"bare-metal-none\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.16 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32\00" }>
@.vstr.17 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"e-m:o-i64:64-i128:128-n32:64-S128-Fn32\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X0\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X1\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X2\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X3\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X4\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X5\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X6\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X7\00" }>
@.vstr.27 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X8\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"X9\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X10\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X11\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X12\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X13\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X14\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X15\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X16\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X17\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X18\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X19\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X20\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X21\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X22\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X23\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X24\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X25\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X26\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X27\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X28\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X29\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X30\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"SP\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X19\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X20\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X21\00" }>
@.vstr.54 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X22\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X23\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X24\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X25\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X26\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X27\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X28\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X29\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"X30\00" }>
@.vstr.63 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"error: aarch64 requires 64-bit pointers\00" }>
@.vstr.64 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"error: aarch64 requires NEON (baseline ARMv8)\00" }>
@.vstr.65 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"error: SVE2 requires SVE\00" }>
@.vstr.66 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"error: MTE only supported on Linux targets\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.69 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"aarch64-unknown-linux-gnu\00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.71 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lm\00" }>
@.vstr.72 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.73 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"aarch64-unknown-linux-musl\00" }>
@.vstr.74 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-static\00" }>
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.76 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.77 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"arm64-apple-macosx14.0.0\00" }>
@.vstr.78 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"-lSystem\00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-arch\00" }>
@.vstr.80 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.81 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.82 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"arm64-apple-ios17.0.0\00" }>
@.vstr.83 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"-lSystem\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-arch\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.86 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.87 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"aarch64-linux-android\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.89 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"-ldl\00" }>
@.vstr.90 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.91 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"aarch64-unknown-freebsd\00" }>
@.vstr.92 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.93 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lm\00" }>
@.vstr.94 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.95 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"aarch64-none-elf\00" }>
@.vstr.96 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"-nostdlib\00" }>
@.vstr.97 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"-ffreestanding\00" }>
@.vstr.98 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+neon\00" }>
@.vstr.99 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"+crypto\00" }>
@.vstr.100 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+lse\00" }>
@.vstr.101 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"+fullfp16\00" }>
@.vstr.102 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"+v8.3a\00" }>
@.vstr.103 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"+pauth\00" }>
@.vstr.104 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+lse\00" }>
@.vstr.105 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"+crypto\00" }>
@.vstr.106 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"+strict-align\00" }>
@.vstr.107 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"halt\00" }>
@.vstr.108 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

define i64 @Arm64Platform.LinuxGnu() {
entry:
  ret i64 0
}

define i64 @Arm64Platform.LinuxMusl() {
entry:
  ret i64 1
}

define i64 @Arm64Platform.DarwinMacOS() {
entry:
  ret i64 2
}

define i64 @Arm64Platform.DarwinIOS() {
entry:
  ret i64 3
}

define i64 @Arm64Platform.Android() {
entry:
  ret i64 4
}

define i64 @Arm64Platform.FreeBSD() {
entry:
  ret i64 5
}

define i64 @Arm64Platform.BareMetalNone() {
entry:
  ret i64 6
}

define i64 @Arm64CallingConv.AAPCS64() {
entry:
  ret i64 0
}

define i64 @Arm64CallingConv.DarwinPCS() {
entry:
  ret i64 1
}

define i64 @Arm64CallingConv.Win64Arm() {
entry:
  ret i64 2
}

define i64 @Arm64RegClass.GeneralPurpose() {
entry:
  ret i64 0
}

define i64 @Arm64RegClass.FloatingPoint() {
entry:
  ret i64 1
}

define i64 @Arm64RegClass.Vector() {
entry:
  ret i64 2
}

define i64 @Arm64RegClass.System() {
entry:
  ret i64 3
}

define i64 @Arm64RegClass.SpecialPurpose() {
entry:
  ret i64 4
}

define i64 @Arm64AbiInfo.__field_get_convention(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %convention = load i64, ptr %f.ptr, align 8
  ret i64 %convention
}

define i64 @Arm64AbiInfo.__field_set_convention(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_int_arg_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %int_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %int_arg_regs
}

define i64 @Arm64AbiInfo.__field_set_int_arg_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_float_arg_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %float_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %float_arg_regs
}

define i64 @Arm64AbiInfo.__field_set_float_arg_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_stack_alignment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %stack_alignment = load i64, ptr %f.ptr, align 8
  ret i64 %stack_alignment
}

define i64 @Arm64AbiInfo.__field_set_stack_alignment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_return_in_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %return_in_regs = load i64, ptr %f.ptr, align 8
  ret i64 %return_in_regs
}

define i64 @Arm64AbiInfo.__field_set_return_in_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_max_reg_return_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %max_reg_return_size = load i64, ptr %f.ptr, align 8
  ret i64 %max_reg_return_size
}

define i64 @Arm64AbiInfo.__field_set_max_reg_return_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_red_zone_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %red_zone_size = load i64, ptr %f.ptr, align 8
  ret i64 %red_zone_size
}

define i64 @Arm64AbiInfo.__field_set_red_zone_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_variadic_all_on_stack(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %variadic_all_on_stack = load i64, ptr %f.ptr, align 8
  ret i64 %variadic_all_on_stack
}

define i64 @Arm64AbiInfo.__field_set_variadic_all_on_stack(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @Arm64Register.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_class(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %class = load i64, ptr %f.ptr, align 8
  ret i64 %class
}

define i64 @Arm64Register.__field_set_class(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_bit_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %bit_width = load i64, ptr %f.ptr, align 8
  ret i64 %bit_width
}

define i64 @Arm64Register.__field_set_bit_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_callee_saved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %callee_saved = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved
}

define i64 @Arm64Register.__field_set_callee_saved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_allocatable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %allocatable = load i64, ptr %f.ptr, align 8
  ret i64 %allocatable
}

define i64 @Arm64Register.__field_set_allocatable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @Arm64TargetCaps.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_neon(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %has_neon = load i64, ptr %f.ptr, align 8
  ret i64 %has_neon
}

define i64 @Arm64TargetCaps.__field_set_has_neon(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_sve(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_sve = load i64, ptr %f.ptr, align 8
  ret i64 %has_sve
}

define i64 @Arm64TargetCaps.__field_set_has_sve(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_sve2(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_sve2 = load i64, ptr %f.ptr, align 8
  ret i64 %has_sve2
}

define i64 @Arm64TargetCaps.__field_set_has_sve2(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_crypto(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_crypto = load i64, ptr %f.ptr, align 8
  ret i64 %has_crypto
}

define i64 @Arm64TargetCaps.__field_set_has_crypto(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_atomics(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %has_atomics = load i64, ptr %f.ptr, align 8
  ret i64 %has_atomics
}

define i64 @Arm64TargetCaps.__field_set_has_atomics(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_mte(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %has_mte = load i64, ptr %f.ptr, align 8
  ret i64 %has_mte
}

define i64 @Arm64TargetCaps.__field_set_has_mte(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_bti(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_bti = load i64, ptr %f.ptr, align 8
  ret i64 %has_bti
}

define i64 @Arm64TargetCaps.__field_set_has_bti(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_pac(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %has_pac = load i64, ptr %f.ptr, align 8
  ret i64 %has_pac
}

define i64 @Arm64TargetCaps.__field_set_has_pac(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_fp16(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %has_fp16 = load i64, ptr %f.ptr, align 8
  ret i64 %has_fp16
}

define i64 @Arm64TargetCaps.__field_set_has_fp16(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_max_vector_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %max_vector_width = load i64, ptr %f.ptr, align 8
  ret i64 %max_vector_width
}

define i64 @Arm64TargetCaps.__field_set_max_vector_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_cache_line_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %cache_line_size = load i64, ptr %f.ptr, align 8
  ret i64 %cache_line_size
}

define i64 @Arm64TargetCaps.__field_set_cache_line_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_page_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %page_size = load i64, ptr %f.ptr, align 8
  ret i64 %page_size
}

define i64 @Arm64TargetCaps.__field_set_page_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_endianness(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @Arm64DataLayout.__field_set_endianness(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_pointer_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @Arm64DataLayout.__field_set_pointer_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i8_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %i8_align = load i64, ptr %f.ptr, align 8
  ret i64 %i8_align
}

define i64 @Arm64DataLayout.__field_set_i8_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i16_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %i16_align = load i64, ptr %f.ptr, align 8
  ret i64 %i16_align
}

define i64 @Arm64DataLayout.__field_set_i16_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @Arm64DataLayout.__field_set_i32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %i64_align = load i64, ptr %f.ptr, align 8
  ret i64 %i64_align
}

define i64 @Arm64DataLayout.__field_set_i64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_f32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @Arm64DataLayout.__field_set_f32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_f64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %f64_align = load i64, ptr %f.ptr, align 8
  ret i64 %f64_align
}

define i64 @Arm64DataLayout.__field_set_f64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_aggregate_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %aggregate_align = load i64, ptr %f.ptr, align 8
  ret i64 %aggregate_align
}

define i64 @Arm64DataLayout.__field_set_aggregate_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_stack_natural_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %stack_natural_align = load i64, ptr %f.ptr, align 8
  ret i64 %stack_natural_align
}

define i64 @Arm64DataLayout.__field_set_stack_natural_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_llvm_data_layout(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @Arm64DataLayout.__field_set_llvm_data_layout(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @arm64_platform_id(i64 %0) !dbg !2 {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 8
  %p1 = load i64, ptr %p, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %p1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 99, !dbg !6

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !11

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !11
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !12

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !12
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !12

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !5
}

define internal i64 @arm64_conv_id(i64 %0) !dbg !13 {
entry:
  %c = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %c, align 8, !dbg !6
  %c1 = load i64, ptr %c, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %c1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret i64 99, !dbg !15

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !14
}

define internal i1 @is_darwin_platform(i64 %0) !dbg !18 {
entry:
  %pid = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %pid, align 8, !dbg !15
  %pid1 = load i64, ptr %pid, align 8, !dbg !15
  %eq = icmp eq i64 %pid1, 2, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i1 true, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %pid2 = load i64, ptr %pid, align 8, !dbg !19
  %eq3 = icmp eq i64 %pid2, 3, !dbg !19
  %eq.i644 = zext i1 %eq3 to i64, !dbg !19
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !19
  br i1 %cond5, label %then6, label %else7, !dbg !19

then6:                                            ; preds = %merge
  ret i1 true, !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  ret i1 false, !dbg !21
}

define ptr @aarch64_triple(i64 %0) !dbg !22 {
entry:
  %platform = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %platform, align 8, !dbg !21
  %platform1 = load i64, ptr %platform, align 8, !dbg !26
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !26
  %call = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !26
  %pid = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %pid, align 8, !dbg !26
    #dbg_declare(ptr %pid, !24, !DIExpression(), !27)
  %eq = icmp eq i64 %call, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !28
  %eq.i643 = zext i1 %eq2 to i64, !dbg !28
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !28
  br i1 %cond4, label %then5, label %else6, !dbg !28

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !29

else6:                                            ; preds = %merge
  br label %merge7, !dbg !29

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !29
  %eq.i649 = zext i1 %eq8 to i64, !dbg !29
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !29
  br i1 %cond10, label %then11, label %else12, !dbg !29

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !30

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !30

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !30
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !30
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !30
  br i1 %cond16, label %then17, label %else18, !dbg !30

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !31

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !31

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !31
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !31
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !31
  br i1 %cond22, label %then23, label %else24, !dbg !31

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !32

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !32

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !32
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !32
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !32
  br i1 %cond28, label %then29, label %else30, !dbg !32

then29:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !33

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !33

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 6, !dbg !33
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !33
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !33
  br i1 %cond34, label %then35, label %else36, !dbg !33

then35:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !34

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !34

merge37:                                          ; preds = %else36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !35
}

define ptr @aarch64_platform_name(i64 %0) !dbg !36 {
entry:
  %platform = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %platform, align 8, !dbg !35
  %platform1 = load i64, ptr %platform, align 8, !dbg !39
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !39
  %call = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !39
  %pid = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %pid, align 8, !dbg !39
    #dbg_declare(ptr %pid, !38, !DIExpression(), !40)
  %eq = icmp eq i64 %call, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !41
  %eq.i643 = zext i1 %eq2 to i64, !dbg !41
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !41
  br i1 %cond4, label %then5, label %else6, !dbg !41

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !42

else6:                                            ; preds = %merge
  br label %merge7, !dbg !42

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !42
  %eq.i649 = zext i1 %eq8 to i64, !dbg !42
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !42
  br i1 %cond10, label %then11, label %else12, !dbg !42

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !43

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !43

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !43
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !43
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !43
  br i1 %cond16, label %then17, label %else18, !dbg !43

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !44

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !44

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !44
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !44
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !44
  br i1 %cond22, label %then23, label %else24, !dbg !44

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !45

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !45

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !45
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !45
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !45
  br i1 %cond28, label %then29, label %else30, !dbg !45

then29:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !46

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !46

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 6, !dbg !46
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !46
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !46
  br i1 %cond34, label %then35, label %else36, !dbg !46

then35:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !47

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !47

merge37:                                          ; preds = %else36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !48
}

define ptr @aarch64_abi_info(i64 %0) !dbg !49 {
entry:
  %platform = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %platform, align 8, !dbg !48
  %platform1 = load i64, ptr %platform, align 8, !dbg !52
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !52
  %call = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !52
  %pid = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %pid, align 8, !dbg !52
    #dbg_declare(ptr %pid, !51, !DIExpression(), !53)
  %call2 = call i1 @is_darwin_platform(i64 %call), !dbg !52
  %p.nat = zext i1 %call2 to i64, !dbg !52
  %cond = trunc i64 %p.nat to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 1, ptr %field, align 8, !dbg !54
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 8, ptr %field3, align 8, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 8, ptr %field4, align 8, !dbg !54
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 16, ptr %field5, align 8, !dbg !54
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 1, ptr %field6, align 8, !dbg !54
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !54
  store i64 16, ptr %field7, align 8, !dbg !54
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !54
  store i64 128, ptr %field8, align 8, !dbg !54
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !54
  store i64 1, ptr %field9, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %struct10 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 0, !dbg !55
  store i64 0, ptr %field11, align 8, !dbg !55
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 1, !dbg !55
  store i64 8, ptr %field12, align 8, !dbg !55
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 2, !dbg !55
  store i64 8, ptr %field13, align 8, !dbg !55
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 3, !dbg !55
  store i64 16, ptr %field14, align 8, !dbg !55
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 4, !dbg !55
  store i64 1, ptr %field15, align 8, !dbg !55
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 5, !dbg !55
  store i64 16, ptr %field16, align 8, !dbg !55
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 6, !dbg !55
  store i64 0, ptr %field17, align 8, !dbg !55
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 7, !dbg !55
  store i64 0, ptr %field18, align 8, !dbg !55
  %struct.i6419 = ptrtoint ptr %struct10 to i64, !dbg !55
  %ret.ptr20 = inttoptr i64 %struct.i6419 to ptr, !dbg !55
  ret ptr %ret.ptr20, !dbg !55
}

declare noalias ptr @malloc(i32)

define ptr @aarch64_default_caps() !dbg !56 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !57
  store i64 64, ptr %field, align 8, !dbg !57
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !57
  store i64 1, ptr %field1, align 8, !dbg !57
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !57
  store i64 0, ptr %field2, align 8, !dbg !57
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !57
  store i64 0, ptr %field3, align 8, !dbg !57
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !57
  store i64 0, ptr %field4, align 8, !dbg !57
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !57
  store i64 0, ptr %field5, align 8, !dbg !57
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !57
  store i64 0, ptr %field6, align 8, !dbg !57
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !57
  store i64 0, ptr %field7, align 8, !dbg !57
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !57
  store i64 0, ptr %field8, align 8, !dbg !57
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !57
  store i64 0, ptr %field9, align 8, !dbg !57
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !57
  store i64 128, ptr %field10, align 8, !dbg !57
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !57
  store i64 64, ptr %field11, align 8, !dbg !57
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !57
  store i64 4096, ptr %field12, align 8, !dbg !57
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !57
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !57
  ret ptr %ret.ptr, !dbg !57
}

define ptr @aarch64_apple_caps() !dbg !58 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 64, ptr %field, align 8, !dbg !59
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 1, ptr %field1, align 8, !dbg !59
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 0, ptr %field2, align 8, !dbg !59
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 0, ptr %field3, align 8, !dbg !59
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 1, ptr %field4, align 8, !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 1, ptr %field5, align 8, !dbg !59
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !59
  store i64 0, ptr %field6, align 8, !dbg !59
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !59
  store i64 1, ptr %field7, align 8, !dbg !59
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !59
  store i64 1, ptr %field8, align 8, !dbg !59
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !59
  store i64 1, ptr %field9, align 8, !dbg !59
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !59
  store i64 128, ptr %field10, align 8, !dbg !59
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !59
  store i64 64, ptr %field11, align 8, !dbg !59
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !59
  store i64 16384, ptr %field12, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59
}

define ptr @aarch64_data_layout(i64 %0) !dbg !60 {
entry:
  %platform = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %platform, align 8, !dbg !59
  %platform1 = load i64, ptr %platform, align 8, !dbg !65
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !65
  %call = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !65
  %pid = alloca i64, align 8, !dbg !65
  store i64 %call, ptr %pid, align 8, !dbg !65
    #dbg_declare(ptr %pid, !62, !DIExpression(), !66)
  %ps = alloca i64, align 8, !dbg !67
  store i64 4096, ptr %ps, align 8, !dbg !67
    #dbg_declare(ptr %ps, !63, !DIExpression(), !68)
  %call2 = call i1 @is_darwin_platform(i64 %call), !dbg !67
  %p.nat = zext i1 %call2 to i64, !dbg !67
  %cond = trunc i64 %p.nat to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  store i64 16384, ptr %ps, align 8, !dbg !69
  br label %merge, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 16384, %then ], [ 0, %else ], !dbg !69
  %dl_str = alloca ptr, align 8, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %dl_str, align 8, !dbg !70
    #dbg_declare(ptr %dl_str, !64, !DIExpression(), !71)
  %call3 = call i1 @is_darwin_platform(i64 %call), !dbg !70
  %p.nat4 = zext i1 %call3 to i64, !dbg !70
  %cond5 = trunc i64 %p.nat4 to i1, !dbg !70
  br i1 %cond5, label %then6, label %else7, !dbg !70

then6:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %dl_str, align 8, !dbg !72
  br label %merge8, !dbg !72

else7:                                            ; preds = %merge
  br label %merge8, !dbg !72

merge8:                                           ; preds = %else7, %then6
  %ifval9 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), %then6 ], [ 0, %else7 ], !dbg !72
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !73
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 8, ptr %field10, align 8, !dbg !73
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 1, ptr %field11, align 8, !dbg !73
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 2, ptr %field12, align 8, !dbg !73
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !73
  store i64 4, ptr %field13, align 8, !dbg !73
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !73
  store i64 8, ptr %field14, align 8, !dbg !73
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !73
  store i64 4, ptr %field15, align 8, !dbg !73
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !73
  store i64 8, ptr %field16, align 8, !dbg !73
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !73
  store i64 8, ptr %field17, align 8, !dbg !73
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !73
  store i64 16, ptr %field18, align 8, !dbg !73
  %dl_str19 = load ptr, ptr %dl_str, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %dl_str19 to i64, !dbg !73
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !73
  store i64 %v.i64, ptr %field20, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

define internal ptr @make_gp_reg(ptr %0, i1 %1, i1 %2) !dbg !74 {
entry:
  %name = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %name, align 8, !dbg !73
  %callee_saved = alloca i64, align 8, !dbg !73
  %p.nat = zext i1 %1 to i64, !dbg !73
  store i64 %p.nat, ptr %callee_saved, align 8, !dbg !73
  %allocatable = alloca i64, align 8, !dbg !73
  %p.nat1 = zext i1 %2 to i64, !dbg !73
  store i64 %p.nat1, ptr %allocatable, align 8, !dbg !73
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %name2 = load ptr, ptr %name, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 %v.i64, ptr %field, align 8, !dbg !75
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 0, ptr %field3, align 8, !dbg !75
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !75
  store i64 64, ptr %field4, align 8, !dbg !75
  %callee_saved5 = load i64, ptr %callee_saved, align 8, !dbg !75
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !75
  store i64 %callee_saved5, ptr %field6, align 8, !dbg !75
  %allocatable7 = load i64, ptr %allocatable, align 8, !dbg !75
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !75
  store i64 %allocatable7, ptr %field8, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !75
  ret ptr %ret.ptr, !dbg !75
}

define ptr @aarch64_gp_registers() !dbg !76 {
entry:
  %regs = alloca i64, align 8, !dbg !79
  %call = call i64 @List.new(), !dbg !79
  store i64 %call, ptr %regs, align 8, !dbg !79
    #dbg_declare(ptr %regs, !78, !DIExpression(), !80)
  %regs1 = load i64, ptr %regs, align 8, !dbg !79
  %call2 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !79
  %call3 = call i64 @List.push(i64 %regs1, i64 %r.nat), !dbg !79
  %regs4 = load i64, ptr %regs, align 8, !dbg !79
  %call5 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !79
  %call7 = call i64 @List.push(i64 %regs4, i64 %r.nat6), !dbg !79
  %regs8 = load i64, ptr %regs, align 8, !dbg !79
  %call9 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !79
  %call11 = call i64 @List.push(i64 %regs8, i64 %r.nat10), !dbg !79
  %regs12 = load i64, ptr %regs, align 8, !dbg !79
  %call13 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !79
  %call15 = call i64 @List.push(i64 %regs12, i64 %r.nat14), !dbg !79
  %regs16 = load i64, ptr %regs, align 8, !dbg !79
  %call17 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !79
  %call19 = call i64 @List.push(i64 %regs16, i64 %r.nat18), !dbg !79
  %regs20 = load i64, ptr %regs, align 8, !dbg !79
  %call21 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !79
  %call23 = call i64 @List.push(i64 %regs20, i64 %r.nat22), !dbg !79
  %regs24 = load i64, ptr %regs, align 8, !dbg !79
  %call25 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !79
  %call27 = call i64 @List.push(i64 %regs24, i64 %r.nat26), !dbg !79
  %regs28 = load i64, ptr %regs, align 8, !dbg !79
  %call29 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !79
  %call31 = call i64 @List.push(i64 %regs28, i64 %r.nat30), !dbg !79
  %regs32 = load i64, ptr %regs, align 8, !dbg !79
  %call33 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !79
  %call35 = call i64 @List.push(i64 %regs32, i64 %r.nat34), !dbg !79
  %regs36 = load i64, ptr %regs, align 8, !dbg !79
  %call37 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !79
  %call39 = call i64 @List.push(i64 %regs36, i64 %r.nat38), !dbg !79
  %regs40 = load i64, ptr %regs, align 8, !dbg !79
  %call41 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !79
  %call43 = call i64 @List.push(i64 %regs40, i64 %r.nat42), !dbg !79
  %regs44 = load i64, ptr %regs, align 8, !dbg !79
  %call45 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !79
  %call47 = call i64 @List.push(i64 %regs44, i64 %r.nat46), !dbg !79
  %regs48 = load i64, ptr %regs, align 8, !dbg !79
  %call49 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !79
  %call51 = call i64 @List.push(i64 %regs48, i64 %r.nat50), !dbg !79
  %regs52 = load i64, ptr %regs, align 8, !dbg !79
  %call53 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !79
  %call55 = call i64 @List.push(i64 %regs52, i64 %r.nat54), !dbg !79
  %regs56 = load i64, ptr %regs, align 8, !dbg !79
  %call57 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !79
  %call59 = call i64 @List.push(i64 %regs56, i64 %r.nat58), !dbg !79
  %regs60 = load i64, ptr %regs, align 8, !dbg !79
  %call61 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat62 = ptrtoint ptr %call61 to i64, !dbg !79
  %call63 = call i64 @List.push(i64 %regs60, i64 %r.nat62), !dbg !79
  %regs64 = load i64, ptr %regs, align 8, !dbg !79
  %call65 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat66 = ptrtoint ptr %call65 to i64, !dbg !79
  %call67 = call i64 @List.push(i64 %regs64, i64 %r.nat66), !dbg !79
  %regs68 = load i64, ptr %regs, align 8, !dbg !79
  %call69 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !79
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !79
  %call71 = call i64 @List.push(i64 %regs68, i64 %r.nat70), !dbg !79
  %regs72 = load i64, ptr %regs, align 8, !dbg !79
  %call73 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), i1 false, i1 false), !dbg !79
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !79
  %call75 = call i64 @List.push(i64 %regs72, i64 %r.nat74), !dbg !79
  %regs76 = load i64, ptr %regs, align 8, !dbg !79
  %call77 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat78 = ptrtoint ptr %call77 to i64, !dbg !79
  %call79 = call i64 @List.push(i64 %regs76, i64 %r.nat78), !dbg !79
  %regs80 = load i64, ptr %regs, align 8, !dbg !79
  %call81 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat82 = ptrtoint ptr %call81 to i64, !dbg !79
  %call83 = call i64 @List.push(i64 %regs80, i64 %r.nat82), !dbg !79
  %regs84 = load i64, ptr %regs, align 8, !dbg !79
  %call85 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !79
  %call87 = call i64 @List.push(i64 %regs84, i64 %r.nat86), !dbg !79
  %regs88 = load i64, ptr %regs, align 8, !dbg !79
  %call89 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat90 = ptrtoint ptr %call89 to i64, !dbg !79
  %call91 = call i64 @List.push(i64 %regs88, i64 %r.nat90), !dbg !79
  %regs92 = load i64, ptr %regs, align 8, !dbg !79
  %call93 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat94 = ptrtoint ptr %call93 to i64, !dbg !79
  %call95 = call i64 @List.push(i64 %regs92, i64 %r.nat94), !dbg !79
  %regs96 = load i64, ptr %regs, align 8, !dbg !79
  %call97 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat98 = ptrtoint ptr %call97 to i64, !dbg !79
  %call99 = call i64 @List.push(i64 %regs96, i64 %r.nat98), !dbg !79
  %regs100 = load i64, ptr %regs, align 8, !dbg !79
  %call101 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat102 = ptrtoint ptr %call101 to i64, !dbg !79
  %call103 = call i64 @List.push(i64 %regs100, i64 %r.nat102), !dbg !79
  %regs104 = load i64, ptr %regs, align 8, !dbg !79
  %call105 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat106 = ptrtoint ptr %call105 to i64, !dbg !79
  %call107 = call i64 @List.push(i64 %regs104, i64 %r.nat106), !dbg !79
  %regs108 = load i64, ptr %regs, align 8, !dbg !79
  %call109 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat110 = ptrtoint ptr %call109 to i64, !dbg !79
  %call111 = call i64 @List.push(i64 %regs108, i64 %r.nat110), !dbg !79
  %regs112 = load i64, ptr %regs, align 8, !dbg !79
  %call113 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !79
  %r.nat114 = ptrtoint ptr %call113 to i64, !dbg !79
  %call115 = call i64 @List.push(i64 %regs112, i64 %r.nat114), !dbg !79
  %regs116 = load i64, ptr %regs, align 8, !dbg !79
  %call117 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), i1 true, i1 false), !dbg !79
  %r.nat118 = ptrtoint ptr %call117 to i64, !dbg !79
  %call119 = call i64 @List.push(i64 %regs116, i64 %r.nat118), !dbg !79
  %regs120 = load i64, ptr %regs, align 8, !dbg !79
  %call121 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), i1 true, i1 false), !dbg !79
  %r.nat122 = ptrtoint ptr %call121 to i64, !dbg !79
  %call123 = call i64 @List.push(i64 %regs120, i64 %r.nat122), !dbg !79
  %regs124 = load i64, ptr %regs, align 8, !dbg !79
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !79
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 4, ptr %field125, align 8, !dbg !79
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 64, ptr %field126, align 8, !dbg !79
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !79
  store i64 0, ptr %field127, align 8, !dbg !79
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !79
  store i64 0, ptr %field128, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  %call129 = call i64 @List.push(i64 %regs124, i64 %struct.i64), !dbg !79
  %regs130 = load i64, ptr %regs, align 8, !dbg !81
  %ret.ptr = inttoptr i64 %regs130 to ptr, !dbg !81
  ret ptr %ret.ptr, !dbg !81
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define ptr @aarch64_callee_saved_regs(i64 %0) !dbg !82 {
entry:
  %convention = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %convention, align 8, !dbg !81
  %regs = alloca i64, align 8, !dbg !85
  %call = call i64 @List.new(), !dbg !85
  store i64 %call, ptr %regs, align 8, !dbg !85
    #dbg_declare(ptr %regs, !84, !DIExpression(), !86)
  %regs1 = load i64, ptr %regs, align 8, !dbg !85
  %call2 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !85
  %call3 = call i64 @List.push(i64 %regs1, i64 %r.nat), !dbg !85
  %regs4 = load i64, ptr %regs, align 8, !dbg !85
  %call5 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !85
  %call7 = call i64 @List.push(i64 %regs4, i64 %r.nat6), !dbg !85
  %regs8 = load i64, ptr %regs, align 8, !dbg !85
  %call9 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !85
  %call11 = call i64 @List.push(i64 %regs8, i64 %r.nat10), !dbg !85
  %regs12 = load i64, ptr %regs, align 8, !dbg !85
  %call13 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !85
  %call15 = call i64 @List.push(i64 %regs12, i64 %r.nat14), !dbg !85
  %regs16 = load i64, ptr %regs, align 8, !dbg !85
  %call17 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !85
  %call19 = call i64 @List.push(i64 %regs16, i64 %r.nat18), !dbg !85
  %regs20 = load i64, ptr %regs, align 8, !dbg !85
  %call21 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !85
  %call23 = call i64 @List.push(i64 %regs20, i64 %r.nat22), !dbg !85
  %regs24 = load i64, ptr %regs, align 8, !dbg !85
  %call25 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !85
  %call27 = call i64 @List.push(i64 %regs24, i64 %r.nat26), !dbg !85
  %regs28 = load i64, ptr %regs, align 8, !dbg !85
  %call29 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !85
  %call31 = call i64 @List.push(i64 %regs28, i64 %r.nat30), !dbg !85
  %regs32 = load i64, ptr %regs, align 8, !dbg !85
  %call33 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !85
  %call35 = call i64 @List.push(i64 %regs32, i64 %r.nat34), !dbg !85
  %regs36 = load i64, ptr %regs, align 8, !dbg !85
  %call37 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !85
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !85
  %call39 = call i64 @List.push(i64 %regs36, i64 %r.nat38), !dbg !85
  %regs40 = load i64, ptr %regs, align 8, !dbg !85
  %call41 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), i1 true, i1 false), !dbg !85
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !85
  %call43 = call i64 @List.push(i64 %regs40, i64 %r.nat42), !dbg !85
  %regs44 = load i64, ptr %regs, align 8, !dbg !85
  %call45 = call ptr @make_gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), i1 true, i1 false), !dbg !85
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !85
  %call47 = call i64 @List.push(i64 %regs44, i64 %r.nat46), !dbg !85
  %regs48 = load i64, ptr %regs, align 8, !dbg !87
  %ret.ptr = inttoptr i64 %regs48 to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87
}

define ptr @aarch64_validate_platform(i64 %0, ptr %1) !dbg !88 {
entry:
  %platform = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %platform, align 8, !dbg !87
  %caps = alloca ptr, align 8, !dbg !87
  store ptr %1, ptr %caps, align 8, !dbg !87
  %platform1 = load i64, ptr %platform, align 8, !dbg !91
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !91
  %call = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !91
  %pid = alloca i64, align 8, !dbg !91
  store i64 %call, ptr %pid, align 8, !dbg !91
    #dbg_declare(ptr %pid, !90, !DIExpression(), !92)
  %caps2 = load ptr, ptr %caps, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %caps2 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %pointer_size = load i64, ptr %field, align 8, !dbg !91
  %ne = icmp ne i64 %pointer_size, 64, !dbg !91
  %ne.i64 = zext i1 %ne to i64, !dbg !91
  %cond = trunc i64 %ne.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %caps3 = load ptr, ptr %caps, align 8, !dbg !93
  %v.i644 = ptrtoint ptr %caps3 to i64, !dbg !93
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !93
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !93
  %has_neon = load i64, ptr %field6, align 8, !dbg !93
  %not.cmp = icmp eq i64 %has_neon, 0, !dbg !93
  %not = zext i1 %not.cmp to i64, !dbg !93
  %cond7 = trunc i64 %not to i1, !dbg !93
  br i1 %cond7, label %then8, label %else9, !dbg !93

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !94

else9:                                            ; preds = %merge
  br label %merge10, !dbg !94

merge10:                                          ; preds = %else9
  %caps11 = load ptr, ptr %caps, align 8, !dbg !94
  %v.i6412 = ptrtoint ptr %caps11 to i64, !dbg !94
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !94
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !94
  %has_sve2 = load i64, ptr %field14, align 8, !dbg !94
  %cond15 = trunc i64 %has_sve2 to i1, !dbg !94
  br i1 %cond15, label %then16, label %else17, !dbg !94

then16:                                           ; preds = %merge10
  %caps19 = load ptr, ptr %caps, align 8, !dbg !94
  %v.i6420 = ptrtoint ptr %caps19 to i64, !dbg !94
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !94
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !94
  %has_sve = load i64, ptr %field22, align 8, !dbg !94
  %not.cmp23 = icmp eq i64 %has_sve, 0, !dbg !94
  %not24 = zext i1 %not.cmp23 to i64, !dbg !94
  %cond25 = trunc i64 %not24 to i1, !dbg !94
  br i1 %cond25, label %then26, label %else27, !dbg !94

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !95

merge18:                                          ; preds = %else17, %merge28
  %ifval = phi i64 [ 0, %merge28 ], [ 0, %else17 ], !dbg !95
  %caps29 = load ptr, ptr %caps, align 8, !dbg !95
  %v.i6430 = ptrtoint ptr %caps29 to i64, !dbg !95
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !95
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 6, !dbg !95
  %has_mte = load i64, ptr %field32, align 8, !dbg !95
  %cond33 = trunc i64 %has_mte to i1, !dbg !95
  br i1 %cond33, label %then34, label %else35, !dbg !95

then26:                                           ; preds = %then16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !95

else27:                                           ; preds = %then16
  br label %merge28, !dbg !95

merge28:                                          ; preds = %else27
  br label %merge18, !dbg !95

then34:                                           ; preds = %merge18
  %ne37 = icmp ne i64 %call, 0, !dbg !95
  %ne.i6438 = zext i1 %ne37 to i64, !dbg !95
  %cond39 = trunc i64 %ne.i6438 to i1, !dbg !95
  br i1 %cond39, label %then40, label %else41, !dbg !95

else35:                                           ; preds = %merge18
  br label %merge36, !dbg !96

merge36:                                          ; preds = %else35, %merge42
  %ifval50 = phi i64 [ %ifval49, %merge42 ], [ 0, %else35 ], !dbg !96
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !97

then40:                                           ; preds = %then34
  %ne43 = icmp ne i64 %call, 1, !dbg !95
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !95
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !95
  br i1 %cond45, label %then46, label %else47, !dbg !95

else41:                                           ; preds = %then34
  br label %merge42, !dbg !96

merge42:                                          ; preds = %else41, %merge48
  %ifval49 = phi i64 [ 0, %merge48 ], [ 0, %else41 ], !dbg !96
  br label %merge36, !dbg !96

then46:                                           ; preds = %then40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !96

else47:                                           ; preds = %then40
  br label %merge48, !dbg !96

merge48:                                          ; preds = %else47
  br label %merge42, !dbg !96
}

define ptr @aarch64_linker_flags(i64 %0) !dbg !98 {
entry:
  %platform = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %platform, align 8, !dbg !97
  %flags = alloca i64, align 8, !dbg !102
  %call = call i64 @List.new(), !dbg !102
  store i64 %call, ptr %flags, align 8, !dbg !102
    #dbg_declare(ptr %flags, !100, !DIExpression(), !103)
  %platform1 = load i64, ptr %platform, align 8, !dbg !104
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !104
  %call2 = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !104
  %pid = alloca i64, align 8, !dbg !104
  store i64 %call2, ptr %pid, align 8, !dbg !104
    #dbg_declare(ptr %pid, !101, !DIExpression(), !105)
  %eq = icmp eq i64 %call2, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  %flags3 = load i64, ptr %flags, align 8, !dbg !104
  %call4 = call i64 @List.push(i64 %flags3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !104
  %flags5 = load i64, ptr %flags, align 8, !dbg !104
  %call6 = call i64 @List.push(i64 %flags5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !104
  %flags7 = load i64, ptr %flags, align 8, !dbg !104
  %call8 = call i64 @List.push(i64 %flags7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !104
  %flags9 = load i64, ptr %flags, align 8, !dbg !104
  %call10 = call i64 @List.push(i64 %flags9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !104
  br label %merge, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !104
  %eq11 = icmp eq i64 %call2, 1, !dbg !104
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !104
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !104
  br i1 %cond13, label %then14, label %else15, !dbg !104

then14:                                           ; preds = %merge
  %flags17 = load i64, ptr %flags, align 8, !dbg !104
  %call18 = call i64 @List.push(i64 %flags17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !104
  %flags19 = load i64, ptr %flags, align 8, !dbg !104
  %call20 = call i64 @List.push(i64 %flags19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !104
  %flags21 = load i64, ptr %flags, align 8, !dbg !104
  %call22 = call i64 @List.push(i64 %flags21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !104
  %flags23 = load i64, ptr %flags, align 8, !dbg !104
  %call24 = call i64 @List.push(i64 %flags23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !104
  br label %merge16, !dbg !104

else15:                                           ; preds = %merge
  br label %merge16, !dbg !104

merge16:                                          ; preds = %else15, %then14
  %ifval25 = phi i64 [ %call24, %then14 ], [ 0, %else15 ], !dbg !104
  %eq26 = icmp eq i64 %call2, 2, !dbg !104
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !104
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !104
  br i1 %cond28, label %then29, label %else30, !dbg !104

then29:                                           ; preds = %merge16
  %flags32 = load i64, ptr %flags, align 8, !dbg !104
  %call33 = call i64 @List.push(i64 %flags32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !104
  %flags34 = load i64, ptr %flags, align 8, !dbg !104
  %call35 = call i64 @List.push(i64 %flags34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !104
  %flags36 = load i64, ptr %flags, align 8, !dbg !104
  %call37 = call i64 @List.push(i64 %flags36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !104
  %flags38 = load i64, ptr %flags, align 8, !dbg !104
  %call39 = call i64 @List.push(i64 %flags38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !104
  %flags40 = load i64, ptr %flags, align 8, !dbg !104
  %call41 = call i64 @List.push(i64 %flags40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !104
  br label %merge31, !dbg !104

else30:                                           ; preds = %merge16
  br label %merge31, !dbg !104

merge31:                                          ; preds = %else30, %then29
  %ifval42 = phi i64 [ %call41, %then29 ], [ 0, %else30 ], !dbg !104
  %eq43 = icmp eq i64 %call2, 3, !dbg !104
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !104
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !104
  br i1 %cond45, label %then46, label %else47, !dbg !104

then46:                                           ; preds = %merge31
  %flags49 = load i64, ptr %flags, align 8, !dbg !104
  %call50 = call i64 @List.push(i64 %flags49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !104
  %flags51 = load i64, ptr %flags, align 8, !dbg !104
  %call52 = call i64 @List.push(i64 %flags51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !104
  %flags53 = load i64, ptr %flags, align 8, !dbg !104
  %call54 = call i64 @List.push(i64 %flags53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !104
  %flags55 = load i64, ptr %flags, align 8, !dbg !104
  %call56 = call i64 @List.push(i64 %flags55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !104
  %flags57 = load i64, ptr %flags, align 8, !dbg !104
  %call58 = call i64 @List.push(i64 %flags57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !104
  br label %merge48, !dbg !104

else47:                                           ; preds = %merge31
  br label %merge48, !dbg !104

merge48:                                          ; preds = %else47, %then46
  %ifval59 = phi i64 [ %call58, %then46 ], [ 0, %else47 ], !dbg !104
  %eq60 = icmp eq i64 %call2, 4, !dbg !104
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !104
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !104
  br i1 %cond62, label %then63, label %else64, !dbg !104

then63:                                           ; preds = %merge48
  %flags66 = load i64, ptr %flags, align 8, !dbg !104
  %call67 = call i64 @List.push(i64 %flags66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !104
  %flags68 = load i64, ptr %flags, align 8, !dbg !104
  %call69 = call i64 @List.push(i64 %flags68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !104
  %flags70 = load i64, ptr %flags, align 8, !dbg !104
  %call71 = call i64 @List.push(i64 %flags70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !104
  %flags72 = load i64, ptr %flags, align 8, !dbg !104
  %call73 = call i64 @List.push(i64 %flags72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !104
  br label %merge65, !dbg !104

else64:                                           ; preds = %merge48
  br label %merge65, !dbg !104

merge65:                                          ; preds = %else64, %then63
  %ifval74 = phi i64 [ %call73, %then63 ], [ 0, %else64 ], !dbg !104
  %eq75 = icmp eq i64 %call2, 5, !dbg !104
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !104
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !104
  br i1 %cond77, label %then78, label %else79, !dbg !104

then78:                                           ; preds = %merge65
  %flags81 = load i64, ptr %flags, align 8, !dbg !104
  %call82 = call i64 @List.push(i64 %flags81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !104
  %flags83 = load i64, ptr %flags, align 8, !dbg !104
  %call84 = call i64 @List.push(i64 %flags83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !104
  %flags85 = load i64, ptr %flags, align 8, !dbg !104
  %call86 = call i64 @List.push(i64 %flags85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !104
  %flags87 = load i64, ptr %flags, align 8, !dbg !104
  %call88 = call i64 @List.push(i64 %flags87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !104
  br label %merge80, !dbg !104

else79:                                           ; preds = %merge65
  br label %merge80, !dbg !104

merge80:                                          ; preds = %else79, %then78
  %ifval89 = phi i64 [ %call88, %then78 ], [ 0, %else79 ], !dbg !104
  %eq90 = icmp eq i64 %call2, 6, !dbg !104
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !104
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !104
  br i1 %cond92, label %then93, label %else94, !dbg !104

then93:                                           ; preds = %merge80
  %flags96 = load i64, ptr %flags, align 8, !dbg !104
  %call97 = call i64 @List.push(i64 %flags96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !104
  %flags98 = load i64, ptr %flags, align 8, !dbg !104
  %call99 = call i64 @List.push(i64 %flags98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !104
  %flags100 = load i64, ptr %flags, align 8, !dbg !104
  %call101 = call i64 @List.push(i64 %flags100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !104
  %flags102 = load i64, ptr %flags, align 8, !dbg !104
  %call103 = call i64 @List.push(i64 %flags102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !104
  br label %merge95, !dbg !104

else94:                                           ; preds = %merge80
  br label %merge95, !dbg !104

merge95:                                          ; preds = %else94, %then93
  %ifval104 = phi i64 [ %call103, %then93 ], [ 0, %else94 ], !dbg !104
  %flags105 = load i64, ptr %flags, align 8, !dbg !106
  %ret.ptr = inttoptr i64 %flags105 to ptr, !dbg !106
  ret ptr %ret.ptr, !dbg !106
}

define ptr @aarch64_default_features(i64 %0) !dbg !107 {
entry:
  %platform = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %platform, align 8, !dbg !106
  %feats = alloca i64, align 8, !dbg !111
  %call = call i64 @List.new(), !dbg !111
  store i64 %call, ptr %feats, align 8, !dbg !111
    #dbg_declare(ptr %feats, !109, !DIExpression(), !112)
  %platform1 = load i64, ptr %platform, align 8, !dbg !113
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !113
  %call2 = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !113
  %pid = alloca i64, align 8, !dbg !113
  store i64 %call2, ptr %pid, align 8, !dbg !113
    #dbg_declare(ptr %pid, !110, !DIExpression(), !114)
  %feats3 = load i64, ptr %feats, align 8, !dbg !113
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !113
  %call5 = call i1 @is_darwin_platform(i64 %call2), !dbg !113
  %p.nat = zext i1 %call5 to i64, !dbg !113
  %cond = trunc i64 %p.nat to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  %feats6 = load i64, ptr %feats, align 8, !dbg !113
  %call7 = call i64 @List.push(i64 %feats6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !113
  %feats8 = load i64, ptr %feats, align 8, !dbg !113
  %call9 = call i64 @List.push(i64 %feats8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !113
  %feats10 = load i64, ptr %feats, align 8, !dbg !113
  %call11 = call i64 @List.push(i64 %feats10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !113
  %feats12 = load i64, ptr %feats, align 8, !dbg !113
  %call13 = call i64 @List.push(i64 %feats12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !113
  %feats14 = load i64, ptr %feats, align 8, !dbg !113
  %call15 = call i64 @List.push(i64 %feats14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !113
  br label %merge, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !113
  %eq = icmp eq i64 %call2, 4, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !113
  br i1 %cond16, label %then17, label %else18, !dbg !113

then17:                                           ; preds = %merge
  %feats20 = load i64, ptr %feats, align 8, !dbg !113
  %call21 = call i64 @List.push(i64 %feats20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !113
  %feats22 = load i64, ptr %feats, align 8, !dbg !113
  %call23 = call i64 @List.push(i64 %feats22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !113
  br label %merge19, !dbg !113

else18:                                           ; preds = %merge
  br label %merge19, !dbg !113

merge19:                                          ; preds = %else18, %then17
  %ifval24 = phi i64 [ %call23, %then17 ], [ 0, %else18 ], !dbg !113
  %eq25 = icmp eq i64 %call2, 6, !dbg !113
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !113
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !113
  br i1 %cond27, label %then28, label %else29, !dbg !113

then28:                                           ; preds = %merge19
  %feats31 = load i64, ptr %feats, align 8, !dbg !113
  %call32 = call i64 @List.push(i64 %feats31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !113
  br label %merge30, !dbg !113

else29:                                           ; preds = %merge19
  br label %merge30, !dbg !113

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !113
  %feats34 = load i64, ptr %feats, align 8, !dbg !115
  %ret.ptr = inttoptr i64 %feats34 to ptr, !dbg !115
  ret ptr %ret.ptr, !dbg !115
}

define ptr @aarch64_panic_strategy(i64 %0) !dbg !116 {
entry:
  %platform = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %platform, align 8, !dbg !115
  %platform1 = load i64, ptr %platform, align 8, !dbg !119
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !119
  %call = call i64 @arm64_platform_id(ptr %a.ptr), !dbg !119
  %pid = alloca i64, align 8, !dbg !119
  store i64 %call, ptr %pid, align 8, !dbg !119
    #dbg_declare(ptr %pid, !118, !DIExpression(), !120)
  %eq = icmp eq i64 %call, 6, !dbg !119
  %eq.i64 = zext i1 %eq to i64, !dbg !119
  %cond = trunc i64 %eq.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr), !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr), !dbg !122
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/aarch64.vl", directory: ".")
!2 = distinct !DISubprogram(name: "arm64_platform_id", linkageName: "arm64_platform_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 94, column: 42, scope: !2)
!6 = !DILocation(line: 96, column: 5, scope: !2)
!7 = !DILocation(line: 88, column: 37, scope: !2)
!8 = !DILocation(line: 89, column: 38, scope: !2)
!9 = !DILocation(line: 90, column: 40, scope: !2)
!10 = !DILocation(line: 91, column: 38, scope: !2)
!11 = !DILocation(line: 92, column: 36, scope: !2)
!12 = !DILocation(line: 93, column: 36, scope: !2)
!13 = distinct !DISubprogram(name: "arm64_conv_id", linkageName: "arm64_conv_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 103, column: 40, scope: !13)
!15 = !DILocation(line: 105, column: 5, scope: !13)
!16 = !DILocation(line: 101, column: 39, scope: !13)
!17 = !DILocation(line: 102, column: 41, scope: !13)
!18 = distinct !DISubprogram(name: "is_darwin_platform", linkageName: "is_darwin_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 109, column: 19, scope: !18)
!20 = !DILocation(line: 110, column: 19, scope: !18)
!21 = !DILocation(line: 111, column: 5, scope: !18)
!22 = distinct !DISubprogram(name: "aarch64_triple", linkageName: "aarch64_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "pid", scope: !22, file: !1, line: 117, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocation(line: 117, column: 5, scope: !22)
!27 = !DILocation(line: 117, scope: !22)
!28 = !DILocation(line: 118, column: 19, scope: !22)
!29 = !DILocation(line: 119, column: 19, scope: !22)
!30 = !DILocation(line: 120, column: 19, scope: !22)
!31 = !DILocation(line: 121, column: 19, scope: !22)
!32 = !DILocation(line: 122, column: 19, scope: !22)
!33 = !DILocation(line: 123, column: 19, scope: !22)
!34 = !DILocation(line: 124, column: 19, scope: !22)
!35 = !DILocation(line: 125, column: 5, scope: !22)
!36 = distinct !DISubprogram(name: "aarch64_platform_name", linkageName: "aarch64_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38}
!38 = !DILocalVariable(name: "pid", scope: !36, file: !1, line: 129, type: !25)
!39 = !DILocation(line: 129, column: 5, scope: !36)
!40 = !DILocation(line: 129, scope: !36)
!41 = !DILocation(line: 130, column: 19, scope: !36)
!42 = !DILocation(line: 131, column: 19, scope: !36)
!43 = !DILocation(line: 132, column: 19, scope: !36)
!44 = !DILocation(line: 133, column: 19, scope: !36)
!45 = !DILocation(line: 134, column: 19, scope: !36)
!46 = !DILocation(line: 135, column: 19, scope: !36)
!47 = !DILocation(line: 136, column: 19, scope: !36)
!48 = !DILocation(line: 137, column: 5, scope: !36)
!49 = distinct !DISubprogram(name: "aarch64_abi_info", linkageName: "aarch64_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51}
!51 = !DILocalVariable(name: "pid", scope: !49, file: !1, line: 143, type: !25)
!52 = !DILocation(line: 143, column: 5, scope: !49)
!53 = !DILocation(line: 143, scope: !49)
!54 = !DILocation(line: 145, column: 9, scope: !49)
!55 = !DILocation(line: 153, column: 5, scope: !49)
!56 = distinct !DISubprogram(name: "aarch64_default_caps", linkageName: "aarch64_default_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 165, column: 5, scope: !56)
!58 = distinct !DISubprogram(name: "aarch64_apple_caps", linkageName: "aarch64_apple_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 177, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "aarch64_data_layout", linkageName: "aarch64_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64}
!62 = !DILocalVariable(name: "pid", scope: !60, file: !1, line: 191, type: !25)
!63 = !DILocalVariable(name: "ps", scope: !60, file: !1, line: 192, type: !25)
!64 = !DILocalVariable(name: "dl_str", scope: !60, file: !1, line: 194, type: !25)
!65 = !DILocation(line: 191, column: 5, scope: !60)
!66 = !DILocation(line: 191, scope: !60)
!67 = !DILocation(line: 192, column: 5, scope: !60)
!68 = !DILocation(line: 192, scope: !60)
!69 = !DILocation(line: 193, column: 37, scope: !60)
!70 = !DILocation(line: 194, column: 5, scope: !60)
!71 = !DILocation(line: 194, scope: !60)
!72 = !DILocation(line: 196, column: 16, scope: !60)
!73 = !DILocation(line: 198, column: 5, scope: !60)
!74 = distinct !DISubprogram(name: "make_gp_reg", linkageName: "make_gp_reg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 212, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "aarch64_gp_registers", linkageName: "aarch64_gp_registers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78}
!78 = !DILocalVariable(name: "regs", scope: !76, file: !1, line: 220, type: !25)
!79 = !DILocation(line: 220, column: 5, scope: !76)
!80 = !DILocation(line: 220, scope: !76)
!81 = !DILocation(line: 256, column: 5, scope: !76)
!82 = distinct !DISubprogram(name: "aarch64_callee_saved_regs", linkageName: "aarch64_callee_saved_regs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "regs", scope: !82, file: !1, line: 260, type: !25)
!85 = !DILocation(line: 260, column: 5, scope: !82)
!86 = !DILocation(line: 260, scope: !82)
!87 = !DILocation(line: 273, column: 5, scope: !82)
!88 = distinct !DISubprogram(name: "aarch64_validate_platform", linkageName: "aarch64_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90}
!90 = !DILocalVariable(name: "pid", scope: !88, file: !1, line: 280, type: !25)
!91 = !DILocation(line: 280, column: 5, scope: !88)
!92 = !DILocation(line: 280, scope: !88)
!93 = !DILocation(line: 282, column: 9, scope: !88)
!94 = !DILocation(line: 285, column: 9, scope: !88)
!95 = !DILocation(line: 289, column: 13, scope: !88)
!96 = !DILocation(line: 295, column: 17, scope: !88)
!97 = !DILocation(line: 299, column: 5, scope: !88)
!98 = distinct !DISubprogram(name: "aarch64_linker_flags", linkageName: "aarch64_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100, !101}
!100 = !DILocalVariable(name: "flags", scope: !98, file: !1, line: 305, type: !25)
!101 = !DILocalVariable(name: "pid", scope: !98, file: !1, line: 306, type: !25)
!102 = !DILocation(line: 305, column: 5, scope: !98)
!103 = !DILocation(line: 305, scope: !98)
!104 = !DILocation(line: 306, column: 5, scope: !98)
!105 = !DILocation(line: 306, scope: !98)
!106 = !DILocation(line: 351, column: 5, scope: !98)
!107 = distinct !DISubprogram(name: "aarch64_default_features", linkageName: "aarch64_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110}
!109 = !DILocalVariable(name: "feats", scope: !107, file: !1, line: 357, type: !25)
!110 = !DILocalVariable(name: "pid", scope: !107, file: !1, line: 358, type: !25)
!111 = !DILocation(line: 357, column: 5, scope: !107)
!112 = !DILocation(line: 357, scope: !107)
!113 = !DILocation(line: 358, column: 5, scope: !107)
!114 = !DILocation(line: 358, scope: !107)
!115 = !DILocation(line: 372, column: 5, scope: !107)
!116 = distinct !DISubprogram(name: "aarch64_panic_strategy", linkageName: "aarch64_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118}
!118 = !DILocalVariable(name: "pid", scope: !116, file: !1, line: 378, type: !25)
!119 = !DILocation(line: 378, column: 5, scope: !116)
!120 = !DILocation(line: 378, scope: !116)
!121 = !DILocation(line: 379, column: 19, scope: !116)
!122 = !DILocation(line: 380, column: 5, scope: !116)
