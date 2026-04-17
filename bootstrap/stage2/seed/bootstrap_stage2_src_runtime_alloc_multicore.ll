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

define i64 @CoreArenaConfig.__field_get_core_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %core_id = load i64, ptr %f.ptr, align 8
  ret i64 %core_id
}

define i64 @CoreArenaConfig.__field_set_core_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @CoreArenaConfig.__field_set_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @CoreArenaConfig.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_strategy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %strategy = load i64, ptr %f.ptr, align 8
  ret i64 %strategy
}

define i64 @CoreArenaConfig.__field_set_strategy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_cache_policy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %cache_policy = load i64, ptr %f.ptr, align 8
  ret i64 %cache_policy
}

define i64 @CoreArenaConfig.__field_set_cache_policy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_sync(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %sync = load i64, ptr %f.ptr, align 8
  ret i64 %sync
}

define i64 @CoreArenaConfig.__field_set_sync(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CoreArenaConfig.__field_get_is_tcm(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %is_tcm = load i64, ptr %f.ptr, align 8
  ret i64 %is_tcm
}

define i64 @CoreArenaConfig.__field_set_is_tcm(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_num_cores(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %num_cores = load i64, ptr %f.ptr, align 8
  ret i64 %num_cores
}

define i64 @MultiCoreConfig.__field_set_num_cores(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_total_shared_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %total_shared_size = load i64, ptr %f.ptr, align 8
  ret i64 %total_shared_size
}

define i64 @MultiCoreConfig.__field_set_total_shared_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_shared_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %shared_base = load i64, ptr %f.ptr, align 8
  ret i64 %shared_base
}

define i64 @MultiCoreConfig.__field_set_shared_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_per_core_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %per_core_size = load i64, ptr %f.ptr, align 8
  ret i64 %per_core_size
}

define i64 @MultiCoreConfig.__field_set_per_core_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_hw_semaphore_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %hw_semaphore_count = load i64, ptr %f.ptr, align 8
  ret i64 %hw_semaphore_count
}

define i64 @MultiCoreConfig.__field_set_hw_semaphore_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_cache_coherent(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %cache_coherent = load i64, ptr %f.ptr, align 8
  ret i64 %cache_coherent
}

define i64 @MultiCoreConfig.__field_set_cache_coherent(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MultiCoreConfig.__field_get_ipi_available(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %ipi_available = load i64, ptr %f.ptr, align 8
  ret i64 %ipi_available
}

define i64 @MultiCoreConfig.__field_set_ipi_available(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_base(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @DmaBufferConfig.__field_set_base(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @DmaBufferConfig.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_cache_policy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %cache_policy = load i64, ptr %f.ptr, align 8
  ret i64 %cache_policy
}

define i64 @DmaBufferConfig.__field_set_cache_policy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_owner_core(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %owner_core = load i64, ptr %f.ptr, align 8
  ret i64 %owner_core
}

define i64 @DmaBufferConfig.__field_set_owner_core(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DmaBufferConfig.__field_get_access_cores(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %access_cores = load i64, ptr %f.ptr, align 8
  ret i64 %access_cores
}

define i64 @DmaBufferConfig.__field_set_access_cores(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_core_arena_config() !dbg !2 {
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @new_multicore_config() !dbg !6 {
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @new_dma_buffer_config() !dbg !8 {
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define ptr @strategy_name(i64 %0) !dbg !10 {
entry:
  %s = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %s, align 8, !dbg !9
  %s1 = load i64, ptr %s, align 8, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %s1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !12
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !12

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !13
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !13

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !14
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !14

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define ptr @cache_policy_name(i64 %0) !dbg !15 {
entry:
  %p = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %p, align 8, !dbg !11
  %p1 = load i64, ptr %p, align 8, !dbg !11
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %p1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !16
}

define ptr @sync_primitive_name(i64 %0) !dbg !20 {
entry:
  %s = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %s, align 8, !dbg !16
  %s1 = load i64, ptr %s, align 8, !dbg !16
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %s1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !21
}

define ptr @multicore_config_for_chip(ptr %0) !dbg !25 {
entry:
  %chip_name = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %chip_name, align 8, !dbg !21
  %chip_name1 = load ptr, ptr %chip_name, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %chip_name1 to i64, !dbg !21
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !21
  %cond = trunc i64 %streq to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 2, ptr %field, align 8, !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 524288, ptr %field2, align 8, !dbg !26
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 805306368, ptr %field3, align 8, !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 262144, ptr %field4, align 8, !dbg !26
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !26
  store i64 32, ptr %field5, align 8, !dbg !26
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !26
  store i64 0, ptr %field6, align 8, !dbg !26
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !26
  store i64 1, ptr %field7, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %chip_name8 = load ptr, ptr %chip_name, align 8, !dbg !26
  %v.i649 = ptrtoint ptr %chip_name8 to i64, !dbg !26
  %streq10 = call i64 @str_eq(i64 %v.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !26
  %cond11 = trunc i64 %streq10 to i1, !dbg !26
  br i1 %cond11, label %then12, label %else13, !dbg !26

then12:                                           ; preds = %merge
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !27
  store i64 2, ptr %field16, align 8, !dbg !27
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !27
  store i64 262144, ptr %field17, align 8, !dbg !27
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 2, !dbg !27
  store i64 536870912, ptr %field18, align 8, !dbg !27
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 3, !dbg !27
  store i64 131072, ptr %field19, align 8, !dbg !27
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 4, !dbg !27
  store i64 32, ptr %field20, align 8, !dbg !27
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 5, !dbg !27
  store i64 1, ptr %field21, align 8, !dbg !27
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 6, !dbg !27
  store i64 1, ptr %field22, align 8, !dbg !27
  %struct.i6423 = ptrtoint ptr %struct15 to i64, !dbg !27
  %ret.ptr24 = inttoptr i64 %struct.i6423 to ptr, !dbg !27
  ret ptr %ret.ptr24, !dbg !27

else13:                                           ; preds = %merge
  br label %merge14, !dbg !27

merge14:                                          ; preds = %else13
  %chip_name25 = load ptr, ptr %chip_name, align 8, !dbg !27
  %v.i6426 = ptrtoint ptr %chip_name25 to i64, !dbg !27
  %streq27 = call i64 @str_eq(i64 %v.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !27
  %cond28 = trunc i64 %streq27 to i1, !dbg !27
  br i1 %cond28, label %then29, label %else30, !dbg !27

then29:                                           ; preds = %merge14
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !28
  store i64 2, ptr %field33, align 8, !dbg !28
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !28
  store i64 270336, ptr %field34, align 8, !dbg !28
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !28
  store i64 536870912, ptr %field35, align 8, !dbg !28
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 3, !dbg !28
  store i64 131072, ptr %field36, align 8, !dbg !28
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 4, !dbg !28
  store i64 0, ptr %field37, align 8, !dbg !28
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 5, !dbg !28
  store i64 1, ptr %field38, align 8, !dbg !28
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 6, !dbg !28
  store i64 1, ptr %field39, align 8, !dbg !28
  %struct.i6440 = ptrtoint ptr %struct32 to i64, !dbg !28
  %ret.ptr41 = inttoptr i64 %struct.i6440 to ptr, !dbg !28
  ret ptr %ret.ptr41, !dbg !28

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !28

merge31:                                          ; preds = %else30
  %chip_name42 = load ptr, ptr %chip_name, align 8, !dbg !28
  %v.i6443 = ptrtoint ptr %chip_name42 to i64, !dbg !28
  %streq44 = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !28
  %cond45 = trunc i64 %streq44 to i1, !dbg !28
  br i1 %cond45, label %then46, label %else47, !dbg !28

then46:                                           ; preds = %merge31
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !29
  store i64 2, ptr %field50, align 8, !dbg !29
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !29
  store i64 532480, ptr %field51, align 8, !dbg !29
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !29
  store i64 1073414144, ptr %field52, align 8, !dbg !29
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 3, !dbg !29
  store i64 262144, ptr %field53, align 8, !dbg !29
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 4, !dbg !29
  store i64 0, ptr %field54, align 8, !dbg !29
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 5, !dbg !29
  store i64 0, ptr %field55, align 8, !dbg !29
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 6, !dbg !29
  store i64 0, ptr %field56, align 8, !dbg !29
  %struct.i6457 = ptrtoint ptr %struct49 to i64, !dbg !29
  %ret.ptr58 = inttoptr i64 %struct.i6457 to ptr, !dbg !29
  ret ptr %ret.ptr58, !dbg !29

else47:                                           ; preds = %merge31
  br label %merge48, !dbg !29

merge48:                                          ; preds = %else47
  %chip_name59 = load ptr, ptr %chip_name, align 8, !dbg !29
  %v.i6460 = ptrtoint ptr %chip_name59 to i64, !dbg !29
  %streq61 = call i64 @str_eq(i64 %v.i6460, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !29
  %cond62 = trunc i64 %streq61 to i1, !dbg !29
  br i1 %cond62, label %then63, label %else64, !dbg !29

then63:                                           ; preds = %merge48
  %struct66 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 0, !dbg !30
  store i64 1, ptr %field67, align 8, !dbg !30
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 1, !dbg !30
  store i64 131072, ptr %field68, align 8, !dbg !30
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 2, !dbg !30
  store i64 536870912, ptr %field69, align 8, !dbg !30
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 3, !dbg !30
  store i64 131072, ptr %field70, align 8, !dbg !30
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 4, !dbg !30
  store i64 0, ptr %field71, align 8, !dbg !30
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 5, !dbg !30
  store i64 1, ptr %field72, align 8, !dbg !30
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 6, !dbg !30
  store i64 0, ptr %field73, align 8, !dbg !30
  %struct.i6474 = ptrtoint ptr %struct66 to i64, !dbg !30
  %ret.ptr75 = inttoptr i64 %struct.i6474 to ptr, !dbg !30
  ret ptr %ret.ptr75, !dbg !30

else64:                                           ; preds = %merge48
  br label %merge65, !dbg !30

merge65:                                          ; preds = %else64
  %call = call ptr @new_multicore_config(), !dbg !31
  %r.nat = ptrtoint ptr %call to i64, !dbg !31
  %ret.ptr76 = inttoptr i64 %r.nat to ptr, !dbg !31
  ret ptr %ret.ptr76, !dbg !31
}

declare i64 @str_eq(ptr, ptr)

define ptr @core_config_for_chip(ptr %0, i64 %1) !dbg !32 {
entry:
  %chip = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %chip, align 8, !dbg !31
  %core_id = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %core_id, align 8, !dbg !31
  %chip1 = load ptr, ptr %chip, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %chip1 to i64, !dbg !31
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !31
  %cond = trunc i64 %streq to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %core_id2 = load i64, ptr %core_id, align 8, !dbg !31
  %eq = icmp eq i64 %core_id2, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond3, label %then4, label %else5, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %chip23 = load ptr, ptr %chip, align 8, !dbg !33
  %v.i6424 = ptrtoint ptr %chip23 to i64, !dbg !33
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !33
  %cond26 = trunc i64 %streq25 to i1, !dbg !33
  br i1 %cond26, label %then27, label %else28, !dbg !33

then4:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 0, ptr %field, align 8, !dbg !34
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 603979776, ptr %field7, align 8, !dbg !34
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 524288, ptr %field8, align 8, !dbg !34
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 3, ptr %field9, align 8, !dbg !34
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 1, ptr %field10, align 8, !dbg !34
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !34
  store i64 2, ptr %field11, align 8, !dbg !34
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !34
  store i64 0, ptr %field12, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34

else5:                                            ; preds = %then
  br label %merge6, !dbg !34

merge6:                                           ; preds = %else5
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !33
  store i64 1, ptr %field14, align 8, !dbg !33
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !33
  store i64 268435456, ptr %field15, align 8, !dbg !33
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !33
  store i64 131072, ptr %field16, align 8, !dbg !33
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 3, !dbg !33
  store i64 2, ptr %field17, align 8, !dbg !33
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 4, !dbg !33
  store i64 0, ptr %field18, align 8, !dbg !33
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 5, !dbg !33
  store i64 2, ptr %field19, align 8, !dbg !33
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 6, !dbg !33
  store i64 0, ptr %field20, align 8, !dbg !33
  %struct.i6421 = ptrtoint ptr %struct13 to i64, !dbg !33
  %ret.ptr22 = inttoptr i64 %struct.i6421 to ptr, !dbg !33
  ret ptr %ret.ptr22, !dbg !33

then27:                                           ; preds = %merge
  %core_id30 = load i64, ptr %core_id, align 8, !dbg !33
  %eq31 = icmp eq i64 %core_id30, 0, !dbg !33
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !33
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !33
  br i1 %cond33, label %then34, label %else35, !dbg !33

else28:                                           ; preds = %merge
  br label %merge29, !dbg !35

merge29:                                          ; preds = %else28
  %chip57 = load ptr, ptr %chip, align 8, !dbg !35
  %v.i6458 = ptrtoint ptr %chip57 to i64, !dbg !35
  %streq59 = call i64 @str_eq(i64 %v.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !35
  %cond60 = trunc i64 %streq59 to i1, !dbg !35
  br i1 %cond60, label %then61, label %else62, !dbg !35

then34:                                           ; preds = %then27
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !36
  store i64 0, ptr %field38, align 8, !dbg !36
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !36
  store i64 536870912, ptr %field39, align 8, !dbg !36
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !36
  store i64 196608, ptr %field40, align 8, !dbg !36
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 3, !dbg !36
  store i64 2, ptr %field41, align 8, !dbg !36
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 4, !dbg !36
  store i64 1, ptr %field42, align 8, !dbg !36
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 5, !dbg !36
  store i64 2, ptr %field43, align 8, !dbg !36
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 6, !dbg !36
  store i64 0, ptr %field44, align 8, !dbg !36
  %struct.i6445 = ptrtoint ptr %struct37 to i64, !dbg !36
  %ret.ptr46 = inttoptr i64 %struct.i6445 to ptr, !dbg !36
  ret ptr %ret.ptr46, !dbg !36

else35:                                           ; preds = %then27
  br label %merge36, !dbg !36

merge36:                                          ; preds = %else35
  %struct47 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 0, !dbg !35
  store i64 1, ptr %field48, align 8, !dbg !35
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 1, !dbg !35
  store i64 536997888, ptr %field49, align 8, !dbg !35
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 2, !dbg !35
  store i64 65536, ptr %field50, align 8, !dbg !35
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 3, !dbg !35
  store i64 2, ptr %field51, align 8, !dbg !35
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 4, !dbg !35
  store i64 1, ptr %field52, align 8, !dbg !35
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 5, !dbg !35
  store i64 2, ptr %field53, align 8, !dbg !35
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 6, !dbg !35
  store i64 0, ptr %field54, align 8, !dbg !35
  %struct.i6455 = ptrtoint ptr %struct47 to i64, !dbg !35
  %ret.ptr56 = inttoptr i64 %struct.i6455 to ptr, !dbg !35
  ret ptr %ret.ptr56, !dbg !35

then61:                                           ; preds = %merge29
  %struct64 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %core_id65 = load i64, ptr %core_id, align 8, !dbg !37
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 0, !dbg !37
  store i64 %core_id65, ptr %field66, align 8, !dbg !37
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 1, !dbg !37
  store i64 536870912, ptr %field67, align 8, !dbg !37
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 2, !dbg !37
  store i64 131072, ptr %field68, align 8, !dbg !37
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 3, !dbg !37
  store i64 0, ptr %field69, align 8, !dbg !37
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 4, !dbg !37
  store i64 0, ptr %field70, align 8, !dbg !37
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 5, !dbg !37
  store i64 1, ptr %field71, align 8, !dbg !37
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 6, !dbg !37
  store i64 0, ptr %field72, align 8, !dbg !37
  %struct.i6473 = ptrtoint ptr %struct64 to i64, !dbg !37
  %ret.ptr74 = inttoptr i64 %struct.i6473 to ptr, !dbg !37
  ret ptr %ret.ptr74, !dbg !37

else62:                                           ; preds = %merge29
  br label %merge63, !dbg !37

merge63:                                          ; preds = %else62
  %chip75 = load ptr, ptr %chip, align 8, !dbg !37
  %v.i6476 = ptrtoint ptr %chip75 to i64, !dbg !37
  %streq77 = call i64 @str_eq(i64 %v.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !37
  %cond78 = trunc i64 %streq77 to i1, !dbg !37
  br i1 %cond78, label %then79, label %else80, !dbg !37

then79:                                           ; preds = %merge63
  %core_id82 = load i64, ptr %core_id, align 8, !dbg !37
  %eq83 = icmp eq i64 %core_id82, 0, !dbg !37
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !37
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !37
  br i1 %cond85, label %then86, label %else87, !dbg !37

else80:                                           ; preds = %merge63
  br label %merge81, !dbg !38

merge81:                                          ; preds = %else80
  %chip109 = load ptr, ptr %chip, align 8, !dbg !38
  %v.i64110 = ptrtoint ptr %chip109 to i64, !dbg !38
  %streq111 = call i64 @str_eq(i64 %v.i64110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !38
  %cond112 = trunc i64 %streq111 to i1, !dbg !38
  br i1 %cond112, label %then113, label %else114, !dbg !38

then86:                                           ; preds = %then79
  %struct89 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 0, !dbg !39
  store i64 0, ptr %field90, align 8, !dbg !39
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 1, !dbg !39
  store i64 1073414144, ptr %field91, align 8, !dbg !39
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 2, !dbg !39
  store i64 266240, ptr %field92, align 8, !dbg !39
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 3, !dbg !39
  store i64 0, ptr %field93, align 8, !dbg !39
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 4, !dbg !39
  store i64 0, ptr %field94, align 8, !dbg !39
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 5, !dbg !39
  store i64 1, ptr %field95, align 8, !dbg !39
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 6, !dbg !39
  store i64 0, ptr %field96, align 8, !dbg !39
  %struct.i6497 = ptrtoint ptr %struct89 to i64, !dbg !39
  %ret.ptr98 = inttoptr i64 %struct.i6497 to ptr, !dbg !39
  ret ptr %ret.ptr98, !dbg !39

else87:                                           ; preds = %then79
  br label %merge88, !dbg !39

merge88:                                          ; preds = %else87
  %struct99 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 0, !dbg !38
  store i64 1, ptr %field100, align 8, !dbg !38
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 1, !dbg !38
  store i64 1073680384, ptr %field101, align 8, !dbg !38
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 2, !dbg !38
  store i64 266240, ptr %field102, align 8, !dbg !38
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 3, !dbg !38
  store i64 0, ptr %field103, align 8, !dbg !38
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 4, !dbg !38
  store i64 0, ptr %field104, align 8, !dbg !38
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 5, !dbg !38
  store i64 1, ptr %field105, align 8, !dbg !38
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 6, !dbg !38
  store i64 0, ptr %field106, align 8, !dbg !38
  %struct.i64107 = ptrtoint ptr %struct99 to i64, !dbg !38
  %ret.ptr108 = inttoptr i64 %struct.i64107 to ptr, !dbg !38
  ret ptr %ret.ptr108, !dbg !38

then113:                                          ; preds = %merge81
  %struct116 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 0, !dbg !40
  store i64 0, ptr %field117, align 8, !dbg !40
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 1, !dbg !40
  store i64 536870912, ptr %field118, align 8, !dbg !40
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 2, !dbg !40
  store i64 131072, ptr %field119, align 8, !dbg !40
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 3, !dbg !40
  store i64 0, ptr %field120, align 8, !dbg !40
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 4, !dbg !40
  store i64 0, ptr %field121, align 8, !dbg !40
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 5, !dbg !40
  store i64 0, ptr %field122, align 8, !dbg !40
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 6, !dbg !40
  store i64 0, ptr %field123, align 8, !dbg !40
  %struct.i64124 = ptrtoint ptr %struct116 to i64, !dbg !40
  %ret.ptr125 = inttoptr i64 %struct.i64124 to ptr, !dbg !40
  ret ptr %ret.ptr125, !dbg !40

else114:                                          ; preds = %merge81
  br label %merge115, !dbg !40

merge115:                                         ; preds = %else114
  %call = call ptr @new_core_arena_config(), !dbg !41
  %r.nat = ptrtoint ptr %call to i64, !dbg !41
  %ret.ptr126 = inttoptr i64 %r.nat to ptr, !dbg !41
  ret ptr %ret.ptr126, !dbg !41
}

define ptr @validate_multicore_config(ptr %0) !dbg !42 {
entry:
  %config = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %config, align 8, !dbg !41
  %config1 = load ptr, ptr %config, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !41
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %num_cores = load i64, ptr %field, align 8, !dbg !41
  %le = icmp sle i64 %num_cores, 0, !dbg !41
  %le.i64 = zext i1 %le to i64, !dbg !41
  %cond = trunc i64 %le.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !43
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !43
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !43
  %num_cores6 = load i64, ptr %field5, align 8, !dbg !43
  %gt = icmp sgt i64 %num_cores6, 8, !dbg !43
  %gt.i64 = zext i1 %gt to i64, !dbg !43
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !43
  br i1 %cond7, label %then8, label %else9, !dbg !43

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !44

else9:                                            ; preds = %merge
  br label %merge10, !dbg !44

merge10:                                          ; preds = %else9
  %config11 = load ptr, ptr %config, align 8, !dbg !44
  %v.i6412 = ptrtoint ptr %config11 to i64, !dbg !44
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !44
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !44
  %per_core_size = load i64, ptr %field14, align 8, !dbg !44
  %le15 = icmp sle i64 %per_core_size, 0, !dbg !44
  %le.i6416 = zext i1 %le15 to i64, !dbg !44
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !44
  br i1 %cond17, label %then18, label %else19, !dbg !44

then18:                                           ; preds = %merge10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !45

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !45

merge20:                                          ; preds = %else19
  %config21 = load ptr, ptr %config, align 8, !dbg !45
  %v.i6422 = ptrtoint ptr %config21 to i64, !dbg !45
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !45
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !45
  %total_shared_size = load i64, ptr %field24, align 8, !dbg !45
  %le25 = icmp sle i64 %total_shared_size, 0, !dbg !45
  %le.i6426 = zext i1 %le25 to i64, !dbg !45
  %cond27 = trunc i64 %le.i6426 to i1, !dbg !45
  br i1 %cond27, label %then28, label %else29, !dbg !45

then28:                                           ; preds = %merge20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !46

else29:                                           ; preds = %merge20
  br label %merge30, !dbg !46

merge30:                                          ; preds = %else29
  %config31 = load ptr, ptr %config, align 8, !dbg !46
  %v.i6432 = ptrtoint ptr %config31 to i64, !dbg !46
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !46
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !46
  %per_core_size35 = load i64, ptr %field34, align 8, !dbg !46
  %config36 = load ptr, ptr %config, align 8, !dbg !46
  %v.i6437 = ptrtoint ptr %config36 to i64, !dbg !46
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !46
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !46
  %total_shared_size40 = load i64, ptr %field39, align 8, !dbg !46
  %config41 = load ptr, ptr %config, align 8, !dbg !46
  %v.i6442 = ptrtoint ptr %config41 to i64, !dbg !46
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !46
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !46
  %num_cores45 = load i64, ptr %field44, align 8, !dbg !46
  %div = sdiv i64 %total_shared_size40, %num_cores45, !dbg !46
  %gt46 = icmp sgt i64 %per_core_size35, %div, !dbg !46
  %gt.i6447 = zext i1 %gt46 to i64, !dbg !46
  %cond48 = trunc i64 %gt.i6447 to i1, !dbg !46
  br i1 %cond48, label %then49, label %else50, !dbg !46

then49:                                           ; preds = %merge30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !47

else50:                                           ; preds = %merge30
  br label %merge51, !dbg !47

merge51:                                          ; preds = %else50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !48
}

define ptr @validate_core_arena(ptr %0, ptr %1) !dbg !49 {
entry:
  %core = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %core, align 8, !dbg !48
  %multi = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %multi, align 8, !dbg !48
  %core1 = load ptr, ptr %core, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %core1 to i64, !dbg !48
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %core_id = load i64, ptr %field, align 8, !dbg !48
  %lt = icmp slt i64 %core_id, 0, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %core2 = load ptr, ptr %core, align 8, !dbg !50
  %v.i643 = ptrtoint ptr %core2 to i64, !dbg !50
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !50
  %core_id6 = load i64, ptr %field5, align 8, !dbg !50
  %multi7 = load ptr, ptr %multi, align 8, !dbg !50
  %v.i648 = ptrtoint ptr %multi7 to i64, !dbg !50
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !50
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !50
  %num_cores = load i64, ptr %field10, align 8, !dbg !50
  %ge = icmp sge i64 %core_id6, %num_cores, !dbg !50
  %ge.i64 = zext i1 %ge to i64, !dbg !50
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !50
  br i1 %cond11, label %then12, label %else13, !dbg !50

then12:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !51

else13:                                           ; preds = %merge
  br label %merge14, !dbg !51

merge14:                                          ; preds = %else13
  %core15 = load ptr, ptr %core, align 8, !dbg !51
  %v.i6416 = ptrtoint ptr %core15 to i64, !dbg !51
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !51
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !51
  %size = load i64, ptr %field18, align 8, !dbg !51
  %le = icmp sle i64 %size, 0, !dbg !51
  %le.i64 = zext i1 %le to i64, !dbg !51
  %cond19 = trunc i64 %le.i64 to i1, !dbg !51
  br i1 %cond19, label %then20, label %else21, !dbg !51

then20:                                           ; preds = %merge14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !52

else21:                                           ; preds = %merge14
  br label %merge22, !dbg !52

merge22:                                          ; preds = %else21
  %core23 = load ptr, ptr %core, align 8, !dbg !52
  %v.i6424 = ptrtoint ptr %core23 to i64, !dbg !52
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !52
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !52
  %size27 = load i64, ptr %field26, align 8, !dbg !52
  %core28 = load ptr, ptr %core, align 8, !dbg !52
  %v.i6429 = ptrtoint ptr %core28 to i64, !dbg !52
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !52
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !52
  %base = load i64, ptr %field31, align 8, !dbg !52
  %sub = sub i64 9223372036854775807, %base, !dbg !52
  %gt = icmp sgt i64 %size27, %sub, !dbg !52
  %gt.i64 = zext i1 %gt to i64, !dbg !52
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !52
  br i1 %cond32, label %then33, label %else34, !dbg !52

then33:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !53

else34:                                           ; preds = %merge22
  br label %merge35, !dbg !53

merge35:                                          ; preds = %else34
  %core36 = load ptr, ptr %core, align 8, !dbg !53
  %v.i6437 = ptrtoint ptr %core36 to i64, !dbg !53
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !53
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !53
  %strategy = load i64, ptr %field39, align 8, !dbg !53
  %match.res = alloca i64, align 8, !dbg !53
  store i64 0, ptr %match.res, align 8, !dbg !53
  %tag = and i64 %strategy, 255, !dbg !53
  %match.cmp = icmp eq i64 %tag, 2, !dbg !53
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !53

match.end:                                        ; preds = %match.arm56, %match.next55, %match.arm53, %match.arm50, %merge49
  %match.val = load i64, ptr %match.res, align 8, !dbg !54
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !55

match.arm:                                        ; preds = %merge35
  %multi40 = load ptr, ptr %multi, align 8, !dbg !53
  %v.i6441 = ptrtoint ptr %multi40 to i64, !dbg !53
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !53
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 4, !dbg !53
  %hw_semaphore_count = load i64, ptr %field43, align 8, !dbg !53
  %le44 = icmp sle i64 %hw_semaphore_count, 0, !dbg !53
  %le.i6445 = zext i1 %le44 to i64, !dbg !53
  %cond46 = trunc i64 %le.i6445 to i1, !dbg !53
  br i1 %cond46, label %then47, label %else48, !dbg !53

match.next:                                       ; preds = %merge35
  %match.cmp51 = icmp eq i64 %tag, 0, !dbg !54
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !54

then47:                                           ; preds = %match.arm
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !54

else48:                                           ; preds = %match.arm
  br label %merge49, !dbg !54

merge49:                                          ; preds = %else48
  store i64 0, ptr %match.res, align 8, !dbg !54
  br label %match.end, !dbg !54

match.arm50:                                      ; preds = %match.next
  br label %match.end, !dbg !54

match.next52:                                     ; preds = %match.next
  %match.cmp54 = icmp eq i64 %tag, 1, !dbg !54
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !54

match.arm53:                                      ; preds = %match.next52
  br label %match.end, !dbg !54

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 3, !dbg !54
  br i1 %match.cmp57, label %match.arm56, label %match.end, !dbg !54

match.arm56:                                      ; preds = %match.next55
  br label %match.end, !dbg !54
}

define ptr @validate_dma_buffer(ptr %0) !dbg !56 {
entry:
  %buf = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %buf, align 8, !dbg !55
  %buf1 = load ptr, ptr %buf, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !55
  %size = load i64, ptr %field, align 8, !dbg !55
  %le = icmp sle i64 %size, 0, !dbg !55
  %le.i64 = zext i1 %le to i64, !dbg !55
  %cond = trunc i64 %le.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %buf2 = load ptr, ptr %buf, align 8, !dbg !60
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !60
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !60
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !60
  %base = load i64, ptr %field5, align 8, !dbg !60
  %lt = icmp slt i64 %base, 0, !dbg !60
  %lt.i64 = zext i1 %lt to i64, !dbg !60
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !60
  br i1 %cond6, label %then7, label %else8, !dbg !60

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !61

else8:                                            ; preds = %merge
  br label %merge9, !dbg !61

merge9:                                           ; preds = %else8
  %buf10 = load ptr, ptr %buf, align 8, !dbg !61
  %v.i6411 = ptrtoint ptr %buf10 to i64, !dbg !61
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !61
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !61
  %owner_core = load i64, ptr %field13, align 8, !dbg !61
  %lt14 = icmp slt i64 %owner_core, 0, !dbg !61
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !61
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !61
  br i1 %cond16, label %then17, label %else18, !dbg !61

then17:                                           ; preds = %merge9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !62

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !62

merge19:                                          ; preds = %else18
  %buf20 = load ptr, ptr %buf, align 8, !dbg !62
  %v.i6421 = ptrtoint ptr %buf20 to i64, !dbg !62
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !62
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 4, !dbg !62
  %access_cores = load i64, ptr %field23, align 8, !dbg !62
  %le24 = icmp sle i64 %access_cores, 0, !dbg !62
  %le.i6425 = zext i1 %le24 to i64, !dbg !62
  %cond26 = trunc i64 %le.i6425 to i1, !dbg !62
  br i1 %cond26, label %then27, label %else28, !dbg !62

then27:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !63

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !63

merge29:                                          ; preds = %else28
  %buf30 = load ptr, ptr %buf, align 8, !dbg !63
  %v.i6431 = ptrtoint ptr %buf30 to i64, !dbg !63
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !63
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !63
  %cache_policy = load i64, ptr %field33, align 8, !dbg !63
  %match.res = alloca i64, align 8, !dbg !63
  store i64 0, ptr %match.res, align 8, !dbg !63
  %tag = and i64 %cache_policy, 255, !dbg !63
  %match.cmp = icmp eq i64 %tag, 1, !dbg !63
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !63

match.end:                                        ; preds = %match.arm40, %match.next39, %match.arm37, %match.arm34
  %match.val = load i64, ptr %match.res, align 8, !dbg !64
  %buf42 = load ptr, ptr %buf, align 8, !dbg !65
  %v.i6443 = ptrtoint ptr %buf42 to i64, !dbg !65
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !65
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !65
  %base46 = load i64, ptr %field45, align 8, !dbg !65
  %buf47 = load ptr, ptr %buf, align 8, !dbg !65
  %v.i6448 = ptrtoint ptr %buf47 to i64, !dbg !65
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !65
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !65
  %base51 = load i64, ptr %field50, align 8, !dbg !65
  %div = sdiv i64 %base51, 32, !dbg !65
  %mul = mul i64 %div, 32, !dbg !65
  %sub = sub i64 %base46, %mul, !dbg !65
  %remainder = alloca i64, align 8, !dbg !65
  store i64 %sub, ptr %remainder, align 8, !dbg !65
    #dbg_declare(ptr %remainder, !58, !DIExpression(), !66)
  %gt = icmp sgt i64 %sub, 0, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond52 = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond52, label %then53, label %else54, !dbg !65

match.arm:                                        ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !64

match.next:                                       ; preds = %merge29
  %match.cmp35 = icmp eq i64 %tag, 0, !dbg !64
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !64

match.arm34:                                      ; preds = %match.next
  br label %match.end, !dbg !64

match.next36:                                     ; preds = %match.next
  %match.cmp38 = icmp eq i64 %tag, 2, !dbg !64
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !64

match.arm37:                                      ; preds = %match.next36
  br label %match.end, !dbg !64

match.next39:                                     ; preds = %match.next36
  %match.cmp41 = icmp eq i64 %tag, 3, !dbg !64
  br i1 %match.cmp41, label %match.arm40, label %match.end, !dbg !64

match.arm40:                                      ; preds = %match.next39
  br label %match.end, !dbg !64

then53:                                           ; preds = %match.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !67

else54:                                           ; preds = %match.end
  br label %merge55, !dbg !67

merge55:                                          ; preds = %else54
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !68
}

define i64 @recommended_strategy(ptr %0) !dbg !69 {
entry:
  %config = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %config, align 8, !dbg !68
  %config1 = load ptr, ptr %config, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %num_cores = load i64, ptr %field, align 8, !dbg !68
  %le = icmp sle i64 %num_cores, 1, !dbg !68
  %le.i64 = zext i1 %le to i64, !dbg !68
  %cond = trunc i64 %le.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  ret i64 0, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !70
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !70
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !70
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !70
  %hw_semaphore_count = load i64, ptr %field5, align 8, !dbg !70
  %gt = icmp sgt i64 %hw_semaphore_count, 0, !dbg !70
  %gt.i64 = zext i1 %gt to i64, !dbg !70
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !70
  br i1 %cond6, label %then7, label %else8, !dbg !70

then7:                                            ; preds = %merge
  ret i64 2, !dbg !71

else8:                                            ; preds = %merge
  br label %merge9, !dbg !71

merge9:                                           ; preds = %else8
  %config10 = load ptr, ptr %config, align 8, !dbg !71
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !71
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !71
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 5, !dbg !71
  %cache_coherent = load i64, ptr %field13, align 8, !dbg !71
  %cond14 = trunc i64 %cache_coherent to i1, !dbg !71
  br i1 %cond14, label %then15, label %else16, !dbg !71

then15:                                           ; preds = %merge9
  ret i64 1, !dbg !72

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !72

merge17:                                          ; preds = %else16
  ret i64 0, !dbg !73
}

define i64 @recommended_sync(ptr %0) !dbg !74 {
entry:
  %config = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %config, align 8, !dbg !73
  %config1 = load ptr, ptr %config, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !73
  %num_cores = load i64, ptr %field, align 8, !dbg !73
  %le = icmp sle i64 %num_cores, 1, !dbg !73
  %le.i64 = zext i1 %le to i64, !dbg !73
  %cond = trunc i64 %le.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i64 0, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !75
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !75
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !75
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !75
  %hw_semaphore_count = load i64, ptr %field5, align 8, !dbg !75
  %gt = icmp sgt i64 %hw_semaphore_count, 0, !dbg !75
  %gt.i64 = zext i1 %gt to i64, !dbg !75
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !75
  br i1 %cond6, label %then7, label %else8, !dbg !75

then7:                                            ; preds = %merge
  ret i64 2, !dbg !76

else8:                                            ; preds = %merge
  br label %merge9, !dbg !76

merge9:                                           ; preds = %else8
  %config10 = load ptr, ptr %config, align 8, !dbg !76
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !76
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !76
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 6, !dbg !76
  %ipi_available = load i64, ptr %field13, align 8, !dbg !76
  %cond14 = trunc i64 %ipi_available to i1, !dbg !76
  br i1 %cond14, label %then15, label %else16, !dbg !76

then15:                                           ; preds = %merge9
  ret i64 3, !dbg !77

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !77

merge17:                                          ; preds = %else16
  ret i64 1, !dbg !78
}

define i64 @total_memory_usage(ptr %0) !dbg !79 {
entry:
  %config = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %config, align 8, !dbg !78
  %config1 = load ptr, ptr %config, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !80
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !80
  %per_core_size = load i64, ptr %field, align 8, !dbg !80
  %config2 = load ptr, ptr %config, align 8, !dbg !80
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !80
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !80
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !80
  %num_cores = load i64, ptr %field5, align 8, !dbg !80
  %mul = mul i64 %per_core_size, %num_cores, !dbg !80
  ret i64 %mul, !dbg !80
}

define i64 @cache_line_size(ptr %0) !dbg !81 {
entry:
  %chip_name = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %chip_name, align 8, !dbg !80
  %chip_name1 = load ptr, ptr %chip_name, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %chip_name1 to i64, !dbg !80
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !80
  %cond = trunc i64 %streq to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  ret i64 32, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %chip_name2 = load ptr, ptr %chip_name, align 8, !dbg !82
  %v.i643 = ptrtoint ptr %chip_name2 to i64, !dbg !82
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !82
  %cond5 = trunc i64 %streq4 to i1, !dbg !82
  br i1 %cond5, label %then6, label %else7, !dbg !82

then6:                                            ; preds = %merge
  ret i64 0, !dbg !83

else7:                                            ; preds = %merge
  br label %merge8, !dbg !83

merge8:                                           ; preds = %else7
  %chip_name9 = load ptr, ptr %chip_name, align 8, !dbg !83
  %v.i6410 = ptrtoint ptr %chip_name9 to i64, !dbg !83
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !83
  %cond12 = trunc i64 %streq11 to i1, !dbg !83
  br i1 %cond12, label %then13, label %else14, !dbg !83

then13:                                           ; preds = %merge8
  ret i64 0, !dbg !84

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !84

merge15:                                          ; preds = %else14
  %chip_name16 = load ptr, ptr %chip_name, align 8, !dbg !84
  %v.i6417 = ptrtoint ptr %chip_name16 to i64, !dbg !84
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !84
  %cond19 = trunc i64 %streq18 to i1, !dbg !84
  br i1 %cond19, label %then20, label %else21, !dbg !84

then20:                                           ; preds = %merge15
  ret i64 32, !dbg !85

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !85

merge22:                                          ; preds = %else21
  %chip_name23 = load ptr, ptr %chip_name, align 8, !dbg !85
  %v.i6424 = ptrtoint ptr %chip_name23 to i64, !dbg !85
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !85
  %cond26 = trunc i64 %streq25 to i1, !dbg !85
  br i1 %cond26, label %then27, label %else28, !dbg !85

then27:                                           ; preds = %merge22
  ret i64 0, !dbg !86

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !86

merge29:                                          ; preds = %else28
  ret i64 0, !dbg !87
}

define i1 @needs_cache_maintenance(ptr %0) !dbg !88 {
entry:
  %core = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %core, align 8, !dbg !87
  %core1 = load ptr, ptr %core, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %core1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !87
  %cache_policy = load i64, ptr %field, align 8, !dbg !87
  %match.res = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res, align 8, !dbg !87
  %tag = and i64 %cache_policy, 255, !dbg !87
  %match.cmp = icmp eq i64 %tag, 1, !dbg !87
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !87

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !89
  %r.i1 = trunc i64 %match.val to i1, !dbg !89
  ret i1 %r.i1, !dbg !89

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !90

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !90
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !90

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !91

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !91
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !91

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !92

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !92
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !92

match.arm8:                                       ; preds = %match.next7
  ret i1 false, !dbg !89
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
!11 = !DILocation(line: 103, column: 50, scope: !10)
!12 = !DILocation(line: 100, column: 46, scope: !10)
!13 = !DILocation(line: 101, column: 47, scope: !10)
!14 = !DILocation(line: 102, column: 48, scope: !10)
!15 = distinct !DISubprogram(name: "cache_policy_name", linkageName: "cache_policy_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 112, column: 50, scope: !15)
!17 = !DILocation(line: 109, column: 42, scope: !15)
!18 = !DILocation(line: 110, column: 47, scope: !15)
!19 = !DILocation(line: 111, column: 50, scope: !15)
!20 = distinct !DISubprogram(name: "sync_primitive_name", linkageName: "sync_primitive_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 121, column: 36, scope: !20)
!22 = !DILocation(line: 118, column: 37, scope: !20)
!23 = !DILocation(line: 119, column: 41, scope: !20)
!24 = !DILocation(line: 120, column: 44, scope: !20)
!25 = distinct !DISubprogram(name: "multicore_config_for_chip", linkageName: "multicore_config_for_chip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 129, column: 9, scope: !25)
!27 = !DILocation(line: 140, column: 9, scope: !25)
!28 = !DILocation(line: 151, column: 9, scope: !25)
!29 = !DILocation(line: 162, column: 9, scope: !25)
!30 = !DILocation(line: 173, column: 9, scope: !25)
!31 = !DILocation(line: 183, column: 5, scope: !25)
!32 = distinct !DISubprogram(name: "core_config_for_chip", linkageName: "core_config_for_chip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 199, column: 9, scope: !32)
!34 = !DILocation(line: 189, column: 13, scope: !32)
!35 = !DILocation(line: 213, column: 9, scope: !32)
!36 = !DILocation(line: 211, column: 13, scope: !32)
!37 = !DILocation(line: 216, column: 9, scope: !32)
!38 = !DILocation(line: 227, column: 9, scope: !32)
!39 = !DILocation(line: 225, column: 13, scope: !32)
!40 = !DILocation(line: 230, column: 9, scope: !32)
!41 = !DILocation(line: 237, column: 5, scope: !32)
!42 = distinct !DISubprogram(name: "validate_multicore_config", linkageName: "validate_multicore_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 244, column: 9, scope: !42)
!44 = !DILocation(line: 247, column: 9, scope: !42)
!45 = !DILocation(line: 250, column: 9, scope: !42)
!46 = !DILocation(line: 253, column: 9, scope: !42)
!47 = !DILocation(line: 256, column: 9, scope: !42)
!48 = !DILocation(line: 258, column: 5, scope: !42)
!49 = distinct !DISubprogram(name: "validate_core_arena", linkageName: "validate_core_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 263, column: 9, scope: !49)
!51 = !DILocation(line: 266, column: 9, scope: !49)
!52 = !DILocation(line: 269, column: 9, scope: !49)
!53 = !DILocation(line: 272, column: 9, scope: !49)
!54 = !DILocation(line: 277, column: 17, scope: !49)
!55 = !DILocation(line: 284, column: 5, scope: !49)
!56 = distinct !DISubprogram(name: "validate_dma_buffer", linkageName: "validate_dma_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58}
!58 = !DILocalVariable(name: "remainder", scope: !56, file: !1, line: 308, type: !59)
!59 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!60 = !DILocation(line: 289, column: 9, scope: !56)
!61 = !DILocation(line: 292, column: 9, scope: !56)
!62 = !DILocation(line: 295, column: 9, scope: !56)
!63 = !DILocation(line: 298, column: 9, scope: !56)
!64 = !DILocation(line: 302, column: 13, scope: !56)
!65 = !DILocation(line: 308, column: 5, scope: !56)
!66 = !DILocation(line: 308, scope: !56)
!67 = !DILocation(line: 310, column: 9, scope: !56)
!68 = !DILocation(line: 312, column: 5, scope: !56)
!69 = distinct !DISubprogram(name: "recommended_strategy", linkageName: "recommended_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 319, column: 9, scope: !69)
!71 = !DILocation(line: 322, column: 9, scope: !69)
!72 = !DILocation(line: 325, column: 9, scope: !69)
!73 = !DILocation(line: 327, column: 5, scope: !69)
!74 = distinct !DISubprogram(name: "recommended_sync", linkageName: "recommended_sync", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 332, column: 9, scope: !74)
!76 = !DILocation(line: 335, column: 9, scope: !74)
!77 = !DILocation(line: 338, column: 9, scope: !74)
!78 = !DILocation(line: 340, column: 5, scope: !74)
!79 = distinct !DISubprogram(name: "total_memory_usage", linkageName: "total_memory_usage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 344, column: 5, scope: !79)
!81 = distinct !DISubprogram(name: "cache_line_size", linkageName: "cache_line_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 348, column: 33, scope: !81)
!83 = !DILocation(line: 349, column: 33, scope: !81)
!84 = !DILocation(line: 350, column: 32, scope: !81)
!85 = !DILocation(line: 351, column: 31, scope: !81)
!86 = !DILocation(line: 352, column: 37, scope: !81)
!87 = !DILocation(line: 353, column: 5, scope: !81)
!88 = distinct !DISubprogram(name: "needs_cache_maintenance", linkageName: "needs_cache_maintenance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 361, column: 50, scope: !88)
!90 = !DILocation(line: 358, column: 47, scope: !88)
!91 = !DILocation(line: 359, column: 42, scope: !88)
!92 = !DILocation(line: 360, column: 50, scope: !88)
