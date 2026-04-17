; ModuleID = 'bootstrap/stage2/src/runtime/alloc/alloc.vl'
source_filename = "bootstrap/stage2/src/runtime/alloc/alloc.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"vela\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mimalloc\00" }>
@.vstr.2 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"jemalloc\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"scudo\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"extern\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fixed\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"double\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"linear\00" }>
@.vstr.8 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"os_platform\00" }>
@.vstr.9 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"system_allocator\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arena_impl\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"user_code\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"riscv_bare\00" }>
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.18 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"alloc_config: chunk_size_min must be > 0\00" }>
@.vstr.19 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"alloc_config: chunk_size_max must be > 0\00" }>
@.vstr.20 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"alloc_config: chunk_size_min (\00" }>
@.vstr.21 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c") > chunk_size_max (\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.23 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"alloc_config: chunk_size_min must be a power of two\00" }>
@.vstr.24 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"alloc_config: chunk_size_max must be a power of two\00" }>
@.vstr.25 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"alloc_config: quarantine_size requires hardened=true\00" }>
@.vstr.26 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"alloc_config: guard_pages not supported for backend '\00" }>
@.vstr.27 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"alloc_backend_name(cfg.backend)}\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.29 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"alloc_config: thread_cache not supported for backend '\00" }>
@.vstr.30 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"alloc_backend_name(cfg.backend)}\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"arena_config: initial_chunk must be > 0\00" }>
@.vstr.34 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"arena_config: max_chunks must be > 0\00" }>
@.vstr.35 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"arena_config: invalid reset_policy\00" }>
@.vstr.36 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"arena_config: invalid reset_policy\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"platform_config: invalid layer_zero_source\00" }>
@.vstr.39 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"platform_config: invalid layer_zero_source\00" }>
@.vstr.40 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"platform_config: page_size must be > 0\00" }>
@.vstr.41 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"platform_config: page_size must be a power of two\00" }>
@.vstr.42 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"platform_config: static_pool requires pool_size > 0\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"platform_config: wasm_grow requires page_size = 65536\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"alloc_profile: arena initial_chunk below alloc chunk_size_min\00" }>
@.vstr.47 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"alloc_profile: arena initial_chunk above alloc chunk_size_max\00" }>
@.vstr.48 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c"alloc_profile: guard pages require mmap-based memory (layer_zero_source = 0)\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.51 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.52 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.54 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.55 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.58 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"; DEC-049 allocator configuration globals\0A\00" }>
@.vstr.59 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"@__vela_alloc_backend = internal constant i64 \00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@__vela_alloc_chunk_min = internal constant i64 \00" }>
@.vstr.62 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"profile.alloc_config.chunk_size_min}\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.64 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@__vela_alloc_chunk_max = internal constant i64 \00" }>
@.vstr.65 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"profile.alloc_config.chunk_size_max}\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.67 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_alloc_thread_cache = internal constant i64 \00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.69 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"@__vela_alloc_hardened = internal constant i64 \00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.71 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"@__vela_alloc_quarantine = internal constant i64 \00" }>
@.vstr.72 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"profile.alloc_config.quarantine_size}\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.74 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"@__vela_alloc_guard_pages = internal constant i64 \00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.76 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"@__vela_arena_initial_chunk = internal constant i64 \00" }>
@.vstr.77 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"profile.arena_config.initial_chunk}\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.79 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"@__vela_arena_max_chunks = internal constant i64 \00" }>
@.vstr.80 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"profile.arena_config.max_chunks}\00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.82 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"@__vela_arena_growth = internal constant i64 \00" }>
@.vstr.83 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.84 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@__vela_platform_source = internal constant i64 \00" }>
@.vstr.85 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"profile.platform.layer_zero_source}\00" }>
@.vstr.86 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.87 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_platform_pool_base = internal constant i64 \00" }>
@.vstr.88 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"profile.platform.pool_base}\00" }>
@.vstr.89 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.90 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_platform_pool_size = internal constant i64 \00" }>
@.vstr.91 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"profile.platform.pool_size}\00" }>
@.vstr.92 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.93 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_platform_page_size = internal constant i64 \00" }>
@.vstr.94 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"profile.platform.page_size}\00" }>
@.vstr.95 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

define i64 @AllocBackend.AllocVela() {
entry:
  ret i64 0
}

define i64 @AllocBackend.AllocMiMalloc() {
entry:
  ret i64 1
}

define i64 @AllocBackend.AllocJeMalloc() {
entry:
  ret i64 2
}

define i64 @AllocBackend.AllocScudo() {
entry:
  ret i64 3
}

define i64 @AllocBackend.AllocExtern() {
entry:
  ret i64 4
}

define i64 @AllocLayer.LayerZero() {
entry:
  ret i64 0
}

define i64 @AllocLayer.LayerOne() {
entry:
  ret i64 1
}

define i64 @AllocLayer.LayerTwo() {
entry:
  ret i64 2
}

define i64 @AllocLayer.LayerThree() {
entry:
  ret i64 3
}

define i64 @ChunkGrowth.GrowFixed() {
entry:
  ret i64 0
}

define i64 @ChunkGrowth.GrowDouble() {
entry:
  ret i64 1
}

define i64 @ChunkGrowth.GrowLinear() {
entry:
  ret i64 2
}

define i64 @AllocConfig.__field_get_backend(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %backend = load i64, ptr %f.ptr, align 8
  ret i64 %backend
}

define i64 @AllocConfig.__field_set_backend(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_chunk_size_min(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %chunk_size_min = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_size_min
}

define i64 @AllocConfig.__field_set_chunk_size_min(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_chunk_size_max(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %chunk_size_max = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_size_max
}

define i64 @AllocConfig.__field_set_chunk_size_max(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_thread_cache(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %thread_cache = load i64, ptr %f.ptr, align 8
  ret i64 %thread_cache
}

define i64 @AllocConfig.__field_set_thread_cache(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_hardened(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %hardened = load i64, ptr %f.ptr, align 8
  ret i64 %hardened
}

define i64 @AllocConfig.__field_set_hardened(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_quarantine_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %quarantine_size = load i64, ptr %f.ptr, align 8
  ret i64 %quarantine_size
}

define i64 @AllocConfig.__field_set_quarantine_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_guard_pages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %guard_pages = load i64, ptr %f.ptr, align 8
  ret i64 %guard_pages
}

define i64 @AllocConfig.__field_set_guard_pages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_initial_chunk(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %initial_chunk = load i64, ptr %f.ptr, align 8
  ret i64 %initial_chunk
}

define i64 @ArenaConfig.__field_set_initial_chunk(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_max_chunks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %max_chunks = load i64, ptr %f.ptr, align 8
  ret i64 %max_chunks
}

define i64 @ArenaConfig.__field_set_max_chunks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_growth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %growth = load i64, ptr %f.ptr, align 8
  ret i64 %growth
}

define i64 @ArenaConfig.__field_set_growth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_reset_policy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %reset_policy = load i64, ptr %f.ptr, align 8
  ret i64 %reset_policy
}

define i64 @ArenaConfig.__field_set_reset_policy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_layer_zero_source(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %layer_zero_source = load i64, ptr %f.ptr, align 8
  ret i64 %layer_zero_source
}

define i64 @PlatformMemoryConfig.__field_set_layer_zero_source(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_pool_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pool_base = load i64, ptr %f.ptr, align 8
  ret i64 %pool_base
}

define i64 @PlatformMemoryConfig.__field_set_pool_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_pool_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pool_size = load i64, ptr %f.ptr, align 8
  ret i64 %pool_size
}

define i64 @PlatformMemoryConfig.__field_set_pool_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_page_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %page_size = load i64, ptr %f.ptr, align 8
  ret i64 %page_size
}

define i64 @PlatformMemoryConfig.__field_set_page_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocProfile.__field_get_alloc_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %alloc_config = load i64, ptr %f.ptr, align 8
  ret i64 %alloc_config
}

define i64 @AllocProfile.__field_set_alloc_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocProfile.__field_get_arena_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %arena_config = load i64, ptr %f.ptr, align 8
  ret i64 %arena_config
}

define i64 @AllocProfile.__field_set_arena_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocProfile.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @AllocProfile.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_alloc_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 65536, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 2097152, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 1, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 0, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field6, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @new_arena_config() !dbg !6 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 65536, ptr %field, align 8, !dbg !7
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 256, ptr %field1, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 1, ptr %field2, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 0, ptr %field3, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @new_platform_config() !dbg !8 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 0, ptr %field, align 8, !dbg !9
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 0, ptr %field1, align 8, !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 0, ptr %field2, align 8, !dbg !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 4096, ptr %field3, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define ptr @new_alloc_profile() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call = call ptr @new_alloc_config(), !dbg !11
  %r.nat = ptrtoint ptr %call to i64, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %r.nat, ptr %field, align 8, !dbg !11
  %call1 = call ptr @new_arena_config(), !dbg !11
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %r.nat2, ptr %field3, align 8, !dbg !11
  %call4 = call ptr @new_platform_config(), !dbg !11
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %r.nat5, ptr %field6, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define i64 @alloc_backend_id(i64 %0) !dbg !12 {
entry:
  %b = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %b, align 8, !dbg !11
  %b1 = load i64, ptr %b, align 8, !dbg !11
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %b1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !14
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !15

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !15
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !15

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !16

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !16
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !16

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !17

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !17
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !17

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !13
}

define ptr @alloc_backend_name(i64 %0) !dbg !18 {
entry:
  %b = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %b, align 8, !dbg !13
  %b1 = load i64, ptr %b, align 8, !dbg !13
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %b1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !23
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !23

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !19
}

define i64 @chunk_growth_id(i64 %0) !dbg !24 {
entry:
  %g = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %g, align 8, !dbg !19
  %g1 = load i64, ptr %g, align 8, !dbg !19
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %g1, 255, !dbg !19
  %match.cmp = icmp eq i64 %tag, 0, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 %match.val, !dbg !25

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !25
}

define ptr @chunk_growth_name(i64 %0) !dbg !28 {
entry:
  %g = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %g, align 8, !dbg !25
  %g1 = load i64, ptr %g, align 8, !dbg !25
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %tag = and i64 %g1, 255, !dbg !25
  %match.cmp = icmp eq i64 %tag, 0, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !30

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !30
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !30

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !31

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !31
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !31

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !29
}

define i64 @alloc_layer_id(i64 %0) !dbg !32 {
entry:
  %l = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %l, align 8, !dbg !29
  %l1 = load i64, ptr %l, align 8, !dbg !29
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %tag = and i64 %l1, 255, !dbg !29
  %match.cmp = icmp eq i64 %tag, 0, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  ret i64 %match.val, !dbg !33

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !34

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !34

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !35

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !35
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !35

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !36

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !36
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !36

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !33
}

define ptr @alloc_layer_name(i64 %0) !dbg !37 {
entry:
  %l = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %l, align 8, !dbg !33
  %l1 = load i64, ptr %l, align 8, !dbg !33
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %l1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !39
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !39

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !40
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !40

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !41
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !41

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !38
}

define i1 @alloc_supports_thread_cache(i64 %0) !dbg !42 {
entry:
  %b = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %b, align 8, !dbg !38
  %b1 = load i64, ptr %b, align 8, !dbg !38
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %b1, 255, !dbg !38
  %match.cmp = icmp eq i64 %tag, 0, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !43
  %r.i1 = trunc i64 %match.val to i1, !dbg !43
  ret i1 %r.i1, !dbg !43

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !44

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !44
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !44

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !45

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !45
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !45

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !46

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !46
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !46

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !47

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !47
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !47

match.arm11:                                      ; preds = %match.next10
  ret i1 false, !dbg !43
}

define i1 @alloc_supports_guard_pages(i64 %0) !dbg !48 {
entry:
  %b = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %b, align 8, !dbg !43
  %b1 = load i64, ptr %b, align 8, !dbg !43
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %tag = and i64 %b1, 255, !dbg !43
  %match.cmp = icmp eq i64 %tag, 0, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  %r.i1 = trunc i64 %match.val to i1, !dbg !49
  ret i1 %r.i1, !dbg !49

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !50

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !50
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !50

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !51

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !51
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !51

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !52

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !52
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !52

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !53

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !53
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !53

match.arm11:                                      ; preds = %match.next10
  ret i1 false, !dbg !49
}

define i1 @alloc_supports_growth(ptr %0) !dbg !54 {
entry:
  %platform = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %platform, align 8, !dbg !49
  %platform1 = load ptr, ptr %platform, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %platform1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %layer_zero_source = load i64, ptr %field, align 8, !dbg !49
  %eq = icmp eq i64 %layer_zero_source, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret i1 true, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %platform2 = load ptr, ptr %platform, align 8, !dbg !55
  %v.i643 = ptrtoint ptr %platform2 to i64, !dbg !55
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !55
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !55
  %layer_zero_source6 = load i64, ptr %field5, align 8, !dbg !55
  %eq7 = icmp eq i64 %layer_zero_source6, 2, !dbg !55
  %eq.i648 = zext i1 %eq7 to i64, !dbg !55
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !55
  br i1 %cond9, label %then10, label %else11, !dbg !55

then10:                                           ; preds = %merge
  ret i1 true, !dbg !56

else11:                                           ; preds = %merge
  br label %merge12, !dbg !56

merge12:                                          ; preds = %else11
  ret i1 false, !dbg !57
}

define internal i1 @is_power_of_two_i64(i64 %0) !dbg !58 {
entry:
  %n = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %n, align 8, !dbg !57
  %n1 = load i64, ptr %n, align 8, !dbg !57
  %le = icmp sle i64 %n1, 0, !dbg !57
  %le.i64 = zext i1 %le to i64, !dbg !57
  %cond = trunc i64 %le.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i1 false, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !60
  %n3 = load i64, ptr %n, align 8, !dbg !60
  %sub = sub i64 %n3, 1, !dbg !60
  %and = and i64 %n2, %sub, !dbg !60
  %eq = icmp eq i64 %and, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !60
  ret i1 %r.i1, !dbg !60
}

define i64 @recommended_chunk_size(i64 %0, ptr %1) !dbg !61 {
entry:
  %b = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %b, align 8, !dbg !60
  %target_arch = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %target_arch, align 8, !dbg !60
  %target_arch1 = load ptr, ptr %target_arch, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %target_arch1 to i64, !dbg !60
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !60
  %cond = trunc i64 %streq to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i64 4096, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %target_arch2 = load ptr, ptr %target_arch, align 8, !dbg !62
  %v.i643 = ptrtoint ptr %target_arch2 to i64, !dbg !62
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !62
  %cond5 = trunc i64 %streq4 to i1, !dbg !62
  br i1 %cond5, label %then6, label %else7, !dbg !62

then6:                                            ; preds = %merge
  ret i64 65536, !dbg !63

else7:                                            ; preds = %merge
  br label %merge8, !dbg !63

merge8:                                           ; preds = %else7
  %target_arch9 = load ptr, ptr %target_arch, align 8, !dbg !63
  %v.i6410 = ptrtoint ptr %target_arch9 to i64, !dbg !63
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !63
  %cond12 = trunc i64 %streq11 to i1, !dbg !63
  br i1 %cond12, label %then13, label %else14, !dbg !63

then13:                                           ; preds = %merge8
  ret i64 65536, !dbg !64

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !64

merge15:                                          ; preds = %else14
  %target_arch16 = load ptr, ptr %target_arch, align 8, !dbg !64
  %v.i6417 = ptrtoint ptr %target_arch16 to i64, !dbg !64
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !64
  %cond19 = trunc i64 %streq18 to i1, !dbg !64
  br i1 %cond19, label %then20, label %else21, !dbg !64

then20:                                           ; preds = %merge15
  ret i64 65536, !dbg !65

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !65

merge22:                                          ; preds = %else21
  %target_arch23 = load ptr, ptr %target_arch, align 8, !dbg !65
  %v.i6424 = ptrtoint ptr %target_arch23 to i64, !dbg !65
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !65
  %cond26 = trunc i64 %streq25 to i1, !dbg !65
  br i1 %cond26, label %then27, label %else28, !dbg !65

then27:                                           ; preds = %merge22
  ret i64 65536, !dbg !66

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !66

merge29:                                          ; preds = %else28
  %target_arch30 = load ptr, ptr %target_arch, align 8, !dbg !66
  %v.i6431 = ptrtoint ptr %target_arch30 to i64, !dbg !66
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !66
  %cond33 = trunc i64 %streq32 to i1, !dbg !66
  br i1 %cond33, label %then34, label %else35, !dbg !66

then34:                                           ; preds = %merge29
  ret i64 65536, !dbg !67

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !67

merge36:                                          ; preds = %else35
  ret i64 262144, !dbg !68
}

declare i64 @str_eq(ptr, ptr)

define ptr @validate_alloc_config(ptr %0) !dbg !69 {
entry:
  %cfg = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %cfg, align 8, !dbg !68
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %chunk_size_min = load i64, ptr %field, align 8, !dbg !68
  %le = icmp sle i64 %chunk_size_min, 0, !dbg !68
  %le.i64 = zext i1 %le to i64, !dbg !68
  %cond = trunc i64 %le.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !70
  %v.i643 = ptrtoint ptr %cfg2 to i64, !dbg !70
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !70
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !70
  %chunk_size_max = load i64, ptr %field5, align 8, !dbg !70
  %le6 = icmp sle i64 %chunk_size_max, 0, !dbg !70
  %le.i647 = zext i1 %le6 to i64, !dbg !70
  %cond8 = trunc i64 %le.i647 to i1, !dbg !70
  br i1 %cond8, label %then9, label %else10, !dbg !70

then9:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !71

else10:                                           ; preds = %merge
  br label %merge11, !dbg !71

merge11:                                          ; preds = %else10
  %cfg12 = load ptr, ptr %cfg, align 8, !dbg !71
  %v.i6413 = ptrtoint ptr %cfg12 to i64, !dbg !71
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !71
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !71
  %chunk_size_min16 = load i64, ptr %field15, align 8, !dbg !71
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !71
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !71
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !71
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !71
  %chunk_size_max21 = load i64, ptr %field20, align 8, !dbg !71
  %gt = icmp sgt i64 %chunk_size_min16, %chunk_size_max21, !dbg !71
  %gt.i64 = zext i1 %gt to i64, !dbg !71
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !71
  br i1 %cond22, label %then23, label %else24, !dbg !71

then23:                                           ; preds = %merge11
  %cfg26 = load ptr, ptr %cfg, align 8, !dbg !72
  %field27 = call i64 @AllocConfig.__field_get_chunk_size_min(ptr %cfg26), !dbg !72
  %istr = call ptr @__vela_i64_to_string(i64 %field27), !dbg !72
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !72
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !72
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !72
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !72
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !72
  %cfg30 = load ptr, ptr %cfg, align 8, !dbg !72
  %field31 = call i64 @AllocConfig.__field_get_chunk_size_max(ptr %cfg30), !dbg !72
  %istr32 = call ptr @__vela_i64_to_string(i64 %field31), !dbg !72
  %istr.i6433 = ptrtoint ptr %istr32 to i64, !dbg !72
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 %istr.i6433), !dbg !72
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !72
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !72
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !72
  %ret.ptr = inttoptr i64 %concat.i6437 to ptr, !dbg !72
  ret ptr %ret.ptr, !dbg !72

else24:                                           ; preds = %merge11
  br label %merge25, !dbg !72

merge25:                                          ; preds = %else24
  %cfg38 = load ptr, ptr %cfg, align 8, !dbg !72
  %v.i6439 = ptrtoint ptr %cfg38 to i64, !dbg !72
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !72
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !72
  %chunk_size_min42 = load i64, ptr %field41, align 8, !dbg !72
  %call = call i1 @is_power_of_two_i64(i64 %chunk_size_min42), !dbg !72
  %p.nat = zext i1 %call to i64, !dbg !72
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !72
  %not = zext i1 %not.cmp to i64, !dbg !72
  %cond43 = trunc i64 %not to i1, !dbg !72
  br i1 %cond43, label %then44, label %else45, !dbg !72

then44:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !73

else45:                                           ; preds = %merge25
  br label %merge46, !dbg !73

merge46:                                          ; preds = %else45
  %cfg47 = load ptr, ptr %cfg, align 8, !dbg !73
  %v.i6448 = ptrtoint ptr %cfg47 to i64, !dbg !73
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !73
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !73
  %chunk_size_max51 = load i64, ptr %field50, align 8, !dbg !73
  %call52 = call i1 @is_power_of_two_i64(i64 %chunk_size_max51), !dbg !73
  %p.nat53 = zext i1 %call52 to i64, !dbg !73
  %not.cmp54 = icmp eq i64 %p.nat53, 0, !dbg !73
  %not55 = zext i1 %not.cmp54 to i64, !dbg !73
  %cond56 = trunc i64 %not55 to i1, !dbg !73
  br i1 %cond56, label %then57, label %else58, !dbg !73

then57:                                           ; preds = %merge46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !74

else58:                                           ; preds = %merge46
  br label %merge59, !dbg !74

merge59:                                          ; preds = %else58
  %cfg60 = load ptr, ptr %cfg, align 8, !dbg !74
  %v.i6461 = ptrtoint ptr %cfg60 to i64, !dbg !74
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !74
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 5, !dbg !74
  %quarantine_size = load i64, ptr %field63, align 8, !dbg !74
  %gt64 = icmp sgt i64 %quarantine_size, 0, !dbg !74
  %gt.i6465 = zext i1 %gt64 to i64, !dbg !74
  %cond66 = trunc i64 %gt.i6465 to i1, !dbg !74
  br i1 %cond66, label %then67, label %else68, !dbg !74

then67:                                           ; preds = %merge59
  %cfg70 = load ptr, ptr %cfg, align 8, !dbg !74
  %v.i6471 = ptrtoint ptr %cfg70 to i64, !dbg !74
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !74
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 4, !dbg !74
  %hardened = load i64, ptr %field73, align 8, !dbg !74
  %not.cmp74 = icmp eq i64 %hardened, 0, !dbg !74
  %not75 = zext i1 %not.cmp74 to i64, !dbg !74
  %cond76 = trunc i64 %not75 to i1, !dbg !74
  br i1 %cond76, label %then77, label %else78, !dbg !74

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !75

merge69:                                          ; preds = %else68, %merge79
  %ifval = phi i64 [ 0, %merge79 ], [ 0, %else68 ], !dbg !75
  %cfg80 = load ptr, ptr %cfg, align 8, !dbg !75
  %v.i6481 = ptrtoint ptr %cfg80 to i64, !dbg !75
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !75
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 6, !dbg !75
  %guard_pages = load i64, ptr %field83, align 8, !dbg !75
  %cond84 = trunc i64 %guard_pages to i1, !dbg !75
  br i1 %cond84, label %then85, label %else86, !dbg !75

then77:                                           ; preds = %then67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !75

else78:                                           ; preds = %then67
  br label %merge79, !dbg !75

merge79:                                          ; preds = %else78
  br label %merge69, !dbg !75

then85:                                           ; preds = %merge69
  %cfg88 = load ptr, ptr %cfg, align 8, !dbg !75
  %v.i6489 = ptrtoint ptr %cfg88 to i64, !dbg !75
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !75
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !75
  %backend = load i64, ptr %field91, align 8, !dbg !75
  %a.ptr = inttoptr i64 %backend to ptr, !dbg !75
  %call92 = call i1 @alloc_supports_guard_pages(ptr %a.ptr), !dbg !75
  %p.nat93 = zext i1 %call92 to i64, !dbg !75
  %not.cmp94 = icmp eq i64 %p.nat93, 0, !dbg !75
  %not95 = zext i1 %not.cmp94 to i64, !dbg !75
  %cond96 = trunc i64 %not95 to i1, !dbg !75
  br i1 %cond96, label %then97, label %else98, !dbg !75

else86:                                           ; preds = %merge69
  br label %merge87, !dbg !76

merge87:                                          ; preds = %else86, %merge99
  %ifval105 = phi i64 [ 0, %merge99 ], [ 0, %else86 ], !dbg !76
  %cfg106 = load ptr, ptr %cfg, align 8, !dbg !76
  %v.i64107 = ptrtoint ptr %cfg106 to i64, !dbg !76
  %s.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !76
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 3, !dbg !76
  %thread_cache = load i64, ptr %field109, align 8, !dbg !76
  %cond110 = trunc i64 %thread_cache to i1, !dbg !76
  br i1 %cond110, label %then111, label %else112, !dbg !76

then97:                                           ; preds = %then85
  %concat100 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !76
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !76
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !76
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !76
  %ret.ptr104 = inttoptr i64 %concat.i64103 to ptr, !dbg !76
  ret ptr %ret.ptr104, !dbg !76

else98:                                           ; preds = %then85
  br label %merge99, !dbg !76

merge99:                                          ; preds = %else98
  br label %merge87, !dbg !76

then111:                                          ; preds = %merge87
  %cfg114 = load ptr, ptr %cfg, align 8, !dbg !76
  %v.i64115 = ptrtoint ptr %cfg114 to i64, !dbg !76
  %s.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !76
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 0, !dbg !76
  %backend118 = load i64, ptr %field117, align 8, !dbg !76
  %a.ptr119 = inttoptr i64 %backend118 to ptr, !dbg !76
  %call120 = call i1 @alloc_supports_thread_cache(ptr %a.ptr119), !dbg !76
  %p.nat121 = zext i1 %call120 to i64, !dbg !76
  %not.cmp122 = icmp eq i64 %p.nat121, 0, !dbg !76
  %not123 = zext i1 %not.cmp122 to i64, !dbg !76
  %cond124 = trunc i64 %not123 to i1, !dbg !76
  br i1 %cond124, label %then125, label %else126, !dbg !76

else112:                                          ; preds = %merge87
  br label %merge113, !dbg !77

merge113:                                         ; preds = %else112, %merge127
  %ifval133 = phi i64 [ 0, %merge127 ], [ 0, %else112 ], !dbg !77
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !78

then125:                                          ; preds = %then111
  %concat128 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !77
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !77
  %concat130 = call ptr @__vela_string_concat(i64 %concat.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !77
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !77
  %ret.ptr132 = inttoptr i64 %concat.i64131 to ptr, !dbg !77
  ret ptr %ret.ptr132, !dbg !77

else126:                                          ; preds = %then111
  br label %merge127, !dbg !77

merge127:                                         ; preds = %else126
  br label %merge113, !dbg !77
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @validate_arena_config(ptr %0) !dbg !79 {
entry:
  %cfg = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %cfg, align 8, !dbg !78
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !78
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !78
  %initial_chunk = load i64, ptr %field, align 8, !dbg !78
  %le = icmp sle i64 %initial_chunk, 0, !dbg !78
  %le.i64 = zext i1 %le to i64, !dbg !78
  %cond = trunc i64 %le.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !80
  %v.i643 = ptrtoint ptr %cfg2 to i64, !dbg !80
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !80
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !80
  %max_chunks = load i64, ptr %field5, align 8, !dbg !80
  %le6 = icmp sle i64 %max_chunks, 0, !dbg !80
  %le.i647 = zext i1 %le6 to i64, !dbg !80
  %cond8 = trunc i64 %le.i647 to i1, !dbg !80
  br i1 %cond8, label %then9, label %else10, !dbg !80

then9:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !81

else10:                                           ; preds = %merge
  br label %merge11, !dbg !81

merge11:                                          ; preds = %else10
  %cfg12 = load ptr, ptr %cfg, align 8, !dbg !81
  %v.i6413 = ptrtoint ptr %cfg12 to i64, !dbg !81
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !81
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !81
  %reset_policy = load i64, ptr %field15, align 8, !dbg !81
  %lt = icmp slt i64 %reset_policy, 0, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %cond16, label %then17, label %else18, !dbg !81

then17:                                           ; preds = %merge11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !82

else18:                                           ; preds = %merge11
  br label %merge19, !dbg !82

merge19:                                          ; preds = %else18
  %cfg20 = load ptr, ptr %cfg, align 8, !dbg !82
  %v.i6421 = ptrtoint ptr %cfg20 to i64, !dbg !82
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !82
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 3, !dbg !82
  %reset_policy24 = load i64, ptr %field23, align 8, !dbg !82
  %gt = icmp sgt i64 %reset_policy24, 2, !dbg !82
  %gt.i64 = zext i1 %gt to i64, !dbg !82
  %cond25 = trunc i64 %gt.i64 to i1, !dbg !82
  br i1 %cond25, label %then26, label %else27, !dbg !82

then26:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !83

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !83

merge28:                                          ; preds = %else27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !84
}

define ptr @validate_platform_config(ptr %0) !dbg !85 {
entry:
  %cfg = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %cfg, align 8, !dbg !84
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !84
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !84
  %layer_zero_source = load i64, ptr %field, align 8, !dbg !84
  %lt = icmp slt i64 %layer_zero_source, 0, !dbg !84
  %lt.i64 = zext i1 %lt to i64, !dbg !84
  %cond = trunc i64 %lt.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !86
  %v.i643 = ptrtoint ptr %cfg2 to i64, !dbg !86
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !86
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !86
  %layer_zero_source6 = load i64, ptr %field5, align 8, !dbg !86
  %gt = icmp sgt i64 %layer_zero_source6, 2, !dbg !86
  %gt.i64 = zext i1 %gt to i64, !dbg !86
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !86
  br i1 %cond7, label %then8, label %else9, !dbg !86

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !87

else9:                                            ; preds = %merge
  br label %merge10, !dbg !87

merge10:                                          ; preds = %else9
  %cfg11 = load ptr, ptr %cfg, align 8, !dbg !87
  %v.i6412 = ptrtoint ptr %cfg11 to i64, !dbg !87
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !87
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !87
  %page_size = load i64, ptr %field14, align 8, !dbg !87
  %le = icmp sle i64 %page_size, 0, !dbg !87
  %le.i64 = zext i1 %le to i64, !dbg !87
  %cond15 = trunc i64 %le.i64 to i1, !dbg !87
  br i1 %cond15, label %then16, label %else17, !dbg !87

then16:                                           ; preds = %merge10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !88

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !88

merge18:                                          ; preds = %else17
  %cfg19 = load ptr, ptr %cfg, align 8, !dbg !88
  %v.i6420 = ptrtoint ptr %cfg19 to i64, !dbg !88
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !88
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !88
  %page_size23 = load i64, ptr %field22, align 8, !dbg !88
  %call = call i1 @is_power_of_two_i64(i64 %page_size23), !dbg !88
  %p.nat = zext i1 %call to i64, !dbg !88
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !88
  %not = zext i1 %not.cmp to i64, !dbg !88
  %cond24 = trunc i64 %not to i1, !dbg !88
  br i1 %cond24, label %then25, label %else26, !dbg !88

then25:                                           ; preds = %merge18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !89

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !89

merge27:                                          ; preds = %else26
  %cfg28 = load ptr, ptr %cfg, align 8, !dbg !89
  %v.i6429 = ptrtoint ptr %cfg28 to i64, !dbg !89
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !89
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !89
  %layer_zero_source32 = load i64, ptr %field31, align 8, !dbg !89
  %eq = icmp eq i64 %layer_zero_source32, 1, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond33 = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond33, label %then34, label %else35, !dbg !89

then34:                                           ; preds = %merge27
  %cfg37 = load ptr, ptr %cfg, align 8, !dbg !89
  %v.i6438 = ptrtoint ptr %cfg37 to i64, !dbg !89
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !89
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !89
  %pool_size = load i64, ptr %field40, align 8, !dbg !89
  %le41 = icmp sle i64 %pool_size, 0, !dbg !89
  %le.i6442 = zext i1 %le41 to i64, !dbg !89
  %cond43 = trunc i64 %le.i6442 to i1, !dbg !89
  br i1 %cond43, label %then44, label %else45, !dbg !89

else35:                                           ; preds = %merge27
  br label %merge36, !dbg !90

merge36:                                          ; preds = %else35, %merge46
  %ifval = phi i64 [ 0, %merge46 ], [ 0, %else35 ], !dbg !90
  %cfg47 = load ptr, ptr %cfg, align 8, !dbg !90
  %v.i6448 = ptrtoint ptr %cfg47 to i64, !dbg !90
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !90
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !90
  %layer_zero_source51 = load i64, ptr %field50, align 8, !dbg !90
  %eq52 = icmp eq i64 %layer_zero_source51, 2, !dbg !90
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !90
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !90
  br i1 %cond54, label %then55, label %else56, !dbg !90

then44:                                           ; preds = %then34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !90

else45:                                           ; preds = %then34
  br label %merge46, !dbg !90

merge46:                                          ; preds = %else45
  br label %merge36, !dbg !90

then55:                                           ; preds = %merge36
  %cfg58 = load ptr, ptr %cfg, align 8, !dbg !90
  %v.i6459 = ptrtoint ptr %cfg58 to i64, !dbg !90
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !90
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !90
  %page_size62 = load i64, ptr %field61, align 8, !dbg !90
  %eq63 = icmp eq i64 %page_size62, 65536, !dbg !90
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !90
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !90
  br i1 %cond65, label %then66, label %else67, !dbg !90

else56:                                           ; preds = %merge36
  br label %merge57, !dbg !91

merge57:                                          ; preds = %else56
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !92

then66:                                           ; preds = %then55
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !93

else67:                                           ; preds = %then55
  br label %merge68, !dbg !93

merge68:                                          ; preds = %else67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !91
}

define ptr @validate_alloc_profile(ptr %0) !dbg !94 {
entry:
  %profile = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %profile, align 8, !dbg !92
  %profile1 = load ptr, ptr %profile, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !100
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !100
  %alloc_config = load i64, ptr %field, align 8, !dbg !100
  %a.ptr = inttoptr i64 %alloc_config to ptr, !dbg !100
  %call = call ptr @validate_alloc_config(ptr %a.ptr), !dbg !100
  %r.nat = ptrtoint ptr %call to i64, !dbg !100
  %ac_err = alloca i64, align 8, !dbg !100
  store i64 %r.nat, ptr %ac_err, align 8, !dbg !100
    #dbg_declare(ptr %ac_err, !96, !DIExpression(), !101)
  %call2 = call i64 @len(i64 %r.nat), !dbg !100
  %gt = icmp sgt i64 %call2, 0, !dbg !100
  %gt.i64 = zext i1 %gt to i64, !dbg !100
  %cond = trunc i64 %gt.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !102
  ret ptr %ret.ptr, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %profile3 = load ptr, ptr %profile, align 8, !dbg !103
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !103
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !103
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !103
  %arena_config = load i64, ptr %field6, align 8, !dbg !103
  %a.ptr7 = inttoptr i64 %arena_config to ptr, !dbg !103
  %call8 = call ptr @validate_arena_config(ptr %a.ptr7), !dbg !103
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !103
  %ar_err = alloca i64, align 8, !dbg !103
  store i64 %r.nat9, ptr %ar_err, align 8, !dbg !103
    #dbg_declare(ptr %ar_err, !98, !DIExpression(), !104)
  %call10 = call i64 @len(i64 %r.nat9), !dbg !103
  %gt11 = icmp sgt i64 %call10, 0, !dbg !103
  %gt.i6412 = zext i1 %gt11 to i64, !dbg !103
  %cond13 = trunc i64 %gt.i6412 to i1, !dbg !103
  br i1 %cond13, label %then14, label %else15, !dbg !103

then14:                                           ; preds = %merge
  %ret.ptr17 = inttoptr i64 %r.nat9 to ptr, !dbg !105
  ret ptr %ret.ptr17, !dbg !105

else15:                                           ; preds = %merge
  br label %merge16, !dbg !105

merge16:                                          ; preds = %else15
  %profile18 = load ptr, ptr %profile, align 8, !dbg !106
  %v.i6419 = ptrtoint ptr %profile18 to i64, !dbg !106
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !106
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !106
  %platform = load i64, ptr %field21, align 8, !dbg !106
  %a.ptr22 = inttoptr i64 %platform to ptr, !dbg !106
  %call23 = call ptr @validate_platform_config(ptr %a.ptr22), !dbg !106
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !106
  %pc_err = alloca i64, align 8, !dbg !106
  store i64 %r.nat24, ptr %pc_err, align 8, !dbg !106
    #dbg_declare(ptr %pc_err, !99, !DIExpression(), !107)
  %call25 = call i64 @len(i64 %r.nat24), !dbg !106
  %gt26 = icmp sgt i64 %call25, 0, !dbg !106
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !106
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !106
  br i1 %cond28, label %then29, label %else30, !dbg !106

then29:                                           ; preds = %merge16
  %ret.ptr32 = inttoptr i64 %r.nat24 to ptr, !dbg !108
  ret ptr %ret.ptr32, !dbg !108

else30:                                           ; preds = %merge16
  br label %merge31, !dbg !108

merge31:                                          ; preds = %else30
  %profile33 = load ptr, ptr %profile, align 8, !dbg !108
  %v.i6434 = ptrtoint ptr %profile33 to i64, !dbg !108
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !108
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !108
  %arena_config37 = load i64, ptr %field36, align 8, !dbg !108
  %s.ptr38 = inttoptr i64 %arena_config37 to ptr, !dbg !108
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !108
  %initial_chunk = load i64, ptr %field39, align 8, !dbg !108
  %profile40 = load ptr, ptr %profile, align 8, !dbg !108
  %v.i6441 = ptrtoint ptr %profile40 to i64, !dbg !108
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !108
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !108
  %alloc_config44 = load i64, ptr %field43, align 8, !dbg !108
  %s.ptr45 = inttoptr i64 %alloc_config44 to ptr, !dbg !108
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !108
  %chunk_size_min = load i64, ptr %field46, align 8, !dbg !108
  %lt = icmp slt i64 %initial_chunk, %chunk_size_min, !dbg !108
  %lt.i64 = zext i1 %lt to i64, !dbg !108
  %cond47 = trunc i64 %lt.i64 to i1, !dbg !108
  br i1 %cond47, label %then48, label %else49, !dbg !108

then48:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !109

else49:                                           ; preds = %merge31
  br label %merge50, !dbg !109

merge50:                                          ; preds = %else49
  %profile51 = load ptr, ptr %profile, align 8, !dbg !109
  %v.i6452 = ptrtoint ptr %profile51 to i64, !dbg !109
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !109
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !109
  %arena_config55 = load i64, ptr %field54, align 8, !dbg !109
  %s.ptr56 = inttoptr i64 %arena_config55 to ptr, !dbg !109
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !109
  %initial_chunk58 = load i64, ptr %field57, align 8, !dbg !109
  %profile59 = load ptr, ptr %profile, align 8, !dbg !109
  %v.i6460 = ptrtoint ptr %profile59 to i64, !dbg !109
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !109
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !109
  %alloc_config63 = load i64, ptr %field62, align 8, !dbg !109
  %s.ptr64 = inttoptr i64 %alloc_config63 to ptr, !dbg !109
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !109
  %chunk_size_max = load i64, ptr %field65, align 8, !dbg !109
  %gt66 = icmp sgt i64 %initial_chunk58, %chunk_size_max, !dbg !109
  %gt.i6467 = zext i1 %gt66 to i64, !dbg !109
  %cond68 = trunc i64 %gt.i6467 to i1, !dbg !109
  br i1 %cond68, label %then69, label %else70, !dbg !109

then69:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !110

else70:                                           ; preds = %merge50
  br label %merge71, !dbg !110

merge71:                                          ; preds = %else70
  %profile72 = load ptr, ptr %profile, align 8, !dbg !110
  %v.i6473 = ptrtoint ptr %profile72 to i64, !dbg !110
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !110
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !110
  %alloc_config76 = load i64, ptr %field75, align 8, !dbg !110
  %s.ptr77 = inttoptr i64 %alloc_config76 to ptr, !dbg !110
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 6, !dbg !110
  %guard_pages = load i64, ptr %field78, align 8, !dbg !110
  %cond79 = trunc i64 %guard_pages to i1, !dbg !110
  br i1 %cond79, label %then80, label %else81, !dbg !110

then80:                                           ; preds = %merge71
  %profile83 = load ptr, ptr %profile, align 8, !dbg !110
  %v.i6484 = ptrtoint ptr %profile83 to i64, !dbg !110
  %s.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !110
  %field86 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 2, !dbg !110
  %platform87 = load i64, ptr %field86, align 8, !dbg !110
  %s.ptr88 = inttoptr i64 %platform87 to ptr, !dbg !110
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !110
  %layer_zero_source = load i64, ptr %field89, align 8, !dbg !110
  %ne = icmp ne i64 %layer_zero_source, 0, !dbg !110
  %ne.i64 = zext i1 %ne to i64, !dbg !110
  %cond90 = trunc i64 %ne.i64 to i1, !dbg !110
  br i1 %cond90, label %then91, label %else92, !dbg !110

else81:                                           ; preds = %merge71
  br label %merge82, !dbg !111

merge82:                                          ; preds = %else81, %merge93
  %ifval = phi i64 [ 0, %merge93 ], [ 0, %else81 ], !dbg !111
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !112

then91:                                           ; preds = %then80
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !111

else92:                                           ; preds = %then80
  br label %merge93, !dbg !111

merge93:                                          ; preds = %else92
  br label %merge82, !dbg !111
}

declare i64 @len(ptr)

define ptr @profile_for_target(ptr %0) !dbg !113 {
entry:
  %target_name = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %target_name, align 8, !dbg !112
  %profile = alloca ptr, align 8, !dbg !116
  %call = call ptr @new_alloc_profile(), !dbg !116
  %r.nat = ptrtoint ptr %call to i64, !dbg !116
  store i64 %r.nat, ptr %profile, align 8, !dbg !116
    #dbg_declare(ptr %profile, !115, !DIExpression(), !117)
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !116
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !116
  %cond = trunc i64 %streq to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  %profile2 = load ptr, ptr %profile, align 8, !dbg !118
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !118
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !118
  %alloc_config = load i64, ptr %field, align 8, !dbg !118
  %s.ptr4 = inttoptr i64 %alloc_config to ptr, !dbg !118
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !118
  %chunk_size_min = load i64, ptr %field5, align 8, !dbg !118
  %profile6 = load ptr, ptr %profile, align 8, !dbg !119
  %v.i647 = ptrtoint ptr %profile6 to i64, !dbg !119
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !119
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !119
  %alloc_config10 = load i64, ptr %field9, align 8, !dbg !119
  %s.ptr11 = inttoptr i64 %alloc_config10 to ptr, !dbg !119
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !119
  %chunk_size_max = load i64, ptr %field12, align 8, !dbg !119
  %profile13 = load ptr, ptr %profile, align 8, !dbg !120
  %v.i6414 = ptrtoint ptr %profile13 to i64, !dbg !120
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !120
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !120
  %alloc_config17 = load i64, ptr %field16, align 8, !dbg !120
  %s.ptr18 = inttoptr i64 %alloc_config17 to ptr, !dbg !120
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !120
  %thread_cache = load i64, ptr %field19, align 8, !dbg !120
  %profile20 = load ptr, ptr %profile, align 8, !dbg !121
  %v.i6421 = ptrtoint ptr %profile20 to i64, !dbg !121
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !121
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !121
  %alloc_config24 = load i64, ptr %field23, align 8, !dbg !121
  %s.ptr25 = inttoptr i64 %alloc_config24 to ptr, !dbg !121
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 6, !dbg !121
  %guard_pages = load i64, ptr %field26, align 8, !dbg !121
  %profile27 = load ptr, ptr %profile, align 8, !dbg !122
  %v.i6428 = ptrtoint ptr %profile27 to i64, !dbg !122
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !122
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !122
  %platform = load i64, ptr %field30, align 8, !dbg !122
  %s.ptr31 = inttoptr i64 %platform to ptr, !dbg !122
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !122
  %layer_zero_source = load i64, ptr %field32, align 8, !dbg !122
  %profile33 = load ptr, ptr %profile, align 8, !dbg !123
  %v.i6434 = ptrtoint ptr %profile33 to i64, !dbg !123
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !123
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !123
  %platform37 = load i64, ptr %field36, align 8, !dbg !123
  %s.ptr38 = inttoptr i64 %platform37 to ptr, !dbg !123
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !123
  %page_size = load i64, ptr %field39, align 8, !dbg !123
  %profile40 = load ptr, ptr %profile, align 8, !dbg !124
  %v.i6441 = ptrtoint ptr %profile40 to i64, !dbg !124
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !124
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !124
  %arena_config = load i64, ptr %field43, align 8, !dbg !124
  %s.ptr44 = inttoptr i64 %arena_config to ptr, !dbg !124
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !124
  %growth = load i64, ptr %field45, align 8, !dbg !124
  %profile46 = load ptr, ptr %profile, align 8, !dbg !125
  %v.i6447 = ptrtoint ptr %profile46 to i64, !dbg !125
  %ret.ptr = inttoptr i64 %v.i6447 to ptr, !dbg !125
  ret ptr %ret.ptr, !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %target_name48 = load ptr, ptr %target_name, align 8, !dbg !125
  %v.i6449 = ptrtoint ptr %target_name48 to i64, !dbg !125
  %streq50 = call i64 @str_eq(i64 %v.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !125
  %cond51 = trunc i64 %streq50 to i1, !dbg !125
  br i1 %cond51, label %then52, label %else53, !dbg !125

then52:                                           ; preds = %merge
  %profile55 = load ptr, ptr %profile, align 8, !dbg !126
  %v.i6456 = ptrtoint ptr %profile55 to i64, !dbg !126
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !126
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !126
  %alloc_config59 = load i64, ptr %field58, align 8, !dbg !126
  %s.ptr60 = inttoptr i64 %alloc_config59 to ptr, !dbg !126
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !126
  %chunk_size_min62 = load i64, ptr %field61, align 8, !dbg !126
  %profile63 = load ptr, ptr %profile, align 8, !dbg !127
  %v.i6464 = ptrtoint ptr %profile63 to i64, !dbg !127
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !127
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !127
  %alloc_config67 = load i64, ptr %field66, align 8, !dbg !127
  %s.ptr68 = inttoptr i64 %alloc_config67 to ptr, !dbg !127
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 2, !dbg !127
  %chunk_size_max70 = load i64, ptr %field69, align 8, !dbg !127
  %profile71 = load ptr, ptr %profile, align 8, !dbg !128
  %v.i6472 = ptrtoint ptr %profile71 to i64, !dbg !128
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !128
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !128
  %alloc_config75 = load i64, ptr %field74, align 8, !dbg !128
  %s.ptr76 = inttoptr i64 %alloc_config75 to ptr, !dbg !128
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 3, !dbg !128
  %thread_cache78 = load i64, ptr %field77, align 8, !dbg !128
  %profile79 = load ptr, ptr %profile, align 8, !dbg !129
  %v.i6480 = ptrtoint ptr %profile79 to i64, !dbg !129
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !129
  %field82 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 0, !dbg !129
  %alloc_config83 = load i64, ptr %field82, align 8, !dbg !129
  %s.ptr84 = inttoptr i64 %alloc_config83 to ptr, !dbg !129
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 6, !dbg !129
  %guard_pages86 = load i64, ptr %field85, align 8, !dbg !129
  %profile87 = load ptr, ptr %profile, align 8, !dbg !130
  %v.i6488 = ptrtoint ptr %profile87 to i64, !dbg !130
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !130
  %field90 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 2, !dbg !130
  %platform91 = load i64, ptr %field90, align 8, !dbg !130
  %s.ptr92 = inttoptr i64 %platform91 to ptr, !dbg !130
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 0, !dbg !130
  %layer_zero_source94 = load i64, ptr %field93, align 8, !dbg !130
  %profile95 = load ptr, ptr %profile, align 8, !dbg !131
  %v.i6496 = ptrtoint ptr %profile95 to i64, !dbg !131
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !131
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 2, !dbg !131
  %platform99 = load i64, ptr %field98, align 8, !dbg !131
  %s.ptr100 = inttoptr i64 %platform99 to ptr, !dbg !131
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 3, !dbg !131
  %page_size102 = load i64, ptr %field101, align 8, !dbg !131
  %profile103 = load ptr, ptr %profile, align 8, !dbg !132
  %v.i64104 = ptrtoint ptr %profile103 to i64, !dbg !132
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !132
  %field106 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 1, !dbg !132
  %arena_config107 = load i64, ptr %field106, align 8, !dbg !132
  %s.ptr108 = inttoptr i64 %arena_config107 to ptr, !dbg !132
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !132
  %growth110 = load i64, ptr %field109, align 8, !dbg !132
  %profile111 = load ptr, ptr %profile, align 8, !dbg !133
  %v.i64112 = ptrtoint ptr %profile111 to i64, !dbg !133
  %ret.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !133
  ret ptr %ret.ptr113, !dbg !133

else53:                                           ; preds = %merge
  br label %merge54, !dbg !133

merge54:                                          ; preds = %else53
  %target_name114 = load ptr, ptr %target_name, align 8, !dbg !133
  %v.i64115 = ptrtoint ptr %target_name114 to i64, !dbg !133
  %streq116 = call i64 @str_eq(i64 %v.i64115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !133
  %cond117 = trunc i64 %streq116 to i1, !dbg !133
  br i1 %cond117, label %then118, label %else119, !dbg !133

then118:                                          ; preds = %merge54
  %profile121 = load ptr, ptr %profile, align 8, !dbg !134
  %v.i64122 = ptrtoint ptr %profile121 to i64, !dbg !134
  %s.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !134
  %field124 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 0, !dbg !134
  %alloc_config125 = load i64, ptr %field124, align 8, !dbg !134
  %s.ptr126 = inttoptr i64 %alloc_config125 to ptr, !dbg !134
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 1, !dbg !134
  %chunk_size_min128 = load i64, ptr %field127, align 8, !dbg !134
  %profile129 = load ptr, ptr %profile, align 8, !dbg !135
  %v.i64130 = ptrtoint ptr %profile129 to i64, !dbg !135
  %s.ptr131 = inttoptr i64 %v.i64130 to ptr, !dbg !135
  %field132 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 0, !dbg !135
  %alloc_config133 = load i64, ptr %field132, align 8, !dbg !135
  %s.ptr134 = inttoptr i64 %alloc_config133 to ptr, !dbg !135
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 2, !dbg !135
  %chunk_size_max136 = load i64, ptr %field135, align 8, !dbg !135
  %profile137 = load ptr, ptr %profile, align 8, !dbg !136
  %v.i64138 = ptrtoint ptr %profile137 to i64, !dbg !136
  %s.ptr139 = inttoptr i64 %v.i64138 to ptr, !dbg !136
  %field140 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 0, !dbg !136
  %alloc_config141 = load i64, ptr %field140, align 8, !dbg !136
  %s.ptr142 = inttoptr i64 %alloc_config141 to ptr, !dbg !136
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 3, !dbg !136
  %thread_cache144 = load i64, ptr %field143, align 8, !dbg !136
  %profile145 = load ptr, ptr %profile, align 8, !dbg !137
  %v.i64146 = ptrtoint ptr %profile145 to i64, !dbg !137
  %s.ptr147 = inttoptr i64 %v.i64146 to ptr, !dbg !137
  %field148 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 0, !dbg !137
  %alloc_config149 = load i64, ptr %field148, align 8, !dbg !137
  %s.ptr150 = inttoptr i64 %alloc_config149 to ptr, !dbg !137
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 6, !dbg !137
  %guard_pages152 = load i64, ptr %field151, align 8, !dbg !137
  %profile153 = load ptr, ptr %profile, align 8, !dbg !138
  %v.i64154 = ptrtoint ptr %profile153 to i64, !dbg !138
  %s.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !138
  %field156 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 2, !dbg !138
  %platform157 = load i64, ptr %field156, align 8, !dbg !138
  %s.ptr158 = inttoptr i64 %platform157 to ptr, !dbg !138
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 0, !dbg !138
  %layer_zero_source160 = load i64, ptr %field159, align 8, !dbg !138
  %profile161 = load ptr, ptr %profile, align 8, !dbg !139
  %v.i64162 = ptrtoint ptr %profile161 to i64, !dbg !139
  %s.ptr163 = inttoptr i64 %v.i64162 to ptr, !dbg !139
  %field164 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 2, !dbg !139
  %platform165 = load i64, ptr %field164, align 8, !dbg !139
  %s.ptr166 = inttoptr i64 %platform165 to ptr, !dbg !139
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 2, !dbg !139
  %pool_size = load i64, ptr %field167, align 8, !dbg !139
  %profile168 = load ptr, ptr %profile, align 8, !dbg !140
  %v.i64169 = ptrtoint ptr %profile168 to i64, !dbg !140
  %s.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !140
  %field171 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 2, !dbg !140
  %platform172 = load i64, ptr %field171, align 8, !dbg !140
  %s.ptr173 = inttoptr i64 %platform172 to ptr, !dbg !140
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 1, !dbg !140
  %pool_base = load i64, ptr %field174, align 8, !dbg !140
  %profile175 = load ptr, ptr %profile, align 8, !dbg !141
  %v.i64176 = ptrtoint ptr %profile175 to i64, !dbg !141
  %s.ptr177 = inttoptr i64 %v.i64176 to ptr, !dbg !141
  %field178 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 1, !dbg !141
  %arena_config179 = load i64, ptr %field178, align 8, !dbg !141
  %s.ptr180 = inttoptr i64 %arena_config179 to ptr, !dbg !141
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 2, !dbg !141
  %growth182 = load i64, ptr %field181, align 8, !dbg !141
  %profile183 = load ptr, ptr %profile, align 8, !dbg !142
  %v.i64184 = ptrtoint ptr %profile183 to i64, !dbg !142
  %s.ptr185 = inttoptr i64 %v.i64184 to ptr, !dbg !142
  %field186 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 1, !dbg !142
  %arena_config187 = load i64, ptr %field186, align 8, !dbg !142
  %s.ptr188 = inttoptr i64 %arena_config187 to ptr, !dbg !142
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 1, !dbg !142
  %max_chunks = load i64, ptr %field189, align 8, !dbg !142
  %profile190 = load ptr, ptr %profile, align 8, !dbg !143
  %v.i64191 = ptrtoint ptr %profile190 to i64, !dbg !143
  %ret.ptr192 = inttoptr i64 %v.i64191 to ptr, !dbg !143
  ret ptr %ret.ptr192, !dbg !143

else119:                                          ; preds = %merge54
  br label %merge120, !dbg !143

merge120:                                         ; preds = %else119
  %target_name193 = load ptr, ptr %target_name, align 8, !dbg !143
  %v.i64194 = ptrtoint ptr %target_name193 to i64, !dbg !143
  %streq195 = call i64 @str_eq(i64 %v.i64194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !143
  %cond196 = trunc i64 %streq195 to i1, !dbg !143
  br i1 %cond196, label %then197, label %else198, !dbg !143

then197:                                          ; preds = %merge120
  %profile200 = load ptr, ptr %profile, align 8, !dbg !144
  %v.i64201 = ptrtoint ptr %profile200 to i64, !dbg !144
  %s.ptr202 = inttoptr i64 %v.i64201 to ptr, !dbg !144
  %field203 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 0, !dbg !144
  %alloc_config204 = load i64, ptr %field203, align 8, !dbg !144
  %s.ptr205 = inttoptr i64 %alloc_config204 to ptr, !dbg !144
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 1, !dbg !144
  %chunk_size_min207 = load i64, ptr %field206, align 8, !dbg !144
  %profile208 = load ptr, ptr %profile, align 8, !dbg !145
  %v.i64209 = ptrtoint ptr %profile208 to i64, !dbg !145
  %s.ptr210 = inttoptr i64 %v.i64209 to ptr, !dbg !145
  %field211 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 0, !dbg !145
  %alloc_config212 = load i64, ptr %field211, align 8, !dbg !145
  %s.ptr213 = inttoptr i64 %alloc_config212 to ptr, !dbg !145
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr213, i32 0, i32 2, !dbg !145
  %chunk_size_max215 = load i64, ptr %field214, align 8, !dbg !145
  %profile216 = load ptr, ptr %profile, align 8, !dbg !146
  %v.i64217 = ptrtoint ptr %profile216 to i64, !dbg !146
  %s.ptr218 = inttoptr i64 %v.i64217 to ptr, !dbg !146
  %field219 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr218, i32 0, i32 0, !dbg !146
  %alloc_config220 = load i64, ptr %field219, align 8, !dbg !146
  %s.ptr221 = inttoptr i64 %alloc_config220 to ptr, !dbg !146
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr221, i32 0, i32 3, !dbg !146
  %thread_cache223 = load i64, ptr %field222, align 8, !dbg !146
  %profile224 = load ptr, ptr %profile, align 8, !dbg !147
  %v.i64225 = ptrtoint ptr %profile224 to i64, !dbg !147
  %s.ptr226 = inttoptr i64 %v.i64225 to ptr, !dbg !147
  %field227 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr226, i32 0, i32 0, !dbg !147
  %alloc_config228 = load i64, ptr %field227, align 8, !dbg !147
  %s.ptr229 = inttoptr i64 %alloc_config228 to ptr, !dbg !147
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr229, i32 0, i32 6, !dbg !147
  %guard_pages231 = load i64, ptr %field230, align 8, !dbg !147
  %profile232 = load ptr, ptr %profile, align 8, !dbg !148
  %v.i64233 = ptrtoint ptr %profile232 to i64, !dbg !148
  %s.ptr234 = inttoptr i64 %v.i64233 to ptr, !dbg !148
  %field235 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr234, i32 0, i32 2, !dbg !148
  %platform236 = load i64, ptr %field235, align 8, !dbg !148
  %s.ptr237 = inttoptr i64 %platform236 to ptr, !dbg !148
  %field238 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr237, i32 0, i32 0, !dbg !148
  %layer_zero_source239 = load i64, ptr %field238, align 8, !dbg !148
  %profile240 = load ptr, ptr %profile, align 8, !dbg !149
  %v.i64241 = ptrtoint ptr %profile240 to i64, !dbg !149
  %s.ptr242 = inttoptr i64 %v.i64241 to ptr, !dbg !149
  %field243 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr242, i32 0, i32 2, !dbg !149
  %platform244 = load i64, ptr %field243, align 8, !dbg !149
  %s.ptr245 = inttoptr i64 %platform244 to ptr, !dbg !149
  %field246 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr245, i32 0, i32 2, !dbg !149
  %pool_size247 = load i64, ptr %field246, align 8, !dbg !149
  %profile248 = load ptr, ptr %profile, align 8, !dbg !150
  %v.i64249 = ptrtoint ptr %profile248 to i64, !dbg !150
  %s.ptr250 = inttoptr i64 %v.i64249 to ptr, !dbg !150
  %field251 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr250, i32 0, i32 2, !dbg !150
  %platform252 = load i64, ptr %field251, align 8, !dbg !150
  %s.ptr253 = inttoptr i64 %platform252 to ptr, !dbg !150
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 1, !dbg !150
  %pool_base255 = load i64, ptr %field254, align 8, !dbg !150
  %profile256 = load ptr, ptr %profile, align 8, !dbg !151
  %v.i64257 = ptrtoint ptr %profile256 to i64, !dbg !151
  %s.ptr258 = inttoptr i64 %v.i64257 to ptr, !dbg !151
  %field259 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr258, i32 0, i32 2, !dbg !151
  %platform260 = load i64, ptr %field259, align 8, !dbg !151
  %s.ptr261 = inttoptr i64 %platform260 to ptr, !dbg !151
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 3, !dbg !151
  %page_size263 = load i64, ptr %field262, align 8, !dbg !151
  %profile264 = load ptr, ptr %profile, align 8, !dbg !152
  %v.i64265 = ptrtoint ptr %profile264 to i64, !dbg !152
  %s.ptr266 = inttoptr i64 %v.i64265 to ptr, !dbg !152
  %field267 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr266, i32 0, i32 1, !dbg !152
  %arena_config268 = load i64, ptr %field267, align 8, !dbg !152
  %s.ptr269 = inttoptr i64 %arena_config268 to ptr, !dbg !152
  %field270 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr269, i32 0, i32 2, !dbg !152
  %growth271 = load i64, ptr %field270, align 8, !dbg !152
  %profile272 = load ptr, ptr %profile, align 8, !dbg !153
  %v.i64273 = ptrtoint ptr %profile272 to i64, !dbg !153
  %s.ptr274 = inttoptr i64 %v.i64273 to ptr, !dbg !153
  %field275 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr274, i32 0, i32 1, !dbg !153
  %arena_config276 = load i64, ptr %field275, align 8, !dbg !153
  %s.ptr277 = inttoptr i64 %arena_config276 to ptr, !dbg !153
  %field278 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr277, i32 0, i32 0, !dbg !153
  %initial_chunk = load i64, ptr %field278, align 8, !dbg !153
  %profile279 = load ptr, ptr %profile, align 8, !dbg !154
  %v.i64280 = ptrtoint ptr %profile279 to i64, !dbg !154
  %s.ptr281 = inttoptr i64 %v.i64280 to ptr, !dbg !154
  %field282 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr281, i32 0, i32 1, !dbg !154
  %arena_config283 = load i64, ptr %field282, align 8, !dbg !154
  %s.ptr284 = inttoptr i64 %arena_config283 to ptr, !dbg !154
  %field285 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr284, i32 0, i32 1, !dbg !154
  %max_chunks286 = load i64, ptr %field285, align 8, !dbg !154
  %profile287 = load ptr, ptr %profile, align 8, !dbg !155
  %v.i64288 = ptrtoint ptr %profile287 to i64, !dbg !155
  %ret.ptr289 = inttoptr i64 %v.i64288 to ptr, !dbg !155
  ret ptr %ret.ptr289, !dbg !155

else198:                                          ; preds = %merge120
  br label %merge199, !dbg !155

merge199:                                         ; preds = %else198
  %target_name290 = load ptr, ptr %target_name, align 8, !dbg !155
  %v.i64291 = ptrtoint ptr %target_name290 to i64, !dbg !155
  %streq292 = call i64 @str_eq(i64 %v.i64291, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !155
  %cond293 = trunc i64 %streq292 to i1, !dbg !155
  br i1 %cond293, label %then294, label %else295, !dbg !155

then294:                                          ; preds = %merge199
  %profile297 = load ptr, ptr %profile, align 8, !dbg !156
  %v.i64298 = ptrtoint ptr %profile297 to i64, !dbg !156
  %s.ptr299 = inttoptr i64 %v.i64298 to ptr, !dbg !156
  %field300 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr299, i32 0, i32 0, !dbg !156
  %alloc_config301 = load i64, ptr %field300, align 8, !dbg !156
  %s.ptr302 = inttoptr i64 %alloc_config301 to ptr, !dbg !156
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr302, i32 0, i32 1, !dbg !156
  %chunk_size_min304 = load i64, ptr %field303, align 8, !dbg !156
  %profile305 = load ptr, ptr %profile, align 8, !dbg !157
  %v.i64306 = ptrtoint ptr %profile305 to i64, !dbg !157
  %s.ptr307 = inttoptr i64 %v.i64306 to ptr, !dbg !157
  %field308 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr307, i32 0, i32 0, !dbg !157
  %alloc_config309 = load i64, ptr %field308, align 8, !dbg !157
  %s.ptr310 = inttoptr i64 %alloc_config309 to ptr, !dbg !157
  %field311 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr310, i32 0, i32 2, !dbg !157
  %chunk_size_max312 = load i64, ptr %field311, align 8, !dbg !157
  %profile313 = load ptr, ptr %profile, align 8, !dbg !158
  %v.i64314 = ptrtoint ptr %profile313 to i64, !dbg !158
  %ret.ptr315 = inttoptr i64 %v.i64314 to ptr, !dbg !158
  ret ptr %ret.ptr315, !dbg !158

else295:                                          ; preds = %merge199
  br label %merge296, !dbg !158

merge296:                                         ; preds = %else295
  %target_name316 = load ptr, ptr %target_name, align 8, !dbg !158
  %v.i64317 = ptrtoint ptr %target_name316 to i64, !dbg !158
  %streq318 = call i64 @str_eq(i64 %v.i64317, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !158
  %cond319 = trunc i64 %streq318 to i1, !dbg !158
  br i1 %cond319, label %then320, label %else321, !dbg !158

then320:                                          ; preds = %merge296
  %profile323 = load ptr, ptr %profile, align 8, !dbg !159
  %v.i64324 = ptrtoint ptr %profile323 to i64, !dbg !159
  %s.ptr325 = inttoptr i64 %v.i64324 to ptr, !dbg !159
  %field326 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr325, i32 0, i32 0, !dbg !159
  %alloc_config327 = load i64, ptr %field326, align 8, !dbg !159
  %s.ptr328 = inttoptr i64 %alloc_config327 to ptr, !dbg !159
  %field329 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr328, i32 0, i32 1, !dbg !159
  %chunk_size_min330 = load i64, ptr %field329, align 8, !dbg !159
  %profile331 = load ptr, ptr %profile, align 8, !dbg !160
  %v.i64332 = ptrtoint ptr %profile331 to i64, !dbg !160
  %s.ptr333 = inttoptr i64 %v.i64332 to ptr, !dbg !160
  %field334 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr333, i32 0, i32 0, !dbg !160
  %alloc_config335 = load i64, ptr %field334, align 8, !dbg !160
  %s.ptr336 = inttoptr i64 %alloc_config335 to ptr, !dbg !160
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr336, i32 0, i32 2, !dbg !160
  %chunk_size_max338 = load i64, ptr %field337, align 8, !dbg !160
  %profile339 = load ptr, ptr %profile, align 8, !dbg !161
  %v.i64340 = ptrtoint ptr %profile339 to i64, !dbg !161
  %s.ptr341 = inttoptr i64 %v.i64340 to ptr, !dbg !161
  %field342 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr341, i32 0, i32 2, !dbg !161
  %platform343 = load i64, ptr %field342, align 8, !dbg !161
  %s.ptr344 = inttoptr i64 %platform343 to ptr, !dbg !161
  %field345 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr344, i32 0, i32 3, !dbg !161
  %page_size346 = load i64, ptr %field345, align 8, !dbg !161
  %profile347 = load ptr, ptr %profile, align 8, !dbg !162
  %v.i64348 = ptrtoint ptr %profile347 to i64, !dbg !162
  %ret.ptr349 = inttoptr i64 %v.i64348 to ptr, !dbg !162
  ret ptr %ret.ptr349, !dbg !162

else321:                                          ; preds = %merge296
  br label %merge322, !dbg !162

merge322:                                         ; preds = %else321
  %profile350 = load ptr, ptr %profile, align 8, !dbg !163
  %v.i64351 = ptrtoint ptr %profile350 to i64, !dbg !163
  %ret.ptr352 = inttoptr i64 %v.i64351 to ptr, !dbg !163
  ret ptr %ret.ptr352, !dbg !163
}

define ptr @emit_alloc_globals(ptr %0) !dbg !164 {
entry:
  %profile = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %profile, align 8, !dbg !163
  %profile1 = load ptr, ptr %profile, align 8, !dbg !174
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !174
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !174
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !174
  %alloc_config = load i64, ptr %field, align 8, !dbg !174
  %s.ptr2 = inttoptr i64 %alloc_config to ptr, !dbg !174
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !174
  %backend = load i64, ptr %field3, align 8, !dbg !174
  %a.ptr = inttoptr i64 %backend to ptr, !dbg !174
  %call = call i64 @alloc_backend_id(ptr %a.ptr), !dbg !174
  %backend_id = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %backend_id, align 8, !dbg !174
    #dbg_declare(ptr %backend_id, !166, !DIExpression(), !175)
  %profile4 = load ptr, ptr %profile, align 8, !dbg !176
  %v.i645 = ptrtoint ptr %profile4 to i64, !dbg !176
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !176
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !176
  %arena_config = load i64, ptr %field7, align 8, !dbg !176
  %s.ptr8 = inttoptr i64 %arena_config to ptr, !dbg !176
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !176
  %growth = load i64, ptr %field9, align 8, !dbg !176
  %a.ptr10 = inttoptr i64 %growth to ptr, !dbg !176
  %call11 = call i64 @chunk_growth_id(ptr %a.ptr10), !dbg !176
  %growth_id = alloca i64, align 8, !dbg !176
  store i64 %call11, ptr %growth_id, align 8, !dbg !176
    #dbg_declare(ptr %growth_id, !167, !DIExpression(), !177)
  %tc_val = alloca i64, align 8, !dbg !178
  store i64 0, ptr %tc_val, align 8, !dbg !178
    #dbg_declare(ptr %tc_val, !168, !DIExpression(), !179)
  %profile12 = load ptr, ptr %profile, align 8, !dbg !178
  %v.i6413 = ptrtoint ptr %profile12 to i64, !dbg !178
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !178
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !178
  %alloc_config16 = load i64, ptr %field15, align 8, !dbg !178
  %s.ptr17 = inttoptr i64 %alloc_config16 to ptr, !dbg !178
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !178
  %thread_cache = load i64, ptr %field18, align 8, !dbg !178
  %cond = trunc i64 %thread_cache to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  store i64 1, ptr %tc_val, align 8, !dbg !180
  br label %merge, !dbg !180

else:                                             ; preds = %entry
  br label %merge, !dbg !180

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !180
  %hard_val = alloca i64, align 8, !dbg !181
  store i64 0, ptr %hard_val, align 8, !dbg !181
    #dbg_declare(ptr %hard_val, !169, !DIExpression(), !182)
  %profile19 = load ptr, ptr %profile, align 8, !dbg !181
  %v.i6420 = ptrtoint ptr %profile19 to i64, !dbg !181
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !181
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !181
  %alloc_config23 = load i64, ptr %field22, align 8, !dbg !181
  %s.ptr24 = inttoptr i64 %alloc_config23 to ptr, !dbg !181
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !181
  %hardened = load i64, ptr %field25, align 8, !dbg !181
  %cond26 = trunc i64 %hardened to i1, !dbg !181
  br i1 %cond26, label %then27, label %else28, !dbg !181

then27:                                           ; preds = %merge
  store i64 1, ptr %hard_val, align 8, !dbg !183
  br label %merge29, !dbg !183

else28:                                           ; preds = %merge
  br label %merge29, !dbg !183

merge29:                                          ; preds = %else28, %then27
  %ifval30 = phi i64 [ 1, %then27 ], [ 0, %else28 ], !dbg !183
  %gp_val = alloca i64, align 8, !dbg !184
  store i64 0, ptr %gp_val, align 8, !dbg !184
    #dbg_declare(ptr %gp_val, !170, !DIExpression(), !185)
  %profile31 = load ptr, ptr %profile, align 8, !dbg !184
  %v.i6432 = ptrtoint ptr %profile31 to i64, !dbg !184
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !184
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !184
  %alloc_config35 = load i64, ptr %field34, align 8, !dbg !184
  %s.ptr36 = inttoptr i64 %alloc_config35 to ptr, !dbg !184
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 6, !dbg !184
  %guard_pages = load i64, ptr %field37, align 8, !dbg !184
  %cond38 = trunc i64 %guard_pages to i1, !dbg !184
  br i1 %cond38, label %then39, label %else40, !dbg !184

then39:                                           ; preds = %merge29
  store i64 1, ptr %gp_val, align 8, !dbg !186
  br label %merge41, !dbg !186

else40:                                           ; preds = %merge29
  br label %merge41, !dbg !186

merge41:                                          ; preds = %else40, %then39
  %ifval42 = phi i64 [ 1, %then39 ], [ 0, %else40 ], !dbg !186
  %lb = alloca i64, align 8, !dbg !187
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !187
    #dbg_declare(ptr %lb, !171, !DIExpression(), !188)
  %rb = alloca i64, align 8, !dbg !189
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !189
    #dbg_declare(ptr %rb, !172, !DIExpression(), !190)
  %out = alloca ptr, align 8, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !191
    #dbg_declare(ptr %out, !173, !DIExpression(), !192)
  %out43 = load ptr, ptr %out, align 8, !dbg !193
  %concat = call ptr @__vela_string_concat(ptr %out43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !193
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !193
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !193
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !193
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !193
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !193
  store i64 %concat.i6447, ptr %out, align 8, !dbg !193
  %out48 = load ptr, ptr %out, align 8, !dbg !194
  %concat49 = call ptr @__vela_string_concat(ptr %out48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !194
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !194
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !194
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !194
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !194
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !194
  store i64 %concat.i6454, ptr %out, align 8, !dbg !194
  %out55 = load ptr, ptr %out, align 8, !dbg !195
  %concat56 = call ptr @__vela_string_concat(ptr %out55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !195
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !195
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !195
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !195
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !195
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !195
  store i64 %concat.i6461, ptr %out, align 8, !dbg !195
  %out62 = load ptr, ptr %out, align 8, !dbg !196
  %concat63 = call ptr @__vela_string_concat(ptr %out62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !196
  %tc_val65 = load i64, ptr %tc_val, align 8, !dbg !196
  %istr66 = call ptr @__vela_i64_to_string(i64 %tc_val65), !dbg !196
  %istr.i6467 = ptrtoint ptr %istr66 to i64, !dbg !196
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 %istr.i6467), !dbg !196
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !196
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !196
  store i64 %concat.i6471, ptr %out, align 8, !dbg !196
  %out72 = load ptr, ptr %out, align 8, !dbg !197
  %concat73 = call ptr @__vela_string_concat(ptr %out72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !197
  %hard_val75 = load i64, ptr %hard_val, align 8, !dbg !197
  %istr76 = call ptr @__vela_i64_to_string(i64 %hard_val75), !dbg !197
  %istr.i6477 = ptrtoint ptr %istr76 to i64, !dbg !197
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 %istr.i6477), !dbg !197
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !197
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !197
  store i64 %concat.i6481, ptr %out, align 8, !dbg !197
  %out82 = load ptr, ptr %out, align 8, !dbg !198
  %concat83 = call ptr @__vela_string_concat(ptr %out82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !198
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !198
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !198
  store i64 %concat.i6488, ptr %out, align 8, !dbg !198
  %out89 = load ptr, ptr %out, align 8, !dbg !199
  %concat90 = call ptr @__vela_string_concat(ptr %out89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !199
  %gp_val92 = load i64, ptr %gp_val, align 8, !dbg !199
  %istr93 = call ptr @__vela_i64_to_string(i64 %gp_val92), !dbg !199
  %istr.i6494 = ptrtoint ptr %istr93 to i64, !dbg !199
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6491, i64 %istr.i6494), !dbg !199
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !199
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !199
  store i64 %concat.i6498, ptr %out, align 8, !dbg !199
  %out99 = load ptr, ptr %out, align 8, !dbg !200
  %concat100 = call ptr @__vela_string_concat(ptr %out99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !200
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !200
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !200
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !200
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !200
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !200
  store i64 %concat.i64105, ptr %out, align 8, !dbg !200
  %out106 = load ptr, ptr %out, align 8, !dbg !201
  %concat107 = call ptr @__vela_string_concat(ptr %out106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !201
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !201
  %concat111 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !201
  store i64 %concat.i64112, ptr %out, align 8, !dbg !201
  %out113 = load ptr, ptr %out, align 8, !dbg !202
  %concat114 = call ptr @__vela_string_concat(ptr %out113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !202
  %concat.i64115 = ptrtoint ptr %concat114 to i64, !dbg !202
  %istr116 = call ptr @__vela_i64_to_string(i64 %call11), !dbg !202
  %istr.i64117 = ptrtoint ptr %istr116 to i64, !dbg !202
  %concat118 = call ptr @__vela_string_concat(i64 %concat.i64115, i64 %istr.i64117), !dbg !202
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !202
  %concat120 = call ptr @__vela_string_concat(i64 %concat.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !202
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !202
  store i64 %concat.i64121, ptr %out, align 8, !dbg !202
  %out122 = load ptr, ptr %out, align 8, !dbg !203
  %concat123 = call ptr @__vela_string_concat(ptr %out122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !203
  %concat.i64124 = ptrtoint ptr %concat123 to i64, !dbg !203
  %concat125 = call ptr @__vela_string_concat(i64 %concat.i64124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !203
  %concat.i64126 = ptrtoint ptr %concat125 to i64, !dbg !203
  %concat127 = call ptr @__vela_string_concat(i64 %concat.i64126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !203
  %concat.i64128 = ptrtoint ptr %concat127 to i64, !dbg !203
  store i64 %concat.i64128, ptr %out, align 8, !dbg !203
  %out129 = load ptr, ptr %out, align 8, !dbg !204
  %concat130 = call ptr @__vela_string_concat(ptr %out129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !204
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !204
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !204
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !204
  %concat134 = call ptr @__vela_string_concat(i64 %concat.i64133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !204
  %concat.i64135 = ptrtoint ptr %concat134 to i64, !dbg !204
  store i64 %concat.i64135, ptr %out, align 8, !dbg !204
  %out136 = load ptr, ptr %out, align 8, !dbg !205
  %concat137 = call ptr @__vela_string_concat(ptr %out136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64138 = ptrtoint ptr %concat137 to i64, !dbg !205
  %concat139 = call ptr @__vela_string_concat(i64 %concat.i64138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !205
  %concat141 = call ptr @__vela_string_concat(i64 %concat.i64140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64142 = ptrtoint ptr %concat141 to i64, !dbg !205
  store i64 %concat.i64142, ptr %out, align 8, !dbg !205
  %out143 = load ptr, ptr %out, align 8, !dbg !206
  %concat144 = call ptr @__vela_string_concat(ptr %out143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !206
  %concat.i64145 = ptrtoint ptr %concat144 to i64, !dbg !206
  %concat146 = call ptr @__vela_string_concat(i64 %concat.i64145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !206
  %concat.i64147 = ptrtoint ptr %concat146 to i64, !dbg !206
  %concat148 = call ptr @__vela_string_concat(i64 %concat.i64147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !206
  %concat.i64149 = ptrtoint ptr %concat148 to i64, !dbg !206
  store i64 %concat.i64149, ptr %out, align 8, !dbg !206
  %out150 = load ptr, ptr %out, align 8, !dbg !207
  %v.i64151 = ptrtoint ptr %out150 to i64, !dbg !207
  %ret.ptr = inttoptr i64 %v.i64151 to ptr, !dbg !207
  ret ptr %ret.ptr, !dbg !207
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/alloc/alloc.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_alloc_config", linkageName: "new_alloc_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 52, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "new_arena_config", linkageName: "new_arena_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 63, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "new_platform_config", linkageName: "new_platform_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 71, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "new_alloc_profile", linkageName: "new_alloc_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 79, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "alloc_backend_id", linkageName: "alloc_backend_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 92, column: 39, scope: !12)
!14 = !DILocation(line: 88, column: 37, scope: !12)
!15 = !DILocation(line: 89, column: 41, scope: !12)
!16 = !DILocation(line: 90, column: 41, scope: !12)
!17 = !DILocation(line: 91, column: 38, scope: !12)
!18 = distinct !DISubprogram(name: "alloc_backend_name", linkageName: "alloc_backend_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 101, column: 39, scope: !18)
!20 = !DILocation(line: 97, column: 37, scope: !18)
!21 = !DILocation(line: 98, column: 41, scope: !18)
!22 = !DILocation(line: 99, column: 41, scope: !18)
!23 = !DILocation(line: 100, column: 38, scope: !18)
!24 = distinct !DISubprogram(name: "chunk_growth_id", linkageName: "chunk_growth_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 108, column: 37, scope: !24)
!26 = !DILocation(line: 106, column: 36, scope: !24)
!27 = !DILocation(line: 107, column: 37, scope: !24)
!28 = distinct !DISubprogram(name: "chunk_growth_name", linkageName: "chunk_growth_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 115, column: 37, scope: !28)
!30 = !DILocation(line: 113, column: 36, scope: !28)
!31 = !DILocation(line: 114, column: 37, scope: !28)
!32 = distinct !DISubprogram(name: "alloc_layer_id", linkageName: "alloc_layer_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 123, column: 36, scope: !32)
!34 = !DILocation(line: 120, column: 35, scope: !32)
!35 = !DILocation(line: 121, column: 34, scope: !32)
!36 = !DILocation(line: 122, column: 34, scope: !32)
!37 = distinct !DISubprogram(name: "alloc_layer_name", linkageName: "alloc_layer_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 131, column: 36, scope: !37)
!39 = !DILocation(line: 128, column: 35, scope: !37)
!40 = !DILocation(line: 129, column: 34, scope: !37)
!41 = !DILocation(line: 130, column: 34, scope: !37)
!42 = distinct !DISubprogram(name: "alloc_supports_thread_cache", linkageName: "alloc_supports_thread_cache", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 141, column: 39, scope: !42)
!44 = !DILocation(line: 137, column: 37, scope: !42)
!45 = !DILocation(line: 138, column: 41, scope: !42)
!46 = !DILocation(line: 139, column: 41, scope: !42)
!47 = !DILocation(line: 140, column: 38, scope: !42)
!48 = distinct !DISubprogram(name: "alloc_supports_guard_pages", linkageName: "alloc_supports_guard_pages", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 150, column: 39, scope: !48)
!50 = !DILocation(line: 146, column: 37, scope: !48)
!51 = !DILocation(line: 147, column: 41, scope: !48)
!52 = !DILocation(line: 148, column: 41, scope: !48)
!53 = !DILocation(line: 149, column: 38, scope: !48)
!54 = distinct !DISubprogram(name: "alloc_supports_growth", linkageName: "alloc_supports_growth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 154, column: 42, scope: !54)
!56 = !DILocation(line: 155, column: 42, scope: !54)
!57 = !DILocation(line: 156, column: 5, scope: !54)
!58 = distinct !DISubprogram(name: "is_power_of_two_i64", linkageName: "is_power_of_two_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 159, column: 17, scope: !58)
!60 = !DILocation(line: 160, column: 5, scope: !58)
!61 = distinct !DISubprogram(name: "recommended_chunk_size", linkageName: "recommended_chunk_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 163, column: 31, scope: !61)
!63 = !DILocation(line: 164, column: 38, scope: !61)
!64 = !DILocation(line: 165, column: 38, scope: !61)
!65 = !DILocation(line: 166, column: 38, scope: !61)
!66 = !DILocation(line: 167, column: 37, scope: !61)
!67 = !DILocation(line: 168, column: 40, scope: !61)
!68 = !DILocation(line: 169, column: 5, scope: !61)
!69 = distinct !DISubprogram(name: "validate_alloc_config", linkageName: "validate_alloc_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 174, column: 9, scope: !69)
!71 = !DILocation(line: 177, column: 9, scope: !69)
!72 = !DILocation(line: 180, column: 9, scope: !69)
!73 = !DILocation(line: 183, column: 9, scope: !69)
!74 = !DILocation(line: 186, column: 9, scope: !69)
!75 = !DILocation(line: 190, column: 13, scope: !69)
!76 = !DILocation(line: 195, column: 13, scope: !69)
!77 = !DILocation(line: 200, column: 13, scope: !69)
!78 = !DILocation(line: 203, column: 5, scope: !69)
!79 = distinct !DISubprogram(name: "validate_arena_config", linkageName: "validate_arena_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 206, column: 33, scope: !79)
!81 = !DILocation(line: 207, column: 30, scope: !79)
!82 = !DILocation(line: 208, column: 31, scope: !79)
!83 = !DILocation(line: 209, column: 31, scope: !79)
!84 = !DILocation(line: 210, column: 5, scope: !79)
!85 = distinct !DISubprogram(name: "validate_platform_config", linkageName: "validate_platform_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 213, column: 36, scope: !85)
!87 = !DILocation(line: 214, column: 36, scope: !85)
!88 = !DILocation(line: 215, column: 29, scope: !85)
!89 = !DILocation(line: 217, column: 9, scope: !85)
!90 = !DILocation(line: 221, column: 13, scope: !85)
!91 = !DILocation(line: 229, column: 9, scope: !85)
!92 = !DILocation(line: 231, column: 5, scope: !85)
!93 = !DILocation(line: 227, column: 13, scope: !85)
!94 = distinct !DISubprogram(name: "validate_alloc_profile", linkageName: "validate_alloc_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !98, !99}
!96 = !DILocalVariable(name: "ac_err", scope: !94, file: !1, line: 234, type: !97)
!97 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!98 = !DILocalVariable(name: "ar_err", scope: !94, file: !1, line: 236, type: !97)
!99 = !DILocalVariable(name: "pc_err", scope: !94, file: !1, line: 238, type: !97)
!100 = !DILocation(line: 234, column: 5, scope: !94)
!101 = !DILocation(line: 234, scope: !94)
!102 = !DILocation(line: 235, column: 27, scope: !94)
!103 = !DILocation(line: 236, column: 5, scope: !94)
!104 = !DILocation(line: 236, scope: !94)
!105 = !DILocation(line: 237, column: 27, scope: !94)
!106 = !DILocation(line: 238, column: 5, scope: !94)
!107 = !DILocation(line: 238, scope: !94)
!108 = !DILocation(line: 239, column: 27, scope: !94)
!109 = !DILocation(line: 242, column: 9, scope: !94)
!110 = !DILocation(line: 245, column: 9, scope: !94)
!111 = !DILocation(line: 250, column: 13, scope: !94)
!112 = !DILocation(line: 253, column: 5, scope: !94)
!113 = distinct !DISubprogram(name: "profile_for_target", linkageName: "profile_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115}
!115 = !DILocalVariable(name: "profile", scope: !113, file: !1, line: 257, type: !97)
!116 = !DILocation(line: 257, column: 5, scope: !113)
!117 = !DILocation(line: 257, scope: !113)
!118 = !DILocation(line: 259, column: 45, scope: !113)
!119 = !DILocation(line: 260, column: 45, scope: !113)
!120 = !DILocation(line: 261, column: 43, scope: !113)
!121 = !DILocation(line: 262, column: 42, scope: !113)
!122 = !DILocation(line: 263, column: 44, scope: !113)
!123 = !DILocation(line: 264, column: 36, scope: !113)
!124 = !DILocation(line: 265, column: 37, scope: !113)
!125 = !DILocation(line: 266, column: 9, scope: !113)
!126 = !DILocation(line: 269, column: 45, scope: !113)
!127 = !DILocation(line: 270, column: 45, scope: !113)
!128 = !DILocation(line: 271, column: 43, scope: !113)
!129 = !DILocation(line: 272, column: 42, scope: !113)
!130 = !DILocation(line: 273, column: 44, scope: !113)
!131 = !DILocation(line: 274, column: 36, scope: !113)
!132 = !DILocation(line: 275, column: 37, scope: !113)
!133 = !DILocation(line: 276, column: 9, scope: !113)
!134 = !DILocation(line: 279, column: 45, scope: !113)
!135 = !DILocation(line: 280, column: 45, scope: !113)
!136 = !DILocation(line: 281, column: 43, scope: !113)
!137 = !DILocation(line: 282, column: 42, scope: !113)
!138 = !DILocation(line: 283, column: 44, scope: !113)
!139 = !DILocation(line: 284, column: 36, scope: !113)
!140 = !DILocation(line: 285, column: 36, scope: !113)
!141 = !DILocation(line: 286, column: 37, scope: !113)
!142 = !DILocation(line: 287, column: 41, scope: !113)
!143 = !DILocation(line: 288, column: 9, scope: !113)
!144 = !DILocation(line: 291, column: 45, scope: !113)
!145 = !DILocation(line: 292, column: 45, scope: !113)
!146 = !DILocation(line: 293, column: 43, scope: !113)
!147 = !DILocation(line: 294, column: 42, scope: !113)
!148 = !DILocation(line: 295, column: 44, scope: !113)
!149 = !DILocation(line: 296, column: 36, scope: !113)
!150 = !DILocation(line: 297, column: 36, scope: !113)
!151 = !DILocation(line: 298, column: 36, scope: !113)
!152 = !DILocation(line: 299, column: 37, scope: !113)
!153 = !DILocation(line: 300, column: 44, scope: !113)
!154 = !DILocation(line: 301, column: 41, scope: !113)
!155 = !DILocation(line: 302, column: 9, scope: !113)
!156 = !DILocation(line: 305, column: 45, scope: !113)
!157 = !DILocation(line: 306, column: 45, scope: !113)
!158 = !DILocation(line: 307, column: 9, scope: !113)
!159 = !DILocation(line: 310, column: 45, scope: !113)
!160 = !DILocation(line: 311, column: 45, scope: !113)
!161 = !DILocation(line: 312, column: 36, scope: !113)
!162 = !DILocation(line: 313, column: 9, scope: !113)
!163 = !DILocation(line: 315, column: 5, scope: !113)
!164 = distinct !DISubprogram(name: "emit_alloc_globals", linkageName: "emit_alloc_globals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168, !169, !170, !171, !172, !173}
!166 = !DILocalVariable(name: "backend_id", scope: !164, file: !1, line: 319, type: !97)
!167 = !DILocalVariable(name: "growth_id", scope: !164, file: !1, line: 320, type: !97)
!168 = !DILocalVariable(name: "tc_val", scope: !164, file: !1, line: 321, type: !97)
!169 = !DILocalVariable(name: "hard_val", scope: !164, file: !1, line: 323, type: !97)
!170 = !DILocalVariable(name: "gp_val", scope: !164, file: !1, line: 325, type: !97)
!171 = !DILocalVariable(name: "lb", scope: !164, file: !1, line: 327, type: !97)
!172 = !DILocalVariable(name: "rb", scope: !164, file: !1, line: 328, type: !97)
!173 = !DILocalVariable(name: "out", scope: !164, file: !1, line: 329, type: !97)
!174 = !DILocation(line: 319, column: 5, scope: !164)
!175 = !DILocation(line: 319, scope: !164)
!176 = !DILocation(line: 320, column: 5, scope: !164)
!177 = !DILocation(line: 320, scope: !164)
!178 = !DILocation(line: 321, column: 5, scope: !164)
!179 = !DILocation(line: 321, scope: !164)
!180 = !DILocation(line: 322, column: 51, scope: !164)
!181 = !DILocation(line: 323, column: 5, scope: !164)
!182 = !DILocation(line: 323, scope: !164)
!183 = !DILocation(line: 324, column: 49, scope: !164)
!184 = !DILocation(line: 325, column: 5, scope: !164)
!185 = !DILocation(line: 325, scope: !164)
!186 = !DILocation(line: 326, column: 50, scope: !164)
!187 = !DILocation(line: 327, column: 5, scope: !164)
!188 = !DILocation(line: 327, scope: !164)
!189 = !DILocation(line: 328, column: 5, scope: !164)
!190 = !DILocation(line: 328, scope: !164)
!191 = !DILocation(line: 329, column: 5, scope: !164)
!192 = !DILocation(line: 329, scope: !164)
!193 = !DILocation(line: 330, column: 9, scope: !164)
!194 = !DILocation(line: 331, column: 9, scope: !164)
!195 = !DILocation(line: 332, column: 9, scope: !164)
!196 = !DILocation(line: 333, column: 9, scope: !164)
!197 = !DILocation(line: 334, column: 9, scope: !164)
!198 = !DILocation(line: 335, column: 9, scope: !164)
!199 = !DILocation(line: 336, column: 9, scope: !164)
!200 = !DILocation(line: 337, column: 9, scope: !164)
!201 = !DILocation(line: 338, column: 9, scope: !164)
!202 = !DILocation(line: 339, column: 9, scope: !164)
!203 = !DILocation(line: 340, column: 9, scope: !164)
!204 = !DILocation(line: 341, column: 9, scope: !164)
!205 = !DILocation(line: 342, column: 9, scope: !164)
!206 = !DILocation(line: 343, column: 9, scope: !164)
!207 = !DILocation(line: 344, column: 5, scope: !164)
