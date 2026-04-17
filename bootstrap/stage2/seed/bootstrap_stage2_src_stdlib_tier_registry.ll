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

declare i32 @tier_id(i64)

declare ptr @tier_name(i64)

declare i32 @cap_id(i64)

declare ptr @cap_name(i64)

declare ptr @new_module_entry(ptr, i64, ptr, ptr)

declare ptr @new_target_profile(ptr)

declare i32 @find_module_entry(ptr, ptr)

declare i1 @target_has_cap(ptr, i32)

declare ptr @check_module_access(ptr, ptr, ptr)

declare ptr @list_available_modules(ptr, ptr)

declare ptr @list_unavailable_modules(ptr, ptr)

declare ptr @format_tier_error(ptr, ptr, ptr)

define internal ptr @no_caps() !dbg !2 {
entry:
  %call = call i64 @List.new(), !dbg !5
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare i64 @List.new()

define internal ptr @one_cap(i64 %0) !dbg !6 {
entry:
  %c = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %c, align 8, !dbg !5
  %caps = alloca i64, align 8, !dbg !10
  %call = call i64 @List.new(), !dbg !10
  store i64 %call, ptr %caps, align 8, !dbg !10
    #dbg_declare(ptr %caps, !8, !DIExpression(), !11)
  %caps1 = load i64, ptr %caps, align 8, !dbg !10
  %c2 = load i64, ptr %c, align 8, !dbg !10
  %a.ptr = inttoptr i64 %c2 to ptr, !dbg !10
  %call3 = call i32 @cap_id(ptr %a.ptr), !dbg !10
  %p.nat = sext i32 %call3 to i64, !dbg !10
  %call4 = call i64 @List.push(i64 %caps1, i64 %p.nat), !dbg !10
  %caps5 = load i64, ptr %caps, align 8, !dbg !12
  %ret.ptr = inttoptr i64 %caps5 to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12
}

declare i64 @List.push(i64, i64)

define internal void @add_all_caps(ptr %0) !dbg !13 {
entry:
  %p = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %p, align 8, !dbg !12
  %p1 = load ptr, ptr %p, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !12
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !12
  %available_caps = load i64, ptr %field, align 8, !dbg !12
  %call = call i32 @cap_id(ptr null), !dbg !12
  %p.nat = sext i32 %call to i64, !dbg !12
  %call2 = call i64 @List.push(i64 %available_caps, i64 %p.nat), !dbg !12
  %p3 = load ptr, ptr %p, align 8, !dbg !12
  %v.i644 = ptrtoint ptr %p3 to i64, !dbg !12
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !12
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !12
  %available_caps7 = load i64, ptr %field6, align 8, !dbg !12
  %call8 = call i32 @cap_id(ptr inttoptr (i64 1 to ptr)), !dbg !12
  %p.nat9 = sext i32 %call8 to i64, !dbg !12
  %call10 = call i64 @List.push(i64 %available_caps7, i64 %p.nat9), !dbg !12
  %p11 = load ptr, ptr %p, align 8, !dbg !12
  %v.i6412 = ptrtoint ptr %p11 to i64, !dbg !12
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !12
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !12
  %available_caps15 = load i64, ptr %field14, align 8, !dbg !12
  %call16 = call i32 @cap_id(ptr inttoptr (i64 2 to ptr)), !dbg !12
  %p.nat17 = sext i32 %call16 to i64, !dbg !12
  %call18 = call i64 @List.push(i64 %available_caps15, i64 %p.nat17), !dbg !12
  %p19 = load ptr, ptr %p, align 8, !dbg !12
  %v.i6420 = ptrtoint ptr %p19 to i64, !dbg !12
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !12
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !12
  %available_caps23 = load i64, ptr %field22, align 8, !dbg !12
  %call24 = call i32 @cap_id(ptr inttoptr (i64 3 to ptr)), !dbg !12
  %p.nat25 = sext i32 %call24 to i64, !dbg !12
  %call26 = call i64 @List.push(i64 %available_caps23, i64 %p.nat25), !dbg !12
  %p27 = load ptr, ptr %p, align 8, !dbg !12
  %v.i6428 = ptrtoint ptr %p27 to i64, !dbg !12
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !12
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !12
  %available_caps31 = load i64, ptr %field30, align 8, !dbg !12
  %call32 = call i32 @cap_id(ptr inttoptr (i64 4 to ptr)), !dbg !12
  %p.nat33 = sext i32 %call32 to i64, !dbg !12
  %call34 = call i64 @List.push(i64 %available_caps31, i64 %p.nat33), !dbg !12
  %p35 = load ptr, ptr %p, align 8, !dbg !12
  %v.i6436 = ptrtoint ptr %p35 to i64, !dbg !12
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !12
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !12
  %available_caps39 = load i64, ptr %field38, align 8, !dbg !12
  %call40 = call i32 @cap_id(ptr inttoptr (i64 5 to ptr)), !dbg !12
  %p.nat41 = sext i32 %call40 to i64, !dbg !12
  %call42 = call i64 @List.push(i64 %available_caps39, i64 %p.nat41), !dbg !12
  %p43 = load ptr, ptr %p, align 8, !dbg !12
  %v.i6444 = ptrtoint ptr %p43 to i64, !dbg !12
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !12
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !12
  %available_caps47 = load i64, ptr %field46, align 8, !dbg !12
  %call48 = call i32 @cap_id(ptr inttoptr (i64 6 to ptr)), !dbg !12
  %p.nat49 = sext i32 %call48 to i64, !dbg !12
  %call50 = call i64 @List.push(i64 %available_caps47, i64 %p.nat49), !dbg !12
  %p51 = load ptr, ptr %p, align 8, !dbg !12
  %v.i6452 = ptrtoint ptr %p51 to i64, !dbg !12
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !12
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !12
  %available_caps55 = load i64, ptr %field54, align 8, !dbg !12
  %call56 = call i32 @cap_id(ptr inttoptr (i64 8 to ptr)), !dbg !12
  %p.nat57 = sext i32 %call56 to i64, !dbg !12
  %call58 = call i64 @List.push(i64 %available_caps55, i64 %p.nat57), !dbg !12
  ret void, !dbg !12
}

define void @register_stdlib_modules(ptr %0) !dbg !14 {
entry:
  %entries = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %entries, align 8, !dbg !12
  %entries1 = load i64, ptr %entries, align 8, !dbg !12
  %call = call ptr @no_caps(), !dbg !12
  %r.nat = ptrtoint ptr %call to i64, !dbg !12
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !12
  %call2 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat3 = ptrtoint ptr %call2 to i64, !dbg !12
  %call4 = call i64 @List.push(i64 %entries1, i64 %r.nat3), !dbg !12
  %entries5 = load i64, ptr %entries, align 8, !dbg !12
  %call6 = call ptr @no_caps(), !dbg !12
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !12
  %a.ptr8 = inttoptr i64 %r.nat7 to ptr, !dbg !12
  %call9 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !12
  %call11 = call i64 @List.push(i64 %entries5, i64 %r.nat10), !dbg !12
  %entries12 = load i64, ptr %entries, align 8, !dbg !12
  %call13 = call ptr @no_caps(), !dbg !12
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !12
  %a.ptr15 = inttoptr i64 %r.nat14 to ptr, !dbg !12
  %call16 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !12
  %call18 = call i64 @List.push(i64 %entries12, i64 %r.nat17), !dbg !12
  %entries19 = load i64, ptr %entries, align 8, !dbg !12
  %call20 = call ptr @no_caps(), !dbg !12
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !12
  %a.ptr22 = inttoptr i64 %r.nat21 to ptr, !dbg !12
  %call23 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !12
  %call25 = call i64 @List.push(i64 %entries19, i64 %r.nat24), !dbg !12
  %entries26 = load i64, ptr %entries, align 8, !dbg !12
  %call27 = call ptr @no_caps(), !dbg !12
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !12
  %a.ptr29 = inttoptr i64 %r.nat28 to ptr, !dbg !12
  %call30 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat31 = ptrtoint ptr %call30 to i64, !dbg !12
  %call32 = call i64 @List.push(i64 %entries26, i64 %r.nat31), !dbg !12
  %entries33 = load i64, ptr %entries, align 8, !dbg !12
  %call34 = call ptr @no_caps(), !dbg !12
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !12
  %a.ptr36 = inttoptr i64 %r.nat35 to ptr, !dbg !12
  %call37 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !12
  %call39 = call i64 @List.push(i64 %entries33, i64 %r.nat38), !dbg !12
  %entries40 = load i64, ptr %entries, align 8, !dbg !12
  %call41 = call ptr @no_caps(), !dbg !12
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !12
  %a.ptr43 = inttoptr i64 %r.nat42 to ptr, !dbg !12
  %call44 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !12
  %call46 = call i64 @List.push(i64 %entries40, i64 %r.nat45), !dbg !12
  %entries47 = load i64, ptr %entries, align 8, !dbg !12
  %call48 = call ptr @no_caps(), !dbg !12
  %r.nat49 = ptrtoint ptr %call48 to i64, !dbg !12
  %a.ptr50 = inttoptr i64 %r.nat49 to ptr, !dbg !12
  %call51 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !12
  %call53 = call i64 @List.push(i64 %entries47, i64 %r.nat52), !dbg !12
  %entries54 = load i64, ptr %entries, align 8, !dbg !12
  %call55 = call ptr @no_caps(), !dbg !12
  %r.nat56 = ptrtoint ptr %call55 to i64, !dbg !12
  %a.ptr57 = inttoptr i64 %r.nat56 to ptr, !dbg !12
  %call58 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat59 = ptrtoint ptr %call58 to i64, !dbg !12
  %call60 = call i64 @List.push(i64 %entries54, i64 %r.nat59), !dbg !12
  %entries61 = load i64, ptr %entries, align 8, !dbg !12
  %call62 = call ptr @no_caps(), !dbg !12
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !12
  %a.ptr64 = inttoptr i64 %r.nat63 to ptr, !dbg !12
  %call65 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr null, ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat66 = ptrtoint ptr %call65 to i64, !dbg !12
  %call67 = call i64 @List.push(i64 %entries61, i64 %r.nat66), !dbg !12
  %entries68 = load i64, ptr %entries, align 8, !dbg !12
  %call69 = call ptr @one_cap(ptr null), !dbg !12
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !12
  %a.ptr71 = inttoptr i64 %r.nat70 to ptr, !dbg !12
  %call72 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat73 = ptrtoint ptr %call72 to i64, !dbg !12
  %call74 = call i64 @List.push(i64 %entries68, i64 %r.nat73), !dbg !12
  %entries75 = load i64, ptr %entries, align 8, !dbg !12
  %call76 = call ptr @one_cap(ptr inttoptr (i64 5 to ptr)), !dbg !12
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !12
  %a.ptr78 = inttoptr i64 %r.nat77 to ptr, !dbg !12
  %call79 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !12
  %call81 = call i64 @List.push(i64 %entries75, i64 %r.nat80), !dbg !12
  %entries82 = load i64, ptr %entries, align 8, !dbg !12
  %call83 = call ptr @one_cap(ptr inttoptr (i64 4 to ptr)), !dbg !12
  %r.nat84 = ptrtoint ptr %call83 to i64, !dbg !12
  %a.ptr85 = inttoptr i64 %r.nat84 to ptr, !dbg !12
  %call86 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat87 = ptrtoint ptr %call86 to i64, !dbg !12
  %call88 = call i64 @List.push(i64 %entries82, i64 %r.nat87), !dbg !12
  %entries89 = load i64, ptr %entries, align 8, !dbg !12
  %call90 = call ptr @one_cap(ptr inttoptr (i64 8 to ptr)), !dbg !12
  %r.nat91 = ptrtoint ptr %call90 to i64, !dbg !12
  %a.ptr92 = inttoptr i64 %r.nat91 to ptr, !dbg !12
  %call93 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat94 = ptrtoint ptr %call93 to i64, !dbg !12
  %call95 = call i64 @List.push(i64 %entries89, i64 %r.nat94), !dbg !12
  %entries96 = load i64, ptr %entries, align 8, !dbg !12
  %call97 = call ptr @one_cap(ptr inttoptr (i64 1 to ptr)), !dbg !12
  %r.nat98 = ptrtoint ptr %call97 to i64, !dbg !12
  %a.ptr99 = inttoptr i64 %r.nat98 to ptr, !dbg !12
  %call100 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat101 = ptrtoint ptr %call100 to i64, !dbg !12
  %call102 = call i64 @List.push(i64 %entries96, i64 %r.nat101), !dbg !12
  %entries103 = load i64, ptr %entries, align 8, !dbg !12
  %call104 = call ptr @one_cap(ptr inttoptr (i64 2 to ptr)), !dbg !12
  %r.nat105 = ptrtoint ptr %call104 to i64, !dbg !12
  %a.ptr106 = inttoptr i64 %r.nat105 to ptr, !dbg !12
  %call107 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat108 = ptrtoint ptr %call107 to i64, !dbg !12
  %call109 = call i64 @List.push(i64 %entries103, i64 %r.nat108), !dbg !12
  %entries110 = load i64, ptr %entries, align 8, !dbg !12
  %call111 = call ptr @one_cap(ptr inttoptr (i64 2 to ptr)), !dbg !12
  %r.nat112 = ptrtoint ptr %call111 to i64, !dbg !12
  %a.ptr113 = inttoptr i64 %r.nat112 to ptr, !dbg !12
  %call114 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr113, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat115 = ptrtoint ptr %call114 to i64, !dbg !12
  %call116 = call i64 @List.push(i64 %entries110, i64 %r.nat115), !dbg !12
  %entries117 = load i64, ptr %entries, align 8, !dbg !12
  %call118 = call ptr @one_cap(ptr inttoptr (i64 3 to ptr)), !dbg !12
  %r.nat119 = ptrtoint ptr %call118 to i64, !dbg !12
  %a.ptr120 = inttoptr i64 %r.nat119 to ptr, !dbg !12
  %call121 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 1 to ptr), ptr %a.ptr120, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat122 = ptrtoint ptr %call121 to i64, !dbg !12
  %call123 = call i64 @List.push(i64 %entries117, i64 %r.nat122), !dbg !12
  %entries124 = load i64, ptr %entries, align 8, !dbg !12
  %call125 = call ptr @no_caps(), !dbg !12
  %r.nat126 = ptrtoint ptr %call125 to i64, !dbg !12
  %a.ptr127 = inttoptr i64 %r.nat126 to ptr, !dbg !12
  %call128 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 2 to ptr), ptr %a.ptr127, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat129 = ptrtoint ptr %call128 to i64, !dbg !12
  %call130 = call i64 @List.push(i64 %entries124, i64 %r.nat129), !dbg !12
  %entries131 = load i64, ptr %entries, align 8, !dbg !12
  %call132 = call ptr @no_caps(), !dbg !12
  %r.nat133 = ptrtoint ptr %call132 to i64, !dbg !12
  %a.ptr134 = inttoptr i64 %r.nat133 to ptr, !dbg !12
  %call135 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 2 to ptr), ptr %a.ptr134, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat136 = ptrtoint ptr %call135 to i64, !dbg !12
  %call137 = call i64 @List.push(i64 %entries131, i64 %r.nat136), !dbg !12
  %entries138 = load i64, ptr %entries, align 8, !dbg !12
  %call139 = call ptr @no_caps(), !dbg !12
  %r.nat140 = ptrtoint ptr %call139 to i64, !dbg !12
  %a.ptr141 = inttoptr i64 %r.nat140 to ptr, !dbg !12
  %call142 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 2 to ptr), ptr %a.ptr141, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat143 = ptrtoint ptr %call142 to i64, !dbg !12
  %call144 = call i64 @List.push(i64 %entries138, i64 %r.nat143), !dbg !12
  %entries145 = load i64, ptr %entries, align 8, !dbg !12
  %call146 = call ptr @no_caps(), !dbg !12
  %r.nat147 = ptrtoint ptr %call146 to i64, !dbg !12
  %a.ptr148 = inttoptr i64 %r.nat147 to ptr, !dbg !12
  %call149 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 2 to ptr), ptr %a.ptr148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat150 = ptrtoint ptr %call149 to i64, !dbg !12
  %call151 = call i64 @List.push(i64 %entries145, i64 %r.nat150), !dbg !12
  %entries152 = load i64, ptr %entries, align 8, !dbg !12
  %call153 = call ptr @no_caps(), !dbg !12
  %r.nat154 = ptrtoint ptr %call153 to i64, !dbg !12
  %a.ptr155 = inttoptr i64 %r.nat154 to ptr, !dbg !12
  %call156 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 2 to ptr), ptr %a.ptr155, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat157 = ptrtoint ptr %call156 to i64, !dbg !12
  %call158 = call i64 @List.push(i64 %entries152, i64 %r.nat157), !dbg !12
  %entries159 = load i64, ptr %entries, align 8, !dbg !12
  %call160 = call ptr @no_caps(), !dbg !12
  %r.nat161 = ptrtoint ptr %call160 to i64, !dbg !12
  %a.ptr162 = inttoptr i64 %r.nat161 to ptr, !dbg !12
  %call163 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 2 to ptr), ptr %a.ptr162, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat164 = ptrtoint ptr %call163 to i64, !dbg !12
  %call165 = call i64 @List.push(i64 %entries159, i64 %r.nat164), !dbg !12
  %entries166 = load i64, ptr %entries, align 8, !dbg !12
  %call167 = call ptr @no_caps(), !dbg !12
  %r.nat168 = ptrtoint ptr %call167 to i64, !dbg !12
  %a.ptr169 = inttoptr i64 %r.nat168 to ptr, !dbg !12
  %call170 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 2 to ptr), ptr %a.ptr169, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat171 = ptrtoint ptr %call170 to i64, !dbg !12
  %call172 = call i64 @List.push(i64 %entries166, i64 %r.nat171), !dbg !12
  %entries173 = load i64, ptr %entries, align 8, !dbg !12
  %call174 = call ptr @no_caps(), !dbg !12
  %r.nat175 = ptrtoint ptr %call174 to i64, !dbg !12
  %a.ptr176 = inttoptr i64 %r.nat175 to ptr, !dbg !12
  %call177 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 3 to ptr), ptr %a.ptr176, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat178 = ptrtoint ptr %call177 to i64, !dbg !12
  %call179 = call i64 @List.push(i64 %entries173, i64 %r.nat178), !dbg !12
  %entries180 = load i64, ptr %entries, align 8, !dbg !12
  %call181 = call ptr @no_caps(), !dbg !12
  %r.nat182 = ptrtoint ptr %call181 to i64, !dbg !12
  %a.ptr183 = inttoptr i64 %r.nat182 to ptr, !dbg !12
  %call184 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 3 to ptr), ptr %a.ptr183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat185 = ptrtoint ptr %call184 to i64, !dbg !12
  %call186 = call i64 @List.push(i64 %entries180, i64 %r.nat185), !dbg !12
  %entries187 = load i64, ptr %entries, align 8, !dbg !12
  %call188 = call ptr @no_caps(), !dbg !12
  %r.nat189 = ptrtoint ptr %call188 to i64, !dbg !12
  %a.ptr190 = inttoptr i64 %r.nat189 to ptr, !dbg !12
  %call191 = call ptr @new_module_entry(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 3 to ptr), ptr %a.ptr190, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat192 = ptrtoint ptr %call191 to i64, !dbg !12
  %call193 = call i64 @List.push(i64 %entries187, i64 %r.nat192), !dbg !12
  ret void, !dbg !12
}

define ptr @profile_for_target(ptr %0) !dbg !15 {
entry:
  %target_name = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %target_name, align 8, !dbg !12
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !12
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !12
  %cond = trunc i64 %streq to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  %p = alloca ptr, align 8, !dbg !26
  %call = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %r.nat = ptrtoint ptr %call to i64, !dbg !26
  store i64 %r.nat, ptr %p, align 8, !dbg !26
    #dbg_declare(ptr %p, !17, !DIExpression(), !27)
  %p2 = load ptr, ptr %p, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !26
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !26
  call void @add_all_caps(ptr %a.ptr), !dbg !26
  %p4 = load ptr, ptr %p, align 8, !dbg !28
  %v.i645 = ptrtoint ptr %p4 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i645 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !28
  store i64 2, ptr %field, align 8, !dbg !28
  %p6 = load ptr, ptr %p, align 8, !dbg !29
  %v.i647 = ptrtoint ptr %p6 to i64, !dbg !29
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !29
  store i64 1, ptr %field9, align 8, !dbg !29
  %p10 = load ptr, ptr %p, align 8, !dbg !30
  %v.i6411 = ptrtoint ptr %p10 to i64, !dbg !30
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !30
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !30
  store i64 1, ptr %field13, align 8, !dbg !30
  %p14 = load ptr, ptr %p, align 8, !dbg !31
  %v.i6415 = ptrtoint ptr %p14 to i64, !dbg !31
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !31
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 5, !dbg !31
  store i64 1, ptr %field17, align 8, !dbg !31
  %p18 = load ptr, ptr %p, align 8, !dbg !32
  %v.i6419 = ptrtoint ptr %p18 to i64, !dbg !32
  %ret.ptr = inttoptr i64 %v.i6419 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %target_name20 = load ptr, ptr %target_name, align 8, !dbg !32
  %v.i6421 = ptrtoint ptr %target_name20 to i64, !dbg !32
  %streq22 = call i64 @str_eq(i64 %v.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !32
  %cond23 = trunc i64 %streq22 to i1, !dbg !32
  br i1 %cond23, label %then24, label %else25, !dbg !32

then24:                                           ; preds = %merge
  %p27 = alloca ptr, align 8, !dbg !33
  %call28 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !33
  store i64 %r.nat29, ptr %p27, align 8, !dbg !33
    #dbg_declare(ptr %p27, !18, !DIExpression(), !34)
  %p30 = load ptr, ptr %p27, align 8, !dbg !33
  %v.i6431 = ptrtoint ptr %p30 to i64, !dbg !33
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !33
  call void @add_all_caps(ptr %a.ptr32), !dbg !33
  %p33 = load ptr, ptr %p27, align 8, !dbg !35
  %v.i6434 = ptrtoint ptr %p33 to i64, !dbg !35
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !35
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !35
  store i64 2, ptr %field36, align 8, !dbg !35
  %p37 = load ptr, ptr %p27, align 8, !dbg !36
  %v.i6438 = ptrtoint ptr %p37 to i64, !dbg !36
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !36
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 3, !dbg !36
  store i64 1, ptr %field40, align 8, !dbg !36
  %p41 = load ptr, ptr %p27, align 8, !dbg !37
  %v.i6442 = ptrtoint ptr %p41 to i64, !dbg !37
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !37
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !37
  store i64 1, ptr %field44, align 8, !dbg !37
  %p45 = load ptr, ptr %p27, align 8, !dbg !38
  %v.i6446 = ptrtoint ptr %p45 to i64, !dbg !38
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !38
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 5, !dbg !38
  store i64 1, ptr %field48, align 8, !dbg !38
  %p49 = load ptr, ptr %p27, align 8, !dbg !39
  %v.i6450 = ptrtoint ptr %p49 to i64, !dbg !39
  %ret.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !39
  ret ptr %ret.ptr51, !dbg !39

else25:                                           ; preds = %merge
  br label %merge26, !dbg !39

merge26:                                          ; preds = %else25
  %target_name52 = load ptr, ptr %target_name, align 8, !dbg !39
  %v.i6453 = ptrtoint ptr %target_name52 to i64, !dbg !39
  %streq54 = call i64 @str_eq(i64 %v.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !39
  %cond55 = trunc i64 %streq54 to i1, !dbg !39
  br i1 %cond55, label %then56, label %else57, !dbg !39

then56:                                           ; preds = %merge26
  %p59 = alloca ptr, align 8, !dbg !40
  %call60 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !40
  %r.nat61 = ptrtoint ptr %call60 to i64, !dbg !40
  store i64 %r.nat61, ptr %p59, align 8, !dbg !40
    #dbg_declare(ptr %p59, !19, !DIExpression(), !41)
  %p62 = load ptr, ptr %p59, align 8, !dbg !40
  %v.i6463 = ptrtoint ptr %p62 to i64, !dbg !40
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !40
  call void @add_all_caps(ptr %a.ptr64), !dbg !40
  %p65 = load ptr, ptr %p59, align 8, !dbg !42
  %v.i6466 = ptrtoint ptr %p65 to i64, !dbg !42
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !42
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 2, !dbg !42
  store i64 2, ptr %field68, align 8, !dbg !42
  %p69 = load ptr, ptr %p59, align 8, !dbg !43
  %v.i6470 = ptrtoint ptr %p69 to i64, !dbg !43
  %s.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !43
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !43
  store i64 1, ptr %field72, align 8, !dbg !43
  %p73 = load ptr, ptr %p59, align 8, !dbg !44
  %v.i6474 = ptrtoint ptr %p73 to i64, !dbg !44
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !44
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 4, !dbg !44
  store i64 1, ptr %field76, align 8, !dbg !44
  %p77 = load ptr, ptr %p59, align 8, !dbg !45
  %v.i6478 = ptrtoint ptr %p77 to i64, !dbg !45
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !45
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 5, !dbg !45
  store i64 1, ptr %field80, align 8, !dbg !45
  %p81 = load ptr, ptr %p59, align 8, !dbg !46
  %v.i6482 = ptrtoint ptr %p81 to i64, !dbg !46
  %ret.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !46
  ret ptr %ret.ptr83, !dbg !46

else57:                                           ; preds = %merge26
  br label %merge58, !dbg !46

merge58:                                          ; preds = %else57
  %target_name84 = load ptr, ptr %target_name, align 8, !dbg !46
  %v.i6485 = ptrtoint ptr %target_name84 to i64, !dbg !46
  %streq86 = call i64 @str_eq(i64 %v.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !46
  %cond87 = trunc i64 %streq86 to i1, !dbg !46
  br i1 %cond87, label %then88, label %else89, !dbg !46

then88:                                           ; preds = %merge58
  %p91 = alloca ptr, align 8, !dbg !47
  %call92 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !47
  %r.nat93 = ptrtoint ptr %call92 to i64, !dbg !47
  store i64 %r.nat93, ptr %p91, align 8, !dbg !47
    #dbg_declare(ptr %p91, !20, !DIExpression(), !48)
  %p94 = load ptr, ptr %p91, align 8, !dbg !47
  %v.i6495 = ptrtoint ptr %p94 to i64, !dbg !47
  %s.ptr96 = inttoptr i64 %v.i6495 to ptr, !dbg !47
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 1, !dbg !47
  %available_caps = load i64, ptr %field97, align 8, !dbg !47
  %call98 = call i32 @cap_id(ptr null), !dbg !47
  %p.nat = sext i32 %call98 to i64, !dbg !47
  %call99 = call i64 @List.push(i64 %available_caps, i64 %p.nat), !dbg !47
  %p100 = load ptr, ptr %p91, align 8, !dbg !47
  %v.i64101 = ptrtoint ptr %p100 to i64, !dbg !47
  %s.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !47
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 1, !dbg !47
  %available_caps104 = load i64, ptr %field103, align 8, !dbg !47
  %call105 = call i32 @cap_id(ptr inttoptr (i64 1 to ptr)), !dbg !47
  %p.nat106 = sext i32 %call105 to i64, !dbg !47
  %call107 = call i64 @List.push(i64 %available_caps104, i64 %p.nat106), !dbg !47
  %p108 = load ptr, ptr %p91, align 8, !dbg !47
  %v.i64109 = ptrtoint ptr %p108 to i64, !dbg !47
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !47
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 1, !dbg !47
  %available_caps112 = load i64, ptr %field111, align 8, !dbg !47
  %call113 = call i32 @cap_id(ptr inttoptr (i64 3 to ptr)), !dbg !47
  %p.nat114 = sext i32 %call113 to i64, !dbg !47
  %call115 = call i64 @List.push(i64 %available_caps112, i64 %p.nat114), !dbg !47
  %p116 = load ptr, ptr %p91, align 8, !dbg !47
  %v.i64117 = ptrtoint ptr %p116 to i64, !dbg !47
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !47
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 1, !dbg !47
  %available_caps120 = load i64, ptr %field119, align 8, !dbg !47
  %call121 = call i32 @cap_id(ptr inttoptr (i64 7 to ptr)), !dbg !47
  %p.nat122 = sext i32 %call121 to i64, !dbg !47
  %call123 = call i64 @List.push(i64 %available_caps120, i64 %p.nat122), !dbg !47
  %p124 = load ptr, ptr %p91, align 8, !dbg !47
  %v.i64125 = ptrtoint ptr %p124 to i64, !dbg !47
  %s.ptr126 = inttoptr i64 %v.i64125 to ptr, !dbg !47
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 1, !dbg !47
  %available_caps128 = load i64, ptr %field127, align 8, !dbg !47
  %call129 = call i32 @cap_id(ptr inttoptr (i64 8 to ptr)), !dbg !47
  %p.nat130 = sext i32 %call129 to i64, !dbg !47
  %call131 = call i64 @List.push(i64 %available_caps128, i64 %p.nat130), !dbg !47
  %p132 = load ptr, ptr %p91, align 8, !dbg !49
  %v.i64133 = ptrtoint ptr %p132 to i64, !dbg !49
  %s.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !49
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 2, !dbg !49
  store i64 2, ptr %field135, align 8, !dbg !49
  %p136 = load ptr, ptr %p91, align 8, !dbg !50
  %v.i64137 = ptrtoint ptr %p136 to i64, !dbg !50
  %s.ptr138 = inttoptr i64 %v.i64137 to ptr, !dbg !50
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 3, !dbg !50
  store i64 0, ptr %field139, align 8, !dbg !50
  %p140 = load ptr, ptr %p91, align 8, !dbg !51
  %v.i64141 = ptrtoint ptr %p140 to i64, !dbg !51
  %s.ptr142 = inttoptr i64 %v.i64141 to ptr, !dbg !51
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 4, !dbg !51
  store i64 0, ptr %field143, align 8, !dbg !51
  %p144 = load ptr, ptr %p91, align 8, !dbg !52
  %v.i64145 = ptrtoint ptr %p144 to i64, !dbg !52
  %s.ptr146 = inttoptr i64 %v.i64145 to ptr, !dbg !52
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 5, !dbg !52
  store i64 1, ptr %field147, align 8, !dbg !52
  %p148 = load ptr, ptr %p91, align 8, !dbg !53
  %v.i64149 = ptrtoint ptr %p148 to i64, !dbg !53
  %ret.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !53
  ret ptr %ret.ptr150, !dbg !53

else89:                                           ; preds = %merge58
  br label %merge90, !dbg !53

merge90:                                          ; preds = %else89
  %target_name151 = load ptr, ptr %target_name, align 8, !dbg !53
  %v.i64152 = ptrtoint ptr %target_name151 to i64, !dbg !53
  %streq153 = call i64 @str_eq(i64 %v.i64152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !53
  %cond154 = trunc i64 %streq153 to i1, !dbg !53
  br i1 %cond154, label %then155, label %else156, !dbg !53

then155:                                          ; preds = %merge90
  %p158 = alloca ptr, align 8, !dbg !54
  %call159 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !54
  %r.nat160 = ptrtoint ptr %call159 to i64, !dbg !54
  store i64 %r.nat160, ptr %p158, align 8, !dbg !54
    #dbg_declare(ptr %p158, !21, !DIExpression(), !55)
  %p161 = load ptr, ptr %p158, align 8, !dbg !54
  %v.i64162 = ptrtoint ptr %p161 to i64, !dbg !54
  %s.ptr163 = inttoptr i64 %v.i64162 to ptr, !dbg !54
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 1, !dbg !54
  %available_caps165 = load i64, ptr %field164, align 8, !dbg !54
  %call166 = call i32 @cap_id(ptr inttoptr (i64 3 to ptr)), !dbg !54
  %p.nat167 = sext i32 %call166 to i64, !dbg !54
  %call168 = call i64 @List.push(i64 %available_caps165, i64 %p.nat167), !dbg !54
  %p169 = load ptr, ptr %p158, align 8, !dbg !54
  %v.i64170 = ptrtoint ptr %p169 to i64, !dbg !54
  %s.ptr171 = inttoptr i64 %v.i64170 to ptr, !dbg !54
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 1, !dbg !54
  %available_caps173 = load i64, ptr %field172, align 8, !dbg !54
  %call174 = call i32 @cap_id(ptr inttoptr (i64 9 to ptr)), !dbg !54
  %p.nat175 = sext i32 %call174 to i64, !dbg !54
  %call176 = call i64 @List.push(i64 %available_caps173, i64 %p.nat175), !dbg !54
  %p177 = load ptr, ptr %p158, align 8, !dbg !56
  %v.i64178 = ptrtoint ptr %p177 to i64, !dbg !56
  %s.ptr179 = inttoptr i64 %v.i64178 to ptr, !dbg !56
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 2, !dbg !56
  store i64 2, ptr %field180, align 8, !dbg !56
  %p181 = load ptr, ptr %p158, align 8, !dbg !57
  %v.i64182 = ptrtoint ptr %p181 to i64, !dbg !57
  %s.ptr183 = inttoptr i64 %v.i64182 to ptr, !dbg !57
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 3, !dbg !57
  store i64 0, ptr %field184, align 8, !dbg !57
  %p185 = load ptr, ptr %p158, align 8, !dbg !58
  %v.i64186 = ptrtoint ptr %p185 to i64, !dbg !58
  %s.ptr187 = inttoptr i64 %v.i64186 to ptr, !dbg !58
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 4, !dbg !58
  store i64 0, ptr %field188, align 8, !dbg !58
  %p189 = load ptr, ptr %p158, align 8, !dbg !59
  %v.i64190 = ptrtoint ptr %p189 to i64, !dbg !59
  %s.ptr191 = inttoptr i64 %v.i64190 to ptr, !dbg !59
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 5, !dbg !59
  store i64 0, ptr %field192, align 8, !dbg !59
  %p193 = load ptr, ptr %p158, align 8, !dbg !60
  %v.i64194 = ptrtoint ptr %p193 to i64, !dbg !60
  %ret.ptr195 = inttoptr i64 %v.i64194 to ptr, !dbg !60
  ret ptr %ret.ptr195, !dbg !60

else156:                                          ; preds = %merge90
  br label %merge157, !dbg !60

merge157:                                         ; preds = %else156
  %target_name196 = load ptr, ptr %target_name, align 8, !dbg !60
  %v.i64197 = ptrtoint ptr %target_name196 to i64, !dbg !60
  %streq198 = call i64 @str_eq(i64 %v.i64197, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !60
  %cond199 = trunc i64 %streq198 to i1, !dbg !60
  br i1 %cond199, label %then200, label %else201, !dbg !60

then200:                                          ; preds = %merge157
  %p203 = alloca ptr, align 8, !dbg !61
  %call204 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !61
  %r.nat205 = ptrtoint ptr %call204 to i64, !dbg !61
  store i64 %r.nat205, ptr %p203, align 8, !dbg !61
    #dbg_declare(ptr %p203, !22, !DIExpression(), !62)
  %p206 = load ptr, ptr %p203, align 8, !dbg !61
  %v.i64207 = ptrtoint ptr %p206 to i64, !dbg !61
  %s.ptr208 = inttoptr i64 %v.i64207 to ptr, !dbg !61
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 1, !dbg !61
  %available_caps210 = load i64, ptr %field209, align 8, !dbg !61
  %call211 = call i32 @cap_id(ptr inttoptr (i64 3 to ptr)), !dbg !61
  %p.nat212 = sext i32 %call211 to i64, !dbg !61
  %call213 = call i64 @List.push(i64 %available_caps210, i64 %p.nat212), !dbg !61
  %p214 = load ptr, ptr %p203, align 8, !dbg !63
  %v.i64215 = ptrtoint ptr %p214 to i64, !dbg !63
  %s.ptr216 = inttoptr i64 %v.i64215 to ptr, !dbg !63
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr216, i32 0, i32 2, !dbg !63
  store i64 2, ptr %field217, align 8, !dbg !63
  %p218 = load ptr, ptr %p203, align 8, !dbg !64
  %v.i64219 = ptrtoint ptr %p218 to i64, !dbg !64
  %s.ptr220 = inttoptr i64 %v.i64219 to ptr, !dbg !64
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr220, i32 0, i32 3, !dbg !64
  store i64 0, ptr %field221, align 8, !dbg !64
  %p222 = load ptr, ptr %p203, align 8, !dbg !65
  %v.i64223 = ptrtoint ptr %p222 to i64, !dbg !65
  %s.ptr224 = inttoptr i64 %v.i64223 to ptr, !dbg !65
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr224, i32 0, i32 4, !dbg !65
  store i64 0, ptr %field225, align 8, !dbg !65
  %p226 = load ptr, ptr %p203, align 8, !dbg !66
  %v.i64227 = ptrtoint ptr %p226 to i64, !dbg !66
  %s.ptr228 = inttoptr i64 %v.i64227 to ptr, !dbg !66
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr228, i32 0, i32 5, !dbg !66
  store i64 0, ptr %field229, align 8, !dbg !66
  %p230 = load ptr, ptr %p203, align 8, !dbg !67
  %v.i64231 = ptrtoint ptr %p230 to i64, !dbg !67
  %ret.ptr232 = inttoptr i64 %v.i64231 to ptr, !dbg !67
  ret ptr %ret.ptr232, !dbg !67

else201:                                          ; preds = %merge157
  br label %merge202, !dbg !67

merge202:                                         ; preds = %else201
  %target_name233 = load ptr, ptr %target_name, align 8, !dbg !67
  %v.i64234 = ptrtoint ptr %target_name233 to i64, !dbg !67
  %streq235 = call i64 @str_eq(i64 %v.i64234, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !67
  %cond236 = trunc i64 %streq235 to i1, !dbg !67
  br i1 %cond236, label %then237, label %else238, !dbg !67

then237:                                          ; preds = %merge202
  %p240 = alloca ptr, align 8, !dbg !68
  %call241 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %r.nat242 = ptrtoint ptr %call241 to i64, !dbg !68
  store i64 %r.nat242, ptr %p240, align 8, !dbg !68
    #dbg_declare(ptr %p240, !23, !DIExpression(), !69)
  %p243 = load ptr, ptr %p240, align 8, !dbg !68
  %v.i64244 = ptrtoint ptr %p243 to i64, !dbg !68
  %s.ptr245 = inttoptr i64 %v.i64244 to ptr, !dbg !68
  %field246 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr245, i32 0, i32 1, !dbg !68
  %available_caps247 = load i64, ptr %field246, align 8, !dbg !68
  %call248 = call i32 @cap_id(ptr inttoptr (i64 3 to ptr)), !dbg !68
  %p.nat249 = sext i32 %call248 to i64, !dbg !68
  %call250 = call i64 @List.push(i64 %available_caps247, i64 %p.nat249), !dbg !68
  %p251 = load ptr, ptr %p240, align 8, !dbg !70
  %v.i64252 = ptrtoint ptr %p251 to i64, !dbg !70
  %s.ptr253 = inttoptr i64 %v.i64252 to ptr, !dbg !70
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 2, !dbg !70
  store i64 2, ptr %field254, align 8, !dbg !70
  %p255 = load ptr, ptr %p240, align 8, !dbg !71
  %v.i64256 = ptrtoint ptr %p255 to i64, !dbg !71
  %s.ptr257 = inttoptr i64 %v.i64256 to ptr, !dbg !71
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr257, i32 0, i32 3, !dbg !71
  store i64 0, ptr %field258, align 8, !dbg !71
  %p259 = load ptr, ptr %p240, align 8, !dbg !72
  %v.i64260 = ptrtoint ptr %p259 to i64, !dbg !72
  %s.ptr261 = inttoptr i64 %v.i64260 to ptr, !dbg !72
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 4, !dbg !72
  store i64 0, ptr %field262, align 8, !dbg !72
  %p263 = load ptr, ptr %p240, align 8, !dbg !73
  %v.i64264 = ptrtoint ptr %p263 to i64, !dbg !73
  %s.ptr265 = inttoptr i64 %v.i64264 to ptr, !dbg !73
  %field266 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr265, i32 0, i32 5, !dbg !73
  store i64 0, ptr %field266, align 8, !dbg !73
  %p267 = load ptr, ptr %p240, align 8, !dbg !74
  %v.i64268 = ptrtoint ptr %p267 to i64, !dbg !74
  %ret.ptr269 = inttoptr i64 %v.i64268 to ptr, !dbg !74
  ret ptr %ret.ptr269, !dbg !74

else238:                                          ; preds = %merge202
  br label %merge239, !dbg !74

merge239:                                         ; preds = %else238
  %target_name270 = load ptr, ptr %target_name, align 8, !dbg !74
  %v.i64271 = ptrtoint ptr %target_name270 to i64, !dbg !74
  %streq272 = call i64 @str_eq(i64 %v.i64271, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !74
  %cond273 = trunc i64 %streq272 to i1, !dbg !74
  br i1 %cond273, label %then274, label %else275, !dbg !74

then274:                                          ; preds = %merge239
  %p277 = alloca ptr, align 8, !dbg !75
  %call278 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %r.nat279 = ptrtoint ptr %call278 to i64, !dbg !75
  store i64 %r.nat279, ptr %p277, align 8, !dbg !75
    #dbg_declare(ptr %p277, !24, !DIExpression(), !76)
  %p280 = load ptr, ptr %p277, align 8, !dbg !77
  %v.i64281 = ptrtoint ptr %p280 to i64, !dbg !77
  %s.ptr282 = inttoptr i64 %v.i64281 to ptr, !dbg !77
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr282, i32 0, i32 2, !dbg !77
  store i64 0, ptr %field283, align 8, !dbg !77
  %p284 = load ptr, ptr %p277, align 8, !dbg !78
  %v.i64285 = ptrtoint ptr %p284 to i64, !dbg !78
  %ret.ptr286 = inttoptr i64 %v.i64285 to ptr, !dbg !78
  ret ptr %ret.ptr286, !dbg !78

else275:                                          ; preds = %merge239
  br label %merge276, !dbg !78

merge276:                                         ; preds = %else275
  %target_name287 = load ptr, ptr %target_name, align 8, !dbg !78
  %v.i64288 = ptrtoint ptr %target_name287 to i64, !dbg !78
  %streq289 = call i64 @str_eq(i64 %v.i64288, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !78
  %cond290 = trunc i64 %streq289 to i1, !dbg !78
  br i1 %cond290, label %then291, label %else292, !dbg !78

then291:                                          ; preds = %merge276
  %p294 = alloca ptr, align 8, !dbg !79
  %call295 = call ptr @new_target_profile(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %r.nat296 = ptrtoint ptr %call295 to i64, !dbg !79
  store i64 %r.nat296, ptr %p294, align 8, !dbg !79
    #dbg_declare(ptr %p294, !25, !DIExpression(), !80)
  %p297 = load ptr, ptr %p294, align 8, !dbg !79
  %v.i64298 = ptrtoint ptr %p297 to i64, !dbg !79
  %s.ptr299 = inttoptr i64 %v.i64298 to ptr, !dbg !79
  %field300 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr299, i32 0, i32 1, !dbg !79
  %available_caps301 = load i64, ptr %field300, align 8, !dbg !79
  %call302 = call i32 @cap_id(ptr inttoptr (i64 3 to ptr)), !dbg !79
  %p.nat303 = sext i32 %call302 to i64, !dbg !79
  %call304 = call i64 @List.push(i64 %available_caps301, i64 %p.nat303), !dbg !79
  %p305 = load ptr, ptr %p294, align 8, !dbg !81
  %v.i64306 = ptrtoint ptr %p305 to i64, !dbg !81
  %s.ptr307 = inttoptr i64 %v.i64306 to ptr, !dbg !81
  %field308 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr307, i32 0, i32 2, !dbg !81
  store i64 2, ptr %field308, align 8, !dbg !81
  %p309 = load ptr, ptr %p294, align 8, !dbg !82
  %v.i64310 = ptrtoint ptr %p309 to i64, !dbg !82
  %s.ptr311 = inttoptr i64 %v.i64310 to ptr, !dbg !82
  %field312 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr311, i32 0, i32 3, !dbg !82
  store i64 0, ptr %field312, align 8, !dbg !82
  %p313 = load ptr, ptr %p294, align 8, !dbg !83
  %v.i64314 = ptrtoint ptr %p313 to i64, !dbg !83
  %s.ptr315 = inttoptr i64 %v.i64314 to ptr, !dbg !83
  %field316 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr315, i32 0, i32 4, !dbg !83
  store i64 0, ptr %field316, align 8, !dbg !83
  %p317 = load ptr, ptr %p294, align 8, !dbg !84
  %v.i64318 = ptrtoint ptr %p317 to i64, !dbg !84
  %s.ptr319 = inttoptr i64 %v.i64318 to ptr, !dbg !84
  %field320 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr319, i32 0, i32 5, !dbg !84
  store i64 0, ptr %field320, align 8, !dbg !84
  %p321 = load ptr, ptr %p294, align 8, !dbg !85
  %v.i64322 = ptrtoint ptr %p321 to i64, !dbg !85
  %ret.ptr323 = inttoptr i64 %v.i64322 to ptr, !dbg !85
  ret ptr %ret.ptr323, !dbg !85

else292:                                          ; preds = %merge276
  br label %merge293, !dbg !85

merge293:                                         ; preds = %else292
  %target_name324 = load ptr, ptr %target_name, align 8, !dbg !86
  %v.i64325 = ptrtoint ptr %target_name324 to i64, !dbg !86
  %a.ptr326 = inttoptr i64 %v.i64325 to ptr, !dbg !86
  %call327 = call ptr @new_target_profile(ptr %a.ptr326), !dbg !86
  %r.nat328 = ptrtoint ptr %call327 to i64, !dbg !86
  %ret.ptr329 = inttoptr i64 %r.nat328 to ptr, !dbg !86
  ret ptr %ret.ptr329, !dbg !86
}

declare i64 @str_eq(ptr, ptr)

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
!11 = !DILocation(line: 89, scope: !6)
!12 = !DILocation(line: 91, column: 5, scope: !6)
!13 = distinct !DISubprogram(name: "add_all_caps", linkageName: "add_all_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = distinct !DISubprogram(name: "register_stdlib_modules", linkageName: "register_stdlib_modules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = distinct !DISubprogram(name: "profile_for_target", linkageName: "profile_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !18, !19, !20, !21, !22, !23, !24, !25}
!17 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 154, type: !9)
!18 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 163, type: !9)
!19 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 172, type: !9)
!20 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 183, type: !9)
!21 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 198, type: !9)
!22 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 210, type: !9)
!23 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 219, type: !9)
!24 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 230, type: !9)
!25 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 237, type: !9)
!26 = !DILocation(line: 154, column: 9, scope: !15)
!27 = !DILocation(line: 154, scope: !15)
!28 = !DILocation(line: 156, column: 20, scope: !15)
!29 = !DILocation(line: 157, column: 17, scope: !15)
!30 = !DILocation(line: 158, column: 23, scope: !15)
!31 = !DILocation(line: 159, column: 25, scope: !15)
!32 = !DILocation(line: 160, column: 9, scope: !15)
!33 = !DILocation(line: 163, column: 9, scope: !15)
!34 = !DILocation(line: 163, scope: !15)
!35 = !DILocation(line: 165, column: 20, scope: !15)
!36 = !DILocation(line: 166, column: 17, scope: !15)
!37 = !DILocation(line: 167, column: 23, scope: !15)
!38 = !DILocation(line: 168, column: 25, scope: !15)
!39 = !DILocation(line: 169, column: 9, scope: !15)
!40 = !DILocation(line: 172, column: 9, scope: !15)
!41 = !DILocation(line: 172, scope: !15)
!42 = !DILocation(line: 174, column: 20, scope: !15)
!43 = !DILocation(line: 175, column: 17, scope: !15)
!44 = !DILocation(line: 176, column: 23, scope: !15)
!45 = !DILocation(line: 177, column: 25, scope: !15)
!46 = !DILocation(line: 178, column: 9, scope: !15)
!47 = !DILocation(line: 183, column: 9, scope: !15)
!48 = !DILocation(line: 183, scope: !15)
!49 = !DILocation(line: 189, column: 20, scope: !15)
!50 = !DILocation(line: 190, column: 17, scope: !15)
!51 = !DILocation(line: 191, column: 23, scope: !15)
!52 = !DILocation(line: 192, column: 25, scope: !15)
!53 = !DILocation(line: 193, column: 9, scope: !15)
!54 = !DILocation(line: 198, column: 9, scope: !15)
!55 = !DILocation(line: 198, scope: !15)
!56 = !DILocation(line: 201, column: 20, scope: !15)
!57 = !DILocation(line: 202, column: 17, scope: !15)
!58 = !DILocation(line: 203, column: 23, scope: !15)
!59 = !DILocation(line: 204, column: 25, scope: !15)
!60 = !DILocation(line: 205, column: 9, scope: !15)
!61 = !DILocation(line: 210, column: 9, scope: !15)
!62 = !DILocation(line: 210, scope: !15)
!63 = !DILocation(line: 212, column: 20, scope: !15)
!64 = !DILocation(line: 213, column: 17, scope: !15)
!65 = !DILocation(line: 214, column: 23, scope: !15)
!66 = !DILocation(line: 215, column: 25, scope: !15)
!67 = !DILocation(line: 216, column: 9, scope: !15)
!68 = !DILocation(line: 219, column: 9, scope: !15)
!69 = !DILocation(line: 219, scope: !15)
!70 = !DILocation(line: 221, column: 20, scope: !15)
!71 = !DILocation(line: 222, column: 17, scope: !15)
!72 = !DILocation(line: 223, column: 23, scope: !15)
!73 = !DILocation(line: 224, column: 25, scope: !15)
!74 = !DILocation(line: 225, column: 9, scope: !15)
!75 = !DILocation(line: 230, column: 9, scope: !15)
!76 = !DILocation(line: 230, scope: !15)
!77 = !DILocation(line: 231, column: 20, scope: !15)
!78 = !DILocation(line: 232, column: 9, scope: !15)
!79 = !DILocation(line: 237, column: 9, scope: !15)
!80 = !DILocation(line: 237, scope: !15)
!81 = !DILocation(line: 239, column: 20, scope: !15)
!82 = !DILocation(line: 240, column: 17, scope: !15)
!83 = !DILocation(line: 241, column: 23, scope: !15)
!84 = !DILocation(line: 242, column: 25, scope: !15)
!85 = !DILocation(line: 243, column: 9, scope: !15)
!86 = !DILocation(line: 247, column: 5, scope: !15)
