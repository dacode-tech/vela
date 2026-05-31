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

declare i64 @println(i64)

declare i64 @eprintln(i64)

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

define i64 @Arm64AbiInfo.__field_get_convention(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %convention = load i64, ptr %f.ptr, align 8
  ret i64 %convention
}

define i64 @Arm64AbiInfo.__field_set_convention(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_int_arg_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %int_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %int_arg_regs
}

define i64 @Arm64AbiInfo.__field_set_int_arg_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_float_arg_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %float_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %float_arg_regs
}

define i64 @Arm64AbiInfo.__field_set_float_arg_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_stack_alignment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %stack_alignment = load i64, ptr %f.ptr, align 8
  ret i64 %stack_alignment
}

define i64 @Arm64AbiInfo.__field_set_stack_alignment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_return_in_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %return_in_regs = load i64, ptr %f.ptr, align 8
  ret i64 %return_in_regs
}

define i64 @Arm64AbiInfo.__field_set_return_in_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_max_reg_return_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %max_reg_return_size = load i64, ptr %f.ptr, align 8
  ret i64 %max_reg_return_size
}

define i64 @Arm64AbiInfo.__field_set_max_reg_return_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_red_zone_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %red_zone_size = load i64, ptr %f.ptr, align 8
  ret i64 %red_zone_size
}

define i64 @Arm64AbiInfo.__field_set_red_zone_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64AbiInfo.__field_get_variadic_all_on_stack(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %variadic_all_on_stack = load i64, ptr %f.ptr, align 8
  ret i64 %variadic_all_on_stack
}

define i64 @Arm64AbiInfo.__field_set_variadic_all_on_stack(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @Arm64Register.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_class(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %class = load i64, ptr %f.ptr, align 8
  ret i64 %class
}

define i64 @Arm64Register.__field_set_class(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_bit_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %bit_width = load i64, ptr %f.ptr, align 8
  ret i64 %bit_width
}

define i64 @Arm64Register.__field_set_bit_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_callee_saved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %callee_saved = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved
}

define i64 @Arm64Register.__field_set_callee_saved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64Register.__field_get_allocatable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %allocatable = load i64, ptr %f.ptr, align 8
  ret i64 %allocatable
}

define i64 @Arm64Register.__field_set_allocatable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @Arm64TargetCaps.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_neon(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %has_neon = load i64, ptr %f.ptr, align 8
  ret i64 %has_neon
}

define i64 @Arm64TargetCaps.__field_set_has_neon(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_sve(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_sve = load i64, ptr %f.ptr, align 8
  ret i64 %has_sve
}

define i64 @Arm64TargetCaps.__field_set_has_sve(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_sve2(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_sve2 = load i64, ptr %f.ptr, align 8
  ret i64 %has_sve2
}

define i64 @Arm64TargetCaps.__field_set_has_sve2(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_crypto(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_crypto = load i64, ptr %f.ptr, align 8
  ret i64 %has_crypto
}

define i64 @Arm64TargetCaps.__field_set_has_crypto(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_atomics(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %has_atomics = load i64, ptr %f.ptr, align 8
  ret i64 %has_atomics
}

define i64 @Arm64TargetCaps.__field_set_has_atomics(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_mte(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %has_mte = load i64, ptr %f.ptr, align 8
  ret i64 %has_mte
}

define i64 @Arm64TargetCaps.__field_set_has_mte(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_bti(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %has_bti = load i64, ptr %f.ptr, align 8
  ret i64 %has_bti
}

define i64 @Arm64TargetCaps.__field_set_has_bti(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_pac(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %has_pac = load i64, ptr %f.ptr, align 8
  ret i64 %has_pac
}

define i64 @Arm64TargetCaps.__field_set_has_pac(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_has_fp16(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %has_fp16 = load i64, ptr %f.ptr, align 8
  ret i64 %has_fp16
}

define i64 @Arm64TargetCaps.__field_set_has_fp16(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_max_vector_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %max_vector_width = load i64, ptr %f.ptr, align 8
  ret i64 %max_vector_width
}

define i64 @Arm64TargetCaps.__field_set_max_vector_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_cache_line_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %cache_line_size = load i64, ptr %f.ptr, align 8
  ret i64 %cache_line_size
}

define i64 @Arm64TargetCaps.__field_set_cache_line_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64TargetCaps.__field_get_page_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %page_size = load i64, ptr %f.ptr, align 8
  ret i64 %page_size
}

define i64 @Arm64TargetCaps.__field_set_page_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_endianness(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @Arm64DataLayout.__field_set_endianness(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_pointer_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @Arm64DataLayout.__field_set_pointer_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i8_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %i8_align = load i64, ptr %f.ptr, align 8
  ret i64 %i8_align
}

define i64 @Arm64DataLayout.__field_set_i8_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i16_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %i16_align = load i64, ptr %f.ptr, align 8
  ret i64 %i16_align
}

define i64 @Arm64DataLayout.__field_set_i16_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @Arm64DataLayout.__field_set_i32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_i64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %i64_align = load i64, ptr %f.ptr, align 8
  ret i64 %i64_align
}

define i64 @Arm64DataLayout.__field_set_i64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_f32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @Arm64DataLayout.__field_set_f32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_f64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %f64_align = load i64, ptr %f.ptr, align 8
  ret i64 %f64_align
}

define i64 @Arm64DataLayout.__field_set_f64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_aggregate_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %aggregate_align = load i64, ptr %f.ptr, align 8
  ret i64 %aggregate_align
}

define i64 @Arm64DataLayout.__field_set_aggregate_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_stack_natural_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %stack_natural_align = load i64, ptr %f.ptr, align 8
  ret i64 %stack_natural_align
}

define i64 @Arm64DataLayout.__field_set_stack_natural_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Arm64DataLayout.__field_get_llvm_data_layout(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @Arm64DataLayout.__field_set_llvm_data_layout(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @arm64_platform_id(i64 %0) !dbg !2 {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 8
  %p1 = load i64, ptr %p, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %p1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 99, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !16

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !16
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !9
}

define internal i64 @arm64_conv_id(i64 %0) !dbg !17 {
entry:
  %c = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %c, align 8, !dbg !10
  %c1 = load i64, ptr %c, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %c1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 99, !dbg !19

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !18
}

define internal i64 @is_darwin_platform(i64 %0) !dbg !22 {
entry:
  %pid = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %pid, align 8, !dbg !19
  %pid1 = load i64, ptr %pid, align 8, !dbg !19, !tbaa !5
  %eq = icmp eq i64 %pid1, 2, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 1, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %pid2 = load i64, ptr %pid, align 8, !dbg !23, !tbaa !5
  %eq3 = icmp eq i64 %pid2, 3, !dbg !23
  %eq.i644 = zext i1 %eq3 to i64, !dbg !23
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !23
  br i1 %cond5, label %then6, label %else7, !dbg !23

then6:                                            ; preds = %merge
  ret i64 1, !dbg !24

else7:                                            ; preds = %merge
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !25
}

define i64 @aarch64_triple(i64 %0) !dbg !26 {
entry:
  %platform = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %platform, align 8, !dbg !25
  %platform1 = load i64, ptr %platform, align 8, !dbg !30, !tbaa !5
  %call = call i64 @arm64_platform_id(i64 %platform1), !dbg !30
  %pid = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %pid, align 8, !dbg !30
    #dbg_declare(ptr %pid, !28, !DIExpression(), !31)
  %eq = icmp eq i64 %call, 0, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !32
  %eq.i643 = zext i1 %eq2 to i64, !dbg !32
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !32
  br i1 %cond4, label %then5, label %else6, !dbg !32

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !33

else6:                                            ; preds = %merge
  br label %merge7, !dbg !33

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !33
  %eq.i649 = zext i1 %eq8 to i64, !dbg !33
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !33
  br i1 %cond10, label %then11, label %else12, !dbg !33

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !34

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !34

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !34
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !34
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !34
  br i1 %cond16, label %then17, label %else18, !dbg !34

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !35

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !35

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !35
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !35
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !35
  br i1 %cond22, label %then23, label %else24, !dbg !35

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !36

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !36

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !36
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !36
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !36
  br i1 %cond28, label %then29, label %else30, !dbg !36

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !37

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !37

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 6, !dbg !37
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !37
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !37
  br i1 %cond34, label %then35, label %else36, !dbg !37

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !38

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !38

merge37:                                          ; preds = %else36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !39
}

define i64 @aarch64_platform_name(i64 %0) !dbg !40 {
entry:
  %platform = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %platform, align 8, !dbg !39
  %platform1 = load i64, ptr %platform, align 8, !dbg !43, !tbaa !5
  %call = call i64 @arm64_platform_id(i64 %platform1), !dbg !43
  %pid = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %pid, align 8, !dbg !43
    #dbg_declare(ptr %pid, !42, !DIExpression(), !44)
  %eq = icmp eq i64 %call, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !45
  %eq.i643 = zext i1 %eq2 to i64, !dbg !45
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !45
  br i1 %cond4, label %then5, label %else6, !dbg !45

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !46

else6:                                            ; preds = %merge
  br label %merge7, !dbg !46

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !46
  %eq.i649 = zext i1 %eq8 to i64, !dbg !46
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !46
  br i1 %cond10, label %then11, label %else12, !dbg !46

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !47

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !47

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !47
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !47
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !47
  br i1 %cond16, label %then17, label %else18, !dbg !47

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !48

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !48

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !48
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !48
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !48
  br i1 %cond22, label %then23, label %else24, !dbg !48

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !49

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !49

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !49
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !49
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !49
  br i1 %cond28, label %then29, label %else30, !dbg !49

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !50

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !50

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 6, !dbg !50
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !50
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !50
  br i1 %cond34, label %then35, label %else36, !dbg !50

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !51

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !51

merge37:                                          ; preds = %else36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !52
}

define i64 @aarch64_abi_info(i64 %0) !dbg !53 {
entry:
  %platform = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %platform, align 8, !dbg !52
  %platform1 = load i64, ptr %platform, align 8, !dbg !56, !tbaa !5
  %call = call i64 @arm64_platform_id(i64 %platform1), !dbg !56
  %pid = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %pid, align 8, !dbg !56
    #dbg_declare(ptr %pid, !55, !DIExpression(), !57)
  %call2 = call i64 @is_darwin_platform(i64 %call), !dbg !56
  %cond = trunc i64 %call2 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 1, ptr %field, align 8, !dbg !58
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 8, ptr %field3, align 8, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 8, ptr %field4, align 8, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 16, ptr %field5, align 8, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 1, ptr %field6, align 8, !dbg !58
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !58
  store i64 16, ptr %field7, align 8, !dbg !58
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !58
  store i64 128, ptr %field8, align 8, !dbg !58
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !58
  store i64 1, ptr %field9, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  ret i64 %struct.i64, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %struct10 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 0, !dbg !59
  store i64 0, ptr %field11, align 8, !dbg !59
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 1, !dbg !59
  store i64 8, ptr %field12, align 8, !dbg !59
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 2, !dbg !59
  store i64 8, ptr %field13, align 8, !dbg !59
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 3, !dbg !59
  store i64 16, ptr %field14, align 8, !dbg !59
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 4, !dbg !59
  store i64 1, ptr %field15, align 8, !dbg !59
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 5, !dbg !59
  store i64 16, ptr %field16, align 8, !dbg !59
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 6, !dbg !59
  store i64 0, ptr %field17, align 8, !dbg !59
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 7, !dbg !59
  store i64 0, ptr %field18, align 8, !dbg !59
  %struct.i6419 = ptrtoint ptr %struct10 to i64, !dbg !59
  ret i64 %struct.i6419, !dbg !59
}

declare noalias ptr @malloc(i32)

define i64 @aarch64_default_caps() !dbg !60 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !61
  store i64 64, ptr %field, align 8, !dbg !61
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !61
  store i64 1, ptr %field1, align 8, !dbg !61
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !61
  store i64 0, ptr %field2, align 8, !dbg !61
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !61
  store i64 0, ptr %field3, align 8, !dbg !61
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !61
  store i64 0, ptr %field4, align 8, !dbg !61
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !61
  store i64 0, ptr %field5, align 8, !dbg !61
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !61
  store i64 0, ptr %field6, align 8, !dbg !61
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !61
  store i64 0, ptr %field7, align 8, !dbg !61
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !61
  store i64 0, ptr %field8, align 8, !dbg !61
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !61
  store i64 0, ptr %field9, align 8, !dbg !61
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !61
  store i64 128, ptr %field10, align 8, !dbg !61
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !61
  store i64 64, ptr %field11, align 8, !dbg !61
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !61
  store i64 4096, ptr %field12, align 8, !dbg !61
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !61
  ret i64 %struct.i64, !dbg !61
}

define i64 @aarch64_apple_caps() !dbg !62 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 64, ptr %field, align 8, !dbg !63
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !63
  store i64 1, ptr %field1, align 8, !dbg !63
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !63
  store i64 0, ptr %field2, align 8, !dbg !63
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !63
  store i64 0, ptr %field3, align 8, !dbg !63
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !63
  store i64 1, ptr %field4, align 8, !dbg !63
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !63
  store i64 1, ptr %field5, align 8, !dbg !63
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !63
  store i64 0, ptr %field6, align 8, !dbg !63
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !63
  store i64 1, ptr %field7, align 8, !dbg !63
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !63
  store i64 1, ptr %field8, align 8, !dbg !63
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !63
  store i64 1, ptr %field9, align 8, !dbg !63
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !63
  store i64 128, ptr %field10, align 8, !dbg !63
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !63
  store i64 64, ptr %field11, align 8, !dbg !63
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !63
  store i64 16384, ptr %field12, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !63
  ret i64 %struct.i64, !dbg !63
}

define i64 @aarch64_data_layout(i64 %0) !dbg !64 {
entry:
  %platform = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %platform, align 8, !dbg !63
  %platform1 = load i64, ptr %platform, align 8, !dbg !69, !tbaa !5
  %call = call i64 @arm64_platform_id(i64 %platform1), !dbg !69
  %pid = alloca i64, align 8, !dbg !69
  store i64 %call, ptr %pid, align 8, !dbg !69
    #dbg_declare(ptr %pid, !66, !DIExpression(), !70)
  %ps = alloca i64, align 8, !dbg !71
  store i64 4096, ptr %ps, align 8, !dbg !71, !tbaa !5
    #dbg_declare(ptr %ps, !67, !DIExpression(), !72)
  %call2 = call i64 @is_darwin_platform(i64 %call), !dbg !71
  %cond = trunc i64 %call2 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  store i64 16384, ptr %ps, align 8, !dbg !73, !tbaa !5
  br label %merge, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 16384, %then ], [ 0, %else ], !dbg !73
  %dl_str = alloca i64, align 8, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %dl_str, align 8, !dbg !74, !tbaa !5
    #dbg_declare(ptr %dl_str, !68, !DIExpression(), !75)
  %call3 = call i64 @is_darwin_platform(i64 %call), !dbg !74
  %cond4 = trunc i64 %call3 to i1, !dbg !74
  br i1 %cond4, label %then5, label %else6, !dbg !74

then5:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %dl_str, align 8, !dbg !76, !tbaa !5
  br label %merge7, !dbg !76

else6:                                            ; preds = %merge
  br label %merge7, !dbg !76

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), %then5 ], [ 0, %else6 ], !dbg !76
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !77
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 8, ptr %field9, align 8, !dbg !77
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 1, ptr %field10, align 8, !dbg !77
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !77
  store i64 2, ptr %field11, align 8, !dbg !77
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !77
  store i64 4, ptr %field12, align 8, !dbg !77
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !77
  store i64 8, ptr %field13, align 8, !dbg !77
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !77
  store i64 4, ptr %field14, align 8, !dbg !77
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !77
  store i64 8, ptr %field15, align 8, !dbg !77
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !77
  store i64 8, ptr %field16, align 8, !dbg !77
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !77
  store i64 16, ptr %field17, align 8, !dbg !77
  %dl_str18 = load i64, ptr %dl_str, align 8, !dbg !77, !tbaa !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !77
  store i64 %dl_str18, ptr %field19, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  ret i64 %struct.i64, !dbg !77
}

define internal i64 @make_gp_reg(i64 %0, i64 %1, i64 %2) !dbg !78 {
entry:
  %name = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %name, align 8, !dbg !77
  %callee_saved = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %callee_saved, align 8, !dbg !77
  %allocatable = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %allocatable, align 8, !dbg !77
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %name1 = load i64, ptr %name, align 8, !dbg !79, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 %name1, ptr %field, align 8, !dbg !79
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 0, ptr %field2, align 8, !dbg !79
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 64, ptr %field3, align 8, !dbg !79
  %callee_saved4 = load i64, ptr %callee_saved, align 8, !dbg !79, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !79
  store i64 %callee_saved4, ptr %field5, align 8, !dbg !79
  %allocatable6 = load i64, ptr %allocatable, align 8, !dbg !79, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !79
  store i64 %allocatable6, ptr %field7, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  ret i64 %struct.i64, !dbg !79
}

define i64 @aarch64_gp_registers() !dbg !80 {
entry:
  %regs = alloca i64, align 8, !dbg !83
  %call = call i64 @List.new(), !dbg !83
  store i64 %call, ptr %regs, align 8, !dbg !83, !tbaa !5
    #dbg_declare(ptr %regs, !82, !DIExpression(), !84)
  %regs1 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call2 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call3 = call i64 @List.push(i64 %regs1, i64 %call2), !dbg !83
  %regs4 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call5 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call6 = call i64 @List.push(i64 %regs4, i64 %call5), !dbg !83
  %regs7 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call8 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call9 = call i64 @List.push(i64 %regs7, i64 %call8), !dbg !83
  %regs10 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call11 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call12 = call i64 @List.push(i64 %regs10, i64 %call11), !dbg !83
  %regs13 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call14 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call15 = call i64 @List.push(i64 %regs13, i64 %call14), !dbg !83
  %regs16 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call17 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call18 = call i64 @List.push(i64 %regs16, i64 %call17), !dbg !83
  %regs19 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call20 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call21 = call i64 @List.push(i64 %regs19, i64 %call20), !dbg !83
  %regs22 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call23 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call24 = call i64 @List.push(i64 %regs22, i64 %call23), !dbg !83
  %regs25 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call26 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call27 = call i64 @List.push(i64 %regs25, i64 %call26), !dbg !83
  %regs28 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call29 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call30 = call i64 @List.push(i64 %regs28, i64 %call29), !dbg !83
  %regs31 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call32 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call33 = call i64 @List.push(i64 %regs31, i64 %call32), !dbg !83
  %regs34 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call35 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call36 = call i64 @List.push(i64 %regs34, i64 %call35), !dbg !83
  %regs37 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call38 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call39 = call i64 @List.push(i64 %regs37, i64 %call38), !dbg !83
  %regs40 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call41 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call42 = call i64 @List.push(i64 %regs40, i64 %call41), !dbg !83
  %regs43 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call44 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call45 = call i64 @List.push(i64 %regs43, i64 %call44), !dbg !83
  %regs46 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call47 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call48 = call i64 @List.push(i64 %regs46, i64 %call47), !dbg !83
  %regs49 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call50 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call51 = call i64 @List.push(i64 %regs49, i64 %call50), !dbg !83
  %regs52 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call53 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !83
  %call54 = call i64 @List.push(i64 %regs52, i64 %call53), !dbg !83
  %regs55 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call56 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 0, i64 0), !dbg !83
  %call57 = call i64 @List.push(i64 %regs55, i64 %call56), !dbg !83
  %regs58 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call59 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call60 = call i64 @List.push(i64 %regs58, i64 %call59), !dbg !83
  %regs61 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call62 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call63 = call i64 @List.push(i64 %regs61, i64 %call62), !dbg !83
  %regs64 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call65 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call66 = call i64 @List.push(i64 %regs64, i64 %call65), !dbg !83
  %regs67 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call68 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call69 = call i64 @List.push(i64 %regs67, i64 %call68), !dbg !83
  %regs70 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call71 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call72 = call i64 @List.push(i64 %regs70, i64 %call71), !dbg !83
  %regs73 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call74 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call75 = call i64 @List.push(i64 %regs73, i64 %call74), !dbg !83
  %regs76 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call77 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call78 = call i64 @List.push(i64 %regs76, i64 %call77), !dbg !83
  %regs79 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call80 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call81 = call i64 @List.push(i64 %regs79, i64 %call80), !dbg !83
  %regs82 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call83 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call84 = call i64 @List.push(i64 %regs82, i64 %call83), !dbg !83
  %regs85 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call86 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !83
  %call87 = call i64 @List.push(i64 %regs85, i64 %call86), !dbg !83
  %regs88 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call89 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 1, i64 0), !dbg !83
  %call90 = call i64 @List.push(i64 %regs88, i64 %call89), !dbg !83
  %regs91 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %call92 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 1, i64 0), !dbg !83
  %call93 = call i64 @List.push(i64 %regs91, i64 %call92), !dbg !83
  %regs94 = load i64, ptr %regs, align 8, !dbg !83, !tbaa !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !83
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !83
  store i64 4, ptr %field95, align 8, !dbg !83
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !83
  store i64 64, ptr %field96, align 8, !dbg !83
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !83
  store i64 0, ptr %field97, align 8, !dbg !83
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !83
  store i64 0, ptr %field98, align 8, !dbg !83
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !83
  %call99 = call i64 @List.push(i64 %regs94, i64 %struct.i64), !dbg !83
  %regs100 = load i64, ptr %regs, align 8, !dbg !85, !tbaa !5
  ret i64 %regs100, !dbg !85
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @aarch64_callee_saved_regs(i64 %0) !dbg !86 {
entry:
  %convention = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %convention, align 8, !dbg !85
  %regs = alloca i64, align 8, !dbg !89
  %call = call i64 @List.new(), !dbg !89
  store i64 %call, ptr %regs, align 8, !dbg !89, !tbaa !5
    #dbg_declare(ptr %regs, !88, !DIExpression(), !90)
  %regs1 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call2 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call3 = call i64 @List.push(i64 %regs1, i64 %call2), !dbg !89
  %regs4 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call5 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call6 = call i64 @List.push(i64 %regs4, i64 %call5), !dbg !89
  %regs7 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call8 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call9 = call i64 @List.push(i64 %regs7, i64 %call8), !dbg !89
  %regs10 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call11 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call12 = call i64 @List.push(i64 %regs10, i64 %call11), !dbg !89
  %regs13 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call14 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call15 = call i64 @List.push(i64 %regs13, i64 %call14), !dbg !89
  %regs16 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call17 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call18 = call i64 @List.push(i64 %regs16, i64 %call17), !dbg !89
  %regs19 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call20 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call21 = call i64 @List.push(i64 %regs19, i64 %call20), !dbg !89
  %regs22 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call23 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call24 = call i64 @List.push(i64 %regs22, i64 %call23), !dbg !89
  %regs25 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call26 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call27 = call i64 @List.push(i64 %regs25, i64 %call26), !dbg !89
  %regs28 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call29 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !89
  %call30 = call i64 @List.push(i64 %regs28, i64 %call29), !dbg !89
  %regs31 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call32 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 1, i64 0), !dbg !89
  %call33 = call i64 @List.push(i64 %regs31, i64 %call32), !dbg !89
  %regs34 = load i64, ptr %regs, align 8, !dbg !89, !tbaa !5
  %call35 = call i64 @make_gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 1, i64 0), !dbg !89
  %call36 = call i64 @List.push(i64 %regs34, i64 %call35), !dbg !89
  %regs37 = load i64, ptr %regs, align 8, !dbg !91, !tbaa !5
  ret i64 %regs37, !dbg !91
}

define i64 @aarch64_validate_platform(i64 %0, i64 %1) !dbg !92 {
entry:
  %platform = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %platform, align 8, !dbg !91
  %caps = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %caps, align 8, !dbg !91
  %platform1 = load i64, ptr %platform, align 8, !dbg !95, !tbaa !5
  %call = call i64 @arm64_platform_id(i64 %platform1), !dbg !95
  %pid = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %pid, align 8, !dbg !95
    #dbg_declare(ptr %pid, !94, !DIExpression(), !96)
  %caps2 = load i64, ptr %caps, align 8, !dbg !95, !tbaa !5
  %s.ptr = inttoptr i64 %caps2 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !95
  %pointer_size = load i64, ptr %field, align 8, !dbg !95
  %ne = icmp ne i64 %pointer_size, 64, !dbg !95
  %ne.i64 = zext i1 %ne to i64, !dbg !95
  %cond = trunc i64 %ne.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %caps3 = load i64, ptr %caps, align 8, !dbg !97, !tbaa !5
  %s.ptr4 = inttoptr i64 %caps3 to ptr, !dbg !97
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !97
  %has_neon = load i64, ptr %field5, align 8, !dbg !97
  %not.cmp = icmp eq i64 %has_neon, 0, !dbg !97
  %not = zext i1 %not.cmp to i64, !dbg !97
  %cond6 = trunc i64 %not to i1, !dbg !97
  br i1 %cond6, label %then7, label %else8, !dbg !97

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !98

else8:                                            ; preds = %merge
  br label %merge9, !dbg !98

merge9:                                           ; preds = %else8
  %caps10 = load i64, ptr %caps, align 8, !dbg !98, !tbaa !5
  %s.ptr11 = inttoptr i64 %caps10 to ptr, !dbg !98
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !98
  %has_sve2 = load i64, ptr %field12, align 8, !dbg !98
  %cond13 = trunc i64 %has_sve2 to i1, !dbg !98
  br i1 %cond13, label %then14, label %else15, !dbg !98

then14:                                           ; preds = %merge9
  %caps17 = load i64, ptr %caps, align 8, !dbg !98, !tbaa !5
  %s.ptr18 = inttoptr i64 %caps17 to ptr, !dbg !98
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !98
  %has_sve = load i64, ptr %field19, align 8, !dbg !98
  %not.cmp20 = icmp eq i64 %has_sve, 0, !dbg !98
  %not21 = zext i1 %not.cmp20 to i64, !dbg !98
  %cond22 = trunc i64 %not21 to i1, !dbg !98
  br i1 %cond22, label %then23, label %else24, !dbg !98

else15:                                           ; preds = %merge9
  br label %merge16, !dbg !99

merge16:                                          ; preds = %else15, %merge25
  %ifval = phi i64 [ 0, %merge25 ], [ 0, %else15 ], !dbg !99
  %caps26 = load i64, ptr %caps, align 8, !dbg !99, !tbaa !5
  %s.ptr27 = inttoptr i64 %caps26 to ptr, !dbg !99
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 6, !dbg !99
  %has_mte = load i64, ptr %field28, align 8, !dbg !99
  %cond29 = trunc i64 %has_mte to i1, !dbg !99
  br i1 %cond29, label %then30, label %else31, !dbg !99

then23:                                           ; preds = %then14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !99

else24:                                           ; preds = %then14
  br label %merge25, !dbg !99

merge25:                                          ; preds = %else24
  br label %merge16, !dbg !99

then30:                                           ; preds = %merge16
  %ne33 = icmp ne i64 %call, 0, !dbg !99
  %ne.i6434 = zext i1 %ne33 to i64, !dbg !99
  %cond35 = trunc i64 %ne.i6434 to i1, !dbg !99
  br i1 %cond35, label %then36, label %else37, !dbg !99

else31:                                           ; preds = %merge16
  br label %merge32, !dbg !100

merge32:                                          ; preds = %else31, %merge38
  %ifval46 = phi i64 [ %ifval45, %merge38 ], [ 0, %else31 ], !dbg !100
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !101

then36:                                           ; preds = %then30
  %ne39 = icmp ne i64 %call, 1, !dbg !99
  %ne.i6440 = zext i1 %ne39 to i64, !dbg !99
  %cond41 = trunc i64 %ne.i6440 to i1, !dbg !99
  br i1 %cond41, label %then42, label %else43, !dbg !99

else37:                                           ; preds = %then30
  br label %merge38, !dbg !100

merge38:                                          ; preds = %else37, %merge44
  %ifval45 = phi i64 [ 0, %merge44 ], [ 0, %else37 ], !dbg !100
  br label %merge32, !dbg !100

then42:                                           ; preds = %then36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !100

else43:                                           ; preds = %then36
  br label %merge44, !dbg !100

merge44:                                          ; preds = %else43
  br label %merge38, !dbg !100
}

define i64 @aarch64_linker_flags(i64 %0) !dbg !102 {
entry:
  %platform = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %platform, align 8, !dbg !101
  %flags = alloca i64, align 8, !dbg !106
  %call = call i64 @List.new(), !dbg !106
  store i64 %call, ptr %flags, align 8, !dbg !106, !tbaa !5
    #dbg_declare(ptr %flags, !104, !DIExpression(), !107)
  %platform1 = load i64, ptr %platform, align 8, !dbg !108, !tbaa !5
  %call2 = call i64 @arm64_platform_id(i64 %platform1), !dbg !108
  %pid = alloca i64, align 8, !dbg !108
  store i64 %call2, ptr %pid, align 8, !dbg !108
    #dbg_declare(ptr %pid, !105, !DIExpression(), !109)
  %eq = icmp eq i64 %call2, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  %flags3 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call4 = call i64 @List.push(i64 %flags3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !108
  %flags5 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call6 = call i64 @List.push(i64 %flags5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !108
  %flags7 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call8 = call i64 @List.push(i64 %flags7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !108
  %flags9 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call10 = call i64 @List.push(i64 %flags9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !108
  br label %merge, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !108
  %eq11 = icmp eq i64 %call2, 1, !dbg !108
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !108
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !108
  br i1 %cond13, label %then14, label %else15, !dbg !108

then14:                                           ; preds = %merge
  %flags17 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call18 = call i64 @List.push(i64 %flags17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !108
  %flags19 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call20 = call i64 @List.push(i64 %flags19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !108
  %flags21 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call22 = call i64 @List.push(i64 %flags21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !108
  %flags23 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call24 = call i64 @List.push(i64 %flags23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !108
  br label %merge16, !dbg !108

else15:                                           ; preds = %merge
  br label %merge16, !dbg !108

merge16:                                          ; preds = %else15, %then14
  %ifval25 = phi i64 [ %call24, %then14 ], [ 0, %else15 ], !dbg !108
  %eq26 = icmp eq i64 %call2, 2, !dbg !108
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !108
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !108
  br i1 %cond28, label %then29, label %else30, !dbg !108

then29:                                           ; preds = %merge16
  %flags32 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call33 = call i64 @List.push(i64 %flags32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !108
  %flags34 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call35 = call i64 @List.push(i64 %flags34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !108
  %flags36 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call37 = call i64 @List.push(i64 %flags36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !108
  %flags38 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call39 = call i64 @List.push(i64 %flags38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !108
  %flags40 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call41 = call i64 @List.push(i64 %flags40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !108
  br label %merge31, !dbg !108

else30:                                           ; preds = %merge16
  br label %merge31, !dbg !108

merge31:                                          ; preds = %else30, %then29
  %ifval42 = phi i64 [ %call41, %then29 ], [ 0, %else30 ], !dbg !108
  %eq43 = icmp eq i64 %call2, 3, !dbg !108
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !108
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !108
  br i1 %cond45, label %then46, label %else47, !dbg !108

then46:                                           ; preds = %merge31
  %flags49 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call50 = call i64 @List.push(i64 %flags49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !108
  %flags51 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call52 = call i64 @List.push(i64 %flags51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !108
  %flags53 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call54 = call i64 @List.push(i64 %flags53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !108
  %flags55 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call56 = call i64 @List.push(i64 %flags55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !108
  %flags57 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call58 = call i64 @List.push(i64 %flags57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !108
  br label %merge48, !dbg !108

else47:                                           ; preds = %merge31
  br label %merge48, !dbg !108

merge48:                                          ; preds = %else47, %then46
  %ifval59 = phi i64 [ %call58, %then46 ], [ 0, %else47 ], !dbg !108
  %eq60 = icmp eq i64 %call2, 4, !dbg !108
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !108
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !108
  br i1 %cond62, label %then63, label %else64, !dbg !108

then63:                                           ; preds = %merge48
  %flags66 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call67 = call i64 @List.push(i64 %flags66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !108
  %flags68 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call69 = call i64 @List.push(i64 %flags68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !108
  %flags70 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call71 = call i64 @List.push(i64 %flags70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !108
  %flags72 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call73 = call i64 @List.push(i64 %flags72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !108
  br label %merge65, !dbg !108

else64:                                           ; preds = %merge48
  br label %merge65, !dbg !108

merge65:                                          ; preds = %else64, %then63
  %ifval74 = phi i64 [ %call73, %then63 ], [ 0, %else64 ], !dbg !108
  %eq75 = icmp eq i64 %call2, 5, !dbg !108
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !108
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !108
  br i1 %cond77, label %then78, label %else79, !dbg !108

then78:                                           ; preds = %merge65
  %flags81 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call82 = call i64 @List.push(i64 %flags81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !108
  %flags83 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call84 = call i64 @List.push(i64 %flags83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !108
  %flags85 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call86 = call i64 @List.push(i64 %flags85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !108
  %flags87 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call88 = call i64 @List.push(i64 %flags87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !108
  br label %merge80, !dbg !108

else79:                                           ; preds = %merge65
  br label %merge80, !dbg !108

merge80:                                          ; preds = %else79, %then78
  %ifval89 = phi i64 [ %call88, %then78 ], [ 0, %else79 ], !dbg !108
  %eq90 = icmp eq i64 %call2, 6, !dbg !108
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !108
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !108
  br i1 %cond92, label %then93, label %else94, !dbg !108

then93:                                           ; preds = %merge80
  %flags96 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call97 = call i64 @List.push(i64 %flags96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !108
  %flags98 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call99 = call i64 @List.push(i64 %flags98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !108
  %flags100 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call101 = call i64 @List.push(i64 %flags100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !108
  %flags102 = load i64, ptr %flags, align 8, !dbg !108, !tbaa !5
  %call103 = call i64 @List.push(i64 %flags102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !108
  br label %merge95, !dbg !108

else94:                                           ; preds = %merge80
  br label %merge95, !dbg !108

merge95:                                          ; preds = %else94, %then93
  %ifval104 = phi i64 [ %call103, %then93 ], [ 0, %else94 ], !dbg !108
  %flags105 = load i64, ptr %flags, align 8, !dbg !110, !tbaa !5
  ret i64 %flags105, !dbg !110
}

define i64 @aarch64_default_features(i64 %0) !dbg !111 {
entry:
  %platform = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %platform, align 8, !dbg !110
  %feats = alloca i64, align 8, !dbg !115
  %call = call i64 @List.new(), !dbg !115
  store i64 %call, ptr %feats, align 8, !dbg !115, !tbaa !5
    #dbg_declare(ptr %feats, !113, !DIExpression(), !116)
  %platform1 = load i64, ptr %platform, align 8, !dbg !117, !tbaa !5
  %call2 = call i64 @arm64_platform_id(i64 %platform1), !dbg !117
  %pid = alloca i64, align 8, !dbg !117
  store i64 %call2, ptr %pid, align 8, !dbg !117
    #dbg_declare(ptr %pid, !114, !DIExpression(), !118)
  %feats3 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !117
  %call5 = call i64 @is_darwin_platform(i64 %call2), !dbg !117
  %cond = trunc i64 %call5 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  %feats6 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call7 = call i64 @List.push(i64 %feats6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !117
  %feats8 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call9 = call i64 @List.push(i64 %feats8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !117
  %feats10 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call11 = call i64 @List.push(i64 %feats10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !117
  %feats12 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call13 = call i64 @List.push(i64 %feats12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !117
  %feats14 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call15 = call i64 @List.push(i64 %feats14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !117
  br label %merge, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !117
  %eq = icmp eq i64 %call2, 4, !dbg !117
  %eq.i64 = zext i1 %eq to i64, !dbg !117
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !117
  br i1 %cond16, label %then17, label %else18, !dbg !117

then17:                                           ; preds = %merge
  %feats20 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call21 = call i64 @List.push(i64 %feats20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !117
  %feats22 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call23 = call i64 @List.push(i64 %feats22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !117
  br label %merge19, !dbg !117

else18:                                           ; preds = %merge
  br label %merge19, !dbg !117

merge19:                                          ; preds = %else18, %then17
  %ifval24 = phi i64 [ %call23, %then17 ], [ 0, %else18 ], !dbg !117
  %eq25 = icmp eq i64 %call2, 6, !dbg !117
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !117
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !117
  br i1 %cond27, label %then28, label %else29, !dbg !117

then28:                                           ; preds = %merge19
  %feats31 = load i64, ptr %feats, align 8, !dbg !117, !tbaa !5
  %call32 = call i64 @List.push(i64 %feats31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !117
  br label %merge30, !dbg !117

else29:                                           ; preds = %merge19
  br label %merge30, !dbg !117

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !117
  %feats34 = load i64, ptr %feats, align 8, !dbg !119, !tbaa !5
  ret i64 %feats34, !dbg !119
}

define i64 @aarch64_panic_strategy(i64 %0) !dbg !120 {
entry:
  %platform = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %platform, align 8, !dbg !119
  %platform1 = load i64, ptr %platform, align 8, !dbg !123, !tbaa !5
  %call = call i64 @arm64_platform_id(i64 %platform1), !dbg !123
  %pid = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %pid, align 8, !dbg !123
    #dbg_declare(ptr %pid, !122, !DIExpression(), !124)
  %eq = icmp eq i64 %call, 6, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), !dbg !126
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/aarch64.vl", directory: ".")
!2 = distinct !DISubprogram(name: "arm64_platform_id", linkageName: "arm64_platform_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 94, column: 42, scope: !2)
!10 = !DILocation(line: 96, column: 5, scope: !2)
!11 = !DILocation(line: 88, column: 37, scope: !2)
!12 = !DILocation(line: 89, column: 38, scope: !2)
!13 = !DILocation(line: 90, column: 40, scope: !2)
!14 = !DILocation(line: 91, column: 38, scope: !2)
!15 = !DILocation(line: 92, column: 36, scope: !2)
!16 = !DILocation(line: 93, column: 36, scope: !2)
!17 = distinct !DISubprogram(name: "arm64_conv_id", linkageName: "arm64_conv_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 103, column: 40, scope: !17)
!19 = !DILocation(line: 105, column: 5, scope: !17)
!20 = !DILocation(line: 101, column: 39, scope: !17)
!21 = !DILocation(line: 102, column: 41, scope: !17)
!22 = distinct !DISubprogram(name: "is_darwin_platform", linkageName: "is_darwin_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 109, column: 19, scope: !22)
!24 = !DILocation(line: 110, column: 19, scope: !22)
!25 = !DILocation(line: 111, column: 5, scope: !22)
!26 = distinct !DISubprogram(name: "aarch64_triple", linkageName: "aarch64_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "pid", scope: !26, file: !1, line: 117, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocation(line: 117, column: 5, scope: !26)
!31 = !DILocation(line: 117, scope: !26)
!32 = !DILocation(line: 118, column: 19, scope: !26)
!33 = !DILocation(line: 119, column: 19, scope: !26)
!34 = !DILocation(line: 120, column: 19, scope: !26)
!35 = !DILocation(line: 121, column: 19, scope: !26)
!36 = !DILocation(line: 122, column: 19, scope: !26)
!37 = !DILocation(line: 123, column: 19, scope: !26)
!38 = !DILocation(line: 124, column: 19, scope: !26)
!39 = !DILocation(line: 125, column: 5, scope: !26)
!40 = distinct !DISubprogram(name: "aarch64_platform_name", linkageName: "aarch64_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "pid", scope: !40, file: !1, line: 129, type: !29)
!43 = !DILocation(line: 129, column: 5, scope: !40)
!44 = !DILocation(line: 129, scope: !40)
!45 = !DILocation(line: 130, column: 19, scope: !40)
!46 = !DILocation(line: 131, column: 19, scope: !40)
!47 = !DILocation(line: 132, column: 19, scope: !40)
!48 = !DILocation(line: 133, column: 19, scope: !40)
!49 = !DILocation(line: 134, column: 19, scope: !40)
!50 = !DILocation(line: 135, column: 19, scope: !40)
!51 = !DILocation(line: 136, column: 19, scope: !40)
!52 = !DILocation(line: 137, column: 5, scope: !40)
!53 = distinct !DISubprogram(name: "aarch64_abi_info", linkageName: "aarch64_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "pid", scope: !53, file: !1, line: 143, type: !29)
!56 = !DILocation(line: 143, column: 5, scope: !53)
!57 = !DILocation(line: 143, scope: !53)
!58 = !DILocation(line: 145, column: 9, scope: !53)
!59 = !DILocation(line: 153, column: 5, scope: !53)
!60 = distinct !DISubprogram(name: "aarch64_default_caps", linkageName: "aarch64_default_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 165, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "aarch64_apple_caps", linkageName: "aarch64_apple_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 177, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "aarch64_data_layout", linkageName: "aarch64_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68}
!66 = !DILocalVariable(name: "pid", scope: !64, file: !1, line: 191, type: !29)
!67 = !DILocalVariable(name: "ps", scope: !64, file: !1, line: 192, type: !29)
!68 = !DILocalVariable(name: "dl_str", scope: !64, file: !1, line: 194, type: !29)
!69 = !DILocation(line: 191, column: 5, scope: !64)
!70 = !DILocation(line: 191, scope: !64)
!71 = !DILocation(line: 192, column: 5, scope: !64)
!72 = !DILocation(line: 192, scope: !64)
!73 = !DILocation(line: 193, column: 37, scope: !64)
!74 = !DILocation(line: 194, column: 5, scope: !64)
!75 = !DILocation(line: 194, scope: !64)
!76 = !DILocation(line: 196, column: 16, scope: !64)
!77 = !DILocation(line: 198, column: 5, scope: !64)
!78 = distinct !DISubprogram(name: "make_gp_reg", linkageName: "make_gp_reg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 212, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "aarch64_gp_registers", linkageName: "aarch64_gp_registers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82}
!82 = !DILocalVariable(name: "regs", scope: !80, file: !1, line: 220, type: !29)
!83 = !DILocation(line: 220, column: 5, scope: !80)
!84 = !DILocation(line: 220, scope: !80)
!85 = !DILocation(line: 256, column: 5, scope: !80)
!86 = distinct !DISubprogram(name: "aarch64_callee_saved_regs", linkageName: "aarch64_callee_saved_regs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88}
!88 = !DILocalVariable(name: "regs", scope: !86, file: !1, line: 260, type: !29)
!89 = !DILocation(line: 260, column: 5, scope: !86)
!90 = !DILocation(line: 260, scope: !86)
!91 = !DILocation(line: 273, column: 5, scope: !86)
!92 = distinct !DISubprogram(name: "aarch64_validate_platform", linkageName: "aarch64_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94}
!94 = !DILocalVariable(name: "pid", scope: !92, file: !1, line: 280, type: !29)
!95 = !DILocation(line: 280, column: 5, scope: !92)
!96 = !DILocation(line: 280, scope: !92)
!97 = !DILocation(line: 282, column: 9, scope: !92)
!98 = !DILocation(line: 285, column: 9, scope: !92)
!99 = !DILocation(line: 289, column: 13, scope: !92)
!100 = !DILocation(line: 295, column: 17, scope: !92)
!101 = !DILocation(line: 299, column: 5, scope: !92)
!102 = distinct !DISubprogram(name: "aarch64_linker_flags", linkageName: "aarch64_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105}
!104 = !DILocalVariable(name: "flags", scope: !102, file: !1, line: 305, type: !29)
!105 = !DILocalVariable(name: "pid", scope: !102, file: !1, line: 306, type: !29)
!106 = !DILocation(line: 305, column: 5, scope: !102)
!107 = !DILocation(line: 305, scope: !102)
!108 = !DILocation(line: 306, column: 5, scope: !102)
!109 = !DILocation(line: 306, scope: !102)
!110 = !DILocation(line: 351, column: 5, scope: !102)
!111 = distinct !DISubprogram(name: "aarch64_default_features", linkageName: "aarch64_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114}
!113 = !DILocalVariable(name: "feats", scope: !111, file: !1, line: 357, type: !29)
!114 = !DILocalVariable(name: "pid", scope: !111, file: !1, line: 358, type: !29)
!115 = !DILocation(line: 357, column: 5, scope: !111)
!116 = !DILocation(line: 357, scope: !111)
!117 = !DILocation(line: 358, column: 5, scope: !111)
!118 = !DILocation(line: 358, scope: !111)
!119 = !DILocation(line: 372, column: 5, scope: !111)
!120 = distinct !DISubprogram(name: "aarch64_panic_strategy", linkageName: "aarch64_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "pid", scope: !120, file: !1, line: 378, type: !29)
!123 = !DILocation(line: 378, column: 5, scope: !120)
!124 = !DILocation(line: 378, scope: !120)
!125 = !DILocation(line: 379, column: 19, scope: !120)
!126 = !DILocation(line: 380, column: 5, scope: !120)
