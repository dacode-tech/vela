; ModuleID = 'bootstrap/stage2/src/codegen/target/wasm.vl'
source_filename = "bootstrap/stage2/src/codegen/target/wasm.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasm32-unknown-unknown\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"wasm32-wasi\00" }>
@.vstr.2 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"wasm32-wasip2\00" }>
@.vstr.3 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"wasm32-unknown-emscripten\00" }>
@.vstr.4 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasm32-unknown-unknown\00" }>
@.vstr.5 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasm32-unknown-unknown\00" }>
@.vstr.6 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasm64-unknown-unknown\00" }>
@.vstr.7 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"wasm64-wasi\00" }>
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"wasm64-wasip2\00" }>
@.vstr.9 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"wasm64-unknown-emscripten\00" }>
@.vstr.10 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasm64-unknown-unknown\00" }>
@.vstr.11 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasm64-unknown-unknown\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"browser\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasi\00" }>
@.vstr.14 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"wasi-preview2\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"emscripten\00" }>
@.vstr.16 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"standalone\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.18 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"e-m:e-p:32:32-p10:8:8-p20:8:8-i64:64-n32:64-S128-ni:1:10:20\00" }>
@.vstr.19 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c"e-m:e-p:32:32-p10:8:8-p20:8:8-i64:64-i128:128-n32:64-S128-ni:1:10:20\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.21 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"e-m:e-p:64:64-p10:8:8-p20:8:8-i64:64-n32:64-S128-ni:1:10:20\00" }>
@.vstr.22 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c"e-m:e-p:64:64-p10:8:8-p20:8:8-i64:64-i128:128-n32:64-S128-ni:1:10:20\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.24 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"error: wasm pointer size must be 32 or 64\00" }>
@.vstr.25 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"error: 64-bit pointers require Linear64 memory model\00" }>
@.vstr.26 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"error: atomics require bulk-memory support\00" }>
@.vstr.27 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"error: SIMD128 requires sign-extension support\00" }>
@.vstr.28 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"error: initial memory pages exceeds maximum\00" }>
@.vstr.29 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"error: Linear32 max memory is 65536 pages (4GB)\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"env\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"abort\00" }>
@.vstr.33 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"(func (param i32))\00" }>
@.vstr.34 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasi_snapshot_preview1\00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fd_write\00" }>
@.vstr.36 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"(func (param i32 i32 i32 i32) (result i32))\00" }>
@.vstr.37 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasi_snapshot_preview1\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fd_read\00" }>
@.vstr.39 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"(func (param i32 i32 i32 i32) (result i32))\00" }>
@.vstr.40 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasi_snapshot_preview1\00" }>
@.vstr.41 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"proc_exit\00" }>
@.vstr.42 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"(func (param i32))\00" }>
@.vstr.43 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"wasi_snapshot_preview1\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fd_close\00" }>
@.vstr.45 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"(func (param i32) (result i32))\00" }>
@.vstr.46 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"wasi:io/streams\00" }>
@.vstr.47 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"read\00" }>
@.vstr.48 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"(func (param i32 i32) (result i32))\00" }>
@.vstr.49 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"wasi:io/streams\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.51 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"(func (param i32 i32) (result i32))\00" }>
@.vstr.52 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"wasi:cli/exit\00" }>
@.vstr.53 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"exit\00" }>
@.vstr.54 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"(func (param i32))\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"env\00" }>
@.vstr.56 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"memory\00" }>
@.vstr.57 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"(memory 256)\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"env\00" }>
@.vstr.59 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"emscripten_memcpy_js\00" }>
@.vstr.60 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"(func (param i32 i32 i32))\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"env\00" }>
@.vstr.62 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"__assert_fail\00" }>
@.vstr.63 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"(func (param i32 i32 i32 i32))\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"env\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"abort\00" }>
@.vstr.66 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"(func)\00" }>
@.vstr.67 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--no-entry\00" }>
@.vstr.68 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"--export-dynamic\00" }>
@.vstr.69 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"--allow-undefined\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-z\00" }>
@.vstr.71 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"stack-size=1048576\00" }>
@.vstr.72 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--export=_start\00" }>
@.vstr.73 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-z\00" }>
@.vstr.75 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"stack-size=1048576\00" }>
@.vstr.76 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--export=_start\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-z\00" }>
@.vstr.79 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"stack-size=1048576\00" }>
@.vstr.80 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.81 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-lhtml5\00" }>
@.vstr.82 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-z\00" }>
@.vstr.83 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"stack-size=1048576\00" }>
@.vstr.84 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--no-entry\00" }>
@.vstr.85 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--export-all\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-z\00" }>
@.vstr.87 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"stack-size=1048576\00" }>
@.vstr.88 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"+mutable-globals\00" }>
@.vstr.89 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"+sign-ext\00" }>
@.vstr.90 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"+bulk-memory\00" }>
@.vstr.91 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"+nontrapping-fptoint\00" }>
@.vstr.92 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"+bulk-memory\00" }>
@.vstr.93 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"+nontrapping-fptoint\00" }>
@.vstr.94 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"+bulk-memory\00" }>
@.vstr.95 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"+nontrapping-fptoint\00" }>
@.vstr.96 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"+multivalue\00" }>
@.vstr.97 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"+reference-types\00" }>
@.vstr.98 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"+bulk-memory\00" }>
@.vstr.99 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"+nontrapping-fptoint\00" }>
@.vstr.100 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"throw\00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trap\00" }>
@.vstr.102 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"abort\00" }>
@.vstr.103 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"(memory i64 (shared 256 65536))\00" }>
@.vstr.104 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"(memory i64 256 65536)\00" }>
@.vstr.105 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"(memory (shared 256 65536))\00" }>
@.vstr.106 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"(memory 256 65536)\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

define i64 @WasmPlatform.Browser() {
entry:
  ret i64 0
}

define i64 @WasmPlatform.Wasi() {
entry:
  ret i64 1
}

define i64 @WasmPlatform.WasiPreview2() {
entry:
  ret i64 2
}

define i64 @WasmPlatform.Emscripten() {
entry:
  ret i64 3
}

define i64 @WasmPlatform.Standalone() {
entry:
  ret i64 4
}

define i64 @WasmMemoryModel.Linear32() {
entry:
  ret i64 0
}

define i64 @WasmMemoryModel.Linear64() {
entry:
  ret i64 1
}

define i64 @WasmTargetCaps.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @WasmTargetCaps.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_memory_model(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %memory_model = load i64, ptr %f.ptr, align 8
  ret i64 %memory_model
}

define i64 @WasmTargetCaps.__field_set_memory_model(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_simd128(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_simd128 = load i64, ptr %f.ptr, align 8
  ret i64 %has_simd128
}

define i64 @WasmTargetCaps.__field_set_has_simd128(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_atomics(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_atomics = load i64, ptr %f.ptr, align 8
  ret i64 %has_atomics
}

define i64 @WasmTargetCaps.__field_set_has_atomics(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_bulk_memory(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_bulk_memory = load i64, ptr %f.ptr, align 8
  ret i64 %has_bulk_memory
}

define i64 @WasmTargetCaps.__field_set_has_bulk_memory(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_mutable_globals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %has_mutable_globals = load i64, ptr %f.ptr, align 8
  ret i64 %has_mutable_globals
}

define i64 @WasmTargetCaps.__field_set_has_mutable_globals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_sign_ext(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %has_sign_ext = load i64, ptr %f.ptr, align 8
  ret i64 %has_sign_ext
}

define i64 @WasmTargetCaps.__field_set_has_sign_ext(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_nontrapping_fptoint(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_nontrapping_fptoint = load i64, ptr %f.ptr, align 8
  ret i64 %has_nontrapping_fptoint
}

define i64 @WasmTargetCaps.__field_set_has_nontrapping_fptoint(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_multivalue(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %has_multivalue = load i64, ptr %f.ptr, align 8
  ret i64 %has_multivalue
}

define i64 @WasmTargetCaps.__field_set_has_multivalue(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_reference_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %has_reference_types = load i64, ptr %f.ptr, align 8
  ret i64 %has_reference_types
}

define i64 @WasmTargetCaps.__field_set_has_reference_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_tail_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %has_tail_call = load i64, ptr %f.ptr, align 8
  ret i64 %has_tail_call
}

define i64 @WasmTargetCaps.__field_set_has_tail_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_exception_handling(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %has_exception_handling = load i64, ptr %f.ptr, align 8
  ret i64 %has_exception_handling
}

define i64 @WasmTargetCaps.__field_set_has_exception_handling(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_max_memory_pages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %max_memory_pages = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_pages
}

define i64 @WasmTargetCaps.__field_set_max_memory_pages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_initial_memory_pages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %initial_memory_pages = load i64, ptr %f.ptr, align 8
  ret i64 %initial_memory_pages
}

define i64 @WasmTargetCaps.__field_set_initial_memory_pages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_stack_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @WasmTargetCaps.__field_set_stack_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @WasmAbiInfo.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_stack_alignment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %stack_alignment = load i64, ptr %f.ptr, align 8
  ret i64 %stack_alignment
}

define i64 @WasmAbiInfo.__field_set_stack_alignment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_max_return_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %max_return_values = load i64, ptr %f.ptr, align 8
  ret i64 %max_return_values
}

define i64 @WasmAbiInfo.__field_set_max_return_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_uses_shadow_stack(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %uses_shadow_stack = load i64, ptr %f.ptr, align 8
  ret i64 %uses_shadow_stack
}

define i64 @WasmAbiInfo.__field_set_uses_shadow_stack(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_import_memory(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %import_memory = load i64, ptr %f.ptr, align 8
  ret i64 %import_memory
}

define i64 @WasmAbiInfo.__field_set_import_memory(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_export_table(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %export_table = load i64, ptr %f.ptr, align 8
  ret i64 %export_table
}

define i64 @WasmAbiInfo.__field_set_export_table(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_endianness(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @WasmDataLayout.__field_set_endianness(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_pointer_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @WasmDataLayout.__field_set_pointer_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_i32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @WasmDataLayout.__field_set_i32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_i64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %i64_align = load i64, ptr %f.ptr, align 8
  ret i64 %i64_align
}

define i64 @WasmDataLayout.__field_set_i64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_f32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @WasmDataLayout.__field_set_f32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_f64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %f64_align = load i64, ptr %f.ptr, align 8
  ret i64 %f64_align
}

define i64 @WasmDataLayout.__field_set_f64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_llvm_data_layout(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @WasmDataLayout.__field_set_llvm_data_layout(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_module_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @WasmImportExport.__field_set_module_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_field_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @WasmImportExport.__field_set_field_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_is_import(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_import = load i64, ptr %f.ptr, align 8
  ret i64 %is_import
}

define i64 @WasmImportExport.__field_set_is_import(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_signature(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %signature = load i64, ptr %f.ptr, align 8
  ret i64 %signature
}

define i64 @WasmImportExport.__field_set_signature(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @wasm_platform_id(i64 %0) !dbg !2 {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 8
  %p1 = load i64, ptr %p, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %p1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 99, !dbg !6

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !5
}

define internal i64 @wasm_mem_model_id(i64 %0) !dbg !11 {
entry:
  %m = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %m, align 8, !dbg !6
  %m1 = load i64, ptr %m, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %m1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  ret i64 99, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !14
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12
}

define ptr @wasm_triple(i64 %0) !dbg !15 {
entry:
  %platform = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %platform, align 8, !dbg !13
  %platform1 = load i64, ptr %platform, align 8, !dbg !19
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !19
  %call = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !19
  %pid = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %pid, align 8, !dbg !19
    #dbg_declare(ptr %pid, !17, !DIExpression(), !20)
  %eq = icmp eq i64 %call, 0, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !21
  %eq.i643 = zext i1 %eq2 to i64, !dbg !21
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !21
  br i1 %cond4, label %then5, label %else6, !dbg !21

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !22

else6:                                            ; preds = %merge
  br label %merge7, !dbg !22

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !22
  %eq.i649 = zext i1 %eq8 to i64, !dbg !22
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !22
  br i1 %cond10, label %then11, label %else12, !dbg !22

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !23

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !23

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !23
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !23
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !23
  br i1 %cond16, label %then17, label %else18, !dbg !23

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !24

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !24

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !24
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !24
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !24
  br i1 %cond22, label %then23, label %else24, !dbg !24

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !25

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !25

merge25:                                          ; preds = %else24
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !26
}

define ptr @wasm_triple_with_model(i64 %0, i64 %1) !dbg !27 {
entry:
  %platform = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %platform, align 8, !dbg !26
  %model = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %model, align 8, !dbg !26
  %model1 = load i64, ptr %model, align 8, !dbg !31
  %a.ptr = inttoptr i64 %model1 to ptr, !dbg !31
  %call = call i64 @wasm_mem_model_id(ptr %a.ptr), !dbg !31
  %mid = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %mid, align 8, !dbg !31
    #dbg_declare(ptr %mid, !29, !DIExpression(), !32)
  %eq = icmp eq i64 %call, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %platform2 = load i64, ptr %platform, align 8, !dbg !33
  %a.ptr3 = inttoptr i64 %platform2 to ptr, !dbg !33
  %call4 = call ptr @wasm_triple(ptr %a.ptr3), !dbg !33
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !33
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !33
  ret ptr %ret.ptr, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %platform5 = load i64, ptr %platform, align 8, !dbg !34
  %a.ptr6 = inttoptr i64 %platform5 to ptr, !dbg !34
  %call7 = call i64 @wasm_platform_id(ptr %a.ptr6), !dbg !34
  %pid = alloca i64, align 8, !dbg !34
  store i64 %call7, ptr %pid, align 8, !dbg !34
    #dbg_declare(ptr %pid, !30, !DIExpression(), !35)
  %eq8 = icmp eq i64 %call7, 0, !dbg !34
  %eq.i649 = zext i1 %eq8 to i64, !dbg !34
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !34
  br i1 %cond10, label %then11, label %else12, !dbg !34

then11:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !36

else12:                                           ; preds = %merge
  br label %merge13, !dbg !36

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call7, 1, !dbg !36
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !36
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !36
  br i1 %cond16, label %then17, label %else18, !dbg !36

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !37

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !37

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call7, 2, !dbg !37
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !37
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !37
  br i1 %cond22, label %then23, label %else24, !dbg !37

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !38

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !38

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call7, 3, !dbg !38
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !38
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !38
  br i1 %cond28, label %then29, label %else30, !dbg !38

then29:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !39

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !39

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call7, 4, !dbg !39
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !39
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !39
  br i1 %cond34, label %then35, label %else36, !dbg !39

then35:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !40

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !40

merge37:                                          ; preds = %else36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !41
}

define ptr @wasm_platform_name(i64 %0) !dbg !42 {
entry:
  %platform = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %platform, align 8, !dbg !41
  %platform1 = load i64, ptr %platform, align 8, !dbg !45
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !45
  %call = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !45
  %pid = alloca i64, align 8, !dbg !45
  store i64 %call, ptr %pid, align 8, !dbg !45
    #dbg_declare(ptr %pid, !44, !DIExpression(), !46)
  %eq = icmp eq i64 %call, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !47
  %eq.i643 = zext i1 %eq2 to i64, !dbg !47
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !47
  br i1 %cond4, label %then5, label %else6, !dbg !47

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !48

else6:                                            ; preds = %merge
  br label %merge7, !dbg !48

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !48
  %eq.i649 = zext i1 %eq8 to i64, !dbg !48
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !48
  br i1 %cond10, label %then11, label %else12, !dbg !48

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !49

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !49

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !49
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !49
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !49
  br i1 %cond16, label %then17, label %else18, !dbg !49

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !50

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !50

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !50
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !50
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !50
  br i1 %cond22, label %then23, label %else24, !dbg !50

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !51

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !51

merge25:                                          ; preds = %else24
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !52
}

define ptr @wasm_abi_info(i64 %0) !dbg !53 {
entry:
  %platform = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %platform, align 8, !dbg !52
  %platform1 = load i64, ptr %platform, align 8, !dbg !56
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !56
  %call = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !56
  %pid = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %pid, align 8, !dbg !56
    #dbg_declare(ptr %pid, !55, !DIExpression(), !57)
  %eq = icmp eq i64 %call, 0, !dbg !56
  %eq.i64 = zext i1 %eq to i64, !dbg !56
  %cond = trunc i64 %eq.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 32, ptr %field, align 8, !dbg !58
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 16, ptr %field2, align 8, !dbg !58
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 1, ptr %field3, align 8, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 1, ptr %field4, align 8, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 0, ptr %field5, align 8, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !58
  store i64 1, ptr %field6, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !58
  ret ptr %ret.ptr, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %eq7 = icmp eq i64 %call, 1, !dbg !58
  %eq.i648 = zext i1 %eq7 to i64, !dbg !58
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !58
  br i1 %cond9, label %then10, label %else11, !dbg !58

then10:                                           ; preds = %merge
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !59
  store i64 32, ptr %field14, align 8, !dbg !59
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !59
  store i64 16, ptr %field15, align 8, !dbg !59
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !59
  store i64 1, ptr %field16, align 8, !dbg !59
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 3, !dbg !59
  store i64 1, ptr %field17, align 8, !dbg !59
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 4, !dbg !59
  store i64 0, ptr %field18, align 8, !dbg !59
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 5, !dbg !59
  store i64 0, ptr %field19, align 8, !dbg !59
  %struct.i6420 = ptrtoint ptr %struct13 to i64, !dbg !59
  %ret.ptr21 = inttoptr i64 %struct.i6420 to ptr, !dbg !59
  ret ptr %ret.ptr21, !dbg !59

else11:                                           ; preds = %merge
  br label %merge12, !dbg !59

merge12:                                          ; preds = %else11
  %eq22 = icmp eq i64 %call, 2, !dbg !59
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !59
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !59
  br i1 %cond24, label %then25, label %else26, !dbg !59

then25:                                           ; preds = %merge12
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !60
  store i64 32, ptr %field29, align 8, !dbg !60
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !60
  store i64 16, ptr %field30, align 8, !dbg !60
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !60
  store i64 1, ptr %field31, align 8, !dbg !60
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 3, !dbg !60
  store i64 1, ptr %field32, align 8, !dbg !60
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 4, !dbg !60
  store i64 0, ptr %field33, align 8, !dbg !60
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 5, !dbg !60
  store i64 0, ptr %field34, align 8, !dbg !60
  %struct.i6435 = ptrtoint ptr %struct28 to i64, !dbg !60
  %ret.ptr36 = inttoptr i64 %struct.i6435 to ptr, !dbg !60
  ret ptr %ret.ptr36, !dbg !60

else26:                                           ; preds = %merge12
  br label %merge27, !dbg !60

merge27:                                          ; preds = %else26
  %eq37 = icmp eq i64 %call, 3, !dbg !60
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !60
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !60
  br i1 %cond39, label %then40, label %else41, !dbg !60

then40:                                           ; preds = %merge27
  %struct43 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 0, !dbg !61
  store i64 32, ptr %field44, align 8, !dbg !61
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 1, !dbg !61
  store i64 16, ptr %field45, align 8, !dbg !61
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 2, !dbg !61
  store i64 1, ptr %field46, align 8, !dbg !61
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 3, !dbg !61
  store i64 1, ptr %field47, align 8, !dbg !61
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 4, !dbg !61
  store i64 1, ptr %field48, align 8, !dbg !61
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 5, !dbg !61
  store i64 1, ptr %field49, align 8, !dbg !61
  %struct.i6450 = ptrtoint ptr %struct43 to i64, !dbg !61
  %ret.ptr51 = inttoptr i64 %struct.i6450 to ptr, !dbg !61
  ret ptr %ret.ptr51, !dbg !61

else41:                                           ; preds = %merge27
  br label %merge42, !dbg !61

merge42:                                          ; preds = %else41
  %struct52 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 0, !dbg !62
  store i64 32, ptr %field53, align 8, !dbg !62
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 1, !dbg !62
  store i64 16, ptr %field54, align 8, !dbg !62
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 2, !dbg !62
  store i64 1, ptr %field55, align 8, !dbg !62
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 3, !dbg !62
  store i64 0, ptr %field56, align 8, !dbg !62
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 4, !dbg !62
  store i64 0, ptr %field57, align 8, !dbg !62
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct52, i32 0, i32 5, !dbg !62
  store i64 0, ptr %field58, align 8, !dbg !62
  %struct.i6459 = ptrtoint ptr %struct52 to i64, !dbg !62
  %ret.ptr60 = inttoptr i64 %struct.i6459 to ptr, !dbg !62
  ret ptr %ret.ptr60, !dbg !62
}

declare noalias ptr @malloc(i32)

define ptr @wasm_default_caps() !dbg !63 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 32, ptr %field, align 8, !dbg !64
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 0, ptr %field1, align 8, !dbg !64
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 0, ptr %field2, align 8, !dbg !64
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 0, ptr %field3, align 8, !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !64
  store i64 0, ptr %field4, align 8, !dbg !64
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !64
  store i64 1, ptr %field5, align 8, !dbg !64
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !64
  store i64 1, ptr %field6, align 8, !dbg !64
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !64
  store i64 0, ptr %field7, align 8, !dbg !64
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !64
  store i64 0, ptr %field8, align 8, !dbg !64
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !64
  store i64 0, ptr %field9, align 8, !dbg !64
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !64
  store i64 0, ptr %field10, align 8, !dbg !64
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !64
  store i64 0, ptr %field11, align 8, !dbg !64
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !64
  store i64 65536, ptr %field12, align 8, !dbg !64
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !64
  store i64 256, ptr %field13, align 8, !dbg !64
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !64
  store i64 1048576, ptr %field14, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !64
  ret ptr %ret.ptr, !dbg !64
}

define ptr @wasm_modern_caps() !dbg !65 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 32, ptr %field, align 8, !dbg !66
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 0, ptr %field1, align 8, !dbg !66
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 1, ptr %field2, align 8, !dbg !66
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 1, ptr %field3, align 8, !dbg !66
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !66
  store i64 1, ptr %field4, align 8, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !66
  store i64 1, ptr %field5, align 8, !dbg !66
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !66
  store i64 1, ptr %field6, align 8, !dbg !66
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !66
  store i64 1, ptr %field7, align 8, !dbg !66
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !66
  store i64 1, ptr %field8, align 8, !dbg !66
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !66
  store i64 1, ptr %field9, align 8, !dbg !66
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !66
  store i64 0, ptr %field10, align 8, !dbg !66
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !66
  store i64 0, ptr %field11, align 8, !dbg !66
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !66
  store i64 65536, ptr %field12, align 8, !dbg !66
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !66
  store i64 256, ptr %field13, align 8, !dbg !66
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !66
  store i64 1048576, ptr %field14, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66
}

define ptr @wasm_data_layout(i64 %0) !dbg !67 {
entry:
  %platform = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %platform, align 8, !dbg !66
  %dl = alloca ptr, align 8, !dbg !71
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !71
    #dbg_declare(ptr %dl, !69, !DIExpression(), !72)
  %platform1 = load i64, ptr %platform, align 8, !dbg !73
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !73
  %call = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !73
  %pid = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %pid, align 8, !dbg !73
    #dbg_declare(ptr %pid, !70, !DIExpression(), !74)
  %eq = icmp eq i64 %call, 3, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !75
  br label %merge, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !75
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !76
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !76
  store i64 4, ptr %field2, align 8, !dbg !76
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !76
  store i64 4, ptr %field3, align 8, !dbg !76
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !76
  store i64 8, ptr %field4, align 8, !dbg !76
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !76
  store i64 4, ptr %field5, align 8, !dbg !76
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !76
  store i64 8, ptr %field6, align 8, !dbg !76
  %dl7 = load ptr, ptr %dl, align 8, !dbg !76
  %v.i64 = ptrtoint ptr %dl7 to i64, !dbg !76
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !76
  store i64 %v.i64, ptr %field8, align 8, !dbg !76
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !76
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76
}

define ptr @wasm_data_layout_with_model(i64 %0, i64 %1) !dbg !77 {
entry:
  %platform = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %platform, align 8, !dbg !76
  %model = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %model, align 8, !dbg !76
  %model1 = load i64, ptr %model, align 8, !dbg !82
  %a.ptr = inttoptr i64 %model1 to ptr, !dbg !82
  %call = call i64 @wasm_mem_model_id(ptr %a.ptr), !dbg !82
  %mid = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %mid, align 8, !dbg !82
    #dbg_declare(ptr %mid, !79, !DIExpression(), !83)
  %eq = icmp eq i64 %call, 0, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %cond = trunc i64 %eq.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  %platform2 = load i64, ptr %platform, align 8, !dbg !84
  %a.ptr3 = inttoptr i64 %platform2 to ptr, !dbg !84
  %call4 = call ptr @wasm_data_layout(ptr %a.ptr3), !dbg !84
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !84
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !84
  ret ptr %ret.ptr, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %dl = alloca ptr, align 8, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !85
    #dbg_declare(ptr %dl, !80, !DIExpression(), !86)
  %platform5 = load i64, ptr %platform, align 8, !dbg !87
  %a.ptr6 = inttoptr i64 %platform5 to ptr, !dbg !87
  %call7 = call i64 @wasm_platform_id(ptr %a.ptr6), !dbg !87
  %pid = alloca i64, align 8, !dbg !87
  store i64 %call7, ptr %pid, align 8, !dbg !87
    #dbg_declare(ptr %pid, !81, !DIExpression(), !88)
  %eq8 = icmp eq i64 %call7, 3, !dbg !87
  %eq.i649 = zext i1 %eq8 to i64, !dbg !87
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !87
  br i1 %cond10, label %then11, label %else12, !dbg !87

then11:                                           ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !89
  br label %merge13, !dbg !89

else12:                                           ; preds = %merge
  br label %merge13, !dbg !89

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then11 ], [ 0, %else12 ], !dbg !89
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !90
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !90
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !90
  store i64 8, ptr %field14, align 8, !dbg !90
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !90
  store i64 4, ptr %field15, align 8, !dbg !90
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !90
  store i64 8, ptr %field16, align 8, !dbg !90
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !90
  store i64 4, ptr %field17, align 8, !dbg !90
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !90
  store i64 8, ptr %field18, align 8, !dbg !90
  %dl19 = load ptr, ptr %dl, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %dl19 to i64, !dbg !90
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !90
  store i64 %v.i64, ptr %field20, align 8, !dbg !90
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !90
  %ret.ptr21 = inttoptr i64 %struct.i64 to ptr, !dbg !90
  ret ptr %ret.ptr21, !dbg !90
}

define ptr @wasm_validate_platform(i64 %0, ptr %1) !dbg !91 {
entry:
  %platform = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %platform, align 8, !dbg !90
  %caps = alloca ptr, align 8, !dbg !90
  store ptr %1, ptr %caps, align 8, !dbg !90
  %caps1 = load ptr, ptr %caps, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !90
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %pointer_size = load i64, ptr %field, align 8, !dbg !90
  %ne = icmp ne i64 %pointer_size, 32, !dbg !90
  %ne.i64 = zext i1 %ne to i64, !dbg !90
  %cond = trunc i64 %ne.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  %caps2 = load ptr, ptr %caps, align 8, !dbg !90
  %v.i643 = ptrtoint ptr %caps2 to i64, !dbg !90
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !90
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !90
  %pointer_size6 = load i64, ptr %field5, align 8, !dbg !90
  %ne7 = icmp ne i64 %pointer_size6, 64, !dbg !90
  %ne.i648 = zext i1 %ne7 to i64, !dbg !90
  %cond9 = trunc i64 %ne.i648 to i1, !dbg !90
  br i1 %cond9, label %then10, label %else11, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else, %merge12
  %ifval = phi i64 [ 0, %merge12 ], [ 0, %else ], !dbg !95
  %caps13 = load ptr, ptr %caps, align 8, !dbg !95
  %v.i6414 = ptrtoint ptr %caps13 to i64, !dbg !95
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !95
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !95
  %pointer_size17 = load i64, ptr %field16, align 8, !dbg !95
  %eq = icmp eq i64 %pointer_size17, 64, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond18, label %then19, label %else20, !dbg !95

then10:                                           ; preds = %then
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !95

else11:                                           ; preds = %then
  br label %merge12, !dbg !95

merge12:                                          ; preds = %else11
  br label %merge, !dbg !95

then19:                                           ; preds = %merge
  %caps22 = load ptr, ptr %caps, align 8, !dbg !96
  %v.i6423 = ptrtoint ptr %caps22 to i64, !dbg !96
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !96
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !96
  %memory_model = load i64, ptr %field25, align 8, !dbg !96
  %a.ptr = inttoptr i64 %memory_model to ptr, !dbg !96
  %call = call i64 @wasm_mem_model_id(ptr %a.ptr), !dbg !96
  %mid = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %mid, align 8, !dbg !96
    #dbg_declare(ptr %mid, !93, !DIExpression(), !97)
  %ne26 = icmp ne i64 %call, 1, !dbg !96
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !96
  %cond28 = trunc i64 %ne.i6427 to i1, !dbg !96
  br i1 %cond28, label %then29, label %else30, !dbg !96

else20:                                           ; preds = %merge
  br label %merge21, !dbg !98

merge21:                                          ; preds = %else20, %merge31
  %ifval32 = phi i64 [ 0, %merge31 ], [ 0, %else20 ], !dbg !98
  %caps33 = load ptr, ptr %caps, align 8, !dbg !98
  %v.i6434 = ptrtoint ptr %caps33 to i64, !dbg !98
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !98
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !98
  %has_atomics = load i64, ptr %field36, align 8, !dbg !98
  %eq37 = icmp eq i64 %has_atomics, 1, !dbg !98
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !98
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !98
  br i1 %cond39, label %then40, label %else41, !dbg !98

then29:                                           ; preds = %then19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !98

else30:                                           ; preds = %then19
  br label %merge31, !dbg !98

merge31:                                          ; preds = %else30
  br label %merge21, !dbg !98

then40:                                           ; preds = %merge21
  %caps43 = load ptr, ptr %caps, align 8, !dbg !98
  %v.i6444 = ptrtoint ptr %caps43 to i64, !dbg !98
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !98
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !98
  %has_bulk_memory = load i64, ptr %field46, align 8, !dbg !98
  %not.cmp = icmp eq i64 %has_bulk_memory, 0, !dbg !98
  %not = zext i1 %not.cmp to i64, !dbg !98
  %cond47 = trunc i64 %not to i1, !dbg !98
  br i1 %cond47, label %then48, label %else49, !dbg !98

else41:                                           ; preds = %merge21
  br label %merge42, !dbg !99

merge42:                                          ; preds = %else41, %merge50
  %ifval51 = phi i64 [ 0, %merge50 ], [ 0, %else41 ], !dbg !99
  %caps52 = load ptr, ptr %caps, align 8, !dbg !99
  %v.i6453 = ptrtoint ptr %caps52 to i64, !dbg !99
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !99
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !99
  %has_simd128 = load i64, ptr %field55, align 8, !dbg !99
  %eq56 = icmp eq i64 %has_simd128, 1, !dbg !99
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !99
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !99
  br i1 %cond58, label %then59, label %else60, !dbg !99

then48:                                           ; preds = %then40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !99

else49:                                           ; preds = %then40
  br label %merge50, !dbg !99

merge50:                                          ; preds = %else49
  br label %merge42, !dbg !99

then59:                                           ; preds = %merge42
  %caps62 = load ptr, ptr %caps, align 8, !dbg !99
  %v.i6463 = ptrtoint ptr %caps62 to i64, !dbg !99
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !99
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 6, !dbg !99
  %has_sign_ext = load i64, ptr %field65, align 8, !dbg !99
  %not.cmp66 = icmp eq i64 %has_sign_ext, 0, !dbg !99
  %not67 = zext i1 %not.cmp66 to i64, !dbg !99
  %cond68 = trunc i64 %not67 to i1, !dbg !99
  br i1 %cond68, label %then69, label %else70, !dbg !99

else60:                                           ; preds = %merge42
  br label %merge61, !dbg !100

merge61:                                          ; preds = %else60, %merge71
  %ifval72 = phi i64 [ 0, %merge71 ], [ 0, %else60 ], !dbg !100
  %caps73 = load ptr, ptr %caps, align 8, !dbg !100
  %v.i6474 = ptrtoint ptr %caps73 to i64, !dbg !100
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !100
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 13, !dbg !100
  %initial_memory_pages = load i64, ptr %field76, align 8, !dbg !100
  %caps77 = load ptr, ptr %caps, align 8, !dbg !100
  %v.i6478 = ptrtoint ptr %caps77 to i64, !dbg !100
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !100
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 12, !dbg !100
  %max_memory_pages = load i64, ptr %field80, align 8, !dbg !100
  %gt = icmp sgt i64 %initial_memory_pages, %max_memory_pages, !dbg !100
  %gt.i64 = zext i1 %gt to i64, !dbg !100
  %cond81 = trunc i64 %gt.i64 to i1, !dbg !100
  br i1 %cond81, label %then82, label %else83, !dbg !100

then69:                                           ; preds = %then59
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !100

else70:                                           ; preds = %then59
  br label %merge71, !dbg !100

merge71:                                          ; preds = %else70
  br label %merge61, !dbg !100

then82:                                           ; preds = %merge61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !101

else83:                                           ; preds = %merge61
  br label %merge84, !dbg !101

merge84:                                          ; preds = %else83
  %caps85 = load ptr, ptr %caps, align 8, !dbg !101
  %v.i6486 = ptrtoint ptr %caps85 to i64, !dbg !101
  %s.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !101
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 12, !dbg !101
  %max_memory_pages89 = load i64, ptr %field88, align 8, !dbg !101
  %gt90 = icmp sgt i64 %max_memory_pages89, 65536, !dbg !101
  %gt.i6491 = zext i1 %gt90 to i64, !dbg !101
  %cond92 = trunc i64 %gt.i6491 to i1, !dbg !101
  br i1 %cond92, label %then93, label %else94, !dbg !101

then93:                                           ; preds = %merge84
  %caps96 = load ptr, ptr %caps, align 8, !dbg !102
  %v.i6497 = ptrtoint ptr %caps96 to i64, !dbg !102
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !102
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 1, !dbg !102
  %memory_model100 = load i64, ptr %field99, align 8, !dbg !102
  %a.ptr101 = inttoptr i64 %memory_model100 to ptr, !dbg !102
  %call102 = call i64 @wasm_mem_model_id(ptr %a.ptr101), !dbg !102
  %mid103 = alloca i64, align 8, !dbg !102
  store i64 %call102, ptr %mid103, align 8, !dbg !102
    #dbg_declare(ptr %mid103, !94, !DIExpression(), !103)
  %eq104 = icmp eq i64 %call102, 0, !dbg !102
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !102
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !102
  br i1 %cond106, label %then107, label %else108, !dbg !102

else94:                                           ; preds = %merge84
  br label %merge95, !dbg !104

merge95:                                          ; preds = %else94, %merge109
  %ifval110 = phi i64 [ 0, %merge109 ], [ 0, %else94 ], !dbg !104
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !105

then107:                                          ; preds = %then93
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !104

else108:                                          ; preds = %then93
  br label %merge109, !dbg !104

merge109:                                         ; preds = %else108
  br label %merge95, !dbg !104
}

define internal ptr @make_import(ptr %0, ptr %1, ptr %2) !dbg !106 {
entry:
  %mod_name = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %mod_name, align 8, !dbg !105
  %field = alloca ptr, align 8, !dbg !105
  store ptr %1, ptr %field, align 8, !dbg !105
  %sig = alloca ptr, align 8, !dbg !105
  store ptr %2, ptr %sig, align 8, !dbg !105
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %mod_name1 = load ptr, ptr %mod_name, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %mod_name1 to i64, !dbg !107
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !107
  store i64 %v.i64, ptr %field2, align 8, !dbg !107
  %field3 = load ptr, ptr %field, align 8, !dbg !107
  %v.i644 = ptrtoint ptr %field3 to i64, !dbg !107
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !107
  store i64 %v.i644, ptr %field5, align 8, !dbg !107
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !107
  store i64 1, ptr %field6, align 8, !dbg !107
  %sig7 = load ptr, ptr %sig, align 8, !dbg !107
  %v.i648 = ptrtoint ptr %sig7 to i64, !dbg !107
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !107
  store i64 %v.i648, ptr %field9, align 8, !dbg !107
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !107
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !107
  ret ptr %ret.ptr, !dbg !107
}

define ptr @wasm_default_imports(i64 %0) !dbg !108 {
entry:
  %platform = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %platform, align 8, !dbg !107
  %imports = alloca i64, align 8, !dbg !112
  %call = call i64 @List.new(), !dbg !112
  store i64 %call, ptr %imports, align 8, !dbg !112
    #dbg_declare(ptr %imports, !110, !DIExpression(), !113)
  %platform1 = load i64, ptr %platform, align 8, !dbg !114
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !114
  %call2 = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !114
  %pid = alloca i64, align 8, !dbg !114
  store i64 %call2, ptr %pid, align 8, !dbg !114
    #dbg_declare(ptr %pid, !111, !DIExpression(), !115)
  %eq = icmp eq i64 %call2, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  %imports3 = load i64, ptr %imports, align 8, !dbg !114
  %call4 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !114
  %call5 = call i64 @List.push(i64 %imports3, i64 %r.nat), !dbg !114
  br label %merge, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !114
  %eq6 = icmp eq i64 %call2, 1, !dbg !114
  %eq.i647 = zext i1 %eq6 to i64, !dbg !114
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !114
  br i1 %cond8, label %then9, label %else10, !dbg !114

then9:                                            ; preds = %merge
  %imports12 = load i64, ptr %imports, align 8, !dbg !114
  %call13 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !114
  %call15 = call i64 @List.push(i64 %imports12, i64 %r.nat14), !dbg !114
  %imports16 = load i64, ptr %imports, align 8, !dbg !114
  %call17 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !114
  %call19 = call i64 @List.push(i64 %imports16, i64 %r.nat18), !dbg !114
  %imports20 = load i64, ptr %imports, align 8, !dbg !114
  %call21 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !114
  %call23 = call i64 @List.push(i64 %imports20, i64 %r.nat22), !dbg !114
  %imports24 = load i64, ptr %imports, align 8, !dbg !114
  %call25 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !114
  %call27 = call i64 @List.push(i64 %imports24, i64 %r.nat26), !dbg !114
  br label %merge11, !dbg !114

else10:                                           ; preds = %merge
  br label %merge11, !dbg !114

merge11:                                          ; preds = %else10, %then9
  %ifval28 = phi i64 [ %call27, %then9 ], [ 0, %else10 ], !dbg !114
  %eq29 = icmp eq i64 %call2, 2, !dbg !114
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !114
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !114
  br i1 %cond31, label %then32, label %else33, !dbg !114

then32:                                           ; preds = %merge11
  %imports35 = load i64, ptr %imports, align 8, !dbg !114
  %call36 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !114
  %call38 = call i64 @List.push(i64 %imports35, i64 %r.nat37), !dbg !114
  %imports39 = load i64, ptr %imports, align 8, !dbg !114
  %call40 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !114
  %call42 = call i64 @List.push(i64 %imports39, i64 %r.nat41), !dbg !114
  %imports43 = load i64, ptr %imports, align 8, !dbg !114
  %call44 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !114
  %call46 = call i64 @List.push(i64 %imports43, i64 %r.nat45), !dbg !114
  br label %merge34, !dbg !114

else33:                                           ; preds = %merge11
  br label %merge34, !dbg !114

merge34:                                          ; preds = %else33, %then32
  %ifval47 = phi i64 [ %call46, %then32 ], [ 0, %else33 ], !dbg !114
  %eq48 = icmp eq i64 %call2, 3, !dbg !114
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !114
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !114
  br i1 %cond50, label %then51, label %else52, !dbg !114

then51:                                           ; preds = %merge34
  %imports54 = load i64, ptr %imports, align 8, !dbg !114
  %call55 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat56 = ptrtoint ptr %call55 to i64, !dbg !114
  %call57 = call i64 @List.push(i64 %imports54, i64 %r.nat56), !dbg !114
  %imports58 = load i64, ptr %imports, align 8, !dbg !114
  %call59 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !114
  %call61 = call i64 @List.push(i64 %imports58, i64 %r.nat60), !dbg !114
  %imports62 = load i64, ptr %imports, align 8, !dbg !114
  %call63 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !114
  %call65 = call i64 @List.push(i64 %imports62, i64 %r.nat64), !dbg !114
  %imports66 = load i64, ptr %imports, align 8, !dbg !114
  %call67 = call ptr @make_import(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !114
  %call69 = call i64 @List.push(i64 %imports66, i64 %r.nat68), !dbg !114
  br label %merge53, !dbg !114

else52:                                           ; preds = %merge34
  br label %merge53, !dbg !114

merge53:                                          ; preds = %else52, %then51
  %ifval70 = phi i64 [ %call69, %then51 ], [ 0, %else52 ], !dbg !114
  %imports71 = load i64, ptr %imports, align 8, !dbg !116
  %ret.ptr = inttoptr i64 %imports71 to ptr, !dbg !116
  ret ptr %ret.ptr, !dbg !116
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define ptr @wasm_linker_flags(i64 %0) !dbg !117 {
entry:
  %platform = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %platform, align 8, !dbg !116
  %flags = alloca i64, align 8, !dbg !121
  %call = call i64 @List.new(), !dbg !121
  store i64 %call, ptr %flags, align 8, !dbg !121
    #dbg_declare(ptr %flags, !119, !DIExpression(), !122)
  %platform1 = load i64, ptr %platform, align 8, !dbg !123
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !123
  %call2 = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !123
  %pid = alloca i64, align 8, !dbg !123
  store i64 %call2, ptr %pid, align 8, !dbg !123
    #dbg_declare(ptr %pid, !120, !DIExpression(), !124)
  %eq = icmp eq i64 %call2, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  %flags3 = load i64, ptr %flags, align 8, !dbg !123
  %call4 = call i64 @List.push(i64 %flags3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !123
  %flags5 = load i64, ptr %flags, align 8, !dbg !123
  %call6 = call i64 @List.push(i64 %flags5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !123
  %flags7 = load i64, ptr %flags, align 8, !dbg !123
  %call8 = call i64 @List.push(i64 %flags7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !123
  %flags9 = load i64, ptr %flags, align 8, !dbg !123
  %call10 = call i64 @List.push(i64 %flags9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !123
  %flags11 = load i64, ptr %flags, align 8, !dbg !123
  %call12 = call i64 @List.push(i64 %flags11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !123
  br label %merge, !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !123
  %eq13 = icmp eq i64 %call2, 1, !dbg !123
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !123
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !123
  br i1 %cond15, label %then16, label %else17, !dbg !123

then16:                                           ; preds = %merge
  %flags19 = load i64, ptr %flags, align 8, !dbg !123
  %call20 = call i64 @List.push(i64 %flags19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !123
  %flags21 = load i64, ptr %flags, align 8, !dbg !123
  %call22 = call i64 @List.push(i64 %flags21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !123
  %flags23 = load i64, ptr %flags, align 8, !dbg !123
  %call24 = call i64 @List.push(i64 %flags23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !123
  %flags25 = load i64, ptr %flags, align 8, !dbg !123
  %call26 = call i64 @List.push(i64 %flags25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !123
  br label %merge18, !dbg !123

else17:                                           ; preds = %merge
  br label %merge18, !dbg !123

merge18:                                          ; preds = %else17, %then16
  %ifval27 = phi i64 [ %call26, %then16 ], [ 0, %else17 ], !dbg !123
  %eq28 = icmp eq i64 %call2, 2, !dbg !123
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !123
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !123
  br i1 %cond30, label %then31, label %else32, !dbg !123

then31:                                           ; preds = %merge18
  %flags34 = load i64, ptr %flags, align 8, !dbg !123
  %call35 = call i64 @List.push(i64 %flags34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !123
  %flags36 = load i64, ptr %flags, align 8, !dbg !123
  %call37 = call i64 @List.push(i64 %flags36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !123
  %flags38 = load i64, ptr %flags, align 8, !dbg !123
  %call39 = call i64 @List.push(i64 %flags38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !123
  %flags40 = load i64, ptr %flags, align 8, !dbg !123
  %call41 = call i64 @List.push(i64 %flags40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !123
  br label %merge33, !dbg !123

else32:                                           ; preds = %merge18
  br label %merge33, !dbg !123

merge33:                                          ; preds = %else32, %then31
  %ifval42 = phi i64 [ %call41, %then31 ], [ 0, %else32 ], !dbg !123
  %eq43 = icmp eq i64 %call2, 3, !dbg !123
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !123
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !123
  br i1 %cond45, label %then46, label %else47, !dbg !123

then46:                                           ; preds = %merge33
  %flags49 = load i64, ptr %flags, align 8, !dbg !123
  %call50 = call i64 @List.push(i64 %flags49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !123
  %flags51 = load i64, ptr %flags, align 8, !dbg !123
  %call52 = call i64 @List.push(i64 %flags51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !123
  %flags53 = load i64, ptr %flags, align 8, !dbg !123
  %call54 = call i64 @List.push(i64 %flags53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !123
  %flags55 = load i64, ptr %flags, align 8, !dbg !123
  %call56 = call i64 @List.push(i64 %flags55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !123
  br label %merge48, !dbg !123

else47:                                           ; preds = %merge33
  br label %merge48, !dbg !123

merge48:                                          ; preds = %else47, %then46
  %ifval57 = phi i64 [ %call56, %then46 ], [ 0, %else47 ], !dbg !123
  %eq58 = icmp eq i64 %call2, 4, !dbg !123
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !123
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !123
  br i1 %cond60, label %then61, label %else62, !dbg !123

then61:                                           ; preds = %merge48
  %flags64 = load i64, ptr %flags, align 8, !dbg !123
  %call65 = call i64 @List.push(i64 %flags64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !123
  %flags66 = load i64, ptr %flags, align 8, !dbg !123
  %call67 = call i64 @List.push(i64 %flags66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !123
  %flags68 = load i64, ptr %flags, align 8, !dbg !123
  %call69 = call i64 @List.push(i64 %flags68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !123
  %flags70 = load i64, ptr %flags, align 8, !dbg !123
  %call71 = call i64 @List.push(i64 %flags70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !123
  br label %merge63, !dbg !123

else62:                                           ; preds = %merge48
  br label %merge63, !dbg !123

merge63:                                          ; preds = %else62, %then61
  %ifval72 = phi i64 [ %call71, %then61 ], [ 0, %else62 ], !dbg !123
  %flags73 = load i64, ptr %flags, align 8, !dbg !125
  %ret.ptr = inttoptr i64 %flags73 to ptr, !dbg !125
  ret ptr %ret.ptr, !dbg !125
}

define ptr @wasm_default_features(i64 %0) !dbg !126 {
entry:
  %platform = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %platform, align 8, !dbg !125
  %feats = alloca i64, align 8, !dbg !130
  %call = call i64 @List.new(), !dbg !130
  store i64 %call, ptr %feats, align 8, !dbg !130
    #dbg_declare(ptr %feats, !128, !DIExpression(), !131)
  %feats1 = load i64, ptr %feats, align 8, !dbg !130
  %call2 = call i64 @List.push(i64 %feats1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !130
  %feats3 = load i64, ptr %feats, align 8, !dbg !130
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !130
  %platform5 = load i64, ptr %platform, align 8, !dbg !132
  %a.ptr = inttoptr i64 %platform5 to ptr, !dbg !132
  %call6 = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !132
  %pid = alloca i64, align 8, !dbg !132
  store i64 %call6, ptr %pid, align 8, !dbg !132
    #dbg_declare(ptr %pid, !129, !DIExpression(), !133)
  %eq = icmp eq i64 %call6, 0, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  %cond = trunc i64 %eq.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  %feats7 = load i64, ptr %feats, align 8, !dbg !132
  %call8 = call i64 @List.push(i64 %feats7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !132
  %feats9 = load i64, ptr %feats, align 8, !dbg !132
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !132
  br label %merge, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !132
  %eq11 = icmp eq i64 %call6, 1, !dbg !132
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !132
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !132
  br i1 %cond13, label %then14, label %else15, !dbg !132

then14:                                           ; preds = %merge
  %feats17 = load i64, ptr %feats, align 8, !dbg !132
  %call18 = call i64 @List.push(i64 %feats17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !132
  %feats19 = load i64, ptr %feats, align 8, !dbg !132
  %call20 = call i64 @List.push(i64 %feats19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !132
  br label %merge16, !dbg !132

else15:                                           ; preds = %merge
  br label %merge16, !dbg !132

merge16:                                          ; preds = %else15, %then14
  %ifval21 = phi i64 [ %call20, %then14 ], [ 0, %else15 ], !dbg !132
  %eq22 = icmp eq i64 %call6, 2, !dbg !132
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !132
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !132
  br i1 %cond24, label %then25, label %else26, !dbg !132

then25:                                           ; preds = %merge16
  %feats28 = load i64, ptr %feats, align 8, !dbg !132
  %call29 = call i64 @List.push(i64 %feats28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !132
  %feats30 = load i64, ptr %feats, align 8, !dbg !132
  %call31 = call i64 @List.push(i64 %feats30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !132
  %feats32 = load i64, ptr %feats, align 8, !dbg !132
  %call33 = call i64 @List.push(i64 %feats32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !132
  %feats34 = load i64, ptr %feats, align 8, !dbg !132
  %call35 = call i64 @List.push(i64 %feats34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !132
  br label %merge27, !dbg !132

else26:                                           ; preds = %merge16
  br label %merge27, !dbg !132

merge27:                                          ; preds = %else26, %then25
  %ifval36 = phi i64 [ %call35, %then25 ], [ 0, %else26 ], !dbg !132
  %eq37 = icmp eq i64 %call6, 3, !dbg !132
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !132
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !132
  br i1 %cond39, label %then40, label %else41, !dbg !132

then40:                                           ; preds = %merge27
  %feats43 = load i64, ptr %feats, align 8, !dbg !132
  %call44 = call i64 @List.push(i64 %feats43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !132
  %feats45 = load i64, ptr %feats, align 8, !dbg !132
  %call46 = call i64 @List.push(i64 %feats45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !132
  br label %merge42, !dbg !132

else41:                                           ; preds = %merge27
  br label %merge42, !dbg !132

merge42:                                          ; preds = %else41, %then40
  %ifval47 = phi i64 [ %call46, %then40 ], [ 0, %else41 ], !dbg !132
  %feats48 = load i64, ptr %feats, align 8, !dbg !134
  %ret.ptr = inttoptr i64 %feats48 to ptr, !dbg !134
  ret ptr %ret.ptr, !dbg !134
}

define ptr @wasm_panic_strategy(i64 %0) !dbg !135 {
entry:
  %platform = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %platform, align 8, !dbg !134
  %platform1 = load i64, ptr %platform, align 8, !dbg !138
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !138
  %call = call i64 @wasm_platform_id(ptr %a.ptr), !dbg !138
  %pid = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %pid, align 8, !dbg !138
    #dbg_declare(ptr %pid, !137, !DIExpression(), !139)
  %eq = icmp eq i64 %call, 0, !dbg !138
  %eq.i64 = zext i1 %eq to i64, !dbg !138
  %cond = trunc i64 %eq.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 4, !dbg !140
  %eq.i643 = zext i1 %eq2 to i64, !dbg !140
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !140
  br i1 %cond4, label %then5, label %else6, !dbg !140

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), !dbg !141

else6:                                            ; preds = %merge
  br label %merge7, !dbg !141

merge7:                                           ; preds = %else6
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), !dbg !142
}

define ptr @wasm_memory_config(ptr %0) !dbg !143 {
entry:
  %caps = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %caps, align 8, !dbg !142
  %caps1 = load ptr, ptr %caps, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !146
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !146
  %memory_model = load i64, ptr %field, align 8, !dbg !146
  %a.ptr = inttoptr i64 %memory_model to ptr, !dbg !146
  %call = call i64 @wasm_mem_model_id(ptr %a.ptr), !dbg !146
  %mid = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %mid, align 8, !dbg !146
    #dbg_declare(ptr %mid, !145, !DIExpression(), !147)
  %eq = icmp eq i64 %call, 1, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %cond = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %caps2 = load ptr, ptr %caps, align 8, !dbg !146
  %v.i643 = ptrtoint ptr %caps2 to i64, !dbg !146
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !146
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !146
  %has_atomics = load i64, ptr %field5, align 8, !dbg !146
  %cond6 = trunc i64 %has_atomics to i1, !dbg !146
  br i1 %cond6, label %then7, label %else8, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %caps10 = load ptr, ptr %caps, align 8, !dbg !148
  %v.i6411 = ptrtoint ptr %caps10 to i64, !dbg !148
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !148
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !148
  %has_atomics14 = load i64, ptr %field13, align 8, !dbg !148
  %cond15 = trunc i64 %has_atomics14 to i1, !dbg !148
  br i1 %cond15, label %then16, label %else17, !dbg !148

then7:                                            ; preds = %then
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), !dbg !149

else8:                                            ; preds = %then
  br label %merge9, !dbg !149

merge9:                                           ; preds = %else8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr), !dbg !148

then16:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), !dbg !150

else17:                                           ; preds = %merge
  br label %merge18, !dbg !150

merge18:                                          ; preds = %else17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), !dbg !151
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/wasm.vl", directory: ".")
!2 = distinct !DISubprogram(name: "wasm_platform_id", linkageName: "wasm_platform_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 74, column: 40, scope: !2)
!6 = !DILocation(line: 76, column: 5, scope: !2)
!7 = !DILocation(line: 70, column: 40, scope: !2)
!8 = !DILocation(line: 71, column: 40, scope: !2)
!9 = !DILocation(line: 72, column: 40, scope: !2)
!10 = !DILocation(line: 73, column: 40, scope: !2)
!11 = distinct !DISubprogram(name: "wasm_mem_model_id", linkageName: "wasm_mem_model_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 81, column: 39, scope: !11)
!13 = !DILocation(line: 83, column: 5, scope: !11)
!14 = !DILocation(line: 80, column: 39, scope: !11)
!15 = distinct !DISubprogram(name: "wasm_triple", linkageName: "wasm_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "pid", scope: !15, file: !1, line: 88, type: !18)
!18 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!19 = !DILocation(line: 88, column: 5, scope: !15)
!20 = !DILocation(line: 88, scope: !15)
!21 = !DILocation(line: 89, column: 19, scope: !15)
!22 = !DILocation(line: 90, column: 19, scope: !15)
!23 = !DILocation(line: 91, column: 19, scope: !15)
!24 = !DILocation(line: 92, column: 19, scope: !15)
!25 = !DILocation(line: 93, column: 19, scope: !15)
!26 = !DILocation(line: 94, column: 5, scope: !15)
!27 = distinct !DISubprogram(name: "wasm_triple_with_model", linkageName: "wasm_triple_with_model", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30}
!29 = !DILocalVariable(name: "mid", scope: !27, file: !1, line: 98, type: !18)
!30 = !DILocalVariable(name: "pid", scope: !27, file: !1, line: 100, type: !18)
!31 = !DILocation(line: 98, column: 5, scope: !27)
!32 = !DILocation(line: 98, scope: !27)
!33 = !DILocation(line: 99, column: 19, scope: !27)
!34 = !DILocation(line: 100, column: 5, scope: !27)
!35 = !DILocation(line: 100, scope: !27)
!36 = !DILocation(line: 101, column: 19, scope: !27)
!37 = !DILocation(line: 102, column: 19, scope: !27)
!38 = !DILocation(line: 103, column: 19, scope: !27)
!39 = !DILocation(line: 104, column: 19, scope: !27)
!40 = !DILocation(line: 105, column: 19, scope: !27)
!41 = !DILocation(line: 106, column: 5, scope: !27)
!42 = distinct !DISubprogram(name: "wasm_platform_name", linkageName: "wasm_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "pid", scope: !42, file: !1, line: 110, type: !18)
!45 = !DILocation(line: 110, column: 5, scope: !42)
!46 = !DILocation(line: 110, scope: !42)
!47 = !DILocation(line: 111, column: 19, scope: !42)
!48 = !DILocation(line: 112, column: 19, scope: !42)
!49 = !DILocation(line: 113, column: 19, scope: !42)
!50 = !DILocation(line: 114, column: 19, scope: !42)
!51 = !DILocation(line: 115, column: 19, scope: !42)
!52 = !DILocation(line: 116, column: 5, scope: !42)
!53 = distinct !DISubprogram(name: "wasm_abi_info", linkageName: "wasm_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "pid", scope: !53, file: !1, line: 121, type: !18)
!56 = !DILocation(line: 121, column: 5, scope: !53)
!57 = !DILocation(line: 121, scope: !53)
!58 = !DILocation(line: 123, column: 9, scope: !53)
!59 = !DILocation(line: 130, column: 9, scope: !53)
!60 = !DILocation(line: 137, column: 9, scope: !53)
!61 = !DILocation(line: 144, column: 9, scope: !53)
!62 = !DILocation(line: 151, column: 5, scope: !53)
!63 = distinct !DISubprogram(name: "wasm_default_caps", linkageName: "wasm_default_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 161, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "wasm_modern_caps", linkageName: "wasm_modern_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 181, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "wasm_data_layout", linkageName: "wasm_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70}
!69 = !DILocalVariable(name: "dl", scope: !67, file: !1, line: 203, type: !18)
!70 = !DILocalVariable(name: "pid", scope: !67, file: !1, line: 204, type: !18)
!71 = !DILocation(line: 203, column: 5, scope: !67)
!72 = !DILocation(line: 203, scope: !67)
!73 = !DILocation(line: 204, column: 5, scope: !67)
!74 = !DILocation(line: 204, scope: !67)
!75 = !DILocation(line: 206, column: 12, scope: !67)
!76 = !DILocation(line: 208, column: 5, scope: !67)
!77 = distinct !DISubprogram(name: "wasm_data_layout_with_model", linkageName: "wasm_data_layout_with_model", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81}
!79 = !DILocalVariable(name: "mid", scope: !77, file: !1, line: 220, type: !18)
!80 = !DILocalVariable(name: "dl", scope: !77, file: !1, line: 222, type: !18)
!81 = !DILocalVariable(name: "pid", scope: !77, file: !1, line: 223, type: !18)
!82 = !DILocation(line: 220, column: 5, scope: !77)
!83 = !DILocation(line: 220, scope: !77)
!84 = !DILocation(line: 221, column: 19, scope: !77)
!85 = !DILocation(line: 222, column: 5, scope: !77)
!86 = !DILocation(line: 222, scope: !77)
!87 = !DILocation(line: 223, column: 5, scope: !77)
!88 = !DILocation(line: 223, scope: !77)
!89 = !DILocation(line: 225, column: 12, scope: !77)
!90 = !DILocation(line: 227, column: 5, scope: !77)
!91 = distinct !DISubprogram(name: "wasm_validate_platform", linkageName: "wasm_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "mid", scope: !91, file: !1, line: 248, type: !18)
!94 = !DILocalVariable(name: "mid", scope: !91, file: !1, line: 267, type: !18)
!95 = !DILocation(line: 244, column: 13, scope: !91)
!96 = !DILocation(line: 248, column: 9, scope: !91)
!97 = !DILocation(line: 248, scope: !91)
!98 = !DILocation(line: 250, column: 13, scope: !91)
!99 = !DILocation(line: 255, column: 13, scope: !91)
!100 = !DILocation(line: 260, column: 13, scope: !91)
!101 = !DILocation(line: 264, column: 9, scope: !91)
!102 = !DILocation(line: 267, column: 9, scope: !91)
!103 = !DILocation(line: 267, scope: !91)
!104 = !DILocation(line: 269, column: 13, scope: !91)
!105 = !DILocation(line: 272, column: 5, scope: !91)
!106 = distinct !DISubprogram(name: "make_import", linkageName: "make_import", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 279, column: 5, scope: !106)
!108 = distinct !DISubprogram(name: "wasm_default_imports", linkageName: "wasm_default_imports", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111}
!110 = !DILocalVariable(name: "imports", scope: !108, file: !1, line: 286, type: !18)
!111 = !DILocalVariable(name: "pid", scope: !108, file: !1, line: 287, type: !18)
!112 = !DILocation(line: 286, column: 5, scope: !108)
!113 = !DILocation(line: 286, scope: !108)
!114 = !DILocation(line: 287, column: 5, scope: !108)
!115 = !DILocation(line: 287, scope: !108)
!116 = !DILocation(line: 317, column: 5, scope: !108)
!117 = distinct !DISubprogram(name: "wasm_linker_flags", linkageName: "wasm_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120}
!119 = !DILocalVariable(name: "flags", scope: !117, file: !1, line: 323, type: !18)
!120 = !DILocalVariable(name: "pid", scope: !117, file: !1, line: 324, type: !18)
!121 = !DILocation(line: 323, column: 5, scope: !117)
!122 = !DILocation(line: 323, scope: !117)
!123 = !DILocation(line: 324, column: 5, scope: !117)
!124 = !DILocation(line: 324, scope: !117)
!125 = !DILocation(line: 356, column: 5, scope: !117)
!126 = distinct !DISubprogram(name: "wasm_default_features", linkageName: "wasm_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129}
!128 = !DILocalVariable(name: "feats", scope: !126, file: !1, line: 362, type: !18)
!129 = !DILocalVariable(name: "pid", scope: !126, file: !1, line: 365, type: !18)
!130 = !DILocation(line: 362, column: 5, scope: !126)
!131 = !DILocation(line: 362, scope: !126)
!132 = !DILocation(line: 365, column: 5, scope: !126)
!133 = !DILocation(line: 365, scope: !126)
!134 = !DILocation(line: 384, column: 5, scope: !126)
!135 = distinct !DISubprogram(name: "wasm_panic_strategy", linkageName: "wasm_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137}
!137 = !DILocalVariable(name: "pid", scope: !135, file: !1, line: 390, type: !18)
!138 = !DILocation(line: 390, column: 5, scope: !135)
!139 = !DILocation(line: 390, scope: !135)
!140 = !DILocation(line: 391, column: 19, scope: !135)
!141 = !DILocation(line: 392, column: 19, scope: !135)
!142 = !DILocation(line: 393, column: 5, scope: !135)
!143 = distinct !DISubprogram(name: "wasm_memory_config", linkageName: "wasm_memory_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "mid", scope: !143, file: !1, line: 399, type: !18)
!146 = !DILocation(line: 399, column: 5, scope: !143)
!147 = !DILocation(line: 399, scope: !143)
!148 = !DILocation(line: 404, column: 9, scope: !143)
!149 = !DILocation(line: 402, column: 13, scope: !143)
!150 = !DILocation(line: 407, column: 9, scope: !143)
!151 = !DILocation(line: 409, column: 5, scope: !143)
