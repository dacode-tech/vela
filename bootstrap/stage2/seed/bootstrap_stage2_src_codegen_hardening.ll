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

declare i64 @println(i64)

declare i64 @eprintln(i64)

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

define i64 @HardeningFlag.__field_get_feature(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %feature = load i64, ptr %f.ptr, align 8
  ret i64 %feature
}

define i64 @HardeningFlag.__field_set_feature(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningFlag.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @HardeningFlag.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningFlag.__field_get_llvm_flag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %llvm_flag = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_flag
}

define i64 @HardeningFlag.__field_set_llvm_flag(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningFlag.__field_get_linker_flag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %linker_flag = load i64, ptr %f.ptr, align 8
  ret i64 %linker_flag
}

define i64 @HardeningFlag.__field_set_linker_flag(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %level = load i64, ptr %f.ptr, align 8
  ret i64 %level
}

define i64 @HardeningConfig.__field_set_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_flags(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %flags = load i64, ptr %f.ptr, align 8
  ret i64 %flags
}

define i64 @HardeningConfig.__field_set_flags(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_platform(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @HardeningConfig.__field_set_platform(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_enable_sandbox(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %enable_sandbox = load i64, ptr %f.ptr, align 8
  ret i64 %enable_sandbox
}

define i64 @HardeningConfig.__field_set_enable_sandbox(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_enable_isolated_ffi(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %enable_isolated_ffi = load i64, ptr %f.ptr, align 8
  ret i64 %enable_isolated_ffi
}

define i64 @HardeningConfig.__field_set_enable_isolated_ffi(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_ffi_check_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %ffi_check_level = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_check_level
}

define i64 @HardeningConfig.__field_set_ffi_check_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningConfig.__field_get_warning_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %warning_count = load i64, ptr %f.ptr, align 8
  ret i64 %warning_count
}

define i64 @HardeningConfig.__field_set_warning_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningWarning.__field_get_feature(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %feature = load i64, ptr %f.ptr, align 8
  ret i64 %feature
}

define i64 @HardeningWarning.__field_set_feature(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningWarning.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @HardeningWarning.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HardeningWarning.__field_get_is_downgrade(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_downgrade = load i64, ptr %f.ptr, align 8
  ret i64 %is_downgrade
}

define i64 @HardeningWarning.__field_set_is_downgrade(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @hardening_feature_id(i64 %0) !dbg !2 {
entry:
  %f = alloca i64, align 8
  store i64 %0, ptr %f, align 8
  %f1 = load i64, ptr %f, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %f1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next22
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
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !17

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !17
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !17

match.arm20:                                      ; preds = %match.next19
  ret i64 7, !dbg !18

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !18
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !18

match.arm23:                                      ; preds = %match.next22
  ret i64 8, !dbg !9
}

define internal i64 @hardening_state_id(i64 %0) !dbg !19 {
entry:
  %s = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %s, align 8, !dbg !10
  %s1 = load i64, ptr %s, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %s1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret i64 99, !dbg !21

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !20
}

define internal i64 @platform_hardening_id(i64 %0) !dbg !24 {
entry:
  %p = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %p, align 8, !dbg !21
  %p1 = load i64, ptr %p, align 8, !dbg !21, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %p1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 99, !dbg !26

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !27

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !27
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !27

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !28

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !28

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !29

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !29
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !29

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !30

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !30
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !30

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !31

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !31
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !31

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !25
}

define internal i64 @hardening_level_id(i64 %0) !dbg !32 {
entry:
  %level = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %level, align 8, !dbg !26
  %level1 = load i64, ptr %level, align 8, !dbg !26, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %tag = and i64 %level1, 255, !dbg !26
  %match.cmp = icmp eq i64 %tag, 0, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  ret i64 0, !dbg !34

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !35

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !35
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !35

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !36

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !36
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !36

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !37

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !37
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !37

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !33
}

define i64 @hardening_feature_name(i64 %0) !dbg !38 {
entry:
  %f = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %f, align 8, !dbg !34
  %f1 = load i64, ptr %f, align 8, !dbg !34, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %tag = and i64 %f1, 255, !dbg !34
  %match.cmp = icmp eq i64 %tag, 0, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !39
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !40

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !41

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !41
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !41

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !42

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !42
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !42

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !43

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !43
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !43

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !44

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !44
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !44

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !45

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !45
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !45

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !46

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !46
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !46

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !47

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !47
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !47

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !48

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !48
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !48

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !39
}

define i64 @hardening_level_name(i64 %0) !dbg !49 {
entry:
  %level = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %level, align 8, !dbg !40
  %level1 = load i64, ptr %level, align 8, !dbg !40, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !40
  store i64 0, ptr %match.res, align 8, !dbg !40
  %tag = and i64 %level1, 255, !dbg !40
  %match.cmp = icmp eq i64 %tag, 0, !dbg !40
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !40

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !51

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !52

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !52
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !52

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !53

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !53
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !53

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !54

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !54
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !54

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !50
}

define i64 @platform_hardening_name(i64 %0) !dbg !55 {
entry:
  %p = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %p, align 8, !dbg !51
  %p1 = load i64, ptr %p, align 8, !dbg !51, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %p1, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 0, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !57

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !58

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !58
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !58

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !59

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !59
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !59

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !60

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !60
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !60

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !61

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !61
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !61

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !62

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !62
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !62

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !56
}

define internal i64 @is_hosted(i64 %0) !dbg !63 {
entry:
  %pid = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %pid, align 8, !dbg !57
  %pid1 = load i64, ptr %pid, align 8, !dbg !57, !tbaa !5
  %eq = icmp eq i64 %pid1, 2, !dbg !57
  %eq.i64 = zext i1 %eq to i64, !dbg !57
  %cond = trunc i64 %eq.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i64 0, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %pid2 = load i64, ptr %pid, align 8, !dbg !64, !tbaa !5
  %eq3 = icmp eq i64 %pid2, 4, !dbg !64
  %eq.i644 = zext i1 %eq3 to i64, !dbg !64
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !64
  br i1 %cond5, label %then6, label %else7, !dbg !64

then6:                                            ; preds = %merge
  ret i64 0, !dbg !65

else7:                                            ; preds = %merge
  br label %merge8, !dbg !65

merge8:                                           ; preds = %else7
  %pid9 = load i64, ptr %pid, align 8, !dbg !65, !tbaa !5
  %eq10 = icmp eq i64 %pid9, 5, !dbg !65
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !65
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !65
  br i1 %cond12, label %then13, label %else14, !dbg !65

then13:                                           ; preds = %merge8
  ret i64 0, !dbg !66

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !66

merge15:                                          ; preds = %else14
  ret i64 1, !dbg !67
}

define i64 @new_hardening_flag(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !68 {
entry:
  %feature = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %feature, align 8, !dbg !67
  %state = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %state, align 8, !dbg !67
  %llvm_flag = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %llvm_flag, align 8, !dbg !67
  %linker_flag = alloca i64, align 8, !dbg !67
  store i64 %3, ptr %linker_flag, align 8, !dbg !67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %feature1 = load i64, ptr %feature, align 8, !dbg !69, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !69
  store i64 %feature1, ptr %field, align 8, !dbg !69
  %state2 = load i64, ptr %state, align 8, !dbg !69, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !69
  store i64 %state2, ptr %field3, align 8, !dbg !69
  %llvm_flag4 = load i64, ptr %llvm_flag, align 8, !dbg !69, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !69
  store i64 %llvm_flag4, ptr %field5, align 8, !dbg !69
  %linker_flag6 = load i64, ptr %linker_flag, align 8, !dbg !69, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !69
  store i64 %linker_flag6, ptr %field7, align 8, !dbg !69
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !69
  ret i64 %struct.i64, !dbg !69
}

declare noalias ptr @malloc(i32)

define i64 @flag_is_active(i64 %0) !dbg !70 {
entry:
  %flag = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %flag, align 8, !dbg !69
  %flag1 = load i64, ptr %flag, align 8, !dbg !74, !tbaa !5
  %s.ptr = inttoptr i64 %flag1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !74
  %state = load i64, ptr %field, align 8, !dbg !74
  %call = call i64 @hardening_state_id(i64 %state), !dbg !74
  %sid = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %sid, align 8, !dbg !74
    #dbg_declare(ptr %sid, !72, !DIExpression(), !75)
  %eq = icmp eq i64 %call, 1, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret i64 0, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  ret i64 1, !dbg !77
}

define i64 @default_flags_full(i64 %0) !dbg !78 {
entry:
  %platform = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %platform, align 8, !dbg !77
  %flags = alloca i64, align 8, !dbg !82
  %call = call i64 @List.new(), !dbg !82
  store i64 %call, ptr %flags, align 8, !dbg !82, !tbaa !5
    #dbg_declare(ptr %flags, !80, !DIExpression(), !83)
  %platform1 = load i64, ptr %platform, align 8, !dbg !84, !tbaa !5
  %call2 = call i64 @platform_hardening_id(i64 %platform1), !dbg !84
  %pid = alloca i64, align 8, !dbg !84
  store i64 %call2, ptr %pid, align 8, !dbg !84
    #dbg_declare(ptr %pid, !81, !DIExpression(), !85)
  %call3 = call i64 @is_hosted(i64 %call2), !dbg !84
  %cond = trunc i64 %call3 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %flags4 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call5 = call i64 @new_hardening_flag(i64 0, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !84
  %call6 = call i64 @List.push(i64 %flags4, i64 %call5), !dbg !84
  br label %merge, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !84
  %flags7 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call8 = call i64 @new_hardening_flag(i64 1, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !84
  %call9 = call i64 @List.push(i64 %flags7, i64 %call8), !dbg !84
  %eq = icmp eq i64 %call2, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond10, label %then11, label %else12, !dbg !84

then11:                                           ; preds = %merge
  %flags14 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call15 = call i64 @new_hardening_flag(i64 2, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !84
  %call16 = call i64 @List.push(i64 %flags14, i64 %call15), !dbg !84
  br label %merge13, !dbg !84

else12:                                           ; preds = %merge
  br label %merge13, !dbg !84

merge13:                                          ; preds = %else12, %then11
  %ifval17 = phi i64 [ %call16, %then11 ], [ 0, %else12 ], !dbg !84
  %eq18 = icmp eq i64 %call2, 1, !dbg !84
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !84
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !84
  br i1 %cond20, label %then21, label %else22, !dbg !84

then21:                                           ; preds = %merge13
  %flags24 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call25 = call i64 @new_hardening_flag(i64 2, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !84
  %call26 = call i64 @List.push(i64 %flags24, i64 %call25), !dbg !84
  br label %merge23, !dbg !84

else22:                                           ; preds = %merge13
  br label %merge23, !dbg !84

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !84
  %call28 = call i64 @is_hosted(i64 %call2), !dbg !84
  %cond29 = trunc i64 %call28 to i1, !dbg !84
  br i1 %cond29, label %then30, label %else31, !dbg !84

then30:                                           ; preds = %merge23
  %flags33 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call34 = call i64 @new_hardening_flag(i64 3, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !84
  %call35 = call i64 @List.push(i64 %flags33, i64 %call34), !dbg !84
  br label %merge32, !dbg !84

else31:                                           ; preds = %merge23
  br label %merge32, !dbg !84

merge32:                                          ; preds = %else31, %then30
  %ifval36 = phi i64 [ %call35, %then30 ], [ 0, %else31 ], !dbg !84
  %call37 = call i64 @is_hosted(i64 %call2), !dbg !84
  %not.cmp = icmp eq i64 %call37, 0, !dbg !84
  %not = zext i1 %not.cmp to i64, !dbg !84
  %cond38 = trunc i64 %not to i1, !dbg !84
  br i1 %cond38, label %then39, label %else40, !dbg !84

then39:                                           ; preds = %merge32
  %flags42 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call43 = call i64 @new_hardening_flag(i64 3, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !84
  %call44 = call i64 @List.push(i64 %flags42, i64 %call43), !dbg !84
  br label %merge41, !dbg !84

else40:                                           ; preds = %merge32
  br label %merge41, !dbg !84

merge41:                                          ; preds = %else40, %then39
  %ifval45 = phi i64 [ %call44, %then39 ], [ 0, %else40 ], !dbg !84
  %call46 = call i64 @is_hosted(i64 %call2), !dbg !84
  %cond47 = trunc i64 %call46 to i1, !dbg !84
  br i1 %cond47, label %then48, label %else49, !dbg !84

then48:                                           ; preds = %merge41
  %flags51 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call52 = call i64 @new_hardening_flag(i64 4, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !84
  %call53 = call i64 @List.push(i64 %flags51, i64 %call52), !dbg !84
  br label %merge50, !dbg !84

else49:                                           ; preds = %merge41
  br label %merge50, !dbg !84

merge50:                                          ; preds = %else49, %then48
  %ifval54 = phi i64 [ %call53, %then48 ], [ 0, %else49 ], !dbg !84
  %call55 = call i64 @is_hosted(i64 %call2), !dbg !84
  %cond56 = trunc i64 %call55 to i1, !dbg !84
  br i1 %cond56, label %then57, label %else58, !dbg !84

then57:                                           ; preds = %merge50
  %flags60 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call61 = call i64 @new_hardening_flag(i64 5, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !84
  %call62 = call i64 @List.push(i64 %flags60, i64 %call61), !dbg !84
  br label %merge59, !dbg !84

else58:                                           ; preds = %merge50
  br label %merge59, !dbg !84

merge59:                                          ; preds = %else58, %then57
  %ifval63 = phi i64 [ %call62, %then57 ], [ 0, %else58 ], !dbg !84
  %call64 = call i64 @is_hosted(i64 %call2), !dbg !84
  %cond65 = trunc i64 %call64 to i1, !dbg !84
  br i1 %cond65, label %then66, label %else67, !dbg !84

then66:                                           ; preds = %merge59
  %flags69 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call70 = call i64 @new_hardening_flag(i64 6, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !84
  %call71 = call i64 @List.push(i64 %flags69, i64 %call70), !dbg !84
  br label %merge68, !dbg !84

else67:                                           ; preds = %merge59
  br label %merge68, !dbg !84

merge68:                                          ; preds = %else67, %then66
  %ifval72 = phi i64 [ %call71, %then66 ], [ 0, %else67 ], !dbg !84
  %call73 = call i64 @is_hosted(i64 %call2), !dbg !84
  %cond74 = trunc i64 %call73 to i1, !dbg !84
  br i1 %cond74, label %then75, label %else76, !dbg !84

then75:                                           ; preds = %merge68
  %flags78 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call79 = call i64 @new_hardening_flag(i64 7, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !84
  %call80 = call i64 @List.push(i64 %flags78, i64 %call79), !dbg !84
  br label %merge77, !dbg !84

else76:                                           ; preds = %merge68
  br label %merge77, !dbg !84

merge77:                                          ; preds = %else76, %then75
  %ifval81 = phi i64 [ %call80, %then75 ], [ 0, %else76 ], !dbg !84
  %call82 = call i64 @is_hosted(i64 %call2), !dbg !84
  %cond83 = trunc i64 %call82 to i1, !dbg !84
  br i1 %cond83, label %then84, label %else85, !dbg !84

then84:                                           ; preds = %merge77
  %flags87 = load i64, ptr %flags, align 8, !dbg !84, !tbaa !5
  %call88 = call i64 @new_hardening_flag(i64 8, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !84
  %call89 = call i64 @List.push(i64 %flags87, i64 %call88), !dbg !84
  br label %merge86, !dbg !84

else85:                                           ; preds = %merge77
  br label %merge86, !dbg !84

merge86:                                          ; preds = %else85, %then84
  %ifval90 = phi i64 [ %call89, %then84 ], [ 0, %else85 ], !dbg !84
  %flags91 = load i64, ptr %flags, align 8, !dbg !86, !tbaa !5
  ret i64 %flags91, !dbg !86
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @default_flags_minimal(i64 %0) !dbg !87 {
entry:
  %platform = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %platform, align 8, !dbg !86
  %flags = alloca i64, align 8, !dbg !91
  %call = call i64 @List.new(), !dbg !91
  store i64 %call, ptr %flags, align 8, !dbg !91, !tbaa !5
    #dbg_declare(ptr %flags, !89, !DIExpression(), !92)
  %platform1 = load i64, ptr %platform, align 8, !dbg !93, !tbaa !5
  %call2 = call i64 @platform_hardening_id(i64 %platform1), !dbg !93
  %pid = alloca i64, align 8, !dbg !93
  store i64 %call2, ptr %pid, align 8, !dbg !93
    #dbg_declare(ptr %pid, !90, !DIExpression(), !94)
  %flags3 = load i64, ptr %flags, align 8, !dbg !93, !tbaa !5
  %call4 = call i64 @new_hardening_flag(i64 1, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !93
  %call5 = call i64 @List.push(i64 %flags3, i64 %call4), !dbg !93
  %call6 = call i64 @is_hosted(i64 %call2), !dbg !93
  %cond = trunc i64 %call6 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  %flags7 = load i64, ptr %flags, align 8, !dbg !93, !tbaa !5
  %call8 = call i64 @new_hardening_flag(i64 3, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !93
  %call9 = call i64 @List.push(i64 %flags7, i64 %call8), !dbg !93
  br label %merge, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !93
  %call10 = call i64 @is_hosted(i64 %call2), !dbg !93
  %not.cmp = icmp eq i64 %call10, 0, !dbg !93
  %not = zext i1 %not.cmp to i64, !dbg !93
  %cond11 = trunc i64 %not to i1, !dbg !93
  br i1 %cond11, label %then12, label %else13, !dbg !93

then12:                                           ; preds = %merge
  %flags15 = load i64, ptr %flags, align 8, !dbg !93, !tbaa !5
  %call16 = call i64 @new_hardening_flag(i64 3, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !93
  %call17 = call i64 @List.push(i64 %flags15, i64 %call16), !dbg !93
  br label %merge14, !dbg !93

else13:                                           ; preds = %merge
  br label %merge14, !dbg !93

merge14:                                          ; preds = %else13, %then12
  %ifval18 = phi i64 [ %call17, %then12 ], [ 0, %else13 ], !dbg !93
  %flags19 = load i64, ptr %flags, align 8, !dbg !95, !tbaa !5
  ret i64 %flags19, !dbg !95
}

define i64 @new_hardening_config(i64 %0, i64 %1) !dbg !96 {
entry:
  %level = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %level, align 8, !dbg !95
  %platform = alloca i64, align 8, !dbg !95
  store i64 %1, ptr %platform, align 8, !dbg !95
  %level1 = load i64, ptr %level, align 8, !dbg !100, !tbaa !5
  %call = call i64 @hardening_level_id(i64 %level1), !dbg !100
  %lid = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %lid, align 8, !dbg !100
    #dbg_declare(ptr %lid, !98, !DIExpression(), !101)
  %flags = alloca i64, align 8, !dbg !102
  %call2 = call i64 @List.new(), !dbg !102
  store i64 %call2, ptr %flags, align 8, !dbg !102, !tbaa !5
    #dbg_declare(ptr %flags, !99, !DIExpression(), !103)
  %eq = icmp eq i64 %call, 1, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  %platform3 = load i64, ptr %platform, align 8, !dbg !104, !tbaa !5
  %call4 = call i64 @default_flags_minimal(i64 %platform3), !dbg !104
  store i64 %call4, ptr %flags, align 8, !dbg !104, !tbaa !5
  br label %merge, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !104
  %eq5 = icmp eq i64 %call, 2, !dbg !104
  %eq.i646 = zext i1 %eq5 to i64, !dbg !104
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !104
  br i1 %cond7, label %then8, label %else9, !dbg !104

then8:                                            ; preds = %merge
  %platform11 = load i64, ptr %platform, align 8, !dbg !105, !tbaa !5
  %call12 = call i64 @default_flags_full(i64 %platform11), !dbg !105
  store i64 %call12, ptr %flags, align 8, !dbg !105, !tbaa !5
  br label %merge10, !dbg !105

else9:                                            ; preds = %merge
  br label %merge10, !dbg !105

merge10:                                          ; preds = %else9, %then8
  %ifval13 = phi i64 [ %call12, %then8 ], [ 0, %else9 ], !dbg !105
  %eq14 = icmp eq i64 %call, 3, !dbg !105
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !105
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !105
  br i1 %cond16, label %then17, label %else18, !dbg !105

then17:                                           ; preds = %merge10
  %platform20 = load i64, ptr %platform, align 8, !dbg !106, !tbaa !5
  %call21 = call i64 @default_flags_full(i64 %platform20), !dbg !106
  store i64 %call21, ptr %flags, align 8, !dbg !106, !tbaa !5
  br label %merge19, !dbg !106

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !106

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !106
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %level23 = load i64, ptr %level, align 8, !dbg !107, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !107
  store i64 %level23, ptr %field, align 8, !dbg !107
  %flags24 = load i64, ptr %flags, align 8, !dbg !107, !tbaa !5
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !107
  store i64 %flags24, ptr %field25, align 8, !dbg !107
  %platform26 = load i64, ptr %platform, align 8, !dbg !107, !tbaa !5
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !107
  store i64 %platform26, ptr %field27, align 8, !dbg !107
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !107
  store i64 0, ptr %field28, align 8, !dbg !107
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !107
  store i64 0, ptr %field29, align 8, !dbg !107
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !107
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %field30, align 8, !dbg !107
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !107
  store i64 0, ptr %field31, align 8, !dbg !107
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !107
  ret i64 %struct.i64, !dbg !107
}

define i64 @config_for_debug(i64 %0) !dbg !108 {
entry:
  %platform = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %platform, align 8, !dbg !107
  %platform1 = load i64, ptr %platform, align 8, !dbg !109, !tbaa !5
  %call = call i64 @new_hardening_config(i64 3, i64 %platform1), !dbg !109
  ret i64 %call, !dbg !109
}

define i64 @config_for_release(i64 %0) !dbg !110 {
entry:
  %platform = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %platform, align 8, !dbg !109
  %platform1 = load i64, ptr %platform, align 8, !dbg !111, !tbaa !5
  %call = call i64 @new_hardening_config(i64 3, i64 %platform1), !dbg !111
  ret i64 %call, !dbg !111
}

define i64 @config_for_fast(i64 %0) !dbg !112 {
entry:
  %platform = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %platform, align 8, !dbg !111
  %platform1 = load i64, ptr %platform, align 8, !dbg !113, !tbaa !5
  %call = call i64 @new_hardening_config(i64 1, i64 %platform1), !dbg !113
  ret i64 %call, !dbg !113
}

define i64 @config_for_bare_metal() !dbg !114 {
entry:
  %call = call i64 @new_hardening_config(i64 1, i64 5), !dbg !115
  ret i64 %call, !dbg !115
}

define i64 @config_for_hardened(i64 %0) !dbg !116 {
entry:
  %platform = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %platform, align 8, !dbg !115
  %cfg = alloca i64, align 8, !dbg !119
  %platform1 = load i64, ptr %platform, align 8, !dbg !119, !tbaa !5
  %call = call i64 @new_hardening_config(i64 3, i64 %platform1), !dbg !119
  store i64 %call, ptr %cfg, align 8, !dbg !119, !tbaa !5
    #dbg_declare(ptr %cfg, !118, !DIExpression(), !120)
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !121, !tbaa !5
  %s.ptr = inttoptr i64 %cfg2 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !121
  store i64 1, ptr %field, align 8, !dbg !121
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !122, !tbaa !5
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !122
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !122
  store i64 1, ptr %field5, align 8, !dbg !122
  %cfg6 = load i64, ptr %cfg, align 8, !dbg !123, !tbaa !5
  %s.ptr7 = inttoptr i64 %cfg6 to ptr, !dbg !123
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !123
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !123
  %cfg9 = load i64, ptr %cfg, align 8, !dbg !124, !tbaa !5
  ret i64 %cfg9, !dbg !124
}

define i64 @hardening_config_add_flag(i64 %0, i64 %1) !dbg !125 {
entry:
  %config = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %config, align 8, !dbg !124
  %flag = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %flag, align 8, !dbg !124
  %config1 = load i64, ptr %config, align 8, !dbg !124, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !124
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !124
  %flags = load i64, ptr %field, align 8, !dbg !124
  %flag2 = load i64, ptr %flag, align 8, !dbg !124, !tbaa !5
  %call = call i64 @List.push(i64 %flags, i64 %flag2), !dbg !124
  ret i64 %call, !dbg !124
}

define i64 @hardening_config_disable_feature(i64 %0, i64 %1) !dbg !126 {
entry:
  %config = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %config, align 8, !dbg !124
  %feature = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %feature, align 8, !dbg !124
  %feature1 = load i64, ptr %feature, align 8, !dbg !133, !tbaa !5
  %call = call i64 @hardening_feature_id(i64 %feature1), !dbg !133
  %target_id = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %target_id, align 8, !dbg !133
    #dbg_declare(ptr %target_id, !128, !DIExpression(), !134)
  %new_flags = alloca i64, align 8, !dbg !135
  %call2 = call i64 @List.new(), !dbg !135
  store i64 %call2, ptr %new_flags, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %new_flags, !129, !DIExpression(), !136)
  %was_forced = alloca i64, align 8, !dbg !137
  store i64 0, ptr %was_forced, align 8, !dbg !137, !tbaa !5
    #dbg_declare(ptr %was_forced, !130, !DIExpression(), !138)
  %config3 = load i64, ptr %config, align 8, !dbg !139, !tbaa !5
  %s.ptr = inttoptr i64 %config3 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !139
  %flags = load i64, ptr %field, align 8, !dbg !139
  %call4 = call i64 @List.len(i64 %flags), !dbg !139
  %i = alloca i64, align 8, !dbg !139
  store i64 0, ptr %i, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.cond:                                         ; preds = %for.inc, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !139
  %cmp = icmp slt i64 %i5, %call4, !dbg !139
  br i1 %cmp, label %for.body, label %for.end, !dbg !139

for.body:                                         ; preds = %for.cond
  %config6 = load i64, ptr %config, align 8, !dbg !140, !tbaa !5
  %s.ptr7 = inttoptr i64 %config6 to ptr, !dbg !140
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !140
  %flags9 = load i64, ptr %field8, align 8, !dbg !140
  %i10 = load i64, ptr %i, align 8, !dbg !140, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %flags9, i64 %i10), !dbg !140
  %f = alloca i64, align 8, !dbg !140
  store i64 %tget, ptr %f, align 8, !dbg !140
    #dbg_declare(ptr %f, !131, !DIExpression(), !141)
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !140
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !140
  %feature13 = load i64, ptr %field12, align 8, !dbg !140
  %call14 = call i64 @hardening_feature_id(i64 %feature13), !dbg !140
  %eq = icmp eq i64 %call14, %call, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

for.inc:                                          ; preds = %merge44
  %i.cur = load i64, ptr %i, align 8, !dbg !142
  %i.next = add i64 %i.cur, 1, !dbg !142
  store i64 %i.next, ptr %i, align 8, !dbg !142
  br label %for.cond, !dbg !142

for.end:                                          ; preds = %for.cond
  %new_flags48 = load i64, ptr %new_flags, align 8, !dbg !143, !tbaa !5
  %config49 = load i64, ptr %config, align 8, !dbg !143, !tbaa !5
  %s.ptr50 = inttoptr i64 %config49 to ptr, !dbg !143
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !143
  store i64 %new_flags48, ptr %field51, align 8, !dbg !143
  %feature52 = load i64, ptr %feature, align 8, !dbg !144, !tbaa !5
  %call53 = call i64 @hardening_feature_name(i64 %feature52), !dbg !144
  %fname = alloca i64, align 8, !dbg !144
  store i64 %call53, ptr %fname, align 8, !dbg !144
    #dbg_declare(ptr %fname, !132, !DIExpression(), !145)
  %was_forced54 = load i64, ptr %was_forced, align 8, !dbg !144, !tbaa !5
  %cond55 = trunc i64 %was_forced54 to i1, !dbg !144
  br i1 %cond55, label %then56, label %else57, !dbg !144

then:                                             ; preds = %for.body
  %s.ptr15 = inttoptr i64 %tget to ptr, !dbg !140
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !140
  %state = load i64, ptr %field16, align 8, !dbg !140
  %call17 = call i64 @hardening_state_id(i64 %state), !dbg !140
  %eq18 = icmp eq i64 %call17, 2, !dbg !140
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !140
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !140
  br i1 %cond20, label %then21, label %else22, !dbg !140

else:                                             ; preds = %for.body
  br label %merge, !dbg !142

merge:                                            ; preds = %else, %merge23
  %ifval36 = phi i64 [ %ifval, %merge23 ], [ 0, %else ], !dbg !142
  %s.ptr37 = inttoptr i64 %tget to ptr, !dbg !142
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !142
  %feature39 = load i64, ptr %field38, align 8, !dbg !142
  %call40 = call i64 @hardening_feature_id(i64 %feature39), !dbg !142
  %ne = icmp ne i64 %call40, %call, !dbg !142
  %ne.i64 = zext i1 %ne to i64, !dbg !142
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !142
  br i1 %cond41, label %then42, label %else43, !dbg !142

then21:                                           ; preds = %then
  %new_flags24 = load i64, ptr %new_flags, align 8, !dbg !140, !tbaa !5
  %call25 = call i64 @List.push(i64 %new_flags24, i64 %tget), !dbg !140
  store i64 1, ptr %was_forced, align 8, !dbg !142, !tbaa !5
  br label %merge23, !dbg !142

else22:                                           ; preds = %then
  %new_flags26 = load i64, ptr %new_flags, align 8, !dbg !142, !tbaa !5
  %s.ptr27 = inttoptr i64 %tget to ptr, !dbg !142
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !142
  %feature29 = load i64, ptr %field28, align 8, !dbg !142
  %s.ptr30 = inttoptr i64 %tget to ptr, !dbg !142
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !142
  %llvm_flag = load i64, ptr %field31, align 8, !dbg !142
  %s.ptr32 = inttoptr i64 %tget to ptr, !dbg !142
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !142
  %linker_flag = load i64, ptr %field33, align 8, !dbg !142
  %call34 = call i64 @new_hardening_flag(i64 %feature29, i64 1, i64 %llvm_flag, i64 %linker_flag), !dbg !142
  %call35 = call i64 @List.push(i64 %new_flags26, i64 %call34), !dbg !142
  br label %merge23, !dbg !142

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ 1, %then21 ], [ %call35, %else22 ], !dbg !142
  br label %merge, !dbg !142

then42:                                           ; preds = %merge
  %new_flags45 = load i64, ptr %new_flags, align 8, !dbg !142, !tbaa !5
  %call46 = call i64 @List.push(i64 %new_flags45, i64 %tget), !dbg !142
  br label %merge44, !dbg !142

else43:                                           ; preds = %merge
  br label %merge44, !dbg !142

merge44:                                          ; preds = %else43, %then42
  %ifval47 = phi i64 [ %call46, %then42 ], [ 0, %else43 ], !dbg !142
  br label %for.inc, !dbg !142

then56:                                           ; preds = %for.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %feature59 = load i64, ptr %feature, align 8, !dbg !146, !tbaa !5
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !146
  store i64 %feature59, ptr %field60, align 8, !dbg !146
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %call53), !dbg !146
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !146
  store i64 %concat, ptr %field61, align 8, !dbg !146
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !146
  store i64 0, ptr %field62, align 8, !dbg !146
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !146
  ret i64 %struct.i64, !dbg !146

else57:                                           ; preds = %for.end
  br label %merge58, !dbg !146

merge58:                                          ; preds = %else57
  %config63 = load i64, ptr %config, align 8, !dbg !147, !tbaa !5
  %s.ptr64 = inttoptr i64 %config63 to ptr, !dbg !147
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 6, !dbg !147
  %warning_count = load i64, ptr %field65, align 8, !dbg !147
  %add = add i64 %warning_count, 1, !dbg !147
  %config66 = load i64, ptr %config, align 8, !dbg !147, !tbaa !5
  %s.ptr67 = inttoptr i64 %config66 to ptr, !dbg !147
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 6, !dbg !147
  store i64 %add, ptr %field68, align 8, !dbg !147
  %struct69 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !148
  %feature70 = load i64, ptr %feature, align 8, !dbg !148, !tbaa !5
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct69, i32 0, i32 0, !dbg !148
  store i64 %feature70, ptr %field71, align 8, !dbg !148
  %concat72 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %call53), !dbg !148
  %field73 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct69, i32 0, i32 1, !dbg !148
  store i64 %concat72, ptr %field73, align 8, !dbg !148
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct69, i32 0, i32 2, !dbg !148
  store i64 1, ptr %field74, align 8, !dbg !148
  %struct.i6475 = ptrtoint ptr %struct69 to i64, !dbg !148
  ret i64 %struct.i6475, !dbg !148
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @hardening_config_force_feature(i64 %0, i64 %1) !dbg !149 {
entry:
  %config = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %config, align 8, !dbg !148
  %feature = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %feature, align 8, !dbg !148
  %feature1 = load i64, ptr %feature, align 8, !dbg !154, !tbaa !5
  %call = call i64 @hardening_feature_id(i64 %feature1), !dbg !154
  %target_id = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %target_id, align 8, !dbg !154
    #dbg_declare(ptr %target_id, !151, !DIExpression(), !155)
  %new_flags = alloca i64, align 8, !dbg !156
  %call2 = call i64 @List.new(), !dbg !156
  store i64 %call2, ptr %new_flags, align 8, !dbg !156, !tbaa !5
    #dbg_declare(ptr %new_flags, !152, !DIExpression(), !157)
  %config3 = load i64, ptr %config, align 8, !dbg !158, !tbaa !5
  %s.ptr = inttoptr i64 %config3 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !158
  %flags = load i64, ptr %field, align 8, !dbg !158
  %call4 = call i64 @List.len(i64 %flags), !dbg !158
  %i = alloca i64, align 8, !dbg !158
  store i64 0, ptr %i, align 8, !dbg !158
  br label %for.cond, !dbg !158

for.cond:                                         ; preds = %for.inc, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !158
  %cmp = icmp slt i64 %i5, %call4, !dbg !158
  br i1 %cmp, label %for.body, label %for.end, !dbg !158

for.body:                                         ; preds = %for.cond
  %config6 = load i64, ptr %config, align 8, !dbg !159, !tbaa !5
  %s.ptr7 = inttoptr i64 %config6 to ptr, !dbg !159
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !159
  %flags9 = load i64, ptr %field8, align 8, !dbg !159
  %i10 = load i64, ptr %i, align 8, !dbg !159, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %flags9, i64 %i10), !dbg !159
  %f = alloca i64, align 8, !dbg !159
  store i64 %tget, ptr %f, align 8, !dbg !159
    #dbg_declare(ptr %f, !153, !DIExpression(), !160)
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !159
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !159
  %feature13 = load i64, ptr %field12, align 8, !dbg !159
  %call14 = call i64 @hardening_feature_id(i64 %feature13), !dbg !159
  %eq = icmp eq i64 %call14, %call, !dbg !159
  %eq.i64 = zext i1 %eq to i64, !dbg !159
  %cond = trunc i64 %eq.i64 to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

for.inc:                                          ; preds = %merge32
  %i.cur = load i64, ptr %i, align 8, !dbg !159
  %i.next = add i64 %i.cur, 1, !dbg !159
  store i64 %i.next, ptr %i, align 8, !dbg !159
  br label %for.cond, !dbg !159

for.end:                                          ; preds = %for.cond
  %new_flags36 = load i64, ptr %new_flags, align 8, !dbg !161, !tbaa !5
  %config37 = load i64, ptr %config, align 8, !dbg !161, !tbaa !5
  %s.ptr38 = inttoptr i64 %config37 to ptr, !dbg !161
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !161
  store i64 %new_flags36, ptr %field39, align 8, !dbg !161
  ret i64 %new_flags36, !dbg !161

then:                                             ; preds = %for.body
  %new_flags15 = load i64, ptr %new_flags, align 8, !dbg !159, !tbaa !5
  %s.ptr16 = inttoptr i64 %tget to ptr, !dbg !159
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !159
  %feature18 = load i64, ptr %field17, align 8, !dbg !159
  %s.ptr19 = inttoptr i64 %tget to ptr, !dbg !159
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !159
  %llvm_flag = load i64, ptr %field20, align 8, !dbg !159
  %s.ptr21 = inttoptr i64 %tget to ptr, !dbg !159
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !159
  %linker_flag = load i64, ptr %field22, align 8, !dbg !159
  %call23 = call i64 @new_hardening_flag(i64 %feature18, i64 2, i64 %llvm_flag, i64 %linker_flag), !dbg !159
  %call24 = call i64 @List.push(i64 %new_flags15, i64 %call23), !dbg !159
  br label %merge, !dbg !159

else:                                             ; preds = %for.body
  br label %merge, !dbg !159

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ], !dbg !159
  %s.ptr25 = inttoptr i64 %tget to ptr, !dbg !159
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !159
  %feature27 = load i64, ptr %field26, align 8, !dbg !159
  %call28 = call i64 @hardening_feature_id(i64 %feature27), !dbg !159
  %ne = icmp ne i64 %call28, %call, !dbg !159
  %ne.i64 = zext i1 %ne to i64, !dbg !159
  %cond29 = trunc i64 %ne.i64 to i1, !dbg !159
  br i1 %cond29, label %then30, label %else31, !dbg !159

then30:                                           ; preds = %merge
  %new_flags33 = load i64, ptr %new_flags, align 8, !dbg !159, !tbaa !5
  %call34 = call i64 @List.push(i64 %new_flags33, i64 %tget), !dbg !159
  br label %merge32, !dbg !159

else31:                                           ; preds = %merge
  br label %merge32, !dbg !159

merge32:                                          ; preds = %else31, %then30
  %ifval35 = phi i64 [ %call34, %then30 ], [ 0, %else31 ], !dbg !159
  br label %for.inc, !dbg !159
}

define i64 @hardening_config_has_feature(i64 %0, i64 %1) !dbg !162 {
entry:
  %config = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %config, align 8, !dbg !161
  %feature = alloca i64, align 8, !dbg !161
  store i64 %1, ptr %feature, align 8, !dbg !161
  %feature1 = load i64, ptr %feature, align 8, !dbg !166, !tbaa !5
  %call = call i64 @hardening_feature_id(i64 %feature1), !dbg !166
  %target_id = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %target_id, align 8, !dbg !166
    #dbg_declare(ptr %target_id, !164, !DIExpression(), !167)
  %config2 = load i64, ptr %config, align 8, !dbg !168, !tbaa !5
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !168
  %flags = load i64, ptr %field, align 8, !dbg !168
  %call3 = call i64 @List.len(i64 %flags), !dbg !168
  %i = alloca i64, align 8, !dbg !168
  store i64 0, ptr %i, align 8, !dbg !168
  br label %for.cond, !dbg !168

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !168
  %cmp = icmp slt i64 %i4, %call3, !dbg !168
  br i1 %cmp, label %for.body, label %for.end, !dbg !168

for.body:                                         ; preds = %for.cond
  %config5 = load i64, ptr %config, align 8, !dbg !169, !tbaa !5
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !169
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !169
  %flags8 = load i64, ptr %field7, align 8, !dbg !169
  %i9 = load i64, ptr %i, align 8, !dbg !169, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %flags8, i64 %i9), !dbg !169
  %f = alloca i64, align 8, !dbg !169
  store i64 %tget, ptr %f, align 8, !dbg !169
    #dbg_declare(ptr %f, !165, !DIExpression(), !170)
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !169
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !169
  %feature12 = load i64, ptr %field11, align 8, !dbg !169
  %call13 = call i64 @hardening_feature_id(i64 %feature12), !dbg !169
  %eq = icmp eq i64 %call13, %call, !dbg !169
  %eq.i64 = zext i1 %eq to i64, !dbg !169
  %cond = trunc i64 %eq.i64 to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !171
  %i.next = add i64 %i.cur, 1, !dbg !171
  store i64 %i.next, ptr %i, align 8, !dbg !171
  br label %for.cond, !dbg !171

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !172

then:                                             ; preds = %for.body
  %call14 = call i64 @flag_is_active(i64 %tget), !dbg !169
  %cond15 = trunc i64 %call14 to i1, !dbg !169
  br i1 %cond15, label %then16, label %else17, !dbg !169

else:                                             ; preds = %for.body
  br label %merge, !dbg !171

merge:                                            ; preds = %else, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else ], !dbg !171
  br label %for.inc, !dbg !171

then16:                                           ; preds = %then
  ret i64 1, !dbg !171

else17:                                           ; preds = %then
  br label %merge18, !dbg !171

merge18:                                          ; preds = %else17
  br label %merge, !dbg !171
}

define i64 @hardening_config_count_active(i64 %0) !dbg !173 {
entry:
  %config = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %config, align 8, !dbg !172
  %count = alloca i64, align 8, !dbg !177
  store i64 0, ptr %count, align 8, !dbg !177, !tbaa !5
    #dbg_declare(ptr %count, !175, !DIExpression(), !178)
  %config1 = load i64, ptr %config, align 8, !dbg !179, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !179
  %flags = load i64, ptr %field, align 8, !dbg !179
  %call = call i64 @List.len(i64 %flags), !dbg !179
  %i = alloca i64, align 8, !dbg !179
  store i64 0, ptr %i, align 8, !dbg !179
  br label %for.cond, !dbg !179

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !179
  %cmp = icmp slt i64 %i2, %call, !dbg !179
  br i1 %cmp, label %for.body, label %for.end, !dbg !179

for.body:                                         ; preds = %for.cond
  %config3 = load i64, ptr %config, align 8, !dbg !180, !tbaa !5
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !180
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !180
  %flags6 = load i64, ptr %field5, align 8, !dbg !180
  %i7 = load i64, ptr %i, align 8, !dbg !180, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %flags6, i64 %i7), !dbg !180
  %f = alloca i64, align 8, !dbg !180
  store i64 %tget, ptr %f, align 8, !dbg !180
    #dbg_declare(ptr %f, !176, !DIExpression(), !181)
  %call8 = call i64 @flag_is_active(i64 %tget), !dbg !180
  %cond = trunc i64 %call8 to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !182
  %i.next = add i64 %i.cur, 1, !dbg !182
  store i64 %i.next, ptr %i, align 8, !dbg !182
  br label %for.cond, !dbg !182

for.end:                                          ; preds = %for.cond
  %count10 = load i64, ptr %count, align 8, !dbg !183, !tbaa !5
  ret i64 %count10, !dbg !183

then:                                             ; preds = %for.body
  %count9 = load i64, ptr %count, align 8, !dbg !182, !tbaa !5
  %add = add i64 %count9, 1, !dbg !182
  store i64 %add, ptr %count, align 8, !dbg !182, !tbaa !5
  br label %merge, !dbg !182

else:                                             ; preds = %for.body
  br label %merge, !dbg !182

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !182
  br label %for.inc, !dbg !182
}

define i64 @hardening_config_get_llvm_flags(i64 %0) !dbg !184 {
entry:
  %config = alloca i64, align 8, !dbg !183
  store i64 %0, ptr %config, align 8, !dbg !183
  %result = alloca i64, align 8, !dbg !188
  %call = call i64 @List.new(), !dbg !188
  store i64 %call, ptr %result, align 8, !dbg !188, !tbaa !5
    #dbg_declare(ptr %result, !186, !DIExpression(), !189)
  %config1 = load i64, ptr %config, align 8, !dbg !190, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !190
  %flags = load i64, ptr %field, align 8, !dbg !190
  %call2 = call i64 @List.len(i64 %flags), !dbg !190
  %i = alloca i64, align 8, !dbg !190
  store i64 0, ptr %i, align 8, !dbg !190
  br label %for.cond, !dbg !190

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !190
  %cmp = icmp slt i64 %i3, %call2, !dbg !190
  br i1 %cmp, label %for.body, label %for.end, !dbg !190

for.body:                                         ; preds = %for.cond
  %config4 = load i64, ptr %config, align 8, !dbg !191, !tbaa !5
  %s.ptr5 = inttoptr i64 %config4 to ptr, !dbg !191
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !191
  %flags7 = load i64, ptr %field6, align 8, !dbg !191
  %i8 = load i64, ptr %i, align 8, !dbg !191, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %flags7, i64 %i8), !dbg !191
  %f = alloca i64, align 8, !dbg !191
  store i64 %tget, ptr %f, align 8, !dbg !191
    #dbg_declare(ptr %f, !187, !DIExpression(), !192)
  %call9 = call i64 @flag_is_active(i64 %tget), !dbg !191
  %cond = trunc i64 %call9 to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !191
  %i.next = add i64 %i.cur, 1, !dbg !191
  store i64 %i.next, ptr %i, align 8, !dbg !191
  br label %for.cond, !dbg !191

for.end:                                          ; preds = %for.cond
  %result22 = load i64, ptr %result, align 8, !dbg !193, !tbaa !5
  ret i64 %result22, !dbg !193

then:                                             ; preds = %for.body
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !191
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !191
  %llvm_flag = load i64, ptr %field11, align 8, !dbg !191
  %streq = call i64 @str_eq(i64 %llvm_flag, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !191
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !191
  %strne = zext i1 %strne.cmp to i64, !dbg !191
  %cond12 = trunc i64 %strne to i1, !dbg !191
  br i1 %cond12, label %then13, label %else14, !dbg !191

else:                                             ; preds = %for.body
  br label %merge, !dbg !191

merge:                                            ; preds = %else, %merge15
  %ifval21 = phi i64 [ %ifval, %merge15 ], [ 0, %else ], !dbg !191
  br label %for.inc, !dbg !191

then13:                                           ; preds = %then
  %result16 = load i64, ptr %result, align 8, !dbg !191, !tbaa !5
  %s.ptr17 = inttoptr i64 %tget to ptr, !dbg !191
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !191
  %llvm_flag19 = load i64, ptr %field18, align 8, !dbg !191
  %call20 = call i64 @List.push(i64 %result16, i64 %llvm_flag19), !dbg !191
  br label %merge15, !dbg !191

else14:                                           ; preds = %then
  br label %merge15, !dbg !191

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %call20, %then13 ], [ 0, %else14 ], !dbg !191
  br label %merge, !dbg !191
}

declare i64 @str_eq(i64, i64)

define i64 @hardening_config_get_linker_flags(i64 %0) !dbg !194 {
entry:
  %config = alloca i64, align 8, !dbg !193
  store i64 %0, ptr %config, align 8, !dbg !193
  %result = alloca i64, align 8, !dbg !198
  %call = call i64 @List.new(), !dbg !198
  store i64 %call, ptr %result, align 8, !dbg !198, !tbaa !5
    #dbg_declare(ptr %result, !196, !DIExpression(), !199)
  %config1 = load i64, ptr %config, align 8, !dbg !200, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !200
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !200
  %flags = load i64, ptr %field, align 8, !dbg !200
  %call2 = call i64 @List.len(i64 %flags), !dbg !200
  %i = alloca i64, align 8, !dbg !200
  store i64 0, ptr %i, align 8, !dbg !200
  br label %for.cond, !dbg !200

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !200
  %cmp = icmp slt i64 %i3, %call2, !dbg !200
  br i1 %cmp, label %for.body, label %for.end, !dbg !200

for.body:                                         ; preds = %for.cond
  %config4 = load i64, ptr %config, align 8, !dbg !201, !tbaa !5
  %s.ptr5 = inttoptr i64 %config4 to ptr, !dbg !201
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !201
  %flags7 = load i64, ptr %field6, align 8, !dbg !201
  %i8 = load i64, ptr %i, align 8, !dbg !201, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %flags7, i64 %i8), !dbg !201
  %f = alloca i64, align 8, !dbg !201
  store i64 %tget, ptr %f, align 8, !dbg !201
    #dbg_declare(ptr %f, !197, !DIExpression(), !202)
  %call9 = call i64 @flag_is_active(i64 %tget), !dbg !201
  %cond = trunc i64 %call9 to i1, !dbg !201
  br i1 %cond, label %then, label %else, !dbg !201

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !201
  %i.next = add i64 %i.cur, 1, !dbg !201
  store i64 %i.next, ptr %i, align 8, !dbg !201
  br label %for.cond, !dbg !201

for.end:                                          ; preds = %for.cond
  %result22 = load i64, ptr %result, align 8, !dbg !203, !tbaa !5
  ret i64 %result22, !dbg !203

then:                                             ; preds = %for.body
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !201
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !201
  %linker_flag = load i64, ptr %field11, align 8, !dbg !201
  %streq = call i64 @str_eq(i64 %linker_flag, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !201
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !201
  %strne = zext i1 %strne.cmp to i64, !dbg !201
  %cond12 = trunc i64 %strne to i1, !dbg !201
  br i1 %cond12, label %then13, label %else14, !dbg !201

else:                                             ; preds = %for.body
  br label %merge, !dbg !201

merge:                                            ; preds = %else, %merge15
  %ifval21 = phi i64 [ %ifval, %merge15 ], [ 0, %else ], !dbg !201
  br label %for.inc, !dbg !201

then13:                                           ; preds = %then
  %result16 = load i64, ptr %result, align 8, !dbg !201, !tbaa !5
  %s.ptr17 = inttoptr i64 %tget to ptr, !dbg !201
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !201
  %linker_flag19 = load i64, ptr %field18, align 8, !dbg !201
  %call20 = call i64 @List.push(i64 %result16, i64 %linker_flag19), !dbg !201
  br label %merge15, !dbg !201

else14:                                           ; preds = %then
  br label %merge15, !dbg !201

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %call20, %then13 ], [ 0, %else14 ], !dbg !201
  br label %merge, !dbg !201
}

define i64 @hardening_config_ffi_checks_enabled(i64 %0) !dbg !204 {
entry:
  %config = alloca i64, align 8, !dbg !203
  store i64 %0, ptr %config, align 8, !dbg !203
  %config1 = load i64, ptr %config, align 8, !dbg !203, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !203
  %ffi_check_level = load i64, ptr %field, align 8, !dbg !203
  %streq = call i64 @str_eq(i64 %ffi_check_level, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !203
  %cond = trunc i64 %streq to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  ret i64 0, !dbg !205

else:                                             ; preds = %entry
  br label %merge, !dbg !205

merge:                                            ; preds = %else
  ret i64 1, !dbg !206
}

define i64 @hardening_warning_format(i64 %0) !dbg !207 {
entry:
  %w = alloca i64, align 8, !dbg !206
  store i64 %0, ptr %w, align 8, !dbg !206
  %w1 = load i64, ptr %w, align 8, !dbg !206, !tbaa !5
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !206
  %is_downgrade = load i64, ptr %field, align 8, !dbg !206
  %cond = trunc i64 %is_downgrade to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  %w2 = load i64, ptr %w, align 8, !dbg !208, !tbaa !5
  %s.ptr3 = inttoptr i64 %w2 to ptr, !dbg !208
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !208
  %message = load i64, ptr %field4, align 8, !dbg !208
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %message), !dbg !208
  ret i64 %concat, !dbg !208

else:                                             ; preds = %entry
  br label %merge, !dbg !208

merge:                                            ; preds = %else
  %w5 = load i64, ptr %w, align 8, !dbg !209, !tbaa !5
  %s.ptr6 = inttoptr i64 %w5 to ptr, !dbg !209
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !209
  %message8 = load i64, ptr %field7, align 8, !dbg !209
  %concat9 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %message8), !dbg !209
  ret i64 %concat9, !dbg !209
}

define i64 @hardening_config_format_summary(i64 %0) !dbg !210 {
entry:
  %config = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %config, align 8, !dbg !209
  %config1 = load i64, ptr %config, align 8, !dbg !216, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !216
  %level = load i64, ptr %field, align 8, !dbg !216
  %call = call i64 @hardening_level_name(i64 %level), !dbg !216
  %ln = alloca i64, align 8, !dbg !216
  store i64 %call, ptr %ln, align 8, !dbg !216
    #dbg_declare(ptr %ln, !212, !DIExpression(), !217)
  %config2 = load i64, ptr %config, align 8, !dbg !218, !tbaa !5
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !218
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !218
  %platform = load i64, ptr %field4, align 8, !dbg !218
  %call5 = call i64 @platform_hardening_name(i64 %platform), !dbg !218
  %pn = alloca i64, align 8, !dbg !218
  store i64 %call5, ptr %pn, align 8, !dbg !218
    #dbg_declare(ptr %pn, !213, !DIExpression(), !219)
  %config6 = load i64, ptr %config, align 8, !dbg !220, !tbaa !5
  %call7 = call i64 @hardening_config_count_active(i64 %config6), !dbg !220
  %active = alloca i64, align 8, !dbg !220
  store i64 %call7, ptr %active, align 8, !dbg !220
    #dbg_declare(ptr %active, !214, !DIExpression(), !221)
  %config8 = load i64, ptr %config, align 8, !dbg !222, !tbaa !5
  %s.ptr9 = inttoptr i64 %config8 to ptr, !dbg !222
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !222
  %flags = load i64, ptr %field10, align 8, !dbg !222
  %call11 = call i64 @List.len(i64 %flags), !dbg !222
  %total = alloca i64, align 8, !dbg !222
  store i64 %call11, ptr %total, align 8, !dbg !222
    #dbg_declare(ptr %total, !215, !DIExpression(), !223)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %call), !dbg !224
  %concat12 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !224
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 %call5), !dbg !224
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !224
  %istr = call i64 @__vela_i64_to_string(i64 %call7), !dbg !224
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 %istr), !dbg !224
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !224
  %istr17 = call i64 @__vela_i64_to_string(i64 %call11), !dbg !224
  %concat18 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr17), !dbg !224
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !224
  %config20 = load i64, ptr %config, align 8, !dbg !224, !tbaa !5
  %s.ptr21 = inttoptr i64 %config20 to ptr, !dbg !224
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 6, !dbg !224
  %warning_count = load i64, ptr %field22, align 8, !dbg !224
  %istr23 = call i64 @__vela_i64_to_string(i64 %warning_count), !dbg !224
  %concat24 = call i64 @__vela_string_concat(i64 %concat19, i64 %istr23), !dbg !224
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !224
  ret i64 %concat25, !dbg !224
}

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/hardening.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hardening_feature_id", linkageName: "hardening_feature_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 90, column: 45, scope: !2)
!10 = !DILocation(line: 92, column: 5, scope: !2)
!11 = !DILocation(line: 82, column: 35, scope: !2)
!12 = !DILocation(line: 83, column: 43, scope: !2)
!13 = !DILocation(line: 84, column: 43, scope: !2)
!14 = !DILocation(line: 85, column: 35, scope: !2)
!15 = !DILocation(line: 86, column: 47, scope: !2)
!16 = !DILocation(line: 87, column: 41, scope: !2)
!17 = !DILocation(line: 88, column: 42, scope: !2)
!18 = !DILocation(line: 89, column: 43, scope: !2)
!19 = distinct !DISubprogram(name: "hardening_state_id", linkageName: "hardening_state_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 99, column: 36, scope: !19)
!21 = !DILocation(line: 101, column: 5, scope: !19)
!22 = !DILocation(line: 97, column: 37, scope: !19)
!23 = !DILocation(line: 98, column: 38, scope: !19)
!24 = distinct !DISubprogram(name: "platform_hardening_id", linkageName: "platform_hardening_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 111, column: 44, scope: !24)
!26 = !DILocation(line: 113, column: 5, scope: !24)
!27 = !DILocation(line: 106, column: 39, scope: !24)
!28 = !DILocation(line: 107, column: 40, scope: !24)
!29 = !DILocation(line: 108, column: 37, scope: !24)
!30 = !DILocation(line: 109, column: 38, scope: !24)
!31 = !DILocation(line: 110, column: 36, scope: !24)
!32 = distinct !DISubprogram(name: "hardening_level_id", linkageName: "hardening_level_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 121, column: 34, scope: !32)
!34 = !DILocation(line: 123, column: 5, scope: !32)
!35 = !DILocation(line: 118, column: 34, scope: !32)
!36 = !DILocation(line: 119, column: 37, scope: !32)
!37 = !DILocation(line: 120, column: 38, scope: !32)
!38 = distinct !DISubprogram(name: "hardening_feature_name", linkageName: "hardening_feature_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 138, column: 45, scope: !38)
!40 = !DILocation(line: 140, column: 5, scope: !38)
!41 = !DILocation(line: 130, column: 35, scope: !38)
!42 = !DILocation(line: 131, column: 43, scope: !38)
!43 = !DILocation(line: 132, column: 43, scope: !38)
!44 = !DILocation(line: 133, column: 35, scope: !38)
!45 = !DILocation(line: 134, column: 47, scope: !38)
!46 = !DILocation(line: 135, column: 41, scope: !38)
!47 = !DILocation(line: 136, column: 42, scope: !38)
!48 = !DILocation(line: 137, column: 43, scope: !38)
!49 = distinct !DISubprogram(name: "hardening_level_name", linkageName: "hardening_level_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 148, column: 34, scope: !49)
!51 = !DILocation(line: 150, column: 5, scope: !49)
!52 = !DILocation(line: 145, column: 34, scope: !49)
!53 = !DILocation(line: 146, column: 37, scope: !49)
!54 = !DILocation(line: 147, column: 38, scope: !49)
!55 = distinct !DISubprogram(name: "platform_hardening_name", linkageName: "platform_hardening_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 160, column: 44, scope: !55)
!57 = !DILocation(line: 162, column: 5, scope: !55)
!58 = !DILocation(line: 155, column: 39, scope: !55)
!59 = !DILocation(line: 156, column: 40, scope: !55)
!60 = !DILocation(line: 157, column: 37, scope: !55)
!61 = !DILocation(line: 158, column: 38, scope: !55)
!62 = !DILocation(line: 159, column: 36, scope: !55)
!63 = distinct !DISubprogram(name: "is_hosted", linkageName: "is_hosted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 167, column: 19, scope: !63)
!65 = !DILocation(line: 168, column: 19, scope: !63)
!66 = !DILocation(line: 169, column: 19, scope: !63)
!67 = !DILocation(line: 170, column: 5, scope: !63)
!68 = distinct !DISubprogram(name: "new_hardening_flag", linkageName: "new_hardening_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 177, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "flag_is_active", linkageName: "flag_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72}
!72 = !DILocalVariable(name: "sid", scope: !70, file: !1, line: 186, type: !73)
!73 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!74 = !DILocation(line: 186, column: 5, scope: !70)
!75 = !DILocation(line: 186, scope: !70)
!76 = !DILocation(line: 187, column: 19, scope: !70)
!77 = !DILocation(line: 188, column: 5, scope: !70)
!78 = distinct !DISubprogram(name: "default_flags_full", linkageName: "default_flags_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81}
!80 = !DILocalVariable(name: "flags", scope: !78, file: !1, line: 194, type: !73)
!81 = !DILocalVariable(name: "pid", scope: !78, file: !1, line: 195, type: !73)
!82 = !DILocation(line: 194, column: 5, scope: !78)
!83 = !DILocation(line: 194, scope: !78)
!84 = !DILocation(line: 195, column: 5, scope: !78)
!85 = !DILocation(line: 195, scope: !78)
!86 = !DILocation(line: 241, column: 5, scope: !78)
!87 = distinct !DISubprogram(name: "default_flags_minimal", linkageName: "default_flags_minimal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90}
!89 = !DILocalVariable(name: "flags", scope: !87, file: !1, line: 245, type: !73)
!90 = !DILocalVariable(name: "pid", scope: !87, file: !1, line: 246, type: !73)
!91 = !DILocation(line: 245, column: 5, scope: !87)
!92 = !DILocation(line: 245, scope: !87)
!93 = !DILocation(line: 246, column: 5, scope: !87)
!94 = !DILocation(line: 246, scope: !87)
!95 = !DILocation(line: 257, column: 5, scope: !87)
!96 = distinct !DISubprogram(name: "new_hardening_config", linkageName: "new_hardening_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99}
!98 = !DILocalVariable(name: "lid", scope: !96, file: !1, line: 264, type: !73)
!99 = !DILocalVariable(name: "flags", scope: !96, file: !1, line: 265, type: !73)
!100 = !DILocation(line: 264, column: 5, scope: !96)
!101 = !DILocation(line: 264, scope: !96)
!102 = !DILocation(line: 265, column: 5, scope: !96)
!103 = !DILocation(line: 265, scope: !96)
!104 = !DILocation(line: 266, column: 25, scope: !96)
!105 = !DILocation(line: 268, column: 25, scope: !96)
!106 = !DILocation(line: 269, column: 25, scope: !96)
!107 = !DILocation(line: 270, column: 5, scope: !96)
!108 = distinct !DISubprogram(name: "config_for_debug", linkageName: "config_for_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 282, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "config_for_release", linkageName: "config_for_release", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 286, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "config_for_fast", linkageName: "config_for_fast", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 290, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "config_for_bare_metal", linkageName: "config_for_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 294, column: 5, scope: !114)
!116 = distinct !DISubprogram(name: "config_for_hardened", linkageName: "config_for_hardened", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118}
!118 = !DILocalVariable(name: "cfg", scope: !116, file: !1, line: 298, type: !73)
!119 = !DILocation(line: 298, column: 5, scope: !116)
!120 = !DILocation(line: 298, scope: !116)
!121 = !DILocation(line: 299, column: 24, scope: !116)
!122 = !DILocation(line: 300, column: 29, scope: !116)
!123 = !DILocation(line: 301, column: 25, scope: !116)
!124 = !DILocation(line: 302, column: 5, scope: !116)
!125 = distinct !DISubprogram(name: "hardening_config_add_flag", linkageName: "hardening_config_add_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = distinct !DISubprogram(name: "hardening_config_disable_feature", linkageName: "hardening_config_disable_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131, !132}
!128 = !DILocalVariable(name: "target_id", scope: !126, file: !1, line: 314, type: !73)
!129 = !DILocalVariable(name: "new_flags", scope: !126, file: !1, line: 315, type: !73)
!130 = !DILocalVariable(name: "was_forced", scope: !126, file: !1, line: 316, type: !73)
!131 = !DILocalVariable(name: "f", scope: !126, file: !1, line: 318, type: !73)
!132 = !DILocalVariable(name: "fname", scope: !126, file: !1, line: 333, type: !73)
!133 = !DILocation(line: 314, column: 5, scope: !126)
!134 = !DILocation(line: 314, scope: !126)
!135 = !DILocation(line: 315, column: 5, scope: !126)
!136 = !DILocation(line: 315, scope: !126)
!137 = !DILocation(line: 316, column: 5, scope: !126)
!138 = !DILocation(line: 316, scope: !126)
!139 = !DILocation(line: 317, column: 5, scope: !126)
!140 = !DILocation(line: 318, column: 9, scope: !126)
!141 = !DILocation(line: 318, scope: !126)
!142 = !DILocation(line: 322, column: 28, scope: !126)
!143 = !DILocation(line: 332, column: 18, scope: !126)
!144 = !DILocation(line: 333, column: 5, scope: !126)
!145 = !DILocation(line: 333, scope: !126)
!146 = !DILocation(line: 335, column: 9, scope: !126)
!147 = !DILocation(line: 341, column: 26, scope: !126)
!148 = !DILocation(line: 342, column: 5, scope: !126)
!149 = distinct !DISubprogram(name: "hardening_config_force_feature", linkageName: "hardening_config_force_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151, !152, !153}
!151 = !DILocalVariable(name: "target_id", scope: !149, file: !1, line: 351, type: !73)
!152 = !DILocalVariable(name: "new_flags", scope: !149, file: !1, line: 352, type: !73)
!153 = !DILocalVariable(name: "f", scope: !149, file: !1, line: 354, type: !73)
!154 = !DILocation(line: 351, column: 5, scope: !149)
!155 = !DILocation(line: 351, scope: !149)
!156 = !DILocation(line: 352, column: 5, scope: !149)
!157 = !DILocation(line: 352, scope: !149)
!158 = !DILocation(line: 353, column: 5, scope: !149)
!159 = !DILocation(line: 354, column: 9, scope: !149)
!160 = !DILocation(line: 354, scope: !149)
!161 = !DILocation(line: 363, column: 18, scope: !149)
!162 = distinct !DISubprogram(name: "hardening_config_has_feature", linkageName: "hardening_config_has_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165}
!164 = !DILocalVariable(name: "target_id", scope: !162, file: !1, line: 368, type: !73)
!165 = !DILocalVariable(name: "f", scope: !162, file: !1, line: 370, type: !73)
!166 = !DILocation(line: 368, column: 5, scope: !162)
!167 = !DILocation(line: 368, scope: !162)
!168 = !DILocation(line: 369, column: 5, scope: !162)
!169 = !DILocation(line: 370, column: 9, scope: !162)
!170 = !DILocation(line: 370, scope: !162)
!171 = !DILocation(line: 372, column: 37, scope: !162)
!172 = !DILocation(line: 375, column: 5, scope: !162)
!173 = distinct !DISubprogram(name: "hardening_config_count_active", linkageName: "hardening_config_count_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175, !176}
!175 = !DILocalVariable(name: "count", scope: !173, file: !1, line: 379, type: !73)
!176 = !DILocalVariable(name: "f", scope: !173, file: !1, line: 381, type: !73)
!177 = !DILocation(line: 379, column: 5, scope: !173)
!178 = !DILocation(line: 379, scope: !173)
!179 = !DILocation(line: 380, column: 5, scope: !173)
!180 = !DILocation(line: 381, column: 9, scope: !173)
!181 = !DILocation(line: 381, scope: !173)
!182 = !DILocation(line: 382, column: 39, scope: !173)
!183 = !DILocation(line: 384, column: 5, scope: !173)
!184 = distinct !DISubprogram(name: "hardening_config_get_llvm_flags", linkageName: "hardening_config_get_llvm_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186, !187}
!186 = !DILocalVariable(name: "result", scope: !184, file: !1, line: 390, type: !73)
!187 = !DILocalVariable(name: "f", scope: !184, file: !1, line: 392, type: !73)
!188 = !DILocation(line: 390, column: 5, scope: !184)
!189 = !DILocation(line: 390, scope: !184)
!190 = !DILocation(line: 391, column: 5, scope: !184)
!191 = !DILocation(line: 392, column: 9, scope: !184)
!192 = !DILocation(line: 392, scope: !184)
!193 = !DILocation(line: 397, column: 5, scope: !184)
!194 = distinct !DISubprogram(name: "hardening_config_get_linker_flags", linkageName: "hardening_config_get_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196, !197}
!196 = !DILocalVariable(name: "result", scope: !194, file: !1, line: 401, type: !73)
!197 = !DILocalVariable(name: "f", scope: !194, file: !1, line: 403, type: !73)
!198 = !DILocation(line: 401, column: 5, scope: !194)
!199 = !DILocation(line: 401, scope: !194)
!200 = !DILocation(line: 402, column: 5, scope: !194)
!201 = !DILocation(line: 403, column: 9, scope: !194)
!202 = !DILocation(line: 403, scope: !194)
!203 = !DILocation(line: 408, column: 5, scope: !194)
!204 = distinct !DISubprogram(name: "hardening_config_ffi_checks_enabled", linkageName: "hardening_config_ffi_checks_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!205 = !DILocation(line: 412, column: 43, scope: !204)
!206 = !DILocation(line: 413, column: 5, scope: !204)
!207 = distinct !DISubprogram(name: "hardening_warning_format", linkageName: "hardening_warning_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!208 = !DILocation(line: 420, column: 9, scope: !207)
!209 = !DILocation(line: 422, column: 5, scope: !207)
!210 = distinct !DISubprogram(name: "hardening_config_format_summary", linkageName: "hardening_config_format_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212, !213, !214, !215}
!212 = !DILocalVariable(name: "ln", scope: !210, file: !1, line: 426, type: !73)
!213 = !DILocalVariable(name: "pn", scope: !210, file: !1, line: 427, type: !73)
!214 = !DILocalVariable(name: "active", scope: !210, file: !1, line: 428, type: !73)
!215 = !DILocalVariable(name: "total", scope: !210, file: !1, line: 429, type: !73)
!216 = !DILocation(line: 426, column: 5, scope: !210)
!217 = !DILocation(line: 426, scope: !210)
!218 = !DILocation(line: 427, column: 5, scope: !210)
!219 = !DILocation(line: 427, scope: !210)
!220 = !DILocation(line: 428, column: 5, scope: !210)
!221 = !DILocation(line: 428, scope: !210)
!222 = !DILocation(line: 429, column: 5, scope: !210)
!223 = !DILocation(line: 429, scope: !210)
!224 = !DILocation(line: 430, column: 5, scope: !210)
