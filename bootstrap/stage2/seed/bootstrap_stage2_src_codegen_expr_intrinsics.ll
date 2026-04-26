; ModuleID = 'bootstrap/stage2/src/codegen/expr_intrinsics.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_intrinsics.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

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

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @stackless_pre_stack_set(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare void @LLVMSetVolatile(i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @vela_build_inline_asm_void(i64, i64, ptr, ptr, i64)

declare i64 @vela_build_inline_asm_i64(i64, i64, ptr, ptr, i64, i64, i64)

declare ptr @vela_asm_wrap_brace(ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i1 @__expr_str_eq(ptr, ptr)

declare i64 @abi_is_typed()

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_expr(ptr, ptr)

declare i64 @LLVMBuildTrunc(i64, i64, i64, ptr)

declare i64 @LLVMBuildLShr(i64, i64, i64, ptr)

define i64 @auto_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %name = alloca ptr, align 8
  store ptr %1, ptr %name, align 8
  %arg_count = alloca i64, align 8
  store i64 %2, ptr %arg_count, align 8
  %call = call i64 @abi_is_typed()
  %ne = icmp ne i64 %call, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !9
  %name2 = load ptr, ptr %name, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !9
  %call3 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !9
  %typed = alloca i64, align 8, !dbg !9
  store i64 %call3, ptr %typed, align 8, !dbg !9
    #dbg_declare(ptr %typed, !6, !DIExpression(), !10)
  %ne4 = icmp ne i64 %call3, 0, !dbg !9
  %ne.i645 = zext i1 %ne4 to i64, !dbg !9
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !9
  br i1 %cond6, label %then7, label %else8, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !11
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !12
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !12
  %call16 = call i64 @codegen_target_ty_size(ptr %a.ptr15), !dbg !12
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !12
  %a.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !12
  %call19 = call i64 @codegen_target_ty_size(ptr %a.ptr18), !dbg !12
  %arg_count20 = load i64, ptr %arg_count, align 8, !dbg !12
  %call21 = call i64 @vela_make_fn_type_i64(i64 %call16, i64 %call19, i64 %arg_count20, i64 0), !dbg !12
  %fn_ty = alloca i64, align 8, !dbg !12
  store i64 %call21, ptr %fn_ty, align 8, !dbg !12
    #dbg_declare(ptr %fn_ty, !8, !DIExpression(), !13)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !14
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !14
  %fget24 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr23), !dbg !14
  %name25 = load ptr, ptr %name, align 8, !dbg !14
  %v.i6426 = ptrtoint ptr %name25 to i64, !dbg !14
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !14
  %call28 = call i64 @LLVMAddFunction(i64 %fget24, ptr %a.ptr27, i64 %call21), !dbg !14
  ret i64 %call28, !dbg !14

then7:                                            ; preds = %then
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !11
  %xm.ptr = inttoptr i64 %ctx10 to ptr, !dbg !11
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !11
  %name11 = load ptr, ptr %name, align 8, !dbg !11
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !11
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !11
  %call13 = call i64 @LLVMAddFunction(i64 %fget, ptr %a.ptr, i64 %call3), !dbg !11
  ret i64 %call13, !dbg !11

else8:                                            ; preds = %then
  br label %merge9, !dbg !11

merge9:                                           ; preds = %else8
  br label %merge, !dbg !11
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @CodegenCtx.__field_get_module(i64)

define i64 @get_or_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !15 {
entry:
  %ctx = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %ctx, align 8, !dbg !14
  %name = alloca ptr, align 8, !dbg !14
  store ptr %1, ptr %name, align 8, !dbg !14
  %arg_count = alloca i64, align 8, !dbg !14
  store i64 %2, ptr %arg_count, align 8, !dbg !14
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !18
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !18
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !18
  %name2 = load ptr, ptr %name, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !18
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !18
  %existing = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %existing, align 8, !dbg !18
    #dbg_declare(ptr %existing, !17, !DIExpression(), !19)
  %ne = icmp ne i64 %call, 0, !dbg !18
  %ne.i64 = zext i1 %ne to i64, !dbg !18
  %cond = trunc i64 %ne.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 %call, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !21
  %name4 = load ptr, ptr %name, align 8, !dbg !21
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !21
  %arg_count6 = load i64, ptr %arg_count, align 8, !dbg !21
  %a.ptr7 = inttoptr i64 %ctx3 to ptr, !dbg !21
  %a.ptr8 = inttoptr i64 %v.i645 to ptr, !dbg !21
  %call9 = call i64 @auto_declare_fn(ptr %a.ptr7, ptr %a.ptr8, i64 %arg_count6), !dbg !21
  ret i64 %call9, !dbg !21
}

define ptr @guess_receiver_type(ptr %0, ptr %1, i64 %2) !dbg !22 {
entry:
  %ctx = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %ctx, align 8, !dbg !21
  %method = alloca ptr, align 8, !dbg !21
  store ptr %1, ptr %method, align 8, !dbg !21
  %arg_count = alloca i64, align 8, !dbg !21
  store i64 %2, ptr %arg_count, align 8, !dbg !21
  %method1 = load ptr, ptr %method, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %method1 to i64, !dbg !21
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !21
  %call = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !21
  %p.nat = zext i1 %call to i64, !dbg !21
  %cond = trunc i64 %p.nat to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %method2 = load ptr, ptr %method, align 8, !dbg !23
  %v.i643 = ptrtoint ptr %method2 to i64, !dbg !23
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !23
  %call5 = call i1 @__expr_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !23
  %p.nat6 = zext i1 %call5 to i64, !dbg !23
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !23
  br i1 %cond7, label %then8, label %else9, !dbg !23

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !24

else9:                                            ; preds = %merge
  br label %merge10, !dbg !24

merge10:                                          ; preds = %else9
  %method11 = load ptr, ptr %method, align 8, !dbg !24
  %v.i6412 = ptrtoint ptr %method11 to i64, !dbg !24
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !24
  %call14 = call i1 @__expr_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !24
  %p.nat15 = zext i1 %call14 to i64, !dbg !24
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !24
  br i1 %cond16, label %then17, label %else18, !dbg !24

then17:                                           ; preds = %merge10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !25

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !25

merge19:                                          ; preds = %else18
  %method20 = load ptr, ptr %method, align 8, !dbg !25
  %v.i6421 = ptrtoint ptr %method20 to i64, !dbg !25
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !25
  %call23 = call i1 @__expr_str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %p.nat24 = zext i1 %call23 to i64, !dbg !25
  %cond25 = trunc i64 %p.nat24 to i1, !dbg !25
  br i1 %cond25, label %then26, label %else27, !dbg !25

then26:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !26

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !26

merge28:                                          ; preds = %else27
  %method29 = load ptr, ptr %method, align 8, !dbg !26
  %v.i6430 = ptrtoint ptr %method29 to i64, !dbg !26
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !26
  %call32 = call i1 @__expr_str_eq(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %p.nat33 = zext i1 %call32 to i64, !dbg !26
  %cond34 = trunc i64 %p.nat33 to i1, !dbg !26
  br i1 %cond34, label %then35, label %else36, !dbg !26

then35:                                           ; preds = %merge28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !27

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !27

merge37:                                          ; preds = %else36
  %method38 = load ptr, ptr %method, align 8, !dbg !27
  %v.i6439 = ptrtoint ptr %method38 to i64, !dbg !27
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !27
  %call41 = call i1 @__expr_str_eq(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !27
  %p.nat42 = zext i1 %call41 to i64, !dbg !27
  %cond43 = trunc i64 %p.nat42 to i1, !dbg !27
  br i1 %cond43, label %then44, label %else45, !dbg !27

then44:                                           ; preds = %merge37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !28

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !28

merge46:                                          ; preds = %else45
  %method47 = load ptr, ptr %method, align 8, !dbg !28
  %v.i6448 = ptrtoint ptr %method47 to i64, !dbg !28
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !28
  %call50 = call i1 @__expr_str_eq(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !28
  %p.nat51 = zext i1 %call50 to i64, !dbg !28
  %cond52 = trunc i64 %p.nat51 to i1, !dbg !28
  br i1 %cond52, label %then53, label %else54, !dbg !28

then53:                                           ; preds = %merge46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !29

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !29

merge55:                                          ; preds = %else54
  %method56 = load ptr, ptr %method, align 8, !dbg !29
  %v.i6457 = ptrtoint ptr %method56 to i64, !dbg !29
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !29
  %call59 = call i1 @__expr_str_eq(ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !29
  %p.nat60 = zext i1 %call59 to i64, !dbg !29
  %cond61 = trunc i64 %p.nat60 to i1, !dbg !29
  br i1 %cond61, label %then62, label %else63, !dbg !29

then62:                                           ; preds = %merge55
  %arg_count65 = load i64, ptr %arg_count, align 8, !dbg !29
  %ge = icmp sge i64 %arg_count65, 2, !dbg !29
  %ge.i64 = zext i1 %ge to i64, !dbg !29
  %cond66 = trunc i64 %ge.i64 to i1, !dbg !29
  br i1 %cond66, label %then67, label %else68, !dbg !29

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !30

merge64:                                          ; preds = %else63
  %method70 = load ptr, ptr %method, align 8, !dbg !30
  %v.i6471 = ptrtoint ptr %method70 to i64, !dbg !30
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !30
  %call73 = call i1 @__expr_str_eq(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !30
  %p.nat74 = zext i1 %call73 to i64, !dbg !30
  %cond75 = trunc i64 %p.nat74 to i1, !dbg !30
  br i1 %cond75, label %then76, label %else77, !dbg !30

then67:                                           ; preds = %then62
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !31

else68:                                           ; preds = %then62
  br label %merge69, !dbg !31

merge69:                                          ; preds = %else68
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !30

then76:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !32

else77:                                           ; preds = %merge64
  br label %merge78, !dbg !32

merge78:                                          ; preds = %else77
  %method79 = load ptr, ptr %method, align 8, !dbg !32
  %v.i6480 = ptrtoint ptr %method79 to i64, !dbg !32
  %a.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !32
  %call82 = call i1 @__expr_str_eq(ptr %a.ptr81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !32
  %p.nat83 = zext i1 %call82 to i64, !dbg !32
  %cond84 = trunc i64 %p.nat83 to i1, !dbg !32
  br i1 %cond84, label %then85, label %else86, !dbg !32

then85:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !33

else86:                                           ; preds = %merge78
  br label %merge87, !dbg !33

merge87:                                          ; preds = %else86
  %method88 = load ptr, ptr %method, align 8, !dbg !33
  %v.i6489 = ptrtoint ptr %method88 to i64, !dbg !33
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !33
  %call91 = call i1 @__expr_str_eq(ptr %a.ptr90, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %p.nat92 = zext i1 %call91 to i64, !dbg !33
  %cond93 = trunc i64 %p.nat92 to i1, !dbg !33
  br i1 %cond93, label %then94, label %else95, !dbg !33

then94:                                           ; preds = %merge87
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !34

else95:                                           ; preds = %merge87
  br label %merge96, !dbg !34

merge96:                                          ; preds = %else95
  %method97 = load ptr, ptr %method, align 8, !dbg !34
  %v.i6498 = ptrtoint ptr %method97 to i64, !dbg !34
  %a.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !34
  %call100 = call i1 @__expr_str_eq(ptr %a.ptr99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !34
  %p.nat101 = zext i1 %call100 to i64, !dbg !34
  %cond102 = trunc i64 %p.nat101 to i1, !dbg !34
  br i1 %cond102, label %then103, label %else104, !dbg !34

then103:                                          ; preds = %merge96
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !35

else104:                                          ; preds = %merge96
  br label %merge105, !dbg !35

merge105:                                         ; preds = %else104
  %method106 = load ptr, ptr %method, align 8, !dbg !35
  %v.i64107 = ptrtoint ptr %method106 to i64, !dbg !35
  %a.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !35
  %call109 = call i1 @__expr_str_eq(ptr %a.ptr108, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !35
  %p.nat110 = zext i1 %call109 to i64, !dbg !35
  %cond111 = trunc i64 %p.nat110 to i1, !dbg !35
  br i1 %cond111, label %then112, label %else113, !dbg !35

then112:                                          ; preds = %merge105
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !36

else113:                                          ; preds = %merge105
  br label %merge114, !dbg !36

merge114:                                         ; preds = %else113
  %method115 = load ptr, ptr %method, align 8, !dbg !36
  %v.i64116 = ptrtoint ptr %method115 to i64, !dbg !36
  %a.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !36
  %call118 = call i1 @__expr_str_eq(ptr %a.ptr117, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %p.nat119 = zext i1 %call118 to i64, !dbg !36
  %cond120 = trunc i64 %p.nat119 to i1, !dbg !36
  br i1 %cond120, label %then121, label %else122, !dbg !36

then121:                                          ; preds = %merge114
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !37

else122:                                          ; preds = %merge114
  br label %merge123, !dbg !37

merge123:                                         ; preds = %else122
  %method124 = load ptr, ptr %method, align 8, !dbg !37
  %v.i64125 = ptrtoint ptr %method124 to i64, !dbg !37
  %a.ptr126 = inttoptr i64 %v.i64125 to ptr, !dbg !37
  %call127 = call i1 @__expr_str_eq(ptr %a.ptr126, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !37
  %p.nat128 = zext i1 %call127 to i64, !dbg !37
  %cond129 = trunc i64 %p.nat128 to i1, !dbg !37
  br i1 %cond129, label %then130, label %else131, !dbg !37

then130:                                          ; preds = %merge123
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !38

else131:                                          ; preds = %merge123
  br label %merge132, !dbg !38

merge132:                                         ; preds = %else131
  %method133 = load ptr, ptr %method, align 8, !dbg !38
  %v.i64134 = ptrtoint ptr %method133 to i64, !dbg !38
  %a.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !38
  %call136 = call i1 @__expr_str_eq(ptr %a.ptr135, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !38
  %p.nat137 = zext i1 %call136 to i64, !dbg !38
  %cond138 = trunc i64 %p.nat137 to i1, !dbg !38
  br i1 %cond138, label %then139, label %else140, !dbg !38

then139:                                          ; preds = %merge132
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !39

else140:                                          ; preds = %merge132
  br label %merge141, !dbg !39

merge141:                                         ; preds = %else140
  %method142 = load ptr, ptr %method, align 8, !dbg !39
  %v.i64143 = ptrtoint ptr %method142 to i64, !dbg !39
  %a.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !39
  %call145 = call i1 @__expr_str_eq(ptr %a.ptr144, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !39
  %p.nat146 = zext i1 %call145 to i64, !dbg !39
  %cond147 = trunc i64 %p.nat146 to i1, !dbg !39
  br i1 %cond147, label %then148, label %else149, !dbg !39

then148:                                          ; preds = %merge141
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !40

else149:                                          ; preds = %merge141
  br label %merge150, !dbg !40

merge150:                                         ; preds = %else149
  %method151 = load ptr, ptr %method, align 8, !dbg !40
  %v.i64152 = ptrtoint ptr %method151 to i64, !dbg !40
  %a.ptr153 = inttoptr i64 %v.i64152 to ptr, !dbg !40
  %call154 = call i1 @__expr_str_eq(ptr %a.ptr153, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !40
  %p.nat155 = zext i1 %call154 to i64, !dbg !40
  %cond156 = trunc i64 %p.nat155 to i1, !dbg !40
  br i1 %cond156, label %then157, label %else158, !dbg !40

then157:                                          ; preds = %merge150
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !41

else158:                                          ; preds = %merge150
  br label %merge159, !dbg !41

merge159:                                         ; preds = %else158
  %method160 = load ptr, ptr %method, align 8, !dbg !41
  %v.i64161 = ptrtoint ptr %method160 to i64, !dbg !41
  %a.ptr162 = inttoptr i64 %v.i64161 to ptr, !dbg !41
  %call163 = call i1 @__expr_str_eq(ptr %a.ptr162, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !41
  %p.nat164 = zext i1 %call163 to i64, !dbg !41
  %cond165 = trunc i64 %p.nat164 to i1, !dbg !41
  br i1 %cond165, label %then166, label %else167, !dbg !41

then166:                                          ; preds = %merge159
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !42

else167:                                          ; preds = %merge159
  br label %merge168, !dbg !42

merge168:                                         ; preds = %else167
  %method169 = load ptr, ptr %method, align 8, !dbg !42
  %v.i64170 = ptrtoint ptr %method169 to i64, !dbg !42
  %a.ptr171 = inttoptr i64 %v.i64170 to ptr, !dbg !42
  %call172 = call i1 @__expr_str_eq(ptr %a.ptr171, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %p.nat173 = zext i1 %call172 to i64, !dbg !42
  %cond174 = trunc i64 %p.nat173 to i1, !dbg !42
  br i1 %cond174, label %then175, label %else176, !dbg !42

then175:                                          ; preds = %merge168
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !43

else176:                                          ; preds = %merge168
  br label %merge177, !dbg !43

merge177:                                         ; preds = %else176
  %method178 = load ptr, ptr %method, align 8, !dbg !43
  %v.i64179 = ptrtoint ptr %method178 to i64, !dbg !43
  %a.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !43
  %call181 = call i1 @__expr_str_eq(ptr %a.ptr180, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !43
  %p.nat182 = zext i1 %call181 to i64, !dbg !43
  %cond183 = trunc i64 %p.nat182 to i1, !dbg !43
  br i1 %cond183, label %then184, label %else185, !dbg !43

then184:                                          ; preds = %merge177
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !44

else185:                                          ; preds = %merge177
  br label %merge186, !dbg !44

merge186:                                         ; preds = %else185
  %method187 = load ptr, ptr %method, align 8, !dbg !44
  %v.i64188 = ptrtoint ptr %method187 to i64, !dbg !44
  %a.ptr189 = inttoptr i64 %v.i64188 to ptr, !dbg !44
  %call190 = call i1 @__expr_str_eq(ptr %a.ptr189, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !44
  %p.nat191 = zext i1 %call190 to i64, !dbg !44
  %cond192 = trunc i64 %p.nat191 to i1, !dbg !44
  br i1 %cond192, label %then193, label %else194, !dbg !44

then193:                                          ; preds = %merge186
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !45

else194:                                          ; preds = %merge186
  br label %merge195, !dbg !45

merge195:                                         ; preds = %else194
  %method196 = load ptr, ptr %method, align 8, !dbg !45
  %v.i64197 = ptrtoint ptr %method196 to i64, !dbg !45
  %a.ptr198 = inttoptr i64 %v.i64197 to ptr, !dbg !45
  %call199 = call i1 @__expr_str_eq(ptr %a.ptr198, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %p.nat200 = zext i1 %call199 to i64, !dbg !45
  %cond201 = trunc i64 %p.nat200 to i1, !dbg !45
  br i1 %cond201, label %then202, label %else203, !dbg !45

then202:                                          ; preds = %merge195
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !46

else203:                                          ; preds = %merge195
  br label %merge204, !dbg !46

merge204:                                         ; preds = %else203
  %method205 = load ptr, ptr %method, align 8, !dbg !46
  %v.i64206 = ptrtoint ptr %method205 to i64, !dbg !46
  %a.ptr207 = inttoptr i64 %v.i64206 to ptr, !dbg !46
  %call208 = call i1 @__expr_str_eq(ptr %a.ptr207, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !46
  %p.nat209 = zext i1 %call208 to i64, !dbg !46
  %cond210 = trunc i64 %p.nat209 to i1, !dbg !46
  br i1 %cond210, label %then211, label %else212, !dbg !46

then211:                                          ; preds = %merge204
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !47

else212:                                          ; preds = %merge204
  br label %merge213, !dbg !47

merge213:                                         ; preds = %else212
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !48
}

define i64 @resolve_guessed_method(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !49 {
entry:
  %ctx = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %ctx, align 8, !dbg !48
  %guessed = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %guessed, align 8, !dbg !48
  %method = alloca ptr, align 8, !dbg !48
  store ptr %2, ptr %method, align 8, !dbg !48
  %total_args = alloca i64, align 8, !dbg !48
  store i64 %3, ptr %total_args, align 8, !dbg !48
  %guessed1 = load ptr, ptr %guessed, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %guessed1 to i64, !dbg !48
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !48
  %call = call i1 @__expr_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !48
  %p.nat = zext i1 %call to i64, !dbg !48
  %cond = trunc i64 %p.nat to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !52
  %method3 = load ptr, ptr %method, align 8, !dbg !52
  %v.i644 = ptrtoint ptr %method3 to i64, !dbg !52
  %total_args5 = load i64, ptr %total_args, align 8, !dbg !52
  %a.ptr6 = inttoptr i64 %ctx2 to ptr, !dbg !52
  %a.ptr7 = inttoptr i64 %v.i644 to ptr, !dbg !52
  %call8 = call i64 @get_or_declare_fn(ptr %a.ptr6, ptr %a.ptr7, i64 %total_args5), !dbg !52
  ret i64 %call8, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %guessed9 = load ptr, ptr %guessed, align 8, !dbg !53
  %v.i6410 = ptrtoint ptr %guessed9 to i64, !dbg !53
  %method11 = load ptr, ptr %method, align 8, !dbg !53
  %v.i6412 = ptrtoint ptr %method11 to i64, !dbg !53
  %a.ptr13 = inttoptr i64 %v.i6410 to ptr, !dbg !53
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !53
  %call15 = call ptr @vela_str_concat3(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), ptr %a.ptr14), !dbg !53
  %r.nat = ptrtoint ptr %call15 to i64, !dbg !53
  %qualified = alloca i64, align 8, !dbg !53
  store i64 %r.nat, ptr %qualified, align 8, !dbg !53
    #dbg_declare(ptr %qualified, !51, !DIExpression(), !54)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !55
  %total_args17 = load i64, ptr %total_args, align 8, !dbg !55
  %a.ptr18 = inttoptr i64 %ctx16 to ptr, !dbg !55
  %a.ptr19 = inttoptr i64 %r.nat to ptr, !dbg !55
  %call20 = call i64 @get_or_declare_fn(ptr %a.ptr18, ptr %a.ptr19, i64 %total_args17), !dbg !55
  ret i64 %call20, !dbg !55
}

define i64 @codegen_inline_asm(ptr %0, ptr %1) !dbg !56 {
entry:
  %ctx = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %ctx, align 8, !dbg !55
  %e = alloca ptr, align 8, !dbg !55
  store ptr %1, ptr %e, align 8, !dbg !55
  %e1 = load i64, ptr %e, align 8, !dbg !74
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !74
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !74
  %args = alloca i64, align 8, !dbg !74
  store i64 %fget, ptr %args, align 8, !dbg !74
    #dbg_declare(ptr %args, !58, !DIExpression(), !75)
  %call = call i64 @List.len(i64 %fget), !dbg !76
  %arg_count = alloca i64, align 8, !dbg !76
  store i64 %call, ptr %arg_count, align 8, !dbg !76
    #dbg_declare(ptr %arg_count, !59, !DIExpression(), !77)
  %lt = icmp slt i64 %call, 6, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !76
  %call3 = call i64 @CodegenCtx.error(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !76
  ret i64 0, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %fget, i64 0), !dbg !79
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !79
  %call4 = call ptr @codegen_asm_get_string_arg(ptr %a.ptr), !dbg !79
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !79
  %arch = alloca i64, align 8, !dbg !79
  store i64 %r.nat, ptr %arch, align 8, !dbg !79
    #dbg_declare(ptr %arch, !60, !DIExpression(), !80)
  %a.ptr5 = inttoptr i64 %r.nat to ptr, !dbg !79
  %call6 = call i64 @strlen(ptr %a.ptr5), !dbg !79
  %gt = icmp sgt i64 %call6, 0, !dbg !79
  %gt.i64 = zext i1 %gt to i64, !dbg !79
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !79
  br i1 %cond7, label %then8, label %else9, !dbg !79

then8:                                            ; preds = %merge
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !79
  %fget13 = call i64 @CodegenCtx.__field_get_target_triple(ptr %xm.ptr12), !dbg !79
  %a.ptr14 = inttoptr i64 %fget13 to ptr, !dbg !79
  %a.ptr15 = inttoptr i64 %r.nat to ptr, !dbg !79
  %call16 = call i1 @codegen_asm_arch_matches(ptr %a.ptr14, ptr %a.ptr15), !dbg !79
  %p.nat = zext i1 %call16 to i64, !dbg !79
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !79
  %not = zext i1 %not.cmp to i64, !dbg !79
  %cond17 = trunc i64 %not to i1, !dbg !79
  br i1 %cond17, label %then18, label %else19, !dbg !79

else9:                                            ; preds = %merge
  br label %merge10, !dbg !81

merge10:                                          ; preds = %else9, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else9 ], !dbg !81
  %idx21 = call i64 @List.__index(i64 %fget, i64 1), !dbg !82
  %a.ptr22 = inttoptr i64 %idx21 to ptr, !dbg !82
  %call23 = call ptr @codegen_asm_get_string_arg(ptr %a.ptr22), !dbg !82
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !82
  %template = alloca i64, align 8, !dbg !82
  store i64 %r.nat24, ptr %template, align 8, !dbg !82
    #dbg_declare(ptr %template, !61, !DIExpression(), !83)
  %idx25 = call i64 @List.__index(i64 %fget, i64 2), !dbg !84
  %a.ptr26 = inttoptr i64 %idx25 to ptr, !dbg !84
  %call27 = call ptr @codegen_asm_get_string_arg(ptr %a.ptr26), !dbg !84
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !84
  %constraints = alloca i64, align 8, !dbg !84
  store i64 %r.nat28, ptr %constraints, align 8, !dbg !84
    #dbg_declare(ptr %constraints, !62, !DIExpression(), !85)
  %n_outputs = alloca i64, align 8, !dbg !86
  store i64 0, ptr %n_outputs, align 8, !dbg !86
    #dbg_declare(ptr %n_outputs, !63, !DIExpression(), !87)
  %idx29 = call i64 @List.__index(i64 %fget, i64 3), !dbg !86
  %match.res = alloca i64, align 8, !dbg !86
  store i64 0, ptr %match.res, align 8, !dbg !86
  %is.null = icmp eq i64 %idx29, 0, !dbg !86
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !86

then18:                                           ; preds = %then8
  ret i64 0, !dbg !81

else19:                                           ; preds = %then8
  br label %merge20, !dbg !81

merge20:                                          ; preds = %else19
  br label %merge10, !dbg !81

tag.gep:                                          ; preds = %merge10
  %subj.ptr = inttoptr i64 %idx29 to ptr, !dbg !86
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !86
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !86
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !86
  br label %tag.done, !dbg !86

tag.null:                                         ; preds = %merge10
  %tag.mask = and i64 %idx29, 255, !dbg !86
  br label %tag.done, !dbg !86

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !86
  %ctor.ptr = call ptr @Expr.IntLit(), !dbg !86
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !86
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !86
  %ctag = zext i8 %ctag.i8 to i64, !dbg !86
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !86
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !86

match.end:                                        ; preds = %match.arm39, %merge37
  %match.val = load i64, ptr %match.res, align 8, !dbg !88
  %is_volatile = alloca i64, align 8, !dbg !89
  store i64 1, ptr %is_volatile, align 8, !dbg !89
    #dbg_declare(ptr %is_volatile, !65, !DIExpression(), !90)
  %idx40 = call i64 @List.__index(i64 %fget, i64 4), !dbg !89
  %match.res41 = alloca i64, align 8, !dbg !89
  store i64 0, ptr %match.res41, align 8, !dbg !89
  %is.null42 = icmp eq i64 %idx40, 0, !dbg !89
  br i1 %is.null42, label %tag.null44, label %tag.gep43, !dbg !89

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx29 to ptr, !dbg !86
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !86
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !86
  %call30 = call i64 @IntLitExpr.__field_get_value(i64 %payload), !dbg !91
  %nval = alloca i64, align 8, !dbg !91
  store i64 %call30, ptr %nval, align 8, !dbg !91
    #dbg_declare(ptr %nval, !64, !DIExpression(), !92)
  %a.ptr31 = inttoptr i64 %call30 to ptr, !dbg !91
  %call32 = call i1 @__expr_str_eq(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %p.nat33 = zext i1 %call32 to i64, !dbg !91
  %cond34 = trunc i64 %p.nat33 to i1, !dbg !91
  br i1 %cond34, label %then35, label %else36, !dbg !91

match.next:                                       ; preds = %tag.done
  br label %match.arm39, !dbg !88

then35:                                           ; preds = %match.arm
  store i64 1, ptr %n_outputs, align 8, !dbg !88
  br label %merge37, !dbg !88

else36:                                           ; preds = %match.arm
  br label %merge37, !dbg !88

merge37:                                          ; preds = %else36, %then35
  %ifval38 = phi i64 [ 1, %then35 ], [ 0, %else36 ], !dbg !88
  store i64 %ifval38, ptr %match.res, align 8, !dbg !88
  br label %match.end, !dbg !88

match.arm39:                                      ; preds = %match.next
  br label %match.end, !dbg !88

tag.gep43:                                        ; preds = %match.end
  %subj.ptr46 = inttoptr i64 %idx40 to ptr, !dbg !89
  %tag.ptr47 = getelementptr inbounds nuw %Expr, ptr %subj.ptr46, i32 0, i32 0, !dbg !89
  %tag.i848 = load i8, ptr %tag.ptr47, align 1, !dbg !89
  %tag.ext49 = zext i8 %tag.i848 to i64, !dbg !89
  br label %tag.done45, !dbg !89

tag.null44:                                       ; preds = %match.end
  %tag.mask50 = and i64 %idx40, 255, !dbg !89
  br label %tag.done45, !dbg !89

tag.done45:                                       ; preds = %tag.null44, %tag.gep43
  %tag51 = phi i64 [ %tag.ext49, %tag.gep43 ], [ %tag.mask50, %tag.null44 ], !dbg !89
  %ctor.ptr54 = call ptr @Expr.IntLit(), !dbg !89
  %ctag.ptr55 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr54, i32 0, i32 0, !dbg !89
  %ctag.i856 = load i8, ptr %ctag.ptr55, align 1, !dbg !89
  %ctag57 = zext i8 %ctag.i856 to i64, !dbg !89
  %match.cmp58 = icmp eq i64 %tag51, %ctag57, !dbg !89
  br i1 %match.cmp58, label %match.arm53, label %match.next59, !dbg !89

match.end52:                                      ; preds = %match.arm72, %merge70
  %match.val73 = load i64, ptr %match.res41, align 8, !dbg !93
  %idx74 = call i64 @List.__index(i64 %fget, i64 5), !dbg !94
  %a.ptr75 = inttoptr i64 %idx74 to ptr, !dbg !94
  %call76 = call ptr @codegen_asm_get_string_arg(ptr %a.ptr75), !dbg !94
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !94
  %out_var_name = alloca i64, align 8, !dbg !94
  store i64 %r.nat77, ptr %out_var_name, align 8, !dbg !94
    #dbg_declare(ptr %out_var_name, !67, !DIExpression(), !95)
  %n_inputs = alloca i64, align 8, !dbg !96
  store i64 0, ptr %n_inputs, align 8, !dbg !96
    #dbg_declare(ptr %n_inputs, !68, !DIExpression(), !97)
  %gt78 = icmp sgt i64 %call, 6, !dbg !96
  %gt.i6479 = zext i1 %gt78 to i64, !dbg !96
  %cond80 = trunc i64 %gt.i6479 to i1, !dbg !96
  br i1 %cond80, label %then81, label %else82, !dbg !96

match.arm53:                                      ; preds = %tag.done45
  %subj.ptr260 = inttoptr i64 %idx40 to ptr, !dbg !89
  %pay.ptr61 = getelementptr inbounds nuw %Expr, ptr %subj.ptr260, i32 0, i32 1, !dbg !89
  %payload62 = load i64, ptr %pay.ptr61, align 8, !dbg !89
  %call63 = call i64 @IntLitExpr.__field_get_value(i64 %payload62), !dbg !98
  %val = alloca i64, align 8, !dbg !98
  store i64 %call63, ptr %val, align 8, !dbg !98
    #dbg_declare(ptr %val, !66, !DIExpression(), !99)
  %a.ptr64 = inttoptr i64 %call63 to ptr, !dbg !98
  %call65 = call i1 @__expr_str_eq(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %p.nat66 = zext i1 %call65 to i64, !dbg !98
  %cond67 = trunc i64 %p.nat66 to i1, !dbg !98
  br i1 %cond67, label %then68, label %else69, !dbg !98

match.next59:                                     ; preds = %tag.done45
  br label %match.arm72, !dbg !93

then68:                                           ; preds = %match.arm53
  store i64 0, ptr %is_volatile, align 8, !dbg !93
  br label %merge70, !dbg !93

else69:                                           ; preds = %match.arm53
  br label %merge70, !dbg !93

merge70:                                          ; preds = %else69, %then68
  %ifval71 = phi i64 [ 0, %then68 ], [ 0, %else69 ], !dbg !93
  store i64 %ifval71, ptr %match.res41, align 8, !dbg !93
  br label %match.end52, !dbg !93

match.arm72:                                      ; preds = %match.next59
  br label %match.end52, !dbg !93

then81:                                           ; preds = %match.end52
  %sub = sub i64 %call, 6, !dbg !100
  store i64 %sub, ptr %n_inputs, align 8, !dbg !100
  br label %merge83, !dbg !100

else82:                                           ; preds = %match.end52
  br label %merge83, !dbg !100

merge83:                                          ; preds = %else82, %then81
  %ifval84 = phi i64 [ %sub, %then81 ], [ 0, %else82 ], !dbg !100
  %n_outputs85 = load i64, ptr %n_outputs, align 8, !dbg !100
  %eq = icmp eq i64 %n_outputs85, 0, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %and.l = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !100

and.rhs:                                          ; preds = %merge83
  %n_inputs86 = load i64, ptr %n_inputs, align 8, !dbg !100
  %eq87 = icmp eq i64 %n_inputs86, 0, !dbg !100
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !100
  %and.r = trunc i64 %eq.i6488 to i1, !dbg !100
  br label %and.merge, !dbg !100

and.merge:                                        ; preds = %and.rhs, %merge83
  %and = phi i64 [ 0, %merge83 ], [ %eq.i6488, %and.rhs ], !dbg !100
  %cond89 = trunc i64 %and to i1, !dbg !100
  br i1 %cond89, label %then90, label %else91, !dbg !100

then90:                                           ; preds = %and.merge
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !100
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !100
  %fget95 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr94), !dbg !100
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !100
  %xm.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !100
  %fget98 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr97), !dbg !100
  %is_volatile99 = load i64, ptr %is_volatile, align 8, !dbg !100
  %a.ptr100 = inttoptr i64 %r.nat24 to ptr, !dbg !100
  %a.ptr101 = inttoptr i64 %r.nat28 to ptr, !dbg !100
  %call102 = call i64 @vela_build_inline_asm_void(i64 %fget95, i64 %fget98, ptr %a.ptr100, ptr %a.ptr101, i64 %is_volatile99), !dbg !100
  ret i64 0, !dbg !101

else91:                                           ; preds = %and.merge
  br label %merge92, !dbg !101

merge92:                                          ; preds = %else91
  %input_vals = alloca i64, align 8, !dbg !102
  %call103 = call i64 @List.new(), !dbg !102
  store i64 %call103, ptr %input_vals, align 8, !dbg !102
    #dbg_declare(ptr %input_vals, !69, !DIExpression(), !103)
  %n_inputs104 = load i64, ptr %n_inputs, align 8, !dbg !102
  %gt105 = icmp sgt i64 %n_inputs104, 0, !dbg !102
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !102
  %cond107 = trunc i64 %gt.i64106 to i1, !dbg !102
  br i1 %cond107, label %then108, label %else109, !dbg !102

then108:                                          ; preds = %merge92
  %idx111 = alloca i64, align 8, !dbg !104
  store i64 6, ptr %idx111, align 8, !dbg !104
    #dbg_declare(ptr %idx111, !70, !DIExpression(), !105)
  br label %while.cond, !dbg !106

else109:                                          ; preds = %merge92
  br label %merge110, !dbg !107

merge110:                                         ; preds = %else109, %while.end
  %ifval138 = phi i64 [ 0, %while.end ], [ 0, %else109 ], !dbg !107
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !108
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !108
  %fget141 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr140), !dbg !108
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !108
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !108
  %fget144 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr143), !dbg !108
  %is_volatile145 = load i64, ptr %is_volatile, align 8, !dbg !108
  %n_outputs146 = load i64, ptr %n_outputs, align 8, !dbg !108
  %input_vals147 = load i64, ptr %input_vals, align 8, !dbg !108
  %a.ptr148 = inttoptr i64 %r.nat24 to ptr, !dbg !108
  %a.ptr149 = inttoptr i64 %r.nat28 to ptr, !dbg !108
  %call150 = call i64 @vela_build_inline_asm_i64(i64 %fget141, i64 %fget144, ptr %a.ptr148, ptr %a.ptr149, i64 %is_volatile145, i64 %n_outputs146, i64 %input_vals147), !dbg !108
  %result = alloca i64, align 8, !dbg !108
  store i64 %call150, ptr %result, align 8, !dbg !108
    #dbg_declare(ptr %result, !72, !DIExpression(), !109)
  %n_outputs151 = load i64, ptr %n_outputs, align 8, !dbg !108
  %gt152 = icmp sgt i64 %n_outputs151, 0, !dbg !108
  %gt.i64153 = zext i1 %gt152 to i64, !dbg !108
  %and.l154 = trunc i64 %gt.i64153 to i1, !dbg !108
  br i1 %and.l154, label %and.rhs155, label %and.merge156, !dbg !108

while.cond:                                       ; preds = %merge127, %then108
  %idx112 = load i64, ptr %idx111, align 8, !dbg !106
  %lt113 = icmp slt i64 %idx112, %call, !dbg !106
  %lt.i64114 = zext i1 %lt113 to i64, !dbg !106
  %cond115 = trunc i64 %lt.i64114 to i1, !dbg !106
  br i1 %cond115, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !110
  %idx117 = load i64, ptr %idx111, align 8, !dbg !110
  %idx118 = call i64 @List.__index(i64 %fget, i64 %idx117), !dbg !110
  %a.ptr119 = inttoptr i64 %ctx116 to ptr, !dbg !110
  %a.ptr120 = inttoptr i64 %idx118 to ptr, !dbg !110
  %call121 = call i64 @codegen_expr(ptr %a.ptr119, ptr %a.ptr120), !dbg !110
  %in_val = alloca i64, align 8, !dbg !110
  store i64 %call121, ptr %in_val, align 8, !dbg !110
    #dbg_declare(ptr %in_val, !71, !DIExpression(), !111)
  %eq122 = icmp eq i64 %call121, 0, !dbg !110
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !110
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !110
  br i1 %cond124, label %then125, label %else126, !dbg !110

while.end:                                        ; preds = %while.cond
  br label %merge110, !dbg !107

then125:                                          ; preds = %while.body
  %input_vals128 = load i64, ptr %input_vals, align 8, !dbg !110
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !110
  %a.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !110
  %call131 = call i64 @codegen_target_ty_size(ptr %a.ptr130), !dbg !110
  %call132 = call i64 @LLVMConstInt(i64 %call131, i64 0, i64 0), !dbg !110
  %call133 = call i64 @List.push(i64 %input_vals128, i64 %call132), !dbg !110
  br label %merge127, !dbg !110

else126:                                          ; preds = %while.body
  %input_vals134 = load i64, ptr %input_vals, align 8, !dbg !110
  %call135 = call i64 @List.push(i64 %input_vals134, i64 %call121), !dbg !110
  br label %merge127, !dbg !110

merge127:                                         ; preds = %else126, %then125
  %ifval136 = phi i64 [ %call133, %then125 ], [ %call135, %else126 ], !dbg !110
  %idx137 = load i64, ptr %idx111, align 8, !dbg !107
  %add = add i64 %idx137, 1, !dbg !107
  store i64 %add, ptr %idx111, align 8, !dbg !107
  br label %while.cond, !dbg !107

and.rhs155:                                       ; preds = %merge110
  %a.ptr157 = inttoptr i64 %r.nat77 to ptr, !dbg !108
  %call158 = call i64 @strlen(ptr %a.ptr157), !dbg !108
  %gt159 = icmp sgt i64 %call158, 0, !dbg !108
  %gt.i64160 = zext i1 %gt159 to i64, !dbg !108
  %and.r161 = trunc i64 %gt.i64160 to i1, !dbg !108
  br label %and.merge156, !dbg !108

and.merge156:                                     ; preds = %and.rhs155, %merge110
  %and162 = phi i64 [ 0, %merge110 ], [ %gt.i64160, %and.rhs155 ], !dbg !108
  %and.l163 = trunc i64 %and162 to i1, !dbg !108
  br i1 %and.l163, label %and.rhs164, label %and.merge165, !dbg !108

and.rhs164:                                       ; preds = %and.merge156
  %ne = icmp ne i64 %call150, 0, !dbg !108
  %ne.i64 = zext i1 %ne to i64, !dbg !108
  %and.r166 = trunc i64 %ne.i64 to i1, !dbg !108
  br label %and.merge165, !dbg !108

and.merge165:                                     ; preds = %and.rhs164, %and.merge156
  %and167 = phi i64 [ 0, %and.merge156 ], [ %ne.i64, %and.rhs164 ], !dbg !108
  %cond168 = trunc i64 %and167 to i1, !dbg !108
  br i1 %cond168, label %then169, label %else170, !dbg !108

then169:                                          ; preds = %and.merge165
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !112
  %call173 = call i64 @CodegenCtx.lookup_sym(i64 %ctx172, i64 %r.nat77), !dbg !112
  %alloca = alloca i64, align 8, !dbg !112
  store i64 %call173, ptr %alloca, align 8, !dbg !112
    #dbg_declare(ptr %alloca, !73, !DIExpression(), !113)
  %ne174 = icmp ne i64 %call173, 0, !dbg !112
  %ne.i64175 = zext i1 %ne174 to i64, !dbg !112
  %cond176 = trunc i64 %ne.i64175 to i1, !dbg !112
  br i1 %cond176, label %then177, label %else178, !dbg !112

else170:                                          ; preds = %and.merge165
  br label %merge171, !dbg !112

merge171:                                         ; preds = %else170, %merge179
  %ifval185 = phi i64 [ %ifval184, %merge179 ], [ 0, %else170 ], !dbg !112
  ret i64 0, !dbg !114

then177:                                          ; preds = %then169
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !112
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !112
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !112
  %call183 = call i64 @LLVMBuildStore(i64 %fget182, i64 %call150, i64 %call173), !dbg !112
  br label %merge179, !dbg !112

else178:                                          ; preds = %then169
  br label %merge179, !dbg !112

merge179:                                         ; preds = %else178, %then177
  %ifval184 = phi i64 [ %call183, %then177 ], [ 0, %else178 ], !dbg !112
  br label %merge171, !dbg !112
}

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.error(i64, i64)

define internal ptr @codegen_asm_get_string_arg(ptr %0) !dbg !115 {
entry:
  %e = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %e, align 8, !dbg !116
  %e1 = load ptr, ptr %e, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !116
  %match.res = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res, align 8, !dbg !116
  %is.null = icmp eq i64 %v.i64, 0, !dbg !116
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !116

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !116
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !116
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !116
  br label %tag.done, !dbg !116

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !116
  br label %tag.done, !dbg !116

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !116
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !116
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !116
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !116
  %ctag = zext i8 %ctag.i8 to i64, !dbg !116
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !116
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !116

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !122
  %ret.ptr3 = inttoptr i64 %match.val to ptr, !dbg !122
  ret ptr %ret.ptr3, !dbg !122

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !116
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !116
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !116
  %call = call i64 @StringLitExpr.__field_get_value(i64 %payload), !dbg !123
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !123
  ret ptr %ret.ptr, !dbg !123

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !123

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !122
}

declare i64 @List.__index(i64, i64)

define internal i1 @codegen_asm_arch_matches(ptr %0, ptr %1) !dbg !117 {
entry:
  %triple = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %triple, align 8, !dbg !114
  %arch = alloca ptr, align 8, !dbg !114
  store ptr %1, ptr %arch, align 8, !dbg !114
  %triple1 = load ptr, ptr %triple, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %triple1 to i64, !dbg !124
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !124
  %call = call i64 @strlen(ptr %a.ptr), !dbg !124
  %tlen = alloca i64, align 8, !dbg !124
  store i64 %call, ptr %tlen, align 8, !dbg !124
    #dbg_declare(ptr %tlen, !119, !DIExpression(), !125)
  %arch2 = load ptr, ptr %arch, align 8, !dbg !126
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !126
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !126
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !126
  %alen = alloca i64, align 8, !dbg !126
  store i64 %call5, ptr %alen, align 8, !dbg !126
    #dbg_declare(ptr %alen, !120, !DIExpression(), !127)
  %le = icmp sle i64 %call5, %call, !dbg !126
  %le.i64 = zext i1 %le to i64, !dbg !126
  %cond = trunc i64 %le.i64 to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  %matched = alloca i64, align 8, !dbg !128
  store i64 1, ptr %matched, align 8, !dbg !128
    #dbg_declare(ptr %matched, !121, !DIExpression(), !129)
  %i = alloca i64, align 8, !dbg !130
  store i64 0, ptr %i, align 8, !dbg !130
  br label %for.cond, !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else, %merge25
  %ifval26 = phi i64 [ 0, %merge25 ], [ 0, %else ], !dbg !131
  %arch27 = load ptr, ptr %arch, align 8, !dbg !131
  %v.i6428 = ptrtoint ptr %arch27 to i64, !dbg !131
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !131
  %call30 = call i1 @__expr_str_eq(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !131
  %p.nat = zext i1 %call30 to i64, !dbg !131
  %cond31 = trunc i64 %p.nat to i1, !dbg !131
  br i1 %cond31, label %then32, label %else33, !dbg !131

for.cond:                                         ; preds = %for.inc, %then
  %i6 = load i64, ptr %i, align 8, !dbg !130
  %cmp = icmp slt i64 %i6, %call5, !dbg !130
  br i1 %cmp, label %for.body, label %for.end, !dbg !130

for.body:                                         ; preds = %for.cond
  %triple7 = load ptr, ptr %triple, align 8, !dbg !130
  %v.i648 = ptrtoint ptr %triple7 to i64, !dbg !130
  %i9 = load i64, ptr %i, align 8, !dbg !130
  %a.ptr10 = inttoptr i64 %v.i648 to ptr, !dbg !130
  %call11 = call i64 @byte_at(ptr %a.ptr10, i64 %i9), !dbg !130
  %arch12 = load ptr, ptr %arch, align 8, !dbg !130
  %v.i6413 = ptrtoint ptr %arch12 to i64, !dbg !130
  %i14 = load i64, ptr %i, align 8, !dbg !130
  %a.ptr15 = inttoptr i64 %v.i6413 to ptr, !dbg !130
  %call16 = call i64 @byte_at(ptr %a.ptr15, i64 %i14), !dbg !130
  %ne = icmp ne i64 %call11, %call16, !dbg !130
  %ne.i64 = zext i1 %ne to i64, !dbg !130
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !130
  br i1 %cond17, label %then18, label %else19, !dbg !130

for.inc:                                          ; preds = %merge20
  %i.cur = load i64, ptr %i, align 8, !dbg !132
  %i.next = add i64 %i.cur, 1, !dbg !132
  store i64 %i.next, ptr %i, align 8, !dbg !132
  br label %for.cond, !dbg !132

for.end:                                          ; preds = %for.cond
  %matched21 = load i64, ptr %matched, align 8, !dbg !132
  %cond22 = trunc i64 %matched21 to i1, !dbg !132
  br i1 %cond22, label %then23, label %else24, !dbg !132

then18:                                           ; preds = %for.body
  store i64 0, ptr %matched, align 8, !dbg !132
  br label %merge20, !dbg !132

else19:                                           ; preds = %for.body
  br label %merge20, !dbg !132

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ 0, %then18 ], [ 0, %else19 ], !dbg !132
  br label %for.inc, !dbg !132

then23:                                           ; preds = %for.end
  ret i1 true, !dbg !131

else24:                                           ; preds = %for.end
  br label %merge25, !dbg !131

merge25:                                          ; preds = %else24
  br label %merge, !dbg !131

then32:                                           ; preds = %merge
  %ge = icmp sge i64 %call, 5, !dbg !131
  %ge.i64 = zext i1 %ge to i64, !dbg !131
  %and.l = trunc i64 %ge.i64 to i1, !dbg !131
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !131

else33:                                           ; preds = %merge
  br label %merge34, !dbg !133

merge34:                                          ; preds = %else33, %merge86
  %ifval87 = phi i64 [ 0, %merge86 ], [ 0, %else33 ], !dbg !133
  %arch88 = load ptr, ptr %arch, align 8, !dbg !133
  %v.i6489 = ptrtoint ptr %arch88 to i64, !dbg !133
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !133
  %call91 = call i1 @__expr_str_eq(ptr %a.ptr90, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !133
  %p.nat92 = zext i1 %call91 to i64, !dbg !133
  %cond93 = trunc i64 %p.nat92 to i1, !dbg !133
  br i1 %cond93, label %then94, label %else95, !dbg !133

and.rhs:                                          ; preds = %then32
  %triple35 = load ptr, ptr %triple, align 8, !dbg !131
  %v.i6436 = ptrtoint ptr %triple35 to i64, !dbg !131
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !131
  %call38 = call i64 @byte_at(ptr %a.ptr37, i64 0), !dbg !131
  %eq = icmp eq i64 %call38, 97, !dbg !131
  %eq.i64 = zext i1 %eq to i64, !dbg !131
  %and.r = trunc i64 %eq.i64 to i1, !dbg !131
  br label %and.merge, !dbg !131

and.merge:                                        ; preds = %and.rhs, %then32
  %and = phi i64 [ 0, %then32 ], [ %eq.i64, %and.rhs ], !dbg !131
  %and.l39 = trunc i64 %and to i1, !dbg !131
  br i1 %and.l39, label %and.rhs40, label %and.merge41, !dbg !131

and.rhs40:                                        ; preds = %and.merge
  %triple42 = load ptr, ptr %triple, align 8, !dbg !131
  %v.i6443 = ptrtoint ptr %triple42 to i64, !dbg !131
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !131
  %call45 = call i64 @byte_at(ptr %a.ptr44, i64 1), !dbg !131
  %eq46 = icmp eq i64 %call45, 114, !dbg !131
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !131
  %and.r48 = trunc i64 %eq.i6447 to i1, !dbg !131
  br label %and.merge41, !dbg !131

and.merge41:                                      ; preds = %and.rhs40, %and.merge
  %and49 = phi i64 [ 0, %and.merge ], [ %eq.i6447, %and.rhs40 ], !dbg !131
  %and.l50 = trunc i64 %and49 to i1, !dbg !131
  br i1 %and.l50, label %and.rhs51, label %and.merge52, !dbg !131

and.rhs51:                                        ; preds = %and.merge41
  %triple53 = load ptr, ptr %triple, align 8, !dbg !131
  %v.i6454 = ptrtoint ptr %triple53 to i64, !dbg !131
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !131
  %call56 = call i64 @byte_at(ptr %a.ptr55, i64 2), !dbg !131
  %eq57 = icmp eq i64 %call56, 109, !dbg !131
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !131
  %and.r59 = trunc i64 %eq.i6458 to i1, !dbg !131
  br label %and.merge52, !dbg !131

and.merge52:                                      ; preds = %and.rhs51, %and.merge41
  %and60 = phi i64 [ 0, %and.merge41 ], [ %eq.i6458, %and.rhs51 ], !dbg !131
  %and.l61 = trunc i64 %and60 to i1, !dbg !131
  br i1 %and.l61, label %and.rhs62, label %and.merge63, !dbg !131

and.rhs62:                                        ; preds = %and.merge52
  %triple64 = load ptr, ptr %triple, align 8, !dbg !131
  %v.i6465 = ptrtoint ptr %triple64 to i64, !dbg !131
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !131
  %call67 = call i64 @byte_at(ptr %a.ptr66, i64 3), !dbg !131
  %eq68 = icmp eq i64 %call67, 54, !dbg !131
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !131
  %and.r70 = trunc i64 %eq.i6469 to i1, !dbg !131
  br label %and.merge63, !dbg !131

and.merge63:                                      ; preds = %and.rhs62, %and.merge52
  %and71 = phi i64 [ 0, %and.merge52 ], [ %eq.i6469, %and.rhs62 ], !dbg !131
  %and.l72 = trunc i64 %and71 to i1, !dbg !131
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !131

and.rhs73:                                        ; preds = %and.merge63
  %triple75 = load ptr, ptr %triple, align 8, !dbg !131
  %v.i6476 = ptrtoint ptr %triple75 to i64, !dbg !131
  %a.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !131
  %call78 = call i64 @byte_at(ptr %a.ptr77, i64 4), !dbg !131
  %eq79 = icmp eq i64 %call78, 52, !dbg !131
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !131
  %and.r81 = trunc i64 %eq.i6480 to i1, !dbg !131
  br label %and.merge74, !dbg !131

and.merge74:                                      ; preds = %and.rhs73, %and.merge63
  %and82 = phi i64 [ 0, %and.merge63 ], [ %eq.i6480, %and.rhs73 ], !dbg !131
  %cond83 = trunc i64 %and82 to i1, !dbg !131
  br i1 %cond83, label %then84, label %else85, !dbg !131

then84:                                           ; preds = %and.merge74
  ret i1 true, !dbg !133

else85:                                           ; preds = %and.merge74
  br label %merge86, !dbg !133

merge86:                                          ; preds = %else85
  br label %merge34, !dbg !133

then94:                                           ; preds = %merge34
  %ge97 = icmp sge i64 %call, 7, !dbg !133
  %ge.i6498 = zext i1 %ge97 to i64, !dbg !133
  %and.l99 = trunc i64 %ge.i6498 to i1, !dbg !133
  br i1 %and.l99, label %and.rhs100, label %and.merge101, !dbg !133

else95:                                           ; preds = %merge34
  br label %merge96, !dbg !134

merge96:                                          ; preds = %else95, %merge179
  %ifval180 = phi i64 [ 0, %merge179 ], [ 0, %else95 ], !dbg !134
  ret i1 false, !dbg !116

and.rhs100:                                       ; preds = %then94
  %triple102 = load ptr, ptr %triple, align 8, !dbg !133
  %v.i64103 = ptrtoint ptr %triple102 to i64, !dbg !133
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !133
  %call105 = call i64 @byte_at(ptr %a.ptr104, i64 0), !dbg !133
  %eq106 = icmp eq i64 %call105, 97, !dbg !133
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !133
  %and.r108 = trunc i64 %eq.i64107 to i1, !dbg !133
  br label %and.merge101, !dbg !133

and.merge101:                                     ; preds = %and.rhs100, %then94
  %and109 = phi i64 [ 0, %then94 ], [ %eq.i64107, %and.rhs100 ], !dbg !133
  %and.l110 = trunc i64 %and109 to i1, !dbg !133
  br i1 %and.l110, label %and.rhs111, label %and.merge112, !dbg !133

and.rhs111:                                       ; preds = %and.merge101
  %triple113 = load ptr, ptr %triple, align 8, !dbg !133
  %v.i64114 = ptrtoint ptr %triple113 to i64, !dbg !133
  %a.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !133
  %call116 = call i64 @byte_at(ptr %a.ptr115, i64 1), !dbg !133
  %eq117 = icmp eq i64 %call116, 97, !dbg !133
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !133
  %and.r119 = trunc i64 %eq.i64118 to i1, !dbg !133
  br label %and.merge112, !dbg !133

and.merge112:                                     ; preds = %and.rhs111, %and.merge101
  %and120 = phi i64 [ 0, %and.merge101 ], [ %eq.i64118, %and.rhs111 ], !dbg !133
  %and.l121 = trunc i64 %and120 to i1, !dbg !133
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !133

and.rhs122:                                       ; preds = %and.merge112
  %triple124 = load ptr, ptr %triple, align 8, !dbg !133
  %v.i64125 = ptrtoint ptr %triple124 to i64, !dbg !133
  %a.ptr126 = inttoptr i64 %v.i64125 to ptr, !dbg !133
  %call127 = call i64 @byte_at(ptr %a.ptr126, i64 2), !dbg !133
  %eq128 = icmp eq i64 %call127, 114, !dbg !133
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !133
  %and.r130 = trunc i64 %eq.i64129 to i1, !dbg !133
  br label %and.merge123, !dbg !133

and.merge123:                                     ; preds = %and.rhs122, %and.merge112
  %and131 = phi i64 [ 0, %and.merge112 ], [ %eq.i64129, %and.rhs122 ], !dbg !133
  %and.l132 = trunc i64 %and131 to i1, !dbg !133
  br i1 %and.l132, label %and.rhs133, label %and.merge134, !dbg !133

and.rhs133:                                       ; preds = %and.merge123
  %triple135 = load ptr, ptr %triple, align 8, !dbg !133
  %v.i64136 = ptrtoint ptr %triple135 to i64, !dbg !133
  %a.ptr137 = inttoptr i64 %v.i64136 to ptr, !dbg !133
  %call138 = call i64 @byte_at(ptr %a.ptr137, i64 3), !dbg !133
  %eq139 = icmp eq i64 %call138, 99, !dbg !133
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !133
  %and.r141 = trunc i64 %eq.i64140 to i1, !dbg !133
  br label %and.merge134, !dbg !133

and.merge134:                                     ; preds = %and.rhs133, %and.merge123
  %and142 = phi i64 [ 0, %and.merge123 ], [ %eq.i64140, %and.rhs133 ], !dbg !133
  %and.l143 = trunc i64 %and142 to i1, !dbg !133
  br i1 %and.l143, label %and.rhs144, label %and.merge145, !dbg !133

and.rhs144:                                       ; preds = %and.merge134
  %triple146 = load ptr, ptr %triple, align 8, !dbg !133
  %v.i64147 = ptrtoint ptr %triple146 to i64, !dbg !133
  %a.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !133
  %call149 = call i64 @byte_at(ptr %a.ptr148, i64 4), !dbg !133
  %eq150 = icmp eq i64 %call149, 104, !dbg !133
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !133
  %and.r152 = trunc i64 %eq.i64151 to i1, !dbg !133
  br label %and.merge145, !dbg !133

and.merge145:                                     ; preds = %and.rhs144, %and.merge134
  %and153 = phi i64 [ 0, %and.merge134 ], [ %eq.i64151, %and.rhs144 ], !dbg !133
  %and.l154 = trunc i64 %and153 to i1, !dbg !133
  br i1 %and.l154, label %and.rhs155, label %and.merge156, !dbg !133

and.rhs155:                                       ; preds = %and.merge145
  %triple157 = load ptr, ptr %triple, align 8, !dbg !133
  %v.i64158 = ptrtoint ptr %triple157 to i64, !dbg !133
  %a.ptr159 = inttoptr i64 %v.i64158 to ptr, !dbg !133
  %call160 = call i64 @byte_at(ptr %a.ptr159, i64 5), !dbg !133
  %eq161 = icmp eq i64 %call160, 54, !dbg !133
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !133
  %and.r163 = trunc i64 %eq.i64162 to i1, !dbg !133
  br label %and.merge156, !dbg !133

and.merge156:                                     ; preds = %and.rhs155, %and.merge145
  %and164 = phi i64 [ 0, %and.merge145 ], [ %eq.i64162, %and.rhs155 ], !dbg !133
  %and.l165 = trunc i64 %and164 to i1, !dbg !133
  br i1 %and.l165, label %and.rhs166, label %and.merge167, !dbg !133

and.rhs166:                                       ; preds = %and.merge156
  %triple168 = load ptr, ptr %triple, align 8, !dbg !133
  %v.i64169 = ptrtoint ptr %triple168 to i64, !dbg !133
  %a.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !133
  %call171 = call i64 @byte_at(ptr %a.ptr170, i64 6), !dbg !133
  %eq172 = icmp eq i64 %call171, 52, !dbg !133
  %eq.i64173 = zext i1 %eq172 to i64, !dbg !133
  %and.r174 = trunc i64 %eq.i64173 to i1, !dbg !133
  br label %and.merge167, !dbg !133

and.merge167:                                     ; preds = %and.rhs166, %and.merge156
  %and175 = phi i64 [ 0, %and.merge156 ], [ %eq.i64173, %and.rhs166 ], !dbg !133
  %cond176 = trunc i64 %and175 to i1, !dbg !133
  br i1 %cond176, label %then177, label %else178, !dbg !133

then177:                                          ; preds = %and.merge167
  ret i1 true, !dbg !134

else178:                                          ; preds = %and.merge167
  br label %merge179, !dbg !134

merge179:                                         ; preds = %else178
  br label %merge96, !dbg !134
}

declare i64 @CodegenCtx.__field_get_target_triple(i64)

declare ptr @Expr.IntLit(i64)

declare i64 @IntLitExpr.__field_get_value(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.lookup_sym(i64, i64)

declare ptr @Expr.StringLit(i64)

declare i64 @StringLitExpr.__field_get_value(i64)

define i64 @codegen_volatile_store(ptr %0, ptr %1) !dbg !135 {
entry:
  %ctx = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %ctx, align 8, !dbg !122
  %e = alloca ptr, align 8, !dbg !122
  store ptr %1, ptr %e, align 8, !dbg !122
  %e1 = load i64, ptr %e, align 8, !dbg !143
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !143
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !143
  %args = alloca i64, align 8, !dbg !143
  store i64 %fget, ptr %args, align 8, !dbg !143
    #dbg_declare(ptr %args, !137, !DIExpression(), !144)
  %call = call i64 @List.len(i64 %fget), !dbg !145
  %arg_count = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %arg_count, align 8, !dbg !145
    #dbg_declare(ptr %arg_count, !138, !DIExpression(), !146)
  %ne = icmp ne i64 %call, 2, !dbg !145
  %ne.i64 = zext i1 %ne to i64, !dbg !145
  %cond = trunc i64 %ne.i64 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !145
  %call3 = call i64 @CodegenCtx.error(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !145
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !147
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !147
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !147
  %call6 = call i64 @LLVMConstInt(i64 %call5, i64 0, i64 0), !dbg !147
  ret i64 %call6, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !148
  %idx = call i64 @List.__index(i64 %fget, i64 0), !dbg !148
  %a.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !148
  %a.ptr9 = inttoptr i64 %idx to ptr, !dbg !148
  %call10 = call i64 @codegen_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !148
  %addr_val = alloca i64, align 8, !dbg !148
  store i64 %call10, ptr %addr_val, align 8, !dbg !148
    #dbg_declare(ptr %addr_val, !139, !DIExpression(), !149)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !150
  %idx12 = call i64 @List.__index(i64 %fget, i64 1), !dbg !150
  %a.ptr13 = inttoptr i64 %ctx11 to ptr, !dbg !150
  %a.ptr14 = inttoptr i64 %idx12 to ptr, !dbg !150
  %call15 = call i64 @codegen_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !150
  %data_val = alloca i64, align 8, !dbg !150
  store i64 %call15, ptr %data_val, align 8, !dbg !150
    #dbg_declare(ptr %data_val, !140, !DIExpression(), !151)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !152
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !152
  %fget18 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr17), !dbg !152
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !152
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !152
  %fget21 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr20), !dbg !152
  %call22 = call i64 @LLVMBuildIntToPtr(i64 %fget18, i64 %call10, i64 %fget21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !152
  %ptr = alloca i64, align 8, !dbg !152
  store i64 %call22, ptr %ptr, align 8, !dbg !152
    #dbg_declare(ptr %ptr, !141, !DIExpression(), !153)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !154
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !154
  %fget25 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr24), !dbg !154
  %call26 = call i64 @LLVMBuildStore(i64 %fget25, i64 %call15, i64 %call22), !dbg !154
  %store_inst = alloca i64, align 8, !dbg !154
  store i64 %call26, ptr %store_inst, align 8, !dbg !154
    #dbg_declare(ptr %store_inst, !142, !DIExpression(), !155)
  call void @LLVMSetVolatile(i64 %call26, i64 1), !dbg !154
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !156
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !156
  %call29 = call i64 @codegen_target_ty_size(ptr %a.ptr28), !dbg !156
  %call30 = call i64 @LLVMConstInt(i64 %call29, i64 0, i64 0), !dbg !156
  ret i64 %call30, !dbg !156
}

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

define i64 @codegen_volatile_load(ptr %0, ptr %1) !dbg !157 {
entry:
  %ctx = alloca ptr, align 8, !dbg !156
  store ptr %0, ptr %ctx, align 8, !dbg !156
  %e = alloca ptr, align 8, !dbg !156
  store ptr %1, ptr %e, align 8, !dbg !156
  %e1 = load i64, ptr %e, align 8, !dbg !164
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !164
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !164
  %args = alloca i64, align 8, !dbg !164
  store i64 %fget, ptr %args, align 8, !dbg !164
    #dbg_declare(ptr %args, !159, !DIExpression(), !165)
  %call = call i64 @List.len(i64 %fget), !dbg !166
  %arg_count = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %arg_count, align 8, !dbg !166
    #dbg_declare(ptr %arg_count, !160, !DIExpression(), !167)
  %ne = icmp ne i64 %call, 1, !dbg !166
  %ne.i64 = zext i1 %ne to i64, !dbg !166
  %cond = trunc i64 %ne.i64 to i1, !dbg !166
  br i1 %cond, label %then, label %else, !dbg !166

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !166
  %call3 = call i64 @CodegenCtx.error(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !166
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !168
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !168
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !168
  %call6 = call i64 @LLVMConstInt(i64 %call5, i64 0, i64 0), !dbg !168
  ret i64 %call6, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !169
  %idx = call i64 @List.__index(i64 %fget, i64 0), !dbg !169
  %a.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !169
  %a.ptr9 = inttoptr i64 %idx to ptr, !dbg !169
  %call10 = call i64 @codegen_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !169
  %addr_val = alloca i64, align 8, !dbg !169
  store i64 %call10, ptr %addr_val, align 8, !dbg !169
    #dbg_declare(ptr %addr_val, !161, !DIExpression(), !170)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !171
  %fget13 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr12), !dbg !171
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !171
  %fget16 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr15), !dbg !171
  %call17 = call i64 @LLVMBuildIntToPtr(i64 %fget13, i64 %call10, i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !171
  %ptr = alloca i64, align 8, !dbg !171
  store i64 %call17, ptr %ptr, align 8, !dbg !171
    #dbg_declare(ptr %ptr, !162, !DIExpression(), !172)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !173
  %fget20 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr19), !dbg !173
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !173
  %a.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !173
  %call23 = call i64 @codegen_target_ty_size(ptr %a.ptr22), !dbg !173
  %call24 = call i64 @LLVMBuildLoad2(i64 %fget20, i64 %call23, i64 %call17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %load_inst = alloca i64, align 8, !dbg !173
  store i64 %call24, ptr %load_inst, align 8, !dbg !173
    #dbg_declare(ptr %load_inst, !163, !DIExpression(), !174)
  call void @LLVMSetVolatile(i64 %call24, i64 1), !dbg !173
  ret i64 %call24, !dbg !175
}

define i64 @codegen_enable_stack(ptr %0, ptr %1) !dbg !176 {
entry:
  %ctx = alloca ptr, align 8, !dbg !175
  store ptr %0, ptr %ctx, align 8, !dbg !175
  %e = alloca ptr, align 8, !dbg !175
  store ptr %1, ptr %e, align 8, !dbg !175
  %e1 = load i64, ptr %e, align 8, !dbg !193
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !193
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !193
  %args = alloca i64, align 8, !dbg !193
  store i64 %fget, ptr %args, align 8, !dbg !193
    #dbg_declare(ptr %args, !178, !DIExpression(), !194)
  %call = call i64 @List.len(i64 %fget), !dbg !195
  %arg_count = alloca i64, align 8, !dbg !195
  store i64 %call, ptr %arg_count, align 8, !dbg !195
    #dbg_declare(ptr %arg_count, !179, !DIExpression(), !196)
  %ne = icmp ne i64 %call, 1, !dbg !195
  %ne.i64 = zext i1 %ne to i64, !dbg !195
  %cond = trunc i64 %ne.i64 to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !195
  %call3 = call i64 @CodegenCtx.error(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !195
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !197
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !197
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !197
  %call6 = call i64 @LLVMConstInt(i64 %call5, i64 0, i64 0), !dbg !197
  ret i64 %call6, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !198
  %idx = call i64 @List.__index(i64 %fget, i64 0), !dbg !198
  %a.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !198
  %a.ptr9 = inttoptr i64 %idx to ptr, !dbg !198
  %call10 = call i64 @codegen_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !198
  %sp_val = alloca i64, align 8, !dbg !198
  store i64 %call10, ptr %sp_val, align 8, !dbg !198
    #dbg_declare(ptr %sp_val, !180, !DIExpression(), !199)
  %call11 = call ptr @vela_asm_wrap_brace(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !200
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !200
  %mem_clobber = alloca i64, align 8, !dbg !200
  store i64 %r.nat, ptr %mem_clobber, align 8, !dbg !200
    #dbg_declare(ptr %mem_clobber, !181, !DIExpression(), !201)
  %asm_str = alloca ptr, align 8, !dbg !202
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !202
    #dbg_declare(ptr %asm_str, !182, !DIExpression(), !203)
  %constraints = alloca ptr, align 8, !dbg !204
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %constraints, align 8, !dbg !204
    #dbg_declare(ptr %constraints, !183, !DIExpression(), !205)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !204
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !204
  %fget14 = call i64 @CodegenCtx.__field_get_target_triple(ptr %xm.ptr13), !dbg !204
  %a.ptr15 = inttoptr i64 %fget14 to ptr, !dbg !204
  %call16 = call i1 @codegen_asm_arch_matches(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !204
  %p.nat = zext i1 %call16 to i64, !dbg !204
  %or.l = trunc i64 %p.nat to i1, !dbg !204
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !204

or.rhs:                                           ; preds = %merge
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !204
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !204
  %fget19 = call i64 @CodegenCtx.__field_get_target_triple(ptr %xm.ptr18), !dbg !204
  %a.ptr20 = inttoptr i64 %fget19 to ptr, !dbg !204
  %call21 = call i1 @codegen_asm_arch_matches(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !204
  %p.nat22 = zext i1 %call21 to i64, !dbg !204
  br label %or.merge, !dbg !204

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %p.nat22, %or.rhs ], !dbg !204
  %cond23 = trunc i64 %or to i1, !dbg !204
  br i1 %cond23, label %then24, label %else25, !dbg !204

then24:                                           ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !206
  %a.ptr27 = inttoptr i64 %r.nat to ptr, !dbg !207
  %call28 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !207
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !207
  store i64 %r.nat29, ptr %constraints, align 8, !dbg !207
  br label %merge26, !dbg !207

else25:                                           ; preds = %or.merge
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !207
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !207
  %fget32 = call i64 @CodegenCtx.__field_get_target_triple(ptr %xm.ptr31), !dbg !207
  %a.ptr33 = inttoptr i64 %fget32 to ptr, !dbg !207
  %call34 = call i1 @codegen_asm_arch_matches(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !207
  %p.nat35 = zext i1 %call34 to i64, !dbg !207
  %or.l36 = trunc i64 %p.nat35 to i1, !dbg !207
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !207

merge26:                                          ; preds = %merge49, %then24
  %ifval146 = phi i64 [ %r.nat29, %then24 ], [ %ifval145, %merge49 ], !dbg !208
  %input_vals = alloca i64, align 8, !dbg !209
  %call147 = call i64 @List.new(), !dbg !209
  store i64 %call147, ptr %input_vals, align 8, !dbg !209
    #dbg_declare(ptr %input_vals, !192, !DIExpression(), !210)
  %input_vals148 = load i64, ptr %input_vals, align 8, !dbg !209
  %call149 = call i64 @List.push(i64 %input_vals148, i64 %call10), !dbg !209
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !209
  %fget152 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr151), !dbg !209
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !209
  %fget155 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr154), !dbg !209
  %asm_str156 = load ptr, ptr %asm_str, align 8, !dbg !209
  %v.i64 = ptrtoint ptr %asm_str156 to i64, !dbg !209
  %constraints157 = load ptr, ptr %constraints, align 8, !dbg !209
  %v.i64158 = ptrtoint ptr %constraints157 to i64, !dbg !209
  %input_vals159 = load i64, ptr %input_vals, align 8, !dbg !209
  %a.ptr160 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %a.ptr161 = inttoptr i64 %v.i64158 to ptr, !dbg !209
  %call162 = call i64 @vela_build_inline_asm_i64(i64 %fget152, i64 %fget155, ptr %a.ptr160, ptr %a.ptr161, i64 1, i64 0, i64 %input_vals159), !dbg !209
  call void @stackless_pre_stack_set(i64 0), !dbg !209
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !211
  %a.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !211
  %call165 = call i64 @codegen_target_ty_size(ptr %a.ptr164), !dbg !211
  %call166 = call i64 @LLVMConstInt(i64 %call165, i64 0, i64 0), !dbg !211
  ret i64 %call166, !dbg !211

or.rhs37:                                         ; preds = %else25
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !207
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !207
  %fget41 = call i64 @CodegenCtx.__field_get_target_triple(ptr %xm.ptr40), !dbg !207
  %a.ptr42 = inttoptr i64 %fget41 to ptr, !dbg !207
  %call43 = call i1 @codegen_asm_arch_matches(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !207
  %p.nat44 = zext i1 %call43 to i64, !dbg !207
  br label %or.merge38, !dbg !207

or.merge38:                                       ; preds = %or.rhs37, %else25
  %or45 = phi i64 [ 1, %else25 ], [ %p.nat44, %or.rhs37 ], !dbg !207
  %cond46 = trunc i64 %or45 to i1, !dbg !207
  br i1 %cond46, label %then47, label %else48, !dbg !207

then47:                                           ; preds = %or.merge38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !212
  %a.ptr50 = inttoptr i64 %r.nat to ptr, !dbg !213
  %call51 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !213
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !213
  store i64 %r.nat52, ptr %constraints, align 8, !dbg !213
  br label %merge49, !dbg !213

else48:                                           ; preds = %or.merge38
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !213
  %xm.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !213
  %fget55 = call i64 @CodegenCtx.__field_get_target_triple(ptr %xm.ptr54), !dbg !213
  %a.ptr56 = inttoptr i64 %fget55 to ptr, !dbg !213
  %call57 = call i1 @codegen_asm_arch_matches(ptr %a.ptr56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !213
  %p.nat58 = zext i1 %call57 to i64, !dbg !213
  %cond59 = trunc i64 %p.nat58 to i1, !dbg !213
  br i1 %cond59, label %then60, label %else61, !dbg !213

merge49:                                          ; preds = %merge62, %then47
  %ifval145 = phi i64 [ %r.nat52, %then47 ], [ %ifval, %merge62 ], !dbg !208
  br label %merge26, !dbg !208

then60:                                           ; preds = %else48
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !214
  %a.ptr63 = inttoptr i64 %r.nat to ptr, !dbg !215
  %call64 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), ptr %a.ptr63, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !215
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !215
  store i64 %r.nat65, ptr %constraints, align 8, !dbg !215
  br label %merge62, !dbg !215

else61:                                           ; preds = %else48
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !215
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !215
  %fget68 = call i64 @CodegenCtx.__field_get_target_triple(ptr %xm.ptr67), !dbg !215
  %a.ptr69 = inttoptr i64 %fget68 to ptr, !dbg !215
  %call70 = call i1 @codegen_asm_arch_matches(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !215
  %p.nat71 = zext i1 %call70 to i64, !dbg !215
  %cond72 = trunc i64 %p.nat71 to i1, !dbg !215
  br i1 %cond72, label %then73, label %else74, !dbg !215

merge62:                                          ; preds = %merge75, %then60
  %ifval = phi i64 [ %r.nat65, %then60 ], [ 0, %merge75 ], !dbg !208
  br label %merge49, !dbg !208

then73:                                           ; preds = %else61
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !216
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !216
  %fget78 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr77), !dbg !216
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !216
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !216
  %fget81 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr80), !dbg !216
  %call82 = call i64 @LLVMBuildTrunc(i64 %fget78, i64 %call10, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !216
  %sp_trunc = alloca i64, align 8, !dbg !216
  store i64 %call82, ptr %sp_trunc, align 8, !dbg !216
    #dbg_declare(ptr %sp_trunc, !184, !DIExpression(), !217)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !218
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !218
  %fget85 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr84), !dbg !218
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !218
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !218
  %fget88 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr87), !dbg !218
  %call89 = call i64 @LLVMBuildTrunc(i64 %fget85, i64 %call82, i64 %fget88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !218
  %sp_lo = alloca i64, align 8, !dbg !218
  store i64 %call89, ptr %sp_lo, align 8, !dbg !218
    #dbg_declare(ptr %sp_lo, !185, !DIExpression(), !219)
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !220
  %xm.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !220
  %fget92 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr91), !dbg !220
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !220
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !220
  %fget95 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr94), !dbg !220
  %call96 = call i64 @LLVMConstInt(i64 %fget95, i64 8, i64 0), !dbg !220
  %call97 = call i64 @LLVMBuildLShr(i64 %fget92, i64 %call82, i64 %call96, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !220
  %sp_hi_shifted = alloca i64, align 8, !dbg !220
  store i64 %call97, ptr %sp_hi_shifted, align 8, !dbg !220
    #dbg_declare(ptr %sp_hi_shifted, !186, !DIExpression(), !221)
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !222
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !222
  %fget100 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr99), !dbg !222
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !222
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !222
  %fget103 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr102), !dbg !222
  %call104 = call i64 @LLVMBuildTrunc(i64 %fget100, i64 %call97, i64 %fget103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !222
  %sp_hi = alloca i64, align 8, !dbg !222
  store i64 %call104, ptr %sp_hi, align 8, !dbg !222
    #dbg_declare(ptr %sp_hi, !187, !DIExpression(), !223)
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr106 = inttoptr i64 %ctx105 to ptr, !dbg !224
  %fget107 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr106), !dbg !224
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !224
  %fget110 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr109), !dbg !224
  %call111 = call i64 @LLVMConstInt(i64 %fget110, i64 93, i64 0), !dbg !224
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !224
  %fget114 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr113), !dbg !224
  %call115 = call i64 @LLVMBuildIntToPtr(i64 %fget107, i64 %call111, i64 %fget114, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !224
  %spl_ptr = alloca i64, align 8, !dbg !224
  store i64 %call115, ptr %spl_ptr, align 8, !dbg !224
    #dbg_declare(ptr %spl_ptr, !188, !DIExpression(), !225)
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !226
  %fget118 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr117), !dbg !226
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !226
  %fget121 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr120), !dbg !226
  %call122 = call i64 @LLVMConstInt(i64 %fget121, i64 94, i64 0), !dbg !226
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !226
  %fget125 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr124), !dbg !226
  %call126 = call i64 @LLVMBuildIntToPtr(i64 %fget118, i64 %call122, i64 %fget125, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !226
  %sph_ptr = alloca i64, align 8, !dbg !226
  store i64 %call126, ptr %sph_ptr, align 8, !dbg !226
    #dbg_declare(ptr %sph_ptr, !189, !DIExpression(), !227)
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !228
  %xm.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !228
  %fget129 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr128), !dbg !228
  %call130 = call i64 @LLVMBuildStore(i64 %fget129, i64 %call104, i64 %call126), !dbg !228
  %st_hi = alloca i64, align 8, !dbg !228
  store i64 %call130, ptr %st_hi, align 8, !dbg !228
    #dbg_declare(ptr %st_hi, !190, !DIExpression(), !229)
  call void @LLVMSetVolatile(i64 %call130, i64 1), !dbg !228
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !230
  %xm.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !230
  %fget133 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr132), !dbg !230
  %call134 = call i64 @LLVMBuildStore(i64 %fget133, i64 %call89, i64 %call115), !dbg !230
  %st_lo = alloca i64, align 8, !dbg !230
  store i64 %call134, ptr %st_lo, align 8, !dbg !230
    #dbg_declare(ptr %st_lo, !191, !DIExpression(), !231)
  call void @LLVMSetVolatile(i64 %call134, i64 1), !dbg !230
  call void @stackless_pre_stack_set(i64 0), !dbg !230
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !232
  %a.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !232
  %call137 = call i64 @codegen_target_ty_size(ptr %a.ptr136), !dbg !232
  %call138 = call i64 @LLVMConstInt(i64 %call137, i64 0, i64 0), !dbg !232
  ret i64 %call138, !dbg !232

else74:                                           ; preds = %else61
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !232
  %call140 = call i64 @CodegenCtx.error(i64 %ctx139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !232
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !208
  %a.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !208
  %call143 = call i64 @codegen_target_ty_size(ptr %a.ptr142), !dbg !208
  %call144 = call i64 @LLVMConstInt(i64 %call143, i64 0, i64 0), !dbg !208
  ret i64 %call144, !dbg !208

merge75:                                          ; No predecessors!
  br label %merge62, !dbg !208
}

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_intrinsics.vl", directory: ".")
!2 = distinct !DISubprogram(name: "auto_declare_fn", linkageName: "auto_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "typed", scope: !2, file: !1, line: 46, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 51, type: !7)
!9 = !DILocation(line: 46, column: 9, scope: !2)
!10 = !DILocation(line: 46, scope: !2)
!11 = !DILocation(line: 48, column: 13, scope: !2)
!12 = !DILocation(line: 51, column: 5, scope: !2)
!13 = !DILocation(line: 51, scope: !2)
!14 = !DILocation(line: 52, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "get_or_declare_fn", linkageName: "get_or_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "existing", scope: !15, file: !1, line: 57, type: !7)
!18 = !DILocation(line: 57, column: 5, scope: !15)
!19 = !DILocation(line: 57, scope: !15)
!20 = !DILocation(line: 58, column: 24, scope: !15)
!21 = !DILocation(line: 59, column: 5, scope: !15)
!22 = distinct !DISubprogram(name: "guess_receiver_type", linkageName: "guess_receiver_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 65, column: 40, scope: !22)
!24 = !DILocation(line: 66, column: 39, scope: !22)
!25 = !DILocation(line: 67, column: 42, scope: !22)
!26 = !DILocation(line: 68, column: 40, scope: !22)
!27 = !DILocation(line: 69, column: 41, scope: !22)
!28 = !DILocation(line: 70, column: 41, scope: !22)
!29 = !DILocation(line: 71, column: 43, scope: !22)
!30 = !DILocation(line: 75, column: 9, scope: !22)
!31 = !DILocation(line: 74, column: 29, scope: !22)
!32 = !DILocation(line: 78, column: 39, scope: !22)
!33 = !DILocation(line: 79, column: 40, scope: !22)
!34 = !DILocation(line: 80, column: 42, scope: !22)
!35 = !DILocation(line: 81, column: 42, scope: !22)
!36 = !DILocation(line: 83, column: 43, scope: !22)
!37 = !DILocation(line: 84, column: 47, scope: !22)
!38 = !DILocation(line: 85, column: 45, scope: !22)
!39 = !DILocation(line: 86, column: 44, scope: !22)
!40 = !DILocation(line: 87, column: 40, scope: !22)
!41 = !DILocation(line: 88, column: 44, scope: !22)
!42 = !DILocation(line: 89, column: 44, scope: !22)
!43 = !DILocation(line: 90, column: 43, scope: !22)
!44 = !DILocation(line: 91, column: 44, scope: !22)
!45 = !DILocation(line: 93, column: 39, scope: !22)
!46 = !DILocation(line: 94, column: 41, scope: !22)
!47 = !DILocation(line: 95, column: 44, scope: !22)
!48 = !DILocation(line: 96, column: 5, scope: !22)
!49 = distinct !DISubprogram(name: "resolve_guessed_method", linkageName: "resolve_guessed_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51}
!51 = !DILocalVariable(name: "qualified", scope: !49, file: !1, line: 105, type: !7)
!52 = !DILocation(line: 103, column: 9, scope: !49)
!53 = !DILocation(line: 105, column: 5, scope: !49)
!54 = !DILocation(line: 105, scope: !49)
!55 = !DILocation(line: 106, column: 5, scope: !49)
!56 = distinct !DISubprogram(name: "codegen_inline_asm", linkageName: "codegen_inline_asm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73}
!58 = !DILocalVariable(name: "args", scope: !56, file: !1, line: 116, type: !7)
!59 = !DILocalVariable(name: "arg_count", scope: !56, file: !1, line: 117, type: !7)
!60 = !DILocalVariable(name: "arch", scope: !56, file: !1, line: 124, type: !7)
!61 = !DILocalVariable(name: "template", scope: !56, file: !1, line: 132, type: !7)
!62 = !DILocalVariable(name: "constraints", scope: !56, file: !1, line: 133, type: !7)
!63 = !DILocalVariable(name: "n_outputs", scope: !56, file: !1, line: 136, type: !7)
!64 = !DILocalVariable(name: "nval", scope: !56, file: !1, line: 139, type: !7)
!65 = !DILocalVariable(name: "is_volatile", scope: !56, file: !1, line: 148, type: !7)
!66 = !DILocalVariable(name: "val", scope: !56, file: !1, line: 151, type: !7)
!67 = !DILocalVariable(name: "out_var_name", scope: !56, file: !1, line: 160, type: !7)
!68 = !DILocalVariable(name: "n_inputs", scope: !56, file: !1, line: 163, type: !7)
!69 = !DILocalVariable(name: "input_vals", scope: !56, file: !1, line: 175, type: !7)
!70 = !DILocalVariable(name: "idx", scope: !56, file: !1, line: 177, type: !7)
!71 = !DILocalVariable(name: "in_val", scope: !56, file: !1, line: 179, type: !7)
!72 = !DILocalVariable(name: "result", scope: !56, file: !1, line: 190, type: !7)
!73 = !DILocalVariable(name: "alloca", scope: !56, file: !1, line: 194, type: !7)
!74 = !DILocation(line: 116, column: 5, scope: !56)
!75 = !DILocation(line: 116, scope: !56)
!76 = !DILocation(line: 117, column: 5, scope: !56)
!77 = !DILocation(line: 117, scope: !56)
!78 = !DILocation(line: 120, column: 9, scope: !56)
!79 = !DILocation(line: 124, column: 5, scope: !56)
!80 = !DILocation(line: 124, scope: !56)
!81 = !DILocation(line: 127, column: 13, scope: !56)
!82 = !DILocation(line: 132, column: 5, scope: !56)
!83 = !DILocation(line: 132, scope: !56)
!84 = !DILocation(line: 133, column: 5, scope: !56)
!85 = !DILocation(line: 133, scope: !56)
!86 = !DILocation(line: 136, column: 5, scope: !56)
!87 = !DILocation(line: 136, scope: !56)
!88 = !DILocation(line: 141, column: 27, scope: !56)
!89 = !DILocation(line: 148, column: 5, scope: !56)
!90 = !DILocation(line: 148, scope: !56)
!91 = !DILocation(line: 139, column: 13, scope: !56)
!92 = !DILocation(line: 139, scope: !56)
!93 = !DILocation(line: 153, column: 29, scope: !56)
!94 = !DILocation(line: 160, column: 5, scope: !56)
!95 = !DILocation(line: 160, scope: !56)
!96 = !DILocation(line: 163, column: 5, scope: !56)
!97 = !DILocation(line: 163, scope: !56)
!98 = !DILocation(line: 151, column: 13, scope: !56)
!99 = !DILocation(line: 151, scope: !56)
!100 = !DILocation(line: 165, column: 18, scope: !56)
!101 = !DILocation(line: 171, column: 9, scope: !56)
!102 = !DILocation(line: 175, column: 5, scope: !56)
!103 = !DILocation(line: 175, scope: !56)
!104 = !DILocation(line: 177, column: 9, scope: !56)
!105 = !DILocation(line: 177, scope: !56)
!106 = !DILocation(line: 178, column: 9, scope: !56)
!107 = !DILocation(line: 185, column: 17, scope: !56)
!108 = !DILocation(line: 190, column: 5, scope: !56)
!109 = !DILocation(line: 190, scope: !56)
!110 = !DILocation(line: 179, column: 13, scope: !56)
!111 = !DILocation(line: 179, scope: !56)
!112 = !DILocation(line: 194, column: 9, scope: !56)
!113 = !DILocation(line: 194, scope: !56)
!114 = !DILocation(line: 200, column: 5, scope: !56)
!115 = distinct !DISubprogram(name: "codegen_asm_get_string_arg", linkageName: "codegen_asm_get_string_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 233, column: 5, scope: !117)
!117 = distinct !DISubprogram(name: "codegen_asm_arch_matches", linkageName: "codegen_asm_arch_matches", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120, !121}
!119 = !DILocalVariable(name: "tlen", scope: !117, file: !1, line: 206, type: !7)
!120 = !DILocalVariable(name: "alen", scope: !117, file: !1, line: 207, type: !7)
!121 = !DILocalVariable(name: "matched", scope: !117, file: !1, line: 211, type: !7)
!122 = !DILocation(line: 242, column: 16, scope: !115)
!123 = !DILocation(line: 240, column: 13, scope: !115)
!124 = !DILocation(line: 206, column: 5, scope: !117)
!125 = !DILocation(line: 206, scope: !117)
!126 = !DILocation(line: 207, column: 5, scope: !117)
!127 = !DILocation(line: 207, scope: !117)
!128 = !DILocation(line: 211, column: 9, scope: !117)
!129 = !DILocation(line: 211, scope: !117)
!130 = !DILocation(line: 212, column: 9, scope: !117)
!131 = !DILocation(line: 217, column: 22, scope: !117)
!132 = !DILocation(line: 214, column: 25, scope: !117)
!133 = !DILocation(line: 223, column: 13, scope: !117)
!134 = !DILocation(line: 229, column: 13, scope: !117)
!135 = distinct !DISubprogram(name: "codegen_volatile_store", linkageName: "codegen_volatile_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140, !141, !142}
!137 = !DILocalVariable(name: "args", scope: !135, file: !1, line: 253, type: !7)
!138 = !DILocalVariable(name: "arg_count", scope: !135, file: !1, line: 254, type: !7)
!139 = !DILocalVariable(name: "addr_val", scope: !135, file: !1, line: 259, type: !7)
!140 = !DILocalVariable(name: "data_val", scope: !135, file: !1, line: 260, type: !7)
!141 = !DILocalVariable(name: "ptr", scope: !135, file: !1, line: 261, type: !7)
!142 = !DILocalVariable(name: "store_inst", scope: !135, file: !1, line: 262, type: !7)
!143 = !DILocation(line: 253, column: 5, scope: !135)
!144 = !DILocation(line: 253, scope: !135)
!145 = !DILocation(line: 254, column: 5, scope: !135)
!146 = !DILocation(line: 254, scope: !135)
!147 = !DILocation(line: 257, column: 9, scope: !135)
!148 = !DILocation(line: 259, column: 5, scope: !135)
!149 = !DILocation(line: 259, scope: !135)
!150 = !DILocation(line: 260, column: 5, scope: !135)
!151 = !DILocation(line: 260, scope: !135)
!152 = !DILocation(line: 261, column: 5, scope: !135)
!153 = !DILocation(line: 261, scope: !135)
!154 = !DILocation(line: 262, column: 5, scope: !135)
!155 = !DILocation(line: 262, scope: !135)
!156 = !DILocation(line: 264, column: 5, scope: !135)
!157 = distinct !DISubprogram(name: "codegen_volatile_load", linkageName: "codegen_volatile_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160, !161, !162, !163}
!159 = !DILocalVariable(name: "args", scope: !157, file: !1, line: 270, type: !7)
!160 = !DILocalVariable(name: "arg_count", scope: !157, file: !1, line: 271, type: !7)
!161 = !DILocalVariable(name: "addr_val", scope: !157, file: !1, line: 276, type: !7)
!162 = !DILocalVariable(name: "ptr", scope: !157, file: !1, line: 277, type: !7)
!163 = !DILocalVariable(name: "load_inst", scope: !157, file: !1, line: 278, type: !7)
!164 = !DILocation(line: 270, column: 5, scope: !157)
!165 = !DILocation(line: 270, scope: !157)
!166 = !DILocation(line: 271, column: 5, scope: !157)
!167 = !DILocation(line: 271, scope: !157)
!168 = !DILocation(line: 274, column: 9, scope: !157)
!169 = !DILocation(line: 276, column: 5, scope: !157)
!170 = !DILocation(line: 276, scope: !157)
!171 = !DILocation(line: 277, column: 5, scope: !157)
!172 = !DILocation(line: 277, scope: !157)
!173 = !DILocation(line: 278, column: 5, scope: !157)
!174 = !DILocation(line: 278, scope: !157)
!175 = !DILocation(line: 280, column: 5, scope: !157)
!176 = distinct !DISubprogram(name: "codegen_enable_stack", linkageName: "codegen_enable_stack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192}
!178 = !DILocalVariable(name: "args", scope: !176, file: !1, line: 290, type: !7)
!179 = !DILocalVariable(name: "arg_count", scope: !176, file: !1, line: 291, type: !7)
!180 = !DILocalVariable(name: "sp_val", scope: !176, file: !1, line: 296, type: !7)
!181 = !DILocalVariable(name: "mem_clobber", scope: !176, file: !1, line: 300, type: !7)
!182 = !DILocalVariable(name: "asm_str", scope: !176, file: !1, line: 301, type: !7)
!183 = !DILocalVariable(name: "constraints", scope: !176, file: !1, line: 302, type: !7)
!184 = !DILocalVariable(name: "sp_trunc", scope: !176, file: !1, line: 316, type: !7)
!185 = !DILocalVariable(name: "sp_lo", scope: !176, file: !1, line: 317, type: !7)
!186 = !DILocalVariable(name: "sp_hi_shifted", scope: !176, file: !1, line: 318, type: !7)
!187 = !DILocalVariable(name: "sp_hi", scope: !176, file: !1, line: 319, type: !7)
!188 = !DILocalVariable(name: "spl_ptr", scope: !176, file: !1, line: 320, type: !7)
!189 = !DILocalVariable(name: "sph_ptr", scope: !176, file: !1, line: 321, type: !7)
!190 = !DILocalVariable(name: "st_hi", scope: !176, file: !1, line: 323, type: !7)
!191 = !DILocalVariable(name: "st_lo", scope: !176, file: !1, line: 325, type: !7)
!192 = !DILocalVariable(name: "input_vals", scope: !176, file: !1, line: 340, type: !7)
!193 = !DILocation(line: 290, column: 5, scope: !176)
!194 = !DILocation(line: 290, scope: !176)
!195 = !DILocation(line: 291, column: 5, scope: !176)
!196 = !DILocation(line: 291, scope: !176)
!197 = !DILocation(line: 294, column: 9, scope: !176)
!198 = !DILocation(line: 296, column: 5, scope: !176)
!199 = !DILocation(line: 296, scope: !176)
!200 = !DILocation(line: 300, column: 5, scope: !176)
!201 = !DILocation(line: 300, scope: !176)
!202 = !DILocation(line: 301, column: 5, scope: !176)
!203 = !DILocation(line: 301, scope: !176)
!204 = !DILocation(line: 302, column: 5, scope: !176)
!205 = !DILocation(line: 302, scope: !176)
!206 = !DILocation(line: 304, column: 17, scope: !176)
!207 = !DILocation(line: 305, column: 21, scope: !176)
!208 = !DILocation(line: 332, column: 9, scope: !176)
!209 = !DILocation(line: 340, column: 5, scope: !176)
!210 = !DILocation(line: 340, scope: !176)
!211 = !DILocation(line: 347, column: 5, scope: !176)
!212 = !DILocation(line: 307, column: 17, scope: !176)
!213 = !DILocation(line: 308, column: 21, scope: !176)
!214 = !DILocation(line: 310, column: 17, scope: !176)
!215 = !DILocation(line: 311, column: 21, scope: !176)
!216 = !DILocation(line: 316, column: 9, scope: !176)
!217 = !DILocation(line: 316, scope: !176)
!218 = !DILocation(line: 317, column: 9, scope: !176)
!219 = !DILocation(line: 317, scope: !176)
!220 = !DILocation(line: 318, column: 9, scope: !176)
!221 = !DILocation(line: 318, scope: !176)
!222 = !DILocation(line: 319, column: 9, scope: !176)
!223 = !DILocation(line: 319, scope: !176)
!224 = !DILocation(line: 320, column: 9, scope: !176)
!225 = !DILocation(line: 320, scope: !176)
!226 = !DILocation(line: 321, column: 9, scope: !176)
!227 = !DILocation(line: 321, scope: !176)
!228 = !DILocation(line: 323, column: 9, scope: !176)
!229 = !DILocation(line: 323, scope: !176)
!230 = !DILocation(line: 325, column: 9, scope: !176)
!231 = !DILocation(line: 325, scope: !176)
!232 = !DILocation(line: 329, column: 9, scope: !176)
