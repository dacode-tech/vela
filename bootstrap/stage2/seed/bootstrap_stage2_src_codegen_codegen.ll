; ModuleID = 'bootstrap/stage2/src/codegen/codegen.vl'
source_filename = "bootstrap/stage2/src/codegen/codegen.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }
%Decl = type { i8, i64 }

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"codegen: \00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.40 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i1 @str_eq(ptr, ptr)

declare void @codegen_test_harness(ptr)

declare i64 @target_setup(ptr, i64)

declare void @target_apply_to_module(i64, ptr, i64)

declare i64 @abi_is_typed()

declare void @dispose_target_machine(i64)

declare i64 @LLVMContextCreate()

declare void @LLVMContextDispose(i64)

declare i64 @LLVMModuleCreateWithNameInContext(ptr, i64)

declare void @LLVMDisposeModule(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare void @LLVMDisposeBuilder(i64)

declare i64 @LLVMVoidTypeInContext(i64)

declare i64 @LLVMInt1TypeInContext(i64)

declare i64 @LLVMInt8TypeInContext(i64)

declare i64 @LLVMInt16TypeInContext(i64)

declare i64 @LLVMInt32TypeInContext(i64)

declare i64 @LLVMInt64TypeInContext(i64)

declare i64 @LLVMFloatTypeInContext(i64)

declare i64 @LLVMDoubleTypeInContext(i64)

declare i64 @LLVMPointerTypeInContext(i64, i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMStructTypeInContext(i64, i64, i64, i64)

declare i64 @LLVMPrintModuleToString(i64)

declare i64 @LLVMVerifyModule(i64, i64, i64)

declare void @LLVMDisposeMessage(i64)

declare i64 @vela_make_fn_type_0(i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_make_struct_type_typed(i64, i64, i64)

declare i64 @vela_make_named_struct_typed(i64, ptr, i64, i64)

declare i64 @vela_di_create_builder(i64)

declare i64 @vela_di_finalize(i64)

declare i64 @vela_di_dispose(i64)

declare i64 @vela_di_create_file(i64, ptr, ptr)

declare i64 @vela_di_create_compile_unit(i64, i64)

declare i64 @vela_di_set_file(i64)

declare i64 @vela_di_set_module(i64)

declare i64 @vela_di_create_debug_location(i64, i64, i64, i64)

declare i64 @vela_di_set_location(i64, i64)

declare i64 @vela_di_clear_location(i64)

declare i64 @vela_di_create_basic_type(i64, ptr, i64, i64)

declare i64 @vela_di_create_pointer_type(i64, i64, i64)

declare i64 @vela_di_create_auto_variable(i64, i64, ptr, i64, i64)

declare i64 @vela_di_insert_declare(i64, i64, i64, i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

define i64 @CodegenCtx.__field_get_llvm_ctx(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %llvm_ctx = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_ctx
}

define i64 @CodegenCtx.__field_set_llvm_ctx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_module(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %module = load i64, ptr %f.ptr, align 8
  ret i64 %module
}

define i64 @CodegenCtx.__field_set_module(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %builder = load i64, ptr %f.ptr, align 8
  ret i64 %builder
}

define i64 @CodegenCtx.__field_set_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_target_triple(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %target_triple = load i64, ptr %f.ptr, align 8
  ret i64 %target_triple
}

define i64 @CodegenCtx.__field_set_target_triple(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_target_machine(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %target_machine = load i64, ptr %f.ptr, align 8
  ret i64 %target_machine
}

define i64 @CodegenCtx.__field_set_target_machine(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_void(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %ty_void = load i64, ptr %f.ptr, align 8
  ret i64 %ty_void
}

define i64 @CodegenCtx.__field_set_ty_void(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_i1(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %ty_i1 = load i64, ptr %f.ptr, align 8
  ret i64 %ty_i1
}

define i64 @CodegenCtx.__field_set_ty_i1(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_i8(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %ty_i8 = load i64, ptr %f.ptr, align 8
  ret i64 %ty_i8
}

define i64 @CodegenCtx.__field_set_ty_i8(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_i16(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %ty_i16 = load i64, ptr %f.ptr, align 8
  ret i64 %ty_i16
}

define i64 @CodegenCtx.__field_set_ty_i16(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_i32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %ty_i32 = load i64, ptr %f.ptr, align 8
  ret i64 %ty_i32
}

define i64 @CodegenCtx.__field_set_ty_i32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %ty_i64 = load i64, ptr %f.ptr, align 8
  ret i64 %ty_i64
}

define i64 @CodegenCtx.__field_set_ty_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_f32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %ty_f32 = load i64, ptr %f.ptr, align 8
  ret i64 %ty_f32
}

define i64 @CodegenCtx.__field_set_ty_f32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %ty_f64 = load i64, ptr %f.ptr, align 8
  ret i64 %ty_f64
}

define i64 @CodegenCtx.__field_set_ty_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_ty_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %ty_ptr = load i64, ptr %f.ptr, align 8
  ret i64 %ty_ptr
}

define i64 @CodegenCtx.__field_set_ty_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_sym_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %sym_names = load i64, ptr %f.ptr, align 8
  ret i64 %sym_names
}

define i64 @CodegenCtx.__field_set_sym_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_sym_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  %sym_values = load i64, ptr %f.ptr, align 8
  ret i64 %sym_values
}

define i64 @CodegenCtx.__field_set_sym_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_sym_is_alloca(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  %sym_is_alloca = load i64, ptr %f.ptr, align 8
  ret i64 %sym_is_alloca
}

define i64 @CodegenCtx.__field_set_sym_is_alloca(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_sym_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17
  %sym_depth = load i64, ptr %f.ptr, align 8
  ret i64 %sym_depth
}

define i64 @CodegenCtx.__field_set_sym_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_sym_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18
  %sym_types = load i64, ptr %f.ptr, align 8
  ret i64 %sym_types
}

define i64 @CodegenCtx.__field_set_sym_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_scope_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19
  %scope_depth = load i64, ptr %f.ptr, align 8
  ret i64 %scope_depth
}

define i64 @CodegenCtx.__field_set_scope_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_current_fn(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20
  %current_fn = load i64, ptr %f.ptr, align 8
  ret i64 %current_fn
}

define i64 @CodegenCtx.__field_set_current_fn(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_enum_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21
  %enum_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %enum_type_names
}

define i64 @CodegenCtx.__field_set_enum_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_enum_variant_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22
  %enum_variant_names = load i64, ptr %f.ptr, align 8
  ret i64 %enum_variant_names
}

define i64 @CodegenCtx.__field_set_enum_variant_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_enum_tag_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23
  %enum_tag_values = load i64, ptr %f.ptr, align 8
  ret i64 %enum_tag_values
}

define i64 @CodegenCtx.__field_set_enum_tag_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_enum_payload_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24
  %enum_payload_types = load i64, ptr %f.ptr, align 8
  ret i64 %enum_payload_types
}

define i64 @CodegenCtx.__field_set_enum_payload_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25
  %struct_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %struct_type_names
}

define i64 @CodegenCtx.__field_set_struct_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_field_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26
  %struct_field_names = load i64, ptr %f.ptr, align 8
  ret i64 %struct_field_names
}

define i64 @CodegenCtx.__field_set_struct_field_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_field_indices(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27
  %struct_field_indices = load i64, ptr %f.ptr, align 8
  ret i64 %struct_field_indices
}

define i64 @CodegenCtx.__field_set_struct_field_indices(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_field_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28
  %struct_field_types = load i64, ptr %f.ptr, align 8
  ret i64 %struct_field_types
}

define i64 @CodegenCtx.__field_set_struct_field_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_count_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29
  %struct_count_names = load i64, ptr %f.ptr, align 8
  ret i64 %struct_count_names
}

define i64 @CodegenCtx.__field_set_struct_count_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_count_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30
  %struct_count_values = load i64, ptr %f.ptr, align 8
  ret i64 %struct_count_values
}

define i64 @CodegenCtx.__field_set_struct_count_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31
  %struct_llvm_names = load i64, ptr %f.ptr, align 8
  ret i64 %struct_llvm_names
}

define i64 @CodegenCtx.__field_set_struct_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_struct_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32
  %struct_llvm_types = load i64, ptr %f.ptr, align 8
  ret i64 %struct_llvm_types
}

define i64 @CodegenCtx.__field_set_struct_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_enum_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33
  %enum_llvm_names = load i64, ptr %f.ptr, align 8
  ret i64 %enum_llvm_names
}

define i64 @CodegenCtx.__field_set_enum_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_enum_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34
  %enum_llvm_types = load i64, ptr %f.ptr, align 8
  ret i64 %enum_llvm_types
}

define i64 @CodegenCtx.__field_set_enum_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_current_impl_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35
  %current_impl_type = load i64, ptr %f.ptr, align 8
  ret i64 %current_impl_type
}

define i64 @CodegenCtx.__field_set_current_impl_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @CodegenCtx.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_loop_break_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37
  %loop_break_bbs = load i64, ptr %f.ptr, align 8
  ret i64 %loop_break_bbs
}

define i64 @CodegenCtx.__field_set_loop_break_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_loop_cont_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38
  %loop_cont_bbs = load i64, ptr %f.ptr, align 8
  ret i64 %loop_cont_bbs
}

define i64 @CodegenCtx.__field_set_loop_cont_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_fn_ret_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39
  %fn_ret_names = load i64, ptr %f.ptr, align 8
  ret i64 %fn_ret_names
}

define i64 @CodegenCtx.__field_set_fn_ret_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_fn_ret_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40
  %fn_ret_types = load i64, ptr %f.ptr, align 8
  ret i64 %fn_ret_types
}

define i64 @CodegenCtx.__field_set_fn_ret_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_fn_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41
  %fn_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %fn_type_names
}

define i64 @CodegenCtx.__field_set_fn_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_fn_type_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42
  %fn_type_values = load i64, ptr %f.ptr, align 8
  ret i64 %fn_type_values
}

define i64 @CodegenCtx.__field_set_fn_type_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_trait_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43
  %trait_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %trait_type_names
}

define i64 @CodegenCtx.__field_set_trait_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_trait_method_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44
  %trait_method_names = load i64, ptr %f.ptr, align 8
  ret i64 %trait_method_names
}

define i64 @CodegenCtx.__field_set_trait_method_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_trait_method_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45
  %trait_method_counts = load i64, ptr %f.ptr, align 8
  ret i64 %trait_method_counts
}

define i64 @CodegenCtx.__field_set_trait_method_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_defer_fn_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46
  %defer_fn_values = load i64, ptr %f.ptr, align 8
  ret i64 %defer_fn_values
}

define i64 @CodegenCtx.__field_set_defer_fn_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_defer_arg_allocas(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47
  %defer_arg_allocas = load i64, ptr %f.ptr, align 8
  ret i64 %defer_arg_allocas
}

define i64 @CodegenCtx.__field_set_defer_arg_allocas(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_defer_arg_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48
  %defer_arg_counts = load i64, ptr %f.ptr, align 8
  ret i64 %defer_arg_counts
}

define i64 @CodegenCtx.__field_set_defer_arg_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_defer_is_errdefer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49
  %defer_is_errdefer = load i64, ptr %f.ptr, align 8
  ret i64 %defer_is_errdefer
}

define i64 @CodegenCtx.__field_set_defer_is_errdefer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50
  %di_builder = load i64, ptr %f.ptr, align 8
  ret i64 %di_builder
}

define i64 @CodegenCtx.__field_set_di_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51
  %di_file = load i64, ptr %f.ptr, align 8
  ret i64 %di_file
}

define i64 @CodegenCtx.__field_set_di_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_compile_unit(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52
  %di_compile_unit = load i64, ptr %f.ptr, align 8
  ret i64 %di_compile_unit
}

define i64 @CodegenCtx.__field_set_di_compile_unit(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_scope(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53
  %di_scope = load i64, ptr %f.ptr, align 8
  ret i64 %di_scope
}

define i64 @CodegenCtx.__field_set_di_scope(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_enable_debug(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54
  %enable_debug = load i64, ptr %f.ptr, align 8
  ret i64 %enable_debug
}

define i64 @CodegenCtx.__field_set_enable_debug(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_finalized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55
  %di_finalized = load i64, ptr %f.ptr, align 8
  ret i64 %di_finalized
}

define i64 @CodegenCtx.__field_set_di_finalized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_type_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56
  %di_type_i64 = load i64, ptr %f.ptr, align 8
  ret i64 %di_type_i64
}

define i64 @CodegenCtx.__field_set_di_type_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_type_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57
  %di_type_f64 = load i64, ptr %f.ptr, align 8
  ret i64 %di_type_f64
}

define i64 @CodegenCtx.__field_set_di_type_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_type_bool(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58
  %di_type_bool = load i64, ptr %f.ptr, align 8
  ret i64 %di_type_bool
}

define i64 @CodegenCtx.__field_set_di_type_bool(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_di_type_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59
  %di_type_ptr = load i64, ptr %f.ptr, align 8
  ret i64 %di_type_ptr
}

define i64 @CodegenCtx.__field_set_di_type_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_test_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60
  %test_mode = load i64, ptr %f.ptr, align 8
  ret i64 %test_mode
}

define i64 @CodegenCtx.__field_set_test_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_test_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61
  %test_filter = load i64, ptr %f.ptr, align 8
  ret i64 %test_filter
}

define i64 @CodegenCtx.__field_set_test_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_test_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62
  %test_names = load i64, ptr %f.ptr, align 8
  ret i64 %test_names
}

define i64 @CodegenCtx.__field_set_test_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CodegenCtx.__field_get_test_fn_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63
  %test_fn_names = load i64, ptr %f.ptr, align 8
  ret i64 %test_fn_names
}

define i64 @CodegenCtx.__field_set_test_fn_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @CodegenCtx.new(ptr %0, ptr %1) !dbg !2 {
entry:
  %name = alloca ptr, align 8
  store ptr %0, ptr %name, align 8
  %triple = alloca ptr, align 8
  store ptr %1, ptr %triple, align 8
  %call = call i64 @LLVMContextCreate(), !dbg !18
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %ctx, align 8, !dbg !18
    #dbg_declare(ptr %ctx, !6, !DIExpression(), !19)
  %name1 = load ptr, ptr %name, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !20
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %call2 = call i64 @LLVMModuleCreateWithNameInContext(ptr %a.ptr, i64 %call), !dbg !20
  %m = alloca i64, align 8, !dbg !20
  store i64 %call2, ptr %m, align 8, !dbg !20
    #dbg_declare(ptr %m, !8, !DIExpression(), !21)
  %triple3 = load ptr, ptr %triple, align 8, !dbg !22
  %v.i644 = ptrtoint ptr %triple3 to i64, !dbg !22
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !22
  %call6 = call i64 @target_setup(ptr %a.ptr5, i64 2), !dbg !22
  %tm = alloca i64, align 8, !dbg !22
  store i64 %call6, ptr %tm, align 8, !dbg !22
    #dbg_declare(ptr %tm, !9, !DIExpression(), !23)
  %triple7 = load ptr, ptr %triple, align 8, !dbg !22
  %v.i648 = ptrtoint ptr %triple7 to i64, !dbg !22
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !22
  call void @target_apply_to_module(i64 %call2, ptr %a.ptr9, i64 %call6), !dbg !22
  %call10 = call i64 @LLVMCreateBuilderInContext(i64 %call), !dbg !24
  %b = alloca i64, align 8, !dbg !24
  store i64 %call10, ptr %b, align 8, !dbg !24
    #dbg_declare(ptr %b, !10, !DIExpression(), !25)
  %call11 = call i64 @vela_di_create_builder(i64 %call2), !dbg !26
  %dib = alloca i64, align 8, !dbg !26
  store i64 %call11, ptr %dib, align 8, !dbg !26
    #dbg_declare(ptr %dib, !11, !DIExpression(), !27)
  %name12 = load ptr, ptr %name, align 8, !dbg !28
  %v.i6413 = ptrtoint ptr %name12 to i64, !dbg !28
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !28
  %call15 = call i64 @vela_di_create_file(i64 %call11, ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !28
  %dif = alloca i64, align 8, !dbg !28
  store i64 %call15, ptr %dif, align 8, !dbg !28
    #dbg_declare(ptr %dif, !12, !DIExpression(), !29)
  %call16 = call i64 @vela_di_create_compile_unit(i64 %call11, i64 %call15), !dbg !30
  %dicu = alloca i64, align 8, !dbg !30
  store i64 %call16, ptr %dicu, align 8, !dbg !30
    #dbg_declare(ptr %dicu, !13, !DIExpression(), !31)
  %call17 = call i64 @vela_di_set_file(i64 %call15), !dbg !30
  %call18 = call i64 @vela_di_set_module(i64 %call2), !dbg !30
  %call19 = call i64 @vela_di_create_basic_type(i64 %call11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), i64 64, i64 5), !dbg !32
  %dt_i64 = alloca i64, align 8, !dbg !32
  store i64 %call19, ptr %dt_i64, align 8, !dbg !32
    #dbg_declare(ptr %dt_i64, !14, !DIExpression(), !33)
  %call20 = call i64 @vela_di_create_basic_type(i64 %call11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), i64 64, i64 4), !dbg !34
  %dt_f64 = alloca i64, align 8, !dbg !34
  store i64 %call20, ptr %dt_f64, align 8, !dbg !34
    #dbg_declare(ptr %dt_f64, !15, !DIExpression(), !35)
  %call21 = call i64 @vela_di_create_basic_type(i64 %call11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), i64 8, i64 2), !dbg !36
  %dt_bool = alloca i64, align 8, !dbg !36
  store i64 %call21, ptr %dt_bool, align 8, !dbg !36
    #dbg_declare(ptr %dt_bool, !16, !DIExpression(), !37)
  %call22 = call i64 @vela_di_create_pointer_type(i64 %call11, i64 %call19, i64 64), !dbg !38
  %dt_ptr = alloca i64, align 8, !dbg !38
  store i64 %call22, ptr %dt_ptr, align 8, !dbg !38
    #dbg_declare(ptr %dt_ptr, !17, !DIExpression(), !39)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 %call, ptr %field, align 8, !dbg !40
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 %call2, ptr %field23, align 8, !dbg !40
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !40
  store i64 %call10, ptr %field24, align 8, !dbg !40
  %triple25 = load ptr, ptr %triple, align 8, !dbg !40
  %v.i6426 = ptrtoint ptr %triple25 to i64, !dbg !40
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !40
  store i64 %v.i6426, ptr %field27, align 8, !dbg !40
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !40
  store i64 %call6, ptr %field28, align 8, !dbg !40
  %call29 = call i64 @LLVMVoidTypeInContext(i64 %call), !dbg !40
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !40
  store i64 %call29, ptr %field30, align 8, !dbg !40
  %call31 = call i64 @LLVMInt1TypeInContext(i64 %call), !dbg !40
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !40
  store i64 %call31, ptr %field32, align 8, !dbg !40
  %call33 = call i64 @LLVMInt8TypeInContext(i64 %call), !dbg !40
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !40
  store i64 %call33, ptr %field34, align 8, !dbg !40
  %call35 = call i64 @LLVMInt16TypeInContext(i64 %call), !dbg !40
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !40
  store i64 %call35, ptr %field36, align 8, !dbg !40
  %call37 = call i64 @LLVMInt32TypeInContext(i64 %call), !dbg !40
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !40
  store i64 %call37, ptr %field38, align 8, !dbg !40
  %call39 = call i64 @LLVMInt64TypeInContext(i64 %call), !dbg !40
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !40
  store i64 %call39, ptr %field40, align 8, !dbg !40
  %call41 = call i64 @LLVMFloatTypeInContext(i64 %call), !dbg !40
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !40
  store i64 %call41, ptr %field42, align 8, !dbg !40
  %call43 = call i64 @LLVMDoubleTypeInContext(i64 %call), !dbg !40
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !40
  store i64 %call43, ptr %field44, align 8, !dbg !40
  %call45 = call i64 @LLVMPointerTypeInContext(i64 %call, i64 0), !dbg !40
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !40
  store i64 %call45, ptr %field46, align 8, !dbg !40
  %call47 = call i64 @List.new(), !dbg !40
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !40
  store i64 %call47, ptr %field48, align 8, !dbg !40
  %call49 = call i64 @List.new(), !dbg !40
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !40
  store i64 %call49, ptr %field50, align 8, !dbg !40
  %call51 = call i64 @List.new(), !dbg !40
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !40
  store i64 %call51, ptr %field52, align 8, !dbg !40
  %call53 = call i64 @List.new(), !dbg !40
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !40
  store i64 %call53, ptr %field54, align 8, !dbg !40
  %call55 = call i64 @List.new(), !dbg !40
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !40
  store i64 %call55, ptr %field56, align 8, !dbg !40
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !40
  store i64 0, ptr %field57, align 8, !dbg !40
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !40
  store i64 0, ptr %field58, align 8, !dbg !40
  %call59 = call i64 @List.new(), !dbg !40
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !40
  store i64 %call59, ptr %field60, align 8, !dbg !40
  %call61 = call i64 @List.new(), !dbg !40
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !40
  store i64 %call61, ptr %field62, align 8, !dbg !40
  %call63 = call i64 @List.new(), !dbg !40
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !40
  store i64 %call63, ptr %field64, align 8, !dbg !40
  %call65 = call i64 @List.new(), !dbg !40
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !40
  store i64 %call65, ptr %field66, align 8, !dbg !40
  %call67 = call i64 @List.new(), !dbg !40
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !40
  store i64 %call67, ptr %field68, align 8, !dbg !40
  %call69 = call i64 @List.new(), !dbg !40
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !40
  store i64 %call69, ptr %field70, align 8, !dbg !40
  %call71 = call i64 @List.new(), !dbg !40
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !40
  store i64 %call71, ptr %field72, align 8, !dbg !40
  %call73 = call i64 @List.new(), !dbg !40
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 28, !dbg !40
  store i64 %call73, ptr %field74, align 8, !dbg !40
  %call75 = call i64 @List.new(), !dbg !40
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 29, !dbg !40
  store i64 %call75, ptr %field76, align 8, !dbg !40
  %call77 = call i64 @List.new(), !dbg !40
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 30, !dbg !40
  store i64 %call77, ptr %field78, align 8, !dbg !40
  %call79 = call i64 @List.new(), !dbg !40
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 31, !dbg !40
  store i64 %call79, ptr %field80, align 8, !dbg !40
  %call81 = call i64 @List.new(), !dbg !40
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 32, !dbg !40
  store i64 %call81, ptr %field82, align 8, !dbg !40
  %call83 = call i64 @List.new(), !dbg !40
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 33, !dbg !40
  store i64 %call83, ptr %field84, align 8, !dbg !40
  %call85 = call i64 @List.new(), !dbg !40
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 34, !dbg !40
  store i64 %call85, ptr %field86, align 8, !dbg !40
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 35, !dbg !40
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field87, align 8, !dbg !40
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 36, !dbg !40
  store i64 0, ptr %field88, align 8, !dbg !40
  %call89 = call i64 @List.new(), !dbg !40
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 37, !dbg !40
  store i64 %call89, ptr %field90, align 8, !dbg !40
  %call91 = call i64 @List.new(), !dbg !40
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 38, !dbg !40
  store i64 %call91, ptr %field92, align 8, !dbg !40
  %call93 = call i64 @List.new(), !dbg !40
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 39, !dbg !40
  store i64 %call93, ptr %field94, align 8, !dbg !40
  %call95 = call i64 @List.new(), !dbg !40
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 40, !dbg !40
  store i64 %call95, ptr %field96, align 8, !dbg !40
  %call97 = call i64 @List.new(), !dbg !40
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 41, !dbg !40
  store i64 %call97, ptr %field98, align 8, !dbg !40
  %call99 = call i64 @List.new(), !dbg !40
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 42, !dbg !40
  store i64 %call99, ptr %field100, align 8, !dbg !40
  %call101 = call i64 @List.new(), !dbg !40
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 43, !dbg !40
  store i64 %call101, ptr %field102, align 8, !dbg !40
  %call103 = call i64 @List.new(), !dbg !40
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 44, !dbg !40
  store i64 %call103, ptr %field104, align 8, !dbg !40
  %call105 = call i64 @List.new(), !dbg !40
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 45, !dbg !40
  store i64 %call105, ptr %field106, align 8, !dbg !40
  %call107 = call i64 @List.new(), !dbg !40
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 46, !dbg !40
  store i64 %call107, ptr %field108, align 8, !dbg !40
  %call109 = call i64 @List.new(), !dbg !40
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 47, !dbg !40
  store i64 %call109, ptr %field110, align 8, !dbg !40
  %call111 = call i64 @List.new(), !dbg !40
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 48, !dbg !40
  store i64 %call111, ptr %field112, align 8, !dbg !40
  %call113 = call i64 @List.new(), !dbg !40
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 49, !dbg !40
  store i64 %call113, ptr %field114, align 8, !dbg !40
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 50, !dbg !40
  store i64 %call11, ptr %field115, align 8, !dbg !40
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 51, !dbg !40
  store i64 %call15, ptr %field116, align 8, !dbg !40
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 52, !dbg !40
  store i64 %call16, ptr %field117, align 8, !dbg !40
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 53, !dbg !40
  store i64 0, ptr %field118, align 8, !dbg !40
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 54, !dbg !40
  store i64 1, ptr %field119, align 8, !dbg !40
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 55, !dbg !40
  store i64 0, ptr %field120, align 8, !dbg !40
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 56, !dbg !40
  store i64 %call19, ptr %field121, align 8, !dbg !40
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 57, !dbg !40
  store i64 %call20, ptr %field122, align 8, !dbg !40
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 58, !dbg !40
  store i64 %call21, ptr %field123, align 8, !dbg !40
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 59, !dbg !40
  store i64 %call22, ptr %field124, align 8, !dbg !40
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 60, !dbg !40
  store i64 0, ptr %field125, align 8, !dbg !40
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 61, !dbg !40
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field126, align 8, !dbg !40
  %call127 = call i64 @List.new(), !dbg !40
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 62, !dbg !40
  store i64 %call127, ptr %field128, align 8, !dbg !40
  %call129 = call i64 @List.new(), !dbg !40
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 63, !dbg !40
  store i64 %call129, ptr %field130, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !40
  ret ptr %ret.ptr, !dbg !40
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define void @CodegenCtx.set_debug_loc(ptr %0, i64 %1, i64 %2) !dbg !41 {
entry:
  %self = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %self, align 8, !dbg !40
  %line = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %line, align 8, !dbg !40
  %col = alloca i64, align 8, !dbg !40
  store i64 %2, ptr %col, align 8, !dbg !40
  %self1 = load ptr, ptr %self, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !40
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !40
  %enable_debug = load i64, ptr %field, align 8, !dbg !40
  %and.l = trunc i64 %enable_debug to i1, !dbg !40
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !40

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !40
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !40
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !40
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 53, !dbg !40
  %di_scope = load i64, ptr %field5, align 8, !dbg !40
  %ne = icmp ne i64 %di_scope, 0, !dbg !40
  %ne.i64 = zext i1 %ne to i64, !dbg !40
  %and.r = trunc i64 %ne.i64 to i1, !dbg !40
  br label %and.merge, !dbg !40

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %ne.i64, %and.rhs ], !dbg !40
  %cond = trunc i64 %and to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %and.merge
  %self6 = load ptr, ptr %self, align 8, !dbg !44
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !44
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !44
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !44
  %llvm_ctx = load i64, ptr %field9, align 8, !dbg !44
  %line10 = load i64, ptr %line, align 8, !dbg !44
  %col11 = load i64, ptr %col, align 8, !dbg !44
  %self12 = load ptr, ptr %self, align 8, !dbg !44
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !44
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !44
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 53, !dbg !44
  %di_scope16 = load i64, ptr %field15, align 8, !dbg !44
  %call = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line10, i64 %col11, i64 %di_scope16), !dbg !44
  %loc = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %loc, align 8, !dbg !44
    #dbg_declare(ptr %loc, !43, !DIExpression(), !45)
  %self17 = load ptr, ptr %self, align 8, !dbg !44
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !44
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !44
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !44
  %builder = load i64, ptr %field20, align 8, !dbg !44
  %call21 = call i64 @vela_di_set_location(i64 %builder, i64 %call), !dbg !44
  br label %merge, !dbg !44

else:                                             ; preds = %and.merge
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call21, %then ], [ 0, %else ], !dbg !44
  ret void, !dbg !44
}

define void @CodegenCtx.clear_debug_loc(ptr %0) !dbg !46 {
entry:
  %self = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %self, align 8, !dbg !44
  %self1 = load ptr, ptr %self, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !44
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !44
  %enable_debug = load i64, ptr %field, align 8, !dbg !44
  %cond = trunc i64 %enable_debug to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !44
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !44
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !44
  %builder = load i64, ptr %field5, align 8, !dbg !44
  %call = call i64 @vela_di_clear_location(i64 %builder), !dbg !44
  br label %merge, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !44
  ret void, !dbg !44
}

define void @CodegenCtx.emit_var_debug(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !47 {
entry:
  %self = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %self, align 8, !dbg !44
  %name = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %name, align 8, !dbg !44
  %alloca = alloca i64, align 8, !dbg !44
  store i64 %2, ptr %alloca, align 8, !dbg !44
  %line = alloca i64, align 8, !dbg !44
  store i64 %3, ptr %line, align 8, !dbg !44
  %self1 = load ptr, ptr %self, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !44
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !44
  %enable_debug = load i64, ptr %field, align 8, !dbg !44
  %not.cmp = icmp eq i64 %enable_debug, 0, !dbg !44
  %not = zext i1 %not.cmp to i64, !dbg !44
  %cond = trunc i64 %not to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret void, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !52
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !52
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !52
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 53, !dbg !52
  %di_scope = load i64, ptr %field5, align 8, !dbg !52
  %eq = icmp eq i64 %di_scope, 0, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond6, label %then7, label %else8, !dbg !52

then7:                                            ; preds = %merge
  ret void, !dbg !53

else8:                                            ; preds = %merge
  br label %merge9, !dbg !53

merge9:                                           ; preds = %else8
  %self10 = load ptr, ptr %self, align 8, !dbg !54
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !54
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !54
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !54
  %di_builder = load i64, ptr %field13, align 8, !dbg !54
  %self14 = load ptr, ptr %self, align 8, !dbg !54
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !54
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !54
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 53, !dbg !54
  %di_scope18 = load i64, ptr %field17, align 8, !dbg !54
  %name19 = load ptr, ptr %name, align 8, !dbg !54
  %v.i6420 = ptrtoint ptr %name19 to i64, !dbg !54
  %self21 = load ptr, ptr %self, align 8, !dbg !54
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !54
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !54
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 56, !dbg !54
  %di_type_i64 = load i64, ptr %field24, align 8, !dbg !54
  %line25 = load i64, ptr %line, align 8, !dbg !54
  %a.ptr = inttoptr i64 %v.i6420 to ptr, !dbg !54
  %call = call i64 @vela_di_create_auto_variable(i64 %di_builder, i64 %di_scope18, ptr %a.ptr, i64 %di_type_i64, i64 %line25), !dbg !54
  %di_var = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %di_var, align 8, !dbg !54
    #dbg_declare(ptr %di_var, !49, !DIExpression(), !55)
  %eq26 = icmp eq i64 %call, 0, !dbg !54
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !54
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !54
  br i1 %cond28, label %then29, label %else30, !dbg !54

then29:                                           ; preds = %merge9
  ret void, !dbg !56

else30:                                           ; preds = %merge9
  br label %merge31, !dbg !56

merge31:                                          ; preds = %else30
  %self32 = load ptr, ptr %self, align 8, !dbg !57
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !57
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !57
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !57
  %llvm_ctx = load i64, ptr %field35, align 8, !dbg !57
  %line36 = load i64, ptr %line, align 8, !dbg !57
  %self37 = load ptr, ptr %self, align 8, !dbg !57
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !57
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !57
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 53, !dbg !57
  %di_scope41 = load i64, ptr %field40, align 8, !dbg !57
  %call42 = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line36, i64 0, i64 %di_scope41), !dbg !57
  %loc = alloca i64, align 8, !dbg !57
  store i64 %call42, ptr %loc, align 8, !dbg !57
    #dbg_declare(ptr %loc, !50, !DIExpression(), !58)
  %self43 = load ptr, ptr %self, align 8, !dbg !59
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !59
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !59
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !59
  %builder = load i64, ptr %field46, align 8, !dbg !59
  %call47 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !59
  %bb = alloca i64, align 8, !dbg !59
  store i64 %call47, ptr %bb, align 8, !dbg !59
    #dbg_declare(ptr %bb, !51, !DIExpression(), !60)
  %self48 = load ptr, ptr %self, align 8, !dbg !59
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !59
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !59
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 50, !dbg !59
  %di_builder52 = load i64, ptr %field51, align 8, !dbg !59
  %alloca53 = load i64, ptr %alloca, align 8, !dbg !59
  %call54 = call i64 @vela_di_insert_declare(i64 %di_builder52, i64 %alloca53, i64 %call, i64 %call42, i64 %call47), !dbg !59
  ret void, !dbg !59
}

define void @CodegenCtx.finalize_debug(ptr %0) !dbg !61 {
entry:
  %self = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %self, align 8, !dbg !59
  %self1 = load ptr, ptr %self, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !59
  %enable_debug = load i64, ptr %field, align 8, !dbg !59
  %and.l = trunc i64 %enable_debug to i1, !dbg !59
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !59

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !59
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !59
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 55, !dbg !59
  %di_finalized = load i64, ptr %field5, align 8, !dbg !59
  %not.cmp = icmp eq i64 %di_finalized, 0, !dbg !59
  %not = zext i1 %not.cmp to i64, !dbg !59
  %and.r = trunc i64 %not to i1, !dbg !59
  br label %and.merge, !dbg !59

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not, %and.rhs ], !dbg !59
  %cond = trunc i64 %and to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %and.merge
  %self6 = load ptr, ptr %self, align 8, !dbg !59
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !59
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !59
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 50, !dbg !59
  %di_builder = load i64, ptr %field9, align 8, !dbg !59
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !59
  %self10 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !62
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !62
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 55, !dbg !62
  store i64 1, ptr %field13, align 8, !dbg !62
  br label %merge, !dbg !62

else:                                             ; preds = %and.merge
  br label %merge, !dbg !62

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !62
  ret void, !dbg !62
}

define void @CodegenCtx.dispose(ptr %0) !dbg !63 {
entry:
  %self = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %self, align 8, !dbg !62
  %self1 = load ptr, ptr %self, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !62
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !62
  %enable_debug = load i64, ptr %field, align 8, !dbg !62
  %cond = trunc i64 %enable_debug to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !62
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !62
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 55, !dbg !62
  %di_finalized = load i64, ptr %field5, align 8, !dbg !62
  %not.cmp = icmp eq i64 %di_finalized, 0, !dbg !62
  %not = zext i1 %not.cmp to i64, !dbg !62
  %cond6 = trunc i64 %not to i1, !dbg !62
  br i1 %cond6, label %then7, label %else8, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else, %merge9
  %ifval20 = phi i64 [ %call19, %merge9 ], [ 0, %else ], !dbg !62
  %self21 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !62
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !62
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !62
  %builder = load i64, ptr %field24, align 8, !dbg !62
  call void @LLVMDisposeBuilder(i64 %builder), !dbg !62
  %self25 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !62
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !62
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !62
  %module = load i64, ptr %field28, align 8, !dbg !62
  call void @LLVMDisposeModule(i64 %module), !dbg !62
  %self29 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6430 = ptrtoint ptr %self29 to i64, !dbg !62
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !62
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !62
  %target_machine = load i64, ptr %field32, align 8, !dbg !62
  %ne = icmp ne i64 %target_machine, 0, !dbg !62
  %ne.i64 = zext i1 %ne to i64, !dbg !62
  %cond33 = trunc i64 %ne.i64 to i1, !dbg !62
  br i1 %cond33, label %then34, label %else35, !dbg !62

then7:                                            ; preds = %then
  %self10 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !62
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !62
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !62
  %di_builder = load i64, ptr %field13, align 8, !dbg !62
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !62
  br label %merge9, !dbg !62

else8:                                            ; preds = %then
  br label %merge9, !dbg !62

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %call, %then7 ], [ 0, %else8 ], !dbg !62
  %self14 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !62
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !62
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 50, !dbg !62
  %di_builder18 = load i64, ptr %field17, align 8, !dbg !62
  %call19 = call i64 @vela_di_dispose(i64 %di_builder18), !dbg !62
  br label %merge, !dbg !62

then34:                                           ; preds = %merge
  %self37 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !62
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !62
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !62
  %target_machine41 = load i64, ptr %field40, align 8, !dbg !62
  call void @dispose_target_machine(i64 %target_machine41), !dbg !62
  br label %merge36, !dbg !62

else35:                                           ; preds = %merge
  br label %merge36, !dbg !62

merge36:                                          ; preds = %else35, %then34
  %ifval42 = phi i64 [ 0, %then34 ], [ 0, %else35 ], !dbg !62
  %self43 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !62
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !62
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !62
  %llvm_ctx = load i64, ptr %field46, align 8, !dbg !62
  call void @LLVMContextDispose(i64 %llvm_ctx), !dbg !62
  ret void, !dbg !62
}

define i64 @CodegenCtx.get_module(ptr %0) !dbg !64 {
entry:
  %self = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %self, align 8, !dbg !62
  %self1 = load ptr, ptr %self, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !65
  %module = load i64, ptr %field, align 8, !dbg !65
  ret i64 %module, !dbg !65
}

define i64 @CodegenCtx.get_target_machine(ptr %0) !dbg !66 {
entry:
  %self = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %self, align 8, !dbg !65
  %self1 = load ptr, ptr %self, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !67
  %target_machine = load i64, ptr %field, align 8, !dbg !67
  ret i64 %target_machine, !dbg !67
}

define i64 @CodegenCtx.get_context(ptr %0) !dbg !68 {
entry:
  %self = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %self, align 8, !dbg !67
  %self1 = load ptr, ptr %self, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !69
  %llvm_ctx = load i64, ptr %field, align 8, !dbg !69
  ret i64 %llvm_ctx, !dbg !69
}

define i64 @CodegenCtx.get_builder(ptr %0) !dbg !70 {
entry:
  %self = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %self, align 8, !dbg !69
  %self1 = load ptr, ptr %self, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !71
  %builder = load i64, ptr %field, align 8, !dbg !71
  ret i64 %builder, !dbg !71
}

define i64 @CodegenCtx.print_ir(ptr %0) !dbg !72 {
entry:
  %self = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %self, align 8, !dbg !71
  %self1 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %module = load i64, ptr %field, align 8, !dbg !73
  %call = call i64 @LLVMPrintModuleToString(i64 %module), !dbg !73
  ret i64 %call, !dbg !73
}

define i1 @CodegenCtx.verify(ptr %0) !dbg !74 {
entry:
  %self = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %self, align 8, !dbg !73
  %self1 = load ptr, ptr %self, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %module = load i64, ptr %field, align 8, !dbg !77
  %call = call i64 @LLVMVerifyModule(i64 %module, i64 2, i64 0), !dbg !77
  %result = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %result, align 8, !dbg !77
    #dbg_declare(ptr %result, !76, !DIExpression(), !78)
  %eq = icmp eq i64 %call, 0, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !79
  ret i1 %r.i1, !dbg !79
}

define void @CodegenCtx.push_scope(ptr %0) !dbg !80 {
entry:
  %self = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %self, align 8, !dbg !79
  %self1 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19, !dbg !81
  %scope_depth = load i64, ptr %field, align 8, !dbg !81
  %add = add i64 %scope_depth, 1, !dbg !81
  %self2 = load ptr, ptr %self, align 8, !dbg !81
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !81
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !81
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 19, !dbg !81
  store i64 %add, ptr %field5, align 8, !dbg !81
  ret void, !dbg !81
}

define void @CodegenCtx.pop_scope(ptr %0) !dbg !82 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %i = alloca i64, align 8, !dbg !85
  %self1 = load ptr, ptr %self, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !85
  %sym_names = load i64, ptr %field, align 8, !dbg !85
  %call = call i64 @List.len(i64 %sym_names), !dbg !85
  store i64 %call, ptr %i, align 8, !dbg !85
    #dbg_declare(ptr %i, !84, !DIExpression(), !86)
  br label %while.cond, !dbg !87

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !87
  %gt = icmp sgt i64 %i2, 0, !dbg !87
  %gt.i64 = zext i1 %gt to i64, !dbg !87
  %cond = trunc i64 %gt.i64 to i1, !dbg !87
  br i1 %cond, label %while.body, label %while.end, !dbg !87

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !88
  %sub = sub i64 %i3, 1, !dbg !88
  store i64 %sub, ptr %i, align 8, !dbg !88
  %self4 = load ptr, ptr %self, align 8, !dbg !88
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !88
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !88
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 17, !dbg !88
  %sym_depth = load i64, ptr %field7, align 8, !dbg !88
  %i8 = load i64, ptr %i, align 8, !dbg !88
  %idx = call i64 @List.__index(i64 %sym_depth, i64 %i8), !dbg !88
  %self9 = load ptr, ptr %self, align 8, !dbg !88
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !88
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !88
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 19, !dbg !88
  %scope_depth = load i64, ptr %field12, align 8, !dbg !88
  %eq = icmp eq i64 %idx, %scope_depth, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond13, label %then, label %else, !dbg !88

while.end:                                        ; preds = %while.cond
  %self74 = load ptr, ptr %self, align 8, !dbg !89
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !89
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !89
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 19, !dbg !89
  %scope_depth78 = load i64, ptr %field77, align 8, !dbg !89
  %sub79 = sub i64 %scope_depth78, 1, !dbg !89
  %self80 = load ptr, ptr %self, align 8, !dbg !89
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !89
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !89
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 19, !dbg !89
  store i64 %sub79, ptr %field83, align 8, !dbg !89
  ret void, !dbg !89

then:                                             ; preds = %while.body
  %self14 = load ptr, ptr %self, align 8, !dbg !90
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !90
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !90
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 14, !dbg !90
  %sym_names18 = load i64, ptr %field17, align 8, !dbg !90
  %i19 = load i64, ptr %i, align 8, !dbg !90
  %a.ptr = inttoptr i64 %sym_names18 to ptr, !dbg !90
  %call20 = call ptr @list_remove_at_str(ptr %a.ptr, i64 %i19), !dbg !90
  %r.i64 = ptrtoint ptr %call20 to i64, !dbg !90
  %self21 = load ptr, ptr %self, align 8, !dbg !90
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !90
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !90
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 14, !dbg !90
  store i64 %r.i64, ptr %field24, align 8, !dbg !90
  %self25 = load ptr, ptr %self, align 8, !dbg !91
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !91
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !91
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 15, !dbg !91
  %sym_values = load i64, ptr %field28, align 8, !dbg !91
  %i29 = load i64, ptr %i, align 8, !dbg !91
  %a.ptr30 = inttoptr i64 %sym_values to ptr, !dbg !91
  %call31 = call ptr @list_remove_at_u64(ptr %a.ptr30, i64 %i29), !dbg !91
  %r.i6432 = ptrtoint ptr %call31 to i64, !dbg !91
  %self33 = load ptr, ptr %self, align 8, !dbg !91
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !91
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !91
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 15, !dbg !91
  store i64 %r.i6432, ptr %field36, align 8, !dbg !91
  %self37 = load ptr, ptr %self, align 8, !dbg !92
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !92
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !92
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !92
  %sym_is_alloca = load i64, ptr %field40, align 8, !dbg !92
  %i41 = load i64, ptr %i, align 8, !dbg !92
  %a.ptr42 = inttoptr i64 %sym_is_alloca to ptr, !dbg !92
  %call43 = call ptr @list_remove_at_bool(ptr %a.ptr42, i64 %i41), !dbg !92
  %r.i6444 = ptrtoint ptr %call43 to i64, !dbg !92
  %self45 = load ptr, ptr %self, align 8, !dbg !92
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !92
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !92
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 16, !dbg !92
  store i64 %r.i6444, ptr %field48, align 8, !dbg !92
  %self49 = load ptr, ptr %self, align 8, !dbg !93
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !93
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !93
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 17, !dbg !93
  %sym_depth53 = load i64, ptr %field52, align 8, !dbg !93
  %i54 = load i64, ptr %i, align 8, !dbg !93
  %a.ptr55 = inttoptr i64 %sym_depth53 to ptr, !dbg !93
  %call56 = call ptr @list_remove_at_u64(ptr %a.ptr55, i64 %i54), !dbg !93
  %r.i6457 = ptrtoint ptr %call56 to i64, !dbg !93
  %self58 = load ptr, ptr %self, align 8, !dbg !93
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !93
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !93
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 17, !dbg !93
  store i64 %r.i6457, ptr %field61, align 8, !dbg !93
  %self62 = load ptr, ptr %self, align 8, !dbg !94
  %v.i6463 = ptrtoint ptr %self62 to i64, !dbg !94
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !94
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 18, !dbg !94
  %sym_types = load i64, ptr %field65, align 8, !dbg !94
  %i66 = load i64, ptr %i, align 8, !dbg !94
  %a.ptr67 = inttoptr i64 %sym_types to ptr, !dbg !94
  %call68 = call ptr @list_remove_at_str(ptr %a.ptr67, i64 %i66), !dbg !94
  %r.i6469 = ptrtoint ptr %call68 to i64, !dbg !94
  %self70 = load ptr, ptr %self, align 8, !dbg !94
  %v.i6471 = ptrtoint ptr %self70 to i64, !dbg !94
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !94
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 18, !dbg !94
  store i64 %r.i6469, ptr %field73, align 8, !dbg !94
  br label %merge, !dbg !94

else:                                             ; preds = %while.body
  br label %merge, !dbg !94

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i6469, %then ], [ 0, %else ], !dbg !94
  br label %while.cond, !dbg !94
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @list_remove_at_str(ptr, i64)

declare ptr @list_remove_at_u64(ptr, i64)

declare ptr @list_remove_at_bool(ptr, i64)

define void @CodegenCtx.push_loop(ptr %0, i64 %1, i64 %2) !dbg !95 {
entry:
  %self = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %self, align 8, !dbg !89
  %break_bb = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %break_bb, align 8, !dbg !89
  %cont_bb = alloca i64, align 8, !dbg !89
  store i64 %2, ptr %cont_bb, align 8, !dbg !89
  %self1 = load ptr, ptr %self, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !89
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !89
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !89
  %break_bb2 = load i64, ptr %break_bb, align 8, !dbg !89
  %call = call i64 @List.push(i64 %loop_break_bbs, i64 %break_bb2), !dbg !89
  %self3 = load ptr, ptr %self, align 8, !dbg !89
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !89
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !89
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 38, !dbg !89
  %loop_cont_bbs = load i64, ptr %field6, align 8, !dbg !89
  %cont_bb7 = load i64, ptr %cont_bb, align 8, !dbg !89
  %call8 = call i64 @List.push(i64 %loop_cont_bbs, i64 %cont_bb7), !dbg !89
  ret void, !dbg !89
}

declare i64 @List.push(i64, i64)

define void @CodegenCtx.pop_loop(ptr %0) !dbg !96 {
entry:
  %self = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %self, align 8, !dbg !89
  %self1 = load ptr, ptr %self, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !99
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !99
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !99
  %n = alloca i64, align 8, !dbg !99
  store i64 %call, ptr %n, align 8, !dbg !99
    #dbg_declare(ptr %n, !98, !DIExpression(), !100)
  %gt = icmp sgt i64 %call, 0, !dbg !99
  %gt.i64 = zext i1 %gt to i64, !dbg !99
  %cond = trunc i64 %gt.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !101
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !101
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !101
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 37, !dbg !101
  %loop_break_bbs6 = load i64, ptr %field5, align 8, !dbg !101
  %sub = sub i64 %call, 1, !dbg !101
  %a.ptr = inttoptr i64 %loop_break_bbs6 to ptr, !dbg !101
  %call7 = call ptr @list_remove_at_u64(ptr %a.ptr, i64 %sub), !dbg !101
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !101
  %self8 = load ptr, ptr %self, align 8, !dbg !101
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !101
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !101
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 37, !dbg !101
  store i64 %r.i64, ptr %field11, align 8, !dbg !101
  %self12 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !102
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !102
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 38, !dbg !102
  %loop_cont_bbs = load i64, ptr %field15, align 8, !dbg !102
  %sub16 = sub i64 %call, 1, !dbg !102
  %a.ptr17 = inttoptr i64 %loop_cont_bbs to ptr, !dbg !102
  %call18 = call ptr @list_remove_at_u64(ptr %a.ptr17, i64 %sub16), !dbg !102
  %r.i6419 = ptrtoint ptr %call18 to i64, !dbg !102
  %self20 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !102
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !102
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 38, !dbg !102
  store i64 %r.i6419, ptr %field23, align 8, !dbg !102
  br label %merge, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i6419, %then ], [ 0, %else ], !dbg !102
  ret void, !dbg !102
}

define i64 @CodegenCtx.loop_break_bb(ptr %0) !dbg !103 {
entry:
  %self = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %self, align 8, !dbg !102
  %self1 = load ptr, ptr %self, align 8, !dbg !106
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !106
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !106
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !106
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !106
  %n = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %n, align 8, !dbg !106
    #dbg_declare(ptr %n, !105, !DIExpression(), !107)
  %eq = icmp eq i64 %call, 0, !dbg !106
  %eq.i64 = zext i1 %eq to i64, !dbg !106
  %cond = trunc i64 %eq.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  ret i64 0, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !109
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !109
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !109
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 37, !dbg !109
  %loop_break_bbs6 = load i64, ptr %field5, align 8, !dbg !109
  %sub = sub i64 %call, 1, !dbg !109
  %idx = call i64 @List.__index(i64 %loop_break_bbs6, i64 %sub), !dbg !109
  ret i64 %idx, !dbg !109
}

define i64 @CodegenCtx.loop_cont_bb(ptr %0) !dbg !110 {
entry:
  %self = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %self, align 8, !dbg !109
  %self1 = load ptr, ptr %self, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !113
  %loop_cont_bbs = load i64, ptr %field, align 8, !dbg !113
  %call = call i64 @List.len(i64 %loop_cont_bbs), !dbg !113
  %n = alloca i64, align 8, !dbg !113
  store i64 %call, ptr %n, align 8, !dbg !113
    #dbg_declare(ptr %n, !112, !DIExpression(), !114)
  %eq = icmp eq i64 %call, 0, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %cond = trunc i64 %eq.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i64 0, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !116
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !116
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !116
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 38, !dbg !116
  %loop_cont_bbs6 = load i64, ptr %field5, align 8, !dbg !116
  %sub = sub i64 %call, 1, !dbg !116
  %idx = call i64 @List.__index(i64 %loop_cont_bbs6, i64 %sub), !dbg !116
  ret i64 %idx, !dbg !116
}

define void @CodegenCtx.define_sym(ptr %0, ptr %1, i64 %2, i1 %3) !dbg !117 {
entry:
  %self = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %self, align 8, !dbg !116
  %name = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %name, align 8, !dbg !116
  %val = alloca i64, align 8, !dbg !116
  store i64 %2, ptr %val, align 8, !dbg !116
  %is_alloca = alloca i64, align 8, !dbg !116
  %p.i64 = zext i1 %3 to i64, !dbg !116
  store i64 %p.i64, ptr %is_alloca, align 8, !dbg !116
  %self1 = load ptr, ptr %self, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !116
  %sym_names = load i64, ptr %field, align 8, !dbg !116
  %name2 = load ptr, ptr %name, align 8, !dbg !116
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !116
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !116
  %self4 = load ptr, ptr %self, align 8, !dbg !116
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !116
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !116
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !116
  %sym_values = load i64, ptr %field7, align 8, !dbg !116
  %val8 = load i64, ptr %val, align 8, !dbg !116
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !116
  %self10 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !116
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !116
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !116
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !116
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !116
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !116
  %self16 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !116
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !116
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !116
  %sym_depth = load i64, ptr %field19, align 8, !dbg !116
  %self20 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !116
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !116
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 19, !dbg !116
  %scope_depth = load i64, ptr %field23, align 8, !dbg !116
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !116
  %self25 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !116
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !116
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !116
  %sym_types = load i64, ptr %field28, align 8, !dbg !116
  %call29 = call i64 @List.push(i64 %sym_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !116
  ret void, !dbg !116
}

define void @CodegenCtx.define_sym_typed(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) !dbg !118 {
entry:
  %self = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %self, align 8, !dbg !116
  %name = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %name, align 8, !dbg !116
  %val = alloca i64, align 8, !dbg !116
  store i64 %2, ptr %val, align 8, !dbg !116
  %is_alloca = alloca i64, align 8, !dbg !116
  %p.i64 = zext i1 %3 to i64, !dbg !116
  store i64 %p.i64, ptr %is_alloca, align 8, !dbg !116
  %type_name = alloca ptr, align 8, !dbg !116
  store ptr %4, ptr %type_name, align 8, !dbg !116
  %self1 = load ptr, ptr %self, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !116
  %sym_names = load i64, ptr %field, align 8, !dbg !116
  %name2 = load ptr, ptr %name, align 8, !dbg !116
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !116
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !116
  %self4 = load ptr, ptr %self, align 8, !dbg !116
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !116
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !116
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !116
  %sym_values = load i64, ptr %field7, align 8, !dbg !116
  %val8 = load i64, ptr %val, align 8, !dbg !116
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !116
  %self10 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !116
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !116
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !116
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !116
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !116
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !116
  %self16 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !116
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !116
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !116
  %sym_depth = load i64, ptr %field19, align 8, !dbg !116
  %self20 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !116
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !116
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 19, !dbg !116
  %scope_depth = load i64, ptr %field23, align 8, !dbg !116
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !116
  %self25 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !116
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !116
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !116
  %sym_types = load i64, ptr %field28, align 8, !dbg !116
  %type_name29 = load ptr, ptr %type_name, align 8, !dbg !116
  %v.i6430 = ptrtoint ptr %type_name29 to i64, !dbg !116
  %call31 = call i64 @List.push(i64 %sym_types, i64 %v.i6430), !dbg !116
  ret void, !dbg !116
}

define i64 @CodegenCtx.lookup_sym(ptr %0, ptr %1) !dbg !119 {
entry:
  %self = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %self, align 8, !dbg !116
  %name = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %name, align 8, !dbg !116
  %i = alloca i64, align 8, !dbg !122
  %self1 = load ptr, ptr %self, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !122
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !122
  %sym_names = load i64, ptr %field, align 8, !dbg !122
  %call = call i64 @List.len(i64 %sym_names), !dbg !122
  store i64 %call, ptr %i, align 8, !dbg !122
    #dbg_declare(ptr %i, !121, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !124
  %gt = icmp sgt i64 %i2, 0, !dbg !124
  %gt.i64 = zext i1 %gt to i64, !dbg !124
  %cond = trunc i64 %gt.i64 to i1, !dbg !124
  br i1 %cond, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !125
  %sub = sub i64 %i3, 1, !dbg !125
  store i64 %sub, ptr %i, align 8, !dbg !125
  %self4 = load ptr, ptr %self, align 8, !dbg !125
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !125
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !125
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !125
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !125
  %i9 = load i64, ptr %i, align 8, !dbg !125
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !125
  %name10 = load ptr, ptr %name, align 8, !dbg !125
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !125
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !125
  %cond12 = trunc i64 %streq to i1, !dbg !125
  br i1 %cond12, label %then, label %else, !dbg !125

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !126

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !127
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !127
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !127
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 15, !dbg !127
  %sym_values = load i64, ptr %field16, align 8, !dbg !127
  %i17 = load i64, ptr %i, align 8, !dbg !127
  %idx18 = call i64 @List.__index(i64 %sym_values, i64 %i17), !dbg !127
  ret i64 %idx18, !dbg !127

else:                                             ; preds = %while.body
  br label %merge, !dbg !127

merge:                                            ; preds = %else
  br label %while.cond, !dbg !127
}

define i1 @CodegenCtx.sym_needs_load(ptr %0, ptr %1) !dbg !128 {
entry:
  %self = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %self, align 8, !dbg !126
  %name = alloca ptr, align 8, !dbg !126
  store ptr %1, ptr %name, align 8, !dbg !126
  %i = alloca i64, align 8, !dbg !131
  %self1 = load ptr, ptr %self, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !131
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !131
  %sym_names = load i64, ptr %field, align 8, !dbg !131
  %call = call i64 @List.len(i64 %sym_names), !dbg !131
  store i64 %call, ptr %i, align 8, !dbg !131
    #dbg_declare(ptr %i, !130, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !133
  %gt = icmp sgt i64 %i2, 0, !dbg !133
  %gt.i64 = zext i1 %gt to i64, !dbg !133
  %cond = trunc i64 %gt.i64 to i1, !dbg !133
  br i1 %cond, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !134
  %sub = sub i64 %i3, 1, !dbg !134
  store i64 %sub, ptr %i, align 8, !dbg !134
  %self4 = load ptr, ptr %self, align 8, !dbg !134
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !134
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !134
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !134
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !134
  %i9 = load i64, ptr %i, align 8, !dbg !134
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !134
  %name10 = load ptr, ptr %name, align 8, !dbg !134
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !134
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !134
  %cond12 = trunc i64 %streq to i1, !dbg !134
  br i1 %cond12, label %then, label %else, !dbg !134

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !135

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !136
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !136
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !136
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 16, !dbg !136
  %sym_is_alloca = load i64, ptr %field16, align 8, !dbg !136
  %i17 = load i64, ptr %i, align 8, !dbg !136
  %idx18 = call i64 @List.__index(i64 %sym_is_alloca, i64 %i17), !dbg !136
  %r.i1 = trunc i64 %idx18 to i1, !dbg !136
  ret i1 %r.i1, !dbg !136

else:                                             ; preds = %while.body
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  br label %while.cond, !dbg !136
}

define ptr @CodegenCtx.lookup_sym_type(ptr %0, ptr %1) !dbg !137 {
entry:
  %self = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %self, align 8, !dbg !135
  %name = alloca ptr, align 8, !dbg !135
  store ptr %1, ptr %name, align 8, !dbg !135
  %i = alloca i64, align 8, !dbg !140
  %self1 = load ptr, ptr %self, align 8, !dbg !140
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !140
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !140
  %sym_names = load i64, ptr %field, align 8, !dbg !140
  %call = call i64 @List.len(i64 %sym_names), !dbg !140
  store i64 %call, ptr %i, align 8, !dbg !140
    #dbg_declare(ptr %i, !139, !DIExpression(), !141)
  br label %while.cond, !dbg !142

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !142
  %gt = icmp sgt i64 %i2, 0, !dbg !142
  %gt.i64 = zext i1 %gt to i64, !dbg !142
  %cond = trunc i64 %gt.i64 to i1, !dbg !142
  br i1 %cond, label %while.body, label %while.end, !dbg !142

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !143
  %sub = sub i64 %i3, 1, !dbg !143
  store i64 %sub, ptr %i, align 8, !dbg !143
  %self4 = load ptr, ptr %self, align 8, !dbg !143
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !143
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !143
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !143
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !143
  %i9 = load i64, ptr %i, align 8, !dbg !143
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !143
  %name10 = load ptr, ptr %name, align 8, !dbg !143
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !143
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !143
  %cond12 = trunc i64 %streq to i1, !dbg !143
  br i1 %cond12, label %then, label %else, !dbg !143

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !144

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !145
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !145
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !145
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 18, !dbg !145
  %sym_types = load i64, ptr %field16, align 8, !dbg !145
  %i17 = load i64, ptr %i, align 8, !dbg !145
  %idx18 = call i64 @List.__index(i64 %sym_types, i64 %i17), !dbg !145
  %ret.ptr = inttoptr i64 %idx18 to ptr, !dbg !145
  ret ptr %ret.ptr, !dbg !145

else:                                             ; preds = %while.body
  br label %merge, !dbg !145

merge:                                            ; preds = %else
  br label %while.cond, !dbg !145
}

define void @CodegenCtx.register_fn_ret_type(ptr %0, ptr %1, ptr %2) !dbg !146 {
entry:
  %self = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %self, align 8, !dbg !144
  %name = alloca ptr, align 8, !dbg !144
  store ptr %1, ptr %name, align 8, !dbg !144
  %ret_type = alloca ptr, align 8, !dbg !144
  store ptr %2, ptr %ret_type, align 8, !dbg !144
  %self1 = load ptr, ptr %self, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !144
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !144
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !144
  %name2 = load ptr, ptr %name, align 8, !dbg !144
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !144
  %call = call i64 @List.push(i64 %fn_ret_names, i64 %v.i643), !dbg !144
  %self4 = load ptr, ptr %self, align 8, !dbg !144
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !144
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !144
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 40, !dbg !144
  %fn_ret_types = load i64, ptr %field7, align 8, !dbg !144
  %ret_type8 = load ptr, ptr %ret_type, align 8, !dbg !144
  %v.i649 = ptrtoint ptr %ret_type8 to i64, !dbg !144
  %call10 = call i64 @List.push(i64 %fn_ret_types, i64 %v.i649), !dbg !144
  ret void, !dbg !144
}

define ptr @CodegenCtx.lookup_fn_ret_type(ptr %0, ptr %1) !dbg !147 {
entry:
  %self = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %self, align 8, !dbg !144
  %name = alloca ptr, align 8, !dbg !144
  store ptr %1, ptr %name, align 8, !dbg !144
  %i = alloca i64, align 8, !dbg !150
  %self1 = load ptr, ptr %self, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !150
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !150
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !150
  %call = call i64 @List.len(i64 %fn_ret_names), !dbg !150
  store i64 %call, ptr %i, align 8, !dbg !150
    #dbg_declare(ptr %i, !149, !DIExpression(), !151)
  br label %while.cond, !dbg !152

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !152
  %gt = icmp sgt i64 %i2, 0, !dbg !152
  %gt.i64 = zext i1 %gt to i64, !dbg !152
  %cond = trunc i64 %gt.i64 to i1, !dbg !152
  br i1 %cond, label %while.body, label %while.end, !dbg !152

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !153
  %sub = sub i64 %i3, 1, !dbg !153
  store i64 %sub, ptr %i, align 8, !dbg !153
  %self4 = load ptr, ptr %self, align 8, !dbg !153
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !153
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !153
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 39, !dbg !153
  %fn_ret_names8 = load i64, ptr %field7, align 8, !dbg !153
  %i9 = load i64, ptr %i, align 8, !dbg !153
  %idx = call i64 @List.__index(i64 %fn_ret_names8, i64 %i9), !dbg !153
  %name10 = load ptr, ptr %name, align 8, !dbg !153
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !153
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !153
  %cond12 = trunc i64 %streq to i1, !dbg !153
  br i1 %cond12, label %then, label %else, !dbg !153

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !154

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !155
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !155
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !155
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 40, !dbg !155
  %fn_ret_types = load i64, ptr %field16, align 8, !dbg !155
  %i17 = load i64, ptr %i, align 8, !dbg !155
  %idx18 = call i64 @List.__index(i64 %fn_ret_types, i64 %i17), !dbg !155
  %ret.ptr = inttoptr i64 %idx18 to ptr, !dbg !155
  ret ptr %ret.ptr, !dbg !155

else:                                             ; preds = %while.body
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  br label %while.cond, !dbg !155
}

define void @CodegenCtx.register_trait_method(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !156 {
entry:
  %self = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %self, align 8, !dbg !154
  %trait_name = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %trait_name, align 8, !dbg !154
  %method_name = alloca ptr, align 8, !dbg !154
  store ptr %2, ptr %method_name, align 8, !dbg !154
  %param_count = alloca i64, align 8, !dbg !154
  store i64 %3, ptr %param_count, align 8, !dbg !154
  %self1 = load ptr, ptr %self, align 8, !dbg !154
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !154
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !154
  %trait_type_names = load i64, ptr %field, align 8, !dbg !154
  %trait_name2 = load ptr, ptr %trait_name, align 8, !dbg !154
  %v.i643 = ptrtoint ptr %trait_name2 to i64, !dbg !154
  %call = call i64 @List.push(i64 %trait_type_names, i64 %v.i643), !dbg !154
  %self4 = load ptr, ptr %self, align 8, !dbg !154
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !154
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !154
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 44, !dbg !154
  %trait_method_names = load i64, ptr %field7, align 8, !dbg !154
  %method_name8 = load ptr, ptr %method_name, align 8, !dbg !154
  %v.i649 = ptrtoint ptr %method_name8 to i64, !dbg !154
  %call10 = call i64 @List.push(i64 %trait_method_names, i64 %v.i649), !dbg !154
  %self11 = load ptr, ptr %self, align 8, !dbg !154
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !154
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !154
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 45, !dbg !154
  %trait_method_counts = load i64, ptr %field14, align 8, !dbg !154
  %param_count15 = load i64, ptr %param_count, align 8, !dbg !154
  %call16 = call i64 @List.push(i64 %trait_method_counts, i64 %param_count15), !dbg !154
  ret void, !dbg !154
}

define i64 @CodegenCtx.lookup_trait_method_count(ptr %0, ptr %1) !dbg !157 {
entry:
  %self = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %self, align 8, !dbg !154
  %trait_name = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %trait_name, align 8, !dbg !154
  %count = alloca i64, align 8, !dbg !161
  store i64 0, ptr %count, align 8, !dbg !161
    #dbg_declare(ptr %count, !159, !DIExpression(), !162)
  %i = alloca i64, align 8, !dbg !163
  %self1 = load ptr, ptr %self, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !163
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !163
  %trait_type_names = load i64, ptr %field, align 8, !dbg !163
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !163
  store i64 %call, ptr %i, align 8, !dbg !163
    #dbg_declare(ptr %i, !160, !DIExpression(), !164)
  br label %while.cond, !dbg !165

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !165
  %gt = icmp sgt i64 %i2, 0, !dbg !165
  %gt.i64 = zext i1 %gt to i64, !dbg !165
  %cond = trunc i64 %gt.i64 to i1, !dbg !165
  br i1 %cond, label %while.body, label %while.end, !dbg !165

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !166
  %sub = sub i64 %i3, 1, !dbg !166
  store i64 %sub, ptr %i, align 8, !dbg !166
  %self4 = load ptr, ptr %self, align 8, !dbg !166
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !166
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !166
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 43, !dbg !166
  %trait_type_names8 = load i64, ptr %field7, align 8, !dbg !166
  %i9 = load i64, ptr %i, align 8, !dbg !166
  %idx = call i64 @List.__index(i64 %trait_type_names8, i64 %i9), !dbg !166
  %trait_name10 = load ptr, ptr %trait_name, align 8, !dbg !166
  %v.i6411 = ptrtoint ptr %trait_name10 to i64, !dbg !166
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !166
  %cond12 = trunc i64 %streq to i1, !dbg !166
  br i1 %cond12, label %then, label %else, !dbg !166

while.end:                                        ; preds = %while.cond
  %count14 = load i64, ptr %count, align 8, !dbg !167
  ret i64 %count14, !dbg !167

then:                                             ; preds = %while.body
  %count13 = load i64, ptr %count, align 8, !dbg !168
  %add = add i64 %count13, 1, !dbg !168
  store i64 %add, ptr %count, align 8, !dbg !168
  br label %merge, !dbg !168

else:                                             ; preds = %while.body
  br label %merge, !dbg !168

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !168
  br label %while.cond, !dbg !168
}

define i1 @CodegenCtx.has_trait_method(ptr %0, ptr %1, ptr %2) !dbg !169 {
entry:
  %self = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %self, align 8, !dbg !167
  %trait_name = alloca ptr, align 8, !dbg !167
  store ptr %1, ptr %trait_name, align 8, !dbg !167
  %method_name = alloca ptr, align 8, !dbg !167
  store ptr %2, ptr %method_name, align 8, !dbg !167
  %i = alloca i64, align 8, !dbg !172
  %self1 = load ptr, ptr %self, align 8, !dbg !172
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !172
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !172
  %trait_type_names = load i64, ptr %field, align 8, !dbg !172
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !172
  store i64 %call, ptr %i, align 8, !dbg !172
    #dbg_declare(ptr %i, !171, !DIExpression(), !173)
  br label %while.cond, !dbg !174

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !174
  %gt = icmp sgt i64 %i2, 0, !dbg !174
  %gt.i64 = zext i1 %gt to i64, !dbg !174
  %cond = trunc i64 %gt.i64 to i1, !dbg !174
  br i1 %cond, label %while.body, label %while.end, !dbg !174

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !175
  %sub = sub i64 %i3, 1, !dbg !175
  store i64 %sub, ptr %i, align 8, !dbg !175
  %self4 = load ptr, ptr %self, align 8, !dbg !175
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !175
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !175
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 43, !dbg !175
  %trait_type_names8 = load i64, ptr %field7, align 8, !dbg !175
  %i9 = load i64, ptr %i, align 8, !dbg !175
  %idx = call i64 @List.__index(i64 %trait_type_names8, i64 %i9), !dbg !175
  %trait_name10 = load ptr, ptr %trait_name, align 8, !dbg !175
  %v.i6411 = ptrtoint ptr %trait_name10 to i64, !dbg !175
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !175
  %and.l = trunc i64 %streq to i1, !dbg !175
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !175

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !176

and.rhs:                                          ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !175
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !175
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !175
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 44, !dbg !175
  %trait_method_names = load i64, ptr %field15, align 8, !dbg !175
  %i16 = load i64, ptr %i, align 8, !dbg !175
  %idx17 = call i64 @List.__index(i64 %trait_method_names, i64 %i16), !dbg !175
  %method_name18 = load ptr, ptr %method_name, align 8, !dbg !175
  %v.i6419 = ptrtoint ptr %method_name18 to i64, !dbg !175
  %streq20 = call i64 @str_eq(i64 %idx17, i64 %v.i6419), !dbg !175
  %and.r = trunc i64 %streq20 to i1, !dbg !175
  br label %and.merge, !dbg !175

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq20, %and.rhs ], !dbg !175
  %cond21 = trunc i64 %and to i1, !dbg !175
  br i1 %cond21, label %then, label %else, !dbg !175

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !177

else:                                             ; preds = %and.merge
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  br label %while.cond, !dbg !177
}

define void @CodegenCtx.push_defer(ptr %0, i64 %1, i64 %2, i64 %3, i1 %4) !dbg !178 {
entry:
  %self = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %self, align 8, !dbg !176
  %fn_val = alloca i64, align 8, !dbg !176
  store i64 %1, ptr %fn_val, align 8, !dbg !176
  %arg_alloca = alloca i64, align 8, !dbg !176
  store i64 %2, ptr %arg_alloca, align 8, !dbg !176
  %arg_count = alloca i64, align 8, !dbg !176
  store i64 %3, ptr %arg_count, align 8, !dbg !176
  %is_errdefer = alloca i64, align 8, !dbg !176
  %p.i64 = zext i1 %4 to i64, !dbg !176
  store i64 %p.i64, ptr %is_errdefer, align 8, !dbg !176
  %self1 = load ptr, ptr %self, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !176
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !176
  %defer_fn_values = load i64, ptr %field, align 8, !dbg !176
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !176
  %call = call i64 @List.push(i64 %defer_fn_values, i64 %fn_val2), !dbg !176
  %self3 = load ptr, ptr %self, align 8, !dbg !176
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !176
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !176
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 47, !dbg !176
  %defer_arg_allocas = load i64, ptr %field6, align 8, !dbg !176
  %arg_alloca7 = load i64, ptr %arg_alloca, align 8, !dbg !176
  %call8 = call i64 @List.push(i64 %defer_arg_allocas, i64 %arg_alloca7), !dbg !176
  %self9 = load ptr, ptr %self, align 8, !dbg !176
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !176
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !176
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 48, !dbg !176
  %defer_arg_counts = load i64, ptr %field12, align 8, !dbg !176
  %arg_count13 = load i64, ptr %arg_count, align 8, !dbg !176
  %call14 = call i64 @List.push(i64 %defer_arg_counts, i64 %arg_count13), !dbg !176
  %self15 = load ptr, ptr %self, align 8, !dbg !176
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !176
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !176
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 49, !dbg !176
  %defer_is_errdefer = load i64, ptr %field18, align 8, !dbg !176
  %is_errdefer19 = load i64, ptr %is_errdefer, align 8, !dbg !176
  %call20 = call i64 @List.push(i64 %defer_is_errdefer, i64 %is_errdefer19), !dbg !176
  ret void, !dbg !176
}

define void @CodegenCtx.clear_defers(ptr %0) !dbg !179 {
entry:
  %self = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %self, align 8, !dbg !176
  %call = call i64 @List.new(), !dbg !180
  %self1 = load ptr, ptr %self, align 8, !dbg !180
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !180
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !180
  store i64 %call, ptr %field, align 8, !dbg !180
  %call2 = call i64 @List.new(), !dbg !181
  %self3 = load ptr, ptr %self, align 8, !dbg !181
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !181
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !181
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 47, !dbg !181
  store i64 %call2, ptr %field6, align 8, !dbg !181
  %call7 = call i64 @List.new(), !dbg !182
  %self8 = load ptr, ptr %self, align 8, !dbg !182
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !182
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !182
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 48, !dbg !182
  store i64 %call7, ptr %field11, align 8, !dbg !182
  %call12 = call i64 @List.new(), !dbg !183
  %self13 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !183
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !183
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 49, !dbg !183
  store i64 %call12, ptr %field16, align 8, !dbg !183
  ret void, !dbg !183
}

define i64 @CodegenCtx.resolve_type_name(ptr %0, ptr %1) !dbg !184 {
entry:
  %self = alloca ptr, align 8, !dbg !183
  store ptr %0, ptr %self, align 8, !dbg !183
  %name = alloca ptr, align 8, !dbg !183
  store ptr %1, ptr %name, align 8, !dbg !183
  %name1 = load ptr, ptr %name, align 8, !dbg !183
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !183
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !183
  %cond = trunc i64 %streq to i1, !dbg !183
  br i1 %cond, label %then, label %else, !dbg !183

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !185
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !185
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !185
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !185
  %ty_void = load i64, ptr %field, align 8, !dbg !185
  ret i64 %ty_void, !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %name4 = load ptr, ptr %name, align 8, !dbg !185
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !185
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !185
  %cond7 = trunc i64 %streq6 to i1, !dbg !185
  br i1 %cond7, label %then8, label %else9, !dbg !185

then8:                                            ; preds = %merge
  %self11 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !186
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !186
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !186
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !186
  ret i64 %ty_i1, !dbg !186

else9:                                            ; preds = %merge
  br label %merge10, !dbg !186

merge10:                                          ; preds = %else9
  %name15 = load ptr, ptr %name, align 8, !dbg !186
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !186
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !186
  %cond18 = trunc i64 %streq17 to i1, !dbg !186
  br i1 %cond18, label %then19, label %else20, !dbg !186

then19:                                           ; preds = %merge10
  %self22 = load ptr, ptr %self, align 8, !dbg !187
  %v.i6423 = ptrtoint ptr %self22 to i64, !dbg !187
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !187
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 7, !dbg !187
  %ty_i8 = load i64, ptr %field25, align 8, !dbg !187
  ret i64 %ty_i8, !dbg !187

else20:                                           ; preds = %merge10
  br label %merge21, !dbg !187

merge21:                                          ; preds = %else20
  %name26 = load ptr, ptr %name, align 8, !dbg !187
  %v.i6427 = ptrtoint ptr %name26 to i64, !dbg !187
  %streq28 = call i64 @str_eq(i64 %v.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !187
  %cond29 = trunc i64 %streq28 to i1, !dbg !187
  br i1 %cond29, label %then30, label %else31, !dbg !187

then30:                                           ; preds = %merge21
  %self33 = load ptr, ptr %self, align 8, !dbg !188
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !188
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !188
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 7, !dbg !188
  %ty_i837 = load i64, ptr %field36, align 8, !dbg !188
  ret i64 %ty_i837, !dbg !188

else31:                                           ; preds = %merge21
  br label %merge32, !dbg !188

merge32:                                          ; preds = %else31
  %name38 = load ptr, ptr %name, align 8, !dbg !188
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !188
  %streq40 = call i64 @str_eq(i64 %v.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !188
  %cond41 = trunc i64 %streq40 to i1, !dbg !188
  br i1 %cond41, label %then42, label %else43, !dbg !188

then42:                                           ; preds = %merge32
  %self45 = load ptr, ptr %self, align 8, !dbg !189
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !189
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !189
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 8, !dbg !189
  %ty_i16 = load i64, ptr %field48, align 8, !dbg !189
  ret i64 %ty_i16, !dbg !189

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !189

merge44:                                          ; preds = %else43
  %name49 = load ptr, ptr %name, align 8, !dbg !189
  %v.i6450 = ptrtoint ptr %name49 to i64, !dbg !189
  %streq51 = call i64 @str_eq(i64 %v.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !189
  %cond52 = trunc i64 %streq51 to i1, !dbg !189
  br i1 %cond52, label %then53, label %else54, !dbg !189

then53:                                           ; preds = %merge44
  %self56 = load ptr, ptr %self, align 8, !dbg !190
  %v.i6457 = ptrtoint ptr %self56 to i64, !dbg !190
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !190
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 8, !dbg !190
  %ty_i1660 = load i64, ptr %field59, align 8, !dbg !190
  ret i64 %ty_i1660, !dbg !190

else54:                                           ; preds = %merge44
  br label %merge55, !dbg !190

merge55:                                          ; preds = %else54
  %name61 = load ptr, ptr %name, align 8, !dbg !190
  %v.i6462 = ptrtoint ptr %name61 to i64, !dbg !190
  %streq63 = call i64 @str_eq(i64 %v.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !190
  %cond64 = trunc i64 %streq63 to i1, !dbg !190
  br i1 %cond64, label %then65, label %else66, !dbg !190

then65:                                           ; preds = %merge55
  %self68 = load ptr, ptr %self, align 8, !dbg !191
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !191
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !191
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !191
  %ty_i32 = load i64, ptr %field71, align 8, !dbg !191
  ret i64 %ty_i32, !dbg !191

else66:                                           ; preds = %merge55
  br label %merge67, !dbg !191

merge67:                                          ; preds = %else66
  %name72 = load ptr, ptr %name, align 8, !dbg !191
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !191
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !191
  %cond75 = trunc i64 %streq74 to i1, !dbg !191
  br i1 %cond75, label %then76, label %else77, !dbg !191

then76:                                           ; preds = %merge67
  %self79 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6480 = ptrtoint ptr %self79 to i64, !dbg !192
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !192
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 9, !dbg !192
  %ty_i3283 = load i64, ptr %field82, align 8, !dbg !192
  ret i64 %ty_i3283, !dbg !192

else77:                                           ; preds = %merge67
  br label %merge78, !dbg !192

merge78:                                          ; preds = %else77
  %name84 = load ptr, ptr %name, align 8, !dbg !192
  %v.i6485 = ptrtoint ptr %name84 to i64, !dbg !192
  %streq86 = call i64 @str_eq(i64 %v.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !192
  %cond87 = trunc i64 %streq86 to i1, !dbg !192
  br i1 %cond87, label %then88, label %else89, !dbg !192

then88:                                           ; preds = %merge78
  %self91 = load ptr, ptr %self, align 8, !dbg !193
  %v.i6492 = ptrtoint ptr %self91 to i64, !dbg !193
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !193
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 10, !dbg !193
  %ty_i64 = load i64, ptr %field94, align 8, !dbg !193
  ret i64 %ty_i64, !dbg !193

else89:                                           ; preds = %merge78
  br label %merge90, !dbg !193

merge90:                                          ; preds = %else89
  %name95 = load ptr, ptr %name, align 8, !dbg !193
  %v.i6496 = ptrtoint ptr %name95 to i64, !dbg !193
  %streq97 = call i64 @str_eq(i64 %v.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !193
  %cond98 = trunc i64 %streq97 to i1, !dbg !193
  br i1 %cond98, label %then99, label %else100, !dbg !193

then99:                                           ; preds = %merge90
  %self102 = load ptr, ptr %self, align 8, !dbg !194
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !194
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !194
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 10, !dbg !194
  %ty_i64106 = load i64, ptr %field105, align 8, !dbg !194
  ret i64 %ty_i64106, !dbg !194

else100:                                          ; preds = %merge90
  br label %merge101, !dbg !194

merge101:                                         ; preds = %else100
  %name107 = load ptr, ptr %name, align 8, !dbg !194
  %v.i64108 = ptrtoint ptr %name107 to i64, !dbg !194
  %streq109 = call i64 @str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !194
  %cond110 = trunc i64 %streq109 to i1, !dbg !194
  br i1 %cond110, label %then111, label %else112, !dbg !194

then111:                                          ; preds = %merge101
  %self114 = load ptr, ptr %self, align 8, !dbg !195
  %v.i64115 = ptrtoint ptr %self114 to i64, !dbg !195
  %s.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !195
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 11, !dbg !195
  %ty_f32 = load i64, ptr %field117, align 8, !dbg !195
  ret i64 %ty_f32, !dbg !195

else112:                                          ; preds = %merge101
  br label %merge113, !dbg !195

merge113:                                         ; preds = %else112
  %name118 = load ptr, ptr %name, align 8, !dbg !195
  %v.i64119 = ptrtoint ptr %name118 to i64, !dbg !195
  %streq120 = call i64 @str_eq(i64 %v.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !195
  %cond121 = trunc i64 %streq120 to i1, !dbg !195
  br i1 %cond121, label %then122, label %else123, !dbg !195

then122:                                          ; preds = %merge113
  %self125 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64126 = ptrtoint ptr %self125 to i64, !dbg !196
  %s.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !196
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 12, !dbg !196
  %ty_f64 = load i64, ptr %field128, align 8, !dbg !196
  ret i64 %ty_f64, !dbg !196

else123:                                          ; preds = %merge113
  br label %merge124, !dbg !196

merge124:                                         ; preds = %else123
  %name129 = load ptr, ptr %name, align 8, !dbg !196
  %v.i64130 = ptrtoint ptr %name129 to i64, !dbg !196
  %streq131 = call i64 @str_eq(i64 %v.i64130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !196
  %cond132 = trunc i64 %streq131 to i1, !dbg !196
  br i1 %cond132, label %then133, label %else134, !dbg !196

then133:                                          ; preds = %merge124
  %self136 = load ptr, ptr %self, align 8, !dbg !197
  %v.i64137 = ptrtoint ptr %self136 to i64, !dbg !197
  %s.ptr138 = inttoptr i64 %v.i64137 to ptr, !dbg !197
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 10, !dbg !197
  %ty_i64140 = load i64, ptr %field139, align 8, !dbg !197
  ret i64 %ty_i64140, !dbg !197

else134:                                          ; preds = %merge124
  br label %merge135, !dbg !197

merge135:                                         ; preds = %else134
  %name141 = load ptr, ptr %name, align 8, !dbg !197
  %v.i64142 = ptrtoint ptr %name141 to i64, !dbg !197
  %streq143 = call i64 @str_eq(i64 %v.i64142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !197
  %cond144 = trunc i64 %streq143 to i1, !dbg !197
  br i1 %cond144, label %then145, label %else146, !dbg !197

then145:                                          ; preds = %merge135
  %self148 = load ptr, ptr %self, align 8, !dbg !198
  %v.i64149 = ptrtoint ptr %self148 to i64, !dbg !198
  %s.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !198
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 7, !dbg !198
  %ty_i8152 = load i64, ptr %field151, align 8, !dbg !198
  ret i64 %ty_i8152, !dbg !198

else146:                                          ; preds = %merge135
  br label %merge147, !dbg !198

merge147:                                         ; preds = %else146
  %self153 = load ptr, ptr %self, align 8, !dbg !199
  %v.i64154 = ptrtoint ptr %self153 to i64, !dbg !199
  %s.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !199
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 10, !dbg !199
  %ty_i64157 = load i64, ptr %field156, align 8, !dbg !199
  ret i64 %ty_i64157, !dbg !199
}

define i64 @CodegenCtx.resolve_type_expr(ptr %0, ptr %1) !dbg !200 {
entry:
  %self = alloca ptr, align 8, !dbg !199
  store ptr %0, ptr %self, align 8, !dbg !199
  %te = alloca ptr, align 8, !dbg !199
  store ptr %1, ptr %te, align 8, !dbg !199
  %te1 = load ptr, ptr %te, align 8, !dbg !199
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !199
  %match.res = alloca i64, align 8, !dbg !199
  store i64 0, ptr %match.res, align 8, !dbg !199
  %is.null = icmp eq i64 %v.i64, 0, !dbg !199
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !199

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !199
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !199
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !199
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !199
  br label %tag.done, !dbg !199

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !199
  br label %tag.done, !dbg !199

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !199
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !199
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !199
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !199
  %ctag = zext i8 %ctag.i8 to i64, !dbg !199
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !199
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !199

match.end:                                        ; preds = %match.next68
  %match.val = load i64, ptr %match.res, align 8, !dbg !201
  %self87 = load ptr, ptr %self, align 8, !dbg !202
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !202
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !202
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 10, !dbg !202
  %ty_i6491 = load i64, ptr %field90, align 8, !dbg !202
  ret i64 %ty_i6491, !dbg !202

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !199
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !199
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !199
  %self2 = load ptr, ptr %self, align 8, !dbg !203
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !203
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !203
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !203
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !203
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !203
  %call = call i64 @CodegenCtx.resolve_type_name(ptr %a.ptr, ptr %a.ptr4), !dbg !203
  ret i64 %call, !dbg !203

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @TypeExpr.Ref(), !dbg !203
  %ctag.ptr7 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !203
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !203
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !203
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !203
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !203

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !203
  %pay.ptr13 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr212, i32 0, i32 1, !dbg !203
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !203
  %self15 = load ptr, ptr %self, align 8, !dbg !204
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !204
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !204
  %ty_ptr = load i64, ptr %field, align 8, !dbg !204
  ret i64 %ty_ptr, !dbg !204

match.next11:                                     ; preds = %match.next
  %ctor.ptr18 = call ptr @TypeExpr.Slice(), !dbg !204
  %ctag.ptr19 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr18, i32 0, i32 0, !dbg !204
  %ctag.i820 = load i8, ptr %ctag.ptr19, align 1, !dbg !204
  %ctag21 = zext i8 %ctag.i820 to i64, !dbg !204
  %match.cmp22 = icmp eq i64 %tag, %ctag21, !dbg !204
  br i1 %match.cmp22, label %match.arm17, label %match.next23, !dbg !204

match.arm17:                                      ; preds = %match.next11
  %subj.ptr224 = inttoptr i64 %v.i64 to ptr, !dbg !204
  %pay.ptr25 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr224, i32 0, i32 1, !dbg !204
  %payload26 = load i64, ptr %pay.ptr25, align 8, !dbg !204
  %self27 = load ptr, ptr %self, align 8, !dbg !205
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !205
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !205
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 13, !dbg !205
  %ty_ptr31 = load i64, ptr %field30, align 8, !dbg !205
  ret i64 %ty_ptr31, !dbg !205

match.next23:                                     ; preds = %match.next11
  %ctor.ptr33 = call ptr @TypeExpr.Array(), !dbg !205
  %ctag.ptr34 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !205
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !205
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !205
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !205
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !205

match.arm32:                                      ; preds = %match.next23
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !205
  %pay.ptr40 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr239, i32 0, i32 1, !dbg !205
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !205
  %self42 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6443 = ptrtoint ptr %self42 to i64, !dbg !206
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !206
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 13, !dbg !206
  %ty_ptr46 = load i64, ptr %field45, align 8, !dbg !206
  ret i64 %ty_ptr46, !dbg !206

match.next38:                                     ; preds = %match.next23
  %ctor.ptr48 = call ptr @TypeExpr.Func(), !dbg !206
  %ctag.ptr49 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr48, i32 0, i32 0, !dbg !206
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !206
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !206
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !206
  br i1 %match.cmp52, label %match.arm47, label %match.next53, !dbg !206

match.arm47:                                      ; preds = %match.next38
  %subj.ptr254 = inttoptr i64 %v.i64 to ptr, !dbg !206
  %pay.ptr55 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr254, i32 0, i32 1, !dbg !206
  %payload56 = load i64, ptr %pay.ptr55, align 8, !dbg !206
  %self57 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !207
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !207
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 13, !dbg !207
  %ty_ptr61 = load i64, ptr %field60, align 8, !dbg !207
  ret i64 %ty_ptr61, !dbg !207

match.next53:                                     ; preds = %match.next38
  %ctor.ptr63 = call ptr @TypeExpr.Generic(), !dbg !207
  %ctag.ptr64 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !207
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !207
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !207
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !207
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !207

match.arm62:                                      ; preds = %match.next53
  %subj.ptr269 = inttoptr i64 %v.i64 to ptr, !dbg !207
  %pay.ptr70 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr269, i32 0, i32 1, !dbg !207
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !207
  %self72 = load ptr, ptr %self, align 8, !dbg !208
  %v.i6473 = ptrtoint ptr %self72 to i64, !dbg !208
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !208
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 10, !dbg !208
  %ty_i64 = load i64, ptr %field75, align 8, !dbg !208
  ret i64 %ty_i64, !dbg !208

match.next68:                                     ; preds = %match.next53
  %ctor.ptr77 = call ptr @TypeExpr.Infer(), !dbg !208
  %ctag.ptr78 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr77, i32 0, i32 0, !dbg !208
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !208
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !208
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !208
  br i1 %match.cmp81, label %match.arm76, label %match.end, !dbg !208

match.arm76:                                      ; preds = %match.next68
  %self82 = load ptr, ptr %self, align 8, !dbg !201
  %v.i6483 = ptrtoint ptr %self82 to i64, !dbg !201
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !201
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 10, !dbg !201
  %ty_i6486 = load i64, ptr %field85, align 8, !dbg !201
  ret i64 %ty_i6486, !dbg !201
}

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @TypeExpr.Ref()

declare i64 @TypeExpr.Slice()

declare i64 @TypeExpr.Array()

declare i64 @TypeExpr.Func()

declare i64 @TypeExpr.Generic()

declare i64 @TypeExpr.Infer()

define void @CodegenCtx.error(ptr %0, ptr %1) !dbg !209 {
entry:
  %self = alloca ptr, align 8, !dbg !202
  store ptr %0, ptr %self, align 8, !dbg !202
  %msg = alloca ptr, align 8, !dbg !202
  store ptr %1, ptr %msg, align 8, !dbg !202
  %msg1 = load ptr, ptr %msg, align 8, !dbg !202
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %msg1), !dbg !202
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !202
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !202
  call void @eprintln(ptr %a.ptr), !dbg !202
  %self2 = load ptr, ptr %self, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !210
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !210
  %errors = load i64, ptr %field, align 8, !dbg !210
  %add = add i64 %errors, 1, !dbg !210
  %self3 = load ptr, ptr %self, align 8, !dbg !210
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !210
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !210
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 36, !dbg !210
  store i64 %add, ptr %field6, align 8, !dbg !210
  ret void, !dbg !210
}

declare ptr @__vela_string_concat(ptr, ptr)

define void @CodegenCtx.register_enum_tag(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !211 {
entry:
  %self = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %self, align 8, !dbg !210
  %type_name = alloca ptr, align 8, !dbg !210
  store ptr %1, ptr %type_name, align 8, !dbg !210
  %variant_name = alloca ptr, align 8, !dbg !210
  store ptr %2, ptr %variant_name, align 8, !dbg !210
  %tag = alloca i64, align 8, !dbg !210
  store i64 %3, ptr %tag, align 8, !dbg !210
  %payload_type = alloca ptr, align 8, !dbg !210
  store ptr %4, ptr %payload_type, align 8, !dbg !210
  %self1 = load ptr, ptr %self, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !210
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !210
  %enum_type_names = load i64, ptr %field, align 8, !dbg !210
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !210
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !210
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !210
  %self4 = load ptr, ptr %self, align 8, !dbg !210
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !210
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !210
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !210
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !210
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !210
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !210
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !210
  %self11 = load ptr, ptr %self, align 8, !dbg !210
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !210
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !210
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !210
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !210
  %tag15 = load i64, ptr %tag, align 8, !dbg !210
  %call16 = call i64 @List.push(i64 %enum_tag_values, i64 %tag15), !dbg !210
  %self17 = load ptr, ptr %self, align 8, !dbg !210
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !210
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !210
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 24, !dbg !210
  %enum_payload_types = load i64, ptr %field20, align 8, !dbg !210
  %payload_type21 = load ptr, ptr %payload_type, align 8, !dbg !210
  %v.i6422 = ptrtoint ptr %payload_type21 to i64, !dbg !210
  %call23 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6422), !dbg !210
  ret void, !dbg !210
}

define void @CodegenCtx.register_enum_payload(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !212 {
entry:
  %self = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %self, align 8, !dbg !210
  %type_name = alloca ptr, align 8, !dbg !210
  store ptr %1, ptr %type_name, align 8, !dbg !210
  %variant_name = alloca ptr, align 8, !dbg !210
  store ptr %2, ptr %variant_name, align 8, !dbg !210
  %payload_type = alloca ptr, align 8, !dbg !210
  store ptr %3, ptr %payload_type, align 8, !dbg !210
  %self1 = load ptr, ptr %self, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !210
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !210
  %enum_type_names = load i64, ptr %field, align 8, !dbg !210
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !210
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !210
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !210
  %self4 = load ptr, ptr %self, align 8, !dbg !210
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !210
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !210
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !210
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !210
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !210
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !210
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !210
  %self11 = load ptr, ptr %self, align 8, !dbg !210
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !210
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !210
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !210
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !210
  %call15 = call i64 @List.push(i64 %enum_tag_values, i64 -1), !dbg !210
  %self16 = load ptr, ptr %self, align 8, !dbg !210
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !210
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !210
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 24, !dbg !210
  %enum_payload_types = load i64, ptr %field19, align 8, !dbg !210
  %payload_type20 = load ptr, ptr %payload_type, align 8, !dbg !210
  %v.i6421 = ptrtoint ptr %payload_type20 to i64, !dbg !210
  %call22 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6421), !dbg !210
  ret void, !dbg !210
}

define i64 @CodegenCtx.lookup_enum_tag(ptr %0, ptr %1, ptr %2) !dbg !213 {
entry:
  %self = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %self, align 8, !dbg !210
  %type_name = alloca ptr, align 8, !dbg !210
  store ptr %1, ptr %type_name, align 8, !dbg !210
  %variant_name = alloca ptr, align 8, !dbg !210
  store ptr %2, ptr %variant_name, align 8, !dbg !210
  %i = alloca i64, align 8, !dbg !216
  %self1 = load ptr, ptr %self, align 8, !dbg !216
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !216
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !216
  %enum_tag_values = load i64, ptr %field, align 8, !dbg !216
  %call = call i64 @List.len(i64 %enum_tag_values), !dbg !216
  store i64 %call, ptr %i, align 8, !dbg !216
    #dbg_declare(ptr %i, !215, !DIExpression(), !217)
  br label %while.cond, !dbg !218

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !218
  %gt = icmp sgt i64 %i2, 0, !dbg !218
  %gt.i64 = zext i1 %gt to i64, !dbg !218
  %cond = trunc i64 %gt.i64 to i1, !dbg !218
  br i1 %cond, label %while.body, label %while.end, !dbg !218

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !219
  %sub = sub i64 %i3, 1, !dbg !219
  store i64 %sub, ptr %i, align 8, !dbg !219
  %self4 = load ptr, ptr %self, align 8, !dbg !219
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !219
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !219
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !219
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !219
  %i8 = load i64, ptr %i, align 8, !dbg !219
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !219
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !219
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !219
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !219
  %and.l = trunc i64 %streq to i1, !dbg !219
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !219

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !220

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !219
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !219
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !219
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 22, !dbg !219
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !219
  %i15 = load i64, ptr %i, align 8, !dbg !219
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !219
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !219
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !219
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !219
  %and.r = trunc i64 %streq19 to i1, !dbg !219
  br label %and.merge, !dbg !219

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !219
  %cond20 = trunc i64 %and to i1, !dbg !219
  br i1 %cond20, label %then, label %else, !dbg !219

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !221
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !221
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !221
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 23, !dbg !221
  %enum_tag_values25 = load i64, ptr %field24, align 8, !dbg !221
  %i26 = load i64, ptr %i, align 8, !dbg !221
  %idx27 = call i64 @List.__index(i64 %enum_tag_values25, i64 %i26), !dbg !221
  ret i64 %idx27, !dbg !221

else:                                             ; preds = %and.merge
  br label %merge, !dbg !221

merge:                                            ; preds = %else
  br label %while.cond, !dbg !221
}

define ptr @CodegenCtx.lookup_enum_payload_type(ptr %0, ptr %1, ptr %2) !dbg !222 {
entry:
  %self = alloca ptr, align 8, !dbg !220
  store ptr %0, ptr %self, align 8, !dbg !220
  %type_name = alloca ptr, align 8, !dbg !220
  store ptr %1, ptr %type_name, align 8, !dbg !220
  %variant_name = alloca ptr, align 8, !dbg !220
  store ptr %2, ptr %variant_name, align 8, !dbg !220
  %i = alloca i64, align 8, !dbg !225
  %self1 = load ptr, ptr %self, align 8, !dbg !225
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !225
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !225
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !225
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !225
  store i64 %call, ptr %i, align 8, !dbg !225
    #dbg_declare(ptr %i, !224, !DIExpression(), !226)
  br label %while.cond, !dbg !227

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !227
  %gt = icmp sgt i64 %i2, 0, !dbg !227
  %gt.i64 = zext i1 %gt to i64, !dbg !227
  %cond = trunc i64 %gt.i64 to i1, !dbg !227
  br i1 %cond, label %while.body, label %while.end, !dbg !227

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !228
  %sub = sub i64 %i3, 1, !dbg !228
  store i64 %sub, ptr %i, align 8, !dbg !228
  %self4 = load ptr, ptr %self, align 8, !dbg !228
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !228
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !228
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !228
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !228
  %i8 = load i64, ptr %i, align 8, !dbg !228
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !228
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !228
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !228
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !228
  %and.l = trunc i64 %streq to i1, !dbg !228
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !228

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !229

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !228
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !228
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !228
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 22, !dbg !228
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !228
  %i15 = load i64, ptr %i, align 8, !dbg !228
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !228
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !228
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !228
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !228
  %and.r = trunc i64 %streq19 to i1, !dbg !228
  br label %and.merge, !dbg !228

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !228
  %cond20 = trunc i64 %and to i1, !dbg !228
  br i1 %cond20, label %then, label %else, !dbg !228

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !230
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !230
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !230
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 24, !dbg !230
  %enum_payload_types25 = load i64, ptr %field24, align 8, !dbg !230
  %i26 = load i64, ptr %i, align 8, !dbg !230
  %idx27 = call i64 @List.__index(i64 %enum_payload_types25, i64 %i26), !dbg !230
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !230
  ret ptr %ret.ptr, !dbg !230

else:                                             ; preds = %and.merge
  br label %merge, !dbg !230

merge:                                            ; preds = %else
  br label %while.cond, !dbg !230
}

define void @CodegenCtx.register_struct_field(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !231 {
entry:
  %self = alloca ptr, align 8, !dbg !229
  store ptr %0, ptr %self, align 8, !dbg !229
  %type_name = alloca ptr, align 8, !dbg !229
  store ptr %1, ptr %type_name, align 8, !dbg !229
  %field_name = alloca ptr, align 8, !dbg !229
  store ptr %2, ptr %field_name, align 8, !dbg !229
  %index = alloca i64, align 8, !dbg !229
  store i64 %3, ptr %index, align 8, !dbg !229
  %field_type = alloca ptr, align 8, !dbg !229
  store ptr %4, ptr %field_type, align 8, !dbg !229
  %self1 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !229
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !229
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !229
  %struct_type_names = load i64, ptr %field, align 8, !dbg !229
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !229
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !229
  %call = call i64 @List.push(i64 %struct_type_names, i64 %v.i643), !dbg !229
  %self4 = load ptr, ptr %self, align 8, !dbg !229
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !229
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !229
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 26, !dbg !229
  %struct_field_names = load i64, ptr %field7, align 8, !dbg !229
  %field_name8 = load ptr, ptr %field_name, align 8, !dbg !229
  %v.i649 = ptrtoint ptr %field_name8 to i64, !dbg !229
  %call10 = call i64 @List.push(i64 %struct_field_names, i64 %v.i649), !dbg !229
  %self11 = load ptr, ptr %self, align 8, !dbg !229
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !229
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !229
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 27, !dbg !229
  %struct_field_indices = load i64, ptr %field14, align 8, !dbg !229
  %index15 = load i64, ptr %index, align 8, !dbg !229
  %call16 = call i64 @List.push(i64 %struct_field_indices, i64 %index15), !dbg !229
  %self17 = load ptr, ptr %self, align 8, !dbg !229
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !229
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !229
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 28, !dbg !229
  %struct_field_types = load i64, ptr %field20, align 8, !dbg !229
  %field_type21 = load ptr, ptr %field_type, align 8, !dbg !229
  %v.i6422 = ptrtoint ptr %field_type21 to i64, !dbg !229
  %call23 = call i64 @List.push(i64 %struct_field_types, i64 %v.i6422), !dbg !229
  ret void, !dbg !229
}

define void @CodegenCtx.register_struct_count(ptr %0, ptr %1, i64 %2) !dbg !232 {
entry:
  %self = alloca ptr, align 8, !dbg !229
  store ptr %0, ptr %self, align 8, !dbg !229
  %type_name = alloca ptr, align 8, !dbg !229
  store ptr %1, ptr %type_name, align 8, !dbg !229
  %count = alloca i64, align 8, !dbg !229
  store i64 %2, ptr %count, align 8, !dbg !229
  %self1 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !229
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !229
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29, !dbg !229
  %struct_count_names = load i64, ptr %field, align 8, !dbg !229
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !229
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !229
  %call = call i64 @List.push(i64 %struct_count_names, i64 %v.i643), !dbg !229
  %self4 = load ptr, ptr %self, align 8, !dbg !229
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !229
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !229
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 30, !dbg !229
  %struct_count_values = load i64, ptr %field7, align 8, !dbg !229
  %count8 = load i64, ptr %count, align 8, !dbg !229
  %call9 = call i64 @List.push(i64 %struct_count_values, i64 %count8), !dbg !229
  ret void, !dbg !229
}

define i64 @CodegenCtx.lookup_struct_field_index(ptr %0, ptr %1, ptr %2) !dbg !233 {
entry:
  %self = alloca ptr, align 8, !dbg !229
  store ptr %0, ptr %self, align 8, !dbg !229
  %type_name = alloca ptr, align 8, !dbg !229
  store ptr %1, ptr %type_name, align 8, !dbg !229
  %field_name = alloca ptr, align 8, !dbg !229
  store ptr %2, ptr %field_name, align 8, !dbg !229
  %i = alloca i64, align 8, !dbg !236
  %self1 = load ptr, ptr %self, align 8, !dbg !236
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !236
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !236
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !236
  %struct_field_indices = load i64, ptr %field, align 8, !dbg !236
  %call = call i64 @List.len(i64 %struct_field_indices), !dbg !236
  store i64 %call, ptr %i, align 8, !dbg !236
    #dbg_declare(ptr %i, !235, !DIExpression(), !237)
  br label %while.cond, !dbg !238

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !238
  %gt = icmp sgt i64 %i2, 0, !dbg !238
  %gt.i64 = zext i1 %gt to i64, !dbg !238
  %cond = trunc i64 %gt.i64 to i1, !dbg !238
  br i1 %cond, label %while.body, label %while.end, !dbg !238

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !239
  %sub = sub i64 %i3, 1, !dbg !239
  store i64 %sub, ptr %i, align 8, !dbg !239
  %self4 = load ptr, ptr %self, align 8, !dbg !239
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !239
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !239
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 25, !dbg !239
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !239
  %i8 = load i64, ptr %i, align 8, !dbg !239
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !239
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !239
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !239
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !239
  %and.l = trunc i64 %streq to i1, !dbg !239
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !239

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !240

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !239
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !239
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 26, !dbg !239
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !239
  %i15 = load i64, ptr %i, align 8, !dbg !239
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !239
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !239
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !239
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !239
  %and.r = trunc i64 %streq19 to i1, !dbg !239
  br label %and.merge, !dbg !239

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !239
  %cond20 = trunc i64 %and to i1, !dbg !239
  br i1 %cond20, label %then, label %else, !dbg !239

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !241
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !241
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !241
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 27, !dbg !241
  %struct_field_indices25 = load i64, ptr %field24, align 8, !dbg !241
  %i26 = load i64, ptr %i, align 8, !dbg !241
  %idx27 = call i64 @List.__index(i64 %struct_field_indices25, i64 %i26), !dbg !241
  ret i64 %idx27, !dbg !241

else:                                             ; preds = %and.merge
  br label %merge, !dbg !241

merge:                                            ; preds = %else
  br label %while.cond, !dbg !241
}

define ptr @CodegenCtx.lookup_struct_field_type(ptr %0, ptr %1, ptr %2) !dbg !242 {
entry:
  %self = alloca ptr, align 8, !dbg !240
  store ptr %0, ptr %self, align 8, !dbg !240
  %type_name = alloca ptr, align 8, !dbg !240
  store ptr %1, ptr %type_name, align 8, !dbg !240
  %field_name = alloca ptr, align 8, !dbg !240
  store ptr %2, ptr %field_name, align 8, !dbg !240
  %i = alloca i64, align 8, !dbg !245
  %self1 = load ptr, ptr %self, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !245
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !245
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !245
  %struct_field_types = load i64, ptr %field, align 8, !dbg !245
  %call = call i64 @List.len(i64 %struct_field_types), !dbg !245
  store i64 %call, ptr %i, align 8, !dbg !245
    #dbg_declare(ptr %i, !244, !DIExpression(), !246)
  br label %while.cond, !dbg !247

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !247
  %gt = icmp sgt i64 %i2, 0, !dbg !247
  %gt.i64 = zext i1 %gt to i64, !dbg !247
  %cond = trunc i64 %gt.i64 to i1, !dbg !247
  br i1 %cond, label %while.body, label %while.end, !dbg !247

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !248
  %sub = sub i64 %i3, 1, !dbg !248
  store i64 %sub, ptr %i, align 8, !dbg !248
  %self4 = load ptr, ptr %self, align 8, !dbg !248
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !248
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !248
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 25, !dbg !248
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !248
  %i8 = load i64, ptr %i, align 8, !dbg !248
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !248
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !248
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !248
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !248
  %and.l = trunc i64 %streq to i1, !dbg !248
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !248

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !249

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !248
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !248
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !248
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 26, !dbg !248
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !248
  %i15 = load i64, ptr %i, align 8, !dbg !248
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !248
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !248
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !248
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !248
  %and.r = trunc i64 %streq19 to i1, !dbg !248
  br label %and.merge, !dbg !248

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !248
  %cond20 = trunc i64 %and to i1, !dbg !248
  br i1 %cond20, label %then, label %else, !dbg !248

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !250
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !250
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !250
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 28, !dbg !250
  %struct_field_types25 = load i64, ptr %field24, align 8, !dbg !250
  %i26 = load i64, ptr %i, align 8, !dbg !250
  %idx27 = call i64 @List.__index(i64 %struct_field_types25, i64 %i26), !dbg !250
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !250
  ret ptr %ret.ptr, !dbg !250

else:                                             ; preds = %and.merge
  br label %merge, !dbg !250

merge:                                            ; preds = %else
  br label %while.cond, !dbg !250
}

define i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %0, ptr %1) !dbg !251 {
entry:
  %self = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %self, align 8, !dbg !249
  %name = alloca ptr, align 8, !dbg !249
  store ptr %1, ptr %name, align 8, !dbg !249
  %name1 = load ptr, ptr %name, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !249
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !249
  %cond = trunc i64 %streq to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !252
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !252
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !252
  %ty_void = load i64, ptr %field, align 8, !dbg !252
  ret i64 %ty_void, !dbg !252

else:                                             ; preds = %entry
  br label %merge, !dbg !252

merge:                                            ; preds = %else
  %name4 = load ptr, ptr %name, align 8, !dbg !252
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !252
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !252
  %cond7 = trunc i64 %streq6 to i1, !dbg !252
  br i1 %cond7, label %then8, label %else9, !dbg !252

then8:                                            ; preds = %merge
  %self11 = load ptr, ptr %self, align 8, !dbg !253
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !253
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !253
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !253
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !253
  ret i64 %ty_i1, !dbg !253

else9:                                            ; preds = %merge
  br label %merge10, !dbg !253

merge10:                                          ; preds = %else9
  %name15 = load ptr, ptr %name, align 8, !dbg !253
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !253
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !253
  %or.l = trunc i64 %streq17 to i1, !dbg !253
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !253

or.rhs:                                           ; preds = %merge10
  %name18 = load ptr, ptr %name, align 8, !dbg !253
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !253
  %streq20 = call i64 @str_eq(i64 %v.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !253
  br label %or.merge, !dbg !253

or.merge:                                         ; preds = %or.rhs, %merge10
  %or = phi i64 [ 1, %merge10 ], [ %streq20, %or.rhs ], !dbg !253
  %or.l21 = trunc i64 %or to i1, !dbg !253
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !253

or.rhs22:                                         ; preds = %or.merge
  %name24 = load ptr, ptr %name, align 8, !dbg !253
  %v.i6425 = ptrtoint ptr %name24 to i64, !dbg !253
  %streq26 = call i64 @str_eq(i64 %v.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !253
  br label %or.merge23, !dbg !253

or.merge23:                                       ; preds = %or.rhs22, %or.merge
  %or27 = phi i64 [ 1, %or.merge ], [ %streq26, %or.rhs22 ], !dbg !253
  %cond28 = trunc i64 %or27 to i1, !dbg !253
  br i1 %cond28, label %then29, label %else30, !dbg !253

then29:                                           ; preds = %or.merge23
  %self32 = load ptr, ptr %self, align 8, !dbg !254
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !254
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !254
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 7, !dbg !254
  %ty_i8 = load i64, ptr %field35, align 8, !dbg !254
  ret i64 %ty_i8, !dbg !254

else30:                                           ; preds = %or.merge23
  br label %merge31, !dbg !254

merge31:                                          ; preds = %else30
  %name36 = load ptr, ptr %name, align 8, !dbg !254
  %v.i6437 = ptrtoint ptr %name36 to i64, !dbg !254
  %streq38 = call i64 @str_eq(i64 %v.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !254
  %or.l39 = trunc i64 %streq38 to i1, !dbg !254
  br i1 %or.l39, label %or.merge41, label %or.rhs40, !dbg !254

or.rhs40:                                         ; preds = %merge31
  %name42 = load ptr, ptr %name, align 8, !dbg !254
  %v.i6443 = ptrtoint ptr %name42 to i64, !dbg !254
  %streq44 = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !254
  br label %or.merge41, !dbg !254

or.merge41:                                       ; preds = %or.rhs40, %merge31
  %or45 = phi i64 [ 1, %merge31 ], [ %streq44, %or.rhs40 ], !dbg !254
  %cond46 = trunc i64 %or45 to i1, !dbg !254
  br i1 %cond46, label %then47, label %else48, !dbg !254

then47:                                           ; preds = %or.merge41
  %self50 = load ptr, ptr %self, align 8, !dbg !255
  %v.i6451 = ptrtoint ptr %self50 to i64, !dbg !255
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !255
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 8, !dbg !255
  %ty_i16 = load i64, ptr %field53, align 8, !dbg !255
  ret i64 %ty_i16, !dbg !255

else48:                                           ; preds = %or.merge41
  br label %merge49, !dbg !255

merge49:                                          ; preds = %else48
  %name54 = load ptr, ptr %name, align 8, !dbg !255
  %v.i6455 = ptrtoint ptr %name54 to i64, !dbg !255
  %streq56 = call i64 @str_eq(i64 %v.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !255
  %or.l57 = trunc i64 %streq56 to i1, !dbg !255
  br i1 %or.l57, label %or.merge59, label %or.rhs58, !dbg !255

or.rhs58:                                         ; preds = %merge49
  %name60 = load ptr, ptr %name, align 8, !dbg !255
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !255
  %streq62 = call i64 @str_eq(i64 %v.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !255
  br label %or.merge59, !dbg !255

or.merge59:                                       ; preds = %or.rhs58, %merge49
  %or63 = phi i64 [ 1, %merge49 ], [ %streq62, %or.rhs58 ], !dbg !255
  %cond64 = trunc i64 %or63 to i1, !dbg !255
  br i1 %cond64, label %then65, label %else66, !dbg !255

then65:                                           ; preds = %or.merge59
  %self68 = load ptr, ptr %self, align 8, !dbg !256
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !256
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !256
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !256
  %ty_i32 = load i64, ptr %field71, align 8, !dbg !256
  ret i64 %ty_i32, !dbg !256

else66:                                           ; preds = %or.merge59
  br label %merge67, !dbg !256

merge67:                                          ; preds = %else66
  %name72 = load ptr, ptr %name, align 8, !dbg !256
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !256
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !256
  %or.l75 = trunc i64 %streq74 to i1, !dbg !256
  br i1 %or.l75, label %or.merge77, label %or.rhs76, !dbg !256

or.rhs76:                                         ; preds = %merge67
  %name78 = load ptr, ptr %name, align 8, !dbg !256
  %v.i6479 = ptrtoint ptr %name78 to i64, !dbg !256
  %streq80 = call i64 @str_eq(i64 %v.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !256
  br label %or.merge77, !dbg !256

or.merge77:                                       ; preds = %or.rhs76, %merge67
  %or81 = phi i64 [ 1, %merge67 ], [ %streq80, %or.rhs76 ], !dbg !256
  %cond82 = trunc i64 %or81 to i1, !dbg !256
  br i1 %cond82, label %then83, label %else84, !dbg !256

then83:                                           ; preds = %or.merge77
  %self86 = load ptr, ptr %self, align 8, !dbg !257
  %v.i6487 = ptrtoint ptr %self86 to i64, !dbg !257
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !257
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 10, !dbg !257
  %ty_i64 = load i64, ptr %field89, align 8, !dbg !257
  ret i64 %ty_i64, !dbg !257

else84:                                           ; preds = %or.merge77
  br label %merge85, !dbg !257

merge85:                                          ; preds = %else84
  %name90 = load ptr, ptr %name, align 8, !dbg !257
  %v.i6491 = ptrtoint ptr %name90 to i64, !dbg !257
  %streq92 = call i64 @str_eq(i64 %v.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !257
  %cond93 = trunc i64 %streq92 to i1, !dbg !257
  br i1 %cond93, label %then94, label %else95, !dbg !257

then94:                                           ; preds = %merge85
  %self97 = load ptr, ptr %self, align 8, !dbg !258
  %v.i6498 = ptrtoint ptr %self97 to i64, !dbg !258
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !258
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 11, !dbg !258
  %ty_f32 = load i64, ptr %field100, align 8, !dbg !258
  ret i64 %ty_f32, !dbg !258

else95:                                           ; preds = %merge85
  br label %merge96, !dbg !258

merge96:                                          ; preds = %else95
  %name101 = load ptr, ptr %name, align 8, !dbg !258
  %v.i64102 = ptrtoint ptr %name101 to i64, !dbg !258
  %streq103 = call i64 @str_eq(i64 %v.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !258
  %cond104 = trunc i64 %streq103 to i1, !dbg !258
  br i1 %cond104, label %then105, label %else106, !dbg !258

then105:                                          ; preds = %merge96
  %self108 = load ptr, ptr %self, align 8, !dbg !259
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !259
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !259
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 12, !dbg !259
  %ty_f64 = load i64, ptr %field111, align 8, !dbg !259
  ret i64 %ty_f64, !dbg !259

else106:                                          ; preds = %merge96
  br label %merge107, !dbg !259

merge107:                                         ; preds = %else106
  %name112 = load ptr, ptr %name, align 8, !dbg !259
  %v.i64113 = ptrtoint ptr %name112 to i64, !dbg !259
  %streq114 = call i64 @str_eq(i64 %v.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !259
  %or.l115 = trunc i64 %streq114 to i1, !dbg !259
  br i1 %or.l115, label %or.merge117, label %or.rhs116, !dbg !259

or.rhs116:                                        ; preds = %merge107
  %name118 = load ptr, ptr %name, align 8, !dbg !259
  %v.i64119 = ptrtoint ptr %name118 to i64, !dbg !259
  %streq120 = call i64 @str_eq(i64 %v.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !259
  br label %or.merge117, !dbg !259

or.merge117:                                      ; preds = %or.rhs116, %merge107
  %or121 = phi i64 [ 1, %merge107 ], [ %streq120, %or.rhs116 ], !dbg !259
  %or.l122 = trunc i64 %or121 to i1, !dbg !259
  br i1 %or.l122, label %or.merge124, label %or.rhs123, !dbg !259

or.rhs123:                                        ; preds = %or.merge117
  %name125 = load ptr, ptr %name, align 8, !dbg !259
  %v.i64126 = ptrtoint ptr %name125 to i64, !dbg !259
  %streq127 = call i64 @str_eq(i64 %v.i64126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !259
  br label %or.merge124, !dbg !259

or.merge124:                                      ; preds = %or.rhs123, %or.merge117
  %or128 = phi i64 [ 1, %or.merge117 ], [ %streq127, %or.rhs123 ], !dbg !259
  %cond129 = trunc i64 %or128 to i1, !dbg !259
  br i1 %cond129, label %then130, label %else131, !dbg !259

then130:                                          ; preds = %or.merge124
  %self133 = load ptr, ptr %self, align 8, !dbg !260
  %v.i64134 = ptrtoint ptr %self133 to i64, !dbg !260
  %s.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !260
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 13, !dbg !260
  %ty_ptr = load i64, ptr %field136, align 8, !dbg !260
  ret i64 %ty_ptr, !dbg !260

else131:                                          ; preds = %or.merge124
  br label %merge132, !dbg !260

merge132:                                         ; preds = %else131
  %name137 = load ptr, ptr %name, align 8, !dbg !260
  %v.i64138 = ptrtoint ptr %name137 to i64, !dbg !260
  %streq139 = call i64 @str_eq(i64 %v.i64138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !260
  %or.l140 = trunc i64 %streq139 to i1, !dbg !260
  br i1 %or.l140, label %or.merge142, label %or.rhs141, !dbg !260

or.rhs141:                                        ; preds = %merge132
  %name143 = load ptr, ptr %name, align 8, !dbg !260
  %v.i64144 = ptrtoint ptr %name143 to i64, !dbg !260
  %streq145 = call i64 @str_eq(i64 %v.i64144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !260
  br label %or.merge142, !dbg !260

or.merge142:                                      ; preds = %or.rhs141, %merge132
  %or146 = phi i64 [ 1, %merge132 ], [ %streq145, %or.rhs141 ], !dbg !260
  %cond147 = trunc i64 %or146 to i1, !dbg !260
  br i1 %cond147, label %then148, label %else149, !dbg !260

then148:                                          ; preds = %or.merge142
  %self151 = load ptr, ptr %self, align 8, !dbg !261
  %v.i64152 = ptrtoint ptr %self151 to i64, !dbg !261
  %s.ptr153 = inttoptr i64 %v.i64152 to ptr, !dbg !261
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 13, !dbg !261
  %ty_ptr155 = load i64, ptr %field154, align 8, !dbg !261
  ret i64 %ty_ptr155, !dbg !261

else149:                                          ; preds = %or.merge142
  br label %merge150, !dbg !261

merge150:                                         ; preds = %else149
  %name156 = load ptr, ptr %name, align 8, !dbg !261
  %v.i64157 = ptrtoint ptr %name156 to i64, !dbg !261
  %a.ptr = inttoptr i64 %v.i64157 to ptr, !dbg !261
  %call = call i64 @strlen(ptr %a.ptr), !dbg !261
  %gt = icmp sgt i64 %call, 0, !dbg !261
  %gt.i64 = zext i1 %gt to i64, !dbg !261
  %cond158 = trunc i64 %gt.i64 to i1, !dbg !261
  br i1 %cond158, label %then159, label %else160, !dbg !261

then159:                                          ; preds = %merge150
  %name162 = load ptr, ptr %name, align 8, !dbg !261
  %v.i64163 = ptrtoint ptr %name162 to i64, !dbg !261
  %a.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !261
  %call165 = call i64 @byte_at(ptr %a.ptr164, i64 0), !dbg !261
  %eq = icmp eq i64 %call165, 38, !dbg !261
  %eq.i64 = zext i1 %eq to i64, !dbg !261
  %cond166 = trunc i64 %eq.i64 to i1, !dbg !261
  br i1 %cond166, label %then167, label %else168, !dbg !261

else160:                                          ; preds = %merge150
  br label %merge161, !dbg !262

merge161:                                         ; preds = %else160, %merge169
  %ifval = phi i64 [ 0, %merge169 ], [ 0, %else160 ], !dbg !262
  %self175 = load ptr, ptr %self, align 8, !dbg !262
  %v.i64176 = ptrtoint ptr %self175 to i64, !dbg !262
  %name177 = load ptr, ptr %name, align 8, !dbg !262
  %v.i64178 = ptrtoint ptr %name177 to i64, !dbg !262
  %a.ptr179 = inttoptr i64 %v.i64176 to ptr, !dbg !262
  %a.ptr180 = inttoptr i64 %v.i64178 to ptr, !dbg !262
  %call181 = call i64 @CodegenCtx.lookup_struct_field_count(ptr %a.ptr179, ptr %a.ptr180), !dbg !262
  %gt182 = icmp sgt i64 %call181, 0, !dbg !262
  %gt.i64183 = zext i1 %gt182 to i64, !dbg !262
  %cond184 = trunc i64 %gt.i64183 to i1, !dbg !262
  br i1 %cond184, label %then185, label %else186, !dbg !262

then167:                                          ; preds = %then159
  %self170 = load ptr, ptr %self, align 8, !dbg !262
  %v.i64171 = ptrtoint ptr %self170 to i64, !dbg !262
  %s.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !262
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 13, !dbg !262
  %ty_ptr174 = load i64, ptr %field173, align 8, !dbg !262
  ret i64 %ty_ptr174, !dbg !262

else168:                                          ; preds = %then159
  br label %merge169, !dbg !262

merge169:                                         ; preds = %else168
  br label %merge161, !dbg !262

then185:                                          ; preds = %merge161
  %self188 = load ptr, ptr %self, align 8, !dbg !263
  %v.i64189 = ptrtoint ptr %self188 to i64, !dbg !263
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !263
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 13, !dbg !263
  %ty_ptr192 = load i64, ptr %field191, align 8, !dbg !263
  ret i64 %ty_ptr192, !dbg !263

else186:                                          ; preds = %merge161
  br label %merge187, !dbg !263

merge187:                                         ; preds = %else186
  %self193 = load ptr, ptr %self, align 8, !dbg !263
  %v.i64194 = ptrtoint ptr %self193 to i64, !dbg !263
  %name195 = load ptr, ptr %name, align 8, !dbg !263
  %v.i64196 = ptrtoint ptr %name195 to i64, !dbg !263
  %a.ptr197 = inttoptr i64 %v.i64194 to ptr, !dbg !263
  %a.ptr198 = inttoptr i64 %v.i64196 to ptr, !dbg !263
  %call199 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr197, ptr %a.ptr198), !dbg !263
  %ne = icmp ne i64 %call199, 0, !dbg !263
  %ne.i64 = zext i1 %ne to i64, !dbg !263
  %cond200 = trunc i64 %ne.i64 to i1, !dbg !263
  br i1 %cond200, label %then201, label %else202, !dbg !263

then201:                                          ; preds = %merge187
  %self204 = load ptr, ptr %self, align 8, !dbg !264
  %v.i64205 = ptrtoint ptr %self204 to i64, !dbg !264
  %s.ptr206 = inttoptr i64 %v.i64205 to ptr, !dbg !264
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 13, !dbg !264
  %ty_ptr208 = load i64, ptr %field207, align 8, !dbg !264
  ret i64 %ty_ptr208, !dbg !264

else202:                                          ; preds = %merge187
  br label %merge203, !dbg !264

merge203:                                         ; preds = %else202
  %self209 = load ptr, ptr %self, align 8, !dbg !265
  %v.i64210 = ptrtoint ptr %self209 to i64, !dbg !265
  %s.ptr211 = inttoptr i64 %v.i64210 to ptr, !dbg !265
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 10, !dbg !265
  %ty_i64213 = load i64, ptr %field212, align 8, !dbg !265
  ret i64 %ty_i64213, !dbg !265
}

define i64 @CodegenCtx.lookup_struct_field_count(ptr %0, ptr %1) !dbg !266 {
entry:
  %self = alloca ptr, align 8, !dbg !269
  store ptr %0, ptr %self, align 8, !dbg !269
  %type_name = alloca ptr, align 8, !dbg !269
  store ptr %1, ptr %type_name, align 8, !dbg !269
  %i = alloca i64, align 8, !dbg !273
  %self1 = load ptr, ptr %self, align 8, !dbg !273
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !273
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !273
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30, !dbg !273
  %struct_count_values = load i64, ptr %field, align 8, !dbg !273
  %call = call i64 @List.len(i64 %struct_count_values), !dbg !273
  store i64 %call, ptr %i, align 8, !dbg !273
    #dbg_declare(ptr %i, !268, !DIExpression(), !274)
  br label %while.cond, !dbg !275

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !275
  %gt = icmp sgt i64 %i2, 0, !dbg !275
  %gt.i64 = zext i1 %gt to i64, !dbg !275
  %cond = trunc i64 %gt.i64 to i1, !dbg !275
  br i1 %cond, label %while.body, label %while.end, !dbg !275

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !276
  %sub = sub i64 %i3, 1, !dbg !276
  store i64 %sub, ptr %i, align 8, !dbg !276
  %self4 = load ptr, ptr %self, align 8, !dbg !276
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !276
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !276
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 29, !dbg !276
  %struct_count_names = load i64, ptr %field7, align 8, !dbg !276
  %i8 = load i64, ptr %i, align 8, !dbg !276
  %idx = call i64 @List.__index(i64 %struct_count_names, i64 %i8), !dbg !276
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !276
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !276
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !276
  %cond11 = trunc i64 %streq to i1, !dbg !276
  br i1 %cond11, label %then, label %else, !dbg !276

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !277

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !278
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !278
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !278
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 30, !dbg !278
  %struct_count_values16 = load i64, ptr %field15, align 8, !dbg !278
  %i17 = load i64, ptr %i, align 8, !dbg !278
  %idx18 = call i64 @List.__index(i64 %struct_count_values16, i64 %i17), !dbg !278
  ret i64 %idx18, !dbg !278

else:                                             ; preds = %while.body
  br label %merge, !dbg !278

merge:                                            ; preds = %else
  br label %while.cond, !dbg !278
}

define i64 @CodegenCtx.lookup_enum_llvm_type(ptr %0, ptr %1) !dbg !279 {
entry:
  %self = alloca ptr, align 8, !dbg !282
  store ptr %0, ptr %self, align 8, !dbg !282
  %name = alloca ptr, align 8, !dbg !282
  store ptr %1, ptr %name, align 8, !dbg !282
  %i = alloca i64, align 8, !dbg !286
  %self1 = load ptr, ptr %self, align 8, !dbg !286
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !286
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 34, !dbg !286
  %enum_llvm_types = load i64, ptr %field, align 8, !dbg !286
  %call = call i64 @List.len(i64 %enum_llvm_types), !dbg !286
  store i64 %call, ptr %i, align 8, !dbg !286
    #dbg_declare(ptr %i, !281, !DIExpression(), !287)
  br label %while.cond, !dbg !288

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !288
  %gt = icmp sgt i64 %i2, 0, !dbg !288
  %gt.i64 = zext i1 %gt to i64, !dbg !288
  %cond = trunc i64 %gt.i64 to i1, !dbg !288
  br i1 %cond, label %while.body, label %while.end, !dbg !288

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !289
  %sub = sub i64 %i3, 1, !dbg !289
  store i64 %sub, ptr %i, align 8, !dbg !289
  %self4 = load ptr, ptr %self, align 8, !dbg !289
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !289
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !289
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 33, !dbg !289
  %enum_llvm_names = load i64, ptr %field7, align 8, !dbg !289
  %i8 = load i64, ptr %i, align 8, !dbg !289
  %idx = call i64 @List.__index(i64 %enum_llvm_names, i64 %i8), !dbg !289
  %name9 = load ptr, ptr %name, align 8, !dbg !289
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !289
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !289
  %cond11 = trunc i64 %streq to i1, !dbg !289
  br i1 %cond11, label %then, label %else, !dbg !289

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !290

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !291
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !291
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !291
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 34, !dbg !291
  %enum_llvm_types16 = load i64, ptr %field15, align 8, !dbg !291
  %i17 = load i64, ptr %i, align 8, !dbg !291
  %idx18 = call i64 @List.__index(i64 %enum_llvm_types16, i64 %i17), !dbg !291
  ret i64 %idx18, !dbg !291

else:                                             ; preds = %while.body
  br label %merge, !dbg !291

merge:                                            ; preds = %else
  br label %while.cond, !dbg !291
}

define i64 @CodegenCtx.resolve_fn_ret_llvm_type(ptr %0, ptr %1) !dbg !292 {
entry:
  %self = alloca ptr, align 8, !dbg !265
  store ptr %0, ptr %self, align 8, !dbg !265
  %fn_name = alloca ptr, align 8, !dbg !265
  store ptr %1, ptr %fn_name, align 8, !dbg !265
  %self1 = load ptr, ptr %self, align 8, !dbg !295
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !295
  %fn_name2 = load ptr, ptr %fn_name, align 8, !dbg !295
  %v.i643 = ptrtoint ptr %fn_name2 to i64, !dbg !295
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !295
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !295
  %call = call ptr @CodegenCtx.lookup_fn_ret_type(ptr %a.ptr, ptr %a.ptr4), !dbg !295
  %r.i64 = ptrtoint ptr %call to i64, !dbg !295
  %ret_type = alloca i64, align 8, !dbg !295
  store i64 %r.i64, ptr %ret_type, align 8, !dbg !295
    #dbg_declare(ptr %ret_type, !294, !DIExpression(), !296)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !295
  %cond = trunc i64 %streq to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  %self5 = load ptr, ptr %self, align 8, !dbg !297
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !297
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !297
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !297
  %ty_i64 = load i64, ptr %field, align 8, !dbg !297
  ret i64 %ty_i64, !dbg !297

else:                                             ; preds = %entry
  br label %merge, !dbg !297

merge:                                            ; preds = %else
  %self7 = load ptr, ptr %self, align 8, !dbg !298
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !298
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !298
  %a.ptr10 = inttoptr i64 %r.i64 to ptr, !dbg !298
  %call11 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %a.ptr9, ptr %a.ptr10), !dbg !298
  ret i64 %call11, !dbg !298
}

define void @CodegenCtx.register_fn_type(ptr %0, ptr %1, i64 %2) !dbg !299 {
entry:
  %self = alloca ptr, align 8, !dbg !298
  store ptr %0, ptr %self, align 8, !dbg !298
  %name = alloca ptr, align 8, !dbg !298
  store ptr %1, ptr %name, align 8, !dbg !298
  %ty = alloca i64, align 8, !dbg !298
  store i64 %2, ptr %ty, align 8, !dbg !298
  %self1 = load ptr, ptr %self, align 8, !dbg !298
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !298
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !298
  %fn_type_names = load i64, ptr %field, align 8, !dbg !298
  %name2 = load ptr, ptr %name, align 8, !dbg !298
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !298
  %call = call i64 @List.push(i64 %fn_type_names, i64 %v.i643), !dbg !298
  %self4 = load ptr, ptr %self, align 8, !dbg !298
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !298
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !298
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 42, !dbg !298
  %fn_type_values = load i64, ptr %field7, align 8, !dbg !298
  %ty8 = load i64, ptr %ty, align 8, !dbg !298
  %call9 = call i64 @List.push(i64 %fn_type_values, i64 %ty8), !dbg !298
  ret void, !dbg !298
}

define i64 @CodegenCtx.lookup_fn_type(ptr %0, ptr %1) !dbg !270 {
entry:
  %self = alloca ptr, align 8, !dbg !298
  store ptr %0, ptr %self, align 8, !dbg !298
  %name = alloca ptr, align 8, !dbg !298
  store ptr %1, ptr %name, align 8, !dbg !298
  %i = alloca i64, align 8, !dbg !300
  %self1 = load ptr, ptr %self, align 8, !dbg !300
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !300
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !300
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !300
  %fn_type_names = load i64, ptr %field, align 8, !dbg !300
  %call = call i64 @List.len(i64 %fn_type_names), !dbg !300
  store i64 %call, ptr %i, align 8, !dbg !300
    #dbg_declare(ptr %i, !272, !DIExpression(), !301)
  br label %while.cond, !dbg !302

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !302
  %gt = icmp sgt i64 %i2, 0, !dbg !302
  %gt.i64 = zext i1 %gt to i64, !dbg !302
  %cond = trunc i64 %gt.i64 to i1, !dbg !302
  br i1 %cond, label %while.body, label %while.end, !dbg !302

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !303
  %sub = sub i64 %i3, 1, !dbg !303
  store i64 %sub, ptr %i, align 8, !dbg !303
  %self4 = load ptr, ptr %self, align 8, !dbg !303
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !303
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !303
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 41, !dbg !303
  %fn_type_names8 = load i64, ptr %field7, align 8, !dbg !303
  %i9 = load i64, ptr %i, align 8, !dbg !303
  %idx = call i64 @List.__index(i64 %fn_type_names8, i64 %i9), !dbg !303
  %name10 = load ptr, ptr %name, align 8, !dbg !303
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !303
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !303
  %cond12 = trunc i64 %streq to i1, !dbg !303
  br i1 %cond12, label %then, label %else, !dbg !303

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !269

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !304
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !304
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !304
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 42, !dbg !304
  %fn_type_values = load i64, ptr %field16, align 8, !dbg !304
  %i17 = load i64, ptr %i, align 8, !dbg !304
  %idx18 = call i64 @List.__index(i64 %fn_type_values, i64 %i17), !dbg !304
  ret i64 %idx18, !dbg !304

else:                                             ; preds = %while.body
  br label %merge, !dbg !304

merge:                                            ; preds = %else
  br label %while.cond, !dbg !304
}

define void @CodegenCtx.register_struct_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !305 {
entry:
  %self = alloca ptr, align 8, !dbg !277
  store ptr %0, ptr %self, align 8, !dbg !277
  %name = alloca ptr, align 8, !dbg !277
  store ptr %1, ptr %name, align 8, !dbg !277
  %ty = alloca i64, align 8, !dbg !277
  store i64 %2, ptr %ty, align 8, !dbg !277
  %self1 = load ptr, ptr %self, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !277
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31, !dbg !277
  %struct_llvm_names = load i64, ptr %field, align 8, !dbg !277
  %name2 = load ptr, ptr %name, align 8, !dbg !277
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !277
  %call = call i64 @List.push(i64 %struct_llvm_names, i64 %v.i643), !dbg !277
  %self4 = load ptr, ptr %self, align 8, !dbg !277
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !277
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !277
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 32, !dbg !277
  %struct_llvm_types = load i64, ptr %field7, align 8, !dbg !277
  %ty8 = load i64, ptr %ty, align 8, !dbg !277
  %call9 = call i64 @List.push(i64 %struct_llvm_types, i64 %ty8), !dbg !277
  ret void, !dbg !277
}

define i64 @CodegenCtx.lookup_struct_llvm_type(ptr %0, ptr %1) !dbg !283 {
entry:
  %self = alloca ptr, align 8, !dbg !277
  store ptr %0, ptr %self, align 8, !dbg !277
  %name = alloca ptr, align 8, !dbg !277
  store ptr %1, ptr %name, align 8, !dbg !277
  %i = alloca i64, align 8, !dbg !306
  %self1 = load ptr, ptr %self, align 8, !dbg !306
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !306
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !306
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 32, !dbg !306
  %struct_llvm_types = load i64, ptr %field, align 8, !dbg !306
  %call = call i64 @List.len(i64 %struct_llvm_types), !dbg !306
  store i64 %call, ptr %i, align 8, !dbg !306
    #dbg_declare(ptr %i, !285, !DIExpression(), !307)
  br label %while.cond, !dbg !308

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !308
  %gt = icmp sgt i64 %i2, 0, !dbg !308
  %gt.i64 = zext i1 %gt to i64, !dbg !308
  %cond = trunc i64 %gt.i64 to i1, !dbg !308
  br i1 %cond, label %while.body, label %while.end, !dbg !308

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !309
  %sub = sub i64 %i3, 1, !dbg !309
  store i64 %sub, ptr %i, align 8, !dbg !309
  %self4 = load ptr, ptr %self, align 8, !dbg !309
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !309
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !309
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 31, !dbg !309
  %struct_llvm_names = load i64, ptr %field7, align 8, !dbg !309
  %i8 = load i64, ptr %i, align 8, !dbg !309
  %idx = call i64 @List.__index(i64 %struct_llvm_names, i64 %i8), !dbg !309
  %name9 = load ptr, ptr %name, align 8, !dbg !309
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !309
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !309
  %cond11 = trunc i64 %streq to i1, !dbg !309
  br i1 %cond11, label %then, label %else, !dbg !309

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !282

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !310
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !310
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !310
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 32, !dbg !310
  %struct_llvm_types16 = load i64, ptr %field15, align 8, !dbg !310
  %i17 = load i64, ptr %i, align 8, !dbg !310
  %idx18 = call i64 @List.__index(i64 %struct_llvm_types16, i64 %i17), !dbg !310
  ret i64 %idx18, !dbg !310

else:                                             ; preds = %while.body
  br label %merge, !dbg !310

merge:                                            ; preds = %else
  br label %while.cond, !dbg !310
}

define void @CodegenCtx.register_enum_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !311 {
entry:
  %self = alloca ptr, align 8, !dbg !282
  store ptr %0, ptr %self, align 8, !dbg !282
  %name = alloca ptr, align 8, !dbg !282
  store ptr %1, ptr %name, align 8, !dbg !282
  %ty = alloca i64, align 8, !dbg !282
  store i64 %2, ptr %ty, align 8, !dbg !282
  %self1 = load ptr, ptr %self, align 8, !dbg !282
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !282
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !282
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 33, !dbg !282
  %enum_llvm_names = load i64, ptr %field, align 8, !dbg !282
  %name2 = load ptr, ptr %name, align 8, !dbg !282
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !282
  %call = call i64 @List.push(i64 %enum_llvm_names, i64 %v.i643), !dbg !282
  %self4 = load ptr, ptr %self, align 8, !dbg !282
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !282
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !282
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 34, !dbg !282
  %enum_llvm_types = load i64, ptr %field7, align 8, !dbg !282
  %ty8 = load i64, ptr %ty, align 8, !dbg !282
  %call9 = call i64 @List.push(i64 %enum_llvm_types, i64 %ty8), !dbg !282
  ret void, !dbg !282
}

define i1 @CodegenCtx.enum_type_has_payload(ptr %0, ptr %1) !dbg !312 {
entry:
  %self = alloca ptr, align 8, !dbg !290
  store ptr %0, ptr %self, align 8, !dbg !290
  %type_name = alloca ptr, align 8, !dbg !290
  store ptr %1, ptr %type_name, align 8, !dbg !290
  %i = alloca i64, align 8, !dbg !315
  %self1 = load ptr, ptr %self, align 8, !dbg !315
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !315
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !315
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !315
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !315
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !315
  store i64 %call, ptr %i, align 8, !dbg !315
    #dbg_declare(ptr %i, !314, !DIExpression(), !316)
  br label %while.cond, !dbg !317

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !317
  %gt = icmp sgt i64 %i2, 0, !dbg !317
  %gt.i64 = zext i1 %gt to i64, !dbg !317
  %cond = trunc i64 %gt.i64 to i1, !dbg !317
  br i1 %cond, label %while.body, label %while.end, !dbg !317

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !318
  %sub = sub i64 %i3, 1, !dbg !318
  store i64 %sub, ptr %i, align 8, !dbg !318
  %self4 = load ptr, ptr %self, align 8, !dbg !318
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !318
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !318
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !318
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !318
  %i8 = load i64, ptr %i, align 8, !dbg !318
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !318
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !318
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !318
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !318
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !318
  %call12 = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr11), !dbg !318
  %p.i64 = zext i1 %call12 to i64, !dbg !318
  %and.l = trunc i64 %p.i64 to i1, !dbg !318
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !318

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !319

and.rhs:                                          ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !318
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !318
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !318
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 24, !dbg !318
  %enum_payload_types17 = load i64, ptr %field16, align 8, !dbg !318
  %i18 = load i64, ptr %i, align 8, !dbg !318
  %idx19 = call i64 @List.__index(i64 %enum_payload_types17, i64 %i18), !dbg !318
  %a.ptr20 = inttoptr i64 %idx19 to ptr, !dbg !318
  %call21 = call i1 @str_eq(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !318
  %p.i6422 = zext i1 %call21 to i64, !dbg !318
  %eq = icmp eq i64 %p.i6422, 0, !dbg !318
  %eq.i64 = zext i1 %eq to i64, !dbg !318
  %and.r = trunc i64 %eq.i64 to i1, !dbg !318
  br label %and.merge, !dbg !318

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !318
  %cond23 = trunc i64 %and to i1, !dbg !318
  br i1 %cond23, label %then, label %else, !dbg !318

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !320

else:                                             ; preds = %and.merge
  br label %merge, !dbg !320

merge:                                            ; preds = %else
  br label %while.cond, !dbg !320
}

define void @CodegenCtx.pre_register_payload_enum_types(ptr %0) !dbg !321 {
entry:
  %self = alloca ptr, align 8, !dbg !319
  store ptr %0, ptr %self, align 8, !dbg !319
  %call = call i64 @abi_is_typed(), !dbg !319
  %eq = icmp eq i64 %call, 0, !dbg !319
  %eq.i64 = zext i1 %eq to i64, !dbg !319
  %cond = trunc i64 %eq.i64 to i1, !dbg !319
  br i1 %cond, label %then, label %else, !dbg !319

then:                                             ; preds = %entry
  ret void, !dbg !328

else:                                             ; preds = %entry
  br label %merge, !dbg !328

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !329
  store i64 0, ptr %i, align 8, !dbg !329
    #dbg_declare(ptr %i, !323, !DIExpression(), !330)
  %self1 = load ptr, ptr %self, align 8, !dbg !331
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !331
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !331
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !331
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !331
  %call2 = call i64 @List.len(i64 %enum_payload_types), !dbg !331
  %n = alloca i64, align 8, !dbg !331
  store i64 %call2, ptr %n, align 8, !dbg !331
    #dbg_declare(ptr %n, !324, !DIExpression(), !332)
  %etypes = alloca i64, align 8, !dbg !333
  %call3 = call i64 @List.new(), !dbg !333
  store i64 %call3, ptr %etypes, align 8, !dbg !333
    #dbg_declare(ptr %etypes, !325, !DIExpression(), !334)
  %etypes4 = load i64, ptr %etypes, align 8, !dbg !333
  %self5 = load ptr, ptr %self, align 8, !dbg !333
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !333
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !333
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 7, !dbg !333
  %ty_i8 = load i64, ptr %field8, align 8, !dbg !333
  %call9 = call i64 @List.push(i64 %etypes4, i64 %ty_i8), !dbg !333
  %etypes10 = load i64, ptr %etypes, align 8, !dbg !333
  %self11 = load ptr, ptr %self, align 8, !dbg !333
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !333
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !333
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 10, !dbg !333
  %ty_i64 = load i64, ptr %field14, align 8, !dbg !333
  %call15 = call i64 @List.push(i64 %etypes10, i64 %ty_i64), !dbg !333
  br label %while.cond, !dbg !335

while.cond:                                       ; preds = %merge43, %merge
  %i16 = load i64, ptr %i, align 8, !dbg !335
  %lt = icmp slt i64 %i16, %call2, !dbg !335
  %lt.i64 = zext i1 %lt to i64, !dbg !335
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !335
  br i1 %cond17, label %while.body, label %while.end, !dbg !335

while.body:                                       ; preds = %while.cond
  %self18 = load ptr, ptr %self, align 8, !dbg !336
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !336
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !336
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 21, !dbg !336
  %enum_type_names = load i64, ptr %field21, align 8, !dbg !336
  %i22 = load i64, ptr %i, align 8, !dbg !336
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i22), !dbg !336
  %tn = alloca i64, align 8, !dbg !336
  store i64 %idx, ptr %tn, align 8, !dbg !336
    #dbg_declare(ptr %tn, !326, !DIExpression(), !337)
  %self23 = load ptr, ptr %self, align 8, !dbg !336
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !336
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !336
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 24, !dbg !336
  %enum_payload_types27 = load i64, ptr %field26, align 8, !dbg !336
  %i28 = load i64, ptr %i, align 8, !dbg !336
  %idx29 = call i64 @List.__index(i64 %enum_payload_types27, i64 %i28), !dbg !336
  %a.ptr = inttoptr i64 %idx29 to ptr, !dbg !336
  %call30 = call i1 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !336
  %p.i64 = zext i1 %call30 to i64, !dbg !336
  %eq31 = icmp eq i64 %p.i64, 0, !dbg !336
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !336
  %and.l = trunc i64 %eq.i6432 to i1, !dbg !336
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !336

while.end:                                        ; preds = %while.cond
  ret void, !dbg !338

and.rhs:                                          ; preds = %while.body
  %self33 = load ptr, ptr %self, align 8, !dbg !336
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !336
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !336
  %a.ptr36 = inttoptr i64 %idx to ptr, !dbg !336
  %call37 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr35, ptr %a.ptr36), !dbg !336
  %eq38 = icmp eq i64 %call37, 0, !dbg !336
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !336
  %and.r = trunc i64 %eq.i6439 to i1, !dbg !336
  br label %and.merge, !dbg !336

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6439, %and.rhs ], !dbg !336
  %cond40 = trunc i64 %and to i1, !dbg !336
  br i1 %cond40, label %then41, label %else42, !dbg !336

then41:                                           ; preds = %and.merge
  %self44 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !339
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !339
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !339
  %llvm_ctx = load i64, ptr %field47, align 8, !dbg !339
  %etypes48 = load i64, ptr %etypes, align 8, !dbg !339
  %a.ptr49 = inttoptr i64 %idx to ptr, !dbg !339
  %call50 = call i64 @vela_make_named_struct_typed(i64 %llvm_ctx, ptr %a.ptr49, i64 %etypes48, i64 0), !dbg !339
  %et = alloca i64, align 8, !dbg !339
  store i64 %call50, ptr %et, align 8, !dbg !339
    #dbg_declare(ptr %et, !327, !DIExpression(), !340)
  %self51 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !339
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !339
  %a.ptr54 = inttoptr i64 %idx to ptr, !dbg !339
  call void @CodegenCtx.register_enum_llvm_type(ptr %a.ptr53, ptr %a.ptr54, i64 %call50), !dbg !339
  br label %merge43, !dbg !339

else42:                                           ; preds = %and.merge
  br label %merge43, !dbg !339

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ 0, %then41 ], [ 0, %else42 ], !dbg !339
  %i55 = load i64, ptr %i, align 8, !dbg !338
  %add = add i64 %i55, 1, !dbg !338
  store i64 %add, ptr %i, align 8, !dbg !338
  br label %while.cond, !dbg !338
}

define ptr @codegen_file(ptr %0, ptr %1) !dbg !341 {
entry:
  %file = alloca ptr, align 8, !dbg !338
  store ptr %0, ptr %file, align 8, !dbg !338
  %triple = alloca ptr, align 8, !dbg !338
  store ptr %1, ptr %triple, align 8, !dbg !338
  %ctx = alloca ptr, align 8, !dbg !348
  %file1 = load i64, ptr %file, align 8, !dbg !348
  %xm.ptr = inttoptr i64 %file1 to ptr, !dbg !348
  %fget = call i64 @File.__field_get_filename(ptr %xm.ptr), !dbg !348
  %triple2 = load ptr, ptr %triple, align 8, !dbg !348
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !348
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !348
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !348
  %call = call ptr @CodegenCtx.new(ptr %a.ptr, ptr %a.ptr3), !dbg !348
  %r.i64 = ptrtoint ptr %call to i64, !dbg !348
  store i64 %r.i64, ptr %ctx, align 8, !dbg !348
    #dbg_declare(ptr %ctx, !343, !DIExpression(), !349)
  %file4 = load i64, ptr %file, align 8, !dbg !350
  %xm.ptr5 = inttoptr i64 %file4 to ptr, !dbg !350
  %fget6 = call i64 @File.__field_get_decls(ptr %xm.ptr5), !dbg !350
  %decls = alloca i64, align 8, !dbg !350
  store i64 %fget6, ptr %decls, align 8, !dbg !350
    #dbg_declare(ptr %decls, !344, !DIExpression(), !351)
  %call7 = call i64 @List.len(i64 %fget6), !dbg !352
  %n = alloca i64, align 8, !dbg !352
  store i64 %call7, ptr %n, align 8, !dbg !352
    #dbg_declare(ptr %n, !345, !DIExpression(), !353)
  %i = alloca i64, align 8, !dbg !354
  store i64 0, ptr %i, align 8, !dbg !354
  br label %for.cond, !dbg !354

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !354
  %cmp = icmp slt i64 %i8, %call7, !dbg !354
  br i1 %cmp, label %for.body, label %for.end, !dbg !354

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !355
  %idx = call i64 @List.__index(i64 %fget6, i64 %i9), !dbg !355
  %decl = alloca i64, align 8, !dbg !355
  store i64 %idx, ptr %decl, align 8, !dbg !355
    #dbg_declare(ptr %decl, !346, !DIExpression(), !356)
  %match.res = alloca i64, align 8, !dbg !355
  store i64 0, ptr %match.res, align 8, !dbg !355
  %is.null = icmp eq i64 %idx, 0, !dbg !355
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !355

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !355
  %i.next = add i64 %i.cur, 1, !dbg !355
  store i64 %i.next, ptr %i, align 8, !dbg !355
  br label %for.cond, !dbg !355

for.end:                                          ; preds = %for.cond
  %ctx27 = load ptr, ptr %ctx, align 8, !dbg !355
  %v.i6428 = ptrtoint ptr %ctx27 to i64, !dbg !355
  %call29 = call i64 @pre_register_fn_types(i64 %v.i6428, i64 %fget6), !dbg !355
  %ctx30 = load ptr, ptr %ctx, align 8, !dbg !355
  %v.i6431 = ptrtoint ptr %ctx30 to i64, !dbg !355
  %call32 = call i64 @register_runtime_typed_fns(i64 %v.i6431), !dbg !355
  %ctx33 = load ptr, ptr %ctx, align 8, !dbg !355
  %v.i6434 = ptrtoint ptr %ctx33 to i64, !dbg !355
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !355
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr35), !dbg !355
  %i36 = alloca i64, align 8, !dbg !357
  store i64 0, ptr %i36, align 8, !dbg !357
  br label %for.cond37, !dbg !357

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !355
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !355
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !355
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !355
  br label %tag.done, !dbg !355

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !355
  br label %tag.done, !dbg !355

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !355
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !355
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !355
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !355
  %ctag = zext i8 %ctag.i8 to i64, !dbg !355
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !355
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !355

match.end:                                        ; preds = %match.arm26, %match.arm13, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !355
  br label %for.inc, !dbg !355

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !355
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !355
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !355
  %ctx10 = load ptr, ptr %ctx, align 8, !dbg !355
  %v.i6411 = ptrtoint ptr %ctx10 to i64, !dbg !355
  %call12 = call i64 @pre_register_enum(i64 %v.i6411, i64 %payload), !dbg !355
  store i64 %call12, ptr %match.res, align 8, !dbg !355
  br label %match.end, !dbg !355

match.next:                                       ; preds = %tag.done
  %ctor.ptr14 = call ptr @Decl.Trait(), !dbg !355
  %ctag.ptr15 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr14, i32 0, i32 0, !dbg !355
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !355
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !355
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !355
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !355

match.arm13:                                      ; preds = %match.next
  %subj.ptr220 = inttoptr i64 %idx to ptr, !dbg !355
  %pay.ptr21 = getelementptr inbounds nuw %Decl, ptr %subj.ptr220, i32 0, i32 1, !dbg !355
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !355
  %ctx23 = load ptr, ptr %ctx, align 8, !dbg !355
  %v.i6424 = ptrtoint ptr %ctx23 to i64, !dbg !355
  %call25 = call i64 @pre_register_trait(i64 %v.i6424, i64 %payload22), !dbg !355
  store i64 %call25, ptr %match.res, align 8, !dbg !355
  br label %match.end, !dbg !355

match.next19:                                     ; preds = %match.next
  br label %match.arm26, !dbg !355

match.arm26:                                      ; preds = %match.next19
  br label %match.end, !dbg !355

for.cond37:                                       ; preds = %for.inc39, %for.end
  %i41 = load i64, ptr %i36, align 8, !dbg !357
  %cmp42 = icmp slt i64 %i41, %call7, !dbg !357
  br i1 %cmp42, label %for.body38, label %for.end40, !dbg !357

for.body38:                                       ; preds = %for.cond37
  %i43 = load i64, ptr %i36, align 8, !dbg !358
  %idx44 = call i64 @List.__index(i64 %fget6, i64 %i43), !dbg !358
  %decl45 = alloca i64, align 8, !dbg !358
  store i64 %idx44, ptr %decl45, align 8, !dbg !358
    #dbg_declare(ptr %decl45, !347, !DIExpression(), !359)
  %ctx46 = load ptr, ptr %ctx, align 8, !dbg !358
  %v.i6447 = ptrtoint ptr %ctx46 to i64, !dbg !358
  %call48 = call i64 @codegen_decl(i64 %v.i6447, i64 %idx44), !dbg !358
  br label %for.inc39, !dbg !358

for.inc39:                                        ; preds = %for.body38
  %i.cur49 = load i64, ptr %i36, align 8, !dbg !358
  %i.next50 = add i64 %i.cur49, 1, !dbg !358
  store i64 %i.next50, ptr %i36, align 8, !dbg !358
  br label %for.cond37, !dbg !358

for.end40:                                        ; preds = %for.cond37
  %ctx51 = load ptr, ptr %ctx, align 8, !dbg !360
  %v.i6452 = ptrtoint ptr %ctx51 to i64, !dbg !360
  %ret.ptr = inttoptr i64 %v.i6452 to ptr, !dbg !360
  ret ptr %ret.ptr, !dbg !360
}

declare i64 @File.__field_get_filename(i64)

declare i64 @File.__field_get_decls(i64)

declare i64 @Decl.Enum()

declare i64 @pre_register_enum(i64, i64)

declare i64 @Decl.Trait()

declare i64 @pre_register_trait(i64, i64)

declare i64 @pre_register_fn_types(i64, i64)

declare i64 @register_runtime_typed_fns(i64)

declare i64 @codegen_decl(i64, i64)

define void @codegen_decls(ptr %0, ptr %1) !dbg !361 {
entry:
  %ctx = alloca ptr, align 8, !dbg !360
  store ptr %0, ptr %ctx, align 8, !dbg !360
  %decls = alloca ptr, align 8, !dbg !360
  store ptr %1, ptr %decls, align 8, !dbg !360
  %decls1 = load i64, ptr %decls, align 8, !dbg !366
  %call = call i64 @List.len(i64 %decls1), !dbg !366
  %n = alloca i64, align 8, !dbg !366
  store i64 %call, ptr %n, align 8, !dbg !366
    #dbg_declare(ptr %n, !363, !DIExpression(), !367)
  %i = alloca i64, align 8, !dbg !368
  store i64 0, ptr %i, align 8, !dbg !368
  br label %for.cond, !dbg !368

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !368
  %cmp = icmp slt i64 %i2, %call, !dbg !368
  br i1 %cmp, label %for.body, label %for.end, !dbg !368

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !369
  %i4 = load i64, ptr %i, align 8, !dbg !369
  %idx = call i64 @List.__index(i64 %decls3, i64 %i4), !dbg !369
  %decl = alloca i64, align 8, !dbg !369
  store i64 %idx, ptr %decl, align 8, !dbg !369
    #dbg_declare(ptr %decl, !364, !DIExpression(), !370)
  %match.res = alloca i64, align 8, !dbg !369
  store i64 0, ptr %match.res, align 8, !dbg !369
  %is.null = icmp eq i64 %idx, 0, !dbg !369
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !369

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !369
  %i.next = add i64 %i.cur, 1, !dbg !369
  store i64 %i.next, ptr %i, align 8, !dbg !369
  br label %for.cond, !dbg !369

for.end:                                          ; preds = %for.cond
  %ctx21 = load ptr, ptr %ctx, align 8, !dbg !369
  %v.i6422 = ptrtoint ptr %ctx21 to i64, !dbg !369
  %decls23 = load i64, ptr %decls, align 8, !dbg !369
  %call24 = call i64 @pre_register_fn_types(i64 %v.i6422, i64 %decls23), !dbg !369
  %ctx25 = load ptr, ptr %ctx, align 8, !dbg !369
  %v.i6426 = ptrtoint ptr %ctx25 to i64, !dbg !369
  %call27 = call i64 @register_runtime_typed_fns(i64 %v.i6426), !dbg !369
  %ctx28 = load ptr, ptr %ctx, align 8, !dbg !369
  %v.i6429 = ptrtoint ptr %ctx28 to i64, !dbg !369
  %a.ptr = inttoptr i64 %v.i6429 to ptr, !dbg !369
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr), !dbg !369
  %i30 = alloca i64, align 8, !dbg !371
  store i64 0, ptr %i30, align 8, !dbg !371
  br label %for.cond31, !dbg !371

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !369
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !369
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !369
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !369
  br label %tag.done, !dbg !369

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !369
  br label %tag.done, !dbg !369

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !369
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !369
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !369
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !369
  %ctag = zext i8 %ctag.i8 to i64, !dbg !369
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !369
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !369

match.end:                                        ; preds = %match.arm20, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !369
  br label %for.inc, !dbg !369

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !369
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !369
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !369
  %ctx5 = load ptr, ptr %ctx, align 8, !dbg !369
  %v.i64 = ptrtoint ptr %ctx5 to i64, !dbg !369
  %call6 = call i64 @pre_register_enum(i64 %v.i64, i64 %payload), !dbg !369
  store i64 %call6, ptr %match.res, align 8, !dbg !369
  br label %match.end, !dbg !369

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Trait(), !dbg !369
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !369
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !369
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !369
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !369
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !369

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %idx to ptr, !dbg !369
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !369
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !369
  %ctx17 = load ptr, ptr %ctx, align 8, !dbg !369
  %v.i6418 = ptrtoint ptr %ctx17 to i64, !dbg !369
  %call19 = call i64 @pre_register_trait(i64 %v.i6418, i64 %payload16), !dbg !369
  store i64 %call19, ptr %match.res, align 8, !dbg !369
  br label %match.end, !dbg !369

match.next13:                                     ; preds = %match.next
  br label %match.arm20, !dbg !369

match.arm20:                                      ; preds = %match.next13
  br label %match.end, !dbg !369

for.cond31:                                       ; preds = %for.inc33, %for.end
  %i35 = load i64, ptr %i30, align 8, !dbg !371
  %cmp36 = icmp slt i64 %i35, %call, !dbg !371
  br i1 %cmp36, label %for.body32, label %for.end34, !dbg !371

for.body32:                                       ; preds = %for.cond31
  %decls37 = load i64, ptr %decls, align 8, !dbg !372
  %i38 = load i64, ptr %i30, align 8, !dbg !372
  %idx39 = call i64 @List.__index(i64 %decls37, i64 %i38), !dbg !372
  %decl40 = alloca i64, align 8, !dbg !372
  store i64 %idx39, ptr %decl40, align 8, !dbg !372
    #dbg_declare(ptr %decl40, !365, !DIExpression(), !373)
  %ctx41 = load ptr, ptr %ctx, align 8, !dbg !372
  %v.i6442 = ptrtoint ptr %ctx41 to i64, !dbg !372
  %call43 = call i64 @codegen_decl(i64 %v.i6442, i64 %idx39), !dbg !372
  br label %for.inc33, !dbg !372

for.inc33:                                        ; preds = %for.body32
  %i.cur44 = load i64, ptr %i30, align 8, !dbg !372
  %i.next45 = add i64 %i.cur44, 1, !dbg !372
  store i64 %i.next45, ptr %i30, align 8, !dbg !372
  br label %for.cond31, !dbg !372

for.end34:                                        ; preds = %for.cond31
  %ctx46 = load ptr, ptr %ctx, align 8, !dbg !372
  %v.i6447 = ptrtoint ptr %ctx46 to i64, !dbg !372
  %s.ptr = inttoptr i64 %v.i6447 to ptr, !dbg !372
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 60, !dbg !372
  %test_mode = load i64, ptr %field, align 8, !dbg !372
  %cond = trunc i64 %test_mode to i1, !dbg !372
  br i1 %cond, label %then, label %else, !dbg !372

then:                                             ; preds = %for.end34
  %ctx48 = load ptr, ptr %ctx, align 8, !dbg !372
  %v.i6449 = ptrtoint ptr %ctx48 to i64, !dbg !372
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !372
  call void @codegen_test_harness(ptr %a.ptr50), !dbg !372
  br label %merge, !dbg !372

else:                                             ; preds = %for.end34
  br label %merge, !dbg !372

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !372
  ret void, !dbg !372
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "CodegenCtx.new", linkageName: "CodegenCtx.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17}
!6 = !DILocalVariable(name: "ctx", scope: !2, file: !1, line: 186, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "m", scope: !2, file: !1, line: 187, type: !7)
!9 = !DILocalVariable(name: "tm", scope: !2, file: !1, line: 190, type: !7)
!10 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 193, type: !7)
!11 = !DILocalVariable(name: "dib", scope: !2, file: !1, line: 196, type: !7)
!12 = !DILocalVariable(name: "dif", scope: !2, file: !1, line: 197, type: !7)
!13 = !DILocalVariable(name: "dicu", scope: !2, file: !1, line: 198, type: !7)
!14 = !DILocalVariable(name: "dt_i64", scope: !2, file: !1, line: 203, type: !7)
!15 = !DILocalVariable(name: "dt_f64", scope: !2, file: !1, line: 204, type: !7)
!16 = !DILocalVariable(name: "dt_bool", scope: !2, file: !1, line: 205, type: !7)
!17 = !DILocalVariable(name: "dt_ptr", scope: !2, file: !1, line: 206, type: !7)
!18 = !DILocation(line: 186, column: 9, scope: !2)
!19 = !DILocation(line: 186, scope: !2)
!20 = !DILocation(line: 187, column: 9, scope: !2)
!21 = !DILocation(line: 187, scope: !2)
!22 = !DILocation(line: 190, column: 9, scope: !2)
!23 = !DILocation(line: 190, scope: !2)
!24 = !DILocation(line: 193, column: 9, scope: !2)
!25 = !DILocation(line: 193, scope: !2)
!26 = !DILocation(line: 196, column: 9, scope: !2)
!27 = !DILocation(line: 196, scope: !2)
!28 = !DILocation(line: 197, column: 9, scope: !2)
!29 = !DILocation(line: 197, scope: !2)
!30 = !DILocation(line: 198, column: 9, scope: !2)
!31 = !DILocation(line: 198, scope: !2)
!32 = !DILocation(line: 203, column: 9, scope: !2)
!33 = !DILocation(line: 203, scope: !2)
!34 = !DILocation(line: 204, column: 9, scope: !2)
!35 = !DILocation(line: 204, scope: !2)
!36 = !DILocation(line: 205, column: 9, scope: !2)
!37 = !DILocation(line: 205, scope: !2)
!38 = !DILocation(line: 206, column: 9, scope: !2)
!39 = !DILocation(line: 206, scope: !2)
!40 = !DILocation(line: 208, column: 9, scope: !2)
!41 = distinct !DISubprogram(name: "CodegenCtx.set_debug_loc", linkageName: "CodegenCtx.set_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "loc", scope: !41, file: !1, line: 279, type: !7)
!44 = !DILocation(line: 279, column: 13, scope: !41)
!45 = !DILocation(line: 279, scope: !41)
!46 = distinct !DISubprogram(name: "CodegenCtx.clear_debug_loc", linkageName: "CodegenCtx.clear_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = distinct !DISubprogram(name: "CodegenCtx.emit_var_debug", linkageName: "CodegenCtx.emit_var_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "di_var", scope: !47, file: !1, line: 297, type: !7)
!50 = !DILocalVariable(name: "loc", scope: !47, file: !1, line: 299, type: !7)
!51 = !DILocalVariable(name: "bb", scope: !47, file: !1, line: 300, type: !7)
!52 = !DILocation(line: 295, column: 36, scope: !47)
!53 = !DILocation(line: 296, column: 33, scope: !47)
!54 = !DILocation(line: 297, column: 9, scope: !47)
!55 = !DILocation(line: 297, scope: !47)
!56 = !DILocation(line: 298, column: 26, scope: !47)
!57 = !DILocation(line: 299, column: 9, scope: !47)
!58 = !DILocation(line: 299, scope: !47)
!59 = !DILocation(line: 300, column: 9, scope: !47)
!60 = !DILocation(line: 300, scope: !47)
!61 = distinct !DISubprogram(name: "CodegenCtx.finalize_debug", linkageName: "CodegenCtx.finalize_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 309, column: 31, scope: !61)
!63 = distinct !DISubprogram(name: "CodegenCtx.dispose", linkageName: "CodegenCtx.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = distinct !DISubprogram(name: "CodegenCtx.get_module", linkageName: "CodegenCtx.get_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 331, column: 9, scope: !64)
!66 = distinct !DISubprogram(name: "CodegenCtx.get_target_machine", linkageName: "CodegenCtx.get_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 336, column: 9, scope: !66)
!68 = distinct !DISubprogram(name: "CodegenCtx.get_context", linkageName: "CodegenCtx.get_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 341, column: 9, scope: !68)
!70 = distinct !DISubprogram(name: "CodegenCtx.get_builder", linkageName: "CodegenCtx.get_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 346, column: 9, scope: !70)
!72 = distinct !DISubprogram(name: "CodegenCtx.print_ir", linkageName: "CodegenCtx.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 351, column: 9, scope: !72)
!74 = distinct !DISubprogram(name: "CodegenCtx.verify", linkageName: "CodegenCtx.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "result", scope: !74, file: !1, line: 356, type: !7)
!77 = !DILocation(line: 356, column: 9, scope: !74)
!78 = !DILocation(line: 356, scope: !74)
!79 = !DILocation(line: 357, column: 9, scope: !74)
!80 = distinct !DISubprogram(name: "CodegenCtx.push_scope", linkageName: "CodegenCtx.push_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 365, column: 26, scope: !80)
!82 = distinct !DISubprogram(name: "CodegenCtx.pop_scope", linkageName: "CodegenCtx.pop_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "i", scope: !82, file: !1, line: 370, type: !7)
!85 = !DILocation(line: 370, column: 9, scope: !82)
!86 = !DILocation(line: 370, scope: !82)
!87 = !DILocation(line: 371, column: 9, scope: !82)
!88 = !DILocation(line: 372, column: 15, scope: !82)
!89 = !DILocation(line: 382, column: 26, scope: !82)
!90 = !DILocation(line: 375, column: 32, scope: !82)
!91 = !DILocation(line: 376, column: 33, scope: !82)
!92 = !DILocation(line: 377, column: 36, scope: !82)
!93 = !DILocation(line: 378, column: 32, scope: !82)
!94 = !DILocation(line: 379, column: 32, scope: !82)
!95 = distinct !DISubprogram(name: "CodegenCtx.push_loop", linkageName: "CodegenCtx.push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = distinct !DISubprogram(name: "CodegenCtx.pop_loop", linkageName: "CodegenCtx.pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98}
!98 = !DILocalVariable(name: "n", scope: !96, file: !1, line: 393, type: !7)
!99 = !DILocation(line: 393, column: 9, scope: !96)
!100 = !DILocation(line: 393, scope: !96)
!101 = !DILocation(line: 395, column: 33, scope: !96)
!102 = !DILocation(line: 396, column: 32, scope: !96)
!103 = distinct !DISubprogram(name: "CodegenCtx.loop_break_bb", linkageName: "CodegenCtx.loop_break_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105}
!105 = !DILocalVariable(name: "n", scope: !103, file: !1, line: 402, type: !7)
!106 = !DILocation(line: 402, column: 9, scope: !103)
!107 = !DILocation(line: 402, scope: !103)
!108 = !DILocation(line: 403, column: 21, scope: !103)
!109 = !DILocation(line: 404, column: 9, scope: !103)
!110 = distinct !DISubprogram(name: "CodegenCtx.loop_cont_bb", linkageName: "CodegenCtx.loop_cont_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112}
!112 = !DILocalVariable(name: "n", scope: !110, file: !1, line: 409, type: !7)
!113 = !DILocation(line: 409, column: 9, scope: !110)
!114 = !DILocation(line: 409, scope: !110)
!115 = !DILocation(line: 410, column: 21, scope: !110)
!116 = !DILocation(line: 411, column: 9, scope: !110)
!117 = distinct !DISubprogram(name: "CodegenCtx.define_sym", linkageName: "CodegenCtx.define_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = distinct !DISubprogram(name: "CodegenCtx.define_sym_typed", linkageName: "CodegenCtx.define_sym_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym", linkageName: "CodegenCtx.lookup_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121}
!121 = !DILocalVariable(name: "i", scope: !119, file: !1, line: 435, type: !7)
!122 = !DILocation(line: 435, column: 9, scope: !119)
!123 = !DILocation(line: 435, scope: !119)
!124 = !DILocation(line: 436, column: 9, scope: !119)
!125 = !DILocation(line: 437, column: 15, scope: !119)
!126 = !DILocation(line: 442, column: 9, scope: !119)
!127 = !DILocation(line: 439, column: 17, scope: !119)
!128 = distinct !DISubprogram(name: "CodegenCtx.sym_needs_load", linkageName: "CodegenCtx.sym_needs_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130}
!130 = !DILocalVariable(name: "i", scope: !128, file: !1, line: 447, type: !7)
!131 = !DILocation(line: 447, column: 9, scope: !128)
!132 = !DILocation(line: 447, scope: !128)
!133 = !DILocation(line: 448, column: 9, scope: !128)
!134 = !DILocation(line: 449, column: 15, scope: !128)
!135 = !DILocation(line: 454, column: 9, scope: !128)
!136 = !DILocation(line: 451, column: 17, scope: !128)
!137 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym_type", linkageName: "CodegenCtx.lookup_sym_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139}
!139 = !DILocalVariable(name: "i", scope: !137, file: !1, line: 459, type: !7)
!140 = !DILocation(line: 459, column: 9, scope: !137)
!141 = !DILocation(line: 459, scope: !137)
!142 = !DILocation(line: 460, column: 9, scope: !137)
!143 = !DILocation(line: 461, column: 15, scope: !137)
!144 = !DILocation(line: 466, column: 9, scope: !137)
!145 = !DILocation(line: 463, column: 17, scope: !137)
!146 = distinct !DISubprogram(name: "CodegenCtx.register_fn_ret_type", linkageName: "CodegenCtx.register_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_ret_type", linkageName: "CodegenCtx.lookup_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "i", scope: !147, file: !1, line: 477, type: !7)
!150 = !DILocation(line: 477, column: 9, scope: !147)
!151 = !DILocation(line: 477, scope: !147)
!152 = !DILocation(line: 478, column: 9, scope: !147)
!153 = !DILocation(line: 479, column: 15, scope: !147)
!154 = !DILocation(line: 484, column: 9, scope: !147)
!155 = !DILocation(line: 481, column: 17, scope: !147)
!156 = distinct !DISubprogram(name: "CodegenCtx.register_trait_method", linkageName: "CodegenCtx.register_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = distinct !DISubprogram(name: "CodegenCtx.lookup_trait_method_count", linkageName: "CodegenCtx.lookup_trait_method_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160}
!159 = !DILocalVariable(name: "count", scope: !157, file: !1, line: 500, type: !7)
!160 = !DILocalVariable(name: "i", scope: !157, file: !1, line: 501, type: !7)
!161 = !DILocation(line: 500, column: 9, scope: !157)
!162 = !DILocation(line: 500, scope: !157)
!163 = !DILocation(line: 501, column: 9, scope: !157)
!164 = !DILocation(line: 501, scope: !157)
!165 = !DILocation(line: 502, column: 9, scope: !157)
!166 = !DILocation(line: 503, column: 15, scope: !157)
!167 = !DILocation(line: 508, column: 9, scope: !157)
!168 = !DILocation(line: 505, column: 23, scope: !157)
!169 = distinct !DISubprogram(name: "CodegenCtx.has_trait_method", linkageName: "CodegenCtx.has_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171}
!171 = !DILocalVariable(name: "i", scope: !169, file: !1, line: 513, type: !7)
!172 = !DILocation(line: 513, column: 9, scope: !169)
!173 = !DILocation(line: 513, scope: !169)
!174 = !DILocation(line: 514, column: 9, scope: !169)
!175 = !DILocation(line: 515, column: 15, scope: !169)
!176 = !DILocation(line: 520, column: 9, scope: !169)
!177 = !DILocation(line: 517, column: 17, scope: !169)
!178 = distinct !DISubprogram(name: "CodegenCtx.push_defer", linkageName: "CodegenCtx.push_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!179 = distinct !DISubprogram(name: "CodegenCtx.clear_defers", linkageName: "CodegenCtx.clear_defers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!180 = !DILocation(line: 537, column: 30, scope: !179)
!181 = !DILocation(line: 538, column: 32, scope: !179)
!182 = !DILocation(line: 539, column: 31, scope: !179)
!183 = !DILocation(line: 540, column: 32, scope: !179)
!184 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_name", linkageName: "CodegenCtx.resolve_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!185 = !DILocation(line: 549, column: 29, scope: !184)
!186 = !DILocation(line: 550, column: 29, scope: !184)
!187 = !DILocation(line: 551, column: 27, scope: !184)
!188 = !DILocation(line: 552, column: 27, scope: !184)
!189 = !DILocation(line: 553, column: 28, scope: !184)
!190 = !DILocation(line: 554, column: 28, scope: !184)
!191 = !DILocation(line: 555, column: 28, scope: !184)
!192 = !DILocation(line: 556, column: 28, scope: !184)
!193 = !DILocation(line: 557, column: 28, scope: !184)
!194 = !DILocation(line: 558, column: 28, scope: !184)
!195 = !DILocation(line: 559, column: 28, scope: !184)
!196 = !DILocation(line: 560, column: 28, scope: !184)
!197 = !DILocation(line: 561, column: 31, scope: !184)
!198 = !DILocation(line: 562, column: 29, scope: !184)
!199 = !DILocation(line: 564, column: 9, scope: !184)
!200 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_expr", linkageName: "CodegenCtx.resolve_type_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!201 = !DILocation(line: 578, column: 33, scope: !200)
!202 = !DILocation(line: 580, column: 9, scope: !200)
!203 = !DILocation(line: 571, column: 17, scope: !200)
!204 = !DILocation(line: 573, column: 34, scope: !200)
!205 = !DILocation(line: 574, column: 36, scope: !200)
!206 = !DILocation(line: 575, column: 36, scope: !200)
!207 = !DILocation(line: 576, column: 35, scope: !200)
!208 = !DILocation(line: 577, column: 38, scope: !200)
!209 = distinct !DISubprogram(name: "CodegenCtx.error", linkageName: "CodegenCtx.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = !DILocation(line: 586, column: 21, scope: !209)
!211 = distinct !DISubprogram(name: "CodegenCtx.register_enum_tag", linkageName: "CodegenCtx.register_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = distinct !DISubprogram(name: "CodegenCtx.register_enum_payload", linkageName: "CodegenCtx.register_enum_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!213 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_tag", linkageName: "CodegenCtx.lookup_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215}
!215 = !DILocalVariable(name: "i", scope: !213, file: !1, line: 609, type: !7)
!216 = !DILocation(line: 609, column: 9, scope: !213)
!217 = !DILocation(line: 609, scope: !213)
!218 = !DILocation(line: 610, column: 9, scope: !213)
!219 = !DILocation(line: 611, column: 15, scope: !213)
!220 = !DILocation(line: 616, column: 9, scope: !213)
!221 = !DILocation(line: 613, column: 17, scope: !213)
!222 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_payload_type", linkageName: "CodegenCtx.lookup_enum_payload_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224}
!224 = !DILocalVariable(name: "i", scope: !222, file: !1, line: 621, type: !7)
!225 = !DILocation(line: 621, column: 9, scope: !222)
!226 = !DILocation(line: 621, scope: !222)
!227 = !DILocation(line: 622, column: 9, scope: !222)
!228 = !DILocation(line: 623, column: 15, scope: !222)
!229 = !DILocation(line: 628, column: 9, scope: !222)
!230 = !DILocation(line: 625, column: 17, scope: !222)
!231 = distinct !DISubprogram(name: "CodegenCtx.register_struct_field", linkageName: "CodegenCtx.register_struct_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!232 = distinct !DISubprogram(name: "CodegenCtx.register_struct_count", linkageName: "CodegenCtx.register_struct_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!233 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_index", linkageName: "CodegenCtx.lookup_struct_field_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !234)
!234 = !{!235}
!235 = !DILocalVariable(name: "i", scope: !233, file: !1, line: 649, type: !7)
!236 = !DILocation(line: 649, column: 9, scope: !233)
!237 = !DILocation(line: 649, scope: !233)
!238 = !DILocation(line: 650, column: 9, scope: !233)
!239 = !DILocation(line: 651, column: 15, scope: !233)
!240 = !DILocation(line: 656, column: 9, scope: !233)
!241 = !DILocation(line: 653, column: 17, scope: !233)
!242 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_type", linkageName: "CodegenCtx.lookup_struct_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !243)
!243 = !{!244}
!244 = !DILocalVariable(name: "i", scope: !242, file: !1, line: 660, type: !7)
!245 = !DILocation(line: 660, column: 9, scope: !242)
!246 = !DILocation(line: 660, scope: !242)
!247 = !DILocation(line: 661, column: 9, scope: !242)
!248 = !DILocation(line: 662, column: 15, scope: !242)
!249 = !DILocation(line: 667, column: 9, scope: !242)
!250 = !DILocation(line: 664, column: 17, scope: !242)
!251 = distinct !DISubprogram(name: "CodegenCtx.resolve_vela_to_llvm_type", linkageName: "CodegenCtx.resolve_vela_to_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!252 = !DILocation(line: 671, column: 29, scope: !251)
!253 = !DILocation(line: 672, column: 29, scope: !251)
!254 = !DILocation(line: 673, column: 61, scope: !251)
!255 = !DILocation(line: 674, column: 45, scope: !251)
!256 = !DILocation(line: 675, column: 45, scope: !251)
!257 = !DILocation(line: 676, column: 45, scope: !251)
!258 = !DILocation(line: 677, column: 28, scope: !251)
!259 = !DILocation(line: 678, column: 28, scope: !251)
!260 = !DILocation(line: 679, column: 71, scope: !251)
!261 = !DILocation(line: 680, column: 46, scope: !251)
!262 = !DILocation(line: 683, column: 41, scope: !251)
!263 = !DILocation(line: 685, column: 55, scope: !251)
!264 = !DILocation(line: 686, column: 52, scope: !251)
!265 = !DILocation(line: 687, column: 9, scope: !251)
!266 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_count", linkageName: "CodegenCtx.lookup_struct_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !267)
!267 = !{!268}
!268 = !DILocalVariable(name: "i", scope: !266, file: !1, line: 714, type: !7)
!269 = !DILocation(line: 709, column: 9, scope: !270)
!270 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_type", linkageName: "CodegenCtx.lookup_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !271)
!271 = !{!272}
!272 = !DILocalVariable(name: "i", scope: !270, file: !1, line: 702, type: !7)
!273 = !DILocation(line: 714, column: 9, scope: !266)
!274 = !DILocation(line: 714, scope: !266)
!275 = !DILocation(line: 715, column: 9, scope: !266)
!276 = !DILocation(line: 716, column: 15, scope: !266)
!277 = !DILocation(line: 721, column: 9, scope: !266)
!278 = !DILocation(line: 718, column: 17, scope: !266)
!279 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_llvm_type", linkageName: "CodegenCtx.lookup_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !280)
!280 = !{!281}
!281 = !DILocalVariable(name: "i", scope: !279, file: !1, line: 746, type: !7)
!282 = !DILocation(line: 737, column: 9, scope: !283)
!283 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_llvm_type", linkageName: "CodegenCtx.lookup_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285}
!285 = !DILocalVariable(name: "i", scope: !283, file: !1, line: 730, type: !7)
!286 = !DILocation(line: 746, column: 9, scope: !279)
!287 = !DILocation(line: 746, scope: !279)
!288 = !DILocation(line: 747, column: 9, scope: !279)
!289 = !DILocation(line: 748, column: 15, scope: !279)
!290 = !DILocation(line: 753, column: 9, scope: !279)
!291 = !DILocation(line: 750, column: 17, scope: !279)
!292 = distinct !DISubprogram(name: "CodegenCtx.resolve_fn_ret_llvm_type", linkageName: "CodegenCtx.resolve_fn_ret_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !293)
!293 = !{!294}
!294 = !DILocalVariable(name: "ret_type", scope: !292, file: !1, line: 690, type: !7)
!295 = !DILocation(line: 690, column: 9, scope: !292)
!296 = !DILocation(line: 690, scope: !292)
!297 = !DILocation(line: 691, column: 29, scope: !292)
!298 = !DILocation(line: 692, column: 9, scope: !292)
!299 = distinct !DISubprogram(name: "CodegenCtx.register_fn_type", linkageName: "CodegenCtx.register_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!300 = !DILocation(line: 702, column: 9, scope: !270)
!301 = !DILocation(line: 702, scope: !270)
!302 = !DILocation(line: 703, column: 9, scope: !270)
!303 = !DILocation(line: 704, column: 15, scope: !270)
!304 = !DILocation(line: 706, column: 17, scope: !270)
!305 = distinct !DISubprogram(name: "CodegenCtx.register_struct_llvm_type", linkageName: "CodegenCtx.register_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!306 = !DILocation(line: 730, column: 9, scope: !283)
!307 = !DILocation(line: 730, scope: !283)
!308 = !DILocation(line: 731, column: 9, scope: !283)
!309 = !DILocation(line: 732, column: 15, scope: !283)
!310 = !DILocation(line: 734, column: 17, scope: !283)
!311 = distinct !DISubprogram(name: "CodegenCtx.register_enum_llvm_type", linkageName: "CodegenCtx.register_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!312 = distinct !DISubprogram(name: "CodegenCtx.enum_type_has_payload", linkageName: "CodegenCtx.enum_type_has_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !313)
!313 = !{!314}
!314 = !DILocalVariable(name: "i", scope: !312, file: !1, line: 757, type: !7)
!315 = !DILocation(line: 757, column: 9, scope: !312)
!316 = !DILocation(line: 757, scope: !312)
!317 = !DILocation(line: 758, column: 9, scope: !312)
!318 = !DILocation(line: 759, column: 15, scope: !312)
!319 = !DILocation(line: 764, column: 9, scope: !312)
!320 = !DILocation(line: 761, column: 17, scope: !312)
!321 = distinct !DISubprogram(name: "CodegenCtx.pre_register_payload_enum_types", linkageName: "CodegenCtx.pre_register_payload_enum_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !322)
!322 = !{!323, !324, !325, !326, !327}
!323 = !DILocalVariable(name: "i", scope: !321, file: !1, line: 771, type: !7)
!324 = !DILocalVariable(name: "n", scope: !321, file: !1, line: 772, type: !7)
!325 = !DILocalVariable(name: "etypes", scope: !321, file: !1, line: 773, type: !7)
!326 = !DILocalVariable(name: "tn", scope: !321, file: !1, line: 777, type: !7)
!327 = !DILocalVariable(name: "et", scope: !321, file: !1, line: 779, type: !7)
!328 = !DILocation(line: 770, column: 34, scope: !321)
!329 = !DILocation(line: 771, column: 9, scope: !321)
!330 = !DILocation(line: 771, scope: !321)
!331 = !DILocation(line: 772, column: 9, scope: !321)
!332 = !DILocation(line: 772, scope: !321)
!333 = !DILocation(line: 773, column: 9, scope: !321)
!334 = !DILocation(line: 773, scope: !321)
!335 = !DILocation(line: 776, column: 9, scope: !321)
!336 = !DILocation(line: 777, column: 13, scope: !321)
!337 = !DILocation(line: 777, scope: !321)
!338 = !DILocation(line: 782, column: 15, scope: !321)
!339 = !DILocation(line: 779, column: 17, scope: !321)
!340 = !DILocation(line: 779, scope: !321)
!341 = distinct !DISubprogram(name: "codegen_file", linkageName: "codegen_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !342)
!342 = !{!343, !344, !345, !346, !347}
!343 = !DILocalVariable(name: "ctx", scope: !341, file: !1, line: 794, type: !7)
!344 = !DILocalVariable(name: "decls", scope: !341, file: !1, line: 795, type: !7)
!345 = !DILocalVariable(name: "n", scope: !341, file: !1, line: 796, type: !7)
!346 = !DILocalVariable(name: "decl", scope: !341, file: !1, line: 799, type: !7)
!347 = !DILocalVariable(name: "decl", scope: !341, file: !1, line: 814, type: !7)
!348 = !DILocation(line: 794, column: 5, scope: !341)
!349 = !DILocation(line: 794, scope: !341)
!350 = !DILocation(line: 795, column: 5, scope: !341)
!351 = !DILocation(line: 795, scope: !341)
!352 = !DILocation(line: 796, column: 5, scope: !341)
!353 = !DILocation(line: 796, scope: !341)
!354 = !DILocation(line: 798, column: 5, scope: !341)
!355 = !DILocation(line: 799, column: 9, scope: !341)
!356 = !DILocation(line: 799, scope: !341)
!357 = !DILocation(line: 813, column: 5, scope: !341)
!358 = !DILocation(line: 814, column: 9, scope: !341)
!359 = !DILocation(line: 814, scope: !341)
!360 = !DILocation(line: 817, column: 5, scope: !341)
!361 = distinct !DISubprogram(name: "codegen_decls", linkageName: "codegen_decls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !362)
!362 = !{!363, !364, !365}
!363 = !DILocalVariable(name: "n", scope: !361, file: !1, line: 823, type: !7)
!364 = !DILocalVariable(name: "decl", scope: !361, file: !1, line: 826, type: !7)
!365 = !DILocalVariable(name: "decl", scope: !361, file: !1, line: 841, type: !7)
!366 = !DILocation(line: 823, column: 5, scope: !361)
!367 = !DILocation(line: 823, scope: !361)
!368 = !DILocation(line: 825, column: 5, scope: !361)
!369 = !DILocation(line: 826, column: 9, scope: !361)
!370 = !DILocation(line: 826, scope: !361)
!371 = !DILocation(line: 840, column: 5, scope: !361)
!372 = !DILocation(line: 841, column: 9, scope: !361)
!373 = !DILocation(line: 841, scope: !361)
