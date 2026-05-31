; ModuleID = 'bootstrap/stage2/src/runtime/alloc/multicore.vl'
source_filename = "bootstrap/stage2/src/runtime/alloc/multicore.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"core_local_only\00" }>
@.vstr.1 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"shared_with_lock\00" }>
@.vstr.2 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"shared_with_hw_sem\00" }>
@.vstr.3 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"hybrid_local_shared\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"write_back\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"write_through\00" }>
@.vstr.7 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"non_cacheable\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"spinlock\00" }>
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"hw_semaphore\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"sev_wfe\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stm32h7\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stm32wb\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"rp2040\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"esp32\00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"single_core\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stm32h7\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stm32wb\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"rp2040\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"esp32\00" }>
@.vstr.21 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"single_core\00" }>
@.vstr.22 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"multicore: num_cores must be > 0\00" }>
@.vstr.23 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"multicore: num_cores must be <= 8\00" }>
@.vstr.24 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"multicore: per_core_size must be > 0\00" }>
@.vstr.25 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"multicore: total_shared_size must be > 0\00" }>
@.vstr.26 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"multicore: per_core_size * num_cores exceeds total_shared_size\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"core_arena: core_id must be >= 0\00" }>
@.vstr.29 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"core_arena: core_id >= num_cores\00" }>
@.vstr.30 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"core_arena: size must be > 0\00" }>
@.vstr.31 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"core_arena: base + size overflows\00" }>
@.vstr.32 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"core_arena: SharedWithHwSem requires hw_semaphore_count > 0\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"dma_buffer: size must be > 0\00" }>
@.vstr.35 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"dma_buffer: base must be >= 0\00" }>
@.vstr.36 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"dma_buffer: owner_core must be >= 0\00" }>
@.vstr.37 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"dma_buffer: access_cores bitmask must be > 0\00" }>
@.vstr.38 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"dma_buffer: write_back cache not safe for DMA\00" }>
@.vstr.39 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"dma_buffer: base must be 32-byte aligned\00" }>
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stm32h7\00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stm32wb\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"rp2040\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"esp32\00" }>
@.vstr.45 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"single_core\00" }>

define i64 @CoreAllocStrategy.CoreLocalOnly() {
entry:
  ret i64 0
}

define i64 @CoreAllocStrategy.SharedWithLock() {
entry:
  ret i64 1
}

define i64 @CoreAllocStrategy.SharedWithHwSem() {
entry:
  ret i64 2
}

define i64 @CoreAllocStrategy.HybridLocalShared() {
entry:
  ret i64 3
}

define i64 @CachePolicy.CachePolicyNone() {
entry:
  ret i64 0
}

define i64 @CachePolicy.CachePolicyWriteBack() {
entry:
  ret i64 1
}

define i64 @CachePolicy.CachePolicyWriteThrough() {
entry:
  ret i64 2
}

define i64 @CachePolicy.CachePolicyNonCacheable() {
entry:
  ret i64 3
}

define i64 @SyncPrimitive.SyncNone() {
entry:
  ret i64 0
}

define i64 @SyncPrimitive.SyncSpinlock() {
entry:
  ret i64 1
}

define i64 @SyncPrimitive.SyncHwSemaphore() {
entry:
  ret i64 2
}

define i64 @SyncPrimitive.SyncSev() {
entry:
  ret i64 3
}

define i64 @CoreArenaConfig.__field_get_core_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %core_id = load i64, ptr %f.ptr, align 8
  ret i64 %core_id
}

define i64 @CoreArenaConfig.__field_set_core_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @CoreArenaConfig.__field_set_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @CoreArenaConfig.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_strategy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %strategy = load i64, ptr %f.ptr, align 8
  ret i64 %strategy
}

define i64 @CoreArenaConfig.__field_set_strategy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_cache_policy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %cache_policy = load i64, ptr %f.ptr, align 8
  ret i64 %cache_policy
}

define i64 @CoreArenaConfig.__field_set_cache_policy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_sync(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %sync = load i64, ptr %f.ptr, align 8
  ret i64 %sync
}

define i64 @CoreArenaConfig.__field_set_sync(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_is_tcm(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %is_tcm = load i64, ptr %f.ptr, align 8
  ret i64 %is_tcm
}

define i64 @CoreArenaConfig.__field_set_is_tcm(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_num_cores(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %num_cores = load i64, ptr %f.ptr, align 8
  ret i64 %num_cores
}

define i64 @MultiCoreConfig.__field_set_num_cores(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_total_shared_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %total_shared_size = load i64, ptr %f.ptr, align 8
  ret i64 %total_shared_size
}

define i64 @MultiCoreConfig.__field_set_total_shared_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_shared_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %shared_base = load i64, ptr %f.ptr, align 8
  ret i64 %shared_base
}

define i64 @MultiCoreConfig.__field_set_shared_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_per_core_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %per_core_size = load i64, ptr %f.ptr, align 8
  ret i64 %per_core_size
}

define i64 @MultiCoreConfig.__field_set_per_core_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_hw_semaphore_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %hw_semaphore_count = load i64, ptr %f.ptr, align 8
  ret i64 %hw_semaphore_count
}

define i64 @MultiCoreConfig.__field_set_hw_semaphore_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_cache_coherent(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %cache_coherent = load i64, ptr %f.ptr, align 8
  ret i64 %cache_coherent
}

define i64 @MultiCoreConfig.__field_set_cache_coherent(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_ipi_available(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %ipi_available = load i64, ptr %f.ptr, align 8
  ret i64 %ipi_available
}

define i64 @MultiCoreConfig.__field_set_ipi_available(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @DmaBufferConfig.__field_set_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @DmaBufferConfig.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_cache_policy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %cache_policy = load i64, ptr %f.ptr, align 8
  ret i64 %cache_policy
}

define i64 @DmaBufferConfig.__field_set_cache_policy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_owner_core(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %owner_core = load i64, ptr %f.ptr, align 8
  ret i64 %owner_core
}

define i64 @DmaBufferConfig.__field_set_owner_core(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_access_cores(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %access_cores = load i64, ptr %f.ptr, align 8
  ret i64 %access_cores
}

define i64 @DmaBufferConfig.__field_set_access_cores(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_core_arena_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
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

define i64 @new_multicore_config() !dbg !6 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 2, ptr %field, align 8, !dbg !7
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 131072, ptr %field1, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 536870912, ptr %field2, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 65536, ptr %field3, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 0, ptr %field4, align 8, !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !7
  store i64 0, ptr %field5, align 8, !dbg !7
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !7
  store i64 0, ptr %field6, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  ret i64 %struct.i64, !dbg !7
}

define i64 @new_dma_buffer_config() !dbg !8 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 0, ptr %field, align 8, !dbg !9
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 4096, ptr %field1, align 8, !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 3, ptr %field2, align 8, !dbg !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 0, ptr %field3, align 8, !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !9
  store i64 1, ptr %field4, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  ret i64 %struct.i64, !dbg !9
}

define i64 @strategy_name(i64 %0) !dbg !10 {
entry:
  %s = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %s, align 8, !dbg !9
  %s1 = load i64, ptr %s, align 8, !dbg !9, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %s1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 %match.val, !dbg !15

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !18

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !18
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !18

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !15
}

define i64 @cache_policy_name(i64 %0) !dbg !19 {
entry:
  %p = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %p, align 8, !dbg !15
  %p1 = load i64, ptr %p, align 8, !dbg !15, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %p1, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 0, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret i64 %match.val, !dbg !20

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !21

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !22

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !22
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !22

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !23

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !23
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !23

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !20
}

define i64 @sync_primitive_name(i64 %0) !dbg !24 {
entry:
  %s = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %s, align 8, !dbg !20
  %s1 = load i64, ptr %s, align 8, !dbg !20, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %s1, 255, !dbg !20
  %match.cmp = icmp eq i64 %tag, 0, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 %match.val, !dbg !25

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !28

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !28
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !28

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !25
}

define i64 @multicore_config_for_chip(i64 %0) !dbg !29 {
entry:
  %chip_name = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %chip_name, align 8, !dbg !25
  %chip_name1 = load i64, ptr %chip_name, align 8, !dbg !25, !tbaa !11
  %streq = call i64 @str_eq(i64 %chip_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !25
  %cond = trunc i64 %streq to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 2, ptr %field, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 524288, ptr %field2, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 805306368, ptr %field3, align 8, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 262144, ptr %field4, align 8, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 32, ptr %field5, align 8, !dbg !30
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !30
  store i64 0, ptr %field6, align 8, !dbg !30
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !30
  store i64 1, ptr %field7, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  ret i64 %struct.i64, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %chip_name8 = load i64, ptr %chip_name, align 8, !dbg !30, !tbaa !11
  %streq9 = call i64 @str_eq(i64 %chip_name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !30
  %cond10 = trunc i64 %streq9 to i1, !dbg !30
  br i1 %cond10, label %then11, label %else12, !dbg !30

then11:                                           ; preds = %merge
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 0, !dbg !31
  store i64 2, ptr %field15, align 8, !dbg !31
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 1, !dbg !31
  store i64 262144, ptr %field16, align 8, !dbg !31
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 2, !dbg !31
  store i64 536870912, ptr %field17, align 8, !dbg !31
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 3, !dbg !31
  store i64 131072, ptr %field18, align 8, !dbg !31
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 4, !dbg !31
  store i64 32, ptr %field19, align 8, !dbg !31
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 5, !dbg !31
  store i64 1, ptr %field20, align 8, !dbg !31
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 6, !dbg !31
  store i64 1, ptr %field21, align 8, !dbg !31
  %struct.i6422 = ptrtoint ptr %struct14 to i64, !dbg !31
  ret i64 %struct.i6422, !dbg !31

else12:                                           ; preds = %merge
  br label %merge13, !dbg !31

merge13:                                          ; preds = %else12
  %chip_name23 = load i64, ptr %chip_name, align 8, !dbg !31, !tbaa !11
  %streq24 = call i64 @str_eq(i64 %chip_name23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !31
  %cond25 = trunc i64 %streq24 to i1, !dbg !31
  br i1 %cond25, label %then26, label %else27, !dbg !31

then26:                                           ; preds = %merge13
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !32
  store i64 2, ptr %field30, align 8, !dbg !32
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !32
  store i64 270336, ptr %field31, align 8, !dbg !32
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !32
  store i64 536870912, ptr %field32, align 8, !dbg !32
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !32
  store i64 131072, ptr %field33, align 8, !dbg !32
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 4, !dbg !32
  store i64 0, ptr %field34, align 8, !dbg !32
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 5, !dbg !32
  store i64 1, ptr %field35, align 8, !dbg !32
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 6, !dbg !32
  store i64 1, ptr %field36, align 8, !dbg !32
  %struct.i6437 = ptrtoint ptr %struct29 to i64, !dbg !32
  ret i64 %struct.i6437, !dbg !32

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !32

merge28:                                          ; preds = %else27
  %chip_name38 = load i64, ptr %chip_name, align 8, !dbg !32, !tbaa !11
  %streq39 = call i64 @str_eq(i64 %chip_name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !32
  %cond40 = trunc i64 %streq39 to i1, !dbg !32
  br i1 %cond40, label %then41, label %else42, !dbg !32

then41:                                           ; preds = %merge28
  %struct44 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 0, !dbg !33
  store i64 2, ptr %field45, align 8, !dbg !33
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 1, !dbg !33
  store i64 532480, ptr %field46, align 8, !dbg !33
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 2, !dbg !33
  store i64 1073414144, ptr %field47, align 8, !dbg !33
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 3, !dbg !33
  store i64 262144, ptr %field48, align 8, !dbg !33
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 4, !dbg !33
  store i64 0, ptr %field49, align 8, !dbg !33
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 5, !dbg !33
  store i64 0, ptr %field50, align 8, !dbg !33
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 6, !dbg !33
  store i64 0, ptr %field51, align 8, !dbg !33
  %struct.i6452 = ptrtoint ptr %struct44 to i64, !dbg !33
  ret i64 %struct.i6452, !dbg !33

else42:                                           ; preds = %merge28
  br label %merge43, !dbg !33

merge43:                                          ; preds = %else42
  %chip_name53 = load i64, ptr %chip_name, align 8, !dbg !33, !tbaa !11
  %streq54 = call i64 @str_eq(i64 %chip_name53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !33
  %cond55 = trunc i64 %streq54 to i1, !dbg !33
  br i1 %cond55, label %then56, label %else57, !dbg !33

then56:                                           ; preds = %merge43
  %struct59 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 0, !dbg !34
  store i64 1, ptr %field60, align 8, !dbg !34
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 1, !dbg !34
  store i64 131072, ptr %field61, align 8, !dbg !34
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 2, !dbg !34
  store i64 536870912, ptr %field62, align 8, !dbg !34
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 3, !dbg !34
  store i64 131072, ptr %field63, align 8, !dbg !34
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 4, !dbg !34
  store i64 0, ptr %field64, align 8, !dbg !34
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 5, !dbg !34
  store i64 1, ptr %field65, align 8, !dbg !34
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 6, !dbg !34
  store i64 0, ptr %field66, align 8, !dbg !34
  %struct.i6467 = ptrtoint ptr %struct59 to i64, !dbg !34
  ret i64 %struct.i6467, !dbg !34

else57:                                           ; preds = %merge43
  br label %merge58, !dbg !34

merge58:                                          ; preds = %else57
  %call = call i64 @new_multicore_config(), !dbg !35
  ret i64 %call, !dbg !35
}

declare i64 @str_eq(i64, i64)

define i64 @core_config_for_chip(i64 %0, i64 %1) !dbg !36 {
entry:
  %chip = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %chip, align 8, !dbg !35
  %core_id = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %core_id, align 8, !dbg !35
  %chip1 = load i64, ptr %chip, align 8, !dbg !35, !tbaa !11
  %streq = call i64 @str_eq(i64 %chip1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !35
  %cond = trunc i64 %streq to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %core_id2 = load i64, ptr %core_id, align 8, !dbg !35, !tbaa !11
  %eq = icmp eq i64 %core_id2, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond3, label %then4, label %else5, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %chip22 = load i64, ptr %chip, align 8, !dbg !37, !tbaa !11
  %streq23 = call i64 @str_eq(i64 %chip22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !37
  %cond24 = trunc i64 %streq23 to i1, !dbg !37
  br i1 %cond24, label %then25, label %else26, !dbg !37

then4:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 0, ptr %field, align 8, !dbg !38
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 603979776, ptr %field7, align 8, !dbg !38
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !38
  store i64 524288, ptr %field8, align 8, !dbg !38
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !38
  store i64 3, ptr %field9, align 8, !dbg !38
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !38
  store i64 1, ptr %field10, align 8, !dbg !38
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !38
  store i64 2, ptr %field11, align 8, !dbg !38
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !38
  store i64 0, ptr %field12, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  ret i64 %struct.i64, !dbg !38

else5:                                            ; preds = %then
  br label %merge6, !dbg !38

merge6:                                           ; preds = %else5
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !37
  store i64 1, ptr %field14, align 8, !dbg !37
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !37
  store i64 268435456, ptr %field15, align 8, !dbg !37
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !37
  store i64 131072, ptr %field16, align 8, !dbg !37
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 3, !dbg !37
  store i64 2, ptr %field17, align 8, !dbg !37
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 4, !dbg !37
  store i64 0, ptr %field18, align 8, !dbg !37
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 5, !dbg !37
  store i64 2, ptr %field19, align 8, !dbg !37
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 6, !dbg !37
  store i64 0, ptr %field20, align 8, !dbg !37
  %struct.i6421 = ptrtoint ptr %struct13 to i64, !dbg !37
  ret i64 %struct.i6421, !dbg !37

then25:                                           ; preds = %merge
  %core_id28 = load i64, ptr %core_id, align 8, !dbg !37, !tbaa !11
  %eq29 = icmp eq i64 %core_id28, 0, !dbg !37
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !37
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !37
  br i1 %cond31, label %then32, label %else33, !dbg !37

else26:                                           ; preds = %merge
  br label %merge27, !dbg !39

merge27:                                          ; preds = %else26
  %chip53 = load i64, ptr %chip, align 8, !dbg !39, !tbaa !11
  %streq54 = call i64 @str_eq(i64 %chip53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !39
  %cond55 = trunc i64 %streq54 to i1, !dbg !39
  br i1 %cond55, label %then56, label %else57, !dbg !39

then32:                                           ; preds = %then25
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !40
  store i64 0, ptr %field36, align 8, !dbg !40
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !40
  store i64 536870912, ptr %field37, align 8, !dbg !40
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 2, !dbg !40
  store i64 196608, ptr %field38, align 8, !dbg !40
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 3, !dbg !40
  store i64 2, ptr %field39, align 8, !dbg !40
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 4, !dbg !40
  store i64 1, ptr %field40, align 8, !dbg !40
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 5, !dbg !40
  store i64 2, ptr %field41, align 8, !dbg !40
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 6, !dbg !40
  store i64 0, ptr %field42, align 8, !dbg !40
  %struct.i6443 = ptrtoint ptr %struct35 to i64, !dbg !40
  ret i64 %struct.i6443, !dbg !40

else33:                                           ; preds = %then25
  br label %merge34, !dbg !40

merge34:                                          ; preds = %else33
  %struct44 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 0, !dbg !39
  store i64 1, ptr %field45, align 8, !dbg !39
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 1, !dbg !39
  store i64 536997888, ptr %field46, align 8, !dbg !39
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 2, !dbg !39
  store i64 65536, ptr %field47, align 8, !dbg !39
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 3, !dbg !39
  store i64 2, ptr %field48, align 8, !dbg !39
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 4, !dbg !39
  store i64 1, ptr %field49, align 8, !dbg !39
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 5, !dbg !39
  store i64 2, ptr %field50, align 8, !dbg !39
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct44, i32 0, i32 6, !dbg !39
  store i64 0, ptr %field51, align 8, !dbg !39
  %struct.i6452 = ptrtoint ptr %struct44 to i64, !dbg !39
  ret i64 %struct.i6452, !dbg !39

then56:                                           ; preds = %merge27
  %struct59 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %core_id60 = load i64, ptr %core_id, align 8, !dbg !41, !tbaa !11
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 0, !dbg !41
  store i64 %core_id60, ptr %field61, align 8, !dbg !41
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 1, !dbg !41
  store i64 536870912, ptr %field62, align 8, !dbg !41
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 2, !dbg !41
  store i64 131072, ptr %field63, align 8, !dbg !41
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 3, !dbg !41
  store i64 0, ptr %field64, align 8, !dbg !41
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 4, !dbg !41
  store i64 0, ptr %field65, align 8, !dbg !41
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 5, !dbg !41
  store i64 1, ptr %field66, align 8, !dbg !41
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 6, !dbg !41
  store i64 0, ptr %field67, align 8, !dbg !41
  %struct.i6468 = ptrtoint ptr %struct59 to i64, !dbg !41
  ret i64 %struct.i6468, !dbg !41

else57:                                           ; preds = %merge27
  br label %merge58, !dbg !41

merge58:                                          ; preds = %else57
  %chip69 = load i64, ptr %chip, align 8, !dbg !41, !tbaa !11
  %streq70 = call i64 @str_eq(i64 %chip69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !41
  %cond71 = trunc i64 %streq70 to i1, !dbg !41
  br i1 %cond71, label %then72, label %else73, !dbg !41

then72:                                           ; preds = %merge58
  %core_id75 = load i64, ptr %core_id, align 8, !dbg !41, !tbaa !11
  %eq76 = icmp eq i64 %core_id75, 0, !dbg !41
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !41
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !41
  br i1 %cond78, label %then79, label %else80, !dbg !41

else73:                                           ; preds = %merge58
  br label %merge74, !dbg !42

merge74:                                          ; preds = %else73
  %chip100 = load i64, ptr %chip, align 8, !dbg !42, !tbaa !11
  %streq101 = call i64 @str_eq(i64 %chip100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !42
  %cond102 = trunc i64 %streq101 to i1, !dbg !42
  br i1 %cond102, label %then103, label %else104, !dbg !42

then79:                                           ; preds = %then72
  %struct82 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 0, !dbg !43
  store i64 0, ptr %field83, align 8, !dbg !43
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 1, !dbg !43
  store i64 1073414144, ptr %field84, align 8, !dbg !43
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 2, !dbg !43
  store i64 266240, ptr %field85, align 8, !dbg !43
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 3, !dbg !43
  store i64 0, ptr %field86, align 8, !dbg !43
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 4, !dbg !43
  store i64 0, ptr %field87, align 8, !dbg !43
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 5, !dbg !43
  store i64 1, ptr %field88, align 8, !dbg !43
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 6, !dbg !43
  store i64 0, ptr %field89, align 8, !dbg !43
  %struct.i6490 = ptrtoint ptr %struct82 to i64, !dbg !43
  ret i64 %struct.i6490, !dbg !43

else80:                                           ; preds = %then72
  br label %merge81, !dbg !43

merge81:                                          ; preds = %else80
  %struct91 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 0, !dbg !42
  store i64 1, ptr %field92, align 8, !dbg !42
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 1, !dbg !42
  store i64 1073680384, ptr %field93, align 8, !dbg !42
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 2, !dbg !42
  store i64 266240, ptr %field94, align 8, !dbg !42
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 3, !dbg !42
  store i64 0, ptr %field95, align 8, !dbg !42
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 4, !dbg !42
  store i64 0, ptr %field96, align 8, !dbg !42
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 5, !dbg !42
  store i64 1, ptr %field97, align 8, !dbg !42
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 6, !dbg !42
  store i64 0, ptr %field98, align 8, !dbg !42
  %struct.i6499 = ptrtoint ptr %struct91 to i64, !dbg !42
  ret i64 %struct.i6499, !dbg !42

then103:                                          ; preds = %merge74
  %struct106 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 0, !dbg !44
  store i64 0, ptr %field107, align 8, !dbg !44
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 1, !dbg !44
  store i64 536870912, ptr %field108, align 8, !dbg !44
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 2, !dbg !44
  store i64 131072, ptr %field109, align 8, !dbg !44
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 3, !dbg !44
  store i64 0, ptr %field110, align 8, !dbg !44
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 4, !dbg !44
  store i64 0, ptr %field111, align 8, !dbg !44
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 5, !dbg !44
  store i64 0, ptr %field112, align 8, !dbg !44
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 6, !dbg !44
  store i64 0, ptr %field113, align 8, !dbg !44
  %struct.i64114 = ptrtoint ptr %struct106 to i64, !dbg !44
  ret i64 %struct.i64114, !dbg !44

else104:                                          ; preds = %merge74
  br label %merge105, !dbg !44

merge105:                                         ; preds = %else104
  %call = call i64 @new_core_arena_config(), !dbg !45
  ret i64 %call, !dbg !45
}

define i64 @validate_multicore_config(i64 %0) !dbg !46 {
entry:
  %config = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %config, align 8, !dbg !45
  %config1 = load i64, ptr %config, align 8, !dbg !45, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %num_cores = load i64, ptr %field, align 8, !dbg !45
  %le = icmp sle i64 %num_cores, 0, !dbg !45
  %le.i64 = zext i1 %le to i64, !dbg !45
  %cond = trunc i64 %le.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !47, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !47
  %num_cores5 = load i64, ptr %field4, align 8, !dbg !47
  %gt = icmp sgt i64 %num_cores5, 8, !dbg !47
  %gt.i64 = zext i1 %gt to i64, !dbg !47
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !47
  br i1 %cond6, label %then7, label %else8, !dbg !47

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !48

else8:                                            ; preds = %merge
  br label %merge9, !dbg !48

merge9:                                           ; preds = %else8
  %config10 = load i64, ptr %config, align 8, !dbg !48, !tbaa !11
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !48
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !48
  %per_core_size = load i64, ptr %field12, align 8, !dbg !48
  %le13 = icmp sle i64 %per_core_size, 0, !dbg !48
  %le.i6414 = zext i1 %le13 to i64, !dbg !48
  %cond15 = trunc i64 %le.i6414 to i1, !dbg !48
  br i1 %cond15, label %then16, label %else17, !dbg !48

then16:                                           ; preds = %merge9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !49

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !49

merge18:                                          ; preds = %else17
  %config19 = load i64, ptr %config, align 8, !dbg !49, !tbaa !11
  %s.ptr20 = inttoptr i64 %config19 to ptr, !dbg !49
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !49
  %total_shared_size = load i64, ptr %field21, align 8, !dbg !49
  %le22 = icmp sle i64 %total_shared_size, 0, !dbg !49
  %le.i6423 = zext i1 %le22 to i64, !dbg !49
  %cond24 = trunc i64 %le.i6423 to i1, !dbg !49
  br i1 %cond24, label %then25, label %else26, !dbg !49

then25:                                           ; preds = %merge18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !50

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !50

merge27:                                          ; preds = %else26
  %config28 = load i64, ptr %config, align 8, !dbg !50, !tbaa !11
  %s.ptr29 = inttoptr i64 %config28 to ptr, !dbg !50
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !50
  %per_core_size31 = load i64, ptr %field30, align 8, !dbg !50
  %config32 = load i64, ptr %config, align 8, !dbg !50, !tbaa !11
  %s.ptr33 = inttoptr i64 %config32 to ptr, !dbg !50
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !50
  %total_shared_size35 = load i64, ptr %field34, align 8, !dbg !50
  %config36 = load i64, ptr %config, align 8, !dbg !50, !tbaa !11
  %s.ptr37 = inttoptr i64 %config36 to ptr, !dbg !50
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !50
  %num_cores39 = load i64, ptr %field38, align 8, !dbg !50
  %div = sdiv i64 %total_shared_size35, %num_cores39, !dbg !50
  %gt40 = icmp sgt i64 %per_core_size31, %div, !dbg !50
  %gt.i6441 = zext i1 %gt40 to i64, !dbg !50
  %cond42 = trunc i64 %gt.i6441 to i1, !dbg !50
  br i1 %cond42, label %then43, label %else44, !dbg !50

then43:                                           ; preds = %merge27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !51

else44:                                           ; preds = %merge27
  br label %merge45, !dbg !51

merge45:                                          ; preds = %else44
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !52
}

define i64 @validate_core_arena(i64 %0, i64 %1) !dbg !53 {
entry:
  %core = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %core, align 8, !dbg !52
  %multi = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %multi, align 8, !dbg !52
  %core1 = load i64, ptr %core, align 8, !dbg !52, !tbaa !11
  %s.ptr = inttoptr i64 %core1 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !52
  %core_id = load i64, ptr %field, align 8, !dbg !52
  %lt = icmp slt i64 %core_id, 0, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %core2 = load i64, ptr %core, align 8, !dbg !54, !tbaa !11
  %s.ptr3 = inttoptr i64 %core2 to ptr, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !54
  %core_id5 = load i64, ptr %field4, align 8, !dbg !54
  %multi6 = load i64, ptr %multi, align 8, !dbg !54, !tbaa !11
  %s.ptr7 = inttoptr i64 %multi6 to ptr, !dbg !54
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !54
  %num_cores = load i64, ptr %field8, align 8, !dbg !54
  %ge = icmp sge i64 %core_id5, %num_cores, !dbg !54
  %ge.i64 = zext i1 %ge to i64, !dbg !54
  %cond9 = trunc i64 %ge.i64 to i1, !dbg !54
  br i1 %cond9, label %then10, label %else11, !dbg !54

then10:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !55

else11:                                           ; preds = %merge
  br label %merge12, !dbg !55

merge12:                                          ; preds = %else11
  %core13 = load i64, ptr %core, align 8, !dbg !55, !tbaa !11
  %s.ptr14 = inttoptr i64 %core13 to ptr, !dbg !55
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !55
  %size = load i64, ptr %field15, align 8, !dbg !55
  %le = icmp sle i64 %size, 0, !dbg !55
  %le.i64 = zext i1 %le to i64, !dbg !55
  %cond16 = trunc i64 %le.i64 to i1, !dbg !55
  br i1 %cond16, label %then17, label %else18, !dbg !55

then17:                                           ; preds = %merge12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !56

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !56

merge19:                                          ; preds = %else18
  %core20 = load i64, ptr %core, align 8, !dbg !56, !tbaa !11
  %s.ptr21 = inttoptr i64 %core20 to ptr, !dbg !56
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !56
  %size23 = load i64, ptr %field22, align 8, !dbg !56
  %core24 = load i64, ptr %core, align 8, !dbg !56, !tbaa !11
  %s.ptr25 = inttoptr i64 %core24 to ptr, !dbg !56
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !56
  %base = load i64, ptr %field26, align 8, !dbg !56
  %sub = sub i64 9223372036854775807, %base, !dbg !56
  %gt = icmp sgt i64 %size23, %sub, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  %cond27 = trunc i64 %gt.i64 to i1, !dbg !56
  br i1 %cond27, label %then28, label %else29, !dbg !56

then28:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !57

else29:                                           ; preds = %merge19
  br label %merge30, !dbg !57

merge30:                                          ; preds = %else29
  %core31 = load i64, ptr %core, align 8, !dbg !57, !tbaa !11
  %s.ptr32 = inttoptr i64 %core31 to ptr, !dbg !57
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !57
  %strategy = load i64, ptr %field33, align 8, !dbg !57
  %match.res = alloca i64, align 8, !dbg !57
  store i64 0, ptr %match.res, align 8, !dbg !57
  %tag = and i64 %strategy, 255, !dbg !57
  %match.cmp = icmp eq i64 %tag, 2, !dbg !57
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !57

match.end:                                        ; preds = %match.arm49, %match.next48, %match.arm46, %match.arm43, %merge42
  %match.val = load i64, ptr %match.res, align 8, !dbg !58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !59

match.arm:                                        ; preds = %merge30
  %multi34 = load i64, ptr %multi, align 8, !dbg !57, !tbaa !11
  %s.ptr35 = inttoptr i64 %multi34 to ptr, !dbg !57
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 4, !dbg !57
  %hw_semaphore_count = load i64, ptr %field36, align 8, !dbg !57
  %le37 = icmp sle i64 %hw_semaphore_count, 0, !dbg !57
  %le.i6438 = zext i1 %le37 to i64, !dbg !57
  %cond39 = trunc i64 %le.i6438 to i1, !dbg !57
  br i1 %cond39, label %then40, label %else41, !dbg !57

match.next:                                       ; preds = %merge30
  %match.cmp44 = icmp eq i64 %tag, 0, !dbg !58
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !58

then40:                                           ; preds = %match.arm
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !58

else41:                                           ; preds = %match.arm
  br label %merge42, !dbg !58

merge42:                                          ; preds = %else41
  store i64 0, ptr %match.res, align 8, !dbg !58
  br label %match.end, !dbg !58

match.arm43:                                      ; preds = %match.next
  br label %match.end, !dbg !58

match.next45:                                     ; preds = %match.next
  %match.cmp47 = icmp eq i64 %tag, 1, !dbg !58
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !58

match.arm46:                                      ; preds = %match.next45
  br label %match.end, !dbg !58

match.next48:                                     ; preds = %match.next45
  %match.cmp50 = icmp eq i64 %tag, 3, !dbg !58
  br i1 %match.cmp50, label %match.arm49, label %match.end, !dbg !58

match.arm49:                                      ; preds = %match.next48
  br label %match.end, !dbg !58
}

define i64 @validate_dma_buffer(i64 %0) !dbg !60 {
entry:
  %buf = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %buf, align 8, !dbg !59
  %buf1 = load i64, ptr %buf, align 8, !dbg !59, !tbaa !11
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !59
  %size = load i64, ptr %field, align 8, !dbg !59
  %le = icmp sle i64 %size, 0, !dbg !59
  %le.i64 = zext i1 %le to i64, !dbg !59
  %cond = trunc i64 %le.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !64, !tbaa !11
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !64
  %base = load i64, ptr %field4, align 8, !dbg !64
  %lt = icmp slt i64 %base, 0, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond5, label %then6, label %else7, !dbg !64

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !65

else7:                                            ; preds = %merge
  br label %merge8, !dbg !65

merge8:                                           ; preds = %else7
  %buf9 = load i64, ptr %buf, align 8, !dbg !65, !tbaa !11
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !65
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !65
  %owner_core = load i64, ptr %field11, align 8, !dbg !65
  %lt12 = icmp slt i64 %owner_core, 0, !dbg !65
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !65
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !65
  br i1 %cond14, label %then15, label %else16, !dbg !65

then15:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !66

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !66

merge17:                                          ; preds = %else16
  %buf18 = load i64, ptr %buf, align 8, !dbg !66, !tbaa !11
  %s.ptr19 = inttoptr i64 %buf18 to ptr, !dbg !66
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !66
  %access_cores = load i64, ptr %field20, align 8, !dbg !66
  %le21 = icmp sle i64 %access_cores, 0, !dbg !66
  %le.i6422 = zext i1 %le21 to i64, !dbg !66
  %cond23 = trunc i64 %le.i6422 to i1, !dbg !66
  br i1 %cond23, label %then24, label %else25, !dbg !66

then24:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !67

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !67

merge26:                                          ; preds = %else25
  %buf27 = load i64, ptr %buf, align 8, !dbg !67, !tbaa !11
  %s.ptr28 = inttoptr i64 %buf27 to ptr, !dbg !67
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !67
  %cache_policy = load i64, ptr %field29, align 8, !dbg !67
  %match.res = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res, align 8, !dbg !67
  %tag = and i64 %cache_policy, 255, !dbg !67
  %match.cmp = icmp eq i64 %tag, 1, !dbg !67
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !67

match.end:                                        ; preds = %match.arm36, %match.next35, %match.arm33, %match.arm30
  %match.val = load i64, ptr %match.res, align 8, !dbg !68
  %buf38 = load i64, ptr %buf, align 8, !dbg !69, !tbaa !11
  %s.ptr39 = inttoptr i64 %buf38 to ptr, !dbg !69
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !69
  %base41 = load i64, ptr %field40, align 8, !dbg !69
  %buf42 = load i64, ptr %buf, align 8, !dbg !69, !tbaa !11
  %s.ptr43 = inttoptr i64 %buf42 to ptr, !dbg !69
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !69
  %base45 = load i64, ptr %field44, align 8, !dbg !69
  %div = sdiv i64 %base45, 32, !dbg !69
  %mul = mul i64 %div, 32, !dbg !69
  %sub = sub i64 %base41, %mul, !dbg !69
  %remainder = alloca i64, align 8, !dbg !69
  store i64 %sub, ptr %remainder, align 8, !dbg !69
    #dbg_declare(ptr %remainder, !62, !DIExpression(), !70)
  %gt = icmp sgt i64 %sub, 0, !dbg !69
  %gt.i64 = zext i1 %gt to i64, !dbg !69
  %cond46 = trunc i64 %gt.i64 to i1, !dbg !69
  br i1 %cond46, label %then47, label %else48, !dbg !69

match.arm:                                        ; preds = %merge26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !68

match.next:                                       ; preds = %merge26
  %match.cmp31 = icmp eq i64 %tag, 0, !dbg !68
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !68

match.arm30:                                      ; preds = %match.next
  br label %match.end, !dbg !68

match.next32:                                     ; preds = %match.next
  %match.cmp34 = icmp eq i64 %tag, 2, !dbg !68
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !68

match.arm33:                                      ; preds = %match.next32
  br label %match.end, !dbg !68

match.next35:                                     ; preds = %match.next32
  %match.cmp37 = icmp eq i64 %tag, 3, !dbg !68
  br i1 %match.cmp37, label %match.arm36, label %match.end, !dbg !68

match.arm36:                                      ; preds = %match.next35
  br label %match.end, !dbg !68

then47:                                           ; preds = %match.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !71

else48:                                           ; preds = %match.end
  br label %merge49, !dbg !71

merge49:                                          ; preds = %else48
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !72
}

define i64 @recommended_strategy(i64 %0) !dbg !73 {
entry:
  %config = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %config, align 8, !dbg !72
  %config1 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %num_cores = load i64, ptr %field, align 8, !dbg !72
  %le = icmp sle i64 %num_cores, 1, !dbg !72
  %le.i64 = zext i1 %le to i64, !dbg !72
  %cond = trunc i64 %le.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret i64 0, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !74, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !74
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !74
  %hw_semaphore_count = load i64, ptr %field4, align 8, !dbg !74
  %gt = icmp sgt i64 %hw_semaphore_count, 0, !dbg !74
  %gt.i64 = zext i1 %gt to i64, !dbg !74
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !74
  br i1 %cond5, label %then6, label %else7, !dbg !74

then6:                                            ; preds = %merge
  ret i64 2, !dbg !75

else7:                                            ; preds = %merge
  br label %merge8, !dbg !75

merge8:                                           ; preds = %else7
  %config9 = load i64, ptr %config, align 8, !dbg !75, !tbaa !11
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !75
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !75
  %cache_coherent = load i64, ptr %field11, align 8, !dbg !75
  %cond12 = trunc i64 %cache_coherent to i1, !dbg !75
  br i1 %cond12, label %then13, label %else14, !dbg !75

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !76

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !76

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !77
}

define i64 @recommended_sync(i64 %0) !dbg !78 {
entry:
  %config = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %config, align 8, !dbg !77
  %config1 = load i64, ptr %config, align 8, !dbg !77, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %num_cores = load i64, ptr %field, align 8, !dbg !77
  %le = icmp sle i64 %num_cores, 1, !dbg !77
  %le.i64 = zext i1 %le to i64, !dbg !77
  %cond = trunc i64 %le.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 0, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !79, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !79
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !79
  %hw_semaphore_count = load i64, ptr %field4, align 8, !dbg !79
  %gt = icmp sgt i64 %hw_semaphore_count, 0, !dbg !79
  %gt.i64 = zext i1 %gt to i64, !dbg !79
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !79
  br i1 %cond5, label %then6, label %else7, !dbg !79

then6:                                            ; preds = %merge
  ret i64 2, !dbg !80

else7:                                            ; preds = %merge
  br label %merge8, !dbg !80

merge8:                                           ; preds = %else7
  %config9 = load i64, ptr %config, align 8, !dbg !80, !tbaa !11
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !80
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !80
  %ipi_available = load i64, ptr %field11, align 8, !dbg !80
  %cond12 = trunc i64 %ipi_available to i1, !dbg !80
  br i1 %cond12, label %then13, label %else14, !dbg !80

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !81

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !81

merge15:                                          ; preds = %else14
  ret i64 1, !dbg !82
}

define i64 @total_memory_usage(i64 %0) !dbg !83 {
entry:
  %config = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %config, align 8, !dbg !82
  %config1 = load i64, ptr %config, align 8, !dbg !84, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !84
  %per_core_size = load i64, ptr %field, align 8, !dbg !84
  %config2 = load i64, ptr %config, align 8, !dbg !84, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !84
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !84
  %num_cores = load i64, ptr %field4, align 8, !dbg !84
  %mul = mul i64 %per_core_size, %num_cores, !dbg !84
  ret i64 %mul, !dbg !84
}

define i64 @cache_line_size(i64 %0) !dbg !85 {
entry:
  %chip_name = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %chip_name, align 8, !dbg !84
  %chip_name1 = load i64, ptr %chip_name, align 8, !dbg !84, !tbaa !11
  %streq = call i64 @str_eq(i64 %chip_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !84
  %cond = trunc i64 %streq to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret i64 32, !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %chip_name2 = load i64, ptr %chip_name, align 8, !dbg !86, !tbaa !11
  %streq3 = call i64 @str_eq(i64 %chip_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !86
  %cond4 = trunc i64 %streq3 to i1, !dbg !86
  br i1 %cond4, label %then5, label %else6, !dbg !86

then5:                                            ; preds = %merge
  ret i64 0, !dbg !87

else6:                                            ; preds = %merge
  br label %merge7, !dbg !87

merge7:                                           ; preds = %else6
  %chip_name8 = load i64, ptr %chip_name, align 8, !dbg !87, !tbaa !11
  %streq9 = call i64 @str_eq(i64 %chip_name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !87
  %cond10 = trunc i64 %streq9 to i1, !dbg !87
  br i1 %cond10, label %then11, label %else12, !dbg !87

then11:                                           ; preds = %merge7
  ret i64 0, !dbg !88

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !88

merge13:                                          ; preds = %else12
  %chip_name14 = load i64, ptr %chip_name, align 8, !dbg !88, !tbaa !11
  %streq15 = call i64 @str_eq(i64 %chip_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !88
  %cond16 = trunc i64 %streq15 to i1, !dbg !88
  br i1 %cond16, label %then17, label %else18, !dbg !88

then17:                                           ; preds = %merge13
  ret i64 32, !dbg !89

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !89

merge19:                                          ; preds = %else18
  %chip_name20 = load i64, ptr %chip_name, align 8, !dbg !89, !tbaa !11
  %streq21 = call i64 @str_eq(i64 %chip_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !89
  %cond22 = trunc i64 %streq21 to i1, !dbg !89
  br i1 %cond22, label %then23, label %else24, !dbg !89

then23:                                           ; preds = %merge19
  ret i64 0, !dbg !90

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !90

merge25:                                          ; preds = %else24
  ret i64 0, !dbg !91
}

define i64 @needs_cache_maintenance(i64 %0) !dbg !92 {
entry:
  %core = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %core, align 8, !dbg !91
  %core1 = load i64, ptr %core, align 8, !dbg !91, !tbaa !11
  %s.ptr = inttoptr i64 %core1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !91
  %cache_policy = load i64, ptr %field, align 8, !dbg !91
  %match.res = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res, align 8, !dbg !91
  %tag = and i64 %cache_policy, 255, !dbg !91
  %match.cmp = icmp eq i64 %tag, 1, !dbg !91
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !91

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !93
  ret i64 %match.val, !dbg !93

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !94

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !94
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !94

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !95

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !95
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !95

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !96

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !96
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !96

match.arm8:                                       ; preds = %match.next7
  ret i64 0, !dbg !93
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/alloc/multicore.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_core_arena_config", linkageName: "new_core_arena_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 63, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "new_multicore_config", linkageName: "new_multicore_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 75, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "new_dma_buffer_config", linkageName: "new_dma_buffer_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 87, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "strategy_name", linkageName: "strategy_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 103, column: 50, scope: !10)
!16 = !DILocation(line: 100, column: 46, scope: !10)
!17 = !DILocation(line: 101, column: 47, scope: !10)
!18 = !DILocation(line: 102, column: 48, scope: !10)
!19 = distinct !DISubprogram(name: "cache_policy_name", linkageName: "cache_policy_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 112, column: 50, scope: !19)
!21 = !DILocation(line: 109, column: 42, scope: !19)
!22 = !DILocation(line: 110, column: 47, scope: !19)
!23 = !DILocation(line: 111, column: 50, scope: !19)
!24 = distinct !DISubprogram(name: "sync_primitive_name", linkageName: "sync_primitive_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 121, column: 36, scope: !24)
!26 = !DILocation(line: 118, column: 37, scope: !24)
!27 = !DILocation(line: 119, column: 41, scope: !24)
!28 = !DILocation(line: 120, column: 44, scope: !24)
!29 = distinct !DISubprogram(name: "multicore_config_for_chip", linkageName: "multicore_config_for_chip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 129, column: 9, scope: !29)
!31 = !DILocation(line: 140, column: 9, scope: !29)
!32 = !DILocation(line: 151, column: 9, scope: !29)
!33 = !DILocation(line: 162, column: 9, scope: !29)
!34 = !DILocation(line: 173, column: 9, scope: !29)
!35 = !DILocation(line: 183, column: 5, scope: !29)
!36 = distinct !DISubprogram(name: "core_config_for_chip", linkageName: "core_config_for_chip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 199, column: 9, scope: !36)
!38 = !DILocation(line: 189, column: 13, scope: !36)
!39 = !DILocation(line: 213, column: 9, scope: !36)
!40 = !DILocation(line: 211, column: 13, scope: !36)
!41 = !DILocation(line: 216, column: 9, scope: !36)
!42 = !DILocation(line: 227, column: 9, scope: !36)
!43 = !DILocation(line: 225, column: 13, scope: !36)
!44 = !DILocation(line: 230, column: 9, scope: !36)
!45 = !DILocation(line: 237, column: 5, scope: !36)
!46 = distinct !DISubprogram(name: "validate_multicore_config", linkageName: "validate_multicore_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 244, column: 9, scope: !46)
!48 = !DILocation(line: 247, column: 9, scope: !46)
!49 = !DILocation(line: 250, column: 9, scope: !46)
!50 = !DILocation(line: 253, column: 9, scope: !46)
!51 = !DILocation(line: 256, column: 9, scope: !46)
!52 = !DILocation(line: 258, column: 5, scope: !46)
!53 = distinct !DISubprogram(name: "validate_core_arena", linkageName: "validate_core_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 263, column: 9, scope: !53)
!55 = !DILocation(line: 266, column: 9, scope: !53)
!56 = !DILocation(line: 269, column: 9, scope: !53)
!57 = !DILocation(line: 272, column: 9, scope: !53)
!58 = !DILocation(line: 277, column: 17, scope: !53)
!59 = !DILocation(line: 284, column: 5, scope: !53)
!60 = distinct !DISubprogram(name: "validate_dma_buffer", linkageName: "validate_dma_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62}
!62 = !DILocalVariable(name: "remainder", scope: !60, file: !1, line: 308, type: !63)
!63 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!64 = !DILocation(line: 289, column: 9, scope: !60)
!65 = !DILocation(line: 292, column: 9, scope: !60)
!66 = !DILocation(line: 295, column: 9, scope: !60)
!67 = !DILocation(line: 298, column: 9, scope: !60)
!68 = !DILocation(line: 302, column: 13, scope: !60)
!69 = !DILocation(line: 308, column: 5, scope: !60)
!70 = !DILocation(line: 308, scope: !60)
!71 = !DILocation(line: 310, column: 9, scope: !60)
!72 = !DILocation(line: 312, column: 5, scope: !60)
!73 = distinct !DISubprogram(name: "recommended_strategy", linkageName: "recommended_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 319, column: 9, scope: !73)
!75 = !DILocation(line: 322, column: 9, scope: !73)
!76 = !DILocation(line: 325, column: 9, scope: !73)
!77 = !DILocation(line: 327, column: 5, scope: !73)
!78 = distinct !DISubprogram(name: "recommended_sync", linkageName: "recommended_sync", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 332, column: 9, scope: !78)
!80 = !DILocation(line: 335, column: 9, scope: !78)
!81 = !DILocation(line: 338, column: 9, scope: !78)
!82 = !DILocation(line: 340, column: 5, scope: !78)
!83 = distinct !DISubprogram(name: "total_memory_usage", linkageName: "total_memory_usage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 344, column: 5, scope: !83)
!85 = distinct !DISubprogram(name: "cache_line_size", linkageName: "cache_line_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 348, column: 33, scope: !85)
!87 = !DILocation(line: 349, column: 33, scope: !85)
!88 = !DILocation(line: 350, column: 32, scope: !85)
!89 = !DILocation(line: 351, column: 31, scope: !85)
!90 = !DILocation(line: 352, column: 37, scope: !85)
!91 = !DILocation(line: 353, column: 5, scope: !85)
!92 = distinct !DISubprogram(name: "needs_cache_maintenance", linkageName: "needs_cache_maintenance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 361, column: 50, scope: !92)
!94 = !DILocation(line: 358, column: 47, scope: !92)
!95 = !DILocation(line: 359, column: 42, scope: !92)
!96 = !DILocation(line: 360, column: 50, scope: !92)
