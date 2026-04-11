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

define i64 @PlatformCapabilities.__field_get_has_mmu(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %has_mmu = load i64, ptr %f.ptr, align 8
  ret i64 %has_mmu
}

define i64 @PlatformCapabilities.__field_set_has_mmu(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_threads(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %has_threads = load i64, ptr %f.ptr, align 8
  ret i64 %has_threads
}

define i64 @PlatformCapabilities.__field_set_has_threads(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_filesystem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_filesystem = load i64, ptr %f.ptr, align 8
  ret i64 %has_filesystem
}

define i64 @PlatformCapabilities.__field_set_has_filesystem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_networking(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_networking = load i64, ptr %f.ptr, align 8
  ret i64 %has_networking
}

define i64 @PlatformCapabilities.__field_set_has_networking(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_heap(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_heap = load i64, ptr %f.ptr, align 8
  ret i64 %has_heap
}

define i64 @PlatformCapabilities.__field_set_has_heap(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_timer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %has_timer = load i64, ptr %f.ptr, align 8
  ret i64 %has_timer
}

define i64 @PlatformCapabilities.__field_set_has_timer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_floating_point(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %has_floating_point = load i64, ptr %f.ptr, align 8
  ret i64 %has_floating_point
}

define i64 @PlatformCapabilities.__field_set_has_floating_point(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_has_atomics(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_atomics = load i64, ptr %f.ptr, align 8
  ret i64 %has_atomics
}

define i64 @PlatformCapabilities.__field_set_has_atomics(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_word_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %word_size = load i64, ptr %f.ptr, align 8
  ret i64 %word_size
}

define i64 @PlatformCapabilities.__field_set_word_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_max_memory(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %max_memory = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory
}

define i64 @PlatformCapabilities.__field_set_max_memory(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformCapabilities.__field_get_stack_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @PlatformCapabilities.__field_set_stack_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_profile(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %profile = load i64, ptr %f.ptr, align 8
  ret i64 %profile
}

define i64 @RuntimeProfileConfig.__field_set_profile(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @RuntimeProfileConfig.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_capabilities(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %capabilities = load i64, ptr %f.ptr, align 8
  ret i64 %capabilities
}

define i64 @RuntimeProfileConfig.__field_set_capabilities(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_io_backend(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %io_backend = load i64, ptr %f.ptr, align 8
  ret i64 %io_backend
}

define i64 @RuntimeProfileConfig.__field_set_io_backend(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_panic_strategy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %panic_strategy = load i64, ptr %f.ptr, align 8
  ret i64 %panic_strategy
}

define i64 @RuntimeProfileConfig.__field_set_panic_strategy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_alloc_layer_zero(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %alloc_layer_zero = load i64, ptr %f.ptr, align 8
  ret i64 %alloc_layer_zero
}

define i64 @RuntimeProfileConfig.__field_set_alloc_layer_zero(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_executor_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %executor_kind = load i64, ptr %f.ptr, align 8
  ret i64 %executor_kind
}

define i64 @RuntimeProfileConfig.__field_set_executor_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_debug_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %debug_mode = load i64, ptr %f.ptr, align 8
  ret i64 %debug_mode
}

define i64 @RuntimeProfileConfig.__field_set_debug_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_enable_stack_canary(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %enable_stack_canary = load i64, ptr %f.ptr, align 8
  ret i64 %enable_stack_canary
}

define i64 @RuntimeProfileConfig.__field_set_enable_stack_canary(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RuntimeProfileConfig.__field_get_enable_bounds_check(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %enable_bounds_check = load i64, ptr %f.ptr, align 8
  ret i64 %enable_bounds_check
}

define i64 @RuntimeProfileConfig.__field_set_enable_bounds_check(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_platform_capabilities() !dbg !2 {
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal void @apply_os_caps(ptr %0, i64 %1) !dbg !6 {
entry:
  %caps = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %caps, align 8, !dbg !5
  %stack_sz = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %stack_sz, align 8, !dbg !5
  %caps1 = load ptr, ptr %caps, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  store i64 1, ptr %field, align 8, !dbg !7
  %caps2 = load ptr, ptr %caps, align 8, !dbg !8
  %v.i643 = ptrtoint ptr %caps2 to i64, !dbg !8
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !8
  store i64 1, ptr %field5, align 8, !dbg !8
  %caps6 = load ptr, ptr %caps, align 8, !dbg !9
  %v.i647 = ptrtoint ptr %caps6 to i64, !dbg !9
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !9
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !9
  store i64 1, ptr %field9, align 8, !dbg !9
  %caps10 = load ptr, ptr %caps, align 8, !dbg !10
  %v.i6411 = ptrtoint ptr %caps10 to i64, !dbg !10
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !10
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !10
  store i64 1, ptr %field13, align 8, !dbg !10
  %caps14 = load ptr, ptr %caps, align 8, !dbg !11
  %v.i6415 = ptrtoint ptr %caps14 to i64, !dbg !11
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !11
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !11
  store i64 1, ptr %field17, align 8, !dbg !11
  %caps18 = load ptr, ptr %caps, align 8, !dbg !12
  %v.i6419 = ptrtoint ptr %caps18 to i64, !dbg !12
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !12
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 5, !dbg !12
  store i64 1, ptr %field21, align 8, !dbg !12
  %caps22 = load ptr, ptr %caps, align 8, !dbg !13
  %v.i6423 = ptrtoint ptr %caps22 to i64, !dbg !13
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !13
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !13
  store i64 1, ptr %field25, align 8, !dbg !13
  %caps26 = load ptr, ptr %caps, align 8, !dbg !14
  %v.i6427 = ptrtoint ptr %caps26 to i64, !dbg !14
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !14
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 7, !dbg !14
  store i64 1, ptr %field29, align 8, !dbg !14
  %caps30 = load ptr, ptr %caps, align 8, !dbg !15
  %v.i6431 = ptrtoint ptr %caps30 to i64, !dbg !15
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !15
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 8, !dbg !15
  store i64 64, ptr %field33, align 8, !dbg !15
  %stack_sz34 = load i64, ptr %stack_sz, align 8, !dbg !16
  %caps35 = load ptr, ptr %caps, align 8, !dbg !16
  %v.i6436 = ptrtoint ptr %caps35 to i64, !dbg !16
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !16
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 10, !dbg !16
  store i64 %stack_sz34, ptr %field38, align 8, !dbg !16
  ret void, !dbg !16
}

define internal void @apply_bare_caps(ptr %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5) !dbg !17 {
entry:
  %caps = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %caps, align 8, !dbg !16
  %wsz = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %wsz, align 8, !dbg !16
  %max_mem = alloca i64, align 8, !dbg !16
  store i64 %2, ptr %max_mem, align 8, !dbg !16
  %stk = alloca i64, align 8, !dbg !16
  store i64 %3, ptr %stk, align 8, !dbg !16
  %fp = alloca i64, align 8, !dbg !16
  %p.i64 = zext i1 %4 to i64, !dbg !16
  store i64 %p.i64, ptr %fp, align 8, !dbg !16
  %atom = alloca i64, align 8, !dbg !16
  %p.i641 = zext i1 %5 to i64, !dbg !16
  store i64 %p.i641, ptr %atom, align 8, !dbg !16
  %caps2 = load ptr, ptr %caps, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %caps2 to i64, !dbg !18
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !18
  store i64 1, ptr %field, align 8, !dbg !18
  %caps3 = load ptr, ptr %caps, align 8, !dbg !19
  %v.i644 = ptrtoint ptr %caps3 to i64, !dbg !19
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !19
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !19
  store i64 1, ptr %field6, align 8, !dbg !19
  %fp7 = load i64, ptr %fp, align 8, !dbg !20
  %caps8 = load ptr, ptr %caps, align 8, !dbg !20
  %v.i649 = ptrtoint ptr %caps8 to i64, !dbg !20
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !20
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !20
  store i64 %fp7, ptr %field11, align 8, !dbg !20
  %atom12 = load i64, ptr %atom, align 8, !dbg !21
  %caps13 = load ptr, ptr %caps, align 8, !dbg !21
  %v.i6414 = ptrtoint ptr %caps13 to i64, !dbg !21
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !21
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 7, !dbg !21
  store i64 %atom12, ptr %field16, align 8, !dbg !21
  %wsz17 = load i64, ptr %wsz, align 8, !dbg !22
  %caps18 = load ptr, ptr %caps, align 8, !dbg !22
  %v.i6419 = ptrtoint ptr %caps18 to i64, !dbg !22
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !22
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 8, !dbg !22
  store i64 %wsz17, ptr %field21, align 8, !dbg !22
  %max_mem22 = load i64, ptr %max_mem, align 8, !dbg !23
  %caps23 = load ptr, ptr %caps, align 8, !dbg !23
  %v.i6424 = ptrtoint ptr %caps23 to i64, !dbg !23
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !23
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 9, !dbg !23
  store i64 %max_mem22, ptr %field26, align 8, !dbg !23
  %stk27 = load i64, ptr %stk, align 8, !dbg !24
  %caps28 = load ptr, ptr %caps, align 8, !dbg !24
  %v.i6429 = ptrtoint ptr %caps28 to i64, !dbg !24
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !24
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 10, !dbg !24
  store i64 %stk27, ptr %field31, align 8, !dbg !24
  ret void, !dbg !24
}

define internal void @apply_wasm_caps(ptr %0) !dbg !25 {
entry:
  %caps = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %caps, align 8, !dbg !24
  %caps1 = load ptr, ptr %caps, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !26
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !26
  store i64 1, ptr %field, align 8, !dbg !26
  %caps2 = load ptr, ptr %caps, align 8, !dbg !27
  %v.i643 = ptrtoint ptr %caps2 to i64, !dbg !27
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !27
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !27
  store i64 1, ptr %field5, align 8, !dbg !27
  %caps6 = load ptr, ptr %caps, align 8, !dbg !28
  %v.i647 = ptrtoint ptr %caps6 to i64, !dbg !28
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !28
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 6, !dbg !28
  store i64 1, ptr %field9, align 8, !dbg !28
  %caps10 = load ptr, ptr %caps, align 8, !dbg !29
  %v.i6411 = ptrtoint ptr %caps10 to i64, !dbg !29
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !29
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 8, !dbg !29
  store i64 32, ptr %field13, align 8, !dbg !29
  %caps14 = load ptr, ptr %caps, align 8, !dbg !30
  %v.i6415 = ptrtoint ptr %caps14 to i64, !dbg !30
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !30
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !30
  store i64 268435456, ptr %field17, align 8, !dbg !30
  %caps18 = load ptr, ptr %caps, align 8, !dbg !31
  %v.i6419 = ptrtoint ptr %caps18 to i64, !dbg !31
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !31
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 10, !dbg !31
  store i64 65536, ptr %field21, align 8, !dbg !31
  ret void, !dbg !31
}

define internal void @apply_rtos_caps(ptr %0, i64 %1, i64 %2) !dbg !32 {
entry:
  %caps = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %caps, align 8, !dbg !31
  %max_mem = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %max_mem, align 8, !dbg !31
  %stk = alloca i64, align 8, !dbg !31
  store i64 %2, ptr %stk, align 8, !dbg !31
  %caps1 = load ptr, ptr %caps, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !33
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !33
  store i64 1, ptr %field, align 8, !dbg !33
  %caps2 = load ptr, ptr %caps, align 8, !dbg !34
  %v.i643 = ptrtoint ptr %caps2 to i64, !dbg !34
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !34
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !34
  store i64 1, ptr %field5, align 8, !dbg !34
  %caps6 = load ptr, ptr %caps, align 8, !dbg !35
  %v.i647 = ptrtoint ptr %caps6 to i64, !dbg !35
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !35
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 5, !dbg !35
  store i64 1, ptr %field9, align 8, !dbg !35
  %caps10 = load ptr, ptr %caps, align 8, !dbg !36
  %v.i6411 = ptrtoint ptr %caps10 to i64, !dbg !36
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !36
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 6, !dbg !36
  store i64 1, ptr %field13, align 8, !dbg !36
  %caps14 = load ptr, ptr %caps, align 8, !dbg !37
  %v.i6415 = ptrtoint ptr %caps14 to i64, !dbg !37
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !37
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 7, !dbg !37
  store i64 1, ptr %field17, align 8, !dbg !37
  %caps18 = load ptr, ptr %caps, align 8, !dbg !38
  %v.i6419 = ptrtoint ptr %caps18 to i64, !dbg !38
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !38
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 8, !dbg !38
  store i64 32, ptr %field21, align 8, !dbg !38
  %max_mem22 = load i64, ptr %max_mem, align 8, !dbg !39
  %caps23 = load ptr, ptr %caps, align 8, !dbg !39
  %v.i6424 = ptrtoint ptr %caps23 to i64, !dbg !39
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !39
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 9, !dbg !39
  store i64 %max_mem22, ptr %field26, align 8, !dbg !39
  %stk27 = load i64, ptr %stk, align 8, !dbg !40
  %caps28 = load ptr, ptr %caps, align 8, !dbg !40
  %v.i6429 = ptrtoint ptr %caps28 to i64, !dbg !40
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !40
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 10, !dbg !40
  store i64 %stk27, ptr %field31, align 8, !dbg !40
  ret void, !dbg !40
}

define ptr @runtime_capabilities_for_platform(ptr %0) !dbg !41 {
entry:
  %name = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %name, align 8, !dbg !40
  %caps = alloca ptr, align 8, !dbg !45
  %call = call ptr @new_platform_capabilities(), !dbg !45
  %r.i64 = ptrtoint ptr %call to i64, !dbg !45
  store i64 %r.i64, ptr %caps, align 8, !dbg !45
    #dbg_declare(ptr %caps, !43, !DIExpression(), !46)
  %name1 = load ptr, ptr %name, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !45
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !45
  %cond = trunc i64 %streq to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %caps2 = load ptr, ptr %caps, align 8, !dbg !45
  %v.i643 = ptrtoint ptr %caps2 to i64, !dbg !45
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !45
  call void @apply_os_caps(ptr %a.ptr, i64 8388608), !dbg !45
  %caps4 = load ptr, ptr %caps, align 8, !dbg !47
  %v.i645 = ptrtoint ptr %caps4 to i64, !dbg !47
  %ret.ptr = inttoptr i64 %v.i645 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %name6 = load ptr, ptr %name, align 8, !dbg !47
  %v.i647 = ptrtoint ptr %name6 to i64, !dbg !47
  %streq8 = call i64 @str_eq(i64 %v.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !47
  %cond9 = trunc i64 %streq8 to i1, !dbg !47
  br i1 %cond9, label %then10, label %else11, !dbg !47

then10:                                           ; preds = %merge
  %caps13 = load ptr, ptr %caps, align 8, !dbg !47
  %v.i6414 = ptrtoint ptr %caps13 to i64, !dbg !47
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !47
  call void @apply_os_caps(ptr %a.ptr15, i64 8388608), !dbg !47
  %caps16 = load ptr, ptr %caps, align 8, !dbg !48
  %v.i6417 = ptrtoint ptr %caps16 to i64, !dbg !48
  %ret.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !48
  ret ptr %ret.ptr18, !dbg !48

else11:                                           ; preds = %merge
  br label %merge12, !dbg !48

merge12:                                          ; preds = %else11
  %name19 = load ptr, ptr %name, align 8, !dbg !48
  %v.i6420 = ptrtoint ptr %name19 to i64, !dbg !48
  %streq21 = call i64 @str_eq(i64 %v.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !48
  %cond22 = trunc i64 %streq21 to i1, !dbg !48
  br i1 %cond22, label %then23, label %else24, !dbg !48

then23:                                           ; preds = %merge12
  %caps26 = load ptr, ptr %caps, align 8, !dbg !48
  %v.i6427 = ptrtoint ptr %caps26 to i64, !dbg !48
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !48
  call void @apply_os_caps(ptr %a.ptr28, i64 1048576), !dbg !48
  %caps29 = load ptr, ptr %caps, align 8, !dbg !49
  %v.i6430 = ptrtoint ptr %caps29 to i64, !dbg !49
  %ret.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !49
  ret ptr %ret.ptr31, !dbg !49

else24:                                           ; preds = %merge12
  br label %merge25, !dbg !49

merge25:                                          ; preds = %else24
  %name32 = load ptr, ptr %name, align 8, !dbg !49
  %v.i6433 = ptrtoint ptr %name32 to i64, !dbg !49
  %streq34 = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !49
  %cond35 = trunc i64 %streq34 to i1, !dbg !49
  br i1 %cond35, label %then36, label %else37, !dbg !49

then36:                                           ; preds = %merge25
  %caps39 = load ptr, ptr %caps, align 8, !dbg !49
  %v.i6440 = ptrtoint ptr %caps39 to i64, !dbg !49
  %a.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !49
  call void @apply_bare_caps(ptr %a.ptr41, i64 32, i64 262144, i64 4096, i1 true, i1 true), !dbg !49
  %caps42 = load ptr, ptr %caps, align 8, !dbg !50
  %v.i6443 = ptrtoint ptr %caps42 to i64, !dbg !50
  %ret.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !50
  ret ptr %ret.ptr44, !dbg !50

else37:                                           ; preds = %merge25
  br label %merge38, !dbg !50

merge38:                                          ; preds = %else37
  %name45 = load ptr, ptr %name, align 8, !dbg !50
  %v.i6446 = ptrtoint ptr %name45 to i64, !dbg !50
  %streq47 = call i64 @str_eq(i64 %v.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !50
  %cond48 = trunc i64 %streq47 to i1, !dbg !50
  br i1 %cond48, label %then49, label %else50, !dbg !50

then49:                                           ; preds = %merge38
  %caps52 = load ptr, ptr %caps, align 8, !dbg !50
  %v.i6453 = ptrtoint ptr %caps52 to i64, !dbg !50
  %a.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !50
  call void @apply_bare_caps(ptr %a.ptr54, i64 64, i64 1048576, i64 8192, i1 true, i1 true), !dbg !50
  %caps55 = load ptr, ptr %caps, align 8, !dbg !51
  %v.i6456 = ptrtoint ptr %caps55 to i64, !dbg !51
  %ret.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !51
  ret ptr %ret.ptr57, !dbg !51

else50:                                           ; preds = %merge38
  br label %merge51, !dbg !51

merge51:                                          ; preds = %else50
  %name58 = load ptr, ptr %name, align 8, !dbg !51
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !51
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !51
  %cond61 = trunc i64 %streq60 to i1, !dbg !51
  br i1 %cond61, label %then62, label %else63, !dbg !51

then62:                                           ; preds = %merge51
  %caps65 = load ptr, ptr %caps, align 8, !dbg !52
  %v.i6466 = ptrtoint ptr %caps65 to i64, !dbg !52
  %s.ptr = inttoptr i64 %v.i6466 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !52
  store i64 1, ptr %field, align 8, !dbg !52
  %caps67 = load ptr, ptr %caps, align 8, !dbg !53
  %v.i6468 = ptrtoint ptr %caps67 to i64, !dbg !53
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !53
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 8, !dbg !53
  store i64 8, ptr %field70, align 8, !dbg !53
  %caps71 = load ptr, ptr %caps, align 8, !dbg !54
  %v.i6472 = ptrtoint ptr %caps71 to i64, !dbg !54
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !54
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 9, !dbg !54
  store i64 2048, ptr %field74, align 8, !dbg !54
  %caps75 = load ptr, ptr %caps, align 8, !dbg !55
  %v.i6476 = ptrtoint ptr %caps75 to i64, !dbg !55
  %s.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !55
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 10, !dbg !55
  store i64 256, ptr %field78, align 8, !dbg !55
  %caps79 = load ptr, ptr %caps, align 8, !dbg !56
  %v.i6480 = ptrtoint ptr %caps79 to i64, !dbg !56
  %ret.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !56
  ret ptr %ret.ptr81, !dbg !56

else63:                                           ; preds = %merge51
  br label %merge64, !dbg !56

merge64:                                          ; preds = %else63
  %name82 = load ptr, ptr %name, align 8, !dbg !56
  %v.i6483 = ptrtoint ptr %name82 to i64, !dbg !56
  %streq84 = call i64 @str_eq(i64 %v.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !56
  %cond85 = trunc i64 %streq84 to i1, !dbg !56
  br i1 %cond85, label %then86, label %else87, !dbg !56

then86:                                           ; preds = %merge64
  %caps89 = load ptr, ptr %caps, align 8, !dbg !56
  %v.i6490 = ptrtoint ptr %caps89 to i64, !dbg !56
  %a.ptr91 = inttoptr i64 %v.i6490 to ptr, !dbg !56
  call void @apply_bare_caps(ptr %a.ptr91, i64 32, i64 524288, i64 4096, i1 true, i1 true), !dbg !56
  %caps92 = load ptr, ptr %caps, align 8, !dbg !57
  %v.i6493 = ptrtoint ptr %caps92 to i64, !dbg !57
  %ret.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !57
  ret ptr %ret.ptr94, !dbg !57

else87:                                           ; preds = %merge64
  br label %merge88, !dbg !57

merge88:                                          ; preds = %else87
  %name95 = load ptr, ptr %name, align 8, !dbg !57
  %v.i6496 = ptrtoint ptr %name95 to i64, !dbg !57
  %streq97 = call i64 @str_eq(i64 %v.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !57
  %cond98 = trunc i64 %streq97 to i1, !dbg !57
  br i1 %cond98, label %then99, label %else100, !dbg !57

then99:                                           ; preds = %merge88
  %caps102 = load ptr, ptr %caps, align 8, !dbg !57
  %v.i64103 = ptrtoint ptr %caps102 to i64, !dbg !57
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !57
  call void @apply_bare_caps(ptr %a.ptr104, i64 64, i64 1048576, i64 8192, i1 true, i1 true), !dbg !57
  %caps105 = load ptr, ptr %caps, align 8, !dbg !58
  %v.i64106 = ptrtoint ptr %caps105 to i64, !dbg !58
  %ret.ptr107 = inttoptr i64 %v.i64106 to ptr, !dbg !58
  ret ptr %ret.ptr107, !dbg !58

else100:                                          ; preds = %merge88
  br label %merge101, !dbg !58

merge101:                                         ; preds = %else100
  %name108 = load ptr, ptr %name, align 8, !dbg !58
  %v.i64109 = ptrtoint ptr %name108 to i64, !dbg !58
  %streq110 = call i64 @str_eq(i64 %v.i64109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !58
  %cond111 = trunc i64 %streq110 to i1, !dbg !58
  br i1 %cond111, label %then112, label %else113, !dbg !58

then112:                                          ; preds = %merge101
  %caps115 = load ptr, ptr %caps, align 8, !dbg !58
  %v.i64116 = ptrtoint ptr %caps115 to i64, !dbg !58
  %a.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !58
  call void @apply_wasm_caps(ptr %a.ptr117), !dbg !58
  %caps118 = load ptr, ptr %caps, align 8, !dbg !59
  %v.i64119 = ptrtoint ptr %caps118 to i64, !dbg !59
  %s.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !59
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 3, !dbg !59
  store i64 1, ptr %field121, align 8, !dbg !59
  %caps122 = load ptr, ptr %caps, align 8, !dbg !60
  %v.i64123 = ptrtoint ptr %caps122 to i64, !dbg !60
  %ret.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !60
  ret ptr %ret.ptr124, !dbg !60

else113:                                          ; preds = %merge101
  br label %merge114, !dbg !60

merge114:                                         ; preds = %else113
  %name125 = load ptr, ptr %name, align 8, !dbg !60
  %v.i64126 = ptrtoint ptr %name125 to i64, !dbg !60
  %streq127 = call i64 @str_eq(i64 %v.i64126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !60
  %cond128 = trunc i64 %streq127 to i1, !dbg !60
  br i1 %cond128, label %then129, label %else130, !dbg !60

then129:                                          ; preds = %merge114
  %caps132 = load ptr, ptr %caps, align 8, !dbg !60
  %v.i64133 = ptrtoint ptr %caps132 to i64, !dbg !60
  %a.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !60
  call void @apply_wasm_caps(ptr %a.ptr134), !dbg !60
  %caps135 = load ptr, ptr %caps, align 8, !dbg !61
  %v.i64136 = ptrtoint ptr %caps135 to i64, !dbg !61
  %s.ptr137 = inttoptr i64 %v.i64136 to ptr, !dbg !61
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 2, !dbg !61
  store i64 1, ptr %field138, align 8, !dbg !61
  %caps139 = load ptr, ptr %caps, align 8, !dbg !62
  %v.i64140 = ptrtoint ptr %caps139 to i64, !dbg !62
  %s.ptr141 = inttoptr i64 %v.i64140 to ptr, !dbg !62
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 10, !dbg !62
  store i64 131072, ptr %field142, align 8, !dbg !62
  %caps143 = load ptr, ptr %caps, align 8, !dbg !63
  %v.i64144 = ptrtoint ptr %caps143 to i64, !dbg !63
  %ret.ptr145 = inttoptr i64 %v.i64144 to ptr, !dbg !63
  ret ptr %ret.ptr145, !dbg !63

else130:                                          ; preds = %merge114
  br label %merge131, !dbg !63

merge131:                                         ; preds = %else130
  %name146 = load ptr, ptr %name, align 8, !dbg !63
  %v.i64147 = ptrtoint ptr %name146 to i64, !dbg !63
  %streq148 = call i64 @str_eq(i64 %v.i64147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !63
  %cond149 = trunc i64 %streq148 to i1, !dbg !63
  br i1 %cond149, label %then150, label %else151, !dbg !63

then150:                                          ; preds = %merge131
  %caps153 = load ptr, ptr %caps, align 8, !dbg !63
  %v.i64154 = ptrtoint ptr %caps153 to i64, !dbg !63
  %a.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !63
  call void @apply_rtos_caps(ptr %a.ptr155, i64 524288, i64 4096), !dbg !63
  %caps156 = load ptr, ptr %caps, align 8, !dbg !64
  %v.i64157 = ptrtoint ptr %caps156 to i64, !dbg !64
  %s.ptr158 = inttoptr i64 %v.i64157 to ptr, !dbg !64
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 3, !dbg !64
  store i64 1, ptr %field159, align 8, !dbg !64
  %caps160 = load ptr, ptr %caps, align 8, !dbg !65
  %v.i64161 = ptrtoint ptr %caps160 to i64, !dbg !65
  %ret.ptr162 = inttoptr i64 %v.i64161 to ptr, !dbg !65
  ret ptr %ret.ptr162, !dbg !65

else151:                                          ; preds = %merge131
  br label %merge152, !dbg !65

merge152:                                         ; preds = %else151
  %name163 = load ptr, ptr %name, align 8, !dbg !65
  %v.i64164 = ptrtoint ptr %name163 to i64, !dbg !65
  %streq165 = call i64 @str_eq(i64 %v.i64164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !65
  %cond166 = trunc i64 %streq165 to i1, !dbg !65
  br i1 %cond166, label %then167, label %else168, !dbg !65

then167:                                          ; preds = %merge152
  %caps170 = load ptr, ptr %caps, align 8, !dbg !65
  %v.i64171 = ptrtoint ptr %caps170 to i64, !dbg !65
  %a.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !65
  call void @apply_rtos_caps(ptr %a.ptr172, i64 262144, i64 2048), !dbg !65
  %caps173 = load ptr, ptr %caps, align 8, !dbg !66
  %v.i64174 = ptrtoint ptr %caps173 to i64, !dbg !66
  %ret.ptr175 = inttoptr i64 %v.i64174 to ptr, !dbg !66
  ret ptr %ret.ptr175, !dbg !66

else168:                                          ; preds = %merge152
  br label %merge169, !dbg !66

merge169:                                         ; preds = %else168
  %caps176 = load ptr, ptr %caps, align 8, !dbg !67
  %v.i64177 = ptrtoint ptr %caps176 to i64, !dbg !67
  %ret.ptr178 = inttoptr i64 %v.i64177 to ptr, !dbg !67
  ret ptr %ret.ptr178, !dbg !67
}

declare i64 @str_eq(ptr, ptr)

define ptr @new_runtime_profile_config() !dbg !68 {
entry:
  %call = call ptr @runtime_capabilities_for_platform(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !71
  %r.i64 = ptrtoint ptr %call to i64, !dbg !71
  %caps = alloca i64, align 8, !dbg !71
  store i64 %r.i64, ptr %caps, align 8, !dbg !71
    #dbg_declare(ptr %caps, !70, !DIExpression(), !72)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 0, ptr %field, align 8, !dbg !73
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 0, ptr %field1, align 8, !dbg !73
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %r.i64, ptr %field2, align 8, !dbg !73
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 0, ptr %field3, align 8, !dbg !73
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !73
  store i64 0, ptr %field4, align 8, !dbg !73
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !73
  store i64 0, ptr %field5, align 8, !dbg !73
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !73
  store i64 0, ptr %field6, align 8, !dbg !73
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !73
  store i64 0, ptr %field7, align 8, !dbg !73
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !73
  store i64 1, ptr %field8, align 8, !dbg !73
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !73
  store i64 1, ptr %field9, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

define i1 @platform_capabilities_has_mmu(ptr %0) !dbg !74 {
entry:
  %caps = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %caps, align 8, !dbg !73
  %caps1 = load ptr, ptr %caps, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !75
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %has_mmu = load i64, ptr %field, align 8, !dbg !75
  %r.i1 = trunc i64 %has_mmu to i1, !dbg !75
  ret i1 %r.i1, !dbg !75
}

define i1 @platform_capabilities_has_threads(ptr %0) !dbg !76 {
entry:
  %caps = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %caps, align 8, !dbg !75
  %caps1 = load ptr, ptr %caps, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %has_threads = load i64, ptr %field, align 8, !dbg !77
  %r.i1 = trunc i64 %has_threads to i1, !dbg !77
  ret i1 %r.i1, !dbg !77
}

define i1 @platform_capabilities_has_filesystem(ptr %0) !dbg !78 {
entry:
  %caps = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %caps, align 8, !dbg !77
  %caps1 = load ptr, ptr %caps, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %has_filesystem = load i64, ptr %field, align 8, !dbg !79
  %r.i1 = trunc i64 %has_filesystem to i1, !dbg !79
  ret i1 %r.i1, !dbg !79
}

define i1 @platform_capabilities_has_networking(ptr %0) !dbg !80 {
entry:
  %caps = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %caps, align 8, !dbg !79
  %caps1 = load ptr, ptr %caps, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !81
  %has_networking = load i64, ptr %field, align 8, !dbg !81
  %r.i1 = trunc i64 %has_networking to i1, !dbg !81
  ret i1 %r.i1, !dbg !81
}

define i1 @platform_capabilities_has_heap(ptr %0) !dbg !82 {
entry:
  %caps = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %caps, align 8, !dbg !81
  %caps1 = load ptr, ptr %caps, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !83
  %has_heap = load i64, ptr %field, align 8, !dbg !83
  %r.i1 = trunc i64 %has_heap to i1, !dbg !83
  ret i1 %r.i1, !dbg !83
}

define i1 @platform_capabilities_has_timer(ptr %0) !dbg !84 {
entry:
  %caps = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %caps, align 8, !dbg !83
  %caps1 = load ptr, ptr %caps, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !85
  %has_timer = load i64, ptr %field, align 8, !dbg !85
  %r.i1 = trunc i64 %has_timer to i1, !dbg !85
  ret i1 %r.i1, !dbg !85
}

define i1 @platform_capabilities_has_floating_point(ptr %0) !dbg !86 {
entry:
  %caps = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %caps, align 8, !dbg !85
  %caps1 = load ptr, ptr %caps, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !87
  %has_floating_point = load i64, ptr %field, align 8, !dbg !87
  %r.i1 = trunc i64 %has_floating_point to i1, !dbg !87
  ret i1 %r.i1, !dbg !87
}

define i1 @platform_capabilities_has_atomics(ptr %0) !dbg !88 {
entry:
  %caps = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %caps, align 8, !dbg !87
  %caps1 = load ptr, ptr %caps, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !89
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !89
  %has_atomics = load i64, ptr %field, align 8, !dbg !89
  %r.i1 = trunc i64 %has_atomics to i1, !dbg !89
  ret i1 %r.i1, !dbg !89
}

define i64 @platform_capabilities_word_size(ptr %0) !dbg !90 {
entry:
  %caps = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %caps, align 8, !dbg !89
  %caps1 = load ptr, ptr %caps, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !91
  %word_size = load i64, ptr %field, align 8, !dbg !91
  ret i64 %word_size, !dbg !91
}

define i64 @platform_capabilities_max_memory(ptr %0) !dbg !92 {
entry:
  %caps = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %caps, align 8, !dbg !91
  %caps1 = load ptr, ptr %caps, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !93
  %max_memory = load i64, ptr %field, align 8, !dbg !93
  ret i64 %max_memory, !dbg !93
}

define i64 @platform_capabilities_stack_size(ptr %0) !dbg !94 {
entry:
  %caps = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %caps, align 8, !dbg !93
  %caps1 = load ptr, ptr %caps, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !95
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !95
  %stack_size = load i64, ptr %field, align 8, !dbg !95
  ret i64 %stack_size, !dbg !95
}

define i64 @runtime_profile_config_profile(ptr %0) !dbg !96 {
entry:
  %config = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %config, align 8, !dbg !95
  %config1 = load ptr, ptr %config, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !97
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !97
  %profile = load i64, ptr %field, align 8, !dbg !97
  ret i64 %profile, !dbg !97
}

define i64 @runtime_profile_config_platform(ptr %0) !dbg !98 {
entry:
  %config = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %config, align 8, !dbg !97
  %config1 = load ptr, ptr %config, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !99
  %platform = load i64, ptr %field, align 8, !dbg !99
  ret i64 %platform, !dbg !99
}

define i64 @runtime_profile_config_io_backend(ptr %0) !dbg !100 {
entry:
  %config = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %config, align 8, !dbg !99
  %config1 = load ptr, ptr %config, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !101
  %io_backend = load i64, ptr %field, align 8, !dbg !101
  ret i64 %io_backend, !dbg !101
}

define i64 @runtime_profile_config_panic_strategy(ptr %0) !dbg !102 {
entry:
  %config = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %config, align 8, !dbg !101
  %config1 = load ptr, ptr %config, align 8, !dbg !103
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !103
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !103
  %panic_strategy = load i64, ptr %field, align 8, !dbg !103
  ret i64 %panic_strategy, !dbg !103
}

define i64 @runtime_profile_config_alloc_layer_zero(ptr %0) !dbg !104 {
entry:
  %config = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %config, align 8, !dbg !103
  %config1 = load ptr, ptr %config, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !105
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !105
  %alloc_layer_zero = load i64, ptr %field, align 8, !dbg !105
  ret i64 %alloc_layer_zero, !dbg !105
}

define i64 @runtime_profile_config_executor_kind(ptr %0) !dbg !106 {
entry:
  %config = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %config, align 8, !dbg !105
  %config1 = load ptr, ptr %config, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !107
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !107
  %executor_kind = load i64, ptr %field, align 8, !dbg !107
  ret i64 %executor_kind, !dbg !107
}

define i1 @runtime_profile_config_debug_mode(ptr %0) !dbg !108 {
entry:
  %config = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %config, align 8, !dbg !107
  %config1 = load ptr, ptr %config, align 8, !dbg !109
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !109
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !109
  %debug_mode = load i64, ptr %field, align 8, !dbg !109
  %r.i1 = trunc i64 %debug_mode to i1, !dbg !109
  ret i1 %r.i1, !dbg !109
}

define i1 @runtime_profile_config_stack_canary_enabled(ptr %0) !dbg !110 {
entry:
  %config = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %config, align 8, !dbg !109
  %config1 = load ptr, ptr %config, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !111
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !111
  %enable_stack_canary = load i64, ptr %field, align 8, !dbg !111
  %r.i1 = trunc i64 %enable_stack_canary to i1, !dbg !111
  ret i1 %r.i1, !dbg !111
}

define i1 @runtime_profile_config_bounds_check_enabled(ptr %0) !dbg !112 {
entry:
  %config = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %config, align 8, !dbg !111
  %config1 = load ptr, ptr %config, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !113
  %enable_bounds_check = load i64, ptr %field, align 8, !dbg !113
  %r.i1 = trunc i64 %enable_bounds_check to i1, !dbg !113
  ret i1 %r.i1, !dbg !113
}

define i1 @runtime_profile_config_has_mmu(ptr %0) !dbg !114 {
entry:
  %config = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %config, align 8, !dbg !113
  %config1 = load ptr, ptr %config, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !115
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !115
  %capabilities = load i64, ptr %field, align 8, !dbg !115
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !115
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !115
  %has_mmu = load i64, ptr %field3, align 8, !dbg !115
  %r.i1 = trunc i64 %has_mmu to i1, !dbg !115
  ret i1 %r.i1, !dbg !115
}

define i1 @runtime_profile_config_has_threads(ptr %0) !dbg !116 {
entry:
  %config = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %config, align 8, !dbg !115
  %config1 = load ptr, ptr %config, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !117
  %capabilities = load i64, ptr %field, align 8, !dbg !117
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !117
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !117
  %has_threads = load i64, ptr %field3, align 8, !dbg !117
  %r.i1 = trunc i64 %has_threads to i1, !dbg !117
  ret i1 %r.i1, !dbg !117
}

define i1 @runtime_profile_config_has_filesystem(ptr %0) !dbg !118 {
entry:
  %config = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %config, align 8, !dbg !117
  %config1 = load ptr, ptr %config, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !119
  %capabilities = load i64, ptr %field, align 8, !dbg !119
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !119
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !119
  %has_filesystem = load i64, ptr %field3, align 8, !dbg !119
  %r.i1 = trunc i64 %has_filesystem to i1, !dbg !119
  ret i1 %r.i1, !dbg !119
}

define i1 @runtime_profile_config_has_networking(ptr %0) !dbg !120 {
entry:
  %config = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %config, align 8, !dbg !119
  %config1 = load ptr, ptr %config, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !121
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !121
  %capabilities = load i64, ptr %field, align 8, !dbg !121
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !121
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !121
  %has_networking = load i64, ptr %field3, align 8, !dbg !121
  %r.i1 = trunc i64 %has_networking to i1, !dbg !121
  ret i1 %r.i1, !dbg !121
}

define i1 @runtime_profile_config_has_heap(ptr %0) !dbg !122 {
entry:
  %config = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %config, align 8, !dbg !121
  %config1 = load ptr, ptr %config, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !123
  %capabilities = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 4, !dbg !123
  %has_heap = load i64, ptr %field3, align 8, !dbg !123
  %r.i1 = trunc i64 %has_heap to i1, !dbg !123
  ret i1 %r.i1, !dbg !123
}

define i1 @runtime_profile_config_has_timer(ptr %0) !dbg !124 {
entry:
  %config = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %config, align 8, !dbg !123
  %config1 = load ptr, ptr %config, align 8, !dbg !125
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !125
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !125
  %capabilities = load i64, ptr %field, align 8, !dbg !125
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !125
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 5, !dbg !125
  %has_timer = load i64, ptr %field3, align 8, !dbg !125
  %r.i1 = trunc i64 %has_timer to i1, !dbg !125
  ret i1 %r.i1, !dbg !125
}

define i1 @runtime_profile_config_has_floating_point(ptr %0) !dbg !126 {
entry:
  %config = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %config, align 8, !dbg !125
  %config1 = load ptr, ptr %config, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !127
  %capabilities = load i64, ptr %field, align 8, !dbg !127
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !127
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 6, !dbg !127
  %has_floating_point = load i64, ptr %field3, align 8, !dbg !127
  %r.i1 = trunc i64 %has_floating_point to i1, !dbg !127
  ret i1 %r.i1, !dbg !127
}

define i1 @runtime_profile_config_has_atomics(ptr %0) !dbg !128 {
entry:
  %config = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %config, align 8, !dbg !127
  %config1 = load ptr, ptr %config, align 8, !dbg !129
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !129
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !129
  %capabilities = load i64, ptr %field, align 8, !dbg !129
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !129
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 7, !dbg !129
  %has_atomics = load i64, ptr %field3, align 8, !dbg !129
  %r.i1 = trunc i64 %has_atomics to i1, !dbg !129
  ret i1 %r.i1, !dbg !129
}

define i64 @runtime_profile_config_word_size(ptr %0) !dbg !130 {
entry:
  %config = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %config, align 8, !dbg !129
  %config1 = load ptr, ptr %config, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !131
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !131
  %capabilities = load i64, ptr %field, align 8, !dbg !131
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !131
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 8, !dbg !131
  %word_size = load i64, ptr %field3, align 8, !dbg !131
  ret i64 %word_size, !dbg !131
}

define i64 @runtime_profile_config_max_memory(ptr %0) !dbg !132 {
entry:
  %config = alloca ptr, align 8, !dbg !131
  store ptr %0, ptr %config, align 8, !dbg !131
  %config1 = load ptr, ptr %config, align 8, !dbg !133
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !133
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !133
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !133
  %capabilities = load i64, ptr %field, align 8, !dbg !133
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !133
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 9, !dbg !133
  %max_memory = load i64, ptr %field3, align 8, !dbg !133
  ret i64 %max_memory, !dbg !133
}

define i64 @runtime_profile_config_stack_size(ptr %0) !dbg !134 {
entry:
  %config = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %config, align 8, !dbg !133
  %config1 = load ptr, ptr %config, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !135
  %capabilities = load i64, ptr %field, align 8, !dbg !135
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !135
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 10, !dbg !135
  %stack_size = load i64, ptr %field3, align 8, !dbg !135
  ret i64 %stack_size, !dbg !135
}

define void @runtime_profile_config_set_alloc_layer_zero(ptr %0, i64 %1) !dbg !136 {
entry:
  %config = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %config, align 8, !dbg !135
  %value = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %value, align 8, !dbg !135
  %value1 = load i64, ptr %value, align 8, !dbg !137
  %config2 = load ptr, ptr %config, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !137
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !137
  store i64 %value1, ptr %field, align 8, !dbg !137
  ret void, !dbg !137
}

define void @runtime_profile_config_set_threads(ptr %0, i1 %1) !dbg !138 {
entry:
  %config = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %config, align 8, !dbg !137
  %enabled = alloca i64, align 8, !dbg !137
  %p.i64 = zext i1 %1 to i64, !dbg !137
  store i64 %p.i64, ptr %enabled, align 8, !dbg !137
  %enabled1 = load i64, ptr %enabled, align 8, !dbg !139
  %config2 = load ptr, ptr %config, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !139
  %capabilities = load i64, ptr %field, align 8, !dbg !139
  %s.ptr3 = inttoptr i64 %capabilities to ptr, !dbg !139
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !139
  %has_threads = load i64, ptr %field4, align 8, !dbg !139
  ret void, !dbg !139
}

define void @runtime_profile_config_set_floating_point(ptr %0, i1 %1) !dbg !140 {
entry:
  %config = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %config, align 8, !dbg !139
  %enabled = alloca i64, align 8, !dbg !139
  %p.i64 = zext i1 %1 to i64, !dbg !139
  store i64 %p.i64, ptr %enabled, align 8, !dbg !139
  %enabled1 = load i64, ptr %enabled, align 8, !dbg !141
  %config2 = load ptr, ptr %config, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !141
  %capabilities = load i64, ptr %field, align 8, !dbg !141
  %s.ptr3 = inttoptr i64 %capabilities to ptr, !dbg !141
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !141
  %has_floating_point = load i64, ptr %field4, align 8, !dbg !141
  ret void, !dbg !141
}

define internal void @apply_bare_profile(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !142 {
entry:
  %cfg = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %cfg, align 8, !dbg !141
  %plat = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %plat, align 8, !dbg !141
  %cap_name = alloca ptr, align 8, !dbg !141
  store ptr %2, ptr %cap_name, align 8, !dbg !141
  %exec = alloca i64, align 8, !dbg !141
  store i64 %3, ptr %exec, align 8, !dbg !141
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !143
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !143
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  store i64 1, ptr %field, align 8, !dbg !143
  %plat2 = load i64, ptr %plat, align 8, !dbg !144
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !144
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !144
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !144
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !144
  store i64 %plat2, ptr %field6, align 8, !dbg !144
  %cap_name7 = load ptr, ptr %cap_name, align 8, !dbg !145
  %v.i648 = ptrtoint ptr %cap_name7 to i64, !dbg !145
  %a.ptr = inttoptr i64 %v.i648 to ptr, !dbg !145
  %call = call ptr @runtime_capabilities_for_platform(ptr %a.ptr), !dbg !145
  %r.i64 = ptrtoint ptr %call to i64, !dbg !145
  %cfg9 = load ptr, ptr %cfg, align 8, !dbg !145
  %v.i6410 = ptrtoint ptr %cfg9 to i64, !dbg !145
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !145
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !145
  store i64 %r.i64, ptr %field12, align 8, !dbg !145
  %cfg13 = load ptr, ptr %cfg, align 8, !dbg !146
  %v.i6414 = ptrtoint ptr %cfg13 to i64, !dbg !146
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !146
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !146
  store i64 2, ptr %field16, align 8, !dbg !146
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !147
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !147
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !147
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !147
  store i64 3, ptr %field20, align 8, !dbg !147
  %cfg21 = load ptr, ptr %cfg, align 8, !dbg !148
  %v.i6422 = ptrtoint ptr %cfg21 to i64, !dbg !148
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !148
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !148
  store i64 1, ptr %field24, align 8, !dbg !148
  %exec25 = load i64, ptr %exec, align 8, !dbg !149
  %cfg26 = load ptr, ptr %cfg, align 8, !dbg !149
  %v.i6427 = ptrtoint ptr %cfg26 to i64, !dbg !149
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !149
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !149
  store i64 %exec25, ptr %field29, align 8, !dbg !149
  %cfg30 = load ptr, ptr %cfg, align 8, !dbg !150
  %v.i6431 = ptrtoint ptr %cfg30 to i64, !dbg !150
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !150
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 8, !dbg !150
  store i64 1, ptr %field33, align 8, !dbg !150
  ret void, !dbg !150
}

define internal void @apply_wasm_profile(ptr %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !151 {
entry:
  %cfg = alloca ptr, align 8, !dbg !150
  store ptr %0, ptr %cfg, align 8, !dbg !150
  %plat = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %plat, align 8, !dbg !150
  %cap_name = alloca ptr, align 8, !dbg !150
  store ptr %2, ptr %cap_name, align 8, !dbg !150
  %io = alloca i64, align 8, !dbg !150
  store i64 %3, ptr %io, align 8, !dbg !150
  %exec = alloca i64, align 8, !dbg !150
  store i64 %4, ptr %exec, align 8, !dbg !150
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !152
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !152
  store i64 2, ptr %field, align 8, !dbg !152
  %plat2 = load i64, ptr %plat, align 8, !dbg !153
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !153
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !153
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !153
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !153
  store i64 %plat2, ptr %field6, align 8, !dbg !153
  %cap_name7 = load ptr, ptr %cap_name, align 8, !dbg !154
  %v.i648 = ptrtoint ptr %cap_name7 to i64, !dbg !154
  %a.ptr = inttoptr i64 %v.i648 to ptr, !dbg !154
  %call = call ptr @runtime_capabilities_for_platform(ptr %a.ptr), !dbg !154
  %r.i64 = ptrtoint ptr %call to i64, !dbg !154
  %cfg9 = load ptr, ptr %cfg, align 8, !dbg !154
  %v.i6410 = ptrtoint ptr %cfg9 to i64, !dbg !154
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !154
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !154
  store i64 %r.i64, ptr %field12, align 8, !dbg !154
  %io13 = load i64, ptr %io, align 8, !dbg !155
  %cfg14 = load ptr, ptr %cfg, align 8, !dbg !155
  %v.i6415 = ptrtoint ptr %cfg14 to i64, !dbg !155
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !155
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !155
  store i64 %io13, ptr %field17, align 8, !dbg !155
  %cfg18 = load ptr, ptr %cfg, align 8, !dbg !156
  %v.i6419 = ptrtoint ptr %cfg18 to i64, !dbg !156
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !156
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !156
  store i64 2, ptr %field21, align 8, !dbg !156
  %cfg22 = load ptr, ptr %cfg, align 8, !dbg !157
  %v.i6423 = ptrtoint ptr %cfg22 to i64, !dbg !157
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !157
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 5, !dbg !157
  store i64 2, ptr %field25, align 8, !dbg !157
  %exec26 = load i64, ptr %exec, align 8, !dbg !158
  %cfg27 = load ptr, ptr %cfg, align 8, !dbg !158
  %v.i6428 = ptrtoint ptr %cfg27 to i64, !dbg !158
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !158
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 6, !dbg !158
  store i64 %exec26, ptr %field30, align 8, !dbg !158
  ret void, !dbg !158
}

define internal void @apply_rtos_profile(ptr %0, i64 %1, ptr %2) !dbg !159 {
entry:
  %cfg = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %cfg, align 8, !dbg !158
  %plat = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %plat, align 8, !dbg !158
  %cap_name = alloca ptr, align 8, !dbg !158
  store ptr %2, ptr %cap_name, align 8, !dbg !158
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !160
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !160
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !160
  store i64 3, ptr %field, align 8, !dbg !160
  %plat2 = load i64, ptr %plat, align 8, !dbg !161
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !161
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !161
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !161
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !161
  store i64 %plat2, ptr %field6, align 8, !dbg !161
  %cap_name7 = load ptr, ptr %cap_name, align 8, !dbg !162
  %v.i648 = ptrtoint ptr %cap_name7 to i64, !dbg !162
  %a.ptr = inttoptr i64 %v.i648 to ptr, !dbg !162
  %call = call ptr @runtime_capabilities_for_platform(ptr %a.ptr), !dbg !162
  %r.i64 = ptrtoint ptr %call to i64, !dbg !162
  %cfg9 = load ptr, ptr %cfg, align 8, !dbg !162
  %v.i6410 = ptrtoint ptr %cfg9 to i64, !dbg !162
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !162
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !162
  store i64 %r.i64, ptr %field12, align 8, !dbg !162
  %cfg13 = load ptr, ptr %cfg, align 8, !dbg !163
  %v.i6414 = ptrtoint ptr %cfg13 to i64, !dbg !163
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !163
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !163
  store i64 1, ptr %field16, align 8, !dbg !163
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !164
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !164
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !164
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !164
  store i64 3, ptr %field20, align 8, !dbg !164
  %cfg21 = load ptr, ptr %cfg, align 8, !dbg !165
  %v.i6422 = ptrtoint ptr %cfg21 to i64, !dbg !165
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !165
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !165
  store i64 1, ptr %field24, align 8, !dbg !165
  %cfg25 = load ptr, ptr %cfg, align 8, !dbg !166
  %v.i6426 = ptrtoint ptr %cfg25 to i64, !dbg !166
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !166
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 6, !dbg !166
  store i64 3, ptr %field28, align 8, !dbg !166
  ret void, !dbg !166
}

define ptr @runtime_profile_for_target(ptr %0) !dbg !167 {
entry:
  %target_name = alloca ptr, align 8, !dbg !166
  store ptr %0, ptr %target_name, align 8, !dbg !166
  %cfg = alloca ptr, align 8, !dbg !170
  %call = call ptr @new_runtime_profile_config(), !dbg !170
  %r.i64 = ptrtoint ptr %call to i64, !dbg !170
  store i64 %r.i64, ptr %cfg, align 8, !dbg !170
    #dbg_declare(ptr %cfg, !169, !DIExpression(), !171)
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !170
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !170
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !170
  %cond = trunc i64 %streq to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

then:                                             ; preds = %entry
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !172
  %v.i643 = ptrtoint ptr %cfg2 to i64, !dbg !172
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !172
  ret ptr %ret.ptr, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %target_name4 = load ptr, ptr %target_name, align 8, !dbg !172
  %v.i645 = ptrtoint ptr %target_name4 to i64, !dbg !172
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !172
  %cond7 = trunc i64 %streq6 to i1, !dbg !172
  br i1 %cond7, label %then8, label %else9, !dbg !172

then8:                                            ; preds = %merge
  %cfg11 = load ptr, ptr %cfg, align 8, !dbg !173
  %v.i6412 = ptrtoint ptr %cfg11 to i64, !dbg !173
  %ret.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !173
  ret ptr %ret.ptr13, !dbg !173

else9:                                            ; preds = %merge
  br label %merge10, !dbg !173

merge10:                                          ; preds = %else9
  %target_name14 = load ptr, ptr %target_name, align 8, !dbg !173
  %v.i6415 = ptrtoint ptr %target_name14 to i64, !dbg !173
  %streq16 = call i64 @str_eq(i64 %v.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !173
  %cond17 = trunc i64 %streq16 to i1, !dbg !173
  br i1 %cond17, label %then18, label %else19, !dbg !173

then18:                                           ; preds = %merge10
  %cfg21 = load ptr, ptr %cfg, align 8, !dbg !174
  %v.i6422 = ptrtoint ptr %cfg21 to i64, !dbg !174
  %s.ptr = inttoptr i64 %v.i6422 to ptr, !dbg !174
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !174
  store i64 1, ptr %field, align 8, !dbg !174
  %call23 = call ptr @runtime_capabilities_for_platform(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !175
  %r.i6424 = ptrtoint ptr %call23 to i64, !dbg !175
  %cfg25 = load ptr, ptr %cfg, align 8, !dbg !175
  %v.i6426 = ptrtoint ptr %cfg25 to i64, !dbg !175
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !175
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !175
  store i64 %r.i6424, ptr %field28, align 8, !dbg !175
  %cfg29 = load ptr, ptr %cfg, align 8, !dbg !176
  %v.i6430 = ptrtoint ptr %cfg29 to i64, !dbg !176
  %ret.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !176
  ret ptr %ret.ptr31, !dbg !176

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !176

merge20:                                          ; preds = %else19
  %target_name32 = load ptr, ptr %target_name, align 8, !dbg !176
  %v.i6433 = ptrtoint ptr %target_name32 to i64, !dbg !176
  %streq34 = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !176
  %cond35 = trunc i64 %streq34 to i1, !dbg !176
  br i1 %cond35, label %then36, label %else37, !dbg !176

then36:                                           ; preds = %merge20
  %cfg39 = load ptr, ptr %cfg, align 8, !dbg !177
  %v.i6440 = ptrtoint ptr %cfg39 to i64, !dbg !177
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !177
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !177
  store i64 1, ptr %field42, align 8, !dbg !177
  %call43 = call ptr @runtime_capabilities_for_platform(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !178
  %r.i6444 = ptrtoint ptr %call43 to i64, !dbg !178
  %cfg45 = load ptr, ptr %cfg, align 8, !dbg !178
  %v.i6446 = ptrtoint ptr %cfg45 to i64, !dbg !178
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !178
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !178
  store i64 %r.i6444, ptr %field48, align 8, !dbg !178
  %cfg49 = load ptr, ptr %cfg, align 8, !dbg !179
  %v.i6450 = ptrtoint ptr %cfg49 to i64, !dbg !179
  %ret.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !179
  ret ptr %ret.ptr51, !dbg !179

else37:                                           ; preds = %merge20
  br label %merge38, !dbg !179

merge38:                                          ; preds = %else37
  %target_name52 = load ptr, ptr %target_name, align 8, !dbg !179
  %v.i6453 = ptrtoint ptr %target_name52 to i64, !dbg !179
  %streq54 = call i64 @str_eq(i64 %v.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !179
  %cond55 = trunc i64 %streq54 to i1, !dbg !179
  br i1 %cond55, label %then56, label %else57, !dbg !179

then56:                                           ; preds = %merge38
  %cfg59 = load ptr, ptr %cfg, align 8, !dbg !179
  %v.i6460 = ptrtoint ptr %cfg59 to i64, !dbg !179
  %a.ptr = inttoptr i64 %v.i6460 to ptr, !dbg !179
  call void @apply_bare_profile(ptr %a.ptr, ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !179
  %cfg61 = load ptr, ptr %cfg, align 8, !dbg !180
  %v.i6462 = ptrtoint ptr %cfg61 to i64, !dbg !180
  %ret.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !180
  ret ptr %ret.ptr63, !dbg !180

else57:                                           ; preds = %merge38
  br label %merge58, !dbg !180

merge58:                                          ; preds = %else57
  %target_name64 = load ptr, ptr %target_name, align 8, !dbg !180
  %v.i6465 = ptrtoint ptr %target_name64 to i64, !dbg !180
  %streq66 = call i64 @str_eq(i64 %v.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !180
  %cond67 = trunc i64 %streq66 to i1, !dbg !180
  br i1 %cond67, label %then68, label %else69, !dbg !180

then68:                                           ; preds = %merge58
  %cfg71 = load ptr, ptr %cfg, align 8, !dbg !180
  %v.i6472 = ptrtoint ptr %cfg71 to i64, !dbg !180
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !180
  call void @apply_bare_profile(ptr %a.ptr73, ptr inttoptr (i64 3 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !180
  %cfg74 = load ptr, ptr %cfg, align 8, !dbg !181
  %v.i6475 = ptrtoint ptr %cfg74 to i64, !dbg !181
  %ret.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !181
  ret ptr %ret.ptr76, !dbg !181

else69:                                           ; preds = %merge58
  br label %merge70, !dbg !181

merge70:                                          ; preds = %else69
  %target_name77 = load ptr, ptr %target_name, align 8, !dbg !181
  %v.i6478 = ptrtoint ptr %target_name77 to i64, !dbg !181
  %streq79 = call i64 @str_eq(i64 %v.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !181
  %cond80 = trunc i64 %streq79 to i1, !dbg !181
  br i1 %cond80, label %then81, label %else82, !dbg !181

then81:                                           ; preds = %merge70
  %cfg84 = load ptr, ptr %cfg, align 8, !dbg !182
  %v.i6485 = ptrtoint ptr %cfg84 to i64, !dbg !182
  %s.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !182
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !182
  store i64 1, ptr %field87, align 8, !dbg !182
  %cfg88 = load ptr, ptr %cfg, align 8, !dbg !183
  %v.i6489 = ptrtoint ptr %cfg88 to i64, !dbg !183
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !183
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 1, !dbg !183
  store i64 5, ptr %field91, align 8, !dbg !183
  %call92 = call ptr @runtime_capabilities_for_platform(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !184
  %r.i6493 = ptrtoint ptr %call92 to i64, !dbg !184
  %cfg94 = load ptr, ptr %cfg, align 8, !dbg !184
  %v.i6495 = ptrtoint ptr %cfg94 to i64, !dbg !184
  %s.ptr96 = inttoptr i64 %v.i6495 to ptr, !dbg !184
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 2, !dbg !184
  store i64 %r.i6493, ptr %field97, align 8, !dbg !184
  %cfg98 = load ptr, ptr %cfg, align 8, !dbg !185
  %v.i6499 = ptrtoint ptr %cfg98 to i64, !dbg !185
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !185
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 3, !dbg !185
  store i64 2, ptr %field101, align 8, !dbg !185
  %cfg102 = load ptr, ptr %cfg, align 8, !dbg !186
  %v.i64103 = ptrtoint ptr %cfg102 to i64, !dbg !186
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !186
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 4, !dbg !186
  store i64 4, ptr %field105, align 8, !dbg !186
  %cfg106 = load ptr, ptr %cfg, align 8, !dbg !187
  %v.i64107 = ptrtoint ptr %cfg106 to i64, !dbg !187
  %s.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !187
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 5, !dbg !187
  store i64 1, ptr %field109, align 8, !dbg !187
  %cfg110 = load ptr, ptr %cfg, align 8, !dbg !188
  %v.i64111 = ptrtoint ptr %cfg110 to i64, !dbg !188
  %s.ptr112 = inttoptr i64 %v.i64111 to ptr, !dbg !188
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 6, !dbg !188
  store i64 4, ptr %field113, align 8, !dbg !188
  %cfg114 = load ptr, ptr %cfg, align 8, !dbg !189
  %v.i64115 = ptrtoint ptr %cfg114 to i64, !dbg !189
  %s.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !189
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 8, !dbg !189
  store i64 0, ptr %field117, align 8, !dbg !189
  %cfg118 = load ptr, ptr %cfg, align 8, !dbg !190
  %v.i64119 = ptrtoint ptr %cfg118 to i64, !dbg !190
  %s.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !190
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 9, !dbg !190
  store i64 0, ptr %field121, align 8, !dbg !190
  %cfg122 = load ptr, ptr %cfg, align 8, !dbg !191
  %v.i64123 = ptrtoint ptr %cfg122 to i64, !dbg !191
  %ret.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !191
  ret ptr %ret.ptr124, !dbg !191

else82:                                           ; preds = %merge70
  br label %merge83, !dbg !191

merge83:                                          ; preds = %else82
  %target_name125 = load ptr, ptr %target_name, align 8, !dbg !191
  %v.i64126 = ptrtoint ptr %target_name125 to i64, !dbg !191
  %streq127 = call i64 @str_eq(i64 %v.i64126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !191
  %cond128 = trunc i64 %streq127 to i1, !dbg !191
  br i1 %cond128, label %then129, label %else130, !dbg !191

then129:                                          ; preds = %merge83
  %cfg132 = load ptr, ptr %cfg, align 8, !dbg !191
  %v.i64133 = ptrtoint ptr %cfg132 to i64, !dbg !191
  %a.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !191
  call void @apply_bare_profile(ptr %a.ptr134, ptr inttoptr (i64 4 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !191
  %cfg135 = load ptr, ptr %cfg, align 8, !dbg !192
  %v.i64136 = ptrtoint ptr %cfg135 to i64, !dbg !192
  %ret.ptr137 = inttoptr i64 %v.i64136 to ptr, !dbg !192
  ret ptr %ret.ptr137, !dbg !192

else130:                                          ; preds = %merge83
  br label %merge131, !dbg !192

merge131:                                         ; preds = %else130
  %target_name138 = load ptr, ptr %target_name, align 8, !dbg !192
  %v.i64139 = ptrtoint ptr %target_name138 to i64, !dbg !192
  %streq140 = call i64 @str_eq(i64 %v.i64139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !192
  %cond141 = trunc i64 %streq140 to i1, !dbg !192
  br i1 %cond141, label %then142, label %else143, !dbg !192

then142:                                          ; preds = %merge131
  %cfg145 = load ptr, ptr %cfg, align 8, !dbg !192
  %v.i64146 = ptrtoint ptr %cfg145 to i64, !dbg !192
  %a.ptr147 = inttoptr i64 %v.i64146 to ptr, !dbg !192
  call void @apply_bare_profile(ptr %a.ptr147, ptr inttoptr (i64 4 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), i64 3), !dbg !192
  %cfg148 = load ptr, ptr %cfg, align 8, !dbg !193
  %v.i64149 = ptrtoint ptr %cfg148 to i64, !dbg !193
  %ret.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !193
  ret ptr %ret.ptr150, !dbg !193

else143:                                          ; preds = %merge131
  br label %merge144, !dbg !193

merge144:                                         ; preds = %else143
  %target_name151 = load ptr, ptr %target_name, align 8, !dbg !193
  %v.i64152 = ptrtoint ptr %target_name151 to i64, !dbg !193
  %streq153 = call i64 @str_eq(i64 %v.i64152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !193
  %cond154 = trunc i64 %streq153 to i1, !dbg !193
  br i1 %cond154, label %then155, label %else156, !dbg !193

then155:                                          ; preds = %merge144
  %cfg158 = load ptr, ptr %cfg, align 8, !dbg !193
  %v.i64159 = ptrtoint ptr %cfg158 to i64, !dbg !193
  %a.ptr160 = inttoptr i64 %v.i64159 to ptr, !dbg !193
  call void @apply_wasm_profile(ptr %a.ptr160, ptr inttoptr (i64 6 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 4 to ptr), i64 2), !dbg !193
  %cfg161 = load ptr, ptr %cfg, align 8, !dbg !194
  %v.i64162 = ptrtoint ptr %cfg161 to i64, !dbg !194
  %ret.ptr163 = inttoptr i64 %v.i64162 to ptr, !dbg !194
  ret ptr %ret.ptr163, !dbg !194

else156:                                          ; preds = %merge144
  br label %merge157, !dbg !194

merge157:                                         ; preds = %else156
  %target_name164 = load ptr, ptr %target_name, align 8, !dbg !194
  %v.i64165 = ptrtoint ptr %target_name164 to i64, !dbg !194
  %streq166 = call i64 @str_eq(i64 %v.i64165, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !194
  %cond167 = trunc i64 %streq166 to i1, !dbg !194
  br i1 %cond167, label %then168, label %else169, !dbg !194

then168:                                          ; preds = %merge157
  %cfg171 = load ptr, ptr %cfg, align 8, !dbg !194
  %v.i64172 = ptrtoint ptr %cfg171 to i64, !dbg !194
  %a.ptr173 = inttoptr i64 %v.i64172 to ptr, !dbg !194
  call void @apply_wasm_profile(ptr %a.ptr173, ptr inttoptr (i64 7 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 3 to ptr), i64 2), !dbg !194
  %cfg174 = load ptr, ptr %cfg, align 8, !dbg !195
  %v.i64175 = ptrtoint ptr %cfg174 to i64, !dbg !195
  %ret.ptr176 = inttoptr i64 %v.i64175 to ptr, !dbg !195
  ret ptr %ret.ptr176, !dbg !195

else169:                                          ; preds = %merge157
  br label %merge170, !dbg !195

merge170:                                         ; preds = %else169
  %target_name177 = load ptr, ptr %target_name, align 8, !dbg !195
  %v.i64178 = ptrtoint ptr %target_name177 to i64, !dbg !195
  %streq179 = call i64 @str_eq(i64 %v.i64178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !195
  %cond180 = trunc i64 %streq179 to i1, !dbg !195
  br i1 %cond180, label %then181, label %else182, !dbg !195

then181:                                          ; preds = %merge170
  %cfg184 = load ptr, ptr %cfg, align 8, !dbg !195
  %v.i64185 = ptrtoint ptr %cfg184 to i64, !dbg !195
  %a.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !195
  call void @apply_rtos_profile(ptr %a.ptr186, ptr inttoptr (i64 8 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !195
  %cfg187 = load ptr, ptr %cfg, align 8, !dbg !196
  %v.i64188 = ptrtoint ptr %cfg187 to i64, !dbg !196
  %ret.ptr189 = inttoptr i64 %v.i64188 to ptr, !dbg !196
  ret ptr %ret.ptr189, !dbg !196

else182:                                          ; preds = %merge170
  br label %merge183, !dbg !196

merge183:                                         ; preds = %else182
  %target_name190 = load ptr, ptr %target_name, align 8, !dbg !196
  %v.i64191 = ptrtoint ptr %target_name190 to i64, !dbg !196
  %streq192 = call i64 @str_eq(i64 %v.i64191, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !196
  %cond193 = trunc i64 %streq192 to i1, !dbg !196
  br i1 %cond193, label %then194, label %else195, !dbg !196

then194:                                          ; preds = %merge183
  %cfg197 = load ptr, ptr %cfg, align 8, !dbg !196
  %v.i64198 = ptrtoint ptr %cfg197 to i64, !dbg !196
  %a.ptr199 = inttoptr i64 %v.i64198 to ptr, !dbg !196
  call void @apply_rtos_profile(ptr %a.ptr199, ptr inttoptr (i64 9 to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !196
  %cfg200 = load ptr, ptr %cfg, align 8, !dbg !197
  %v.i64201 = ptrtoint ptr %cfg200 to i64, !dbg !197
  %ret.ptr202 = inttoptr i64 %v.i64201 to ptr, !dbg !197
  ret ptr %ret.ptr202, !dbg !197

else195:                                          ; preds = %merge183
  br label %merge196, !dbg !197

merge196:                                         ; preds = %else195
  %cfg203 = load ptr, ptr %cfg, align 8, !dbg !198
  %v.i64204 = ptrtoint ptr %cfg203 to i64, !dbg !198
  %s.ptr205 = inttoptr i64 %v.i64204 to ptr, !dbg !198
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 2, !dbg !198
  %capabilities = load i64, ptr %field206, align 8, !dbg !198
  %s.ptr207 = inttoptr i64 %capabilities to ptr, !dbg !198
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 9, !dbg !198
  %max_memory = load i64, ptr %field208, align 8, !dbg !198
  %cfg209 = load ptr, ptr %cfg, align 8, !dbg !199
  %v.i64210 = ptrtoint ptr %cfg209 to i64, !dbg !199
  %ret.ptr211 = inttoptr i64 %v.i64210 to ptr, !dbg !199
  ret ptr %ret.ptr211, !dbg !199
}

define ptr @runtime_validate_profile(ptr %0) !dbg !200 {
entry:
  %config = alloca ptr, align 8, !dbg !199
  store ptr %0, ptr %config, align 8, !dbg !199
  %config1 = load ptr, ptr %config, align 8, !dbg !199
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !199
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !199
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !199
  %capabilities = load i64, ptr %field, align 8, !dbg !199
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !199
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 9, !dbg !199
  %max_memory = load i64, ptr %field3, align 8, !dbg !199
  %lt = icmp slt i64 %max_memory, 0, !dbg !199
  %lt.i64 = zext i1 %lt to i64, !dbg !199
  %cond = trunc i64 %lt.i64 to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !205

else:                                             ; preds = %entry
  br label %merge, !dbg !205

merge:                                            ; preds = %else
  %config4 = load ptr, ptr %config, align 8, !dbg !205
  %v.i645 = ptrtoint ptr %config4 to i64, !dbg !205
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !205
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !205
  %capabilities8 = load i64, ptr %field7, align 8, !dbg !205
  %s.ptr9 = inttoptr i64 %capabilities8 to ptr, !dbg !205
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !205
  %has_threads = load i64, ptr %field10, align 8, !dbg !205
  %cond11 = trunc i64 %has_threads to i1, !dbg !205
  br i1 %cond11, label %then12, label %else13, !dbg !205

then12:                                           ; preds = %merge
  %config15 = load ptr, ptr %config, align 8, !dbg !206
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !206
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !206
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !206
  %profile = load i64, ptr %field18, align 8, !dbg !206
  %a.ptr = inttoptr i64 %profile to ptr, !dbg !206
  %call = call ptr @runtime_profile_name(ptr %a.ptr), !dbg !206
  %r.i64 = ptrtoint ptr %call to i64, !dbg !206
  %pn = alloca i64, align 8, !dbg !206
  store i64 %r.i64, ptr %pn, align 8, !dbg !206
    #dbg_declare(ptr %pn, !202, !DIExpression(), !207)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !206
  %cond19 = trunc i64 %streq to i1, !dbg !206
  br i1 %cond19, label %then20, label %else21, !dbg !206

else13:                                           ; preds = %merge
  br label %merge14, !dbg !208

merge14:                                          ; preds = %else13, %merge22
  %ifval = phi i64 [ 0, %merge22 ], [ 0, %else13 ], !dbg !208
  %config23 = load ptr, ptr %config, align 8, !dbg !209
  %v.i6424 = ptrtoint ptr %config23 to i64, !dbg !209
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !209
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !209
  %profile27 = load i64, ptr %field26, align 8, !dbg !209
  %a.ptr28 = inttoptr i64 %profile27 to ptr, !dbg !209
  %call29 = call ptr @runtime_profile_name(ptr %a.ptr28), !dbg !209
  %r.i6430 = ptrtoint ptr %call29 to i64, !dbg !209
  %pn2 = alloca i64, align 8, !dbg !209
  store i64 %r.i6430, ptr %pn2, align 8, !dbg !209
    #dbg_declare(ptr %pn2, !203, !DIExpression(), !210)
  %streq31 = call i64 @str_eq(i64 %r.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !209
  %cond32 = trunc i64 %streq31 to i1, !dbg !209
  br i1 %cond32, label %then33, label %else34, !dbg !209

then20:                                           ; preds = %then12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !208

else21:                                           ; preds = %then12
  br label %merge22, !dbg !208

merge22:                                          ; preds = %else21
  br label %merge14, !dbg !208

then33:                                           ; preds = %merge14
  %config36 = load ptr, ptr %config, align 8, !dbg !209
  %v.i6437 = ptrtoint ptr %config36 to i64, !dbg !209
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !209
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !209
  %alloc_layer_zero = load i64, ptr %field39, align 8, !dbg !209
  %eq = icmp eq i64 %alloc_layer_zero, 2, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %not.cmp = icmp eq i64 %eq.i64, 0, !dbg !209
  %not = zext i1 %not.cmp to i64, !dbg !209
  %cond40 = trunc i64 %not to i1, !dbg !209
  br i1 %cond40, label %then41, label %else42, !dbg !209

else34:                                           ; preds = %merge14
  br label %merge35, !dbg !211

merge35:                                          ; preds = %else34, %merge43
  %ifval44 = phi i64 [ 0, %merge43 ], [ 0, %else34 ], !dbg !211
  %config45 = load ptr, ptr %config, align 8, !dbg !212
  %v.i6446 = ptrtoint ptr %config45 to i64, !dbg !212
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !212
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !212
  %platform = load i64, ptr %field48, align 8, !dbg !212
  %a.ptr49 = inttoptr i64 %platform to ptr, !dbg !212
  %call50 = call ptr @runtime_platform_name(ptr %a.ptr49), !dbg !212
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !212
  %plat = alloca i64, align 8, !dbg !212
  store i64 %r.i6451, ptr %plat, align 8, !dbg !212
    #dbg_declare(ptr %plat, !204, !DIExpression(), !213)
  %streq52 = call i64 @str_eq(i64 %r.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !212
  %cond53 = trunc i64 %streq52 to i1, !dbg !212
  br i1 %cond53, label %then54, label %else55, !dbg !212

then41:                                           ; preds = %then33
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !211

else42:                                           ; preds = %then33
  br label %merge43, !dbg !211

merge43:                                          ; preds = %else42
  br label %merge35, !dbg !211

then54:                                           ; preds = %merge35
  %config57 = load ptr, ptr %config, align 8, !dbg !212
  %v.i6458 = ptrtoint ptr %config57 to i64, !dbg !212
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !212
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !212
  %capabilities61 = load i64, ptr %field60, align 8, !dbg !212
  %s.ptr62 = inttoptr i64 %capabilities61 to ptr, !dbg !212
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 6, !dbg !212
  %has_floating_point = load i64, ptr %field63, align 8, !dbg !212
  %cond64 = trunc i64 %has_floating_point to i1, !dbg !212
  br i1 %cond64, label %then65, label %else66, !dbg !212

else55:                                           ; preds = %merge35
  br label %merge56, !dbg !214

merge56:                                          ; preds = %else55, %merge67
  %ifval68 = phi i64 [ 0, %merge67 ], [ 0, %else55 ], !dbg !214
  %config69 = load ptr, ptr %config, align 8, !dbg !214
  %v.i6470 = ptrtoint ptr %config69 to i64, !dbg !214
  %s.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !214
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !214
  %capabilities73 = load i64, ptr %field72, align 8, !dbg !214
  %s.ptr74 = inttoptr i64 %capabilities73 to ptr, !dbg !214
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 4, !dbg !214
  %has_heap = load i64, ptr %field75, align 8, !dbg !214
  %not.cmp76 = icmp eq i64 %has_heap, 0, !dbg !214
  %not77 = zext i1 %not.cmp76 to i64, !dbg !214
  %cond78 = trunc i64 %not77 to i1, !dbg !214
  br i1 %cond78, label %then79, label %else80, !dbg !214

then65:                                           ; preds = %then54
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !214

else66:                                           ; preds = %then54
  br label %merge67, !dbg !214

merge67:                                          ; preds = %else66
  br label %merge56, !dbg !214

then79:                                           ; preds = %merge56
  %config82 = load ptr, ptr %config, align 8, !dbg !214
  %v.i6483 = ptrtoint ptr %config82 to i64, !dbg !214
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !214
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 5, !dbg !214
  %alloc_layer_zero86 = load i64, ptr %field85, align 8, !dbg !214
  %eq87 = icmp eq i64 %alloc_layer_zero86, 0, !dbg !214
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !214
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !214
  br i1 %cond89, label %then90, label %else91, !dbg !214

else80:                                           ; preds = %merge56
  br label %merge81, !dbg !215

merge81:                                          ; preds = %else80, %merge92
  %ifval93 = phi i64 [ 0, %merge92 ], [ 0, %else80 ], !dbg !215
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !216

then90:                                           ; preds = %then79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !215

else91:                                           ; preds = %then79
  br label %merge92, !dbg !215

merge92:                                          ; preds = %else91
  br label %merge81, !dbg !215
}

define ptr @runtime_profile_name(i64 %0) !dbg !217 {
entry:
  %profile = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %profile, align 8, !dbg !218
  %profile1 = load i64, ptr %profile, align 8, !dbg !218
  %match.res = alloca i64, align 8, !dbg !218
  store i64 0, ptr %match.res, align 8, !dbg !218
  %tag = and i64 %profile1, 255, !dbg !218
  %match.cmp = icmp eq i64 %tag, 0, !dbg !218
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !218

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !222
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !222
  ret ptr %ret.ptr, !dbg !222

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !223

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !223
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !223

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), !dbg !224

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !224
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !224

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !225

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !225
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !225

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !222
}

define ptr @runtime_platform_name(i64 %0) !dbg !226 {
entry:
  %kind = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %kind, align 8, !dbg !222
  %kind1 = load i64, ptr %kind, align 8, !dbg !222
  %match.res = alloca i64, align 8, !dbg !222
  store i64 0, ptr %match.res, align 8, !dbg !222
  %tag = and i64 %kind1, 255, !dbg !222
  %match.cmp = icmp eq i64 %tag, 0, !dbg !222
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !222

match.end:                                        ; preds = %match.next25
  %match.val = load i64, ptr %match.res, align 8, !dbg !227
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !227
  ret ptr %ret.ptr, !dbg !227

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !228

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !228
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !228

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !229

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !229
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !229

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !230

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !230
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !230

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !231

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !231
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !231

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !232

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !232
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !232

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !233

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !233
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !233

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !234

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !234
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !234

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !235

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !235
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !235

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !236

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !236
  br i1 %match.cmp27, label %match.arm26, label %match.end, !dbg !236

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), !dbg !227
}

define ptr @runtime_validate_profile_ref(ptr %0) !dbg !237 {
entry:
  %config = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %config, align 8, !dbg !216
  %config1 = load ptr, ptr %config, align 8, !dbg !216
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !216
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !216
  %capabilities = load i64, ptr %field, align 8, !dbg !216
  %s.ptr2 = inttoptr i64 %capabilities to ptr, !dbg !216
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 9, !dbg !216
  %max_memory = load i64, ptr %field3, align 8, !dbg !216
  %lt = icmp slt i64 %max_memory, 0, !dbg !216
  %lt.i64 = zext i1 %lt to i64, !dbg !216
  %cond = trunc i64 %lt.i64 to i1, !dbg !216
  br i1 %cond, label %then, label %else, !dbg !216

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !242

else:                                             ; preds = %entry
  br label %merge, !dbg !242

merge:                                            ; preds = %else
  %config4 = load ptr, ptr %config, align 8, !dbg !242
  %v.i645 = ptrtoint ptr %config4 to i64, !dbg !242
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !242
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !242
  %capabilities8 = load i64, ptr %field7, align 8, !dbg !242
  %s.ptr9 = inttoptr i64 %capabilities8 to ptr, !dbg !242
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !242
  %has_threads = load i64, ptr %field10, align 8, !dbg !242
  %cond11 = trunc i64 %has_threads to i1, !dbg !242
  br i1 %cond11, label %then12, label %else13, !dbg !242

then12:                                           ; preds = %merge
  %config15 = load ptr, ptr %config, align 8, !dbg !243
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !243
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !243
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !243
  %profile = load i64, ptr %field18, align 8, !dbg !243
  %a.ptr = inttoptr i64 %profile to ptr, !dbg !243
  %call = call ptr @runtime_profile_name(ptr %a.ptr), !dbg !243
  %r.i64 = ptrtoint ptr %call to i64, !dbg !243
  %pn = alloca i64, align 8, !dbg !243
  store i64 %r.i64, ptr %pn, align 8, !dbg !243
    #dbg_declare(ptr %pn, !239, !DIExpression(), !244)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !243
  %cond19 = trunc i64 %streq to i1, !dbg !243
  br i1 %cond19, label %then20, label %else21, !dbg !243

else13:                                           ; preds = %merge
  br label %merge14, !dbg !245

merge14:                                          ; preds = %else13, %merge22
  %ifval = phi i64 [ 0, %merge22 ], [ 0, %else13 ], !dbg !245
  %config23 = load ptr, ptr %config, align 8, !dbg !246
  %v.i6424 = ptrtoint ptr %config23 to i64, !dbg !246
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !246
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !246
  %profile27 = load i64, ptr %field26, align 8, !dbg !246
  %a.ptr28 = inttoptr i64 %profile27 to ptr, !dbg !246
  %call29 = call ptr @runtime_profile_name(ptr %a.ptr28), !dbg !246
  %r.i6430 = ptrtoint ptr %call29 to i64, !dbg !246
  %pn2 = alloca i64, align 8, !dbg !246
  store i64 %r.i6430, ptr %pn2, align 8, !dbg !246
    #dbg_declare(ptr %pn2, !240, !DIExpression(), !247)
  %streq31 = call i64 @str_eq(i64 %r.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !246
  %cond32 = trunc i64 %streq31 to i1, !dbg !246
  br i1 %cond32, label %then33, label %else34, !dbg !246

then20:                                           ; preds = %then12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !245

else21:                                           ; preds = %then12
  br label %merge22, !dbg !245

merge22:                                          ; preds = %else21
  br label %merge14, !dbg !245

then33:                                           ; preds = %merge14
  %config36 = load ptr, ptr %config, align 8, !dbg !246
  %v.i6437 = ptrtoint ptr %config36 to i64, !dbg !246
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !246
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !246
  %alloc_layer_zero = load i64, ptr %field39, align 8, !dbg !246
  %eq = icmp eq i64 %alloc_layer_zero, 2, !dbg !246
  %eq.i64 = zext i1 %eq to i64, !dbg !246
  %not.cmp = icmp eq i64 %eq.i64, 0, !dbg !246
  %not = zext i1 %not.cmp to i64, !dbg !246
  %cond40 = trunc i64 %not to i1, !dbg !246
  br i1 %cond40, label %then41, label %else42, !dbg !246

else34:                                           ; preds = %merge14
  br label %merge35, !dbg !248

merge35:                                          ; preds = %else34, %merge43
  %ifval44 = phi i64 [ 0, %merge43 ], [ 0, %else34 ], !dbg !248
  %config45 = load ptr, ptr %config, align 8, !dbg !249
  %v.i6446 = ptrtoint ptr %config45 to i64, !dbg !249
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !249
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !249
  %platform = load i64, ptr %field48, align 8, !dbg !249
  %a.ptr49 = inttoptr i64 %platform to ptr, !dbg !249
  %call50 = call ptr @runtime_platform_name(ptr %a.ptr49), !dbg !249
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !249
  %plat = alloca i64, align 8, !dbg !249
  store i64 %r.i6451, ptr %plat, align 8, !dbg !249
    #dbg_declare(ptr %plat, !241, !DIExpression(), !250)
  %streq52 = call i64 @str_eq(i64 %r.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !249
  %cond53 = trunc i64 %streq52 to i1, !dbg !249
  br i1 %cond53, label %then54, label %else55, !dbg !249

then41:                                           ; preds = %then33
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !248

else42:                                           ; preds = %then33
  br label %merge43, !dbg !248

merge43:                                          ; preds = %else42
  br label %merge35, !dbg !248

then54:                                           ; preds = %merge35
  %config57 = load ptr, ptr %config, align 8, !dbg !249
  %v.i6458 = ptrtoint ptr %config57 to i64, !dbg !249
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !249
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !249
  %capabilities61 = load i64, ptr %field60, align 8, !dbg !249
  %s.ptr62 = inttoptr i64 %capabilities61 to ptr, !dbg !249
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 6, !dbg !249
  %has_floating_point = load i64, ptr %field63, align 8, !dbg !249
  %cond64 = trunc i64 %has_floating_point to i1, !dbg !249
  br i1 %cond64, label %then65, label %else66, !dbg !249

else55:                                           ; preds = %merge35
  br label %merge56, !dbg !251

merge56:                                          ; preds = %else55, %merge67
  %ifval68 = phi i64 [ 0, %merge67 ], [ 0, %else55 ], !dbg !251
  %config69 = load ptr, ptr %config, align 8, !dbg !251
  %v.i6470 = ptrtoint ptr %config69 to i64, !dbg !251
  %s.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !251
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !251
  %capabilities73 = load i64, ptr %field72, align 8, !dbg !251
  %s.ptr74 = inttoptr i64 %capabilities73 to ptr, !dbg !251
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 4, !dbg !251
  %has_heap = load i64, ptr %field75, align 8, !dbg !251
  %not.cmp76 = icmp eq i64 %has_heap, 0, !dbg !251
  %not77 = zext i1 %not.cmp76 to i64, !dbg !251
  %cond78 = trunc i64 %not77 to i1, !dbg !251
  br i1 %cond78, label %then79, label %else80, !dbg !251

then65:                                           ; preds = %then54
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !251

else66:                                           ; preds = %then54
  br label %merge67, !dbg !251

merge67:                                          ; preds = %else66
  br label %merge56, !dbg !251

then79:                                           ; preds = %merge56
  %config82 = load ptr, ptr %config, align 8, !dbg !251
  %v.i6483 = ptrtoint ptr %config82 to i64, !dbg !251
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !251
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 5, !dbg !251
  %alloc_layer_zero86 = load i64, ptr %field85, align 8, !dbg !251
  %eq87 = icmp eq i64 %alloc_layer_zero86, 0, !dbg !251
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !251
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !251
  br i1 %cond89, label %then90, label %else91, !dbg !251

else80:                                           ; preds = %merge56
  br label %merge81, !dbg !252

merge81:                                          ; preds = %else80, %merge92
  %ifval93 = phi i64 [ 0, %merge92 ], [ 0, %else80 ], !dbg !252
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !253

then90:                                           ; preds = %then79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !252

else91:                                           ; preds = %then79
  br label %merge92, !dbg !252

merge92:                                          ; preds = %else91
  br label %merge81, !dbg !252
}

define internal i1 @is_known_profile_target(ptr %0) !dbg !254 {
entry:
  %target_name = alloca ptr, align 8, !dbg !253
  store ptr %0, ptr %target_name, align 8, !dbg !253
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !253
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !253
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !253
  %cond = trunc i64 %streq to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  ret i1 true, !dbg !255

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else
  %target_name2 = load ptr, ptr %target_name, align 8, !dbg !255
  %v.i643 = ptrtoint ptr %target_name2 to i64, !dbg !255
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !255
  %cond5 = trunc i64 %streq4 to i1, !dbg !255
  br i1 %cond5, label %then6, label %else7, !dbg !255

then6:                                            ; preds = %merge
  ret i1 true, !dbg !256

else7:                                            ; preds = %merge
  br label %merge8, !dbg !256

merge8:                                           ; preds = %else7
  %target_name9 = load ptr, ptr %target_name, align 8, !dbg !256
  %v.i6410 = ptrtoint ptr %target_name9 to i64, !dbg !256
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !256
  %cond12 = trunc i64 %streq11 to i1, !dbg !256
  br i1 %cond12, label %then13, label %else14, !dbg !256

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !257

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !257

merge15:                                          ; preds = %else14
  %target_name16 = load ptr, ptr %target_name, align 8, !dbg !257
  %v.i6417 = ptrtoint ptr %target_name16 to i64, !dbg !257
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !257
  %cond19 = trunc i64 %streq18 to i1, !dbg !257
  br i1 %cond19, label %then20, label %else21, !dbg !257

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !258

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !258

merge22:                                          ; preds = %else21
  %target_name23 = load ptr, ptr %target_name, align 8, !dbg !258
  %v.i6424 = ptrtoint ptr %target_name23 to i64, !dbg !258
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !258
  %cond26 = trunc i64 %streq25 to i1, !dbg !258
  br i1 %cond26, label %then27, label %else28, !dbg !258

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !259

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !259

merge29:                                          ; preds = %else28
  %target_name30 = load ptr, ptr %target_name, align 8, !dbg !259
  %v.i6431 = ptrtoint ptr %target_name30 to i64, !dbg !259
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !259
  %cond33 = trunc i64 %streq32 to i1, !dbg !259
  br i1 %cond33, label %then34, label %else35, !dbg !259

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !260

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !260

merge36:                                          ; preds = %else35
  %target_name37 = load ptr, ptr %target_name, align 8, !dbg !260
  %v.i6438 = ptrtoint ptr %target_name37 to i64, !dbg !260
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !260
  %cond40 = trunc i64 %streq39 to i1, !dbg !260
  br i1 %cond40, label %then41, label %else42, !dbg !260

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !261

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !261

merge43:                                          ; preds = %else42
  %target_name44 = load ptr, ptr %target_name, align 8, !dbg !261
  %v.i6445 = ptrtoint ptr %target_name44 to i64, !dbg !261
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !261
  %cond47 = trunc i64 %streq46 to i1, !dbg !261
  br i1 %cond47, label %then48, label %else49, !dbg !261

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !262

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !262

merge50:                                          ; preds = %else49
  %target_name51 = load ptr, ptr %target_name, align 8, !dbg !262
  %v.i6452 = ptrtoint ptr %target_name51 to i64, !dbg !262
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !262
  %cond54 = trunc i64 %streq53 to i1, !dbg !262
  br i1 %cond54, label %then55, label %else56, !dbg !262

then55:                                           ; preds = %merge50
  ret i1 true, !dbg !263

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !263

merge57:                                          ; preds = %else56
  %target_name58 = load ptr, ptr %target_name, align 8, !dbg !263
  %v.i6459 = ptrtoint ptr %target_name58 to i64, !dbg !263
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !263
  %cond61 = trunc i64 %streq60 to i1, !dbg !263
  br i1 %cond61, label %then62, label %else63, !dbg !263

then62:                                           ; preds = %merge57
  ret i1 true, !dbg !264

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !264

merge64:                                          ; preds = %else63
  %target_name65 = load ptr, ptr %target_name, align 8, !dbg !264
  %v.i6466 = ptrtoint ptr %target_name65 to i64, !dbg !264
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !264
  %cond68 = trunc i64 %streq67 to i1, !dbg !264
  br i1 %cond68, label %then69, label %else70, !dbg !264

then69:                                           ; preds = %merge64
  ret i1 true, !dbg !265

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !265

merge71:                                          ; preds = %else70
  %target_name72 = load ptr, ptr %target_name, align 8, !dbg !265
  %v.i6473 = ptrtoint ptr %target_name72 to i64, !dbg !265
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !265
  %cond75 = trunc i64 %streq74 to i1, !dbg !265
  br i1 %cond75, label %then76, label %else77, !dbg !265

then76:                                           ; preds = %merge71
  ret i1 true, !dbg !266

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !266

merge78:                                          ; preds = %else77
  %target_name79 = load ptr, ptr %target_name, align 8, !dbg !266
  %v.i6480 = ptrtoint ptr %target_name79 to i64, !dbg !266
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !266
  %cond82 = trunc i64 %streq81 to i1, !dbg !266
  br i1 %cond82, label %then83, label %else84, !dbg !266

then83:                                           ; preds = %merge78
  ret i1 true, !dbg !267

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !267

merge85:                                          ; preds = %else84
  ret i1 false, !dbg !268
}

define ptr @runtime_validate_for_target(ptr %0) !dbg !269 {
entry:
  %target_name = alloca ptr, align 8, !dbg !268
  store ptr %0, ptr %target_name, align 8, !dbg !268
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !268
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !268
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !268
  %call = call i1 @is_known_profile_target(ptr %a.ptr), !dbg !268
  %p.i64 = zext i1 %call to i64, !dbg !268
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !268
  %not = zext i1 %not.cmp to i64, !dbg !268
  %cond = trunc i64 %not to i1, !dbg !268
  br i1 %cond, label %then, label %else, !dbg !268

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !272

else:                                             ; preds = %entry
  br label %merge, !dbg !272

merge:                                            ; preds = %else
  %target_name2 = load ptr, ptr %target_name, align 8, !dbg !273
  %v.i643 = ptrtoint ptr %target_name2 to i64, !dbg !273
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !273
  %call5 = call ptr @runtime_profile_for_target(ptr %a.ptr4), !dbg !273
  %r.i64 = ptrtoint ptr %call5 to i64, !dbg !273
  %cfg = alloca i64, align 8, !dbg !273
  store i64 %r.i64, ptr %cfg, align 8, !dbg !273
    #dbg_declare(ptr %cfg, !271, !DIExpression(), !274)
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !275
  %call7 = call ptr @runtime_validate_profile_ref(ptr %a.ptr6), !dbg !275
  %r.i648 = ptrtoint ptr %call7 to i64, !dbg !275
  %ret.ptr = inttoptr i64 %r.i648 to ptr, !dbg !275
  ret ptr %ret.ptr, !dbg !275
}

define ptr @runtime_validate_for_target_with_threads(ptr %0, i1 %1) !dbg !276 {
entry:
  %target_name = alloca ptr, align 8, !dbg !275
  store ptr %0, ptr %target_name, align 8, !dbg !275
  %enabled = alloca i64, align 8, !dbg !275
  %p.i64 = zext i1 %1 to i64, !dbg !275
  store i64 %p.i64, ptr %enabled, align 8, !dbg !275
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !275
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !275
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !275
  %call = call i1 @is_known_profile_target(ptr %a.ptr), !dbg !275
  %p.i642 = zext i1 %call to i64, !dbg !275
  %not.cmp = icmp eq i64 %p.i642, 0, !dbg !275
  %not = zext i1 %not.cmp to i64, !dbg !275
  %cond = trunc i64 %not to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !279

else:                                             ; preds = %entry
  br label %merge, !dbg !279

merge:                                            ; preds = %else
  %target_name3 = load ptr, ptr %target_name, align 8, !dbg !280
  %v.i644 = ptrtoint ptr %target_name3 to i64, !dbg !280
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !280
  %call6 = call ptr @runtime_profile_for_target(ptr %a.ptr5), !dbg !280
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !280
  %cfg = alloca i64, align 8, !dbg !280
  store i64 %r.i64, ptr %cfg, align 8, !dbg !280
    #dbg_declare(ptr %cfg, !278, !DIExpression(), !281)
  %enabled7 = load i64, ptr %enabled, align 8, !dbg !280
  %cond8 = trunc i64 %enabled7 to i1, !dbg !280
  br i1 %cond8, label %then9, label %else10, !dbg !280

then9:                                            ; preds = %merge
  %s.ptr = inttoptr i64 %r.i64 to ptr, !dbg !280
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !280
  %profile = load i64, ptr %field, align 8, !dbg !280
  %a.ptr12 = inttoptr i64 %profile to ptr, !dbg !280
  %call13 = call ptr @runtime_profile_name(ptr %a.ptr12), !dbg !280
  %r.i6414 = ptrtoint ptr %call13 to i64, !dbg !280
  %streq = call i64 @str_eq(i64 %r.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !280
  %cond15 = trunc i64 %streq to i1, !dbg !280
  br i1 %cond15, label %then16, label %else17, !dbg !280

else10:                                           ; preds = %merge
  br label %merge11, !dbg !282

merge11:                                          ; preds = %else10, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else10 ], !dbg !282
  %a.ptr19 = inttoptr i64 %r.i64 to ptr, !dbg !283
  %call20 = call ptr @runtime_validate_profile_ref(ptr %a.ptr19), !dbg !283
  %r.i6421 = ptrtoint ptr %call20 to i64, !dbg !283
  %ret.ptr = inttoptr i64 %r.i6421 to ptr, !dbg !283
  ret ptr %ret.ptr, !dbg !283

then16:                                           ; preds = %then9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !282

else17:                                           ; preds = %then9
  br label %merge18, !dbg !282

merge18:                                          ; preds = %else17
  br label %merge11, !dbg !282
}

define ptr @runtime_validate_for_target_with_alloc(ptr %0, i64 %1) !dbg !284 {
entry:
  %target_name = alloca ptr, align 8, !dbg !283
  store ptr %0, ptr %target_name, align 8, !dbg !283
  %value = alloca i64, align 8, !dbg !283
  store i64 %1, ptr %value, align 8, !dbg !283
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !283
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !283
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !283
  %call = call i1 @is_known_profile_target(ptr %a.ptr), !dbg !283
  %p.i64 = zext i1 %call to i64, !dbg !283
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !283
  %not = zext i1 %not.cmp to i64, !dbg !283
  %cond = trunc i64 %not to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !287

else:                                             ; preds = %entry
  br label %merge, !dbg !287

merge:                                            ; preds = %else
  %target_name2 = load ptr, ptr %target_name, align 8, !dbg !288
  %v.i643 = ptrtoint ptr %target_name2 to i64, !dbg !288
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !288
  %call5 = call ptr @runtime_profile_for_target(ptr %a.ptr4), !dbg !288
  %r.i64 = ptrtoint ptr %call5 to i64, !dbg !288
  %cfg = alloca i64, align 8, !dbg !288
  store i64 %r.i64, ptr %cfg, align 8, !dbg !288
    #dbg_declare(ptr %cfg, !286, !DIExpression(), !289)
  %s.ptr = inttoptr i64 %r.i64 to ptr, !dbg !288
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !288
  %profile = load i64, ptr %field, align 8, !dbg !288
  %a.ptr6 = inttoptr i64 %profile to ptr, !dbg !288
  %call7 = call ptr @runtime_profile_name(ptr %a.ptr6), !dbg !288
  %r.i648 = ptrtoint ptr %call7 to i64, !dbg !288
  %streq = call i64 @str_eq(i64 %r.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !288
  %cond9 = trunc i64 %streq to i1, !dbg !288
  br i1 %cond9, label %then10, label %else11, !dbg !288

then10:                                           ; preds = %merge
  %value13 = load i64, ptr %value, align 8, !dbg !288
  %eq = icmp eq i64 %value13, 2, !dbg !288
  %eq.i64 = zext i1 %eq to i64, !dbg !288
  %not.cmp14 = icmp eq i64 %eq.i64, 0, !dbg !288
  %not15 = zext i1 %not.cmp14 to i64, !dbg !288
  %cond16 = trunc i64 %not15 to i1, !dbg !288
  br i1 %cond16, label %then17, label %else18, !dbg !288

else11:                                           ; preds = %merge
  br label %merge12, !dbg !290

merge12:                                          ; preds = %else11, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else11 ], !dbg !290
  %s.ptr20 = inttoptr i64 %r.i64 to ptr, !dbg !290
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !290
  %capabilities = load i64, ptr %field21, align 8, !dbg !290
  %s.ptr22 = inttoptr i64 %capabilities to ptr, !dbg !290
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 4, !dbg !290
  %has_heap = load i64, ptr %field23, align 8, !dbg !290
  %not.cmp24 = icmp eq i64 %has_heap, 0, !dbg !290
  %not25 = zext i1 %not.cmp24 to i64, !dbg !290
  %cond26 = trunc i64 %not25 to i1, !dbg !290
  br i1 %cond26, label %then27, label %else28, !dbg !290

then17:                                           ; preds = %then10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !290

else18:                                           ; preds = %then10
  br label %merge19, !dbg !290

merge19:                                          ; preds = %else18
  br label %merge12, !dbg !290

then27:                                           ; preds = %merge12
  %value30 = load i64, ptr %value, align 8, !dbg !290
  %eq31 = icmp eq i64 %value30, 0, !dbg !290
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !290
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !290
  br i1 %cond33, label %then34, label %else35, !dbg !290

else28:                                           ; preds = %merge12
  br label %merge29, !dbg !291

merge29:                                          ; preds = %else28, %merge36
  %ifval37 = phi i64 [ 0, %merge36 ], [ 0, %else28 ], !dbg !291
  %a.ptr38 = inttoptr i64 %r.i64 to ptr, !dbg !292
  %call39 = call ptr @runtime_validate_profile_ref(ptr %a.ptr38), !dbg !292
  %r.i6440 = ptrtoint ptr %call39 to i64, !dbg !292
  %ret.ptr = inttoptr i64 %r.i6440 to ptr, !dbg !292
  ret ptr %ret.ptr, !dbg !292

then34:                                           ; preds = %then27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !291

else35:                                           ; preds = %then27
  br label %merge36, !dbg !291

merge36:                                          ; preds = %else35
  br label %merge29, !dbg !291
}

define ptr @runtime_validate_for_target_with_fp(ptr %0, i1 %1) !dbg !219 {
entry:
  %target_name = alloca ptr, align 8, !dbg !292
  store ptr %0, ptr %target_name, align 8, !dbg !292
  %enabled = alloca i64, align 8, !dbg !292
  %p.i64 = zext i1 %1 to i64, !dbg !292
  store i64 %p.i64, ptr %enabled, align 8, !dbg !292
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !292
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !292
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !292
  %call = call i1 @is_known_profile_target(ptr %a.ptr), !dbg !292
  %p.i642 = zext i1 %call to i64, !dbg !292
  %not.cmp = icmp eq i64 %p.i642, 0, !dbg !292
  %not = zext i1 %not.cmp to i64, !dbg !292
  %cond = trunc i64 %not to i1, !dbg !292
  br i1 %cond, label %then, label %else, !dbg !292

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !293

else:                                             ; preds = %entry
  br label %merge, !dbg !293

merge:                                            ; preds = %else
  %target_name3 = load ptr, ptr %target_name, align 8, !dbg !294
  %v.i644 = ptrtoint ptr %target_name3 to i64, !dbg !294
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !294
  %call6 = call ptr @runtime_profile_for_target(ptr %a.ptr5), !dbg !294
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !294
  %cfg = alloca i64, align 8, !dbg !294
  store i64 %r.i64, ptr %cfg, align 8, !dbg !294
    #dbg_declare(ptr %cfg, !221, !DIExpression(), !295)
  %enabled7 = load i64, ptr %enabled, align 8, !dbg !294
  %cond8 = trunc i64 %enabled7 to i1, !dbg !294
  br i1 %cond8, label %then9, label %else10, !dbg !294

then9:                                            ; preds = %merge
  %s.ptr = inttoptr i64 %r.i64 to ptr, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !294
  %platform = load i64, ptr %field, align 8, !dbg !294
  %a.ptr12 = inttoptr i64 %platform to ptr, !dbg !294
  %call13 = call ptr @runtime_platform_name(ptr %a.ptr12), !dbg !294
  %r.i6414 = ptrtoint ptr %call13 to i64, !dbg !294
  %streq = call i64 @str_eq(i64 %r.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !294
  %cond15 = trunc i64 %streq to i1, !dbg !294
  br i1 %cond15, label %then16, label %else17, !dbg !294

else10:                                           ; preds = %merge
  br label %merge11, !dbg !296

merge11:                                          ; preds = %else10, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else10 ], !dbg !296
  %a.ptr19 = inttoptr i64 %r.i64 to ptr, !dbg !218
  %call20 = call ptr @runtime_validate_profile_ref(ptr %a.ptr19), !dbg !218
  %r.i6421 = ptrtoint ptr %call20 to i64, !dbg !218
  %ret.ptr = inttoptr i64 %r.i6421 to ptr, !dbg !218
  ret ptr %ret.ptr, !dbg !218

then16:                                           ; preds = %then9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), !dbg !296

else17:                                           ; preds = %then9
  br label %merge18, !dbg !296

merge18:                                          ; preds = %else17
  br label %merge11, !dbg !296
}

define ptr @runtime_io_backend_name(i64 %0) !dbg !297 {
entry:
  %backend = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %backend, align 8, !dbg !227
  %backend1 = load i64, ptr %backend, align 8, !dbg !227
  %match.res = alloca i64, align 8, !dbg !227
  store i64 0, ptr %match.res, align 8, !dbg !227
  %tag = and i64 %backend1, 255, !dbg !227
  %match.cmp = icmp eq i64 %tag, 0, !dbg !227
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !227

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !298
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !298
  ret ptr %ret.ptr, !dbg !298

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !299

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !299
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !299

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !300

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !300
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !300

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !301

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !301
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !301

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !302

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !302
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !302

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !298
}

define ptr @runtime_panic_mode_name(i64 %0) !dbg !303 {
entry:
  %strategy = alloca i64, align 8, !dbg !298
  store i64 %0, ptr %strategy, align 8, !dbg !298
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !298
  %match.res = alloca i64, align 8, !dbg !298
  store i64 0, ptr %match.res, align 8, !dbg !298
  %tag = and i64 %strategy1, 255, !dbg !298
  %match.cmp = icmp eq i64 %tag, 0, !dbg !298
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !298

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !304
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !304
  ret ptr %ret.ptr, !dbg !304

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), !dbg !305

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !305
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !305

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), !dbg !306

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !306
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !306

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), !dbg !307

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !307
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !307

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), !dbg !308

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !308
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !308

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), !dbg !304
}

define i1 @runtime_supports_async(ptr %0) !dbg !309 {
entry:
  %config = alloca ptr, align 8, !dbg !304
  store ptr %0, ptr %config, align 8, !dbg !304
  %config1 = load ptr, ptr %config, align 8, !dbg !304
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !304
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !304
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !304
  %executor_kind = load i64, ptr %field, align 8, !dbg !304
  %ge = icmp sge i64 %executor_kind, 0, !dbg !304
  %ge.i64 = zext i1 %ge to i64, !dbg !304
  %cond = trunc i64 %ge.i64 to i1, !dbg !304
  br i1 %cond, label %then, label %else, !dbg !304

then:                                             ; preds = %entry
  %config2 = load ptr, ptr %config, align 8, !dbg !304
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !304
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !304
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !304
  %executor_kind6 = load i64, ptr %field5, align 8, !dbg !304
  %le = icmp sle i64 %executor_kind6, 4, !dbg !304
  %le.i64 = zext i1 %le to i64, !dbg !304
  %cond7 = trunc i64 %le.i64 to i1, !dbg !304
  br i1 %cond7, label %then8, label %else9, !dbg !304

else:                                             ; preds = %entry
  br label %merge, !dbg !310

merge:                                            ; preds = %else, %merge10
  %ifval = phi i64 [ 0, %merge10 ], [ 0, %else ], !dbg !310
  ret i1 false, !dbg !311

then8:                                            ; preds = %then
  ret i1 true, !dbg !310

else9:                                            ; preds = %then
  br label %merge10, !dbg !310

merge10:                                          ; preds = %else9
  br label %merge, !dbg !310
}

define i1 @runtime_supports_async_ref(ptr %0) !dbg !312 {
entry:
  %config = alloca ptr, align 8, !dbg !311
  store ptr %0, ptr %config, align 8, !dbg !311
  %config1 = load ptr, ptr %config, align 8, !dbg !311
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !311
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !311
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !311
  %executor_kind = load i64, ptr %field, align 8, !dbg !311
  %ge = icmp sge i64 %executor_kind, 0, !dbg !311
  %ge.i64 = zext i1 %ge to i64, !dbg !311
  %cond = trunc i64 %ge.i64 to i1, !dbg !311
  br i1 %cond, label %then, label %else, !dbg !311

then:                                             ; preds = %entry
  %config2 = load ptr, ptr %config, align 8, !dbg !311
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !311
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !311
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !311
  %executor_kind6 = load i64, ptr %field5, align 8, !dbg !311
  %le = icmp sle i64 %executor_kind6, 4, !dbg !311
  %le.i64 = zext i1 %le to i64, !dbg !311
  %cond7 = trunc i64 %le.i64 to i1, !dbg !311
  br i1 %cond7, label %then8, label %else9, !dbg !311

else:                                             ; preds = %entry
  br label %merge, !dbg !313

merge:                                            ; preds = %else, %merge10
  %ifval = phi i64 [ 0, %merge10 ], [ 0, %else ], !dbg !313
  ret i1 false, !dbg !314

then8:                                            ; preds = %then
  ret i1 true, !dbg !313

else9:                                            ; preds = %then
  br label %merge10, !dbg !313

merge10:                                          ; preds = %else9
  br label %merge, !dbg !313
}

define i64 @runtime_memory_overhead(ptr %0) !dbg !315 {
entry:
  %config = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %config, align 8, !dbg !314
  %config1 = load ptr, ptr %config, align 8, !dbg !314
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !314
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !314
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !314
  %profile = load i64, ptr %field, align 8, !dbg !314
  %match.res = alloca i64, align 8, !dbg !314
  store i64 0, ptr %match.res, align 8, !dbg !314
  %tag = and i64 %profile, 255, !dbg !314
  %match.cmp = icmp eq i64 %tag, 0, !dbg !314
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !314

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !316
  ret i64 %match.val, !dbg !316

match.arm:                                        ; preds = %entry
  ret i64 4194304, !dbg !317

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !317
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !317

match.arm2:                                       ; preds = %match.next
  ret i64 262144, !dbg !318

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !318
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !318

match.arm5:                                       ; preds = %match.next4
  ret i64 131072, !dbg !319

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 1, !dbg !319
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !319

match.arm8:                                       ; preds = %match.next7
  %config10 = load ptr, ptr %config, align 8, !dbg !319
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !319
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !319
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !319
  %capabilities = load i64, ptr %field13, align 8, !dbg !319
  %s.ptr14 = inttoptr i64 %capabilities to ptr, !dbg !319
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 8, !dbg !319
  %word_size = load i64, ptr %field15, align 8, !dbg !319
  %le = icmp sle i64 %word_size, 16, !dbg !319
  %le.i64 = zext i1 %le to i64, !dbg !319
  %cond = trunc i64 %le.i64 to i1, !dbg !319
  br i1 %cond, label %then, label %else, !dbg !319

then:                                             ; preds = %match.arm8
  ret i64 512, !dbg !320

else:                                             ; preds = %match.arm8
  br label %merge, !dbg !320

merge:                                            ; preds = %else
  ret i64 8192, !dbg !316
}

define i64 @runtime_memory_overhead_ref(ptr %0) !dbg !321 {
entry:
  %config = alloca ptr, align 8, !dbg !316
  store ptr %0, ptr %config, align 8, !dbg !316
  %config1 = load ptr, ptr %config, align 8, !dbg !316
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !316
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !316
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !316
  %profile = load i64, ptr %field, align 8, !dbg !316
  %match.res = alloca i64, align 8, !dbg !316
  store i64 0, ptr %match.res, align 8, !dbg !316
  %tag = and i64 %profile, 255, !dbg !316
  %match.cmp = icmp eq i64 %tag, 0, !dbg !316
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !316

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
  %config10 = load ptr, ptr %config, align 8, !dbg !325
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !325
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !325
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !325
  %capabilities = load i64, ptr %field13, align 8, !dbg !325
  %s.ptr14 = inttoptr i64 %capabilities to ptr, !dbg !325
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 8, !dbg !325
  %word_size = load i64, ptr %field15, align 8, !dbg !325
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

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/platform/profile.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_platform_capabilities", linkageName: "new_platform_capabilities", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 66, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "apply_os_caps", linkageName: "apply_os_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 81, column: 18, scope: !6)
!8 = !DILocation(line: 82, column: 22, scope: !6)
!9 = !DILocation(line: 83, column: 25, scope: !6)
!10 = !DILocation(line: 84, column: 25, scope: !6)
!11 = !DILocation(line: 85, column: 19, scope: !6)
!12 = !DILocation(line: 86, column: 20, scope: !6)
!13 = !DILocation(line: 87, column: 29, scope: !6)
!14 = !DILocation(line: 88, column: 22, scope: !6)
!15 = !DILocation(line: 89, column: 20, scope: !6)
!16 = !DILocation(line: 90, column: 21, scope: !6)
!17 = distinct !DISubprogram(name: "apply_bare_caps", linkageName: "apply_bare_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 93, column: 19, scope: !17)
!19 = !DILocation(line: 94, column: 20, scope: !17)
!20 = !DILocation(line: 95, column: 29, scope: !17)
!21 = !DILocation(line: 96, column: 22, scope: !17)
!22 = !DILocation(line: 97, column: 20, scope: !17)
!23 = !DILocation(line: 98, column: 21, scope: !17)
!24 = !DILocation(line: 99, column: 21, scope: !17)
!25 = distinct !DISubprogram(name: "apply_wasm_caps", linkageName: "apply_wasm_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 102, column: 19, scope: !25)
!27 = !DILocation(line: 103, column: 20, scope: !25)
!28 = !DILocation(line: 104, column: 29, scope: !25)
!29 = !DILocation(line: 105, column: 20, scope: !25)
!30 = !DILocation(line: 106, column: 21, scope: !25)
!31 = !DILocation(line: 107, column: 21, scope: !25)
!32 = distinct !DISubprogram(name: "apply_rtos_caps", linkageName: "apply_rtos_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 110, column: 22, scope: !32)
!34 = !DILocation(line: 111, column: 19, scope: !32)
!35 = !DILocation(line: 112, column: 20, scope: !32)
!36 = !DILocation(line: 113, column: 29, scope: !32)
!37 = !DILocation(line: 114, column: 22, scope: !32)
!38 = !DILocation(line: 115, column: 20, scope: !32)
!39 = !DILocation(line: 116, column: 21, scope: !32)
!40 = !DILocation(line: 117, column: 21, scope: !32)
!41 = distinct !DISubprogram(name: "runtime_capabilities_for_platform", linkageName: "runtime_capabilities_for_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "caps", scope: !41, file: !1, line: 121, type: !44)
!44 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!45 = !DILocation(line: 121, column: 5, scope: !41)
!46 = !DILocation(line: 121, scope: !41)
!47 = !DILocation(line: 124, column: 9, scope: !41)
!48 = !DILocation(line: 128, column: 9, scope: !41)
!49 = !DILocation(line: 132, column: 9, scope: !41)
!50 = !DILocation(line: 136, column: 9, scope: !41)
!51 = !DILocation(line: 140, column: 9, scope: !41)
!52 = !DILocation(line: 143, column: 24, scope: !41)
!53 = !DILocation(line: 144, column: 24, scope: !41)
!54 = !DILocation(line: 145, column: 25, scope: !41)
!55 = !DILocation(line: 146, column: 25, scope: !41)
!56 = !DILocation(line: 147, column: 9, scope: !41)
!57 = !DILocation(line: 151, column: 9, scope: !41)
!58 = !DILocation(line: 155, column: 9, scope: !41)
!59 = !DILocation(line: 159, column: 29, scope: !41)
!60 = !DILocation(line: 160, column: 9, scope: !41)
!61 = !DILocation(line: 164, column: 29, scope: !41)
!62 = !DILocation(line: 165, column: 25, scope: !41)
!63 = !DILocation(line: 166, column: 9, scope: !41)
!64 = !DILocation(line: 170, column: 29, scope: !41)
!65 = !DILocation(line: 171, column: 9, scope: !41)
!66 = !DILocation(line: 175, column: 9, scope: !41)
!67 = !DILocation(line: 177, column: 5, scope: !41)
!68 = distinct !DISubprogram(name: "new_runtime_profile_config", linkageName: "new_runtime_profile_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70}
!70 = !DILocalVariable(name: "caps", scope: !68, file: !1, line: 181, type: !44)
!71 = !DILocation(line: 181, column: 5, scope: !68)
!72 = !DILocation(line: 181, scope: !68)
!73 = !DILocation(line: 182, column: 5, scope: !68)
!74 = distinct !DISubprogram(name: "platform_capabilities_has_mmu", linkageName: "platform_capabilities_has_mmu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 197, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "platform_capabilities_has_threads", linkageName: "platform_capabilities_has_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 200, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "platform_capabilities_has_filesystem", linkageName: "platform_capabilities_has_filesystem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 203, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "platform_capabilities_has_networking", linkageName: "platform_capabilities_has_networking", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 206, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "platform_capabilities_has_heap", linkageName: "platform_capabilities_has_heap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 209, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "platform_capabilities_has_timer", linkageName: "platform_capabilities_has_timer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 212, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "platform_capabilities_has_floating_point", linkageName: "platform_capabilities_has_floating_point", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 215, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "platform_capabilities_has_atomics", linkageName: "platform_capabilities_has_atomics", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 218, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "platform_capabilities_word_size", linkageName: "platform_capabilities_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 221, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "platform_capabilities_max_memory", linkageName: "platform_capabilities_max_memory", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 224, column: 5, scope: !92)
!94 = distinct !DISubprogram(name: "platform_capabilities_stack_size", linkageName: "platform_capabilities_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 227, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "runtime_profile_config_profile", linkageName: "runtime_profile_config_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 231, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "runtime_profile_config_platform", linkageName: "runtime_profile_config_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 234, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "runtime_profile_config_io_backend", linkageName: "runtime_profile_config_io_backend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 237, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "runtime_profile_config_panic_strategy", linkageName: "runtime_profile_config_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 240, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "runtime_profile_config_alloc_layer_zero", linkageName: "runtime_profile_config_alloc_layer_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 243, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "runtime_profile_config_executor_kind", linkageName: "runtime_profile_config_executor_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 246, column: 5, scope: !106)
!108 = distinct !DISubprogram(name: "runtime_profile_config_debug_mode", linkageName: "runtime_profile_config_debug_mode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 249, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "runtime_profile_config_stack_canary_enabled", linkageName: "runtime_profile_config_stack_canary_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 252, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "runtime_profile_config_bounds_check_enabled", linkageName: "runtime_profile_config_bounds_check_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 255, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "runtime_profile_config_has_mmu", linkageName: "runtime_profile_config_has_mmu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 258, column: 5, scope: !114)
!116 = distinct !DISubprogram(name: "runtime_profile_config_has_threads", linkageName: "runtime_profile_config_has_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 261, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "runtime_profile_config_has_filesystem", linkageName: "runtime_profile_config_has_filesystem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 264, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "runtime_profile_config_has_networking", linkageName: "runtime_profile_config_has_networking", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 267, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "runtime_profile_config_has_heap", linkageName: "runtime_profile_config_has_heap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 270, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "runtime_profile_config_has_timer", linkageName: "runtime_profile_config_has_timer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 273, column: 5, scope: !124)
!126 = distinct !DISubprogram(name: "runtime_profile_config_has_floating_point", linkageName: "runtime_profile_config_has_floating_point", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 276, column: 5, scope: !126)
!128 = distinct !DISubprogram(name: "runtime_profile_config_has_atomics", linkageName: "runtime_profile_config_has_atomics", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 279, column: 5, scope: !128)
!130 = distinct !DISubprogram(name: "runtime_profile_config_word_size", linkageName: "runtime_profile_config_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 282, column: 5, scope: !130)
!132 = distinct !DISubprogram(name: "runtime_profile_config_max_memory", linkageName: "runtime_profile_config_max_memory", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 285, column: 5, scope: !132)
!134 = distinct !DISubprogram(name: "runtime_profile_config_stack_size", linkageName: "runtime_profile_config_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 288, column: 5, scope: !134)
!136 = distinct !DISubprogram(name: "runtime_profile_config_set_alloc_layer_zero", linkageName: "runtime_profile_config_set_alloc_layer_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 291, column: 29, scope: !136)
!138 = distinct !DISubprogram(name: "runtime_profile_config_set_threads", linkageName: "runtime_profile_config_set_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 294, column: 37, scope: !138)
!140 = distinct !DISubprogram(name: "runtime_profile_config_set_floating_point", linkageName: "runtime_profile_config_set_floating_point", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 297, column: 44, scope: !140)
!142 = distinct !DISubprogram(name: "apply_bare_profile", linkageName: "apply_bare_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 301, column: 17, scope: !142)
!144 = !DILocation(line: 302, column: 18, scope: !142)
!145 = !DILocation(line: 303, column: 22, scope: !142)
!146 = !DILocation(line: 304, column: 20, scope: !142)
!147 = !DILocation(line: 305, column: 24, scope: !142)
!148 = !DILocation(line: 306, column: 26, scope: !142)
!149 = !DILocation(line: 307, column: 23, scope: !142)
!150 = !DILocation(line: 308, column: 29, scope: !142)
!151 = distinct !DISubprogram(name: "apply_wasm_profile", linkageName: "apply_wasm_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 311, column: 17, scope: !151)
!153 = !DILocation(line: 312, column: 18, scope: !151)
!154 = !DILocation(line: 313, column: 22, scope: !151)
!155 = !DILocation(line: 314, column: 20, scope: !151)
!156 = !DILocation(line: 315, column: 24, scope: !151)
!157 = !DILocation(line: 316, column: 26, scope: !151)
!158 = !DILocation(line: 317, column: 23, scope: !151)
!159 = distinct !DISubprogram(name: "apply_rtos_profile", linkageName: "apply_rtos_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 320, column: 17, scope: !159)
!161 = !DILocation(line: 321, column: 18, scope: !159)
!162 = !DILocation(line: 322, column: 22, scope: !159)
!163 = !DILocation(line: 323, column: 20, scope: !159)
!164 = !DILocation(line: 324, column: 24, scope: !159)
!165 = !DILocation(line: 325, column: 26, scope: !159)
!166 = !DILocation(line: 326, column: 23, scope: !159)
!167 = distinct !DISubprogram(name: "runtime_profile_for_target", linkageName: "runtime_profile_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169}
!169 = !DILocalVariable(name: "cfg", scope: !167, file: !1, line: 330, type: !44)
!170 = !DILocation(line: 330, column: 5, scope: !167)
!171 = !DILocation(line: 330, scope: !167)
!172 = !DILocation(line: 331, column: 40, scope: !167)
!173 = !DILocation(line: 332, column: 39, scope: !167)
!174 = !DILocation(line: 334, column: 22, scope: !167)
!175 = !DILocation(line: 335, column: 26, scope: !167)
!176 = !DILocation(line: 336, column: 9, scope: !167)
!177 = !DILocation(line: 339, column: 22, scope: !167)
!178 = !DILocation(line: 340, column: 26, scope: !167)
!179 = !DILocation(line: 341, column: 9, scope: !167)
!180 = !DILocation(line: 345, column: 9, scope: !167)
!181 = !DILocation(line: 349, column: 9, scope: !167)
!182 = !DILocation(line: 352, column: 21, scope: !167)
!183 = !DILocation(line: 353, column: 22, scope: !167)
!184 = !DILocation(line: 354, column: 26, scope: !167)
!185 = !DILocation(line: 355, column: 24, scope: !167)
!186 = !DILocation(line: 356, column: 28, scope: !167)
!187 = !DILocation(line: 357, column: 30, scope: !167)
!188 = !DILocation(line: 358, column: 27, scope: !167)
!189 = !DILocation(line: 359, column: 33, scope: !167)
!190 = !DILocation(line: 360, column: 33, scope: !167)
!191 = !DILocation(line: 361, column: 9, scope: !167)
!192 = !DILocation(line: 365, column: 9, scope: !167)
!193 = !DILocation(line: 369, column: 9, scope: !167)
!194 = !DILocation(line: 373, column: 9, scope: !167)
!195 = !DILocation(line: 377, column: 9, scope: !167)
!196 = !DILocation(line: 381, column: 9, scope: !167)
!197 = !DILocation(line: 385, column: 9, scope: !167)
!198 = !DILocation(line: 387, column: 33, scope: !167)
!199 = !DILocation(line: 388, column: 5, scope: !167)
!200 = distinct !DISubprogram(name: "runtime_validate_profile", linkageName: "runtime_validate_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202, !203, !204}
!202 = !DILocalVariable(name: "pn", scope: !200, file: !1, line: 396, type: !44)
!203 = !DILocalVariable(name: "pn2", scope: !200, file: !1, line: 401, type: !44)
!204 = !DILocalVariable(name: "plat", scope: !200, file: !1, line: 407, type: !44)
!205 = !DILocation(line: 393, column: 9, scope: !200)
!206 = !DILocation(line: 396, column: 9, scope: !200)
!207 = !DILocation(line: 396, scope: !200)
!208 = !DILocation(line: 398, column: 13, scope: !200)
!209 = !DILocation(line: 401, column: 5, scope: !200)
!210 = !DILocation(line: 401, scope: !200)
!211 = !DILocation(line: 404, column: 13, scope: !200)
!212 = !DILocation(line: 407, column: 5, scope: !200)
!213 = !DILocation(line: 407, scope: !200)
!214 = !DILocation(line: 410, column: 13, scope: !200)
!215 = !DILocation(line: 415, column: 13, scope: !200)
!216 = !DILocation(line: 418, column: 5, scope: !200)
!217 = distinct !DISubprogram(name: "runtime_profile_name", linkageName: "runtime_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 512, column: 5, scope: !219)
!219 = distinct !DISubprogram(name: "runtime_validate_for_target_with_fp", linkageName: "runtime_validate_for_target_with_fp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !220)
!220 = !{!221}
!221 = !DILocalVariable(name: "cfg", scope: !219, file: !1, line: 506, type: !44)
!222 = !DILocation(line: 520, column: 41, scope: !217)
!223 = !DILocation(line: 517, column: 39, scope: !217)
!224 = !DILocation(line: 518, column: 46, scope: !217)
!225 = !DILocation(line: 519, column: 41, scope: !217)
!226 = distinct !DISubprogram(name: "runtime_platform_name", linkageName: "runtime_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!227 = !DILocation(line: 534, column: 48, scope: !226)
!228 = !DILocation(line: 525, column: 41, scope: !226)
!229 = !DILocation(line: 526, column: 42, scope: !226)
!230 = !DILocation(line: 527, column: 43, scope: !226)
!231 = !DILocation(line: 528, column: 43, scope: !226)
!232 = !DILocation(line: 529, column: 45, scope: !226)
!233 = !DILocation(line: 530, column: 43, scope: !226)
!234 = !DILocation(line: 531, column: 47, scope: !226)
!235 = !DILocation(line: 532, column: 44, scope: !226)
!236 = !DILocation(line: 533, column: 46, scope: !226)
!237 = distinct !DISubprogram(name: "runtime_validate_profile_ref", linkageName: "runtime_validate_profile_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239, !240, !241}
!239 = !DILocalVariable(name: "pn", scope: !237, file: !1, line: 425, type: !44)
!240 = !DILocalVariable(name: "pn2", scope: !237, file: !1, line: 430, type: !44)
!241 = !DILocalVariable(name: "plat", scope: !237, file: !1, line: 436, type: !44)
!242 = !DILocation(line: 422, column: 9, scope: !237)
!243 = !DILocation(line: 425, column: 9, scope: !237)
!244 = !DILocation(line: 425, scope: !237)
!245 = !DILocation(line: 427, column: 13, scope: !237)
!246 = !DILocation(line: 430, column: 5, scope: !237)
!247 = !DILocation(line: 430, scope: !237)
!248 = !DILocation(line: 433, column: 13, scope: !237)
!249 = !DILocation(line: 436, column: 5, scope: !237)
!250 = !DILocation(line: 436, scope: !237)
!251 = !DILocation(line: 439, column: 13, scope: !237)
!252 = !DILocation(line: 444, column: 13, scope: !237)
!253 = !DILocation(line: 447, column: 5, scope: !237)
!254 = distinct !DISubprogram(name: "is_known_profile_target", linkageName: "is_known_profile_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 450, column: 40, scope: !254)
!256 = !DILocation(line: 451, column: 39, scope: !254)
!257 = !DILocation(line: 452, column: 40, scope: !254)
!258 = !DILocation(line: 453, column: 41, scope: !254)
!259 = !DILocation(line: 454, column: 36, scope: !254)
!260 = !DILocation(line: 455, column: 38, scope: !254)
!261 = !DILocation(line: 456, column: 31, scope: !254)
!262 = !DILocation(line: 457, column: 40, scope: !254)
!263 = !DILocation(line: 458, column: 40, scope: !254)
!264 = !DILocation(line: 459, column: 40, scope: !254)
!265 = !DILocation(line: 460, column: 37, scope: !254)
!266 = !DILocation(line: 461, column: 38, scope: !254)
!267 = !DILocation(line: 462, column: 40, scope: !254)
!268 = !DILocation(line: 463, column: 5, scope: !254)
!269 = distinct !DISubprogram(name: "runtime_validate_for_target", linkageName: "runtime_validate_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271}
!271 = !DILocalVariable(name: "cfg", scope: !269, file: !1, line: 469, type: !44)
!272 = !DILocation(line: 467, column: 9, scope: !269)
!273 = !DILocation(line: 469, column: 5, scope: !269)
!274 = !DILocation(line: 469, scope: !269)
!275 = !DILocation(line: 470, column: 5, scope: !269)
!276 = distinct !DISubprogram(name: "runtime_validate_for_target_with_threads", linkageName: "runtime_validate_for_target_with_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278}
!278 = !DILocalVariable(name: "cfg", scope: !276, file: !1, line: 476, type: !44)
!279 = !DILocation(line: 474, column: 9, scope: !276)
!280 = !DILocation(line: 476, column: 5, scope: !276)
!281 = !DILocation(line: 476, scope: !276)
!282 = !DILocation(line: 479, column: 13, scope: !276)
!283 = !DILocation(line: 482, column: 5, scope: !276)
!284 = distinct !DISubprogram(name: "runtime_validate_for_target_with_alloc", linkageName: "runtime_validate_for_target_with_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !285)
!285 = !{!286}
!286 = !DILocalVariable(name: "cfg", scope: !284, file: !1, line: 488, type: !44)
!287 = !DILocation(line: 486, column: 9, scope: !284)
!288 = !DILocation(line: 488, column: 5, scope: !284)
!289 = !DILocation(line: 488, scope: !284)
!290 = !DILocation(line: 491, column: 13, scope: !284)
!291 = !DILocation(line: 497, column: 13, scope: !284)
!292 = !DILocation(line: 500, column: 5, scope: !284)
!293 = !DILocation(line: 504, column: 9, scope: !219)
!294 = !DILocation(line: 506, column: 5, scope: !219)
!295 = !DILocation(line: 506, scope: !219)
!296 = !DILocation(line: 509, column: 13, scope: !219)
!297 = distinct !DISubprogram(name: "runtime_io_backend_name", linkageName: "runtime_io_backend_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!298 = !DILocation(line: 543, column: 39, scope: !297)
!299 = !DILocation(line: 539, column: 34, scope: !297)
!300 = !DILocation(line: 540, column: 31, scope: !297)
!301 = !DILocation(line: 541, column: 31, scope: !297)
!302 = !DILocation(line: 542, column: 38, scope: !297)
!303 = distinct !DISubprogram(name: "runtime_panic_mode_name", linkageName: "runtime_panic_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = !DILocation(line: 552, column: 42, scope: !303)
!305 = !DILocation(line: 548, column: 43, scope: !303)
!306 = !DILocation(line: 549, column: 42, scope: !303)
!307 = !DILocation(line: 550, column: 41, scope: !303)
!308 = !DILocation(line: 551, column: 41, scope: !303)
!309 = distinct !DISubprogram(name: "runtime_supports_async", linkageName: "runtime_supports_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!310 = !DILocation(line: 559, column: 13, scope: !309)
!311 = !DILocation(line: 562, column: 5, scope: !309)
!312 = distinct !DISubprogram(name: "runtime_supports_async_ref", linkageName: "runtime_supports_async_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!313 = !DILocation(line: 567, column: 13, scope: !312)
!314 = !DILocation(line: 570, column: 5, scope: !312)
!315 = distinct !DISubprogram(name: "runtime_memory_overhead", linkageName: "runtime_memory_overhead", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!316 = !DILocation(line: 581, column: 13, scope: !315)
!317 = !DILocation(line: 574, column: 39, scope: !315)
!318 = !DILocation(line: 575, column: 41, scope: !315)
!319 = !DILocation(line: 576, column: 41, scope: !315)
!320 = !DILocation(line: 579, column: 17, scope: !315)
!321 = distinct !DISubprogram(name: "runtime_memory_overhead_ref", linkageName: "runtime_memory_overhead_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!322 = !DILocation(line: 594, column: 13, scope: !321)
!323 = !DILocation(line: 587, column: 39, scope: !321)
!324 = !DILocation(line: 588, column: 41, scope: !321)
!325 = !DILocation(line: 589, column: 41, scope: !321)
!326 = !DILocation(line: 592, column: 17, scope: !321)
