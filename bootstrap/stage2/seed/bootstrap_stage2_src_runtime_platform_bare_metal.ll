; ModuleID = 'bootstrap/stage2/src/runtime/platform/bare_metal.vl'
source_filename = "bootstrap/stage2/src/runtime/platform/bare_metal.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"register_only\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"stack_ready\00" }>
@.vstr.2 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"memory_ready\00" }>
@.vstr.3 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"runtime_ready\00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"app_running\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m7\00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"cortex_a53\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"flash\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"sram\00" }>
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"peripheral\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ext_ram\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ccm\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"dtcm\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"itcm\00" }>
@.vstr.19 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.21 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m7\00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"cortex_a53\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.26 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"stack_top is below sram_base\00" }>
@.vstr.27 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"stack_top exceeds SRAM range\00" }>
@.vstr.28 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"heap_base is below sram_base\00" }>
@.vstr.29 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"heap exceeds SRAM range\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.31 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"AVR does not support FPU\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.33 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Cortex-M0 does not support FPU\00" }>
@.vstr.34 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"sram_size must be positive\00" }>
@.vstr.35 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"clock_hz must be positive\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"Disable interrupts and set processor mode\00" }>
@.vstr.38 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"Initialize stack pointer\00" }>
@.vstr.39 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"Copy .data from flash and zero .bss\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m7\00" }>
@.vstr.41 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"Enable FPU coprocessor\00" }>
@.vstr.42 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"Enable I-cache and D-cache\00" }>
@.vstr.43 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Initialize allocator and timer\00" }>
@.vstr.44 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Call user main\00" }>
@.vstr.45 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unknown step\00" }>
@.vstr.46 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.47 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"Enable FPU coprocessor\00" }>
@.vstr.48 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Initialize allocator and timer\00" }>
@.vstr.49 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Call user main\00" }>
@.vstr.50 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unknown step\00" }>
@.vstr.51 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"cortex_a53\00" }>
@.vstr.52 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"Switch from EL2 to EL1\00" }>
@.vstr.53 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"Configure MMU page tables\00" }>
@.vstr.54 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Enable FPU and NEON\00" }>
@.vstr.55 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Enable caches\00" }>
@.vstr.56 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"Initialize allocator and call main\00" }>
@.vstr.57 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unknown step\00" }>
@.vstr.58 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.59 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"Enable FPU in mstatus\00" }>
@.vstr.60 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Initialize allocator and timer\00" }>
@.vstr.61 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Call user main\00" }>
@.vstr.62 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unknown step\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.64 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"Initialize allocator and call main\00" }>
@.vstr.65 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unknown step\00" }>
@.vstr.66 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Initialize allocator and timer\00" }>
@.vstr.67 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Call user main\00" }>
@.vstr.68 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unknown step\00" }>

define i64 @BootPhase.PhaseRegisterOnly() {
entry:
  ret i64 0
}

define i64 @BootPhase.PhaseStackReady() {
entry:
  ret i64 1
}

define i64 @BootPhase.PhaseMemoryReady() {
entry:
  ret i64 2
}

define i64 @BootPhase.PhaseRuntimeReady() {
entry:
  ret i64 3
}

define i64 @BootPhase.PhaseAppRunning() {
entry:
  ret i64 4
}

define i64 @BareMetalArch.BareArchCortexM0() {
entry:
  ret i64 0
}

define i64 @BareMetalArch.BareArchCortexM4() {
entry:
  ret i64 1
}

define i64 @BareMetalArch.BareArchCortexM7() {
entry:
  ret i64 2
}

define i64 @BareMetalArch.BareArchCortexA53() {
entry:
  ret i64 3
}

define i64 @BareMetalArch.BareArchRiscv32() {
entry:
  ret i64 4
}

define i64 @BareMetalArch.BareArchRiscv64() {
entry:
  ret i64 5
}

define i64 @BareMetalArch.BareArchAvr() {
entry:
  ret i64 6
}

define i64 @MemoryRegionKind.RegionFlash() {
entry:
  ret i64 0
}

define i64 @MemoryRegionKind.RegionSram() {
entry:
  ret i64 1
}

define i64 @MemoryRegionKind.RegionPeripheral() {
entry:
  ret i64 2
}

define i64 @MemoryRegionKind.RegionExtRam() {
entry:
  ret i64 3
}

define i64 @MemoryRegionKind.RegionCcm() {
entry:
  ret i64 4
}

define i64 @MemoryRegionKind.RegionDtcm() {
entry:
  ret i64 5
}

define i64 @MemoryRegionKind.RegionItcm() {
entry:
  ret i64 6
}

define i64 @MemoryRegion.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MemoryRegion.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @MemoryRegion.__field_set_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @MemoryRegion.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_is_executable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_executable = load i64, ptr %f.ptr, align 8
  ret i64 %is_executable
}

define i64 @MemoryRegion.__field_set_is_executable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_is_writable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_writable = load i64, ptr %f.ptr, align 8
  ret i64 %is_writable
}

define i64 @MemoryRegion.__field_set_is_writable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_is_cacheable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %is_cacheable = load i64, ptr %f.ptr, align 8
  ret i64 %is_cacheable
}

define i64 @MemoryRegion.__field_set_is_cacheable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_arch(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %arch = load i64, ptr %f.ptr, align 8
  ret i64 %arch
}

define i64 @BareMetalConfig.__field_set_arch(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_clock_hz(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %clock_hz = load i64, ptr %f.ptr, align 8
  ret i64 %clock_hz
}

define i64 @BareMetalConfig.__field_set_clock_hz(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_flash_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %flash_base = load i64, ptr %f.ptr, align 8
  ret i64 %flash_base
}

define i64 @BareMetalConfig.__field_set_flash_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_sram_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %sram_base = load i64, ptr %f.ptr, align 8
  ret i64 %sram_base
}

define i64 @BareMetalConfig.__field_set_sram_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_sram_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %sram_size = load i64, ptr %f.ptr, align 8
  ret i64 %sram_size
}

define i64 @BareMetalConfig.__field_set_sram_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_stack_top(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %stack_top = load i64, ptr %f.ptr, align 8
  ret i64 %stack_top
}

define i64 @BareMetalConfig.__field_set_stack_top(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_heap_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %heap_base = load i64, ptr %f.ptr, align 8
  ret i64 %heap_base
}

define i64 @BareMetalConfig.__field_set_heap_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_heap_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %heap_size = load i64, ptr %f.ptr, align 8
  ret i64 %heap_size
}

define i64 @BareMetalConfig.__field_set_heap_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_fpu(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %has_fpu = load i64, ptr %f.ptr, align 8
  ret i64 %has_fpu
}

define i64 @BareMetalConfig.__field_set_has_fpu(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_mpu(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %has_mpu = load i64, ptr %f.ptr, align 8
  ret i64 %has_mpu
}

define i64 @BareMetalConfig.__field_set_has_mpu(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_mmu(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %has_mmu = load i64, ptr %f.ptr, align 8
  ret i64 %has_mmu
}

define i64 @BareMetalConfig.__field_set_has_mmu(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_cache(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %has_cache = load i64, ptr %f.ptr, align 8
  ret i64 %has_cache
}

define i64 @BareMetalConfig.__field_set_has_cache(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_dma(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %has_dma = load i64, ptr %f.ptr, align 8
  ret i64 %has_dma
}

define i64 @BareMetalConfig.__field_set_has_dma(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_watchdog_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %watchdog_timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %watchdog_timeout_ms
}

define i64 @BareMetalConfig.__field_set_watchdog_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_num_regions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %num_regions = load i64, ptr %f.ptr, align 8
  ret i64 %num_regions
}

define i64 @BareMetalConfig.__field_set_num_regions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_phase(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %phase = load i64, ptr %f.ptr, align 8
  ret i64 %phase
}

define i64 @BootSequenceStep.__field_set_phase(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @BootSequenceStep.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_requires_stack(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %requires_stack = load i64, ptr %f.ptr, align 8
  ret i64 %requires_stack
}

define i64 @BootSequenceStep.__field_set_requires_stack(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_requires_memory(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %requires_memory = load i64, ptr %f.ptr, align 8
  ret i64 %requires_memory
}

define i64 @BootSequenceStep.__field_set_requires_memory(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_is_arch_specific(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_arch_specific = load i64, ptr %f.ptr, align 8
  ret i64 %is_arch_specific
}

define i64 @BootSequenceStep.__field_set_is_arch_specific(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @phase_name(i64 %0) !dbg !2 {
entry:
  %phase = alloca i64, align 8
  store i64 %0, ptr %phase, align 8
  %phase1 = load i64, ptr %phase, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %phase1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @arch_name(i64 %0) !dbg !10 {
entry:
  %arch = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %arch, align 8, !dbg !5
  %arch1 = load i64, ptr %arch, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %arch1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !12
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !12

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !13
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !13

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !14
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !14

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !15
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !15

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !16
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !16

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !17
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !17

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define ptr @region_kind_name(i64 %0) !dbg !18 {
entry:
  %kind = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %kind, align 8, !dbg !11
  %kind1 = load i64, ptr %kind, align 8, !dbg !11
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %kind1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !23
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !23

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !24
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !24

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !25

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !25
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !25

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !19
}

define ptr @new_bare_metal_config() !dbg !26 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 1, ptr %field, align 8, !dbg !27
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 168000000, ptr %field1, align 8, !dbg !27
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 134217728, ptr %field2, align 8, !dbg !27
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 536870912, ptr %field3, align 8, !dbg !27
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 131072, ptr %field4, align 8, !dbg !27
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !27
  store i64 537001984, ptr %field5, align 8, !dbg !27
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !27
  store i64 536879104, ptr %field6, align 8, !dbg !27
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !27
  store i64 114688, ptr %field7, align 8, !dbg !27
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !27
  store i64 1, ptr %field8, align 8, !dbg !27
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !27
  store i64 1, ptr %field9, align 8, !dbg !27
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !27
  store i64 0, ptr %field10, align 8, !dbg !27
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !27
  store i64 0, ptr %field11, align 8, !dbg !27
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !27
  store i64 1, ptr %field12, align 8, !dbg !27
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !27
  store i64 0, ptr %field13, align 8, !dbg !27
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !27
  store i64 3, ptr %field14, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27
}

declare noalias ptr @malloc(i32)

define ptr @config_for_arch(ptr %0) !dbg !28 {
entry:
  %arch_name_str = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %arch_name_str, align 8, !dbg !27
  %arch_name_str1 = load ptr, ptr %arch_name_str, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %arch_name_str1 to i64, !dbg !27
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !27
  %cond = trunc i64 %streq to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 0, ptr %field, align 8, !dbg !29
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 48000000, ptr %field2, align 8, !dbg !29
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 134217728, ptr %field3, align 8, !dbg !29
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !29
  store i64 536870912, ptr %field4, align 8, !dbg !29
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !29
  store i64 32768, ptr %field5, align 8, !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !29
  store i64 536903680, ptr %field6, align 8, !dbg !29
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !29
  store i64 536875008, ptr %field7, align 8, !dbg !29
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !29
  store i64 24576, ptr %field8, align 8, !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !29
  store i64 0, ptr %field9, align 8, !dbg !29
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !29
  store i64 0, ptr %field10, align 8, !dbg !29
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !29
  store i64 0, ptr %field11, align 8, !dbg !29
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !29
  store i64 0, ptr %field12, align 8, !dbg !29
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !29
  store i64 0, ptr %field13, align 8, !dbg !29
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !29
  store i64 0, ptr %field14, align 8, !dbg !29
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !29
  store i64 3, ptr %field15, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %arch_name_str16 = load ptr, ptr %arch_name_str, align 8, !dbg !29
  %v.i6417 = ptrtoint ptr %arch_name_str16 to i64, !dbg !29
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !29
  %cond19 = trunc i64 %streq18 to i1, !dbg !29
  br i1 %cond19, label %then20, label %else21, !dbg !29

then20:                                           ; preds = %merge
  %call = call ptr @new_bare_metal_config(), !dbg !30
  %r.nat = ptrtoint ptr %call to i64, !dbg !30
  %ret.ptr23 = inttoptr i64 %r.nat to ptr, !dbg !30
  ret ptr %ret.ptr23, !dbg !30

else21:                                           ; preds = %merge
  br label %merge22, !dbg !30

merge22:                                          ; preds = %else21
  %arch_name_str24 = load ptr, ptr %arch_name_str, align 8, !dbg !30
  %v.i6425 = ptrtoint ptr %arch_name_str24 to i64, !dbg !30
  %streq26 = call i64 @str_eq(i64 %v.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !30
  %cond27 = trunc i64 %streq26 to i1, !dbg !30
  br i1 %cond27, label %then28, label %else29, !dbg !30

then28:                                           ; preds = %merge22
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !31
  store i64 2, ptr %field32, align 8, !dbg !31
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !31
  store i64 216000000, ptr %field33, align 8, !dbg !31
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !31
  store i64 134217728, ptr %field34, align 8, !dbg !31
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !31
  store i64 536870912, ptr %field35, align 8, !dbg !31
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 4, !dbg !31
  store i64 524288, ptr %field36, align 8, !dbg !31
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 5, !dbg !31
  store i64 537395200, ptr %field37, align 8, !dbg !31
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 6, !dbg !31
  store i64 536887296, ptr %field38, align 8, !dbg !31
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 7, !dbg !31
  store i64 491520, ptr %field39, align 8, !dbg !31
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 8, !dbg !31
  store i64 1, ptr %field40, align 8, !dbg !31
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 9, !dbg !31
  store i64 1, ptr %field41, align 8, !dbg !31
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 10, !dbg !31
  store i64 0, ptr %field42, align 8, !dbg !31
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 11, !dbg !31
  store i64 1, ptr %field43, align 8, !dbg !31
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 12, !dbg !31
  store i64 1, ptr %field44, align 8, !dbg !31
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 13, !dbg !31
  store i64 0, ptr %field45, align 8, !dbg !31
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 14, !dbg !31
  store i64 6, ptr %field46, align 8, !dbg !31
  %struct.i6447 = ptrtoint ptr %struct31 to i64, !dbg !31
  %ret.ptr48 = inttoptr i64 %struct.i6447 to ptr, !dbg !31
  ret ptr %ret.ptr48, !dbg !31

else29:                                           ; preds = %merge22
  br label %merge30, !dbg !31

merge30:                                          ; preds = %else29
  %arch_name_str49 = load ptr, ptr %arch_name_str, align 8, !dbg !31
  %v.i6450 = ptrtoint ptr %arch_name_str49 to i64, !dbg !31
  %streq51 = call i64 @str_eq(i64 %v.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !31
  %cond52 = trunc i64 %streq51 to i1, !dbg !31
  br i1 %cond52, label %then53, label %else54, !dbg !31

then53:                                           ; preds = %merge30
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !32
  store i64 3, ptr %field57, align 8, !dbg !32
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !32
  store i64 1200000000, ptr %field58, align 8, !dbg !32
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 2, !dbg !32
  store i64 0, ptr %field59, align 8, !dbg !32
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 3, !dbg !32
  store i64 2147483648, ptr %field60, align 8, !dbg !32
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 4, !dbg !32
  store i64 1048576, ptr %field61, align 8, !dbg !32
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 5, !dbg !32
  store i64 2148532224, ptr %field62, align 8, !dbg !32
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 6, !dbg !32
  store i64 2147516416, ptr %field63, align 8, !dbg !32
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 7, !dbg !32
  store i64 983040, ptr %field64, align 8, !dbg !32
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 8, !dbg !32
  store i64 1, ptr %field65, align 8, !dbg !32
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 9, !dbg !32
  store i64 0, ptr %field66, align 8, !dbg !32
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 10, !dbg !32
  store i64 1, ptr %field67, align 8, !dbg !32
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 11, !dbg !32
  store i64 1, ptr %field68, align 8, !dbg !32
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 12, !dbg !32
  store i64 1, ptr %field69, align 8, !dbg !32
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 13, !dbg !32
  store i64 0, ptr %field70, align 8, !dbg !32
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 14, !dbg !32
  store i64 4, ptr %field71, align 8, !dbg !32
  %struct.i6472 = ptrtoint ptr %struct56 to i64, !dbg !32
  %ret.ptr73 = inttoptr i64 %struct.i6472 to ptr, !dbg !32
  ret ptr %ret.ptr73, !dbg !32

else54:                                           ; preds = %merge30
  br label %merge55, !dbg !32

merge55:                                          ; preds = %else54
  %arch_name_str74 = load ptr, ptr %arch_name_str, align 8, !dbg !32
  %v.i6475 = ptrtoint ptr %arch_name_str74 to i64, !dbg !32
  %streq76 = call i64 @str_eq(i64 %v.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !32
  %cond77 = trunc i64 %streq76 to i1, !dbg !32
  br i1 %cond77, label %then78, label %else79, !dbg !32

then78:                                           ; preds = %merge55
  %struct81 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 0, !dbg !33
  store i64 4, ptr %field82, align 8, !dbg !33
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 1, !dbg !33
  store i64 100000000, ptr %field83, align 8, !dbg !33
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 2, !dbg !33
  store i64 536870912, ptr %field84, align 8, !dbg !33
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 3, !dbg !33
  store i64 2147483648, ptr %field85, align 8, !dbg !33
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 4, !dbg !33
  store i64 65536, ptr %field86, align 8, !dbg !33
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 5, !dbg !33
  store i64 2147549184, ptr %field87, align 8, !dbg !33
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 6, !dbg !33
  store i64 2147487744, ptr %field88, align 8, !dbg !33
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 7, !dbg !33
  store i64 57344, ptr %field89, align 8, !dbg !33
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 8, !dbg !33
  store i64 0, ptr %field90, align 8, !dbg !33
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 9, !dbg !33
  store i64 0, ptr %field91, align 8, !dbg !33
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 10, !dbg !33
  store i64 0, ptr %field92, align 8, !dbg !33
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 11, !dbg !33
  store i64 0, ptr %field93, align 8, !dbg !33
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 12, !dbg !33
  store i64 0, ptr %field94, align 8, !dbg !33
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 13, !dbg !33
  store i64 0, ptr %field95, align 8, !dbg !33
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 14, !dbg !33
  store i64 3, ptr %field96, align 8, !dbg !33
  %struct.i6497 = ptrtoint ptr %struct81 to i64, !dbg !33
  %ret.ptr98 = inttoptr i64 %struct.i6497 to ptr, !dbg !33
  ret ptr %ret.ptr98, !dbg !33

else79:                                           ; preds = %merge55
  br label %merge80, !dbg !33

merge80:                                          ; preds = %else79
  %arch_name_str99 = load ptr, ptr %arch_name_str, align 8, !dbg !33
  %v.i64100 = ptrtoint ptr %arch_name_str99 to i64, !dbg !33
  %streq101 = call i64 @str_eq(i64 %v.i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !33
  %cond102 = trunc i64 %streq101 to i1, !dbg !33
  br i1 %cond102, label %then103, label %else104, !dbg !33

then103:                                          ; preds = %merge80
  %struct106 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 0, !dbg !34
  store i64 5, ptr %field107, align 8, !dbg !34
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 1, !dbg !34
  store i64 1000000000, ptr %field108, align 8, !dbg !34
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 2, !dbg !34
  store i64 536870912, ptr %field109, align 8, !dbg !34
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 3, !dbg !34
  store i64 2147483648, ptr %field110, align 8, !dbg !34
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 4, !dbg !34
  store i64 262144, ptr %field111, align 8, !dbg !34
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 5, !dbg !34
  store i64 2147745792, ptr %field112, align 8, !dbg !34
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 6, !dbg !34
  store i64 2147491840, ptr %field113, align 8, !dbg !34
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 7, !dbg !34
  store i64 245760, ptr %field114, align 8, !dbg !34
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 8, !dbg !34
  store i64 1, ptr %field115, align 8, !dbg !34
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 9, !dbg !34
  store i64 0, ptr %field116, align 8, !dbg !34
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 10, !dbg !34
  store i64 0, ptr %field117, align 8, !dbg !34
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 11, !dbg !34
  store i64 0, ptr %field118, align 8, !dbg !34
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 12, !dbg !34
  store i64 0, ptr %field119, align 8, !dbg !34
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 13, !dbg !34
  store i64 0, ptr %field120, align 8, !dbg !34
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 14, !dbg !34
  store i64 3, ptr %field121, align 8, !dbg !34
  %struct.i64122 = ptrtoint ptr %struct106 to i64, !dbg !34
  %ret.ptr123 = inttoptr i64 %struct.i64122 to ptr, !dbg !34
  ret ptr %ret.ptr123, !dbg !34

else104:                                          ; preds = %merge80
  br label %merge105, !dbg !34

merge105:                                         ; preds = %else104
  %arch_name_str124 = load ptr, ptr %arch_name_str, align 8, !dbg !34
  %v.i64125 = ptrtoint ptr %arch_name_str124 to i64, !dbg !34
  %streq126 = call i64 @str_eq(i64 %v.i64125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !34
  %cond127 = trunc i64 %streq126 to i1, !dbg !34
  br i1 %cond127, label %then128, label %else129, !dbg !34

then128:                                          ; preds = %merge105
  %struct131 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 0, !dbg !35
  store i64 6, ptr %field132, align 8, !dbg !35
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 1, !dbg !35
  store i64 16000000, ptr %field133, align 8, !dbg !35
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 2, !dbg !35
  store i64 0, ptr %field134, align 8, !dbg !35
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 3, !dbg !35
  store i64 256, ptr %field135, align 8, !dbg !35
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 4, !dbg !35
  store i64 2048, ptr %field136, align 8, !dbg !35
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 5, !dbg !35
  store i64 2303, ptr %field137, align 8, !dbg !35
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 6, !dbg !35
  store i64 512, ptr %field138, align 8, !dbg !35
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 7, !dbg !35
  store i64 1536, ptr %field139, align 8, !dbg !35
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 8, !dbg !35
  store i64 0, ptr %field140, align 8, !dbg !35
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 9, !dbg !35
  store i64 0, ptr %field141, align 8, !dbg !35
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 10, !dbg !35
  store i64 0, ptr %field142, align 8, !dbg !35
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 11, !dbg !35
  store i64 0, ptr %field143, align 8, !dbg !35
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 12, !dbg !35
  store i64 0, ptr %field144, align 8, !dbg !35
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 13, !dbg !35
  store i64 0, ptr %field145, align 8, !dbg !35
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 14, !dbg !35
  store i64 2, ptr %field146, align 8, !dbg !35
  %struct.i64147 = ptrtoint ptr %struct131 to i64, !dbg !35
  %ret.ptr148 = inttoptr i64 %struct.i64147 to ptr, !dbg !35
  ret ptr %ret.ptr148, !dbg !35

else129:                                          ; preds = %merge105
  br label %merge130, !dbg !35

merge130:                                         ; preds = %else129
  %call149 = call ptr @new_bare_metal_config(), !dbg !36
  %r.nat150 = ptrtoint ptr %call149 to i64, !dbg !36
  %ret.ptr151 = inttoptr i64 %r.nat150 to ptr, !dbg !36
  ret ptr %ret.ptr151, !dbg !36
}

declare i64 @str_eq(ptr, ptr)

define ptr @validate_bare_config(ptr %0) !dbg !37 {
entry:
  %config = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %config, align 8, !dbg !36
  %config1 = load ptr, ptr %config, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !36
  %stack_top = load i64, ptr %field, align 8, !dbg !36
  %config2 = load ptr, ptr %config, align 8, !dbg !36
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !36
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !36
  %sram_base = load i64, ptr %field5, align 8, !dbg !36
  %lt = icmp slt i64 %stack_top, %sram_base, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %config6 = load ptr, ptr %config, align 8, !dbg !41
  %v.i647 = ptrtoint ptr %config6 to i64, !dbg !41
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 5, !dbg !41
  %stack_top10 = load i64, ptr %field9, align 8, !dbg !41
  %config11 = load ptr, ptr %config, align 8, !dbg !41
  %v.i6412 = ptrtoint ptr %config11 to i64, !dbg !41
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !41
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !41
  %sram_base15 = load i64, ptr %field14, align 8, !dbg !41
  %config16 = load ptr, ptr %config, align 8, !dbg !41
  %v.i6417 = ptrtoint ptr %config16 to i64, !dbg !41
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !41
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !41
  %sram_size = load i64, ptr %field19, align 8, !dbg !41
  %add = add i64 %sram_base15, %sram_size, !dbg !41
  %gt = icmp sgt i64 %stack_top10, %add, !dbg !41
  %gt.i64 = zext i1 %gt to i64, !dbg !41
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !41
  br i1 %cond20, label %then21, label %else22, !dbg !41

then21:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !42

else22:                                           ; preds = %merge
  br label %merge23, !dbg !42

merge23:                                          ; preds = %else22
  %config24 = load ptr, ptr %config, align 8, !dbg !42
  %v.i6425 = ptrtoint ptr %config24 to i64, !dbg !42
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !42
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 7, !dbg !42
  %heap_size = load i64, ptr %field27, align 8, !dbg !42
  %gt28 = icmp sgt i64 %heap_size, 0, !dbg !42
  %gt.i6429 = zext i1 %gt28 to i64, !dbg !42
  %cond30 = trunc i64 %gt.i6429 to i1, !dbg !42
  br i1 %cond30, label %then31, label %else32, !dbg !42

then31:                                           ; preds = %merge23
  %config34 = load ptr, ptr %config, align 8, !dbg !42
  %v.i6435 = ptrtoint ptr %config34 to i64, !dbg !42
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !42
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 6, !dbg !42
  %heap_base = load i64, ptr %field37, align 8, !dbg !42
  %config38 = load ptr, ptr %config, align 8, !dbg !42
  %v.i6439 = ptrtoint ptr %config38 to i64, !dbg !42
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !42
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !42
  %sram_base42 = load i64, ptr %field41, align 8, !dbg !42
  %lt43 = icmp slt i64 %heap_base, %sram_base42, !dbg !42
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !42
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !42
  br i1 %cond45, label %then46, label %else47, !dbg !42

else32:                                           ; preds = %merge23
  br label %merge33, !dbg !43

merge33:                                          ; preds = %else32, %merge48
  %ifval = phi i64 [ 0, %merge48 ], [ 0, %else32 ], !dbg !43
  %config49 = load ptr, ptr %config, align 8, !dbg !43
  %v.i6450 = ptrtoint ptr %config49 to i64, !dbg !43
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !43
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 6, !dbg !43
  %heap_base53 = load i64, ptr %field52, align 8, !dbg !43
  %config54 = load ptr, ptr %config, align 8, !dbg !43
  %v.i6455 = ptrtoint ptr %config54 to i64, !dbg !43
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !43
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 7, !dbg !43
  %heap_size58 = load i64, ptr %field57, align 8, !dbg !43
  %add59 = add i64 %heap_base53, %heap_size58, !dbg !43
  %config60 = load ptr, ptr %config, align 8, !dbg !43
  %v.i6461 = ptrtoint ptr %config60 to i64, !dbg !43
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !43
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !43
  %sram_base64 = load i64, ptr %field63, align 8, !dbg !43
  %config65 = load ptr, ptr %config, align 8, !dbg !43
  %v.i6466 = ptrtoint ptr %config65 to i64, !dbg !43
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !43
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 4, !dbg !43
  %sram_size69 = load i64, ptr %field68, align 8, !dbg !43
  %add70 = add i64 %sram_base64, %sram_size69, !dbg !43
  %gt71 = icmp sgt i64 %add59, %add70, !dbg !43
  %gt.i6472 = zext i1 %gt71 to i64, !dbg !43
  %cond73 = trunc i64 %gt.i6472 to i1, !dbg !43
  br i1 %cond73, label %then74, label %else75, !dbg !43

then46:                                           ; preds = %then31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !43

else47:                                           ; preds = %then31
  br label %merge48, !dbg !43

merge48:                                          ; preds = %else47
  br label %merge33, !dbg !43

then74:                                           ; preds = %merge33
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !44

else75:                                           ; preds = %merge33
  br label %merge76, !dbg !44

merge76:                                          ; preds = %else75
  %config77 = load ptr, ptr %config, align 8, !dbg !45
  %v.i6478 = ptrtoint ptr %config77 to i64, !dbg !45
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !45
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 0, !dbg !45
  %arch = load i64, ptr %field80, align 8, !dbg !45
  %a.ptr = inttoptr i64 %arch to ptr, !dbg !45
  %call = call ptr @arch_name(ptr %a.ptr), !dbg !45
  %r.nat = ptrtoint ptr %call to i64, !dbg !45
  %name = alloca i64, align 8, !dbg !45
  store i64 %r.nat, ptr %name, align 8, !dbg !45
    #dbg_declare(ptr %name, !39, !DIExpression(), !46)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !45
  %cond81 = trunc i64 %streq to i1, !dbg !45
  br i1 %cond81, label %then82, label %else83, !dbg !45

then82:                                           ; preds = %merge76
  %config85 = load ptr, ptr %config, align 8, !dbg !45
  %v.i6486 = ptrtoint ptr %config85 to i64, !dbg !45
  %s.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !45
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 8, !dbg !45
  %has_fpu = load i64, ptr %field88, align 8, !dbg !45
  %eq = icmp eq i64 %has_fpu, 1, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond89 = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond89, label %then90, label %else91, !dbg !45

else83:                                           ; preds = %merge76
  br label %merge84, !dbg !47

merge84:                                          ; preds = %else83, %merge92
  %ifval93 = phi i64 [ 0, %merge92 ], [ 0, %else83 ], !dbg !47
  %streq94 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !47
  %cond95 = trunc i64 %streq94 to i1, !dbg !47
  br i1 %cond95, label %then96, label %else97, !dbg !47

then90:                                           ; preds = %then82
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !47

else91:                                           ; preds = %then82
  br label %merge92, !dbg !47

merge92:                                          ; preds = %else91
  br label %merge84, !dbg !47

then96:                                           ; preds = %merge84
  %config99 = load ptr, ptr %config, align 8, !dbg !47
  %v.i64100 = ptrtoint ptr %config99 to i64, !dbg !47
  %s.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !47
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 8, !dbg !47
  %has_fpu103 = load i64, ptr %field102, align 8, !dbg !47
  %eq104 = icmp eq i64 %has_fpu103, 1, !dbg !47
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !47
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !47
  br i1 %cond106, label %then107, label %else108, !dbg !47

else97:                                           ; preds = %merge84
  br label %merge98, !dbg !48

merge98:                                          ; preds = %else97, %merge109
  %ifval110 = phi i64 [ 0, %merge109 ], [ 0, %else97 ], !dbg !48
  %config111 = load ptr, ptr %config, align 8, !dbg !48
  %v.i64112 = ptrtoint ptr %config111 to i64, !dbg !48
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !48
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 4, !dbg !48
  %sram_size115 = load i64, ptr %field114, align 8, !dbg !48
  %le = icmp sle i64 %sram_size115, 0, !dbg !48
  %le.i64 = zext i1 %le to i64, !dbg !48
  %cond116 = trunc i64 %le.i64 to i1, !dbg !48
  br i1 %cond116, label %then117, label %else118, !dbg !48

then107:                                          ; preds = %then96
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !48

else108:                                          ; preds = %then96
  br label %merge109, !dbg !48

merge109:                                         ; preds = %else108
  br label %merge98, !dbg !48

then117:                                          ; preds = %merge98
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !49

else118:                                          ; preds = %merge98
  br label %merge119, !dbg !49

merge119:                                         ; preds = %else118
  %config120 = load ptr, ptr %config, align 8, !dbg !49
  %v.i64121 = ptrtoint ptr %config120 to i64, !dbg !49
  %s.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !49
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 1, !dbg !49
  %clock_hz = load i64, ptr %field123, align 8, !dbg !49
  %le124 = icmp sle i64 %clock_hz, 0, !dbg !49
  %le.i64125 = zext i1 %le124 to i64, !dbg !49
  %cond126 = trunc i64 %le.i64125 to i1, !dbg !49
  br i1 %cond126, label %then127, label %else128, !dbg !49

then127:                                          ; preds = %merge119
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !50

else128:                                          ; preds = %merge119
  br label %merge129, !dbg !50

merge129:                                         ; preds = %else128
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !51
}

define i64 @boot_sequence_for_arch(i64 %0) !dbg !52 {
entry:
  %arch = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %arch, align 8, !dbg !51
  %arch1 = load i64, ptr %arch, align 8, !dbg !51
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %arch1, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 0, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  ret i64 %match.val, !dbg !53

match.arm:                                        ; preds = %entry
  ret i64 5, !dbg !54

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !54
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !54

match.arm2:                                       ; preds = %match.next
  ret i64 6, !dbg !55

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !55
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !55

match.arm5:                                       ; preds = %match.next4
  ret i64 7, !dbg !56

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !56
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !56

match.arm8:                                       ; preds = %match.next7
  ret i64 8, !dbg !57

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !57
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !57

match.arm11:                                      ; preds = %match.next10
  ret i64 5, !dbg !58

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !58
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !58

match.arm14:                                      ; preds = %match.next13
  ret i64 6, !dbg !59

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !59
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !59

match.arm17:                                      ; preds = %match.next16
  ret i64 4, !dbg !53
}

define ptr @boot_step_description(i64 %0, i64 %1) !dbg !60 {
entry:
  %arch = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %arch, align 8, !dbg !53
  %step = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %step, align 8, !dbg !53
  %step1 = load i64, ptr %step, align 8, !dbg !53
  %eq = icmp eq i64 %step1, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %step2 = load i64, ptr %step, align 8, !dbg !63
  %eq3 = icmp eq i64 %step2, 1, !dbg !63
  %eq.i644 = zext i1 %eq3 to i64, !dbg !63
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !63
  br i1 %cond5, label %then6, label %else7, !dbg !63

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !64

else7:                                            ; preds = %merge
  br label %merge8, !dbg !64

merge8:                                           ; preds = %else7
  %step9 = load i64, ptr %step, align 8, !dbg !64
  %eq10 = icmp eq i64 %step9, 2, !dbg !64
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !64
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !64
  br i1 %cond12, label %then13, label %else14, !dbg !64

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !65

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !65

merge15:                                          ; preds = %else14
  %arch16 = load i64, ptr %arch, align 8, !dbg !66
  %a.ptr = inttoptr i64 %arch16 to ptr, !dbg !66
  %call = call ptr @arch_name(ptr %a.ptr), !dbg !66
  %r.nat = ptrtoint ptr %call to i64, !dbg !66
  %name = alloca i64, align 8, !dbg !66
  store i64 %r.nat, ptr %name, align 8, !dbg !66
    #dbg_declare(ptr %name, !62, !DIExpression(), !67)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !66
  %cond17 = trunc i64 %streq to i1, !dbg !66
  br i1 %cond17, label %then18, label %else19, !dbg !66

then18:                                           ; preds = %merge15
  %step21 = load i64, ptr %step, align 8, !dbg !66
  %eq22 = icmp eq i64 %step21, 3, !dbg !66
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !66
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !66
  br i1 %cond24, label %then25, label %else26, !dbg !66

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !68

merge20:                                          ; preds = %else19
  %streq49 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !68
  %cond50 = trunc i64 %streq49 to i1, !dbg !68
  br i1 %cond50, label %then51, label %else52, !dbg !68

then25:                                           ; preds = %then18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !69

else26:                                           ; preds = %then18
  br label %merge27, !dbg !69

merge27:                                          ; preds = %else26
  %step28 = load i64, ptr %step, align 8, !dbg !69
  %eq29 = icmp eq i64 %step28, 4, !dbg !69
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !69
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !69
  br i1 %cond31, label %then32, label %else33, !dbg !69

then32:                                           ; preds = %merge27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !70

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !70

merge34:                                          ; preds = %else33
  %step35 = load i64, ptr %step, align 8, !dbg !70
  %eq36 = icmp eq i64 %step35, 5, !dbg !70
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !70
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !70
  br i1 %cond38, label %then39, label %else40, !dbg !70

then39:                                           ; preds = %merge34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !71

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !71

merge41:                                          ; preds = %else40
  %step42 = load i64, ptr %step, align 8, !dbg !71
  %eq43 = icmp eq i64 %step42, 6, !dbg !71
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !71
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !71
  br i1 %cond45, label %then46, label %else47, !dbg !71

then46:                                           ; preds = %merge41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !72

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !72

merge48:                                          ; preds = %else47
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !68

then51:                                           ; preds = %merge20
  %step54 = load i64, ptr %step, align 8, !dbg !68
  %eq55 = icmp eq i64 %step54, 3, !dbg !68
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !68
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !68
  br i1 %cond57, label %then58, label %else59, !dbg !68

else52:                                           ; preds = %merge20
  br label %merge53, !dbg !73

merge53:                                          ; preds = %else52
  %streq75 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !73
  %cond76 = trunc i64 %streq75 to i1, !dbg !73
  br i1 %cond76, label %then77, label %else78, !dbg !73

then58:                                           ; preds = %then51
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !74

else59:                                           ; preds = %then51
  br label %merge60, !dbg !74

merge60:                                          ; preds = %else59
  %step61 = load i64, ptr %step, align 8, !dbg !74
  %eq62 = icmp eq i64 %step61, 4, !dbg !74
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !74
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !74
  br i1 %cond64, label %then65, label %else66, !dbg !74

then65:                                           ; preds = %merge60
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !75

else66:                                           ; preds = %merge60
  br label %merge67, !dbg !75

merge67:                                          ; preds = %else66
  %step68 = load i64, ptr %step, align 8, !dbg !75
  %eq69 = icmp eq i64 %step68, 5, !dbg !75
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !75
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !75
  br i1 %cond71, label %then72, label %else73, !dbg !75

then72:                                           ; preds = %merge67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !76

else73:                                           ; preds = %merge67
  br label %merge74, !dbg !76

merge74:                                          ; preds = %else73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !73

then77:                                           ; preds = %merge53
  %step80 = load i64, ptr %step, align 8, !dbg !73
  %eq81 = icmp eq i64 %step80, 3, !dbg !73
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !73
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !73
  br i1 %cond83, label %then84, label %else85, !dbg !73

else78:                                           ; preds = %merge53
  br label %merge79, !dbg !77

merge79:                                          ; preds = %else78
  %streq115 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !77
  %cond116 = trunc i64 %streq115 to i1, !dbg !77
  br i1 %cond116, label %then117, label %else118, !dbg !77

then84:                                           ; preds = %then77
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !78

else85:                                           ; preds = %then77
  br label %merge86, !dbg !78

merge86:                                          ; preds = %else85
  %step87 = load i64, ptr %step, align 8, !dbg !78
  %eq88 = icmp eq i64 %step87, 4, !dbg !78
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !78
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !78
  br i1 %cond90, label %then91, label %else92, !dbg !78

then91:                                           ; preds = %merge86
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !79

else92:                                           ; preds = %merge86
  br label %merge93, !dbg !79

merge93:                                          ; preds = %else92
  %step94 = load i64, ptr %step, align 8, !dbg !79
  %eq95 = icmp eq i64 %step94, 5, !dbg !79
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !79
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !79
  br i1 %cond97, label %then98, label %else99, !dbg !79

then98:                                           ; preds = %merge93
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !80

else99:                                           ; preds = %merge93
  br label %merge100, !dbg !80

merge100:                                         ; preds = %else99
  %step101 = load i64, ptr %step, align 8, !dbg !80
  %eq102 = icmp eq i64 %step101, 6, !dbg !80
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !80
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !80
  br i1 %cond104, label %then105, label %else106, !dbg !80

then105:                                          ; preds = %merge100
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !81

else106:                                          ; preds = %merge100
  br label %merge107, !dbg !81

merge107:                                         ; preds = %else106
  %step108 = load i64, ptr %step, align 8, !dbg !81
  %eq109 = icmp eq i64 %step108, 7, !dbg !81
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !81
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !81
  br i1 %cond111, label %then112, label %else113, !dbg !81

then112:                                          ; preds = %merge107
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !82

else113:                                          ; preds = %merge107
  br label %merge114, !dbg !82

merge114:                                         ; preds = %else113
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !77

then117:                                          ; preds = %merge79
  %step120 = load i64, ptr %step, align 8, !dbg !77
  %eq121 = icmp eq i64 %step120, 3, !dbg !77
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !77
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !77
  br i1 %cond123, label %then124, label %else125, !dbg !77

else118:                                          ; preds = %merge79
  br label %merge119, !dbg !83

merge119:                                         ; preds = %else118
  %streq141 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !83
  %cond142 = trunc i64 %streq141 to i1, !dbg !83
  br i1 %cond142, label %then143, label %else144, !dbg !83

then124:                                          ; preds = %then117
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !84

else125:                                          ; preds = %then117
  br label %merge126, !dbg !84

merge126:                                         ; preds = %else125
  %step127 = load i64, ptr %step, align 8, !dbg !84
  %eq128 = icmp eq i64 %step127, 4, !dbg !84
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !84
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !84
  br i1 %cond130, label %then131, label %else132, !dbg !84

then131:                                          ; preds = %merge126
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !85

else132:                                          ; preds = %merge126
  br label %merge133, !dbg !85

merge133:                                         ; preds = %else132
  %step134 = load i64, ptr %step, align 8, !dbg !85
  %eq135 = icmp eq i64 %step134, 5, !dbg !85
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !85
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !85
  br i1 %cond137, label %then138, label %else139, !dbg !85

then138:                                          ; preds = %merge133
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !86

else139:                                          ; preds = %merge133
  br label %merge140, !dbg !86

merge140:                                         ; preds = %else139
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !83

then143:                                          ; preds = %merge119
  %step146 = load i64, ptr %step, align 8, !dbg !83
  %eq147 = icmp eq i64 %step146, 3, !dbg !83
  %eq.i64148 = zext i1 %eq147 to i64, !dbg !83
  %cond149 = trunc i64 %eq.i64148 to i1, !dbg !83
  br i1 %cond149, label %then150, label %else151, !dbg !83

else144:                                          ; preds = %merge119
  br label %merge145, !dbg !87

merge145:                                         ; preds = %else144
  %step153 = load i64, ptr %step, align 8, !dbg !87
  %eq154 = icmp eq i64 %step153, 3, !dbg !87
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !87
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !87
  br i1 %cond156, label %then157, label %else158, !dbg !87

then150:                                          ; preds = %then143
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !88

else151:                                          ; preds = %then143
  br label %merge152, !dbg !88

merge152:                                         ; preds = %else151
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !87

then157:                                          ; preds = %merge145
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !89

else158:                                          ; preds = %merge145
  br label %merge159, !dbg !89

merge159:                                         ; preds = %else158
  %step160 = load i64, ptr %step, align 8, !dbg !89
  %eq161 = icmp eq i64 %step160, 4, !dbg !89
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !89
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !89
  br i1 %cond163, label %then164, label %else165, !dbg !89

then164:                                          ; preds = %merge159
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !90

else165:                                          ; preds = %merge159
  br label %merge166, !dbg !90

merge166:                                         ; preds = %else165
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !91
}

define i64 @arch_word_size(i64 %0) !dbg !92 {
entry:
  %arch = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %arch, align 8, !dbg !91
  %arch1 = load i64, ptr %arch, align 8, !dbg !91
  %match.res = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res, align 8, !dbg !91
  %tag = and i64 %arch1, 255, !dbg !91
  %match.cmp = icmp eq i64 %tag, 0, !dbg !91
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !91

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !93
  ret i64 %match.val, !dbg !93

match.arm:                                        ; preds = %entry
  ret i64 32, !dbg !94

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !94
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !94

match.arm2:                                       ; preds = %match.next
  ret i64 32, !dbg !95

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !95
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !95

match.arm5:                                       ; preds = %match.next4
  ret i64 32, !dbg !96

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !96
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !96

match.arm8:                                       ; preds = %match.next7
  ret i64 64, !dbg !97

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !97
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !97

match.arm11:                                      ; preds = %match.next10
  ret i64 32, !dbg !98

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !98
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !98

match.arm14:                                      ; preds = %match.next13
  ret i64 64, !dbg !99

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !99
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !99

match.arm17:                                      ; preds = %match.next16
  ret i64 8, !dbg !93
}

define i1 @arch_has_vector_table(i64 %0) !dbg !100 {
entry:
  %arch = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %arch, align 8, !dbg !93
  %arch1 = load i64, ptr %arch, align 8, !dbg !93
  %match.res = alloca i64, align 8, !dbg !93
  store i64 0, ptr %match.res, align 8, !dbg !93
  %tag = and i64 %arch1, 255, !dbg !93
  %match.cmp = icmp eq i64 %tag, 0, !dbg !93
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !93

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !101
  %r.i1 = trunc i64 %match.val to i1, !dbg !101
  ret i1 %r.i1, !dbg !101

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !102

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !102
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !102

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !103

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !103
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !103

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !104

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !104
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !104

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !105

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !105
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !105

match.arm11:                                      ; preds = %match.next10
  ret i1 true, !dbg !106

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !106
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !106

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !107

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !107
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !107

match.arm17:                                      ; preds = %match.next16
  ret i1 true, !dbg !101
}

define i64 @arch_stack_alignment(i64 %0) !dbg !108 {
entry:
  %arch = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %arch, align 8, !dbg !101
  %arch1 = load i64, ptr %arch, align 8, !dbg !101
  %match.res = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res, align 8, !dbg !101
  %tag = and i64 %arch1, 255, !dbg !101
  %match.cmp = icmp eq i64 %tag, 0, !dbg !101
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !101

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !109
  ret i64 %match.val, !dbg !109

match.arm:                                        ; preds = %entry
  ret i64 8, !dbg !110

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !110
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !110

match.arm2:                                       ; preds = %match.next
  ret i64 8, !dbg !111

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !111
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !111

match.arm5:                                       ; preds = %match.next4
  ret i64 8, !dbg !112

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !112
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !112

match.arm8:                                       ; preds = %match.next7
  ret i64 16, !dbg !113

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !113
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !113

match.arm11:                                      ; preds = %match.next10
  ret i64 16, !dbg !114

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !114
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !114

match.arm14:                                      ; preds = %match.next13
  ret i64 16, !dbg !115

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !115
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !115

match.arm17:                                      ; preds = %match.next16
  ret i64 1, !dbg !109
}

define i64 @minimal_runtime_size(i64 %0) !dbg !116 {
entry:
  %arch = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %arch, align 8, !dbg !109
  %arch1 = load i64, ptr %arch, align 8, !dbg !109
  %match.res = alloca i64, align 8, !dbg !109
  store i64 0, ptr %match.res, align 8, !dbg !109
  %tag = and i64 %arch1, 255, !dbg !109
  %match.cmp = icmp eq i64 %tag, 0, !dbg !109
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !109

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !117
  ret i64 %match.val, !dbg !117

match.arm:                                        ; preds = %entry
  ret i64 2048, !dbg !118

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !118
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !118

match.arm2:                                       ; preds = %match.next
  ret i64 4096, !dbg !119

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !119
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !119

match.arm5:                                       ; preds = %match.next4
  ret i64 8192, !dbg !120

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !120
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !120

match.arm8:                                       ; preds = %match.next7
  ret i64 32768, !dbg !121

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !121
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !121

match.arm11:                                      ; preds = %match.next10
  ret i64 2048, !dbg !122

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !122
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !122

match.arm14:                                      ; preds = %match.next13
  ret i64 4096, !dbg !123

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !123
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !123

match.arm17:                                      ; preds = %match.next16
  ret i64 512, !dbg !117
}

define i64 @max_isr_count(i64 %0) !dbg !124 {
entry:
  %arch = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %arch, align 8, !dbg !117
  %arch1 = load i64, ptr %arch, align 8, !dbg !117
  %match.res = alloca i64, align 8, !dbg !117
  store i64 0, ptr %match.res, align 8, !dbg !117
  %tag = and i64 %arch1, 255, !dbg !117
  %match.cmp = icmp eq i64 %tag, 0, !dbg !117
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !117

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !125
  ret i64 %match.val, !dbg !125

match.arm:                                        ; preds = %entry
  ret i64 32, !dbg !126

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !126
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !126

match.arm2:                                       ; preds = %match.next
  ret i64 240, !dbg !127

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !127
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !127

match.arm5:                                       ; preds = %match.next4
  ret i64 240, !dbg !128

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !128
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !128

match.arm8:                                       ; preds = %match.next7
  ret i64 1024, !dbg !129

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !129
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !129

match.arm11:                                      ; preds = %match.next10
  ret i64 256, !dbg !130

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !130
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !130

match.arm14:                                      ; preds = %match.next13
  ret i64 256, !dbg !131

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !131
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !131

match.arm17:                                      ; preds = %match.next16
  ret i64 26, !dbg !125
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/platform/bare_metal.vl", directory: ".")
!2 = distinct !DISubprogram(name: "phase_name", linkageName: "phase_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 74, column: 40, scope: !2)
!6 = !DILocation(line: 70, column: 42, scope: !2)
!7 = !DILocation(line: 71, column: 40, scope: !2)
!8 = !DILocation(line: 72, column: 41, scope: !2)
!9 = !DILocation(line: 73, column: 42, scope: !2)
!10 = distinct !DISubprogram(name: "arch_name", linkageName: "arch_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 85, column: 40, scope: !10)
!12 = !DILocation(line: 79, column: 45, scope: !10)
!13 = !DILocation(line: 80, column: 45, scope: !10)
!14 = !DILocation(line: 81, column: 45, scope: !10)
!15 = !DILocation(line: 82, column: 46, scope: !10)
!16 = !DILocation(line: 83, column: 44, scope: !10)
!17 = !DILocation(line: 84, column: 44, scope: !10)
!18 = distinct !DISubprogram(name: "region_kind_name", linkageName: "region_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 96, column: 42, scope: !18)
!20 = !DILocation(line: 90, column: 43, scope: !18)
!21 = !DILocation(line: 91, column: 42, scope: !18)
!22 = !DILocation(line: 92, column: 48, scope: !18)
!23 = !DILocation(line: 93, column: 44, scope: !18)
!24 = !DILocation(line: 94, column: 41, scope: !18)
!25 = !DILocation(line: 95, column: 42, scope: !18)
!26 = distinct !DISubprogram(name: "new_bare_metal_config", linkageName: "new_bare_metal_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 100, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "config_for_arch", linkageName: "config_for_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 120, column: 9, scope: !28)
!30 = !DILocation(line: 139, column: 9, scope: !28)
!31 = !DILocation(line: 142, column: 9, scope: !28)
!32 = !DILocation(line: 161, column: 9, scope: !28)
!33 = !DILocation(line: 180, column: 9, scope: !28)
!34 = !DILocation(line: 199, column: 9, scope: !28)
!35 = !DILocation(line: 218, column: 9, scope: !28)
!36 = !DILocation(line: 236, column: 5, scope: !28)
!37 = distinct !DISubprogram(name: "validate_bare_config", linkageName: "validate_bare_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "name", scope: !37, file: !1, line: 253, type: !40)
!40 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!41 = !DILocation(line: 240, column: 9, scope: !37)
!42 = !DILocation(line: 243, column: 9, scope: !37)
!43 = !DILocation(line: 247, column: 13, scope: !37)
!44 = !DILocation(line: 251, column: 9, scope: !37)
!45 = !DILocation(line: 253, column: 5, scope: !37)
!46 = !DILocation(line: 253, scope: !37)
!47 = !DILocation(line: 256, column: 13, scope: !37)
!48 = !DILocation(line: 261, column: 13, scope: !37)
!49 = !DILocation(line: 265, column: 9, scope: !37)
!50 = !DILocation(line: 268, column: 9, scope: !37)
!51 = !DILocation(line: 270, column: 5, scope: !37)
!52 = distinct !DISubprogram(name: "boot_sequence_for_arch", linkageName: "boot_sequence_for_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 280, column: 40, scope: !52)
!54 = !DILocation(line: 274, column: 45, scope: !52)
!55 = !DILocation(line: 275, column: 45, scope: !52)
!56 = !DILocation(line: 276, column: 45, scope: !52)
!57 = !DILocation(line: 277, column: 46, scope: !52)
!58 = !DILocation(line: 278, column: 44, scope: !52)
!59 = !DILocation(line: 279, column: 44, scope: !52)
!60 = distinct !DISubprogram(name: "boot_step_description", linkageName: "boot_step_description", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62}
!62 = !DILocalVariable(name: "name", scope: !60, file: !1, line: 287, type: !40)
!63 = !DILocation(line: 284, column: 20, scope: !60)
!64 = !DILocation(line: 285, column: 20, scope: !60)
!65 = !DILocation(line: 286, column: 20, scope: !60)
!66 = !DILocation(line: 287, column: 5, scope: !60)
!67 = !DILocation(line: 287, scope: !60)
!68 = !DILocation(line: 293, column: 9, scope: !60)
!69 = !DILocation(line: 289, column: 24, scope: !60)
!70 = !DILocation(line: 290, column: 24, scope: !60)
!71 = !DILocation(line: 291, column: 24, scope: !60)
!72 = !DILocation(line: 292, column: 24, scope: !60)
!73 = !DILocation(line: 299, column: 9, scope: !60)
!74 = !DILocation(line: 296, column: 24, scope: !60)
!75 = !DILocation(line: 297, column: 24, scope: !60)
!76 = !DILocation(line: 298, column: 24, scope: !60)
!77 = !DILocation(line: 307, column: 9, scope: !60)
!78 = !DILocation(line: 302, column: 24, scope: !60)
!79 = !DILocation(line: 303, column: 24, scope: !60)
!80 = !DILocation(line: 304, column: 24, scope: !60)
!81 = !DILocation(line: 305, column: 24, scope: !60)
!82 = !DILocation(line: 306, column: 24, scope: !60)
!83 = !DILocation(line: 313, column: 9, scope: !60)
!84 = !DILocation(line: 310, column: 24, scope: !60)
!85 = !DILocation(line: 311, column: 24, scope: !60)
!86 = !DILocation(line: 312, column: 24, scope: !60)
!87 = !DILocation(line: 317, column: 9, scope: !60)
!88 = !DILocation(line: 316, column: 24, scope: !60)
!89 = !DILocation(line: 319, column: 20, scope: !60)
!90 = !DILocation(line: 320, column: 20, scope: !60)
!91 = !DILocation(line: 321, column: 5, scope: !60)
!92 = distinct !DISubprogram(name: "arch_word_size", linkageName: "arch_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 331, column: 40, scope: !92)
!94 = !DILocation(line: 325, column: 45, scope: !92)
!95 = !DILocation(line: 326, column: 45, scope: !92)
!96 = !DILocation(line: 327, column: 45, scope: !92)
!97 = !DILocation(line: 328, column: 46, scope: !92)
!98 = !DILocation(line: 329, column: 44, scope: !92)
!99 = !DILocation(line: 330, column: 44, scope: !92)
!100 = distinct !DISubprogram(name: "arch_has_vector_table", linkageName: "arch_has_vector_table", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 342, column: 40, scope: !100)
!102 = !DILocation(line: 336, column: 45, scope: !100)
!103 = !DILocation(line: 337, column: 45, scope: !100)
!104 = !DILocation(line: 338, column: 45, scope: !100)
!105 = !DILocation(line: 339, column: 46, scope: !100)
!106 = !DILocation(line: 340, column: 44, scope: !100)
!107 = !DILocation(line: 341, column: 44, scope: !100)
!108 = distinct !DISubprogram(name: "arch_stack_alignment", linkageName: "arch_stack_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 353, column: 40, scope: !108)
!110 = !DILocation(line: 347, column: 45, scope: !108)
!111 = !DILocation(line: 348, column: 45, scope: !108)
!112 = !DILocation(line: 349, column: 45, scope: !108)
!113 = !DILocation(line: 350, column: 46, scope: !108)
!114 = !DILocation(line: 351, column: 44, scope: !108)
!115 = !DILocation(line: 352, column: 44, scope: !108)
!116 = distinct !DISubprogram(name: "minimal_runtime_size", linkageName: "minimal_runtime_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 365, column: 40, scope: !116)
!118 = !DILocation(line: 359, column: 45, scope: !116)
!119 = !DILocation(line: 360, column: 45, scope: !116)
!120 = !DILocation(line: 361, column: 45, scope: !116)
!121 = !DILocation(line: 362, column: 46, scope: !116)
!122 = !DILocation(line: 363, column: 44, scope: !116)
!123 = !DILocation(line: 364, column: 44, scope: !116)
!124 = distinct !DISubprogram(name: "max_isr_count", linkageName: "max_isr_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 377, column: 40, scope: !124)
!126 = !DILocation(line: 371, column: 45, scope: !124)
!127 = !DILocation(line: 372, column: 45, scope: !124)
!128 = !DILocation(line: 373, column: 45, scope: !124)
!129 = !DILocation(line: 374, column: 46, scope: !124)
!130 = !DILocation(line: 375, column: 44, scope: !124)
!131 = !DILocation(line: 376, column: 44, scope: !124)
