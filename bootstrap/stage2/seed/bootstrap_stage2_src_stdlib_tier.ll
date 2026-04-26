; ModuleID = 'bootstrap/stage2/src/stdlib/tier.vl'
source_filename = "bootstrap/stage2/src/stdlib/tier.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"os\00" }>
@.vstr.2 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"services\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"filesystem\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"network\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"threads\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"atomics\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"signals\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"process\00" }>
@.vstr.11 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"memory_map\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasi_preview\00" }>
@.vstr.13 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"environment\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fetch\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.16 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unknown module\00" }>
@.vstr.17 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"FFI requires explicit opt-in\00" }>
@.vstr.18 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"tier exceeds target maximum\00" }>
@.vstr.19 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"missing required capabilities\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"allowed\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"error: module '\00" }>
@.vstr.24 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"' is not available on target '\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.26 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unknown module\00" }>
@.vstr.27 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c": module not found in stdlib registry\00" }>
@.vstr.28 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"tier exceeds target maximum\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c": tier \00" }>
@.vstr.30 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c" exceeds target maximum\00" }>
@.vstr.31 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"FFI requires explicit opt-in\00" }>
@.vstr.32 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c": FFI must be enabled in vela.toml\00" }>
@.vstr.33 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"missing required capabilities\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c": missing \00" }>
@.vstr.35 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"result.missing_caps.len()}\00" }>
@.vstr.36 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c" required capability(s)\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>

declare void @println(ptr)

define i64 @StdlibTier.TierCore() {
entry:
  ret i64 0
}

define i64 @StdlibTier.TierOS() {
entry:
  ret i64 1
}

define i64 @StdlibTier.TierServices() {
entry:
  ret i64 2
}

define i64 @StdlibTier.TierFFI() {
entry:
  ret i64 3
}

define i64 @TargetCapability.CapFilesystem() {
entry:
  ret i64 0
}

define i64 @TargetCapability.CapNetwork() {
entry:
  ret i64 1
}

define i64 @TargetCapability.CapThreads() {
entry:
  ret i64 2
}

define i64 @TargetCapability.CapAtomics() {
entry:
  ret i64 3
}

define i64 @TargetCapability.CapSignals() {
entry:
  ret i64 4
}

define i64 @TargetCapability.CapProcess() {
entry:
  ret i64 5
}

define i64 @TargetCapability.CapMemoryMap() {
entry:
  ret i64 6
}

define i64 @TargetCapability.CapWasiPreview() {
entry:
  ret i64 7
}

define i64 @TargetCapability.CapEnvironment() {
entry:
  ret i64 8
}

define i64 @TargetCapability.CapFetch() {
entry:
  ret i64 9
}

define i64 @ModuleTierEntry.__field_get_module_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %module_path = load i64, ptr %f.ptr, align 8
  ret i64 %module_path
}

define i64 @ModuleTierEntry.__field_set_module_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleTierEntry.__field_get_tier(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %tier = load i64, ptr %f.ptr, align 8
  ret i64 %tier
}

define i64 @ModuleTierEntry.__field_set_tier(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleTierEntry.__field_get_required_caps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %required_caps = load i64, ptr %f.ptr, align 8
  ret i64 %required_caps
}

define i64 @ModuleTierEntry.__field_set_required_caps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleTierEntry.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @ModuleTierEntry.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TargetProfile.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_available_caps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %available_caps = load i64, ptr %f.ptr, align 8
  ret i64 %available_caps
}

define i64 @TargetProfile.__field_set_available_caps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_max_tier(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %max_tier = load i64, ptr %f.ptr, align 8
  ret i64 %max_tier
}

define i64 @TargetProfile.__field_set_max_tier(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_is_os(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_os = load i64, ptr %f.ptr, align 8
  ret i64 %is_os
}

define i64 @TargetProfile.__field_set_is_os(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_is_threaded(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_threaded = load i64, ptr %f.ptr, align 8
  ret i64 %is_threaded
}

define i64 @TargetProfile.__field_set_is_threaded(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_is_filesystem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %is_filesystem = load i64, ptr %f.ptr, align 8
  ret i64 %is_filesystem
}

define i64 @TargetProfile.__field_set_is_filesystem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_ffi_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %ffi_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_enabled
}

define i64 @TargetProfile.__field_set_ffi_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_is_allowed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_allowed = load i64, ptr %f.ptr, align 8
  ret i64 %is_allowed
}

define i64 @TierCheckResult.__field_set_is_allowed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @TierCheckResult.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_tier(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %tier = load i64, ptr %f.ptr, align 8
  ret i64 %tier
}

define i64 @TierCheckResult.__field_set_tier(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_missing_caps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %missing_caps = load i64, ptr %f.ptr, align 8
  ret i64 %missing_caps
}

define i64 @TierCheckResult.__field_set_missing_caps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i32 @tier_id(i64 %0) !dbg !2 {
entry:
  %t = alloca i64, align 8
  store i64 %0, ptr %t, align 8
  %t1 = load i64, ptr %t, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %t1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i32 0, !dbg !6

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i32 3, !dbg !5
}

define ptr @tier_name(i64 %0) !dbg !10 {
entry:
  %t = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %t, align 8, !dbg !6
  %t1 = load i64, ptr %t, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %t1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !12

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !13

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !14
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !14

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !15
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !15

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define i32 @cap_id(i64 %0) !dbg !16 {
entry:
  %c = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %c, align 8, !dbg !12
  %c1 = load i64, ptr %c, align 8, !dbg !12
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %tag = and i64 %c1, 255, !dbg !12
  %match.cmp = icmp eq i64 %tag, 0, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

match.end:                                        ; preds = %match.next25
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i32 0, !dbg !18

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !19

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !19
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !19

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !20

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !20
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !20

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !21

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !21
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !21

match.arm8:                                       ; preds = %match.next7
  ret i32 3, !dbg !22

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !22
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !22

match.arm11:                                      ; preds = %match.next10
  ret i32 4, !dbg !23

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !23
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !23

match.arm14:                                      ; preds = %match.next13
  ret i32 5, !dbg !24

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !24
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !24

match.arm17:                                      ; preds = %match.next16
  ret i32 6, !dbg !25

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !25
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !25

match.arm20:                                      ; preds = %match.next19
  ret i32 7, !dbg !26

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !26
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !26

match.arm23:                                      ; preds = %match.next22
  ret i32 8, !dbg !27

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !27
  br i1 %match.cmp27, label %match.arm26, label %match.end, !dbg !27

match.arm26:                                      ; preds = %match.next25
  ret i32 9, !dbg !17
}

define ptr @cap_name(i64 %0) !dbg !28 {
entry:
  %c = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %c, align 8, !dbg !18
  %c1 = load i64, ptr %c, align 8, !dbg !18
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %tag = and i64 %c1, 255, !dbg !18
  %match.cmp = icmp eq i64 %tag, 0, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; preds = %match.next25
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !30

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !31

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !31

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !32

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !32

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !33

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !33
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !33

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !34
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !34

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !35

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !35
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !35

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !36

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !36
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !36

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !37

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !37
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !37

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !38

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !38
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !38

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !39
  br i1 %match.cmp27, label %match.arm26, label %match.end, !dbg !39

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !29
}

define ptr @new_module_entry(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !40 {
entry:
  %path = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %path, align 8, !dbg !30
  %tier = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %tier, align 8, !dbg !30
  %caps = alloca i64, align 8, !dbg !30
  store ptr %2, ptr %caps, align 8, !dbg !30
  %desc = alloca ptr, align 8, !dbg !30
  store ptr %3, ptr %desc, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %path1 = load ptr, ptr %path, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %v.i64, ptr %field, align 8, !dbg !41
  %tier2 = load i64, ptr %tier, align 8, !dbg !41
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %tier2, ptr %field3, align 8, !dbg !41
  %caps4 = load i64, ptr %caps, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %caps4, ptr %field5, align 8, !dbg !41
  %desc6 = load ptr, ptr %desc, align 8, !dbg !41
  %v.i647 = ptrtoint ptr %desc6 to i64, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %v.i647, ptr %field8, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

declare noalias ptr @malloc(i32)

define ptr @new_target_profile(ptr %0) !dbg !42 {
entry:
  %name = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %name, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %name1 = load ptr, ptr %name, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %v.i64, ptr %field, align 8, !dbg !43
  %call = call i64 @List.new(), !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %call, ptr %field2, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 0, ptr %field3, align 8, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 0, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 0, ptr %field5, align 8, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 0, ptr %field6, align 8, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !43
  store i64 0, ptr %field7, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

declare i64 @List.new()

define i32 @find_module_entry(ptr %0, ptr %1) !dbg !44 {
entry:
  %module_path = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %module_path, align 8, !dbg !43
  %entries = alloca ptr, align 8, !dbg !43
  store ptr %1, ptr %entries, align 8, !dbg !43
  %entries1 = load i64, ptr %entries, align 8, !dbg !48
  %call = call i64 @List.len(i64 %entries1), !dbg !48
  %i = alloca i64, align 8, !dbg !48
  store i64 0, ptr %i, align 8, !dbg !48
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !48
  %cmp = icmp slt i64 %i2, %call, !dbg !48
  br i1 %cmp, label %for.body, label %for.end, !dbg !48

for.body:                                         ; preds = %for.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !49
  %i4 = load i64, ptr %i, align 8, !dbg !49
  %idx = call i64 @List.__index(i64 %entries3, i64 %i4), !dbg !49
  %entry5 = alloca i64, align 8, !dbg !49
  store i64 %idx, ptr %entry5, align 8, !dbg !49
    #dbg_declare(ptr %entry5, !46, !DIExpression(), !50)
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %module_path6 = load i64, ptr %field, align 8, !dbg !49
  %module_path7 = load ptr, ptr %module_path, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %module_path7 to i64, !dbg !49
  %streq = call i64 @str_eq(i64 %module_path6, i64 %v.i64), !dbg !49
  %cond = trunc i64 %streq to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !51
  %i.next = add i64 %i.cur, 1, !dbg !51
  store i64 %i.next, ptr %i, align 8, !dbg !51
  br label %for.cond, !dbg !51

for.end:                                          ; preds = %for.cond
  ret i32 -1, !dbg !52

then:                                             ; preds = %for.body
  %i8 = load i64, ptr %i, align 8, !dbg !51
  %r.i32 = trunc i64 %i8 to i32, !dbg !51
  ret i32 %r.i32, !dbg !51

else:                                             ; preds = %for.body
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  br label %for.inc, !dbg !51
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define i1 @target_has_cap(ptr %0, i32 %1) !dbg !53 {
entry:
  %profile = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %profile, align 8, !dbg !52
  %cap = alloca i64, align 8, !dbg !52
  %p.nat = sext i32 %1 to i64, !dbg !52
  store i64 %p.nat, ptr %cap, align 8, !dbg !52
  %profile1 = load ptr, ptr %profile, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !54
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !54
  %available_caps = load i64, ptr %field, align 8, !dbg !54
  %call = call i64 @List.len(i64 %available_caps), !dbg !54
  %i = alloca i64, align 8, !dbg !54
  store i64 0, ptr %i, align 8, !dbg !54
  br label %for.cond, !dbg !54

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !54
  %cmp = icmp slt i64 %i2, %call, !dbg !54
  br i1 %cmp, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %for.cond
  %profile3 = load ptr, ptr %profile, align 8, !dbg !54
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !54
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !54
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !54
  %available_caps7 = load i64, ptr %field6, align 8, !dbg !54
  %i8 = load i64, ptr %i, align 8, !dbg !54
  %idx = call i64 @List.__index(i64 %available_caps7, i64 %i8), !dbg !54
  %cap9 = load i64, ptr %cap, align 8, !dbg !54
  %eq = icmp eq i64 %idx, %cap9, !dbg !54
  %eq.i64 = zext i1 %eq to i64, !dbg !54
  %cond = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !55
  %i.next = add i64 %i.cur, 1, !dbg !55
  store i64 %i.next, ptr %i, align 8, !dbg !55
  br label %for.cond, !dbg !55

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !56

then:                                             ; preds = %for.body
  ret i1 true, !dbg !55

else:                                             ; preds = %for.body
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  br label %for.inc, !dbg !55
}

define ptr @check_module_access(ptr %0, ptr %1, ptr %2) !dbg !57 {
entry:
  %module_path = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %module_path, align 8, !dbg !56
  %target = alloca ptr, align 8, !dbg !56
  store ptr %1, ptr %target, align 8, !dbg !56
  %entries = alloca ptr, align 8, !dbg !56
  store ptr %2, ptr %entries, align 8, !dbg !56
  %module_path1 = load ptr, ptr %module_path, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %module_path1 to i64, !dbg !64
  %entries2 = load i64, ptr %entries, align 8, !dbg !64
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %a.ptr3 = inttoptr i64 %entries2 to ptr, !dbg !64
  %call = call i32 @find_module_entry(ptr %a.ptr, ptr %a.ptr3), !dbg !64
  %p.nat = sext i32 %call to i64, !dbg !64
  %idx = alloca i64, align 8, !dbg !64
  store i64 %p.nat, ptr %idx, align 8, !dbg !64
    #dbg_declare(ptr %idx, !59, !DIExpression(), !65)
  %lt = icmp slt i64 %p.nat, 0, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 0, ptr %field, align 8, !dbg !66
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 -1, ptr %field5, align 8, !dbg !66
  %call6 = call i64 @List.new(), !dbg !66
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 %call6, ptr %field7, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %entries8 = load i64, ptr %entries, align 8, !dbg !67
  %idx9 = call i64 @List.__index(i64 %entries8, i64 %p.nat), !dbg !67
  %entry10 = alloca i64, align 8, !dbg !67
  store i64 %idx9, ptr %entry10, align 8, !dbg !67
    #dbg_declare(ptr %entry10, !60, !DIExpression(), !68)
  %s.ptr = inttoptr i64 %idx9 to ptr, !dbg !69
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  %tier = load i64, ptr %field11, align 8, !dbg !69
  %a.ptr12 = inttoptr i64 %tier to ptr, !dbg !69
  %call13 = call i32 @tier_id(ptr %a.ptr12), !dbg !69
  %p.nat14 = sext i32 %call13 to i64, !dbg !69
  %entry_tier = alloca i64, align 8, !dbg !69
  store i64 %p.nat14, ptr %entry_tier, align 8, !dbg !69
    #dbg_declare(ptr %entry_tier, !61, !DIExpression(), !70)
  %eq = icmp eq i64 %p.nat14, 3, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond15, label %then16, label %else17, !dbg !69

then16:                                           ; preds = %merge
  %target19 = load ptr, ptr %target, align 8, !dbg !69
  %v.i6420 = ptrtoint ptr %target19 to i64, !dbg !69
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !69
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 6, !dbg !69
  %ffi_enabled = load i64, ptr %field22, align 8, !dbg !69
  %not.cmp = icmp eq i64 %ffi_enabled, 0, !dbg !69
  %not = zext i1 %not.cmp to i64, !dbg !69
  %cond23 = trunc i64 %not to i1, !dbg !69
  br i1 %cond23, label %then24, label %else25, !dbg !69

else17:                                           ; preds = %merge
  br label %merge18, !dbg !71

merge18:                                          ; preds = %else17, %merge26
  %ifval = phi i64 [ 0, %merge26 ], [ 0, %else17 ], !dbg !71
  %lt35 = icmp slt i64 %p.nat14, 3, !dbg !71
  %lt.i6436 = zext i1 %lt35 to i64, !dbg !71
  %cond37 = trunc i64 %lt.i6436 to i1, !dbg !71
  br i1 %cond37, label %then38, label %else39, !dbg !71

then24:                                           ; preds = %then16
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !71
  store i64 0, ptr %field28, align 8, !dbg !71
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !71
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field29, align 8, !dbg !71
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !71
  store i64 %p.nat14, ptr %field30, align 8, !dbg !71
  %call31 = call i64 @List.new(), !dbg !71
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !71
  store i64 %call31, ptr %field32, align 8, !dbg !71
  %struct.i6433 = ptrtoint ptr %struct27 to i64, !dbg !71
  %ret.ptr34 = inttoptr i64 %struct.i6433 to ptr, !dbg !71
  ret ptr %ret.ptr34, !dbg !71

else25:                                           ; preds = %then16
  br label %merge26, !dbg !71

merge26:                                          ; preds = %else25
  br label %merge18, !dbg !71

then38:                                           ; preds = %merge18
  %target41 = load ptr, ptr %target, align 8, !dbg !71
  %v.i6442 = ptrtoint ptr %target41 to i64, !dbg !71
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !71
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !71
  %max_tier = load i64, ptr %field44, align 8, !dbg !71
  %gt = icmp sgt i64 %p.nat14, %max_tier, !dbg !71
  %gt.i64 = zext i1 %gt to i64, !dbg !71
  %cond45 = trunc i64 %gt.i64 to i1, !dbg !71
  br i1 %cond45, label %then46, label %else47, !dbg !71

else39:                                           ; preds = %merge18
  br label %merge40, !dbg !72

merge40:                                          ; preds = %else39, %merge48
  %ifval57 = phi i64 [ 0, %merge48 ], [ 0, %else39 ], !dbg !72
  %missing = alloca i64, align 8, !dbg !73
  %call58 = call i64 @List.new(), !dbg !73
  store i64 %call58, ptr %missing, align 8, !dbg !73
    #dbg_declare(ptr %missing, !62, !DIExpression(), !74)
  %s.ptr59 = inttoptr i64 %idx9 to ptr, !dbg !75
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !75
  %required_caps = load i64, ptr %field60, align 8, !dbg !75
  %call61 = call i64 @List.len(i64 %required_caps), !dbg !75
  %i = alloca i64, align 8, !dbg !75
  store i64 0, ptr %i, align 8, !dbg !75
  br label %for.cond, !dbg !75

then46:                                           ; preds = %then38
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !72
  store i64 0, ptr %field50, align 8, !dbg !72
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !72
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field51, align 8, !dbg !72
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !72
  store i64 %p.nat14, ptr %field52, align 8, !dbg !72
  %call53 = call i64 @List.new(), !dbg !72
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 3, !dbg !72
  store i64 %call53, ptr %field54, align 8, !dbg !72
  %struct.i6455 = ptrtoint ptr %struct49 to i64, !dbg !72
  %ret.ptr56 = inttoptr i64 %struct.i6455 to ptr, !dbg !72
  ret ptr %ret.ptr56, !dbg !72

else47:                                           ; preds = %then38
  br label %merge48, !dbg !72

merge48:                                          ; preds = %else47
  br label %merge40, !dbg !72

for.cond:                                         ; preds = %for.inc, %merge40
  %i62 = load i64, ptr %i, align 8, !dbg !75
  %cmp = icmp slt i64 %i62, %call61, !dbg !75
  br i1 %cmp, label %for.body, label %for.end, !dbg !75

for.body:                                         ; preds = %for.cond
  %s.ptr63 = inttoptr i64 %idx9 to ptr, !dbg !76
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !76
  %required_caps65 = load i64, ptr %field64, align 8, !dbg !76
  %i66 = load i64, ptr %i, align 8, !dbg !76
  %idx67 = call i64 @List.__index(i64 %required_caps65, i64 %i66), !dbg !76
  %cap = alloca i64, align 8, !dbg !76
  store i64 %idx67, ptr %cap, align 8, !dbg !76
    #dbg_declare(ptr %cap, !63, !DIExpression(), !77)
  %target68 = load ptr, ptr %target, align 8, !dbg !76
  %v.i6469 = ptrtoint ptr %target68 to i64, !dbg !76
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !76
  %a.i32 = trunc i64 %idx67 to i32, !dbg !76
  %call71 = call i1 @target_has_cap(ptr %a.ptr70, i32 %a.i32), !dbg !76
  %p.nat72 = zext i1 %call71 to i64, !dbg !76
  %not.cmp73 = icmp eq i64 %p.nat72, 0, !dbg !76
  %not74 = zext i1 %not.cmp73 to i64, !dbg !76
  %cond75 = trunc i64 %not74 to i1, !dbg !76
  br i1 %cond75, label %then76, label %else77, !dbg !76

for.inc:                                          ; preds = %merge78
  %i.cur = load i64, ptr %i, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %i, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.end:                                          ; preds = %for.cond
  %missing82 = load i64, ptr %missing, align 8, !dbg !76
  %call83 = call i64 @List.len(i64 %missing82), !dbg !76
  %gt84 = icmp sgt i64 %call83, 0, !dbg !76
  %gt.i6485 = zext i1 %gt84 to i64, !dbg !76
  %cond86 = trunc i64 %gt.i6485 to i1, !dbg !76
  br i1 %cond86, label %then87, label %else88, !dbg !76

then76:                                           ; preds = %for.body
  %missing79 = load i64, ptr %missing, align 8, !dbg !76
  %call80 = call i64 @List.push(i64 %missing79, i64 %idx67), !dbg !76
  br label %merge78, !dbg !76

else77:                                           ; preds = %for.body
  br label %merge78, !dbg !76

merge78:                                          ; preds = %else77, %then76
  %ifval81 = phi i64 [ %call80, %then76 ], [ 0, %else77 ], !dbg !76
  br label %for.inc, !dbg !76

then87:                                           ; preds = %for.end
  %struct90 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !78
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 0, !dbg !78
  store i64 0, ptr %field91, align 8, !dbg !78
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 1, !dbg !78
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field92, align 8, !dbg !78
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 2, !dbg !78
  store i64 %p.nat14, ptr %field93, align 8, !dbg !78
  %missing94 = load i64, ptr %missing, align 8, !dbg !78
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 3, !dbg !78
  store i64 %missing94, ptr %field95, align 8, !dbg !78
  %struct.i6496 = ptrtoint ptr %struct90 to i64, !dbg !78
  %ret.ptr97 = inttoptr i64 %struct.i6496 to ptr, !dbg !78
  ret ptr %ret.ptr97, !dbg !78

else88:                                           ; preds = %for.end
  br label %merge89, !dbg !78

merge89:                                          ; preds = %else88
  %struct98 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 0, !dbg !79
  store i64 1, ptr %field99, align 8, !dbg !79
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 1, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field100, align 8, !dbg !79
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 2, !dbg !79
  store i64 %p.nat14, ptr %field101, align 8, !dbg !79
  %call102 = call i64 @List.new(), !dbg !79
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 3, !dbg !79
  store i64 %call102, ptr %field103, align 8, !dbg !79
  %struct.i64104 = ptrtoint ptr %struct98 to i64, !dbg !79
  %ret.ptr105 = inttoptr i64 %struct.i64104 to ptr, !dbg !79
  ret ptr %ret.ptr105, !dbg !79
}

declare i64 @List.push(i64, i64)

define ptr @list_available_modules(ptr %0, ptr %1) !dbg !80 {
entry:
  %target = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %target, align 8, !dbg !79
  %entries = alloca ptr, align 8, !dbg !79
  store ptr %1, ptr %entries, align 8, !dbg !79
  %result = alloca i64, align 8, !dbg !85
  %call = call i64 @List.new(), !dbg !85
  store i64 %call, ptr %result, align 8, !dbg !85
    #dbg_declare(ptr %result, !82, !DIExpression(), !86)
  %entries1 = load i64, ptr %entries, align 8, !dbg !87
  %call2 = call i64 @List.len(i64 %entries1), !dbg !87
  %i = alloca i64, align 8, !dbg !87
  store i64 0, ptr %i, align 8, !dbg !87
  br label %for.cond, !dbg !87

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !87
  %cmp = icmp slt i64 %i3, %call2, !dbg !87
  br i1 %cmp, label %for.body, label %for.end, !dbg !87

for.body:                                         ; preds = %for.cond
  %entries4 = load i64, ptr %entries, align 8, !dbg !88
  %i5 = load i64, ptr %i, align 8, !dbg !88
  %idx = call i64 @List.__index(i64 %entries4, i64 %i5), !dbg !88
  %entry6 = alloca i64, align 8, !dbg !88
  store i64 %idx, ptr %entry6, align 8, !dbg !88
    #dbg_declare(ptr %entry6, !83, !DIExpression(), !89)
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %module_path = load i64, ptr %field, align 8, !dbg !90
  %target7 = load ptr, ptr %target, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %target7 to i64, !dbg !90
  %entries8 = load i64, ptr %entries, align 8, !dbg !90
  %a.ptr = inttoptr i64 %module_path to ptr, !dbg !90
  %a.ptr9 = inttoptr i64 %v.i64 to ptr, !dbg !90
  %a.ptr10 = inttoptr i64 %entries8 to ptr, !dbg !90
  %call11 = call ptr @check_module_access(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !90
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !90
  %chk = alloca i64, align 8, !dbg !90
  store i64 %r.nat, ptr %chk, align 8, !dbg !90
    #dbg_declare(ptr %chk, !84, !DIExpression(), !91)
  %s.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !90
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !90
  %is_allowed = load i64, ptr %field13, align 8, !dbg !90
  %cond = trunc i64 %is_allowed to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !90
  %i.next = add i64 %i.cur, 1, !dbg !90
  store i64 %i.next, ptr %i, align 8, !dbg !90
  br label %for.cond, !dbg !90

for.end:                                          ; preds = %for.cond
  %result19 = load i64, ptr %result, align 8, !dbg !92
  %ret.ptr = inttoptr i64 %result19 to ptr, !dbg !92
  ret ptr %ret.ptr, !dbg !92

then:                                             ; preds = %for.body
  %result14 = load i64, ptr %result, align 8, !dbg !90
  %s.ptr15 = inttoptr i64 %idx to ptr, !dbg !90
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !90
  %module_path17 = load i64, ptr %field16, align 8, !dbg !90
  %call18 = call i64 @List.push(i64 %result14, i64 %module_path17), !dbg !90
  br label %merge, !dbg !90

else:                                             ; preds = %for.body
  br label %merge, !dbg !90

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call18, %then ], [ 0, %else ], !dbg !90
  br label %for.inc, !dbg !90
}

define ptr @list_unavailable_modules(ptr %0, ptr %1) !dbg !93 {
entry:
  %target = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %target, align 8, !dbg !92
  %entries = alloca ptr, align 8, !dbg !92
  store ptr %1, ptr %entries, align 8, !dbg !92
  %result = alloca i64, align 8, !dbg !98
  %call = call i64 @List.new(), !dbg !98
  store i64 %call, ptr %result, align 8, !dbg !98
    #dbg_declare(ptr %result, !95, !DIExpression(), !99)
  %entries1 = load i64, ptr %entries, align 8, !dbg !100
  %call2 = call i64 @List.len(i64 %entries1), !dbg !100
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !100
  %cmp = icmp slt i64 %i3, %call2, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !100

for.body:                                         ; preds = %for.cond
  %entries4 = load i64, ptr %entries, align 8, !dbg !101
  %i5 = load i64, ptr %i, align 8, !dbg !101
  %idx = call i64 @List.__index(i64 %entries4, i64 %i5), !dbg !101
  %entry6 = alloca i64, align 8, !dbg !101
  store i64 %idx, ptr %entry6, align 8, !dbg !101
    #dbg_declare(ptr %entry6, !96, !DIExpression(), !102)
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %module_path = load i64, ptr %field, align 8, !dbg !103
  %target7 = load ptr, ptr %target, align 8, !dbg !103
  %v.i64 = ptrtoint ptr %target7 to i64, !dbg !103
  %entries8 = load i64, ptr %entries, align 8, !dbg !103
  %a.ptr = inttoptr i64 %module_path to ptr, !dbg !103
  %a.ptr9 = inttoptr i64 %v.i64 to ptr, !dbg !103
  %a.ptr10 = inttoptr i64 %entries8 to ptr, !dbg !103
  %call11 = call ptr @check_module_access(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !103
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !103
  %chk = alloca i64, align 8, !dbg !103
  store i64 %r.nat, ptr %chk, align 8, !dbg !103
    #dbg_declare(ptr %chk, !97, !DIExpression(), !104)
  %s.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !103
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !103
  %is_allowed = load i64, ptr %field13, align 8, !dbg !103
  %not.cmp = icmp eq i64 %is_allowed, 0, !dbg !103
  %not = zext i1 %not.cmp to i64, !dbg !103
  %cond = trunc i64 %not to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.end:                                          ; preds = %for.cond
  %result22 = load i64, ptr %result, align 8, !dbg !105
  %ret.ptr = inttoptr i64 %result22 to ptr, !dbg !105
  ret ptr %ret.ptr, !dbg !105

then:                                             ; preds = %for.body
  %result14 = load i64, ptr %result, align 8, !dbg !103
  %field15 = call i64 @ModuleTierEntry.__field_get_module_path(i64 %idx), !dbg !103
  %istr = call ptr @__vela_i64_to_string(i64 %field15), !dbg !103
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !103
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !103
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !103
  %field16 = call i64 @TierCheckResult.__field_get_reason(i64 %r.nat), !dbg !103
  %istr17 = call ptr @__vela_i64_to_string(i64 %field16), !dbg !103
  %istr.i6418 = ptrtoint ptr %istr17 to i64, !dbg !103
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i6418), !dbg !103
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !103
  %call21 = call i64 @List.push(i64 %result14, i64 %concat.i6420), !dbg !103
  br label %merge, !dbg !103

else:                                             ; preds = %for.body
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call21, %then ], [ 0, %else ], !dbg !103
  br label %for.inc, !dbg !103
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @format_tier_error(ptr %0, ptr %1, ptr %2) !dbg !106 {
entry:
  %result = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %result, align 8, !dbg !105
  %module_path = alloca ptr, align 8, !dbg !105
  store ptr %1, ptr %module_path, align 8, !dbg !105
  %target_name = alloca ptr, align 8, !dbg !105
  store ptr %2, ptr %target_name, align 8, !dbg !105
  %result1 = load ptr, ptr %result, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !105
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %is_allowed = load i64, ptr %field, align 8, !dbg !105
  %cond = trunc i64 %is_allowed to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %msg = alloca ptr, align 8, !dbg !110
  %module_path2 = load ptr, ptr %module_path, align 8, !dbg !110
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %module_path2), !dbg !110
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !110
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !110
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !110
  %target_name5 = load ptr, ptr %target_name, align 8, !dbg !110
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i644, ptr %target_name5), !dbg !110
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !110
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !110
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !110
  store i64 %concat.i649, ptr %msg, align 8, !dbg !110
    #dbg_declare(ptr %msg, !108, !DIExpression(), !111)
  %result10 = load ptr, ptr %result, align 8, !dbg !110
  %v.i6411 = ptrtoint ptr %result10 to i64, !dbg !110
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !110
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !110
  %reason = load i64, ptr %field13, align 8, !dbg !110
  %streq = call i64 @str_eq(i64 %reason, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !110
  %cond14 = trunc i64 %streq to i1, !dbg !110
  br i1 %cond14, label %then15, label %else16, !dbg !110

then15:                                           ; preds = %merge
  %msg18 = load ptr, ptr %msg, align 8, !dbg !112
  %concat19 = call ptr @__vela_string_concat(ptr %msg18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !112
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !112
  store i64 %concat.i6420, ptr %msg, align 8, !dbg !112
  %msg21 = load ptr, ptr %msg, align 8, !dbg !113
  %v.i6422 = ptrtoint ptr %msg21 to i64, !dbg !113
  %ret.ptr = inttoptr i64 %v.i6422 to ptr, !dbg !113
  ret ptr %ret.ptr, !dbg !113

else16:                                           ; preds = %merge
  br label %merge17, !dbg !113

merge17:                                          ; preds = %else16
  %result23 = load ptr, ptr %result, align 8, !dbg !113
  %v.i6424 = ptrtoint ptr %result23 to i64, !dbg !113
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !113
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !113
  %reason27 = load i64, ptr %field26, align 8, !dbg !113
  %streq28 = call i64 @str_eq(i64 %reason27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !113
  %cond29 = trunc i64 %streq28 to i1, !dbg !113
  br i1 %cond29, label %then30, label %else31, !dbg !113

then30:                                           ; preds = %merge17
  %msg33 = load ptr, ptr %msg, align 8, !dbg !114
  %concat34 = call ptr @__vela_string_concat(ptr %msg33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !114
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !114
  %result36 = load ptr, ptr %result, align 8, !dbg !114
  %field37 = call i64 @TierCheckResult.__field_get_tier(ptr %result36), !dbg !114
  %istr = call ptr @__vela_i64_to_string(i64 %field37), !dbg !114
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !114
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i64), !dbg !114
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !114
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !114
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !114
  store i64 %concat.i6441, ptr %msg, align 8, !dbg !114
  %msg42 = load ptr, ptr %msg, align 8, !dbg !115
  %v.i6443 = ptrtoint ptr %msg42 to i64, !dbg !115
  %ret.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !115
  ret ptr %ret.ptr44, !dbg !115

else31:                                           ; preds = %merge17
  br label %merge32, !dbg !115

merge32:                                          ; preds = %else31
  %result45 = load ptr, ptr %result, align 8, !dbg !115
  %v.i6446 = ptrtoint ptr %result45 to i64, !dbg !115
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !115
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !115
  %reason49 = load i64, ptr %field48, align 8, !dbg !115
  %streq50 = call i64 @str_eq(i64 %reason49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !115
  %cond51 = trunc i64 %streq50 to i1, !dbg !115
  br i1 %cond51, label %then52, label %else53, !dbg !115

then52:                                           ; preds = %merge32
  %msg55 = load ptr, ptr %msg, align 8, !dbg !116
  %concat56 = call ptr @__vela_string_concat(ptr %msg55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !116
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !116
  store i64 %concat.i6457, ptr %msg, align 8, !dbg !116
  %msg58 = load ptr, ptr %msg, align 8, !dbg !117
  %v.i6459 = ptrtoint ptr %msg58 to i64, !dbg !117
  %ret.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !117
  ret ptr %ret.ptr60, !dbg !117

else53:                                           ; preds = %merge32
  br label %merge54, !dbg !117

merge54:                                          ; preds = %else53
  %result61 = load ptr, ptr %result, align 8, !dbg !117
  %v.i6462 = ptrtoint ptr %result61 to i64, !dbg !117
  %s.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !117
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !117
  %reason65 = load i64, ptr %field64, align 8, !dbg !117
  %streq66 = call i64 @str_eq(i64 %reason65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !117
  %cond67 = trunc i64 %streq66 to i1, !dbg !117
  br i1 %cond67, label %then68, label %else69, !dbg !117

then68:                                           ; preds = %merge54
  %msg71 = load ptr, ptr %msg, align 8, !dbg !118
  %concat72 = call ptr @__vela_string_concat(ptr %msg71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !118
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !118
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !118
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !118
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !118
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !118
  store i64 %concat.i6477, ptr %msg, align 8, !dbg !118
  %msg78 = load ptr, ptr %msg, align 8, !dbg !119
  %v.i6479 = ptrtoint ptr %msg78 to i64, !dbg !119
  %ret.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !119
  ret ptr %ret.ptr80, !dbg !119

else69:                                           ; preds = %merge54
  br label %merge70, !dbg !119

merge70:                                          ; preds = %else69
  %msg81 = load ptr, ptr %msg, align 8, !dbg !120
  %concat82 = call ptr @__vela_string_concat(ptr %msg81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !120
  %result84 = load ptr, ptr %result, align 8, !dbg !120
  %field85 = call i64 @TierCheckResult.__field_get_reason(ptr %result84), !dbg !120
  %istr86 = call ptr @__vela_i64_to_string(i64 %field85), !dbg !120
  %istr.i6487 = ptrtoint ptr %istr86 to i64, !dbg !120
  %concat88 = call ptr @__vela_string_concat(i64 %concat.i6483, i64 %istr.i6487), !dbg !120
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !120
  store i64 %concat.i6489, ptr %msg, align 8, !dbg !120
  %msg90 = load ptr, ptr %msg, align 8, !dbg !121
  %v.i6491 = ptrtoint ptr %msg90 to i64, !dbg !121
  %ret.ptr92 = inttoptr i64 %v.i6491 to ptr, !dbg !121
  ret ptr %ret.ptr92, !dbg !121
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/tier.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tier_id", linkageName: "tier_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 73, column: 33, scope: !2)
!6 = !DILocation(line: 75, column: 5, scope: !2)
!7 = !DILocation(line: 70, column: 34, scope: !2)
!8 = !DILocation(line: 71, column: 32, scope: !2)
!9 = !DILocation(line: 72, column: 38, scope: !2)
!10 = distinct !DISubprogram(name: "tier_name", linkageName: "tier_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 83, column: 33, scope: !10)
!12 = !DILocation(line: 85, column: 5, scope: !10)
!13 = !DILocation(line: 80, column: 34, scope: !10)
!14 = !DILocation(line: 81, column: 32, scope: !10)
!15 = !DILocation(line: 82, column: 38, scope: !10)
!16 = distinct !DISubprogram(name: "cap_id", linkageName: "cap_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 99, column: 40, scope: !16)
!18 = !DILocation(line: 101, column: 5, scope: !16)
!19 = !DILocation(line: 90, column: 45, scope: !16)
!20 = !DILocation(line: 91, column: 42, scope: !16)
!21 = !DILocation(line: 92, column: 42, scope: !16)
!22 = !DILocation(line: 93, column: 42, scope: !16)
!23 = !DILocation(line: 94, column: 42, scope: !16)
!24 = !DILocation(line: 95, column: 42, scope: !16)
!25 = !DILocation(line: 96, column: 44, scope: !16)
!26 = !DILocation(line: 97, column: 46, scope: !16)
!27 = !DILocation(line: 98, column: 46, scope: !16)
!28 = distinct !DISubprogram(name: "cap_name", linkageName: "cap_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 115, column: 40, scope: !28)
!30 = !DILocation(line: 117, column: 5, scope: !28)
!31 = !DILocation(line: 106, column: 45, scope: !28)
!32 = !DILocation(line: 107, column: 42, scope: !28)
!33 = !DILocation(line: 108, column: 42, scope: !28)
!34 = !DILocation(line: 109, column: 42, scope: !28)
!35 = !DILocation(line: 110, column: 42, scope: !28)
!36 = !DILocation(line: 111, column: 42, scope: !28)
!37 = !DILocation(line: 112, column: 44, scope: !28)
!38 = !DILocation(line: 113, column: 46, scope: !28)
!39 = !DILocation(line: 114, column: 46, scope: !28)
!40 = distinct !DISubprogram(name: "new_module_entry", linkageName: "new_module_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 126, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "new_target_profile", linkageName: "new_target_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 135, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "find_module_entry", linkageName: "find_module_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "entry", scope: !44, file: !1, line: 153, type: !47)
!47 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!48 = !DILocation(line: 152, column: 5, scope: !44)
!49 = !DILocation(line: 153, column: 9, scope: !44)
!50 = !DILocation(line: 153, scope: !44)
!51 = !DILocation(line: 155, column: 13, scope: !44)
!52 = !DILocation(line: 158, column: 5, scope: !44)
!53 = distinct !DISubprogram(name: "target_has_cap", linkageName: "target_has_cap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 162, column: 5, scope: !53)
!55 = !DILocation(line: 164, column: 13, scope: !53)
!56 = !DILocation(line: 167, column: 5, scope: !53)
!57 = distinct !DISubprogram(name: "check_module_access", linkageName: "check_module_access", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59, !60, !61, !62, !63}
!59 = !DILocalVariable(name: "idx", scope: !57, file: !1, line: 177, type: !47)
!60 = !DILocalVariable(name: "entry", scope: !57, file: !1, line: 187, type: !47)
!61 = !DILocalVariable(name: "entry_tier", scope: !57, file: !1, line: 188, type: !47)
!62 = !DILocalVariable(name: "missing", scope: !57, file: !1, line: 215, type: !47)
!63 = !DILocalVariable(name: "cap", scope: !57, file: !1, line: 217, type: !47)
!64 = !DILocation(line: 177, column: 5, scope: !57)
!65 = !DILocation(line: 177, scope: !57)
!66 = !DILocation(line: 179, column: 9, scope: !57)
!67 = !DILocation(line: 187, column: 5, scope: !57)
!68 = !DILocation(line: 187, scope: !57)
!69 = !DILocation(line: 188, column: 5, scope: !57)
!70 = !DILocation(line: 188, scope: !57)
!71 = !DILocation(line: 193, column: 13, scope: !57)
!72 = !DILocation(line: 205, column: 13, scope: !57)
!73 = !DILocation(line: 215, column: 5, scope: !57)
!74 = !DILocation(line: 215, scope: !57)
!75 = !DILocation(line: 216, column: 5, scope: !57)
!76 = !DILocation(line: 217, column: 9, scope: !57)
!77 = !DILocation(line: 217, scope: !57)
!78 = !DILocation(line: 223, column: 9, scope: !57)
!79 = !DILocation(line: 231, column: 5, scope: !57)
!80 = distinct !DISubprogram(name: "list_available_modules", linkageName: "list_available_modules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84}
!82 = !DILocalVariable(name: "result", scope: !80, file: !1, line: 245, type: !47)
!83 = !DILocalVariable(name: "entry", scope: !80, file: !1, line: 247, type: !47)
!84 = !DILocalVariable(name: "chk", scope: !80, file: !1, line: 248, type: !47)
!85 = !DILocation(line: 245, column: 5, scope: !80)
!86 = !DILocation(line: 245, scope: !80)
!87 = !DILocation(line: 246, column: 5, scope: !80)
!88 = !DILocation(line: 247, column: 9, scope: !80)
!89 = !DILocation(line: 247, scope: !80)
!90 = !DILocation(line: 248, column: 9, scope: !80)
!91 = !DILocation(line: 248, scope: !80)
!92 = !DILocation(line: 253, column: 5, scope: !80)
!93 = distinct !DISubprogram(name: "list_unavailable_modules", linkageName: "list_unavailable_modules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97}
!95 = !DILocalVariable(name: "result", scope: !93, file: !1, line: 258, type: !47)
!96 = !DILocalVariable(name: "entry", scope: !93, file: !1, line: 260, type: !47)
!97 = !DILocalVariable(name: "chk", scope: !93, file: !1, line: 261, type: !47)
!98 = !DILocation(line: 258, column: 5, scope: !93)
!99 = !DILocation(line: 258, scope: !93)
!100 = !DILocation(line: 259, column: 5, scope: !93)
!101 = !DILocation(line: 260, column: 9, scope: !93)
!102 = !DILocation(line: 260, scope: !93)
!103 = !DILocation(line: 261, column: 9, scope: !93)
!104 = !DILocation(line: 261, scope: !93)
!105 = !DILocation(line: 266, column: 5, scope: !93)
!106 = distinct !DISubprogram(name: "format_tier_error", linkageName: "format_tier_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "msg", scope: !106, file: !1, line: 278, type: !47)
!109 = !DILocation(line: 276, column: 9, scope: !106)
!110 = !DILocation(line: 278, column: 5, scope: !106)
!111 = !DILocation(line: 278, scope: !106)
!112 = !DILocation(line: 280, column: 13, scope: !106)
!113 = !DILocation(line: 281, column: 9, scope: !106)
!114 = !DILocation(line: 284, column: 13, scope: !106)
!115 = !DILocation(line: 285, column: 9, scope: !106)
!116 = !DILocation(line: 288, column: 13, scope: !106)
!117 = !DILocation(line: 289, column: 9, scope: !106)
!118 = !DILocation(line: 292, column: 13, scope: !106)
!119 = !DILocation(line: 293, column: 9, scope: !106)
!120 = !DILocation(line: 295, column: 9, scope: !106)
!121 = !DILocation(line: 296, column: 5, scope: !106)
