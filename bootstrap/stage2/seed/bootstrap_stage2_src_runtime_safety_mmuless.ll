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

define i64 @MpuRegion.__field_get_region_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %region_type = load i64, ptr %f.ptr, align 8
  ret i64 %region_type
}

define i64 @MpuRegion.__field_set_region_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @MpuRegion.__field_set_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @MpuRegion.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_access(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %access = load i64, ptr %f.ptr, align 8
  ret i64 %access
}

define i64 @MpuRegion.__field_set_access(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_is_cacheable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_cacheable = load i64, ptr %f.ptr, align 8
  ret i64 %is_cacheable
}

define i64 @MpuRegion.__field_set_is_cacheable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_is_bufferable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %is_bufferable = load i64, ptr %f.ptr, align 8
  ret i64 %is_bufferable
}

define i64 @MpuRegion.__field_set_is_bufferable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MpuRegion.__field_get_is_shareable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %is_shareable = load i64, ptr %f.ptr, align 8
  ret i64 %is_shareable
}

define i64 @MpuRegion.__field_set_is_shareable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @PmpEntry.__field_set_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @PmpEntry.__field_set_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @PmpEntry.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %mode = load i64, ptr %f.ptr, align 8
  ret i64 %mode
}

define i64 @PmpEntry.__field_set_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_access(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %access = load i64, ptr %f.ptr, align 8
  ret i64 %access
}

define i64 @PmpEntry.__field_set_access(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PmpEntry.__field_get_is_locked(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %is_locked = load i64, ptr %f.ptr, align 8
  ret i64 %is_locked
}

define i64 @PmpEntry.__field_set_is_locked(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_hardware(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %hardware = load i64, ptr %f.ptr, align 8
  ret i64 %hardware
}

define i64 @SafetyConfig.__field_set_hardware(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_max_regions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %max_regions = load i64, ptr %f.ptr, align 8
  ret i64 %max_regions
}

define i64 @SafetyConfig.__field_set_max_regions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_num_configured(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %num_configured = load i64, ptr %f.ptr, align 8
  ret i64 %num_configured
}

define i64 @SafetyConfig.__field_set_num_configured(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_bounds_check_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %bounds_check_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %bounds_check_enabled
}

define i64 @SafetyConfig.__field_set_bounds_check_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_stack_canary_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %stack_canary_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %stack_canary_enabled
}

define i64 @SafetyConfig.__field_set_stack_canary_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_null_guard_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %null_guard_size = load i64, ptr %f.ptr, align 8
  ret i64 %null_guard_size
}

define i64 @SafetyConfig.__field_set_null_guard_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_stack_guard_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %stack_guard_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_guard_size
}

define i64 @SafetyConfig.__field_set_stack_guard_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_trustzone_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %trustzone_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %trustzone_enabled
}

define i64 @SafetyConfig.__field_set_trustzone_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyConfig.__field_get_cheri_available(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %cheri_available = load i64, ptr %f.ptr, align 8
  ret i64 %cheri_available
}

define i64 @SafetyConfig.__field_set_cheri_available(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier1_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %tier1_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier1_active
}

define i64 @SafetyTierInfo.__field_set_tier1_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier2_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %tier2_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier2_active
}

define i64 @SafetyTierInfo.__field_set_tier2_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier3_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %tier3_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier3_active
}

define i64 @SafetyTierInfo.__field_set_tier3_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_tier4_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %tier4_active = load i64, ptr %f.ptr, align 8
  ret i64 %tier4_active
}

define i64 @SafetyTierInfo.__field_set_tier4_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SafetyTierInfo.__field_get_estimated_overhead_pct(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %estimated_overhead_pct = load i64, ptr %f.ptr, align 8
  ret i64 %estimated_overhead_pct
}

define i64 @SafetyTierInfo.__field_set_estimated_overhead_pct(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_safety_config() !dbg !2 {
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @safety_config_for_arch(ptr %0) !dbg !6 {
entry:
  %arch_name = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %arch_name, align 8, !dbg !5
  %cfg = alloca ptr, align 8, !dbg !10
  %call = call ptr @new_safety_config(), !dbg !10
  %r.nat = ptrtoint ptr %call to i64, !dbg !10
  store i64 %r.nat, ptr %cfg, align 8, !dbg !10
    #dbg_declare(ptr %cfg, !8, !DIExpression(), !11)
  %arch_name1 = load ptr, ptr %arch_name, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %arch_name1 to i64, !dbg !10
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !10
  %cond = trunc i64 %streq to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !12
  %v.i643 = ptrtoint ptr %cfg2 to i64, !dbg !12
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !12
  store i64 0, ptr %field, align 8, !dbg !12
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !13
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !13
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !13
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !13
  store i64 0, ptr %field7, align 8, !dbg !13
  %cfg8 = load ptr, ptr %cfg, align 8, !dbg !14
  %v.i649 = ptrtoint ptr %cfg8 to i64, !dbg !14
  %ret.ptr = inttoptr i64 %v.i649 to ptr, !dbg !14
  ret ptr %ret.ptr, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %arch_name10 = load ptr, ptr %arch_name, align 8, !dbg !14
  %v.i6411 = ptrtoint ptr %arch_name10 to i64, !dbg !14
  %streq12 = call i64 @str_eq(i64 %v.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !14
  %cond13 = trunc i64 %streq12 to i1, !dbg !14
  br i1 %cond13, label %then14, label %else15, !dbg !14

then14:                                           ; preds = %merge
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !15
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !15
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !15
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !15
  store i64 1, ptr %field20, align 8, !dbg !15
  %cfg21 = load ptr, ptr %cfg, align 8, !dbg !16
  %v.i6422 = ptrtoint ptr %cfg21 to i64, !dbg !16
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !16
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !16
  store i64 8, ptr %field24, align 8, !dbg !16
  %cfg25 = load ptr, ptr %cfg, align 8, !dbg !17
  %v.i6426 = ptrtoint ptr %cfg25 to i64, !dbg !17
  %ret.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !17
  ret ptr %ret.ptr27, !dbg !17

else15:                                           ; preds = %merge
  br label %merge16, !dbg !17

merge16:                                          ; preds = %else15
  %arch_name28 = load ptr, ptr %arch_name, align 8, !dbg !17
  %v.i6429 = ptrtoint ptr %arch_name28 to i64, !dbg !17
  %streq30 = call i64 @str_eq(i64 %v.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !17
  %cond31 = trunc i64 %streq30 to i1, !dbg !17
  br i1 %cond31, label %then32, label %else33, !dbg !17

then32:                                           ; preds = %merge16
  %cfg35 = load ptr, ptr %cfg, align 8, !dbg !18
  %v.i6436 = ptrtoint ptr %cfg35 to i64, !dbg !18
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !18
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !18
  store i64 1, ptr %field38, align 8, !dbg !18
  %cfg39 = load ptr, ptr %cfg, align 8, !dbg !19
  %v.i6440 = ptrtoint ptr %cfg39 to i64, !dbg !19
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !19
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !19
  store i64 8, ptr %field42, align 8, !dbg !19
  %cfg43 = load ptr, ptr %cfg, align 8, !dbg !20
  %v.i6444 = ptrtoint ptr %cfg43 to i64, !dbg !20
  %ret.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !20
  ret ptr %ret.ptr45, !dbg !20

else33:                                           ; preds = %merge16
  br label %merge34, !dbg !20

merge34:                                          ; preds = %else33
  %arch_name46 = load ptr, ptr %arch_name, align 8, !dbg !20
  %v.i6447 = ptrtoint ptr %arch_name46 to i64, !dbg !20
  %streq48 = call i64 @str_eq(i64 %v.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !20
  %cond49 = trunc i64 %streq48 to i1, !dbg !20
  br i1 %cond49, label %then50, label %else51, !dbg !20

then50:                                           ; preds = %merge34
  %cfg53 = load ptr, ptr %cfg, align 8, !dbg !21
  %v.i6454 = ptrtoint ptr %cfg53 to i64, !dbg !21
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !21
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !21
  store i64 0, ptr %field56, align 8, !dbg !21
  %cfg57 = load ptr, ptr %cfg, align 8, !dbg !22
  %v.i6458 = ptrtoint ptr %cfg57 to i64, !dbg !22
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !22
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !22
  store i64 0, ptr %field60, align 8, !dbg !22
  %cfg61 = load ptr, ptr %cfg, align 8, !dbg !23
  %v.i6462 = ptrtoint ptr %cfg61 to i64, !dbg !23
  %ret.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !23
  ret ptr %ret.ptr63, !dbg !23

else51:                                           ; preds = %merge34
  br label %merge52, !dbg !23

merge52:                                          ; preds = %else51
  %arch_name64 = load ptr, ptr %arch_name, align 8, !dbg !23
  %v.i6465 = ptrtoint ptr %arch_name64 to i64, !dbg !23
  %streq66 = call i64 @str_eq(i64 %v.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !23
  %cond67 = trunc i64 %streq66 to i1, !dbg !23
  br i1 %cond67, label %then68, label %else69, !dbg !23

then68:                                           ; preds = %merge52
  %cfg71 = load ptr, ptr %cfg, align 8, !dbg !24
  %v.i6472 = ptrtoint ptr %cfg71 to i64, !dbg !24
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !24
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !24
  store i64 2, ptr %field74, align 8, !dbg !24
  %cfg75 = load ptr, ptr %cfg, align 8, !dbg !25
  %v.i6476 = ptrtoint ptr %cfg75 to i64, !dbg !25
  %s.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !25
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 1, !dbg !25
  store i64 16, ptr %field78, align 8, !dbg !25
  %cfg79 = load ptr, ptr %cfg, align 8, !dbg !26
  %v.i6480 = ptrtoint ptr %cfg79 to i64, !dbg !26
  %ret.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !26
  ret ptr %ret.ptr81, !dbg !26

else69:                                           ; preds = %merge52
  br label %merge70, !dbg !26

merge70:                                          ; preds = %else69
  %arch_name82 = load ptr, ptr %arch_name, align 8, !dbg !26
  %v.i6483 = ptrtoint ptr %arch_name82 to i64, !dbg !26
  %streq84 = call i64 @str_eq(i64 %v.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !26
  %cond85 = trunc i64 %streq84 to i1, !dbg !26
  br i1 %cond85, label %then86, label %else87, !dbg !26

then86:                                           ; preds = %merge70
  %cfg89 = load ptr, ptr %cfg, align 8, !dbg !27
  %v.i6490 = ptrtoint ptr %cfg89 to i64, !dbg !27
  %s.ptr91 = inttoptr i64 %v.i6490 to ptr, !dbg !27
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 0, !dbg !27
  store i64 2, ptr %field92, align 8, !dbg !27
  %cfg93 = load ptr, ptr %cfg, align 8, !dbg !28
  %v.i6494 = ptrtoint ptr %cfg93 to i64, !dbg !28
  %s.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !28
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 1, !dbg !28
  store i64 16, ptr %field96, align 8, !dbg !28
  %cfg97 = load ptr, ptr %cfg, align 8, !dbg !29
  %v.i6498 = ptrtoint ptr %cfg97 to i64, !dbg !29
  %ret.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !29
  ret ptr %ret.ptr99, !dbg !29

else87:                                           ; preds = %merge70
  br label %merge88, !dbg !29

merge88:                                          ; preds = %else87
  %arch_name100 = load ptr, ptr %arch_name, align 8, !dbg !29
  %v.i64101 = ptrtoint ptr %arch_name100 to i64, !dbg !29
  %streq102 = call i64 @str_eq(i64 %v.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !29
  %cond103 = trunc i64 %streq102 to i1, !dbg !29
  br i1 %cond103, label %then104, label %else105, !dbg !29

then104:                                          ; preds = %merge88
  %cfg107 = load ptr, ptr %cfg, align 8, !dbg !30
  %v.i64108 = ptrtoint ptr %cfg107 to i64, !dbg !30
  %s.ptr109 = inttoptr i64 %v.i64108 to ptr, !dbg !30
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 0, !dbg !30
  store i64 0, ptr %field110, align 8, !dbg !30
  %cfg111 = load ptr, ptr %cfg, align 8, !dbg !31
  %v.i64112 = ptrtoint ptr %cfg111 to i64, !dbg !31
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !31
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 1, !dbg !31
  store i64 0, ptr %field114, align 8, !dbg !31
  %cfg115 = load ptr, ptr %cfg, align 8, !dbg !32
  %v.i64116 = ptrtoint ptr %cfg115 to i64, !dbg !32
  %s.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !32
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 5, !dbg !32
  store i64 0, ptr %field118, align 8, !dbg !32
  %cfg119 = load ptr, ptr %cfg, align 8, !dbg !33
  %v.i64120 = ptrtoint ptr %cfg119 to i64, !dbg !33
  %ret.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !33
  ret ptr %ret.ptr121, !dbg !33

else105:                                          ; preds = %merge88
  br label %merge106, !dbg !33

merge106:                                         ; preds = %else105
  %cfg122 = load ptr, ptr %cfg, align 8, !dbg !34
  %v.i64123 = ptrtoint ptr %cfg122 to i64, !dbg !34
  %ret.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !34
  ret ptr %ret.ptr124, !dbg !34
}

declare i64 @str_eq(ptr, ptr)

define ptr @new_mpu_region() !dbg !35 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 0, ptr %field, align 8, !dbg !36
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 0, ptr %field1, align 8, !dbg !36
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 0, ptr %field2, align 8, !dbg !36
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !36
  store i64 0, ptr %field3, align 8, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !36
  store i64 0, ptr %field4, align 8, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !36
  store i64 0, ptr %field5, align 8, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !36
  store i64 0, ptr %field6, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36
}

define ptr @new_pmp_entry() !dbg !37 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 0, ptr %field, align 8, !dbg !38
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 0, ptr %field1, align 8, !dbg !38
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !38
  store i64 0, ptr %field2, align 8, !dbg !38
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !38
  store i64 0, ptr %field3, align 8, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !38
  store i64 0, ptr %field4, align 8, !dbg !38
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !38
  store i64 0, ptr %field5, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38
}

define ptr @mpu_region_new(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !39 {
entry:
  %region_type = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %region_type, align 8, !dbg !38
  %base = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %base, align 8, !dbg !38
  %size = alloca i64, align 8, !dbg !38
  store i64 %2, ptr %size, align 8, !dbg !38
  %access = alloca i64, align 8, !dbg !38
  store i64 %3, ptr %access, align 8, !dbg !38
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %region_type1 = load i64, ptr %region_type, align 8, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 %region_type1, ptr %field, align 8, !dbg !40
  %base2 = load i64, ptr %base, align 8, !dbg !40
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 %base2, ptr %field3, align 8, !dbg !40
  %size4 = load i64, ptr %size, align 8, !dbg !40
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !40
  store i64 %size4, ptr %field5, align 8, !dbg !40
  %access6 = load i64, ptr %access, align 8, !dbg !40
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !40
  store i64 %access6, ptr %field7, align 8, !dbg !40
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !40
  store i64 0, ptr %field8, align 8, !dbg !40
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !40
  store i64 0, ptr %field9, align 8, !dbg !40
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !40
  store i64 0, ptr %field10, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !40
  ret ptr %ret.ptr, !dbg !40
}

define ptr @pmp_entry_new(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !41 {
entry:
  %index = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %index, align 8, !dbg !40
  %base = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %base, align 8, !dbg !40
  %size = alloca i64, align 8, !dbg !40
  store i64 %2, ptr %size, align 8, !dbg !40
  %mode = alloca i64, align 8, !dbg !40
  store i64 %3, ptr %mode, align 8, !dbg !40
  %access = alloca i64, align 8, !dbg !40
  store i64 %4, ptr %access, align 8, !dbg !40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %index1 = load i64, ptr %index, align 8, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 %index1, ptr %field, align 8, !dbg !42
  %base2 = load i64, ptr %base, align 8, !dbg !42
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 %base2, ptr %field3, align 8, !dbg !42
  %size4 = load i64, ptr %size, align 8, !dbg !42
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !42
  store i64 %size4, ptr %field5, align 8, !dbg !42
  %mode6 = load i64, ptr %mode, align 8, !dbg !42
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !42
  store i64 %mode6, ptr %field7, align 8, !dbg !42
  %access8 = load i64, ptr %access, align 8, !dbg !42
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !42
  store i64 %access8, ptr %field9, align 8, !dbg !42
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !42
  store i64 0, ptr %field10, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42
}

define i1 @is_power_of_2(i64 %0) !dbg !43 {
entry:
  %n = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %n, align 8, !dbg !42
  %n1 = load i64, ptr %n, align 8, !dbg !42
  %le = icmp sle i64 %n1, 0, !dbg !42
  %le.i64 = zext i1 %le to i64, !dbg !42
  %cond = trunc i64 %le.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i1 false, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !45
  %n3 = load i64, ptr %n, align 8, !dbg !45
  %sub = sub i64 %n3, 1, !dbg !45
  %and = and i64 %n2, %sub, !dbg !45
  %eq = icmp eq i64 %and, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !45
  ret i1 %r.i1, !dbg !45
}

define internal i1 @prot_hw_is_mpu(i64 %0) !dbg !46 {
entry:
  %hw = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %hw, align 8, !dbg !45
  %hw1 = load i64, ptr %hw, align 8, !dbg !45
  %match.res = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res, align 8, !dbg !45
  %tag = and i64 %hw1, 255, !dbg !45
  %match.cmp = icmp eq i64 %tag, 1, !dbg !45
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !45

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !47
  %r.i1 = trunc i64 %match.val to i1, !dbg !47
  ret i1 %r.i1, !dbg !47

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !48

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !48

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !47
}

define internal i1 @prot_hw_is_pmp(i64 %0) !dbg !49 {
entry:
  %hw = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %hw, align 8, !dbg !47
  %hw1 = load i64, ptr %hw, align 8, !dbg !47
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %hw1, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 2, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !50
  %r.i1 = trunc i64 %match.val to i1, !dbg !50
  ret i1 %r.i1, !dbg !50

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !51

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !51

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !50
}

define internal i1 @prot_hw_is_trustzone(i64 %0) !dbg !52 {
entry:
  %hw = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %hw, align 8, !dbg !50
  %hw1 = load i64, ptr %hw, align 8, !dbg !50
  %match.res = alloca i64, align 8, !dbg !50
  store i64 0, ptr %match.res, align 8, !dbg !50
  %tag = and i64 %hw1, 255, !dbg !50
  %match.cmp = icmp eq i64 %tag, 3, !dbg !50
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !50

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  %r.i1 = trunc i64 %match.val to i1, !dbg !53
  ret i1 %r.i1, !dbg !53

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !54

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !54

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !53
}

define internal i1 @prot_hw_is_cheri(i64 %0) !dbg !55 {
entry:
  %hw = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %hw, align 8, !dbg !53
  %hw1 = load i64, ptr %hw, align 8, !dbg !53
  %match.res = alloca i64, align 8, !dbg !53
  store i64 0, ptr %match.res, align 8, !dbg !53
  %tag = and i64 %hw1, 255, !dbg !53
  %match.cmp = icmp eq i64 %tag, 4, !dbg !53
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !53

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  %r.i1 = trunc i64 %match.val to i1, !dbg !56
  ret i1 %r.i1, !dbg !56

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !57

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !57

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !56
}

define internal i1 @pmp_mode_is_napot(i64 %0) !dbg !58 {
entry:
  %m = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %m, align 8, !dbg !56
  %m1 = load i64, ptr %m, align 8, !dbg !56
  %match.res = alloca i64, align 8, !dbg !56
  store i64 0, ptr %match.res, align 8, !dbg !56
  %tag = and i64 %m1, 255, !dbg !56
  %match.cmp = icmp eq i64 %tag, 3, !dbg !56
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !56

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !59
  %r.i1 = trunc i64 %match.val to i1, !dbg !59
  ret i1 %r.i1, !dbg !59

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !60

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !60

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !59
}

define internal i1 @pmp_mode_is_na4(i64 %0) !dbg !61 {
entry:
  %m = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %m, align 8, !dbg !59
  %m1 = load i64, ptr %m, align 8, !dbg !59
  %match.res = alloca i64, align 8, !dbg !59
  store i64 0, ptr %match.res, align 8, !dbg !59
  %tag = and i64 %m1, 255, !dbg !59
  %match.cmp = icmp eq i64 %tag, 2, !dbg !59
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !59

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !62
  %r.i1 = trunc i64 %match.val to i1, !dbg !62
  ret i1 %r.i1, !dbg !62

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !63

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !63

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !62
}

define i64 @standard_mpu_layout(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !64 {
entry:
  %sram_base = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %sram_base, align 8, !dbg !62
  %sram_size = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %sram_size, align 8, !dbg !62
  %flash_base = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %flash_base, align 8, !dbg !62
  %flash_size = alloca i64, align 8, !dbg !62
  store i64 %3, ptr %flash_size, align 8, !dbg !62
  ret i64 5, !dbg !65
}

define ptr @mpu_region_description(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !66 {
entry:
  %index = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %index, align 8, !dbg !65
  %sram_base = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %sram_base, align 8, !dbg !65
  %sram_size = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %sram_size, align 8, !dbg !65
  %flash_base = alloca i64, align 8, !dbg !65
  store i64 %3, ptr %flash_base, align 8, !dbg !65
  %flash_size = alloca i64, align 8, !dbg !65
  store i64 %4, ptr %flash_size, align 8, !dbg !65
  %index1 = load i64, ptr %index, align 8, !dbg !65
  %eq = icmp eq i64 %index1, 0, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !67
  %eq3 = icmp eq i64 %index2, 1, !dbg !67
  %eq.i644 = zext i1 %eq3 to i64, !dbg !67
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !67
  br i1 %cond5, label %then6, label %else7, !dbg !67

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !68

else7:                                            ; preds = %merge
  br label %merge8, !dbg !68

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !68
  %eq10 = icmp eq i64 %index9, 2, !dbg !68
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !68
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !68
  br i1 %cond12, label %then13, label %else14, !dbg !68

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !69

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !69

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !69
  %eq17 = icmp eq i64 %index16, 3, !dbg !69
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !69
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !69
  br i1 %cond19, label %then20, label %else21, !dbg !69

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !70

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !70

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !70
  %eq24 = icmp eq i64 %index23, 4, !dbg !70
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !70
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !70
  br i1 %cond26, label %then27, label %else28, !dbg !70

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !71

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !71

merge29:                                          ; preds = %else28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !72
}

define ptr @validate_mpu_region(ptr %0) !dbg !73 {
entry:
  %region = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %region, align 8, !dbg !72
  %region1 = load ptr, ptr %region, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %region1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !72
  %size = load i64, ptr %field, align 8, !dbg !72
  %lt = icmp slt i64 %size, 32, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %region2 = load ptr, ptr %region, align 8, !dbg !74
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !74
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !74
  %size6 = load i64, ptr %field5, align 8, !dbg !74
  %call = call i1 @is_power_of_2(i64 %size6), !dbg !74
  %p.nat = zext i1 %call to i64, !dbg !74
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !74
  %not = zext i1 %not.cmp to i64, !dbg !74
  %cond7 = trunc i64 %not to i1, !dbg !74
  br i1 %cond7, label %then8, label %else9, !dbg !74

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !75

else9:                                            ; preds = %merge
  br label %merge10, !dbg !75

merge10:                                          ; preds = %else9
  %region11 = load ptr, ptr %region, align 8, !dbg !75
  %v.i6412 = ptrtoint ptr %region11 to i64, !dbg !75
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !75
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !75
  %base = load i64, ptr %field14, align 8, !dbg !75
  %region15 = load ptr, ptr %region, align 8, !dbg !75
  %v.i6416 = ptrtoint ptr %region15 to i64, !dbg !75
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !75
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !75
  %size19 = load i64, ptr %field18, align 8, !dbg !75
  %sub = sub i64 %size19, 1, !dbg !75
  %and = and i64 %base, %sub, !dbg !75
  %ne = icmp ne i64 %and, 0, !dbg !75
  %ne.i64 = zext i1 %ne to i64, !dbg !75
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !75
  br i1 %cond20, label %then21, label %else22, !dbg !75

then21:                                           ; preds = %merge10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !76

else22:                                           ; preds = %merge10
  br label %merge23, !dbg !76

merge23:                                          ; preds = %else22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !77
}

define i64 @standard_pmp_layout(i64 %0, i64 %1) !dbg !78 {
entry:
  %sram_base = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %sram_base, align 8, !dbg !77
  %sram_size = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %sram_size, align 8, !dbg !77
  ret i64 4, !dbg !79
}

define ptr @validate_pmp_entry(ptr %0, i64 %1) !dbg !80 {
entry:
  %entry1 = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %entry1, align 8, !dbg !79
  %max_entries = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %max_entries, align 8, !dbg !79
  %entry2 = load ptr, ptr %entry1, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %entry2 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %index = load i64, ptr %field, align 8, !dbg !79
  %lt = icmp slt i64 %index, 0, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %entry3 = load ptr, ptr %entry1, align 8, !dbg !81
  %v.i644 = ptrtoint ptr %entry3 to i64, !dbg !81
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !81
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !81
  %index7 = load i64, ptr %field6, align 8, !dbg !81
  %max_entries8 = load i64, ptr %max_entries, align 8, !dbg !81
  %ge = icmp sge i64 %index7, %max_entries8, !dbg !81
  %ge.i64 = zext i1 %ge to i64, !dbg !81
  %cond9 = trunc i64 %ge.i64 to i1, !dbg !81
  br i1 %cond9, label %then10, label %else11, !dbg !81

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !82

else11:                                           ; preds = %merge
  br label %merge12, !dbg !82

merge12:                                          ; preds = %else11
  %entry13 = load ptr, ptr %entry1, align 8, !dbg !82
  %v.i6414 = ptrtoint ptr %entry13 to i64, !dbg !82
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !82
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !82
  %mode = load i64, ptr %field16, align 8, !dbg !82
  %a.ptr = inttoptr i64 %mode to ptr, !dbg !82
  %call = call i1 @pmp_mode_is_napot(ptr %a.ptr), !dbg !82
  %p.nat = zext i1 %call to i64, !dbg !82
  %cond17 = trunc i64 %p.nat to i1, !dbg !82
  br i1 %cond17, label %then18, label %else19, !dbg !82

then18:                                           ; preds = %merge12
  %entry21 = load ptr, ptr %entry1, align 8, !dbg !82
  %v.i6422 = ptrtoint ptr %entry21 to i64, !dbg !82
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !82
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !82
  %size = load i64, ptr %field24, align 8, !dbg !82
  %lt25 = icmp slt i64 %size, 8, !dbg !82
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !82
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !82
  br i1 %cond27, label %then28, label %else29, !dbg !82

else19:                                           ; preds = %merge12
  br label %merge20, !dbg !83

merge20:                                          ; preds = %else19, %merge54
  %ifval = phi i64 [ 0, %merge54 ], [ 0, %else19 ], !dbg !83
  %entry55 = load ptr, ptr %entry1, align 8, !dbg !83
  %v.i6456 = ptrtoint ptr %entry55 to i64, !dbg !83
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !83
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 3, !dbg !83
  %mode59 = load i64, ptr %field58, align 8, !dbg !83
  %a.ptr60 = inttoptr i64 %mode59 to ptr, !dbg !83
  %call61 = call i1 @pmp_mode_is_na4(ptr %a.ptr60), !dbg !83
  %p.nat62 = zext i1 %call61 to i64, !dbg !83
  %cond63 = trunc i64 %p.nat62 to i1, !dbg !83
  br i1 %cond63, label %then64, label %else65, !dbg !83

then28:                                           ; preds = %then18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !84

else29:                                           ; preds = %then18
  br label %merge30, !dbg !84

merge30:                                          ; preds = %else29
  %entry31 = load ptr, ptr %entry1, align 8, !dbg !84
  %v.i6432 = ptrtoint ptr %entry31 to i64, !dbg !84
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !84
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !84
  %size35 = load i64, ptr %field34, align 8, !dbg !84
  %call36 = call i1 @is_power_of_2(i64 %size35), !dbg !84
  %p.nat37 = zext i1 %call36 to i64, !dbg !84
  %not.cmp = icmp eq i64 %p.nat37, 0, !dbg !84
  %not = zext i1 %not.cmp to i64, !dbg !84
  %cond38 = trunc i64 %not to i1, !dbg !84
  br i1 %cond38, label %then39, label %else40, !dbg !84

then39:                                           ; preds = %merge30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !85

else40:                                           ; preds = %merge30
  br label %merge41, !dbg !85

merge41:                                          ; preds = %else40
  %entry42 = load ptr, ptr %entry1, align 8, !dbg !85
  %v.i6443 = ptrtoint ptr %entry42 to i64, !dbg !85
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !85
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !85
  %base = load i64, ptr %field45, align 8, !dbg !85
  %entry46 = load ptr, ptr %entry1, align 8, !dbg !85
  %v.i6447 = ptrtoint ptr %entry46 to i64, !dbg !85
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !85
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !85
  %size50 = load i64, ptr %field49, align 8, !dbg !85
  %sub = sub i64 %size50, 1, !dbg !85
  %and = and i64 %base, %sub, !dbg !85
  %ne = icmp ne i64 %and, 0, !dbg !85
  %ne.i64 = zext i1 %ne to i64, !dbg !85
  %cond51 = trunc i64 %ne.i64 to i1, !dbg !85
  br i1 %cond51, label %then52, label %else53, !dbg !85

then52:                                           ; preds = %merge41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !83

else53:                                           ; preds = %merge41
  br label %merge54, !dbg !83

merge54:                                          ; preds = %else53
  br label %merge20, !dbg !83

then64:                                           ; preds = %merge20
  %entry67 = load ptr, ptr %entry1, align 8, !dbg !83
  %v.i6468 = ptrtoint ptr %entry67 to i64, !dbg !83
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !83
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !83
  %size71 = load i64, ptr %field70, align 8, !dbg !83
  %ne72 = icmp ne i64 %size71, 4, !dbg !83
  %ne.i6473 = zext i1 %ne72 to i64, !dbg !83
  %cond74 = trunc i64 %ne.i6473 to i1, !dbg !83
  br i1 %cond74, label %then75, label %else76, !dbg !83

else65:                                           ; preds = %merge20
  br label %merge66, !dbg !86

merge66:                                          ; preds = %else65, %merge89
  %ifval90 = phi i64 [ 0, %merge89 ], [ 0, %else65 ], !dbg !86
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !87

then75:                                           ; preds = %then64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !88

else76:                                           ; preds = %then64
  br label %merge77, !dbg !88

merge77:                                          ; preds = %else76
  %entry78 = load ptr, ptr %entry1, align 8, !dbg !88
  %v.i6479 = ptrtoint ptr %entry78 to i64, !dbg !88
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !88
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !88
  %base82 = load i64, ptr %field81, align 8, !dbg !88
  %and83 = and i64 %base82, 3, !dbg !88
  %ne84 = icmp ne i64 %and83, 0, !dbg !88
  %ne.i6485 = zext i1 %ne84 to i64, !dbg !88
  %cond86 = trunc i64 %ne.i6485 to i1, !dbg !88
  br i1 %cond86, label %then87, label %else88, !dbg !88

then87:                                           ; preds = %merge77
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !86

else88:                                           ; preds = %merge77
  br label %merge89, !dbg !86

merge89:                                          ; preds = %else88
  br label %merge66, !dbg !86
}

define ptr @safety_tiers_for_config(ptr %0) !dbg !89 {
entry:
  %config = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %config, align 8, !dbg !87
  %tier3 = alloca i64, align 8, !dbg !94
  store i64 0, ptr %tier3, align 8, !dbg !94
    #dbg_declare(ptr %tier3, !91, !DIExpression(), !95)
  %config1 = load ptr, ptr %config, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !94
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %hardware = load i64, ptr %field, align 8, !dbg !94
  %a.ptr = inttoptr i64 %hardware to ptr, !dbg !94
  %call = call i1 @prot_hw_is_mpu(ptr %a.ptr), !dbg !94
  %p.nat = zext i1 %call to i64, !dbg !94
  %cond = trunc i64 %p.nat to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  store i64 1, ptr %tier3, align 8, !dbg !96
  br label %merge, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !96
  %config2 = load ptr, ptr %config, align 8, !dbg !96
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !96
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !96
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !96
  %hardware6 = load i64, ptr %field5, align 8, !dbg !96
  %a.ptr7 = inttoptr i64 %hardware6 to ptr, !dbg !96
  %call8 = call i1 @prot_hw_is_pmp(ptr %a.ptr7), !dbg !96
  %p.nat9 = zext i1 %call8 to i64, !dbg !96
  %cond10 = trunc i64 %p.nat9 to i1, !dbg !96
  br i1 %cond10, label %then11, label %else12, !dbg !96

then11:                                           ; preds = %merge
  store i64 1, ptr %tier3, align 8, !dbg !97
  br label %merge13, !dbg !97

else12:                                           ; preds = %merge
  br label %merge13, !dbg !97

merge13:                                          ; preds = %else12, %then11
  %ifval14 = phi i64 [ 1, %then11 ], [ 0, %else12 ], !dbg !97
  %config15 = load ptr, ptr %config, align 8, !dbg !97
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !97
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !97
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !97
  %hardware19 = load i64, ptr %field18, align 8, !dbg !97
  %a.ptr20 = inttoptr i64 %hardware19 to ptr, !dbg !97
  %call21 = call i1 @prot_hw_is_trustzone(ptr %a.ptr20), !dbg !97
  %p.nat22 = zext i1 %call21 to i64, !dbg !97
  %cond23 = trunc i64 %p.nat22 to i1, !dbg !97
  br i1 %cond23, label %then24, label %else25, !dbg !97

then24:                                           ; preds = %merge13
  store i64 1, ptr %tier3, align 8, !dbg !98
  br label %merge26, !dbg !98

else25:                                           ; preds = %merge13
  br label %merge26, !dbg !98

merge26:                                          ; preds = %else25, %then24
  %ifval27 = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !98
  %tier4 = alloca i64, align 8, !dbg !99
  %config28 = load ptr, ptr %config, align 8, !dbg !99
  %v.i6429 = ptrtoint ptr %config28 to i64, !dbg !99
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !99
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !99
  %hardware32 = load i64, ptr %field31, align 8, !dbg !99
  %a.ptr33 = inttoptr i64 %hardware32 to ptr, !dbg !99
  %call34 = call i1 @prot_hw_is_cheri(ptr %a.ptr33), !dbg !99
  %p.nat35 = zext i1 %call34 to i64, !dbg !99
  store i64 %p.nat35, ptr %tier4, align 8, !dbg !99
    #dbg_declare(ptr %tier4, !92, !DIExpression(), !100)
  %overhead = alloca i64, align 8, !dbg !101
  store i64 2, ptr %overhead, align 8, !dbg !101
    #dbg_declare(ptr %overhead, !93, !DIExpression(), !102)
  %config36 = load ptr, ptr %config, align 8, !dbg !101
  %v.i6437 = ptrtoint ptr %config36 to i64, !dbg !101
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !101
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !101
  %bounds_check_enabled = load i64, ptr %field39, align 8, !dbg !101
  %cond40 = trunc i64 %bounds_check_enabled to i1, !dbg !101
  br i1 %cond40, label %then41, label %else42, !dbg !101

then41:                                           ; preds = %merge26
  %overhead44 = load i64, ptr %overhead, align 8, !dbg !103
  %add = add i64 %overhead44, 3, !dbg !103
  store i64 %add, ptr %overhead, align 8, !dbg !103
  br label %merge43, !dbg !103

else42:                                           ; preds = %merge26
  br label %merge43, !dbg !103

merge43:                                          ; preds = %else42, %then41
  %ifval45 = phi i64 [ %add, %then41 ], [ 0, %else42 ], !dbg !103
  %config46 = load ptr, ptr %config, align 8, !dbg !103
  %v.i6447 = ptrtoint ptr %config46 to i64, !dbg !103
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !103
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 4, !dbg !103
  %stack_canary_enabled = load i64, ptr %field49, align 8, !dbg !103
  %cond50 = trunc i64 %stack_canary_enabled to i1, !dbg !103
  br i1 %cond50, label %then51, label %else52, !dbg !103

then51:                                           ; preds = %merge43
  %overhead54 = load i64, ptr %overhead, align 8, !dbg !104
  %add55 = add i64 %overhead54, 1, !dbg !104
  store i64 %add55, ptr %overhead, align 8, !dbg !104
  br label %merge53, !dbg !104

else52:                                           ; preds = %merge43
  br label %merge53, !dbg !104

merge53:                                          ; preds = %else52, %then51
  %ifval56 = phi i64 [ %add55, %then51 ], [ 0, %else52 ], !dbg !104
  %tier357 = load i64, ptr %tier3, align 8, !dbg !104
  %cond58 = trunc i64 %tier357 to i1, !dbg !104
  br i1 %cond58, label %then59, label %else60, !dbg !104

then59:                                           ; preds = %merge53
  %overhead62 = load i64, ptr %overhead, align 8, !dbg !105
  %add63 = add i64 %overhead62, 1, !dbg !105
  store i64 %add63, ptr %overhead, align 8, !dbg !105
  br label %merge61, !dbg !105

else60:                                           ; preds = %merge53
  br label %merge61, !dbg !105

merge61:                                          ; preds = %else60, %then59
  %ifval64 = phi i64 [ %add63, %then59 ], [ 0, %else60 ], !dbg !105
  %tier465 = load i64, ptr %tier4, align 8, !dbg !105
  %cond66 = trunc i64 %tier465 to i1, !dbg !105
  br i1 %cond66, label %then67, label %else68, !dbg !105

then67:                                           ; preds = %merge61
  %overhead70 = load i64, ptr %overhead, align 8, !dbg !106
  %add71 = add i64 %overhead70, 2, !dbg !106
  store i64 %add71, ptr %overhead, align 8, !dbg !106
  br label %merge69, !dbg !106

else68:                                           ; preds = %merge61
  br label %merge69, !dbg !106

merge69:                                          ; preds = %else68, %then67
  %ifval72 = phi i64 [ %add71, %then67 ], [ 0, %else68 ], !dbg !106
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %config73 = load ptr, ptr %config, align 8, !dbg !107
  %v.i6474 = ptrtoint ptr %config73 to i64, !dbg !107
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !107
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !107
  %bounds_check_enabled77 = load i64, ptr %field76, align 8, !dbg !107
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !107
  store i64 %bounds_check_enabled77, ptr %field78, align 8, !dbg !107
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !107
  store i64 1, ptr %field79, align 8, !dbg !107
  %tier380 = load i64, ptr %tier3, align 8, !dbg !107
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !107
  store i64 %tier380, ptr %field81, align 8, !dbg !107
  %tier482 = load i64, ptr %tier4, align 8, !dbg !107
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !107
  store i64 %tier482, ptr %field83, align 8, !dbg !107
  %overhead84 = load i64, ptr %overhead, align 8, !dbg !107
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !107
  store i64 %overhead84, ptr %field85, align 8, !dbg !107
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !107
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !107
  ret ptr %ret.ptr, !dbg !107
}

define ptr @protection_hw_name(i64 %0) !dbg !108 {
entry:
  %hw = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %hw, align 8, !dbg !107
  %hw1 = load i64, ptr %hw, align 8, !dbg !107
  %match.res = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res, align 8, !dbg !107
  %tag = and i64 %hw1, 255, !dbg !107
  %match.cmp = icmp eq i64 %tag, 0, !dbg !107
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !107

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !109
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !109
  ret ptr %ret.ptr, !dbg !109

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !110

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !110
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !110

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !111

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !111
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !111

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !112

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !112
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !112

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !113

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !113
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !113

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !109
}

define ptr @region_access_name(i64 %0) !dbg !114 {
entry:
  %access = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %access, align 8, !dbg !109
  %access1 = load i64, ptr %access, align 8, !dbg !109
  %match.res = alloca i64, align 8, !dbg !109
  store i64 0, ptr %match.res, align 8, !dbg !109
  %tag = and i64 %access1, 255, !dbg !109
  %match.cmp = icmp eq i64 %tag, 0, !dbg !109
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !109

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !115
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !115
  ret ptr %ret.ptr, !dbg !115

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !116

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !116
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !116

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !117

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !117
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !117

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !118

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !118
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !118

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !119

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !119
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !119

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !115
}

define ptr @mpu_region_type_name(i64 %0) !dbg !120 {
entry:
  %rt = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %rt, align 8, !dbg !115
  %rt1 = load i64, ptr %rt, align 8, !dbg !115
  %match.res = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res, align 8, !dbg !115
  %tag = and i64 %rt1, 255, !dbg !115
  %match.cmp = icmp eq i64 %tag, 0, !dbg !115
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !115

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !121
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !122

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !122
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !122

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !123

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !123
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !123

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !124

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !124
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !124

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !125

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !125
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !125

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !126

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !126
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !126

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !127

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !127
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !127

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !121
}

define ptr @pmp_address_mode_name(i64 %0) !dbg !128 {
entry:
  %mode = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %mode, align 8, !dbg !121
  %mode1 = load i64, ptr %mode, align 8, !dbg !121
  %match.res = alloca i64, align 8, !dbg !121
  store i64 0, ptr %match.res, align 8, !dbg !121
  %tag = and i64 %mode1, 255, !dbg !121
  %match.cmp = icmp eq i64 %tag, 0, !dbg !121
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !121

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !129
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !129
  ret ptr %ret.ptr, !dbg !129

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !130

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !130
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !130

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !131

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !131
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !131

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !132

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !132
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !132

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !129
}

define i64 @estimated_safety_overhead(ptr %0) !dbg !133 {
entry:
  %config = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %config, align 8, !dbg !129
  %bytes = alloca i64, align 8, !dbg !136
  store i64 0, ptr %bytes, align 8, !dbg !136
    #dbg_declare(ptr %bytes, !135, !DIExpression(), !137)
  %config1 = load ptr, ptr %config, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !136
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !136
  %bounds_check_enabled = load i64, ptr %field, align 8, !dbg !136
  %cond = trunc i64 %bounds_check_enabled to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !138
  %add = add i64 %bytes2, 64, !dbg !138
  store i64 %add, ptr %bytes, align 8, !dbg !138
  br label %merge, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !138
  %config3 = load ptr, ptr %config, align 8, !dbg !138
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !138
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !138
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !138
  %stack_canary_enabled = load i64, ptr %field6, align 8, !dbg !138
  %cond7 = trunc i64 %stack_canary_enabled to i1, !dbg !138
  br i1 %cond7, label %then8, label %else9, !dbg !138

then8:                                            ; preds = %merge
  %bytes11 = load i64, ptr %bytes, align 8, !dbg !139
  %add12 = add i64 %bytes11, 16, !dbg !139
  store i64 %add12, ptr %bytes, align 8, !dbg !139
  br label %merge10, !dbg !139

else9:                                            ; preds = %merge
  br label %merge10, !dbg !139

merge10:                                          ; preds = %else9, %then8
  %ifval13 = phi i64 [ %add12, %then8 ], [ 0, %else9 ], !dbg !139
  %bytes14 = load i64, ptr %bytes, align 8, !dbg !140
  %config15 = load ptr, ptr %config, align 8, !dbg !140
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !140
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !140
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 5, !dbg !140
  %null_guard_size = load i64, ptr %field18, align 8, !dbg !140
  %add19 = add i64 %bytes14, %null_guard_size, !dbg !140
  store i64 %add19, ptr %bytes, align 8, !dbg !140
  %bytes20 = load i64, ptr %bytes, align 8, !dbg !141
  %config21 = load ptr, ptr %config, align 8, !dbg !141
  %v.i6422 = ptrtoint ptr %config21 to i64, !dbg !141
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !141
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 6, !dbg !141
  %stack_guard_size = load i64, ptr %field24, align 8, !dbg !141
  %add25 = add i64 %bytes20, %stack_guard_size, !dbg !141
  store i64 %add25, ptr %bytes, align 8, !dbg !141
  %config26 = load ptr, ptr %config, align 8, !dbg !141
  %v.i6427 = ptrtoint ptr %config26 to i64, !dbg !141
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !141
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !141
  %hardware = load i64, ptr %field29, align 8, !dbg !141
  %a.ptr = inttoptr i64 %hardware to ptr, !dbg !141
  %call = call i1 @prot_hw_is_mpu(ptr %a.ptr), !dbg !141
  %p.nat = zext i1 %call to i64, !dbg !141
  %cond30 = trunc i64 %p.nat to i1, !dbg !141
  br i1 %cond30, label %then31, label %else32, !dbg !141

then31:                                           ; preds = %merge10
  %bytes34 = load i64, ptr %bytes, align 8, !dbg !142
  %config35 = load ptr, ptr %config, align 8, !dbg !142
  %v.i6436 = ptrtoint ptr %config35 to i64, !dbg !142
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !142
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !142
  %max_regions = load i64, ptr %field38, align 8, !dbg !142
  %mul = mul i64 %max_regions, 32, !dbg !142
  %add39 = add i64 %bytes34, %mul, !dbg !142
  store i64 %add39, ptr %bytes, align 8, !dbg !142
  br label %merge33, !dbg !142

else32:                                           ; preds = %merge10
  br label %merge33, !dbg !142

merge33:                                          ; preds = %else32, %then31
  %ifval40 = phi i64 [ %add39, %then31 ], [ 0, %else32 ], !dbg !142
  %config41 = load ptr, ptr %config, align 8, !dbg !142
  %v.i6442 = ptrtoint ptr %config41 to i64, !dbg !142
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !142
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !142
  %hardware45 = load i64, ptr %field44, align 8, !dbg !142
  %a.ptr46 = inttoptr i64 %hardware45 to ptr, !dbg !142
  %call47 = call i1 @prot_hw_is_pmp(ptr %a.ptr46), !dbg !142
  %p.nat48 = zext i1 %call47 to i64, !dbg !142
  %cond49 = trunc i64 %p.nat48 to i1, !dbg !142
  br i1 %cond49, label %then50, label %else51, !dbg !142

then50:                                           ; preds = %merge33
  %bytes53 = load i64, ptr %bytes, align 8, !dbg !143
  %config54 = load ptr, ptr %config, align 8, !dbg !143
  %v.i6455 = ptrtoint ptr %config54 to i64, !dbg !143
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !143
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !143
  %max_regions58 = load i64, ptr %field57, align 8, !dbg !143
  %mul59 = mul i64 %max_regions58, 16, !dbg !143
  %add60 = add i64 %bytes53, %mul59, !dbg !143
  store i64 %add60, ptr %bytes, align 8, !dbg !143
  br label %merge52, !dbg !143

else51:                                           ; preds = %merge33
  br label %merge52, !dbg !143

merge52:                                          ; preds = %else51, %then50
  %ifval61 = phi i64 [ %add60, %then50 ], [ 0, %else51 ], !dbg !143
  %config62 = load ptr, ptr %config, align 8, !dbg !143
  %v.i6463 = ptrtoint ptr %config62 to i64, !dbg !143
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !143
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 7, !dbg !143
  %trustzone_enabled = load i64, ptr %field65, align 8, !dbg !143
  %cond66 = trunc i64 %trustzone_enabled to i1, !dbg !143
  br i1 %cond66, label %then67, label %else68, !dbg !143

then67:                                           ; preds = %merge52
  %bytes70 = load i64, ptr %bytes, align 8, !dbg !144
  %add71 = add i64 %bytes70, 128, !dbg !144
  store i64 %add71, ptr %bytes, align 8, !dbg !144
  br label %merge69, !dbg !144

else68:                                           ; preds = %merge52
  br label %merge69, !dbg !144

merge69:                                          ; preds = %else68, %then67
  %ifval72 = phi i64 [ %add71, %then67 ], [ 0, %else68 ], !dbg !144
  %config73 = load ptr, ptr %config, align 8, !dbg !144
  %v.i6474 = ptrtoint ptr %config73 to i64, !dbg !144
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !144
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 8, !dbg !144
  %cheri_available = load i64, ptr %field76, align 8, !dbg !144
  %cond77 = trunc i64 %cheri_available to i1, !dbg !144
  br i1 %cond77, label %then78, label %else79, !dbg !144

then78:                                           ; preds = %merge69
  %bytes81 = load i64, ptr %bytes, align 8, !dbg !145
  %add82 = add i64 %bytes81, 256, !dbg !145
  store i64 %add82, ptr %bytes, align 8, !dbg !145
  br label %merge80, !dbg !145

else79:                                           ; preds = %merge69
  br label %merge80, !dbg !145

merge80:                                          ; preds = %else79, %then78
  %ifval83 = phi i64 [ %add82, %then78 ], [ 0, %else79 ], !dbg !145
  %bytes84 = load i64, ptr %bytes, align 8, !dbg !146
  ret i64 %bytes84, !dbg !146
}

define i64 @safety_config_hardware(ptr %0) !dbg !147 {
entry:
  %config = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %config, align 8, !dbg !146
  %config1 = load ptr, ptr %config, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !148
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !148
  %hardware = load i64, ptr %field, align 8, !dbg !148
  ret i64 %hardware, !dbg !148
}

define i64 @safety_config_max_regions(ptr %0) !dbg !149 {
entry:
  %config = alloca ptr, align 8, !dbg !148
  store ptr %0, ptr %config, align 8, !dbg !148
  %config1 = load ptr, ptr %config, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !150
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !150
  %max_regions = load i64, ptr %field, align 8, !dbg !150
  ret i64 %max_regions, !dbg !150
}

define i64 @safety_config_null_guard_size(ptr %0) !dbg !151 {
entry:
  %config = alloca ptr, align 8, !dbg !150
  store ptr %0, ptr %config, align 8, !dbg !150
  %config1 = load ptr, ptr %config, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !152
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !152
  %null_guard_size = load i64, ptr %field, align 8, !dbg !152
  ret i64 %null_guard_size, !dbg !152
}

define i64 @safety_config_stack_guard_size(ptr %0) !dbg !153 {
entry:
  %config = alloca ptr, align 8, !dbg !152
  store ptr %0, ptr %config, align 8, !dbg !152
  %config1 = load ptr, ptr %config, align 8, !dbg !154
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !154
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !154
  %stack_guard_size = load i64, ptr %field, align 8, !dbg !154
  ret i64 %stack_guard_size, !dbg !154
}

define i1 @safety_config_bounds_check_enabled(ptr %0) !dbg !155 {
entry:
  %config = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %config, align 8, !dbg !154
  %config1 = load ptr, ptr %config, align 8, !dbg !156
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !156
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !156
  %bounds_check_enabled = load i64, ptr %field, align 8, !dbg !156
  %r.i1 = trunc i64 %bounds_check_enabled to i1, !dbg !156
  ret i1 %r.i1, !dbg !156
}

define i1 @safety_config_stack_canary_enabled(ptr %0) !dbg !157 {
entry:
  %config = alloca ptr, align 8, !dbg !156
  store ptr %0, ptr %config, align 8, !dbg !156
  %config1 = load ptr, ptr %config, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !158
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !158
  %stack_canary_enabled = load i64, ptr %field, align 8, !dbg !158
  %r.i1 = trunc i64 %stack_canary_enabled to i1, !dbg !158
  ret i1 %r.i1, !dbg !158
}

define i1 @safety_tier1_enabled(ptr %0) !dbg !159 {
entry:
  %info = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %info, align 8, !dbg !158
  %info1 = load ptr, ptr %info, align 8, !dbg !160
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !160
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !160
  %tier1_active = load i64, ptr %field, align 8, !dbg !160
  %r.i1 = trunc i64 %tier1_active to i1, !dbg !160
  ret i1 %r.i1, !dbg !160
}

define i1 @safety_tier2_enabled(ptr %0) !dbg !161 {
entry:
  %info = alloca ptr, align 8, !dbg !160
  store ptr %0, ptr %info, align 8, !dbg !160
  %info1 = load ptr, ptr %info, align 8, !dbg !162
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !162
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !162
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !162
  %tier2_active = load i64, ptr %field, align 8, !dbg !162
  %r.i1 = trunc i64 %tier2_active to i1, !dbg !162
  ret i1 %r.i1, !dbg !162
}

define i1 @safety_tier3_enabled(ptr %0) !dbg !163 {
entry:
  %info = alloca ptr, align 8, !dbg !162
  store ptr %0, ptr %info, align 8, !dbg !162
  %info1 = load ptr, ptr %info, align 8, !dbg !164
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !164
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !164
  %tier3_active = load i64, ptr %field, align 8, !dbg !164
  %r.i1 = trunc i64 %tier3_active to i1, !dbg !164
  ret i1 %r.i1, !dbg !164
}

define i1 @safety_tier4_enabled(ptr %0) !dbg !165 {
entry:
  %info = alloca ptr, align 8, !dbg !164
  store ptr %0, ptr %info, align 8, !dbg !164
  %info1 = load ptr, ptr %info, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !166
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !166
  %tier4_active = load i64, ptr %field, align 8, !dbg !166
  %r.i1 = trunc i64 %tier4_active to i1, !dbg !166
  ret i1 %r.i1, !dbg !166
}

define i64 @safety_tier_overhead_pct(ptr %0) !dbg !167 {
entry:
  %info = alloca ptr, align 8, !dbg !166
  store ptr %0, ptr %info, align 8, !dbg !166
  %info1 = load ptr, ptr %info, align 8, !dbg !168
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !168
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !168
  %estimated_overhead_pct = load i64, ptr %field, align 8, !dbg !168
  ret i64 %estimated_overhead_pct, !dbg !168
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
!11 = !DILocation(line: 100, scope: !6)
!12 = !DILocation(line: 102, column: 22, scope: !6)
!13 = !DILocation(line: 103, column: 25, scope: !6)
!14 = !DILocation(line: 104, column: 9, scope: !6)
!15 = !DILocation(line: 107, column: 22, scope: !6)
!16 = !DILocation(line: 108, column: 25, scope: !6)
!17 = !DILocation(line: 109, column: 9, scope: !6)
!18 = !DILocation(line: 112, column: 22, scope: !6)
!19 = !DILocation(line: 113, column: 25, scope: !6)
!20 = !DILocation(line: 114, column: 9, scope: !6)
!21 = !DILocation(line: 117, column: 22, scope: !6)
!22 = !DILocation(line: 118, column: 25, scope: !6)
!23 = !DILocation(line: 119, column: 9, scope: !6)
!24 = !DILocation(line: 123, column: 22, scope: !6)
!25 = !DILocation(line: 124, column: 25, scope: !6)
!26 = !DILocation(line: 125, column: 9, scope: !6)
!27 = !DILocation(line: 128, column: 22, scope: !6)
!28 = !DILocation(line: 129, column: 25, scope: !6)
!29 = !DILocation(line: 130, column: 9, scope: !6)
!30 = !DILocation(line: 133, column: 22, scope: !6)
!31 = !DILocation(line: 134, column: 25, scope: !6)
!32 = !DILocation(line: 135, column: 29, scope: !6)
!33 = !DILocation(line: 136, column: 9, scope: !6)
!34 = !DILocation(line: 138, column: 5, scope: !6)
!35 = distinct !DISubprogram(name: "new_mpu_region", linkageName: "new_mpu_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 141, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "new_pmp_entry", linkageName: "new_pmp_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 152, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "mpu_region_new", linkageName: "mpu_region_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 163, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "pmp_entry_new", linkageName: "pmp_entry_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 175, column: 5, scope: !41)
!43 = distinct !DISubprogram(name: "is_power_of_2", linkageName: "is_power_of_2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 187, column: 17, scope: !43)
!45 = !DILocation(line: 188, column: 5, scope: !43)
!46 = distinct !DISubprogram(name: "prot_hw_is_mpu", linkageName: "prot_hw_is_mpu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 194, column: 16, scope: !46)
!48 = !DILocation(line: 193, column: 43, scope: !46)
!49 = distinct !DISubprogram(name: "prot_hw_is_pmp", linkageName: "prot_hw_is_pmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 200, column: 16, scope: !49)
!51 = !DILocation(line: 199, column: 43, scope: !49)
!52 = distinct !DISubprogram(name: "prot_hw_is_trustzone", linkageName: "prot_hw_is_trustzone", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 206, column: 16, scope: !52)
!54 = !DILocation(line: 205, column: 49, scope: !52)
!55 = distinct !DISubprogram(name: "prot_hw_is_cheri", linkageName: "prot_hw_is_cheri", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 212, column: 16, scope: !55)
!57 = !DILocation(line: 211, column: 45, scope: !55)
!58 = distinct !DISubprogram(name: "pmp_mode_is_napot", linkageName: "pmp_mode_is_napot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 218, column: 16, scope: !58)
!60 = !DILocation(line: 217, column: 38, scope: !58)
!61 = distinct !DISubprogram(name: "pmp_mode_is_na4", linkageName: "pmp_mode_is_na4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 224, column: 16, scope: !61)
!63 = !DILocation(line: 223, column: 36, scope: !61)
!64 = distinct !DISubprogram(name: "standard_mpu_layout", linkageName: "standard_mpu_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 231, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "mpu_region_description", linkageName: "mpu_region_description", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 235, column: 21, scope: !66)
!68 = !DILocation(line: 236, column: 21, scope: !66)
!69 = !DILocation(line: 237, column: 21, scope: !66)
!70 = !DILocation(line: 238, column: 21, scope: !66)
!71 = !DILocation(line: 239, column: 21, scope: !66)
!72 = !DILocation(line: 240, column: 5, scope: !66)
!73 = distinct !DISubprogram(name: "validate_mpu_region", linkageName: "validate_mpu_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 245, column: 9, scope: !73)
!75 = !DILocation(line: 248, column: 9, scope: !73)
!76 = !DILocation(line: 251, column: 9, scope: !73)
!77 = !DILocation(line: 253, column: 5, scope: !73)
!78 = distinct !DISubprogram(name: "standard_pmp_layout", linkageName: "standard_pmp_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 259, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "validate_pmp_entry", linkageName: "validate_pmp_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 264, column: 9, scope: !80)
!82 = !DILocation(line: 267, column: 9, scope: !80)
!83 = !DILocation(line: 275, column: 13, scope: !80)
!84 = !DILocation(line: 270, column: 29, scope: !80)
!85 = !DILocation(line: 272, column: 13, scope: !80)
!86 = !DILocation(line: 280, column: 36, scope: !80)
!87 = !DILocation(line: 282, column: 5, scope: !80)
!88 = !DILocation(line: 279, column: 30, scope: !80)
!89 = distinct !DISubprogram(name: "safety_tiers_for_config", linkageName: "safety_tiers_for_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92, !93}
!91 = !DILocalVariable(name: "tier3", scope: !89, file: !1, line: 287, type: !9)
!92 = !DILocalVariable(name: "tier4", scope: !89, file: !1, line: 291, type: !9)
!93 = !DILocalVariable(name: "overhead", scope: !89, file: !1, line: 292, type: !9)
!94 = !DILocation(line: 287, column: 5, scope: !89)
!95 = !DILocation(line: 287, scope: !89)
!96 = !DILocation(line: 288, column: 48, scope: !89)
!97 = !DILocation(line: 289, column: 48, scope: !89)
!98 = !DILocation(line: 290, column: 54, scope: !89)
!99 = !DILocation(line: 291, column: 5, scope: !89)
!100 = !DILocation(line: 291, scope: !89)
!101 = !DILocation(line: 292, column: 5, scope: !89)
!102 = !DILocation(line: 292, scope: !89)
!103 = !DILocation(line: 293, column: 47, scope: !89)
!104 = !DILocation(line: 294, column: 47, scope: !89)
!105 = !DILocation(line: 295, column: 25, scope: !89)
!106 = !DILocation(line: 296, column: 25, scope: !89)
!107 = !DILocation(line: 297, column: 5, scope: !89)
!108 = distinct !DISubprogram(name: "protection_hw_name", linkageName: "protection_hw_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 313, column: 45, scope: !108)
!110 = !DILocation(line: 309, column: 44, scope: !108)
!111 = !DILocation(line: 310, column: 43, scope: !108)
!112 = !DILocation(line: 311, column: 43, scope: !108)
!113 = !DILocation(line: 312, column: 49, scope: !108)
!114 = distinct !DISubprogram(name: "region_access_name", linkageName: "region_access_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 323, column: 44, scope: !114)
!116 = !DILocation(line: 319, column: 42, scope: !114)
!117 = !DILocation(line: 320, column: 42, scope: !114)
!118 = !DILocation(line: 321, column: 43, scope: !114)
!119 = !DILocation(line: 322, column: 45, scope: !114)
!120 = distinct !DISubprogram(name: "mpu_region_type_name", linkageName: "mpu_region_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 335, column: 35, scope: !120)
!122 = !DILocation(line: 329, column: 36, scope: !120)
!123 = !DILocation(line: 330, column: 37, scope: !120)
!124 = !DILocation(line: 331, column: 37, scope: !120)
!125 = !DILocation(line: 332, column: 36, scope: !120)
!126 = !DILocation(line: 333, column: 42, scope: !120)
!127 = !DILocation(line: 334, column: 38, scope: !120)
!128 = distinct !DISubprogram(name: "pmp_address_mode_name", linkageName: "pmp_address_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 344, column: 38, scope: !128)
!130 = !DILocation(line: 341, column: 36, scope: !128)
!131 = !DILocation(line: 342, column: 36, scope: !128)
!132 = !DILocation(line: 343, column: 36, scope: !128)
!133 = distinct !DISubprogram(name: "estimated_safety_overhead", linkageName: "estimated_safety_overhead", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135}
!135 = !DILocalVariable(name: "bytes", scope: !133, file: !1, line: 352, type: !9)
!136 = !DILocation(line: 352, column: 5, scope: !133)
!137 = !DILocation(line: 352, scope: !133)
!138 = !DILocation(line: 353, column: 44, scope: !133)
!139 = !DILocation(line: 354, column: 44, scope: !133)
!140 = !DILocation(line: 355, column: 11, scope: !133)
!141 = !DILocation(line: 356, column: 11, scope: !133)
!142 = !DILocation(line: 357, column: 48, scope: !133)
!143 = !DILocation(line: 358, column: 48, scope: !133)
!144 = !DILocation(line: 359, column: 41, scope: !133)
!145 = !DILocation(line: 360, column: 39, scope: !133)
!146 = !DILocation(line: 361, column: 5, scope: !133)
!147 = distinct !DISubprogram(name: "safety_config_hardware", linkageName: "safety_config_hardware", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 365, column: 5, scope: !147)
!149 = distinct !DISubprogram(name: "safety_config_max_regions", linkageName: "safety_config_max_regions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 369, column: 5, scope: !149)
!151 = distinct !DISubprogram(name: "safety_config_null_guard_size", linkageName: "safety_config_null_guard_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 373, column: 5, scope: !151)
!153 = distinct !DISubprogram(name: "safety_config_stack_guard_size", linkageName: "safety_config_stack_guard_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 377, column: 5, scope: !153)
!155 = distinct !DISubprogram(name: "safety_config_bounds_check_enabled", linkageName: "safety_config_bounds_check_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 381, column: 5, scope: !155)
!157 = distinct !DISubprogram(name: "safety_config_stack_canary_enabled", linkageName: "safety_config_stack_canary_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = !DILocation(line: 385, column: 5, scope: !157)
!159 = distinct !DISubprogram(name: "safety_tier1_enabled", linkageName: "safety_tier1_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 389, column: 5, scope: !159)
!161 = distinct !DISubprogram(name: "safety_tier2_enabled", linkageName: "safety_tier2_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 393, column: 5, scope: !161)
!163 = distinct !DISubprogram(name: "safety_tier3_enabled", linkageName: "safety_tier3_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!164 = !DILocation(line: 397, column: 5, scope: !163)
!165 = distinct !DISubprogram(name: "safety_tier4_enabled", linkageName: "safety_tier4_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 401, column: 5, scope: !165)
!167 = distinct !DISubprogram(name: "safety_tier_overhead_pct", linkageName: "safety_tier_overhead_pct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!168 = !DILocation(line: 405, column: 5, scope: !167)
