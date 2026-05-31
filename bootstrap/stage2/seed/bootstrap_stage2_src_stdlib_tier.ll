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
@.vstr.35 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c" required capability(s)\00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>

declare i64 @println(i64)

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

define i64 @ModuleTierEntry.__field_get_module_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %module_path = load i64, ptr %f.ptr, align 8
  ret i64 %module_path
}

define i64 @ModuleTierEntry.__field_set_module_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleTierEntry.__field_get_tier(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %tier = load i64, ptr %f.ptr, align 8
  ret i64 %tier
}

define i64 @ModuleTierEntry.__field_set_tier(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleTierEntry.__field_get_required_caps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %required_caps = load i64, ptr %f.ptr, align 8
  ret i64 %required_caps
}

define i64 @ModuleTierEntry.__field_set_required_caps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleTierEntry.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @ModuleTierEntry.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TargetProfile.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_available_caps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %available_caps = load i64, ptr %f.ptr, align 8
  ret i64 %available_caps
}

define i64 @TargetProfile.__field_set_available_caps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_max_tier(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %max_tier = load i64, ptr %f.ptr, align 8
  ret i64 %max_tier
}

define i64 @TargetProfile.__field_set_max_tier(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_is_os(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_os = load i64, ptr %f.ptr, align 8
  ret i64 %is_os
}

define i64 @TargetProfile.__field_set_is_os(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_is_threaded(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_threaded = load i64, ptr %f.ptr, align 8
  ret i64 %is_threaded
}

define i64 @TargetProfile.__field_set_is_threaded(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_is_filesystem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %is_filesystem = load i64, ptr %f.ptr, align 8
  ret i64 %is_filesystem
}

define i64 @TargetProfile.__field_set_is_filesystem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetProfile.__field_get_ffi_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %ffi_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_enabled
}

define i64 @TargetProfile.__field_set_ffi_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_is_allowed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %is_allowed = load i64, ptr %f.ptr, align 8
  ret i64 %is_allowed
}

define i64 @TierCheckResult.__field_set_is_allowed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @TierCheckResult.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_tier(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %tier = load i64, ptr %f.ptr, align 8
  ret i64 %tier
}

define i64 @TierCheckResult.__field_set_tier(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierCheckResult.__field_get_missing_caps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %missing_caps = load i64, ptr %f.ptr, align 8
  ret i64 %missing_caps
}

define i64 @TierCheckResult.__field_set_missing_caps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @tier_id(i64 %0) !dbg !2 {
entry:
  %t = alloca i64, align 8
  store i64 %0, ptr %t, align 8
  %t1 = load i64, ptr %t, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %t1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 0, !dbg !10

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
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !9
}

define i64 @tier_name(i64 %0) !dbg !14 {
entry:
  %t = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %t, align 8, !dbg !10
  %t1 = load i64, ptr %t, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %t1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !16

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !15
}

define i64 @cap_id(i64 %0) !dbg !20 {
entry:
  %c = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %c, align 8, !dbg !16
  %c1 = load i64, ptr %c, align 8, !dbg !16, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %c1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next25
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 0, !dbg !22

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
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !27

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !28

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !28
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !28

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !29

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !29
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !29

match.arm20:                                      ; preds = %match.next19
  ret i64 7, !dbg !30

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !30
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !30

match.arm23:                                      ; preds = %match.next22
  ret i64 8, !dbg !31

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !31
  br i1 %match.cmp27, label %match.arm26, label %match.end, !dbg !31

match.arm26:                                      ; preds = %match.next25
  ret i64 9, !dbg !21
}

define i64 @cap_name(i64 %0) !dbg !32 {
entry:
  %c = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %c, align 8, !dbg !22
  %c1 = load i64, ptr %c, align 8, !dbg !22, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  %tag = and i64 %c1, 255, !dbg !22
  %match.cmp = icmp eq i64 %tag, 0, !dbg !22
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !22

match.end:                                        ; preds = %match.next25
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !34

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !35

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !35
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !35

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !36

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !36
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !36

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !37

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !37
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !37

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !38

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !38
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !38

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !39

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !39
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !39

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !40

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !40
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !40

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !41

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !41
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !41

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !42

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !42
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !42

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !43

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !43
  br i1 %match.cmp27, label %match.arm26, label %match.end, !dbg !43

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !33
}

define i64 @new_module_entry(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !44 {
entry:
  %path = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %path, align 8, !dbg !34
  %tier = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %tier, align 8, !dbg !34
  %caps = alloca i64, align 8, !dbg !34
  store i64 %2, ptr %caps, align 8, !dbg !34
  %desc = alloca i64, align 8, !dbg !34
  store i64 %3, ptr %desc, align 8, !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %path1 = load i64, ptr %path, align 8, !dbg !45, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %path1, ptr %field, align 8, !dbg !45
  %tier2 = load i64, ptr %tier, align 8, !dbg !45, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %tier2, ptr %field3, align 8, !dbg !45
  %caps4 = load i64, ptr %caps, align 8, !dbg !45, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 %caps4, ptr %field5, align 8, !dbg !45
  %desc6 = load i64, ptr %desc, align 8, !dbg !45, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %desc6, ptr %field7, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

declare noalias ptr @malloc(i32)

define i64 @new_target_profile(i64 %0) !dbg !46 {
entry:
  %name = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %name, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %name1 = load i64, ptr %name, align 8, !dbg !47, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %name1, ptr %field, align 8, !dbg !47
  %call = call i64 @List.new(), !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %call, ptr %field2, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 0, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 0, ptr %field4, align 8, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 0, ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 0, ptr %field6, align 8, !dbg !47
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !47
  store i64 0, ptr %field7, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

declare i64 @List.new()

define i64 @find_module_entry(i64 %0, i64 %1) !dbg !48 {
entry:
  %module_path = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %module_path, align 8, !dbg !47
  %entries = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %entries, align 8, !dbg !47
  %entries1 = load i64, ptr %entries, align 8, !dbg !52, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %entries1), !dbg !52
  %i = alloca i64, align 8, !dbg !52
  store i64 0, ptr %i, align 8, !dbg !52
  br label %for.cond, !dbg !52

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !52
  %cmp = icmp slt i64 %i2, %tlen, !dbg !52
  br i1 %cmp, label %for.body, label %for.end, !dbg !52

for.body:                                         ; preds = %for.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !53, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !53, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries3, i64 %i4), !dbg !53
  %entry5 = alloca i64, align 8, !dbg !53
  store i64 %tget, ptr %entry5, align 8, !dbg !53
    #dbg_declare(ptr %entry5, !50, !DIExpression(), !54)
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %module_path6 = load i64, ptr %field, align 8, !dbg !53
  %module_path7 = load i64, ptr %module_path, align 8, !dbg !53, !tbaa !5
  %streq = call i64 @str_eq(i64 %module_path6, i64 %module_path7), !dbg !53
  %cond = trunc i64 %streq to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !55
  %i.next = add i64 %i.cur, 1, !dbg !55
  store i64 %i.next, ptr %i, align 8, !dbg !55
  br label %for.cond, !dbg !55

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !56

then:                                             ; preds = %for.body
  %i8 = load i64, ptr %i, align 8, !dbg !55, !tbaa !5
  ret i64 %i8, !dbg !55

else:                                             ; preds = %for.body
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  br label %for.inc, !dbg !55
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @target_has_cap(i64 %0, i64 %1) !dbg !57 {
entry:
  %profile = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %profile, align 8, !dbg !56
  %cap = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %cap, align 8, !dbg !56
  %profile1 = load i64, ptr %profile, align 8, !dbg !58, !tbaa !5
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !58
  %available_caps = load i64, ptr %field, align 8, !dbg !58
  %call = call i64 @List.len(i64 %available_caps), !dbg !58
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58
  br label %for.cond, !dbg !58

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !58
  %cmp = icmp slt i64 %i2, %call, !dbg !58
  br i1 %cmp, label %for.body, label %for.end, !dbg !58

for.body:                                         ; preds = %for.cond
  %profile3 = load i64, ptr %profile, align 8, !dbg !58, !tbaa !5
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !58
  %available_caps6 = load i64, ptr %field5, align 8, !dbg !58
  %i7 = load i64, ptr %i, align 8, !dbg !58, !tbaa !5
  %tget = call i64 @__typed_list_get_4(i64 %available_caps6, i64 %i7), !dbg !58
  %cap8 = load i64, ptr %cap, align 8, !dbg !58, !tbaa !5
  %eq = icmp eq i64 %tget, %cap8, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !59
  %i.next = add i64 %i.cur, 1, !dbg !59
  store i64 %i.next, ptr %i, align 8, !dbg !59
  br label %for.cond, !dbg !59

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !60

then:                                             ; preds = %for.body
  ret i64 1, !dbg !59

else:                                             ; preds = %for.body
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  br label %for.inc, !dbg !59
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_4(i64, i64)

define i64 @check_module_access(i64 %0, i64 %1, i64 %2) !dbg !61 {
entry:
  %module_path = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %module_path, align 8, !dbg !60
  %target = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %target, align 8, !dbg !60
  %entries = alloca i64, align 8, !dbg !60
  store i64 %2, ptr %entries, align 8, !dbg !60
  %module_path1 = load i64, ptr %module_path, align 8, !dbg !68, !tbaa !5
  %entries2 = load i64, ptr %entries, align 8, !dbg !68, !tbaa !5
  %call = call i64 @find_module_entry(i64 %module_path1, i64 %entries2), !dbg !68
  %idx = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %idx, align 8, !dbg !68
    #dbg_declare(ptr %idx, !63, !DIExpression(), !69)
  %lt = icmp slt i64 %call, 0, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 0, ptr %field, align 8, !dbg !70
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !70
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !70
  store i64 -1, ptr %field4, align 8, !dbg !70
  %call5 = call i64 @List.new(), !dbg !70
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !70
  store i64 %call5, ptr %field6, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  ret i64 %struct.i64, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %entries7 = load i64, ptr %entries, align 8, !dbg !71, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries7, i64 %call), !dbg !71
  %entry8 = alloca i64, align 8, !dbg !71
  store i64 %tget, ptr %entry8, align 8, !dbg !71
    #dbg_declare(ptr %entry8, !64, !DIExpression(), !72)
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !73
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %tier = load i64, ptr %field9, align 8, !dbg !73
  %call10 = call i64 @tier_id(i64 %tier), !dbg !73
  %entry_tier = alloca i64, align 8, !dbg !73
  store i64 %call10, ptr %entry_tier, align 8, !dbg !73
    #dbg_declare(ptr %entry_tier, !65, !DIExpression(), !74)
  %eq = icmp eq i64 %call10, 3, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond11, label %then12, label %else13, !dbg !73

then12:                                           ; preds = %merge
  %target15 = load i64, ptr %target, align 8, !dbg !73, !tbaa !5
  %s.ptr16 = inttoptr i64 %target15 to ptr, !dbg !73
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 6, !dbg !73
  %ffi_enabled = load i64, ptr %field17, align 8, !dbg !73
  %not.cmp = icmp eq i64 %ffi_enabled, 0, !dbg !73
  %not = zext i1 %not.cmp to i64, !dbg !73
  %cond18 = trunc i64 %not to i1, !dbg !73
  br i1 %cond18, label %then19, label %else20, !dbg !73

else13:                                           ; preds = %merge
  br label %merge14, !dbg !75

merge14:                                          ; preds = %else13, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !75
  %lt29 = icmp slt i64 %call10, 3, !dbg !75
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !75
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !75
  br i1 %cond31, label %then32, label %else33, !dbg !75

then19:                                           ; preds = %then12
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !75
  store i64 0, ptr %field23, align 8, !dbg !75
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !75
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !75
  store i64 %call10, ptr %field25, align 8, !dbg !75
  %call26 = call i64 @List.new(), !dbg !75
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 3, !dbg !75
  store i64 %call26, ptr %field27, align 8, !dbg !75
  %struct.i6428 = ptrtoint ptr %struct22 to i64, !dbg !75
  ret i64 %struct.i6428, !dbg !75

else20:                                           ; preds = %then12
  br label %merge21, !dbg !75

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !75

then32:                                           ; preds = %merge14
  %target35 = load i64, ptr %target, align 8, !dbg !75, !tbaa !5
  %s.ptr36 = inttoptr i64 %target35 to ptr, !dbg !75
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !75
  %max_tier = load i64, ptr %field37, align 8, !dbg !75
  %gt = icmp sgt i64 %call10, %max_tier, !dbg !75
  %gt.i64 = zext i1 %gt to i64, !dbg !75
  %cond38 = trunc i64 %gt.i64 to i1, !dbg !75
  br i1 %cond38, label %then39, label %else40, !dbg !75

else33:                                           ; preds = %merge14
  br label %merge34, !dbg !76

merge34:                                          ; preds = %else33, %merge41
  %ifval49 = phi i64 [ 0, %merge41 ], [ 0, %else33 ], !dbg !76
  %missing = alloca i64, align 8, !dbg !77
  %call50 = call i64 @List.new(), !dbg !77
  store i64 %call50, ptr %missing, align 8, !dbg !77, !tbaa !5
    #dbg_declare(ptr %missing, !66, !DIExpression(), !78)
  %s.ptr51 = inttoptr i64 %tget to ptr, !dbg !79
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !79
  %required_caps = load i64, ptr %field52, align 8, !dbg !79
  %call53 = call i64 @List.len(i64 %required_caps), !dbg !79
  %i = alloca i64, align 8, !dbg !79
  store i64 0, ptr %i, align 8, !dbg !79
  br label %for.cond, !dbg !79

then39:                                           ; preds = %then32
  %struct42 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 0, !dbg !76
  store i64 0, ptr %field43, align 8, !dbg !76
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 1, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field44, align 8, !dbg !76
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 2, !dbg !76
  store i64 %call10, ptr %field45, align 8, !dbg !76
  %call46 = call i64 @List.new(), !dbg !76
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 3, !dbg !76
  store i64 %call46, ptr %field47, align 8, !dbg !76
  %struct.i6448 = ptrtoint ptr %struct42 to i64, !dbg !76
  ret i64 %struct.i6448, !dbg !76

else40:                                           ; preds = %then32
  br label %merge41, !dbg !76

merge41:                                          ; preds = %else40
  br label %merge34, !dbg !76

for.cond:                                         ; preds = %for.inc, %merge34
  %i54 = load i64, ptr %i, align 8, !dbg !79
  %cmp = icmp slt i64 %i54, %call53, !dbg !79
  br i1 %cmp, label %for.body, label %for.end, !dbg !79

for.body:                                         ; preds = %for.cond
  %s.ptr55 = inttoptr i64 %tget to ptr, !dbg !80
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !80
  %required_caps57 = load i64, ptr %field56, align 8, !dbg !80
  %i58 = load i64, ptr %i, align 8, !dbg !80, !tbaa !5
  %tget59 = call i64 @__typed_list_get_4(i64 %required_caps57, i64 %i58), !dbg !80
  %cap = alloca i64, align 8, !dbg !80
  store i64 %tget59, ptr %cap, align 8, !dbg !80
    #dbg_declare(ptr %cap, !67, !DIExpression(), !81)
  %target60 = load i64, ptr %target, align 8, !dbg !80, !tbaa !5
  %call61 = call i64 @target_has_cap(i64 %target60, i64 %tget59), !dbg !80
  %not.cmp62 = icmp eq i64 %call61, 0, !dbg !80
  %not63 = zext i1 %not.cmp62 to i64, !dbg !80
  %cond64 = trunc i64 %not63 to i1, !dbg !80
  br i1 %cond64, label %then65, label %else66, !dbg !80

for.inc:                                          ; preds = %merge67
  %i.cur = load i64, ptr %i, align 8, !dbg !80
  %i.next = add i64 %i.cur, 1, !dbg !80
  store i64 %i.next, ptr %i, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.end:                                          ; preds = %for.cond
  %missing71 = load i64, ptr %missing, align 8, !dbg !80, !tbaa !5
  %call72 = call i64 @List.len(i64 %missing71), !dbg !80
  %gt73 = icmp sgt i64 %call72, 0, !dbg !80
  %gt.i6474 = zext i1 %gt73 to i64, !dbg !80
  %cond75 = trunc i64 %gt.i6474 to i1, !dbg !80
  br i1 %cond75, label %then76, label %else77, !dbg !80

then65:                                           ; preds = %for.body
  %missing68 = load i64, ptr %missing, align 8, !dbg !80, !tbaa !5
  %call69 = call i64 @List.push(i64 %missing68, i64 %tget59), !dbg !80
  br label %merge67, !dbg !80

else66:                                           ; preds = %for.body
  br label %merge67, !dbg !80

merge67:                                          ; preds = %else66, %then65
  %ifval70 = phi i64 [ %call69, %then65 ], [ 0, %else66 ], !dbg !80
  br label %for.inc, !dbg !80

then76:                                           ; preds = %for.end
  %struct79 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 0, !dbg !82
  store i64 0, ptr %field80, align 8, !dbg !82
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 1, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field81, align 8, !dbg !82
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 2, !dbg !82
  store i64 %call10, ptr %field82, align 8, !dbg !82
  %missing83 = load i64, ptr %missing, align 8, !dbg !82, !tbaa !5
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 3, !dbg !82
  store i64 %missing83, ptr %field84, align 8, !dbg !82
  %struct.i6485 = ptrtoint ptr %struct79 to i64, !dbg !82
  ret i64 %struct.i6485, !dbg !82

else77:                                           ; preds = %for.end
  br label %merge78, !dbg !82

merge78:                                          ; preds = %else77
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !83
  store i64 1, ptr %field87, align 8, !dbg !83
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field88, align 8, !dbg !83
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 2, !dbg !83
  store i64 %call10, ptr %field89, align 8, !dbg !83
  %call90 = call i64 @List.new(), !dbg !83
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 3, !dbg !83
  store i64 %call90, ptr %field91, align 8, !dbg !83
  %struct.i6492 = ptrtoint ptr %struct86 to i64, !dbg !83
  ret i64 %struct.i6492, !dbg !83
}

declare i64 @List.push(i64, i64)

define i64 @list_available_modules(i64 %0, i64 %1) !dbg !84 {
entry:
  %target = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %target, align 8, !dbg !83
  %entries = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %entries, align 8, !dbg !83
  %result = alloca i64, align 8, !dbg !89
  %call = call i64 @List.new(), !dbg !89
  store i64 %call, ptr %result, align 8, !dbg !89, !tbaa !5
    #dbg_declare(ptr %result, !86, !DIExpression(), !90)
  %entries1 = load i64, ptr %entries, align 8, !dbg !91, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %entries1), !dbg !91
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91
  br label %for.cond, !dbg !91

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !91
  %cmp = icmp slt i64 %i2, %tlen, !dbg !91
  br i1 %cmp, label %for.body, label %for.end, !dbg !91

for.body:                                         ; preds = %for.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !92, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !92, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries3, i64 %i4), !dbg !92
  %entry5 = alloca i64, align 8, !dbg !92
  store i64 %tget, ptr %entry5, align 8, !dbg !92
    #dbg_declare(ptr %entry5, !87, !DIExpression(), !93)
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %module_path = load i64, ptr %field, align 8, !dbg !94
  %target6 = load i64, ptr %target, align 8, !dbg !94, !tbaa !5
  %entries7 = load i64, ptr %entries, align 8, !dbg !94, !tbaa !5
  %call8 = call i64 @check_module_access(i64 %module_path, i64 %target6, i64 %entries7), !dbg !94
  %chk = alloca i64, align 8, !dbg !94
  store i64 %call8, ptr %chk, align 8, !dbg !94
    #dbg_declare(ptr %chk, !88, !DIExpression(), !95)
  %s.ptr9 = inttoptr i64 %call8 to ptr, !dbg !94
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !94
  %is_allowed = load i64, ptr %field10, align 8, !dbg !94
  %cond = trunc i64 %is_allowed to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !94
  %i.next = add i64 %i.cur, 1, !dbg !94
  store i64 %i.next, ptr %i, align 8, !dbg !94
  br label %for.cond, !dbg !94

for.end:                                          ; preds = %for.cond
  %result16 = load i64, ptr %result, align 8, !dbg !96, !tbaa !5
  ret i64 %result16, !dbg !96

then:                                             ; preds = %for.body
  %result11 = load i64, ptr %result, align 8, !dbg !94, !tbaa !5
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !94
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !94
  %module_path14 = load i64, ptr %field13, align 8, !dbg !94
  %call15 = call i64 @List.push(i64 %result11, i64 %module_path14), !dbg !94
  br label %merge, !dbg !94

else:                                             ; preds = %for.body
  br label %merge, !dbg !94

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !94
  br label %for.inc, !dbg !94
}

define i64 @list_unavailable_modules(i64 %0, i64 %1) !dbg !97 {
entry:
  %target = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %target, align 8, !dbg !96
  %entries = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %entries, align 8, !dbg !96
  %result = alloca i64, align 8, !dbg !102
  %call = call i64 @List.new(), !dbg !102
  store i64 %call, ptr %result, align 8, !dbg !102, !tbaa !5
    #dbg_declare(ptr %result, !99, !DIExpression(), !103)
  %entries1 = load i64, ptr %entries, align 8, !dbg !104, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %entries1), !dbg !104
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104
  br label %for.cond, !dbg !104

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !104
  %cmp = icmp slt i64 %i2, %tlen, !dbg !104
  br i1 %cmp, label %for.body, label %for.end, !dbg !104

for.body:                                         ; preds = %for.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !105, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !105, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries3, i64 %i4), !dbg !105
  %entry5 = alloca i64, align 8, !dbg !105
  store i64 %tget, ptr %entry5, align 8, !dbg !105
    #dbg_declare(ptr %entry5, !100, !DIExpression(), !106)
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %module_path = load i64, ptr %field, align 8, !dbg !107
  %target6 = load i64, ptr %target, align 8, !dbg !107, !tbaa !5
  %entries7 = load i64, ptr %entries, align 8, !dbg !107, !tbaa !5
  %call8 = call i64 @check_module_access(i64 %module_path, i64 %target6, i64 %entries7), !dbg !107
  %chk = alloca i64, align 8, !dbg !107
  store i64 %call8, ptr %chk, align 8, !dbg !107
    #dbg_declare(ptr %chk, !101, !DIExpression(), !108)
  %s.ptr9 = inttoptr i64 %call8 to ptr, !dbg !107
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !107
  %is_allowed = load i64, ptr %field10, align 8, !dbg !107
  %not.cmp = icmp eq i64 %is_allowed, 0, !dbg !107
  %not = zext i1 %not.cmp to i64, !dbg !107
  %cond = trunc i64 %not to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !107
  %i.next = add i64 %i.cur, 1, !dbg !107
  store i64 %i.next, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.end:                                          ; preds = %for.cond
  %result19 = load i64, ptr %result, align 8, !dbg !109, !tbaa !5
  ret i64 %result19, !dbg !109

then:                                             ; preds = %for.body
  %result11 = load i64, ptr %result, align 8, !dbg !107, !tbaa !5
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !107
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !107
  %module_path14 = load i64, ptr %field13, align 8, !dbg !107
  %concat = call i64 @__vela_string_concat(i64 %module_path14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !107
  %s.ptr15 = inttoptr i64 %call8 to ptr, !dbg !107
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !107
  %reason = load i64, ptr %field16, align 8, !dbg !107
  %concat17 = call i64 @__vela_string_concat(i64 %concat, i64 %reason), !dbg !107
  %call18 = call i64 @List.push(i64 %result11, i64 %concat17), !dbg !107
  br label %merge, !dbg !107

else:                                             ; preds = %for.body
  br label %merge, !dbg !107

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call18, %then ], [ 0, %else ], !dbg !107
  br label %for.inc, !dbg !107
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @format_tier_error(i64 %0, i64 %1, i64 %2) !dbg !110 {
entry:
  %result = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %result, align 8, !dbg !109
  %module_path = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %module_path, align 8, !dbg !109
  %target_name = alloca i64, align 8, !dbg !109
  store i64 %2, ptr %target_name, align 8, !dbg !109
  %result1 = load i64, ptr %result, align 8, !dbg !109, !tbaa !5
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !109
  %is_allowed = load i64, ptr %field, align 8, !dbg !109
  %cond = trunc i64 %is_allowed to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %msg = alloca i64, align 8, !dbg !114
  %module_path2 = load i64, ptr %module_path, align 8, !dbg !114, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %module_path2), !dbg !114
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !114
  %target_name4 = load i64, ptr %target_name, align 8, !dbg !114, !tbaa !5
  %concat5 = call i64 @__vela_string_concat(i64 %concat3, i64 %target_name4), !dbg !114
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !114
  store i64 %concat6, ptr %msg, align 8, !dbg !114, !tbaa !5
    #dbg_declare(ptr %msg, !112, !DIExpression(), !115)
  %result7 = load i64, ptr %result, align 8, !dbg !114, !tbaa !5
  %s.ptr8 = inttoptr i64 %result7 to ptr, !dbg !114
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !114
  %reason = load i64, ptr %field9, align 8, !dbg !114
  %streq = call i64 @str_eq(i64 %reason, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !114
  %cond10 = trunc i64 %streq to i1, !dbg !114
  br i1 %cond10, label %then11, label %else12, !dbg !114

then11:                                           ; preds = %merge
  %msg14 = load i64, ptr %msg, align 8, !dbg !116, !tbaa !5
  %istr = call i64 @__vela_i64_to_string(i64 %msg14), !dbg !116
  %concat15 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !116
  store i64 %concat15, ptr %msg, align 8, !dbg !116, !tbaa !5
  %msg16 = load i64, ptr %msg, align 8, !dbg !117, !tbaa !5
  ret i64 %msg16, !dbg !117

else12:                                           ; preds = %merge
  br label %merge13, !dbg !117

merge13:                                          ; preds = %else12
  %result17 = load i64, ptr %result, align 8, !dbg !117, !tbaa !5
  %s.ptr18 = inttoptr i64 %result17 to ptr, !dbg !117
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !117
  %reason20 = load i64, ptr %field19, align 8, !dbg !117
  %streq21 = call i64 @str_eq(i64 %reason20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !117
  %cond22 = trunc i64 %streq21 to i1, !dbg !117
  br i1 %cond22, label %then23, label %else24, !dbg !117

then23:                                           ; preds = %merge13
  %msg26 = load i64, ptr %msg, align 8, !dbg !118, !tbaa !5
  %istr27 = call i64 @__vela_i64_to_string(i64 %msg26), !dbg !118
  %concat28 = call i64 @__vela_string_concat(i64 %istr27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !118
  %result29 = load i64, ptr %result, align 8, !dbg !118, !tbaa !5
  %s.ptr30 = inttoptr i64 %result29 to ptr, !dbg !118
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !118
  %tier = load i64, ptr %field31, align 8, !dbg !118
  %istr32 = call i64 @__vela_i64_to_string(i64 %tier), !dbg !118
  %concat33 = call i64 @__vela_string_concat(i64 %concat28, i64 %istr32), !dbg !118
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !118
  store i64 %concat34, ptr %msg, align 8, !dbg !118, !tbaa !5
  %msg35 = load i64, ptr %msg, align 8, !dbg !119, !tbaa !5
  ret i64 %msg35, !dbg !119

else24:                                           ; preds = %merge13
  br label %merge25, !dbg !119

merge25:                                          ; preds = %else24
  %result36 = load i64, ptr %result, align 8, !dbg !119, !tbaa !5
  %s.ptr37 = inttoptr i64 %result36 to ptr, !dbg !119
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !119
  %reason39 = load i64, ptr %field38, align 8, !dbg !119
  %streq40 = call i64 @str_eq(i64 %reason39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !119
  %cond41 = trunc i64 %streq40 to i1, !dbg !119
  br i1 %cond41, label %then42, label %else43, !dbg !119

then42:                                           ; preds = %merge25
  %msg45 = load i64, ptr %msg, align 8, !dbg !120, !tbaa !5
  %istr46 = call i64 @__vela_i64_to_string(i64 %msg45), !dbg !120
  %concat47 = call i64 @__vela_string_concat(i64 %istr46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !120
  store i64 %concat47, ptr %msg, align 8, !dbg !120, !tbaa !5
  %msg48 = load i64, ptr %msg, align 8, !dbg !121, !tbaa !5
  ret i64 %msg48, !dbg !121

else43:                                           ; preds = %merge25
  br label %merge44, !dbg !121

merge44:                                          ; preds = %else43
  %result49 = load i64, ptr %result, align 8, !dbg !121, !tbaa !5
  %s.ptr50 = inttoptr i64 %result49 to ptr, !dbg !121
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !121
  %reason52 = load i64, ptr %field51, align 8, !dbg !121
  %streq53 = call i64 @str_eq(i64 %reason52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !121
  %cond54 = trunc i64 %streq53 to i1, !dbg !121
  br i1 %cond54, label %then55, label %else56, !dbg !121

then55:                                           ; preds = %merge44
  %msg58 = load i64, ptr %msg, align 8, !dbg !122, !tbaa !5
  %istr59 = call i64 @__vela_i64_to_string(i64 %msg58), !dbg !122
  %concat60 = call i64 @__vela_string_concat(i64 %istr59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !122
  %result61 = load i64, ptr %result, align 8, !dbg !122, !tbaa !5
  %s.ptr62 = inttoptr i64 %result61 to ptr, !dbg !122
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !122
  %missing_caps = load i64, ptr %field63, align 8, !dbg !122
  %call = call i64 @List.len(i64 %missing_caps), !dbg !122
  %istr64 = call i64 @__vela_i64_to_string(i64 %call), !dbg !122
  %concat65 = call i64 @__vela_string_concat(i64 %concat60, i64 %istr64), !dbg !122
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !122
  store i64 %concat66, ptr %msg, align 8, !dbg !122, !tbaa !5
  %msg67 = load i64, ptr %msg, align 8, !dbg !123, !tbaa !5
  ret i64 %msg67, !dbg !123

else56:                                           ; preds = %merge44
  br label %merge57, !dbg !123

merge57:                                          ; preds = %else56
  %msg68 = load i64, ptr %msg, align 8, !dbg !124, !tbaa !5
  %istr69 = call i64 @__vela_i64_to_string(i64 %msg68), !dbg !124
  %concat70 = call i64 @__vela_string_concat(i64 %istr69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !124
  %result71 = load i64, ptr %result, align 8, !dbg !124, !tbaa !5
  %s.ptr72 = inttoptr i64 %result71 to ptr, !dbg !124
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 1, !dbg !124
  %reason74 = load i64, ptr %field73, align 8, !dbg !124
  %concat75 = call i64 @__vela_string_concat(i64 %concat70, i64 %reason74), !dbg !124
  store i64 %concat75, ptr %msg, align 8, !dbg !124, !tbaa !5
  %msg76 = load i64, ptr %msg, align 8, !dbg !125, !tbaa !5
  ret i64 %msg76, !dbg !125
}

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/tier.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tier_id", linkageName: "tier_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 73, column: 33, scope: !2)
!10 = !DILocation(line: 75, column: 5, scope: !2)
!11 = !DILocation(line: 70, column: 34, scope: !2)
!12 = !DILocation(line: 71, column: 32, scope: !2)
!13 = !DILocation(line: 72, column: 38, scope: !2)
!14 = distinct !DISubprogram(name: "tier_name", linkageName: "tier_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 83, column: 33, scope: !14)
!16 = !DILocation(line: 85, column: 5, scope: !14)
!17 = !DILocation(line: 80, column: 34, scope: !14)
!18 = !DILocation(line: 81, column: 32, scope: !14)
!19 = !DILocation(line: 82, column: 38, scope: !14)
!20 = distinct !DISubprogram(name: "cap_id", linkageName: "cap_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 99, column: 40, scope: !20)
!22 = !DILocation(line: 101, column: 5, scope: !20)
!23 = !DILocation(line: 90, column: 45, scope: !20)
!24 = !DILocation(line: 91, column: 42, scope: !20)
!25 = !DILocation(line: 92, column: 42, scope: !20)
!26 = !DILocation(line: 93, column: 42, scope: !20)
!27 = !DILocation(line: 94, column: 42, scope: !20)
!28 = !DILocation(line: 95, column: 42, scope: !20)
!29 = !DILocation(line: 96, column: 44, scope: !20)
!30 = !DILocation(line: 97, column: 46, scope: !20)
!31 = !DILocation(line: 98, column: 46, scope: !20)
!32 = distinct !DISubprogram(name: "cap_name", linkageName: "cap_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 115, column: 40, scope: !32)
!34 = !DILocation(line: 117, column: 5, scope: !32)
!35 = !DILocation(line: 106, column: 45, scope: !32)
!36 = !DILocation(line: 107, column: 42, scope: !32)
!37 = !DILocation(line: 108, column: 42, scope: !32)
!38 = !DILocation(line: 109, column: 42, scope: !32)
!39 = !DILocation(line: 110, column: 42, scope: !32)
!40 = !DILocation(line: 111, column: 42, scope: !32)
!41 = !DILocation(line: 112, column: 44, scope: !32)
!42 = !DILocation(line: 113, column: 46, scope: !32)
!43 = !DILocation(line: 114, column: 46, scope: !32)
!44 = distinct !DISubprogram(name: "new_module_entry", linkageName: "new_module_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 126, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "new_target_profile", linkageName: "new_target_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 135, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "find_module_entry", linkageName: "find_module_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50}
!50 = !DILocalVariable(name: "entry", scope: !48, file: !1, line: 153, type: !51)
!51 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!52 = !DILocation(line: 152, column: 5, scope: !48)
!53 = !DILocation(line: 153, column: 9, scope: !48)
!54 = !DILocation(line: 153, scope: !48)
!55 = !DILocation(line: 155, column: 13, scope: !48)
!56 = !DILocation(line: 158, column: 5, scope: !48)
!57 = distinct !DISubprogram(name: "target_has_cap", linkageName: "target_has_cap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 162, column: 5, scope: !57)
!59 = !DILocation(line: 164, column: 13, scope: !57)
!60 = !DILocation(line: 167, column: 5, scope: !57)
!61 = distinct !DISubprogram(name: "check_module_access", linkageName: "check_module_access", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65, !66, !67}
!63 = !DILocalVariable(name: "idx", scope: !61, file: !1, line: 177, type: !51)
!64 = !DILocalVariable(name: "entry", scope: !61, file: !1, line: 187, type: !51)
!65 = !DILocalVariable(name: "entry_tier", scope: !61, file: !1, line: 188, type: !51)
!66 = !DILocalVariable(name: "missing", scope: !61, file: !1, line: 215, type: !51)
!67 = !DILocalVariable(name: "cap", scope: !61, file: !1, line: 217, type: !51)
!68 = !DILocation(line: 177, column: 5, scope: !61)
!69 = !DILocation(line: 177, scope: !61)
!70 = !DILocation(line: 179, column: 9, scope: !61)
!71 = !DILocation(line: 187, column: 5, scope: !61)
!72 = !DILocation(line: 187, scope: !61)
!73 = !DILocation(line: 188, column: 5, scope: !61)
!74 = !DILocation(line: 188, scope: !61)
!75 = !DILocation(line: 193, column: 13, scope: !61)
!76 = !DILocation(line: 205, column: 13, scope: !61)
!77 = !DILocation(line: 215, column: 5, scope: !61)
!78 = !DILocation(line: 215, scope: !61)
!79 = !DILocation(line: 216, column: 5, scope: !61)
!80 = !DILocation(line: 217, column: 9, scope: !61)
!81 = !DILocation(line: 217, scope: !61)
!82 = !DILocation(line: 223, column: 9, scope: !61)
!83 = !DILocation(line: 231, column: 5, scope: !61)
!84 = distinct !DISubprogram(name: "list_available_modules", linkageName: "list_available_modules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88}
!86 = !DILocalVariable(name: "result", scope: !84, file: !1, line: 245, type: !51)
!87 = !DILocalVariable(name: "entry", scope: !84, file: !1, line: 247, type: !51)
!88 = !DILocalVariable(name: "chk", scope: !84, file: !1, line: 248, type: !51)
!89 = !DILocation(line: 245, column: 5, scope: !84)
!90 = !DILocation(line: 245, scope: !84)
!91 = !DILocation(line: 246, column: 5, scope: !84)
!92 = !DILocation(line: 247, column: 9, scope: !84)
!93 = !DILocation(line: 247, scope: !84)
!94 = !DILocation(line: 248, column: 9, scope: !84)
!95 = !DILocation(line: 248, scope: !84)
!96 = !DILocation(line: 253, column: 5, scope: !84)
!97 = distinct !DISubprogram(name: "list_unavailable_modules", linkageName: "list_unavailable_modules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101}
!99 = !DILocalVariable(name: "result", scope: !97, file: !1, line: 258, type: !51)
!100 = !DILocalVariable(name: "entry", scope: !97, file: !1, line: 260, type: !51)
!101 = !DILocalVariable(name: "chk", scope: !97, file: !1, line: 261, type: !51)
!102 = !DILocation(line: 258, column: 5, scope: !97)
!103 = !DILocation(line: 258, scope: !97)
!104 = !DILocation(line: 259, column: 5, scope: !97)
!105 = !DILocation(line: 260, column: 9, scope: !97)
!106 = !DILocation(line: 260, scope: !97)
!107 = !DILocation(line: 261, column: 9, scope: !97)
!108 = !DILocation(line: 261, scope: !97)
!109 = !DILocation(line: 266, column: 5, scope: !97)
!110 = distinct !DISubprogram(name: "format_tier_error", linkageName: "format_tier_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112}
!112 = !DILocalVariable(name: "msg", scope: !110, file: !1, line: 278, type: !51)
!113 = !DILocation(line: 276, column: 9, scope: !110)
!114 = !DILocation(line: 278, column: 5, scope: !110)
!115 = !DILocation(line: 278, scope: !110)
!116 = !DILocation(line: 280, column: 13, scope: !110)
!117 = !DILocation(line: 281, column: 9, scope: !110)
!118 = !DILocation(line: 284, column: 13, scope: !110)
!119 = !DILocation(line: 285, column: 9, scope: !110)
!120 = !DILocation(line: 288, column: 13, scope: !110)
!121 = !DILocation(line: 289, column: 9, scope: !110)
!122 = !DILocation(line: 292, column: 13, scope: !110)
!123 = !DILocation(line: 293, column: 9, scope: !110)
!124 = !DILocation(line: 295, column: 9, scope: !110)
!125 = !DILocation(line: 296, column: 5, scope: !110)
