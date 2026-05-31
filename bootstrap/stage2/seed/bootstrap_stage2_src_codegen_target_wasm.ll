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

declare i64 @println(i64)

declare i64 @eprintln(i64)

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

define i64 @WasmTargetCaps.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @WasmTargetCaps.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_memory_model(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %memory_model = load i64, ptr %f.ptr, align 8
  ret i64 %memory_model
}

define i64 @WasmTargetCaps.__field_set_memory_model(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_simd128(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_simd128 = load i64, ptr %f.ptr, align 8
  ret i64 %has_simd128
}

define i64 @WasmTargetCaps.__field_set_has_simd128(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_atomics(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_atomics = load i64, ptr %f.ptr, align 8
  ret i64 %has_atomics
}

define i64 @WasmTargetCaps.__field_set_has_atomics(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_bulk_memory(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_bulk_memory = load i64, ptr %f.ptr, align 8
  ret i64 %has_bulk_memory
}

define i64 @WasmTargetCaps.__field_set_has_bulk_memory(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_mutable_globals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %has_mutable_globals = load i64, ptr %f.ptr, align 8
  ret i64 %has_mutable_globals
}

define i64 @WasmTargetCaps.__field_set_has_mutable_globals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_sign_ext(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %has_sign_ext = load i64, ptr %f.ptr, align 8
  ret i64 %has_sign_ext
}

define i64 @WasmTargetCaps.__field_set_has_sign_ext(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_nontrapping_fptoint(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %has_nontrapping_fptoint = load i64, ptr %f.ptr, align 8
  ret i64 %has_nontrapping_fptoint
}

define i64 @WasmTargetCaps.__field_set_has_nontrapping_fptoint(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_multivalue(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %has_multivalue = load i64, ptr %f.ptr, align 8
  ret i64 %has_multivalue
}

define i64 @WasmTargetCaps.__field_set_has_multivalue(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_reference_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %has_reference_types = load i64, ptr %f.ptr, align 8
  ret i64 %has_reference_types
}

define i64 @WasmTargetCaps.__field_set_has_reference_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_tail_call(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %has_tail_call = load i64, ptr %f.ptr, align 8
  ret i64 %has_tail_call
}

define i64 @WasmTargetCaps.__field_set_has_tail_call(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_has_exception_handling(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %has_exception_handling = load i64, ptr %f.ptr, align 8
  ret i64 %has_exception_handling
}

define i64 @WasmTargetCaps.__field_set_has_exception_handling(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_max_memory_pages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %max_memory_pages = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_pages
}

define i64 @WasmTargetCaps.__field_set_max_memory_pages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_initial_memory_pages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %initial_memory_pages = load i64, ptr %f.ptr, align 8
  ret i64 %initial_memory_pages
}

define i64 @WasmTargetCaps.__field_set_initial_memory_pages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmTargetCaps.__field_get_stack_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @WasmTargetCaps.__field_set_stack_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @WasmAbiInfo.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_stack_alignment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %stack_alignment = load i64, ptr %f.ptr, align 8
  ret i64 %stack_alignment
}

define i64 @WasmAbiInfo.__field_set_stack_alignment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_max_return_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %max_return_values = load i64, ptr %f.ptr, align 8
  ret i64 %max_return_values
}

define i64 @WasmAbiInfo.__field_set_max_return_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_uses_shadow_stack(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %uses_shadow_stack = load i64, ptr %f.ptr, align 8
  ret i64 %uses_shadow_stack
}

define i64 @WasmAbiInfo.__field_set_uses_shadow_stack(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_import_memory(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %import_memory = load i64, ptr %f.ptr, align 8
  ret i64 %import_memory
}

define i64 @WasmAbiInfo.__field_set_import_memory(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmAbiInfo.__field_get_export_table(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %export_table = load i64, ptr %f.ptr, align 8
  ret i64 %export_table
}

define i64 @WasmAbiInfo.__field_set_export_table(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_endianness(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @WasmDataLayout.__field_set_endianness(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_pointer_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @WasmDataLayout.__field_set_pointer_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_i32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @WasmDataLayout.__field_set_i32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_i64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %i64_align = load i64, ptr %f.ptr, align 8
  ret i64 %i64_align
}

define i64 @WasmDataLayout.__field_set_i64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_f32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @WasmDataLayout.__field_set_f32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_f64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %f64_align = load i64, ptr %f.ptr, align 8
  ret i64 %f64_align
}

define i64 @WasmDataLayout.__field_set_f64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmDataLayout.__field_get_llvm_data_layout(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @WasmDataLayout.__field_set_llvm_data_layout(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_module_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @WasmImportExport.__field_set_module_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_field_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @WasmImportExport.__field_set_field_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_is_import(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_import = load i64, ptr %f.ptr, align 8
  ret i64 %is_import
}

define i64 @WasmImportExport.__field_set_is_import(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WasmImportExport.__field_get_signature(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %signature = load i64, ptr %f.ptr, align 8
  ret i64 %signature
}

define i64 @WasmImportExport.__field_set_signature(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @wasm_platform_id(i64 %0) !dbg !2 {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 8
  %p1 = load i64, ptr %p, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %p1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 99, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !9
}

define internal i64 @wasm_mem_model_id(i64 %0) !dbg !15 {
entry:
  %m = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %m, align 8, !dbg !10
  %m1 = load i64, ptr %m, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %m1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  ret i64 99, !dbg !17

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !16
}

define i64 @wasm_triple(i64 %0) !dbg !19 {
entry:
  %platform = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %platform, align 8, !dbg !17
  %platform1 = load i64, ptr %platform, align 8, !dbg !23, !tbaa !5
  %call = call i64 @wasm_platform_id(i64 %platform1), !dbg !23
  %pid = alloca i64, align 8, !dbg !23
  store i64 %call, ptr %pid, align 8, !dbg !23
    #dbg_declare(ptr %pid, !21, !DIExpression(), !24)
  %eq = icmp eq i64 %call, 0, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %cond = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !25
  %eq.i643 = zext i1 %eq2 to i64, !dbg !25
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !25
  br i1 %cond4, label %then5, label %else6, !dbg !25

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !26

else6:                                            ; preds = %merge
  br label %merge7, !dbg !26

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !26
  %eq.i649 = zext i1 %eq8 to i64, !dbg !26
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !26
  br i1 %cond10, label %then11, label %else12, !dbg !26

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !27

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !27

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !27
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !27
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !27
  br i1 %cond16, label %then17, label %else18, !dbg !27

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !28

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !28

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !28
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !28
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !28
  br i1 %cond22, label %then23, label %else24, !dbg !28

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !29

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !29

merge25:                                          ; preds = %else24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !30
}

define i64 @wasm_triple_with_model(i64 %0, i64 %1) !dbg !31 {
entry:
  %platform = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %platform, align 8, !dbg !30
  %model = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %model, align 8, !dbg !30
  %model1 = load i64, ptr %model, align 8, !dbg !35, !tbaa !5
  %call = call i64 @wasm_mem_model_id(i64 %model1), !dbg !35
  %mid = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %mid, align 8, !dbg !35
    #dbg_declare(ptr %mid, !33, !DIExpression(), !36)
  %eq = icmp eq i64 %call, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %platform2 = load i64, ptr %platform, align 8, !dbg !37, !tbaa !5
  %call3 = call i64 @wasm_triple(i64 %platform2), !dbg !37
  ret i64 %call3, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %platform4 = load i64, ptr %platform, align 8, !dbg !38, !tbaa !5
  %call5 = call i64 @wasm_platform_id(i64 %platform4), !dbg !38
  %pid = alloca i64, align 8, !dbg !38
  store i64 %call5, ptr %pid, align 8, !dbg !38
    #dbg_declare(ptr %pid, !34, !DIExpression(), !39)
  %eq6 = icmp eq i64 %call5, 0, !dbg !38
  %eq.i647 = zext i1 %eq6 to i64, !dbg !38
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !38
  br i1 %cond8, label %then9, label %else10, !dbg !38

then9:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !40

else10:                                           ; preds = %merge
  br label %merge11, !dbg !40

merge11:                                          ; preds = %else10
  %eq12 = icmp eq i64 %call5, 1, !dbg !40
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !40
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !40
  br i1 %cond14, label %then15, label %else16, !dbg !40

then15:                                           ; preds = %merge11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !41

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !41

merge17:                                          ; preds = %else16
  %eq18 = icmp eq i64 %call5, 2, !dbg !41
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !41
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !41
  br i1 %cond20, label %then21, label %else22, !dbg !41

then21:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !42

else22:                                           ; preds = %merge17
  br label %merge23, !dbg !42

merge23:                                          ; preds = %else22
  %eq24 = icmp eq i64 %call5, 3, !dbg !42
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !42
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !42
  br i1 %cond26, label %then27, label %else28, !dbg !42

then27:                                           ; preds = %merge23
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !43

else28:                                           ; preds = %merge23
  br label %merge29, !dbg !43

merge29:                                          ; preds = %else28
  %eq30 = icmp eq i64 %call5, 4, !dbg !43
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !43
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !43
  br i1 %cond32, label %then33, label %else34, !dbg !43

then33:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !44

else34:                                           ; preds = %merge29
  br label %merge35, !dbg !44

merge35:                                          ; preds = %else34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !45
}

define i64 @wasm_platform_name(i64 %0) !dbg !46 {
entry:
  %platform = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %platform, align 8, !dbg !45
  %platform1 = load i64, ptr %platform, align 8, !dbg !49, !tbaa !5
  %call = call i64 @wasm_platform_id(i64 %platform1), !dbg !49
  %pid = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %pid, align 8, !dbg !49
    #dbg_declare(ptr %pid, !48, !DIExpression(), !50)
  %eq = icmp eq i64 %call, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !51
  %eq.i643 = zext i1 %eq2 to i64, !dbg !51
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !51
  br i1 %cond4, label %then5, label %else6, !dbg !51

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !52

else6:                                            ; preds = %merge
  br label %merge7, !dbg !52

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !52
  %eq.i649 = zext i1 %eq8 to i64, !dbg !52
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !52
  br i1 %cond10, label %then11, label %else12, !dbg !52

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !53

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !53

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !53
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !53
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !53
  br i1 %cond16, label %then17, label %else18, !dbg !53

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !54

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !54

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !54
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !54
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !54
  br i1 %cond22, label %then23, label %else24, !dbg !54

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !55

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !55

merge25:                                          ; preds = %else24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !56
}

define i64 @wasm_abi_info(i64 %0) !dbg !57 {
entry:
  %platform = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %platform, align 8, !dbg !56
  %platform1 = load i64, ptr %platform, align 8, !dbg !60, !tbaa !5
  %call = call i64 @wasm_platform_id(i64 %platform1), !dbg !60
  %pid = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %pid, align 8, !dbg !60
    #dbg_declare(ptr %pid, !59, !DIExpression(), !61)
  %eq = icmp eq i64 %call, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !62
  store i64 32, ptr %field, align 8, !dbg !62
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !62
  store i64 16, ptr %field2, align 8, !dbg !62
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !62
  store i64 1, ptr %field3, align 8, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !62
  store i64 1, ptr %field4, align 8, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !62
  store i64 0, ptr %field5, align 8, !dbg !62
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !62
  store i64 1, ptr %field6, align 8, !dbg !62
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !62
  ret i64 %struct.i64, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %eq7 = icmp eq i64 %call, 1, !dbg !62
  %eq.i648 = zext i1 %eq7 to i64, !dbg !62
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !62
  br i1 %cond9, label %then10, label %else11, !dbg !62

then10:                                           ; preds = %merge
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !63
  store i64 32, ptr %field14, align 8, !dbg !63
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !63
  store i64 16, ptr %field15, align 8, !dbg !63
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !63
  store i64 1, ptr %field16, align 8, !dbg !63
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 3, !dbg !63
  store i64 1, ptr %field17, align 8, !dbg !63
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 4, !dbg !63
  store i64 0, ptr %field18, align 8, !dbg !63
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 5, !dbg !63
  store i64 0, ptr %field19, align 8, !dbg !63
  %struct.i6420 = ptrtoint ptr %struct13 to i64, !dbg !63
  ret i64 %struct.i6420, !dbg !63

else11:                                           ; preds = %merge
  br label %merge12, !dbg !63

merge12:                                          ; preds = %else11
  %eq21 = icmp eq i64 %call, 2, !dbg !63
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !63
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !63
  br i1 %cond23, label %then24, label %else25, !dbg !63

then24:                                           ; preds = %merge12
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !64
  store i64 32, ptr %field28, align 8, !dbg !64
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !64
  store i64 16, ptr %field29, align 8, !dbg !64
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !64
  store i64 1, ptr %field30, align 8, !dbg !64
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !64
  store i64 1, ptr %field31, align 8, !dbg !64
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 4, !dbg !64
  store i64 0, ptr %field32, align 8, !dbg !64
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 5, !dbg !64
  store i64 0, ptr %field33, align 8, !dbg !64
  %struct.i6434 = ptrtoint ptr %struct27 to i64, !dbg !64
  ret i64 %struct.i6434, !dbg !64

else25:                                           ; preds = %merge12
  br label %merge26, !dbg !64

merge26:                                          ; preds = %else25
  %eq35 = icmp eq i64 %call, 3, !dbg !64
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !64
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !64
  br i1 %cond37, label %then38, label %else39, !dbg !64

then38:                                           ; preds = %merge26
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !65
  store i64 32, ptr %field42, align 8, !dbg !65
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !65
  store i64 16, ptr %field43, align 8, !dbg !65
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !65
  store i64 1, ptr %field44, align 8, !dbg !65
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 3, !dbg !65
  store i64 1, ptr %field45, align 8, !dbg !65
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 4, !dbg !65
  store i64 1, ptr %field46, align 8, !dbg !65
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 5, !dbg !65
  store i64 1, ptr %field47, align 8, !dbg !65
  %struct.i6448 = ptrtoint ptr %struct41 to i64, !dbg !65
  ret i64 %struct.i6448, !dbg !65

else39:                                           ; preds = %merge26
  br label %merge40, !dbg !65

merge40:                                          ; preds = %else39
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !66
  store i64 32, ptr %field50, align 8, !dbg !66
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !66
  store i64 16, ptr %field51, align 8, !dbg !66
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !66
  store i64 1, ptr %field52, align 8, !dbg !66
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 3, !dbg !66
  store i64 0, ptr %field53, align 8, !dbg !66
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 4, !dbg !66
  store i64 0, ptr %field54, align 8, !dbg !66
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 5, !dbg !66
  store i64 0, ptr %field55, align 8, !dbg !66
  %struct.i6456 = ptrtoint ptr %struct49 to i64, !dbg !66
  ret i64 %struct.i6456, !dbg !66
}

declare noalias ptr @malloc(i32)

define i64 @wasm_default_caps() !dbg !67 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !68
  store i64 32, ptr %field, align 8, !dbg !68
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !68
  store i64 0, ptr %field1, align 8, !dbg !68
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !68
  store i64 0, ptr %field2, align 8, !dbg !68
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !68
  store i64 0, ptr %field3, align 8, !dbg !68
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !68
  store i64 0, ptr %field4, align 8, !dbg !68
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !68
  store i64 1, ptr %field5, align 8, !dbg !68
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !68
  store i64 1, ptr %field6, align 8, !dbg !68
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !68
  store i64 0, ptr %field7, align 8, !dbg !68
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !68
  store i64 0, ptr %field8, align 8, !dbg !68
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !68
  store i64 0, ptr %field9, align 8, !dbg !68
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !68
  store i64 0, ptr %field10, align 8, !dbg !68
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !68
  store i64 0, ptr %field11, align 8, !dbg !68
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !68
  store i64 65536, ptr %field12, align 8, !dbg !68
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !68
  store i64 256, ptr %field13, align 8, !dbg !68
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !68
  store i64 1048576, ptr %field14, align 8, !dbg !68
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !68
  ret i64 %struct.i64, !dbg !68
}

define i64 @wasm_modern_caps() !dbg !69 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 32, ptr %field, align 8, !dbg !70
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 0, ptr %field1, align 8, !dbg !70
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !70
  store i64 1, ptr %field2, align 8, !dbg !70
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !70
  store i64 1, ptr %field3, align 8, !dbg !70
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !70
  store i64 1, ptr %field4, align 8, !dbg !70
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !70
  store i64 1, ptr %field5, align 8, !dbg !70
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !70
  store i64 1, ptr %field6, align 8, !dbg !70
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !70
  store i64 1, ptr %field7, align 8, !dbg !70
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !70
  store i64 1, ptr %field8, align 8, !dbg !70
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !70
  store i64 1, ptr %field9, align 8, !dbg !70
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !70
  store i64 0, ptr %field10, align 8, !dbg !70
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !70
  store i64 0, ptr %field11, align 8, !dbg !70
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !70
  store i64 65536, ptr %field12, align 8, !dbg !70
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !70
  store i64 256, ptr %field13, align 8, !dbg !70
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !70
  store i64 1048576, ptr %field14, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  ret i64 %struct.i64, !dbg !70
}

define i64 @wasm_data_layout(i64 %0) !dbg !71 {
entry:
  %platform = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %platform, align 8, !dbg !70
  %dl = alloca i64, align 8, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !75, !tbaa !5
    #dbg_declare(ptr %dl, !73, !DIExpression(), !76)
  %platform1 = load i64, ptr %platform, align 8, !dbg !77, !tbaa !5
  %call = call i64 @wasm_platform_id(i64 %platform1), !dbg !77
  %pid = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %pid, align 8, !dbg !77
    #dbg_declare(ptr %pid, !74, !DIExpression(), !78)
  %eq = icmp eq i64 %call, 3, !dbg !77
  %eq.i64 = zext i1 %eq to i64, !dbg !77
  %cond = trunc i64 %eq.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !79, !tbaa !5
  br label %merge, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !79
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !80
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 4, ptr %field2, align 8, !dbg !80
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 4, ptr %field3, align 8, !dbg !80
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !80
  store i64 8, ptr %field4, align 8, !dbg !80
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !80
  store i64 4, ptr %field5, align 8, !dbg !80
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !80
  store i64 8, ptr %field6, align 8, !dbg !80
  %dl7 = load i64, ptr %dl, align 8, !dbg !80, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !80
  store i64 %dl7, ptr %field8, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  ret i64 %struct.i64, !dbg !80
}

define i64 @wasm_data_layout_with_model(i64 %0, i64 %1) !dbg !81 {
entry:
  %platform = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %platform, align 8, !dbg !80
  %model = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %model, align 8, !dbg !80
  %model1 = load i64, ptr %model, align 8, !dbg !86, !tbaa !5
  %call = call i64 @wasm_mem_model_id(i64 %model1), !dbg !86
  %mid = alloca i64, align 8, !dbg !86
  store i64 %call, ptr %mid, align 8, !dbg !86
    #dbg_declare(ptr %mid, !83, !DIExpression(), !87)
  %eq = icmp eq i64 %call, 0, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  %cond = trunc i64 %eq.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  %platform2 = load i64, ptr %platform, align 8, !dbg !88, !tbaa !5
  %call3 = call i64 @wasm_data_layout(i64 %platform2), !dbg !88
  ret i64 %call3, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %dl = alloca i64, align 8, !dbg !89
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !89, !tbaa !5
    #dbg_declare(ptr %dl, !84, !DIExpression(), !90)
  %platform4 = load i64, ptr %platform, align 8, !dbg !91, !tbaa !5
  %call5 = call i64 @wasm_platform_id(i64 %platform4), !dbg !91
  %pid = alloca i64, align 8, !dbg !91
  store i64 %call5, ptr %pid, align 8, !dbg !91
    #dbg_declare(ptr %pid, !85, !DIExpression(), !92)
  %eq6 = icmp eq i64 %call5, 3, !dbg !91
  %eq.i647 = zext i1 %eq6 to i64, !dbg !91
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !91
  br i1 %cond8, label %then9, label %else10, !dbg !91

then9:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !93, !tbaa !5
  br label %merge11, !dbg !93

else10:                                           ; preds = %merge
  br label %merge11, !dbg !93

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then9 ], [ 0, %else10 ], !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !94
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !94
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !94
  store i64 8, ptr %field12, align 8, !dbg !94
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !94
  store i64 4, ptr %field13, align 8, !dbg !94
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !94
  store i64 8, ptr %field14, align 8, !dbg !94
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !94
  store i64 4, ptr %field15, align 8, !dbg !94
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !94
  store i64 8, ptr %field16, align 8, !dbg !94
  %dl17 = load i64, ptr %dl, align 8, !dbg !94, !tbaa !5
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !94
  store i64 %dl17, ptr %field18, align 8, !dbg !94
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !94
  ret i64 %struct.i64, !dbg !94
}

define i64 @wasm_validate_platform(i64 %0, i64 %1) !dbg !95 {
entry:
  %platform = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %platform, align 8, !dbg !94
  %caps = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %caps, align 8, !dbg !94
  %caps1 = load i64, ptr %caps, align 8, !dbg !94, !tbaa !5
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %pointer_size = load i64, ptr %field, align 8, !dbg !94
  %ne = icmp ne i64 %pointer_size, 32, !dbg !94
  %ne.i64 = zext i1 %ne to i64, !dbg !94
  %cond = trunc i64 %ne.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  %caps2 = load i64, ptr %caps, align 8, !dbg !94, !tbaa !5
  %s.ptr3 = inttoptr i64 %caps2 to ptr, !dbg !94
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !94
  %pointer_size5 = load i64, ptr %field4, align 8, !dbg !94
  %ne6 = icmp ne i64 %pointer_size5, 64, !dbg !94
  %ne.i647 = zext i1 %ne6 to i64, !dbg !94
  %cond8 = trunc i64 %ne.i647 to i1, !dbg !94
  br i1 %cond8, label %then9, label %else10, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else ], !dbg !99
  %caps12 = load i64, ptr %caps, align 8, !dbg !99, !tbaa !5
  %s.ptr13 = inttoptr i64 %caps12 to ptr, !dbg !99
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !99
  %pointer_size15 = load i64, ptr %field14, align 8, !dbg !99
  %eq = icmp eq i64 %pointer_size15, 64, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond16, label %then17, label %else18, !dbg !99

then9:                                            ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !99

else10:                                           ; preds = %then
  br label %merge11, !dbg !99

merge11:                                          ; preds = %else10
  br label %merge, !dbg !99

then17:                                           ; preds = %merge
  %caps20 = load i64, ptr %caps, align 8, !dbg !100, !tbaa !5
  %s.ptr21 = inttoptr i64 %caps20 to ptr, !dbg !100
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !100
  %memory_model = load i64, ptr %field22, align 8, !dbg !100
  %call = call i64 @wasm_mem_model_id(i64 %memory_model), !dbg !100
  %mid = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %mid, align 8, !dbg !100
    #dbg_declare(ptr %mid, !97, !DIExpression(), !101)
  %ne23 = icmp ne i64 %call, 1, !dbg !100
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !100
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !100
  br i1 %cond25, label %then26, label %else27, !dbg !100

else18:                                           ; preds = %merge
  br label %merge19, !dbg !102

merge19:                                          ; preds = %else18, %merge28
  %ifval29 = phi i64 [ 0, %merge28 ], [ 0, %else18 ], !dbg !102
  %caps30 = load i64, ptr %caps, align 8, !dbg !102, !tbaa !5
  %s.ptr31 = inttoptr i64 %caps30 to ptr, !dbg !102
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !102
  %has_atomics = load i64, ptr %field32, align 8, !dbg !102
  %eq33 = icmp eq i64 %has_atomics, 1, !dbg !102
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !102
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !102
  br i1 %cond35, label %then36, label %else37, !dbg !102

then26:                                           ; preds = %then17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !102

else27:                                           ; preds = %then17
  br label %merge28, !dbg !102

merge28:                                          ; preds = %else27
  br label %merge19, !dbg !102

then36:                                           ; preds = %merge19
  %caps39 = load i64, ptr %caps, align 8, !dbg !102, !tbaa !5
  %s.ptr40 = inttoptr i64 %caps39 to ptr, !dbg !102
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !102
  %has_bulk_memory = load i64, ptr %field41, align 8, !dbg !102
  %not.cmp = icmp eq i64 %has_bulk_memory, 0, !dbg !102
  %not = zext i1 %not.cmp to i64, !dbg !102
  %cond42 = trunc i64 %not to i1, !dbg !102
  br i1 %cond42, label %then43, label %else44, !dbg !102

else37:                                           ; preds = %merge19
  br label %merge38, !dbg !103

merge38:                                          ; preds = %else37, %merge45
  %ifval46 = phi i64 [ 0, %merge45 ], [ 0, %else37 ], !dbg !103
  %caps47 = load i64, ptr %caps, align 8, !dbg !103, !tbaa !5
  %s.ptr48 = inttoptr i64 %caps47 to ptr, !dbg !103
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !103
  %has_simd128 = load i64, ptr %field49, align 8, !dbg !103
  %eq50 = icmp eq i64 %has_simd128, 1, !dbg !103
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !103
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !103
  br i1 %cond52, label %then53, label %else54, !dbg !103

then43:                                           ; preds = %then36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !103

else44:                                           ; preds = %then36
  br label %merge45, !dbg !103

merge45:                                          ; preds = %else44
  br label %merge38, !dbg !103

then53:                                           ; preds = %merge38
  %caps56 = load i64, ptr %caps, align 8, !dbg !103, !tbaa !5
  %s.ptr57 = inttoptr i64 %caps56 to ptr, !dbg !103
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 6, !dbg !103
  %has_sign_ext = load i64, ptr %field58, align 8, !dbg !103
  %not.cmp59 = icmp eq i64 %has_sign_ext, 0, !dbg !103
  %not60 = zext i1 %not.cmp59 to i64, !dbg !103
  %cond61 = trunc i64 %not60 to i1, !dbg !103
  br i1 %cond61, label %then62, label %else63, !dbg !103

else54:                                           ; preds = %merge38
  br label %merge55, !dbg !104

merge55:                                          ; preds = %else54, %merge64
  %ifval65 = phi i64 [ 0, %merge64 ], [ 0, %else54 ], !dbg !104
  %caps66 = load i64, ptr %caps, align 8, !dbg !104, !tbaa !5
  %s.ptr67 = inttoptr i64 %caps66 to ptr, !dbg !104
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 13, !dbg !104
  %initial_memory_pages = load i64, ptr %field68, align 8, !dbg !104
  %caps69 = load i64, ptr %caps, align 8, !dbg !104, !tbaa !5
  %s.ptr70 = inttoptr i64 %caps69 to ptr, !dbg !104
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 12, !dbg !104
  %max_memory_pages = load i64, ptr %field71, align 8, !dbg !104
  %gt = icmp sgt i64 %initial_memory_pages, %max_memory_pages, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond72 = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond72, label %then73, label %else74, !dbg !104

then62:                                           ; preds = %then53
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !104

else63:                                           ; preds = %then53
  br label %merge64, !dbg !104

merge64:                                          ; preds = %else63
  br label %merge55, !dbg !104

then73:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !105

else74:                                           ; preds = %merge55
  br label %merge75, !dbg !105

merge75:                                          ; preds = %else74
  %caps76 = load i64, ptr %caps, align 8, !dbg !105, !tbaa !5
  %s.ptr77 = inttoptr i64 %caps76 to ptr, !dbg !105
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 12, !dbg !105
  %max_memory_pages79 = load i64, ptr %field78, align 8, !dbg !105
  %gt80 = icmp sgt i64 %max_memory_pages79, 65536, !dbg !105
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !105
  %cond82 = trunc i64 %gt.i6481 to i1, !dbg !105
  br i1 %cond82, label %then83, label %else84, !dbg !105

then83:                                           ; preds = %merge75
  %caps86 = load i64, ptr %caps, align 8, !dbg !106, !tbaa !5
  %s.ptr87 = inttoptr i64 %caps86 to ptr, !dbg !106
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 1, !dbg !106
  %memory_model89 = load i64, ptr %field88, align 8, !dbg !106
  %call90 = call i64 @wasm_mem_model_id(i64 %memory_model89), !dbg !106
  %mid91 = alloca i64, align 8, !dbg !106
  store i64 %call90, ptr %mid91, align 8, !dbg !106
    #dbg_declare(ptr %mid91, !98, !DIExpression(), !107)
  %eq92 = icmp eq i64 %call90, 0, !dbg !106
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !106
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !106
  br i1 %cond94, label %then95, label %else96, !dbg !106

else84:                                           ; preds = %merge75
  br label %merge85, !dbg !108

merge85:                                          ; preds = %else84, %merge97
  %ifval98 = phi i64 [ 0, %merge97 ], [ 0, %else84 ], !dbg !108
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !109

then95:                                           ; preds = %then83
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !108

else96:                                           ; preds = %then83
  br label %merge97, !dbg !108

merge97:                                          ; preds = %else96
  br label %merge85, !dbg !108
}

define internal i64 @make_import(i64 %0, i64 %1, i64 %2) !dbg !110 {
entry:
  %mod_name = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %mod_name, align 8, !dbg !109
  %field = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %field, align 8, !dbg !109
  %sig = alloca i64, align 8, !dbg !109
  store i64 %2, ptr %sig, align 8, !dbg !109
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %mod_name1 = load i64, ptr %mod_name, align 8, !dbg !111, !tbaa !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !111
  store i64 %mod_name1, ptr %field2, align 8, !dbg !111
  %field3 = load i64, ptr %field, align 8, !dbg !111, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !111
  store i64 %field3, ptr %field4, align 8, !dbg !111
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !111
  store i64 1, ptr %field5, align 8, !dbg !111
  %sig6 = load i64, ptr %sig, align 8, !dbg !111, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !111
  store i64 %sig6, ptr %field7, align 8, !dbg !111
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !111
  ret i64 %struct.i64, !dbg !111
}

define i64 @wasm_default_imports(i64 %0) !dbg !112 {
entry:
  %platform = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %platform, align 8, !dbg !111
  %imports = alloca i64, align 8, !dbg !116
  %call = call i64 @List.new(), !dbg !116
  store i64 %call, ptr %imports, align 8, !dbg !116, !tbaa !5
    #dbg_declare(ptr %imports, !114, !DIExpression(), !117)
  %platform1 = load i64, ptr %platform, align 8, !dbg !118, !tbaa !5
  %call2 = call i64 @wasm_platform_id(i64 %platform1), !dbg !118
  %pid = alloca i64, align 8, !dbg !118
  store i64 %call2, ptr %pid, align 8, !dbg !118
    #dbg_declare(ptr %pid, !115, !DIExpression(), !119)
  %eq = icmp eq i64 %call2, 0, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  %imports3 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call4 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !118
  %call5 = call i64 @List.push(i64 %imports3, i64 %call4), !dbg !118
  br label %merge, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !118
  %eq6 = icmp eq i64 %call2, 1, !dbg !118
  %eq.i647 = zext i1 %eq6 to i64, !dbg !118
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !118
  br i1 %cond8, label %then9, label %else10, !dbg !118

then9:                                            ; preds = %merge
  %imports12 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call13 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !118
  %call14 = call i64 @List.push(i64 %imports12, i64 %call13), !dbg !118
  %imports15 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call16 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !118
  %call17 = call i64 @List.push(i64 %imports15, i64 %call16), !dbg !118
  %imports18 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call19 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !118
  %call20 = call i64 @List.push(i64 %imports18, i64 %call19), !dbg !118
  %imports21 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call22 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !118
  %call23 = call i64 @List.push(i64 %imports21, i64 %call22), !dbg !118
  br label %merge11, !dbg !118

else10:                                           ; preds = %merge
  br label %merge11, !dbg !118

merge11:                                          ; preds = %else10, %then9
  %ifval24 = phi i64 [ %call23, %then9 ], [ 0, %else10 ], !dbg !118
  %eq25 = icmp eq i64 %call2, 2, !dbg !118
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !118
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !118
  br i1 %cond27, label %then28, label %else29, !dbg !118

then28:                                           ; preds = %merge11
  %imports31 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call32 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !118
  %call33 = call i64 @List.push(i64 %imports31, i64 %call32), !dbg !118
  %imports34 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call35 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !118
  %call36 = call i64 @List.push(i64 %imports34, i64 %call35), !dbg !118
  %imports37 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call38 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !118
  %call39 = call i64 @List.push(i64 %imports37, i64 %call38), !dbg !118
  br label %merge30, !dbg !118

else29:                                           ; preds = %merge11
  br label %merge30, !dbg !118

merge30:                                          ; preds = %else29, %then28
  %ifval40 = phi i64 [ %call39, %then28 ], [ 0, %else29 ], !dbg !118
  %eq41 = icmp eq i64 %call2, 3, !dbg !118
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !118
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !118
  br i1 %cond43, label %then44, label %else45, !dbg !118

then44:                                           ; preds = %merge30
  %imports47 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call48 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !118
  %call49 = call i64 @List.push(i64 %imports47, i64 %call48), !dbg !118
  %imports50 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call51 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !118
  %call52 = call i64 @List.push(i64 %imports50, i64 %call51), !dbg !118
  %imports53 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call54 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !118
  %call55 = call i64 @List.push(i64 %imports53, i64 %call54), !dbg !118
  %imports56 = load i64, ptr %imports, align 8, !dbg !118, !tbaa !5
  %call57 = call i64 @make_import(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !118
  %call58 = call i64 @List.push(i64 %imports56, i64 %call57), !dbg !118
  br label %merge46, !dbg !118

else45:                                           ; preds = %merge30
  br label %merge46, !dbg !118

merge46:                                          ; preds = %else45, %then44
  %ifval59 = phi i64 [ %call58, %then44 ], [ 0, %else45 ], !dbg !118
  %imports60 = load i64, ptr %imports, align 8, !dbg !120, !tbaa !5
  ret i64 %imports60, !dbg !120
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @wasm_linker_flags(i64 %0) !dbg !121 {
entry:
  %platform = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %platform, align 8, !dbg !120
  %flags = alloca i64, align 8, !dbg !125
  %call = call i64 @List.new(), !dbg !125
  store i64 %call, ptr %flags, align 8, !dbg !125, !tbaa !5
    #dbg_declare(ptr %flags, !123, !DIExpression(), !126)
  %platform1 = load i64, ptr %platform, align 8, !dbg !127, !tbaa !5
  %call2 = call i64 @wasm_platform_id(i64 %platform1), !dbg !127
  %pid = alloca i64, align 8, !dbg !127
  store i64 %call2, ptr %pid, align 8, !dbg !127
    #dbg_declare(ptr %pid, !124, !DIExpression(), !128)
  %eq = icmp eq i64 %call2, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  %flags3 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call4 = call i64 @List.push(i64 %flags3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !127
  %flags5 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call6 = call i64 @List.push(i64 %flags5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !127
  %flags7 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call8 = call i64 @List.push(i64 %flags7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !127
  %flags9 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call10 = call i64 @List.push(i64 %flags9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !127
  %flags11 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call12 = call i64 @List.push(i64 %flags11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !127
  br label %merge, !dbg !127

else:                                             ; preds = %entry
  br label %merge, !dbg !127

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !127
  %eq13 = icmp eq i64 %call2, 1, !dbg !127
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !127
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !127
  br i1 %cond15, label %then16, label %else17, !dbg !127

then16:                                           ; preds = %merge
  %flags19 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call20 = call i64 @List.push(i64 %flags19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !127
  %flags21 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call22 = call i64 @List.push(i64 %flags21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !127
  %flags23 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call24 = call i64 @List.push(i64 %flags23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !127
  %flags25 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call26 = call i64 @List.push(i64 %flags25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !127
  br label %merge18, !dbg !127

else17:                                           ; preds = %merge
  br label %merge18, !dbg !127

merge18:                                          ; preds = %else17, %then16
  %ifval27 = phi i64 [ %call26, %then16 ], [ 0, %else17 ], !dbg !127
  %eq28 = icmp eq i64 %call2, 2, !dbg !127
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !127
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !127
  br i1 %cond30, label %then31, label %else32, !dbg !127

then31:                                           ; preds = %merge18
  %flags34 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call35 = call i64 @List.push(i64 %flags34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !127
  %flags36 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call37 = call i64 @List.push(i64 %flags36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !127
  %flags38 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call39 = call i64 @List.push(i64 %flags38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !127
  %flags40 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call41 = call i64 @List.push(i64 %flags40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !127
  br label %merge33, !dbg !127

else32:                                           ; preds = %merge18
  br label %merge33, !dbg !127

merge33:                                          ; preds = %else32, %then31
  %ifval42 = phi i64 [ %call41, %then31 ], [ 0, %else32 ], !dbg !127
  %eq43 = icmp eq i64 %call2, 3, !dbg !127
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !127
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !127
  br i1 %cond45, label %then46, label %else47, !dbg !127

then46:                                           ; preds = %merge33
  %flags49 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call50 = call i64 @List.push(i64 %flags49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !127
  %flags51 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call52 = call i64 @List.push(i64 %flags51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !127
  %flags53 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call54 = call i64 @List.push(i64 %flags53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !127
  %flags55 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call56 = call i64 @List.push(i64 %flags55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !127
  br label %merge48, !dbg !127

else47:                                           ; preds = %merge33
  br label %merge48, !dbg !127

merge48:                                          ; preds = %else47, %then46
  %ifval57 = phi i64 [ %call56, %then46 ], [ 0, %else47 ], !dbg !127
  %eq58 = icmp eq i64 %call2, 4, !dbg !127
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !127
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !127
  br i1 %cond60, label %then61, label %else62, !dbg !127

then61:                                           ; preds = %merge48
  %flags64 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call65 = call i64 @List.push(i64 %flags64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !127
  %flags66 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call67 = call i64 @List.push(i64 %flags66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !127
  %flags68 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call69 = call i64 @List.push(i64 %flags68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !127
  %flags70 = load i64, ptr %flags, align 8, !dbg !127, !tbaa !5
  %call71 = call i64 @List.push(i64 %flags70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !127
  br label %merge63, !dbg !127

else62:                                           ; preds = %merge48
  br label %merge63, !dbg !127

merge63:                                          ; preds = %else62, %then61
  %ifval72 = phi i64 [ %call71, %then61 ], [ 0, %else62 ], !dbg !127
  %flags73 = load i64, ptr %flags, align 8, !dbg !129, !tbaa !5
  ret i64 %flags73, !dbg !129
}

define i64 @wasm_default_features(i64 %0) !dbg !130 {
entry:
  %platform = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %platform, align 8, !dbg !129
  %feats = alloca i64, align 8, !dbg !134
  %call = call i64 @List.new(), !dbg !134
  store i64 %call, ptr %feats, align 8, !dbg !134, !tbaa !5
    #dbg_declare(ptr %feats, !132, !DIExpression(), !135)
  %feats1 = load i64, ptr %feats, align 8, !dbg !134, !tbaa !5
  %call2 = call i64 @List.push(i64 %feats1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !134
  %feats3 = load i64, ptr %feats, align 8, !dbg !134, !tbaa !5
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !134
  %platform5 = load i64, ptr %platform, align 8, !dbg !136, !tbaa !5
  %call6 = call i64 @wasm_platform_id(i64 %platform5), !dbg !136
  %pid = alloca i64, align 8, !dbg !136
  store i64 %call6, ptr %pid, align 8, !dbg !136
    #dbg_declare(ptr %pid, !133, !DIExpression(), !137)
  %eq = icmp eq i64 %call6, 0, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  %feats7 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call8 = call i64 @List.push(i64 %feats7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !136
  %feats9 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !136
  br label %merge, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !136
  %eq11 = icmp eq i64 %call6, 1, !dbg !136
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !136
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !136
  br i1 %cond13, label %then14, label %else15, !dbg !136

then14:                                           ; preds = %merge
  %feats17 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call18 = call i64 @List.push(i64 %feats17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !136
  %feats19 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call20 = call i64 @List.push(i64 %feats19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !136
  br label %merge16, !dbg !136

else15:                                           ; preds = %merge
  br label %merge16, !dbg !136

merge16:                                          ; preds = %else15, %then14
  %ifval21 = phi i64 [ %call20, %then14 ], [ 0, %else15 ], !dbg !136
  %eq22 = icmp eq i64 %call6, 2, !dbg !136
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !136
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !136
  br i1 %cond24, label %then25, label %else26, !dbg !136

then25:                                           ; preds = %merge16
  %feats28 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call29 = call i64 @List.push(i64 %feats28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !136
  %feats30 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call31 = call i64 @List.push(i64 %feats30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !136
  %feats32 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call33 = call i64 @List.push(i64 %feats32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !136
  %feats34 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call35 = call i64 @List.push(i64 %feats34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !136
  br label %merge27, !dbg !136

else26:                                           ; preds = %merge16
  br label %merge27, !dbg !136

merge27:                                          ; preds = %else26, %then25
  %ifval36 = phi i64 [ %call35, %then25 ], [ 0, %else26 ], !dbg !136
  %eq37 = icmp eq i64 %call6, 3, !dbg !136
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !136
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !136
  br i1 %cond39, label %then40, label %else41, !dbg !136

then40:                                           ; preds = %merge27
  %feats43 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call44 = call i64 @List.push(i64 %feats43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !136
  %feats45 = load i64, ptr %feats, align 8, !dbg !136, !tbaa !5
  %call46 = call i64 @List.push(i64 %feats45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !136
  br label %merge42, !dbg !136

else41:                                           ; preds = %merge27
  br label %merge42, !dbg !136

merge42:                                          ; preds = %else41, %then40
  %ifval47 = phi i64 [ %call46, %then40 ], [ 0, %else41 ], !dbg !136
  %feats48 = load i64, ptr %feats, align 8, !dbg !138, !tbaa !5
  ret i64 %feats48, !dbg !138
}

define i64 @wasm_panic_strategy(i64 %0) !dbg !139 {
entry:
  %platform = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %platform, align 8, !dbg !138
  %platform1 = load i64, ptr %platform, align 8, !dbg !142, !tbaa !5
  %call = call i64 @wasm_platform_id(i64 %platform1), !dbg !142
  %pid = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %pid, align 8, !dbg !142
    #dbg_declare(ptr %pid, !141, !DIExpression(), !143)
  %eq = icmp eq i64 %call, 0, !dbg !142
  %eq.i64 = zext i1 %eq to i64, !dbg !142
  %cond = trunc i64 %eq.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 4, !dbg !144
  %eq.i643 = zext i1 %eq2 to i64, !dbg !144
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !144
  br i1 %cond4, label %then5, label %else6, !dbg !144

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), !dbg !145

else6:                                            ; preds = %merge
  br label %merge7, !dbg !145

merge7:                                           ; preds = %else6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), !dbg !146
}

define i64 @wasm_memory_config(i64 %0) !dbg !147 {
entry:
  %caps = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %caps, align 8, !dbg !146
  %caps1 = load i64, ptr %caps, align 8, !dbg !150, !tbaa !5
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !150
  %memory_model = load i64, ptr %field, align 8, !dbg !150
  %call = call i64 @wasm_mem_model_id(i64 %memory_model), !dbg !150
  %mid = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %mid, align 8, !dbg !150
    #dbg_declare(ptr %mid, !149, !DIExpression(), !151)
  %eq = icmp eq i64 %call, 1, !dbg !150
  %eq.i64 = zext i1 %eq to i64, !dbg !150
  %cond = trunc i64 %eq.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  %caps2 = load i64, ptr %caps, align 8, !dbg !150, !tbaa !5
  %s.ptr3 = inttoptr i64 %caps2 to ptr, !dbg !150
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !150
  %has_atomics = load i64, ptr %field4, align 8, !dbg !150
  %cond5 = trunc i64 %has_atomics to i1, !dbg !150
  br i1 %cond5, label %then6, label %else7, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %caps9 = load i64, ptr %caps, align 8, !dbg !152, !tbaa !5
  %s.ptr10 = inttoptr i64 %caps9 to ptr, !dbg !152
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !152
  %has_atomics12 = load i64, ptr %field11, align 8, !dbg !152
  %cond13 = trunc i64 %has_atomics12 to i1, !dbg !152
  br i1 %cond13, label %then14, label %else15, !dbg !152

then6:                                            ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), !dbg !153

else7:                                            ; preds = %then
  br label %merge8, !dbg !153

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), !dbg !152

then14:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64), !dbg !154

else15:                                           ; preds = %merge
  br label %merge16, !dbg !154

merge16:                                          ; preds = %else15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), !dbg !155
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/wasm.vl", directory: ".")
!2 = distinct !DISubprogram(name: "wasm_platform_id", linkageName: "wasm_platform_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 74, column: 40, scope: !2)
!10 = !DILocation(line: 76, column: 5, scope: !2)
!11 = !DILocation(line: 70, column: 40, scope: !2)
!12 = !DILocation(line: 71, column: 40, scope: !2)
!13 = !DILocation(line: 72, column: 40, scope: !2)
!14 = !DILocation(line: 73, column: 40, scope: !2)
!15 = distinct !DISubprogram(name: "wasm_mem_model_id", linkageName: "wasm_mem_model_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 81, column: 39, scope: !15)
!17 = !DILocation(line: 83, column: 5, scope: !15)
!18 = !DILocation(line: 80, column: 39, scope: !15)
!19 = distinct !DISubprogram(name: "wasm_triple", linkageName: "wasm_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21}
!21 = !DILocalVariable(name: "pid", scope: !19, file: !1, line: 88, type: !22)
!22 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!23 = !DILocation(line: 88, column: 5, scope: !19)
!24 = !DILocation(line: 88, scope: !19)
!25 = !DILocation(line: 89, column: 19, scope: !19)
!26 = !DILocation(line: 90, column: 19, scope: !19)
!27 = !DILocation(line: 91, column: 19, scope: !19)
!28 = !DILocation(line: 92, column: 19, scope: !19)
!29 = !DILocation(line: 93, column: 19, scope: !19)
!30 = !DILocation(line: 94, column: 5, scope: !19)
!31 = distinct !DISubprogram(name: "wasm_triple_with_model", linkageName: "wasm_triple_with_model", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34}
!33 = !DILocalVariable(name: "mid", scope: !31, file: !1, line: 98, type: !22)
!34 = !DILocalVariable(name: "pid", scope: !31, file: !1, line: 100, type: !22)
!35 = !DILocation(line: 98, column: 5, scope: !31)
!36 = !DILocation(line: 98, scope: !31)
!37 = !DILocation(line: 99, column: 19, scope: !31)
!38 = !DILocation(line: 100, column: 5, scope: !31)
!39 = !DILocation(line: 100, scope: !31)
!40 = !DILocation(line: 101, column: 19, scope: !31)
!41 = !DILocation(line: 102, column: 19, scope: !31)
!42 = !DILocation(line: 103, column: 19, scope: !31)
!43 = !DILocation(line: 104, column: 19, scope: !31)
!44 = !DILocation(line: 105, column: 19, scope: !31)
!45 = !DILocation(line: 106, column: 5, scope: !31)
!46 = distinct !DISubprogram(name: "wasm_platform_name", linkageName: "wasm_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "pid", scope: !46, file: !1, line: 110, type: !22)
!49 = !DILocation(line: 110, column: 5, scope: !46)
!50 = !DILocation(line: 110, scope: !46)
!51 = !DILocation(line: 111, column: 19, scope: !46)
!52 = !DILocation(line: 112, column: 19, scope: !46)
!53 = !DILocation(line: 113, column: 19, scope: !46)
!54 = !DILocation(line: 114, column: 19, scope: !46)
!55 = !DILocation(line: 115, column: 19, scope: !46)
!56 = !DILocation(line: 116, column: 5, scope: !46)
!57 = distinct !DISubprogram(name: "wasm_abi_info", linkageName: "wasm_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "pid", scope: !57, file: !1, line: 121, type: !22)
!60 = !DILocation(line: 121, column: 5, scope: !57)
!61 = !DILocation(line: 121, scope: !57)
!62 = !DILocation(line: 123, column: 9, scope: !57)
!63 = !DILocation(line: 130, column: 9, scope: !57)
!64 = !DILocation(line: 137, column: 9, scope: !57)
!65 = !DILocation(line: 144, column: 9, scope: !57)
!66 = !DILocation(line: 151, column: 5, scope: !57)
!67 = distinct !DISubprogram(name: "wasm_default_caps", linkageName: "wasm_default_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 161, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "wasm_modern_caps", linkageName: "wasm_modern_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 181, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "wasm_data_layout", linkageName: "wasm_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74}
!73 = !DILocalVariable(name: "dl", scope: !71, file: !1, line: 203, type: !22)
!74 = !DILocalVariable(name: "pid", scope: !71, file: !1, line: 204, type: !22)
!75 = !DILocation(line: 203, column: 5, scope: !71)
!76 = !DILocation(line: 203, scope: !71)
!77 = !DILocation(line: 204, column: 5, scope: !71)
!78 = !DILocation(line: 204, scope: !71)
!79 = !DILocation(line: 206, column: 12, scope: !71)
!80 = !DILocation(line: 208, column: 5, scope: !71)
!81 = distinct !DISubprogram(name: "wasm_data_layout_with_model", linkageName: "wasm_data_layout_with_model", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85}
!83 = !DILocalVariable(name: "mid", scope: !81, file: !1, line: 220, type: !22)
!84 = !DILocalVariable(name: "dl", scope: !81, file: !1, line: 222, type: !22)
!85 = !DILocalVariable(name: "pid", scope: !81, file: !1, line: 223, type: !22)
!86 = !DILocation(line: 220, column: 5, scope: !81)
!87 = !DILocation(line: 220, scope: !81)
!88 = !DILocation(line: 221, column: 19, scope: !81)
!89 = !DILocation(line: 222, column: 5, scope: !81)
!90 = !DILocation(line: 222, scope: !81)
!91 = !DILocation(line: 223, column: 5, scope: !81)
!92 = !DILocation(line: 223, scope: !81)
!93 = !DILocation(line: 225, column: 12, scope: !81)
!94 = !DILocation(line: 227, column: 5, scope: !81)
!95 = distinct !DISubprogram(name: "wasm_validate_platform", linkageName: "wasm_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98}
!97 = !DILocalVariable(name: "mid", scope: !95, file: !1, line: 248, type: !22)
!98 = !DILocalVariable(name: "mid", scope: !95, file: !1, line: 267, type: !22)
!99 = !DILocation(line: 244, column: 13, scope: !95)
!100 = !DILocation(line: 248, column: 9, scope: !95)
!101 = !DILocation(line: 248, scope: !95)
!102 = !DILocation(line: 250, column: 13, scope: !95)
!103 = !DILocation(line: 255, column: 13, scope: !95)
!104 = !DILocation(line: 260, column: 13, scope: !95)
!105 = !DILocation(line: 264, column: 9, scope: !95)
!106 = !DILocation(line: 267, column: 9, scope: !95)
!107 = !DILocation(line: 267, scope: !95)
!108 = !DILocation(line: 269, column: 13, scope: !95)
!109 = !DILocation(line: 272, column: 5, scope: !95)
!110 = distinct !DISubprogram(name: "make_import", linkageName: "make_import", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 279, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "wasm_default_imports", linkageName: "wasm_default_imports", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115}
!114 = !DILocalVariable(name: "imports", scope: !112, file: !1, line: 286, type: !22)
!115 = !DILocalVariable(name: "pid", scope: !112, file: !1, line: 287, type: !22)
!116 = !DILocation(line: 286, column: 5, scope: !112)
!117 = !DILocation(line: 286, scope: !112)
!118 = !DILocation(line: 287, column: 5, scope: !112)
!119 = !DILocation(line: 287, scope: !112)
!120 = !DILocation(line: 317, column: 5, scope: !112)
!121 = distinct !DISubprogram(name: "wasm_linker_flags", linkageName: "wasm_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "flags", scope: !121, file: !1, line: 323, type: !22)
!124 = !DILocalVariable(name: "pid", scope: !121, file: !1, line: 324, type: !22)
!125 = !DILocation(line: 323, column: 5, scope: !121)
!126 = !DILocation(line: 323, scope: !121)
!127 = !DILocation(line: 324, column: 5, scope: !121)
!128 = !DILocation(line: 324, scope: !121)
!129 = !DILocation(line: 356, column: 5, scope: !121)
!130 = distinct !DISubprogram(name: "wasm_default_features", linkageName: "wasm_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133}
!132 = !DILocalVariable(name: "feats", scope: !130, file: !1, line: 362, type: !22)
!133 = !DILocalVariable(name: "pid", scope: !130, file: !1, line: 365, type: !22)
!134 = !DILocation(line: 362, column: 5, scope: !130)
!135 = !DILocation(line: 362, scope: !130)
!136 = !DILocation(line: 365, column: 5, scope: !130)
!137 = !DILocation(line: 365, scope: !130)
!138 = !DILocation(line: 384, column: 5, scope: !130)
!139 = distinct !DISubprogram(name: "wasm_panic_strategy", linkageName: "wasm_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141}
!141 = !DILocalVariable(name: "pid", scope: !139, file: !1, line: 390, type: !22)
!142 = !DILocation(line: 390, column: 5, scope: !139)
!143 = !DILocation(line: 390, scope: !139)
!144 = !DILocation(line: 391, column: 19, scope: !139)
!145 = !DILocation(line: 392, column: 19, scope: !139)
!146 = !DILocation(line: 393, column: 5, scope: !139)
!147 = distinct !DISubprogram(name: "wasm_memory_config", linkageName: "wasm_memory_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "mid", scope: !147, file: !1, line: 399, type: !22)
!150 = !DILocation(line: 399, column: 5, scope: !147)
!151 = !DILocation(line: 399, scope: !147)
!152 = !DILocation(line: 404, column: 9, scope: !147)
!153 = !DILocation(line: 402, column: 13, scope: !147)
!154 = !DILocation(line: 407, column: 9, scope: !147)
!155 = !DILocation(line: 409, column: 5, scope: !147)
