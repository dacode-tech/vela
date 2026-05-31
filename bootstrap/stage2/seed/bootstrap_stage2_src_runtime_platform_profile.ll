; ModuleID = 'bootstrap/stage2/src/runtime/platform/profile.vl'
source_filename = "bootstrap/stage2/src/runtime/platform/profile.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"darwin\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"arm_bare\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.6 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv32_bare\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv64_bare\00" }>
@.vstr.8 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.9 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"zephyr_arm\00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"freertos_arm\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.13 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.14 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux_arm64\00" }>
@.vstr.15 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"darwin\00" }>
@.vstr.17 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"darwin_x86_64\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"darwin\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"arm_bare\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"arm_bare\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.25 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv32_bare\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv32_bare\00" }>
@.vstr.27 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv64_bare\00" }>
@.vstr.28 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv64_bare\00" }>
@.vstr.29 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.30 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.33 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"zephyr_arm\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"zephyr_arm\00" }>
@.vstr.35 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"freertos_arm\00" }>
@.vstr.36 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"freertos_arm\00" }>
@.vstr.37 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"unknown target: no matching profile\00" }>
@.vstr.38 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Bare-Metal\00" }>
@.vstr.39 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"bare-metal profile must not have threading capability\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"WASM\00" }>
@.vstr.41 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"wasm profile requires memory.grow allocator (alloc_layer_zero = 2)\00" }>
@.vstr.42 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"AVR Bare-Metal\00" }>
@.vstr.43 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"warning: avr target with floating point may be slow\00" }>
@.vstr.44 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"no heap capability but mmap allocator selected\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"unknown target: no matching profile\00" }>
@.vstr.47 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Bare-Metal\00" }>
@.vstr.48 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"bare-metal profile must not have threading capability\00" }>
@.vstr.49 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"WASM\00" }>
@.vstr.50 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"wasm profile requires memory.grow allocator (alloc_layer_zero = 2)\00" }>
@.vstr.51 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"AVR Bare-Metal\00" }>
@.vstr.52 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"warning: avr target with floating point may be slow\00" }>
@.vstr.53 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"no heap capability but mmap allocator selected\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.56 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux_arm64\00" }>
@.vstr.57 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.58 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"darwin_x86_64\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"arm_bare\00" }>
@.vstr.60 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.62 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv32_bare\00" }>
@.vstr.63 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"riscv64_bare\00" }>
@.vstr.64 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.65 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.66 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"zephyr_arm\00" }>
@.vstr.67 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"freertos_arm\00" }>
@.vstr.68 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"unknown target: no matching profile\00" }>
@.vstr.69 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"unknown target: no matching profile\00" }>
@.vstr.70 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Bare-Metal\00" }>
@.vstr.71 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"bare-metal profile must not have threading capability\00" }>
@.vstr.72 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"unknown target: no matching profile\00" }>
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"WASM\00" }>
@.vstr.74 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"wasm profile requires memory.grow allocator (alloc_layer_zero = 2)\00" }>
@.vstr.75 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"no heap capability but mmap allocator selected\00" }>
@.vstr.76 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"unknown target: no matching profile\00" }>
@.vstr.77 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"AVR Bare-Metal\00" }>
@.vstr.78 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"warning: avr target with floating point may be slow\00" }>
@.vstr.79 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"OS\00" }>
@.vstr.80 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Bare-Metal\00" }>
@.vstr.81 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"WASM\00" }>
@.vstr.82 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"RTOS\00" }>
@.vstr.83 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Linux\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Darwin\00" }>
@.vstr.85 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Windows\00" }>
@.vstr.86 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"ARM Bare-Metal\00" }>
@.vstr.87 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"RISC-V Bare-Metal\00" }>
@.vstr.88 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"AVR Bare-Metal\00" }>
@.vstr.89 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"WASM Browser\00" }>
@.vstr.90 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"WASM WASI\00" }>
@.vstr.91 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Zephyr RTOS\00" }>
@.vstr.92 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"FreeRTOS\00" }>
@.vstr.93 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Syscall\00" }>
@.vstr.94 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"LibC\00" }>
@.vstr.95 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"None\00" }>
@.vstr.96 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"WASI Preview\00" }>
@.vstr.97 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Browser Fetch\00" }>
@.vstr.98 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Unwind\00" }>
@.vstr.99 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Abort\00" }>
@.vstr.100 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Trap\00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Halt\00" }>
@.vstr.102 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Reset\00" }>

define i64 @RuntimeProfile.ProfileOS() {
entry:
  ret i64 0
}

define i64 @RuntimeProfile.ProfileBareMetal() {
entry:
  ret i64 1
}

define i64 @RuntimeProfile.ProfileWasm() {
entry:
  ret i64 2
}

define i64 @RuntimeProfile.ProfileRTOS() {
entry:
  ret i64 3
}

define i64 @PlatformKind.PlatformLinux() {
entry:
  ret i64 0
}

define i64 @PlatformKind.PlatformDarwin() {
entry:
  ret i64 1
}

define i64 @PlatformKind.PlatformWindows() {
entry:
  ret i64 2
}

define i64 @PlatformKind.PlatformBareArm() {
entry:
  ret i64 3
}

define i64 @PlatformKind.PlatformBareRiscv() {
entry:
  ret i64 4
}

define i64 @PlatformKind.PlatformBareAvr() {
entry:
  ret i64 5
}

define i64 @PlatformKind.PlatformWasmBrowser() {
entry:
  ret i64 6
}

define i64 @PlatformKind.PlatformWasmWasi() {
entry:
  ret i64 7
}

define i64 @PlatformKind.PlatformRTOSZephyr() {
entry:
  ret i64 8
}

define i64 @PlatformKind.PlatformRTOSFreeRTOS() {
entry:
  ret i64 9
}

define i64 @IOBackend.IOSyscall() {
entry:
  ret i64 0
}

define i64 @IOBackend.IOLibC() {
entry:
  ret i64 1
}

define i64 @IOBackend.IONone() {
entry:
  ret i64 2
}

define i64 @IOBackend.IOWasiPreview() {
entry:
  ret i64 3
}

define i64 @IOBackend.IOBrowserFetch() {
entry:
  ret i64 4
}

define i64 @ProfilePanicMode.PanicUnwind() {
entry:
  ret i64 0
}

define i64 @ProfilePanicMode.PanicAbort() {
entry:
  ret i64 1
}

define i64 @ProfilePanicMode.PanicTrap() {
entry:
  ret i64 2
}

define i64 @ProfilePanicMode.PanicHalt() {
entry:
  ret i64 3
}

define i64 @ProfilePanicMode.PanicReset() {
entry:
  ret i64 4
}

define i64 @PlatformCapabilities.__field_get_has_mmu(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %has_mmu = load i64, ptr %f.ptr, align 8
  ret i64 %has_mmu
}

define i64 @PlatformCapabilities.__field_set_has_mmu(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_threads(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %has_threads = load i64, ptr %f.ptr, align 8
  ret i64 %has_threads
}

define i64 @PlatformCapabilities.__field_set_has_threads(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_filesystem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_filesystem = load i64, ptr %f.ptr, align 8
  ret i64 %has_filesystem
}

define i64 @PlatformCapabilities.__field_set_has_filesystem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_networking(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_networking = load i64, ptr %f.ptr, align 8
  ret i64 %has_networking
}

define i64 @PlatformCapabilities.__field_set_has_networking(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_heap(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_heap = load i64, ptr %f.ptr, align 8
  ret i64 %has_heap
}

define i64 @PlatformCapabilities.__field_set_has_heap(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_timer(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %has_timer = load i64, ptr %f.ptr, align 8
  ret i64 %has_timer
}

define i64 @PlatformCapabilities.__field_set_has_timer(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_floating_point(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %has_floating_point = load i64, ptr %f.ptr, align 8
  ret i64 %has_floating_point
}

define i64 @PlatformCapabilities.__field_set_has_floating_point(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_atomics(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %has_atomics = load i64, ptr %f.ptr, align 8
  ret i64 %has_atomics
}

define i64 @PlatformCapabilities.__field_set_has_atomics(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_word_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %word_size = load i64, ptr %f.ptr, align 8
  ret i64 %word_size
}

define i64 @PlatformCapabilities.__field_set_word_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_max_memory(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %max_memory = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory
}

define i64 @PlatformCapabilities.__field_set_max_memory(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_stack_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @PlatformCapabilities.__field_set_stack_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_profile(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %profile = load i64, ptr %f.ptr, align 8
  ret i64 %profile
}

define i64 @RuntimeProfileConfig.__field_set_profile(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_platform(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @RuntimeProfileConfig.__field_set_platform(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_capabilities(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %capabilities = load i64, ptr %f.ptr, align 8
  ret i64 %capabilities
}

define i64 @RuntimeProfileConfig.__field_set_capabilities(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_io_backend(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %io_backend = load i64, ptr %f.ptr, align 8
  ret i64 %io_backend
}

define i64 @RuntimeProfileConfig.__field_set_io_backend(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_panic_strategy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %panic_strategy = load i64, ptr %f.ptr, align 8
  ret i64 %panic_strategy
}

define i64 @RuntimeProfileConfig.__field_set_panic_strategy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_alloc_layer_zero(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %alloc_layer_zero = load i64, ptr %f.ptr, align 8
  ret i64 %alloc_layer_zero
}

define i64 @RuntimeProfileConfig.__field_set_alloc_layer_zero(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_executor_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %executor_kind = load i64, ptr %f.ptr, align 8
  ret i64 %executor_kind
}

define i64 @RuntimeProfileConfig.__field_set_executor_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_debug_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %debug_mode = load i64, ptr %f.ptr, align 8
  ret i64 %debug_mode
}

define i64 @RuntimeProfileConfig.__field_set_debug_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_enable_stack_canary(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %enable_stack_canary = load i64, ptr %f.ptr, align 8
  ret i64 %enable_stack_canary
}

define i64 @RuntimeProfileConfig.__field_set_enable_stack_canary(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_enable_bounds_check(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %enable_bounds_check = load i64, ptr %f.ptr, align 8
  ret i64 %enable_bounds_check
}

define i64 @RuntimeProfileConfig.__field_set_enable_bounds_check(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_platform_capabilities() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 0, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 0, ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 64, ptr %field8, align 8, !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !5
  store i64 0, ptr %field9, align 8, !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !5
  store i64 0, ptr %field10, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal i64 @apply_os_caps(i64 %0, i64 %1) !dbg !6 {
entry:
  %caps = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %caps, align 8, !dbg !5
  %stack_sz = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %stack_sz, align 8, !dbg !5
  %caps1 = load i64, ptr %caps, align 8, !dbg !7, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  store i64 1, ptr %field, align 8, !dbg !7
  %caps2 = load i64, ptr %caps, align 8, !dbg !12, !tbaa !8
  %s.ptr3 = inttoptr i64 %caps2 to ptr, !dbg !12
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !12
  store i64 1, ptr %field4, align 8, !dbg !12
  %caps5 = load i64, ptr %caps, align 8, !dbg !13, !tbaa !8
  %s.ptr6 = inttoptr i64 %caps5 to ptr, !dbg !13
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !13
  store i64 1, ptr %field7, align 8, !dbg !13
  %caps8 = load i64, ptr %caps, align 8, !dbg !14, !tbaa !8
  %s.ptr9 = inttoptr i64 %caps8 to ptr, !dbg !14
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !14
  store i64 1, ptr %field10, align 8, !dbg !14
  %caps11 = load i64, ptr %caps, align 8, !dbg !15, !tbaa !8
  %s.ptr12 = inttoptr i64 %caps11 to ptr, !dbg !15
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !15
  store i64 1, ptr %field13, align 8, !dbg !15
  %caps14 = load i64, ptr %caps, align 8, !dbg !16, !tbaa !8
  %s.ptr15 = inttoptr i64 %caps14 to ptr, !dbg !16
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 5, !dbg !16
  store i64 1, ptr %field16, align 8, !dbg !16
  %caps17 = load i64, ptr %caps, align 8, !dbg !17, !tbaa !8
  %s.ptr18 = inttoptr i64 %caps17 to ptr, !dbg !17
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 6, !dbg !17
  store i64 1, ptr %field19, align 8, !dbg !17
  %caps20 = load i64, ptr %caps, align 8, !dbg !18, !tbaa !8
  %s.ptr21 = inttoptr i64 %caps20 to ptr, !dbg !18
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 7, !dbg !18
  store i64 1, ptr %field22, align 8, !dbg !18
  %caps23 = load i64, ptr %caps, align 8, !dbg !19, !tbaa !8
  %s.ptr24 = inttoptr i64 %caps23 to ptr, !dbg !19
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 8, !dbg !19
  store i64 64, ptr %field25, align 8, !dbg !19
  %stack_sz26 = load i64, ptr %stack_sz, align 8, !dbg !20, !tbaa !8
  %caps27 = load i64, ptr %caps, align 8, !dbg !20, !tbaa !8
  %s.ptr28 = inttoptr i64 %caps27 to ptr, !dbg !20
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 10, !dbg !20
  store i64 %stack_sz26, ptr %field29, align 8, !dbg !20
  ret i64 %stack_sz26, !dbg !20
}

define internal i64 @apply_bare_caps(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !21 {
entry:
  %caps = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %caps, align 8, !dbg !20
  %wsz = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %wsz, align 8, !dbg !20
  %max_mem = alloca i64, align 8, !dbg !20
  store i64 %2, ptr %max_mem, align 8, !dbg !20
  %stk = alloca i64, align 8, !dbg !20
  store i64 %3, ptr %stk, align 8, !dbg !20
  %fp = alloca i64, align 8, !dbg !20
  store i64 %4, ptr %fp, align 8, !dbg !20
  %atom = alloca i64, align 8, !dbg !20
  store i64 %5, ptr %atom, align 8, !dbg !20
  %caps1 = load i64, ptr %caps, align 8, !dbg !22, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !22
  store i64 1, ptr %field, align 8, !dbg !22
  %caps2 = load i64, ptr %caps, align 8, !dbg !23, !tbaa !8
  %s.ptr3 = inttoptr i64 %caps2 to ptr, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !23
  store i64 1, ptr %field4, align 8, !dbg !23
  %fp5 = load i64, ptr %fp, align 8, !dbg !24, !tbaa !8
  %caps6 = load i64, ptr %caps, align 8, !dbg !24, !tbaa !8
  %s.ptr7 = inttoptr i64 %caps6 to ptr, !dbg !24
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !24
  store i64 %fp5, ptr %field8, align 8, !dbg !24
  %atom9 = load i64, ptr %atom, align 8, !dbg !25, !tbaa !8
  %caps10 = load i64, ptr %caps, align 8, !dbg !25, !tbaa !8
  %s.ptr11 = inttoptr i64 %caps10 to ptr, !dbg !25
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 7, !dbg !25
  store i64 %atom9, ptr %field12, align 8, !dbg !25
  %wsz13 = load i64, ptr %wsz, align 8, !dbg !26, !tbaa !8
  %caps14 = load i64, ptr %caps, align 8, !dbg !26, !tbaa !8
  %s.ptr15 = inttoptr i64 %caps14 to ptr, !dbg !26
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 8, !dbg !26
  store i64 %wsz13, ptr %field16, align 8, !dbg !26
  %max_mem17 = load i64, ptr %max_mem, align 8, !dbg !27, !tbaa !8
  %caps18 = load i64, ptr %caps, align 8, !dbg !27, !tbaa !8
  %s.ptr19 = inttoptr i64 %caps18 to ptr, !dbg !27
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 9, !dbg !27
  store i64 %max_mem17, ptr %field20, align 8, !dbg !27
  %stk21 = load i64, ptr %stk, align 8, !dbg !28, !tbaa !8
  %caps22 = load i64, ptr %caps, align 8, !dbg !28, !tbaa !8
  %s.ptr23 = inttoptr i64 %caps22 to ptr, !dbg !28
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 10, !dbg !28
  store i64 %stk21, ptr %field24, align 8, !dbg !28
  ret i64 %stk21, !dbg !28
}

define internal i64 @apply_wasm_caps(i64 %0) !dbg !29 {
entry:
  %caps = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %caps, align 8, !dbg !28
  %caps1 = load i64, ptr %caps, align 8, !dbg !30, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  store i64 1, ptr %field, align 8, !dbg !30
  %caps2 = load i64, ptr %caps, align 8, !dbg !31, !tbaa !8
  %s.ptr3 = inttoptr i64 %caps2 to ptr, !dbg !31
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !31
  store i64 1, ptr %field4, align 8, !dbg !31
  %caps5 = load i64, ptr %caps, align 8, !dbg !32, !tbaa !8
  %s.ptr6 = inttoptr i64 %caps5 to ptr, !dbg !32
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 6, !dbg !32
  store i64 1, ptr %field7, align 8, !dbg !32
  %caps8 = load i64, ptr %caps, align 8, !dbg !33, !tbaa !8
  %s.ptr9 = inttoptr i64 %caps8 to ptr, !dbg !33
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 8, !dbg !33
  store i64 32, ptr %field10, align 8, !dbg !33
  %caps11 = load i64, ptr %caps, align 8, !dbg !34, !tbaa !8
  %s.ptr12 = inttoptr i64 %caps11 to ptr, !dbg !34
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !34
  store i64 268435456, ptr %field13, align 8, !dbg !34
  %caps14 = load i64, ptr %caps, align 8, !dbg !35, !tbaa !8
  %s.ptr15 = inttoptr i64 %caps14 to ptr, !dbg !35
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 10, !dbg !35
  store i64 65536, ptr %field16, align 8, !dbg !35
  ret i64 65536, !dbg !35
}

define internal i64 @apply_rtos_caps(i64 %0, i64 %1, i64 %2) !dbg !36 {
entry:
  %caps = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %caps, align 8, !dbg !35
  %max_mem = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %max_mem, align 8, !dbg !35
  %stk = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %stk, align 8, !dbg !35
  %caps1 = load i64, ptr %caps, align 8, !dbg !37, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 1, ptr %field, align 8, !dbg !37
  %caps2 = load i64, ptr %caps, align 8, !dbg !38, !tbaa !8
  %s.ptr3 = inttoptr i64 %caps2 to ptr, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !38
  store i64 1, ptr %field4, align 8, !dbg !38
  %caps5 = load i64, ptr %caps, align 8, !dbg !39, !tbaa !8
  %s.ptr6 = inttoptr i64 %caps5 to ptr, !dbg !39
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !39
  store i64 1, ptr %field7, align 8, !dbg !39
  %caps8 = load i64, ptr %caps, align 8, !dbg !40, !tbaa !8
  %s.ptr9 = inttoptr i64 %caps8 to ptr, !dbg !40
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 6, !dbg !40
  store i64 1, ptr %field10, align 8, !dbg !40
  %caps11 = load i64, ptr %caps, align 8, !dbg !41, !tbaa !8
  %s.ptr12 = inttoptr i64 %caps11 to ptr, !dbg !41
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 7, !dbg !41
  store i64 1, ptr %field13, align 8, !dbg !41
  %caps14 = load i64, ptr %caps, align 8, !dbg !42, !tbaa !8
  %s.ptr15 = inttoptr i64 %caps14 to ptr, !dbg !42
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 8, !dbg !42
  store i64 32, ptr %field16, align 8, !dbg !42
  %max_mem17 = load i64, ptr %max_mem, align 8, !dbg !43, !tbaa !8
  %caps18 = load i64, ptr %caps, align 8, !dbg !43, !tbaa !8
  %s.ptr19 = inttoptr i64 %caps18 to ptr, !dbg !43
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 9, !dbg !43
  store i64 %max_mem17, ptr %field20, align 8, !dbg !43
  %stk21 = load i64, ptr %stk, align 8, !dbg !44, !tbaa !8
  %caps22 = load i64, ptr %caps, align 8, !dbg !44, !tbaa !8
  %s.ptr23 = inttoptr i64 %caps22 to ptr, !dbg !44
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 10, !dbg !44
  store i64 %stk21, ptr %field24, align 8, !dbg !44
  ret i64 %stk21, !dbg !44
}

define i64 @runtime_capabilities_for_platform(i64 %0) !dbg !45 {
entry:
  %name = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %name, align 8, !dbg !44
  %caps = alloca i64, align 8, !dbg !49
  %call = call i64 @new_platform_capabilities(), !dbg !49
  store i64 %call, ptr %caps, align 8, !dbg !49, !tbaa !8
    #dbg_declare(ptr %caps, !47, !DIExpression(), !50)
  %name1 = load i64, ptr %name, align 8, !dbg !49, !tbaa !8
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !49
  %cond = trunc i64 %streq to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %caps2 = load i64, ptr %caps, align 8, !dbg !49, !tbaa !8
  %ref = load ptr, ptr %caps, align 8, !dbg !49, !tbaa !51
  %call3 = call i64 @apply_os_caps(ptr %ref, i64 8388608), !dbg !49
  %caps4 = load i64, ptr %caps, align 8, !dbg !53, !tbaa !8
  ret i64 %caps4, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %name5 = load i64, ptr %name, align 8, !dbg !53, !tbaa !8
  %streq6 = call i64 @str_eq(i64 %name5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !53
  %cond7 = trunc i64 %streq6 to i1, !dbg !53
  br i1 %cond7, label %then8, label %else9, !dbg !53

then8:                                            ; preds = %merge
  %caps11 = load i64, ptr %caps, align 8, !dbg !53, !tbaa !8
  %ref12 = load ptr, ptr %caps, align 8, !dbg !53, !tbaa !51
  %call13 = call i64 @apply_os_caps(ptr %ref12, i64 8388608), !dbg !53
  %caps14 = load i64, ptr %caps, align 8, !dbg !54, !tbaa !8
  ret i64 %caps14, !dbg !54

else9:                                            ; preds = %merge
  br label %merge10, !dbg !54

merge10:                                          ; preds = %else9
  %name15 = load i64, ptr %name, align 8, !dbg !54, !tbaa !8
  %streq16 = call i64 @str_eq(i64 %name15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !54
  %cond17 = trunc i64 %streq16 to i1, !dbg !54
  br i1 %cond17, label %then18, label %else19, !dbg !54

then18:                                           ; preds = %merge10
  %caps21 = load i64, ptr %caps, align 8, !dbg !54, !tbaa !8
  %ref22 = load ptr, ptr %caps, align 8, !dbg !54, !tbaa !51
  %call23 = call i64 @apply_os_caps(ptr %ref22, i64 1048576), !dbg !54
  %caps24 = load i64, ptr %caps, align 8, !dbg !55, !tbaa !8
  ret i64 %caps24, !dbg !55

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !55

merge20:                                          ; preds = %else19
  %name25 = load i64, ptr %name, align 8, !dbg !55, !tbaa !8
  %streq26 = call i64 @str_eq(i64 %name25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !55
  %cond27 = trunc i64 %streq26 to i1, !dbg !55
  br i1 %cond27, label %then28, label %else29, !dbg !55

then28:                                           ; preds = %merge20
  %caps31 = load i64, ptr %caps, align 8, !dbg !55, !tbaa !8
  %ref32 = load ptr, ptr %caps, align 8, !dbg !55, !tbaa !51
  %call33 = call i64 @apply_bare_caps(ptr %ref32, i64 32, i64 262144, i64 4096, i64 1, i64 1), !dbg !55
  %caps34 = load i64, ptr %caps, align 8, !dbg !56, !tbaa !8
  ret i64 %caps34, !dbg !56

else29:                                           ; preds = %merge20
  br label %merge30, !dbg !56

merge30:                                          ; preds = %else29
  %name35 = load i64, ptr %name, align 8, !dbg !56, !tbaa !8
  %streq36 = call i64 @str_eq(i64 %name35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !56
  %cond37 = trunc i64 %streq36 to i1, !dbg !56
  br i1 %cond37, label %then38, label %else39, !dbg !56

then38:                                           ; preds = %merge30
  %caps41 = load i64, ptr %caps, align 8, !dbg !56, !tbaa !8
  %ref42 = load ptr, ptr %caps, align 8, !dbg !56, !tbaa !51
  %call43 = call i64 @apply_bare_caps(ptr %ref42, i64 64, i64 1048576, i64 8192, i64 1, i64 1), !dbg !56
  %caps44 = load i64, ptr %caps, align 8, !dbg !57, !tbaa !8
  ret i64 %caps44, !dbg !57

else39:                                           ; preds = %merge30
  br label %merge40, !dbg !57

merge40:                                          ; preds = %else39
  %name45 = load i64, ptr %name, align 8, !dbg !57, !tbaa !8
  %streq46 = call i64 @str_eq(i64 %name45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !57
  %cond47 = trunc i64 %streq46 to i1, !dbg !57
  br i1 %cond47, label %then48, label %else49, !dbg !57

then48:                                           ; preds = %merge40
  %caps51 = load i64, ptr %caps, align 8, !dbg !58, !tbaa !8
  %s.ptr = inttoptr i64 %caps51 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !58
  store i64 1, ptr %field, align 8, !dbg !58
  %caps52 = load i64, ptr %caps, align 8, !dbg !59, !tbaa !8
  %s.ptr53 = inttoptr i64 %caps52 to ptr, !dbg !59
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 8, !dbg !59
  store i64 8, ptr %field54, align 8, !dbg !59
  %caps55 = load i64, ptr %caps, align 8, !dbg !60, !tbaa !8
  %s.ptr56 = inttoptr i64 %caps55 to ptr, !dbg !60
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 9, !dbg !60
  store i64 2048, ptr %field57, align 8, !dbg !60
  %caps58 = load i64, ptr %caps, align 8, !dbg !61, !tbaa !8
  %s.ptr59 = inttoptr i64 %caps58 to ptr, !dbg !61
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 10, !dbg !61
  store i64 256, ptr %field60, align 8, !dbg !61
  %caps61 = load i64, ptr %caps, align 8, !dbg !62, !tbaa !8
  ret i64 %caps61, !dbg !62

else49:                                           ; preds = %merge40
  br label %merge50, !dbg !62

merge50:                                          ; preds = %else49
  %name62 = load i64, ptr %name, align 8, !dbg !62, !tbaa !8
  %streq63 = call i64 @str_eq(i64 %name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !62
  %cond64 = trunc i64 %streq63 to i1, !dbg !62
  br i1 %cond64, label %then65, label %else66, !dbg !62

then65:                                           ; preds = %merge50
  %caps68 = load i64, ptr %caps, align 8, !dbg !62, !tbaa !8
  %ref69 = load ptr, ptr %caps, align 8, !dbg !62, !tbaa !51
  %call70 = call i64 @apply_bare_caps(ptr %ref69, i64 32, i64 524288, i64 4096, i64 1, i64 1), !dbg !62
  %caps71 = load i64, ptr %caps, align 8, !dbg !63, !tbaa !8
  ret i64 %caps71, !dbg !63

else66:                                           ; preds = %merge50
  br label %merge67, !dbg !63

merge67:                                          ; preds = %else66
  %name72 = load i64, ptr %name, align 8, !dbg !63, !tbaa !8
  %streq73 = call i64 @str_eq(i64 %name72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !63
  %cond74 = trunc i64 %streq73 to i1, !dbg !63
  br i1 %cond74, label %then75, label %else76, !dbg !63

then75:                                           ; preds = %merge67
  %caps78 = load i64, ptr %caps, align 8, !dbg !63, !tbaa !8
  %ref79 = load ptr, ptr %caps, align 8, !dbg !63, !tbaa !51
  %call80 = call i64 @apply_bare_caps(ptr %ref79, i64 64, i64 1048576, i64 8192, i64 1, i64 1), !dbg !63
  %caps81 = load i64, ptr %caps, align 8, !dbg !64, !tbaa !8
  ret i64 %caps81, !dbg !64

else76:                                           ; preds = %merge67
  br label %merge77, !dbg !64

merge77:                                          ; preds = %else76
  %name82 = load i64, ptr %name, align 8, !dbg !64, !tbaa !8
  %streq83 = call i64 @str_eq(i64 %name82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !64
  %cond84 = trunc i64 %streq83 to i1, !dbg !64
  br i1 %cond84, label %then85, label %else86, !dbg !64

then85:                                           ; preds = %merge77
  %caps88 = load i64, ptr %caps, align 8, !dbg !64, !tbaa !8
  %ref89 = load ptr, ptr %caps, align 8, !dbg !64, !tbaa !51
  %call90 = call i64 @apply_wasm_caps(ptr %ref89), !dbg !64
  %caps91 = load i64, ptr %caps, align 8, !dbg !65, !tbaa !8
  %s.ptr92 = inttoptr i64 %caps91 to ptr, !dbg !65
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 3, !dbg !65
  store i64 1, ptr %field93, align 8, !dbg !65
  %caps94 = load i64, ptr %caps, align 8, !dbg !66, !tbaa !8
  ret i64 %caps94, !dbg !66

else86:                                           ; preds = %merge77
  br label %merge87, !dbg !66

merge87:                                          ; preds = %else86
  %name95 = load i64, ptr %name, align 8, !dbg !66, !tbaa !8
  %streq96 = call i64 @str_eq(i64 %name95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !66
  %cond97 = trunc i64 %streq96 to i1, !dbg !66
  br i1 %cond97, label %then98, label %else99, !dbg !66

then98:                                           ; preds = %merge87
  %caps101 = load i64, ptr %caps, align 8, !dbg !66, !tbaa !8
  %ref102 = load ptr, ptr %caps, align 8, !dbg !66, !tbaa !51
  %call103 = call i64 @apply_wasm_caps(ptr %ref102), !dbg !66
  %caps104 = load i64, ptr %caps, align 8, !dbg !67, !tbaa !8
  %s.ptr105 = inttoptr i64 %caps104 to ptr, !dbg !67
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !67
  store i64 1, ptr %field106, align 8, !dbg !67
  %caps107 = load i64, ptr %caps, align 8, !dbg !68, !tbaa !8
  %s.ptr108 = inttoptr i64 %caps107 to ptr, !dbg !68
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 10, !dbg !68
  store i64 131072, ptr %field109, align 8, !dbg !68
  %caps110 = load i64, ptr %caps, align 8, !dbg !69, !tbaa !8
  ret i64 %caps110, !dbg !69

else99:                                           ; preds = %merge87
  br label %merge100, !dbg !69

merge100:                                         ; preds = %else99
  %name111 = load i64, ptr %name, align 8, !dbg !69, !tbaa !8
  %streq112 = call i64 @str_eq(i64 %name111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !69
  %cond113 = trunc i64 %streq112 to i1, !dbg !69
  br i1 %cond113, label %then114, label %else115, !dbg !69

then114:                                          ; preds = %merge100
  %caps117 = load i64, ptr %caps, align 8, !dbg !69, !tbaa !8
  %ref118 = load ptr, ptr %caps, align 8, !dbg !69, !tbaa !51
  %call119 = call i64 @apply_rtos_caps(ptr %ref118, i64 524288, i64 4096), !dbg !69
  %caps120 = load i64, ptr %caps, align 8, !dbg !70, !tbaa !8
  %s.ptr121 = inttoptr i64 %caps120 to ptr, !dbg !70
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 3, !dbg !70
  store i64 1, ptr %field122, align 8, !dbg !70
  %caps123 = load i64, ptr %caps, align 8, !dbg !71, !tbaa !8
  ret i64 %caps123, !dbg !71

else115:                                          ; preds = %merge100
  br label %merge116, !dbg !71

merge116:                                         ; preds = %else115
  %name124 = load i64, ptr %name, align 8, !dbg !71, !tbaa !8
  %streq125 = call i64 @str_eq(i64 %name124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !71
  %cond126 = trunc i64 %streq125 to i1, !dbg !71
  br i1 %cond126, label %then127, label %else128, !dbg !71

then127:                                          ; preds = %merge116
  %caps130 = load i64, ptr %caps, align 8, !dbg !71, !tbaa !8
  %ref131 = load ptr, ptr %caps, align 8, !dbg !71, !tbaa !51
  %call132 = call i64 @apply_rtos_caps(ptr %ref131, i64 262144, i64 2048), !dbg !71
  %caps133 = load i64, ptr %caps, align 8, !dbg !72, !tbaa !8
  ret i64 %caps133, !dbg !72

else128:                                          ; preds = %merge116
  br label %merge129, !dbg !72

merge129:                                         ; preds = %else128
  %caps134 = load i64, ptr %caps, align 8, !dbg !73, !tbaa !8
  ret i64 %caps134, !dbg !73
}

declare i64 @str_eq(i64, i64)

define i64 @new_runtime_profile_config() !dbg !74 {
entry:
  %call = call i64 @runtime_capabilities_for_platform(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !77
  %caps = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %caps, align 8, !dbg !77
    #dbg_declare(ptr %caps, !76, !DIExpression(), !78)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 0, ptr %field, align 8, !dbg !79
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 0, ptr %field1, align 8, !dbg !79
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 %call, ptr %field2, align 8, !dbg !79
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !79
  store i64 0, ptr %field3, align 8, !dbg !79
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !79
  store i64 0, ptr %field4, align 8, !dbg !79
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !79
  store i64 0, ptr %field5, align 8, !dbg !79
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !79
  store i64 0, ptr %field6, align 8, !dbg !79
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !79
  store i64 0, ptr %field7, align 8, !dbg !79
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !79
  store i64 1, ptr %field8, align 8, !dbg !79
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !79
  store i64 1, ptr %field9, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  ret i64 %struct.i64, !dbg !79
}

define i64 @platform_capabilities_has_mmu(i64 %0) !dbg !80 {
entry:
  %caps = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %caps, align 8, !dbg !79
  %caps1 = load i64, ptr %caps, align 8, !dbg !81, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %has_mmu = load i64, ptr %field, align 8, !dbg !81
  ret i64 %has_mmu, !dbg !81
}

define i64 @platform_capabilities_has_threads(i64 %0) !dbg !82 {
entry:
  %caps = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %caps, align 8, !dbg !81
  %caps1 = load i64, ptr %caps, align 8, !dbg !83, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !83
  %has_threads = load i64, ptr %field, align 8, !dbg !83
  ret i64 %has_threads, !dbg !83
}

define i64 @platform_capabilities_has_filesystem(i64 %0) !dbg !84 {
entry:
  %caps = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %caps, align 8, !dbg !83
  %caps1 = load i64, ptr %caps, align 8, !dbg !85, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %has_filesystem = load i64, ptr %field, align 8, !dbg !85
  ret i64 %has_filesystem, !dbg !85
}

define i64 @platform_capabilities_has_networking(i64 %0) !dbg !86 {
entry:
  %caps = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %caps, align 8, !dbg !85
  %caps1 = load i64, ptr %caps, align 8, !dbg !87, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !87
  %has_networking = load i64, ptr %field, align 8, !dbg !87
  ret i64 %has_networking, !dbg !87
}

define i64 @platform_capabilities_has_heap(i64 %0) !dbg !88 {
entry:
  %caps = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %caps, align 8, !dbg !87
  %caps1 = load i64, ptr %caps, align 8, !dbg !89, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !89
  %has_heap = load i64, ptr %field, align 8, !dbg !89
  ret i64 %has_heap, !dbg !89
}

define i64 @platform_capabilities_has_timer(i64 %0) !dbg !90 {
entry:
  %caps = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %caps, align 8, !dbg !89
  %caps1 = load i64, ptr %caps, align 8, !dbg !91, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !91
  %has_timer = load i64, ptr %field, align 8, !dbg !91
  ret i64 %has_timer, !dbg !91
}

define i64 @platform_capabilities_has_floating_point(i64 %0) !dbg !92 {
entry:
  %caps = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %caps, align 8, !dbg !91
  %caps1 = load i64, ptr %caps, align 8, !dbg !93, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !93
  %has_floating_point = load i64, ptr %field, align 8, !dbg !93
  ret i64 %has_floating_point, !dbg !93
}

define i64 @platform_capabilities_has_atomics(i64 %0) !dbg !94 {
entry:
  %caps = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %caps, align 8, !dbg !93
  %caps1 = load i64, ptr %caps, align 8, !dbg !95, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !95
  %has_atomics = load i64, ptr %field, align 8, !dbg !95
  ret i64 %has_atomics, !dbg !95
}

define i64 @platform_capabilities_word_size(i64 %0) !dbg !96 {
entry:
  %caps = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %caps, align 8, !dbg !95
  %caps1 = load i64, ptr %caps, align 8, !dbg !97, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !97
  %word_size = load i64, ptr %field, align 8, !dbg !97
  ret i64 %word_size, !dbg !97
}

define i64 @platform_capabilities_max_memory(i64 %0) !dbg !98 {
entry:
  %caps = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %caps, align 8, !dbg !97
  %caps1 = load i64, ptr %caps, align 8, !dbg !99, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !99
  %max_memory = load i64, ptr %field, align 8, !dbg !99
  ret i64 %max_memory, !dbg !99
}

define i64 @platform_capabilities_stack_size(i64 %0) !dbg !100 {
entry:
  %caps = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %caps, align 8, !dbg !99
  %caps1 = load i64, ptr %caps, align 8, !dbg !101, !tbaa !8
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !101
  %stack_size = load i64, ptr %field, align 8, !dbg !101
  ret i64 %stack_size, !dbg !101
}

define i64 @runtime_profile_config_profile(i64 %0) !dbg !102 {
entry:
  %config = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %config, align 8, !dbg !101
  %config1 = load i64, ptr %config, align 8, !dbg !103, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %profile = load i64, ptr %field, align 8, !dbg !103
  ret i64 %profile, !dbg !103
}

define i64 @runtime_profile_config_platform(i64 %0) !dbg !104 {
entry:
  %config = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %config, align 8, !dbg !103
  %config1 = load i64, ptr %config, align 8, !dbg !105, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !105
  %platform = load i64, ptr %field, align 8, !dbg !105
  ret i64 %platform, !dbg !105
}

define i64 @runtime_profile_config_io_backend(i64 %0) !dbg !106 {
entry:
  %config = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %config, align 8, !dbg !105
  %config1 = load i64, ptr %config, align 8, !dbg !107, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !107
  %io_backend = load i64, ptr %field, align 8, !dbg !107
  ret i64 %io_backend, !dbg !107
}

define i64 @runtime_profile_config_panic_strategy(i64 %0) !dbg !108 {
entry:
  %config = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %config, align 8, !dbg !107
  %config1 = load i64, ptr %config, align 8, !dbg !109, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !109
  %panic_strategy = load i64, ptr %field, align 8, !dbg !109
  ret i64 %panic_strategy, !dbg !109
}

define i64 @runtime_profile_config_alloc_layer_zero(i64 %0) !dbg !110 {
entry:
  %config = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %config, align 8, !dbg !109
  %config1 = load i64, ptr %config, align 8, !dbg !111, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !111
  %alloc_layer_zero = load i64, ptr %field, align 8, !dbg !111
  ret i64 %alloc_layer_zero, !dbg !111
}

define i64 @runtime_profile_config_executor_kind(i64 %0) !dbg !112 {
entry:
  %config = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %config, align 8, !dbg !111
  %config1 = load i64, ptr %config, align 8, !dbg !113, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !113
  %executor_kind = load i64, ptr %field, align 8, !dbg !113
  ret i64 %executor_kind, !dbg !113
}

define i64 @runtime_profile_config_debug_mode(i64 %0) !dbg !114 {
entry:
  %config = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %config, align 8, !dbg !113
  %config1 = load i64, ptr %config, align 8, !dbg !115, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !115
  %debug_mode = load i64, ptr %field, align 8, !dbg !115
  ret i64 %debug_mode, !dbg !115
}

define i64 @runtime_profile_config_stack_canary_enabled(i64 %0) !dbg !116 {
entry:
  %config = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %config, align 8, !dbg !115
  %config1 = load i64, ptr %config, align 8, !dbg !117, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !117
  %enable_stack_canary = load i64, ptr %field, align 8, !dbg !117
  ret i64 %enable_stack_canary, !dbg !117
}

define i64 @runtime_profile_config_bounds_check_enabled(i64 %0) !dbg !118 {
entry:
  %config = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %config, align 8, !dbg !117
  %config1 = load i64, ptr %config, align 8, !dbg !119, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !119
  %enable_bounds_check = load i64, ptr %field, align 8, !dbg !119
  ret i64 %enable_bounds_check, !dbg !119
}

define i64 @runtime_profile_config_has_mmu(i64 %0) !dbg !120 {
entry:
  %config = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %config, align 8, !dbg !119
  %config1 = load i64, ptr %config, align 8, !dbg !121, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !121
  %capabilities = load i64, ptr %field, align 8, !dbg !121
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !121
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !121
  %has_mmu = load i64, ptr %field3, align 8, !dbg !121
  ret i64 %has_mmu, !dbg !121
}

define i64 @runtime_profile_config_has_threads(i64 %0) !dbg !122 {
entry:
  %config = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %config, align 8, !dbg !121
  %config1 = load i64, ptr %config, align 8, !dbg !123, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !123
  %capabilities = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !123
  %has_threads = load i64, ptr %field3, align 8, !dbg !123
  ret i64 %has_threads, !dbg !123
}

define i64 @runtime_profile_config_has_filesystem(i64 %0) !dbg !124 {
entry:
  %config = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %config, align 8, !dbg !123
  %config1 = load i64, ptr %config, align 8, !dbg !125, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !125
  %capabilities = load i64, ptr %field, align 8, !dbg !125
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !125
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !125
  %has_filesystem = load i64, ptr %field3, align 8, !dbg !125
  ret i64 %has_filesystem, !dbg !125
}

define i64 @runtime_profile_config_has_networking(i64 %0) !dbg !126 {
entry:
  %config = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %config, align 8, !dbg !125
  %config1 = load i64, ptr %config, align 8, !dbg !127, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !127
  %capabilities = load i64, ptr %field, align 8, !dbg !127
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !127
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !127
  %has_networking = load i64, ptr %field3, align 8, !dbg !127
  ret i64 %has_networking, !dbg !127
}

define i64 @runtime_profile_config_has_heap(i64 %0) !dbg !128 {
entry:
  %config = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %config, align 8, !dbg !127
  %config1 = load i64, ptr %config, align 8, !dbg !129, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !129
  %capabilities = load i64, ptr %field, align 8, !dbg !129
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !129
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 4, !dbg !129
  %has_heap = load i64, ptr %field3, align 8, !dbg !129
  ret i64 %has_heap, !dbg !129
}

define i64 @runtime_profile_config_has_timer(i64 %0) !dbg !130 {
entry:
  %config = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %config, align 8, !dbg !129
  %config1 = load i64, ptr %config, align 8, !dbg !131, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !131
  %capabilities = load i64, ptr %field, align 8, !dbg !131
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !131
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 5, !dbg !131
  %has_timer = load i64, ptr %field3, align 8, !dbg !131
  ret i64 %has_timer, !dbg !131
}

define i64 @runtime_profile_config_has_floating_point(i64 %0) !dbg !132 {
entry:
  %config = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %config, align 8, !dbg !131
  %config1 = load i64, ptr %config, align 8, !dbg !133, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !133
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !133
  %capabilities = load i64, ptr %field, align 8, !dbg !133
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !133
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 6, !dbg !133
  %has_floating_point = load i64, ptr %field3, align 8, !dbg !133
  ret i64 %has_floating_point, !dbg !133
}

define i64 @runtime_profile_config_has_atomics(i64 %0) !dbg !134 {
entry:
  %config = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %config, align 8, !dbg !133
  %config1 = load i64, ptr %config, align 8, !dbg !135, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !135
  %capabilities = load i64, ptr %field, align 8, !dbg !135
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !135
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 7, !dbg !135
  %has_atomics = load i64, ptr %field3, align 8, !dbg !135
  ret i64 %has_atomics, !dbg !135
}

define i64 @runtime_profile_config_word_size(i64 %0) !dbg !136 {
entry:
  %config = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %config, align 8, !dbg !135
  %config1 = load i64, ptr %config, align 8, !dbg !137, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !137
  %capabilities = load i64, ptr %field, align 8, !dbg !137
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !137
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 8, !dbg !137
  %word_size = load i64, ptr %field3, align 8, !dbg !137
  ret i64 %word_size, !dbg !137
}

define i64 @runtime_profile_config_max_memory(i64 %0) !dbg !138 {
entry:
  %config = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %config, align 8, !dbg !137
  %config1 = load i64, ptr %config, align 8, !dbg !139, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !139
  %capabilities = load i64, ptr %field, align 8, !dbg !139
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !139
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 9, !dbg !139
  %max_memory = load i64, ptr %field3, align 8, !dbg !139
  ret i64 %max_memory, !dbg !139
}

define i64 @runtime_profile_config_stack_size(i64 %0) !dbg !140 {
entry:
  %config = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %config, align 8, !dbg !139
  %config1 = load i64, ptr %config, align 8, !dbg !141, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !141
  %capabilities = load i64, ptr %field, align 8, !dbg !141
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !141
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 10, !dbg !141
  %stack_size = load i64, ptr %field3, align 8, !dbg !141
  ret i64 %stack_size, !dbg !141
}

define i64 @runtime_profile_config_set_alloc_layer_zero(i64 %0, i64 %1) !dbg !142 {
entry:
  %config = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %config, align 8, !dbg !141
  %value = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %value, align 8, !dbg !141
  %value1 = load i64, ptr %value, align 8, !dbg !143, !tbaa !8
  %config2 = load i64, ptr %config, align 8, !dbg !143, !tbaa !8
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !143
  store i64 %value1, ptr %field, align 8, !dbg !143
  ret i64 %value1, !dbg !143
}

define i64 @runtime_profile_config_set_threads(i64 %0, i64 %1) !dbg !144 {
entry:
  %config = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %config, align 8, !dbg !143
  %enabled = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %enabled, align 8, !dbg !143
  %enabled1 = load i64, ptr %enabled, align 8, !dbg !145, !tbaa !8
  %config2 = load i64, ptr %config, align 8, !dbg !145, !tbaa !8
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !145
  %capabilities = load i64, ptr %field, align 8, !dbg !145
  %s.ptr3 = inttoptr i64 %capabilities to ptr, !dbg !145
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !145
  store i64 %enabled1, ptr %field4, align 8, !dbg !145
  ret i64 %enabled1, !dbg !145
}

define i64 @runtime_profile_config_set_floating_point(i64 %0, i64 %1) !dbg !146 {
entry:
  %config = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %config, align 8, !dbg !145
  %enabled = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %enabled, align 8, !dbg !145
  %enabled1 = load i64, ptr %enabled, align 8, !dbg !147, !tbaa !8
  %config2 = load i64, ptr %config, align 8, !dbg !147, !tbaa !8
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !147
  %capabilities = load i64, ptr %field, align 8, !dbg !147
  %s.ptr3 = inttoptr i64 %capabilities to ptr, !dbg !147
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !147
  store i64 %enabled1, ptr %field4, align 8, !dbg !147
  ret i64 %enabled1, !dbg !147
}

define internal i64 @apply_bare_profile(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !148 {
entry:
  %cfg = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %cfg, align 8, !dbg !147
  %plat = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %plat, align 8, !dbg !147
  %cap_name = alloca i64, align 8, !dbg !147
  store i64 %2, ptr %cap_name, align 8, !dbg !147
  %exec = alloca i64, align 8, !dbg !147
  store i64 %3, ptr %exec, align 8, !dbg !147
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !149, !tbaa !8
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !149
  store i64 1, ptr %field, align 8, !dbg !149
  %plat2 = load i64, ptr %plat, align 8, !dbg !150, !tbaa !8
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !150, !tbaa !8
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !150
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !150
  store i64 %plat2, ptr %field5, align 8, !dbg !150
  %cap_name6 = load i64, ptr %cap_name, align 8, !dbg !151, !tbaa !8
  %call = call i64 @runtime_capabilities_for_platform(i64 %cap_name6), !dbg !151
  %cfg7 = load i64, ptr %cfg, align 8, !dbg !151, !tbaa !8
  %s.ptr8 = inttoptr i64 %cfg7 to ptr, !dbg !151
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !151
  store i64 %call, ptr %field9, align 8, !dbg !151
  %cfg10 = load i64, ptr %cfg, align 8, !dbg !152, !tbaa !8
  %s.ptr11 = inttoptr i64 %cfg10 to ptr, !dbg !152
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !152
  store i64 2, ptr %field12, align 8, !dbg !152
  %cfg13 = load i64, ptr %cfg, align 8, !dbg !153, !tbaa !8
  %s.ptr14 = inttoptr i64 %cfg13 to ptr, !dbg !153
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !153
  store i64 3, ptr %field15, align 8, !dbg !153
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !154, !tbaa !8
  %s.ptr17 = inttoptr i64 %cfg16 to ptr, !dbg !154
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 5, !dbg !154
  store i64 1, ptr %field18, align 8, !dbg !154
  %exec19 = load i64, ptr %exec, align 8, !dbg !155, !tbaa !8
  %cfg20 = load i64, ptr %cfg, align 8, !dbg !155, !tbaa !8
  %s.ptr21 = inttoptr i64 %cfg20 to ptr, !dbg !155
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 6, !dbg !155
  store i64 %exec19, ptr %field22, align 8, !dbg !155
  %cfg23 = load i64, ptr %cfg, align 8, !dbg !156, !tbaa !8
  %s.ptr24 = inttoptr i64 %cfg23 to ptr, !dbg !156
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 8, !dbg !156
  store i64 1, ptr %field25, align 8, !dbg !156
  ret i64 1, !dbg !156
}

define internal i64 @apply_wasm_profile(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !157 {
entry:
  %cfg = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %cfg, align 8, !dbg !156
  %plat = alloca i64, align 8, !dbg !156
  store i64 %1, ptr %plat, align 8, !dbg !156
  %cap_name = alloca i64, align 8, !dbg !156
  store i64 %2, ptr %cap_name, align 8, !dbg !156
  %io = alloca i64, align 8, !dbg !156
  store i64 %3, ptr %io, align 8, !dbg !156
  %exec = alloca i64, align 8, !dbg !156
  store i64 %4, ptr %exec, align 8, !dbg !156
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !158, !tbaa !8
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  store i64 2, ptr %field, align 8, !dbg !158
  %plat2 = load i64, ptr %plat, align 8, !dbg !159, !tbaa !8
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !159, !tbaa !8
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !159
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !159
  store i64 %plat2, ptr %field5, align 8, !dbg !159
  %cap_name6 = load i64, ptr %cap_name, align 8, !dbg !160, !tbaa !8
  %call = call i64 @runtime_capabilities_for_platform(i64 %cap_name6), !dbg !160
  %cfg7 = load i64, ptr %cfg, align 8, !dbg !160, !tbaa !8
  %s.ptr8 = inttoptr i64 %cfg7 to ptr, !dbg !160
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !160
  store i64 %call, ptr %field9, align 8, !dbg !160
  %io10 = load i64, ptr %io, align 8, !dbg !161, !tbaa !8
  %cfg11 = load i64, ptr %cfg, align 8, !dbg !161, !tbaa !8
  %s.ptr12 = inttoptr i64 %cfg11 to ptr, !dbg !161
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !161
  store i64 %io10, ptr %field13, align 8, !dbg !161
  %cfg14 = load i64, ptr %cfg, align 8, !dbg !162, !tbaa !8
  %s.ptr15 = inttoptr i64 %cfg14 to ptr, !dbg !162
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 4, !dbg !162
  store i64 2, ptr %field16, align 8, !dbg !162
  %cfg17 = load i64, ptr %cfg, align 8, !dbg !163, !tbaa !8
  %s.ptr18 = inttoptr i64 %cfg17 to ptr, !dbg !163
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !163
  store i64 2, ptr %field19, align 8, !dbg !163
  %exec20 = load i64, ptr %exec, align 8, !dbg !164, !tbaa !8
  %cfg21 = load i64, ptr %cfg, align 8, !dbg !164, !tbaa !8
  %s.ptr22 = inttoptr i64 %cfg21 to ptr, !dbg !164
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !164
  store i64 %exec20, ptr %field23, align 8, !dbg !164
  ret i64 %exec20, !dbg !164
}

define internal i64 @apply_rtos_profile(i64 %0, i64 %1, i64 %2) !dbg !165 {
entry:
  %cfg = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %cfg, align 8, !dbg !164
  %plat = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %plat, align 8, !dbg !164
  %cap_name = alloca i64, align 8, !dbg !164
  store i64 %2, ptr %cap_name, align 8, !dbg !164
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !166, !tbaa !8
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !166
  store i64 3, ptr %field, align 8, !dbg !166
  %plat2 = load i64, ptr %plat, align 8, !dbg !167, !tbaa !8
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !167, !tbaa !8
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !167
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !167
  store i64 %plat2, ptr %field5, align 8, !dbg !167
  %cap_name6 = load i64, ptr %cap_name, align 8, !dbg !168, !tbaa !8
  %call = call i64 @runtime_capabilities_for_platform(i64 %cap_name6), !dbg !168
  %cfg7 = load i64, ptr %cfg, align 8, !dbg !168, !tbaa !8
  %s.ptr8 = inttoptr i64 %cfg7 to ptr, !dbg !168
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !168
  store i64 %call, ptr %field9, align 8, !dbg !168
  %cfg10 = load i64, ptr %cfg, align 8, !dbg !169, !tbaa !8
  %s.ptr11 = inttoptr i64 %cfg10 to ptr, !dbg !169
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !169
  store i64 1, ptr %field12, align 8, !dbg !169
  %cfg13 = load i64, ptr %cfg, align 8, !dbg !170, !tbaa !8
  %s.ptr14 = inttoptr i64 %cfg13 to ptr, !dbg !170
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !170
  store i64 3, ptr %field15, align 8, !dbg !170
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !171, !tbaa !8
  %s.ptr17 = inttoptr i64 %cfg16 to ptr, !dbg !171
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 5, !dbg !171
  store i64 1, ptr %field18, align 8, !dbg !171
  %cfg19 = load i64, ptr %cfg, align 8, !dbg !172, !tbaa !8
  %s.ptr20 = inttoptr i64 %cfg19 to ptr, !dbg !172
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 6, !dbg !172
  store i64 3, ptr %field21, align 8, !dbg !172
  ret i64 3, !dbg !172
}

define i64 @runtime_profile_for_target(i64 %0) !dbg !173 {
entry:
  %target_name = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %target_name, align 8, !dbg !172
  %cfg = alloca i64, align 8, !dbg !176
  %call = call i64 @new_runtime_profile_config(), !dbg !176
  store i64 %call, ptr %cfg, align 8, !dbg !176, !tbaa !8
    #dbg_declare(ptr %cfg, !175, !DIExpression(), !177)
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !176, !tbaa !8
  %streq = call i64 @str_eq(i64 %target_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !176
  %cond = trunc i64 %streq to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !178, !tbaa !8
  ret i64 %cfg2, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else
  %target_name3 = load i64, ptr %target_name, align 8, !dbg !178, !tbaa !8
  %streq4 = call i64 @str_eq(i64 %target_name3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !178
  %cond5 = trunc i64 %streq4 to i1, !dbg !178
  br i1 %cond5, label %then6, label %else7, !dbg !178

then6:                                            ; preds = %merge
  %cfg9 = load i64, ptr %cfg, align 8, !dbg !179, !tbaa !8
  ret i64 %cfg9, !dbg !179

else7:                                            ; preds = %merge
  br label %merge8, !dbg !179

merge8:                                           ; preds = %else7
  %target_name10 = load i64, ptr %target_name, align 8, !dbg !179, !tbaa !8
  %streq11 = call i64 @str_eq(i64 %target_name10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !179
  %cond12 = trunc i64 %streq11 to i1, !dbg !179
  br i1 %cond12, label %then13, label %else14, !dbg !179

then13:                                           ; preds = %merge8
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !180, !tbaa !8
  %s.ptr = inttoptr i64 %cfg16 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !180
  store i64 1, ptr %field, align 8, !dbg !180
  %call17 = call i64 @runtime_capabilities_for_platform(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !181
  %cfg18 = load i64, ptr %cfg, align 8, !dbg !181, !tbaa !8
  %s.ptr19 = inttoptr i64 %cfg18 to ptr, !dbg !181
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !181
  store i64 %call17, ptr %field20, align 8, !dbg !181
  %cfg21 = load i64, ptr %cfg, align 8, !dbg !182, !tbaa !8
  ret i64 %cfg21, !dbg !182

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !182

merge15:                                          ; preds = %else14
  %target_name22 = load i64, ptr %target_name, align 8, !dbg !182, !tbaa !8
  %streq23 = call i64 @str_eq(i64 %target_name22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !182
  %cond24 = trunc i64 %streq23 to i1, !dbg !182
  br i1 %cond24, label %then25, label %else26, !dbg !182

then25:                                           ; preds = %merge15
  %cfg28 = load i64, ptr %cfg, align 8, !dbg !183, !tbaa !8
  %s.ptr29 = inttoptr i64 %cfg28 to ptr, !dbg !183
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !183
  store i64 1, ptr %field30, align 8, !dbg !183
  %call31 = call i64 @runtime_capabilities_for_platform(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !184
  %cfg32 = load i64, ptr %cfg, align 8, !dbg !184, !tbaa !8
  %s.ptr33 = inttoptr i64 %cfg32 to ptr, !dbg !184
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !184
  store i64 %call31, ptr %field34, align 8, !dbg !184
  %cfg35 = load i64, ptr %cfg, align 8, !dbg !185, !tbaa !8
  ret i64 %cfg35, !dbg !185

else26:                                           ; preds = %merge15
  br label %merge27, !dbg !185

merge27:                                          ; preds = %else26
  %target_name36 = load i64, ptr %target_name, align 8, !dbg !185, !tbaa !8
  %streq37 = call i64 @str_eq(i64 %target_name36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !185
  %cond38 = trunc i64 %streq37 to i1, !dbg !185
  br i1 %cond38, label %then39, label %else40, !dbg !185

then39:                                           ; preds = %merge27
  %cfg42 = load i64, ptr %cfg, align 8, !dbg !185, !tbaa !8
  %ref = load ptr, ptr %cfg, align 8, !dbg !185, !tbaa !51
  %call43 = call i64 @apply_bare_profile(ptr %ref, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 3), !dbg !185
  %cfg44 = load i64, ptr %cfg, align 8, !dbg !186, !tbaa !8
  ret i64 %cfg44, !dbg !186

else40:                                           ; preds = %merge27
  br label %merge41, !dbg !186

merge41:                                          ; preds = %else40
  %target_name45 = load i64, ptr %target_name, align 8, !dbg !186, !tbaa !8
  %streq46 = call i64 @str_eq(i64 %target_name45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !186
  %cond47 = trunc i64 %streq46 to i1, !dbg !186
  br i1 %cond47, label %then48, label %else49, !dbg !186

then48:                                           ; preds = %merge41
  %cfg51 = load i64, ptr %cfg, align 8, !dbg !186, !tbaa !8
  %ref52 = load ptr, ptr %cfg, align 8, !dbg !186, !tbaa !51
  %call53 = call i64 @apply_bare_profile(ptr %ref52, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 3), !dbg !186
  %cfg54 = load i64, ptr %cfg, align 8, !dbg !187, !tbaa !8
  ret i64 %cfg54, !dbg !187

else49:                                           ; preds = %merge41
  br label %merge50, !dbg !187

merge50:                                          ; preds = %else49
  %target_name55 = load i64, ptr %target_name, align 8, !dbg !187, !tbaa !8
  %streq56 = call i64 @str_eq(i64 %target_name55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !187
  %cond57 = trunc i64 %streq56 to i1, !dbg !187
  br i1 %cond57, label %then58, label %else59, !dbg !187

then58:                                           ; preds = %merge50
  %cfg61 = load i64, ptr %cfg, align 8, !dbg !188, !tbaa !8
  %s.ptr62 = inttoptr i64 %cfg61 to ptr, !dbg !188
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !188
  store i64 1, ptr %field63, align 8, !dbg !188
  %cfg64 = load i64, ptr %cfg, align 8, !dbg !189, !tbaa !8
  %s.ptr65 = inttoptr i64 %cfg64 to ptr, !dbg !189
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !189
  store i64 5, ptr %field66, align 8, !dbg !189
  %call67 = call i64 @runtime_capabilities_for_platform(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !190
  %cfg68 = load i64, ptr %cfg, align 8, !dbg !190, !tbaa !8
  %s.ptr69 = inttoptr i64 %cfg68 to ptr, !dbg !190
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !190
  store i64 %call67, ptr %field70, align 8, !dbg !190
  %cfg71 = load i64, ptr %cfg, align 8, !dbg !191, !tbaa !8
  %s.ptr72 = inttoptr i64 %cfg71 to ptr, !dbg !191
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 3, !dbg !191
  store i64 2, ptr %field73, align 8, !dbg !191
  %cfg74 = load i64, ptr %cfg, align 8, !dbg !192, !tbaa !8
  %s.ptr75 = inttoptr i64 %cfg74 to ptr, !dbg !192
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 4, !dbg !192
  store i64 4, ptr %field76, align 8, !dbg !192
  %cfg77 = load i64, ptr %cfg, align 8, !dbg !193, !tbaa !8
  %s.ptr78 = inttoptr i64 %cfg77 to ptr, !dbg !193
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 5, !dbg !193
  store i64 1, ptr %field79, align 8, !dbg !193
  %cfg80 = load i64, ptr %cfg, align 8, !dbg !194, !tbaa !8
  %s.ptr81 = inttoptr i64 %cfg80 to ptr, !dbg !194
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 6, !dbg !194
  store i64 4, ptr %field82, align 8, !dbg !194
  %cfg83 = load i64, ptr %cfg, align 8, !dbg !195, !tbaa !8
  %s.ptr84 = inttoptr i64 %cfg83 to ptr, !dbg !195
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 8, !dbg !195
  store i64 0, ptr %field85, align 8, !dbg !195
  %cfg86 = load i64, ptr %cfg, align 8, !dbg !196, !tbaa !8
  %s.ptr87 = inttoptr i64 %cfg86 to ptr, !dbg !196
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 9, !dbg !196
  store i64 0, ptr %field88, align 8, !dbg !196
  %cfg89 = load i64, ptr %cfg, align 8, !dbg !197, !tbaa !8
  ret i64 %cfg89, !dbg !197

else59:                                           ; preds = %merge50
  br label %merge60, !dbg !197

merge60:                                          ; preds = %else59
  %target_name90 = load i64, ptr %target_name, align 8, !dbg !197, !tbaa !8
  %streq91 = call i64 @str_eq(i64 %target_name90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !197
  %cond92 = trunc i64 %streq91 to i1, !dbg !197
  br i1 %cond92, label %then93, label %else94, !dbg !197

then93:                                           ; preds = %merge60
  %cfg96 = load i64, ptr %cfg, align 8, !dbg !197, !tbaa !8
  %ref97 = load ptr, ptr %cfg, align 8, !dbg !197, !tbaa !51
  %call98 = call i64 @apply_bare_profile(ptr %ref97, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 3), !dbg !197
  %cfg99 = load i64, ptr %cfg, align 8, !dbg !198, !tbaa !8
  ret i64 %cfg99, !dbg !198

else94:                                           ; preds = %merge60
  br label %merge95, !dbg !198

merge95:                                          ; preds = %else94
  %target_name100 = load i64, ptr %target_name, align 8, !dbg !198, !tbaa !8
  %streq101 = call i64 @str_eq(i64 %target_name100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !198
  %cond102 = trunc i64 %streq101 to i1, !dbg !198
  br i1 %cond102, label %then103, label %else104, !dbg !198

then103:                                          ; preds = %merge95
  %cfg106 = load i64, ptr %cfg, align 8, !dbg !198, !tbaa !8
  %ref107 = load ptr, ptr %cfg, align 8, !dbg !198, !tbaa !51
  %call108 = call i64 @apply_bare_profile(ptr %ref107, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 3), !dbg !198
  %cfg109 = load i64, ptr %cfg, align 8, !dbg !199, !tbaa !8
  ret i64 %cfg109, !dbg !199

else104:                                          ; preds = %merge95
  br label %merge105, !dbg !199

merge105:                                         ; preds = %else104
  %target_name110 = load i64, ptr %target_name, align 8, !dbg !199, !tbaa !8
  %streq111 = call i64 @str_eq(i64 %target_name110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !199
  %cond112 = trunc i64 %streq111 to i1, !dbg !199
  br i1 %cond112, label %then113, label %else114, !dbg !199

then113:                                          ; preds = %merge105
  %cfg116 = load i64, ptr %cfg, align 8, !dbg !199, !tbaa !8
  %ref117 = load ptr, ptr %cfg, align 8, !dbg !199, !tbaa !51
  %call118 = call i64 @apply_wasm_profile(ptr %ref117, i64 6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 4, i64 2), !dbg !199
  %cfg119 = load i64, ptr %cfg, align 8, !dbg !200, !tbaa !8
  ret i64 %cfg119, !dbg !200

else114:                                          ; preds = %merge105
  br label %merge115, !dbg !200

merge115:                                         ; preds = %else114
  %target_name120 = load i64, ptr %target_name, align 8, !dbg !200, !tbaa !8
  %streq121 = call i64 @str_eq(i64 %target_name120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !200
  %cond122 = trunc i64 %streq121 to i1, !dbg !200
  br i1 %cond122, label %then123, label %else124, !dbg !200

then123:                                          ; preds = %merge115
  %cfg126 = load i64, ptr %cfg, align 8, !dbg !200, !tbaa !8
  %ref127 = load ptr, ptr %cfg, align 8, !dbg !200, !tbaa !51
  %call128 = call i64 @apply_wasm_profile(ptr %ref127, i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 3, i64 2), !dbg !200
  %cfg129 = load i64, ptr %cfg, align 8, !dbg !201, !tbaa !8
  ret i64 %cfg129, !dbg !201

else124:                                          ; preds = %merge115
  br label %merge125, !dbg !201

merge125:                                         ; preds = %else124
  %target_name130 = load i64, ptr %target_name, align 8, !dbg !201, !tbaa !8
  %streq131 = call i64 @str_eq(i64 %target_name130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !201
  %cond132 = trunc i64 %streq131 to i1, !dbg !201
  br i1 %cond132, label %then133, label %else134, !dbg !201

then133:                                          ; preds = %merge125
  %cfg136 = load i64, ptr %cfg, align 8, !dbg !201, !tbaa !8
  %ref137 = load ptr, ptr %cfg, align 8, !dbg !201, !tbaa !51
  %call138 = call i64 @apply_rtos_profile(ptr %ref137, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !201
  %cfg139 = load i64, ptr %cfg, align 8, !dbg !202, !tbaa !8
  ret i64 %cfg139, !dbg !202

else134:                                          ; preds = %merge125
  br label %merge135, !dbg !202

merge135:                                         ; preds = %else134
  %target_name140 = load i64, ptr %target_name, align 8, !dbg !202, !tbaa !8
  %streq141 = call i64 @str_eq(i64 %target_name140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !202
  %cond142 = trunc i64 %streq141 to i1, !dbg !202
  br i1 %cond142, label %then143, label %else144, !dbg !202

then143:                                          ; preds = %merge135
  %cfg146 = load i64, ptr %cfg, align 8, !dbg !202, !tbaa !8
  %ref147 = load ptr, ptr %cfg, align 8, !dbg !202, !tbaa !51
  %call148 = call i64 @apply_rtos_profile(ptr %ref147, i64 9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !202
  %cfg149 = load i64, ptr %cfg, align 8, !dbg !203, !tbaa !8
  ret i64 %cfg149, !dbg !203

else144:                                          ; preds = %merge135
  br label %merge145, !dbg !203

merge145:                                         ; preds = %else144
  %cfg150 = load i64, ptr %cfg, align 8, !dbg !204, !tbaa !8
  %s.ptr151 = inttoptr i64 %cfg150 to ptr, !dbg !204
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 2, !dbg !204
  %capabilities = load i64, ptr %field152, align 8, !dbg !204
  %s.ptr153 = inttoptr i64 %capabilities to ptr, !dbg !204
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 9, !dbg !204
  store i64 -1, ptr %field154, align 8, !dbg !204
  %cfg155 = load i64, ptr %cfg, align 8, !dbg !205, !tbaa !8
  ret i64 %cfg155, !dbg !205
}

define i64 @runtime_validate_profile(i64 %0) !dbg !206 {
entry:
  %config = alloca i64, align 8, !dbg !205
  store i64 %0, ptr %config, align 8, !dbg !205
  %config1 = load i64, ptr %config, align 8, !dbg !205, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !205
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !205
  %capabilities = load i64, ptr %field, align 8, !dbg !205
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !205
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 9, !dbg !205
  %max_memory = load i64, ptr %field3, align 8, !dbg !205
  %lt = icmp slt i64 %max_memory, 0, !dbg !205
  %lt.i64 = zext i1 %lt to i64, !dbg !205
  %cond = trunc i64 %lt.i64 to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !211

else:                                             ; preds = %entry
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  %config4 = load i64, ptr %config, align 8, !dbg !211, !tbaa !8
  %s.ptr5 = inttoptr i64 %config4 to ptr, !dbg !211
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !211
  %capabilities7 = load i64, ptr %field6, align 8, !dbg !211
  %s.ptr8 = inttoptr i64 %capabilities7 to ptr, !dbg !211
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !211
  %has_threads = load i64, ptr %field9, align 8, !dbg !211
  %cond10 = trunc i64 %has_threads to i1, !dbg !211
  br i1 %cond10, label %then11, label %else12, !dbg !211

then11:                                           ; preds = %merge
  %config14 = load i64, ptr %config, align 8, !dbg !212, !tbaa !8
  %s.ptr15 = inttoptr i64 %config14 to ptr, !dbg !212
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !212
  %profile = load i64, ptr %field16, align 8, !dbg !212
  %call = call i64 @runtime_profile_name(i64 %profile), !dbg !212
  %pn = alloca i64, align 8, !dbg !212
  store i64 %call, ptr %pn, align 8, !dbg !212
    #dbg_declare(ptr %pn, !208, !DIExpression(), !213)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !212
  %cond17 = trunc i64 %streq to i1, !dbg !212
  br i1 %cond17, label %then18, label %else19, !dbg !212

else12:                                           ; preds = %merge
  br label %merge13, !dbg !214

merge13:                                          ; preds = %else12, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !214
  %config21 = load i64, ptr %config, align 8, !dbg !215, !tbaa !8
  %s.ptr22 = inttoptr i64 %config21 to ptr, !dbg !215
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !215
  %profile24 = load i64, ptr %field23, align 8, !dbg !215
  %call25 = call i64 @runtime_profile_name(i64 %profile24), !dbg !215
  %pn2 = alloca i64, align 8, !dbg !215
  store i64 %call25, ptr %pn2, align 8, !dbg !215
    #dbg_declare(ptr %pn2, !209, !DIExpression(), !216)
  %streq26 = call i64 @str_eq(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !215
  %cond27 = trunc i64 %streq26 to i1, !dbg !215
  br i1 %cond27, label %then28, label %else29, !dbg !215

then18:                                           ; preds = %then11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !214

else19:                                           ; preds = %then11
  br label %merge20, !dbg !214

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !214

then28:                                           ; preds = %merge13
  %config31 = load i64, ptr %config, align 8, !dbg !215, !tbaa !8
  %s.ptr32 = inttoptr i64 %config31 to ptr, !dbg !215
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !215
  %alloc_layer_zero = load i64, ptr %field33, align 8, !dbg !215
  %eq = icmp eq i64 %alloc_layer_zero, 2, !dbg !215
  %eq.i64 = zext i1 %eq to i64, !dbg !215
  %not.cmp = icmp eq i64 %eq.i64, 0, !dbg !215
  %not = zext i1 %not.cmp to i64, !dbg !215
  %cond34 = trunc i64 %not to i1, !dbg !215
  br i1 %cond34, label %then35, label %else36, !dbg !215

else29:                                           ; preds = %merge13
  br label %merge30, !dbg !217

merge30:                                          ; preds = %else29, %merge37
  %ifval38 = phi i64 [ 0, %merge37 ], [ 0, %else29 ], !dbg !217
  %config39 = load i64, ptr %config, align 8, !dbg !218, !tbaa !8
  %s.ptr40 = inttoptr i64 %config39 to ptr, !dbg !218
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !218
  %platform = load i64, ptr %field41, align 8, !dbg !218
  %call42 = call i64 @runtime_platform_name(i64 %platform), !dbg !218
  %plat = alloca i64, align 8, !dbg !218
  store i64 %call42, ptr %plat, align 8, !dbg !218
    #dbg_declare(ptr %plat, !210, !DIExpression(), !219)
  %streq43 = call i64 @str_eq(i64 %call42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !218
  %cond44 = trunc i64 %streq43 to i1, !dbg !218
  br i1 %cond44, label %then45, label %else46, !dbg !218

then35:                                           ; preds = %then28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !217

else36:                                           ; preds = %then28
  br label %merge37, !dbg !217

merge37:                                          ; preds = %else36
  br label %merge30, !dbg !217

then45:                                           ; preds = %merge30
  %config48 = load i64, ptr %config, align 8, !dbg !218, !tbaa !8
  %s.ptr49 = inttoptr i64 %config48 to ptr, !dbg !218
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !218
  %capabilities51 = load i64, ptr %field50, align 8, !dbg !218
  %s.ptr52 = inttoptr i64 %capabilities51 to ptr, !dbg !218
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 6, !dbg !218
  %has_floating_point = load i64, ptr %field53, align 8, !dbg !218
  %cond54 = trunc i64 %has_floating_point to i1, !dbg !218
  br i1 %cond54, label %then55, label %else56, !dbg !218

else46:                                           ; preds = %merge30
  br label %merge47, !dbg !220

merge47:                                          ; preds = %else46, %merge57
  %ifval58 = phi i64 [ 0, %merge57 ], [ 0, %else46 ], !dbg !220
  %config59 = load i64, ptr %config, align 8, !dbg !220, !tbaa !8
  %s.ptr60 = inttoptr i64 %config59 to ptr, !dbg !220
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !220
  %capabilities62 = load i64, ptr %field61, align 8, !dbg !220
  %s.ptr63 = inttoptr i64 %capabilities62 to ptr, !dbg !220
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 4, !dbg !220
  %has_heap = load i64, ptr %field64, align 8, !dbg !220
  %not.cmp65 = icmp eq i64 %has_heap, 0, !dbg !220
  %not66 = zext i1 %not.cmp65 to i64, !dbg !220
  %cond67 = trunc i64 %not66 to i1, !dbg !220
  br i1 %cond67, label %then68, label %else69, !dbg !220

then55:                                           ; preds = %then45
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !220

else56:                                           ; preds = %then45
  br label %merge57, !dbg !220

merge57:                                          ; preds = %else56
  br label %merge47, !dbg !220

then68:                                           ; preds = %merge47
  %config71 = load i64, ptr %config, align 8, !dbg !220, !tbaa !8
  %s.ptr72 = inttoptr i64 %config71 to ptr, !dbg !220
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 5, !dbg !220
  %alloc_layer_zero74 = load i64, ptr %field73, align 8, !dbg !220
  %eq75 = icmp eq i64 %alloc_layer_zero74, 0, !dbg !220
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !220
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !220
  br i1 %cond77, label %then78, label %else79, !dbg !220

else69:                                           ; preds = %merge47
  br label %merge70, !dbg !221

merge70:                                          ; preds = %else69, %merge80
  %ifval81 = phi i64 [ 0, %merge80 ], [ 0, %else69 ], !dbg !221
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !222

then78:                                           ; preds = %then68
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !221

else79:                                           ; preds = %then68
  br label %merge80, !dbg !221

merge80:                                          ; preds = %else79
  br label %merge70, !dbg !221
}

define i64 @runtime_profile_name(i64 %0) !dbg !223 {
entry:
  %profile = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %profile, align 8, !dbg !224
  %profile1 = load i64, ptr %profile, align 8, !dbg !224, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !224
  store i64 0, ptr %match.res, align 8, !dbg !224
  %tag = and i64 %profile1, 255, !dbg !224
  %match.cmp = icmp eq i64 %tag, 0, !dbg !224
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !224

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !228
  ret i64 %match.val, !dbg !228

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !229

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !229
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !229

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), !dbg !230

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !230
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !230

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !231

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !231
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !231

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !228
}

define i64 @runtime_platform_name(i64 %0) !dbg !232 {
entry:
  %kind = alloca i64, align 8, !dbg !228
  store i64 %0, ptr %kind, align 8, !dbg !228
  %kind1 = load i64, ptr %kind, align 8, !dbg !228, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !228
  store i64 0, ptr %match.res, align 8, !dbg !228
  %tag = and i64 %kind1, 255, !dbg !228
  %match.cmp = icmp eq i64 %tag, 0, !dbg !228
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !228

match.end:                                        ; preds = %match.next25
  %match.val = load i64, ptr %match.res, align 8, !dbg !233
  ret i64 %match.val, !dbg !233

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !234

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !234
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !234

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !235

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !235
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !235

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !236

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !236
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !236

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !237

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !237
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !237

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !238

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !238
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !238

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !239

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !239
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !239

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !240

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !240
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !240

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !241

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !241
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !241

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !242

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !242
  br i1 %match.cmp27, label %match.arm26, label %match.end, !dbg !242

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !233
}

define i64 @runtime_validate_profile_ref(i64 %0) !dbg !243 {
entry:
  %config = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %config, align 8, !dbg !222
  %config1 = load i64, ptr %config, align 8, !dbg !222, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !222
  %capabilities = load i64, ptr %field, align 8, !dbg !222
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !222
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 9, !dbg !222
  %max_memory = load i64, ptr %field3, align 8, !dbg !222
  %lt = icmp slt i64 %max_memory, 0, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond, label %then, label %else, !dbg !222

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !248

else:                                             ; preds = %entry
  br label %merge, !dbg !248

merge:                                            ; preds = %else
  %config4 = load i64, ptr %config, align 8, !dbg !248, !tbaa !8
  %s.ptr5 = inttoptr i64 %config4 to ptr, !dbg !248
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !248
  %capabilities7 = load i64, ptr %field6, align 8, !dbg !248
  %s.ptr8 = inttoptr i64 %capabilities7 to ptr, !dbg !248
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !248
  %has_threads = load i64, ptr %field9, align 8, !dbg !248
  %cond10 = trunc i64 %has_threads to i1, !dbg !248
  br i1 %cond10, label %then11, label %else12, !dbg !248

then11:                                           ; preds = %merge
  %config14 = load i64, ptr %config, align 8, !dbg !249, !tbaa !8
  %s.ptr15 = inttoptr i64 %config14 to ptr, !dbg !249
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !249
  %profile = load i64, ptr %field16, align 8, !dbg !249
  %call = call i64 @runtime_profile_name(i64 %profile), !dbg !249
  %pn = alloca i64, align 8, !dbg !249
  store i64 %call, ptr %pn, align 8, !dbg !249
    #dbg_declare(ptr %pn, !245, !DIExpression(), !250)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !249
  %cond17 = trunc i64 %streq to i1, !dbg !249
  br i1 %cond17, label %then18, label %else19, !dbg !249

else12:                                           ; preds = %merge
  br label %merge13, !dbg !251

merge13:                                          ; preds = %else12, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !251
  %config21 = load i64, ptr %config, align 8, !dbg !252, !tbaa !8
  %s.ptr22 = inttoptr i64 %config21 to ptr, !dbg !252
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !252
  %profile24 = load i64, ptr %field23, align 8, !dbg !252
  %call25 = call i64 @runtime_profile_name(i64 %profile24), !dbg !252
  %pn2 = alloca i64, align 8, !dbg !252
  store i64 %call25, ptr %pn2, align 8, !dbg !252
    #dbg_declare(ptr %pn2, !246, !DIExpression(), !253)
  %streq26 = call i64 @str_eq(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !252
  %cond27 = trunc i64 %streq26 to i1, !dbg !252
  br i1 %cond27, label %then28, label %else29, !dbg !252

then18:                                           ; preds = %then11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !251

else19:                                           ; preds = %then11
  br label %merge20, !dbg !251

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !251

then28:                                           ; preds = %merge13
  %config31 = load i64, ptr %config, align 8, !dbg !252, !tbaa !8
  %s.ptr32 = inttoptr i64 %config31 to ptr, !dbg !252
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !252
  %alloc_layer_zero = load i64, ptr %field33, align 8, !dbg !252
  %eq = icmp eq i64 %alloc_layer_zero, 2, !dbg !252
  %eq.i64 = zext i1 %eq to i64, !dbg !252
  %not.cmp = icmp eq i64 %eq.i64, 0, !dbg !252
  %not = zext i1 %not.cmp to i64, !dbg !252
  %cond34 = trunc i64 %not to i1, !dbg !252
  br i1 %cond34, label %then35, label %else36, !dbg !252

else29:                                           ; preds = %merge13
  br label %merge30, !dbg !254

merge30:                                          ; preds = %else29, %merge37
  %ifval38 = phi i64 [ 0, %merge37 ], [ 0, %else29 ], !dbg !254
  %config39 = load i64, ptr %config, align 8, !dbg !255, !tbaa !8
  %s.ptr40 = inttoptr i64 %config39 to ptr, !dbg !255
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !255
  %platform = load i64, ptr %field41, align 8, !dbg !255
  %call42 = call i64 @runtime_platform_name(i64 %platform), !dbg !255
  %plat = alloca i64, align 8, !dbg !255
  store i64 %call42, ptr %plat, align 8, !dbg !255
    #dbg_declare(ptr %plat, !247, !DIExpression(), !256)
  %streq43 = call i64 @str_eq(i64 %call42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !255
  %cond44 = trunc i64 %streq43 to i1, !dbg !255
  br i1 %cond44, label %then45, label %else46, !dbg !255

then35:                                           ; preds = %then28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !254

else36:                                           ; preds = %then28
  br label %merge37, !dbg !254

merge37:                                          ; preds = %else36
  br label %merge30, !dbg !254

then45:                                           ; preds = %merge30
  %config48 = load i64, ptr %config, align 8, !dbg !255, !tbaa !8
  %s.ptr49 = inttoptr i64 %config48 to ptr, !dbg !255
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !255
  %capabilities51 = load i64, ptr %field50, align 8, !dbg !255
  %s.ptr52 = inttoptr i64 %capabilities51 to ptr, !dbg !255
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 6, !dbg !255
  %has_floating_point = load i64, ptr %field53, align 8, !dbg !255
  %cond54 = trunc i64 %has_floating_point to i1, !dbg !255
  br i1 %cond54, label %then55, label %else56, !dbg !255

else46:                                           ; preds = %merge30
  br label %merge47, !dbg !257

merge47:                                          ; preds = %else46, %merge57
  %ifval58 = phi i64 [ 0, %merge57 ], [ 0, %else46 ], !dbg !257
  %config59 = load i64, ptr %config, align 8, !dbg !257, !tbaa !8
  %s.ptr60 = inttoptr i64 %config59 to ptr, !dbg !257
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !257
  %capabilities62 = load i64, ptr %field61, align 8, !dbg !257
  %s.ptr63 = inttoptr i64 %capabilities62 to ptr, !dbg !257
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 4, !dbg !257
  %has_heap = load i64, ptr %field64, align 8, !dbg !257
  %not.cmp65 = icmp eq i64 %has_heap, 0, !dbg !257
  %not66 = zext i1 %not.cmp65 to i64, !dbg !257
  %cond67 = trunc i64 %not66 to i1, !dbg !257
  br i1 %cond67, label %then68, label %else69, !dbg !257

then55:                                           ; preds = %then45
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !257

else56:                                           ; preds = %then45
  br label %merge57, !dbg !257

merge57:                                          ; preds = %else56
  br label %merge47, !dbg !257

then68:                                           ; preds = %merge47
  %config71 = load i64, ptr %config, align 8, !dbg !257, !tbaa !8
  %s.ptr72 = inttoptr i64 %config71 to ptr, !dbg !257
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 5, !dbg !257
  %alloc_layer_zero74 = load i64, ptr %field73, align 8, !dbg !257
  %eq75 = icmp eq i64 %alloc_layer_zero74, 0, !dbg !257
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !257
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !257
  br i1 %cond77, label %then78, label %else79, !dbg !257

else69:                                           ; preds = %merge47
  br label %merge70, !dbg !258

merge70:                                          ; preds = %else69, %merge80
  %ifval81 = phi i64 [ 0, %merge80 ], [ 0, %else69 ], !dbg !258
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !259

then78:                                           ; preds = %then68
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !258

else79:                                           ; preds = %then68
  br label %merge80, !dbg !258

merge80:                                          ; preds = %else79
  br label %merge70, !dbg !258
}

define internal i64 @is_known_profile_target(i64 %0) !dbg !260 {
entry:
  %target_name = alloca i64, align 8, !dbg !259
  store i64 %0, ptr %target_name, align 8, !dbg !259
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !259, !tbaa !8
  %streq = call i64 @str_eq(i64 %target_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !259
  %cond = trunc i64 %streq to i1, !dbg !259
  br i1 %cond, label %then, label %else, !dbg !259

then:                                             ; preds = %entry
  ret i64 1, !dbg !261

else:                                             ; preds = %entry
  br label %merge, !dbg !261

merge:                                            ; preds = %else
  %target_name2 = load i64, ptr %target_name, align 8, !dbg !261, !tbaa !8
  %streq3 = call i64 @str_eq(i64 %target_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !261
  %cond4 = trunc i64 %streq3 to i1, !dbg !261
  br i1 %cond4, label %then5, label %else6, !dbg !261

then5:                                            ; preds = %merge
  ret i64 1, !dbg !262

else6:                                            ; preds = %merge
  br label %merge7, !dbg !262

merge7:                                           ; preds = %else6
  %target_name8 = load i64, ptr %target_name, align 8, !dbg !262, !tbaa !8
  %streq9 = call i64 @str_eq(i64 %target_name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !262
  %cond10 = trunc i64 %streq9 to i1, !dbg !262
  br i1 %cond10, label %then11, label %else12, !dbg !262

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !263

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !263

merge13:                                          ; preds = %else12
  %target_name14 = load i64, ptr %target_name, align 8, !dbg !263, !tbaa !8
  %streq15 = call i64 @str_eq(i64 %target_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !263
  %cond16 = trunc i64 %streq15 to i1, !dbg !263
  br i1 %cond16, label %then17, label %else18, !dbg !263

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !264

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !264

merge19:                                          ; preds = %else18
  %target_name20 = load i64, ptr %target_name, align 8, !dbg !264, !tbaa !8
  %streq21 = call i64 @str_eq(i64 %target_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !264
  %cond22 = trunc i64 %streq21 to i1, !dbg !264
  br i1 %cond22, label %then23, label %else24, !dbg !264

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !265

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !265

merge25:                                          ; preds = %else24
  %target_name26 = load i64, ptr %target_name, align 8, !dbg !265, !tbaa !8
  %streq27 = call i64 @str_eq(i64 %target_name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !265
  %cond28 = trunc i64 %streq27 to i1, !dbg !265
  br i1 %cond28, label %then29, label %else30, !dbg !265

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !266

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !266

merge31:                                          ; preds = %else30
  %target_name32 = load i64, ptr %target_name, align 8, !dbg !266, !tbaa !8
  %streq33 = call i64 @str_eq(i64 %target_name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !266
  %cond34 = trunc i64 %streq33 to i1, !dbg !266
  br i1 %cond34, label %then35, label %else36, !dbg !266

then35:                                           ; preds = %merge31
  ret i64 1, !dbg !267

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !267

merge37:                                          ; preds = %else36
  %target_name38 = load i64, ptr %target_name, align 8, !dbg !267, !tbaa !8
  %streq39 = call i64 @str_eq(i64 %target_name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !267
  %cond40 = trunc i64 %streq39 to i1, !dbg !267
  br i1 %cond40, label %then41, label %else42, !dbg !267

then41:                                           ; preds = %merge37
  ret i64 1, !dbg !268

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !268

merge43:                                          ; preds = %else42
  %target_name44 = load i64, ptr %target_name, align 8, !dbg !268, !tbaa !8
  %streq45 = call i64 @str_eq(i64 %target_name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !268
  %cond46 = trunc i64 %streq45 to i1, !dbg !268
  br i1 %cond46, label %then47, label %else48, !dbg !268

then47:                                           ; preds = %merge43
  ret i64 1, !dbg !269

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !269

merge49:                                          ; preds = %else48
  %target_name50 = load i64, ptr %target_name, align 8, !dbg !269, !tbaa !8
  %streq51 = call i64 @str_eq(i64 %target_name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !269
  %cond52 = trunc i64 %streq51 to i1, !dbg !269
  br i1 %cond52, label %then53, label %else54, !dbg !269

then53:                                           ; preds = %merge49
  ret i64 1, !dbg !270

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !270

merge55:                                          ; preds = %else54
  %target_name56 = load i64, ptr %target_name, align 8, !dbg !270, !tbaa !8
  %streq57 = call i64 @str_eq(i64 %target_name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !270
  %cond58 = trunc i64 %streq57 to i1, !dbg !270
  br i1 %cond58, label %then59, label %else60, !dbg !270

then59:                                           ; preds = %merge55
  ret i64 1, !dbg !271

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !271

merge61:                                          ; preds = %else60
  %target_name62 = load i64, ptr %target_name, align 8, !dbg !271, !tbaa !8
  %streq63 = call i64 @str_eq(i64 %target_name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !271
  %cond64 = trunc i64 %streq63 to i1, !dbg !271
  br i1 %cond64, label %then65, label %else66, !dbg !271

then65:                                           ; preds = %merge61
  ret i64 1, !dbg !272

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !272

merge67:                                          ; preds = %else66
  %target_name68 = load i64, ptr %target_name, align 8, !dbg !272, !tbaa !8
  %streq69 = call i64 @str_eq(i64 %target_name68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !272
  %cond70 = trunc i64 %streq69 to i1, !dbg !272
  br i1 %cond70, label %then71, label %else72, !dbg !272

then71:                                           ; preds = %merge67
  ret i64 1, !dbg !273

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !273

merge73:                                          ; preds = %else72
  ret i64 0, !dbg !274
}

define i64 @runtime_validate_for_target(i64 %0) !dbg !275 {
entry:
  %target_name = alloca i64, align 8, !dbg !274
  store i64 %0, ptr %target_name, align 8, !dbg !274
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !274, !tbaa !8
  %call = call i64 @is_known_profile_target(i64 %target_name1), !dbg !274
  %not.cmp = icmp eq i64 %call, 0, !dbg !274
  %not = zext i1 %not.cmp to i64, !dbg !274
  %cond = trunc i64 %not to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !278

else:                                             ; preds = %entry
  br label %merge, !dbg !278

merge:                                            ; preds = %else
  %target_name2 = load i64, ptr %target_name, align 8, !dbg !279, !tbaa !8
  %call3 = call i64 @runtime_profile_for_target(i64 %target_name2), !dbg !279
  %cfg = alloca i64, align 8, !dbg !279
  store i64 %call3, ptr %cfg, align 8, !dbg !279
    #dbg_declare(ptr %cfg, !277, !DIExpression(), !280)
  %call4 = call i64 @runtime_validate_profile_ref(i64 %call3), !dbg !281
  ret i64 %call4, !dbg !281
}

define i64 @runtime_validate_for_target_with_threads(i64 %0, i64 %1) !dbg !282 {
entry:
  %target_name = alloca i64, align 8, !dbg !281
  store i64 %0, ptr %target_name, align 8, !dbg !281
  %enabled = alloca i64, align 8, !dbg !281
  store i64 %1, ptr %enabled, align 8, !dbg !281
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !281, !tbaa !8
  %call = call i64 @is_known_profile_target(i64 %target_name1), !dbg !281
  %not.cmp = icmp eq i64 %call, 0, !dbg !281
  %not = zext i1 %not.cmp to i64, !dbg !281
  %cond = trunc i64 %not to i1, !dbg !281
  br i1 %cond, label %then, label %else, !dbg !281

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %target_name2 = load i64, ptr %target_name, align 8, !dbg !286, !tbaa !8
  %call3 = call i64 @runtime_profile_for_target(i64 %target_name2), !dbg !286
  %cfg = alloca i64, align 8, !dbg !286
  store i64 %call3, ptr %cfg, align 8, !dbg !286
    #dbg_declare(ptr %cfg, !284, !DIExpression(), !287)
  %enabled4 = load i64, ptr %enabled, align 8, !dbg !286, !tbaa !8
  %cond5 = trunc i64 %enabled4 to i1, !dbg !286
  br i1 %cond5, label %then6, label %else7, !dbg !286

then6:                                            ; preds = %merge
  %s.ptr = inttoptr i64 %call3 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !286
  %profile = load i64, ptr %field, align 8, !dbg !286
  %call9 = call i64 @runtime_profile_name(i64 %profile), !dbg !286
  %streq = call i64 @str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !286
  %cond10 = trunc i64 %streq to i1, !dbg !286
  br i1 %cond10, label %then11, label %else12, !dbg !286

else7:                                            ; preds = %merge
  br label %merge8, !dbg !288

merge8:                                           ; preds = %else7, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else7 ], !dbg !288
  %call14 = call i64 @runtime_validate_profile_ref(i64 %call3), !dbg !289
  ret i64 %call14, !dbg !289

then11:                                           ; preds = %then6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !288

else12:                                           ; preds = %then6
  br label %merge13, !dbg !288

merge13:                                          ; preds = %else12
  br label %merge8, !dbg !288
}

define i64 @runtime_validate_for_target_with_alloc(i64 %0, i64 %1) !dbg !290 {
entry:
  %target_name = alloca i64, align 8, !dbg !289
  store i64 %0, ptr %target_name, align 8, !dbg !289
  %value = alloca i64, align 8, !dbg !289
  store i64 %1, ptr %value, align 8, !dbg !289
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !289, !tbaa !8
  %call = call i64 @is_known_profile_target(i64 %target_name1), !dbg !289
  %not.cmp = icmp eq i64 %call, 0, !dbg !289
  %not = zext i1 %not.cmp to i64, !dbg !289
  %cond = trunc i64 %not to i1, !dbg !289
  br i1 %cond, label %then, label %else, !dbg !289

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !293

else:                                             ; preds = %entry
  br label %merge, !dbg !293

merge:                                            ; preds = %else
  %target_name2 = load i64, ptr %target_name, align 8, !dbg !294, !tbaa !8
  %call3 = call i64 @runtime_profile_for_target(i64 %target_name2), !dbg !294
  %cfg = alloca i64, align 8, !dbg !294
  store i64 %call3, ptr %cfg, align 8, !dbg !294
    #dbg_declare(ptr %cfg, !292, !DIExpression(), !295)
  %s.ptr = inttoptr i64 %call3 to ptr, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !294
  %profile = load i64, ptr %field, align 8, !dbg !294
  %call4 = call i64 @runtime_profile_name(i64 %profile), !dbg !294
  %streq = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !294
  %cond5 = trunc i64 %streq to i1, !dbg !294
  br i1 %cond5, label %then6, label %else7, !dbg !294

then6:                                            ; preds = %merge
  %value9 = load i64, ptr %value, align 8, !dbg !294, !tbaa !8
  %eq = icmp eq i64 %value9, 2, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %not.cmp10 = icmp eq i64 %eq.i64, 0, !dbg !294
  %not11 = zext i1 %not.cmp10 to i64, !dbg !294
  %cond12 = trunc i64 %not11 to i1, !dbg !294
  br i1 %cond12, label %then13, label %else14, !dbg !294

else7:                                            ; preds = %merge
  br label %merge8, !dbg !296

merge8:                                           ; preds = %else7, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else7 ], !dbg !296
  %s.ptr16 = inttoptr i64 %call3 to ptr, !dbg !296
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !296
  %capabilities = load i64, ptr %field17, align 8, !dbg !296
  %s.ptr18 = inttoptr i64 %capabilities to ptr, !dbg !296
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !296
  %has_heap = load i64, ptr %field19, align 8, !dbg !296
  %not.cmp20 = icmp eq i64 %has_heap, 0, !dbg !296
  %not21 = zext i1 %not.cmp20 to i64, !dbg !296
  %cond22 = trunc i64 %not21 to i1, !dbg !296
  br i1 %cond22, label %then23, label %else24, !dbg !296

then13:                                           ; preds = %then6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !296

else14:                                           ; preds = %then6
  br label %merge15, !dbg !296

merge15:                                          ; preds = %else14
  br label %merge8, !dbg !296

then23:                                           ; preds = %merge8
  %value26 = load i64, ptr %value, align 8, !dbg !296, !tbaa !8
  %eq27 = icmp eq i64 %value26, 0, !dbg !296
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !296
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !296
  br i1 %cond29, label %then30, label %else31, !dbg !296

else24:                                           ; preds = %merge8
  br label %merge25, !dbg !297

merge25:                                          ; preds = %else24, %merge32
  %ifval33 = phi i64 [ 0, %merge32 ], [ 0, %else24 ], !dbg !297
  %call34 = call i64 @runtime_validate_profile_ref(i64 %call3), !dbg !298
  ret i64 %call34, !dbg !298

then30:                                           ; preds = %then23
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !297

else31:                                           ; preds = %then23
  br label %merge32, !dbg !297

merge32:                                          ; preds = %else31
  br label %merge25, !dbg !297
}

define i64 @runtime_validate_for_target_with_fp(i64 %0, i64 %1) !dbg !225 {
entry:
  %target_name = alloca i64, align 8, !dbg !298
  store i64 %0, ptr %target_name, align 8, !dbg !298
  %enabled = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %enabled, align 8, !dbg !298
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !298, !tbaa !8
  %call = call i64 @is_known_profile_target(i64 %target_name1), !dbg !298
  %not.cmp = icmp eq i64 %call, 0, !dbg !298
  %not = zext i1 %not.cmp to i64, !dbg !298
  %cond = trunc i64 %not to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !299

else:                                             ; preds = %entry
  br label %merge, !dbg !299

merge:                                            ; preds = %else
  %target_name2 = load i64, ptr %target_name, align 8, !dbg !300, !tbaa !8
  %call3 = call i64 @runtime_profile_for_target(i64 %target_name2), !dbg !300
  %cfg = alloca i64, align 8, !dbg !300
  store i64 %call3, ptr %cfg, align 8, !dbg !300
    #dbg_declare(ptr %cfg, !227, !DIExpression(), !301)
  %enabled4 = load i64, ptr %enabled, align 8, !dbg !300, !tbaa !8
  %cond5 = trunc i64 %enabled4 to i1, !dbg !300
  br i1 %cond5, label %then6, label %else7, !dbg !300

then6:                                            ; preds = %merge
  %s.ptr = inttoptr i64 %call3 to ptr, !dbg !300
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !300
  %platform = load i64, ptr %field, align 8, !dbg !300
  %call9 = call i64 @runtime_platform_name(i64 %platform), !dbg !300
  %streq = call i64 @str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !300
  %cond10 = trunc i64 %streq to i1, !dbg !300
  br i1 %cond10, label %then11, label %else12, !dbg !300

else7:                                            ; preds = %merge
  br label %merge8, !dbg !302

merge8:                                           ; preds = %else7, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else7 ], !dbg !302
  %call14 = call i64 @runtime_validate_profile_ref(i64 %call3), !dbg !224
  ret i64 %call14, !dbg !224

then11:                                           ; preds = %then6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !302

else12:                                           ; preds = %then6
  br label %merge13, !dbg !302

merge13:                                          ; preds = %else12
  br label %merge8, !dbg !302
}

define i64 @runtime_io_backend_name(i64 %0) !dbg !303 {
entry:
  %backend = alloca i64, align 8, !dbg !233
  store i64 %0, ptr %backend, align 8, !dbg !233
  %backend1 = load i64, ptr %backend, align 8, !dbg !233, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !233
  store i64 0, ptr %match.res, align 8, !dbg !233
  %tag = and i64 %backend1, 255, !dbg !233
  %match.cmp = icmp eq i64 %tag, 0, !dbg !233
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !233

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !304
  ret i64 %match.val, !dbg !304

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !305

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !305
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !305

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !306

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !306
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !306

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !307

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !307
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !307

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !308

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !308
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !308

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !304
}

define i64 @runtime_panic_mode_name(i64 %0) !dbg !309 {
entry:
  %strategy = alloca i64, align 8, !dbg !304
  store i64 %0, ptr %strategy, align 8, !dbg !304
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !304, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !304
  store i64 0, ptr %match.res, align 8, !dbg !304
  %tag = and i64 %strategy1, 255, !dbg !304
  %match.cmp = icmp eq i64 %tag, 0, !dbg !304
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !304

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !310
  ret i64 %match.val, !dbg !310

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !311

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !311
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !311

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !312

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !312
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !312

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), !dbg !313

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !313
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !313

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), !dbg !314

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !314
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !314

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), !dbg !310
}

define i64 @runtime_supports_async(i64 %0) !dbg !315 {
entry:
  %config = alloca i64, align 8, !dbg !310
  store i64 %0, ptr %config, align 8, !dbg !310
  %config1 = load i64, ptr %config, align 8, !dbg !310, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !310
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !310
  %executor_kind = load i64, ptr %field, align 8, !dbg !310
  %ge = icmp sge i64 %executor_kind, 0, !dbg !310
  %ge.i64 = zext i1 %ge to i64, !dbg !310
  %cond = trunc i64 %ge.i64 to i1, !dbg !310
  br i1 %cond, label %then, label %else, !dbg !310

then:                                             ; preds = %entry
  %config2 = load i64, ptr %config, align 8, !dbg !310, !tbaa !8
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !310
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !310
  %executor_kind5 = load i64, ptr %field4, align 8, !dbg !310
  %le = icmp sle i64 %executor_kind5, 4, !dbg !310
  %le.i64 = zext i1 %le to i64, !dbg !310
  %cond6 = trunc i64 %le.i64 to i1, !dbg !310
  br i1 %cond6, label %then7, label %else8, !dbg !310

else:                                             ; preds = %entry
  br label %merge, !dbg !316

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !316
  ret i64 0, !dbg !317

then7:                                            ; preds = %then
  ret i64 1, !dbg !316

else8:                                            ; preds = %then
  br label %merge9, !dbg !316

merge9:                                           ; preds = %else8
  br label %merge, !dbg !316
}

define i64 @runtime_supports_async_ref(i64 %0) !dbg !318 {
entry:
  %config = alloca i64, align 8, !dbg !317
  store i64 %0, ptr %config, align 8, !dbg !317
  %config1 = load i64, ptr %config, align 8, !dbg !317, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !317
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !317
  %executor_kind = load i64, ptr %field, align 8, !dbg !317
  %ge = icmp sge i64 %executor_kind, 0, !dbg !317
  %ge.i64 = zext i1 %ge to i64, !dbg !317
  %cond = trunc i64 %ge.i64 to i1, !dbg !317
  br i1 %cond, label %then, label %else, !dbg !317

then:                                             ; preds = %entry
  %config2 = load i64, ptr %config, align 8, !dbg !317, !tbaa !8
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !317
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !317
  %executor_kind5 = load i64, ptr %field4, align 8, !dbg !317
  %le = icmp sle i64 %executor_kind5, 4, !dbg !317
  %le.i64 = zext i1 %le to i64, !dbg !317
  %cond6 = trunc i64 %le.i64 to i1, !dbg !317
  br i1 %cond6, label %then7, label %else8, !dbg !317

else:                                             ; preds = %entry
  br label %merge, !dbg !319

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !319
  ret i64 0, !dbg !320

then7:                                            ; preds = %then
  ret i64 1, !dbg !319

else8:                                            ; preds = %then
  br label %merge9, !dbg !319

merge9:                                           ; preds = %else8
  br label %merge, !dbg !319
}

define i64 @runtime_memory_overhead(i64 %0) !dbg !321 {
entry:
  %config = alloca i64, align 8, !dbg !320
  store i64 %0, ptr %config, align 8, !dbg !320
  %config1 = load i64, ptr %config, align 8, !dbg !320, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !320
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !320
  %profile = load i64, ptr %field, align 8, !dbg !320
  %match.res = alloca i64, align 8, !dbg !320
  store i64 0, ptr %match.res, align 8, !dbg !320
  %tag = and i64 %profile, 255, !dbg !320
  %match.cmp = icmp eq i64 %tag, 0, !dbg !320
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !320

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !322
  ret i64 %match.val, !dbg !322

match.arm:                                        ; preds = %entry
  ret i64 4194304, !dbg !323

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !323
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !323

match.arm2:                                       ; preds = %match.next
  ret i64 262144, !dbg !324

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !324
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !324

match.arm5:                                       ; preds = %match.next4
  ret i64 131072, !dbg !325

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 1, !dbg !325
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !325

match.arm8:                                       ; preds = %match.next7
  %config10 = load i64, ptr %config, align 8, !dbg !325, !tbaa !8
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !325
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !325
  %capabilities = load i64, ptr %field12, align 8, !dbg !325
  %s.ptr13 = inttoptr i64 %capabilities to ptr, !dbg !325
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 8, !dbg !325
  %word_size = load i64, ptr %field14, align 8, !dbg !325
  %le = icmp sle i64 %word_size, 16, !dbg !325
  %le.i64 = zext i1 %le to i64, !dbg !325
  %cond = trunc i64 %le.i64 to i1, !dbg !325
  br i1 %cond, label %then, label %else, !dbg !325

then:                                             ; preds = %match.arm8
  ret i64 512, !dbg !326

else:                                             ; preds = %match.arm8
  br label %merge, !dbg !326

merge:                                            ; preds = %else
  ret i64 8192, !dbg !322
}

define i64 @runtime_memory_overhead_ref(i64 %0) !dbg !327 {
entry:
  %config = alloca i64, align 8, !dbg !322
  store i64 %0, ptr %config, align 8, !dbg !322
  %config1 = load i64, ptr %config, align 8, !dbg !322, !tbaa !8
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !322
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !322
  %profile = load i64, ptr %field, align 8, !dbg !322
  %match.res = alloca i64, align 8, !dbg !322
  store i64 0, ptr %match.res, align 8, !dbg !322
  %tag = and i64 %profile, 255, !dbg !322
  %match.cmp = icmp eq i64 %tag, 0, !dbg !322
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !322

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !328
  ret i64 %match.val, !dbg !328

match.arm:                                        ; preds = %entry
  ret i64 4194304, !dbg !329

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !329
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !329

match.arm2:                                       ; preds = %match.next
  ret i64 262144, !dbg !330

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !330
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !330

match.arm5:                                       ; preds = %match.next4
  ret i64 131072, !dbg !331

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 1, !dbg !331
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !331

match.arm8:                                       ; preds = %match.next7
  %config10 = load i64, ptr %config, align 8, !dbg !331, !tbaa !8
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !331
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !331
  %capabilities = load i64, ptr %field12, align 8, !dbg !331
  %s.ptr13 = inttoptr i64 %capabilities to ptr, !dbg !331
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 8, !dbg !331
  %word_size = load i64, ptr %field14, align 8, !dbg !331
  %le = icmp sle i64 %word_size, 16, !dbg !331
  %le.i64 = zext i1 %le to i64, !dbg !331
  %cond = trunc i64 %le.i64 to i1, !dbg !331
  br i1 %cond, label %then, label %else, !dbg !331

then:                                             ; preds = %match.arm8
  ret i64 512, !dbg !332

else:                                             ; preds = %match.arm8
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  ret i64 8192, !dbg !328
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/platform/profile.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_platform_capabilities", linkageName: "new_platform_capabilities", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 66, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "apply_os_caps", linkageName: "apply_os_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 81, column: 18, scope: !6)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 82, column: 22, scope: !6)
!13 = !DILocation(line: 83, column: 25, scope: !6)
!14 = !DILocation(line: 84, column: 25, scope: !6)
!15 = !DILocation(line: 85, column: 19, scope: !6)
!16 = !DILocation(line: 86, column: 20, scope: !6)
!17 = !DILocation(line: 87, column: 29, scope: !6)
!18 = !DILocation(line: 88, column: 22, scope: !6)
!19 = !DILocation(line: 89, column: 20, scope: !6)
!20 = !DILocation(line: 90, column: 21, scope: !6)
!21 = distinct !DISubprogram(name: "apply_bare_caps", linkageName: "apply_bare_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 93, column: 19, scope: !21)
!23 = !DILocation(line: 94, column: 20, scope: !21)
!24 = !DILocation(line: 95, column: 29, scope: !21)
!25 = !DILocation(line: 96, column: 22, scope: !21)
!26 = !DILocation(line: 97, column: 20, scope: !21)
!27 = !DILocation(line: 98, column: 21, scope: !21)
!28 = !DILocation(line: 99, column: 21, scope: !21)
!29 = distinct !DISubprogram(name: "apply_wasm_caps", linkageName: "apply_wasm_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 102, column: 19, scope: !29)
!31 = !DILocation(line: 103, column: 20, scope: !29)
!32 = !DILocation(line: 104, column: 29, scope: !29)
!33 = !DILocation(line: 105, column: 20, scope: !29)
!34 = !DILocation(line: 106, column: 21, scope: !29)
!35 = !DILocation(line: 107, column: 21, scope: !29)
!36 = distinct !DISubprogram(name: "apply_rtos_caps", linkageName: "apply_rtos_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 110, column: 22, scope: !36)
!38 = !DILocation(line: 111, column: 19, scope: !36)
!39 = !DILocation(line: 112, column: 20, scope: !36)
!40 = !DILocation(line: 113, column: 29, scope: !36)
!41 = !DILocation(line: 114, column: 22, scope: !36)
!42 = !DILocation(line: 115, column: 20, scope: !36)
!43 = !DILocation(line: 116, column: 21, scope: !36)
!44 = !DILocation(line: 117, column: 21, scope: !36)
!45 = distinct !DISubprogram(name: "runtime_capabilities_for_platform", linkageName: "runtime_capabilities_for_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47}
!47 = !DILocalVariable(name: "caps", scope: !45, file: !1, line: 121, type: !48)
!48 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!49 = !DILocation(line: 121, column: 5, scope: !45)
!50 = !DILocation(line: 121, scope: !45)
!51 = !{!52, !52, i64 0}
!52 = !{!"vela_ptr", !10, i64 0}
!53 = !DILocation(line: 124, column: 9, scope: !45)
!54 = !DILocation(line: 128, column: 9, scope: !45)
!55 = !DILocation(line: 132, column: 9, scope: !45)
!56 = !DILocation(line: 136, column: 9, scope: !45)
!57 = !DILocation(line: 140, column: 9, scope: !45)
!58 = !DILocation(line: 143, column: 24, scope: !45)
!59 = !DILocation(line: 144, column: 24, scope: !45)
!60 = !DILocation(line: 145, column: 25, scope: !45)
!61 = !DILocation(line: 146, column: 25, scope: !45)
!62 = !DILocation(line: 147, column: 9, scope: !45)
!63 = !DILocation(line: 151, column: 9, scope: !45)
!64 = !DILocation(line: 155, column: 9, scope: !45)
!65 = !DILocation(line: 159, column: 29, scope: !45)
!66 = !DILocation(line: 160, column: 9, scope: !45)
!67 = !DILocation(line: 164, column: 29, scope: !45)
!68 = !DILocation(line: 165, column: 25, scope: !45)
!69 = !DILocation(line: 166, column: 9, scope: !45)
!70 = !DILocation(line: 170, column: 29, scope: !45)
!71 = !DILocation(line: 171, column: 9, scope: !45)
!72 = !DILocation(line: 175, column: 9, scope: !45)
!73 = !DILocation(line: 177, column: 5, scope: !45)
!74 = distinct !DISubprogram(name: "new_runtime_profile_config", linkageName: "new_runtime_profile_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "caps", scope: !74, file: !1, line: 181, type: !48)
!77 = !DILocation(line: 181, column: 5, scope: !74)
!78 = !DILocation(line: 181, scope: !74)
!79 = !DILocation(line: 182, column: 5, scope: !74)
!80 = distinct !DISubprogram(name: "platform_capabilities_has_mmu", linkageName: "platform_capabilities_has_mmu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 197, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "platform_capabilities_has_threads", linkageName: "platform_capabilities_has_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 200, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "platform_capabilities_has_filesystem", linkageName: "platform_capabilities_has_filesystem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 203, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "platform_capabilities_has_networking", linkageName: "platform_capabilities_has_networking", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 206, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "platform_capabilities_has_heap", linkageName: "platform_capabilities_has_heap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 209, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "platform_capabilities_has_timer", linkageName: "platform_capabilities_has_timer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 212, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "platform_capabilities_has_floating_point", linkageName: "platform_capabilities_has_floating_point", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 215, column: 5, scope: !92)
!94 = distinct !DISubprogram(name: "platform_capabilities_has_atomics", linkageName: "platform_capabilities_has_atomics", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 218, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "platform_capabilities_word_size", linkageName: "platform_capabilities_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 221, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "platform_capabilities_max_memory", linkageName: "platform_capabilities_max_memory", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 224, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "platform_capabilities_stack_size", linkageName: "platform_capabilities_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 227, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "runtime_profile_config_profile", linkageName: "runtime_profile_config_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 231, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "runtime_profile_config_platform", linkageName: "runtime_profile_config_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 234, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "runtime_profile_config_io_backend", linkageName: "runtime_profile_config_io_backend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 237, column: 5, scope: !106)
!108 = distinct !DISubprogram(name: "runtime_profile_config_panic_strategy", linkageName: "runtime_profile_config_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 240, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "runtime_profile_config_alloc_layer_zero", linkageName: "runtime_profile_config_alloc_layer_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 243, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "runtime_profile_config_executor_kind", linkageName: "runtime_profile_config_executor_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 246, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "runtime_profile_config_debug_mode", linkageName: "runtime_profile_config_debug_mode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 249, column: 5, scope: !114)
!116 = distinct !DISubprogram(name: "runtime_profile_config_stack_canary_enabled", linkageName: "runtime_profile_config_stack_canary_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 252, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "runtime_profile_config_bounds_check_enabled", linkageName: "runtime_profile_config_bounds_check_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 255, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "runtime_profile_config_has_mmu", linkageName: "runtime_profile_config_has_mmu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 258, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "runtime_profile_config_has_threads", linkageName: "runtime_profile_config_has_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 261, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "runtime_profile_config_has_filesystem", linkageName: "runtime_profile_config_has_filesystem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 264, column: 5, scope: !124)
!126 = distinct !DISubprogram(name: "runtime_profile_config_has_networking", linkageName: "runtime_profile_config_has_networking", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 267, column: 5, scope: !126)
!128 = distinct !DISubprogram(name: "runtime_profile_config_has_heap", linkageName: "runtime_profile_config_has_heap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 270, column: 5, scope: !128)
!130 = distinct !DISubprogram(name: "runtime_profile_config_has_timer", linkageName: "runtime_profile_config_has_timer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 273, column: 5, scope: !130)
!132 = distinct !DISubprogram(name: "runtime_profile_config_has_floating_point", linkageName: "runtime_profile_config_has_floating_point", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 276, column: 5, scope: !132)
!134 = distinct !DISubprogram(name: "runtime_profile_config_has_atomics", linkageName: "runtime_profile_config_has_atomics", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 279, column: 5, scope: !134)
!136 = distinct !DISubprogram(name: "runtime_profile_config_word_size", linkageName: "runtime_profile_config_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 282, column: 5, scope: !136)
!138 = distinct !DISubprogram(name: "runtime_profile_config_max_memory", linkageName: "runtime_profile_config_max_memory", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 285, column: 5, scope: !138)
!140 = distinct !DISubprogram(name: "runtime_profile_config_stack_size", linkageName: "runtime_profile_config_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 288, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "runtime_profile_config_set_alloc_layer_zero", linkageName: "runtime_profile_config_set_alloc_layer_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 291, column: 29, scope: !142)
!144 = distinct !DISubprogram(name: "runtime_profile_config_set_threads", linkageName: "runtime_profile_config_set_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 294, column: 37, scope: !144)
!146 = distinct !DISubprogram(name: "runtime_profile_config_set_floating_point", linkageName: "runtime_profile_config_set_floating_point", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 297, column: 44, scope: !146)
!148 = distinct !DISubprogram(name: "apply_bare_profile", linkageName: "apply_bare_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 301, column: 17, scope: !148)
!150 = !DILocation(line: 302, column: 18, scope: !148)
!151 = !DILocation(line: 303, column: 22, scope: !148)
!152 = !DILocation(line: 304, column: 20, scope: !148)
!153 = !DILocation(line: 305, column: 24, scope: !148)
!154 = !DILocation(line: 306, column: 26, scope: !148)
!155 = !DILocation(line: 307, column: 23, scope: !148)
!156 = !DILocation(line: 308, column: 29, scope: !148)
!157 = distinct !DISubprogram(name: "apply_wasm_profile", linkageName: "apply_wasm_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = !DILocation(line: 311, column: 17, scope: !157)
!159 = !DILocation(line: 312, column: 18, scope: !157)
!160 = !DILocation(line: 313, column: 22, scope: !157)
!161 = !DILocation(line: 314, column: 20, scope: !157)
!162 = !DILocation(line: 315, column: 24, scope: !157)
!163 = !DILocation(line: 316, column: 26, scope: !157)
!164 = !DILocation(line: 317, column: 23, scope: !157)
!165 = distinct !DISubprogram(name: "apply_rtos_profile", linkageName: "apply_rtos_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 320, column: 17, scope: !165)
!167 = !DILocation(line: 321, column: 18, scope: !165)
!168 = !DILocation(line: 322, column: 22, scope: !165)
!169 = !DILocation(line: 323, column: 20, scope: !165)
!170 = !DILocation(line: 324, column: 24, scope: !165)
!171 = !DILocation(line: 325, column: 26, scope: !165)
!172 = !DILocation(line: 326, column: 23, scope: !165)
!173 = distinct !DISubprogram(name: "runtime_profile_for_target", linkageName: "runtime_profile_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175}
!175 = !DILocalVariable(name: "cfg", scope: !173, file: !1, line: 330, type: !48)
!176 = !DILocation(line: 330, column: 5, scope: !173)
!177 = !DILocation(line: 330, scope: !173)
!178 = !DILocation(line: 331, column: 40, scope: !173)
!179 = !DILocation(line: 332, column: 39, scope: !173)
!180 = !DILocation(line: 334, column: 22, scope: !173)
!181 = !DILocation(line: 335, column: 26, scope: !173)
!182 = !DILocation(line: 336, column: 9, scope: !173)
!183 = !DILocation(line: 339, column: 22, scope: !173)
!184 = !DILocation(line: 340, column: 26, scope: !173)
!185 = !DILocation(line: 341, column: 9, scope: !173)
!186 = !DILocation(line: 345, column: 9, scope: !173)
!187 = !DILocation(line: 349, column: 9, scope: !173)
!188 = !DILocation(line: 352, column: 21, scope: !173)
!189 = !DILocation(line: 353, column: 22, scope: !173)
!190 = !DILocation(line: 354, column: 26, scope: !173)
!191 = !DILocation(line: 355, column: 24, scope: !173)
!192 = !DILocation(line: 356, column: 28, scope: !173)
!193 = !DILocation(line: 357, column: 30, scope: !173)
!194 = !DILocation(line: 358, column: 27, scope: !173)
!195 = !DILocation(line: 359, column: 33, scope: !173)
!196 = !DILocation(line: 360, column: 33, scope: !173)
!197 = !DILocation(line: 361, column: 9, scope: !173)
!198 = !DILocation(line: 365, column: 9, scope: !173)
!199 = !DILocation(line: 369, column: 9, scope: !173)
!200 = !DILocation(line: 373, column: 9, scope: !173)
!201 = !DILocation(line: 377, column: 9, scope: !173)
!202 = !DILocation(line: 381, column: 9, scope: !173)
!203 = !DILocation(line: 385, column: 9, scope: !173)
!204 = !DILocation(line: 389, column: 33, scope: !173)
!205 = !DILocation(line: 390, column: 5, scope: !173)
!206 = distinct !DISubprogram(name: "runtime_validate_profile", linkageName: "runtime_validate_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210}
!208 = !DILocalVariable(name: "pn", scope: !206, file: !1, line: 398, type: !48)
!209 = !DILocalVariable(name: "pn2", scope: !206, file: !1, line: 403, type: !48)
!210 = !DILocalVariable(name: "plat", scope: !206, file: !1, line: 409, type: !48)
!211 = !DILocation(line: 395, column: 9, scope: !206)
!212 = !DILocation(line: 398, column: 9, scope: !206)
!213 = !DILocation(line: 398, scope: !206)
!214 = !DILocation(line: 400, column: 13, scope: !206)
!215 = !DILocation(line: 403, column: 5, scope: !206)
!216 = !DILocation(line: 403, scope: !206)
!217 = !DILocation(line: 406, column: 13, scope: !206)
!218 = !DILocation(line: 409, column: 5, scope: !206)
!219 = !DILocation(line: 409, scope: !206)
!220 = !DILocation(line: 412, column: 13, scope: !206)
!221 = !DILocation(line: 417, column: 13, scope: !206)
!222 = !DILocation(line: 420, column: 5, scope: !206)
!223 = distinct !DISubprogram(name: "runtime_profile_name", linkageName: "runtime_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!224 = !DILocation(line: 514, column: 5, scope: !225)
!225 = distinct !DISubprogram(name: "runtime_validate_for_target_with_fp", linkageName: "runtime_validate_for_target_with_fp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !226)
!226 = !{!227}
!227 = !DILocalVariable(name: "cfg", scope: !225, file: !1, line: 508, type: !48)
!228 = !DILocation(line: 522, column: 41, scope: !223)
!229 = !DILocation(line: 519, column: 39, scope: !223)
!230 = !DILocation(line: 520, column: 46, scope: !223)
!231 = !DILocation(line: 521, column: 41, scope: !223)
!232 = distinct !DISubprogram(name: "runtime_platform_name", linkageName: "runtime_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!233 = !DILocation(line: 536, column: 48, scope: !232)
!234 = !DILocation(line: 527, column: 41, scope: !232)
!235 = !DILocation(line: 528, column: 42, scope: !232)
!236 = !DILocation(line: 529, column: 43, scope: !232)
!237 = !DILocation(line: 530, column: 43, scope: !232)
!238 = !DILocation(line: 531, column: 45, scope: !232)
!239 = !DILocation(line: 532, column: 43, scope: !232)
!240 = !DILocation(line: 533, column: 47, scope: !232)
!241 = !DILocation(line: 534, column: 44, scope: !232)
!242 = !DILocation(line: 535, column: 46, scope: !232)
!243 = distinct !DISubprogram(name: "runtime_validate_profile_ref", linkageName: "runtime_validate_profile_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !244)
!244 = !{!245, !246, !247}
!245 = !DILocalVariable(name: "pn", scope: !243, file: !1, line: 427, type: !48)
!246 = !DILocalVariable(name: "pn2", scope: !243, file: !1, line: 432, type: !48)
!247 = !DILocalVariable(name: "plat", scope: !243, file: !1, line: 438, type: !48)
!248 = !DILocation(line: 424, column: 9, scope: !243)
!249 = !DILocation(line: 427, column: 9, scope: !243)
!250 = !DILocation(line: 427, scope: !243)
!251 = !DILocation(line: 429, column: 13, scope: !243)
!252 = !DILocation(line: 432, column: 5, scope: !243)
!253 = !DILocation(line: 432, scope: !243)
!254 = !DILocation(line: 435, column: 13, scope: !243)
!255 = !DILocation(line: 438, column: 5, scope: !243)
!256 = !DILocation(line: 438, scope: !243)
!257 = !DILocation(line: 441, column: 13, scope: !243)
!258 = !DILocation(line: 446, column: 13, scope: !243)
!259 = !DILocation(line: 449, column: 5, scope: !243)
!260 = distinct !DISubprogram(name: "is_known_profile_target", linkageName: "is_known_profile_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 452, column: 40, scope: !260)
!262 = !DILocation(line: 453, column: 39, scope: !260)
!263 = !DILocation(line: 454, column: 40, scope: !260)
!264 = !DILocation(line: 455, column: 41, scope: !260)
!265 = !DILocation(line: 456, column: 36, scope: !260)
!266 = !DILocation(line: 457, column: 38, scope: !260)
!267 = !DILocation(line: 458, column: 31, scope: !260)
!268 = !DILocation(line: 459, column: 40, scope: !260)
!269 = !DILocation(line: 460, column: 40, scope: !260)
!270 = !DILocation(line: 461, column: 40, scope: !260)
!271 = !DILocation(line: 462, column: 37, scope: !260)
!272 = !DILocation(line: 463, column: 38, scope: !260)
!273 = !DILocation(line: 464, column: 40, scope: !260)
!274 = !DILocation(line: 465, column: 5, scope: !260)
!275 = distinct !DISubprogram(name: "runtime_validate_for_target", linkageName: "runtime_validate_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !276)
!276 = !{!277}
!277 = !DILocalVariable(name: "cfg", scope: !275, file: !1, line: 471, type: !48)
!278 = !DILocation(line: 469, column: 9, scope: !275)
!279 = !DILocation(line: 471, column: 5, scope: !275)
!280 = !DILocation(line: 471, scope: !275)
!281 = !DILocation(line: 472, column: 5, scope: !275)
!282 = distinct !DISubprogram(name: "runtime_validate_for_target_with_threads", linkageName: "runtime_validate_for_target_with_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !283)
!283 = !{!284}
!284 = !DILocalVariable(name: "cfg", scope: !282, file: !1, line: 478, type: !48)
!285 = !DILocation(line: 476, column: 9, scope: !282)
!286 = !DILocation(line: 478, column: 5, scope: !282)
!287 = !DILocation(line: 478, scope: !282)
!288 = !DILocation(line: 481, column: 13, scope: !282)
!289 = !DILocation(line: 484, column: 5, scope: !282)
!290 = distinct !DISubprogram(name: "runtime_validate_for_target_with_alloc", linkageName: "runtime_validate_for_target_with_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !291)
!291 = !{!292}
!292 = !DILocalVariable(name: "cfg", scope: !290, file: !1, line: 490, type: !48)
!293 = !DILocation(line: 488, column: 9, scope: !290)
!294 = !DILocation(line: 490, column: 5, scope: !290)
!295 = !DILocation(line: 490, scope: !290)
!296 = !DILocation(line: 493, column: 13, scope: !290)
!297 = !DILocation(line: 499, column: 13, scope: !290)
!298 = !DILocation(line: 502, column: 5, scope: !290)
!299 = !DILocation(line: 506, column: 9, scope: !225)
!300 = !DILocation(line: 508, column: 5, scope: !225)
!301 = !DILocation(line: 508, scope: !225)
!302 = !DILocation(line: 511, column: 13, scope: !225)
!303 = distinct !DISubprogram(name: "runtime_io_backend_name", linkageName: "runtime_io_backend_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = !DILocation(line: 545, column: 39, scope: !303)
!305 = !DILocation(line: 541, column: 34, scope: !303)
!306 = !DILocation(line: 542, column: 31, scope: !303)
!307 = !DILocation(line: 543, column: 31, scope: !303)
!308 = !DILocation(line: 544, column: 38, scope: !303)
!309 = distinct !DISubprogram(name: "runtime_panic_mode_name", linkageName: "runtime_panic_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!310 = !DILocation(line: 554, column: 42, scope: !309)
!311 = !DILocation(line: 550, column: 43, scope: !309)
!312 = !DILocation(line: 551, column: 42, scope: !309)
!313 = !DILocation(line: 552, column: 41, scope: !309)
!314 = !DILocation(line: 553, column: 41, scope: !309)
!315 = distinct !DISubprogram(name: "runtime_supports_async", linkageName: "runtime_supports_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!316 = !DILocation(line: 561, column: 13, scope: !315)
!317 = !DILocation(line: 564, column: 5, scope: !315)
!318 = distinct !DISubprogram(name: "runtime_supports_async_ref", linkageName: "runtime_supports_async_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!319 = !DILocation(line: 569, column: 13, scope: !318)
!320 = !DILocation(line: 572, column: 5, scope: !318)
!321 = distinct !DISubprogram(name: "runtime_memory_overhead", linkageName: "runtime_memory_overhead", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!322 = !DILocation(line: 583, column: 13, scope: !321)
!323 = !DILocation(line: 576, column: 39, scope: !321)
!324 = !DILocation(line: 577, column: 41, scope: !321)
!325 = !DILocation(line: 578, column: 41, scope: !321)
!326 = !DILocation(line: 581, column: 17, scope: !321)
!327 = distinct !DISubprogram(name: "runtime_memory_overhead_ref", linkageName: "runtime_memory_overhead_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!328 = !DILocation(line: 596, column: 13, scope: !327)
!329 = !DILocation(line: 589, column: 39, scope: !327)
!330 = !DILocation(line: 590, column: 41, scope: !327)
!331 = !DILocation(line: 591, column: 41, scope: !327)
!332 = !DILocation(line: 594, column: 17, scope: !327)
