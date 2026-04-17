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

define i64 @WasmMemoryConfig.__field_get_initial_pages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %initial_pages = load i64, ptr %f.ptr, align 8
  ret i64 %initial_pages
}

define i64 @WasmMemoryConfig.__field_set_initial_pages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_max_pages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %max_pages = load i64, ptr %f.ptr, align 8
  ret i64 %max_pages
}

define i64 @WasmMemoryConfig.__field_set_max_pages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_page_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %page_size = load i64, ptr %f.ptr, align 8
  ret i64 %page_size
}

define i64 @WasmMemoryConfig.__field_set_page_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_shared(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %shared = load i64, ptr %f.ptr, align 8
  ret i64 %shared
}

define i64 @WasmMemoryConfig.__field_set_shared(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmMemoryConfig.__field_get_memory64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %memory64 = load i64, ptr %f.ptr, align 8
  ret i64 %memory64
}

define i64 @WasmMemoryConfig.__field_set_memory64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_module_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @WasmImport.__field_set_module_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_field_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @WasmImport.__field_set_field_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @WasmImport.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImport.__field_get_type_sig(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_sig = load i64, ptr %f.ptr, align 8
  ret i64 %type_sig
}

define i64 @WasmImport.__field_set_type_sig(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @WasmRuntimeConfig.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_memory(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %memory = load i64, ptr %f.ptr, align 8
  ret i64 %memory
}

define i64 @WasmRuntimeConfig.__field_set_memory(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_stack_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @WasmRuntimeConfig.__field_set_stack_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_bulk_memory(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %enable_bulk_memory = load i64, ptr %f.ptr, align 8
  ret i64 %enable_bulk_memory
}

define i64 @WasmRuntimeConfig.__field_set_enable_bulk_memory(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_simd(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %enable_simd = load i64, ptr %f.ptr, align 8
  ret i64 %enable_simd
}

define i64 @WasmRuntimeConfig.__field_set_enable_simd(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_threads(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %enable_threads = load i64, ptr %f.ptr, align 8
  ret i64 %enable_threads
}

define i64 @WasmRuntimeConfig.__field_set_enable_threads(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_tail_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %enable_tail_call = load i64, ptr %f.ptr, align 8
  ret i64 %enable_tail_call
}

define i64 @WasmRuntimeConfig.__field_set_enable_tail_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_enable_exceptions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %enable_exceptions = load i64, ptr %f.ptr, align 8
  ret i64 %enable_exceptions
}

define i64 @WasmRuntimeConfig.__field_set_enable_exceptions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_max_table_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %max_table_size = load i64, ptr %f.ptr, align 8
  ret i64 %max_table_size
}

define i64 @WasmRuntimeConfig.__field_set_max_table_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmRuntimeConfig.__field_get_num_wasi_imports(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %num_wasi_imports = load i64, ptr %f.ptr, align 8
  ret i64 %num_wasi_imports
}

define i64 @WasmRuntimeConfig.__field_set_num_wasi_imports(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmExportEntry.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @WasmExportEntry.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmExportEntry.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @WasmExportEntry.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmExportEntry.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @WasmExportEntry.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @wasm_target_name(i64 %0) !dbg !2 {
entry:
  %target = alloca i64, align 8
  store i64 %0, ptr %target, align 8
  %target1 = load i64, ptr %target, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %target1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @wasm_feature_name(i64 %0) !dbg !9 {
entry:
  %feature = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %feature, align 8, !dbg !5
  %feature1 = load i64, ptr %feature, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %feature1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !10
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !16
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !17
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !17

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !10
}

define ptr @wasm_import_kind_name(i64 %0) !dbg !18 {
entry:
  %kind = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %kind, align 8, !dbg !10
  %kind1 = load i64, ptr %kind, align 8, !dbg !10
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %kind1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !19
}

define ptr @new_wasm_memory_config() !dbg !23 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 4, ptr %field, align 8, !dbg !24
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 16384, ptr %field1, align 8, !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 65536, ptr %field2, align 8, !dbg !24
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 0, ptr %field3, align 8, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !24
  store i64 0, ptr %field4, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

declare noalias ptr @malloc(i32)

define ptr @new_wasm_runtime_config() !dbg !25 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 1, ptr %field, align 8, !dbg !26
  %call = call ptr @new_wasm_memory_config(), !dbg !26
  %r.nat = ptrtoint ptr %call to i64, !dbg !26
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %r.nat, ptr %field1, align 8, !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 131072, ptr %field2, align 8, !dbg !26
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 1, ptr %field3, align 8, !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !26
  store i64 0, ptr %field4, align 8, !dbg !26
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !26
  store i64 0, ptr %field5, align 8, !dbg !26
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !26
  store i64 0, ptr %field6, align 8, !dbg !26
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !26
  store i64 0, ptr %field7, align 8, !dbg !26
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !26
  store i64 1024, ptr %field8, align 8, !dbg !26
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !26
  store i64 15, ptr %field9, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26
}

define ptr @config_for_wasm_target(ptr %0) !dbg !27 {
entry:
  %target_name = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %target_name, align 8, !dbg !26
  %target_name1 = load ptr, ptr %target_name, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %target_name1 to i64, !dbg !26
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !26
  %cond = trunc i64 %streq to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 0, ptr %field, align 8, !dbg !28
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 0, !dbg !28
  store i64 4, ptr %field3, align 8, !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 1, !dbg !28
  store i64 4096, ptr %field4, align 8, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 2, !dbg !28
  store i64 65536, ptr %field5, align 8, !dbg !28
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 3, !dbg !28
  store i64 0, ptr %field6, align 8, !dbg !28
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct2, i32 0, i32 4, !dbg !28
  store i64 0, ptr %field7, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct2 to i64, !dbg !28
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %struct.i64, ptr %field8, align 8, !dbg !28
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 65536, ptr %field9, align 8, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 1, ptr %field10, align 8, !dbg !28
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 0, ptr %field11, align 8, !dbg !28
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !28
  store i64 0, ptr %field12, align 8, !dbg !28
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !28
  store i64 0, ptr %field13, align 8, !dbg !28
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !28
  store i64 0, ptr %field14, align 8, !dbg !28
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !28
  store i64 1024, ptr %field15, align 8, !dbg !28
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !28
  store i64 0, ptr %field16, align 8, !dbg !28
  %struct.i6417 = ptrtoint ptr %struct to i64, !dbg !28
  %ret.ptr = inttoptr i64 %struct.i6417 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %target_name18 = load ptr, ptr %target_name, align 8, !dbg !28
  %v.i6419 = ptrtoint ptr %target_name18 to i64, !dbg !28
  %streq20 = call i64 @str_eq(i64 %v.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !28
  %cond21 = trunc i64 %streq20 to i1, !dbg !28
  br i1 %cond21, label %then22, label %else23, !dbg !28

then22:                                           ; preds = %merge
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !29
  store i64 1, ptr %field26, align 8, !dbg !29
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !29
  store i64 4, ptr %field28, align 8, !dbg !29
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !29
  store i64 16384, ptr %field29, align 8, !dbg !29
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !29
  store i64 65536, ptr %field30, align 8, !dbg !29
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !29
  store i64 0, ptr %field31, align 8, !dbg !29
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 4, !dbg !29
  store i64 0, ptr %field32, align 8, !dbg !29
  %struct.i6433 = ptrtoint ptr %struct27 to i64, !dbg !29
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !29
  store i64 %struct.i6433, ptr %field34, align 8, !dbg !29
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 2, !dbg !29
  store i64 131072, ptr %field35, align 8, !dbg !29
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 3, !dbg !29
  store i64 1, ptr %field36, align 8, !dbg !29
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 4, !dbg !29
  store i64 0, ptr %field37, align 8, !dbg !29
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 5, !dbg !29
  store i64 0, ptr %field38, align 8, !dbg !29
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 6, !dbg !29
  store i64 0, ptr %field39, align 8, !dbg !29
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 7, !dbg !29
  store i64 0, ptr %field40, align 8, !dbg !29
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 8, !dbg !29
  store i64 1024, ptr %field41, align 8, !dbg !29
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 9, !dbg !29
  store i64 15, ptr %field42, align 8, !dbg !29
  %struct.i6443 = ptrtoint ptr %struct25 to i64, !dbg !29
  %ret.ptr44 = inttoptr i64 %struct.i6443 to ptr, !dbg !29
  ret ptr %ret.ptr44, !dbg !29

else23:                                           ; preds = %merge
  br label %merge24, !dbg !29

merge24:                                          ; preds = %else23
  %target_name45 = load ptr, ptr %target_name, align 8, !dbg !29
  %v.i6446 = ptrtoint ptr %target_name45 to i64, !dbg !29
  %streq47 = call i64 @str_eq(i64 %v.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !29
  %cond48 = trunc i64 %streq47 to i1, !dbg !29
  br i1 %cond48, label %then49, label %else50, !dbg !29

then49:                                           ; preds = %merge24
  %struct52 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 0, !dbg !30
  store i64 2, ptr %field53, align 8, !dbg !30
  %struct54 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 0, !dbg !30
  store i64 4, ptr %field55, align 8, !dbg !30
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 1, !dbg !30
  store i64 8192, ptr %field56, align 8, !dbg !30
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 2, !dbg !30
  store i64 65536, ptr %field57, align 8, !dbg !30
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 3, !dbg !30
  store i64 0, ptr %field58, align 8, !dbg !30
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 4, !dbg !30
  store i64 0, ptr %field59, align 8, !dbg !30
  %struct.i6460 = ptrtoint ptr %struct54 to i64, !dbg !30
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 1, !dbg !30
  store i64 %struct.i6460, ptr %field61, align 8, !dbg !30
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 2, !dbg !30
  store i64 65536, ptr %field62, align 8, !dbg !30
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 3, !dbg !30
  store i64 1, ptr %field63, align 8, !dbg !30
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 4, !dbg !30
  store i64 1, ptr %field64, align 8, !dbg !30
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 5, !dbg !30
  store i64 0, ptr %field65, align 8, !dbg !30
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 6, !dbg !30
  store i64 0, ptr %field66, align 8, !dbg !30
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 7, !dbg !30
  store i64 0, ptr %field67, align 8, !dbg !30
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 8, !dbg !30
  store i64 1024, ptr %field68, align 8, !dbg !30
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 9, !dbg !30
  store i64 15, ptr %field69, align 8, !dbg !30
  %struct.i6470 = ptrtoint ptr %struct52 to i64, !dbg !30
  %ret.ptr71 = inttoptr i64 %struct.i6470 to ptr, !dbg !30
  ret ptr %ret.ptr71, !dbg !30

else50:                                           ; preds = %merge24
  br label %merge51, !dbg !30

merge51:                                          ; preds = %else50
  %call = call ptr @new_wasm_runtime_config(), !dbg !31
  %r.nat = ptrtoint ptr %call to i64, !dbg !31
  %ret.ptr72 = inttoptr i64 %r.nat to ptr, !dbg !31
  ret ptr %ret.ptr72, !dbg !31
}

declare i64 @str_eq(ptr, ptr)

define ptr @validate_wasm_config(ptr %0) !dbg !32 {
entry:
  %config = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %config, align 8, !dbg !31
  %config1 = load ptr, ptr %config, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !31
  %enable_threads = load i64, ptr %field, align 8, !dbg !31
  %eq = icmp eq i64 %enable_threads, 1, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %config2 = load ptr, ptr %config, align 8, !dbg !31
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !31
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !31
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !31
  %memory = load i64, ptr %field5, align 8, !dbg !31
  %s.ptr6 = inttoptr i64 %memory to ptr, !dbg !31
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !31
  %shared = load i64, ptr %field7, align 8, !dbg !31
  %not.cmp = icmp eq i64 %shared, 0, !dbg !31
  %not = zext i1 %not.cmp to i64, !dbg !31
  %cond8 = trunc i64 %not to i1, !dbg !31
  br i1 %cond8, label %then9, label %else10, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else ], !dbg !36
  %config12 = load ptr, ptr %config, align 8, !dbg !36
  %v.i6413 = ptrtoint ptr %config12 to i64, !dbg !36
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !36
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !36
  %memory16 = load i64, ptr %field15, align 8, !dbg !36
  %s.ptr17 = inttoptr i64 %memory16 to ptr, !dbg !36
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !36
  %max_pages = load i64, ptr %field18, align 8, !dbg !36
  %gt = icmp sgt i64 %max_pages, 0, !dbg !36
  %gt.i64 = zext i1 %gt to i64, !dbg !36
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !36
  br i1 %cond19, label %then20, label %else21, !dbg !36

then9:                                            ; preds = %then
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !36

else10:                                           ; preds = %then
  br label %merge11, !dbg !36

merge11:                                          ; preds = %else10
  br label %merge, !dbg !36

then20:                                           ; preds = %merge
  %config23 = load ptr, ptr %config, align 8, !dbg !36
  %v.i6424 = ptrtoint ptr %config23 to i64, !dbg !36
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !36
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !36
  %memory27 = load i64, ptr %field26, align 8, !dbg !36
  %s.ptr28 = inttoptr i64 %memory27 to ptr, !dbg !36
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !36
  %initial_pages = load i64, ptr %field29, align 8, !dbg !36
  %config30 = load ptr, ptr %config, align 8, !dbg !36
  %v.i6431 = ptrtoint ptr %config30 to i64, !dbg !36
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !36
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !36
  %memory34 = load i64, ptr %field33, align 8, !dbg !36
  %s.ptr35 = inttoptr i64 %memory34 to ptr, !dbg !36
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !36
  %max_pages37 = load i64, ptr %field36, align 8, !dbg !36
  %gt38 = icmp sgt i64 %initial_pages, %max_pages37, !dbg !36
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !36
  %cond40 = trunc i64 %gt.i6439 to i1, !dbg !36
  br i1 %cond40, label %then41, label %else42, !dbg !36

else21:                                           ; preds = %merge
  br label %merge22, !dbg !37

merge22:                                          ; preds = %else21, %merge43
  %ifval44 = phi i64 [ 0, %merge43 ], [ 0, %else21 ], !dbg !37
  %config45 = load ptr, ptr %config, align 8, !dbg !38
  %v.i6446 = ptrtoint ptr %config45 to i64, !dbg !38
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !38
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !38
  %target = load i64, ptr %field48, align 8, !dbg !38
  %a.ptr = inttoptr i64 %target to ptr, !dbg !38
  %call = call ptr @wasm_target_name(ptr %a.ptr), !dbg !38
  %r.nat = ptrtoint ptr %call to i64, !dbg !38
  %tname = alloca i64, align 8, !dbg !38
  store i64 %r.nat, ptr %tname, align 8, !dbg !38
    #dbg_declare(ptr %tname, !34, !DIExpression(), !39)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !38
  %cond49 = trunc i64 %streq to i1, !dbg !38
  br i1 %cond49, label %then50, label %else51, !dbg !38

then41:                                           ; preds = %then20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !37

else42:                                           ; preds = %then20
  br label %merge43, !dbg !37

merge43:                                          ; preds = %else42
  br label %merge22, !dbg !37

then50:                                           ; preds = %merge22
  %config53 = load ptr, ptr %config, align 8, !dbg !38
  %v.i6454 = ptrtoint ptr %config53 to i64, !dbg !38
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !38
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 1, !dbg !38
  %memory57 = load i64, ptr %field56, align 8, !dbg !38
  %s.ptr58 = inttoptr i64 %memory57 to ptr, !dbg !38
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !38
  %max_pages60 = load i64, ptr %field59, align 8, !dbg !38
  %gt61 = icmp sgt i64 %max_pages60, 4096, !dbg !38
  %gt.i6462 = zext i1 %gt61 to i64, !dbg !38
  %cond63 = trunc i64 %gt.i6462 to i1, !dbg !38
  br i1 %cond63, label %then64, label %else65, !dbg !38

else51:                                           ; preds = %merge22
  br label %merge52, !dbg !40

merge52:                                          ; preds = %else51, %merge66
  %ifval67 = phi i64 [ 0, %merge66 ], [ 0, %else51 ], !dbg !40
  %config68 = load ptr, ptr %config, align 8, !dbg !40
  %v.i6469 = ptrtoint ptr %config68 to i64, !dbg !40
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !40
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !40
  %stack_size = load i64, ptr %field71, align 8, !dbg !40
  %le = icmp sle i64 %stack_size, 0, !dbg !40
  %le.i64 = zext i1 %le to i64, !dbg !40
  %cond72 = trunc i64 %le.i64 to i1, !dbg !40
  br i1 %cond72, label %then73, label %else74, !dbg !40

then64:                                           ; preds = %then50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !40

else65:                                           ; preds = %then50
  br label %merge66, !dbg !40

merge66:                                          ; preds = %else65
  br label %merge52, !dbg !40

then73:                                           ; preds = %merge52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !41

else74:                                           ; preds = %merge52
  br label %merge75, !dbg !41

merge75:                                          ; preds = %else74
  %config76 = load ptr, ptr %config, align 8, !dbg !41
  %v.i6477 = ptrtoint ptr %config76 to i64, !dbg !41
  %s.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !41
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !41
  %stack_size80 = load i64, ptr %field79, align 8, !dbg !41
  %config81 = load ptr, ptr %config, align 8, !dbg !41
  %v.i6482 = ptrtoint ptr %config81 to i64, !dbg !41
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !41
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 2, !dbg !41
  %stack_size85 = load i64, ptr %field84, align 8, !dbg !41
  %sub = sub i64 %stack_size85, 1, !dbg !41
  %and = and i64 %stack_size80, %sub, !dbg !41
  %gt86 = icmp sgt i64 %and, 0, !dbg !41
  %gt.i6487 = zext i1 %gt86 to i64, !dbg !41
  %cond88 = trunc i64 %gt.i6487 to i1, !dbg !41
  br i1 %cond88, label %then89, label %else90, !dbg !41

then89:                                           ; preds = %merge75
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !42

else90:                                           ; preds = %merge75
  br label %merge91, !dbg !42

merge91:                                          ; preds = %else90
  %config92 = load ptr, ptr %config, align 8, !dbg !42
  %v.i6493 = ptrtoint ptr %config92 to i64, !dbg !42
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !42
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 1, !dbg !42
  %memory96 = load i64, ptr %field95, align 8, !dbg !42
  %s.ptr97 = inttoptr i64 %memory96 to ptr, !dbg !42
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 2, !dbg !42
  %page_size = load i64, ptr %field98, align 8, !dbg !42
  %ne = icmp ne i64 %page_size, 65536, !dbg !42
  %ne.i64 = zext i1 %ne to i64, !dbg !42
  %cond99 = trunc i64 %ne.i64 to i1, !dbg !42
  br i1 %cond99, label %then100, label %else101, !dbg !42

then100:                                          ; preds = %merge91
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !43

else101:                                          ; preds = %merge91
  br label %merge102, !dbg !43

merge102:                                         ; preds = %else101
  %config103 = load ptr, ptr %config, align 8, !dbg !43
  %v.i64104 = ptrtoint ptr %config103 to i64, !dbg !43
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !43
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 1, !dbg !43
  %memory107 = load i64, ptr %field106, align 8, !dbg !43
  %s.ptr108 = inttoptr i64 %memory107 to ptr, !dbg !43
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 0, !dbg !43
  %initial_pages110 = load i64, ptr %field109, align 8, !dbg !43
  %le111 = icmp sle i64 %initial_pages110, 0, !dbg !43
  %le.i64112 = zext i1 %le111 to i64, !dbg !43
  %cond113 = trunc i64 %le.i64112 to i1, !dbg !43
  br i1 %cond113, label %then114, label %else115, !dbg !43

then114:                                          ; preds = %merge102
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !44

else115:                                          ; preds = %merge102
  br label %merge116, !dbg !44

merge116:                                         ; preds = %else115
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !45
}

define i64 @wasm_memory_bytes(ptr %0) !dbg !46 {
entry:
  %config = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %config, align 8, !dbg !45
  %config1 = load ptr, ptr %config, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %initial_pages = load i64, ptr %field, align 8, !dbg !47
  %config2 = load ptr, ptr %config, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !47
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !47
  %page_size = load i64, ptr %field5, align 8, !dbg !47
  %mul = mul i64 %initial_pages, %page_size, !dbg !47
  ret i64 %mul, !dbg !47
}

define i64 @wasm_max_memory_bytes(ptr %0) !dbg !48 {
entry:
  %config = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %config, align 8, !dbg !47
  %config1 = load ptr, ptr %config, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  %max_pages = load i64, ptr %field, align 8, !dbg !49
  %config2 = load ptr, ptr %config, align 8, !dbg !49
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !49
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !49
  %page_size = load i64, ptr %field5, align 8, !dbg !49
  %mul = mul i64 %max_pages, %page_size, !dbg !49
  ret i64 %mul, !dbg !49
}

define i1 @wasm_needs_js_glue(i64 %0) !dbg !50 {
entry:
  %target = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %target, align 8, !dbg !49
  %target1 = load i64, ptr %target, align 8, !dbg !53
  %a.ptr = inttoptr i64 %target1 to ptr, !dbg !53
  %call = call ptr @wasm_target_name(ptr %a.ptr), !dbg !53
  %r.nat = ptrtoint ptr %call to i64, !dbg !53
  %name = alloca i64, align 8, !dbg !53
  store i64 %r.nat, ptr %name, align 8, !dbg !53
    #dbg_declare(ptr %name, !52, !DIExpression(), !54)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !53
  %cond = trunc i64 %streq to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i1 true, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  ret i1 false, !dbg !56
}

define i1 @wasm_supports_filesystem(i64 %0) !dbg !57 {
entry:
  %target = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %target, align 8, !dbg !56
  %target1 = load i64, ptr %target, align 8, !dbg !60
  %a.ptr = inttoptr i64 %target1 to ptr, !dbg !60
  %call = call ptr @wasm_target_name(ptr %a.ptr), !dbg !60
  %r.nat = ptrtoint ptr %call to i64, !dbg !60
  %name = alloca i64, align 8, !dbg !60
  store i64 %r.nat, ptr %name, align 8, !dbg !60
    #dbg_declare(ptr %name, !59, !DIExpression(), !61)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !60
  %cond = trunc i64 %streq to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i1 true, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %streq2 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !62
  %cond3 = trunc i64 %streq2 to i1, !dbg !62
  br i1 %cond3, label %then4, label %else5, !dbg !62

then4:                                            ; preds = %merge
  ret i1 true, !dbg !63

else5:                                            ; preds = %merge
  br label %merge6, !dbg !63

merge6:                                           ; preds = %else5
  ret i1 false, !dbg !64
}

define i1 @wasm_supports_networking(i64 %0) !dbg !65 {
entry:
  %target = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %target, align 8, !dbg !64
  %target1 = load i64, ptr %target, align 8, !dbg !68
  %a.ptr = inttoptr i64 %target1 to ptr, !dbg !68
  %call = call ptr @wasm_target_name(ptr %a.ptr), !dbg !68
  %r.nat = ptrtoint ptr %call to i64, !dbg !68
  %name = alloca i64, align 8, !dbg !68
  store i64 %r.nat, ptr %name, align 8, !dbg !68
    #dbg_declare(ptr %name, !67, !DIExpression(), !69)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !68
  %cond = trunc i64 %streq to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  ret i1 true, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %streq2 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !70
  %cond3 = trunc i64 %streq2 to i1, !dbg !70
  br i1 %cond3, label %then4, label %else5, !dbg !70

then4:                                            ; preds = %merge
  ret i1 true, !dbg !71

else5:                                            ; preds = %merge
  br label %merge6, !dbg !71

merge6:                                           ; preds = %else5
  %streq7 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !71
  %cond8 = trunc i64 %streq7 to i1, !dbg !71
  br i1 %cond8, label %then9, label %else10, !dbg !71

then9:                                            ; preds = %merge6
  ret i1 true, !dbg !72

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !72

merge11:                                          ; preds = %else10
  ret i1 false, !dbg !73
}

define i64 @wasi_core_import_count() !dbg !74 {
entry:
  ret i64 15, !dbg !75
}

define ptr @wasi_import_name(i64 %0) !dbg !76 {
entry:
  %index = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %index, align 8, !dbg !75
  %index1 = load i64, ptr %index, align 8, !dbg !75
  %eq = icmp eq i64 %index1, 0, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !77
  %eq3 = icmp eq i64 %index2, 1, !dbg !77
  %eq.i644 = zext i1 %eq3 to i64, !dbg !77
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !77
  br i1 %cond5, label %then6, label %else7, !dbg !77

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !78

else7:                                            ; preds = %merge
  br label %merge8, !dbg !78

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !78
  %eq10 = icmp eq i64 %index9, 2, !dbg !78
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !78
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !78
  br i1 %cond12, label %then13, label %else14, !dbg !78

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !79

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !79

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !79
  %eq17 = icmp eq i64 %index16, 3, !dbg !79
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !79
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !79
  br i1 %cond19, label %then20, label %else21, !dbg !79

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !80

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !80

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !80
  %eq24 = icmp eq i64 %index23, 4, !dbg !80
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !80
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !80
  br i1 %cond26, label %then27, label %else28, !dbg !80

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !81

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !81

merge29:                                          ; preds = %else28
  %index30 = load i64, ptr %index, align 8, !dbg !81
  %eq31 = icmp eq i64 %index30, 5, !dbg !81
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !81
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !81
  br i1 %cond33, label %then34, label %else35, !dbg !81

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !82

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !82

merge36:                                          ; preds = %else35
  %index37 = load i64, ptr %index, align 8, !dbg !82
  %eq38 = icmp eq i64 %index37, 6, !dbg !82
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !82
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !82
  br i1 %cond40, label %then41, label %else42, !dbg !82

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !83

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !83

merge43:                                          ; preds = %else42
  %index44 = load i64, ptr %index, align 8, !dbg !83
  %eq45 = icmp eq i64 %index44, 7, !dbg !83
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !83
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !83
  br i1 %cond47, label %then48, label %else49, !dbg !83

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !84

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !84

merge50:                                          ; preds = %else49
  %index51 = load i64, ptr %index, align 8, !dbg !84
  %eq52 = icmp eq i64 %index51, 8, !dbg !84
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !84
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !84
  br i1 %cond54, label %then55, label %else56, !dbg !84

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !85

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !85

merge57:                                          ; preds = %else56
  %index58 = load i64, ptr %index, align 8, !dbg !85
  %eq59 = icmp eq i64 %index58, 9, !dbg !85
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !85
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !85
  br i1 %cond61, label %then62, label %else63, !dbg !85

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !86

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !86

merge64:                                          ; preds = %else63
  %index65 = load i64, ptr %index, align 8, !dbg !86
  %eq66 = icmp eq i64 %index65, 10, !dbg !86
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !86
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !86
  br i1 %cond68, label %then69, label %else70, !dbg !86

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !87

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !87

merge71:                                          ; preds = %else70
  %index72 = load i64, ptr %index, align 8, !dbg !87
  %eq73 = icmp eq i64 %index72, 11, !dbg !87
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !87
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !87
  br i1 %cond75, label %then76, label %else77, !dbg !87

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !88

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !88

merge78:                                          ; preds = %else77
  %index79 = load i64, ptr %index, align 8, !dbg !88
  %eq80 = icmp eq i64 %index79, 12, !dbg !88
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !88
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !88
  br i1 %cond82, label %then83, label %else84, !dbg !88

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !89

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !89

merge85:                                          ; preds = %else84
  %index86 = load i64, ptr %index, align 8, !dbg !89
  %eq87 = icmp eq i64 %index86, 13, !dbg !89
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !89
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !89
  br i1 %cond89, label %then90, label %else91, !dbg !89

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !90

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !90

merge92:                                          ; preds = %else91
  %index93 = load i64, ptr %index, align 8, !dbg !90
  %eq94 = icmp eq i64 %index93, 14, !dbg !90
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !90
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !90
  br i1 %cond96, label %then97, label %else98, !dbg !90

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !91

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !91

merge99:                                          ; preds = %else98
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !92
}

define i64 @wasm_default_exports() !dbg !93 {
entry:
  ret i64 5, !dbg !94
}

define ptr @wasm_export_name(i64 %0) !dbg !95 {
entry:
  %index = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %index, align 8, !dbg !94
  %index1 = load i64, ptr %index, align 8, !dbg !94
  %eq = icmp eq i64 %index1, 0, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %cond = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !96
  %eq3 = icmp eq i64 %index2, 1, !dbg !96
  %eq.i644 = zext i1 %eq3 to i64, !dbg !96
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !96
  br i1 %cond5, label %then6, label %else7, !dbg !96

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !97

else7:                                            ; preds = %merge
  br label %merge8, !dbg !97

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !97
  %eq10 = icmp eq i64 %index9, 2, !dbg !97
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !97
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !97
  br i1 %cond12, label %then13, label %else14, !dbg !97

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !98

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !98

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !98
  %eq17 = icmp eq i64 %index16, 3, !dbg !98
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !98
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !98
  br i1 %cond19, label %then20, label %else21, !dbg !98

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !99

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !99

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !99
  %eq24 = icmp eq i64 %index23, 4, !dbg !99
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !99
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !99
  br i1 %cond26, label %then27, label %else28, !dbg !99

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !100

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !100

merge29:                                          ; preds = %else28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !101
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/platform/wasm.vl", directory: ".")
!2 = distinct !DISubprogram(name: "wasm_target_name", linkageName: "wasm_target_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 129, column: 37, scope: !2)
!6 = !DILocation(line: 126, column: 37, scope: !2)
!7 = !DILocation(line: 127, column: 34, scope: !2)
!8 = !DILocation(line: 128, column: 34, scope: !2)
!9 = distinct !DISubprogram(name: "wasm_feature_name", linkageName: "wasm_feature_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 142, column: 46, scope: !9)
!11 = !DILocation(line: 135, column: 48, scope: !9)
!12 = !DILocation(line: 136, column: 48, scope: !9)
!13 = !DILocation(line: 137, column: 42, scope: !9)
!14 = !DILocation(line: 138, column: 45, scope: !9)
!15 = !DILocation(line: 139, column: 46, scope: !9)
!16 = !DILocation(line: 140, column: 55, scope: !9)
!17 = !DILocation(line: 141, column: 40, scope: !9)
!18 = distinct !DISubprogram(name: "wasm_import_kind_name", linkageName: "wasm_import_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 151, column: 46, scope: !18)
!20 = !DILocation(line: 148, column: 48, scope: !18)
!21 = !DILocation(line: 149, column: 46, scope: !18)
!22 = !DILocation(line: 150, column: 45, scope: !18)
!23 = distinct !DISubprogram(name: "new_wasm_memory_config", linkageName: "new_wasm_memory_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 160, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "new_wasm_runtime_config", linkageName: "new_wasm_runtime_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 170, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "config_for_wasm_target", linkageName: "config_for_wasm_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 190, column: 9, scope: !27)
!29 = !DILocation(line: 210, column: 9, scope: !27)
!30 = !DILocation(line: 230, column: 9, scope: !27)
!31 = !DILocation(line: 250, column: 5, scope: !27)
!32 = distinct !DISubprogram(name: "validate_wasm_config", linkageName: "validate_wasm_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34}
!34 = !DILocalVariable(name: "tname", scope: !32, file: !1, line: 268, type: !35)
!35 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!36 = !DILocation(line: 260, column: 13, scope: !32)
!37 = !DILocation(line: 265, column: 13, scope: !32)
!38 = !DILocation(line: 268, column: 5, scope: !32)
!39 = !DILocation(line: 268, scope: !32)
!40 = !DILocation(line: 271, column: 13, scope: !32)
!41 = !DILocation(line: 275, column: 9, scope: !32)
!42 = !DILocation(line: 279, column: 9, scope: !32)
!43 = !DILocation(line: 282, column: 9, scope: !32)
!44 = !DILocation(line: 285, column: 9, scope: !32)
!45 = !DILocation(line: 287, column: 5, scope: !32)
!46 = distinct !DISubprogram(name: "wasm_memory_bytes", linkageName: "wasm_memory_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 295, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "wasm_max_memory_bytes", linkageName: "wasm_max_memory_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 299, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "wasm_needs_js_glue", linkageName: "wasm_needs_js_glue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "name", scope: !50, file: !1, line: 307, type: !35)
!53 = !DILocation(line: 307, column: 5, scope: !50)
!54 = !DILocation(line: 307, scope: !50)
!55 = !DILocation(line: 309, column: 9, scope: !50)
!56 = !DILocation(line: 311, column: 5, scope: !50)
!57 = distinct !DISubprogram(name: "wasm_supports_filesystem", linkageName: "wasm_supports_filesystem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "name", scope: !57, file: !1, line: 315, type: !35)
!60 = !DILocation(line: 315, column: 5, scope: !57)
!61 = !DILocation(line: 315, scope: !57)
!62 = !DILocation(line: 317, column: 9, scope: !57)
!63 = !DILocation(line: 320, column: 9, scope: !57)
!64 = !DILocation(line: 322, column: 5, scope: !57)
!65 = distinct !DISubprogram(name: "wasm_supports_networking", linkageName: "wasm_supports_networking", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67}
!67 = !DILocalVariable(name: "name", scope: !65, file: !1, line: 326, type: !35)
!68 = !DILocation(line: 326, column: 5, scope: !65)
!69 = !DILocation(line: 326, scope: !65)
!70 = !DILocation(line: 329, column: 9, scope: !65)
!71 = !DILocation(line: 332, column: 9, scope: !65)
!72 = !DILocation(line: 335, column: 9, scope: !65)
!73 = !DILocation(line: 337, column: 5, scope: !65)
!74 = distinct !DISubprogram(name: "wasi_core_import_count", linkageName: "wasi_core_import_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 345, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "wasi_import_name", linkageName: "wasi_import_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 349, column: 21, scope: !76)
!78 = !DILocation(line: 350, column: 21, scope: !76)
!79 = !DILocation(line: 351, column: 21, scope: !76)
!80 = !DILocation(line: 352, column: 21, scope: !76)
!81 = !DILocation(line: 353, column: 21, scope: !76)
!82 = !DILocation(line: 354, column: 21, scope: !76)
!83 = !DILocation(line: 355, column: 21, scope: !76)
!84 = !DILocation(line: 356, column: 21, scope: !76)
!85 = !DILocation(line: 357, column: 21, scope: !76)
!86 = !DILocation(line: 358, column: 21, scope: !76)
!87 = !DILocation(line: 359, column: 22, scope: !76)
!88 = !DILocation(line: 360, column: 22, scope: !76)
!89 = !DILocation(line: 361, column: 22, scope: !76)
!90 = !DILocation(line: 362, column: 22, scope: !76)
!91 = !DILocation(line: 363, column: 22, scope: !76)
!92 = !DILocation(line: 364, column: 5, scope: !76)
!93 = distinct !DISubprogram(name: "wasm_default_exports", linkageName: "wasm_default_exports", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 372, column: 5, scope: !93)
!95 = distinct !DISubprogram(name: "wasm_export_name", linkageName: "wasm_export_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 376, column: 21, scope: !95)
!97 = !DILocation(line: 377, column: 21, scope: !95)
!98 = !DILocation(line: 378, column: 21, scope: !95)
!99 = !DILocation(line: 379, column: 21, scope: !95)
!100 = !DILocation(line: 380, column: 21, scope: !95)
!101 = !DILocation(line: 381, column: 5, scope: !95)
