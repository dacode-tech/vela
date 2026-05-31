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
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.28 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"alloc_config: thread_cache not supported for backend '\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"arena_config: initial_chunk must be > 0\00" }>
@.vstr.32 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"arena_config: max_chunks must be > 0\00" }>
@.vstr.33 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"arena_config: invalid reset_policy\00" }>
@.vstr.34 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"arena_config: invalid reset_policy\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"platform_config: invalid layer_zero_source\00" }>
@.vstr.37 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"platform_config: invalid layer_zero_source\00" }>
@.vstr.38 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"platform_config: page_size must be > 0\00" }>
@.vstr.39 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"platform_config: page_size must be a power of two\00" }>
@.vstr.40 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"platform_config: static_pool requires pool_size > 0\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"platform_config: wasm_grow requires page_size = 65536\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"alloc_profile: arena initial_chunk below alloc chunk_size_min\00" }>
@.vstr.45 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"alloc_profile: arena initial_chunk above alloc chunk_size_max\00" }>
@.vstr.46 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c"alloc_profile: guard pages require mmap-based memory (layer_zero_source = 0)\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.49 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.50 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.52 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.53 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.56 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"; DEC-049 allocator configuration globals\0A\00" }>
@.vstr.57 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"@__vela_alloc_backend = internal constant i64 \00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.59 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@__vela_alloc_chunk_min = internal constant i64 \00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@__vela_alloc_chunk_max = internal constant i64 \00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.63 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_alloc_thread_cache = internal constant i64 \00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.65 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"@__vela_alloc_hardened = internal constant i64 \00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.67 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"@__vela_alloc_quarantine = internal constant i64 \00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.69 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"@__vela_alloc_guard_pages = internal constant i64 \00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.71 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"@__vela_arena_initial_chunk = internal constant i64 \00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.73 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"@__vela_arena_max_chunks = internal constant i64 \00" }>
@.vstr.74 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.75 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"@__vela_arena_growth = internal constant i64 \00" }>
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.77 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@__vela_platform_source = internal constant i64 \00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.79 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_platform_pool_base = internal constant i64 \00" }>
@.vstr.80 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.81 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_platform_pool_size = internal constant i64 \00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.83 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"@__vela_platform_page_size = internal constant i64 \00" }>
@.vstr.84 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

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

define i64 @AllocConfig.__field_get_backend(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %backend = load i64, ptr %f.ptr, align 8
  ret i64 %backend
}

define i64 @AllocConfig.__field_set_backend(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_chunk_size_min(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %chunk_size_min = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_size_min
}

define i64 @AllocConfig.__field_set_chunk_size_min(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_chunk_size_max(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %chunk_size_max = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_size_max
}

define i64 @AllocConfig.__field_set_chunk_size_max(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_thread_cache(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %thread_cache = load i64, ptr %f.ptr, align 8
  ret i64 %thread_cache
}

define i64 @AllocConfig.__field_set_thread_cache(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_hardened(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %hardened = load i64, ptr %f.ptr, align 8
  ret i64 %hardened
}

define i64 @AllocConfig.__field_set_hardened(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_quarantine_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %quarantine_size = load i64, ptr %f.ptr, align 8
  ret i64 %quarantine_size
}

define i64 @AllocConfig.__field_set_quarantine_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocConfig.__field_get_guard_pages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %guard_pages = load i64, ptr %f.ptr, align 8
  ret i64 %guard_pages
}

define i64 @AllocConfig.__field_set_guard_pages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_initial_chunk(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %initial_chunk = load i64, ptr %f.ptr, align 8
  ret i64 %initial_chunk
}

define i64 @ArenaConfig.__field_set_initial_chunk(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_max_chunks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_chunks = load i64, ptr %f.ptr, align 8
  ret i64 %max_chunks
}

define i64 @ArenaConfig.__field_set_max_chunks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_growth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %growth = load i64, ptr %f.ptr, align 8
  ret i64 %growth
}

define i64 @ArenaConfig.__field_set_growth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaConfig.__field_get_reset_policy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %reset_policy = load i64, ptr %f.ptr, align 8
  ret i64 %reset_policy
}

define i64 @ArenaConfig.__field_set_reset_policy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_layer_zero_source(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %layer_zero_source = load i64, ptr %f.ptr, align 8
  ret i64 %layer_zero_source
}

define i64 @PlatformMemoryConfig.__field_set_layer_zero_source(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_pool_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pool_base = load i64, ptr %f.ptr, align 8
  ret i64 %pool_base
}

define i64 @PlatformMemoryConfig.__field_set_pool_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_pool_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pool_size = load i64, ptr %f.ptr, align 8
  ret i64 %pool_size
}

define i64 @PlatformMemoryConfig.__field_set_pool_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlatformMemoryConfig.__field_get_page_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %page_size = load i64, ptr %f.ptr, align 8
  ret i64 %page_size
}

define i64 @PlatformMemoryConfig.__field_set_page_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocProfile.__field_get_alloc_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %alloc_config = load i64, ptr %f.ptr, align 8
  ret i64 %alloc_config
}

define i64 @AllocProfile.__field_set_alloc_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocProfile.__field_get_arena_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %arena_config = load i64, ptr %f.ptr, align 8
  ret i64 %arena_config
}

define i64 @AllocProfile.__field_set_arena_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AllocProfile.__field_get_platform(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @AllocProfile.__field_set_platform(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_alloc_config() !dbg !2 {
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
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @new_arena_config() !dbg !6 {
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
  ret i64 %struct.i64, !dbg !7
}

define i64 @new_platform_config() !dbg !8 {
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
  ret i64 %struct.i64, !dbg !9
}

define i64 @new_alloc_profile() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call = call i64 @new_alloc_config(), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %call, ptr %field, align 8, !dbg !11
  %call1 = call i64 @new_arena_config(), !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %call1, ptr %field2, align 8, !dbg !11
  %call3 = call i64 @new_platform_config(), !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %call3, ptr %field4, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @alloc_backend_id(i64 %0) !dbg !12 {
entry:
  %b = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %b, align 8, !dbg !11
  %b1 = load i64, ptr %b, align 8, !dbg !11, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %b1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 %match.val, !dbg !17

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !20

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !20
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !20

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !21

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !21
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !21

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !17
}

define i64 @alloc_backend_name(i64 %0) !dbg !22 {
entry:
  %b = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %b, align 8, !dbg !17
  %b1 = load i64, ptr %b, align 8, !dbg !17, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %b1, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 %match.val, !dbg !23

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !24

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !24
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !24

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !25

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !25
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !25

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !26

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !26
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !26

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !27

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !27
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !27

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !23
}

define i64 @chunk_growth_id(i64 %0) !dbg !28 {
entry:
  %g = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %g, align 8, !dbg !23
  %g1 = load i64, ptr %g, align 8, !dbg !23, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !23
  store i64 0, ptr %match.res, align 8, !dbg !23
  %tag = and i64 %g1, 255, !dbg !23
  %match.cmp = icmp eq i64 %tag, 0, !dbg !23
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !23

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  ret i64 %match.val, !dbg !29

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !30

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !30
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !30

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !31

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !31
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !31

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !29
}

define i64 @chunk_growth_name(i64 %0) !dbg !32 {
entry:
  %g = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %g, align 8, !dbg !29
  %g1 = load i64, ptr %g, align 8, !dbg !29, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %tag = and i64 %g1, 255, !dbg !29
  %match.cmp = icmp eq i64 %tag, 0, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  ret i64 %match.val, !dbg !33

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !34

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !34

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !35

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !35
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !35

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !33
}

define i64 @alloc_layer_id(i64 %0) !dbg !36 {
entry:
  %l = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %l, align 8, !dbg !33
  %l1 = load i64, ptr %l, align 8, !dbg !33, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %l1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  ret i64 %match.val, !dbg !37

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !38

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !39

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !39
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !39

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !40

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !40
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !40

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !37
}

define i64 @alloc_layer_name(i64 %0) !dbg !41 {
entry:
  %l = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %l, align 8, !dbg !37
  %l1 = load i64, ptr %l, align 8, !dbg !37, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %l1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 0, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !42
  ret i64 %match.val, !dbg !42

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !43

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !43
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !43

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !44

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !44
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !44

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !45

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !45
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !45

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !42
}

define i64 @alloc_supports_thread_cache(i64 %0) !dbg !46 {
entry:
  %b = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %b, align 8, !dbg !42
  %b1 = load i64, ptr %b, align 8, !dbg !42, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  %tag = and i64 %b1, 255, !dbg !42
  %match.cmp = icmp eq i64 %tag, 0, !dbg !42
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !42

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !47
  ret i64 %match.val, !dbg !47

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !48

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !48
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !48

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !49

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !49
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !49

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !50

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !50
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !50

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !51

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !51
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !51

match.arm11:                                      ; preds = %match.next10
  ret i64 0, !dbg !47
}

define i64 @alloc_supports_guard_pages(i64 %0) !dbg !52 {
entry:
  %b = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %b, align 8, !dbg !47
  %b1 = load i64, ptr %b, align 8, !dbg !47, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %b1, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 0, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  ret i64 %match.val, !dbg !53

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !54

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !54
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !54

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !55

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !55
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !55

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !56

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !56
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !56

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !57

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !57
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !57

match.arm11:                                      ; preds = %match.next10
  ret i64 0, !dbg !53
}

define i64 @alloc_supports_growth(i64 %0) !dbg !58 {
entry:
  %platform = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %platform, align 8, !dbg !53
  %platform1 = load i64, ptr %platform, align 8, !dbg !53, !tbaa !13
  %s.ptr = inttoptr i64 %platform1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %layer_zero_source = load i64, ptr %field, align 8, !dbg !53
  %eq = icmp eq i64 %layer_zero_source, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i64 1, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %platform2 = load i64, ptr %platform, align 8, !dbg !59, !tbaa !13
  %s.ptr3 = inttoptr i64 %platform2 to ptr, !dbg !59
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !59
  %layer_zero_source5 = load i64, ptr %field4, align 8, !dbg !59
  %eq6 = icmp eq i64 %layer_zero_source5, 2, !dbg !59
  %eq.i647 = zext i1 %eq6 to i64, !dbg !59
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !59
  br i1 %cond8, label %then9, label %else10, !dbg !59

then9:                                            ; preds = %merge
  ret i64 1, !dbg !60

else10:                                           ; preds = %merge
  br label %merge11, !dbg !60

merge11:                                          ; preds = %else10
  ret i64 0, !dbg !61
}

define internal i64 @is_power_of_two_i64(i64 %0) !dbg !62 {
entry:
  %n = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %n, align 8, !dbg !61
  %n1 = load i64, ptr %n, align 8, !dbg !61, !tbaa !13
  %le = icmp sle i64 %n1, 0, !dbg !61
  %le.i64 = zext i1 %le to i64, !dbg !61
  %cond = trunc i64 %le.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 0, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !64, !tbaa !13
  %n3 = load i64, ptr %n, align 8, !dbg !64, !tbaa !13
  %sub = sub i64 %n3, 1, !dbg !64
  %and = and i64 %n2, %sub, !dbg !64
  %eq = icmp eq i64 %and, 0, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  ret i64 %eq.i64, !dbg !64
}

define i64 @recommended_chunk_size(i64 %0, i64 %1) !dbg !65 {
entry:
  %b = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %b, align 8, !dbg !64
  %target_arch = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %target_arch, align 8, !dbg !64
  %target_arch1 = load i64, ptr %target_arch, align 8, !dbg !64, !tbaa !13
  %streq = call i64 @str_eq(i64 %target_arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !64
  %cond = trunc i64 %streq to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret i64 4096, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %target_arch2 = load i64, ptr %target_arch, align 8, !dbg !66, !tbaa !13
  %streq3 = call i64 @str_eq(i64 %target_arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !66
  %cond4 = trunc i64 %streq3 to i1, !dbg !66
  br i1 %cond4, label %then5, label %else6, !dbg !66

then5:                                            ; preds = %merge
  ret i64 65536, !dbg !67

else6:                                            ; preds = %merge
  br label %merge7, !dbg !67

merge7:                                           ; preds = %else6
  %target_arch8 = load i64, ptr %target_arch, align 8, !dbg !67, !tbaa !13
  %streq9 = call i64 @str_eq(i64 %target_arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !67
  %cond10 = trunc i64 %streq9 to i1, !dbg !67
  br i1 %cond10, label %then11, label %else12, !dbg !67

then11:                                           ; preds = %merge7
  ret i64 65536, !dbg !68

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !68

merge13:                                          ; preds = %else12
  %target_arch14 = load i64, ptr %target_arch, align 8, !dbg !68, !tbaa !13
  %streq15 = call i64 @str_eq(i64 %target_arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !68
  %cond16 = trunc i64 %streq15 to i1, !dbg !68
  br i1 %cond16, label %then17, label %else18, !dbg !68

then17:                                           ; preds = %merge13
  ret i64 65536, !dbg !69

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !69

merge19:                                          ; preds = %else18
  %target_arch20 = load i64, ptr %target_arch, align 8, !dbg !69, !tbaa !13
  %streq21 = call i64 @str_eq(i64 %target_arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !69
  %cond22 = trunc i64 %streq21 to i1, !dbg !69
  br i1 %cond22, label %then23, label %else24, !dbg !69

then23:                                           ; preds = %merge19
  ret i64 65536, !dbg !70

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !70

merge25:                                          ; preds = %else24
  %target_arch26 = load i64, ptr %target_arch, align 8, !dbg !70, !tbaa !13
  %streq27 = call i64 @str_eq(i64 %target_arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !70
  %cond28 = trunc i64 %streq27 to i1, !dbg !70
  br i1 %cond28, label %then29, label %else30, !dbg !70

then29:                                           ; preds = %merge25
  ret i64 65536, !dbg !71

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !71

merge31:                                          ; preds = %else30
  ret i64 262144, !dbg !72
}

declare i64 @str_eq(i64, i64)

define i64 @validate_alloc_config(i64 %0) !dbg !73 {
entry:
  %cfg = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %cfg, align 8, !dbg !72
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !72, !tbaa !13
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !72
  %chunk_size_min = load i64, ptr %field, align 8, !dbg !72
  %le = icmp sle i64 %chunk_size_min, 0, !dbg !72
  %le.i64 = zext i1 %le to i64, !dbg !72
  %cond = trunc i64 %le.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !74, !tbaa !13
  %s.ptr3 = inttoptr i64 %cfg2 to ptr, !dbg !74
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !74
  %chunk_size_max = load i64, ptr %field4, align 8, !dbg !74
  %le5 = icmp sle i64 %chunk_size_max, 0, !dbg !74
  %le.i646 = zext i1 %le5 to i64, !dbg !74
  %cond7 = trunc i64 %le.i646 to i1, !dbg !74
  br i1 %cond7, label %then8, label %else9, !dbg !74

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !75

else9:                                            ; preds = %merge
  br label %merge10, !dbg !75

merge10:                                          ; preds = %else9
  %cfg11 = load i64, ptr %cfg, align 8, !dbg !75, !tbaa !13
  %s.ptr12 = inttoptr i64 %cfg11 to ptr, !dbg !75
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !75
  %chunk_size_min14 = load i64, ptr %field13, align 8, !dbg !75
  %cfg15 = load i64, ptr %cfg, align 8, !dbg !75, !tbaa !13
  %s.ptr16 = inttoptr i64 %cfg15 to ptr, !dbg !75
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !75
  %chunk_size_max18 = load i64, ptr %field17, align 8, !dbg !75
  %gt = icmp sgt i64 %chunk_size_min14, %chunk_size_max18, !dbg !75
  %gt.i64 = zext i1 %gt to i64, !dbg !75
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !75
  br i1 %cond19, label %then20, label %else21, !dbg !75

then20:                                           ; preds = %merge10
  %cfg23 = load i64, ptr %cfg, align 8, !dbg !76, !tbaa !13
  %s.ptr24 = inttoptr i64 %cfg23 to ptr, !dbg !76
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !76
  %chunk_size_min26 = load i64, ptr %field25, align 8, !dbg !76
  %istr = call i64 @__vela_i64_to_string(i64 %chunk_size_min26), !dbg !76
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr), !dbg !76
  %concat27 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !76
  %cfg28 = load i64, ptr %cfg, align 8, !dbg !76, !tbaa !13
  %s.ptr29 = inttoptr i64 %cfg28 to ptr, !dbg !76
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !76
  %chunk_size_max31 = load i64, ptr %field30, align 8, !dbg !76
  %istr32 = call i64 @__vela_i64_to_string(i64 %chunk_size_max31), !dbg !76
  %concat33 = call i64 @__vela_string_concat(i64 %concat27, i64 %istr32), !dbg !76
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !76
  ret i64 %concat34, !dbg !76

else21:                                           ; preds = %merge10
  br label %merge22, !dbg !76

merge22:                                          ; preds = %else21
  %cfg35 = load i64, ptr %cfg, align 8, !dbg !76, !tbaa !13
  %s.ptr36 = inttoptr i64 %cfg35 to ptr, !dbg !76
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !76
  %chunk_size_min38 = load i64, ptr %field37, align 8, !dbg !76
  %call = call i64 @is_power_of_two_i64(i64 %chunk_size_min38), !dbg !76
  %not.cmp = icmp eq i64 %call, 0, !dbg !76
  %not = zext i1 %not.cmp to i64, !dbg !76
  %cond39 = trunc i64 %not to i1, !dbg !76
  br i1 %cond39, label %then40, label %else41, !dbg !76

then40:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !77

else41:                                           ; preds = %merge22
  br label %merge42, !dbg !77

merge42:                                          ; preds = %else41
  %cfg43 = load i64, ptr %cfg, align 8, !dbg !77, !tbaa !13
  %s.ptr44 = inttoptr i64 %cfg43 to ptr, !dbg !77
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !77
  %chunk_size_max46 = load i64, ptr %field45, align 8, !dbg !77
  %call47 = call i64 @is_power_of_two_i64(i64 %chunk_size_max46), !dbg !77
  %not.cmp48 = icmp eq i64 %call47, 0, !dbg !77
  %not49 = zext i1 %not.cmp48 to i64, !dbg !77
  %cond50 = trunc i64 %not49 to i1, !dbg !77
  br i1 %cond50, label %then51, label %else52, !dbg !77

then51:                                           ; preds = %merge42
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !78

else52:                                           ; preds = %merge42
  br label %merge53, !dbg !78

merge53:                                          ; preds = %else52
  %cfg54 = load i64, ptr %cfg, align 8, !dbg !78, !tbaa !13
  %s.ptr55 = inttoptr i64 %cfg54 to ptr, !dbg !78
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 5, !dbg !78
  %quarantine_size = load i64, ptr %field56, align 8, !dbg !78
  %gt57 = icmp sgt i64 %quarantine_size, 0, !dbg !78
  %gt.i6458 = zext i1 %gt57 to i64, !dbg !78
  %cond59 = trunc i64 %gt.i6458 to i1, !dbg !78
  br i1 %cond59, label %then60, label %else61, !dbg !78

then60:                                           ; preds = %merge53
  %cfg63 = load i64, ptr %cfg, align 8, !dbg !78, !tbaa !13
  %s.ptr64 = inttoptr i64 %cfg63 to ptr, !dbg !78
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 4, !dbg !78
  %hardened = load i64, ptr %field65, align 8, !dbg !78
  %not.cmp66 = icmp eq i64 %hardened, 0, !dbg !78
  %not67 = zext i1 %not.cmp66 to i64, !dbg !78
  %cond68 = trunc i64 %not67 to i1, !dbg !78
  br i1 %cond68, label %then69, label %else70, !dbg !78

else61:                                           ; preds = %merge53
  br label %merge62, !dbg !79

merge62:                                          ; preds = %else61, %merge71
  %ifval = phi i64 [ 0, %merge71 ], [ 0, %else61 ], !dbg !79
  %cfg72 = load i64, ptr %cfg, align 8, !dbg !79, !tbaa !13
  %s.ptr73 = inttoptr i64 %cfg72 to ptr, !dbg !79
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 6, !dbg !79
  %guard_pages = load i64, ptr %field74, align 8, !dbg !79
  %cond75 = trunc i64 %guard_pages to i1, !dbg !79
  br i1 %cond75, label %then76, label %else77, !dbg !79

then69:                                           ; preds = %then60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !79

else70:                                           ; preds = %then60
  br label %merge71, !dbg !79

merge71:                                          ; preds = %else70
  br label %merge62, !dbg !79

then76:                                           ; preds = %merge62
  %cfg79 = load i64, ptr %cfg, align 8, !dbg !79, !tbaa !13
  %s.ptr80 = inttoptr i64 %cfg79 to ptr, !dbg !79
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !79
  %backend = load i64, ptr %field81, align 8, !dbg !79
  %call82 = call i64 @alloc_supports_guard_pages(i64 %backend), !dbg !79
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !79
  %not84 = zext i1 %not.cmp83 to i64, !dbg !79
  %cond85 = trunc i64 %not84 to i1, !dbg !79
  br i1 %cond85, label %then86, label %else87, !dbg !79

else77:                                           ; preds = %merge62
  br label %merge78, !dbg !80

merge78:                                          ; preds = %else77, %merge88
  %ifval96 = phi i64 [ 0, %merge88 ], [ 0, %else77 ], !dbg !80
  %cfg97 = load i64, ptr %cfg, align 8, !dbg !80, !tbaa !13
  %s.ptr98 = inttoptr i64 %cfg97 to ptr, !dbg !80
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 3, !dbg !80
  %thread_cache = load i64, ptr %field99, align 8, !dbg !80
  %cond100 = trunc i64 %thread_cache to i1, !dbg !80
  br i1 %cond100, label %then101, label %else102, !dbg !80

then86:                                           ; preds = %then76
  %cfg89 = load i64, ptr %cfg, align 8, !dbg !80, !tbaa !13
  %s.ptr90 = inttoptr i64 %cfg89 to ptr, !dbg !80
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !80
  %backend92 = load i64, ptr %field91, align 8, !dbg !80
  %call93 = call i64 @alloc_backend_name(i64 %backend92), !dbg !80
  %concat94 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call93), !dbg !80
  %concat95 = call i64 @__vela_string_concat(i64 %concat94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !80
  ret i64 %concat95, !dbg !80

else87:                                           ; preds = %then76
  br label %merge88, !dbg !80

merge88:                                          ; preds = %else87
  br label %merge78, !dbg !80

then101:                                          ; preds = %merge78
  %cfg104 = load i64, ptr %cfg, align 8, !dbg !80, !tbaa !13
  %s.ptr105 = inttoptr i64 %cfg104 to ptr, !dbg !80
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 0, !dbg !80
  %backend107 = load i64, ptr %field106, align 8, !dbg !80
  %call108 = call i64 @alloc_supports_thread_cache(i64 %backend107), !dbg !80
  %not.cmp109 = icmp eq i64 %call108, 0, !dbg !80
  %not110 = zext i1 %not.cmp109 to i64, !dbg !80
  %cond111 = trunc i64 %not110 to i1, !dbg !80
  br i1 %cond111, label %then112, label %else113, !dbg !80

else102:                                          ; preds = %merge78
  br label %merge103, !dbg !81

merge103:                                         ; preds = %else102, %merge114
  %ifval122 = phi i64 [ 0, %merge114 ], [ 0, %else102 ], !dbg !81
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !82

then112:                                          ; preds = %then101
  %cfg115 = load i64, ptr %cfg, align 8, !dbg !81, !tbaa !13
  %s.ptr116 = inttoptr i64 %cfg115 to ptr, !dbg !81
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 0, !dbg !81
  %backend118 = load i64, ptr %field117, align 8, !dbg !81
  %call119 = call i64 @alloc_backend_name(i64 %backend118), !dbg !81
  %concat120 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call119), !dbg !81
  %concat121 = call i64 @__vela_string_concat(i64 %concat120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !81
  ret i64 %concat121, !dbg !81

else113:                                          ; preds = %then101
  br label %merge114, !dbg !81

merge114:                                         ; preds = %else113
  br label %merge103, !dbg !81
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @validate_arena_config(i64 %0) !dbg !83 {
entry:
  %cfg = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %cfg, align 8, !dbg !82
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !82, !tbaa !13
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !82
  %initial_chunk = load i64, ptr %field, align 8, !dbg !82
  %le = icmp sle i64 %initial_chunk, 0, !dbg !82
  %le.i64 = zext i1 %le to i64, !dbg !82
  %cond = trunc i64 %le.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !84, !tbaa !13
  %s.ptr3 = inttoptr i64 %cfg2 to ptr, !dbg !84
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !84
  %max_chunks = load i64, ptr %field4, align 8, !dbg !84
  %le5 = icmp sle i64 %max_chunks, 0, !dbg !84
  %le.i646 = zext i1 %le5 to i64, !dbg !84
  %cond7 = trunc i64 %le.i646 to i1, !dbg !84
  br i1 %cond7, label %then8, label %else9, !dbg !84

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !85

else9:                                            ; preds = %merge
  br label %merge10, !dbg !85

merge10:                                          ; preds = %else9
  %cfg11 = load i64, ptr %cfg, align 8, !dbg !85, !tbaa !13
  %s.ptr12 = inttoptr i64 %cfg11 to ptr, !dbg !85
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !85
  %reset_policy = load i64, ptr %field13, align 8, !dbg !85
  %lt = icmp slt i64 %reset_policy, 0, !dbg !85
  %lt.i64 = zext i1 %lt to i64, !dbg !85
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !85
  br i1 %cond14, label %then15, label %else16, !dbg !85

then15:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !86

else16:                                           ; preds = %merge10
  br label %merge17, !dbg !86

merge17:                                          ; preds = %else16
  %cfg18 = load i64, ptr %cfg, align 8, !dbg !86, !tbaa !13
  %s.ptr19 = inttoptr i64 %cfg18 to ptr, !dbg !86
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !86
  %reset_policy21 = load i64, ptr %field20, align 8, !dbg !86
  %gt = icmp sgt i64 %reset_policy21, 2, !dbg !86
  %gt.i64 = zext i1 %gt to i64, !dbg !86
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !86
  br i1 %cond22, label %then23, label %else24, !dbg !86

then23:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !87

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !87

merge25:                                          ; preds = %else24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !88
}

define i64 @validate_platform_config(i64 %0) !dbg !89 {
entry:
  %cfg = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %cfg, align 8, !dbg !88
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !88, !tbaa !13
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !88
  %layer_zero_source = load i64, ptr %field, align 8, !dbg !88
  %lt = icmp slt i64 %layer_zero_source, 0, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !90, !tbaa !13
  %s.ptr3 = inttoptr i64 %cfg2 to ptr, !dbg !90
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !90
  %layer_zero_source5 = load i64, ptr %field4, align 8, !dbg !90
  %gt = icmp sgt i64 %layer_zero_source5, 2, !dbg !90
  %gt.i64 = zext i1 %gt to i64, !dbg !90
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !90
  br i1 %cond6, label %then7, label %else8, !dbg !90

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !91

else8:                                            ; preds = %merge
  br label %merge9, !dbg !91

merge9:                                           ; preds = %else8
  %cfg10 = load i64, ptr %cfg, align 8, !dbg !91, !tbaa !13
  %s.ptr11 = inttoptr i64 %cfg10 to ptr, !dbg !91
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !91
  %page_size = load i64, ptr %field12, align 8, !dbg !91
  %le = icmp sle i64 %page_size, 0, !dbg !91
  %le.i64 = zext i1 %le to i64, !dbg !91
  %cond13 = trunc i64 %le.i64 to i1, !dbg !91
  br i1 %cond13, label %then14, label %else15, !dbg !91

then14:                                           ; preds = %merge9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !92

else15:                                           ; preds = %merge9
  br label %merge16, !dbg !92

merge16:                                          ; preds = %else15
  %cfg17 = load i64, ptr %cfg, align 8, !dbg !92, !tbaa !13
  %s.ptr18 = inttoptr i64 %cfg17 to ptr, !dbg !92
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !92
  %page_size20 = load i64, ptr %field19, align 8, !dbg !92
  %call = call i64 @is_power_of_two_i64(i64 %page_size20), !dbg !92
  %not.cmp = icmp eq i64 %call, 0, !dbg !92
  %not = zext i1 %not.cmp to i64, !dbg !92
  %cond21 = trunc i64 %not to i1, !dbg !92
  br i1 %cond21, label %then22, label %else23, !dbg !92

then22:                                           ; preds = %merge16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !93

else23:                                           ; preds = %merge16
  br label %merge24, !dbg !93

merge24:                                          ; preds = %else23
  %cfg25 = load i64, ptr %cfg, align 8, !dbg !93, !tbaa !13
  %s.ptr26 = inttoptr i64 %cfg25 to ptr, !dbg !93
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !93
  %layer_zero_source28 = load i64, ptr %field27, align 8, !dbg !93
  %eq = icmp eq i64 %layer_zero_source28, 1, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond29 = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond29, label %then30, label %else31, !dbg !93

then30:                                           ; preds = %merge24
  %cfg33 = load i64, ptr %cfg, align 8, !dbg !93, !tbaa !13
  %s.ptr34 = inttoptr i64 %cfg33 to ptr, !dbg !93
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !93
  %pool_size = load i64, ptr %field35, align 8, !dbg !93
  %le36 = icmp sle i64 %pool_size, 0, !dbg !93
  %le.i6437 = zext i1 %le36 to i64, !dbg !93
  %cond38 = trunc i64 %le.i6437 to i1, !dbg !93
  br i1 %cond38, label %then39, label %else40, !dbg !93

else31:                                           ; preds = %merge24
  br label %merge32, !dbg !94

merge32:                                          ; preds = %else31, %merge41
  %ifval = phi i64 [ 0, %merge41 ], [ 0, %else31 ], !dbg !94
  %cfg42 = load i64, ptr %cfg, align 8, !dbg !94, !tbaa !13
  %s.ptr43 = inttoptr i64 %cfg42 to ptr, !dbg !94
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !94
  %layer_zero_source45 = load i64, ptr %field44, align 8, !dbg !94
  %eq46 = icmp eq i64 %layer_zero_source45, 2, !dbg !94
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !94
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !94
  br i1 %cond48, label %then49, label %else50, !dbg !94

then39:                                           ; preds = %then30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !94

else40:                                           ; preds = %then30
  br label %merge41, !dbg !94

merge41:                                          ; preds = %else40
  br label %merge32, !dbg !94

then49:                                           ; preds = %merge32
  %cfg52 = load i64, ptr %cfg, align 8, !dbg !94, !tbaa !13
  %s.ptr53 = inttoptr i64 %cfg52 to ptr, !dbg !94
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 3, !dbg !94
  %page_size55 = load i64, ptr %field54, align 8, !dbg !94
  %eq56 = icmp eq i64 %page_size55, 65536, !dbg !94
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !94
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !94
  br i1 %cond58, label %then59, label %else60, !dbg !94

else50:                                           ; preds = %merge32
  br label %merge51, !dbg !95

merge51:                                          ; preds = %else50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !96

then59:                                           ; preds = %then49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !97

else60:                                           ; preds = %then49
  br label %merge61, !dbg !97

merge61:                                          ; preds = %else60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !95
}

define i64 @validate_alloc_profile(i64 %0) !dbg !98 {
entry:
  %profile = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %profile, align 8, !dbg !96
  %profile1 = load i64, ptr %profile, align 8, !dbg !104, !tbaa !13
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !104
  %alloc_config = load i64, ptr %field, align 8, !dbg !104
  %call = call i64 @validate_alloc_config(i64 %alloc_config), !dbg !104
  %ac_err = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %ac_err, align 8, !dbg !104
    #dbg_declare(ptr %ac_err, !100, !DIExpression(), !105)
  %call2 = call i64 @len(i64 %call), !dbg !104
  %gt = icmp sgt i64 %call2, 0, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  ret i64 %call, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %profile3 = load i64, ptr %profile, align 8, !dbg !107, !tbaa !13
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !107
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !107
  %arena_config = load i64, ptr %field5, align 8, !dbg !107
  %call6 = call i64 @validate_arena_config(i64 %arena_config), !dbg !107
  %ar_err = alloca i64, align 8, !dbg !107
  store i64 %call6, ptr %ar_err, align 8, !dbg !107
    #dbg_declare(ptr %ar_err, !102, !DIExpression(), !108)
  %call7 = call i64 @len(i64 %call6), !dbg !107
  %gt8 = icmp sgt i64 %call7, 0, !dbg !107
  %gt.i649 = zext i1 %gt8 to i64, !dbg !107
  %cond10 = trunc i64 %gt.i649 to i1, !dbg !107
  br i1 %cond10, label %then11, label %else12, !dbg !107

then11:                                           ; preds = %merge
  ret i64 %call6, !dbg !109

else12:                                           ; preds = %merge
  br label %merge13, !dbg !109

merge13:                                          ; preds = %else12
  %profile14 = load i64, ptr %profile, align 8, !dbg !110, !tbaa !13
  %s.ptr15 = inttoptr i64 %profile14 to ptr, !dbg !110
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !110
  %platform = load i64, ptr %field16, align 8, !dbg !110
  %call17 = call i64 @validate_platform_config(i64 %platform), !dbg !110
  %pc_err = alloca i64, align 8, !dbg !110
  store i64 %call17, ptr %pc_err, align 8, !dbg !110
    #dbg_declare(ptr %pc_err, !103, !DIExpression(), !111)
  %call18 = call i64 @len(i64 %call17), !dbg !110
  %gt19 = icmp sgt i64 %call18, 0, !dbg !110
  %gt.i6420 = zext i1 %gt19 to i64, !dbg !110
  %cond21 = trunc i64 %gt.i6420 to i1, !dbg !110
  br i1 %cond21, label %then22, label %else23, !dbg !110

then22:                                           ; preds = %merge13
  ret i64 %call17, !dbg !112

else23:                                           ; preds = %merge13
  br label %merge24, !dbg !112

merge24:                                          ; preds = %else23
  %profile25 = load i64, ptr %profile, align 8, !dbg !112, !tbaa !13
  %s.ptr26 = inttoptr i64 %profile25 to ptr, !dbg !112
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !112
  %arena_config28 = load i64, ptr %field27, align 8, !dbg !112
  %s.ptr29 = inttoptr i64 %arena_config28 to ptr, !dbg !112
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !112
  %initial_chunk = load i64, ptr %field30, align 8, !dbg !112
  %profile31 = load i64, ptr %profile, align 8, !dbg !112, !tbaa !13
  %s.ptr32 = inttoptr i64 %profile31 to ptr, !dbg !112
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !112
  %alloc_config34 = load i64, ptr %field33, align 8, !dbg !112
  %s.ptr35 = inttoptr i64 %alloc_config34 to ptr, !dbg !112
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !112
  %chunk_size_min = load i64, ptr %field36, align 8, !dbg !112
  %lt = icmp slt i64 %initial_chunk, %chunk_size_min, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond37 = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond37, label %then38, label %else39, !dbg !112

then38:                                           ; preds = %merge24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !113

else39:                                           ; preds = %merge24
  br label %merge40, !dbg !113

merge40:                                          ; preds = %else39
  %profile41 = load i64, ptr %profile, align 8, !dbg !113, !tbaa !13
  %s.ptr42 = inttoptr i64 %profile41 to ptr, !dbg !113
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !113
  %arena_config44 = load i64, ptr %field43, align 8, !dbg !113
  %s.ptr45 = inttoptr i64 %arena_config44 to ptr, !dbg !113
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !113
  %initial_chunk47 = load i64, ptr %field46, align 8, !dbg !113
  %profile48 = load i64, ptr %profile, align 8, !dbg !113, !tbaa !13
  %s.ptr49 = inttoptr i64 %profile48 to ptr, !dbg !113
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !113
  %alloc_config51 = load i64, ptr %field50, align 8, !dbg !113
  %s.ptr52 = inttoptr i64 %alloc_config51 to ptr, !dbg !113
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !113
  %chunk_size_max = load i64, ptr %field53, align 8, !dbg !113
  %gt54 = icmp sgt i64 %initial_chunk47, %chunk_size_max, !dbg !113
  %gt.i6455 = zext i1 %gt54 to i64, !dbg !113
  %cond56 = trunc i64 %gt.i6455 to i1, !dbg !113
  br i1 %cond56, label %then57, label %else58, !dbg !113

then57:                                           ; preds = %merge40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !114

else58:                                           ; preds = %merge40
  br label %merge59, !dbg !114

merge59:                                          ; preds = %else58
  %profile60 = load i64, ptr %profile, align 8, !dbg !114, !tbaa !13
  %s.ptr61 = inttoptr i64 %profile60 to ptr, !dbg !114
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !114
  %alloc_config63 = load i64, ptr %field62, align 8, !dbg !114
  %s.ptr64 = inttoptr i64 %alloc_config63 to ptr, !dbg !114
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 6, !dbg !114
  %guard_pages = load i64, ptr %field65, align 8, !dbg !114
  %cond66 = trunc i64 %guard_pages to i1, !dbg !114
  br i1 %cond66, label %then67, label %else68, !dbg !114

then67:                                           ; preds = %merge59
  %profile70 = load i64, ptr %profile, align 8, !dbg !114, !tbaa !13
  %s.ptr71 = inttoptr i64 %profile70 to ptr, !dbg !114
  %field72 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !114
  %platform73 = load i64, ptr %field72, align 8, !dbg !114
  %s.ptr74 = inttoptr i64 %platform73 to ptr, !dbg !114
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !114
  %layer_zero_source = load i64, ptr %field75, align 8, !dbg !114
  %ne = icmp ne i64 %layer_zero_source, 0, !dbg !114
  %ne.i64 = zext i1 %ne to i64, !dbg !114
  %cond76 = trunc i64 %ne.i64 to i1, !dbg !114
  br i1 %cond76, label %then77, label %else78, !dbg !114

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !115

merge69:                                          ; preds = %else68, %merge79
  %ifval = phi i64 [ 0, %merge79 ], [ 0, %else68 ], !dbg !115
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !116

then77:                                           ; preds = %then67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !115

else78:                                           ; preds = %then67
  br label %merge79, !dbg !115

merge79:                                          ; preds = %else78
  br label %merge69, !dbg !115
}

declare i64 @len(i64)

define i64 @profile_for_target(i64 %0) !dbg !117 {
entry:
  %target_name = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %target_name, align 8, !dbg !116
  %profile = alloca i64, align 8, !dbg !120
  %call = call i64 @new_alloc_profile(), !dbg !120
  store i64 %call, ptr %profile, align 8, !dbg !120, !tbaa !13
    #dbg_declare(ptr %profile, !119, !DIExpression(), !121)
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !120, !tbaa !13
  %streq = call i64 @str_eq(i64 %target_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !120
  %cond = trunc i64 %streq to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %profile2 = load i64, ptr %profile, align 8, !dbg !122, !tbaa !13
  %s.ptr = inttoptr i64 %profile2 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !122
  %alloc_config = load i64, ptr %field, align 8, !dbg !122
  %s.ptr3 = inttoptr i64 %alloc_config to ptr, !dbg !122
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !122
  store i64 65536, ptr %field4, align 8, !dbg !122
  %profile5 = load i64, ptr %profile, align 8, !dbg !123, !tbaa !13
  %s.ptr6 = inttoptr i64 %profile5 to ptr, !dbg !123
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !123
  %alloc_config8 = load i64, ptr %field7, align 8, !dbg !123
  %s.ptr9 = inttoptr i64 %alloc_config8 to ptr, !dbg !123
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !123
  store i64 65536, ptr %field10, align 8, !dbg !123
  %profile11 = load i64, ptr %profile, align 8, !dbg !124, !tbaa !13
  %s.ptr12 = inttoptr i64 %profile11 to ptr, !dbg !124
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !124
  %alloc_config14 = load i64, ptr %field13, align 8, !dbg !124
  %s.ptr15 = inttoptr i64 %alloc_config14 to ptr, !dbg !124
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !124
  store i64 0, ptr %field16, align 8, !dbg !124
  %profile17 = load i64, ptr %profile, align 8, !dbg !125, !tbaa !13
  %s.ptr18 = inttoptr i64 %profile17 to ptr, !dbg !125
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !125
  %alloc_config20 = load i64, ptr %field19, align 8, !dbg !125
  %s.ptr21 = inttoptr i64 %alloc_config20 to ptr, !dbg !125
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 6, !dbg !125
  store i64 0, ptr %field22, align 8, !dbg !125
  %profile23 = load i64, ptr %profile, align 8, !dbg !126, !tbaa !13
  %s.ptr24 = inttoptr i64 %profile23 to ptr, !dbg !126
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !126
  %platform = load i64, ptr %field25, align 8, !dbg !126
  %s.ptr26 = inttoptr i64 %platform to ptr, !dbg !126
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !126
  store i64 2, ptr %field27, align 8, !dbg !126
  %profile28 = load i64, ptr %profile, align 8, !dbg !127, !tbaa !13
  %s.ptr29 = inttoptr i64 %profile28 to ptr, !dbg !127
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !127
  %platform31 = load i64, ptr %field30, align 8, !dbg !127
  %s.ptr32 = inttoptr i64 %platform31 to ptr, !dbg !127
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !127
  store i64 65536, ptr %field33, align 8, !dbg !127
  %profile34 = load i64, ptr %profile, align 8, !dbg !128, !tbaa !13
  %s.ptr35 = inttoptr i64 %profile34 to ptr, !dbg !128
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !128
  %arena_config = load i64, ptr %field36, align 8, !dbg !128
  %s.ptr37 = inttoptr i64 %arena_config to ptr, !dbg !128
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 2, !dbg !128
  store i64 2, ptr %field38, align 8, !dbg !128
  %profile39 = load i64, ptr %profile, align 8, !dbg !129, !tbaa !13
  ret i64 %profile39, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %target_name40 = load i64, ptr %target_name, align 8, !dbg !129, !tbaa !13
  %streq41 = call i64 @str_eq(i64 %target_name40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !129
  %cond42 = trunc i64 %streq41 to i1, !dbg !129
  br i1 %cond42, label %then43, label %else44, !dbg !129

then43:                                           ; preds = %merge
  %profile46 = load i64, ptr %profile, align 8, !dbg !130, !tbaa !13
  %s.ptr47 = inttoptr i64 %profile46 to ptr, !dbg !130
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !130
  %alloc_config49 = load i64, ptr %field48, align 8, !dbg !130
  %s.ptr50 = inttoptr i64 %alloc_config49 to ptr, !dbg !130
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !130
  store i64 65536, ptr %field51, align 8, !dbg !130
  %profile52 = load i64, ptr %profile, align 8, !dbg !131, !tbaa !13
  %s.ptr53 = inttoptr i64 %profile52 to ptr, !dbg !131
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !131
  %alloc_config55 = load i64, ptr %field54, align 8, !dbg !131
  %s.ptr56 = inttoptr i64 %alloc_config55 to ptr, !dbg !131
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !131
  store i64 65536, ptr %field57, align 8, !dbg !131
  %profile58 = load i64, ptr %profile, align 8, !dbg !132, !tbaa !13
  %s.ptr59 = inttoptr i64 %profile58 to ptr, !dbg !132
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 0, !dbg !132
  %alloc_config61 = load i64, ptr %field60, align 8, !dbg !132
  %s.ptr62 = inttoptr i64 %alloc_config61 to ptr, !dbg !132
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !132
  store i64 0, ptr %field63, align 8, !dbg !132
  %profile64 = load i64, ptr %profile, align 8, !dbg !133, !tbaa !13
  %s.ptr65 = inttoptr i64 %profile64 to ptr, !dbg !133
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !133
  %alloc_config67 = load i64, ptr %field66, align 8, !dbg !133
  %s.ptr68 = inttoptr i64 %alloc_config67 to ptr, !dbg !133
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 6, !dbg !133
  store i64 0, ptr %field69, align 8, !dbg !133
  %profile70 = load i64, ptr %profile, align 8, !dbg !134, !tbaa !13
  %s.ptr71 = inttoptr i64 %profile70 to ptr, !dbg !134
  %field72 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !134
  %platform73 = load i64, ptr %field72, align 8, !dbg !134
  %s.ptr74 = inttoptr i64 %platform73 to ptr, !dbg !134
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !134
  store i64 2, ptr %field75, align 8, !dbg !134
  %profile76 = load i64, ptr %profile, align 8, !dbg !135, !tbaa !13
  %s.ptr77 = inttoptr i64 %profile76 to ptr, !dbg !135
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 2, !dbg !135
  %platform79 = load i64, ptr %field78, align 8, !dbg !135
  %s.ptr80 = inttoptr i64 %platform79 to ptr, !dbg !135
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 3, !dbg !135
  store i64 65536, ptr %field81, align 8, !dbg !135
  %profile82 = load i64, ptr %profile, align 8, !dbg !136, !tbaa !13
  %s.ptr83 = inttoptr i64 %profile82 to ptr, !dbg !136
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !136
  %arena_config85 = load i64, ptr %field84, align 8, !dbg !136
  %s.ptr86 = inttoptr i64 %arena_config85 to ptr, !dbg !136
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 2, !dbg !136
  store i64 0, ptr %field87, align 8, !dbg !136
  %profile88 = load i64, ptr %profile, align 8, !dbg !137, !tbaa !13
  ret i64 %profile88, !dbg !137

else44:                                           ; preds = %merge
  br label %merge45, !dbg !137

merge45:                                          ; preds = %else44
  %target_name89 = load i64, ptr %target_name, align 8, !dbg !137, !tbaa !13
  %streq90 = call i64 @str_eq(i64 %target_name89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !137
  %cond91 = trunc i64 %streq90 to i1, !dbg !137
  br i1 %cond91, label %then92, label %else93, !dbg !137

then92:                                           ; preds = %merge45
  %profile95 = load i64, ptr %profile, align 8, !dbg !138, !tbaa !13
  %s.ptr96 = inttoptr i64 %profile95 to ptr, !dbg !138
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 0, !dbg !138
  %alloc_config98 = load i64, ptr %field97, align 8, !dbg !138
  %s.ptr99 = inttoptr i64 %alloc_config98 to ptr, !dbg !138
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !138
  store i64 4096, ptr %field100, align 8, !dbg !138
  %profile101 = load i64, ptr %profile, align 8, !dbg !139, !tbaa !13
  %s.ptr102 = inttoptr i64 %profile101 to ptr, !dbg !139
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !139
  %alloc_config104 = load i64, ptr %field103, align 8, !dbg !139
  %s.ptr105 = inttoptr i64 %alloc_config104 to ptr, !dbg !139
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !139
  store i64 65536, ptr %field106, align 8, !dbg !139
  %profile107 = load i64, ptr %profile, align 8, !dbg !140, !tbaa !13
  %s.ptr108 = inttoptr i64 %profile107 to ptr, !dbg !140
  %field109 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 0, !dbg !140
  %alloc_config110 = load i64, ptr %field109, align 8, !dbg !140
  %s.ptr111 = inttoptr i64 %alloc_config110 to ptr, !dbg !140
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 3, !dbg !140
  store i64 0, ptr %field112, align 8, !dbg !140
  %profile113 = load i64, ptr %profile, align 8, !dbg !141, !tbaa !13
  %s.ptr114 = inttoptr i64 %profile113 to ptr, !dbg !141
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 0, !dbg !141
  %alloc_config116 = load i64, ptr %field115, align 8, !dbg !141
  %s.ptr117 = inttoptr i64 %alloc_config116 to ptr, !dbg !141
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 6, !dbg !141
  store i64 0, ptr %field118, align 8, !dbg !141
  %profile119 = load i64, ptr %profile, align 8, !dbg !142, !tbaa !13
  %s.ptr120 = inttoptr i64 %profile119 to ptr, !dbg !142
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 2, !dbg !142
  %platform122 = load i64, ptr %field121, align 8, !dbg !142
  %s.ptr123 = inttoptr i64 %platform122 to ptr, !dbg !142
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 0, !dbg !142
  store i64 1, ptr %field124, align 8, !dbg !142
  %profile125 = load i64, ptr %profile, align 8, !dbg !143, !tbaa !13
  %s.ptr126 = inttoptr i64 %profile125 to ptr, !dbg !143
  %field127 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 2, !dbg !143
  %platform128 = load i64, ptr %field127, align 8, !dbg !143
  %s.ptr129 = inttoptr i64 %platform128 to ptr, !dbg !143
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 2, !dbg !143
  store i64 1048576, ptr %field130, align 8, !dbg !143
  %profile131 = load i64, ptr %profile, align 8, !dbg !144, !tbaa !13
  %s.ptr132 = inttoptr i64 %profile131 to ptr, !dbg !144
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 2, !dbg !144
  %platform134 = load i64, ptr %field133, align 8, !dbg !144
  %s.ptr135 = inttoptr i64 %platform134 to ptr, !dbg !144
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 1, !dbg !144
  store i64 536870912, ptr %field136, align 8, !dbg !144
  %profile137 = load i64, ptr %profile, align 8, !dbg !145, !tbaa !13
  %s.ptr138 = inttoptr i64 %profile137 to ptr, !dbg !145
  %field139 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 1, !dbg !145
  %arena_config140 = load i64, ptr %field139, align 8, !dbg !145
  %s.ptr141 = inttoptr i64 %arena_config140 to ptr, !dbg !145
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 2, !dbg !145
  store i64 0, ptr %field142, align 8, !dbg !145
  %profile143 = load i64, ptr %profile, align 8, !dbg !146, !tbaa !13
  %s.ptr144 = inttoptr i64 %profile143 to ptr, !dbg !146
  %field145 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 1, !dbg !146
  %arena_config146 = load i64, ptr %field145, align 8, !dbg !146
  %s.ptr147 = inttoptr i64 %arena_config146 to ptr, !dbg !146
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 1, !dbg !146
  store i64 16, ptr %field148, align 8, !dbg !146
  %profile149 = load i64, ptr %profile, align 8, !dbg !147, !tbaa !13
  ret i64 %profile149, !dbg !147

else93:                                           ; preds = %merge45
  br label %merge94, !dbg !147

merge94:                                          ; preds = %else93
  %target_name150 = load i64, ptr %target_name, align 8, !dbg !147, !tbaa !13
  %streq151 = call i64 @str_eq(i64 %target_name150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !147
  %cond152 = trunc i64 %streq151 to i1, !dbg !147
  br i1 %cond152, label %then153, label %else154, !dbg !147

then153:                                          ; preds = %merge94
  %profile156 = load i64, ptr %profile, align 8, !dbg !148, !tbaa !13
  %s.ptr157 = inttoptr i64 %profile156 to ptr, !dbg !148
  %field158 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 0, !dbg !148
  %alloc_config159 = load i64, ptr %field158, align 8, !dbg !148
  %s.ptr160 = inttoptr i64 %alloc_config159 to ptr, !dbg !148
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 1, !dbg !148
  store i64 256, ptr %field161, align 8, !dbg !148
  %profile162 = load i64, ptr %profile, align 8, !dbg !149, !tbaa !13
  %s.ptr163 = inttoptr i64 %profile162 to ptr, !dbg !149
  %field164 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 0, !dbg !149
  %alloc_config165 = load i64, ptr %field164, align 8, !dbg !149
  %s.ptr166 = inttoptr i64 %alloc_config165 to ptr, !dbg !149
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 2, !dbg !149
  store i64 4096, ptr %field167, align 8, !dbg !149
  %profile168 = load i64, ptr %profile, align 8, !dbg !150, !tbaa !13
  %s.ptr169 = inttoptr i64 %profile168 to ptr, !dbg !150
  %field170 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 0, !dbg !150
  %alloc_config171 = load i64, ptr %field170, align 8, !dbg !150
  %s.ptr172 = inttoptr i64 %alloc_config171 to ptr, !dbg !150
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 3, !dbg !150
  store i64 0, ptr %field173, align 8, !dbg !150
  %profile174 = load i64, ptr %profile, align 8, !dbg !151, !tbaa !13
  %s.ptr175 = inttoptr i64 %profile174 to ptr, !dbg !151
  %field176 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 0, !dbg !151
  %alloc_config177 = load i64, ptr %field176, align 8, !dbg !151
  %s.ptr178 = inttoptr i64 %alloc_config177 to ptr, !dbg !151
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 6, !dbg !151
  store i64 0, ptr %field179, align 8, !dbg !151
  %profile180 = load i64, ptr %profile, align 8, !dbg !152, !tbaa !13
  %s.ptr181 = inttoptr i64 %profile180 to ptr, !dbg !152
  %field182 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr181, i32 0, i32 2, !dbg !152
  %platform183 = load i64, ptr %field182, align 8, !dbg !152
  %s.ptr184 = inttoptr i64 %platform183 to ptr, !dbg !152
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 0, !dbg !152
  store i64 1, ptr %field185, align 8, !dbg !152
  %profile186 = load i64, ptr %profile, align 8, !dbg !153, !tbaa !13
  %s.ptr187 = inttoptr i64 %profile186 to ptr, !dbg !153
  %field188 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 2, !dbg !153
  %platform189 = load i64, ptr %field188, align 8, !dbg !153
  %s.ptr190 = inttoptr i64 %platform189 to ptr, !dbg !153
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 2, !dbg !153
  store i64 8192, ptr %field191, align 8, !dbg !153
  %profile192 = load i64, ptr %profile, align 8, !dbg !154, !tbaa !13
  %s.ptr193 = inttoptr i64 %profile192 to ptr, !dbg !154
  %field194 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 2, !dbg !154
  %platform195 = load i64, ptr %field194, align 8, !dbg !154
  %s.ptr196 = inttoptr i64 %platform195 to ptr, !dbg !154
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 1, !dbg !154
  store i64 2048, ptr %field197, align 8, !dbg !154
  %profile198 = load i64, ptr %profile, align 8, !dbg !155, !tbaa !13
  %s.ptr199 = inttoptr i64 %profile198 to ptr, !dbg !155
  %field200 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 2, !dbg !155
  %platform201 = load i64, ptr %field200, align 8, !dbg !155
  %s.ptr202 = inttoptr i64 %platform201 to ptr, !dbg !155
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 3, !dbg !155
  store i64 256, ptr %field203, align 8, !dbg !155
  %profile204 = load i64, ptr %profile, align 8, !dbg !156, !tbaa !13
  %s.ptr205 = inttoptr i64 %profile204 to ptr, !dbg !156
  %field206 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 1, !dbg !156
  %arena_config207 = load i64, ptr %field206, align 8, !dbg !156
  %s.ptr208 = inttoptr i64 %arena_config207 to ptr, !dbg !156
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 2, !dbg !156
  store i64 0, ptr %field209, align 8, !dbg !156
  %profile210 = load i64, ptr %profile, align 8, !dbg !157, !tbaa !13
  %s.ptr211 = inttoptr i64 %profile210 to ptr, !dbg !157
  %field212 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 1, !dbg !157
  %arena_config213 = load i64, ptr %field212, align 8, !dbg !157
  %s.ptr214 = inttoptr i64 %arena_config213 to ptr, !dbg !157
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr214, i32 0, i32 0, !dbg !157
  store i64 512, ptr %field215, align 8, !dbg !157
  %profile216 = load i64, ptr %profile, align 8, !dbg !158, !tbaa !13
  %s.ptr217 = inttoptr i64 %profile216 to ptr, !dbg !158
  %field218 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr217, i32 0, i32 1, !dbg !158
  %arena_config219 = load i64, ptr %field218, align 8, !dbg !158
  %s.ptr220 = inttoptr i64 %arena_config219 to ptr, !dbg !158
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr220, i32 0, i32 1, !dbg !158
  store i64 4, ptr %field221, align 8, !dbg !158
  %profile222 = load i64, ptr %profile, align 8, !dbg !159, !tbaa !13
  ret i64 %profile222, !dbg !159

else154:                                          ; preds = %merge94
  br label %merge155, !dbg !159

merge155:                                         ; preds = %else154
  %target_name223 = load i64, ptr %target_name, align 8, !dbg !159, !tbaa !13
  %streq224 = call i64 @str_eq(i64 %target_name223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !159
  %cond225 = trunc i64 %streq224 to i1, !dbg !159
  br i1 %cond225, label %then226, label %else227, !dbg !159

then226:                                          ; preds = %merge155
  %profile229 = load i64, ptr %profile, align 8, !dbg !160, !tbaa !13
  %s.ptr230 = inttoptr i64 %profile229 to ptr, !dbg !160
  %field231 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr230, i32 0, i32 0, !dbg !160
  %alloc_config232 = load i64, ptr %field231, align 8, !dbg !160
  %s.ptr233 = inttoptr i64 %alloc_config232 to ptr, !dbg !160
  %field234 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr233, i32 0, i32 1, !dbg !160
  store i64 65536, ptr %field234, align 8, !dbg !160
  %profile235 = load i64, ptr %profile, align 8, !dbg !161, !tbaa !13
  %s.ptr236 = inttoptr i64 %profile235 to ptr, !dbg !161
  %field237 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 0, !dbg !161
  %alloc_config238 = load i64, ptr %field237, align 8, !dbg !161
  %s.ptr239 = inttoptr i64 %alloc_config238 to ptr, !dbg !161
  %field240 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr239, i32 0, i32 2, !dbg !161
  store i64 2097152, ptr %field240, align 8, !dbg !161
  %profile241 = load i64, ptr %profile, align 8, !dbg !162, !tbaa !13
  ret i64 %profile241, !dbg !162

else227:                                          ; preds = %merge155
  br label %merge228, !dbg !162

merge228:                                         ; preds = %else227
  %target_name242 = load i64, ptr %target_name, align 8, !dbg !162, !tbaa !13
  %streq243 = call i64 @str_eq(i64 %target_name242, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !162
  %cond244 = trunc i64 %streq243 to i1, !dbg !162
  br i1 %cond244, label %then245, label %else246, !dbg !162

then245:                                          ; preds = %merge228
  %profile248 = load i64, ptr %profile, align 8, !dbg !163, !tbaa !13
  %s.ptr249 = inttoptr i64 %profile248 to ptr, !dbg !163
  %field250 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr249, i32 0, i32 0, !dbg !163
  %alloc_config251 = load i64, ptr %field250, align 8, !dbg !163
  %s.ptr252 = inttoptr i64 %alloc_config251 to ptr, !dbg !163
  %field253 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr252, i32 0, i32 1, !dbg !163
  store i64 65536, ptr %field253, align 8, !dbg !163
  %profile254 = load i64, ptr %profile, align 8, !dbg !164, !tbaa !13
  %s.ptr255 = inttoptr i64 %profile254 to ptr, !dbg !164
  %field256 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr255, i32 0, i32 0, !dbg !164
  %alloc_config257 = load i64, ptr %field256, align 8, !dbg !164
  %s.ptr258 = inttoptr i64 %alloc_config257 to ptr, !dbg !164
  %field259 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr258, i32 0, i32 2, !dbg !164
  store i64 2097152, ptr %field259, align 8, !dbg !164
  %profile260 = load i64, ptr %profile, align 8, !dbg !165, !tbaa !13
  %s.ptr261 = inttoptr i64 %profile260 to ptr, !dbg !165
  %field262 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 2, !dbg !165
  %platform263 = load i64, ptr %field262, align 8, !dbg !165
  %s.ptr264 = inttoptr i64 %platform263 to ptr, !dbg !165
  %field265 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr264, i32 0, i32 3, !dbg !165
  store i64 16384, ptr %field265, align 8, !dbg !165
  %profile266 = load i64, ptr %profile, align 8, !dbg !166, !tbaa !13
  ret i64 %profile266, !dbg !166

else246:                                          ; preds = %merge228
  br label %merge247, !dbg !166

merge247:                                         ; preds = %else246
  %profile267 = load i64, ptr %profile, align 8, !dbg !167, !tbaa !13
  ret i64 %profile267, !dbg !167
}

define i64 @emit_alloc_globals(i64 %0) !dbg !168 {
entry:
  %profile = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %profile, align 8, !dbg !167
  %profile1 = load i64, ptr %profile, align 8, !dbg !178, !tbaa !13
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !178
  %alloc_config = load i64, ptr %field, align 8, !dbg !178
  %s.ptr2 = inttoptr i64 %alloc_config to ptr, !dbg !178
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !178
  %backend = load i64, ptr %field3, align 8, !dbg !178
  %call = call i64 @alloc_backend_id(i64 %backend), !dbg !178
  %backend_id = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %backend_id, align 8, !dbg !178
    #dbg_declare(ptr %backend_id, !170, !DIExpression(), !179)
  %profile4 = load i64, ptr %profile, align 8, !dbg !180, !tbaa !13
  %s.ptr5 = inttoptr i64 %profile4 to ptr, !dbg !180
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !180
  %arena_config = load i64, ptr %field6, align 8, !dbg !180
  %s.ptr7 = inttoptr i64 %arena_config to ptr, !dbg !180
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !180
  %growth = load i64, ptr %field8, align 8, !dbg !180
  %call9 = call i64 @chunk_growth_id(i64 %growth), !dbg !180
  %growth_id = alloca i64, align 8, !dbg !180
  store i64 %call9, ptr %growth_id, align 8, !dbg !180
    #dbg_declare(ptr %growth_id, !171, !DIExpression(), !181)
  %tc_val = alloca i64, align 8, !dbg !182
  store i64 0, ptr %tc_val, align 8, !dbg !182, !tbaa !13
    #dbg_declare(ptr %tc_val, !172, !DIExpression(), !183)
  %profile10 = load i64, ptr %profile, align 8, !dbg !182, !tbaa !13
  %s.ptr11 = inttoptr i64 %profile10 to ptr, !dbg !182
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !182
  %alloc_config13 = load i64, ptr %field12, align 8, !dbg !182
  %s.ptr14 = inttoptr i64 %alloc_config13 to ptr, !dbg !182
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !182
  %thread_cache = load i64, ptr %field15, align 8, !dbg !182
  %cond = trunc i64 %thread_cache to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  store i64 1, ptr %tc_val, align 8, !dbg !184, !tbaa !13
  br label %merge, !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !184
  %hard_val = alloca i64, align 8, !dbg !185
  store i64 0, ptr %hard_val, align 8, !dbg !185, !tbaa !13
    #dbg_declare(ptr %hard_val, !173, !DIExpression(), !186)
  %profile16 = load i64, ptr %profile, align 8, !dbg !185, !tbaa !13
  %s.ptr17 = inttoptr i64 %profile16 to ptr, !dbg !185
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !185
  %alloc_config19 = load i64, ptr %field18, align 8, !dbg !185
  %s.ptr20 = inttoptr i64 %alloc_config19 to ptr, !dbg !185
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !185
  %hardened = load i64, ptr %field21, align 8, !dbg !185
  %cond22 = trunc i64 %hardened to i1, !dbg !185
  br i1 %cond22, label %then23, label %else24, !dbg !185

then23:                                           ; preds = %merge
  store i64 1, ptr %hard_val, align 8, !dbg !187, !tbaa !13
  br label %merge25, !dbg !187

else24:                                           ; preds = %merge
  br label %merge25, !dbg !187

merge25:                                          ; preds = %else24, %then23
  %ifval26 = phi i64 [ 1, %then23 ], [ 0, %else24 ], !dbg !187
  %gp_val = alloca i64, align 8, !dbg !188
  store i64 0, ptr %gp_val, align 8, !dbg !188, !tbaa !13
    #dbg_declare(ptr %gp_val, !174, !DIExpression(), !189)
  %profile27 = load i64, ptr %profile, align 8, !dbg !188, !tbaa !13
  %s.ptr28 = inttoptr i64 %profile27 to ptr, !dbg !188
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !188
  %alloc_config30 = load i64, ptr %field29, align 8, !dbg !188
  %s.ptr31 = inttoptr i64 %alloc_config30 to ptr, !dbg !188
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 6, !dbg !188
  %guard_pages = load i64, ptr %field32, align 8, !dbg !188
  %cond33 = trunc i64 %guard_pages to i1, !dbg !188
  br i1 %cond33, label %then34, label %else35, !dbg !188

then34:                                           ; preds = %merge25
  store i64 1, ptr %gp_val, align 8, !dbg !190, !tbaa !13
  br label %merge36, !dbg !190

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !190

merge36:                                          ; preds = %else35, %then34
  %ifval37 = phi i64 [ 1, %then34 ], [ 0, %else35 ], !dbg !190
  %lb = alloca i64, align 8, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !191
    #dbg_declare(ptr %lb, !175, !DIExpression(), !192)
  %rb = alloca i64, align 8, !dbg !193
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !193
    #dbg_declare(ptr %rb, !176, !DIExpression(), !194)
  %out = alloca i64, align 8, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !195, !tbaa !13
    #dbg_declare(ptr %out, !177, !DIExpression(), !196)
  %out38 = load i64, ptr %out, align 8, !dbg !197, !tbaa !13
  %concat = call i64 @__vela_string_concat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !197
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !197
  %concat39 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !197
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !197
  store i64 %concat40, ptr %out, align 8, !dbg !197, !tbaa !13
  %out41 = load i64, ptr %out, align 8, !dbg !198, !tbaa !13
  %concat42 = call i64 @__vela_string_concat(i64 %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !198
  %profile43 = load i64, ptr %profile, align 8, !dbg !198, !tbaa !13
  %s.ptr44 = inttoptr i64 %profile43 to ptr, !dbg !198
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !198
  %alloc_config46 = load i64, ptr %field45, align 8, !dbg !198
  %s.ptr47 = inttoptr i64 %alloc_config46 to ptr, !dbg !198
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !198
  %chunk_size_min = load i64, ptr %field48, align 8, !dbg !198
  %istr49 = call i64 @__vela_i64_to_string(i64 %chunk_size_min), !dbg !198
  %concat50 = call i64 @__vela_string_concat(i64 %concat42, i64 %istr49), !dbg !198
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !198
  store i64 %concat51, ptr %out, align 8, !dbg !198, !tbaa !13
  %out52 = load i64, ptr %out, align 8, !dbg !199, !tbaa !13
  %concat53 = call i64 @__vela_string_concat(i64 %out52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !199
  %profile54 = load i64, ptr %profile, align 8, !dbg !199, !tbaa !13
  %s.ptr55 = inttoptr i64 %profile54 to ptr, !dbg !199
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !199
  %alloc_config57 = load i64, ptr %field56, align 8, !dbg !199
  %s.ptr58 = inttoptr i64 %alloc_config57 to ptr, !dbg !199
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !199
  %chunk_size_max = load i64, ptr %field59, align 8, !dbg !199
  %istr60 = call i64 @__vela_i64_to_string(i64 %chunk_size_max), !dbg !199
  %concat61 = call i64 @__vela_string_concat(i64 %concat53, i64 %istr60), !dbg !199
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !199
  store i64 %concat62, ptr %out, align 8, !dbg !199, !tbaa !13
  %out63 = load i64, ptr %out, align 8, !dbg !200, !tbaa !13
  %concat64 = call i64 @__vela_string_concat(i64 %out63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !200
  %tc_val65 = load i64, ptr %tc_val, align 8, !dbg !200, !tbaa !13
  %istr66 = call i64 @__vela_i64_to_string(i64 %tc_val65), !dbg !200
  %concat67 = call i64 @__vela_string_concat(i64 %concat64, i64 %istr66), !dbg !200
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !200
  store i64 %concat68, ptr %out, align 8, !dbg !200, !tbaa !13
  %out69 = load i64, ptr %out, align 8, !dbg !201, !tbaa !13
  %concat70 = call i64 @__vela_string_concat(i64 %out69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !201
  %hard_val71 = load i64, ptr %hard_val, align 8, !dbg !201, !tbaa !13
  %istr72 = call i64 @__vela_i64_to_string(i64 %hard_val71), !dbg !201
  %concat73 = call i64 @__vela_string_concat(i64 %concat70, i64 %istr72), !dbg !201
  %concat74 = call i64 @__vela_string_concat(i64 %concat73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !201
  store i64 %concat74, ptr %out, align 8, !dbg !201, !tbaa !13
  %out75 = load i64, ptr %out, align 8, !dbg !202, !tbaa !13
  %concat76 = call i64 @__vela_string_concat(i64 %out75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !202
  %profile77 = load i64, ptr %profile, align 8, !dbg !202, !tbaa !13
  %s.ptr78 = inttoptr i64 %profile77 to ptr, !dbg !202
  %field79 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !202
  %alloc_config80 = load i64, ptr %field79, align 8, !dbg !202
  %s.ptr81 = inttoptr i64 %alloc_config80 to ptr, !dbg !202
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 5, !dbg !202
  %quarantine_size = load i64, ptr %field82, align 8, !dbg !202
  %istr83 = call i64 @__vela_i64_to_string(i64 %quarantine_size), !dbg !202
  %concat84 = call i64 @__vela_string_concat(i64 %concat76, i64 %istr83), !dbg !202
  %concat85 = call i64 @__vela_string_concat(i64 %concat84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !202
  store i64 %concat85, ptr %out, align 8, !dbg !202, !tbaa !13
  %out86 = load i64, ptr %out, align 8, !dbg !203, !tbaa !13
  %concat87 = call i64 @__vela_string_concat(i64 %out86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !203
  %gp_val88 = load i64, ptr %gp_val, align 8, !dbg !203, !tbaa !13
  %istr89 = call i64 @__vela_i64_to_string(i64 %gp_val88), !dbg !203
  %concat90 = call i64 @__vela_string_concat(i64 %concat87, i64 %istr89), !dbg !203
  %concat91 = call i64 @__vela_string_concat(i64 %concat90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !203
  store i64 %concat91, ptr %out, align 8, !dbg !203, !tbaa !13
  %out92 = load i64, ptr %out, align 8, !dbg !204, !tbaa !13
  %concat93 = call i64 @__vela_string_concat(i64 %out92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !204
  %profile94 = load i64, ptr %profile, align 8, !dbg !204, !tbaa !13
  %s.ptr95 = inttoptr i64 %profile94 to ptr, !dbg !204
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 1, !dbg !204
  %arena_config97 = load i64, ptr %field96, align 8, !dbg !204
  %s.ptr98 = inttoptr i64 %arena_config97 to ptr, !dbg !204
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 0, !dbg !204
  %initial_chunk = load i64, ptr %field99, align 8, !dbg !204
  %istr100 = call i64 @__vela_i64_to_string(i64 %initial_chunk), !dbg !204
  %concat101 = call i64 @__vela_string_concat(i64 %concat93, i64 %istr100), !dbg !204
  %concat102 = call i64 @__vela_string_concat(i64 %concat101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !204
  store i64 %concat102, ptr %out, align 8, !dbg !204, !tbaa !13
  %out103 = load i64, ptr %out, align 8, !dbg !205, !tbaa !13
  %concat104 = call i64 @__vela_string_concat(i64 %out103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !205
  %profile105 = load i64, ptr %profile, align 8, !dbg !205, !tbaa !13
  %s.ptr106 = inttoptr i64 %profile105 to ptr, !dbg !205
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 1, !dbg !205
  %arena_config108 = load i64, ptr %field107, align 8, !dbg !205
  %s.ptr109 = inttoptr i64 %arena_config108 to ptr, !dbg !205
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 1, !dbg !205
  %max_chunks = load i64, ptr %field110, align 8, !dbg !205
  %istr111 = call i64 @__vela_i64_to_string(i64 %max_chunks), !dbg !205
  %concat112 = call i64 @__vela_string_concat(i64 %concat104, i64 %istr111), !dbg !205
  %concat113 = call i64 @__vela_string_concat(i64 %concat112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !205
  store i64 %concat113, ptr %out, align 8, !dbg !205, !tbaa !13
  %out114 = load i64, ptr %out, align 8, !dbg !206, !tbaa !13
  %concat115 = call i64 @__vela_string_concat(i64 %out114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !206
  %istr116 = call i64 @__vela_i64_to_string(i64 %call9), !dbg !206
  %concat117 = call i64 @__vela_string_concat(i64 %concat115, i64 %istr116), !dbg !206
  %concat118 = call i64 @__vela_string_concat(i64 %concat117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !206
  store i64 %concat118, ptr %out, align 8, !dbg !206, !tbaa !13
  %out119 = load i64, ptr %out, align 8, !dbg !207, !tbaa !13
  %concat120 = call i64 @__vela_string_concat(i64 %out119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !207
  %profile121 = load i64, ptr %profile, align 8, !dbg !207, !tbaa !13
  %s.ptr122 = inttoptr i64 %profile121 to ptr, !dbg !207
  %field123 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 2, !dbg !207
  %platform = load i64, ptr %field123, align 8, !dbg !207
  %s.ptr124 = inttoptr i64 %platform to ptr, !dbg !207
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 0, !dbg !207
  %layer_zero_source = load i64, ptr %field125, align 8, !dbg !207
  %istr126 = call i64 @__vela_i64_to_string(i64 %layer_zero_source), !dbg !207
  %concat127 = call i64 @__vela_string_concat(i64 %concat120, i64 %istr126), !dbg !207
  %concat128 = call i64 @__vela_string_concat(i64 %concat127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !207
  store i64 %concat128, ptr %out, align 8, !dbg !207, !tbaa !13
  %out129 = load i64, ptr %out, align 8, !dbg !208, !tbaa !13
  %concat130 = call i64 @__vela_string_concat(i64 %out129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !208
  %profile131 = load i64, ptr %profile, align 8, !dbg !208, !tbaa !13
  %s.ptr132 = inttoptr i64 %profile131 to ptr, !dbg !208
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 2, !dbg !208
  %platform134 = load i64, ptr %field133, align 8, !dbg !208
  %s.ptr135 = inttoptr i64 %platform134 to ptr, !dbg !208
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 1, !dbg !208
  %pool_base = load i64, ptr %field136, align 8, !dbg !208
  %istr137 = call i64 @__vela_i64_to_string(i64 %pool_base), !dbg !208
  %concat138 = call i64 @__vela_string_concat(i64 %concat130, i64 %istr137), !dbg !208
  %concat139 = call i64 @__vela_string_concat(i64 %concat138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !208
  store i64 %concat139, ptr %out, align 8, !dbg !208, !tbaa !13
  %out140 = load i64, ptr %out, align 8, !dbg !209, !tbaa !13
  %concat141 = call i64 @__vela_string_concat(i64 %out140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !209
  %profile142 = load i64, ptr %profile, align 8, !dbg !209, !tbaa !13
  %s.ptr143 = inttoptr i64 %profile142 to ptr, !dbg !209
  %field144 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 2, !dbg !209
  %platform145 = load i64, ptr %field144, align 8, !dbg !209
  %s.ptr146 = inttoptr i64 %platform145 to ptr, !dbg !209
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 2, !dbg !209
  %pool_size = load i64, ptr %field147, align 8, !dbg !209
  %istr148 = call i64 @__vela_i64_to_string(i64 %pool_size), !dbg !209
  %concat149 = call i64 @__vela_string_concat(i64 %concat141, i64 %istr148), !dbg !209
  %concat150 = call i64 @__vela_string_concat(i64 %concat149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !209
  store i64 %concat150, ptr %out, align 8, !dbg !209, !tbaa !13
  %out151 = load i64, ptr %out, align 8, !dbg !210, !tbaa !13
  %concat152 = call i64 @__vela_string_concat(i64 %out151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !210
  %profile153 = load i64, ptr %profile, align 8, !dbg !210, !tbaa !13
  %s.ptr154 = inttoptr i64 %profile153 to ptr, !dbg !210
  %field155 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 2, !dbg !210
  %platform156 = load i64, ptr %field155, align 8, !dbg !210
  %s.ptr157 = inttoptr i64 %platform156 to ptr, !dbg !210
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 3, !dbg !210
  %page_size = load i64, ptr %field158, align 8, !dbg !210
  %istr159 = call i64 @__vela_i64_to_string(i64 %page_size), !dbg !210
  %concat160 = call i64 @__vela_string_concat(i64 %concat152, i64 %istr159), !dbg !210
  %concat161 = call i64 @__vela_string_concat(i64 %concat160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !210
  store i64 %concat161, ptr %out, align 8, !dbg !210, !tbaa !13
  %out162 = load i64, ptr %out, align 8, !dbg !211, !tbaa !13
  ret i64 %out162, !dbg !211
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
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 92, column: 39, scope: !12)
!18 = !DILocation(line: 88, column: 37, scope: !12)
!19 = !DILocation(line: 89, column: 41, scope: !12)
!20 = !DILocation(line: 90, column: 41, scope: !12)
!21 = !DILocation(line: 91, column: 38, scope: !12)
!22 = distinct !DISubprogram(name: "alloc_backend_name", linkageName: "alloc_backend_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 101, column: 39, scope: !22)
!24 = !DILocation(line: 97, column: 37, scope: !22)
!25 = !DILocation(line: 98, column: 41, scope: !22)
!26 = !DILocation(line: 99, column: 41, scope: !22)
!27 = !DILocation(line: 100, column: 38, scope: !22)
!28 = distinct !DISubprogram(name: "chunk_growth_id", linkageName: "chunk_growth_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 108, column: 37, scope: !28)
!30 = !DILocation(line: 106, column: 36, scope: !28)
!31 = !DILocation(line: 107, column: 37, scope: !28)
!32 = distinct !DISubprogram(name: "chunk_growth_name", linkageName: "chunk_growth_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 115, column: 37, scope: !32)
!34 = !DILocation(line: 113, column: 36, scope: !32)
!35 = !DILocation(line: 114, column: 37, scope: !32)
!36 = distinct !DISubprogram(name: "alloc_layer_id", linkageName: "alloc_layer_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 123, column: 36, scope: !36)
!38 = !DILocation(line: 120, column: 35, scope: !36)
!39 = !DILocation(line: 121, column: 34, scope: !36)
!40 = !DILocation(line: 122, column: 34, scope: !36)
!41 = distinct !DISubprogram(name: "alloc_layer_name", linkageName: "alloc_layer_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 131, column: 36, scope: !41)
!43 = !DILocation(line: 128, column: 35, scope: !41)
!44 = !DILocation(line: 129, column: 34, scope: !41)
!45 = !DILocation(line: 130, column: 34, scope: !41)
!46 = distinct !DISubprogram(name: "alloc_supports_thread_cache", linkageName: "alloc_supports_thread_cache", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 141, column: 39, scope: !46)
!48 = !DILocation(line: 137, column: 37, scope: !46)
!49 = !DILocation(line: 138, column: 41, scope: !46)
!50 = !DILocation(line: 139, column: 41, scope: !46)
!51 = !DILocation(line: 140, column: 38, scope: !46)
!52 = distinct !DISubprogram(name: "alloc_supports_guard_pages", linkageName: "alloc_supports_guard_pages", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 150, column: 39, scope: !52)
!54 = !DILocation(line: 146, column: 37, scope: !52)
!55 = !DILocation(line: 147, column: 41, scope: !52)
!56 = !DILocation(line: 148, column: 41, scope: !52)
!57 = !DILocation(line: 149, column: 38, scope: !52)
!58 = distinct !DISubprogram(name: "alloc_supports_growth", linkageName: "alloc_supports_growth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 154, column: 42, scope: !58)
!60 = !DILocation(line: 155, column: 42, scope: !58)
!61 = !DILocation(line: 156, column: 5, scope: !58)
!62 = distinct !DISubprogram(name: "is_power_of_two_i64", linkageName: "is_power_of_two_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 159, column: 17, scope: !62)
!64 = !DILocation(line: 160, column: 5, scope: !62)
!65 = distinct !DISubprogram(name: "recommended_chunk_size", linkageName: "recommended_chunk_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 163, column: 31, scope: !65)
!67 = !DILocation(line: 164, column: 38, scope: !65)
!68 = !DILocation(line: 165, column: 38, scope: !65)
!69 = !DILocation(line: 166, column: 38, scope: !65)
!70 = !DILocation(line: 167, column: 37, scope: !65)
!71 = !DILocation(line: 168, column: 40, scope: !65)
!72 = !DILocation(line: 169, column: 5, scope: !65)
!73 = distinct !DISubprogram(name: "validate_alloc_config", linkageName: "validate_alloc_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 174, column: 9, scope: !73)
!75 = !DILocation(line: 177, column: 9, scope: !73)
!76 = !DILocation(line: 180, column: 9, scope: !73)
!77 = !DILocation(line: 183, column: 9, scope: !73)
!78 = !DILocation(line: 186, column: 9, scope: !73)
!79 = !DILocation(line: 190, column: 13, scope: !73)
!80 = !DILocation(line: 195, column: 13, scope: !73)
!81 = !DILocation(line: 200, column: 13, scope: !73)
!82 = !DILocation(line: 203, column: 5, scope: !73)
!83 = distinct !DISubprogram(name: "validate_arena_config", linkageName: "validate_arena_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 206, column: 33, scope: !83)
!85 = !DILocation(line: 207, column: 30, scope: !83)
!86 = !DILocation(line: 208, column: 31, scope: !83)
!87 = !DILocation(line: 209, column: 31, scope: !83)
!88 = !DILocation(line: 210, column: 5, scope: !83)
!89 = distinct !DISubprogram(name: "validate_platform_config", linkageName: "validate_platform_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 213, column: 36, scope: !89)
!91 = !DILocation(line: 214, column: 36, scope: !89)
!92 = !DILocation(line: 215, column: 29, scope: !89)
!93 = !DILocation(line: 217, column: 9, scope: !89)
!94 = !DILocation(line: 221, column: 13, scope: !89)
!95 = !DILocation(line: 229, column: 9, scope: !89)
!96 = !DILocation(line: 231, column: 5, scope: !89)
!97 = !DILocation(line: 227, column: 13, scope: !89)
!98 = distinct !DISubprogram(name: "validate_alloc_profile", linkageName: "validate_alloc_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100, !102, !103}
!100 = !DILocalVariable(name: "ac_err", scope: !98, file: !1, line: 234, type: !101)
!101 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!102 = !DILocalVariable(name: "ar_err", scope: !98, file: !1, line: 236, type: !101)
!103 = !DILocalVariable(name: "pc_err", scope: !98, file: !1, line: 238, type: !101)
!104 = !DILocation(line: 234, column: 5, scope: !98)
!105 = !DILocation(line: 234, scope: !98)
!106 = !DILocation(line: 235, column: 27, scope: !98)
!107 = !DILocation(line: 236, column: 5, scope: !98)
!108 = !DILocation(line: 236, scope: !98)
!109 = !DILocation(line: 237, column: 27, scope: !98)
!110 = !DILocation(line: 238, column: 5, scope: !98)
!111 = !DILocation(line: 238, scope: !98)
!112 = !DILocation(line: 239, column: 27, scope: !98)
!113 = !DILocation(line: 242, column: 9, scope: !98)
!114 = !DILocation(line: 245, column: 9, scope: !98)
!115 = !DILocation(line: 250, column: 13, scope: !98)
!116 = !DILocation(line: 253, column: 5, scope: !98)
!117 = distinct !DISubprogram(name: "profile_for_target", linkageName: "profile_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119}
!119 = !DILocalVariable(name: "profile", scope: !117, file: !1, line: 257, type: !101)
!120 = !DILocation(line: 257, column: 5, scope: !117)
!121 = !DILocation(line: 257, scope: !117)
!122 = !DILocation(line: 259, column: 45, scope: !117)
!123 = !DILocation(line: 260, column: 45, scope: !117)
!124 = !DILocation(line: 261, column: 43, scope: !117)
!125 = !DILocation(line: 262, column: 42, scope: !117)
!126 = !DILocation(line: 263, column: 44, scope: !117)
!127 = !DILocation(line: 264, column: 36, scope: !117)
!128 = !DILocation(line: 265, column: 37, scope: !117)
!129 = !DILocation(line: 266, column: 9, scope: !117)
!130 = !DILocation(line: 269, column: 45, scope: !117)
!131 = !DILocation(line: 270, column: 45, scope: !117)
!132 = !DILocation(line: 271, column: 43, scope: !117)
!133 = !DILocation(line: 272, column: 42, scope: !117)
!134 = !DILocation(line: 273, column: 44, scope: !117)
!135 = !DILocation(line: 274, column: 36, scope: !117)
!136 = !DILocation(line: 275, column: 37, scope: !117)
!137 = !DILocation(line: 276, column: 9, scope: !117)
!138 = !DILocation(line: 279, column: 45, scope: !117)
!139 = !DILocation(line: 280, column: 45, scope: !117)
!140 = !DILocation(line: 281, column: 43, scope: !117)
!141 = !DILocation(line: 282, column: 42, scope: !117)
!142 = !DILocation(line: 283, column: 44, scope: !117)
!143 = !DILocation(line: 284, column: 36, scope: !117)
!144 = !DILocation(line: 285, column: 36, scope: !117)
!145 = !DILocation(line: 286, column: 37, scope: !117)
!146 = !DILocation(line: 287, column: 41, scope: !117)
!147 = !DILocation(line: 288, column: 9, scope: !117)
!148 = !DILocation(line: 291, column: 45, scope: !117)
!149 = !DILocation(line: 292, column: 45, scope: !117)
!150 = !DILocation(line: 293, column: 43, scope: !117)
!151 = !DILocation(line: 294, column: 42, scope: !117)
!152 = !DILocation(line: 295, column: 44, scope: !117)
!153 = !DILocation(line: 296, column: 36, scope: !117)
!154 = !DILocation(line: 297, column: 36, scope: !117)
!155 = !DILocation(line: 298, column: 36, scope: !117)
!156 = !DILocation(line: 299, column: 37, scope: !117)
!157 = !DILocation(line: 300, column: 44, scope: !117)
!158 = !DILocation(line: 301, column: 41, scope: !117)
!159 = !DILocation(line: 302, column: 9, scope: !117)
!160 = !DILocation(line: 305, column: 45, scope: !117)
!161 = !DILocation(line: 306, column: 45, scope: !117)
!162 = !DILocation(line: 307, column: 9, scope: !117)
!163 = !DILocation(line: 310, column: 45, scope: !117)
!164 = !DILocation(line: 311, column: 45, scope: !117)
!165 = !DILocation(line: 312, column: 36, scope: !117)
!166 = !DILocation(line: 313, column: 9, scope: !117)
!167 = !DILocation(line: 315, column: 5, scope: !117)
!168 = distinct !DISubprogram(name: "emit_alloc_globals", linkageName: "emit_alloc_globals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171, !172, !173, !174, !175, !176, !177}
!170 = !DILocalVariable(name: "backend_id", scope: !168, file: !1, line: 319, type: !101)
!171 = !DILocalVariable(name: "growth_id", scope: !168, file: !1, line: 320, type: !101)
!172 = !DILocalVariable(name: "tc_val", scope: !168, file: !1, line: 321, type: !101)
!173 = !DILocalVariable(name: "hard_val", scope: !168, file: !1, line: 323, type: !101)
!174 = !DILocalVariable(name: "gp_val", scope: !168, file: !1, line: 325, type: !101)
!175 = !DILocalVariable(name: "lb", scope: !168, file: !1, line: 327, type: !101)
!176 = !DILocalVariable(name: "rb", scope: !168, file: !1, line: 328, type: !101)
!177 = !DILocalVariable(name: "out", scope: !168, file: !1, line: 329, type: !101)
!178 = !DILocation(line: 319, column: 5, scope: !168)
!179 = !DILocation(line: 319, scope: !168)
!180 = !DILocation(line: 320, column: 5, scope: !168)
!181 = !DILocation(line: 320, scope: !168)
!182 = !DILocation(line: 321, column: 5, scope: !168)
!183 = !DILocation(line: 321, scope: !168)
!184 = !DILocation(line: 322, column: 51, scope: !168)
!185 = !DILocation(line: 323, column: 5, scope: !168)
!186 = !DILocation(line: 323, scope: !168)
!187 = !DILocation(line: 324, column: 49, scope: !168)
!188 = !DILocation(line: 325, column: 5, scope: !168)
!189 = !DILocation(line: 325, scope: !168)
!190 = !DILocation(line: 326, column: 50, scope: !168)
!191 = !DILocation(line: 327, column: 5, scope: !168)
!192 = !DILocation(line: 327, scope: !168)
!193 = !DILocation(line: 328, column: 5, scope: !168)
!194 = !DILocation(line: 328, scope: !168)
!195 = !DILocation(line: 329, column: 5, scope: !168)
!196 = !DILocation(line: 329, scope: !168)
!197 = !DILocation(line: 330, column: 9, scope: !168)
!198 = !DILocation(line: 331, column: 9, scope: !168)
!199 = !DILocation(line: 332, column: 9, scope: !168)
!200 = !DILocation(line: 333, column: 9, scope: !168)
!201 = !DILocation(line: 334, column: 9, scope: !168)
!202 = !DILocation(line: 335, column: 9, scope: !168)
!203 = !DILocation(line: 336, column: 9, scope: !168)
!204 = !DILocation(line: 337, column: 9, scope: !168)
!205 = !DILocation(line: 338, column: 9, scope: !168)
!206 = !DILocation(line: 339, column: 9, scope: !168)
!207 = !DILocation(line: 340, column: 9, scope: !168)
!208 = !DILocation(line: 341, column: 9, scope: !168)
!209 = !DILocation(line: 342, column: 9, scope: !168)
!210 = !DILocation(line: 343, column: 9, scope: !168)
!211 = !DILocation(line: 344, column: 5, scope: !168)
