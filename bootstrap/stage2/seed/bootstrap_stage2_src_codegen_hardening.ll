; ModuleID = 'bootstrap/stage2/src/codegen/hardening.vl'
source_filename = "bootstrap/stage2/src/codegen/hardening.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"PIE\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"StackCanary\00" }>
@.vstr.2 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"ShadowStack\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"CFI\00" }>
@.vstr.4 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"WriteXorExecute\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"FullRELRO\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"StackClash\00" }>
@.vstr.7 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"NoExecStack\00" }>
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"FortifySource\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"minimal\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"standard\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"full\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"riscv\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.20 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"bare-generic\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-fpie\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"-pie\00" }>
@.vstr.24 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"-fstack-protector-strong\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"-fcf-protection=full\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"-fsanitize=shadow-call-stack\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"-fsanitize=cfi\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-flto\00" }>
@.vstr.32 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"-fsanitize=cfi\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"-Wl,-z,relro,-z,now\00" }>
@.vstr.38 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"-fstack-clash-protection\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"-Wl,-z,noexecstack\00" }>
@.vstr.42 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"-D_FORTIFY_SOURCE=2\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"-fstack-protector-strong\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"-fsanitize=cfi\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-flto\00" }>
@.vstr.48 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"-fsanitize=cfi\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"full\00" }>
@.vstr.51 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"full\00" }>
@.vstr.52 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"cannot disable forced feature \00" }>
@.vstr.53 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"disabled \00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.57 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"warning(downgrade): \00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"warning: \00" }>
@.vstr.59 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"hardening: \00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.61 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c") -- \00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.63 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" active, \00" }>
@.vstr.64 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" warnings\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

define i64 @HardeningFeature.PIE() {
entry:
  ret i64 0
}

define i64 @HardeningFeature.StackCanary() {
entry:
  ret i64 1
}

define i64 @HardeningFeature.ShadowStack() {
entry:
  ret i64 2
}

define i64 @HardeningFeature.CFI() {
entry:
  ret i64 3
}

define i64 @HardeningFeature.WriteXorExecute() {
entry:
  ret i64 4
}

define i64 @HardeningFeature.FullRELRO() {
entry:
  ret i64 5
}

define i64 @HardeningFeature.StackClash() {
entry:
  ret i64 6
}

define i64 @HardeningFeature.NoExecStack() {
entry:
  ret i64 7
}

define i64 @HardeningFeature.FortifySource() {
entry:
  ret i64 8
}

define i64 @HardeningLevel.None() {
entry:
  ret i64 0
}

define i64 @HardeningLevel.Minimal() {
entry:
  ret i64 1
}

define i64 @HardeningLevel.Standard() {
entry:
  ret i64 2
}

define i64 @HardeningLevel.Full() {
entry:
  ret i64 3
}

define i64 @HardeningState.Enabled() {
entry:
  ret i64 0
}

define i64 @HardeningState.Disabled() {
entry:
  ret i64 1
}

define i64 @HardeningState.Forced() {
entry:
  ret i64 2
}

define i64 @PlatformHardening.X86_64() {
entry:
  ret i64 0
}

define i64 @PlatformHardening.AArch64() {
entry:
  ret i64 1
}

define i64 @PlatformHardening.WASM() {
entry:
  ret i64 2
}

define i64 @PlatformHardening.RiscV() {
entry:
  ret i64 3
}

define i64 @PlatformHardening.AVR() {
entry:
  ret i64 4
}

define i64 @PlatformHardening.BareGeneric() {
entry:
  ret i64 5
}

define i64 @HardeningFlag.__field_get_feature(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %feature = load i64, ptr %f.ptr, align 8
  ret i64 %feature
}

define i64 @HardeningFlag.__field_set_feature(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningFlag.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @HardeningFlag.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningFlag.__field_get_llvm_flag(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %llvm_flag = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_flag
}

define i64 @HardeningFlag.__field_set_llvm_flag(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningFlag.__field_get_linker_flag(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %linker_flag = load i64, ptr %f.ptr, align 8
  ret i64 %linker_flag
}

define i64 @HardeningFlag.__field_set_linker_flag(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %level = load i64, ptr %f.ptr, align 8
  ret i64 %level
}

define i64 @HardeningConfig.__field_set_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_flags(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %flags = load i64, ptr %f.ptr, align 8
  ret i64 %flags
}

define i64 @HardeningConfig.__field_set_flags(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @HardeningConfig.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_enable_sandbox(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %enable_sandbox = load i64, ptr %f.ptr, align 8
  ret i64 %enable_sandbox
}

define i64 @HardeningConfig.__field_set_enable_sandbox(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_enable_isolated_ffi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %enable_isolated_ffi = load i64, ptr %f.ptr, align 8
  ret i64 %enable_isolated_ffi
}

define i64 @HardeningConfig.__field_set_enable_isolated_ffi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_ffi_check_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %ffi_check_level = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_check_level
}

define i64 @HardeningConfig.__field_set_ffi_check_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_warning_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %warning_count = load i64, ptr %f.ptr, align 8
  ret i64 %warning_count
}

define i64 @HardeningConfig.__field_set_warning_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningWarning.__field_get_feature(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %feature = load i64, ptr %f.ptr, align 8
  ret i64 %feature
}

define i64 @HardeningWarning.__field_set_feature(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningWarning.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @HardeningWarning.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningWarning.__field_get_is_downgrade(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_downgrade = load i64, ptr %f.ptr, align 8
  ret i64 %is_downgrade
}

define i64 @HardeningWarning.__field_set_is_downgrade(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @hardening_feature_id(i64 %0) !dbg !2 {
entry:
  %f = alloca i64, align 8
  store i64 %0, ptr %f, align 8
  %f1 = load i64, ptr %f, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %f1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next22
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
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !12

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !13

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !13
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !13

match.arm20:                                      ; preds = %match.next19
  ret i64 7, !dbg !14

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !14
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !14

match.arm23:                                      ; preds = %match.next22
  ret i64 8, !dbg !5
}

define internal i64 @hardening_state_id(i64 %0) !dbg !15 {
entry:
  %s = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %s, align 8, !dbg !6
  %s1 = load i64, ptr %s, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %s1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  ret i64 99, !dbg !17

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !16
}

define internal i64 @platform_hardening_id(i64 %0) !dbg !20 {
entry:
  %p = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %p, align 8, !dbg !17
  %p1 = load i64, ptr %p, align 8, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %p1, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 99, !dbg !22

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !23

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !23
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !23

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !24

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !24
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !24

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !25

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !25
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !25

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !26

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !26
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !26

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !27

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !27
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !27

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !21
}

define internal i64 @hardening_level_id(i64 %0) !dbg !28 {
entry:
  %level = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %level, align 8, !dbg !22
  %level1 = load i64, ptr %level, align 8, !dbg !22
  %match.res = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  %tag = and i64 %level1, 255, !dbg !22
  %match.cmp = icmp eq i64 %tag, 0, !dbg !22
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !22

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  ret i64 0, !dbg !30

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !31

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !31

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !32

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !32

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !33

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !33
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !33

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !29
}

define ptr @hardening_feature_name(i64 %0) !dbg !34 {
entry:
  %f = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %f, align 8, !dbg !30
  %f1 = load i64, ptr %f, align 8, !dbg !30
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %f1, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !36

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !37

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !37
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !37

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !38

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !38
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !38

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !39
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !39

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !40
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !40

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !41
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !41

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !42

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !42
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !42

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !43

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !43
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !43

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !44

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !44
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !44

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !35
}

define ptr @hardening_level_name(i64 %0) !dbg !45 {
entry:
  %level = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %level, align 8, !dbg !36
  %level1 = load i64, ptr %level, align 8, !dbg !36
  %match.res = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res, align 8, !dbg !36
  %tag = and i64 %level1, 255, !dbg !36
  %match.cmp = icmp eq i64 %tag, 0, !dbg !36
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !36

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !47

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !48

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !48
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !48

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !49

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !49
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !49

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !50

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !50
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !50

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !46
}

define ptr @platform_hardening_name(i64 %0) !dbg !51 {
entry:
  %p = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %p, align 8, !dbg !47
  %p1 = load i64, ptr %p, align 8, !dbg !47
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %p1, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 0, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !53

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !54

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !54
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !54

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !55

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !55
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !55

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !56

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !56
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !56

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !57

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !57
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !57

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !58

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !58
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !58

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !52
}

define internal i1 @is_hosted(i64 %0) !dbg !59 {
entry:
  %pid = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %pid, align 8, !dbg !53
  %pid1 = load i64, ptr %pid, align 8, !dbg !53
  %eq = icmp eq i64 %pid1, 2, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i1 false, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %pid2 = load i64, ptr %pid, align 8, !dbg !60
  %eq3 = icmp eq i64 %pid2, 4, !dbg !60
  %eq.i644 = zext i1 %eq3 to i64, !dbg !60
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !60
  br i1 %cond5, label %then6, label %else7, !dbg !60

then6:                                            ; preds = %merge
  ret i1 false, !dbg !61

else7:                                            ; preds = %merge
  br label %merge8, !dbg !61

merge8:                                           ; preds = %else7
  %pid9 = load i64, ptr %pid, align 8, !dbg !61
  %eq10 = icmp eq i64 %pid9, 5, !dbg !61
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !61
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !61
  br i1 %cond12, label %then13, label %else14, !dbg !61

then13:                                           ; preds = %merge8
  ret i1 false, !dbg !62

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !62

merge15:                                          ; preds = %else14
  ret i1 true, !dbg !63
}

define ptr @new_hardening_flag(i64 %0, i64 %1, ptr %2, ptr %3) !dbg !64 {
entry:
  %feature = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %feature, align 8, !dbg !63
  %state = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %state, align 8, !dbg !63
  %llvm_flag = alloca ptr, align 8, !dbg !63
  store ptr %2, ptr %llvm_flag, align 8, !dbg !63
  %linker_flag = alloca ptr, align 8, !dbg !63
  store ptr %3, ptr %linker_flag, align 8, !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %feature1 = load i64, ptr %feature, align 8, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %feature1, ptr %field, align 8, !dbg !65
  %state2 = load i64, ptr %state, align 8, !dbg !65
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 %state2, ptr %field3, align 8, !dbg !65
  %llvm_flag4 = load ptr, ptr %llvm_flag, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %llvm_flag4 to i64, !dbg !65
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 %v.i64, ptr %field5, align 8, !dbg !65
  %linker_flag6 = load ptr, ptr %linker_flag, align 8, !dbg !65
  %v.i647 = ptrtoint ptr %linker_flag6 to i64, !dbg !65
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !65
  store i64 %v.i647, ptr %field8, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !65
  ret ptr %ret.ptr, !dbg !65
}

declare noalias ptr @malloc(i32)

define i1 @flag_is_active(ptr %0) !dbg !66 {
entry:
  %flag = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %flag, align 8, !dbg !65
  %flag1 = load ptr, ptr %flag, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %flag1 to i64, !dbg !70
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !70
  %state = load i64, ptr %field, align 8, !dbg !70
  %a.ptr = inttoptr i64 %state to ptr, !dbg !70
  %call = call i64 @hardening_state_id(ptr %a.ptr), !dbg !70
  %sid = alloca i64, align 8, !dbg !70
  store i64 %call, ptr %sid, align 8, !dbg !70
    #dbg_declare(ptr %sid, !68, !DIExpression(), !71)
  %eq = icmp eq i64 %call, 1, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i1 false, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  ret i1 true, !dbg !73
}

define ptr @default_flags_full(i64 %0) !dbg !74 {
entry:
  %platform = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %platform, align 8, !dbg !73
  %flags = alloca i64, align 8, !dbg !78
  %call = call i64 @List.new(), !dbg !78
  store i64 %call, ptr %flags, align 8, !dbg !78
    #dbg_declare(ptr %flags, !76, !DIExpression(), !79)
  %platform1 = load i64, ptr %platform, align 8, !dbg !80
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !80
  %call2 = call i64 @platform_hardening_id(ptr %a.ptr), !dbg !80
  %pid = alloca i64, align 8, !dbg !80
  store i64 %call2, ptr %pid, align 8, !dbg !80
    #dbg_declare(ptr %pid, !77, !DIExpression(), !81)
  %call3 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat = zext i1 %call3 to i64, !dbg !80
  %cond = trunc i64 %p.nat to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  %flags4 = load i64, ptr %flags, align 8, !dbg !80
  %call5 = call ptr @new_hardening_flag(ptr null, ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !80
  %call6 = call i64 @List.push(i64 %flags4, i64 %r.nat), !dbg !80
  br label %merge, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !80
  %flags7 = load i64, ptr %flags, align 8, !dbg !80
  %call8 = call ptr @new_hardening_flag(ptr inttoptr (i64 1 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !80
  %call10 = call i64 @List.push(i64 %flags7, i64 %r.nat9), !dbg !80
  %eq = icmp eq i64 %call2, 0, !dbg !80
  %eq.i64 = zext i1 %eq to i64, !dbg !80
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !80
  br i1 %cond11, label %then12, label %else13, !dbg !80

then12:                                           ; preds = %merge
  %flags15 = load i64, ptr %flags, align 8, !dbg !80
  %call16 = call ptr @new_hardening_flag(ptr inttoptr (i64 2 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !80
  %call18 = call i64 @List.push(i64 %flags15, i64 %r.nat17), !dbg !80
  br label %merge14, !dbg !80

else13:                                           ; preds = %merge
  br label %merge14, !dbg !80

merge14:                                          ; preds = %else13, %then12
  %ifval19 = phi i64 [ %call18, %then12 ], [ 0, %else13 ], !dbg !80
  %eq20 = icmp eq i64 %call2, 1, !dbg !80
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !80
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !80
  br i1 %cond22, label %then23, label %else24, !dbg !80

then23:                                           ; preds = %merge14
  %flags26 = load i64, ptr %flags, align 8, !dbg !80
  %call27 = call ptr @new_hardening_flag(ptr inttoptr (i64 2 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !80
  %call29 = call i64 @List.push(i64 %flags26, i64 %r.nat28), !dbg !80
  br label %merge25, !dbg !80

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !80

merge25:                                          ; preds = %else24, %then23
  %ifval30 = phi i64 [ %call29, %then23 ], [ 0, %else24 ], !dbg !80
  %call31 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat32 = zext i1 %call31 to i64, !dbg !80
  %cond33 = trunc i64 %p.nat32 to i1, !dbg !80
  br i1 %cond33, label %then34, label %else35, !dbg !80

then34:                                           ; preds = %merge25
  %flags37 = load i64, ptr %flags, align 8, !dbg !80
  %call38 = call ptr @new_hardening_flag(ptr inttoptr (i64 3 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !80
  %call40 = call i64 @List.push(i64 %flags37, i64 %r.nat39), !dbg !80
  br label %merge36, !dbg !80

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !80

merge36:                                          ; preds = %else35, %then34
  %ifval41 = phi i64 [ %call40, %then34 ], [ 0, %else35 ], !dbg !80
  %call42 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat43 = zext i1 %call42 to i64, !dbg !80
  %not.cmp = icmp eq i64 %p.nat43, 0, !dbg !80
  %not = zext i1 %not.cmp to i64, !dbg !80
  %cond44 = trunc i64 %not to i1, !dbg !80
  br i1 %cond44, label %then45, label %else46, !dbg !80

then45:                                           ; preds = %merge36
  %flags48 = load i64, ptr %flags, align 8, !dbg !80
  %call49 = call ptr @new_hardening_flag(ptr inttoptr (i64 3 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !80
  %call51 = call i64 @List.push(i64 %flags48, i64 %r.nat50), !dbg !80
  br label %merge47, !dbg !80

else46:                                           ; preds = %merge36
  br label %merge47, !dbg !80

merge47:                                          ; preds = %else46, %then45
  %ifval52 = phi i64 [ %call51, %then45 ], [ 0, %else46 ], !dbg !80
  %call53 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat54 = zext i1 %call53 to i64, !dbg !80
  %cond55 = trunc i64 %p.nat54 to i1, !dbg !80
  br i1 %cond55, label %then56, label %else57, !dbg !80

then56:                                           ; preds = %merge47
  %flags59 = load i64, ptr %flags, align 8, !dbg !80
  %call60 = call ptr @new_hardening_flag(ptr inttoptr (i64 4 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat61 = ptrtoint ptr %call60 to i64, !dbg !80
  %call62 = call i64 @List.push(i64 %flags59, i64 %r.nat61), !dbg !80
  br label %merge58, !dbg !80

else57:                                           ; preds = %merge47
  br label %merge58, !dbg !80

merge58:                                          ; preds = %else57, %then56
  %ifval63 = phi i64 [ %call62, %then56 ], [ 0, %else57 ], !dbg !80
  %call64 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat65 = zext i1 %call64 to i64, !dbg !80
  %cond66 = trunc i64 %p.nat65 to i1, !dbg !80
  br i1 %cond66, label %then67, label %else68, !dbg !80

then67:                                           ; preds = %merge58
  %flags70 = load i64, ptr %flags, align 8, !dbg !80
  %call71 = call ptr @new_hardening_flag(ptr inttoptr (i64 5 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat72 = ptrtoint ptr %call71 to i64, !dbg !80
  %call73 = call i64 @List.push(i64 %flags70, i64 %r.nat72), !dbg !80
  br label %merge69, !dbg !80

else68:                                           ; preds = %merge58
  br label %merge69, !dbg !80

merge69:                                          ; preds = %else68, %then67
  %ifval74 = phi i64 [ %call73, %then67 ], [ 0, %else68 ], !dbg !80
  %call75 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat76 = zext i1 %call75 to i64, !dbg !80
  %cond77 = trunc i64 %p.nat76 to i1, !dbg !80
  br i1 %cond77, label %then78, label %else79, !dbg !80

then78:                                           ; preds = %merge69
  %flags81 = load i64, ptr %flags, align 8, !dbg !80
  %call82 = call ptr @new_hardening_flag(ptr inttoptr (i64 6 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat83 = ptrtoint ptr %call82 to i64, !dbg !80
  %call84 = call i64 @List.push(i64 %flags81, i64 %r.nat83), !dbg !80
  br label %merge80, !dbg !80

else79:                                           ; preds = %merge69
  br label %merge80, !dbg !80

merge80:                                          ; preds = %else79, %then78
  %ifval85 = phi i64 [ %call84, %then78 ], [ 0, %else79 ], !dbg !80
  %call86 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat87 = zext i1 %call86 to i64, !dbg !80
  %cond88 = trunc i64 %p.nat87 to i1, !dbg !80
  br i1 %cond88, label %then89, label %else90, !dbg !80

then89:                                           ; preds = %merge80
  %flags92 = load i64, ptr %flags, align 8, !dbg !80
  %call93 = call ptr @new_hardening_flag(ptr inttoptr (i64 7 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat94 = ptrtoint ptr %call93 to i64, !dbg !80
  %call95 = call i64 @List.push(i64 %flags92, i64 %r.nat94), !dbg !80
  br label %merge91, !dbg !80

else90:                                           ; preds = %merge80
  br label %merge91, !dbg !80

merge91:                                          ; preds = %else90, %then89
  %ifval96 = phi i64 [ %call95, %then89 ], [ 0, %else90 ], !dbg !80
  %call97 = call i1 @is_hosted(i64 %call2), !dbg !80
  %p.nat98 = zext i1 %call97 to i64, !dbg !80
  %cond99 = trunc i64 %p.nat98 to i1, !dbg !80
  br i1 %cond99, label %then100, label %else101, !dbg !80

then100:                                          ; preds = %merge91
  %flags103 = load i64, ptr %flags, align 8, !dbg !80
  %call104 = call ptr @new_hardening_flag(ptr inttoptr (i64 8 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %r.nat105 = ptrtoint ptr %call104 to i64, !dbg !80
  %call106 = call i64 @List.push(i64 %flags103, i64 %r.nat105), !dbg !80
  br label %merge102, !dbg !80

else101:                                          ; preds = %merge91
  br label %merge102, !dbg !80

merge102:                                         ; preds = %else101, %then100
  %ifval107 = phi i64 [ %call106, %then100 ], [ 0, %else101 ], !dbg !80
  %flags108 = load i64, ptr %flags, align 8, !dbg !82
  %ret.ptr = inttoptr i64 %flags108 to ptr, !dbg !82
  ret ptr %ret.ptr, !dbg !82
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define ptr @default_flags_minimal(i64 %0) !dbg !83 {
entry:
  %platform = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %platform, align 8, !dbg !82
  %flags = alloca i64, align 8, !dbg !87
  %call = call i64 @List.new(), !dbg !87
  store i64 %call, ptr %flags, align 8, !dbg !87
    #dbg_declare(ptr %flags, !85, !DIExpression(), !88)
  %platform1 = load i64, ptr %platform, align 8, !dbg !89
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !89
  %call2 = call i64 @platform_hardening_id(ptr %a.ptr), !dbg !89
  %pid = alloca i64, align 8, !dbg !89
  store i64 %call2, ptr %pid, align 8, !dbg !89
    #dbg_declare(ptr %pid, !86, !DIExpression(), !90)
  %flags3 = load i64, ptr %flags, align 8, !dbg !89
  %call4 = call ptr @new_hardening_flag(ptr inttoptr (i64 1 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !89
  %call5 = call i64 @List.push(i64 %flags3, i64 %r.nat), !dbg !89
  %call6 = call i1 @is_hosted(i64 %call2), !dbg !89
  %p.nat = zext i1 %call6 to i64, !dbg !89
  %cond = trunc i64 %p.nat to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  %flags7 = load i64, ptr %flags, align 8, !dbg !89
  %call8 = call ptr @new_hardening_flag(ptr inttoptr (i64 3 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !89
  %call10 = call i64 @List.push(i64 %flags7, i64 %r.nat9), !dbg !89
  br label %merge, !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !89
  %call11 = call i1 @is_hosted(i64 %call2), !dbg !89
  %p.nat12 = zext i1 %call11 to i64, !dbg !89
  %not.cmp = icmp eq i64 %p.nat12, 0, !dbg !89
  %not = zext i1 %not.cmp to i64, !dbg !89
  %cond13 = trunc i64 %not to i1, !dbg !89
  br i1 %cond13, label %then14, label %else15, !dbg !89

then14:                                           ; preds = %merge
  %flags17 = load i64, ptr %flags, align 8, !dbg !89
  %call18 = call ptr @new_hardening_flag(ptr inttoptr (i64 3 to ptr), ptr null, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !89
  %call20 = call i64 @List.push(i64 %flags17, i64 %r.nat19), !dbg !89
  br label %merge16, !dbg !89

else15:                                           ; preds = %merge
  br label %merge16, !dbg !89

merge16:                                          ; preds = %else15, %then14
  %ifval21 = phi i64 [ %call20, %then14 ], [ 0, %else15 ], !dbg !89
  %flags22 = load i64, ptr %flags, align 8, !dbg !91
  %ret.ptr = inttoptr i64 %flags22 to ptr, !dbg !91
  ret ptr %ret.ptr, !dbg !91
}

define ptr @new_hardening_config(i64 %0, i64 %1) !dbg !92 {
entry:
  %level = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %level, align 8, !dbg !91
  %platform = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %platform, align 8, !dbg !91
  %level1 = load i64, ptr %level, align 8, !dbg !96
  %a.ptr = inttoptr i64 %level1 to ptr, !dbg !96
  %call = call i64 @hardening_level_id(ptr %a.ptr), !dbg !96
  %lid = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %lid, align 8, !dbg !96
    #dbg_declare(ptr %lid, !94, !DIExpression(), !97)
  %flags = alloca i64, align 8, !dbg !98
  %call2 = call i64 @List.new(), !dbg !98
  store i64 %call2, ptr %flags, align 8, !dbg !98
    #dbg_declare(ptr %flags, !95, !DIExpression(), !99)
  %eq = icmp eq i64 %call, 1, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  %platform3 = load i64, ptr %platform, align 8, !dbg !100
  %a.ptr4 = inttoptr i64 %platform3 to ptr, !dbg !100
  %call5 = call ptr @default_flags_minimal(ptr %a.ptr4), !dbg !100
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !100
  store i64 %r.nat, ptr %flags, align 8, !dbg !100
  br label %merge, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ 0, %else ], !dbg !100
  %eq6 = icmp eq i64 %call, 2, !dbg !100
  %eq.i647 = zext i1 %eq6 to i64, !dbg !100
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !100
  br i1 %cond8, label %then9, label %else10, !dbg !100

then9:                                            ; preds = %merge
  %platform12 = load i64, ptr %platform, align 8, !dbg !101
  %a.ptr13 = inttoptr i64 %platform12 to ptr, !dbg !101
  %call14 = call ptr @default_flags_full(ptr %a.ptr13), !dbg !101
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !101
  store i64 %r.nat15, ptr %flags, align 8, !dbg !101
  br label %merge11, !dbg !101

else10:                                           ; preds = %merge
  br label %merge11, !dbg !101

merge11:                                          ; preds = %else10, %then9
  %ifval16 = phi i64 [ %r.nat15, %then9 ], [ 0, %else10 ], !dbg !101
  %eq17 = icmp eq i64 %call, 3, !dbg !101
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !101
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !101
  br i1 %cond19, label %then20, label %else21, !dbg !101

then20:                                           ; preds = %merge11
  %platform23 = load i64, ptr %platform, align 8, !dbg !102
  %a.ptr24 = inttoptr i64 %platform23 to ptr, !dbg !102
  %call25 = call ptr @default_flags_full(ptr %a.ptr24), !dbg !102
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !102
  store i64 %r.nat26, ptr %flags, align 8, !dbg !102
  br label %merge22, !dbg !102

else21:                                           ; preds = %merge11
  br label %merge22, !dbg !102

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %r.nat26, %then20 ], [ 0, %else21 ], !dbg !102
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %level28 = load i64, ptr %level, align 8, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !103
  store i64 %level28, ptr %field, align 8, !dbg !103
  %flags29 = load i64, ptr %flags, align 8, !dbg !103
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !103
  store i64 %flags29, ptr %field30, align 8, !dbg !103
  %platform31 = load i64, ptr %platform, align 8, !dbg !103
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !103
  store i64 %platform31, ptr %field32, align 8, !dbg !103
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !103
  store i64 0, ptr %field33, align 8, !dbg !103
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !103
  store i64 0, ptr %field34, align 8, !dbg !103
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !103
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !103
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !103
  store i64 0, ptr %field36, align 8, !dbg !103
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !103
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !103
  ret ptr %ret.ptr, !dbg !103
}

define ptr @config_for_debug(i64 %0) !dbg !104 {
entry:
  %platform = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %platform, align 8, !dbg !103
  %platform1 = load i64, ptr %platform, align 8, !dbg !105
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !105
  %call = call ptr @new_hardening_config(ptr inttoptr (i64 3 to ptr), ptr %a.ptr), !dbg !105
  %r.nat = ptrtoint ptr %call to i64, !dbg !105
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !105
  ret ptr %ret.ptr, !dbg !105
}

define ptr @config_for_release(i64 %0) !dbg !106 {
entry:
  %platform = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %platform, align 8, !dbg !105
  %platform1 = load i64, ptr %platform, align 8, !dbg !107
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !107
  %call = call ptr @new_hardening_config(ptr inttoptr (i64 3 to ptr), ptr %a.ptr), !dbg !107
  %r.nat = ptrtoint ptr %call to i64, !dbg !107
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !107
  ret ptr %ret.ptr, !dbg !107
}

define ptr @config_for_fast(i64 %0) !dbg !108 {
entry:
  %platform = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %platform, align 8, !dbg !107
  %platform1 = load i64, ptr %platform, align 8, !dbg !109
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !109
  %call = call ptr @new_hardening_config(ptr inttoptr (i64 1 to ptr), ptr %a.ptr), !dbg !109
  %r.nat = ptrtoint ptr %call to i64, !dbg !109
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !109
  ret ptr %ret.ptr, !dbg !109
}

define ptr @config_for_bare_metal() !dbg !110 {
entry:
  %call = call ptr @new_hardening_config(ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 5 to ptr)), !dbg !111
  %r.nat = ptrtoint ptr %call to i64, !dbg !111
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !111
  ret ptr %ret.ptr, !dbg !111
}

define ptr @config_for_hardened(i64 %0) !dbg !112 {
entry:
  %platform = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %platform, align 8, !dbg !111
  %cfg = alloca ptr, align 8, !dbg !115
  %platform1 = load i64, ptr %platform, align 8, !dbg !115
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !115
  %call = call ptr @new_hardening_config(ptr inttoptr (i64 3 to ptr), ptr %a.ptr), !dbg !115
  %r.nat = ptrtoint ptr %call to i64, !dbg !115
  store i64 %r.nat, ptr %cfg, align 8, !dbg !115
    #dbg_declare(ptr %cfg, !114, !DIExpression(), !116)
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %cfg2 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !117
  store i64 1, ptr %field, align 8, !dbg !117
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !118
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !118
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !118
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !118
  store i64 1, ptr %field6, align 8, !dbg !118
  %cfg7 = load ptr, ptr %cfg, align 8, !dbg !119
  %v.i648 = ptrtoint ptr %cfg7 to i64, !dbg !119
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !119
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !119
  %cfg11 = load ptr, ptr %cfg, align 8, !dbg !120
  %v.i6412 = ptrtoint ptr %cfg11 to i64, !dbg !120
  %ret.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !120
  ret ptr %ret.ptr, !dbg !120
}

define void @hardening_config_add_flag(ptr %0, ptr %1) !dbg !121 {
entry:
  %config = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %config, align 8, !dbg !120
  %flag = alloca ptr, align 8, !dbg !120
  store ptr %1, ptr %flag, align 8, !dbg !120
  %config1 = load ptr, ptr %config, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !120
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !120
  %flags = load i64, ptr %field, align 8, !dbg !120
  %flag2 = load ptr, ptr %flag, align 8, !dbg !120
  %v.i643 = ptrtoint ptr %flag2 to i64, !dbg !120
  %call = call i64 @List.push(i64 %flags, i64 %v.i643), !dbg !120
  ret void, !dbg !120
}

define ptr @hardening_config_disable_feature(ptr %0, i64 %1) !dbg !122 {
entry:
  %config = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %config, align 8, !dbg !120
  %feature = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %feature, align 8, !dbg !120
  %feature1 = load i64, ptr %feature, align 8, !dbg !129
  %a.ptr = inttoptr i64 %feature1 to ptr, !dbg !129
  %call = call i64 @hardening_feature_id(ptr %a.ptr), !dbg !129
  %target_id = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %target_id, align 8, !dbg !129
    #dbg_declare(ptr %target_id, !124, !DIExpression(), !130)
  %new_flags = alloca i64, align 8, !dbg !131
  %call2 = call i64 @List.new(), !dbg !131
  store i64 %call2, ptr %new_flags, align 8, !dbg !131
    #dbg_declare(ptr %new_flags, !125, !DIExpression(), !132)
  %was_forced = alloca i64, align 8, !dbg !133
  store i64 0, ptr %was_forced, align 8, !dbg !133
    #dbg_declare(ptr %was_forced, !126, !DIExpression(), !134)
  %config3 = load ptr, ptr %config, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %config3 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !135
  %flags = load i64, ptr %field, align 8, !dbg !135
  %call4 = call i64 @List.len(i64 %flags), !dbg !135
  %i = alloca i64, align 8, !dbg !135
  store i64 0, ptr %i, align 8, !dbg !135
  br label %for.cond, !dbg !135

for.cond:                                         ; preds = %for.inc, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !135
  %cmp = icmp slt i64 %i5, %call4, !dbg !135
  br i1 %cmp, label %for.body, label %for.end, !dbg !135

for.body:                                         ; preds = %for.cond
  %config6 = load ptr, ptr %config, align 8, !dbg !136
  %v.i647 = ptrtoint ptr %config6 to i64, !dbg !136
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !136
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !136
  %flags10 = load i64, ptr %field9, align 8, !dbg !136
  %i11 = load i64, ptr %i, align 8, !dbg !136
  %idx = call i64 @List.__index(i64 %flags10, i64 %i11), !dbg !136
  %f = alloca i64, align 8, !dbg !136
  store i64 %idx, ptr %f, align 8, !dbg !136
    #dbg_declare(ptr %f, !127, !DIExpression(), !137)
  %s.ptr12 = inttoptr i64 %idx to ptr, !dbg !136
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !136
  %feature14 = load i64, ptr %field13, align 8, !dbg !136
  %a.ptr15 = inttoptr i64 %feature14 to ptr, !dbg !136
  %call16 = call i64 @hardening_feature_id(ptr %a.ptr15), !dbg !136
  %eq = icmp eq i64 %call16, %call, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

for.inc:                                          ; preds = %merge51
  %i.cur = load i64, ptr %i, align 8, !dbg !138
  %i.next = add i64 %i.cur, 1, !dbg !138
  store i64 %i.next, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

for.end:                                          ; preds = %for.cond
  %new_flags55 = load i64, ptr %new_flags, align 8, !dbg !139
  %config56 = load ptr, ptr %config, align 8, !dbg !139
  %v.i6457 = ptrtoint ptr %config56 to i64, !dbg !139
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !139
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !139
  store i64 %new_flags55, ptr %field59, align 8, !dbg !139
  %feature60 = load i64, ptr %feature, align 8, !dbg !140
  %a.ptr61 = inttoptr i64 %feature60 to ptr, !dbg !140
  %call62 = call ptr @hardening_feature_name(ptr %a.ptr61), !dbg !140
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !140
  %fname = alloca i64, align 8, !dbg !140
  store i64 %r.nat63, ptr %fname, align 8, !dbg !140
    #dbg_declare(ptr %fname, !128, !DIExpression(), !141)
  %was_forced64 = load i64, ptr %was_forced, align 8, !dbg !140
  %cond65 = trunc i64 %was_forced64 to i1, !dbg !140
  br i1 %cond65, label %then66, label %else67, !dbg !140

then:                                             ; preds = %for.body
  %s.ptr17 = inttoptr i64 %idx to ptr, !dbg !136
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !136
  %state = load i64, ptr %field18, align 8, !dbg !136
  %a.ptr19 = inttoptr i64 %state to ptr, !dbg !136
  %call20 = call i64 @hardening_state_id(ptr %a.ptr19), !dbg !136
  %eq21 = icmp eq i64 %call20, 2, !dbg !136
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !136
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !136
  br i1 %cond23, label %then24, label %else25, !dbg !136

else:                                             ; preds = %for.body
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %merge26
  %ifval42 = phi i64 [ %ifval, %merge26 ], [ 0, %else ], !dbg !138
  %s.ptr43 = inttoptr i64 %idx to ptr, !dbg !138
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !138
  %feature45 = load i64, ptr %field44, align 8, !dbg !138
  %a.ptr46 = inttoptr i64 %feature45 to ptr, !dbg !138
  %call47 = call i64 @hardening_feature_id(ptr %a.ptr46), !dbg !138
  %ne = icmp ne i64 %call47, %call, !dbg !138
  %ne.i64 = zext i1 %ne to i64, !dbg !138
  %cond48 = trunc i64 %ne.i64 to i1, !dbg !138
  br i1 %cond48, label %then49, label %else50, !dbg !138

then24:                                           ; preds = %then
  %new_flags27 = load i64, ptr %new_flags, align 8, !dbg !136
  %call28 = call i64 @List.push(i64 %new_flags27, i64 %idx), !dbg !136
  store i64 1, ptr %was_forced, align 8, !dbg !138
  br label %merge26, !dbg !138

else25:                                           ; preds = %then
  %new_flags29 = load i64, ptr %new_flags, align 8, !dbg !138
  %s.ptr30 = inttoptr i64 %idx to ptr, !dbg !138
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !138
  %feature32 = load i64, ptr %field31, align 8, !dbg !138
  %s.ptr33 = inttoptr i64 %idx to ptr, !dbg !138
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !138
  %llvm_flag = load i64, ptr %field34, align 8, !dbg !138
  %s.ptr35 = inttoptr i64 %idx to ptr, !dbg !138
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !138
  %linker_flag = load i64, ptr %field36, align 8, !dbg !138
  %a.ptr37 = inttoptr i64 %feature32 to ptr, !dbg !138
  %a.ptr38 = inttoptr i64 %llvm_flag to ptr, !dbg !138
  %a.ptr39 = inttoptr i64 %linker_flag to ptr, !dbg !138
  %call40 = call ptr @new_hardening_flag(ptr %a.ptr37, ptr inttoptr (i64 1 to ptr), ptr %a.ptr38, ptr %a.ptr39), !dbg !138
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !138
  %call41 = call i64 @List.push(i64 %new_flags29, i64 %r.nat), !dbg !138
  br label %merge26, !dbg !138

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 1, %then24 ], [ %call41, %else25 ], !dbg !138
  br label %merge, !dbg !138

then49:                                           ; preds = %merge
  %new_flags52 = load i64, ptr %new_flags, align 8, !dbg !138
  %call53 = call i64 @List.push(i64 %new_flags52, i64 %idx), !dbg !138
  br label %merge51, !dbg !138

else50:                                           ; preds = %merge
  br label %merge51, !dbg !138

merge51:                                          ; preds = %else50, %then49
  %ifval54 = phi i64 [ %call53, %then49 ], [ 0, %else50 ], !dbg !138
  br label %for.inc, !dbg !138

then66:                                           ; preds = %for.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !142
  %feature69 = load i64, ptr %feature, align 8, !dbg !142
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !142
  store i64 %feature69, ptr %field70, align 8, !dbg !142
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %r.nat63), !dbg !142
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !142
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !142
  store i64 %concat.i64, ptr %field71, align 8, !dbg !142
  %field72 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !142
  store i64 0, ptr %field72, align 8, !dbg !142
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !142
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !142
  ret ptr %ret.ptr, !dbg !142

else67:                                           ; preds = %for.end
  br label %merge68, !dbg !142

merge68:                                          ; preds = %else67
  %config73 = load ptr, ptr %config, align 8, !dbg !143
  %v.i6474 = ptrtoint ptr %config73 to i64, !dbg !143
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !143
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 6, !dbg !143
  %warning_count = load i64, ptr %field76, align 8, !dbg !143
  %add = add i64 %warning_count, 1, !dbg !143
  %config77 = load ptr, ptr %config, align 8, !dbg !143
  %v.i6478 = ptrtoint ptr %config77 to i64, !dbg !143
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !143
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 6, !dbg !143
  store i64 %add, ptr %field80, align 8, !dbg !143
  %struct81 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !144
  %feature82 = load i64, ptr %feature, align 8, !dbg !144
  %field83 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct81, i32 0, i32 0, !dbg !144
  store i64 %feature82, ptr %field83, align 8, !dbg !144
  %concat84 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %r.nat63), !dbg !144
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !144
  %field86 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct81, i32 0, i32 1, !dbg !144
  store i64 %concat.i6485, ptr %field86, align 8, !dbg !144
  %field87 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct81, i32 0, i32 2, !dbg !144
  store i64 1, ptr %field87, align 8, !dbg !144
  %struct.i6488 = ptrtoint ptr %struct81 to i64, !dbg !144
  %ret.ptr89 = inttoptr i64 %struct.i6488 to ptr, !dbg !144
  ret ptr %ret.ptr89, !dbg !144
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define void @hardening_config_force_feature(ptr %0, i64 %1) !dbg !145 {
entry:
  %config = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %config, align 8, !dbg !144
  %feature = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %feature, align 8, !dbg !144
  %feature1 = load i64, ptr %feature, align 8, !dbg !150
  %a.ptr = inttoptr i64 %feature1 to ptr, !dbg !150
  %call = call i64 @hardening_feature_id(ptr %a.ptr), !dbg !150
  %target_id = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %target_id, align 8, !dbg !150
    #dbg_declare(ptr %target_id, !147, !DIExpression(), !151)
  %new_flags = alloca i64, align 8, !dbg !152
  %call2 = call i64 @List.new(), !dbg !152
  store i64 %call2, ptr %new_flags, align 8, !dbg !152
    #dbg_declare(ptr %new_flags, !148, !DIExpression(), !153)
  %config3 = load ptr, ptr %config, align 8, !dbg !154
  %v.i64 = ptrtoint ptr %config3 to i64, !dbg !154
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !154
  %flags = load i64, ptr %field, align 8, !dbg !154
  %call4 = call i64 @List.len(i64 %flags), !dbg !154
  %i = alloca i64, align 8, !dbg !154
  store i64 0, ptr %i, align 8, !dbg !154
  br label %for.cond, !dbg !154

for.cond:                                         ; preds = %for.inc, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !154
  %cmp = icmp slt i64 %i5, %call4, !dbg !154
  br i1 %cmp, label %for.body, label %for.end, !dbg !154

for.body:                                         ; preds = %for.cond
  %config6 = load ptr, ptr %config, align 8, !dbg !155
  %v.i647 = ptrtoint ptr %config6 to i64, !dbg !155
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !155
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !155
  %flags10 = load i64, ptr %field9, align 8, !dbg !155
  %i11 = load i64, ptr %i, align 8, !dbg !155
  %idx = call i64 @List.__index(i64 %flags10, i64 %i11), !dbg !155
  %f = alloca i64, align 8, !dbg !155
  store i64 %idx, ptr %f, align 8, !dbg !155
    #dbg_declare(ptr %f, !149, !DIExpression(), !156)
  %s.ptr12 = inttoptr i64 %idx to ptr, !dbg !155
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !155
  %feature14 = load i64, ptr %field13, align 8, !dbg !155
  %a.ptr15 = inttoptr i64 %feature14 to ptr, !dbg !155
  %call16 = call i64 @hardening_feature_id(ptr %a.ptr15), !dbg !155
  %eq = icmp eq i64 %call16, %call, !dbg !155
  %eq.i64 = zext i1 %eq to i64, !dbg !155
  %cond = trunc i64 %eq.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

for.inc:                                          ; preds = %merge38
  %i.cur = load i64, ptr %i, align 8, !dbg !155
  %i.next = add i64 %i.cur, 1, !dbg !155
  store i64 %i.next, ptr %i, align 8, !dbg !155
  br label %for.cond, !dbg !155

for.end:                                          ; preds = %for.cond
  %new_flags42 = load i64, ptr %new_flags, align 8, !dbg !157
  %config43 = load ptr, ptr %config, align 8, !dbg !157
  %v.i6444 = ptrtoint ptr %config43 to i64, !dbg !157
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !157
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !157
  store i64 %new_flags42, ptr %field46, align 8, !dbg !157
  ret void, !dbg !157

then:                                             ; preds = %for.body
  %new_flags17 = load i64, ptr %new_flags, align 8, !dbg !155
  %s.ptr18 = inttoptr i64 %idx to ptr, !dbg !155
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !155
  %feature20 = load i64, ptr %field19, align 8, !dbg !155
  %s.ptr21 = inttoptr i64 %idx to ptr, !dbg !155
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !155
  %llvm_flag = load i64, ptr %field22, align 8, !dbg !155
  %s.ptr23 = inttoptr i64 %idx to ptr, !dbg !155
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !155
  %linker_flag = load i64, ptr %field24, align 8, !dbg !155
  %a.ptr25 = inttoptr i64 %feature20 to ptr, !dbg !155
  %a.ptr26 = inttoptr i64 %llvm_flag to ptr, !dbg !155
  %a.ptr27 = inttoptr i64 %linker_flag to ptr, !dbg !155
  %call28 = call ptr @new_hardening_flag(ptr %a.ptr25, ptr inttoptr (i64 2 to ptr), ptr %a.ptr26, ptr %a.ptr27), !dbg !155
  %r.nat = ptrtoint ptr %call28 to i64, !dbg !155
  %call29 = call i64 @List.push(i64 %new_flags17, i64 %r.nat), !dbg !155
  br label %merge, !dbg !155

else:                                             ; preds = %for.body
  br label %merge, !dbg !155

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call29, %then ], [ 0, %else ], !dbg !155
  %s.ptr30 = inttoptr i64 %idx to ptr, !dbg !155
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !155
  %feature32 = load i64, ptr %field31, align 8, !dbg !155
  %a.ptr33 = inttoptr i64 %feature32 to ptr, !dbg !155
  %call34 = call i64 @hardening_feature_id(ptr %a.ptr33), !dbg !155
  %ne = icmp ne i64 %call34, %call, !dbg !155
  %ne.i64 = zext i1 %ne to i64, !dbg !155
  %cond35 = trunc i64 %ne.i64 to i1, !dbg !155
  br i1 %cond35, label %then36, label %else37, !dbg !155

then36:                                           ; preds = %merge
  %new_flags39 = load i64, ptr %new_flags, align 8, !dbg !155
  %call40 = call i64 @List.push(i64 %new_flags39, i64 %idx), !dbg !155
  br label %merge38, !dbg !155

else37:                                           ; preds = %merge
  br label %merge38, !dbg !155

merge38:                                          ; preds = %else37, %then36
  %ifval41 = phi i64 [ %call40, %then36 ], [ 0, %else37 ], !dbg !155
  br label %for.inc, !dbg !155
}

define i1 @hardening_config_has_feature(ptr %0, i64 %1) !dbg !158 {
entry:
  %config = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %config, align 8, !dbg !157
  %feature = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %feature, align 8, !dbg !157
  %feature1 = load i64, ptr %feature, align 8, !dbg !162
  %a.ptr = inttoptr i64 %feature1 to ptr, !dbg !162
  %call = call i64 @hardening_feature_id(ptr %a.ptr), !dbg !162
  %target_id = alloca i64, align 8, !dbg !162
  store i64 %call, ptr %target_id, align 8, !dbg !162
    #dbg_declare(ptr %target_id, !160, !DIExpression(), !163)
  %config2 = load ptr, ptr %config, align 8, !dbg !164
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !164
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !164
  %flags = load i64, ptr %field, align 8, !dbg !164
  %call3 = call i64 @List.len(i64 %flags), !dbg !164
  %i = alloca i64, align 8, !dbg !164
  store i64 0, ptr %i, align 8, !dbg !164
  br label %for.cond, !dbg !164

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !164
  %cmp = icmp slt i64 %i4, %call3, !dbg !164
  br i1 %cmp, label %for.body, label %for.end, !dbg !164

for.body:                                         ; preds = %for.cond
  %config5 = load ptr, ptr %config, align 8, !dbg !165
  %v.i646 = ptrtoint ptr %config5 to i64, !dbg !165
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !165
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !165
  %flags9 = load i64, ptr %field8, align 8, !dbg !165
  %i10 = load i64, ptr %i, align 8, !dbg !165
  %idx = call i64 @List.__index(i64 %flags9, i64 %i10), !dbg !165
  %f = alloca i64, align 8, !dbg !165
  store i64 %idx, ptr %f, align 8, !dbg !165
    #dbg_declare(ptr %f, !161, !DIExpression(), !166)
  %s.ptr11 = inttoptr i64 %idx to ptr, !dbg !165
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !165
  %feature13 = load i64, ptr %field12, align 8, !dbg !165
  %a.ptr14 = inttoptr i64 %feature13 to ptr, !dbg !165
  %call15 = call i64 @hardening_feature_id(ptr %a.ptr14), !dbg !165
  %eq = icmp eq i64 %call15, %call, !dbg !165
  %eq.i64 = zext i1 %eq to i64, !dbg !165
  %cond = trunc i64 %eq.i64 to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !167
  %i.next = add i64 %i.cur, 1, !dbg !167
  store i64 %i.next, ptr %i, align 8, !dbg !167
  br label %for.cond, !dbg !167

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !168

then:                                             ; preds = %for.body
  %a.ptr16 = inttoptr i64 %idx to ptr, !dbg !165
  %call17 = call i1 @flag_is_active(ptr %a.ptr16), !dbg !165
  %p.nat = zext i1 %call17 to i64, !dbg !165
  %cond18 = trunc i64 %p.nat to i1, !dbg !165
  br i1 %cond18, label %then19, label %else20, !dbg !165

else:                                             ; preds = %for.body
  br label %merge, !dbg !167

merge:                                            ; preds = %else, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else ], !dbg !167
  br label %for.inc, !dbg !167

then19:                                           ; preds = %then
  ret i1 true, !dbg !167

else20:                                           ; preds = %then
  br label %merge21, !dbg !167

merge21:                                          ; preds = %else20
  br label %merge, !dbg !167
}

define i64 @hardening_config_count_active(ptr %0) !dbg !169 {
entry:
  %config = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %config, align 8, !dbg !168
  %count = alloca i64, align 8, !dbg !173
  store i64 0, ptr %count, align 8, !dbg !173
    #dbg_declare(ptr %count, !171, !DIExpression(), !174)
  %config1 = load ptr, ptr %config, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !175
  %flags = load i64, ptr %field, align 8, !dbg !175
  %call = call i64 @List.len(i64 %flags), !dbg !175
  %i = alloca i64, align 8, !dbg !175
  store i64 0, ptr %i, align 8, !dbg !175
  br label %for.cond, !dbg !175

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !175
  %cmp = icmp slt i64 %i2, %call, !dbg !175
  br i1 %cmp, label %for.body, label %for.end, !dbg !175

for.body:                                         ; preds = %for.cond
  %config3 = load ptr, ptr %config, align 8, !dbg !176
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !176
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !176
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !176
  %flags7 = load i64, ptr %field6, align 8, !dbg !176
  %i8 = load i64, ptr %i, align 8, !dbg !176
  %idx = call i64 @List.__index(i64 %flags7, i64 %i8), !dbg !176
  %f = alloca i64, align 8, !dbg !176
  store i64 %idx, ptr %f, align 8, !dbg !176
    #dbg_declare(ptr %f, !172, !DIExpression(), !177)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !176
  %call9 = call i1 @flag_is_active(ptr %a.ptr), !dbg !176
  %p.nat = zext i1 %call9 to i64, !dbg !176
  %cond = trunc i64 %p.nat to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !178
  %i.next = add i64 %i.cur, 1, !dbg !178
  store i64 %i.next, ptr %i, align 8, !dbg !178
  br label %for.cond, !dbg !178

for.end:                                          ; preds = %for.cond
  %count11 = load i64, ptr %count, align 8, !dbg !179
  ret i64 %count11, !dbg !179

then:                                             ; preds = %for.body
  %count10 = load i64, ptr %count, align 8, !dbg !178
  %add = add i64 %count10, 1, !dbg !178
  store i64 %add, ptr %count, align 8, !dbg !178
  br label %merge, !dbg !178

else:                                             ; preds = %for.body
  br label %merge, !dbg !178

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !178
  br label %for.inc, !dbg !178
}

define ptr @hardening_config_get_llvm_flags(ptr %0) !dbg !180 {
entry:
  %config = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %config, align 8, !dbg !179
  %result = alloca i64, align 8, !dbg !184
  %call = call i64 @List.new(), !dbg !184
  store i64 %call, ptr %result, align 8, !dbg !184
    #dbg_declare(ptr %result, !182, !DIExpression(), !185)
  %config1 = load ptr, ptr %config, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !186
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !186
  %flags = load i64, ptr %field, align 8, !dbg !186
  %call2 = call i64 @List.len(i64 %flags), !dbg !186
  %i = alloca i64, align 8, !dbg !186
  store i64 0, ptr %i, align 8, !dbg !186
  br label %for.cond, !dbg !186

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !186
  %cmp = icmp slt i64 %i3, %call2, !dbg !186
  br i1 %cmp, label %for.body, label %for.end, !dbg !186

for.body:                                         ; preds = %for.cond
  %config4 = load ptr, ptr %config, align 8, !dbg !187
  %v.i645 = ptrtoint ptr %config4 to i64, !dbg !187
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !187
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !187
  %flags8 = load i64, ptr %field7, align 8, !dbg !187
  %i9 = load i64, ptr %i, align 8, !dbg !187
  %idx = call i64 @List.__index(i64 %flags8, i64 %i9), !dbg !187
  %f = alloca i64, align 8, !dbg !187
  store i64 %idx, ptr %f, align 8, !dbg !187
    #dbg_declare(ptr %f, !183, !DIExpression(), !188)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !187
  %call10 = call i1 @flag_is_active(ptr %a.ptr), !dbg !187
  %p.nat = zext i1 %call10 to i64, !dbg !187
  %cond = trunc i64 %p.nat to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !187
  %i.next = add i64 %i.cur, 1, !dbg !187
  store i64 %i.next, ptr %i, align 8, !dbg !187
  br label %for.cond, !dbg !187

for.end:                                          ; preds = %for.cond
  %result23 = load i64, ptr %result, align 8, !dbg !189
  %ret.ptr = inttoptr i64 %result23 to ptr, !dbg !189
  ret ptr %ret.ptr, !dbg !189

then:                                             ; preds = %for.body
  %s.ptr11 = inttoptr i64 %idx to ptr, !dbg !187
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !187
  %llvm_flag = load i64, ptr %field12, align 8, !dbg !187
  %streq = call i64 @str_eq(i64 %llvm_flag, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !187
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !187
  %strne = zext i1 %strne.cmp to i64, !dbg !187
  %cond13 = trunc i64 %strne to i1, !dbg !187
  br i1 %cond13, label %then14, label %else15, !dbg !187

else:                                             ; preds = %for.body
  br label %merge, !dbg !187

merge:                                            ; preds = %else, %merge16
  %ifval22 = phi i64 [ %ifval, %merge16 ], [ 0, %else ], !dbg !187
  br label %for.inc, !dbg !187

then14:                                           ; preds = %then
  %result17 = load i64, ptr %result, align 8, !dbg !187
  %s.ptr18 = inttoptr i64 %idx to ptr, !dbg !187
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !187
  %llvm_flag20 = load i64, ptr %field19, align 8, !dbg !187
  %call21 = call i64 @List.push(i64 %result17, i64 %llvm_flag20), !dbg !187
  br label %merge16, !dbg !187

else15:                                           ; preds = %then
  br label %merge16, !dbg !187

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call21, %then14 ], [ 0, %else15 ], !dbg !187
  br label %merge, !dbg !187
}

declare i64 @str_eq(ptr, ptr)

define ptr @hardening_config_get_linker_flags(ptr %0) !dbg !190 {
entry:
  %config = alloca ptr, align 8, !dbg !189
  store ptr %0, ptr %config, align 8, !dbg !189
  %result = alloca i64, align 8, !dbg !194
  %call = call i64 @List.new(), !dbg !194
  store i64 %call, ptr %result, align 8, !dbg !194
    #dbg_declare(ptr %result, !192, !DIExpression(), !195)
  %config1 = load ptr, ptr %config, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !196
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !196
  %flags = load i64, ptr %field, align 8, !dbg !196
  %call2 = call i64 @List.len(i64 %flags), !dbg !196
  %i = alloca i64, align 8, !dbg !196
  store i64 0, ptr %i, align 8, !dbg !196
  br label %for.cond, !dbg !196

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !196
  %cmp = icmp slt i64 %i3, %call2, !dbg !196
  br i1 %cmp, label %for.body, label %for.end, !dbg !196

for.body:                                         ; preds = %for.cond
  %config4 = load ptr, ptr %config, align 8, !dbg !197
  %v.i645 = ptrtoint ptr %config4 to i64, !dbg !197
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !197
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !197
  %flags8 = load i64, ptr %field7, align 8, !dbg !197
  %i9 = load i64, ptr %i, align 8, !dbg !197
  %idx = call i64 @List.__index(i64 %flags8, i64 %i9), !dbg !197
  %f = alloca i64, align 8, !dbg !197
  store i64 %idx, ptr %f, align 8, !dbg !197
    #dbg_declare(ptr %f, !193, !DIExpression(), !198)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !197
  %call10 = call i1 @flag_is_active(ptr %a.ptr), !dbg !197
  %p.nat = zext i1 %call10 to i64, !dbg !197
  %cond = trunc i64 %p.nat to i1, !dbg !197
  br i1 %cond, label %then, label %else, !dbg !197

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !197
  %i.next = add i64 %i.cur, 1, !dbg !197
  store i64 %i.next, ptr %i, align 8, !dbg !197
  br label %for.cond, !dbg !197

for.end:                                          ; preds = %for.cond
  %result23 = load i64, ptr %result, align 8, !dbg !199
  %ret.ptr = inttoptr i64 %result23 to ptr, !dbg !199
  ret ptr %ret.ptr, !dbg !199

then:                                             ; preds = %for.body
  %s.ptr11 = inttoptr i64 %idx to ptr, !dbg !197
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !197
  %linker_flag = load i64, ptr %field12, align 8, !dbg !197
  %streq = call i64 @str_eq(i64 %linker_flag, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !197
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !197
  %strne = zext i1 %strne.cmp to i64, !dbg !197
  %cond13 = trunc i64 %strne to i1, !dbg !197
  br i1 %cond13, label %then14, label %else15, !dbg !197

else:                                             ; preds = %for.body
  br label %merge, !dbg !197

merge:                                            ; preds = %else, %merge16
  %ifval22 = phi i64 [ %ifval, %merge16 ], [ 0, %else ], !dbg !197
  br label %for.inc, !dbg !197

then14:                                           ; preds = %then
  %result17 = load i64, ptr %result, align 8, !dbg !197
  %s.ptr18 = inttoptr i64 %idx to ptr, !dbg !197
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !197
  %linker_flag20 = load i64, ptr %field19, align 8, !dbg !197
  %call21 = call i64 @List.push(i64 %result17, i64 %linker_flag20), !dbg !197
  br label %merge16, !dbg !197

else15:                                           ; preds = %then
  br label %merge16, !dbg !197

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call21, %then14 ], [ 0, %else15 ], !dbg !197
  br label %merge, !dbg !197
}

define i1 @hardening_config_ffi_checks_enabled(ptr %0) !dbg !200 {
entry:
  %config = alloca ptr, align 8, !dbg !199
  store ptr %0, ptr %config, align 8, !dbg !199
  %config1 = load ptr, ptr %config, align 8, !dbg !199
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !199
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !199
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !199
  %ffi_check_level = load i64, ptr %field, align 8, !dbg !199
  %streq = call i64 @str_eq(i64 %ffi_check_level, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !199
  %cond = trunc i64 %streq to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %entry
  ret i1 false, !dbg !201

else:                                             ; preds = %entry
  br label %merge, !dbg !201

merge:                                            ; preds = %else
  ret i1 true, !dbg !202
}

define ptr @hardening_warning_format(ptr %0) !dbg !203 {
entry:
  %w = alloca ptr, align 8, !dbg !202
  store ptr %0, ptr %w, align 8, !dbg !202
  %w1 = load ptr, ptr %w, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !202
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !202
  %is_downgrade = load i64, ptr %field, align 8, !dbg !202
  %cond = trunc i64 %is_downgrade to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  %w2 = load ptr, ptr %w, align 8, !dbg !204
  %field3 = call i64 @HardeningWarning.__field_get_message(ptr %w2), !dbg !204
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %field3), !dbg !204
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !204
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !204
  ret ptr %ret.ptr, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !204

merge:                                            ; preds = %else
  %w4 = load ptr, ptr %w, align 8, !dbg !205
  %field5 = call i64 @HardeningWarning.__field_get_message(ptr %w4), !dbg !205
  %concat6 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %field5), !dbg !205
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !205
  %ret.ptr8 = inttoptr i64 %concat.i647 to ptr, !dbg !205
  ret ptr %ret.ptr8, !dbg !205
}

define ptr @hardening_config_format_summary(ptr %0) !dbg !206 {
entry:
  %config = alloca ptr, align 8, !dbg !205
  store ptr %0, ptr %config, align 8, !dbg !205
  %config1 = load ptr, ptr %config, align 8, !dbg !212
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !212
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !212
  %level = load i64, ptr %field, align 8, !dbg !212
  %a.ptr = inttoptr i64 %level to ptr, !dbg !212
  %call = call ptr @hardening_level_name(ptr %a.ptr), !dbg !212
  %r.nat = ptrtoint ptr %call to i64, !dbg !212
  %ln = alloca i64, align 8, !dbg !212
  store i64 %r.nat, ptr %ln, align 8, !dbg !212
    #dbg_declare(ptr %ln, !208, !DIExpression(), !213)
  %config2 = load ptr, ptr %config, align 8, !dbg !214
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !214
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !214
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !214
  %platform = load i64, ptr %field5, align 8, !dbg !214
  %a.ptr6 = inttoptr i64 %platform to ptr, !dbg !214
  %call7 = call ptr @platform_hardening_name(ptr %a.ptr6), !dbg !214
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !214
  %pn = alloca i64, align 8, !dbg !214
  store i64 %r.nat8, ptr %pn, align 8, !dbg !214
    #dbg_declare(ptr %pn, !209, !DIExpression(), !215)
  %config9 = load ptr, ptr %config, align 8, !dbg !216
  %v.i6410 = ptrtoint ptr %config9 to i64, !dbg !216
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !216
  %call12 = call i64 @hardening_config_count_active(ptr %a.ptr11), !dbg !216
  %active = alloca i64, align 8, !dbg !216
  store i64 %call12, ptr %active, align 8, !dbg !216
    #dbg_declare(ptr %active, !210, !DIExpression(), !217)
  %config13 = load ptr, ptr %config, align 8, !dbg !218
  %v.i6414 = ptrtoint ptr %config13 to i64, !dbg !218
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !218
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !218
  %flags = load i64, ptr %field16, align 8, !dbg !218
  %call17 = call i64 @List.len(i64 %flags), !dbg !218
  %total = alloca i64, align 8, !dbg !218
  store i64 %call17, ptr %total, align 8, !dbg !218
    #dbg_declare(ptr %total, !211, !DIExpression(), !219)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %r.nat), !dbg !220
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !220
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !220
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %r.nat8), !dbg !220
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !220
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !220
  %istr = call ptr @__vela_i64_to_string(i64 %call12), !dbg !220
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !220
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 %istr.i64), !dbg !220
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !220
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !220
  %istr28 = call ptr @__vela_i64_to_string(i64 %call17), !dbg !220
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !220
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %istr.i6429), !dbg !220
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !220
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !220
  %config34 = load ptr, ptr %config, align 8, !dbg !220
  %field35 = call i64 @HardeningConfig.__field_get_warning_count(ptr %config34), !dbg !220
  %istr36 = call ptr @__vela_i64_to_string(i64 %field35), !dbg !220
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !220
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6437), !dbg !220
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !220
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !220
  %ret.ptr = inttoptr i64 %concat.i6441 to ptr, !dbg !220
  ret ptr %ret.ptr, !dbg !220
}

declare ptr @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/hardening.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hardening_feature_id", linkageName: "hardening_feature_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 90, column: 45, scope: !2)
!6 = !DILocation(line: 92, column: 5, scope: !2)
!7 = !DILocation(line: 82, column: 35, scope: !2)
!8 = !DILocation(line: 83, column: 43, scope: !2)
!9 = !DILocation(line: 84, column: 43, scope: !2)
!10 = !DILocation(line: 85, column: 35, scope: !2)
!11 = !DILocation(line: 86, column: 47, scope: !2)
!12 = !DILocation(line: 87, column: 41, scope: !2)
!13 = !DILocation(line: 88, column: 42, scope: !2)
!14 = !DILocation(line: 89, column: 43, scope: !2)
!15 = distinct !DISubprogram(name: "hardening_state_id", linkageName: "hardening_state_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 99, column: 36, scope: !15)
!17 = !DILocation(line: 101, column: 5, scope: !15)
!18 = !DILocation(line: 97, column: 37, scope: !15)
!19 = !DILocation(line: 98, column: 38, scope: !15)
!20 = distinct !DISubprogram(name: "platform_hardening_id", linkageName: "platform_hardening_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 111, column: 44, scope: !20)
!22 = !DILocation(line: 113, column: 5, scope: !20)
!23 = !DILocation(line: 106, column: 39, scope: !20)
!24 = !DILocation(line: 107, column: 40, scope: !20)
!25 = !DILocation(line: 108, column: 37, scope: !20)
!26 = !DILocation(line: 109, column: 38, scope: !20)
!27 = !DILocation(line: 110, column: 36, scope: !20)
!28 = distinct !DISubprogram(name: "hardening_level_id", linkageName: "hardening_level_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 121, column: 34, scope: !28)
!30 = !DILocation(line: 123, column: 5, scope: !28)
!31 = !DILocation(line: 118, column: 34, scope: !28)
!32 = !DILocation(line: 119, column: 37, scope: !28)
!33 = !DILocation(line: 120, column: 38, scope: !28)
!34 = distinct !DISubprogram(name: "hardening_feature_name", linkageName: "hardening_feature_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 138, column: 45, scope: !34)
!36 = !DILocation(line: 140, column: 5, scope: !34)
!37 = !DILocation(line: 130, column: 35, scope: !34)
!38 = !DILocation(line: 131, column: 43, scope: !34)
!39 = !DILocation(line: 132, column: 43, scope: !34)
!40 = !DILocation(line: 133, column: 35, scope: !34)
!41 = !DILocation(line: 134, column: 47, scope: !34)
!42 = !DILocation(line: 135, column: 41, scope: !34)
!43 = !DILocation(line: 136, column: 42, scope: !34)
!44 = !DILocation(line: 137, column: 43, scope: !34)
!45 = distinct !DISubprogram(name: "hardening_level_name", linkageName: "hardening_level_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 148, column: 34, scope: !45)
!47 = !DILocation(line: 150, column: 5, scope: !45)
!48 = !DILocation(line: 145, column: 34, scope: !45)
!49 = !DILocation(line: 146, column: 37, scope: !45)
!50 = !DILocation(line: 147, column: 38, scope: !45)
!51 = distinct !DISubprogram(name: "platform_hardening_name", linkageName: "platform_hardening_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 160, column: 44, scope: !51)
!53 = !DILocation(line: 162, column: 5, scope: !51)
!54 = !DILocation(line: 155, column: 39, scope: !51)
!55 = !DILocation(line: 156, column: 40, scope: !51)
!56 = !DILocation(line: 157, column: 37, scope: !51)
!57 = !DILocation(line: 158, column: 38, scope: !51)
!58 = !DILocation(line: 159, column: 36, scope: !51)
!59 = distinct !DISubprogram(name: "is_hosted", linkageName: "is_hosted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 167, column: 19, scope: !59)
!61 = !DILocation(line: 168, column: 19, scope: !59)
!62 = !DILocation(line: 169, column: 19, scope: !59)
!63 = !DILocation(line: 170, column: 5, scope: !59)
!64 = distinct !DISubprogram(name: "new_hardening_flag", linkageName: "new_hardening_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 177, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "flag_is_active", linkageName: "flag_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68}
!68 = !DILocalVariable(name: "sid", scope: !66, file: !1, line: 186, type: !69)
!69 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!70 = !DILocation(line: 186, column: 5, scope: !66)
!71 = !DILocation(line: 186, scope: !66)
!72 = !DILocation(line: 187, column: 19, scope: !66)
!73 = !DILocation(line: 188, column: 5, scope: !66)
!74 = distinct !DISubprogram(name: "default_flags_full", linkageName: "default_flags_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77}
!76 = !DILocalVariable(name: "flags", scope: !74, file: !1, line: 194, type: !69)
!77 = !DILocalVariable(name: "pid", scope: !74, file: !1, line: 195, type: !69)
!78 = !DILocation(line: 194, column: 5, scope: !74)
!79 = !DILocation(line: 194, scope: !74)
!80 = !DILocation(line: 195, column: 5, scope: !74)
!81 = !DILocation(line: 195, scope: !74)
!82 = !DILocation(line: 241, column: 5, scope: !74)
!83 = distinct !DISubprogram(name: "default_flags_minimal", linkageName: "default_flags_minimal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86}
!85 = !DILocalVariable(name: "flags", scope: !83, file: !1, line: 245, type: !69)
!86 = !DILocalVariable(name: "pid", scope: !83, file: !1, line: 246, type: !69)
!87 = !DILocation(line: 245, column: 5, scope: !83)
!88 = !DILocation(line: 245, scope: !83)
!89 = !DILocation(line: 246, column: 5, scope: !83)
!90 = !DILocation(line: 246, scope: !83)
!91 = !DILocation(line: 257, column: 5, scope: !83)
!92 = distinct !DISubprogram(name: "new_hardening_config", linkageName: "new_hardening_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95}
!94 = !DILocalVariable(name: "lid", scope: !92, file: !1, line: 264, type: !69)
!95 = !DILocalVariable(name: "flags", scope: !92, file: !1, line: 265, type: !69)
!96 = !DILocation(line: 264, column: 5, scope: !92)
!97 = !DILocation(line: 264, scope: !92)
!98 = !DILocation(line: 265, column: 5, scope: !92)
!99 = !DILocation(line: 265, scope: !92)
!100 = !DILocation(line: 266, column: 25, scope: !92)
!101 = !DILocation(line: 268, column: 25, scope: !92)
!102 = !DILocation(line: 269, column: 25, scope: !92)
!103 = !DILocation(line: 270, column: 5, scope: !92)
!104 = distinct !DISubprogram(name: "config_for_debug", linkageName: "config_for_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 282, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "config_for_release", linkageName: "config_for_release", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 286, column: 5, scope: !106)
!108 = distinct !DISubprogram(name: "config_for_fast", linkageName: "config_for_fast", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 290, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "config_for_bare_metal", linkageName: "config_for_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 294, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "config_for_hardened", linkageName: "config_for_hardened", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114}
!114 = !DILocalVariable(name: "cfg", scope: !112, file: !1, line: 298, type: !69)
!115 = !DILocation(line: 298, column: 5, scope: !112)
!116 = !DILocation(line: 298, scope: !112)
!117 = !DILocation(line: 299, column: 24, scope: !112)
!118 = !DILocation(line: 300, column: 29, scope: !112)
!119 = !DILocation(line: 301, column: 25, scope: !112)
!120 = !DILocation(line: 302, column: 5, scope: !112)
!121 = distinct !DISubprogram(name: "hardening_config_add_flag", linkageName: "hardening_config_add_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = distinct !DISubprogram(name: "hardening_config_disable_feature", linkageName: "hardening_config_disable_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126, !127, !128}
!124 = !DILocalVariable(name: "target_id", scope: !122, file: !1, line: 314, type: !69)
!125 = !DILocalVariable(name: "new_flags", scope: !122, file: !1, line: 315, type: !69)
!126 = !DILocalVariable(name: "was_forced", scope: !122, file: !1, line: 316, type: !69)
!127 = !DILocalVariable(name: "f", scope: !122, file: !1, line: 318, type: !69)
!128 = !DILocalVariable(name: "fname", scope: !122, file: !1, line: 333, type: !69)
!129 = !DILocation(line: 314, column: 5, scope: !122)
!130 = !DILocation(line: 314, scope: !122)
!131 = !DILocation(line: 315, column: 5, scope: !122)
!132 = !DILocation(line: 315, scope: !122)
!133 = !DILocation(line: 316, column: 5, scope: !122)
!134 = !DILocation(line: 316, scope: !122)
!135 = !DILocation(line: 317, column: 5, scope: !122)
!136 = !DILocation(line: 318, column: 9, scope: !122)
!137 = !DILocation(line: 318, scope: !122)
!138 = !DILocation(line: 322, column: 28, scope: !122)
!139 = !DILocation(line: 332, column: 18, scope: !122)
!140 = !DILocation(line: 333, column: 5, scope: !122)
!141 = !DILocation(line: 333, scope: !122)
!142 = !DILocation(line: 335, column: 9, scope: !122)
!143 = !DILocation(line: 341, column: 26, scope: !122)
!144 = !DILocation(line: 342, column: 5, scope: !122)
!145 = distinct !DISubprogram(name: "hardening_config_force_feature", linkageName: "hardening_config_force_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149}
!147 = !DILocalVariable(name: "target_id", scope: !145, file: !1, line: 351, type: !69)
!148 = !DILocalVariable(name: "new_flags", scope: !145, file: !1, line: 352, type: !69)
!149 = !DILocalVariable(name: "f", scope: !145, file: !1, line: 354, type: !69)
!150 = !DILocation(line: 351, column: 5, scope: !145)
!151 = !DILocation(line: 351, scope: !145)
!152 = !DILocation(line: 352, column: 5, scope: !145)
!153 = !DILocation(line: 352, scope: !145)
!154 = !DILocation(line: 353, column: 5, scope: !145)
!155 = !DILocation(line: 354, column: 9, scope: !145)
!156 = !DILocation(line: 354, scope: !145)
!157 = !DILocation(line: 363, column: 18, scope: !145)
!158 = distinct !DISubprogram(name: "hardening_config_has_feature", linkageName: "hardening_config_has_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161}
!160 = !DILocalVariable(name: "target_id", scope: !158, file: !1, line: 368, type: !69)
!161 = !DILocalVariable(name: "f", scope: !158, file: !1, line: 370, type: !69)
!162 = !DILocation(line: 368, column: 5, scope: !158)
!163 = !DILocation(line: 368, scope: !158)
!164 = !DILocation(line: 369, column: 5, scope: !158)
!165 = !DILocation(line: 370, column: 9, scope: !158)
!166 = !DILocation(line: 370, scope: !158)
!167 = !DILocation(line: 372, column: 37, scope: !158)
!168 = !DILocation(line: 375, column: 5, scope: !158)
!169 = distinct !DISubprogram(name: "hardening_config_count_active", linkageName: "hardening_config_count_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172}
!171 = !DILocalVariable(name: "count", scope: !169, file: !1, line: 379, type: !69)
!172 = !DILocalVariable(name: "f", scope: !169, file: !1, line: 381, type: !69)
!173 = !DILocation(line: 379, column: 5, scope: !169)
!174 = !DILocation(line: 379, scope: !169)
!175 = !DILocation(line: 380, column: 5, scope: !169)
!176 = !DILocation(line: 381, column: 9, scope: !169)
!177 = !DILocation(line: 381, scope: !169)
!178 = !DILocation(line: 382, column: 39, scope: !169)
!179 = !DILocation(line: 384, column: 5, scope: !169)
!180 = distinct !DISubprogram(name: "hardening_config_get_llvm_flags", linkageName: "hardening_config_get_llvm_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182, !183}
!182 = !DILocalVariable(name: "result", scope: !180, file: !1, line: 390, type: !69)
!183 = !DILocalVariable(name: "f", scope: !180, file: !1, line: 392, type: !69)
!184 = !DILocation(line: 390, column: 5, scope: !180)
!185 = !DILocation(line: 390, scope: !180)
!186 = !DILocation(line: 391, column: 5, scope: !180)
!187 = !DILocation(line: 392, column: 9, scope: !180)
!188 = !DILocation(line: 392, scope: !180)
!189 = !DILocation(line: 397, column: 5, scope: !180)
!190 = distinct !DISubprogram(name: "hardening_config_get_linker_flags", linkageName: "hardening_config_get_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193}
!192 = !DILocalVariable(name: "result", scope: !190, file: !1, line: 401, type: !69)
!193 = !DILocalVariable(name: "f", scope: !190, file: !1, line: 403, type: !69)
!194 = !DILocation(line: 401, column: 5, scope: !190)
!195 = !DILocation(line: 401, scope: !190)
!196 = !DILocation(line: 402, column: 5, scope: !190)
!197 = !DILocation(line: 403, column: 9, scope: !190)
!198 = !DILocation(line: 403, scope: !190)
!199 = !DILocation(line: 408, column: 5, scope: !190)
!200 = distinct !DISubprogram(name: "hardening_config_ffi_checks_enabled", linkageName: "hardening_config_ffi_checks_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!201 = !DILocation(line: 412, column: 43, scope: !200)
!202 = !DILocation(line: 413, column: 5, scope: !200)
!203 = distinct !DISubprogram(name: "hardening_warning_format", linkageName: "hardening_warning_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!204 = !DILocation(line: 420, column: 9, scope: !203)
!205 = !DILocation(line: 422, column: 5, scope: !203)
!206 = distinct !DISubprogram(name: "hardening_config_format_summary", linkageName: "hardening_config_format_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210, !211}
!208 = !DILocalVariable(name: "ln", scope: !206, file: !1, line: 426, type: !69)
!209 = !DILocalVariable(name: "pn", scope: !206, file: !1, line: 427, type: !69)
!210 = !DILocalVariable(name: "active", scope: !206, file: !1, line: 428, type: !69)
!211 = !DILocalVariable(name: "total", scope: !206, file: !1, line: 429, type: !69)
!212 = !DILocation(line: 426, column: 5, scope: !206)
!213 = !DILocation(line: 426, scope: !206)
!214 = !DILocation(line: 427, column: 5, scope: !206)
!215 = !DILocation(line: 427, scope: !206)
!216 = !DILocation(line: 428, column: 5, scope: !206)
!217 = !DILocation(line: 428, scope: !206)
!218 = !DILocation(line: 429, column: 5, scope: !206)
!219 = !DILocation(line: 429, scope: !206)
!220 = !DILocation(line: 430, column: 5, scope: !206)
