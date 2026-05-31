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

define i64 @MemoryRegion.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MemoryRegion.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @MemoryRegion.__field_set_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @MemoryRegion.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_is_executable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_executable = load i64, ptr %f.ptr, align 8
  ret i64 %is_executable
}

define i64 @MemoryRegion.__field_set_is_executable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_is_writable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_writable = load i64, ptr %f.ptr, align 8
  ret i64 %is_writable
}

define i64 @MemoryRegion.__field_set_is_writable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MemoryRegion.__field_get_is_cacheable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %is_cacheable = load i64, ptr %f.ptr, align 8
  ret i64 %is_cacheable
}

define i64 @MemoryRegion.__field_set_is_cacheable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_arch(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %arch = load i64, ptr %f.ptr, align 8
  ret i64 %arch
}

define i64 @BareMetalConfig.__field_set_arch(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_clock_hz(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %clock_hz = load i64, ptr %f.ptr, align 8
  ret i64 %clock_hz
}

define i64 @BareMetalConfig.__field_set_clock_hz(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_flash_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %flash_base = load i64, ptr %f.ptr, align 8
  ret i64 %flash_base
}

define i64 @BareMetalConfig.__field_set_flash_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_sram_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %sram_base = load i64, ptr %f.ptr, align 8
  ret i64 %sram_base
}

define i64 @BareMetalConfig.__field_set_sram_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_sram_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %sram_size = load i64, ptr %f.ptr, align 8
  ret i64 %sram_size
}

define i64 @BareMetalConfig.__field_set_sram_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_stack_top(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %stack_top = load i64, ptr %f.ptr, align 8
  ret i64 %stack_top
}

define i64 @BareMetalConfig.__field_set_stack_top(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_heap_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %heap_base = load i64, ptr %f.ptr, align 8
  ret i64 %heap_base
}

define i64 @BareMetalConfig.__field_set_heap_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_heap_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %heap_size = load i64, ptr %f.ptr, align 8
  ret i64 %heap_size
}

define i64 @BareMetalConfig.__field_set_heap_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_fpu(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %has_fpu = load i64, ptr %f.ptr, align 8
  ret i64 %has_fpu
}

define i64 @BareMetalConfig.__field_set_has_fpu(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_mpu(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %has_mpu = load i64, ptr %f.ptr, align 8
  ret i64 %has_mpu
}

define i64 @BareMetalConfig.__field_set_has_mpu(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_mmu(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %has_mmu = load i64, ptr %f.ptr, align 8
  ret i64 %has_mmu
}

define i64 @BareMetalConfig.__field_set_has_mmu(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_cache(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %has_cache = load i64, ptr %f.ptr, align 8
  ret i64 %has_cache
}

define i64 @BareMetalConfig.__field_set_has_cache(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_has_dma(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %has_dma = load i64, ptr %f.ptr, align 8
  ret i64 %has_dma
}

define i64 @BareMetalConfig.__field_set_has_dma(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_watchdog_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %watchdog_timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %watchdog_timeout_ms
}

define i64 @BareMetalConfig.__field_set_watchdog_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareMetalConfig.__field_get_num_regions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %num_regions = load i64, ptr %f.ptr, align 8
  ret i64 %num_regions
}

define i64 @BareMetalConfig.__field_set_num_regions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_phase(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %phase = load i64, ptr %f.ptr, align 8
  ret i64 %phase
}

define i64 @BootSequenceStep.__field_set_phase(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @BootSequenceStep.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_requires_stack(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %requires_stack = load i64, ptr %f.ptr, align 8
  ret i64 %requires_stack
}

define i64 @BootSequenceStep.__field_set_requires_stack(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_requires_memory(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %requires_memory = load i64, ptr %f.ptr, align 8
  ret i64 %requires_memory
}

define i64 @BootSequenceStep.__field_set_requires_memory(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BootSequenceStep.__field_get_is_arch_specific(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_arch_specific = load i64, ptr %f.ptr, align 8
  ret i64 %is_arch_specific
}

define i64 @BootSequenceStep.__field_set_is_arch_specific(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @phase_name(i64 %0) !dbg !2 {
entry:
  %phase = alloca i64, align 8
  store i64 %0, ptr %phase, align 8
  %phase1 = load i64, ptr %phase, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %phase1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !9
}

define i64 @arch_name(i64 %0) !dbg !14 {
entry:
  %arch = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %arch, align 8, !dbg !9
  %arch1 = load i64, ptr %arch, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %arch1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 %match.val, !dbg !15

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !18

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !18
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !18

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !19

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !19
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !19

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !20

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !20
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !20

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !21

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !21
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !21

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !15
}

define i64 @region_kind_name(i64 %0) !dbg !22 {
entry:
  %kind = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %kind, align 8, !dbg !15
  %kind1 = load i64, ptr %kind, align 8, !dbg !15, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %kind1, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 0, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 %match.val, !dbg !23

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !24
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !24

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !25

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !25
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !25

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !26

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !26
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !26

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !27

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !27
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !27

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !28

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !28
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !28

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !29

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !29
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !29

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !23
}

define i64 @new_bare_metal_config() !dbg !30 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 1, ptr %field, align 8, !dbg !31
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 168000000, ptr %field1, align 8, !dbg !31
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !31
  store i64 134217728, ptr %field2, align 8, !dbg !31
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !31
  store i64 536870912, ptr %field3, align 8, !dbg !31
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !31
  store i64 131072, ptr %field4, align 8, !dbg !31
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !31
  store i64 537001984, ptr %field5, align 8, !dbg !31
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !31
  store i64 536879104, ptr %field6, align 8, !dbg !31
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !31
  store i64 114688, ptr %field7, align 8, !dbg !31
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !31
  store i64 1, ptr %field8, align 8, !dbg !31
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !31
  store i64 1, ptr %field9, align 8, !dbg !31
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !31
  store i64 0, ptr %field10, align 8, !dbg !31
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !31
  store i64 0, ptr %field11, align 8, !dbg !31
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !31
  store i64 1, ptr %field12, align 8, !dbg !31
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !31
  store i64 0, ptr %field13, align 8, !dbg !31
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !31
  store i64 3, ptr %field14, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  ret i64 %struct.i64, !dbg !31
}

declare noalias ptr @malloc(i32)

define i64 @config_for_arch(i64 %0) !dbg !32 {
entry:
  %arch_name_str = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %arch_name_str, align 8, !dbg !31
  %arch_name_str1 = load i64, ptr %arch_name_str, align 8, !dbg !31, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch_name_str1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !31
  %cond = trunc i64 %streq to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 0, ptr %field, align 8, !dbg !33
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 48000000, ptr %field2, align 8, !dbg !33
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !33
  store i64 134217728, ptr %field3, align 8, !dbg !33
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !33
  store i64 536870912, ptr %field4, align 8, !dbg !33
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !33
  store i64 32768, ptr %field5, align 8, !dbg !33
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !33
  store i64 536903680, ptr %field6, align 8, !dbg !33
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !33
  store i64 536875008, ptr %field7, align 8, !dbg !33
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !33
  store i64 24576, ptr %field8, align 8, !dbg !33
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !33
  store i64 0, ptr %field9, align 8, !dbg !33
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !33
  store i64 0, ptr %field10, align 8, !dbg !33
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !33
  store i64 0, ptr %field11, align 8, !dbg !33
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !33
  store i64 0, ptr %field12, align 8, !dbg !33
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !33
  store i64 0, ptr %field13, align 8, !dbg !33
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !33
  store i64 0, ptr %field14, align 8, !dbg !33
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !33
  store i64 3, ptr %field15, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  ret i64 %struct.i64, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %arch_name_str16 = load i64, ptr %arch_name_str, align 8, !dbg !33, !tbaa !5
  %streq17 = call i64 @str_eq(i64 %arch_name_str16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !33
  %cond18 = trunc i64 %streq17 to i1, !dbg !33
  br i1 %cond18, label %then19, label %else20, !dbg !33

then19:                                           ; preds = %merge
  %call = call i64 @new_bare_metal_config(), !dbg !34
  ret i64 %call, !dbg !34

else20:                                           ; preds = %merge
  br label %merge21, !dbg !34

merge21:                                          ; preds = %else20
  %arch_name_str22 = load i64, ptr %arch_name_str, align 8, !dbg !34, !tbaa !5
  %streq23 = call i64 @str_eq(i64 %arch_name_str22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !34
  %cond24 = trunc i64 %streq23 to i1, !dbg !34
  br i1 %cond24, label %then25, label %else26, !dbg !34

then25:                                           ; preds = %merge21
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !35
  store i64 2, ptr %field29, align 8, !dbg !35
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !35
  store i64 216000000, ptr %field30, align 8, !dbg !35
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !35
  store i64 134217728, ptr %field31, align 8, !dbg !35
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 3, !dbg !35
  store i64 536870912, ptr %field32, align 8, !dbg !35
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 4, !dbg !35
  store i64 524288, ptr %field33, align 8, !dbg !35
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 5, !dbg !35
  store i64 537395200, ptr %field34, align 8, !dbg !35
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 6, !dbg !35
  store i64 536887296, ptr %field35, align 8, !dbg !35
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 7, !dbg !35
  store i64 491520, ptr %field36, align 8, !dbg !35
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 8, !dbg !35
  store i64 1, ptr %field37, align 8, !dbg !35
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 9, !dbg !35
  store i64 1, ptr %field38, align 8, !dbg !35
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 10, !dbg !35
  store i64 0, ptr %field39, align 8, !dbg !35
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 11, !dbg !35
  store i64 1, ptr %field40, align 8, !dbg !35
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 12, !dbg !35
  store i64 1, ptr %field41, align 8, !dbg !35
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 13, !dbg !35
  store i64 0, ptr %field42, align 8, !dbg !35
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 14, !dbg !35
  store i64 6, ptr %field43, align 8, !dbg !35
  %struct.i6444 = ptrtoint ptr %struct28 to i64, !dbg !35
  ret i64 %struct.i6444, !dbg !35

else26:                                           ; preds = %merge21
  br label %merge27, !dbg !35

merge27:                                          ; preds = %else26
  %arch_name_str45 = load i64, ptr %arch_name_str, align 8, !dbg !35, !tbaa !5
  %streq46 = call i64 @str_eq(i64 %arch_name_str45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !35
  %cond47 = trunc i64 %streq46 to i1, !dbg !35
  br i1 %cond47, label %then48, label %else49, !dbg !35

then48:                                           ; preds = %merge27
  %struct51 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 0, !dbg !36
  store i64 3, ptr %field52, align 8, !dbg !36
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 1, !dbg !36
  store i64 1200000000, ptr %field53, align 8, !dbg !36
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 2, !dbg !36
  store i64 0, ptr %field54, align 8, !dbg !36
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 3, !dbg !36
  store i64 2147483648, ptr %field55, align 8, !dbg !36
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 4, !dbg !36
  store i64 1048576, ptr %field56, align 8, !dbg !36
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 5, !dbg !36
  store i64 2148532224, ptr %field57, align 8, !dbg !36
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 6, !dbg !36
  store i64 2147516416, ptr %field58, align 8, !dbg !36
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 7, !dbg !36
  store i64 983040, ptr %field59, align 8, !dbg !36
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 8, !dbg !36
  store i64 1, ptr %field60, align 8, !dbg !36
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 9, !dbg !36
  store i64 0, ptr %field61, align 8, !dbg !36
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 10, !dbg !36
  store i64 1, ptr %field62, align 8, !dbg !36
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 11, !dbg !36
  store i64 1, ptr %field63, align 8, !dbg !36
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 12, !dbg !36
  store i64 1, ptr %field64, align 8, !dbg !36
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 13, !dbg !36
  store i64 0, ptr %field65, align 8, !dbg !36
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 14, !dbg !36
  store i64 4, ptr %field66, align 8, !dbg !36
  %struct.i6467 = ptrtoint ptr %struct51 to i64, !dbg !36
  ret i64 %struct.i6467, !dbg !36

else49:                                           ; preds = %merge27
  br label %merge50, !dbg !36

merge50:                                          ; preds = %else49
  %arch_name_str68 = load i64, ptr %arch_name_str, align 8, !dbg !36, !tbaa !5
  %streq69 = call i64 @str_eq(i64 %arch_name_str68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !36
  %cond70 = trunc i64 %streq69 to i1, !dbg !36
  br i1 %cond70, label %then71, label %else72, !dbg !36

then71:                                           ; preds = %merge50
  %struct74 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 0, !dbg !37
  store i64 4, ptr %field75, align 8, !dbg !37
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 1, !dbg !37
  store i64 100000000, ptr %field76, align 8, !dbg !37
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 2, !dbg !37
  store i64 536870912, ptr %field77, align 8, !dbg !37
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 3, !dbg !37
  store i64 2147483648, ptr %field78, align 8, !dbg !37
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 4, !dbg !37
  store i64 65536, ptr %field79, align 8, !dbg !37
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 5, !dbg !37
  store i64 2147549184, ptr %field80, align 8, !dbg !37
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 6, !dbg !37
  store i64 2147487744, ptr %field81, align 8, !dbg !37
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 7, !dbg !37
  store i64 57344, ptr %field82, align 8, !dbg !37
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 8, !dbg !37
  store i64 0, ptr %field83, align 8, !dbg !37
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 9, !dbg !37
  store i64 0, ptr %field84, align 8, !dbg !37
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 10, !dbg !37
  store i64 0, ptr %field85, align 8, !dbg !37
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 11, !dbg !37
  store i64 0, ptr %field86, align 8, !dbg !37
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 12, !dbg !37
  store i64 0, ptr %field87, align 8, !dbg !37
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 13, !dbg !37
  store i64 0, ptr %field88, align 8, !dbg !37
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 14, !dbg !37
  store i64 3, ptr %field89, align 8, !dbg !37
  %struct.i6490 = ptrtoint ptr %struct74 to i64, !dbg !37
  ret i64 %struct.i6490, !dbg !37

else72:                                           ; preds = %merge50
  br label %merge73, !dbg !37

merge73:                                          ; preds = %else72
  %arch_name_str91 = load i64, ptr %arch_name_str, align 8, !dbg !37, !tbaa !5
  %streq92 = call i64 @str_eq(i64 %arch_name_str91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !37
  %cond93 = trunc i64 %streq92 to i1, !dbg !37
  br i1 %cond93, label %then94, label %else95, !dbg !37

then94:                                           ; preds = %merge73
  %struct97 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 0, !dbg !38
  store i64 5, ptr %field98, align 8, !dbg !38
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 1, !dbg !38
  store i64 1000000000, ptr %field99, align 8, !dbg !38
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 2, !dbg !38
  store i64 536870912, ptr %field100, align 8, !dbg !38
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 3, !dbg !38
  store i64 2147483648, ptr %field101, align 8, !dbg !38
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 4, !dbg !38
  store i64 262144, ptr %field102, align 8, !dbg !38
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 5, !dbg !38
  store i64 2147745792, ptr %field103, align 8, !dbg !38
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 6, !dbg !38
  store i64 2147491840, ptr %field104, align 8, !dbg !38
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 7, !dbg !38
  store i64 245760, ptr %field105, align 8, !dbg !38
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 8, !dbg !38
  store i64 1, ptr %field106, align 8, !dbg !38
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 9, !dbg !38
  store i64 0, ptr %field107, align 8, !dbg !38
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 10, !dbg !38
  store i64 0, ptr %field108, align 8, !dbg !38
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 11, !dbg !38
  store i64 0, ptr %field109, align 8, !dbg !38
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 12, !dbg !38
  store i64 0, ptr %field110, align 8, !dbg !38
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 13, !dbg !38
  store i64 0, ptr %field111, align 8, !dbg !38
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 14, !dbg !38
  store i64 3, ptr %field112, align 8, !dbg !38
  %struct.i64113 = ptrtoint ptr %struct97 to i64, !dbg !38
  ret i64 %struct.i64113, !dbg !38

else95:                                           ; preds = %merge73
  br label %merge96, !dbg !38

merge96:                                          ; preds = %else95
  %arch_name_str114 = load i64, ptr %arch_name_str, align 8, !dbg !38, !tbaa !5
  %streq115 = call i64 @str_eq(i64 %arch_name_str114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !38
  %cond116 = trunc i64 %streq115 to i1, !dbg !38
  br i1 %cond116, label %then117, label %else118, !dbg !38

then117:                                          ; preds = %merge96
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !39
  store i64 6, ptr %field121, align 8, !dbg !39
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !39
  store i64 16000000, ptr %field122, align 8, !dbg !39
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !39
  store i64 0, ptr %field123, align 8, !dbg !39
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 3, !dbg !39
  store i64 256, ptr %field124, align 8, !dbg !39
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 4, !dbg !39
  store i64 2048, ptr %field125, align 8, !dbg !39
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 5, !dbg !39
  store i64 2303, ptr %field126, align 8, !dbg !39
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 6, !dbg !39
  store i64 512, ptr %field127, align 8, !dbg !39
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 7, !dbg !39
  store i64 1536, ptr %field128, align 8, !dbg !39
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 8, !dbg !39
  store i64 0, ptr %field129, align 8, !dbg !39
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 9, !dbg !39
  store i64 0, ptr %field130, align 8, !dbg !39
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 10, !dbg !39
  store i64 0, ptr %field131, align 8, !dbg !39
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 11, !dbg !39
  store i64 0, ptr %field132, align 8, !dbg !39
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 12, !dbg !39
  store i64 0, ptr %field133, align 8, !dbg !39
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 13, !dbg !39
  store i64 0, ptr %field134, align 8, !dbg !39
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 14, !dbg !39
  store i64 2, ptr %field135, align 8, !dbg !39
  %struct.i64136 = ptrtoint ptr %struct120 to i64, !dbg !39
  ret i64 %struct.i64136, !dbg !39

else118:                                          ; preds = %merge96
  br label %merge119, !dbg !39

merge119:                                         ; preds = %else118
  %call137 = call i64 @new_bare_metal_config(), !dbg !40
  ret i64 %call137, !dbg !40
}

declare i64 @str_eq(i64, i64)

define i64 @validate_bare_config(i64 %0) !dbg !41 {
entry:
  %config = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %config, align 8, !dbg !40
  %config1 = load i64, ptr %config, align 8, !dbg !40, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  %stack_top = load i64, ptr %field, align 8, !dbg !40
  %config2 = load i64, ptr %config, align 8, !dbg !40, !tbaa !5
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !40
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !40
  %sram_base = load i64, ptr %field4, align 8, !dbg !40
  %lt = icmp slt i64 %stack_top, %sram_base, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %config5 = load i64, ptr %config, align 8, !dbg !45, !tbaa !5
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !45
  %stack_top8 = load i64, ptr %field7, align 8, !dbg !45
  %config9 = load i64, ptr %config, align 8, !dbg !45, !tbaa !5
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !45
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !45
  %sram_base12 = load i64, ptr %field11, align 8, !dbg !45
  %config13 = load i64, ptr %config, align 8, !dbg !45, !tbaa !5
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !45
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !45
  %sram_size = load i64, ptr %field15, align 8, !dbg !45
  %add = add i64 %sram_base12, %sram_size, !dbg !45
  %gt = icmp sgt i64 %stack_top8, %add, !dbg !45
  %gt.i64 = zext i1 %gt to i64, !dbg !45
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !45
  br i1 %cond16, label %then17, label %else18, !dbg !45

then17:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !46

else18:                                           ; preds = %merge
  br label %merge19, !dbg !46

merge19:                                          ; preds = %else18
  %config20 = load i64, ptr %config, align 8, !dbg !46, !tbaa !5
  %s.ptr21 = inttoptr i64 %config20 to ptr, !dbg !46
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 7, !dbg !46
  %heap_size = load i64, ptr %field22, align 8, !dbg !46
  %gt23 = icmp sgt i64 %heap_size, 0, !dbg !46
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !46
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !46
  br i1 %cond25, label %then26, label %else27, !dbg !46

then26:                                           ; preds = %merge19
  %config29 = load i64, ptr %config, align 8, !dbg !46, !tbaa !5
  %s.ptr30 = inttoptr i64 %config29 to ptr, !dbg !46
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 6, !dbg !46
  %heap_base = load i64, ptr %field31, align 8, !dbg !46
  %config32 = load i64, ptr %config, align 8, !dbg !46, !tbaa !5
  %s.ptr33 = inttoptr i64 %config32 to ptr, !dbg !46
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !46
  %sram_base35 = load i64, ptr %field34, align 8, !dbg !46
  %lt36 = icmp slt i64 %heap_base, %sram_base35, !dbg !46
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !46
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !46
  br i1 %cond38, label %then39, label %else40, !dbg !46

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !47

merge28:                                          ; preds = %else27, %merge41
  %ifval = phi i64 [ 0, %merge41 ], [ 0, %else27 ], !dbg !47
  %config42 = load i64, ptr %config, align 8, !dbg !47, !tbaa !5
  %s.ptr43 = inttoptr i64 %config42 to ptr, !dbg !47
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 6, !dbg !47
  %heap_base45 = load i64, ptr %field44, align 8, !dbg !47
  %config46 = load i64, ptr %config, align 8, !dbg !47, !tbaa !5
  %s.ptr47 = inttoptr i64 %config46 to ptr, !dbg !47
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 7, !dbg !47
  %heap_size49 = load i64, ptr %field48, align 8, !dbg !47
  %add50 = add i64 %heap_base45, %heap_size49, !dbg !47
  %config51 = load i64, ptr %config, align 8, !dbg !47, !tbaa !5
  %s.ptr52 = inttoptr i64 %config51 to ptr, !dbg !47
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 3, !dbg !47
  %sram_base54 = load i64, ptr %field53, align 8, !dbg !47
  %config55 = load i64, ptr %config, align 8, !dbg !47, !tbaa !5
  %s.ptr56 = inttoptr i64 %config55 to ptr, !dbg !47
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 4, !dbg !47
  %sram_size58 = load i64, ptr %field57, align 8, !dbg !47
  %add59 = add i64 %sram_base54, %sram_size58, !dbg !47
  %gt60 = icmp sgt i64 %add50, %add59, !dbg !47
  %gt.i6461 = zext i1 %gt60 to i64, !dbg !47
  %cond62 = trunc i64 %gt.i6461 to i1, !dbg !47
  br i1 %cond62, label %then63, label %else64, !dbg !47

then39:                                           ; preds = %then26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !47

else40:                                           ; preds = %then26
  br label %merge41, !dbg !47

merge41:                                          ; preds = %else40
  br label %merge28, !dbg !47

then63:                                           ; preds = %merge28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !48

else64:                                           ; preds = %merge28
  br label %merge65, !dbg !48

merge65:                                          ; preds = %else64
  %config66 = load i64, ptr %config, align 8, !dbg !49, !tbaa !5
  %s.ptr67 = inttoptr i64 %config66 to ptr, !dbg !49
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !49
  %arch = load i64, ptr %field68, align 8, !dbg !49
  %call = call i64 @arch_name(i64 %arch), !dbg !49
  %name = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %name, align 8, !dbg !49
    #dbg_declare(ptr %name, !43, !DIExpression(), !50)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !49
  %cond69 = trunc i64 %streq to i1, !dbg !49
  br i1 %cond69, label %then70, label %else71, !dbg !49

then70:                                           ; preds = %merge65
  %config73 = load i64, ptr %config, align 8, !dbg !49, !tbaa !5
  %s.ptr74 = inttoptr i64 %config73 to ptr, !dbg !49
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 8, !dbg !49
  %has_fpu = load i64, ptr %field75, align 8, !dbg !49
  %eq = icmp eq i64 %has_fpu, 1, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond76 = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond76, label %then77, label %else78, !dbg !49

else71:                                           ; preds = %merge65
  br label %merge72, !dbg !51

merge72:                                          ; preds = %else71, %merge79
  %ifval80 = phi i64 [ 0, %merge79 ], [ 0, %else71 ], !dbg !51
  %streq81 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !51
  %cond82 = trunc i64 %streq81 to i1, !dbg !51
  br i1 %cond82, label %then83, label %else84, !dbg !51

then77:                                           ; preds = %then70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !51

else78:                                           ; preds = %then70
  br label %merge79, !dbg !51

merge79:                                          ; preds = %else78
  br label %merge72, !dbg !51

then83:                                           ; preds = %merge72
  %config86 = load i64, ptr %config, align 8, !dbg !51, !tbaa !5
  %s.ptr87 = inttoptr i64 %config86 to ptr, !dbg !51
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 8, !dbg !51
  %has_fpu89 = load i64, ptr %field88, align 8, !dbg !51
  %eq90 = icmp eq i64 %has_fpu89, 1, !dbg !51
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !51
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !51
  br i1 %cond92, label %then93, label %else94, !dbg !51

else84:                                           ; preds = %merge72
  br label %merge85, !dbg !52

merge85:                                          ; preds = %else84, %merge95
  %ifval96 = phi i64 [ 0, %merge95 ], [ 0, %else84 ], !dbg !52
  %config97 = load i64, ptr %config, align 8, !dbg !52, !tbaa !5
  %s.ptr98 = inttoptr i64 %config97 to ptr, !dbg !52
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 4, !dbg !52
  %sram_size100 = load i64, ptr %field99, align 8, !dbg !52
  %le = icmp sle i64 %sram_size100, 0, !dbg !52
  %le.i64 = zext i1 %le to i64, !dbg !52
  %cond101 = trunc i64 %le.i64 to i1, !dbg !52
  br i1 %cond101, label %then102, label %else103, !dbg !52

then93:                                           ; preds = %then83
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !52

else94:                                           ; preds = %then83
  br label %merge95, !dbg !52

merge95:                                          ; preds = %else94
  br label %merge85, !dbg !52

then102:                                          ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !53

else103:                                          ; preds = %merge85
  br label %merge104, !dbg !53

merge104:                                         ; preds = %else103
  %config105 = load i64, ptr %config, align 8, !dbg !53, !tbaa !5
  %s.ptr106 = inttoptr i64 %config105 to ptr, !dbg !53
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 1, !dbg !53
  %clock_hz = load i64, ptr %field107, align 8, !dbg !53
  %le108 = icmp sle i64 %clock_hz, 0, !dbg !53
  %le.i64109 = zext i1 %le108 to i64, !dbg !53
  %cond110 = trunc i64 %le.i64109 to i1, !dbg !53
  br i1 %cond110, label %then111, label %else112, !dbg !53

then111:                                          ; preds = %merge104
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !54

else112:                                          ; preds = %merge104
  br label %merge113, !dbg !54

merge113:                                         ; preds = %else112
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !55
}

define i64 @boot_sequence_for_arch(i64 %0) !dbg !56 {
entry:
  %arch = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %arch, align 8, !dbg !55
  %arch1 = load i64, ptr %arch, align 8, !dbg !55, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !55
  store i64 0, ptr %match.res, align 8, !dbg !55
  %tag = and i64 %arch1, 255, !dbg !55
  %match.cmp = icmp eq i64 %tag, 0, !dbg !55
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !55

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  ret i64 %match.val, !dbg !57

match.arm:                                        ; preds = %entry
  ret i64 5, !dbg !58

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !58
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !58

match.arm2:                                       ; preds = %match.next
  ret i64 6, !dbg !59

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !59
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !59

match.arm5:                                       ; preds = %match.next4
  ret i64 7, !dbg !60

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !60
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !60

match.arm8:                                       ; preds = %match.next7
  ret i64 8, !dbg !61

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !61
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !61

match.arm11:                                      ; preds = %match.next10
  ret i64 5, !dbg !62

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !62
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !62

match.arm14:                                      ; preds = %match.next13
  ret i64 6, !dbg !63

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !63
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !63

match.arm17:                                      ; preds = %match.next16
  ret i64 4, !dbg !57
}

define i64 @boot_step_description(i64 %0, i64 %1) !dbg !64 {
entry:
  %arch = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %arch, align 8, !dbg !57
  %step = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %step, align 8, !dbg !57
  %step1 = load i64, ptr %step, align 8, !dbg !57, !tbaa !5
  %eq = icmp eq i64 %step1, 0, !dbg !57
  %eq.i64 = zext i1 %eq to i64, !dbg !57
  %cond = trunc i64 %eq.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %step2 = load i64, ptr %step, align 8, !dbg !67, !tbaa !5
  %eq3 = icmp eq i64 %step2, 1, !dbg !67
  %eq.i644 = zext i1 %eq3 to i64, !dbg !67
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !67
  br i1 %cond5, label %then6, label %else7, !dbg !67

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !68

else7:                                            ; preds = %merge
  br label %merge8, !dbg !68

merge8:                                           ; preds = %else7
  %step9 = load i64, ptr %step, align 8, !dbg !68, !tbaa !5
  %eq10 = icmp eq i64 %step9, 2, !dbg !68
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !68
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !68
  br i1 %cond12, label %then13, label %else14, !dbg !68

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !69

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !69

merge15:                                          ; preds = %else14
  %arch16 = load i64, ptr %arch, align 8, !dbg !70, !tbaa !5
  %call = call i64 @arch_name(i64 %arch16), !dbg !70
  %name = alloca i64, align 8, !dbg !70
  store i64 %call, ptr %name, align 8, !dbg !70
    #dbg_declare(ptr %name, !66, !DIExpression(), !71)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !70
  %cond17 = trunc i64 %streq to i1, !dbg !70
  br i1 %cond17, label %then18, label %else19, !dbg !70

then18:                                           ; preds = %merge15
  %step21 = load i64, ptr %step, align 8, !dbg !70, !tbaa !5
  %eq22 = icmp eq i64 %step21, 3, !dbg !70
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !70
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !70
  br i1 %cond24, label %then25, label %else26, !dbg !70

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !72

merge20:                                          ; preds = %else19
  %streq49 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !72
  %cond50 = trunc i64 %streq49 to i1, !dbg !72
  br i1 %cond50, label %then51, label %else52, !dbg !72

then25:                                           ; preds = %then18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !73

else26:                                           ; preds = %then18
  br label %merge27, !dbg !73

merge27:                                          ; preds = %else26
  %step28 = load i64, ptr %step, align 8, !dbg !73, !tbaa !5
  %eq29 = icmp eq i64 %step28, 4, !dbg !73
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !73
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !73
  br i1 %cond31, label %then32, label %else33, !dbg !73

then32:                                           ; preds = %merge27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !74

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !74

merge34:                                          ; preds = %else33
  %step35 = load i64, ptr %step, align 8, !dbg !74, !tbaa !5
  %eq36 = icmp eq i64 %step35, 5, !dbg !74
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !74
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !74
  br i1 %cond38, label %then39, label %else40, !dbg !74

then39:                                           ; preds = %merge34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !75

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !75

merge41:                                          ; preds = %else40
  %step42 = load i64, ptr %step, align 8, !dbg !75, !tbaa !5
  %eq43 = icmp eq i64 %step42, 6, !dbg !75
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !75
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !75
  br i1 %cond45, label %then46, label %else47, !dbg !75

then46:                                           ; preds = %merge41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !76

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !76

merge48:                                          ; preds = %else47
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !72

then51:                                           ; preds = %merge20
  %step54 = load i64, ptr %step, align 8, !dbg !72, !tbaa !5
  %eq55 = icmp eq i64 %step54, 3, !dbg !72
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !72
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !72
  br i1 %cond57, label %then58, label %else59, !dbg !72

else52:                                           ; preds = %merge20
  br label %merge53, !dbg !77

merge53:                                          ; preds = %else52
  %streq75 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !77
  %cond76 = trunc i64 %streq75 to i1, !dbg !77
  br i1 %cond76, label %then77, label %else78, !dbg !77

then58:                                           ; preds = %then51
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !78

else59:                                           ; preds = %then51
  br label %merge60, !dbg !78

merge60:                                          ; preds = %else59
  %step61 = load i64, ptr %step, align 8, !dbg !78, !tbaa !5
  %eq62 = icmp eq i64 %step61, 4, !dbg !78
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !78
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !78
  br i1 %cond64, label %then65, label %else66, !dbg !78

then65:                                           ; preds = %merge60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !79

else66:                                           ; preds = %merge60
  br label %merge67, !dbg !79

merge67:                                          ; preds = %else66
  %step68 = load i64, ptr %step, align 8, !dbg !79, !tbaa !5
  %eq69 = icmp eq i64 %step68, 5, !dbg !79
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !79
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !79
  br i1 %cond71, label %then72, label %else73, !dbg !79

then72:                                           ; preds = %merge67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !80

else73:                                           ; preds = %merge67
  br label %merge74, !dbg !80

merge74:                                          ; preds = %else73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !77

then77:                                           ; preds = %merge53
  %step80 = load i64, ptr %step, align 8, !dbg !77, !tbaa !5
  %eq81 = icmp eq i64 %step80, 3, !dbg !77
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !77
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !77
  br i1 %cond83, label %then84, label %else85, !dbg !77

else78:                                           ; preds = %merge53
  br label %merge79, !dbg !81

merge79:                                          ; preds = %else78
  %streq115 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !81
  %cond116 = trunc i64 %streq115 to i1, !dbg !81
  br i1 %cond116, label %then117, label %else118, !dbg !81

then84:                                           ; preds = %then77
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !82

else85:                                           ; preds = %then77
  br label %merge86, !dbg !82

merge86:                                          ; preds = %else85
  %step87 = load i64, ptr %step, align 8, !dbg !82, !tbaa !5
  %eq88 = icmp eq i64 %step87, 4, !dbg !82
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !82
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !82
  br i1 %cond90, label %then91, label %else92, !dbg !82

then91:                                           ; preds = %merge86
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !83

else92:                                           ; preds = %merge86
  br label %merge93, !dbg !83

merge93:                                          ; preds = %else92
  %step94 = load i64, ptr %step, align 8, !dbg !83, !tbaa !5
  %eq95 = icmp eq i64 %step94, 5, !dbg !83
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !83
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !83
  br i1 %cond97, label %then98, label %else99, !dbg !83

then98:                                           ; preds = %merge93
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !84

else99:                                           ; preds = %merge93
  br label %merge100, !dbg !84

merge100:                                         ; preds = %else99
  %step101 = load i64, ptr %step, align 8, !dbg !84, !tbaa !5
  %eq102 = icmp eq i64 %step101, 6, !dbg !84
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !84
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !84
  br i1 %cond104, label %then105, label %else106, !dbg !84

then105:                                          ; preds = %merge100
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !85

else106:                                          ; preds = %merge100
  br label %merge107, !dbg !85

merge107:                                         ; preds = %else106
  %step108 = load i64, ptr %step, align 8, !dbg !85, !tbaa !5
  %eq109 = icmp eq i64 %step108, 7, !dbg !85
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !85
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !85
  br i1 %cond111, label %then112, label %else113, !dbg !85

then112:                                          ; preds = %merge107
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !86

else113:                                          ; preds = %merge107
  br label %merge114, !dbg !86

merge114:                                         ; preds = %else113
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !81

then117:                                          ; preds = %merge79
  %step120 = load i64, ptr %step, align 8, !dbg !81, !tbaa !5
  %eq121 = icmp eq i64 %step120, 3, !dbg !81
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !81
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !81
  br i1 %cond123, label %then124, label %else125, !dbg !81

else118:                                          ; preds = %merge79
  br label %merge119, !dbg !87

merge119:                                         ; preds = %else118
  %streq141 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !87
  %cond142 = trunc i64 %streq141 to i1, !dbg !87
  br i1 %cond142, label %then143, label %else144, !dbg !87

then124:                                          ; preds = %then117
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), !dbg !88

else125:                                          ; preds = %then117
  br label %merge126, !dbg !88

merge126:                                         ; preds = %else125
  %step127 = load i64, ptr %step, align 8, !dbg !88, !tbaa !5
  %eq128 = icmp eq i64 %step127, 4, !dbg !88
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !88
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !88
  br i1 %cond130, label %then131, label %else132, !dbg !88

then131:                                          ; preds = %merge126
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !89

else132:                                          ; preds = %merge126
  br label %merge133, !dbg !89

merge133:                                         ; preds = %else132
  %step134 = load i64, ptr %step, align 8, !dbg !89, !tbaa !5
  %eq135 = icmp eq i64 %step134, 5, !dbg !89
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !89
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !89
  br i1 %cond137, label %then138, label %else139, !dbg !89

then138:                                          ; preds = %merge133
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !90

else139:                                          ; preds = %merge133
  br label %merge140, !dbg !90

merge140:                                         ; preds = %else139
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !87

then143:                                          ; preds = %merge119
  %step146 = load i64, ptr %step, align 8, !dbg !87, !tbaa !5
  %eq147 = icmp eq i64 %step146, 3, !dbg !87
  %eq.i64148 = zext i1 %eq147 to i64, !dbg !87
  %cond149 = trunc i64 %eq.i64148 to i1, !dbg !87
  br i1 %cond149, label %then150, label %else151, !dbg !87

else144:                                          ; preds = %merge119
  br label %merge145, !dbg !91

merge145:                                         ; preds = %else144
  %step153 = load i64, ptr %step, align 8, !dbg !91, !tbaa !5
  %eq154 = icmp eq i64 %step153, 3, !dbg !91
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !91
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !91
  br i1 %cond156, label %then157, label %else158, !dbg !91

then150:                                          ; preds = %then143
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !92

else151:                                          ; preds = %then143
  br label %merge152, !dbg !92

merge152:                                         ; preds = %else151
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !91

then157:                                          ; preds = %merge145
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !93

else158:                                          ; preds = %merge145
  br label %merge159, !dbg !93

merge159:                                         ; preds = %else158
  %step160 = load i64, ptr %step, align 8, !dbg !93, !tbaa !5
  %eq161 = icmp eq i64 %step160, 4, !dbg !93
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !93
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !93
  br i1 %cond163, label %then164, label %else165, !dbg !93

then164:                                          ; preds = %merge159
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !94

else165:                                          ; preds = %merge159
  br label %merge166, !dbg !94

merge166:                                         ; preds = %else165
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !95
}

define i64 @arch_word_size(i64 %0) !dbg !96 {
entry:
  %arch = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %arch, align 8, !dbg !95
  %arch1 = load i64, ptr %arch, align 8, !dbg !95, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res, align 8, !dbg !95
  %tag = and i64 %arch1, 255, !dbg !95
  %match.cmp = icmp eq i64 %tag, 0, !dbg !95
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !95

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !97
  ret i64 %match.val, !dbg !97

match.arm:                                        ; preds = %entry
  ret i64 32, !dbg !98

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !98
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !98

match.arm2:                                       ; preds = %match.next
  ret i64 32, !dbg !99

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !99
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !99

match.arm5:                                       ; preds = %match.next4
  ret i64 32, !dbg !100

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !100
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !100

match.arm8:                                       ; preds = %match.next7
  ret i64 64, !dbg !101

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !101
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !101

match.arm11:                                      ; preds = %match.next10
  ret i64 32, !dbg !102

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !102
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !102

match.arm14:                                      ; preds = %match.next13
  ret i64 64, !dbg !103

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !103
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !103

match.arm17:                                      ; preds = %match.next16
  ret i64 8, !dbg !97
}

define i64 @arch_has_vector_table(i64 %0) !dbg !104 {
entry:
  %arch = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %arch, align 8, !dbg !97
  %arch1 = load i64, ptr %arch, align 8, !dbg !97, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res, align 8, !dbg !97
  %tag = and i64 %arch1, 255, !dbg !97
  %match.cmp = icmp eq i64 %tag, 0, !dbg !97
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !97

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !105
  ret i64 %match.val, !dbg !105

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !106

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !106
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !106

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !107

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !107
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !107

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !108

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !108
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !108

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !109

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !109
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !109

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !110

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !110
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !110

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !111

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !111
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !111

match.arm17:                                      ; preds = %match.next16
  ret i64 1, !dbg !105
}

define i64 @arch_stack_alignment(i64 %0) !dbg !112 {
entry:
  %arch = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %arch, align 8, !dbg !105
  %arch1 = load i64, ptr %arch, align 8, !dbg !105, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !105
  store i64 0, ptr %match.res, align 8, !dbg !105
  %tag = and i64 %arch1, 255, !dbg !105
  %match.cmp = icmp eq i64 %tag, 0, !dbg !105
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !105

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !113
  ret i64 %match.val, !dbg !113

match.arm:                                        ; preds = %entry
  ret i64 8, !dbg !114

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !114
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !114

match.arm2:                                       ; preds = %match.next
  ret i64 8, !dbg !115

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !115
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !115

match.arm5:                                       ; preds = %match.next4
  ret i64 8, !dbg !116

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !116
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !116

match.arm8:                                       ; preds = %match.next7
  ret i64 16, !dbg !117

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !117
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !117

match.arm11:                                      ; preds = %match.next10
  ret i64 16, !dbg !118

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !118
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !118

match.arm14:                                      ; preds = %match.next13
  ret i64 16, !dbg !119

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !119
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !119

match.arm17:                                      ; preds = %match.next16
  ret i64 1, !dbg !113
}

define i64 @minimal_runtime_size(i64 %0) !dbg !120 {
entry:
  %arch = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %arch, align 8, !dbg !113
  %arch1 = load i64, ptr %arch, align 8, !dbg !113, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !113
  store i64 0, ptr %match.res, align 8, !dbg !113
  %tag = and i64 %arch1, 255, !dbg !113
  %match.cmp = icmp eq i64 %tag, 0, !dbg !113
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !113

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !121
  ret i64 %match.val, !dbg !121

match.arm:                                        ; preds = %entry
  ret i64 2048, !dbg !122

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !122
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !122

match.arm2:                                       ; preds = %match.next
  ret i64 4096, !dbg !123

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !123
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !123

match.arm5:                                       ; preds = %match.next4
  ret i64 8192, !dbg !124

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !124
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !124

match.arm8:                                       ; preds = %match.next7
  ret i64 32768, !dbg !125

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !125
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !125

match.arm11:                                      ; preds = %match.next10
  ret i64 2048, !dbg !126

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !126
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !126

match.arm14:                                      ; preds = %match.next13
  ret i64 4096, !dbg !127

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !127
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !127

match.arm17:                                      ; preds = %match.next16
  ret i64 512, !dbg !121
}

define i64 @max_isr_count(i64 %0) !dbg !128 {
entry:
  %arch = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %arch, align 8, !dbg !121
  %arch1 = load i64, ptr %arch, align 8, !dbg !121, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !121
  store i64 0, ptr %match.res, align 8, !dbg !121
  %tag = and i64 %arch1, 255, !dbg !121
  %match.cmp = icmp eq i64 %tag, 0, !dbg !121
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !121

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !129
  ret i64 %match.val, !dbg !129

match.arm:                                        ; preds = %entry
  ret i64 32, !dbg !130

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !130
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !130

match.arm2:                                       ; preds = %match.next
  ret i64 240, !dbg !131

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !131
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !131

match.arm5:                                       ; preds = %match.next4
  ret i64 240, !dbg !132

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !132
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !132

match.arm8:                                       ; preds = %match.next7
  ret i64 1024, !dbg !133

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !133
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !133

match.arm11:                                      ; preds = %match.next10
  ret i64 256, !dbg !134

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !134
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !134

match.arm14:                                      ; preds = %match.next13
  ret i64 256, !dbg !135

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !135
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !135

match.arm17:                                      ; preds = %match.next16
  ret i64 26, !dbg !129
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/platform/bare_metal.vl", directory: ".")
!2 = distinct !DISubprogram(name: "phase_name", linkageName: "phase_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 74, column: 40, scope: !2)
!10 = !DILocation(line: 70, column: 42, scope: !2)
!11 = !DILocation(line: 71, column: 40, scope: !2)
!12 = !DILocation(line: 72, column: 41, scope: !2)
!13 = !DILocation(line: 73, column: 42, scope: !2)
!14 = distinct !DISubprogram(name: "arch_name", linkageName: "arch_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 85, column: 40, scope: !14)
!16 = !DILocation(line: 79, column: 45, scope: !14)
!17 = !DILocation(line: 80, column: 45, scope: !14)
!18 = !DILocation(line: 81, column: 45, scope: !14)
!19 = !DILocation(line: 82, column: 46, scope: !14)
!20 = !DILocation(line: 83, column: 44, scope: !14)
!21 = !DILocation(line: 84, column: 44, scope: !14)
!22 = distinct !DISubprogram(name: "region_kind_name", linkageName: "region_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 96, column: 42, scope: !22)
!24 = !DILocation(line: 90, column: 43, scope: !22)
!25 = !DILocation(line: 91, column: 42, scope: !22)
!26 = !DILocation(line: 92, column: 48, scope: !22)
!27 = !DILocation(line: 93, column: 44, scope: !22)
!28 = !DILocation(line: 94, column: 41, scope: !22)
!29 = !DILocation(line: 95, column: 42, scope: !22)
!30 = distinct !DISubprogram(name: "new_bare_metal_config", linkageName: "new_bare_metal_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 100, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "config_for_arch", linkageName: "config_for_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 120, column: 9, scope: !32)
!34 = !DILocation(line: 139, column: 9, scope: !32)
!35 = !DILocation(line: 142, column: 9, scope: !32)
!36 = !DILocation(line: 161, column: 9, scope: !32)
!37 = !DILocation(line: 180, column: 9, scope: !32)
!38 = !DILocation(line: 199, column: 9, scope: !32)
!39 = !DILocation(line: 218, column: 9, scope: !32)
!40 = !DILocation(line: 236, column: 5, scope: !32)
!41 = distinct !DISubprogram(name: "validate_bare_config", linkageName: "validate_bare_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "name", scope: !41, file: !1, line: 253, type: !44)
!44 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!45 = !DILocation(line: 240, column: 9, scope: !41)
!46 = !DILocation(line: 243, column: 9, scope: !41)
!47 = !DILocation(line: 247, column: 13, scope: !41)
!48 = !DILocation(line: 251, column: 9, scope: !41)
!49 = !DILocation(line: 253, column: 5, scope: !41)
!50 = !DILocation(line: 253, scope: !41)
!51 = !DILocation(line: 256, column: 13, scope: !41)
!52 = !DILocation(line: 261, column: 13, scope: !41)
!53 = !DILocation(line: 265, column: 9, scope: !41)
!54 = !DILocation(line: 268, column: 9, scope: !41)
!55 = !DILocation(line: 270, column: 5, scope: !41)
!56 = distinct !DISubprogram(name: "boot_sequence_for_arch", linkageName: "boot_sequence_for_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 280, column: 40, scope: !56)
!58 = !DILocation(line: 274, column: 45, scope: !56)
!59 = !DILocation(line: 275, column: 45, scope: !56)
!60 = !DILocation(line: 276, column: 45, scope: !56)
!61 = !DILocation(line: 277, column: 46, scope: !56)
!62 = !DILocation(line: 278, column: 44, scope: !56)
!63 = !DILocation(line: 279, column: 44, scope: !56)
!64 = distinct !DISubprogram(name: "boot_step_description", linkageName: "boot_step_description", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66}
!66 = !DILocalVariable(name: "name", scope: !64, file: !1, line: 287, type: !44)
!67 = !DILocation(line: 284, column: 20, scope: !64)
!68 = !DILocation(line: 285, column: 20, scope: !64)
!69 = !DILocation(line: 286, column: 20, scope: !64)
!70 = !DILocation(line: 287, column: 5, scope: !64)
!71 = !DILocation(line: 287, scope: !64)
!72 = !DILocation(line: 293, column: 9, scope: !64)
!73 = !DILocation(line: 289, column: 24, scope: !64)
!74 = !DILocation(line: 290, column: 24, scope: !64)
!75 = !DILocation(line: 291, column: 24, scope: !64)
!76 = !DILocation(line: 292, column: 24, scope: !64)
!77 = !DILocation(line: 299, column: 9, scope: !64)
!78 = !DILocation(line: 296, column: 24, scope: !64)
!79 = !DILocation(line: 297, column: 24, scope: !64)
!80 = !DILocation(line: 298, column: 24, scope: !64)
!81 = !DILocation(line: 307, column: 9, scope: !64)
!82 = !DILocation(line: 302, column: 24, scope: !64)
!83 = !DILocation(line: 303, column: 24, scope: !64)
!84 = !DILocation(line: 304, column: 24, scope: !64)
!85 = !DILocation(line: 305, column: 24, scope: !64)
!86 = !DILocation(line: 306, column: 24, scope: !64)
!87 = !DILocation(line: 313, column: 9, scope: !64)
!88 = !DILocation(line: 310, column: 24, scope: !64)
!89 = !DILocation(line: 311, column: 24, scope: !64)
!90 = !DILocation(line: 312, column: 24, scope: !64)
!91 = !DILocation(line: 317, column: 9, scope: !64)
!92 = !DILocation(line: 316, column: 24, scope: !64)
!93 = !DILocation(line: 319, column: 20, scope: !64)
!94 = !DILocation(line: 320, column: 20, scope: !64)
!95 = !DILocation(line: 321, column: 5, scope: !64)
!96 = distinct !DISubprogram(name: "arch_word_size", linkageName: "arch_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 331, column: 40, scope: !96)
!98 = !DILocation(line: 325, column: 45, scope: !96)
!99 = !DILocation(line: 326, column: 45, scope: !96)
!100 = !DILocation(line: 327, column: 45, scope: !96)
!101 = !DILocation(line: 328, column: 46, scope: !96)
!102 = !DILocation(line: 329, column: 44, scope: !96)
!103 = !DILocation(line: 330, column: 44, scope: !96)
!104 = distinct !DISubprogram(name: "arch_has_vector_table", linkageName: "arch_has_vector_table", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 342, column: 40, scope: !104)
!106 = !DILocation(line: 336, column: 45, scope: !104)
!107 = !DILocation(line: 337, column: 45, scope: !104)
!108 = !DILocation(line: 338, column: 45, scope: !104)
!109 = !DILocation(line: 339, column: 46, scope: !104)
!110 = !DILocation(line: 340, column: 44, scope: !104)
!111 = !DILocation(line: 341, column: 44, scope: !104)
!112 = distinct !DISubprogram(name: "arch_stack_alignment", linkageName: "arch_stack_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 353, column: 40, scope: !112)
!114 = !DILocation(line: 347, column: 45, scope: !112)
!115 = !DILocation(line: 348, column: 45, scope: !112)
!116 = !DILocation(line: 349, column: 45, scope: !112)
!117 = !DILocation(line: 350, column: 46, scope: !112)
!118 = !DILocation(line: 351, column: 44, scope: !112)
!119 = !DILocation(line: 352, column: 44, scope: !112)
!120 = distinct !DISubprogram(name: "minimal_runtime_size", linkageName: "minimal_runtime_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 365, column: 40, scope: !120)
!122 = !DILocation(line: 359, column: 45, scope: !120)
!123 = !DILocation(line: 360, column: 45, scope: !120)
!124 = !DILocation(line: 361, column: 45, scope: !120)
!125 = !DILocation(line: 362, column: 46, scope: !120)
!126 = !DILocation(line: 363, column: 44, scope: !120)
!127 = !DILocation(line: 364, column: 44, scope: !120)
!128 = distinct !DISubprogram(name: "max_isr_count", linkageName: "max_isr_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 377, column: 40, scope: !128)
!130 = !DILocation(line: 371, column: 45, scope: !128)
!131 = !DILocation(line: 372, column: 45, scope: !128)
!132 = !DILocation(line: 373, column: 45, scope: !128)
!133 = !DILocation(line: 374, column: 46, scope: !128)
!134 = !DILocation(line: 375, column: 44, scope: !128)
!135 = !DILocation(line: 376, column: 44, scope: !128)
