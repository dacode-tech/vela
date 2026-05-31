; ModuleID = 'bootstrap/stage2/src/runtime/safety/mmuless.vl'
source_filename = "bootstrap/stage2/src/runtime/safety/mmuless.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m7\00" }>
@.vstr.3 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"cortex_a53\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.7 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"null guard: base=0x00000000, no access\00" }>
@.vstr.8 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"stack guard: top of SRAM, no access\00" }>
@.vstr.9 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"flash: read+execute, no write\00" }>
@.vstr.10 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"SRAM: read+write, no execute\00" }>
@.vstr.11 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"peripheral: privileged access only\00" }>
@.vstr.12 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unknown region\00" }>
@.vstr.13 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"MPU region size must be >= 32 bytes\00" }>
@.vstr.14 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"MPU region size must be power of 2\00" }>
@.vstr.15 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"MPU region base must be aligned to size\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"PMP index must be non-negative\00" }>
@.vstr.18 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"PMP index must be < max entries\00" }>
@.vstr.19 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"NAPOT mode requires minimum size of 8 bytes\00" }>
@.vstr.20 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"NAPOT mode requires power-of-2 size\00" }>
@.vstr.21 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"NAPOT mode requires base aligned to size\00" }>
@.vstr.22 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"NA4 mode requires size of exactly 4 bytes\00" }>
@.vstr.23 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"NA4 mode requires 4-byte aligned base\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"MPU\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"PMP\00" }>
@.vstr.28 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"TrustZone-M\00" }>
@.vstr.29 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"CHERI\00" }>
@.vstr.30 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"no-access\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"read-only\00" }>
@.vstr.32 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"read-write\00" }>
@.vstr.33 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"read-execute\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"privileged\00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"null-guard\00" }>
@.vstr.36 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"stack-guard\00" }>
@.vstr.37 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"flash\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"SRAM\00" }>
@.vstr.39 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"peripheral\00" }>
@.vstr.40 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"external-RAM\00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"DMA-buffer\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"off\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"TOR\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"NA4\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"NAPOT\00" }>

define i64 @ProtectionHardware.ProtHwNone() {
entry:
  ret i64 0
}

define i64 @ProtectionHardware.ProtHwMpu() {
entry:
  ret i64 1
}

define i64 @ProtectionHardware.ProtHwPmp() {
entry:
  ret i64 2
}

define i64 @ProtectionHardware.ProtHwTrustZone() {
entry:
  ret i64 3
}

define i64 @ProtectionHardware.ProtHwCheri() {
entry:
  ret i64 4
}

define i64 @RegionAccess.RegionNoAccess() {
entry:
  ret i64 0
}

define i64 @RegionAccess.RegionReadOnly() {
entry:
  ret i64 1
}

define i64 @RegionAccess.RegionReadWrite() {
entry:
  ret i64 2
}

define i64 @RegionAccess.RegionReadExecute() {
entry:
  ret i64 3
}

define i64 @RegionAccess.RegionPrivileged() {
entry:
  ret i64 4
}

define i64 @MpuRegionType.MpuNull() {
entry:
  ret i64 0
}

define i64 @MpuRegionType.MpuStack() {
entry:
  ret i64 1
}

define i64 @MpuRegionType.MpuFlash() {
entry:
  ret i64 2
}

define i64 @MpuRegionType.MpuSram() {
entry:
  ret i64 3
}

define i64 @MpuRegionType.MpuPeripheral() {
entry:
  ret i64 4
}

define i64 @MpuRegionType.MpuExtRam() {
entry:
  ret i64 5
}

define i64 @MpuRegionType.MpuDma() {
entry:
  ret i64 6
}

define i64 @PmpAddressMode.PmpOff() {
entry:
  ret i64 0
}

define i64 @PmpAddressMode.PmpTor() {
entry:
  ret i64 1
}

define i64 @PmpAddressMode.PmpNa4() {
entry:
  ret i64 2
}

define i64 @PmpAddressMode.PmpNapot() {
entry:
  ret i64 3
}

define i64 @MpuRegion.__field_get_region_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %region_type = load i64, ptr %f.ptr, align 8
  ret i64 %region_type
}

define i64 @MpuRegion.__field_set_region_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @MpuRegion.__field_set_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @MpuRegion.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_access(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %access = load i64, ptr %f.ptr, align 8
  ret i64 %access
}

define i64 @MpuRegion.__field_set_access(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_is_cacheable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_cacheable = load i64, ptr %f.ptr, align 8
  ret i64 %is_cacheable
}

define i64 @MpuRegion.__field_set_is_cacheable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_is_bufferable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %is_bufferable = load i64, ptr %f.ptr, align 8
  ret i64 %is_bufferable
}

define i64 @MpuRegion.__field_set_is_bufferable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_is_shareable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %is_shareable = load i64, ptr %f.ptr, align 8
  ret i64 %is_shareable
}

define i64 @MpuRegion.__field_set_is_shareable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @PmpEntry.__field_set_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @PmpEntry.__field_set_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @PmpEntry.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %mode = load i64, ptr %f.ptr, align 8
  ret i64 %mode
}

define i64 @PmpEntry.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_access(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %access = load i64, ptr %f.ptr, align 8
  ret i64 %access
}

define i64 @PmpEntry.__field_set_access(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_is_locked(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %is_locked = load i64, ptr %f.ptr, align 8
  ret i64 %is_locked
}

define i64 @PmpEntry.__field_set_is_locked(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_hardware(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %hardware = load i64, ptr %f.ptr, align 8
  ret i64 %hardware
}

define i64 @SafetyConfig.__field_set_hardware(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_max_regions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_regions = load i64, ptr %f.ptr, align 8
  ret i64 %max_regions
}

define i64 @SafetyConfig.__field_set_max_regions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_num_configured(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %num_configured = load i64, ptr %f.ptr, align 8
  ret i64 %num_configured
}

define i64 @SafetyConfig.__field_set_num_configured(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_bounds_check_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %bounds_check_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %bounds_check_enabled
}

define i64 @SafetyConfig.__field_set_bounds_check_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_stack_canary_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %stack_canary_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %stack_canary_enabled
}

define i64 @SafetyConfig.__field_set_stack_canary_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_null_guard_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %null_guard_size = load i64, ptr %f.ptr, align 8
  ret i64 %null_guard_size
}

define i64 @SafetyConfig.__field_set_null_guard_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_stack_guard_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %stack_guard_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_guard_size
}

define i64 @SafetyConfig.__field_set_stack_guard_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_trustzone_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %trustzone_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %trustzone_enabled
}

define i64 @SafetyConfig.__field_set_trustzone_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_cheri_available(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %cheri_available = load i64, ptr %f.ptr, align 8
  ret i64 %cheri_available
}

define i64 @SafetyConfig.__field_set_cheri_available(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier1_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %tier1_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier1_active
}

define i64 @SafetyTierInfo.__field_set_tier1_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier2_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %tier2_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier2_active
}

define i64 @SafetyTierInfo.__field_set_tier2_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier3_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %tier3_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier3_active
}

define i64 @SafetyTierInfo.__field_set_tier3_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier4_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %tier4_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier4_active
}

define i64 @SafetyTierInfo.__field_set_tier4_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_estimated_overhead_pct(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %estimated_overhead_pct = load i64, ptr %f.ptr, align 8
  ret i64 %estimated_overhead_pct
}

define i64 @SafetyTierInfo.__field_set_estimated_overhead_pct(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_safety_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 1, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 1, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 256, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 64, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 0, ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 0, ptr %field8, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @safety_config_for_arch(i64 %0) !dbg !6 {
entry:
  %arch_name = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %arch_name, align 8, !dbg !5
  %cfg = alloca i64, align 8, !dbg !10
  %call = call i64 @new_safety_config(), !dbg !10
  store i64 %call, ptr %cfg, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %cfg, !8, !DIExpression(), !15)
  %arch_name1 = load i64, ptr %arch_name, align 8, !dbg !10, !tbaa !11
  %streq = call i64 @str_eq(i64 %arch_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !10
  %cond = trunc i64 %streq to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !16, !tbaa !11
  %s.ptr = inttoptr i64 %cfg2 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  store i64 0, ptr %field, align 8, !dbg !16
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !17, !tbaa !11
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !17
  store i64 0, ptr %field5, align 8, !dbg !17
  %cfg6 = load i64, ptr %cfg, align 8, !dbg !18, !tbaa !11
  ret i64 %cfg6, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %arch_name7 = load i64, ptr %arch_name, align 8, !dbg !18, !tbaa !11
  %streq8 = call i64 @str_eq(i64 %arch_name7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !18
  %cond9 = trunc i64 %streq8 to i1, !dbg !18
  br i1 %cond9, label %then10, label %else11, !dbg !18

then10:                                           ; preds = %merge
  %cfg13 = load i64, ptr %cfg, align 8, !dbg !19, !tbaa !11
  %s.ptr14 = inttoptr i64 %cfg13 to ptr, !dbg !19
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !19
  store i64 1, ptr %field15, align 8, !dbg !19
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !20, !tbaa !11
  %s.ptr17 = inttoptr i64 %cfg16 to ptr, !dbg !20
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !20
  store i64 8, ptr %field18, align 8, !dbg !20
  %cfg19 = load i64, ptr %cfg, align 8, !dbg !21, !tbaa !11
  ret i64 %cfg19, !dbg !21

else11:                                           ; preds = %merge
  br label %merge12, !dbg !21

merge12:                                          ; preds = %else11
  %arch_name20 = load i64, ptr %arch_name, align 8, !dbg !21, !tbaa !11
  %streq21 = call i64 @str_eq(i64 %arch_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !21
  %cond22 = trunc i64 %streq21 to i1, !dbg !21
  br i1 %cond22, label %then23, label %else24, !dbg !21

then23:                                           ; preds = %merge12
  %cfg26 = load i64, ptr %cfg, align 8, !dbg !22, !tbaa !11
  %s.ptr27 = inttoptr i64 %cfg26 to ptr, !dbg !22
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !22
  store i64 1, ptr %field28, align 8, !dbg !22
  %cfg29 = load i64, ptr %cfg, align 8, !dbg !23, !tbaa !11
  %s.ptr30 = inttoptr i64 %cfg29 to ptr, !dbg !23
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !23
  store i64 8, ptr %field31, align 8, !dbg !23
  %cfg32 = load i64, ptr %cfg, align 8, !dbg !24, !tbaa !11
  ret i64 %cfg32, !dbg !24

else24:                                           ; preds = %merge12
  br label %merge25, !dbg !24

merge25:                                          ; preds = %else24
  %arch_name33 = load i64, ptr %arch_name, align 8, !dbg !24, !tbaa !11
  %streq34 = call i64 @str_eq(i64 %arch_name33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !24
  %cond35 = trunc i64 %streq34 to i1, !dbg !24
  br i1 %cond35, label %then36, label %else37, !dbg !24

then36:                                           ; preds = %merge25
  %cfg39 = load i64, ptr %cfg, align 8, !dbg !25, !tbaa !11
  %s.ptr40 = inttoptr i64 %cfg39 to ptr, !dbg !25
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !25
  store i64 0, ptr %field41, align 8, !dbg !25
  %cfg42 = load i64, ptr %cfg, align 8, !dbg !26, !tbaa !11
  %s.ptr43 = inttoptr i64 %cfg42 to ptr, !dbg !26
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !26
  store i64 0, ptr %field44, align 8, !dbg !26
  %cfg45 = load i64, ptr %cfg, align 8, !dbg !27, !tbaa !11
  ret i64 %cfg45, !dbg !27

else37:                                           ; preds = %merge25
  br label %merge38, !dbg !27

merge38:                                          ; preds = %else37
  %arch_name46 = load i64, ptr %arch_name, align 8, !dbg !27, !tbaa !11
  %streq47 = call i64 @str_eq(i64 %arch_name46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !27
  %cond48 = trunc i64 %streq47 to i1, !dbg !27
  br i1 %cond48, label %then49, label %else50, !dbg !27

then49:                                           ; preds = %merge38
  %cfg52 = load i64, ptr %cfg, align 8, !dbg !28, !tbaa !11
  %s.ptr53 = inttoptr i64 %cfg52 to ptr, !dbg !28
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !28
  store i64 2, ptr %field54, align 8, !dbg !28
  %cfg55 = load i64, ptr %cfg, align 8, !dbg !29, !tbaa !11
  %s.ptr56 = inttoptr i64 %cfg55 to ptr, !dbg !29
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !29
  store i64 16, ptr %field57, align 8, !dbg !29
  %cfg58 = load i64, ptr %cfg, align 8, !dbg !30, !tbaa !11
  ret i64 %cfg58, !dbg !30

else50:                                           ; preds = %merge38
  br label %merge51, !dbg !30

merge51:                                          ; preds = %else50
  %arch_name59 = load i64, ptr %arch_name, align 8, !dbg !30, !tbaa !11
  %streq60 = call i64 @str_eq(i64 %arch_name59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !30
  %cond61 = trunc i64 %streq60 to i1, !dbg !30
  br i1 %cond61, label %then62, label %else63, !dbg !30

then62:                                           ; preds = %merge51
  %cfg65 = load i64, ptr %cfg, align 8, !dbg !31, !tbaa !11
  %s.ptr66 = inttoptr i64 %cfg65 to ptr, !dbg !31
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !31
  store i64 2, ptr %field67, align 8, !dbg !31
  %cfg68 = load i64, ptr %cfg, align 8, !dbg !32, !tbaa !11
  %s.ptr69 = inttoptr i64 %cfg68 to ptr, !dbg !32
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 1, !dbg !32
  store i64 16, ptr %field70, align 8, !dbg !32
  %cfg71 = load i64, ptr %cfg, align 8, !dbg !33, !tbaa !11
  ret i64 %cfg71, !dbg !33

else63:                                           ; preds = %merge51
  br label %merge64, !dbg !33

merge64:                                          ; preds = %else63
  %arch_name72 = load i64, ptr %arch_name, align 8, !dbg !33, !tbaa !11
  %streq73 = call i64 @str_eq(i64 %arch_name72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !33
  %cond74 = trunc i64 %streq73 to i1, !dbg !33
  br i1 %cond74, label %then75, label %else76, !dbg !33

then75:                                           ; preds = %merge64
  %cfg78 = load i64, ptr %cfg, align 8, !dbg !34, !tbaa !11
  %s.ptr79 = inttoptr i64 %cfg78 to ptr, !dbg !34
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 0, !dbg !34
  store i64 0, ptr %field80, align 8, !dbg !34
  %cfg81 = load i64, ptr %cfg, align 8, !dbg !35, !tbaa !11
  %s.ptr82 = inttoptr i64 %cfg81 to ptr, !dbg !35
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 1, !dbg !35
  store i64 0, ptr %field83, align 8, !dbg !35
  %cfg84 = load i64, ptr %cfg, align 8, !dbg !36, !tbaa !11
  %s.ptr85 = inttoptr i64 %cfg84 to ptr, !dbg !36
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 5, !dbg !36
  store i64 0, ptr %field86, align 8, !dbg !36
  %cfg87 = load i64, ptr %cfg, align 8, !dbg !37, !tbaa !11
  ret i64 %cfg87, !dbg !37

else76:                                           ; preds = %merge64
  br label %merge77, !dbg !37

merge77:                                          ; preds = %else76
  %cfg88 = load i64, ptr %cfg, align 8, !dbg !38, !tbaa !11
  ret i64 %cfg88, !dbg !38
}

declare i64 @str_eq(i64, i64)

define i64 @new_mpu_region() !dbg !39 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 0, ptr %field, align 8, !dbg !40
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 0, ptr %field1, align 8, !dbg !40
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !40
  store i64 0, ptr %field2, align 8, !dbg !40
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !40
  store i64 0, ptr %field3, align 8, !dbg !40
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !40
  store i64 0, ptr %field4, align 8, !dbg !40
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !40
  store i64 0, ptr %field5, align 8, !dbg !40
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !40
  store i64 0, ptr %field6, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  ret i64 %struct.i64, !dbg !40
}

define i64 @new_pmp_entry() !dbg !41 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 0, ptr %field, align 8, !dbg !42
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 0, ptr %field1, align 8, !dbg !42
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !42
  store i64 0, ptr %field2, align 8, !dbg !42
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !42
  store i64 0, ptr %field3, align 8, !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !42
  store i64 0, ptr %field4, align 8, !dbg !42
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !42
  store i64 0, ptr %field5, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  ret i64 %struct.i64, !dbg !42
}

define i64 @mpu_region_new(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !43 {
entry:
  %region_type = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %region_type, align 8, !dbg !42
  %base = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %base, align 8, !dbg !42
  %size = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %size, align 8, !dbg !42
  %access = alloca i64, align 8, !dbg !42
  store i64 %3, ptr %access, align 8, !dbg !42
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %region_type1 = load i64, ptr %region_type, align 8, !dbg !44, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 %region_type1, ptr %field, align 8, !dbg !44
  %base2 = load i64, ptr %base, align 8, !dbg !44, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 %base2, ptr %field3, align 8, !dbg !44
  %size4 = load i64, ptr %size, align 8, !dbg !44, !tbaa !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !44
  store i64 %size4, ptr %field5, align 8, !dbg !44
  %access6 = load i64, ptr %access, align 8, !dbg !44, !tbaa !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !44
  store i64 %access6, ptr %field7, align 8, !dbg !44
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !44
  store i64 0, ptr %field8, align 8, !dbg !44
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !44
  store i64 0, ptr %field9, align 8, !dbg !44
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !44
  store i64 0, ptr %field10, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  ret i64 %struct.i64, !dbg !44
}

define i64 @pmp_entry_new(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !45 {
entry:
  %index = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %index, align 8, !dbg !44
  %base = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %base, align 8, !dbg !44
  %size = alloca i64, align 8, !dbg !44
  store i64 %2, ptr %size, align 8, !dbg !44
  %mode = alloca i64, align 8, !dbg !44
  store i64 %3, ptr %mode, align 8, !dbg !44
  %access = alloca i64, align 8, !dbg !44
  store i64 %4, ptr %access, align 8, !dbg !44
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !46
  %index1 = load i64, ptr %index, align 8, !dbg !46, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !46
  store i64 %index1, ptr %field, align 8, !dbg !46
  %base2 = load i64, ptr %base, align 8, !dbg !46, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !46
  store i64 %base2, ptr %field3, align 8, !dbg !46
  %size4 = load i64, ptr %size, align 8, !dbg !46, !tbaa !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !46
  store i64 %size4, ptr %field5, align 8, !dbg !46
  %mode6 = load i64, ptr %mode, align 8, !dbg !46, !tbaa !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !46
  store i64 %mode6, ptr %field7, align 8, !dbg !46
  %access8 = load i64, ptr %access, align 8, !dbg !46, !tbaa !11
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !46
  store i64 %access8, ptr %field9, align 8, !dbg !46
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !46
  store i64 0, ptr %field10, align 8, !dbg !46
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !46
  ret i64 %struct.i64, !dbg !46
}

define i64 @is_power_of_2(i64 %0) !dbg !47 {
entry:
  %n = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %n, align 8, !dbg !46
  %n1 = load i64, ptr %n, align 8, !dbg !46, !tbaa !11
  %le = icmp sle i64 %n1, 0, !dbg !46
  %le.i64 = zext i1 %le to i64, !dbg !46
  %cond = trunc i64 %le.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i64 0, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !49, !tbaa !11
  %n3 = load i64, ptr %n, align 8, !dbg !49, !tbaa !11
  %sub = sub i64 %n3, 1, !dbg !49
  %and = and i64 %n2, %sub, !dbg !49
  %eq = icmp eq i64 %and, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  ret i64 %eq.i64, !dbg !49
}

define internal i64 @prot_hw_is_mpu(i64 %0) !dbg !50 {
entry:
  %hw = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %hw, align 8, !dbg !49
  %hw1 = load i64, ptr %hw, align 8, !dbg !49, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !49
  store i64 0, ptr %match.res, align 8, !dbg !49
  %tag = and i64 %hw1, 255, !dbg !49
  %match.cmp = icmp eq i64 %tag, 1, !dbg !49
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !49

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !51
  ret i64 %match.val, !dbg !51

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !52

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !52

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !51
}

define internal i64 @prot_hw_is_pmp(i64 %0) !dbg !53 {
entry:
  %hw = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %hw, align 8, !dbg !51
  %hw1 = load i64, ptr %hw, align 8, !dbg !51, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %hw1, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 2, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !54
  ret i64 %match.val, !dbg !54

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !55

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !55

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !54
}

define internal i64 @prot_hw_is_trustzone(i64 %0) !dbg !56 {
entry:
  %hw = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %hw, align 8, !dbg !54
  %hw1 = load i64, ptr %hw, align 8, !dbg !54, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !54
  store i64 0, ptr %match.res, align 8, !dbg !54
  %tag = and i64 %hw1, 255, !dbg !54
  %match.cmp = icmp eq i64 %tag, 3, !dbg !54
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !54

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  ret i64 %match.val, !dbg !57

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !58

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !58

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !57
}

define internal i64 @prot_hw_is_cheri(i64 %0) !dbg !59 {
entry:
  %hw = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %hw, align 8, !dbg !57
  %hw1 = load i64, ptr %hw, align 8, !dbg !57, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !57
  store i64 0, ptr %match.res, align 8, !dbg !57
  %tag = and i64 %hw1, 255, !dbg !57
  %match.cmp = icmp eq i64 %tag, 4, !dbg !57
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !57

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !60
  ret i64 %match.val, !dbg !60

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !61

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !61

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !60
}

define internal i64 @pmp_mode_is_napot(i64 %0) !dbg !62 {
entry:
  %m = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %m, align 8, !dbg !60
  %m1 = load i64, ptr %m, align 8, !dbg !60, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res, align 8, !dbg !60
  %tag = and i64 %m1, 255, !dbg !60
  %match.cmp = icmp eq i64 %tag, 3, !dbg !60
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !60

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !63
  ret i64 %match.val, !dbg !63

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !64

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !64

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !63
}

define internal i64 @pmp_mode_is_na4(i64 %0) !dbg !65 {
entry:
  %m = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %m, align 8, !dbg !63
  %m1 = load i64, ptr %m, align 8, !dbg !63, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !63
  store i64 0, ptr %match.res, align 8, !dbg !63
  %tag = and i64 %m1, 255, !dbg !63
  %match.cmp = icmp eq i64 %tag, 2, !dbg !63
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !63

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !66
  ret i64 %match.val, !dbg !66

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !67

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !67

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !66
}

define i64 @standard_mpu_layout(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !68 {
entry:
  %sram_base = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %sram_base, align 8, !dbg !66
  %sram_size = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %sram_size, align 8, !dbg !66
  %flash_base = alloca i64, align 8, !dbg !66
  store i64 %2, ptr %flash_base, align 8, !dbg !66
  %flash_size = alloca i64, align 8, !dbg !66
  store i64 %3, ptr %flash_size, align 8, !dbg !66
  ret i64 5, !dbg !69
}

define i64 @mpu_region_description(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !70 {
entry:
  %index = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %index, align 8, !dbg !69
  %sram_base = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %sram_base, align 8, !dbg !69
  %sram_size = alloca i64, align 8, !dbg !69
  store i64 %2, ptr %sram_size, align 8, !dbg !69
  %flash_base = alloca i64, align 8, !dbg !69
  store i64 %3, ptr %flash_base, align 8, !dbg !69
  %flash_size = alloca i64, align 8, !dbg !69
  store i64 %4, ptr %flash_size, align 8, !dbg !69
  %index1 = load i64, ptr %index, align 8, !dbg !69, !tbaa !11
  %eq = icmp eq i64 %index1, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !71, !tbaa !11
  %eq3 = icmp eq i64 %index2, 1, !dbg !71
  %eq.i644 = zext i1 %eq3 to i64, !dbg !71
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !71
  br i1 %cond5, label %then6, label %else7, !dbg !71

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !72

else7:                                            ; preds = %merge
  br label %merge8, !dbg !72

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !72, !tbaa !11
  %eq10 = icmp eq i64 %index9, 2, !dbg !72
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !72
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !72
  br i1 %cond12, label %then13, label %else14, !dbg !72

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !73

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !73

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !73, !tbaa !11
  %eq17 = icmp eq i64 %index16, 3, !dbg !73
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !73
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !73
  br i1 %cond19, label %then20, label %else21, !dbg !73

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !74

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !74

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !74, !tbaa !11
  %eq24 = icmp eq i64 %index23, 4, !dbg !74
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !74
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !74
  br i1 %cond26, label %then27, label %else28, !dbg !74

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !75

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !75

merge29:                                          ; preds = %else28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !76
}

define i64 @validate_mpu_region(i64 %0) !dbg !77 {
entry:
  %region = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %region, align 8, !dbg !76
  %region1 = load i64, ptr %region, align 8, !dbg !76, !tbaa !11
  %s.ptr = inttoptr i64 %region1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !76
  %size = load i64, ptr %field, align 8, !dbg !76
  %lt = icmp slt i64 %size, 32, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %region2 = load i64, ptr %region, align 8, !dbg !78, !tbaa !11
  %s.ptr3 = inttoptr i64 %region2 to ptr, !dbg !78
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !78
  %size5 = load i64, ptr %field4, align 8, !dbg !78
  %call = call i64 @is_power_of_2(i64 %size5), !dbg !78
  %not.cmp = icmp eq i64 %call, 0, !dbg !78
  %not = zext i1 %not.cmp to i64, !dbg !78
  %cond6 = trunc i64 %not to i1, !dbg !78
  br i1 %cond6, label %then7, label %else8, !dbg !78

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !79

else8:                                            ; preds = %merge
  br label %merge9, !dbg !79

merge9:                                           ; preds = %else8
  %region10 = load i64, ptr %region, align 8, !dbg !79, !tbaa !11
  %s.ptr11 = inttoptr i64 %region10 to ptr, !dbg !79
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !79
  %base = load i64, ptr %field12, align 8, !dbg !79
  %region13 = load i64, ptr %region, align 8, !dbg !79, !tbaa !11
  %s.ptr14 = inttoptr i64 %region13 to ptr, !dbg !79
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !79
  %size16 = load i64, ptr %field15, align 8, !dbg !79
  %sub = sub i64 %size16, 1, !dbg !79
  %and = and i64 %base, %sub, !dbg !79
  %ne = icmp ne i64 %and, 0, !dbg !79
  %ne.i64 = zext i1 %ne to i64, !dbg !79
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !79
  br i1 %cond17, label %then18, label %else19, !dbg !79

then18:                                           ; preds = %merge9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !80

else19:                                           ; preds = %merge9
  br label %merge20, !dbg !80

merge20:                                          ; preds = %else19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !81
}

define i64 @standard_pmp_layout(i64 %0, i64 %1) !dbg !82 {
entry:
  %sram_base = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %sram_base, align 8, !dbg !81
  %sram_size = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %sram_size, align 8, !dbg !81
  ret i64 4, !dbg !83
}

define i64 @validate_pmp_entry(i64 %0, i64 %1) !dbg !84 {
entry:
  %entry1 = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %entry1, align 8, !dbg !83
  %max_entries = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %max_entries, align 8, !dbg !83
  %entry2 = load i64, ptr %entry1, align 8, !dbg !83, !tbaa !11
  %s.ptr = inttoptr i64 %entry2 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !83
  %index = load i64, ptr %field, align 8, !dbg !83
  %lt = icmp slt i64 %index, 0, !dbg !83
  %lt.i64 = zext i1 %lt to i64, !dbg !83
  %cond = trunc i64 %lt.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %entry3 = load i64, ptr %entry1, align 8, !dbg !85, !tbaa !11
  %s.ptr4 = inttoptr i64 %entry3 to ptr, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !85
  %index6 = load i64, ptr %field5, align 8, !dbg !85
  %max_entries7 = load i64, ptr %max_entries, align 8, !dbg !85, !tbaa !11
  %ge = icmp sge i64 %index6, %max_entries7, !dbg !85
  %ge.i64 = zext i1 %ge to i64, !dbg !85
  %cond8 = trunc i64 %ge.i64 to i1, !dbg !85
  br i1 %cond8, label %then9, label %else10, !dbg !85

then9:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !86

else10:                                           ; preds = %merge
  br label %merge11, !dbg !86

merge11:                                          ; preds = %else10
  %entry12 = load i64, ptr %entry1, align 8, !dbg !86, !tbaa !11
  %s.ptr13 = inttoptr i64 %entry12 to ptr, !dbg !86
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !86
  %mode = load i64, ptr %field14, align 8, !dbg !86
  %call = call i64 @pmp_mode_is_napot(i64 %mode), !dbg !86
  %cond15 = trunc i64 %call to i1, !dbg !86
  br i1 %cond15, label %then16, label %else17, !dbg !86

then16:                                           ; preds = %merge11
  %entry19 = load i64, ptr %entry1, align 8, !dbg !86, !tbaa !11
  %s.ptr20 = inttoptr i64 %entry19 to ptr, !dbg !86
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !86
  %size = load i64, ptr %field21, align 8, !dbg !86
  %lt22 = icmp slt i64 %size, 8, !dbg !86
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !86
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !86
  br i1 %cond24, label %then25, label %else26, !dbg !86

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !87

merge18:                                          ; preds = %else17, %merge47
  %ifval = phi i64 [ 0, %merge47 ], [ 0, %else17 ], !dbg !87
  %entry48 = load i64, ptr %entry1, align 8, !dbg !87, !tbaa !11
  %s.ptr49 = inttoptr i64 %entry48 to ptr, !dbg !87
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !87
  %mode51 = load i64, ptr %field50, align 8, !dbg !87
  %call52 = call i64 @pmp_mode_is_na4(i64 %mode51), !dbg !87
  %cond53 = trunc i64 %call52 to i1, !dbg !87
  br i1 %cond53, label %then54, label %else55, !dbg !87

then25:                                           ; preds = %then16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !88

else26:                                           ; preds = %then16
  br label %merge27, !dbg !88

merge27:                                          ; preds = %else26
  %entry28 = load i64, ptr %entry1, align 8, !dbg !88, !tbaa !11
  %s.ptr29 = inttoptr i64 %entry28 to ptr, !dbg !88
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !88
  %size31 = load i64, ptr %field30, align 8, !dbg !88
  %call32 = call i64 @is_power_of_2(i64 %size31), !dbg !88
  %not.cmp = icmp eq i64 %call32, 0, !dbg !88
  %not = zext i1 %not.cmp to i64, !dbg !88
  %cond33 = trunc i64 %not to i1, !dbg !88
  br i1 %cond33, label %then34, label %else35, !dbg !88

then34:                                           ; preds = %merge27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !89

else35:                                           ; preds = %merge27
  br label %merge36, !dbg !89

merge36:                                          ; preds = %else35
  %entry37 = load i64, ptr %entry1, align 8, !dbg !89, !tbaa !11
  %s.ptr38 = inttoptr i64 %entry37 to ptr, !dbg !89
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !89
  %base = load i64, ptr %field39, align 8, !dbg !89
  %entry40 = load i64, ptr %entry1, align 8, !dbg !89, !tbaa !11
  %s.ptr41 = inttoptr i64 %entry40 to ptr, !dbg !89
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !89
  %size43 = load i64, ptr %field42, align 8, !dbg !89
  %sub = sub i64 %size43, 1, !dbg !89
  %and = and i64 %base, %sub, !dbg !89
  %ne = icmp ne i64 %and, 0, !dbg !89
  %ne.i64 = zext i1 %ne to i64, !dbg !89
  %cond44 = trunc i64 %ne.i64 to i1, !dbg !89
  br i1 %cond44, label %then45, label %else46, !dbg !89

then45:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !87

else46:                                           ; preds = %merge36
  br label %merge47, !dbg !87

merge47:                                          ; preds = %else46
  br label %merge18, !dbg !87

then54:                                           ; preds = %merge18
  %entry57 = load i64, ptr %entry1, align 8, !dbg !87, !tbaa !11
  %s.ptr58 = inttoptr i64 %entry57 to ptr, !dbg !87
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !87
  %size60 = load i64, ptr %field59, align 8, !dbg !87
  %ne61 = icmp ne i64 %size60, 4, !dbg !87
  %ne.i6462 = zext i1 %ne61 to i64, !dbg !87
  %cond63 = trunc i64 %ne.i6462 to i1, !dbg !87
  br i1 %cond63, label %then64, label %else65, !dbg !87

else55:                                           ; preds = %merge18
  br label %merge56, !dbg !90

merge56:                                          ; preds = %else55, %merge77
  %ifval78 = phi i64 [ 0, %merge77 ], [ 0, %else55 ], !dbg !90
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !91

then64:                                           ; preds = %then54
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !92

else65:                                           ; preds = %then54
  br label %merge66, !dbg !92

merge66:                                          ; preds = %else65
  %entry67 = load i64, ptr %entry1, align 8, !dbg !92, !tbaa !11
  %s.ptr68 = inttoptr i64 %entry67 to ptr, !dbg !92
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 1, !dbg !92
  %base70 = load i64, ptr %field69, align 8, !dbg !92
  %and71 = and i64 %base70, 3, !dbg !92
  %ne72 = icmp ne i64 %and71, 0, !dbg !92
  %ne.i6473 = zext i1 %ne72 to i64, !dbg !92
  %cond74 = trunc i64 %ne.i6473 to i1, !dbg !92
  br i1 %cond74, label %then75, label %else76, !dbg !92

then75:                                           ; preds = %merge66
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !90

else76:                                           ; preds = %merge66
  br label %merge77, !dbg !90

merge77:                                          ; preds = %else76
  br label %merge56, !dbg !90
}

define i64 @safety_tiers_for_config(i64 %0) !dbg !93 {
entry:
  %config = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %config, align 8, !dbg !91
  %tier3 = alloca i64, align 8, !dbg !98
  store i64 0, ptr %tier3, align 8, !dbg !98, !tbaa !11
    #dbg_declare(ptr %tier3, !95, !DIExpression(), !99)
  %config1 = load i64, ptr %config, align 8, !dbg !98, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !98
  %hardware = load i64, ptr %field, align 8, !dbg !98
  %call = call i64 @prot_hw_is_mpu(i64 %hardware), !dbg !98
  %cond = trunc i64 %call to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  store i64 1, ptr %tier3, align 8, !dbg !100, !tbaa !11
  br label %merge, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !100
  %config2 = load i64, ptr %config, align 8, !dbg !100, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !100
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !100
  %hardware5 = load i64, ptr %field4, align 8, !dbg !100
  %call6 = call i64 @prot_hw_is_pmp(i64 %hardware5), !dbg !100
  %cond7 = trunc i64 %call6 to i1, !dbg !100
  br i1 %cond7, label %then8, label %else9, !dbg !100

then8:                                            ; preds = %merge
  store i64 1, ptr %tier3, align 8, !dbg !101, !tbaa !11
  br label %merge10, !dbg !101

else9:                                            ; preds = %merge
  br label %merge10, !dbg !101

merge10:                                          ; preds = %else9, %then8
  %ifval11 = phi i64 [ 1, %then8 ], [ 0, %else9 ], !dbg !101
  %config12 = load i64, ptr %config, align 8, !dbg !101, !tbaa !11
  %s.ptr13 = inttoptr i64 %config12 to ptr, !dbg !101
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !101
  %hardware15 = load i64, ptr %field14, align 8, !dbg !101
  %call16 = call i64 @prot_hw_is_trustzone(i64 %hardware15), !dbg !101
  %cond17 = trunc i64 %call16 to i1, !dbg !101
  br i1 %cond17, label %then18, label %else19, !dbg !101

then18:                                           ; preds = %merge10
  store i64 1, ptr %tier3, align 8, !dbg !102, !tbaa !11
  br label %merge20, !dbg !102

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !102

merge20:                                          ; preds = %else19, %then18
  %ifval21 = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !102
  %tier4 = alloca i64, align 8, !dbg !103
  %config22 = load i64, ptr %config, align 8, !dbg !103, !tbaa !11
  %s.ptr23 = inttoptr i64 %config22 to ptr, !dbg !103
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !103
  %hardware25 = load i64, ptr %field24, align 8, !dbg !103
  %call26 = call i64 @prot_hw_is_cheri(i64 %hardware25), !dbg !103
  store i64 %call26, ptr %tier4, align 8, !dbg !103, !tbaa !11
    #dbg_declare(ptr %tier4, !96, !DIExpression(), !104)
  %overhead = alloca i64, align 8, !dbg !105
  store i64 2, ptr %overhead, align 8, !dbg !105, !tbaa !11
    #dbg_declare(ptr %overhead, !97, !DIExpression(), !106)
  %config27 = load i64, ptr %config, align 8, !dbg !105, !tbaa !11
  %s.ptr28 = inttoptr i64 %config27 to ptr, !dbg !105
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !105
  %bounds_check_enabled = load i64, ptr %field29, align 8, !dbg !105
  %cond30 = trunc i64 %bounds_check_enabled to i1, !dbg !105
  br i1 %cond30, label %then31, label %else32, !dbg !105

then31:                                           ; preds = %merge20
  %overhead34 = load i64, ptr %overhead, align 8, !dbg !107, !tbaa !11
  %add = add i64 %overhead34, 3, !dbg !107
  store i64 %add, ptr %overhead, align 8, !dbg !107, !tbaa !11
  br label %merge33, !dbg !107

else32:                                           ; preds = %merge20
  br label %merge33, !dbg !107

merge33:                                          ; preds = %else32, %then31
  %ifval35 = phi i64 [ %add, %then31 ], [ 0, %else32 ], !dbg !107
  %config36 = load i64, ptr %config, align 8, !dbg !107, !tbaa !11
  %s.ptr37 = inttoptr i64 %config36 to ptr, !dbg !107
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !107
  %stack_canary_enabled = load i64, ptr %field38, align 8, !dbg !107
  %cond39 = trunc i64 %stack_canary_enabled to i1, !dbg !107
  br i1 %cond39, label %then40, label %else41, !dbg !107

then40:                                           ; preds = %merge33
  %overhead43 = load i64, ptr %overhead, align 8, !dbg !108, !tbaa !11
  %add44 = add i64 %overhead43, 1, !dbg !108
  store i64 %add44, ptr %overhead, align 8, !dbg !108, !tbaa !11
  br label %merge42, !dbg !108

else41:                                           ; preds = %merge33
  br label %merge42, !dbg !108

merge42:                                          ; preds = %else41, %then40
  %ifval45 = phi i64 [ %add44, %then40 ], [ 0, %else41 ], !dbg !108
  %tier346 = load i64, ptr %tier3, align 8, !dbg !108, !tbaa !11
  %cond47 = trunc i64 %tier346 to i1, !dbg !108
  br i1 %cond47, label %then48, label %else49, !dbg !108

then48:                                           ; preds = %merge42
  %overhead51 = load i64, ptr %overhead, align 8, !dbg !109, !tbaa !11
  %add52 = add i64 %overhead51, 1, !dbg !109
  store i64 %add52, ptr %overhead, align 8, !dbg !109, !tbaa !11
  br label %merge50, !dbg !109

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !109

merge50:                                          ; preds = %else49, %then48
  %ifval53 = phi i64 [ %add52, %then48 ], [ 0, %else49 ], !dbg !109
  %tier454 = load i64, ptr %tier4, align 8, !dbg !109, !tbaa !11
  %cond55 = trunc i64 %tier454 to i1, !dbg !109
  br i1 %cond55, label %then56, label %else57, !dbg !109

then56:                                           ; preds = %merge50
  %overhead59 = load i64, ptr %overhead, align 8, !dbg !110, !tbaa !11
  %add60 = add i64 %overhead59, 2, !dbg !110
  store i64 %add60, ptr %overhead, align 8, !dbg !110, !tbaa !11
  br label %merge58, !dbg !110

else57:                                           ; preds = %merge50
  br label %merge58, !dbg !110

merge58:                                          ; preds = %else57, %then56
  %ifval61 = phi i64 [ %add60, %then56 ], [ 0, %else57 ], !dbg !110
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %config62 = load i64, ptr %config, align 8, !dbg !111, !tbaa !11
  %s.ptr63 = inttoptr i64 %config62 to ptr, !dbg !111
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 3, !dbg !111
  %bounds_check_enabled65 = load i64, ptr %field64, align 8, !dbg !111
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !111
  store i64 %bounds_check_enabled65, ptr %field66, align 8, !dbg !111
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !111
  store i64 1, ptr %field67, align 8, !dbg !111
  %tier368 = load i64, ptr %tier3, align 8, !dbg !111, !tbaa !11
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !111
  store i64 %tier368, ptr %field69, align 8, !dbg !111
  %tier470 = load i64, ptr %tier4, align 8, !dbg !111, !tbaa !11
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !111
  store i64 %tier470, ptr %field71, align 8, !dbg !111
  %overhead72 = load i64, ptr %overhead, align 8, !dbg !111, !tbaa !11
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !111
  store i64 %overhead72, ptr %field73, align 8, !dbg !111
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !111
  ret i64 %struct.i64, !dbg !111
}

define i64 @protection_hw_name(i64 %0) !dbg !112 {
entry:
  %hw = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %hw, align 8, !dbg !111
  %hw1 = load i64, ptr %hw, align 8, !dbg !111, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res, align 8, !dbg !111
  %tag = and i64 %hw1, 255, !dbg !111
  %match.cmp = icmp eq i64 %tag, 0, !dbg !111
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !111

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !113
  ret i64 %match.val, !dbg !113

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !114

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !114
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !114

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !115

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !115
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !115

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !116

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !116
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !116

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !117

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !117
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !117

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !113
}

define i64 @region_access_name(i64 %0) !dbg !118 {
entry:
  %access = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %access, align 8, !dbg !113
  %access1 = load i64, ptr %access, align 8, !dbg !113, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !113
  store i64 0, ptr %match.res, align 8, !dbg !113
  %tag = and i64 %access1, 255, !dbg !113
  %match.cmp = icmp eq i64 %tag, 0, !dbg !113
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !113

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !119
  ret i64 %match.val, !dbg !119

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !120

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !120
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !120

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !121

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !121
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !121

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !122

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !122
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !122

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !123

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !123
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !123

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !119
}

define i64 @mpu_region_type_name(i64 %0) !dbg !124 {
entry:
  %rt = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %rt, align 8, !dbg !119
  %rt1 = load i64, ptr %rt, align 8, !dbg !119, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !119
  store i64 0, ptr %match.res, align 8, !dbg !119
  %tag = and i64 %rt1, 255, !dbg !119
  %match.cmp = icmp eq i64 %tag, 0, !dbg !119
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !119

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !125
  ret i64 %match.val, !dbg !125

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !126

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !126
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !126

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !127

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !127
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !127

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !128

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !128
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !128

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !129

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !129
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !129

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !130

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !130
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !130

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !131

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !131
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !131

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !125
}

define i64 @pmp_address_mode_name(i64 %0) !dbg !132 {
entry:
  %mode = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %mode, align 8, !dbg !125
  %mode1 = load i64, ptr %mode, align 8, !dbg !125, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !125
  store i64 0, ptr %match.res, align 8, !dbg !125
  %tag = and i64 %mode1, 255, !dbg !125
  %match.cmp = icmp eq i64 %tag, 0, !dbg !125
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !125

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !133
  ret i64 %match.val, !dbg !133

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !134

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !134
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !134

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !135

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !135
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !135

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !136

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !136
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !136

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !133
}

define i64 @estimated_safety_overhead(i64 %0) !dbg !137 {
entry:
  %config = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %config, align 8, !dbg !133
  %bytes = alloca i64, align 8, !dbg !140
  store i64 0, ptr %bytes, align 8, !dbg !140, !tbaa !11
    #dbg_declare(ptr %bytes, !139, !DIExpression(), !141)
  %config1 = load i64, ptr %config, align 8, !dbg !140, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !140
  %bounds_check_enabled = load i64, ptr %field, align 8, !dbg !140
  %cond = trunc i64 %bounds_check_enabled to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !142, !tbaa !11
  %add = add i64 %bytes2, 64, !dbg !142
  store i64 %add, ptr %bytes, align 8, !dbg !142, !tbaa !11
  br label %merge, !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !142
  %config3 = load i64, ptr %config, align 8, !dbg !142, !tbaa !11
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !142
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !142
  %stack_canary_enabled = load i64, ptr %field5, align 8, !dbg !142
  %cond6 = trunc i64 %stack_canary_enabled to i1, !dbg !142
  br i1 %cond6, label %then7, label %else8, !dbg !142

then7:                                            ; preds = %merge
  %bytes10 = load i64, ptr %bytes, align 8, !dbg !143, !tbaa !11
  %add11 = add i64 %bytes10, 16, !dbg !143
  store i64 %add11, ptr %bytes, align 8, !dbg !143, !tbaa !11
  br label %merge9, !dbg !143

else8:                                            ; preds = %merge
  br label %merge9, !dbg !143

merge9:                                           ; preds = %else8, %then7
  %ifval12 = phi i64 [ %add11, %then7 ], [ 0, %else8 ], !dbg !143
  %bytes13 = load i64, ptr %bytes, align 8, !dbg !144, !tbaa !11
  %config14 = load i64, ptr %config, align 8, !dbg !144, !tbaa !11
  %s.ptr15 = inttoptr i64 %config14 to ptr, !dbg !144
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 5, !dbg !144
  %null_guard_size = load i64, ptr %field16, align 8, !dbg !144
  %add17 = add i64 %bytes13, %null_guard_size, !dbg !144
  store i64 %add17, ptr %bytes, align 8, !dbg !144, !tbaa !11
  %bytes18 = load i64, ptr %bytes, align 8, !dbg !145, !tbaa !11
  %config19 = load i64, ptr %config, align 8, !dbg !145, !tbaa !11
  %s.ptr20 = inttoptr i64 %config19 to ptr, !dbg !145
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 6, !dbg !145
  %stack_guard_size = load i64, ptr %field21, align 8, !dbg !145
  %add22 = add i64 %bytes18, %stack_guard_size, !dbg !145
  store i64 %add22, ptr %bytes, align 8, !dbg !145, !tbaa !11
  %config23 = load i64, ptr %config, align 8, !dbg !145, !tbaa !11
  %s.ptr24 = inttoptr i64 %config23 to ptr, !dbg !145
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !145
  %hardware = load i64, ptr %field25, align 8, !dbg !145
  %call = call i64 @prot_hw_is_mpu(i64 %hardware), !dbg !145
  %cond26 = trunc i64 %call to i1, !dbg !145
  br i1 %cond26, label %then27, label %else28, !dbg !145

then27:                                           ; preds = %merge9
  %bytes30 = load i64, ptr %bytes, align 8, !dbg !146, !tbaa !11
  %config31 = load i64, ptr %config, align 8, !dbg !146, !tbaa !11
  %s.ptr32 = inttoptr i64 %config31 to ptr, !dbg !146
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !146
  %max_regions = load i64, ptr %field33, align 8, !dbg !146
  %mul = mul i64 %max_regions, 32, !dbg !146
  %add34 = add i64 %bytes30, %mul, !dbg !146
  store i64 %add34, ptr %bytes, align 8, !dbg !146, !tbaa !11
  br label %merge29, !dbg !146

else28:                                           ; preds = %merge9
  br label %merge29, !dbg !146

merge29:                                          ; preds = %else28, %then27
  %ifval35 = phi i64 [ %add34, %then27 ], [ 0, %else28 ], !dbg !146
  %config36 = load i64, ptr %config, align 8, !dbg !146, !tbaa !11
  %s.ptr37 = inttoptr i64 %config36 to ptr, !dbg !146
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !146
  %hardware39 = load i64, ptr %field38, align 8, !dbg !146
  %call40 = call i64 @prot_hw_is_pmp(i64 %hardware39), !dbg !146
  %cond41 = trunc i64 %call40 to i1, !dbg !146
  br i1 %cond41, label %then42, label %else43, !dbg !146

then42:                                           ; preds = %merge29
  %bytes45 = load i64, ptr %bytes, align 8, !dbg !147, !tbaa !11
  %config46 = load i64, ptr %config, align 8, !dbg !147, !tbaa !11
  %s.ptr47 = inttoptr i64 %config46 to ptr, !dbg !147
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !147
  %max_regions49 = load i64, ptr %field48, align 8, !dbg !147
  %mul50 = mul i64 %max_regions49, 16, !dbg !147
  %add51 = add i64 %bytes45, %mul50, !dbg !147
  store i64 %add51, ptr %bytes, align 8, !dbg !147, !tbaa !11
  br label %merge44, !dbg !147

else43:                                           ; preds = %merge29
  br label %merge44, !dbg !147

merge44:                                          ; preds = %else43, %then42
  %ifval52 = phi i64 [ %add51, %then42 ], [ 0, %else43 ], !dbg !147
  %config53 = load i64, ptr %config, align 8, !dbg !147, !tbaa !11
  %s.ptr54 = inttoptr i64 %config53 to ptr, !dbg !147
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 7, !dbg !147
  %trustzone_enabled = load i64, ptr %field55, align 8, !dbg !147
  %cond56 = trunc i64 %trustzone_enabled to i1, !dbg !147
  br i1 %cond56, label %then57, label %else58, !dbg !147

then57:                                           ; preds = %merge44
  %bytes60 = load i64, ptr %bytes, align 8, !dbg !148, !tbaa !11
  %add61 = add i64 %bytes60, 128, !dbg !148
  store i64 %add61, ptr %bytes, align 8, !dbg !148, !tbaa !11
  br label %merge59, !dbg !148

else58:                                           ; preds = %merge44
  br label %merge59, !dbg !148

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %add61, %then57 ], [ 0, %else58 ], !dbg !148
  %config63 = load i64, ptr %config, align 8, !dbg !148, !tbaa !11
  %s.ptr64 = inttoptr i64 %config63 to ptr, !dbg !148
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 8, !dbg !148
  %cheri_available = load i64, ptr %field65, align 8, !dbg !148
  %cond66 = trunc i64 %cheri_available to i1, !dbg !148
  br i1 %cond66, label %then67, label %else68, !dbg !148

then67:                                           ; preds = %merge59
  %bytes70 = load i64, ptr %bytes, align 8, !dbg !149, !tbaa !11
  %add71 = add i64 %bytes70, 256, !dbg !149
  store i64 %add71, ptr %bytes, align 8, !dbg !149, !tbaa !11
  br label %merge69, !dbg !149

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !149

merge69:                                          ; preds = %else68, %then67
  %ifval72 = phi i64 [ %add71, %then67 ], [ 0, %else68 ], !dbg !149
  %bytes73 = load i64, ptr %bytes, align 8, !dbg !150, !tbaa !11
  ret i64 %bytes73, !dbg !150
}

define i64 @safety_config_hardware(i64 %0) !dbg !151 {
entry:
  %config = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %config, align 8, !dbg !150
  %config1 = load i64, ptr %config, align 8, !dbg !152, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !152
  %hardware = load i64, ptr %field, align 8, !dbg !152
  ret i64 %hardware, !dbg !152
}

define i64 @safety_config_max_regions(i64 %0) !dbg !153 {
entry:
  %config = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %config, align 8, !dbg !152
  %config1 = load i64, ptr %config, align 8, !dbg !154, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !154
  %max_regions = load i64, ptr %field, align 8, !dbg !154
  ret i64 %max_regions, !dbg !154
}

define i64 @safety_config_null_guard_size(i64 %0) !dbg !155 {
entry:
  %config = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %config, align 8, !dbg !154
  %config1 = load i64, ptr %config, align 8, !dbg !156, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !156
  %null_guard_size = load i64, ptr %field, align 8, !dbg !156
  ret i64 %null_guard_size, !dbg !156
}

define i64 @safety_config_stack_guard_size(i64 %0) !dbg !157 {
entry:
  %config = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %config, align 8, !dbg !156
  %config1 = load i64, ptr %config, align 8, !dbg !158, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !158
  %stack_guard_size = load i64, ptr %field, align 8, !dbg !158
  ret i64 %stack_guard_size, !dbg !158
}

define i64 @safety_config_bounds_check_enabled(i64 %0) !dbg !159 {
entry:
  %config = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %config, align 8, !dbg !158
  %config1 = load i64, ptr %config, align 8, !dbg !160, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !160
  %bounds_check_enabled = load i64, ptr %field, align 8, !dbg !160
  ret i64 %bounds_check_enabled, !dbg !160
}

define i64 @safety_config_stack_canary_enabled(i64 %0) !dbg !161 {
entry:
  %config = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %config, align 8, !dbg !160
  %config1 = load i64, ptr %config, align 8, !dbg !162, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !162
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !162
  %stack_canary_enabled = load i64, ptr %field, align 8, !dbg !162
  ret i64 %stack_canary_enabled, !dbg !162
}

define i64 @safety_tier1_enabled(i64 %0) !dbg !163 {
entry:
  %info = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %info, align 8, !dbg !162
  %info1 = load i64, ptr %info, align 8, !dbg !164, !tbaa !11
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  %tier1_active = load i64, ptr %field, align 8, !dbg !164
  ret i64 %tier1_active, !dbg !164
}

define i64 @safety_tier2_enabled(i64 %0) !dbg !165 {
entry:
  %info = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %info, align 8, !dbg !164
  %info1 = load i64, ptr %info, align 8, !dbg !166, !tbaa !11
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !166
  %tier2_active = load i64, ptr %field, align 8, !dbg !166
  ret i64 %tier2_active, !dbg !166
}

define i64 @safety_tier3_enabled(i64 %0) !dbg !167 {
entry:
  %info = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %info, align 8, !dbg !166
  %info1 = load i64, ptr %info, align 8, !dbg !168, !tbaa !11
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !168
  %tier3_active = load i64, ptr %field, align 8, !dbg !168
  ret i64 %tier3_active, !dbg !168
}

define i64 @safety_tier4_enabled(i64 %0) !dbg !169 {
entry:
  %info = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %info, align 8, !dbg !168
  %info1 = load i64, ptr %info, align 8, !dbg !170, !tbaa !11
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !170
  %tier4_active = load i64, ptr %field, align 8, !dbg !170
  ret i64 %tier4_active, !dbg !170
}

define i64 @safety_tier_overhead_pct(i64 %0) !dbg !171 {
entry:
  %info = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %info, align 8, !dbg !170
  %info1 = load i64, ptr %info, align 8, !dbg !172, !tbaa !11
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !172
  %estimated_overhead_pct = load i64, ptr %field, align 8, !dbg !172
  ret i64 %estimated_overhead_pct, !dbg !172
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/safety/mmuless.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_safety_config", linkageName: "new_safety_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 86, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "safety_config_for_arch", linkageName: "safety_config_for_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "cfg", scope: !6, file: !1, line: 100, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 100, column: 5, scope: !6)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 100, scope: !6)
!16 = !DILocation(line: 102, column: 22, scope: !6)
!17 = !DILocation(line: 103, column: 25, scope: !6)
!18 = !DILocation(line: 104, column: 9, scope: !6)
!19 = !DILocation(line: 107, column: 22, scope: !6)
!20 = !DILocation(line: 108, column: 25, scope: !6)
!21 = !DILocation(line: 109, column: 9, scope: !6)
!22 = !DILocation(line: 112, column: 22, scope: !6)
!23 = !DILocation(line: 113, column: 25, scope: !6)
!24 = !DILocation(line: 114, column: 9, scope: !6)
!25 = !DILocation(line: 117, column: 22, scope: !6)
!26 = !DILocation(line: 118, column: 25, scope: !6)
!27 = !DILocation(line: 119, column: 9, scope: !6)
!28 = !DILocation(line: 123, column: 22, scope: !6)
!29 = !DILocation(line: 124, column: 25, scope: !6)
!30 = !DILocation(line: 125, column: 9, scope: !6)
!31 = !DILocation(line: 128, column: 22, scope: !6)
!32 = !DILocation(line: 129, column: 25, scope: !6)
!33 = !DILocation(line: 130, column: 9, scope: !6)
!34 = !DILocation(line: 133, column: 22, scope: !6)
!35 = !DILocation(line: 134, column: 25, scope: !6)
!36 = !DILocation(line: 135, column: 29, scope: !6)
!37 = !DILocation(line: 136, column: 9, scope: !6)
!38 = !DILocation(line: 138, column: 5, scope: !6)
!39 = distinct !DISubprogram(name: "new_mpu_region", linkageName: "new_mpu_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 141, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "new_pmp_entry", linkageName: "new_pmp_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 152, column: 5, scope: !41)
!43 = distinct !DISubprogram(name: "mpu_region_new", linkageName: "mpu_region_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 163, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "pmp_entry_new", linkageName: "pmp_entry_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 175, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "is_power_of_2", linkageName: "is_power_of_2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 187, column: 17, scope: !47)
!49 = !DILocation(line: 188, column: 5, scope: !47)
!50 = distinct !DISubprogram(name: "prot_hw_is_mpu", linkageName: "prot_hw_is_mpu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 194, column: 16, scope: !50)
!52 = !DILocation(line: 193, column: 43, scope: !50)
!53 = distinct !DISubprogram(name: "prot_hw_is_pmp", linkageName: "prot_hw_is_pmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 200, column: 16, scope: !53)
!55 = !DILocation(line: 199, column: 43, scope: !53)
!56 = distinct !DISubprogram(name: "prot_hw_is_trustzone", linkageName: "prot_hw_is_trustzone", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 206, column: 16, scope: !56)
!58 = !DILocation(line: 205, column: 49, scope: !56)
!59 = distinct !DISubprogram(name: "prot_hw_is_cheri", linkageName: "prot_hw_is_cheri", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 212, column: 16, scope: !59)
!61 = !DILocation(line: 211, column: 45, scope: !59)
!62 = distinct !DISubprogram(name: "pmp_mode_is_napot", linkageName: "pmp_mode_is_napot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 218, column: 16, scope: !62)
!64 = !DILocation(line: 217, column: 38, scope: !62)
!65 = distinct !DISubprogram(name: "pmp_mode_is_na4", linkageName: "pmp_mode_is_na4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 224, column: 16, scope: !65)
!67 = !DILocation(line: 223, column: 36, scope: !65)
!68 = distinct !DISubprogram(name: "standard_mpu_layout", linkageName: "standard_mpu_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 231, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "mpu_region_description", linkageName: "mpu_region_description", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 235, column: 21, scope: !70)
!72 = !DILocation(line: 236, column: 21, scope: !70)
!73 = !DILocation(line: 237, column: 21, scope: !70)
!74 = !DILocation(line: 238, column: 21, scope: !70)
!75 = !DILocation(line: 239, column: 21, scope: !70)
!76 = !DILocation(line: 240, column: 5, scope: !70)
!77 = distinct !DISubprogram(name: "validate_mpu_region", linkageName: "validate_mpu_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 245, column: 9, scope: !77)
!79 = !DILocation(line: 248, column: 9, scope: !77)
!80 = !DILocation(line: 251, column: 9, scope: !77)
!81 = !DILocation(line: 253, column: 5, scope: !77)
!82 = distinct !DISubprogram(name: "standard_pmp_layout", linkageName: "standard_pmp_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 259, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "validate_pmp_entry", linkageName: "validate_pmp_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 264, column: 9, scope: !84)
!86 = !DILocation(line: 267, column: 9, scope: !84)
!87 = !DILocation(line: 275, column: 13, scope: !84)
!88 = !DILocation(line: 270, column: 29, scope: !84)
!89 = !DILocation(line: 272, column: 13, scope: !84)
!90 = !DILocation(line: 280, column: 36, scope: !84)
!91 = !DILocation(line: 282, column: 5, scope: !84)
!92 = !DILocation(line: 279, column: 30, scope: !84)
!93 = distinct !DISubprogram(name: "safety_tiers_for_config", linkageName: "safety_tiers_for_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97}
!95 = !DILocalVariable(name: "tier3", scope: !93, file: !1, line: 287, type: !9)
!96 = !DILocalVariable(name: "tier4", scope: !93, file: !1, line: 291, type: !9)
!97 = !DILocalVariable(name: "overhead", scope: !93, file: !1, line: 292, type: !9)
!98 = !DILocation(line: 287, column: 5, scope: !93)
!99 = !DILocation(line: 287, scope: !93)
!100 = !DILocation(line: 288, column: 48, scope: !93)
!101 = !DILocation(line: 289, column: 48, scope: !93)
!102 = !DILocation(line: 290, column: 54, scope: !93)
!103 = !DILocation(line: 291, column: 5, scope: !93)
!104 = !DILocation(line: 291, scope: !93)
!105 = !DILocation(line: 292, column: 5, scope: !93)
!106 = !DILocation(line: 292, scope: !93)
!107 = !DILocation(line: 293, column: 47, scope: !93)
!108 = !DILocation(line: 294, column: 47, scope: !93)
!109 = !DILocation(line: 295, column: 25, scope: !93)
!110 = !DILocation(line: 296, column: 25, scope: !93)
!111 = !DILocation(line: 297, column: 5, scope: !93)
!112 = distinct !DISubprogram(name: "protection_hw_name", linkageName: "protection_hw_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 313, column: 45, scope: !112)
!114 = !DILocation(line: 309, column: 44, scope: !112)
!115 = !DILocation(line: 310, column: 43, scope: !112)
!116 = !DILocation(line: 311, column: 43, scope: !112)
!117 = !DILocation(line: 312, column: 49, scope: !112)
!118 = distinct !DISubprogram(name: "region_access_name", linkageName: "region_access_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 323, column: 44, scope: !118)
!120 = !DILocation(line: 319, column: 42, scope: !118)
!121 = !DILocation(line: 320, column: 42, scope: !118)
!122 = !DILocation(line: 321, column: 43, scope: !118)
!123 = !DILocation(line: 322, column: 45, scope: !118)
!124 = distinct !DISubprogram(name: "mpu_region_type_name", linkageName: "mpu_region_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 335, column: 35, scope: !124)
!126 = !DILocation(line: 329, column: 36, scope: !124)
!127 = !DILocation(line: 330, column: 37, scope: !124)
!128 = !DILocation(line: 331, column: 37, scope: !124)
!129 = !DILocation(line: 332, column: 36, scope: !124)
!130 = !DILocation(line: 333, column: 42, scope: !124)
!131 = !DILocation(line: 334, column: 38, scope: !124)
!132 = distinct !DISubprogram(name: "pmp_address_mode_name", linkageName: "pmp_address_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 344, column: 38, scope: !132)
!134 = !DILocation(line: 341, column: 36, scope: !132)
!135 = !DILocation(line: 342, column: 36, scope: !132)
!136 = !DILocation(line: 343, column: 36, scope: !132)
!137 = distinct !DISubprogram(name: "estimated_safety_overhead", linkageName: "estimated_safety_overhead", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139}
!139 = !DILocalVariable(name: "bytes", scope: !137, file: !1, line: 352, type: !9)
!140 = !DILocation(line: 352, column: 5, scope: !137)
!141 = !DILocation(line: 352, scope: !137)
!142 = !DILocation(line: 353, column: 44, scope: !137)
!143 = !DILocation(line: 354, column: 44, scope: !137)
!144 = !DILocation(line: 355, column: 11, scope: !137)
!145 = !DILocation(line: 356, column: 11, scope: !137)
!146 = !DILocation(line: 357, column: 48, scope: !137)
!147 = !DILocation(line: 358, column: 48, scope: !137)
!148 = !DILocation(line: 359, column: 41, scope: !137)
!149 = !DILocation(line: 360, column: 39, scope: !137)
!150 = !DILocation(line: 361, column: 5, scope: !137)
!151 = distinct !DISubprogram(name: "safety_config_hardware", linkageName: "safety_config_hardware", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 365, column: 5, scope: !151)
!153 = distinct !DISubprogram(name: "safety_config_max_regions", linkageName: "safety_config_max_regions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 369, column: 5, scope: !153)
!155 = distinct !DISubprogram(name: "safety_config_null_guard_size", linkageName: "safety_config_null_guard_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 373, column: 5, scope: !155)
!157 = distinct !DISubprogram(name: "safety_config_stack_guard_size", linkageName: "safety_config_stack_guard_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = !DILocation(line: 377, column: 5, scope: !157)
!159 = distinct !DISubprogram(name: "safety_config_bounds_check_enabled", linkageName: "safety_config_bounds_check_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 381, column: 5, scope: !159)
!161 = distinct !DISubprogram(name: "safety_config_stack_canary_enabled", linkageName: "safety_config_stack_canary_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 385, column: 5, scope: !161)
!163 = distinct !DISubprogram(name: "safety_tier1_enabled", linkageName: "safety_tier1_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!164 = !DILocation(line: 389, column: 5, scope: !163)
!165 = distinct !DISubprogram(name: "safety_tier2_enabled", linkageName: "safety_tier2_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 393, column: 5, scope: !165)
!167 = distinct !DISubprogram(name: "safety_tier3_enabled", linkageName: "safety_tier3_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!168 = !DILocation(line: 397, column: 5, scope: !167)
!169 = distinct !DISubprogram(name: "safety_tier4_enabled", linkageName: "safety_tier4_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!170 = !DILocation(line: 401, column: 5, scope: !169)
!171 = distinct !DISubprogram(name: "safety_tier_overhead_pct", linkageName: "safety_tier_overhead_pct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!172 = !DILocation(line: 405, column: 5, scope: !171)
