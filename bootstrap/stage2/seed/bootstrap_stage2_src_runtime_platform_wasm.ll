; ModuleID = 'bootstrap/stage2/src/runtime/platform/wasm.vl'
source_filename = "bootstrap/stage2/src/runtime/platform/wasm.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@WASM_PAGE_SIZE = constant i64 65536
@DEFAULT_INITIAL_PAGES = constant i64 4
@BROWSER_MAX_PAGES = constant i64 4096
@WASI_MAX_PAGES = constant i64 16384
@EDGE_MAX_PAGES = constant i64 8192
@BROWSER_STACK_SIZE = constant i64 65536
@WASI_STACK_SIZE = constant i64 131072
@EDGE_STACK_SIZE = constant i64 65536
@DEFAULT_TABLE_SIZE = constant i64 1024
@WASI_CORE_IMPORTS = constant i64 15
@WASM_STD_EXPORTS = constant i64 5
@.vstr = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_edge\00" }>
@.vstr.3 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_unknown\00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"bulk_memory\00" }>
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"multi_value\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"simd\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"threads\00" }>
@.vstr.8 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"tail_call\00" }>
@.vstr.9 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"exception_handling\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"gc\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"memory64\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"function\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"memory\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"table\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"global\00" }>
@.vstr.16 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.18 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_edge\00" }>
@.vstr.19 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"threads feature requires shared memory\00" }>
@.vstr.20 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"initial_pages exceeds max_pages\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.22 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"browser max_pages exceeds typical 256MB limit\00" }>
@.vstr.23 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"stack_size must be positive\00" }>
@.vstr.24 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"stack_size should be a power of two\00" }>
@.vstr.25 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"page_size must be 65536 (WASM standard)\00" }>
@.vstr.26 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"initial_pages must be positive\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.30 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_edge\00" }>
@.vstr.31 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.33 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_edge\00" }>
@.vstr.34 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"args_get\00" }>
@.vstr.35 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"args_sizes_get\00" }>
@.vstr.36 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"environ_get\00" }>
@.vstr.37 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"environ_sizes_get\00" }>
@.vstr.38 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"clock_res_get\00" }>
@.vstr.39 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"clock_time_get\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"fd_advise\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fd_close\00" }>
@.vstr.42 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fd_datasync\00" }>
@.vstr.43 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"fd_fdstat_get\00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fd_read\00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fd_seek\00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fd_write\00" }>
@.vstr.47 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"path_open\00" }>
@.vstr.48 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"proc_exit\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"memory\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"_start\00" }>
@.vstr.52 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"__heap_base\00" }>
@.vstr.53 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__data_end\00" }>
@.vstr.54 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"__stack_pointer\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>

define i64 @WasmTarget.WasmBrowser() {
entry:
  ret i64 0
}

define i64 @WasmTarget.WasmWasi() {
entry:
  ret i64 1
}

define i64 @WasmTarget.WasmEdge() {
entry:
  ret i64 2
}

define i64 @WasmTarget.WasmUnknown() {
entry:
  ret i64 3
}

define i64 @WasmFeature.WasmFeatureBulkMemory() {
entry:
  ret i64 0
}

define i64 @WasmFeature.WasmFeatureMultiValue() {
entry:
  ret i64 1
}

define i64 @WasmFeature.WasmFeatureSIMD() {
entry:
  ret i64 2
}

define i64 @WasmFeature.WasmFeatureThreads() {
entry:
  ret i64 3
}

define i64 @WasmFeature.WasmFeatureTailCall() {
entry:
  ret i64 4
}

define i64 @WasmFeature.WasmFeatureExceptionHandling() {
entry:
  ret i64 5
}

define i64 @WasmFeature.WasmFeatureGC() {
entry:
  ret i64 6
}

define i64 @WasmFeature.WasmFeatureMemory64() {
entry:
  ret i64 7
}

define i64 @WasmImportKind.WasmImportFunction() {
entry:
  ret i64 0
}

define i64 @WasmImportKind.WasmImportMemory() {
entry:
  ret i64 1
}

define i64 @WasmImportKind.WasmImportTable() {
entry:
  ret i64 2
}

define i64 @WasmImportKind.WasmImportGlobal() {
entry:
  ret i64 3
}

define i64 @WasmMemoryConfig.__field_get_initial_pages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %initial_pages = load i64, ptr %f.ptr, align 8
  ret i64 %initial_pages
}

define i64 @WasmMemoryConfig.__field_set_initial_pages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_max_pages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_pages = load i64, ptr %f.ptr, align 8
  ret i64 %max_pages
}

define i64 @WasmMemoryConfig.__field_set_max_pages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_page_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %page_size = load i64, ptr %f.ptr, align 8
  ret i64 %page_size
}

define i64 @WasmMemoryConfig.__field_set_page_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_shared(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %shared = load i64, ptr %f.ptr, align 8
  ret i64 %shared
}

define i64 @WasmMemoryConfig.__field_set_shared(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_memory64(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %memory64 = load i64, ptr %f.ptr, align 8
  ret i64 %memory64
}

define i64 @WasmMemoryConfig.__field_set_memory64(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_module_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @WasmImport.__field_set_module_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_field_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @WasmImport.__field_set_field_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @WasmImport.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_type_sig(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %type_sig = load i64, ptr %f.ptr, align 8
  ret i64 %type_sig
}

define i64 @WasmImport.__field_set_type_sig(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @WasmRuntimeConfig.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_memory(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %memory = load i64, ptr %f.ptr, align 8
  ret i64 %memory
}

define i64 @WasmRuntimeConfig.__field_set_memory(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_stack_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @WasmRuntimeConfig.__field_set_stack_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_bulk_memory(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %enable_bulk_memory = load i64, ptr %f.ptr, align 8
  ret i64 %enable_bulk_memory
}

define i64 @WasmRuntimeConfig.__field_set_enable_bulk_memory(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_simd(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %enable_simd = load i64, ptr %f.ptr, align 8
  ret i64 %enable_simd
}

define i64 @WasmRuntimeConfig.__field_set_enable_simd(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_threads(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %enable_threads = load i64, ptr %f.ptr, align 8
  ret i64 %enable_threads
}

define i64 @WasmRuntimeConfig.__field_set_enable_threads(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_tail_call(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %enable_tail_call = load i64, ptr %f.ptr, align 8
  ret i64 %enable_tail_call
}

define i64 @WasmRuntimeConfig.__field_set_enable_tail_call(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_exceptions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %enable_exceptions = load i64, ptr %f.ptr, align 8
  ret i64 %enable_exceptions
}

define i64 @WasmRuntimeConfig.__field_set_enable_exceptions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_max_table_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %max_table_size = load i64, ptr %f.ptr, align 8
  ret i64 %max_table_size
}

define i64 @WasmRuntimeConfig.__field_set_max_table_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_num_wasi_imports(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %num_wasi_imports = load i64, ptr %f.ptr, align 8
  ret i64 %num_wasi_imports
}

define i64 @WasmRuntimeConfig.__field_set_num_wasi_imports(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmExportEntry.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @WasmExportEntry.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmExportEntry.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @WasmExportEntry.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmExportEntry.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @WasmExportEntry.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @wasm_target_name(i64 %0) !dbg !2 {
entry:
  %target = alloca i64, align 8
  store i64 %0, ptr %target, align 8
  %target1 = load i64, ptr %target, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %target1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !9
}

define i64 @wasm_feature_name(i64 %0) !dbg !13 {
entry:
  %feature = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %feature, align 8, !dbg !9
  %feature1 = load i64, ptr %feature, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %feature1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret i64 %match.val, !dbg !14

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !15

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !16

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !16
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !16

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !17

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !17
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !17

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !18

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !18
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !18

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !19

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !19
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !19

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !20

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !20
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !20

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !21

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !21
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !21

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !14
}

define i64 @wasm_import_kind_name(i64 %0) !dbg !22 {
entry:
  %kind = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %kind, align 8, !dbg !14
  %kind1 = load i64, ptr %kind, align 8, !dbg !14, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %kind1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 %match.val, !dbg !23

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !24
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !24

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !25

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !25
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !25

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !26

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !26
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !26

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !23
}

define i64 @new_wasm_memory_config() !dbg !27 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 4, ptr %field, align 8, !dbg !28
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 16384, ptr %field1, align 8, !dbg !28
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 65536, ptr %field2, align 8, !dbg !28
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 0, ptr %field3, align 8, !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 0, ptr %field4, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  ret i64 %struct.i64, !dbg !28
}

declare noalias ptr @malloc(i32)

define i64 @new_wasm_runtime_config() !dbg !29 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 1, ptr %field, align 8, !dbg !30
  %call = call i64 @new_wasm_memory_config(), !dbg !30
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %call, ptr %field1, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 131072, ptr %field2, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 1, ptr %field3, align 8, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 0, ptr %field4, align 8, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !30
  store i64 0, ptr %field5, align 8, !dbg !30
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !30
  store i64 0, ptr %field6, align 8, !dbg !30
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !30
  store i64 0, ptr %field7, align 8, !dbg !30
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !30
  store i64 1024, ptr %field8, align 8, !dbg !30
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !30
  store i64 15, ptr %field9, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  ret i64 %struct.i64, !dbg !30
}

define i64 @config_for_wasm_target(i64 %0) !dbg !31 {
entry:
  %target_name = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %target_name, align 8, !dbg !30
  %target_name1 = load i64, ptr %target_name, align 8, !dbg !30, !tbaa !5
  %streq = call i64 @str_eq(i64 %target_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !30
  %cond = trunc i64 %streq to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 0, ptr %field, align 8, !dbg !32
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 0, !dbg !32
  store i64 4, ptr %field3, align 8, !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 1, !dbg !32
  store i64 4096, ptr %field4, align 8, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 2, !dbg !32
  store i64 65536, ptr %field5, align 8, !dbg !32
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 3, !dbg !32
  store i64 0, ptr %field6, align 8, !dbg !32
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 4, !dbg !32
  store i64 0, ptr %field7, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct2 to i64, !dbg !32
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %struct.i64, ptr %field8, align 8, !dbg !32
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 65536, ptr %field9, align 8, !dbg !32
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 1, ptr %field10, align 8, !dbg !32
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !32
  store i64 0, ptr %field11, align 8, !dbg !32
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !32
  store i64 0, ptr %field12, align 8, !dbg !32
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !32
  store i64 0, ptr %field13, align 8, !dbg !32
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !32
  store i64 0, ptr %field14, align 8, !dbg !32
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !32
  store i64 1024, ptr %field15, align 8, !dbg !32
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !32
  store i64 0, ptr %field16, align 8, !dbg !32
  %struct.i6417 = ptrtoint ptr %struct to i64, !dbg !32
  ret i64 %struct.i6417, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %target_name18 = load i64, ptr %target_name, align 8, !dbg !32, !tbaa !5
  %streq19 = call i64 @str_eq(i64 %target_name18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !32
  %cond20 = trunc i64 %streq19 to i1, !dbg !32
  br i1 %cond20, label %then21, label %else22, !dbg !32

then21:                                           ; preds = %merge
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !33
  store i64 1, ptr %field25, align 8, !dbg !33
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !33
  store i64 4, ptr %field27, align 8, !dbg !33
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !33
  store i64 16384, ptr %field28, align 8, !dbg !33
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !33
  store i64 65536, ptr %field29, align 8, !dbg !33
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !33
  store i64 0, ptr %field30, align 8, !dbg !33
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 4, !dbg !33
  store i64 0, ptr %field31, align 8, !dbg !33
  %struct.i6432 = ptrtoint ptr %struct26 to i64, !dbg !33
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !33
  store i64 %struct.i6432, ptr %field33, align 8, !dbg !33
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !33
  store i64 131072, ptr %field34, align 8, !dbg !33
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 3, !dbg !33
  store i64 1, ptr %field35, align 8, !dbg !33
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 4, !dbg !33
  store i64 0, ptr %field36, align 8, !dbg !33
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 5, !dbg !33
  store i64 0, ptr %field37, align 8, !dbg !33
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 6, !dbg !33
  store i64 0, ptr %field38, align 8, !dbg !33
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 7, !dbg !33
  store i64 0, ptr %field39, align 8, !dbg !33
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 8, !dbg !33
  store i64 1024, ptr %field40, align 8, !dbg !33
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 9, !dbg !33
  store i64 15, ptr %field41, align 8, !dbg !33
  %struct.i6442 = ptrtoint ptr %struct24 to i64, !dbg !33
  ret i64 %struct.i6442, !dbg !33

else22:                                           ; preds = %merge
  br label %merge23, !dbg !33

merge23:                                          ; preds = %else22
  %target_name43 = load i64, ptr %target_name, align 8, !dbg !33, !tbaa !5
  %streq44 = call i64 @str_eq(i64 %target_name43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !33
  %cond45 = trunc i64 %streq44 to i1, !dbg !33
  br i1 %cond45, label %then46, label %else47, !dbg !33

then46:                                           ; preds = %merge23
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !34
  store i64 2, ptr %field50, align 8, !dbg !34
  %struct51 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 0, !dbg !34
  store i64 4, ptr %field52, align 8, !dbg !34
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 1, !dbg !34
  store i64 8192, ptr %field53, align 8, !dbg !34
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 2, !dbg !34
  store i64 65536, ptr %field54, align 8, !dbg !34
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 3, !dbg !34
  store i64 0, ptr %field55, align 8, !dbg !34
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct51, i32 0, i32 4, !dbg !34
  store i64 0, ptr %field56, align 8, !dbg !34
  %struct.i6457 = ptrtoint ptr %struct51 to i64, !dbg !34
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !34
  store i64 %struct.i6457, ptr %field58, align 8, !dbg !34
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !34
  store i64 65536, ptr %field59, align 8, !dbg !34
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 3, !dbg !34
  store i64 1, ptr %field60, align 8, !dbg !34
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 4, !dbg !34
  store i64 1, ptr %field61, align 8, !dbg !34
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 5, !dbg !34
  store i64 0, ptr %field62, align 8, !dbg !34
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 6, !dbg !34
  store i64 0, ptr %field63, align 8, !dbg !34
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 7, !dbg !34
  store i64 0, ptr %field64, align 8, !dbg !34
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 8, !dbg !34
  store i64 1024, ptr %field65, align 8, !dbg !34
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 9, !dbg !34
  store i64 15, ptr %field66, align 8, !dbg !34
  %struct.i6467 = ptrtoint ptr %struct49 to i64, !dbg !34
  ret i64 %struct.i6467, !dbg !34

else47:                                           ; preds = %merge23
  br label %merge48, !dbg !34

merge48:                                          ; preds = %else47
  %call = call i64 @new_wasm_runtime_config(), !dbg !35
  ret i64 %call, !dbg !35
}

declare i64 @str_eq(i64, i64)

define i64 @validate_wasm_config(i64 %0) !dbg !36 {
entry:
  %config = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %config, align 8, !dbg !35
  %config1 = load i64, ptr %config, align 8, !dbg !35, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !35
  %enable_threads = load i64, ptr %field, align 8, !dbg !35
  %eq = icmp eq i64 %enable_threads, 1, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %config2 = load i64, ptr %config, align 8, !dbg !35, !tbaa !5
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !35
  %memory = load i64, ptr %field4, align 8, !dbg !35
  %s.ptr5 = inttoptr i64 %memory to ptr, !dbg !35
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !35
  %shared = load i64, ptr %field6, align 8, !dbg !35
  %not.cmp = icmp eq i64 %shared, 0, !dbg !35
  %not = zext i1 %not.cmp to i64, !dbg !35
  %cond7 = trunc i64 %not to i1, !dbg !35
  br i1 %cond7, label %then8, label %else9, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else, %merge10
  %ifval = phi i64 [ 0, %merge10 ], [ 0, %else ], !dbg !40
  %config11 = load i64, ptr %config, align 8, !dbg !40, !tbaa !5
  %s.ptr12 = inttoptr i64 %config11 to ptr, !dbg !40
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !40
  %memory14 = load i64, ptr %field13, align 8, !dbg !40
  %s.ptr15 = inttoptr i64 %memory14 to ptr, !dbg !40
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !40
  %max_pages = load i64, ptr %field16, align 8, !dbg !40
  %gt = icmp sgt i64 %max_pages, 0, !dbg !40
  %gt.i64 = zext i1 %gt to i64, !dbg !40
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !40
  br i1 %cond17, label %then18, label %else19, !dbg !40

then8:                                            ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !40

else9:                                            ; preds = %then
  br label %merge10, !dbg !40

merge10:                                          ; preds = %else9
  br label %merge, !dbg !40

then18:                                           ; preds = %merge
  %config21 = load i64, ptr %config, align 8, !dbg !40, !tbaa !5
  %s.ptr22 = inttoptr i64 %config21 to ptr, !dbg !40
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !40
  %memory24 = load i64, ptr %field23, align 8, !dbg !40
  %s.ptr25 = inttoptr i64 %memory24 to ptr, !dbg !40
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !40
  %initial_pages = load i64, ptr %field26, align 8, !dbg !40
  %config27 = load i64, ptr %config, align 8, !dbg !40, !tbaa !5
  %s.ptr28 = inttoptr i64 %config27 to ptr, !dbg !40
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !40
  %memory30 = load i64, ptr %field29, align 8, !dbg !40
  %s.ptr31 = inttoptr i64 %memory30 to ptr, !dbg !40
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !40
  %max_pages33 = load i64, ptr %field32, align 8, !dbg !40
  %gt34 = icmp sgt i64 %initial_pages, %max_pages33, !dbg !40
  %gt.i6435 = zext i1 %gt34 to i64, !dbg !40
  %cond36 = trunc i64 %gt.i6435 to i1, !dbg !40
  br i1 %cond36, label %then37, label %else38, !dbg !40

else19:                                           ; preds = %merge
  br label %merge20, !dbg !41

merge20:                                          ; preds = %else19, %merge39
  %ifval40 = phi i64 [ 0, %merge39 ], [ 0, %else19 ], !dbg !41
  %config41 = load i64, ptr %config, align 8, !dbg !42, !tbaa !5
  %s.ptr42 = inttoptr i64 %config41 to ptr, !dbg !42
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !42
  %target = load i64, ptr %field43, align 8, !dbg !42
  %call = call i64 @wasm_target_name(i64 %target), !dbg !42
  %tname = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %tname, align 8, !dbg !42
    #dbg_declare(ptr %tname, !38, !DIExpression(), !43)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !42
  %cond44 = trunc i64 %streq to i1, !dbg !42
  br i1 %cond44, label %then45, label %else46, !dbg !42

then37:                                           ; preds = %then18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !41

else38:                                           ; preds = %then18
  br label %merge39, !dbg !41

merge39:                                          ; preds = %else38
  br label %merge20, !dbg !41

then45:                                           ; preds = %merge20
  %config48 = load i64, ptr %config, align 8, !dbg !42, !tbaa !5
  %s.ptr49 = inttoptr i64 %config48 to ptr, !dbg !42
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !42
  %memory51 = load i64, ptr %field50, align 8, !dbg !42
  %s.ptr52 = inttoptr i64 %memory51 to ptr, !dbg !42
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !42
  %max_pages54 = load i64, ptr %field53, align 8, !dbg !42
  %gt55 = icmp sgt i64 %max_pages54, 4096, !dbg !42
  %gt.i6456 = zext i1 %gt55 to i64, !dbg !42
  %cond57 = trunc i64 %gt.i6456 to i1, !dbg !42
  br i1 %cond57, label %then58, label %else59, !dbg !42

else46:                                           ; preds = %merge20
  br label %merge47, !dbg !44

merge47:                                          ; preds = %else46, %merge60
  %ifval61 = phi i64 [ 0, %merge60 ], [ 0, %else46 ], !dbg !44
  %config62 = load i64, ptr %config, align 8, !dbg !44, !tbaa !5
  %s.ptr63 = inttoptr i64 %config62 to ptr, !dbg !44
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !44
  %stack_size = load i64, ptr %field64, align 8, !dbg !44
  %le = icmp sle i64 %stack_size, 0, !dbg !44
  %le.i64 = zext i1 %le to i64, !dbg !44
  %cond65 = trunc i64 %le.i64 to i1, !dbg !44
  br i1 %cond65, label %then66, label %else67, !dbg !44

then58:                                           ; preds = %then45
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !44

else59:                                           ; preds = %then45
  br label %merge60, !dbg !44

merge60:                                          ; preds = %else59
  br label %merge47, !dbg !44

then66:                                           ; preds = %merge47
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !45

else67:                                           ; preds = %merge47
  br label %merge68, !dbg !45

merge68:                                          ; preds = %else67
  %config69 = load i64, ptr %config, align 8, !dbg !45, !tbaa !5
  %s.ptr70 = inttoptr i64 %config69 to ptr, !dbg !45
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !45
  %stack_size72 = load i64, ptr %field71, align 8, !dbg !45
  %config73 = load i64, ptr %config, align 8, !dbg !45, !tbaa !5
  %s.ptr74 = inttoptr i64 %config73 to ptr, !dbg !45
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !45
  %stack_size76 = load i64, ptr %field75, align 8, !dbg !45
  %sub = sub i64 %stack_size76, 1, !dbg !45
  %and = and i64 %stack_size72, %sub, !dbg !45
  %gt77 = icmp sgt i64 %and, 0, !dbg !45
  %gt.i6478 = zext i1 %gt77 to i64, !dbg !45
  %cond79 = trunc i64 %gt.i6478 to i1, !dbg !45
  br i1 %cond79, label %then80, label %else81, !dbg !45

then80:                                           ; preds = %merge68
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !46

else81:                                           ; preds = %merge68
  br label %merge82, !dbg !46

merge82:                                          ; preds = %else81
  %config83 = load i64, ptr %config, align 8, !dbg !46, !tbaa !5
  %s.ptr84 = inttoptr i64 %config83 to ptr, !dbg !46
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 1, !dbg !46
  %memory86 = load i64, ptr %field85, align 8, !dbg !46
  %s.ptr87 = inttoptr i64 %memory86 to ptr, !dbg !46
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 2, !dbg !46
  %page_size = load i64, ptr %field88, align 8, !dbg !46
  %ne = icmp ne i64 %page_size, 65536, !dbg !46
  %ne.i64 = zext i1 %ne to i64, !dbg !46
  %cond89 = trunc i64 %ne.i64 to i1, !dbg !46
  br i1 %cond89, label %then90, label %else91, !dbg !46

then90:                                           ; preds = %merge82
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !47

else91:                                           ; preds = %merge82
  br label %merge92, !dbg !47

merge92:                                          ; preds = %else91
  %config93 = load i64, ptr %config, align 8, !dbg !47, !tbaa !5
  %s.ptr94 = inttoptr i64 %config93 to ptr, !dbg !47
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 1, !dbg !47
  %memory96 = load i64, ptr %field95, align 8, !dbg !47
  %s.ptr97 = inttoptr i64 %memory96 to ptr, !dbg !47
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 0, !dbg !47
  %initial_pages99 = load i64, ptr %field98, align 8, !dbg !47
  %le100 = icmp sle i64 %initial_pages99, 0, !dbg !47
  %le.i64101 = zext i1 %le100 to i64, !dbg !47
  %cond102 = trunc i64 %le.i64101 to i1, !dbg !47
  br i1 %cond102, label %then103, label %else104, !dbg !47

then103:                                          ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !48

else104:                                          ; preds = %merge92
  br label %merge105, !dbg !48

merge105:                                         ; preds = %else104
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !49
}

define i64 @wasm_memory_bytes(i64 %0) !dbg !50 {
entry:
  %config = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %config, align 8, !dbg !49
  %config1 = load i64, ptr %config, align 8, !dbg !51, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %initial_pages = load i64, ptr %field, align 8, !dbg !51
  %config2 = load i64, ptr %config, align 8, !dbg !51, !tbaa !5
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !51
  %page_size = load i64, ptr %field4, align 8, !dbg !51
  %mul = mul i64 %initial_pages, %page_size, !dbg !51
  ret i64 %mul, !dbg !51
}

define i64 @wasm_max_memory_bytes(i64 %0) !dbg !52 {
entry:
  %config = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %config, align 8, !dbg !51
  %config1 = load i64, ptr %config, align 8, !dbg !53, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !53
  %max_pages = load i64, ptr %field, align 8, !dbg !53
  %config2 = load i64, ptr %config, align 8, !dbg !53, !tbaa !5
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !53
  %page_size = load i64, ptr %field4, align 8, !dbg !53
  %mul = mul i64 %max_pages, %page_size, !dbg !53
  ret i64 %mul, !dbg !53
}

define i64 @wasm_needs_js_glue(i64 %0) !dbg !54 {
entry:
  %target = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %target, align 8, !dbg !53
  %target1 = load i64, ptr %target, align 8, !dbg !57, !tbaa !5
  %call = call i64 @wasm_target_name(i64 %target1), !dbg !57
  %name = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %name, align 8, !dbg !57
    #dbg_declare(ptr %name, !56, !DIExpression(), !58)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !57
  %cond = trunc i64 %streq to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i64 1, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  ret i64 0, !dbg !60
}

define i64 @wasm_supports_filesystem(i64 %0) !dbg !61 {
entry:
  %target = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %target, align 8, !dbg !60
  %target1 = load i64, ptr %target, align 8, !dbg !64, !tbaa !5
  %call = call i64 @wasm_target_name(i64 %target1), !dbg !64
  %name = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %name, align 8, !dbg !64
    #dbg_declare(ptr %name, !63, !DIExpression(), !65)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !64
  %cond = trunc i64 %streq to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret i64 1, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %streq2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !66
  %cond3 = trunc i64 %streq2 to i1, !dbg !66
  br i1 %cond3, label %then4, label %else5, !dbg !66

then4:                                            ; preds = %merge
  ret i64 1, !dbg !67

else5:                                            ; preds = %merge
  br label %merge6, !dbg !67

merge6:                                           ; preds = %else5
  ret i64 0, !dbg !68
}

define i64 @wasm_supports_networking(i64 %0) !dbg !69 {
entry:
  %target = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %target, align 8, !dbg !68
  %target1 = load i64, ptr %target, align 8, !dbg !72, !tbaa !5
  %call = call i64 @wasm_target_name(i64 %target1), !dbg !72
  %name = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %name, align 8, !dbg !72
    #dbg_declare(ptr %name, !71, !DIExpression(), !73)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !72
  %cond = trunc i64 %streq to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret i64 1, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %streq2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !74
  %cond3 = trunc i64 %streq2 to i1, !dbg !74
  br i1 %cond3, label %then4, label %else5, !dbg !74

then4:                                            ; preds = %merge
  ret i64 1, !dbg !75

else5:                                            ; preds = %merge
  br label %merge6, !dbg !75

merge6:                                           ; preds = %else5
  %streq7 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !75
  %cond8 = trunc i64 %streq7 to i1, !dbg !75
  br i1 %cond8, label %then9, label %else10, !dbg !75

then9:                                            ; preds = %merge6
  ret i64 1, !dbg !76

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !76

merge11:                                          ; preds = %else10
  ret i64 0, !dbg !77
}

define i64 @wasi_core_import_count() !dbg !78 {
entry:
  ret i64 15, !dbg !79
}

define i64 @wasi_import_name(i64 %0) !dbg !80 {
entry:
  %index = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %index, align 8, !dbg !79
  %index1 = load i64, ptr %index, align 8, !dbg !79, !tbaa !5
  %eq = icmp eq i64 %index1, 0, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !81, !tbaa !5
  %eq3 = icmp eq i64 %index2, 1, !dbg !81
  %eq.i644 = zext i1 %eq3 to i64, !dbg !81
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !81
  br i1 %cond5, label %then6, label %else7, !dbg !81

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !82

else7:                                            ; preds = %merge
  br label %merge8, !dbg !82

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !82, !tbaa !5
  %eq10 = icmp eq i64 %index9, 2, !dbg !82
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !82
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !82
  br i1 %cond12, label %then13, label %else14, !dbg !82

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !83

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !83

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !83, !tbaa !5
  %eq17 = icmp eq i64 %index16, 3, !dbg !83
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !83
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !83
  br i1 %cond19, label %then20, label %else21, !dbg !83

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !84

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !84

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !84, !tbaa !5
  %eq24 = icmp eq i64 %index23, 4, !dbg !84
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !84
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !84
  br i1 %cond26, label %then27, label %else28, !dbg !84

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !85

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !85

merge29:                                          ; preds = %else28
  %index30 = load i64, ptr %index, align 8, !dbg !85, !tbaa !5
  %eq31 = icmp eq i64 %index30, 5, !dbg !85
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !85
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !85
  br i1 %cond33, label %then34, label %else35, !dbg !85

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !86

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !86

merge36:                                          ; preds = %else35
  %index37 = load i64, ptr %index, align 8, !dbg !86, !tbaa !5
  %eq38 = icmp eq i64 %index37, 6, !dbg !86
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !86
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !86
  br i1 %cond40, label %then41, label %else42, !dbg !86

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !87

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !87

merge43:                                          ; preds = %else42
  %index44 = load i64, ptr %index, align 8, !dbg !87, !tbaa !5
  %eq45 = icmp eq i64 %index44, 7, !dbg !87
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !87
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !87
  br i1 %cond47, label %then48, label %else49, !dbg !87

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !88

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !88

merge50:                                          ; preds = %else49
  %index51 = load i64, ptr %index, align 8, !dbg !88, !tbaa !5
  %eq52 = icmp eq i64 %index51, 8, !dbg !88
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !88
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !88
  br i1 %cond54, label %then55, label %else56, !dbg !88

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !89

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !89

merge57:                                          ; preds = %else56
  %index58 = load i64, ptr %index, align 8, !dbg !89, !tbaa !5
  %eq59 = icmp eq i64 %index58, 9, !dbg !89
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !89
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !89
  br i1 %cond61, label %then62, label %else63, !dbg !89

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !90

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !90

merge64:                                          ; preds = %else63
  %index65 = load i64, ptr %index, align 8, !dbg !90, !tbaa !5
  %eq66 = icmp eq i64 %index65, 10, !dbg !90
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !90
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !90
  br i1 %cond68, label %then69, label %else70, !dbg !90

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !91

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !91

merge71:                                          ; preds = %else70
  %index72 = load i64, ptr %index, align 8, !dbg !91, !tbaa !5
  %eq73 = icmp eq i64 %index72, 11, !dbg !91
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !91
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !91
  br i1 %cond75, label %then76, label %else77, !dbg !91

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !92

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !92

merge78:                                          ; preds = %else77
  %index79 = load i64, ptr %index, align 8, !dbg !92, !tbaa !5
  %eq80 = icmp eq i64 %index79, 12, !dbg !92
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !92
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !92
  br i1 %cond82, label %then83, label %else84, !dbg !92

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !93

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !93

merge85:                                          ; preds = %else84
  %index86 = load i64, ptr %index, align 8, !dbg !93, !tbaa !5
  %eq87 = icmp eq i64 %index86, 13, !dbg !93
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !93
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !93
  br i1 %cond89, label %then90, label %else91, !dbg !93

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !94

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !94

merge92:                                          ; preds = %else91
  %index93 = load i64, ptr %index, align 8, !dbg !94, !tbaa !5
  %eq94 = icmp eq i64 %index93, 14, !dbg !94
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !94
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !94
  br i1 %cond96, label %then97, label %else98, !dbg !94

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !95

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !95

merge99:                                          ; preds = %else98
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !96
}

define i64 @wasm_default_exports() !dbg !97 {
entry:
  ret i64 5, !dbg !98
}

define i64 @wasm_export_name(i64 %0) !dbg !99 {
entry:
  %index = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %index, align 8, !dbg !98
  %index1 = load i64, ptr %index, align 8, !dbg !98, !tbaa !5
  %eq = icmp eq i64 %index1, 0, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !100, !tbaa !5
  %eq3 = icmp eq i64 %index2, 1, !dbg !100
  %eq.i644 = zext i1 %eq3 to i64, !dbg !100
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !100
  br i1 %cond5, label %then6, label %else7, !dbg !100

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !101

else7:                                            ; preds = %merge
  br label %merge8, !dbg !101

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !101, !tbaa !5
  %eq10 = icmp eq i64 %index9, 2, !dbg !101
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !101
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !101
  br i1 %cond12, label %then13, label %else14, !dbg !101

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !102

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !102

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !102, !tbaa !5
  %eq17 = icmp eq i64 %index16, 3, !dbg !102
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !102
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !102
  br i1 %cond19, label %then20, label %else21, !dbg !102

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !103

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !103

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !103, !tbaa !5
  %eq24 = icmp eq i64 %index23, 4, !dbg !103
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !103
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !103
  br i1 %cond26, label %then27, label %else28, !dbg !103

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !104

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !104

merge29:                                          ; preds = %else28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !105
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/platform/wasm.vl", directory: ".")
!2 = distinct !DISubprogram(name: "wasm_target_name", linkageName: "wasm_target_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 129, column: 37, scope: !2)
!10 = !DILocation(line: 126, column: 37, scope: !2)
!11 = !DILocation(line: 127, column: 34, scope: !2)
!12 = !DILocation(line: 128, column: 34, scope: !2)
!13 = distinct !DISubprogram(name: "wasm_feature_name", linkageName: "wasm_feature_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 142, column: 46, scope: !13)
!15 = !DILocation(line: 135, column: 48, scope: !13)
!16 = !DILocation(line: 136, column: 48, scope: !13)
!17 = !DILocation(line: 137, column: 42, scope: !13)
!18 = !DILocation(line: 138, column: 45, scope: !13)
!19 = !DILocation(line: 139, column: 46, scope: !13)
!20 = !DILocation(line: 140, column: 55, scope: !13)
!21 = !DILocation(line: 141, column: 40, scope: !13)
!22 = distinct !DISubprogram(name: "wasm_import_kind_name", linkageName: "wasm_import_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 151, column: 46, scope: !22)
!24 = !DILocation(line: 148, column: 48, scope: !22)
!25 = !DILocation(line: 149, column: 46, scope: !22)
!26 = !DILocation(line: 150, column: 45, scope: !22)
!27 = distinct !DISubprogram(name: "new_wasm_memory_config", linkageName: "new_wasm_memory_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 160, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "new_wasm_runtime_config", linkageName: "new_wasm_runtime_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 170, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "config_for_wasm_target", linkageName: "config_for_wasm_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 190, column: 9, scope: !31)
!33 = !DILocation(line: 210, column: 9, scope: !31)
!34 = !DILocation(line: 230, column: 9, scope: !31)
!35 = !DILocation(line: 250, column: 5, scope: !31)
!36 = distinct !DISubprogram(name: "validate_wasm_config", linkageName: "validate_wasm_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38}
!38 = !DILocalVariable(name: "tname", scope: !36, file: !1, line: 268, type: !39)
!39 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!40 = !DILocation(line: 260, column: 13, scope: !36)
!41 = !DILocation(line: 265, column: 13, scope: !36)
!42 = !DILocation(line: 268, column: 5, scope: !36)
!43 = !DILocation(line: 268, scope: !36)
!44 = !DILocation(line: 271, column: 13, scope: !36)
!45 = !DILocation(line: 275, column: 9, scope: !36)
!46 = !DILocation(line: 279, column: 9, scope: !36)
!47 = !DILocation(line: 282, column: 9, scope: !36)
!48 = !DILocation(line: 285, column: 9, scope: !36)
!49 = !DILocation(line: 287, column: 5, scope: !36)
!50 = distinct !DISubprogram(name: "wasm_memory_bytes", linkageName: "wasm_memory_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 295, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "wasm_max_memory_bytes", linkageName: "wasm_max_memory_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 299, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "wasm_needs_js_glue", linkageName: "wasm_needs_js_glue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "name", scope: !54, file: !1, line: 307, type: !39)
!57 = !DILocation(line: 307, column: 5, scope: !54)
!58 = !DILocation(line: 307, scope: !54)
!59 = !DILocation(line: 309, column: 9, scope: !54)
!60 = !DILocation(line: 311, column: 5, scope: !54)
!61 = distinct !DISubprogram(name: "wasm_supports_filesystem", linkageName: "wasm_supports_filesystem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63}
!63 = !DILocalVariable(name: "name", scope: !61, file: !1, line: 315, type: !39)
!64 = !DILocation(line: 315, column: 5, scope: !61)
!65 = !DILocation(line: 315, scope: !61)
!66 = !DILocation(line: 317, column: 9, scope: !61)
!67 = !DILocation(line: 320, column: 9, scope: !61)
!68 = !DILocation(line: 322, column: 5, scope: !61)
!69 = distinct !DISubprogram(name: "wasm_supports_networking", linkageName: "wasm_supports_networking", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71}
!71 = !DILocalVariable(name: "name", scope: !69, file: !1, line: 326, type: !39)
!72 = !DILocation(line: 326, column: 5, scope: !69)
!73 = !DILocation(line: 326, scope: !69)
!74 = !DILocation(line: 329, column: 9, scope: !69)
!75 = !DILocation(line: 332, column: 9, scope: !69)
!76 = !DILocation(line: 335, column: 9, scope: !69)
!77 = !DILocation(line: 337, column: 5, scope: !69)
!78 = distinct !DISubprogram(name: "wasi_core_import_count", linkageName: "wasi_core_import_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 345, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "wasi_import_name", linkageName: "wasi_import_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 349, column: 21, scope: !80)
!82 = !DILocation(line: 350, column: 21, scope: !80)
!83 = !DILocation(line: 351, column: 21, scope: !80)
!84 = !DILocation(line: 352, column: 21, scope: !80)
!85 = !DILocation(line: 353, column: 21, scope: !80)
!86 = !DILocation(line: 354, column: 21, scope: !80)
!87 = !DILocation(line: 355, column: 21, scope: !80)
!88 = !DILocation(line: 356, column: 21, scope: !80)
!89 = !DILocation(line: 357, column: 21, scope: !80)
!90 = !DILocation(line: 358, column: 21, scope: !80)
!91 = !DILocation(line: 359, column: 22, scope: !80)
!92 = !DILocation(line: 360, column: 22, scope: !80)
!93 = !DILocation(line: 361, column: 22, scope: !80)
!94 = !DILocation(line: 362, column: 22, scope: !80)
!95 = !DILocation(line: 363, column: 22, scope: !80)
!96 = !DILocation(line: 364, column: 5, scope: !80)
!97 = distinct !DISubprogram(name: "wasm_default_exports", linkageName: "wasm_default_exports", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 372, column: 5, scope: !97)
!99 = distinct !DISubprogram(name: "wasm_export_name", linkageName: "wasm_export_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 376, column: 21, scope: !99)
!101 = !DILocation(line: 377, column: 21, scope: !99)
!102 = !DILocation(line: 378, column: 21, scope: !99)
!103 = !DILocation(line: 379, column: 21, scope: !99)
!104 = !DILocation(line: 380, column: 21, scope: !99)
!105 = !DILocation(line: 381, column: 5, scope: !99)
