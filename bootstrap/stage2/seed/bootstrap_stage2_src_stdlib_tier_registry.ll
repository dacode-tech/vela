; ModuleID = 'bootstrap/stage2/src/stdlib/tier_registry.vl'
source_filename = "bootstrap/stage2/src/stdlib/tier_registry.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.types\00" }>
@.vstr.1 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"primitive types and type utilities\00" }>
@.vstr.2 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.math\00" }>
@.vstr.3 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"arithmetic, trigonometry, numeric ops\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.string\00" }>
@.vstr.5 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"string manipulation and encoding\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.hash\00" }>
@.vstr.7 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"hashing functions\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.fmt\00" }>
@.vstr.9 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"string formatting\00" }>
@.vstr.10 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"std.collections\00" }>
@.vstr.11 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"lists, maps, sets\00" }>
@.vstr.12 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.unicode\00" }>
@.vstr.13 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"unicode code points and normalization\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.arena\00" }>
@.vstr.15 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"arena allocator\00" }>
@.vstr.16 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.encoding\00" }>
@.vstr.17 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"encoding and decoding utilities\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.sort\00" }>
@.vstr.19 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"sorting algorithms\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.os.file\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"file I/O\00" }>
@.vstr.22 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"std.os.process\00" }>
@.vstr.23 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"process management\00" }>
@.vstr.24 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"std.os.signal\00" }>
@.vstr.25 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"signal handling\00" }>
@.vstr.26 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.os.env\00" }>
@.vstr.27 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"environment variables\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.net\00" }>
@.vstr.29 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"networking primitives\00" }>
@.vstr.30 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"std.sync.thread\00" }>
@.vstr.31 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"OS threads\00" }>
@.vstr.32 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"std.sync.channel\00" }>
@.vstr.33 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"concurrent channels\00" }>
@.vstr.34 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"std.sync.atomic\00" }>
@.vstr.35 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"atomic operations\00" }>
@.vstr.36 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.http\00" }>
@.vstr.37 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"HTTP client and server\00" }>
@.vstr.38 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.json\00" }>
@.vstr.39 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"JSON parsing and serialization\00" }>
@.vstr.40 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.crypto\00" }>
@.vstr.41 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"cryptographic primitives\00" }>
@.vstr.42 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.async\00" }>
@.vstr.43 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"async runtime and futures\00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.log\00" }>
@.vstr.45 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"structured logging\00" }>
@.vstr.46 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.testing\00" }>
@.vstr.47 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"test framework utilities\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.compress\00" }>
@.vstr.49 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"compression and decompression\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.ffi\00" }>
@.vstr.51 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"C foreign function interface\00" }>
@.vstr.52 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.jni\00" }>
@.vstr.53 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"JVM native interface for Android\00" }>
@.vstr.54 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.vendor\00" }>
@.vstr.55 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vendor SDK bindings\00" }>
@.vstr.56 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.57 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.58 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux_arm64\00" }>
@.vstr.59 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux_arm64\00" }>
@.vstr.60 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.61 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.62 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.63 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.64 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.65 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.66 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.67 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.68 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.69 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.71 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.72 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"riscv_bare\00" }>
@.vstr.73 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"riscv_bare\00" }>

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

declare i64 @tier_id(i64)

declare i64 @tier_name(i64)

declare i64 @cap_id(i64)

declare i64 @cap_name(i64)

declare i64 @new_module_entry(i64, i64, i64, i64)

declare i64 @new_target_profile(i64)

declare i64 @find_module_entry(i64, i64)

declare i64 @target_has_cap(i64, i64)

declare i64 @check_module_access(i64, i64, i64)

declare i64 @list_available_modules(i64, i64)

declare i64 @list_unavailable_modules(i64, i64)

declare i64 @format_tier_error(i64, i64, i64)

define internal i64 @no_caps() !dbg !2 {
entry:
  %call = call i64 @List.new(), !dbg !5
  ret i64 %call, !dbg !5
}

declare i64 @List.new()

define internal i64 @one_cap(i64 %0) !dbg !6 {
entry:
  %c = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %c, align 8, !dbg !5
  %caps = alloca i64, align 8, !dbg !10
  %call = call i64 @List.new(), !dbg !10
  store i64 %call, ptr %caps, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %caps, !8, !DIExpression(), !15)
  %caps1 = load i64, ptr %caps, align 8, !dbg !10, !tbaa !11
  %c2 = load i64, ptr %c, align 8, !dbg !10, !tbaa !11
  %call3 = call i64 @cap_id(i64 %c2), !dbg !10
  %call4 = call i64 @List.push(i64 %caps1, i64 %call3), !dbg !10
  %caps5 = load i64, ptr %caps, align 8, !dbg !16, !tbaa !11
  ret i64 %caps5, !dbg !16
}

declare i64 @List.push(i64, i64)

define internal i64 @add_all_caps(i64 %0) !dbg !17 {
entry:
  %p = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %p, align 8, !dbg !16
  %p1 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %available_caps = load i64, ptr %field, align 8, !dbg !16
  %call = call i64 @cap_id(i64 0), !dbg !16
  %call2 = call i64 @List.push(i64 %available_caps, i64 %call), !dbg !16
  %p3 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !16
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !16
  %available_caps6 = load i64, ptr %field5, align 8, !dbg !16
  %call7 = call i64 @cap_id(i64 1), !dbg !16
  %call8 = call i64 @List.push(i64 %available_caps6, i64 %call7), !dbg !16
  %p9 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr10 = inttoptr i64 %p9 to ptr, !dbg !16
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !16
  %available_caps12 = load i64, ptr %field11, align 8, !dbg !16
  %call13 = call i64 @cap_id(i64 2), !dbg !16
  %call14 = call i64 @List.push(i64 %available_caps12, i64 %call13), !dbg !16
  %p15 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr16 = inttoptr i64 %p15 to ptr, !dbg !16
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !16
  %available_caps18 = load i64, ptr %field17, align 8, !dbg !16
  %call19 = call i64 @cap_id(i64 3), !dbg !16
  %call20 = call i64 @List.push(i64 %available_caps18, i64 %call19), !dbg !16
  %p21 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr22 = inttoptr i64 %p21 to ptr, !dbg !16
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !16
  %available_caps24 = load i64, ptr %field23, align 8, !dbg !16
  %call25 = call i64 @cap_id(i64 4), !dbg !16
  %call26 = call i64 @List.push(i64 %available_caps24, i64 %call25), !dbg !16
  %p27 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr28 = inttoptr i64 %p27 to ptr, !dbg !16
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !16
  %available_caps30 = load i64, ptr %field29, align 8, !dbg !16
  %call31 = call i64 @cap_id(i64 5), !dbg !16
  %call32 = call i64 @List.push(i64 %available_caps30, i64 %call31), !dbg !16
  %p33 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr34 = inttoptr i64 %p33 to ptr, !dbg !16
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !16
  %available_caps36 = load i64, ptr %field35, align 8, !dbg !16
  %call37 = call i64 @cap_id(i64 6), !dbg !16
  %call38 = call i64 @List.push(i64 %available_caps36, i64 %call37), !dbg !16
  %p39 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %s.ptr40 = inttoptr i64 %p39 to ptr, !dbg !16
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !16
  %available_caps42 = load i64, ptr %field41, align 8, !dbg !16
  %call43 = call i64 @cap_id(i64 8), !dbg !16
  %call44 = call i64 @List.push(i64 %available_caps42, i64 %call43), !dbg !16
  ret i64 %call44, !dbg !16
}

define i64 @register_stdlib_modules(i64 %0) !dbg !18 {
entry:
  %entries = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %entries, align 8, !dbg !16
  %entries1 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call = call i64 @no_caps(), !dbg !16
  %call2 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 0, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !16
  %1 = call i64 @__typed_list_push_8(i64 %entries1, i64 %call2), !dbg !16
  %entries3 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call4 = call i64 @no_caps(), !dbg !16
  %call5 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 0, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !16
  %2 = call i64 @__typed_list_push_8(i64 %entries3, i64 %call5), !dbg !16
  %entries6 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call7 = call i64 @no_caps(), !dbg !16
  %call8 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 0, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !16
  %3 = call i64 @__typed_list_push_8(i64 %entries6, i64 %call8), !dbg !16
  %entries9 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call10 = call i64 @no_caps(), !dbg !16
  %call11 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 0, i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !16
  %4 = call i64 @__typed_list_push_8(i64 %entries9, i64 %call11), !dbg !16
  %entries12 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call13 = call i64 @no_caps(), !dbg !16
  %call14 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 0, i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !16
  %5 = call i64 @__typed_list_push_8(i64 %entries12, i64 %call14), !dbg !16
  %entries15 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call16 = call i64 @no_caps(), !dbg !16
  %call17 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 0, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !16
  %6 = call i64 @__typed_list_push_8(i64 %entries15, i64 %call17), !dbg !16
  %entries18 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call19 = call i64 @no_caps(), !dbg !16
  %call20 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 0, i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !16
  %7 = call i64 @__typed_list_push_8(i64 %entries18, i64 %call20), !dbg !16
  %entries21 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call22 = call i64 @no_caps(), !dbg !16
  %call23 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 0, i64 %call22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !16
  %8 = call i64 @__typed_list_push_8(i64 %entries21, i64 %call23), !dbg !16
  %entries24 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call25 = call i64 @no_caps(), !dbg !16
  %call26 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 0, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !16
  %9 = call i64 @__typed_list_push_8(i64 %entries24, i64 %call26), !dbg !16
  %entries27 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call28 = call i64 @no_caps(), !dbg !16
  %call29 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 0, i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !16
  %10 = call i64 @__typed_list_push_8(i64 %entries27, i64 %call29), !dbg !16
  %entries30 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call31 = call i64 @one_cap(i64 0), !dbg !16
  %call32 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 1, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !16
  %11 = call i64 @__typed_list_push_8(i64 %entries30, i64 %call32), !dbg !16
  %entries33 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call34 = call i64 @one_cap(i64 5), !dbg !16
  %call35 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 1, i64 %call34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !16
  %12 = call i64 @__typed_list_push_8(i64 %entries33, i64 %call35), !dbg !16
  %entries36 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call37 = call i64 @one_cap(i64 4), !dbg !16
  %call38 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 1, i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !16
  %13 = call i64 @__typed_list_push_8(i64 %entries36, i64 %call38), !dbg !16
  %entries39 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call40 = call i64 @one_cap(i64 8), !dbg !16
  %call41 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 1, i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !16
  %14 = call i64 @__typed_list_push_8(i64 %entries39, i64 %call41), !dbg !16
  %entries42 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call43 = call i64 @one_cap(i64 1), !dbg !16
  %call44 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 1, i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !16
  %15 = call i64 @__typed_list_push_8(i64 %entries42, i64 %call44), !dbg !16
  %entries45 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call46 = call i64 @one_cap(i64 2), !dbg !16
  %call47 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 1, i64 %call46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !16
  %16 = call i64 @__typed_list_push_8(i64 %entries45, i64 %call47), !dbg !16
  %entries48 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call49 = call i64 @one_cap(i64 2), !dbg !16
  %call50 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 1, i64 %call49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !16
  %17 = call i64 @__typed_list_push_8(i64 %entries48, i64 %call50), !dbg !16
  %entries51 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call52 = call i64 @one_cap(i64 3), !dbg !16
  %call53 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 1, i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !16
  %18 = call i64 @__typed_list_push_8(i64 %entries51, i64 %call53), !dbg !16
  %entries54 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call55 = call i64 @no_caps(), !dbg !16
  %call56 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 2, i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !16
  %19 = call i64 @__typed_list_push_8(i64 %entries54, i64 %call56), !dbg !16
  %entries57 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call58 = call i64 @no_caps(), !dbg !16
  %call59 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 2, i64 %call58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !16
  %20 = call i64 @__typed_list_push_8(i64 %entries57, i64 %call59), !dbg !16
  %entries60 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call61 = call i64 @no_caps(), !dbg !16
  %call62 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 2, i64 %call61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !16
  %21 = call i64 @__typed_list_push_8(i64 %entries60, i64 %call62), !dbg !16
  %entries63 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call64 = call i64 @no_caps(), !dbg !16
  %call65 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 2, i64 %call64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !16
  %22 = call i64 @__typed_list_push_8(i64 %entries63, i64 %call65), !dbg !16
  %entries66 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call67 = call i64 @no_caps(), !dbg !16
  %call68 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 2, i64 %call67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !16
  %23 = call i64 @__typed_list_push_8(i64 %entries66, i64 %call68), !dbg !16
  %entries69 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call70 = call i64 @no_caps(), !dbg !16
  %call71 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 2, i64 %call70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !16
  %24 = call i64 @__typed_list_push_8(i64 %entries69, i64 %call71), !dbg !16
  %entries72 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call73 = call i64 @no_caps(), !dbg !16
  %call74 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 2, i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !16
  %25 = call i64 @__typed_list_push_8(i64 %entries72, i64 %call74), !dbg !16
  %entries75 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call76 = call i64 @no_caps(), !dbg !16
  %call77 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 3, i64 %call76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !16
  %26 = call i64 @__typed_list_push_8(i64 %entries75, i64 %call77), !dbg !16
  %entries78 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call79 = call i64 @no_caps(), !dbg !16
  %call80 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 3, i64 %call79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !16
  %27 = call i64 @__typed_list_push_8(i64 %entries78, i64 %call80), !dbg !16
  %entries81 = load i64, ptr %entries, align 8, !dbg !16, !tbaa !11
  %call82 = call i64 @no_caps(), !dbg !16
  %call83 = call i64 @new_module_entry(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 3, i64 %call82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !16
  %28 = call i64 @__typed_list_push_8(i64 %entries81, i64 %call83), !dbg !16
  ret i64 %28, !dbg !16
}

declare i64 @__typed_list_push_8(i64, i64)

define i64 @profile_for_target(i64 %0) !dbg !19 {
entry:
  %target_name = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %target_name, align 8, !dbg !16
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !16, !tbaa !11
  %streq = call i64 @str_eq(i64 %target_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !16
  %cond = trunc i64 %streq to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  %p = alloca i64, align 8, !dbg !30
  %call = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !30
  store i64 %call, ptr %p, align 8, !dbg !30, !tbaa !11
    #dbg_declare(ptr %p, !21, !DIExpression(), !31)
  %p2 = load i64, ptr %p, align 8, !dbg !30, !tbaa !11
  %ref = load ptr, ptr %p, align 8, !dbg !30, !tbaa !32
  %call3 = call i64 @add_all_caps(ptr %ref), !dbg !30
  %p4 = load i64, ptr %p, align 8, !dbg !34, !tbaa !11
  %s.ptr = inttoptr i64 %p4 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !34
  store i64 2, ptr %field, align 8, !dbg !34
  %p5 = load i64, ptr %p, align 8, !dbg !35, !tbaa !11
  %s.ptr6 = inttoptr i64 %p5 to ptr, !dbg !35
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !35
  store i64 1, ptr %field7, align 8, !dbg !35
  %p8 = load i64, ptr %p, align 8, !dbg !36, !tbaa !11
  %s.ptr9 = inttoptr i64 %p8 to ptr, !dbg !36
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !36
  store i64 1, ptr %field10, align 8, !dbg !36
  %p11 = load i64, ptr %p, align 8, !dbg !37, !tbaa !11
  %s.ptr12 = inttoptr i64 %p11 to ptr, !dbg !37
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 5, !dbg !37
  store i64 1, ptr %field13, align 8, !dbg !37
  %p14 = load i64, ptr %p, align 8, !dbg !38, !tbaa !11
  ret i64 %p14, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %target_name15 = load i64, ptr %target_name, align 8, !dbg !38, !tbaa !11
  %streq16 = call i64 @str_eq(i64 %target_name15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !38
  %cond17 = trunc i64 %streq16 to i1, !dbg !38
  br i1 %cond17, label %then18, label %else19, !dbg !38

then18:                                           ; preds = %merge
  %p21 = alloca i64, align 8, !dbg !39
  %call22 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !39
  store i64 %call22, ptr %p21, align 8, !dbg !39, !tbaa !11
    #dbg_declare(ptr %p21, !22, !DIExpression(), !40)
  %p23 = load i64, ptr %p21, align 8, !dbg !39, !tbaa !11
  %ref24 = load ptr, ptr %p21, align 8, !dbg !39, !tbaa !32
  %call25 = call i64 @add_all_caps(ptr %ref24), !dbg !39
  %p26 = load i64, ptr %p21, align 8, !dbg !41, !tbaa !11
  %s.ptr27 = inttoptr i64 %p26 to ptr, !dbg !41
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !41
  store i64 2, ptr %field28, align 8, !dbg !41
  %p29 = load i64, ptr %p21, align 8, !dbg !42, !tbaa !11
  %s.ptr30 = inttoptr i64 %p29 to ptr, !dbg !42
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !42
  store i64 1, ptr %field31, align 8, !dbg !42
  %p32 = load i64, ptr %p21, align 8, !dbg !43, !tbaa !11
  %s.ptr33 = inttoptr i64 %p32 to ptr, !dbg !43
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !43
  store i64 1, ptr %field34, align 8, !dbg !43
  %p35 = load i64, ptr %p21, align 8, !dbg !44, !tbaa !11
  %s.ptr36 = inttoptr i64 %p35 to ptr, !dbg !44
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 5, !dbg !44
  store i64 1, ptr %field37, align 8, !dbg !44
  %p38 = load i64, ptr %p21, align 8, !dbg !45, !tbaa !11
  ret i64 %p38, !dbg !45

else19:                                           ; preds = %merge
  br label %merge20, !dbg !45

merge20:                                          ; preds = %else19
  %target_name39 = load i64, ptr %target_name, align 8, !dbg !45, !tbaa !11
  %streq40 = call i64 @str_eq(i64 %target_name39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !45
  %cond41 = trunc i64 %streq40 to i1, !dbg !45
  br i1 %cond41, label %then42, label %else43, !dbg !45

then42:                                           ; preds = %merge20
  %p45 = alloca i64, align 8, !dbg !46
  %call46 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !46
  store i64 %call46, ptr %p45, align 8, !dbg !46, !tbaa !11
    #dbg_declare(ptr %p45, !23, !DIExpression(), !47)
  %p47 = load i64, ptr %p45, align 8, !dbg !46, !tbaa !11
  %ref48 = load ptr, ptr %p45, align 8, !dbg !46, !tbaa !32
  %call49 = call i64 @add_all_caps(ptr %ref48), !dbg !46
  %p50 = load i64, ptr %p45, align 8, !dbg !48, !tbaa !11
  %s.ptr51 = inttoptr i64 %p50 to ptr, !dbg !48
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !48
  store i64 2, ptr %field52, align 8, !dbg !48
  %p53 = load i64, ptr %p45, align 8, !dbg !49, !tbaa !11
  %s.ptr54 = inttoptr i64 %p53 to ptr, !dbg !49
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 3, !dbg !49
  store i64 1, ptr %field55, align 8, !dbg !49
  %p56 = load i64, ptr %p45, align 8, !dbg !50, !tbaa !11
  %s.ptr57 = inttoptr i64 %p56 to ptr, !dbg !50
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 4, !dbg !50
  store i64 1, ptr %field58, align 8, !dbg !50
  %p59 = load i64, ptr %p45, align 8, !dbg !51, !tbaa !11
  %s.ptr60 = inttoptr i64 %p59 to ptr, !dbg !51
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 5, !dbg !51
  store i64 1, ptr %field61, align 8, !dbg !51
  %p62 = load i64, ptr %p45, align 8, !dbg !52, !tbaa !11
  ret i64 %p62, !dbg !52

else43:                                           ; preds = %merge20
  br label %merge44, !dbg !52

merge44:                                          ; preds = %else43
  %target_name63 = load i64, ptr %target_name, align 8, !dbg !52, !tbaa !11
  %streq64 = call i64 @str_eq(i64 %target_name63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !52
  %cond65 = trunc i64 %streq64 to i1, !dbg !52
  br i1 %cond65, label %then66, label %else67, !dbg !52

then66:                                           ; preds = %merge44
  %p69 = alloca i64, align 8, !dbg !53
  %call70 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !53
  store i64 %call70, ptr %p69, align 8, !dbg !53, !tbaa !11
    #dbg_declare(ptr %p69, !24, !DIExpression(), !54)
  %p71 = load i64, ptr %p69, align 8, !dbg !53, !tbaa !11
  %s.ptr72 = inttoptr i64 %p71 to ptr, !dbg !53
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 1, !dbg !53
  %available_caps = load i64, ptr %field73, align 8, !dbg !53
  %call74 = call i64 @cap_id(i64 0), !dbg !53
  %call75 = call i64 @List.push(i64 %available_caps, i64 %call74), !dbg !53
  %p76 = load i64, ptr %p69, align 8, !dbg !53, !tbaa !11
  %s.ptr77 = inttoptr i64 %p76 to ptr, !dbg !53
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 1, !dbg !53
  %available_caps79 = load i64, ptr %field78, align 8, !dbg !53
  %call80 = call i64 @cap_id(i64 1), !dbg !53
  %call81 = call i64 @List.push(i64 %available_caps79, i64 %call80), !dbg !53
  %p82 = load i64, ptr %p69, align 8, !dbg !53, !tbaa !11
  %s.ptr83 = inttoptr i64 %p82 to ptr, !dbg !53
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !53
  %available_caps85 = load i64, ptr %field84, align 8, !dbg !53
  %call86 = call i64 @cap_id(i64 3), !dbg !53
  %call87 = call i64 @List.push(i64 %available_caps85, i64 %call86), !dbg !53
  %p88 = load i64, ptr %p69, align 8, !dbg !53, !tbaa !11
  %s.ptr89 = inttoptr i64 %p88 to ptr, !dbg !53
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 1, !dbg !53
  %available_caps91 = load i64, ptr %field90, align 8, !dbg !53
  %call92 = call i64 @cap_id(i64 7), !dbg !53
  %call93 = call i64 @List.push(i64 %available_caps91, i64 %call92), !dbg !53
  %p94 = load i64, ptr %p69, align 8, !dbg !53, !tbaa !11
  %s.ptr95 = inttoptr i64 %p94 to ptr, !dbg !53
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 1, !dbg !53
  %available_caps97 = load i64, ptr %field96, align 8, !dbg !53
  %call98 = call i64 @cap_id(i64 8), !dbg !53
  %call99 = call i64 @List.push(i64 %available_caps97, i64 %call98), !dbg !53
  %p100 = load i64, ptr %p69, align 8, !dbg !55, !tbaa !11
  %s.ptr101 = inttoptr i64 %p100 to ptr, !dbg !55
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 2, !dbg !55
  store i64 2, ptr %field102, align 8, !dbg !55
  %p103 = load i64, ptr %p69, align 8, !dbg !56, !tbaa !11
  %s.ptr104 = inttoptr i64 %p103 to ptr, !dbg !56
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 3, !dbg !56
  store i64 0, ptr %field105, align 8, !dbg !56
  %p106 = load i64, ptr %p69, align 8, !dbg !57, !tbaa !11
  %s.ptr107 = inttoptr i64 %p106 to ptr, !dbg !57
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 4, !dbg !57
  store i64 0, ptr %field108, align 8, !dbg !57
  %p109 = load i64, ptr %p69, align 8, !dbg !58, !tbaa !11
  %s.ptr110 = inttoptr i64 %p109 to ptr, !dbg !58
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 5, !dbg !58
  store i64 1, ptr %field111, align 8, !dbg !58
  %p112 = load i64, ptr %p69, align 8, !dbg !59, !tbaa !11
  ret i64 %p112, !dbg !59

else67:                                           ; preds = %merge44
  br label %merge68, !dbg !59

merge68:                                          ; preds = %else67
  %target_name113 = load i64, ptr %target_name, align 8, !dbg !59, !tbaa !11
  %streq114 = call i64 @str_eq(i64 %target_name113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !59
  %cond115 = trunc i64 %streq114 to i1, !dbg !59
  br i1 %cond115, label %then116, label %else117, !dbg !59

then116:                                          ; preds = %merge68
  %p119 = alloca i64, align 8, !dbg !60
  %call120 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !60
  store i64 %call120, ptr %p119, align 8, !dbg !60, !tbaa !11
    #dbg_declare(ptr %p119, !25, !DIExpression(), !61)
  %p121 = load i64, ptr %p119, align 8, !dbg !60, !tbaa !11
  %s.ptr122 = inttoptr i64 %p121 to ptr, !dbg !60
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 1, !dbg !60
  %available_caps124 = load i64, ptr %field123, align 8, !dbg !60
  %call125 = call i64 @cap_id(i64 3), !dbg !60
  %call126 = call i64 @List.push(i64 %available_caps124, i64 %call125), !dbg !60
  %p127 = load i64, ptr %p119, align 8, !dbg !60, !tbaa !11
  %s.ptr128 = inttoptr i64 %p127 to ptr, !dbg !60
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 1, !dbg !60
  %available_caps130 = load i64, ptr %field129, align 8, !dbg !60
  %call131 = call i64 @cap_id(i64 9), !dbg !60
  %call132 = call i64 @List.push(i64 %available_caps130, i64 %call131), !dbg !60
  %p133 = load i64, ptr %p119, align 8, !dbg !62, !tbaa !11
  %s.ptr134 = inttoptr i64 %p133 to ptr, !dbg !62
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 2, !dbg !62
  store i64 2, ptr %field135, align 8, !dbg !62
  %p136 = load i64, ptr %p119, align 8, !dbg !63, !tbaa !11
  %s.ptr137 = inttoptr i64 %p136 to ptr, !dbg !63
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 3, !dbg !63
  store i64 0, ptr %field138, align 8, !dbg !63
  %p139 = load i64, ptr %p119, align 8, !dbg !64, !tbaa !11
  %s.ptr140 = inttoptr i64 %p139 to ptr, !dbg !64
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 4, !dbg !64
  store i64 0, ptr %field141, align 8, !dbg !64
  %p142 = load i64, ptr %p119, align 8, !dbg !65, !tbaa !11
  %s.ptr143 = inttoptr i64 %p142 to ptr, !dbg !65
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 5, !dbg !65
  store i64 0, ptr %field144, align 8, !dbg !65
  %p145 = load i64, ptr %p119, align 8, !dbg !66, !tbaa !11
  ret i64 %p145, !dbg !66

else117:                                          ; preds = %merge68
  br label %merge118, !dbg !66

merge118:                                         ; preds = %else117
  %target_name146 = load i64, ptr %target_name, align 8, !dbg !66, !tbaa !11
  %streq147 = call i64 @str_eq(i64 %target_name146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !66
  %cond148 = trunc i64 %streq147 to i1, !dbg !66
  br i1 %cond148, label %then149, label %else150, !dbg !66

then149:                                          ; preds = %merge118
  %p152 = alloca i64, align 8, !dbg !67
  %call153 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !67
  store i64 %call153, ptr %p152, align 8, !dbg !67, !tbaa !11
    #dbg_declare(ptr %p152, !26, !DIExpression(), !68)
  %p154 = load i64, ptr %p152, align 8, !dbg !67, !tbaa !11
  %s.ptr155 = inttoptr i64 %p154 to ptr, !dbg !67
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 1, !dbg !67
  %available_caps157 = load i64, ptr %field156, align 8, !dbg !67
  %call158 = call i64 @cap_id(i64 3), !dbg !67
  %call159 = call i64 @List.push(i64 %available_caps157, i64 %call158), !dbg !67
  %p160 = load i64, ptr %p152, align 8, !dbg !69, !tbaa !11
  %s.ptr161 = inttoptr i64 %p160 to ptr, !dbg !69
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 2, !dbg !69
  store i64 2, ptr %field162, align 8, !dbg !69
  %p163 = load i64, ptr %p152, align 8, !dbg !70, !tbaa !11
  %s.ptr164 = inttoptr i64 %p163 to ptr, !dbg !70
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 3, !dbg !70
  store i64 0, ptr %field165, align 8, !dbg !70
  %p166 = load i64, ptr %p152, align 8, !dbg !71, !tbaa !11
  %s.ptr167 = inttoptr i64 %p166 to ptr, !dbg !71
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 4, !dbg !71
  store i64 0, ptr %field168, align 8, !dbg !71
  %p169 = load i64, ptr %p152, align 8, !dbg !72, !tbaa !11
  %s.ptr170 = inttoptr i64 %p169 to ptr, !dbg !72
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 5, !dbg !72
  store i64 0, ptr %field171, align 8, !dbg !72
  %p172 = load i64, ptr %p152, align 8, !dbg !73, !tbaa !11
  ret i64 %p172, !dbg !73

else150:                                          ; preds = %merge118
  br label %merge151, !dbg !73

merge151:                                         ; preds = %else150
  %target_name173 = load i64, ptr %target_name, align 8, !dbg !73, !tbaa !11
  %streq174 = call i64 @str_eq(i64 %target_name173, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !73
  %cond175 = trunc i64 %streq174 to i1, !dbg !73
  br i1 %cond175, label %then176, label %else177, !dbg !73

then176:                                          ; preds = %merge151
  %p179 = alloca i64, align 8, !dbg !74
  %call180 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call180, ptr %p179, align 8, !dbg !74, !tbaa !11
    #dbg_declare(ptr %p179, !27, !DIExpression(), !75)
  %p181 = load i64, ptr %p179, align 8, !dbg !74, !tbaa !11
  %s.ptr182 = inttoptr i64 %p181 to ptr, !dbg !74
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 1, !dbg !74
  %available_caps184 = load i64, ptr %field183, align 8, !dbg !74
  %call185 = call i64 @cap_id(i64 3), !dbg !74
  %call186 = call i64 @List.push(i64 %available_caps184, i64 %call185), !dbg !74
  %p187 = load i64, ptr %p179, align 8, !dbg !76, !tbaa !11
  %s.ptr188 = inttoptr i64 %p187 to ptr, !dbg !76
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 2, !dbg !76
  store i64 2, ptr %field189, align 8, !dbg !76
  %p190 = load i64, ptr %p179, align 8, !dbg !77, !tbaa !11
  %s.ptr191 = inttoptr i64 %p190 to ptr, !dbg !77
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 3, !dbg !77
  store i64 0, ptr %field192, align 8, !dbg !77
  %p193 = load i64, ptr %p179, align 8, !dbg !78, !tbaa !11
  %s.ptr194 = inttoptr i64 %p193 to ptr, !dbg !78
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 4, !dbg !78
  store i64 0, ptr %field195, align 8, !dbg !78
  %p196 = load i64, ptr %p179, align 8, !dbg !79, !tbaa !11
  %s.ptr197 = inttoptr i64 %p196 to ptr, !dbg !79
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr197, i32 0, i32 5, !dbg !79
  store i64 0, ptr %field198, align 8, !dbg !79
  %p199 = load i64, ptr %p179, align 8, !dbg !80, !tbaa !11
  ret i64 %p199, !dbg !80

else177:                                          ; preds = %merge151
  br label %merge178, !dbg !80

merge178:                                         ; preds = %else177
  %target_name200 = load i64, ptr %target_name, align 8, !dbg !80, !tbaa !11
  %streq201 = call i64 @str_eq(i64 %target_name200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !80
  %cond202 = trunc i64 %streq201 to i1, !dbg !80
  br i1 %cond202, label %then203, label %else204, !dbg !80

then203:                                          ; preds = %merge178
  %p206 = alloca i64, align 8, !dbg !81
  %call207 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !81
  store i64 %call207, ptr %p206, align 8, !dbg !81, !tbaa !11
    #dbg_declare(ptr %p206, !28, !DIExpression(), !82)
  %p208 = load i64, ptr %p206, align 8, !dbg !83, !tbaa !11
  %s.ptr209 = inttoptr i64 %p208 to ptr, !dbg !83
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 2, !dbg !83
  store i64 0, ptr %field210, align 8, !dbg !83
  %p211 = load i64, ptr %p206, align 8, !dbg !84, !tbaa !11
  ret i64 %p211, !dbg !84

else204:                                          ; preds = %merge178
  br label %merge205, !dbg !84

merge205:                                         ; preds = %else204
  %target_name212 = load i64, ptr %target_name, align 8, !dbg !84, !tbaa !11
  %streq213 = call i64 @str_eq(i64 %target_name212, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !84
  %cond214 = trunc i64 %streq213 to i1, !dbg !84
  br i1 %cond214, label %then215, label %else216, !dbg !84

then215:                                          ; preds = %merge205
  %p218 = alloca i64, align 8, !dbg !85
  %call219 = call i64 @new_target_profile(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !85
  store i64 %call219, ptr %p218, align 8, !dbg !85, !tbaa !11
    #dbg_declare(ptr %p218, !29, !DIExpression(), !86)
  %p220 = load i64, ptr %p218, align 8, !dbg !85, !tbaa !11
  %s.ptr221 = inttoptr i64 %p220 to ptr, !dbg !85
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr221, i32 0, i32 1, !dbg !85
  %available_caps223 = load i64, ptr %field222, align 8, !dbg !85
  %call224 = call i64 @cap_id(i64 3), !dbg !85
  %call225 = call i64 @List.push(i64 %available_caps223, i64 %call224), !dbg !85
  %p226 = load i64, ptr %p218, align 8, !dbg !87, !tbaa !11
  %s.ptr227 = inttoptr i64 %p226 to ptr, !dbg !87
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr227, i32 0, i32 2, !dbg !87
  store i64 2, ptr %field228, align 8, !dbg !87
  %p229 = load i64, ptr %p218, align 8, !dbg !88, !tbaa !11
  %s.ptr230 = inttoptr i64 %p229 to ptr, !dbg !88
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr230, i32 0, i32 3, !dbg !88
  store i64 0, ptr %field231, align 8, !dbg !88
  %p232 = load i64, ptr %p218, align 8, !dbg !89, !tbaa !11
  %s.ptr233 = inttoptr i64 %p232 to ptr, !dbg !89
  %field234 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr233, i32 0, i32 4, !dbg !89
  store i64 0, ptr %field234, align 8, !dbg !89
  %p235 = load i64, ptr %p218, align 8, !dbg !90, !tbaa !11
  %s.ptr236 = inttoptr i64 %p235 to ptr, !dbg !90
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 5, !dbg !90
  store i64 0, ptr %field237, align 8, !dbg !90
  %p238 = load i64, ptr %p218, align 8, !dbg !91, !tbaa !11
  ret i64 %p238, !dbg !91

else216:                                          ; preds = %merge205
  br label %merge217, !dbg !91

merge217:                                         ; preds = %else216
  %target_name239 = load i64, ptr %target_name, align 8, !dbg !92, !tbaa !11
  %call240 = call i64 @new_target_profile(i64 %target_name239), !dbg !92
  ret i64 %call240, !dbg !92
}

declare i64 @str_eq(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/tier_registry.vl", directory: ".")
!2 = distinct !DISubprogram(name: "no_caps", linkageName: "no_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 85, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "one_cap", linkageName: "one_cap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "caps", scope: !6, file: !1, line: 89, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 89, column: 5, scope: !6)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 89, scope: !6)
!16 = !DILocation(line: 91, column: 5, scope: !6)
!17 = distinct !DISubprogram(name: "add_all_caps", linkageName: "add_all_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = distinct !DISubprogram(name: "register_stdlib_modules", linkageName: "register_stdlib_modules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = distinct !DISubprogram(name: "profile_for_target", linkageName: "profile_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !22, !23, !24, !25, !26, !27, !28, !29}
!21 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 154, type: !9)
!22 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 163, type: !9)
!23 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 172, type: !9)
!24 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 183, type: !9)
!25 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 198, type: !9)
!26 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 210, type: !9)
!27 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 219, type: !9)
!28 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 230, type: !9)
!29 = !DILocalVariable(name: "p", scope: !19, file: !1, line: 237, type: !9)
!30 = !DILocation(line: 154, column: 9, scope: !19)
!31 = !DILocation(line: 154, scope: !19)
!32 = !{!33, !33, i64 0}
!33 = !{!"vela_ptr", !13, i64 0}
!34 = !DILocation(line: 156, column: 20, scope: !19)
!35 = !DILocation(line: 157, column: 17, scope: !19)
!36 = !DILocation(line: 158, column: 23, scope: !19)
!37 = !DILocation(line: 159, column: 25, scope: !19)
!38 = !DILocation(line: 160, column: 9, scope: !19)
!39 = !DILocation(line: 163, column: 9, scope: !19)
!40 = !DILocation(line: 163, scope: !19)
!41 = !DILocation(line: 165, column: 20, scope: !19)
!42 = !DILocation(line: 166, column: 17, scope: !19)
!43 = !DILocation(line: 167, column: 23, scope: !19)
!44 = !DILocation(line: 168, column: 25, scope: !19)
!45 = !DILocation(line: 169, column: 9, scope: !19)
!46 = !DILocation(line: 172, column: 9, scope: !19)
!47 = !DILocation(line: 172, scope: !19)
!48 = !DILocation(line: 174, column: 20, scope: !19)
!49 = !DILocation(line: 175, column: 17, scope: !19)
!50 = !DILocation(line: 176, column: 23, scope: !19)
!51 = !DILocation(line: 177, column: 25, scope: !19)
!52 = !DILocation(line: 178, column: 9, scope: !19)
!53 = !DILocation(line: 183, column: 9, scope: !19)
!54 = !DILocation(line: 183, scope: !19)
!55 = !DILocation(line: 189, column: 20, scope: !19)
!56 = !DILocation(line: 190, column: 17, scope: !19)
!57 = !DILocation(line: 191, column: 23, scope: !19)
!58 = !DILocation(line: 192, column: 25, scope: !19)
!59 = !DILocation(line: 193, column: 9, scope: !19)
!60 = !DILocation(line: 198, column: 9, scope: !19)
!61 = !DILocation(line: 198, scope: !19)
!62 = !DILocation(line: 201, column: 20, scope: !19)
!63 = !DILocation(line: 202, column: 17, scope: !19)
!64 = !DILocation(line: 203, column: 23, scope: !19)
!65 = !DILocation(line: 204, column: 25, scope: !19)
!66 = !DILocation(line: 205, column: 9, scope: !19)
!67 = !DILocation(line: 210, column: 9, scope: !19)
!68 = !DILocation(line: 210, scope: !19)
!69 = !DILocation(line: 212, column: 20, scope: !19)
!70 = !DILocation(line: 213, column: 17, scope: !19)
!71 = !DILocation(line: 214, column: 23, scope: !19)
!72 = !DILocation(line: 215, column: 25, scope: !19)
!73 = !DILocation(line: 216, column: 9, scope: !19)
!74 = !DILocation(line: 219, column: 9, scope: !19)
!75 = !DILocation(line: 219, scope: !19)
!76 = !DILocation(line: 221, column: 20, scope: !19)
!77 = !DILocation(line: 222, column: 17, scope: !19)
!78 = !DILocation(line: 223, column: 23, scope: !19)
!79 = !DILocation(line: 224, column: 25, scope: !19)
!80 = !DILocation(line: 225, column: 9, scope: !19)
!81 = !DILocation(line: 230, column: 9, scope: !19)
!82 = !DILocation(line: 230, scope: !19)
!83 = !DILocation(line: 231, column: 20, scope: !19)
!84 = !DILocation(line: 232, column: 9, scope: !19)
!85 = !DILocation(line: 237, column: 9, scope: !19)
!86 = !DILocation(line: 237, scope: !19)
!87 = !DILocation(line: 239, column: 20, scope: !19)
!88 = !DILocation(line: 240, column: 17, scope: !19)
!89 = !DILocation(line: 241, column: 23, scope: !19)
!90 = !DILocation(line: 242, column: 25, scope: !19)
!91 = !DILocation(line: 243, column: 9, scope: !19)
!92 = !DILocation(line: 247, column: 5, scope: !19)
