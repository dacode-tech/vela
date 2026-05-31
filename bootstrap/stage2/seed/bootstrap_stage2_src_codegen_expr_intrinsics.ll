; ModuleID = 'bootstrap/stage2/src/codegen/expr_intrinsics.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_intrinsics.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"push\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"pop\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"append\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"last\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"first\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"clear\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"reverse\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"set\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"get\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"keys\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"values\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remove\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.27 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"starts_with\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"ends_with\00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"contains\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trim\00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_upper\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_lower\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"replace\00" }>
@.vstr.40 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"index_of\00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"is_empty\00" }>
@.vstr.48 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.52 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"__vela_asm requires at least 6 arguments\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"__vela_volatile_store requires 2 arguments (addr, val)\00" }>
@.vstr.59 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vstore.ptr\00" }>
@.vstr.60 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"__vela_volatile_load requires 1 argument (addr)\00" }>
@.vstr.61 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vload.ptr\00" }>
@.vstr.62 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"vload\00" }>
@.vstr.63 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"__vela_enable_stack requires 1 argument (stack pointer value)\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"memory\00" }>
@.vstr.66 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.69 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.70 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"mov sp, $0\00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"r,\00" }>
@.vstr.72 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86-64\00" }>
@.vstr.75 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"mov $0, %rsp\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"r,\00" }>
@.vstr.77 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"riscv\00" }>
@.vstr.79 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"mv sp, $0\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"r,\00" }>
@.vstr.81 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.82 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"sp16\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"sp.lo\00" }>
@.vstr.85 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sp.shr\00" }>
@.vstr.86 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"sp.hi\00" }>
@.vstr.87 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"spl.ptr\00" }>
@.vstr.88 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"sph.ptr\00" }>
@.vstr.89 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"__vela_enable_stack: unsupported target\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.92 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.93 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.94 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.96 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.97 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.98 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.99 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.100 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.101 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.102 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.103 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.104 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.105 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.106 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.107 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.108 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.109 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.110 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.111 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.112 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.113 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.114 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.115 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.116 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.117 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.118 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.119 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.120 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"size_of: missing type argument\00" }>
@.vstr.121 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"size_of: expected exactly 1 type argument\00" }>
@.vstr.122 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"size_of: expected 0 value arguments\00" }>
@.vstr.123 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.124 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"size_of: only named types supported (not generic/ref/slice)\00" }>
@.vstr.125 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"align_of: missing type argument\00" }>
@.vstr.126 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"align_of: expected exactly 1 type argument\00" }>
@.vstr.127 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"align_of: expected 0 value arguments\00" }>
@.vstr.128 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.129 = internal constant <{ i64, [61 x i8] }> <{ i64 60, [61 x i8] c"align_of: only named types supported (not generic/ref/slice)\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @stackless_pre_stack_set(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMSetVolatile(i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @vela_build_inline_asm_void(i64, i64, i64, i64, i64)

declare i64 @vela_build_inline_asm_i64(i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_asm_wrap_brace(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @abi_is_typed()

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMBuildLShr(i64, i64, i64, i64)

declare i64 @lookup_sym(i64, i64)

define i64 @auto_declare_fn(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %name = alloca i64, align 8
  store i64 %1, ptr %name, align 8
  %arg_count = alloca i64, align 8
  store i64 %2, ptr %arg_count, align 8
  %call = call i64 @abi_is_typed()
  %ne = icmp ne i64 %call, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !9, !tbaa !10
  %name2 = load i64, ptr %name, align 8, !dbg !9, !tbaa !10
  %call3 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %name2), !dbg !9
  %typed = alloca i64, align 8, !dbg !9
  store i64 %call3, ptr %typed, align 8, !dbg !9
    #dbg_declare(ptr %typed, !6, !DIExpression(), !14)
  %ne4 = icmp ne i64 %call3, 0, !dbg !9
  %ne.i645 = zext i1 %ne4 to i64, !dbg !9
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !9
  br i1 %cond6, label %then7, label %else8, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !15
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !16, !tbaa !10
  %call14 = call i64 @codegen_target_ty_size(i64 %ctx13), !dbg !16
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !16, !tbaa !10
  %call16 = call i64 @codegen_target_ty_size(i64 %ctx15), !dbg !16
  %arg_count17 = load i64, ptr %arg_count, align 8, !dbg !16, !tbaa !10
  %call18 = call i64 @vela_make_fn_type_i64(i64 %call14, i64 %call16, i64 %arg_count17, i64 0), !dbg !16
  %fn_ty = alloca i64, align 8, !dbg !16
  store i64 %call18, ptr %fn_ty, align 8, !dbg !16
    #dbg_declare(ptr %fn_ty, !8, !DIExpression(), !17)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !10
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !18
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !18
  %module22 = load i64, ptr %field21, align 8, !dbg !18
  %name23 = load i64, ptr %name, align 8, !dbg !18, !tbaa !10
  %call24 = call i64 @LLVMAddFunction(i64 %module22, i64 %name23, i64 %call18), !dbg !18
  ret i64 %call24, !dbg !18

then7:                                            ; preds = %then
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !10
  %s.ptr = inttoptr i64 %ctx10 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %module = load i64, ptr %field, align 8, !dbg !15
  %name11 = load i64, ptr %name, align 8, !dbg !15, !tbaa !10
  %call12 = call i64 @LLVMAddFunction(i64 %module, i64 %name11, i64 %call3), !dbg !15
  ret i64 %call12, !dbg !15

else8:                                            ; preds = %then
  br label %merge9, !dbg !15

merge9:                                           ; preds = %else8
  br label %merge, !dbg !15
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

define i64 @get_or_declare_fn(i64 %0, i64 %1, i64 %2) !dbg !19 {
entry:
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %ctx, align 8, !dbg !18
  %name = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %name, align 8, !dbg !18
  %arg_count = alloca i64, align 8, !dbg !18
  store i64 %2, ptr %arg_count, align 8, !dbg !18
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !10
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !22
  %module = load i64, ptr %field, align 8, !dbg !22
  %name2 = load i64, ptr %name, align 8, !dbg !22, !tbaa !10
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !22
  %existing = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %existing, align 8, !dbg !22
    #dbg_declare(ptr %existing, !21, !DIExpression(), !23)
  %ne = icmp ne i64 %call, 0, !dbg !22
  %ne.i64 = zext i1 %ne to i64, !dbg !22
  %cond = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 %call, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !10
  %name4 = load i64, ptr %name, align 8, !dbg !25, !tbaa !10
  %arg_count5 = load i64, ptr %arg_count, align 8, !dbg !25, !tbaa !10
  %call6 = call i64 @auto_declare_fn(i64 %ctx3, i64 %name4, i64 %arg_count5), !dbg !25
  ret i64 %call6, !dbg !25
}

define i64 @guess_receiver_type(i64 %0, i64 %1, i64 %2) !dbg !26 {
entry:
  %ctx = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %ctx, align 8, !dbg !25
  %method = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %method, align 8, !dbg !25
  %arg_count = alloca i64, align 8, !dbg !25
  store i64 %2, ptr %arg_count, align 8, !dbg !25
  %method1 = load i64, ptr %method, align 8, !dbg !25, !tbaa !10
  %call = call i64 @__expr_str_eq(i64 %method1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !25
  %cond = trunc i64 %call to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %method2 = load i64, ptr %method, align 8, !dbg !27, !tbaa !10
  %call3 = call i64 @__expr_str_eq(i64 %method2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !27
  %cond4 = trunc i64 %call3 to i1, !dbg !27
  br i1 %cond4, label %then5, label %else6, !dbg !27

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !28

else6:                                            ; preds = %merge
  br label %merge7, !dbg !28

merge7:                                           ; preds = %else6
  %method8 = load i64, ptr %method, align 8, !dbg !28, !tbaa !10
  %call9 = call i64 @__expr_str_eq(i64 %method8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !28
  %cond10 = trunc i64 %call9 to i1, !dbg !28
  br i1 %cond10, label %then11, label %else12, !dbg !28

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !29

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !29

merge13:                                          ; preds = %else12
  %method14 = load i64, ptr %method, align 8, !dbg !29, !tbaa !10
  %call15 = call i64 @__expr_str_eq(i64 %method14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !29
  %cond16 = trunc i64 %call15 to i1, !dbg !29
  br i1 %cond16, label %then17, label %else18, !dbg !29

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !30

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !30

merge19:                                          ; preds = %else18
  %method20 = load i64, ptr %method, align 8, !dbg !30, !tbaa !10
  %call21 = call i64 @__expr_str_eq(i64 %method20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !30
  %cond22 = trunc i64 %call21 to i1, !dbg !30
  br i1 %cond22, label %then23, label %else24, !dbg !30

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !31

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !31

merge25:                                          ; preds = %else24
  %method26 = load i64, ptr %method, align 8, !dbg !31, !tbaa !10
  %call27 = call i64 @__expr_str_eq(i64 %method26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !31
  %cond28 = trunc i64 %call27 to i1, !dbg !31
  br i1 %cond28, label %then29, label %else30, !dbg !31

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !32

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !32

merge31:                                          ; preds = %else30
  %method32 = load i64, ptr %method, align 8, !dbg !32, !tbaa !10
  %call33 = call i64 @__expr_str_eq(i64 %method32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !32
  %cond34 = trunc i64 %call33 to i1, !dbg !32
  br i1 %cond34, label %then35, label %else36, !dbg !32

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !33

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !33

merge37:                                          ; preds = %else36
  %method38 = load i64, ptr %method, align 8, !dbg !33, !tbaa !10
  %call39 = call i64 @__expr_str_eq(i64 %method38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !33
  %cond40 = trunc i64 %call39 to i1, !dbg !33
  br i1 %cond40, label %then41, label %else42, !dbg !33

then41:                                           ; preds = %merge37
  %arg_count44 = load i64, ptr %arg_count, align 8, !dbg !33, !tbaa !10
  %ge = icmp sge i64 %arg_count44, 2, !dbg !33
  %ge.i64 = zext i1 %ge to i64, !dbg !33
  %cond45 = trunc i64 %ge.i64 to i1, !dbg !33
  br i1 %cond45, label %then46, label %else47, !dbg !33

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !34

merge43:                                          ; preds = %else42
  %method49 = load i64, ptr %method, align 8, !dbg !34, !tbaa !10
  %call50 = call i64 @__expr_str_eq(i64 %method49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !34
  %cond51 = trunc i64 %call50 to i1, !dbg !34
  br i1 %cond51, label %then52, label %else53, !dbg !34

then46:                                           ; preds = %then41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !35

else47:                                           ; preds = %then41
  br label %merge48, !dbg !35

merge48:                                          ; preds = %else47
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !34

then52:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !36

else53:                                           ; preds = %merge43
  br label %merge54, !dbg !36

merge54:                                          ; preds = %else53
  %method55 = load i64, ptr %method, align 8, !dbg !36, !tbaa !10
  %call56 = call i64 @__expr_str_eq(i64 %method55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !36
  %cond57 = trunc i64 %call56 to i1, !dbg !36
  br i1 %cond57, label %then58, label %else59, !dbg !36

then58:                                           ; preds = %merge54
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !37

else59:                                           ; preds = %merge54
  br label %merge60, !dbg !37

merge60:                                          ; preds = %else59
  %method61 = load i64, ptr %method, align 8, !dbg !37, !tbaa !10
  %call62 = call i64 @__expr_str_eq(i64 %method61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !37
  %cond63 = trunc i64 %call62 to i1, !dbg !37
  br i1 %cond63, label %then64, label %else65, !dbg !37

then64:                                           ; preds = %merge60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !38

else65:                                           ; preds = %merge60
  br label %merge66, !dbg !38

merge66:                                          ; preds = %else65
  %method67 = load i64, ptr %method, align 8, !dbg !38, !tbaa !10
  %call68 = call i64 @__expr_str_eq(i64 %method67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !38
  %cond69 = trunc i64 %call68 to i1, !dbg !38
  br i1 %cond69, label %then70, label %else71, !dbg !38

then70:                                           ; preds = %merge66
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !39

else71:                                           ; preds = %merge66
  br label %merge72, !dbg !39

merge72:                                          ; preds = %else71
  %method73 = load i64, ptr %method, align 8, !dbg !39, !tbaa !10
  %call74 = call i64 @__expr_str_eq(i64 %method73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !39
  %cond75 = trunc i64 %call74 to i1, !dbg !39
  br i1 %cond75, label %then76, label %else77, !dbg !39

then76:                                           ; preds = %merge72
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !40

else77:                                           ; preds = %merge72
  br label %merge78, !dbg !40

merge78:                                          ; preds = %else77
  %method79 = load i64, ptr %method, align 8, !dbg !40, !tbaa !10
  %call80 = call i64 @__expr_str_eq(i64 %method79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !40
  %cond81 = trunc i64 %call80 to i1, !dbg !40
  br i1 %cond81, label %then82, label %else83, !dbg !40

then82:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !41

else83:                                           ; preds = %merge78
  br label %merge84, !dbg !41

merge84:                                          ; preds = %else83
  %method85 = load i64, ptr %method, align 8, !dbg !41, !tbaa !10
  %call86 = call i64 @__expr_str_eq(i64 %method85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !41
  %cond87 = trunc i64 %call86 to i1, !dbg !41
  br i1 %cond87, label %then88, label %else89, !dbg !41

then88:                                           ; preds = %merge84
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !42

else89:                                           ; preds = %merge84
  br label %merge90, !dbg !42

merge90:                                          ; preds = %else89
  %method91 = load i64, ptr %method, align 8, !dbg !42, !tbaa !10
  %call92 = call i64 @__expr_str_eq(i64 %method91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !42
  %cond93 = trunc i64 %call92 to i1, !dbg !42
  br i1 %cond93, label %then94, label %else95, !dbg !42

then94:                                           ; preds = %merge90
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !43

else95:                                           ; preds = %merge90
  br label %merge96, !dbg !43

merge96:                                          ; preds = %else95
  %method97 = load i64, ptr %method, align 8, !dbg !43, !tbaa !10
  %call98 = call i64 @__expr_str_eq(i64 %method97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !43
  %cond99 = trunc i64 %call98 to i1, !dbg !43
  br i1 %cond99, label %then100, label %else101, !dbg !43

then100:                                          ; preds = %merge96
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !44

else101:                                          ; preds = %merge96
  br label %merge102, !dbg !44

merge102:                                         ; preds = %else101
  %method103 = load i64, ptr %method, align 8, !dbg !44, !tbaa !10
  %call104 = call i64 @__expr_str_eq(i64 %method103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !44
  %cond105 = trunc i64 %call104 to i1, !dbg !44
  br i1 %cond105, label %then106, label %else107, !dbg !44

then106:                                          ; preds = %merge102
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !45

else107:                                          ; preds = %merge102
  br label %merge108, !dbg !45

merge108:                                         ; preds = %else107
  %method109 = load i64, ptr %method, align 8, !dbg !45, !tbaa !10
  %call110 = call i64 @__expr_str_eq(i64 %method109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !45
  %cond111 = trunc i64 %call110 to i1, !dbg !45
  br i1 %cond111, label %then112, label %else113, !dbg !45

then112:                                          ; preds = %merge108
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !46

else113:                                          ; preds = %merge108
  br label %merge114, !dbg !46

merge114:                                         ; preds = %else113
  %method115 = load i64, ptr %method, align 8, !dbg !46, !tbaa !10
  %call116 = call i64 @__expr_str_eq(i64 %method115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !46
  %cond117 = trunc i64 %call116 to i1, !dbg !46
  br i1 %cond117, label %then118, label %else119, !dbg !46

then118:                                          ; preds = %merge114
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !47

else119:                                          ; preds = %merge114
  br label %merge120, !dbg !47

merge120:                                         ; preds = %else119
  %method121 = load i64, ptr %method, align 8, !dbg !47, !tbaa !10
  %call122 = call i64 @__expr_str_eq(i64 %method121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !47
  %cond123 = trunc i64 %call122 to i1, !dbg !47
  br i1 %cond123, label %then124, label %else125, !dbg !47

then124:                                          ; preds = %merge120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !48

else125:                                          ; preds = %merge120
  br label %merge126, !dbg !48

merge126:                                         ; preds = %else125
  %method127 = load i64, ptr %method, align 8, !dbg !48, !tbaa !10
  %call128 = call i64 @__expr_str_eq(i64 %method127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !48
  %cond129 = trunc i64 %call128 to i1, !dbg !48
  br i1 %cond129, label %then130, label %else131, !dbg !48

then130:                                          ; preds = %merge126
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !49

else131:                                          ; preds = %merge126
  br label %merge132, !dbg !49

merge132:                                         ; preds = %else131
  %method133 = load i64, ptr %method, align 8, !dbg !49, !tbaa !10
  %call134 = call i64 @__expr_str_eq(i64 %method133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !49
  %cond135 = trunc i64 %call134 to i1, !dbg !49
  br i1 %cond135, label %then136, label %else137, !dbg !49

then136:                                          ; preds = %merge132
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !50

else137:                                          ; preds = %merge132
  br label %merge138, !dbg !50

merge138:                                         ; preds = %else137
  %method139 = load i64, ptr %method, align 8, !dbg !50, !tbaa !10
  %call140 = call i64 @__expr_str_eq(i64 %method139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !50
  %cond141 = trunc i64 %call140 to i1, !dbg !50
  br i1 %cond141, label %then142, label %else143, !dbg !50

then142:                                          ; preds = %merge138
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !51

else143:                                          ; preds = %merge138
  br label %merge144, !dbg !51

merge144:                                         ; preds = %else143
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !52
}

define i64 @resolve_guessed_method(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !53 {
entry:
  %ctx = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %ctx, align 8, !dbg !52
  %guessed = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %guessed, align 8, !dbg !52
  %method = alloca i64, align 8, !dbg !52
  store i64 %2, ptr %method, align 8, !dbg !52
  %total_args = alloca i64, align 8, !dbg !52
  store i64 %3, ptr %total_args, align 8, !dbg !52
  %guessed1 = load i64, ptr %guessed, align 8, !dbg !52, !tbaa !10
  %call = call i64 @__expr_str_eq(i64 %guessed1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !52
  %cond = trunc i64 %call to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !10
  %method3 = load i64, ptr %method, align 8, !dbg !56, !tbaa !10
  %total_args4 = load i64, ptr %total_args, align 8, !dbg !56, !tbaa !10
  %call5 = call i64 @get_or_declare_fn(i64 %ctx2, i64 %method3, i64 %total_args4), !dbg !56
  ret i64 %call5, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %guessed6 = load i64, ptr %guessed, align 8, !dbg !57, !tbaa !10
  %method7 = load i64, ptr %method, align 8, !dbg !57, !tbaa !10
  %call8 = call i64 @vela_str_concat3(i64 %guessed6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %method7), !dbg !57
  %qualified = alloca i64, align 8, !dbg !57
  store i64 %call8, ptr %qualified, align 8, !dbg !57
    #dbg_declare(ptr %qualified, !55, !DIExpression(), !58)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !59, !tbaa !10
  %total_args10 = load i64, ptr %total_args, align 8, !dbg !59, !tbaa !10
  %call11 = call i64 @get_or_declare_fn(i64 %ctx9, i64 %call8, i64 %total_args10), !dbg !59
  ret i64 %call11, !dbg !59
}

define i64 @codegen_inline_asm(i64 %0, i64 %1) !dbg !60 {
entry:
  %ctx = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %ctx, align 8, !dbg !59
  %e = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %e, align 8, !dbg !59
  %e1 = load i64, ptr %e, align 8, !dbg !78, !tbaa !10
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !78
  %args = load i64, ptr %field, align 8, !dbg !78
  %args2 = alloca i64, align 8, !dbg !78
  store i64 %args, ptr %args2, align 8, !dbg !78
    #dbg_declare(ptr %args2, !62, !DIExpression(), !79)
  %call = call i64 @List.len(i64 %args), !dbg !80
  %arg_count = alloca i64, align 8, !dbg !80
  store i64 %call, ptr %arg_count, align 8, !dbg !80
    #dbg_declare(ptr %arg_count, !63, !DIExpression(), !81)
  %lt = icmp slt i64 %call, 6, !dbg !80
  %lt.i64 = zext i1 %lt to i64, !dbg !80
  %cond = trunc i64 %lt.i64 to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !10
  %call4 = call i64 @CodegenCtx.error(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !80
  ret i64 0, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %args, i64 0), !dbg !83
  %call5 = call i64 @codegen_asm_get_string_arg(i64 %idx), !dbg !83
  %arch = alloca i64, align 8, !dbg !83
  store i64 %call5, ptr %arch, align 8, !dbg !83
    #dbg_declare(ptr %arch, !64, !DIExpression(), !84)
  %call6 = call i64 @strlen(i64 %call5), !dbg !83
  %gt = icmp sgt i64 %call6, 0, !dbg !83
  %gt.i64 = zext i1 %gt to i64, !dbg !83
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !83
  br i1 %cond7, label %then8, label %else9, !dbg !83

then8:                                            ; preds = %merge
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !83, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !83
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !83
  %target_triple = load i64, ptr %field13, align 8, !dbg !83
  %call14 = call i64 @codegen_asm_arch_matches(i64 %target_triple, i64 %call5), !dbg !83
  %not.cmp = icmp eq i64 %call14, 0, !dbg !83
  %not = zext i1 %not.cmp to i64, !dbg !83
  %cond15 = trunc i64 %not to i1, !dbg !83
  br i1 %cond15, label %then16, label %else17, !dbg !83

else9:                                            ; preds = %merge
  br label %merge10, !dbg !85

merge10:                                          ; preds = %else9, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else9 ], !dbg !85
  %idx19 = call i64 @List.__index(i64 %args, i64 1), !dbg !86
  %call20 = call i64 @codegen_asm_get_string_arg(i64 %idx19), !dbg !86
  %template = alloca i64, align 8, !dbg !86
  store i64 %call20, ptr %template, align 8, !dbg !86
    #dbg_declare(ptr %template, !65, !DIExpression(), !87)
  %idx21 = call i64 @List.__index(i64 %args, i64 2), !dbg !88
  %call22 = call i64 @codegen_asm_get_string_arg(i64 %idx21), !dbg !88
  %constraints = alloca i64, align 8, !dbg !88
  store i64 %call22, ptr %constraints, align 8, !dbg !88
    #dbg_declare(ptr %constraints, !66, !DIExpression(), !89)
  %n_outputs = alloca i64, align 8, !dbg !90
  store i64 0, ptr %n_outputs, align 8, !dbg !90, !tbaa !10
    #dbg_declare(ptr %n_outputs, !67, !DIExpression(), !91)
  %idx23 = call i64 @List.__index(i64 %args, i64 3), !dbg !90
  %match.res = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res, align 8, !dbg !90
  %tag = and i64 %idx23, 255, !dbg !90
  %match.cmp = icmp eq i64 %tag, 1, !dbg !90
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !90

then16:                                           ; preds = %then8
  ret i64 0, !dbg !85

else17:                                           ; preds = %then8
  br label %merge18, !dbg !85

merge18:                                          ; preds = %else17
  br label %merge10, !dbg !85

match.end:                                        ; preds = %match.arm31, %merge29
  %match.val = load i64, ptr %match.res, align 8, !dbg !92
  %is_volatile = alloca i64, align 8, !dbg !93
  store i64 1, ptr %is_volatile, align 8, !dbg !93, !tbaa !10
    #dbg_declare(ptr %is_volatile, !69, !DIExpression(), !94)
  %idx32 = call i64 @List.__index(i64 %args, i64 4), !dbg !93
  %match.res33 = alloca i64, align 8, !dbg !93
  store i64 0, ptr %match.res33, align 8, !dbg !93
  %tag34 = and i64 %idx32, 255, !dbg !93
  %match.cmp37 = icmp eq i64 %tag34, 1, !dbg !93
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !93

match.arm:                                        ; preds = %merge10
  %payload = ashr i64 %idx23, 8, !dbg !90
  %call24 = call i64 @IntLitExpr.__field_get_value(i64 %payload), !dbg !95
  %nval = alloca i64, align 8, !dbg !95
  store i64 %call24, ptr %nval, align 8, !dbg !95
    #dbg_declare(ptr %nval, !68, !DIExpression(), !96)
  %call25 = call i64 @__expr_str_eq(i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !95
  %cond26 = trunc i64 %call25 to i1, !dbg !95
  br i1 %cond26, label %then27, label %else28, !dbg !95

match.next:                                       ; preds = %merge10
  br label %match.arm31, !dbg !92

then27:                                           ; preds = %match.arm
  store i64 1, ptr %n_outputs, align 8, !dbg !92, !tbaa !10
  br label %merge29, !dbg !92

else28:                                           ; preds = %match.arm
  br label %merge29, !dbg !92

merge29:                                          ; preds = %else28, %then27
  %ifval30 = phi i64 [ 1, %then27 ], [ 0, %else28 ], !dbg !92
  store i64 %ifval30, ptr %match.res, align 8, !dbg !92
  br label %match.end, !dbg !92

match.arm31:                                      ; preds = %match.next
  br label %match.end, !dbg !92

match.end35:                                      ; preds = %match.arm47, %merge45
  %match.val48 = load i64, ptr %match.res33, align 8, !dbg !97
  %idx49 = call i64 @List.__index(i64 %args, i64 5), !dbg !98
  %call50 = call i64 @codegen_asm_get_string_arg(i64 %idx49), !dbg !98
  %out_var_name = alloca i64, align 8, !dbg !98
  store i64 %call50, ptr %out_var_name, align 8, !dbg !98
    #dbg_declare(ptr %out_var_name, !71, !DIExpression(), !99)
  %n_inputs = alloca i64, align 8, !dbg !100
  store i64 0, ptr %n_inputs, align 8, !dbg !100, !tbaa !10
    #dbg_declare(ptr %n_inputs, !72, !DIExpression(), !101)
  %gt51 = icmp sgt i64 %call, 6, !dbg !100
  %gt.i6452 = zext i1 %gt51 to i64, !dbg !100
  %cond53 = trunc i64 %gt.i6452 to i1, !dbg !100
  br i1 %cond53, label %then54, label %else55, !dbg !100

match.arm36:                                      ; preds = %match.end
  %payload39 = ashr i64 %idx32, 8, !dbg !93
  %call40 = call i64 @IntLitExpr.__field_get_value(i64 %payload39), !dbg !102
  %val = alloca i64, align 8, !dbg !102
  store i64 %call40, ptr %val, align 8, !dbg !102
    #dbg_declare(ptr %val, !70, !DIExpression(), !103)
  %call41 = call i64 @__expr_str_eq(i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !102
  %cond42 = trunc i64 %call41 to i1, !dbg !102
  br i1 %cond42, label %then43, label %else44, !dbg !102

match.next38:                                     ; preds = %match.end
  br label %match.arm47, !dbg !97

then43:                                           ; preds = %match.arm36
  store i64 0, ptr %is_volatile, align 8, !dbg !97, !tbaa !10
  br label %merge45, !dbg !97

else44:                                           ; preds = %match.arm36
  br label %merge45, !dbg !97

merge45:                                          ; preds = %else44, %then43
  %ifval46 = phi i64 [ 0, %then43 ], [ 0, %else44 ], !dbg !97
  store i64 %ifval46, ptr %match.res33, align 8, !dbg !97
  br label %match.end35, !dbg !97

match.arm47:                                      ; preds = %match.next38
  br label %match.end35, !dbg !97

then54:                                           ; preds = %match.end35
  %sub = sub i64 %call, 6, !dbg !104
  store i64 %sub, ptr %n_inputs, align 8, !dbg !104, !tbaa !10
  br label %merge56, !dbg !104

else55:                                           ; preds = %match.end35
  br label %merge56, !dbg !104

merge56:                                          ; preds = %else55, %then54
  %ifval57 = phi i64 [ %sub, %then54 ], [ 0, %else55 ], !dbg !104
  %n_outputs58 = load i64, ptr %n_outputs, align 8, !dbg !104, !tbaa !10
  %eq = icmp eq i64 %n_outputs58, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %and.l = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !104

and.rhs:                                          ; preds = %merge56
  %n_inputs59 = load i64, ptr %n_inputs, align 8, !dbg !104, !tbaa !10
  %eq60 = icmp eq i64 %n_inputs59, 0, !dbg !104
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !104
  %and.r = trunc i64 %eq.i6461 to i1, !dbg !104
  br label %and.merge, !dbg !104

and.merge:                                        ; preds = %and.rhs, %merge56
  %and = phi i64 [ 0, %merge56 ], [ %eq.i6461, %and.rhs ], !dbg !104
  %cond62 = trunc i64 %and to i1, !dbg !104
  br i1 %cond62, label %then63, label %else64, !dbg !104

then63:                                           ; preds = %and.merge
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !104, !tbaa !10
  %s.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !104
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 2, !dbg !104
  %builder = load i64, ptr %field68, align 8, !dbg !104
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !104, !tbaa !10
  %s.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !104
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 0, !dbg !104
  %llvm_ctx = load i64, ptr %field71, align 8, !dbg !104
  %is_volatile72 = load i64, ptr %is_volatile, align 8, !dbg !104, !tbaa !10
  %call73 = call i64 @vela_build_inline_asm_void(i64 %builder, i64 %llvm_ctx, i64 %call20, i64 %call22, i64 %is_volatile72), !dbg !104
  ret i64 0, !dbg !105

else64:                                           ; preds = %and.merge
  br label %merge65, !dbg !105

merge65:                                          ; preds = %else64
  %input_vals = alloca i64, align 8, !dbg !106
  %call74 = call i64 @List.new(), !dbg !106
  store i64 %call74, ptr %input_vals, align 8, !dbg !106, !tbaa !10
    #dbg_declare(ptr %input_vals, !73, !DIExpression(), !107)
  %n_inputs75 = load i64, ptr %n_inputs, align 8, !dbg !106, !tbaa !10
  %gt76 = icmp sgt i64 %n_inputs75, 0, !dbg !106
  %gt.i6477 = zext i1 %gt76 to i64, !dbg !106
  %cond78 = trunc i64 %gt.i6477 to i1, !dbg !106
  br i1 %cond78, label %then79, label %else80, !dbg !106

then79:                                           ; preds = %merge65
  %idx82 = alloca i64, align 8, !dbg !108
  store i64 6, ptr %idx82, align 8, !dbg !108, !tbaa !10
    #dbg_declare(ptr %idx82, !74, !DIExpression(), !109)
  br label %while.cond, !dbg !110

else80:                                           ; preds = %merge65
  br label %merge81, !dbg !111

merge81:                                          ; preds = %else80, %while.end
  %ifval106 = phi i64 [ 0, %while.end ], [ 0, %else80 ], !dbg !111
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !10
  %s.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !112
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !112
  %builder110 = load i64, ptr %field109, align 8, !dbg !112
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !10
  %s.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !112
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 0, !dbg !112
  %llvm_ctx114 = load i64, ptr %field113, align 8, !dbg !112
  %is_volatile115 = load i64, ptr %is_volatile, align 8, !dbg !112, !tbaa !10
  %n_outputs116 = load i64, ptr %n_outputs, align 8, !dbg !112, !tbaa !10
  %input_vals117 = load i64, ptr %input_vals, align 8, !dbg !112, !tbaa !10
  %call118 = call i64 @vela_build_inline_asm_i64(i64 %builder110, i64 %llvm_ctx114, i64 %call20, i64 %call22, i64 %is_volatile115, i64 %n_outputs116, i64 %input_vals117), !dbg !112
  %result = alloca i64, align 8, !dbg !112
  store i64 %call118, ptr %result, align 8, !dbg !112
    #dbg_declare(ptr %result, !76, !DIExpression(), !113)
  %n_outputs119 = load i64, ptr %n_outputs, align 8, !dbg !112, !tbaa !10
  %gt120 = icmp sgt i64 %n_outputs119, 0, !dbg !112
  %gt.i64121 = zext i1 %gt120 to i64, !dbg !112
  %and.l122 = trunc i64 %gt.i64121 to i1, !dbg !112
  br i1 %and.l122, label %and.rhs123, label %and.merge124, !dbg !112

while.cond:                                       ; preds = %merge96, %then79
  %idx83 = load i64, ptr %idx82, align 8, !dbg !110, !tbaa !10
  %lt84 = icmp slt i64 %idx83, %call, !dbg !110
  %lt.i6485 = zext i1 %lt84 to i64, !dbg !110
  %cond86 = trunc i64 %lt.i6485 to i1, !dbg !110
  br i1 %cond86, label %while.body, label %while.end, !dbg !110

while.body:                                       ; preds = %while.cond
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !10
  %idx88 = load i64, ptr %idx82, align 8, !dbg !114, !tbaa !10
  %idx89 = call i64 @List.__index(i64 %args, i64 %idx88), !dbg !114
  %call90 = call i64 @codegen_expr(i64 %ctx87, i64 %idx89), !dbg !114
  %in_val = alloca i64, align 8, !dbg !114
  store i64 %call90, ptr %in_val, align 8, !dbg !114
    #dbg_declare(ptr %in_val, !75, !DIExpression(), !115)
  %eq91 = icmp eq i64 %call90, 0, !dbg !114
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !114
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !114
  br i1 %cond93, label %then94, label %else95, !dbg !114

while.end:                                        ; preds = %while.cond
  br label %merge81, !dbg !111

then94:                                           ; preds = %while.body
  %input_vals97 = load i64, ptr %input_vals, align 8, !dbg !114, !tbaa !10
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !10
  %call99 = call i64 @codegen_target_ty_size(i64 %ctx98), !dbg !114
  %call100 = call i64 @LLVMConstInt(i64 %call99, i64 0, i64 0), !dbg !114
  %call101 = call i64 @List.push(i64 %input_vals97, i64 %call100), !dbg !114
  br label %merge96, !dbg !114

else95:                                           ; preds = %while.body
  %input_vals102 = load i64, ptr %input_vals, align 8, !dbg !114, !tbaa !10
  %call103 = call i64 @List.push(i64 %input_vals102, i64 %call90), !dbg !114
  br label %merge96, !dbg !114

merge96:                                          ; preds = %else95, %then94
  %ifval104 = phi i64 [ %call101, %then94 ], [ %call103, %else95 ], !dbg !114
  %idx105 = load i64, ptr %idx82, align 8, !dbg !111, !tbaa !10
  %add = add i64 %idx105, 1, !dbg !111
  store i64 %add, ptr %idx82, align 8, !dbg !111, !tbaa !10
  br label %while.cond, !dbg !111

and.rhs123:                                       ; preds = %merge81
  %call125 = call i64 @strlen(i64 %call50), !dbg !112
  %gt126 = icmp sgt i64 %call125, 0, !dbg !112
  %gt.i64127 = zext i1 %gt126 to i64, !dbg !112
  %and.r128 = trunc i64 %gt.i64127 to i1, !dbg !112
  br label %and.merge124, !dbg !112

and.merge124:                                     ; preds = %and.rhs123, %merge81
  %and129 = phi i64 [ 0, %merge81 ], [ %gt.i64127, %and.rhs123 ], !dbg !112
  %and.l130 = trunc i64 %and129 to i1, !dbg !112
  br i1 %and.l130, label %and.rhs131, label %and.merge132, !dbg !112

and.rhs131:                                       ; preds = %and.merge124
  %ne = icmp ne i64 %call118, 0, !dbg !112
  %ne.i64 = zext i1 %ne to i64, !dbg !112
  %and.r133 = trunc i64 %ne.i64 to i1, !dbg !112
  br label %and.merge132, !dbg !112

and.merge132:                                     ; preds = %and.rhs131, %and.merge124
  %and134 = phi i64 [ 0, %and.merge124 ], [ %ne.i64, %and.rhs131 ], !dbg !112
  %cond135 = trunc i64 %and134 to i1, !dbg !112
  br i1 %cond135, label %then136, label %else137, !dbg !112

then136:                                          ; preds = %and.merge132
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !116, !tbaa !10
  %call140 = call i64 @lookup_sym(i64 %ctx139, i64 %call50), !dbg !116
  %alloca = alloca i64, align 8, !dbg !116
  store i64 %call140, ptr %alloca, align 8, !dbg !116
    #dbg_declare(ptr %alloca, !77, !DIExpression(), !117)
  %ne141 = icmp ne i64 %call140, 0, !dbg !116
  %ne.i64142 = zext i1 %ne141 to i64, !dbg !116
  %cond143 = trunc i64 %ne.i64142 to i1, !dbg !116
  br i1 %cond143, label %then144, label %else145, !dbg !116

else137:                                          ; preds = %and.merge132
  br label %merge138, !dbg !116

merge138:                                         ; preds = %else137, %merge146
  %ifval153 = phi i64 [ %ifval152, %merge146 ], [ 0, %else137 ], !dbg !116
  ret i64 0, !dbg !118

then144:                                          ; preds = %then136
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !116, !tbaa !10
  %s.ptr148 = inttoptr i64 %ctx147 to ptr, !dbg !116
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 2, !dbg !116
  %builder150 = load i64, ptr %field149, align 8, !dbg !116
  %call151 = call i64 @LLVMBuildStore(i64 %builder150, i64 %call118, i64 %call140), !dbg !116
  br label %merge146, !dbg !116

else145:                                          ; preds = %then136
  br label %merge146, !dbg !116

merge146:                                         ; preds = %else145, %then144
  %ifval152 = phi i64 [ %call151, %then144 ], [ 0, %else145 ], !dbg !116
  br label %merge138, !dbg !116
}

declare i64 @List.len(i64)

declare i64 @CodegenCtx.error(i64, i64)

define internal i64 @codegen_asm_get_string_arg(i64 %0) !dbg !119 {
entry:
  %e = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %e, align 8, !dbg !120
  %e1 = load i64, ptr %e, align 8, !dbg !120, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !120
  store i64 0, ptr %match.res, align 8, !dbg !120
  %tag = and i64 %e1, 255, !dbg !120
  %match.cmp = icmp eq i64 %tag, 3, !dbg !120
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !120

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !126
  ret i64 %match.val, !dbg !126

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !120
  %call = call i64 @StringLitExpr.__field_get_value(i64 %payload), !dbg !127
  ret i64 %call, !dbg !127

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !127

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !126
}

declare i64 @List.__index(i64, i64)

define internal i64 @codegen_asm_arch_matches(i64 %0, i64 %1) !dbg !121 {
entry:
  %triple = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %triple, align 8, !dbg !118
  %arch = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %arch, align 8, !dbg !118
  %triple1 = load i64, ptr %triple, align 8, !dbg !128, !tbaa !10
  %call = call i64 @strlen(i64 %triple1), !dbg !128
  %tlen = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %tlen, align 8, !dbg !128
    #dbg_declare(ptr %tlen, !123, !DIExpression(), !129)
  %arch2 = load i64, ptr %arch, align 8, !dbg !130, !tbaa !10
  %call3 = call i64 @strlen(i64 %arch2), !dbg !130
  %alen = alloca i64, align 8, !dbg !130
  store i64 %call3, ptr %alen, align 8, !dbg !130
    #dbg_declare(ptr %alen, !124, !DIExpression(), !131)
  %le = icmp sle i64 %call3, %call, !dbg !130
  %le.i64 = zext i1 %le to i64, !dbg !130
  %cond = trunc i64 %le.i64 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  %matched = alloca i64, align 8, !dbg !132
  store i64 1, ptr %matched, align 8, !dbg !132, !tbaa !10
    #dbg_declare(ptr %matched, !125, !DIExpression(), !133)
  %i = alloca i64, align 8, !dbg !134
  store i64 0, ptr %i, align 8, !dbg !134
  br label %for.cond, !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !135

merge:                                            ; preds = %else, %merge19
  %ifval20 = phi i64 [ 0, %merge19 ], [ 0, %else ], !dbg !135
  %arch21 = load i64, ptr %arch, align 8, !dbg !135, !tbaa !10
  %call22 = call i64 @__expr_str_eq(i64 %arch21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !135
  %cond23 = trunc i64 %call22 to i1, !dbg !135
  br i1 %cond23, label %then24, label %else25, !dbg !135

for.cond:                                         ; preds = %for.inc, %then
  %i4 = load i64, ptr %i, align 8, !dbg !134
  %cmp = icmp slt i64 %i4, %call3, !dbg !134
  br i1 %cmp, label %for.body, label %for.end, !dbg !134

for.body:                                         ; preds = %for.cond
  %triple5 = load i64, ptr %triple, align 8, !dbg !134, !tbaa !10
  %i6 = load i64, ptr %i, align 8, !dbg !134, !tbaa !10
  %call7 = call i64 @byte_at(i64 %triple5, i64 %i6), !dbg !134
  %arch8 = load i64, ptr %arch, align 8, !dbg !134, !tbaa !10
  %i9 = load i64, ptr %i, align 8, !dbg !134, !tbaa !10
  %call10 = call i64 @byte_at(i64 %arch8, i64 %i9), !dbg !134
  %ne = icmp ne i64 %call7, %call10, !dbg !134
  %ne.i64 = zext i1 %ne to i64, !dbg !134
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !134
  br i1 %cond11, label %then12, label %else13, !dbg !134

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !136
  %i.next = add i64 %i.cur, 1, !dbg !136
  store i64 %i.next, ptr %i, align 8, !dbg !136
  br label %for.cond, !dbg !136

for.end:                                          ; preds = %for.cond
  %matched15 = load i64, ptr %matched, align 8, !dbg !136, !tbaa !10
  %cond16 = trunc i64 %matched15 to i1, !dbg !136
  br i1 %cond16, label %then17, label %else18, !dbg !136

then12:                                           ; preds = %for.body
  store i64 0, ptr %matched, align 8, !dbg !136, !tbaa !10
  br label %merge14, !dbg !136

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !136

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 0, %then12 ], [ 0, %else13 ], !dbg !136
  br label %for.inc, !dbg !136

then17:                                           ; preds = %for.end
  ret i64 1, !dbg !135

else18:                                           ; preds = %for.end
  br label %merge19, !dbg !135

merge19:                                          ; preds = %else18
  br label %merge, !dbg !135

then24:                                           ; preds = %merge
  %ge = icmp sge i64 %call, 5, !dbg !135
  %ge.i64 = zext i1 %ge to i64, !dbg !135
  %and.l = trunc i64 %ge.i64 to i1, !dbg !135
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !135

else25:                                           ; preds = %merge
  br label %merge26, !dbg !137

merge26:                                          ; preds = %else25, %merge68
  %ifval69 = phi i64 [ 0, %merge68 ], [ 0, %else25 ], !dbg !137
  %arch70 = load i64, ptr %arch, align 8, !dbg !137, !tbaa !10
  %call71 = call i64 @__expr_str_eq(i64 %arch70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !137
  %cond72 = trunc i64 %call71 to i1, !dbg !137
  br i1 %cond72, label %then73, label %else74, !dbg !137

and.rhs:                                          ; preds = %then24
  %triple27 = load i64, ptr %triple, align 8, !dbg !135, !tbaa !10
  %call28 = call i64 @byte_at(i64 %triple27, i64 0), !dbg !135
  %eq = icmp eq i64 %call28, 97, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %and.r = trunc i64 %eq.i64 to i1, !dbg !135
  br label %and.merge, !dbg !135

and.merge:                                        ; preds = %and.rhs, %then24
  %and = phi i64 [ 0, %then24 ], [ %eq.i64, %and.rhs ], !dbg !135
  %and.l29 = trunc i64 %and to i1, !dbg !135
  br i1 %and.l29, label %and.rhs30, label %and.merge31, !dbg !135

and.rhs30:                                        ; preds = %and.merge
  %triple32 = load i64, ptr %triple, align 8, !dbg !135, !tbaa !10
  %call33 = call i64 @byte_at(i64 %triple32, i64 1), !dbg !135
  %eq34 = icmp eq i64 %call33, 114, !dbg !135
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !135
  %and.r36 = trunc i64 %eq.i6435 to i1, !dbg !135
  br label %and.merge31, !dbg !135

and.merge31:                                      ; preds = %and.rhs30, %and.merge
  %and37 = phi i64 [ 0, %and.merge ], [ %eq.i6435, %and.rhs30 ], !dbg !135
  %and.l38 = trunc i64 %and37 to i1, !dbg !135
  br i1 %and.l38, label %and.rhs39, label %and.merge40, !dbg !135

and.rhs39:                                        ; preds = %and.merge31
  %triple41 = load i64, ptr %triple, align 8, !dbg !135, !tbaa !10
  %call42 = call i64 @byte_at(i64 %triple41, i64 2), !dbg !135
  %eq43 = icmp eq i64 %call42, 109, !dbg !135
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !135
  %and.r45 = trunc i64 %eq.i6444 to i1, !dbg !135
  br label %and.merge40, !dbg !135

and.merge40:                                      ; preds = %and.rhs39, %and.merge31
  %and46 = phi i64 [ 0, %and.merge31 ], [ %eq.i6444, %and.rhs39 ], !dbg !135
  %and.l47 = trunc i64 %and46 to i1, !dbg !135
  br i1 %and.l47, label %and.rhs48, label %and.merge49, !dbg !135

and.rhs48:                                        ; preds = %and.merge40
  %triple50 = load i64, ptr %triple, align 8, !dbg !135, !tbaa !10
  %call51 = call i64 @byte_at(i64 %triple50, i64 3), !dbg !135
  %eq52 = icmp eq i64 %call51, 54, !dbg !135
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !135
  %and.r54 = trunc i64 %eq.i6453 to i1, !dbg !135
  br label %and.merge49, !dbg !135

and.merge49:                                      ; preds = %and.rhs48, %and.merge40
  %and55 = phi i64 [ 0, %and.merge40 ], [ %eq.i6453, %and.rhs48 ], !dbg !135
  %and.l56 = trunc i64 %and55 to i1, !dbg !135
  br i1 %and.l56, label %and.rhs57, label %and.merge58, !dbg !135

and.rhs57:                                        ; preds = %and.merge49
  %triple59 = load i64, ptr %triple, align 8, !dbg !135, !tbaa !10
  %call60 = call i64 @byte_at(i64 %triple59, i64 4), !dbg !135
  %eq61 = icmp eq i64 %call60, 52, !dbg !135
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !135
  %and.r63 = trunc i64 %eq.i6462 to i1, !dbg !135
  br label %and.merge58, !dbg !135

and.merge58:                                      ; preds = %and.rhs57, %and.merge49
  %and64 = phi i64 [ 0, %and.merge49 ], [ %eq.i6462, %and.rhs57 ], !dbg !135
  %cond65 = trunc i64 %and64 to i1, !dbg !135
  br i1 %cond65, label %then66, label %else67, !dbg !135

then66:                                           ; preds = %and.merge58
  ret i64 1, !dbg !137

else67:                                           ; preds = %and.merge58
  br label %merge68, !dbg !137

merge68:                                          ; preds = %else67
  br label %merge26, !dbg !137

then73:                                           ; preds = %merge26
  %ge76 = icmp sge i64 %call, 7, !dbg !137
  %ge.i6477 = zext i1 %ge76 to i64, !dbg !137
  %and.l78 = trunc i64 %ge.i6477 to i1, !dbg !137
  br i1 %and.l78, label %and.rhs79, label %and.merge80, !dbg !137

else74:                                           ; preds = %merge26
  br label %merge75, !dbg !138

merge75:                                          ; preds = %else74, %merge144
  %ifval145 = phi i64 [ 0, %merge144 ], [ 0, %else74 ], !dbg !138
  ret i64 0, !dbg !120

and.rhs79:                                        ; preds = %then73
  %triple81 = load i64, ptr %triple, align 8, !dbg !137, !tbaa !10
  %call82 = call i64 @byte_at(i64 %triple81, i64 0), !dbg !137
  %eq83 = icmp eq i64 %call82, 97, !dbg !137
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !137
  %and.r85 = trunc i64 %eq.i6484 to i1, !dbg !137
  br label %and.merge80, !dbg !137

and.merge80:                                      ; preds = %and.rhs79, %then73
  %and86 = phi i64 [ 0, %then73 ], [ %eq.i6484, %and.rhs79 ], !dbg !137
  %and.l87 = trunc i64 %and86 to i1, !dbg !137
  br i1 %and.l87, label %and.rhs88, label %and.merge89, !dbg !137

and.rhs88:                                        ; preds = %and.merge80
  %triple90 = load i64, ptr %triple, align 8, !dbg !137, !tbaa !10
  %call91 = call i64 @byte_at(i64 %triple90, i64 1), !dbg !137
  %eq92 = icmp eq i64 %call91, 97, !dbg !137
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !137
  %and.r94 = trunc i64 %eq.i6493 to i1, !dbg !137
  br label %and.merge89, !dbg !137

and.merge89:                                      ; preds = %and.rhs88, %and.merge80
  %and95 = phi i64 [ 0, %and.merge80 ], [ %eq.i6493, %and.rhs88 ], !dbg !137
  %and.l96 = trunc i64 %and95 to i1, !dbg !137
  br i1 %and.l96, label %and.rhs97, label %and.merge98, !dbg !137

and.rhs97:                                        ; preds = %and.merge89
  %triple99 = load i64, ptr %triple, align 8, !dbg !137, !tbaa !10
  %call100 = call i64 @byte_at(i64 %triple99, i64 2), !dbg !137
  %eq101 = icmp eq i64 %call100, 114, !dbg !137
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !137
  %and.r103 = trunc i64 %eq.i64102 to i1, !dbg !137
  br label %and.merge98, !dbg !137

and.merge98:                                      ; preds = %and.rhs97, %and.merge89
  %and104 = phi i64 [ 0, %and.merge89 ], [ %eq.i64102, %and.rhs97 ], !dbg !137
  %and.l105 = trunc i64 %and104 to i1, !dbg !137
  br i1 %and.l105, label %and.rhs106, label %and.merge107, !dbg !137

and.rhs106:                                       ; preds = %and.merge98
  %triple108 = load i64, ptr %triple, align 8, !dbg !137, !tbaa !10
  %call109 = call i64 @byte_at(i64 %triple108, i64 3), !dbg !137
  %eq110 = icmp eq i64 %call109, 99, !dbg !137
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !137
  %and.r112 = trunc i64 %eq.i64111 to i1, !dbg !137
  br label %and.merge107, !dbg !137

and.merge107:                                     ; preds = %and.rhs106, %and.merge98
  %and113 = phi i64 [ 0, %and.merge98 ], [ %eq.i64111, %and.rhs106 ], !dbg !137
  %and.l114 = trunc i64 %and113 to i1, !dbg !137
  br i1 %and.l114, label %and.rhs115, label %and.merge116, !dbg !137

and.rhs115:                                       ; preds = %and.merge107
  %triple117 = load i64, ptr %triple, align 8, !dbg !137, !tbaa !10
  %call118 = call i64 @byte_at(i64 %triple117, i64 4), !dbg !137
  %eq119 = icmp eq i64 %call118, 104, !dbg !137
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !137
  %and.r121 = trunc i64 %eq.i64120 to i1, !dbg !137
  br label %and.merge116, !dbg !137

and.merge116:                                     ; preds = %and.rhs115, %and.merge107
  %and122 = phi i64 [ 0, %and.merge107 ], [ %eq.i64120, %and.rhs115 ], !dbg !137
  %and.l123 = trunc i64 %and122 to i1, !dbg !137
  br i1 %and.l123, label %and.rhs124, label %and.merge125, !dbg !137

and.rhs124:                                       ; preds = %and.merge116
  %triple126 = load i64, ptr %triple, align 8, !dbg !137, !tbaa !10
  %call127 = call i64 @byte_at(i64 %triple126, i64 5), !dbg !137
  %eq128 = icmp eq i64 %call127, 54, !dbg !137
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !137
  %and.r130 = trunc i64 %eq.i64129 to i1, !dbg !137
  br label %and.merge125, !dbg !137

and.merge125:                                     ; preds = %and.rhs124, %and.merge116
  %and131 = phi i64 [ 0, %and.merge116 ], [ %eq.i64129, %and.rhs124 ], !dbg !137
  %and.l132 = trunc i64 %and131 to i1, !dbg !137
  br i1 %and.l132, label %and.rhs133, label %and.merge134, !dbg !137

and.rhs133:                                       ; preds = %and.merge125
  %triple135 = load i64, ptr %triple, align 8, !dbg !137, !tbaa !10
  %call136 = call i64 @byte_at(i64 %triple135, i64 6), !dbg !137
  %eq137 = icmp eq i64 %call136, 52, !dbg !137
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !137
  %and.r139 = trunc i64 %eq.i64138 to i1, !dbg !137
  br label %and.merge134, !dbg !137

and.merge134:                                     ; preds = %and.rhs133, %and.merge125
  %and140 = phi i64 [ 0, %and.merge125 ], [ %eq.i64138, %and.rhs133 ], !dbg !137
  %cond141 = trunc i64 %and140 to i1, !dbg !137
  br i1 %cond141, label %then142, label %else143, !dbg !137

then142:                                          ; preds = %and.merge134
  ret i64 1, !dbg !138

else143:                                          ; preds = %and.merge134
  br label %merge144, !dbg !138

merge144:                                         ; preds = %else143
  br label %merge75, !dbg !138
}

declare i64 @IntLitExpr.__field_get_value(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @StringLitExpr.__field_get_value(i64)

define i64 @codegen_volatile_store(i64 %0, i64 %1) !dbg !139 {
entry:
  %ctx = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %ctx, align 8, !dbg !126
  %e = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %e, align 8, !dbg !126
  %e1 = load i64, ptr %e, align 8, !dbg !147, !tbaa !10
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !147
  %args = load i64, ptr %field, align 8, !dbg !147
  %args2 = alloca i64, align 8, !dbg !147
  store i64 %args, ptr %args2, align 8, !dbg !147
    #dbg_declare(ptr %args2, !141, !DIExpression(), !148)
  %call = call i64 @List.len(i64 %args), !dbg !149
  %arg_count = alloca i64, align 8, !dbg !149
  store i64 %call, ptr %arg_count, align 8, !dbg !149
    #dbg_declare(ptr %arg_count, !142, !DIExpression(), !150)
  %ne = icmp ne i64 %call, 2, !dbg !149
  %ne.i64 = zext i1 %ne to i64, !dbg !149
  %cond = trunc i64 %ne.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !149, !tbaa !10
  %call4 = call i64 @CodegenCtx.error(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !149
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !151, !tbaa !10
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !151
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !151
  ret i64 %call7, !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !152, !tbaa !10
  %idx = call i64 @List.__index(i64 %args, i64 0), !dbg !152
  %call9 = call i64 @codegen_expr(i64 %ctx8, i64 %idx), !dbg !152
  %addr_val = alloca i64, align 8, !dbg !152
  store i64 %call9, ptr %addr_val, align 8, !dbg !152
    #dbg_declare(ptr %addr_val, !143, !DIExpression(), !153)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !10
  %idx11 = call i64 @List.__index(i64 %args, i64 1), !dbg !154
  %call12 = call i64 @codegen_expr(i64 %ctx10, i64 %idx11), !dbg !154
  %data_val = alloca i64, align 8, !dbg !154
  store i64 %call12, ptr %data_val, align 8, !dbg !154
    #dbg_declare(ptr %data_val, !144, !DIExpression(), !155)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !156, !tbaa !10
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !156
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !156
  %builder = load i64, ptr %field15, align 8, !dbg !156
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !156, !tbaa !10
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !156
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 13, !dbg !156
  %ty_ptr = load i64, ptr %field18, align 8, !dbg !156
  %call19 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call9, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !156
  %ptr = alloca i64, align 8, !dbg !156
  store i64 %call19, ptr %ptr, align 8, !dbg !156
    #dbg_declare(ptr %ptr, !145, !DIExpression(), !157)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !158, !tbaa !10
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !158
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !158
  %builder23 = load i64, ptr %field22, align 8, !dbg !158
  %call24 = call i64 @LLVMBuildStore(i64 %builder23, i64 %call12, i64 %call19), !dbg !158
  %store_inst = alloca i64, align 8, !dbg !158
  store i64 %call24, ptr %store_inst, align 8, !dbg !158
    #dbg_declare(ptr %store_inst, !146, !DIExpression(), !159)
  %call25 = call i64 @LLVMSetVolatile(i64 %call24, i64 1), !dbg !158
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !10
  %call27 = call i64 @codegen_target_ty_size(i64 %ctx26), !dbg !160
  %call28 = call i64 @LLVMConstInt(i64 %call27, i64 0, i64 0), !dbg !160
  ret i64 %call28, !dbg !160
}

define i64 @codegen_volatile_load(i64 %0, i64 %1) !dbg !161 {
entry:
  %ctx = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %ctx, align 8, !dbg !160
  %e = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %e, align 8, !dbg !160
  %e1 = load i64, ptr %e, align 8, !dbg !168, !tbaa !10
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !168
  %args = load i64, ptr %field, align 8, !dbg !168
  %args2 = alloca i64, align 8, !dbg !168
  store i64 %args, ptr %args2, align 8, !dbg !168
    #dbg_declare(ptr %args2, !163, !DIExpression(), !169)
  %call = call i64 @List.len(i64 %args), !dbg !170
  %arg_count = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %arg_count, align 8, !dbg !170
    #dbg_declare(ptr %arg_count, !164, !DIExpression(), !171)
  %ne = icmp ne i64 %call, 1, !dbg !170
  %ne.i64 = zext i1 %ne to i64, !dbg !170
  %cond = trunc i64 %ne.i64 to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !170, !tbaa !10
  %call4 = call i64 @CodegenCtx.error(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !170
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !172, !tbaa !10
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !172
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !172
  ret i64 %call7, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !173, !tbaa !10
  %idx = call i64 @List.__index(i64 %args, i64 0), !dbg !173
  %call9 = call i64 @codegen_expr(i64 %ctx8, i64 %idx), !dbg !173
  %addr_val = alloca i64, align 8, !dbg !173
  store i64 %call9, ptr %addr_val, align 8, !dbg !173
    #dbg_declare(ptr %addr_val, !165, !DIExpression(), !174)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !175, !tbaa !10
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !175
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !175
  %builder = load i64, ptr %field12, align 8, !dbg !175
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !175, !tbaa !10
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !175
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 13, !dbg !175
  %ty_ptr = load i64, ptr %field15, align 8, !dbg !175
  %call16 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call9, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !175
  %ptr = alloca i64, align 8, !dbg !175
  store i64 %call16, ptr %ptr, align 8, !dbg !175
    #dbg_declare(ptr %ptr, !166, !DIExpression(), !176)
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !177, !tbaa !10
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !177
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !177
  %builder20 = load i64, ptr %field19, align 8, !dbg !177
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !177, !tbaa !10
  %call22 = call i64 @codegen_target_ty_size(i64 %ctx21), !dbg !177
  %call23 = call i64 @LLVMBuildLoad2(i64 %builder20, i64 %call22, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !177
  %load_inst = alloca i64, align 8, !dbg !177
  store i64 %call23, ptr %load_inst, align 8, !dbg !177
    #dbg_declare(ptr %load_inst, !167, !DIExpression(), !178)
  %call24 = call i64 @LLVMSetVolatile(i64 %call23, i64 1), !dbg !177
  ret i64 %call23, !dbg !179
}

define i64 @codegen_enable_stack(i64 %0, i64 %1) !dbg !180 {
entry:
  %ctx = alloca i64, align 8, !dbg !179
  store i64 %0, ptr %ctx, align 8, !dbg !179
  %e = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %e, align 8, !dbg !179
  %e1 = load i64, ptr %e, align 8, !dbg !197, !tbaa !10
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !197
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !197
  %args = load i64, ptr %field, align 8, !dbg !197
  %args2 = alloca i64, align 8, !dbg !197
  store i64 %args, ptr %args2, align 8, !dbg !197
    #dbg_declare(ptr %args2, !182, !DIExpression(), !198)
  %call = call i64 @List.len(i64 %args), !dbg !199
  %arg_count = alloca i64, align 8, !dbg !199
  store i64 %call, ptr %arg_count, align 8, !dbg !199
    #dbg_declare(ptr %arg_count, !183, !DIExpression(), !200)
  %ne = icmp ne i64 %call, 1, !dbg !199
  %ne.i64 = zext i1 %ne to i64, !dbg !199
  %cond = trunc i64 %ne.i64 to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !10
  %call4 = call i64 @CodegenCtx.error(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !199
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !201, !tbaa !10
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !201
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !201
  ret i64 %call7, !dbg !201

else:                                             ; preds = %entry
  br label %merge, !dbg !201

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !202, !tbaa !10
  %idx = call i64 @List.__index(i64 %args, i64 0), !dbg !202
  %call9 = call i64 @codegen_expr(i64 %ctx8, i64 %idx), !dbg !202
  %sp_val = alloca i64, align 8, !dbg !202
  store i64 %call9, ptr %sp_val, align 8, !dbg !202
    #dbg_declare(ptr %sp_val, !184, !DIExpression(), !203)
  %call10 = call i64 @vela_asm_wrap_brace(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !204
  %mem_clobber = alloca i64, align 8, !dbg !204
  store i64 %call10, ptr %mem_clobber, align 8, !dbg !204
    #dbg_declare(ptr %mem_clobber, !185, !DIExpression(), !205)
  %asm_str = alloca i64, align 8, !dbg !206
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !206, !tbaa !10
    #dbg_declare(ptr %asm_str, !186, !DIExpression(), !207)
  %constraints = alloca i64, align 8, !dbg !208
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %constraints, align 8, !dbg !208, !tbaa !10
    #dbg_declare(ptr %constraints, !187, !DIExpression(), !209)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !208, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !208
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !208
  %target_triple = load i64, ptr %field13, align 8, !dbg !208
  %call14 = call i64 @codegen_asm_arch_matches(i64 %target_triple, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !208
  %or.l = trunc i64 %call14 to i1, !dbg !208
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !208

or.rhs:                                           ; preds = %merge
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !208, !tbaa !10
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !208
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !208
  %target_triple18 = load i64, ptr %field17, align 8, !dbg !208
  %call19 = call i64 @codegen_asm_arch_matches(i64 %target_triple18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !208
  br label %or.merge, !dbg !208

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %call19, %or.rhs ], !dbg !208
  %cond20 = trunc i64 %or to i1, !dbg !208
  br i1 %cond20, label %then21, label %else22, !dbg !208

then21:                                           ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !210, !tbaa !10
  %call24 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !211
  store i64 %call24, ptr %constraints, align 8, !dbg !211, !tbaa !10
  br label %merge23, !dbg !211

else22:                                           ; preds = %or.merge
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !10
  %s.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !211
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !211
  %target_triple28 = load i64, ptr %field27, align 8, !dbg !211
  %call29 = call i64 @codegen_asm_arch_matches(i64 %target_triple28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !211
  %or.l30 = trunc i64 %call29 to i1, !dbg !211
  br i1 %or.l30, label %or.merge32, label %or.rhs31, !dbg !211

merge23:                                          ; preds = %merge42, %then21
  %ifval146 = phi i64 [ %call24, %then21 ], [ %ifval145, %merge42 ], !dbg !212
  %input_vals = alloca i64, align 8, !dbg !213
  %call147 = call i64 @List.new(), !dbg !213
  store i64 %call147, ptr %input_vals, align 8, !dbg !213, !tbaa !10
    #dbg_declare(ptr %input_vals, !196, !DIExpression(), !214)
  %input_vals148 = load i64, ptr %input_vals, align 8, !dbg !213, !tbaa !10
  %call149 = call i64 @List.push(i64 %input_vals148, i64 %call9), !dbg !213
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !10
  %s.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !213
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 2, !dbg !213
  %builder153 = load i64, ptr %field152, align 8, !dbg !213
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !10
  %s.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !213
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 0, !dbg !213
  %llvm_ctx = load i64, ptr %field156, align 8, !dbg !213
  %asm_str157 = load i64, ptr %asm_str, align 8, !dbg !213, !tbaa !10
  %constraints158 = load i64, ptr %constraints, align 8, !dbg !213, !tbaa !10
  %input_vals159 = load i64, ptr %input_vals, align 8, !dbg !213, !tbaa !10
  %call160 = call i64 @vela_build_inline_asm_i64(i64 %builder153, i64 %llvm_ctx, i64 %asm_str157, i64 %constraints158, i64 1, i64 0, i64 %input_vals159), !dbg !213
  %call161 = call i64 @stackless_pre_stack_set(i64 0), !dbg !213
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !10
  %call163 = call i64 @codegen_target_ty_size(i64 %ctx162), !dbg !215
  %call164 = call i64 @LLVMConstInt(i64 %call163, i64 0, i64 0), !dbg !215
  ret i64 %call164, !dbg !215

or.rhs31:                                         ; preds = %else22
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !10
  %s.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !211
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !211
  %target_triple36 = load i64, ptr %field35, align 8, !dbg !211
  %call37 = call i64 @codegen_asm_arch_matches(i64 %target_triple36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !211
  br label %or.merge32, !dbg !211

or.merge32:                                       ; preds = %or.rhs31, %else22
  %or38 = phi i64 [ 1, %else22 ], [ %call37, %or.rhs31 ], !dbg !211
  %cond39 = trunc i64 %or38 to i1, !dbg !211
  br i1 %cond39, label %then40, label %else41, !dbg !211

then40:                                           ; preds = %or.merge32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !216, !tbaa !10
  %call43 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !217
  store i64 %call43, ptr %constraints, align 8, !dbg !217, !tbaa !10
  br label %merge42, !dbg !217

else41:                                           ; preds = %or.merge32
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !10
  %s.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !217
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !217
  %target_triple47 = load i64, ptr %field46, align 8, !dbg !217
  %call48 = call i64 @codegen_asm_arch_matches(i64 %target_triple47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !217
  %cond49 = trunc i64 %call48 to i1, !dbg !217
  br i1 %cond49, label %then50, label %else51, !dbg !217

merge42:                                          ; preds = %merge52, %then40
  %ifval145 = phi i64 [ %call43, %then40 ], [ %ifval, %merge52 ], !dbg !212
  br label %merge23, !dbg !212

then50:                                           ; preds = %else41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !218, !tbaa !10
  %call53 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !219
  store i64 %call53, ptr %constraints, align 8, !dbg !219, !tbaa !10
  br label %merge52, !dbg !219

else51:                                           ; preds = %else41
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !219, !tbaa !10
  %s.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !219
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !219
  %target_triple57 = load i64, ptr %field56, align 8, !dbg !219
  %call58 = call i64 @codegen_asm_arch_matches(i64 %target_triple57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !219
  %cond59 = trunc i64 %call58 to i1, !dbg !219
  br i1 %cond59, label %then60, label %else61, !dbg !219

merge52:                                          ; preds = %merge62, %then50
  %ifval = phi i64 [ %call53, %then50 ], [ 0, %merge62 ], !dbg !212
  br label %merge42, !dbg !212

then60:                                           ; preds = %else51
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !220, !tbaa !10
  %s.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !220
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !220
  %builder = load i64, ptr %field65, align 8, !dbg !220
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !220, !tbaa !10
  %s.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !220
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 8, !dbg !220
  %ty_i16 = load i64, ptr %field68, align 8, !dbg !220
  %call69 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call9, i64 %ty_i16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !220
  %sp_trunc = alloca i64, align 8, !dbg !220
  store i64 %call69, ptr %sp_trunc, align 8, !dbg !220
    #dbg_declare(ptr %sp_trunc, !188, !DIExpression(), !221)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !10
  %s.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !222
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !222
  %builder73 = load i64, ptr %field72, align 8, !dbg !222
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !10
  %s.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !222
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 7, !dbg !222
  %ty_i8 = load i64, ptr %field76, align 8, !dbg !222
  %call77 = call i64 @LLVMBuildTrunc(i64 %builder73, i64 %call69, i64 %ty_i8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !222
  %sp_lo = alloca i64, align 8, !dbg !222
  store i64 %call77, ptr %sp_lo, align 8, !dbg !222
    #dbg_declare(ptr %sp_lo, !189, !DIExpression(), !223)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !10
  %s.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !224
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !224
  %builder81 = load i64, ptr %field80, align 8, !dbg !224
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !10
  %s.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !224
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 8, !dbg !224
  %ty_i1685 = load i64, ptr %field84, align 8, !dbg !224
  %call86 = call i64 @LLVMConstInt(i64 %ty_i1685, i64 8, i64 0), !dbg !224
  %call87 = call i64 @LLVMBuildLShr(i64 %builder81, i64 %call69, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !224
  %sp_hi_shifted = alloca i64, align 8, !dbg !224
  store i64 %call87, ptr %sp_hi_shifted, align 8, !dbg !224
    #dbg_declare(ptr %sp_hi_shifted, !190, !DIExpression(), !225)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !10
  %s.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !226
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 2, !dbg !226
  %builder91 = load i64, ptr %field90, align 8, !dbg !226
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !10
  %s.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !226
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 7, !dbg !226
  %ty_i895 = load i64, ptr %field94, align 8, !dbg !226
  %call96 = call i64 @LLVMBuildTrunc(i64 %builder91, i64 %call87, i64 %ty_i895, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !226
  %sp_hi = alloca i64, align 8, !dbg !226
  store i64 %call96, ptr %sp_hi, align 8, !dbg !226
    #dbg_declare(ptr %sp_hi, !191, !DIExpression(), !227)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !10
  %s.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !228
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 2, !dbg !228
  %builder100 = load i64, ptr %field99, align 8, !dbg !228
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !10
  %s.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !228
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 8, !dbg !228
  %ty_i16104 = load i64, ptr %field103, align 8, !dbg !228
  %call105 = call i64 @LLVMConstInt(i64 %ty_i16104, i64 93, i64 0), !dbg !228
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !10
  %s.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !228
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 13, !dbg !228
  %ty_ptr = load i64, ptr %field108, align 8, !dbg !228
  %call109 = call i64 @LLVMBuildIntToPtr(i64 %builder100, i64 %call105, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !228
  %spl_ptr = alloca i64, align 8, !dbg !228
  store i64 %call109, ptr %spl_ptr, align 8, !dbg !228
    #dbg_declare(ptr %spl_ptr, !192, !DIExpression(), !229)
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !10
  %s.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !230
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 2, !dbg !230
  %builder113 = load i64, ptr %field112, align 8, !dbg !230
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !10
  %s.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !230
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 8, !dbg !230
  %ty_i16117 = load i64, ptr %field116, align 8, !dbg !230
  %call118 = call i64 @LLVMConstInt(i64 %ty_i16117, i64 94, i64 0), !dbg !230
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !10
  %s.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !230
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 13, !dbg !230
  %ty_ptr122 = load i64, ptr %field121, align 8, !dbg !230
  %call123 = call i64 @LLVMBuildIntToPtr(i64 %builder113, i64 %call118, i64 %ty_ptr122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !230
  %sph_ptr = alloca i64, align 8, !dbg !230
  store i64 %call123, ptr %sph_ptr, align 8, !dbg !230
    #dbg_declare(ptr %sph_ptr, !193, !DIExpression(), !231)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !10
  %s.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !232
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 2, !dbg !232
  %builder127 = load i64, ptr %field126, align 8, !dbg !232
  %call128 = call i64 @LLVMBuildStore(i64 %builder127, i64 %call96, i64 %call123), !dbg !232
  %st_hi = alloca i64, align 8, !dbg !232
  store i64 %call128, ptr %st_hi, align 8, !dbg !232
    #dbg_declare(ptr %st_hi, !194, !DIExpression(), !233)
  %call129 = call i64 @LLVMSetVolatile(i64 %call128, i64 1), !dbg !232
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !10
  %s.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !234
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 2, !dbg !234
  %builder133 = load i64, ptr %field132, align 8, !dbg !234
  %call134 = call i64 @LLVMBuildStore(i64 %builder133, i64 %call77, i64 %call109), !dbg !234
  %st_lo = alloca i64, align 8, !dbg !234
  store i64 %call134, ptr %st_lo, align 8, !dbg !234
    #dbg_declare(ptr %st_lo, !195, !DIExpression(), !235)
  %call135 = call i64 @LLVMSetVolatile(i64 %call134, i64 1), !dbg !234
  %call136 = call i64 @stackless_pre_stack_set(i64 0), !dbg !234
  %ctx137 = load i64, ptr %ctx, align 8, !dbg !236, !tbaa !10
  %call138 = call i64 @codegen_target_ty_size(i64 %ctx137), !dbg !236
  %call139 = call i64 @LLVMConstInt(i64 %call138, i64 0, i64 0), !dbg !236
  ret i64 %call139, !dbg !236

else61:                                           ; preds = %else51
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !236, !tbaa !10
  %call141 = call i64 @CodegenCtx.error(i64 %ctx140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !236
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !212, !tbaa !10
  %call143 = call i64 @codegen_target_ty_size(i64 %ctx142), !dbg !212
  %call144 = call i64 @LLVMConstInt(i64 %call143, i64 0, i64 0), !dbg !212
  ret i64 %call144, !dbg !212

merge62:                                          ; No predecessors!
  br label %merge52, !dbg !212
}

define i64 @prim_byte_size(i64 %0, i64 %1) !dbg !237 {
entry:
  %name = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %name, align 8, !dbg !215
  %ptr_bytes = alloca i64, align 8, !dbg !215
  store i64 %1, ptr %ptr_bytes, align 8, !dbg !215
  %name1 = load i64, ptr %name, align 8, !dbg !215, !tbaa !10
  %call = call i64 @__expr_str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !215
  %or.l = trunc i64 %call to i1, !dbg !215
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !215

or.rhs:                                           ; preds = %entry
  %name2 = load i64, ptr %name, align 8, !dbg !215, !tbaa !10
  %call3 = call i64 @__expr_str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !215
  br label %or.merge, !dbg !215

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !215
  %or.l4 = trunc i64 %or to i1, !dbg !215
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !215

or.rhs5:                                          ; preds = %or.merge
  %name7 = load i64, ptr %name, align 8, !dbg !215, !tbaa !10
  %call8 = call i64 @__expr_str_eq(i64 %name7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !215
  br label %or.merge6, !dbg !215

or.merge6:                                        ; preds = %or.rhs5, %or.merge
  %or9 = phi i64 [ 1, %or.merge ], [ %call8, %or.rhs5 ], !dbg !215
  %or.l10 = trunc i64 %or9 to i1, !dbg !215
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !215

or.rhs11:                                         ; preds = %or.merge6
  %name13 = load i64, ptr %name, align 8, !dbg !215, !tbaa !10
  %call14 = call i64 @__expr_str_eq(i64 %name13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !215
  br label %or.merge12, !dbg !215

or.merge12:                                       ; preds = %or.rhs11, %or.merge6
  %or15 = phi i64 [ 1, %or.merge6 ], [ %call14, %or.rhs11 ], !dbg !215
  %cond = trunc i64 %or15 to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %or.merge12
  ret i64 1, !dbg !238

else:                                             ; preds = %or.merge12
  br label %merge, !dbg !238

merge:                                            ; preds = %else
  %name16 = load i64, ptr %name, align 8, !dbg !238, !tbaa !10
  %call17 = call i64 @__expr_str_eq(i64 %name16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !238
  %or.l18 = trunc i64 %call17 to i1, !dbg !238
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !238

or.rhs19:                                         ; preds = %merge
  %name21 = load i64, ptr %name, align 8, !dbg !238, !tbaa !10
  %call22 = call i64 @__expr_str_eq(i64 %name21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !238
  br label %or.merge20, !dbg !238

or.merge20:                                       ; preds = %or.rhs19, %merge
  %or23 = phi i64 [ 1, %merge ], [ %call22, %or.rhs19 ], !dbg !238
  %cond24 = trunc i64 %or23 to i1, !dbg !238
  br i1 %cond24, label %then25, label %else26, !dbg !238

then25:                                           ; preds = %or.merge20
  ret i64 2, !dbg !239

else26:                                           ; preds = %or.merge20
  br label %merge27, !dbg !239

merge27:                                          ; preds = %else26
  %name28 = load i64, ptr %name, align 8, !dbg !239, !tbaa !10
  %call29 = call i64 @__expr_str_eq(i64 %name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !239
  %or.l30 = trunc i64 %call29 to i1, !dbg !239
  br i1 %or.l30, label %or.merge32, label %or.rhs31, !dbg !239

or.rhs31:                                         ; preds = %merge27
  %name33 = load i64, ptr %name, align 8, !dbg !239, !tbaa !10
  %call34 = call i64 @__expr_str_eq(i64 %name33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !239
  br label %or.merge32, !dbg !239

or.merge32:                                       ; preds = %or.rhs31, %merge27
  %or35 = phi i64 [ 1, %merge27 ], [ %call34, %or.rhs31 ], !dbg !239
  %or.l36 = trunc i64 %or35 to i1, !dbg !239
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !239

or.rhs37:                                         ; preds = %or.merge32
  %name39 = load i64, ptr %name, align 8, !dbg !239, !tbaa !10
  %call40 = call i64 @__expr_str_eq(i64 %name39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !239
  br label %or.merge38, !dbg !239

or.merge38:                                       ; preds = %or.rhs37, %or.merge32
  %or41 = phi i64 [ 1, %or.merge32 ], [ %call40, %or.rhs37 ], !dbg !239
  %cond42 = trunc i64 %or41 to i1, !dbg !239
  br i1 %cond42, label %then43, label %else44, !dbg !239

then43:                                           ; preds = %or.merge38
  ret i64 4, !dbg !240

else44:                                           ; preds = %or.merge38
  br label %merge45, !dbg !240

merge45:                                          ; preds = %else44
  %name46 = load i64, ptr %name, align 8, !dbg !240, !tbaa !10
  %call47 = call i64 @__expr_str_eq(i64 %name46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !240
  %or.l48 = trunc i64 %call47 to i1, !dbg !240
  br i1 %or.l48, label %or.merge50, label %or.rhs49, !dbg !240

or.rhs49:                                         ; preds = %merge45
  %name51 = load i64, ptr %name, align 8, !dbg !240, !tbaa !10
  %call52 = call i64 @__expr_str_eq(i64 %name51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !240
  br label %or.merge50, !dbg !240

or.merge50:                                       ; preds = %or.rhs49, %merge45
  %or53 = phi i64 [ 1, %merge45 ], [ %call52, %or.rhs49 ], !dbg !240
  %or.l54 = trunc i64 %or53 to i1, !dbg !240
  br i1 %or.l54, label %or.merge56, label %or.rhs55, !dbg !240

or.rhs55:                                         ; preds = %or.merge50
  %name57 = load i64, ptr %name, align 8, !dbg !240, !tbaa !10
  %call58 = call i64 @__expr_str_eq(i64 %name57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !240
  br label %or.merge56, !dbg !240

or.merge56:                                       ; preds = %or.rhs55, %or.merge50
  %or59 = phi i64 [ 1, %or.merge50 ], [ %call58, %or.rhs55 ], !dbg !240
  %cond60 = trunc i64 %or59 to i1, !dbg !240
  br i1 %cond60, label %then61, label %else62, !dbg !240

then61:                                           ; preds = %or.merge56
  ret i64 8, !dbg !241

else62:                                           ; preds = %or.merge56
  br label %merge63, !dbg !241

merge63:                                          ; preds = %else62
  %name64 = load i64, ptr %name, align 8, !dbg !241, !tbaa !10
  %call65 = call i64 @__expr_str_eq(i64 %name64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !241
  %or.l66 = trunc i64 %call65 to i1, !dbg !241
  br i1 %or.l66, label %or.merge68, label %or.rhs67, !dbg !241

or.rhs67:                                         ; preds = %merge63
  %name69 = load i64, ptr %name, align 8, !dbg !241, !tbaa !10
  %call70 = call i64 @__expr_str_eq(i64 %name69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !241
  br label %or.merge68, !dbg !241

or.merge68:                                       ; preds = %or.rhs67, %merge63
  %or71 = phi i64 [ 1, %merge63 ], [ %call70, %or.rhs67 ], !dbg !241
  %cond72 = trunc i64 %or71 to i1, !dbg !241
  br i1 %cond72, label %then73, label %else74, !dbg !241

then73:                                           ; preds = %or.merge68
  %ptr_bytes76 = load i64, ptr %ptr_bytes, align 8, !dbg !242, !tbaa !10
  ret i64 %ptr_bytes76, !dbg !242

else74:                                           ; preds = %or.merge68
  br label %merge75, !dbg !242

merge75:                                          ; preds = %else74
  %name77 = load i64, ptr %name, align 8, !dbg !242, !tbaa !10
  %call78 = call i64 @__expr_str_eq(i64 %name77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !242
  %cond79 = trunc i64 %call78 to i1, !dbg !242
  br i1 %cond79, label %then80, label %else81, !dbg !242

then80:                                           ; preds = %merge75
  %ptr_bytes83 = load i64, ptr %ptr_bytes, align 8, !dbg !243, !tbaa !10
  ret i64 %ptr_bytes83, !dbg !243

else81:                                           ; preds = %merge75
  br label %merge82, !dbg !243

merge82:                                          ; preds = %else81
  ret i64 0, !dbg !244
}

define internal i64 @prim_alignment(i64 %0, i64 %1) !dbg !245 {
entry:
  %name = alloca i64, align 8, !dbg !244
  store i64 %0, ptr %name, align 8, !dbg !244
  %ptr_bytes = alloca i64, align 8, !dbg !244
  store i64 %1, ptr %ptr_bytes, align 8, !dbg !244
  %name1 = load i64, ptr %name, align 8, !dbg !244, !tbaa !10
  %call = call i64 @__expr_str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !244
  %or.l = trunc i64 %call to i1, !dbg !244
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !244

or.rhs:                                           ; preds = %entry
  %name2 = load i64, ptr %name, align 8, !dbg !244, !tbaa !10
  %call3 = call i64 @__expr_str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !244
  br label %or.merge, !dbg !244

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !244
  %or.l4 = trunc i64 %or to i1, !dbg !244
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !244

or.rhs5:                                          ; preds = %or.merge
  %name7 = load i64, ptr %name, align 8, !dbg !244, !tbaa !10
  %call8 = call i64 @__expr_str_eq(i64 %name7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !244
  br label %or.merge6, !dbg !244

or.merge6:                                        ; preds = %or.rhs5, %or.merge
  %or9 = phi i64 [ 1, %or.merge ], [ %call8, %or.rhs5 ], !dbg !244
  %or.l10 = trunc i64 %or9 to i1, !dbg !244
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !244

or.rhs11:                                         ; preds = %or.merge6
  %name13 = load i64, ptr %name, align 8, !dbg !244, !tbaa !10
  %call14 = call i64 @__expr_str_eq(i64 %name13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !244
  br label %or.merge12, !dbg !244

or.merge12:                                       ; preds = %or.rhs11, %or.merge6
  %or15 = phi i64 [ 1, %or.merge6 ], [ %call14, %or.rhs11 ], !dbg !244
  %cond = trunc i64 %or15 to i1, !dbg !244
  br i1 %cond, label %then, label %else, !dbg !244

then:                                             ; preds = %or.merge12
  ret i64 1, !dbg !246

else:                                             ; preds = %or.merge12
  br label %merge, !dbg !246

merge:                                            ; preds = %else
  %name16 = load i64, ptr %name, align 8, !dbg !246, !tbaa !10
  %call17 = call i64 @__expr_str_eq(i64 %name16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !246
  %or.l18 = trunc i64 %call17 to i1, !dbg !246
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !246

or.rhs19:                                         ; preds = %merge
  %name21 = load i64, ptr %name, align 8, !dbg !246, !tbaa !10
  %call22 = call i64 @__expr_str_eq(i64 %name21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !246
  br label %or.merge20, !dbg !246

or.merge20:                                       ; preds = %or.rhs19, %merge
  %or23 = phi i64 [ 1, %merge ], [ %call22, %or.rhs19 ], !dbg !246
  %cond24 = trunc i64 %or23 to i1, !dbg !246
  br i1 %cond24, label %then25, label %else26, !dbg !246

then25:                                           ; preds = %or.merge20
  ret i64 2, !dbg !247

else26:                                           ; preds = %or.merge20
  br label %merge27, !dbg !247

merge27:                                          ; preds = %else26
  %name28 = load i64, ptr %name, align 8, !dbg !247, !tbaa !10
  %call29 = call i64 @__expr_str_eq(i64 %name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !247
  %or.l30 = trunc i64 %call29 to i1, !dbg !247
  br i1 %or.l30, label %or.merge32, label %or.rhs31, !dbg !247

or.rhs31:                                         ; preds = %merge27
  %name33 = load i64, ptr %name, align 8, !dbg !247, !tbaa !10
  %call34 = call i64 @__expr_str_eq(i64 %name33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !247
  br label %or.merge32, !dbg !247

or.merge32:                                       ; preds = %or.rhs31, %merge27
  %or35 = phi i64 [ 1, %merge27 ], [ %call34, %or.rhs31 ], !dbg !247
  %or.l36 = trunc i64 %or35 to i1, !dbg !247
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !247

or.rhs37:                                         ; preds = %or.merge32
  %name39 = load i64, ptr %name, align 8, !dbg !247, !tbaa !10
  %call40 = call i64 @__expr_str_eq(i64 %name39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !247
  br label %or.merge38, !dbg !247

or.merge38:                                       ; preds = %or.rhs37, %or.merge32
  %or41 = phi i64 [ 1, %or.merge32 ], [ %call40, %or.rhs37 ], !dbg !247
  %cond42 = trunc i64 %or41 to i1, !dbg !247
  br i1 %cond42, label %then43, label %else44, !dbg !247

then43:                                           ; preds = %or.merge38
  ret i64 4, !dbg !248

else44:                                           ; preds = %or.merge38
  br label %merge45, !dbg !248

merge45:                                          ; preds = %else44
  %name46 = load i64, ptr %name, align 8, !dbg !248, !tbaa !10
  %call47 = call i64 @__expr_str_eq(i64 %name46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !248
  %or.l48 = trunc i64 %call47 to i1, !dbg !248
  br i1 %or.l48, label %or.merge50, label %or.rhs49, !dbg !248

or.rhs49:                                         ; preds = %merge45
  %name51 = load i64, ptr %name, align 8, !dbg !248, !tbaa !10
  %call52 = call i64 @__expr_str_eq(i64 %name51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !248
  br label %or.merge50, !dbg !248

or.merge50:                                       ; preds = %or.rhs49, %merge45
  %or53 = phi i64 [ 1, %merge45 ], [ %call52, %or.rhs49 ], !dbg !248
  %or.l54 = trunc i64 %or53 to i1, !dbg !248
  br i1 %or.l54, label %or.merge56, label %or.rhs55, !dbg !248

or.rhs55:                                         ; preds = %or.merge50
  %name57 = load i64, ptr %name, align 8, !dbg !248, !tbaa !10
  %call58 = call i64 @__expr_str_eq(i64 %name57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !248
  br label %or.merge56, !dbg !248

or.merge56:                                       ; preds = %or.rhs55, %or.merge50
  %or59 = phi i64 [ 1, %or.merge50 ], [ %call58, %or.rhs55 ], !dbg !248
  %cond60 = trunc i64 %or59 to i1, !dbg !248
  br i1 %cond60, label %then61, label %else62, !dbg !248

then61:                                           ; preds = %or.merge56
  ret i64 8, !dbg !249

else62:                                           ; preds = %or.merge56
  br label %merge63, !dbg !249

merge63:                                          ; preds = %else62
  %name64 = load i64, ptr %name, align 8, !dbg !249, !tbaa !10
  %call65 = call i64 @__expr_str_eq(i64 %name64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !249
  %or.l66 = trunc i64 %call65 to i1, !dbg !249
  br i1 %or.l66, label %or.merge68, label %or.rhs67, !dbg !249

or.rhs67:                                         ; preds = %merge63
  %name69 = load i64, ptr %name, align 8, !dbg !249, !tbaa !10
  %call70 = call i64 @__expr_str_eq(i64 %name69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !249
  br label %or.merge68, !dbg !249

or.merge68:                                       ; preds = %or.rhs67, %merge63
  %or71 = phi i64 [ 1, %merge63 ], [ %call70, %or.rhs67 ], !dbg !249
  %cond72 = trunc i64 %or71 to i1, !dbg !249
  br i1 %cond72, label %then73, label %else74, !dbg !249

then73:                                           ; preds = %or.merge68
  %ptr_bytes76 = load i64, ptr %ptr_bytes, align 8, !dbg !250, !tbaa !10
  ret i64 %ptr_bytes76, !dbg !250

else74:                                           ; preds = %or.merge68
  br label %merge75, !dbg !250

merge75:                                          ; preds = %else74
  %name77 = load i64, ptr %name, align 8, !dbg !250, !tbaa !10
  %call78 = call i64 @__expr_str_eq(i64 %name77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !250
  %cond79 = trunc i64 %call78 to i1, !dbg !250
  br i1 %cond79, label %then80, label %else81, !dbg !250

then80:                                           ; preds = %merge75
  %ptr_bytes83 = load i64, ptr %ptr_bytes, align 8, !dbg !251, !tbaa !10
  ret i64 %ptr_bytes83, !dbg !251

else81:                                           ; preds = %merge75
  br label %merge82, !dbg !251

merge82:                                          ; preds = %else81
  ret i64 0, !dbg !252
}

define i64 @codegen_size_of(i64 %0, i64 %1) !dbg !253 {
entry:
  %ctx = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %ctx, align 8, !dbg !252
  %e = alloca i64, align 8, !dbg !252
  store i64 %1, ptr %e, align 8, !dbg !252
  %e1 = load i64, ptr %e, align 8, !dbg !265, !tbaa !10
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !265
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !265
  %type_args = load i64, ptr %field, align 8, !dbg !265
  %type_args2 = alloca i64, align 8, !dbg !265
  store i64 %type_args, ptr %type_args2, align 8, !dbg !265
    #dbg_declare(ptr %type_args2, !255, !DIExpression(), !266)
  %call = call i64 @List.len(i64 %type_args), !dbg !267
  %ta_count = alloca i64, align 8, !dbg !267
  store i64 %call, ptr %ta_count, align 8, !dbg !267
    #dbg_declare(ptr %ta_count, !256, !DIExpression(), !268)
  %eq = icmp eq i64 %call, 0, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %cond = trunc i64 %eq.i64 to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !267, !tbaa !10
  %call4 = call i64 @CodegenCtx.error(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !267
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !269, !tbaa !10
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !269
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !269
  ret i64 %call7, !dbg !269

else:                                             ; preds = %entry
  br label %merge, !dbg !269

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call, 1, !dbg !269
  %gt.i64 = zext i1 %gt to i64, !dbg !269
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !269
  br i1 %cond8, label %then9, label %else10, !dbg !269

then9:                                            ; preds = %merge
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !269, !tbaa !10
  %call13 = call i64 @CodegenCtx.error(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !269
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !270, !tbaa !10
  %call15 = call i64 @codegen_target_ty_size(i64 %ctx14), !dbg !270
  %call16 = call i64 @LLVMConstInt(i64 %call15, i64 0, i64 0), !dbg !270
  ret i64 %call16, !dbg !270

else10:                                           ; preds = %merge
  br label %merge11, !dbg !270

merge11:                                          ; preds = %else10
  %e17 = load i64, ptr %e, align 8, !dbg !271, !tbaa !10
  %s.ptr18 = inttoptr i64 %e17 to ptr, !dbg !271
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !271
  %args = load i64, ptr %field19, align 8, !dbg !271
  %val_args = alloca i64, align 8, !dbg !271
  store i64 %args, ptr %val_args, align 8, !dbg !271
    #dbg_declare(ptr %val_args, !257, !DIExpression(), !272)
  %call20 = call i64 @List.len(i64 %args), !dbg !271
  %gt21 = icmp sgt i64 %call20, 0, !dbg !271
  %gt.i6422 = zext i1 %gt21 to i64, !dbg !271
  %cond23 = trunc i64 %gt.i6422 to i1, !dbg !271
  br i1 %cond23, label %then24, label %else25, !dbg !271

then24:                                           ; preds = %merge11
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !271, !tbaa !10
  %call28 = call i64 @CodegenCtx.error(i64 %ctx27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !271
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !273, !tbaa !10
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !273
  %call31 = call i64 @LLVMConstInt(i64 %call30, i64 0, i64 0), !dbg !273
  ret i64 %call31, !dbg !273

else25:                                           ; preds = %merge11
  br label %merge26, !dbg !273

merge26:                                          ; preds = %else25
  %idx = call i64 @List.__index(i64 %type_args, i64 0), !dbg !274
  %ta = alloca i64, align 8, !dbg !274
  store i64 %idx, ptr %ta, align 8, !dbg !274
    #dbg_declare(ptr %ta, !258, !DIExpression(), !275)
  %type_name = alloca i64, align 8, !dbg !276
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !276, !tbaa !10
    #dbg_declare(ptr %type_name, !259, !DIExpression(), !277)
  %match.res = alloca i64, align 8, !dbg !276
  store i64 0, ptr %match.res, align 8, !dbg !276
  %tag = and i64 %idx, 255, !dbg !276
  %match.cmp = icmp eq i64 %tag, 0, !dbg !276
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !276

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !278
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !279, !tbaa !10
  %call40 = call i64 @codegen_target_ptr_bits(i64 %ctx39), !dbg !279
  %div = sdiv i64 %call40, 8, !dbg !279
  %ptr_bytes = alloca i64, align 8, !dbg !279
  store i64 %div, ptr %ptr_bytes, align 8, !dbg !279
    #dbg_declare(ptr %ptr_bytes, !260, !DIExpression(), !280)
  %type_name41 = load i64, ptr %type_name, align 8, !dbg !281, !tbaa !10
  %call42 = call i64 @prim_byte_size(i64 %type_name41, i64 %div), !dbg !281
  %prim_sz = alloca i64, align 8, !dbg !281
  store i64 %call42, ptr %prim_sz, align 8, !dbg !281
    #dbg_declare(ptr %prim_sz, !261, !DIExpression(), !282)
  %ne = icmp ne i64 %call42, 0, !dbg !281
  %ne.i64 = zext i1 %ne to i64, !dbg !281
  %cond43 = trunc i64 %ne.i64 to i1, !dbg !281
  br i1 %cond43, label %then44, label %else45, !dbg !281

match.arm:                                        ; preds = %merge26
  %payload = ashr i64 %idx, 8, !dbg !276
  %call32 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !283
  store i64 %call32, ptr %type_name, align 8, !dbg !283, !tbaa !10
  store i64 %call32, ptr %match.res, align 8, !dbg !283
  br label %match.end, !dbg !283

match.next:                                       ; preds = %merge26
  br label %match.arm33, !dbg !283

match.arm33:                                      ; preds = %match.next
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !10
  %call35 = call i64 @CodegenCtx.error(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !283
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !278, !tbaa !10
  %call37 = call i64 @codegen_target_ty_size(i64 %ctx36), !dbg !278
  %call38 = call i64 @LLVMConstInt(i64 %call37, i64 0, i64 0), !dbg !278
  ret i64 %call38, !dbg !278

then44:                                           ; preds = %match.end
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !284, !tbaa !10
  %call48 = call i64 @codegen_target_ty_size(i64 %ctx47), !dbg !284
  %call49 = call i64 @LLVMConstInt(i64 %call48, i64 %call42, i64 0), !dbg !284
  ret i64 %call49, !dbg !284

else45:                                           ; preds = %match.end
  br label %merge46, !dbg !284

merge46:                                          ; preds = %else45
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !10
  %type_name51 = load i64, ptr %type_name, align 8, !dbg !285, !tbaa !10
  %call52 = call i64 @CodegenCtx.lookup_struct_size_assert(i64 %ctx50, i64 %type_name51), !dbg !285
  %asserted = alloca i64, align 8, !dbg !285
  store i64 %call52, ptr %asserted, align 8, !dbg !285
    #dbg_declare(ptr %asserted, !262, !DIExpression(), !286)
  %ne53 = icmp ne i64 %call52, 0, !dbg !285
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !285
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !285
  br i1 %cond55, label %then56, label %else57, !dbg !285

then56:                                           ; preds = %merge46
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !10
  %call60 = call i64 @codegen_target_ty_size(i64 %ctx59), !dbg !287
  %call61 = call i64 @LLVMConstInt(i64 %call60, i64 %call52, i64 0), !dbg !287
  ret i64 %call61, !dbg !287

else57:                                           ; preds = %merge46
  br label %merge58, !dbg !287

merge58:                                          ; preds = %else57
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !288, !tbaa !10
  %type_name63 = load i64, ptr %type_name, align 8, !dbg !288, !tbaa !10
  %call64 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx62, i64 %type_name63), !dbg !288
  %field_count = alloca i64, align 8, !dbg !288
  store i64 %call64, ptr %field_count, align 8, !dbg !288
    #dbg_declare(ptr %field_count, !263, !DIExpression(), !289)
  %gt65 = icmp sgt i64 %call64, 0, !dbg !288
  %gt.i6466 = zext i1 %gt65 to i64, !dbg !288
  %cond67 = trunc i64 %gt.i6466 to i1, !dbg !288
  br i1 %cond67, label %then68, label %else69, !dbg !288

then68:                                           ; preds = %merge58
  %mul = mul i64 %call64, %div, !dbg !290
  %struct_size = alloca i64, align 8, !dbg !290
  store i64 %mul, ptr %struct_size, align 8, !dbg !290
    #dbg_declare(ptr %struct_size, !264, !DIExpression(), !291)
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !292, !tbaa !10
  %call72 = call i64 @codegen_target_ty_size(i64 %ctx71), !dbg !292
  %call73 = call i64 @LLVMConstInt(i64 %call72, i64 %mul, i64 0), !dbg !292
  ret i64 %call73, !dbg !292

else69:                                           ; preds = %merge58
  br label %merge70, !dbg !292

merge70:                                          ; preds = %else69
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !293, !tbaa !10
  %call75 = call i64 @codegen_target_ty_size(i64 %ctx74), !dbg !293
  %call76 = call i64 @LLVMConstInt(i64 %call75, i64 %div, i64 0), !dbg !293
  ret i64 %call76, !dbg !293
}

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @CodegenCtx.lookup_struct_size_assert(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_count(i64, i64)

define i64 @codegen_align_of(i64 %0, i64 %1) !dbg !294 {
entry:
  %ctx = alloca i64, align 8, !dbg !293
  store i64 %0, ptr %ctx, align 8, !dbg !293
  %e = alloca i64, align 8, !dbg !293
  store i64 %1, ptr %e, align 8, !dbg !293
  %e1 = load i64, ptr %e, align 8, !dbg !303, !tbaa !10
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !303
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !303
  %type_args = load i64, ptr %field, align 8, !dbg !303
  %type_args2 = alloca i64, align 8, !dbg !303
  store i64 %type_args, ptr %type_args2, align 8, !dbg !303
    #dbg_declare(ptr %type_args2, !296, !DIExpression(), !304)
  %call = call i64 @List.len(i64 %type_args), !dbg !305
  %ta_count = alloca i64, align 8, !dbg !305
  store i64 %call, ptr %ta_count, align 8, !dbg !305
    #dbg_declare(ptr %ta_count, !297, !DIExpression(), !306)
  %eq = icmp eq i64 %call, 0, !dbg !305
  %eq.i64 = zext i1 %eq to i64, !dbg !305
  %cond = trunc i64 %eq.i64 to i1, !dbg !305
  br i1 %cond, label %then, label %else, !dbg !305

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !10
  %call4 = call i64 @CodegenCtx.error(i64 %ctx3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !305
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !307, !tbaa !10
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !307
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 1, i64 0), !dbg !307
  ret i64 %call7, !dbg !307

else:                                             ; preds = %entry
  br label %merge, !dbg !307

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call, 1, !dbg !307
  %gt.i64 = zext i1 %gt to i64, !dbg !307
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !307
  br i1 %cond8, label %then9, label %else10, !dbg !307

then9:                                            ; preds = %merge
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !307, !tbaa !10
  %call13 = call i64 @CodegenCtx.error(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !307
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !10
  %call15 = call i64 @codegen_target_ty_size(i64 %ctx14), !dbg !308
  %call16 = call i64 @LLVMConstInt(i64 %call15, i64 1, i64 0), !dbg !308
  ret i64 %call16, !dbg !308

else10:                                           ; preds = %merge
  br label %merge11, !dbg !308

merge11:                                          ; preds = %else10
  %e17 = load i64, ptr %e, align 8, !dbg !309, !tbaa !10
  %s.ptr18 = inttoptr i64 %e17 to ptr, !dbg !309
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !309
  %args = load i64, ptr %field19, align 8, !dbg !309
  %val_args = alloca i64, align 8, !dbg !309
  store i64 %args, ptr %val_args, align 8, !dbg !309
    #dbg_declare(ptr %val_args, !298, !DIExpression(), !310)
  %call20 = call i64 @List.len(i64 %args), !dbg !309
  %gt21 = icmp sgt i64 %call20, 0, !dbg !309
  %gt.i6422 = zext i1 %gt21 to i64, !dbg !309
  %cond23 = trunc i64 %gt.i6422 to i1, !dbg !309
  br i1 %cond23, label %then24, label %else25, !dbg !309

then24:                                           ; preds = %merge11
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !309, !tbaa !10
  %call28 = call i64 @CodegenCtx.error(i64 %ctx27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !309
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !311, !tbaa !10
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !311
  %call31 = call i64 @LLVMConstInt(i64 %call30, i64 1, i64 0), !dbg !311
  ret i64 %call31, !dbg !311

else25:                                           ; preds = %merge11
  br label %merge26, !dbg !311

merge26:                                          ; preds = %else25
  %idx = call i64 @List.__index(i64 %type_args, i64 0), !dbg !312
  %ta = alloca i64, align 8, !dbg !312
  store i64 %idx, ptr %ta, align 8, !dbg !312
    #dbg_declare(ptr %ta, !299, !DIExpression(), !313)
  %type_name = alloca i64, align 8, !dbg !314
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !314, !tbaa !10
    #dbg_declare(ptr %type_name, !300, !DIExpression(), !315)
  %match.res = alloca i64, align 8, !dbg !314
  store i64 0, ptr %match.res, align 8, !dbg !314
  %tag = and i64 %idx, 255, !dbg !314
  %match.cmp = icmp eq i64 %tag, 0, !dbg !314
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !314

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !316
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !317, !tbaa !10
  %call40 = call i64 @codegen_target_ptr_bits(i64 %ctx39), !dbg !317
  %div = sdiv i64 %call40, 8, !dbg !317
  %ptr_bytes = alloca i64, align 8, !dbg !317
  store i64 %div, ptr %ptr_bytes, align 8, !dbg !317
    #dbg_declare(ptr %ptr_bytes, !301, !DIExpression(), !318)
  %type_name41 = load i64, ptr %type_name, align 8, !dbg !319, !tbaa !10
  %call42 = call i64 @prim_alignment(i64 %type_name41, i64 %div), !dbg !319
  %prim_al = alloca i64, align 8, !dbg !319
  store i64 %call42, ptr %prim_al, align 8, !dbg !319
    #dbg_declare(ptr %prim_al, !302, !DIExpression(), !320)
  %ne = icmp ne i64 %call42, 0, !dbg !319
  %ne.i64 = zext i1 %ne to i64, !dbg !319
  %cond43 = trunc i64 %ne.i64 to i1, !dbg !319
  br i1 %cond43, label %then44, label %else45, !dbg !319

match.arm:                                        ; preds = %merge26
  %payload = ashr i64 %idx, 8, !dbg !314
  %call32 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !321
  store i64 %call32, ptr %type_name, align 8, !dbg !321, !tbaa !10
  store i64 %call32, ptr %match.res, align 8, !dbg !321
  br label %match.end, !dbg !321

match.next:                                       ; preds = %merge26
  br label %match.arm33, !dbg !321

match.arm33:                                      ; preds = %match.next
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !321, !tbaa !10
  %call35 = call i64 @CodegenCtx.error(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !321
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !316, !tbaa !10
  %call37 = call i64 @codegen_target_ty_size(i64 %ctx36), !dbg !316
  %call38 = call i64 @LLVMConstInt(i64 %call37, i64 1, i64 0), !dbg !316
  ret i64 %call38, !dbg !316

then44:                                           ; preds = %match.end
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !10
  %call48 = call i64 @codegen_target_ty_size(i64 %ctx47), !dbg !322
  %call49 = call i64 @LLVMConstInt(i64 %call48, i64 %call42, i64 0), !dbg !322
  ret i64 %call49, !dbg !322

else45:                                           ; preds = %match.end
  br label %merge46, !dbg !322

merge46:                                          ; preds = %else45
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !323, !tbaa !10
  %call51 = call i64 @codegen_target_ty_size(i64 %ctx50), !dbg !323
  %call52 = call i64 @LLVMConstInt(i64 %call51, i64 %div, i64 0), !dbg !323
  ret i64 %call52, !dbg !323
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_intrinsics.vl", directory: ".")
!2 = distinct !DISubprogram(name: "auto_declare_fn", linkageName: "auto_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "typed", scope: !2, file: !1, line: 52, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 57, type: !7)
!9 = !DILocation(line: 52, column: 9, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 52, scope: !2)
!15 = !DILocation(line: 54, column: 13, scope: !2)
!16 = !DILocation(line: 57, column: 5, scope: !2)
!17 = !DILocation(line: 57, scope: !2)
!18 = !DILocation(line: 58, column: 5, scope: !2)
!19 = distinct !DISubprogram(name: "get_or_declare_fn", linkageName: "get_or_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21}
!21 = !DILocalVariable(name: "existing", scope: !19, file: !1, line: 63, type: !7)
!22 = !DILocation(line: 63, column: 5, scope: !19)
!23 = !DILocation(line: 63, scope: !19)
!24 = !DILocation(line: 64, column: 24, scope: !19)
!25 = !DILocation(line: 65, column: 5, scope: !19)
!26 = distinct !DISubprogram(name: "guess_receiver_type", linkageName: "guess_receiver_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 71, column: 40, scope: !26)
!28 = !DILocation(line: 72, column: 39, scope: !26)
!29 = !DILocation(line: 73, column: 42, scope: !26)
!30 = !DILocation(line: 74, column: 40, scope: !26)
!31 = !DILocation(line: 75, column: 41, scope: !26)
!32 = !DILocation(line: 76, column: 41, scope: !26)
!33 = !DILocation(line: 77, column: 43, scope: !26)
!34 = !DILocation(line: 81, column: 9, scope: !26)
!35 = !DILocation(line: 80, column: 29, scope: !26)
!36 = !DILocation(line: 84, column: 39, scope: !26)
!37 = !DILocation(line: 85, column: 40, scope: !26)
!38 = !DILocation(line: 86, column: 42, scope: !26)
!39 = !DILocation(line: 87, column: 42, scope: !26)
!40 = !DILocation(line: 89, column: 43, scope: !26)
!41 = !DILocation(line: 90, column: 47, scope: !26)
!42 = !DILocation(line: 91, column: 45, scope: !26)
!43 = !DILocation(line: 92, column: 44, scope: !26)
!44 = !DILocation(line: 93, column: 40, scope: !26)
!45 = !DILocation(line: 94, column: 44, scope: !26)
!46 = !DILocation(line: 95, column: 44, scope: !26)
!47 = !DILocation(line: 96, column: 43, scope: !26)
!48 = !DILocation(line: 97, column: 44, scope: !26)
!49 = !DILocation(line: 99, column: 39, scope: !26)
!50 = !DILocation(line: 100, column: 41, scope: !26)
!51 = !DILocation(line: 101, column: 44, scope: !26)
!52 = !DILocation(line: 102, column: 5, scope: !26)
!53 = distinct !DISubprogram(name: "resolve_guessed_method", linkageName: "resolve_guessed_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "qualified", scope: !53, file: !1, line: 111, type: !7)
!56 = !DILocation(line: 109, column: 9, scope: !53)
!57 = !DILocation(line: 111, column: 5, scope: !53)
!58 = !DILocation(line: 111, scope: !53)
!59 = !DILocation(line: 112, column: 5, scope: !53)
!60 = distinct !DISubprogram(name: "codegen_inline_asm", linkageName: "codegen_inline_asm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77}
!62 = !DILocalVariable(name: "args", scope: !60, file: !1, line: 122, type: !7)
!63 = !DILocalVariable(name: "arg_count", scope: !60, file: !1, line: 123, type: !7)
!64 = !DILocalVariable(name: "arch", scope: !60, file: !1, line: 130, type: !7)
!65 = !DILocalVariable(name: "template", scope: !60, file: !1, line: 138, type: !7)
!66 = !DILocalVariable(name: "constraints", scope: !60, file: !1, line: 139, type: !7)
!67 = !DILocalVariable(name: "n_outputs", scope: !60, file: !1, line: 142, type: !7)
!68 = !DILocalVariable(name: "nval", scope: !60, file: !1, line: 145, type: !7)
!69 = !DILocalVariable(name: "is_volatile", scope: !60, file: !1, line: 154, type: !7)
!70 = !DILocalVariable(name: "val", scope: !60, file: !1, line: 157, type: !7)
!71 = !DILocalVariable(name: "out_var_name", scope: !60, file: !1, line: 166, type: !7)
!72 = !DILocalVariable(name: "n_inputs", scope: !60, file: !1, line: 169, type: !7)
!73 = !DILocalVariable(name: "input_vals", scope: !60, file: !1, line: 181, type: !7)
!74 = !DILocalVariable(name: "idx", scope: !60, file: !1, line: 183, type: !7)
!75 = !DILocalVariable(name: "in_val", scope: !60, file: !1, line: 185, type: !7)
!76 = !DILocalVariable(name: "result", scope: !60, file: !1, line: 196, type: !7)
!77 = !DILocalVariable(name: "alloca", scope: !60, file: !1, line: 200, type: !7)
!78 = !DILocation(line: 122, column: 5, scope: !60)
!79 = !DILocation(line: 122, scope: !60)
!80 = !DILocation(line: 123, column: 5, scope: !60)
!81 = !DILocation(line: 123, scope: !60)
!82 = !DILocation(line: 126, column: 9, scope: !60)
!83 = !DILocation(line: 130, column: 5, scope: !60)
!84 = !DILocation(line: 130, scope: !60)
!85 = !DILocation(line: 133, column: 13, scope: !60)
!86 = !DILocation(line: 138, column: 5, scope: !60)
!87 = !DILocation(line: 138, scope: !60)
!88 = !DILocation(line: 139, column: 5, scope: !60)
!89 = !DILocation(line: 139, scope: !60)
!90 = !DILocation(line: 142, column: 5, scope: !60)
!91 = !DILocation(line: 142, scope: !60)
!92 = !DILocation(line: 147, column: 27, scope: !60)
!93 = !DILocation(line: 154, column: 5, scope: !60)
!94 = !DILocation(line: 154, scope: !60)
!95 = !DILocation(line: 145, column: 13, scope: !60)
!96 = !DILocation(line: 145, scope: !60)
!97 = !DILocation(line: 159, column: 29, scope: !60)
!98 = !DILocation(line: 166, column: 5, scope: !60)
!99 = !DILocation(line: 166, scope: !60)
!100 = !DILocation(line: 169, column: 5, scope: !60)
!101 = !DILocation(line: 169, scope: !60)
!102 = !DILocation(line: 157, column: 13, scope: !60)
!103 = !DILocation(line: 157, scope: !60)
!104 = !DILocation(line: 171, column: 18, scope: !60)
!105 = !DILocation(line: 177, column: 9, scope: !60)
!106 = !DILocation(line: 181, column: 5, scope: !60)
!107 = !DILocation(line: 181, scope: !60)
!108 = !DILocation(line: 183, column: 9, scope: !60)
!109 = !DILocation(line: 183, scope: !60)
!110 = !DILocation(line: 184, column: 9, scope: !60)
!111 = !DILocation(line: 191, column: 17, scope: !60)
!112 = !DILocation(line: 196, column: 5, scope: !60)
!113 = !DILocation(line: 196, scope: !60)
!114 = !DILocation(line: 185, column: 13, scope: !60)
!115 = !DILocation(line: 185, scope: !60)
!116 = !DILocation(line: 200, column: 9, scope: !60)
!117 = !DILocation(line: 200, scope: !60)
!118 = !DILocation(line: 206, column: 5, scope: !60)
!119 = distinct !DISubprogram(name: "codegen_asm_get_string_arg", linkageName: "codegen_asm_get_string_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = !DILocation(line: 239, column: 5, scope: !121)
!121 = distinct !DISubprogram(name: "codegen_asm_arch_matches", linkageName: "codegen_asm_arch_matches", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125}
!123 = !DILocalVariable(name: "tlen", scope: !121, file: !1, line: 212, type: !7)
!124 = !DILocalVariable(name: "alen", scope: !121, file: !1, line: 213, type: !7)
!125 = !DILocalVariable(name: "matched", scope: !121, file: !1, line: 217, type: !7)
!126 = !DILocation(line: 248, column: 16, scope: !119)
!127 = !DILocation(line: 246, column: 13, scope: !119)
!128 = !DILocation(line: 212, column: 5, scope: !121)
!129 = !DILocation(line: 212, scope: !121)
!130 = !DILocation(line: 213, column: 5, scope: !121)
!131 = !DILocation(line: 213, scope: !121)
!132 = !DILocation(line: 217, column: 9, scope: !121)
!133 = !DILocation(line: 217, scope: !121)
!134 = !DILocation(line: 218, column: 9, scope: !121)
!135 = !DILocation(line: 223, column: 22, scope: !121)
!136 = !DILocation(line: 220, column: 25, scope: !121)
!137 = !DILocation(line: 229, column: 13, scope: !121)
!138 = !DILocation(line: 235, column: 13, scope: !121)
!139 = distinct !DISubprogram(name: "codegen_volatile_store", linkageName: "codegen_volatile_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142, !143, !144, !145, !146}
!141 = !DILocalVariable(name: "args", scope: !139, file: !1, line: 259, type: !7)
!142 = !DILocalVariable(name: "arg_count", scope: !139, file: !1, line: 260, type: !7)
!143 = !DILocalVariable(name: "addr_val", scope: !139, file: !1, line: 265, type: !7)
!144 = !DILocalVariable(name: "data_val", scope: !139, file: !1, line: 266, type: !7)
!145 = !DILocalVariable(name: "ptr", scope: !139, file: !1, line: 267, type: !7)
!146 = !DILocalVariable(name: "store_inst", scope: !139, file: !1, line: 268, type: !7)
!147 = !DILocation(line: 259, column: 5, scope: !139)
!148 = !DILocation(line: 259, scope: !139)
!149 = !DILocation(line: 260, column: 5, scope: !139)
!150 = !DILocation(line: 260, scope: !139)
!151 = !DILocation(line: 263, column: 9, scope: !139)
!152 = !DILocation(line: 265, column: 5, scope: !139)
!153 = !DILocation(line: 265, scope: !139)
!154 = !DILocation(line: 266, column: 5, scope: !139)
!155 = !DILocation(line: 266, scope: !139)
!156 = !DILocation(line: 267, column: 5, scope: !139)
!157 = !DILocation(line: 267, scope: !139)
!158 = !DILocation(line: 268, column: 5, scope: !139)
!159 = !DILocation(line: 268, scope: !139)
!160 = !DILocation(line: 270, column: 5, scope: !139)
!161 = distinct !DISubprogram(name: "codegen_volatile_load", linkageName: "codegen_volatile_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165, !166, !167}
!163 = !DILocalVariable(name: "args", scope: !161, file: !1, line: 276, type: !7)
!164 = !DILocalVariable(name: "arg_count", scope: !161, file: !1, line: 277, type: !7)
!165 = !DILocalVariable(name: "addr_val", scope: !161, file: !1, line: 282, type: !7)
!166 = !DILocalVariable(name: "ptr", scope: !161, file: !1, line: 283, type: !7)
!167 = !DILocalVariable(name: "load_inst", scope: !161, file: !1, line: 284, type: !7)
!168 = !DILocation(line: 276, column: 5, scope: !161)
!169 = !DILocation(line: 276, scope: !161)
!170 = !DILocation(line: 277, column: 5, scope: !161)
!171 = !DILocation(line: 277, scope: !161)
!172 = !DILocation(line: 280, column: 9, scope: !161)
!173 = !DILocation(line: 282, column: 5, scope: !161)
!174 = !DILocation(line: 282, scope: !161)
!175 = !DILocation(line: 283, column: 5, scope: !161)
!176 = !DILocation(line: 283, scope: !161)
!177 = !DILocation(line: 284, column: 5, scope: !161)
!178 = !DILocation(line: 284, scope: !161)
!179 = !DILocation(line: 286, column: 5, scope: !161)
!180 = distinct !DISubprogram(name: "codegen_enable_stack", linkageName: "codegen_enable_stack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196}
!182 = !DILocalVariable(name: "args", scope: !180, file: !1, line: 296, type: !7)
!183 = !DILocalVariable(name: "arg_count", scope: !180, file: !1, line: 297, type: !7)
!184 = !DILocalVariable(name: "sp_val", scope: !180, file: !1, line: 302, type: !7)
!185 = !DILocalVariable(name: "mem_clobber", scope: !180, file: !1, line: 306, type: !7)
!186 = !DILocalVariable(name: "asm_str", scope: !180, file: !1, line: 307, type: !7)
!187 = !DILocalVariable(name: "constraints", scope: !180, file: !1, line: 308, type: !7)
!188 = !DILocalVariable(name: "sp_trunc", scope: !180, file: !1, line: 322, type: !7)
!189 = !DILocalVariable(name: "sp_lo", scope: !180, file: !1, line: 323, type: !7)
!190 = !DILocalVariable(name: "sp_hi_shifted", scope: !180, file: !1, line: 324, type: !7)
!191 = !DILocalVariable(name: "sp_hi", scope: !180, file: !1, line: 325, type: !7)
!192 = !DILocalVariable(name: "spl_ptr", scope: !180, file: !1, line: 326, type: !7)
!193 = !DILocalVariable(name: "sph_ptr", scope: !180, file: !1, line: 327, type: !7)
!194 = !DILocalVariable(name: "st_hi", scope: !180, file: !1, line: 329, type: !7)
!195 = !DILocalVariable(name: "st_lo", scope: !180, file: !1, line: 331, type: !7)
!196 = !DILocalVariable(name: "input_vals", scope: !180, file: !1, line: 346, type: !7)
!197 = !DILocation(line: 296, column: 5, scope: !180)
!198 = !DILocation(line: 296, scope: !180)
!199 = !DILocation(line: 297, column: 5, scope: !180)
!200 = !DILocation(line: 297, scope: !180)
!201 = !DILocation(line: 300, column: 9, scope: !180)
!202 = !DILocation(line: 302, column: 5, scope: !180)
!203 = !DILocation(line: 302, scope: !180)
!204 = !DILocation(line: 306, column: 5, scope: !180)
!205 = !DILocation(line: 306, scope: !180)
!206 = !DILocation(line: 307, column: 5, scope: !180)
!207 = !DILocation(line: 307, scope: !180)
!208 = !DILocation(line: 308, column: 5, scope: !180)
!209 = !DILocation(line: 308, scope: !180)
!210 = !DILocation(line: 310, column: 17, scope: !180)
!211 = !DILocation(line: 311, column: 21, scope: !180)
!212 = !DILocation(line: 338, column: 9, scope: !180)
!213 = !DILocation(line: 346, column: 5, scope: !180)
!214 = !DILocation(line: 346, scope: !180)
!215 = !DILocation(line: 353, column: 5, scope: !180)
!216 = !DILocation(line: 313, column: 17, scope: !180)
!217 = !DILocation(line: 314, column: 21, scope: !180)
!218 = !DILocation(line: 316, column: 17, scope: !180)
!219 = !DILocation(line: 317, column: 21, scope: !180)
!220 = !DILocation(line: 322, column: 9, scope: !180)
!221 = !DILocation(line: 322, scope: !180)
!222 = !DILocation(line: 323, column: 9, scope: !180)
!223 = !DILocation(line: 323, scope: !180)
!224 = !DILocation(line: 324, column: 9, scope: !180)
!225 = !DILocation(line: 324, scope: !180)
!226 = !DILocation(line: 325, column: 9, scope: !180)
!227 = !DILocation(line: 325, scope: !180)
!228 = !DILocation(line: 326, column: 9, scope: !180)
!229 = !DILocation(line: 326, scope: !180)
!230 = !DILocation(line: 327, column: 9, scope: !180)
!231 = !DILocation(line: 327, scope: !180)
!232 = !DILocation(line: 329, column: 9, scope: !180)
!233 = !DILocation(line: 329, scope: !180)
!234 = !DILocation(line: 331, column: 9, scope: !180)
!235 = !DILocation(line: 331, scope: !180)
!236 = !DILocation(line: 335, column: 9, scope: !180)
!237 = distinct !DISubprogram(name: "prim_byte_size", linkageName: "prim_byte_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!238 = !DILocation(line: 363, column: 127, scope: !237)
!239 = !DILocation(line: 364, column: 67, scope: !237)
!240 = !DILocation(line: 365, column: 97, scope: !237)
!241 = !DILocation(line: 366, column: 97, scope: !237)
!242 = !DILocation(line: 367, column: 71, scope: !237)
!243 = !DILocation(line: 368, column: 40, scope: !237)
!244 = !DILocation(line: 369, column: 5, scope: !237)
!245 = distinct !DISubprogram(name: "prim_alignment", linkageName: "prim_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!246 = !DILocation(line: 375, column: 127, scope: !245)
!247 = !DILocation(line: 376, column: 67, scope: !245)
!248 = !DILocation(line: 377, column: 97, scope: !245)
!249 = !DILocation(line: 378, column: 97, scope: !245)
!250 = !DILocation(line: 379, column: 71, scope: !245)
!251 = !DILocation(line: 380, column: 40, scope: !245)
!252 = !DILocation(line: 381, column: 5, scope: !245)
!253 = distinct !DISubprogram(name: "codegen_size_of", linkageName: "codegen_size_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255, !256, !257, !258, !259, !260, !261, !262, !263, !264}
!255 = !DILocalVariable(name: "type_args", scope: !253, file: !1, line: 387, type: !7)
!256 = !DILocalVariable(name: "ta_count", scope: !253, file: !1, line: 388, type: !7)
!257 = !DILocalVariable(name: "val_args", scope: !253, file: !1, line: 397, type: !7)
!258 = !DILocalVariable(name: "ta", scope: !253, file: !1, line: 402, type: !7)
!259 = !DILocalVariable(name: "type_name", scope: !253, file: !1, line: 403, type: !7)
!260 = !DILocalVariable(name: "ptr_bytes", scope: !253, file: !1, line: 413, type: !7)
!261 = !DILocalVariable(name: "prim_sz", scope: !253, file: !1, line: 415, type: !7)
!262 = !DILocalVariable(name: "asserted", scope: !253, file: !1, line: 420, type: !7)
!263 = !DILocalVariable(name: "field_count", scope: !253, file: !1, line: 425, type: !7)
!264 = !DILocalVariable(name: "struct_size", scope: !253, file: !1, line: 427, type: !7)
!265 = !DILocation(line: 387, column: 5, scope: !253)
!266 = !DILocation(line: 387, scope: !253)
!267 = !DILocation(line: 388, column: 5, scope: !253)
!268 = !DILocation(line: 388, scope: !253)
!269 = !DILocation(line: 391, column: 9, scope: !253)
!270 = !DILocation(line: 395, column: 9, scope: !253)
!271 = !DILocation(line: 397, column: 5, scope: !253)
!272 = !DILocation(line: 397, scope: !253)
!273 = !DILocation(line: 400, column: 9, scope: !253)
!274 = !DILocation(line: 402, column: 5, scope: !253)
!275 = !DILocation(line: 402, scope: !253)
!276 = !DILocation(line: 403, column: 5, scope: !253)
!277 = !DILocation(line: 403, scope: !253)
!278 = !DILocation(line: 410, column: 13, scope: !253)
!279 = !DILocation(line: 413, column: 5, scope: !253)
!280 = !DILocation(line: 413, scope: !253)
!281 = !DILocation(line: 415, column: 5, scope: !253)
!282 = !DILocation(line: 415, scope: !253)
!283 = !DILocation(line: 406, column: 23, scope: !253)
!284 = !DILocation(line: 417, column: 9, scope: !253)
!285 = !DILocation(line: 420, column: 5, scope: !253)
!286 = !DILocation(line: 420, scope: !253)
!287 = !DILocation(line: 422, column: 9, scope: !253)
!288 = !DILocation(line: 425, column: 5, scope: !253)
!289 = !DILocation(line: 425, scope: !253)
!290 = !DILocation(line: 427, column: 9, scope: !253)
!291 = !DILocation(line: 427, scope: !253)
!292 = !DILocation(line: 428, column: 9, scope: !253)
!293 = !DILocation(line: 431, column: 5, scope: !253)
!294 = distinct !DISubprogram(name: "codegen_align_of", linkageName: "codegen_align_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !295)
!295 = !{!296, !297, !298, !299, !300, !301, !302}
!296 = !DILocalVariable(name: "type_args", scope: !294, file: !1, line: 437, type: !7)
!297 = !DILocalVariable(name: "ta_count", scope: !294, file: !1, line: 438, type: !7)
!298 = !DILocalVariable(name: "val_args", scope: !294, file: !1, line: 447, type: !7)
!299 = !DILocalVariable(name: "ta", scope: !294, file: !1, line: 452, type: !7)
!300 = !DILocalVariable(name: "type_name", scope: !294, file: !1, line: 453, type: !7)
!301 = !DILocalVariable(name: "ptr_bytes", scope: !294, file: !1, line: 463, type: !7)
!302 = !DILocalVariable(name: "prim_al", scope: !294, file: !1, line: 465, type: !7)
!303 = !DILocation(line: 437, column: 5, scope: !294)
!304 = !DILocation(line: 437, scope: !294)
!305 = !DILocation(line: 438, column: 5, scope: !294)
!306 = !DILocation(line: 438, scope: !294)
!307 = !DILocation(line: 441, column: 9, scope: !294)
!308 = !DILocation(line: 445, column: 9, scope: !294)
!309 = !DILocation(line: 447, column: 5, scope: !294)
!310 = !DILocation(line: 447, scope: !294)
!311 = !DILocation(line: 450, column: 9, scope: !294)
!312 = !DILocation(line: 452, column: 5, scope: !294)
!313 = !DILocation(line: 452, scope: !294)
!314 = !DILocation(line: 453, column: 5, scope: !294)
!315 = !DILocation(line: 453, scope: !294)
!316 = !DILocation(line: 460, column: 13, scope: !294)
!317 = !DILocation(line: 463, column: 5, scope: !294)
!318 = !DILocation(line: 463, scope: !294)
!319 = !DILocation(line: 465, column: 5, scope: !294)
!320 = !DILocation(line: 465, scope: !294)
!321 = !DILocation(line: 456, column: 23, scope: !294)
!322 = !DILocation(line: 467, column: 9, scope: !294)
!323 = !DILocation(line: 470, column: 5, scope: !294)
