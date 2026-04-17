; ModuleID = 'bootstrap/stage2/src/codegen/typed_abi.vl'
source_filename = "bootstrap/stage2/src/codegen/typed_abi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"r.i1\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"r.i8\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.36 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.37 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.49 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.f64\00" }>
@.vstr.50 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.nat\00" }>
@.vstr.53 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i1\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i8\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.61 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.62 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.64 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.67 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.68 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.70 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.71 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.73 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i64\00" }>
@.vstr.74 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.75 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i64\00" }>
@.vstr.76 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.77 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.f64\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.79 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.80 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.81 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.82 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.84 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.85 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.86 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.87 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.89 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.90 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"is_empty\00" }>
@.vstr.91 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"eq\00" }>
@.vstr.93 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.96 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_string_concat\00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.98 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlen\00" }>
@.vstr.99 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.100 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_i64_to_string\00" }>
@.vstr.101 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.102 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_string_from_ptr_len\00" }>
@.vstr.103 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.104 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_eq_str\00" }>
@.vstr.105 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.106 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_ne_str\00" }>
@.vstr.107 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

declare i64 @LLVMBuildZExt(i64, i64, i64, ptr)

declare i64 @LLVMBuildSExt(i64, i64, i64, ptr)

declare i64 @LLVMBuildTrunc(i64, i64, i64, ptr)

declare i64 @LLVMBuildBitCast(i64, i64, i64, ptr)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, ptr)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @abi_is_typed()

define internal i1 @__typed_str_eq(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call i64 @str_eq(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %ne = icmp ne i64 %call, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !5
  ret i1 %r.i1, !dbg !5
}

declare i64 @codegen_target_ty_size(ptr)

define i64 @typed_param_to_i64(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4, i64 %5) !dbg !6 {
entry:
  %builder = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %builder, align 8, !dbg !5
  %val = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %val, align 8, !dbg !5
  %type_name = alloca ptr, align 8, !dbg !5
  store ptr %2, ptr %type_name, align 8, !dbg !5
  %ty_native = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %ty_native, align 8, !dbg !5
  %ty_ptr = alloca i64, align 8, !dbg !5
  store i64 %4, ptr %ty_ptr, align 8, !dbg !5
  %target_bits = alloca i64, align 8, !dbg !5
  store i64 %5, ptr %target_bits, align 8, !dbg !5
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !5
  %p.nat = zext i1 %call to i64, !dbg !5
  %or.l = trunc i64 %p.nat to i1, !dbg !5
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !5

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !5
  %p.nat6 = zext i1 %call5 to i64, !dbg !5
  br label %or.merge, !dbg !5

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat6, %or.rhs ], !dbg !5
  %cond = trunc i64 %or to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %or.merge
  %builder7 = load i64, ptr %builder, align 8, !dbg !7
  %val8 = load i64, ptr %val, align 8, !dbg !7
  %ty_native9 = load i64, ptr %ty_native, align 8, !dbg !7
  %call10 = call i64 @LLVMBuildZExt(i64 %builder7, i64 %val8, i64 %ty_native9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !7
  ret i64 %call10, !dbg !7

else:                                             ; preds = %or.merge
  br label %merge, !dbg !7

merge:                                            ; preds = %else
  %type_name11 = load ptr, ptr %type_name, align 8, !dbg !7
  %v.i6412 = ptrtoint ptr %type_name11 to i64, !dbg !7
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !7
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !7
  %p.nat15 = zext i1 %call14 to i64, !dbg !7
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !7
  br i1 %cond16, label %then17, label %else18, !dbg !7

then17:                                           ; preds = %merge
  %builder20 = load i64, ptr %builder, align 8, !dbg !8
  %val21 = load i64, ptr %val, align 8, !dbg !8
  %ty_native22 = load i64, ptr %ty_native, align 8, !dbg !8
  %call23 = call i64 @LLVMBuildSExt(i64 %builder20, i64 %val21, i64 %ty_native22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !8
  ret i64 %call23, !dbg !8

else18:                                           ; preds = %merge
  br label %merge19, !dbg !8

merge19:                                          ; preds = %else18
  %type_name24 = load ptr, ptr %type_name, align 8, !dbg !8
  %v.i6425 = ptrtoint ptr %type_name24 to i64, !dbg !8
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !8
  %call27 = call i1 @__typed_str_eq(ptr %a.ptr26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !8
  %p.nat28 = zext i1 %call27 to i64, !dbg !8
  %or.l29 = trunc i64 %p.nat28 to i1, !dbg !8
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !8

or.rhs30:                                         ; preds = %merge19
  %type_name32 = load ptr, ptr %type_name, align 8, !dbg !8
  %v.i6433 = ptrtoint ptr %type_name32 to i64, !dbg !8
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !8
  %call35 = call i1 @__typed_str_eq(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !8
  %p.nat36 = zext i1 %call35 to i64, !dbg !8
  br label %or.merge31, !dbg !8

or.merge31:                                       ; preds = %or.rhs30, %merge19
  %or37 = phi i64 [ 1, %merge19 ], [ %p.nat36, %or.rhs30 ], !dbg !8
  %cond38 = trunc i64 %or37 to i1, !dbg !8
  br i1 %cond38, label %then39, label %else40, !dbg !8

then39:                                           ; preds = %or.merge31
  %builder42 = load i64, ptr %builder, align 8, !dbg !9
  %val43 = load i64, ptr %val, align 8, !dbg !9
  %ty_native44 = load i64, ptr %ty_native, align 8, !dbg !9
  %call45 = call i64 @LLVMBuildZExt(i64 %builder42, i64 %val43, i64 %ty_native44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !9
  ret i64 %call45, !dbg !9

else40:                                           ; preds = %or.merge31
  br label %merge41, !dbg !9

merge41:                                          ; preds = %else40
  %type_name46 = load ptr, ptr %type_name, align 8, !dbg !9
  %v.i6447 = ptrtoint ptr %type_name46 to i64, !dbg !9
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !9
  %call49 = call i1 @__typed_str_eq(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !9
  %p.nat50 = zext i1 %call49 to i64, !dbg !9
  %cond51 = trunc i64 %p.nat50 to i1, !dbg !9
  br i1 %cond51, label %then52, label %else53, !dbg !9

then52:                                           ; preds = %merge41
  %target_bits55 = load i64, ptr %target_bits, align 8, !dbg !9
  %gt = icmp sgt i64 %target_bits55, 16, !dbg !9
  %gt.i64 = zext i1 %gt to i64, !dbg !9
  %cond56 = trunc i64 %gt.i64 to i1, !dbg !9
  br i1 %cond56, label %then57, label %else58, !dbg !9

else53:                                           ; preds = %merge41
  br label %merge54, !dbg !10

merge54:                                          ; preds = %else53
  %type_name74 = load ptr, ptr %type_name, align 8, !dbg !10
  %v.i6475 = ptrtoint ptr %type_name74 to i64, !dbg !10
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !10
  %call77 = call i1 @__typed_str_eq(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !10
  %p.nat78 = zext i1 %call77 to i64, !dbg !10
  %cond79 = trunc i64 %p.nat78 to i1, !dbg !10
  br i1 %cond79, label %then80, label %else81, !dbg !10

then57:                                           ; preds = %then52
  %builder60 = load i64, ptr %builder, align 8, !dbg !11
  %val61 = load i64, ptr %val, align 8, !dbg !11
  %ty_native62 = load i64, ptr %ty_native, align 8, !dbg !11
  %call63 = call i64 @LLVMBuildSExt(i64 %builder60, i64 %val61, i64 %ty_native62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !11
  ret i64 %call63, !dbg !11

else58:                                           ; preds = %then52
  br label %merge59, !dbg !11

merge59:                                          ; preds = %else58
  %target_bits64 = load i64, ptr %target_bits, align 8, !dbg !11
  %lt = icmp slt i64 %target_bits64, 16, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond65 = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond65, label %then66, label %else67, !dbg !11

then66:                                           ; preds = %merge59
  %builder69 = load i64, ptr %builder, align 8, !dbg !12
  %val70 = load i64, ptr %val, align 8, !dbg !12
  %ty_native71 = load i64, ptr %ty_native, align 8, !dbg !12
  %call72 = call i64 @LLVMBuildTrunc(i64 %builder69, i64 %val70, i64 %ty_native71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !12
  ret i64 %call72, !dbg !12

else67:                                           ; preds = %merge59
  br label %merge68, !dbg !12

merge68:                                          ; preds = %else67
  %val73 = load i64, ptr %val, align 8, !dbg !10
  ret i64 %val73, !dbg !10

then80:                                           ; preds = %merge54
  %target_bits83 = load i64, ptr %target_bits, align 8, !dbg !10
  %gt84 = icmp sgt i64 %target_bits83, 16, !dbg !10
  %gt.i6485 = zext i1 %gt84 to i64, !dbg !10
  %cond86 = trunc i64 %gt.i6485 to i1, !dbg !10
  br i1 %cond86, label %then87, label %else88, !dbg !10

else81:                                           ; preds = %merge54
  br label %merge82, !dbg !13

merge82:                                          ; preds = %else81
  %type_name106 = load ptr, ptr %type_name, align 8, !dbg !13
  %v.i64107 = ptrtoint ptr %type_name106 to i64, !dbg !13
  %a.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !13
  %call109 = call i1 @__typed_str_eq(ptr %a.ptr108, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !13
  %p.nat110 = zext i1 %call109 to i64, !dbg !13
  %cond111 = trunc i64 %p.nat110 to i1, !dbg !13
  br i1 %cond111, label %then112, label %else113, !dbg !13

then87:                                           ; preds = %then80
  %builder90 = load i64, ptr %builder, align 8, !dbg !14
  %val91 = load i64, ptr %val, align 8, !dbg !14
  %ty_native92 = load i64, ptr %ty_native, align 8, !dbg !14
  %call93 = call i64 @LLVMBuildZExt(i64 %builder90, i64 %val91, i64 %ty_native92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !14
  ret i64 %call93, !dbg !14

else88:                                           ; preds = %then80
  br label %merge89, !dbg !14

merge89:                                          ; preds = %else88
  %target_bits94 = load i64, ptr %target_bits, align 8, !dbg !14
  %lt95 = icmp slt i64 %target_bits94, 16, !dbg !14
  %lt.i6496 = zext i1 %lt95 to i64, !dbg !14
  %cond97 = trunc i64 %lt.i6496 to i1, !dbg !14
  br i1 %cond97, label %then98, label %else99, !dbg !14

then98:                                           ; preds = %merge89
  %builder101 = load i64, ptr %builder, align 8, !dbg !15
  %val102 = load i64, ptr %val, align 8, !dbg !15
  %ty_native103 = load i64, ptr %ty_native, align 8, !dbg !15
  %call104 = call i64 @LLVMBuildTrunc(i64 %builder101, i64 %val102, i64 %ty_native103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !15
  ret i64 %call104, !dbg !15

else99:                                           ; preds = %merge89
  br label %merge100, !dbg !15

merge100:                                         ; preds = %else99
  %val105 = load i64, ptr %val, align 8, !dbg !13
  ret i64 %val105, !dbg !13

then112:                                          ; preds = %merge82
  %target_bits115 = load i64, ptr %target_bits, align 8, !dbg !13
  %gt116 = icmp sgt i64 %target_bits115, 32, !dbg !13
  %gt.i64117 = zext i1 %gt116 to i64, !dbg !13
  %cond118 = trunc i64 %gt.i64117 to i1, !dbg !13
  br i1 %cond118, label %then119, label %else120, !dbg !13

else113:                                          ; preds = %merge82
  br label %merge114, !dbg !16

merge114:                                         ; preds = %else113
  %type_name138 = load ptr, ptr %type_name, align 8, !dbg !16
  %v.i64139 = ptrtoint ptr %type_name138 to i64, !dbg !16
  %a.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !16
  %call141 = call i1 @__typed_str_eq(ptr %a.ptr140, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !16
  %p.nat142 = zext i1 %call141 to i64, !dbg !16
  %cond143 = trunc i64 %p.nat142 to i1, !dbg !16
  br i1 %cond143, label %then144, label %else145, !dbg !16

then119:                                          ; preds = %then112
  %builder122 = load i64, ptr %builder, align 8, !dbg !17
  %val123 = load i64, ptr %val, align 8, !dbg !17
  %ty_native124 = load i64, ptr %ty_native, align 8, !dbg !17
  %call125 = call i64 @LLVMBuildSExt(i64 %builder122, i64 %val123, i64 %ty_native124, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !17
  ret i64 %call125, !dbg !17

else120:                                          ; preds = %then112
  br label %merge121, !dbg !17

merge121:                                         ; preds = %else120
  %target_bits126 = load i64, ptr %target_bits, align 8, !dbg !17
  %lt127 = icmp slt i64 %target_bits126, 32, !dbg !17
  %lt.i64128 = zext i1 %lt127 to i64, !dbg !17
  %cond129 = trunc i64 %lt.i64128 to i1, !dbg !17
  br i1 %cond129, label %then130, label %else131, !dbg !17

then130:                                          ; preds = %merge121
  %builder133 = load i64, ptr %builder, align 8, !dbg !18
  %val134 = load i64, ptr %val, align 8, !dbg !18
  %ty_native135 = load i64, ptr %ty_native, align 8, !dbg !18
  %call136 = call i64 @LLVMBuildTrunc(i64 %builder133, i64 %val134, i64 %ty_native135, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !18
  ret i64 %call136, !dbg !18

else131:                                          ; preds = %merge121
  br label %merge132, !dbg !18

merge132:                                         ; preds = %else131
  %val137 = load i64, ptr %val, align 8, !dbg !16
  ret i64 %val137, !dbg !16

then144:                                          ; preds = %merge114
  %target_bits147 = load i64, ptr %target_bits, align 8, !dbg !16
  %gt148 = icmp sgt i64 %target_bits147, 32, !dbg !16
  %gt.i64149 = zext i1 %gt148 to i64, !dbg !16
  %cond150 = trunc i64 %gt.i64149 to i1, !dbg !16
  br i1 %cond150, label %then151, label %else152, !dbg !16

else145:                                          ; preds = %merge114
  br label %merge146, !dbg !19

merge146:                                         ; preds = %else145
  %type_name170 = load ptr, ptr %type_name, align 8, !dbg !19
  %v.i64171 = ptrtoint ptr %type_name170 to i64, !dbg !19
  %a.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !19
  %call173 = call i1 @__typed_str_eq(ptr %a.ptr172, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !19
  %p.nat174 = zext i1 %call173 to i64, !dbg !19
  %or.l175 = trunc i64 %p.nat174 to i1, !dbg !19
  br i1 %or.l175, label %or.merge177, label %or.rhs176, !dbg !19

then151:                                          ; preds = %then144
  %builder154 = load i64, ptr %builder, align 8, !dbg !20
  %val155 = load i64, ptr %val, align 8, !dbg !20
  %ty_native156 = load i64, ptr %ty_native, align 8, !dbg !20
  %call157 = call i64 @LLVMBuildZExt(i64 %builder154, i64 %val155, i64 %ty_native156, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !20
  ret i64 %call157, !dbg !20

else152:                                          ; preds = %then144
  br label %merge153, !dbg !20

merge153:                                         ; preds = %else152
  %target_bits158 = load i64, ptr %target_bits, align 8, !dbg !20
  %lt159 = icmp slt i64 %target_bits158, 32, !dbg !20
  %lt.i64160 = zext i1 %lt159 to i64, !dbg !20
  %cond161 = trunc i64 %lt.i64160 to i1, !dbg !20
  br i1 %cond161, label %then162, label %else163, !dbg !20

then162:                                          ; preds = %merge153
  %builder165 = load i64, ptr %builder, align 8, !dbg !21
  %val166 = load i64, ptr %val, align 8, !dbg !21
  %ty_native167 = load i64, ptr %ty_native, align 8, !dbg !21
  %call168 = call i64 @LLVMBuildTrunc(i64 %builder165, i64 %val166, i64 %ty_native167, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !21
  ret i64 %call168, !dbg !21

else163:                                          ; preds = %merge153
  br label %merge164, !dbg !21

merge164:                                         ; preds = %else163
  %val169 = load i64, ptr %val, align 8, !dbg !19
  ret i64 %val169, !dbg !19

or.rhs176:                                        ; preds = %merge146
  %type_name178 = load ptr, ptr %type_name, align 8, !dbg !19
  %v.i64179 = ptrtoint ptr %type_name178 to i64, !dbg !19
  %a.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !19
  %call181 = call i1 @__typed_str_eq(ptr %a.ptr180, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !19
  %p.nat182 = zext i1 %call181 to i64, !dbg !19
  br label %or.merge177, !dbg !19

or.merge177:                                      ; preds = %or.rhs176, %merge146
  %or183 = phi i64 [ 1, %merge146 ], [ %p.nat182, %or.rhs176 ], !dbg !19
  %cond184 = trunc i64 %or183 to i1, !dbg !19
  br i1 %cond184, label %then185, label %else186, !dbg !19

then185:                                          ; preds = %or.merge177
  %target_bits188 = load i64, ptr %target_bits, align 8, !dbg !19
  %lt189 = icmp slt i64 %target_bits188, 64, !dbg !19
  %lt.i64190 = zext i1 %lt189 to i64, !dbg !19
  %cond191 = trunc i64 %lt.i64190 to i1, !dbg !19
  br i1 %cond191, label %then192, label %else193, !dbg !19

else186:                                          ; preds = %or.merge177
  br label %merge187, !dbg !22

merge187:                                         ; preds = %else186
  %type_name200 = load ptr, ptr %type_name, align 8, !dbg !22
  %v.i64201 = ptrtoint ptr %type_name200 to i64, !dbg !22
  %a.ptr202 = inttoptr i64 %v.i64201 to ptr, !dbg !22
  %call203 = call i1 @__typed_str_eq(ptr %a.ptr202, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !22
  %p.nat204 = zext i1 %call203 to i64, !dbg !22
  %cond205 = trunc i64 %p.nat204 to i1, !dbg !22
  br i1 %cond205, label %then206, label %else207, !dbg !22

then192:                                          ; preds = %then185
  %builder195 = load i64, ptr %builder, align 8, !dbg !23
  %val196 = load i64, ptr %val, align 8, !dbg !23
  %ty_native197 = load i64, ptr %ty_native, align 8, !dbg !23
  %call198 = call i64 @LLVMBuildTrunc(i64 %builder195, i64 %val196, i64 %ty_native197, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !23
  ret i64 %call198, !dbg !23

else193:                                          ; preds = %then185
  br label %merge194, !dbg !23

merge194:                                         ; preds = %else193
  %val199 = load i64, ptr %val, align 8, !dbg !22
  ret i64 %val199, !dbg !22

then206:                                          ; preds = %merge187
  %builder209 = load i64, ptr %builder, align 8, !dbg !24
  %val210 = load i64, ptr %val, align 8, !dbg !24
  %ty_native211 = load i64, ptr %ty_native, align 8, !dbg !24
  %call212 = call i64 @LLVMBuildBitCast(i64 %builder209, i64 %val210, i64 %ty_native211, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !24
  ret i64 %call212, !dbg !24

else207:                                          ; preds = %merge187
  br label %merge208, !dbg !24

merge208:                                         ; preds = %else207
  %type_name213 = load ptr, ptr %type_name, align 8, !dbg !24
  %v.i64214 = ptrtoint ptr %type_name213 to i64, !dbg !24
  %a.ptr215 = inttoptr i64 %v.i64214 to ptr, !dbg !24
  %call216 = call i1 @is_ptr_type(ptr %a.ptr215), !dbg !24
  %p.nat217 = zext i1 %call216 to i64, !dbg !24
  %cond218 = trunc i64 %p.nat217 to i1, !dbg !24
  br i1 %cond218, label %then219, label %else220, !dbg !24

then219:                                          ; preds = %merge208
  %val222 = load i64, ptr %val, align 8, !dbg !25
  ret i64 %val222, !dbg !25

else220:                                          ; preds = %merge208
  br label %merge221, !dbg !25

merge221:                                         ; preds = %else220
  %val223 = load i64, ptr %val, align 8, !dbg !26
  ret i64 %val223, !dbg !26
}

define internal i1 @is_ptr_type(ptr %0) !dbg !27 {
entry:
  %name = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %name, align 8, !dbg !31
  %name1 = load ptr, ptr %name, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !31
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !31
  %p.nat = zext i1 %call to i64, !dbg !31
  %cond = trunc i64 %p.nat to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret i1 true, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !33
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !33
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !33
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %p.nat6 = zext i1 %call5 to i64, !dbg !33
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !33
  br i1 %cond7, label %then8, label %else9, !dbg !33

then8:                                            ; preds = %merge
  ret i1 true, !dbg !34

else9:                                            ; preds = %merge
  br label %merge10, !dbg !34

merge10:                                          ; preds = %else9
  %name11 = load ptr, ptr %name, align 8, !dbg !34
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !34
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !34
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !34
  %p.nat15 = zext i1 %call14 to i64, !dbg !34
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !34
  br i1 %cond16, label %then17, label %else18, !dbg !34

then17:                                           ; preds = %merge10
  ret i1 true, !dbg !35

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !35

merge19:                                          ; preds = %else18
  %name20 = load ptr, ptr %name, align 8, !dbg !35
  %v.i6421 = ptrtoint ptr %name20 to i64, !dbg !35
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !35
  %call23 = call i1 @__typed_str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !35
  %p.nat24 = zext i1 %call23 to i64, !dbg !35
  %cond25 = trunc i64 %p.nat24 to i1, !dbg !35
  br i1 %cond25, label %then26, label %else27, !dbg !35

then26:                                           ; preds = %merge19
  ret i1 true, !dbg !36

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !36

merge28:                                          ; preds = %else27
  %name29 = load ptr, ptr %name, align 8, !dbg !36
  %v.i6430 = ptrtoint ptr %name29 to i64, !dbg !36
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !36
  %call32 = call i1 @__typed_str_eq(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %p.nat33 = zext i1 %call32 to i64, !dbg !36
  %cond34 = trunc i64 %p.nat33 to i1, !dbg !36
  br i1 %cond34, label %then35, label %else36, !dbg !36

then35:                                           ; preds = %merge28
  ret i1 true, !dbg !37

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !37

merge37:                                          ; preds = %else36
  %name38 = load ptr, ptr %name, align 8, !dbg !37
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !37
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !37
  %call41 = call i64 @strlen(ptr %a.ptr40), !dbg !37
  %gt = icmp sgt i64 %call41, 0, !dbg !37
  %gt.i64 = zext i1 %gt to i64, !dbg !37
  %cond42 = trunc i64 %gt.i64 to i1, !dbg !37
  br i1 %cond42, label %then43, label %else44, !dbg !37

then43:                                           ; preds = %merge37
  %name46 = load ptr, ptr %name, align 8, !dbg !37
  %v.i6447 = ptrtoint ptr %name46 to i64, !dbg !37
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !37
  %call49 = call i64 @byte_at(ptr %a.ptr48, i64 0), !dbg !37
  %eq = icmp eq i64 %call49, 38, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond50 = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond50, label %then51, label %else52, !dbg !37

else44:                                           ; preds = %merge37
  br label %merge45, !dbg !38

merge45:                                          ; preds = %else44, %merge53
  %ifval = phi i64 [ 0, %merge53 ], [ 0, %else44 ], !dbg !38
  %name54 = load ptr, ptr %name, align 8, !dbg !38
  %v.i6455 = ptrtoint ptr %name54 to i64, !dbg !38
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !38
  %call57 = call i64 @strlen(ptr %a.ptr56), !dbg !38
  %gt58 = icmp sgt i64 %call57, 0, !dbg !38
  %gt.i6459 = zext i1 %gt58 to i64, !dbg !38
  %cond60 = trunc i64 %gt.i6459 to i1, !dbg !38
  br i1 %cond60, label %then61, label %else62, !dbg !38

then51:                                           ; preds = %then43
  ret i1 true, !dbg !38

else52:                                           ; preds = %then43
  br label %merge53, !dbg !38

merge53:                                          ; preds = %else52
  br label %merge45, !dbg !38

then61:                                           ; preds = %merge45
  %name64 = load ptr, ptr %name, align 8, !dbg !39
  %v.i6465 = ptrtoint ptr %name64 to i64, !dbg !39
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !39
  %call67 = call i64 @byte_at(ptr %a.ptr66, i64 0), !dbg !39
  %first = alloca i64, align 8, !dbg !39
  store i64 %call67, ptr %first, align 8, !dbg !39
    #dbg_declare(ptr %first, !29, !DIExpression(), !40)
  %ge = icmp sge i64 %call67, 65, !dbg !39
  %ge.i64 = zext i1 %ge to i64, !dbg !39
  %and.l = trunc i64 %ge.i64 to i1, !dbg !39
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !39

else62:                                           ; preds = %merge45
  br label %merge63, !dbg !41

merge63:                                          ; preds = %else62, %merge71
  %ifval72 = phi i64 [ 0, %merge71 ], [ 0, %else62 ], !dbg !41
  ret i1 false, !dbg !42

and.rhs:                                          ; preds = %then61
  %le = icmp sle i64 %call67, 90, !dbg !39
  %le.i64 = zext i1 %le to i64, !dbg !39
  %and.r = trunc i64 %le.i64 to i1, !dbg !39
  br label %and.merge, !dbg !39

and.merge:                                        ; preds = %and.rhs, %then61
  %and = phi i64 [ 0, %then61 ], [ %le.i64, %and.rhs ], !dbg !39
  %cond68 = trunc i64 %and to i1, !dbg !39
  br i1 %cond68, label %then69, label %else70, !dbg !39

then69:                                           ; preds = %and.merge
  ret i1 true, !dbg !41

else70:                                           ; preds = %and.merge
  br label %merge71, !dbg !41

merge71:                                          ; preds = %else70
  br label %merge63, !dbg !41
}

define i64 @i64_to_typed_ret(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10) !dbg !43 {
entry:
  %builder = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %builder, align 8, !dbg !26
  %val = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %val, align 8, !dbg !26
  %type_name = alloca ptr, align 8, !dbg !26
  store ptr %2, ptr %type_name, align 8, !dbg !26
  %ty_i1 = alloca i64, align 8, !dbg !26
  store i64 %3, ptr %ty_i1, align 8, !dbg !26
  %ty_i8 = alloca i64, align 8, !dbg !26
  store i64 %4, ptr %ty_i8, align 8, !dbg !26
  %ty_i16 = alloca i64, align 8, !dbg !26
  store i64 %5, ptr %ty_i16, align 8, !dbg !26
  %ty_i32 = alloca i64, align 8, !dbg !26
  store i64 %6, ptr %ty_i32, align 8, !dbg !26
  %ty_i64 = alloca i64, align 8, !dbg !26
  store i64 %7, ptr %ty_i64, align 8, !dbg !26
  %ty_f64 = alloca i64, align 8, !dbg !26
  store i64 %8, ptr %ty_f64, align 8, !dbg !26
  %ty_ptr = alloca i64, align 8, !dbg !26
  store i64 %9, ptr %ty_ptr, align 8, !dbg !26
  %target_bits = alloca i64, align 8, !dbg !26
  store i64 %10, ptr %target_bits, align 8, !dbg !26
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !26
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %p.nat = zext i1 %call to i64, !dbg !26
  %or.l = trunc i64 %p.nat to i1, !dbg !26
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !26

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !26
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !26
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %p.nat6 = zext i1 %call5 to i64, !dbg !26
  br label %or.merge, !dbg !26

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat6, %or.rhs ], !dbg !26
  %cond = trunc i64 %or to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %or.merge
  %builder7 = load i64, ptr %builder, align 8, !dbg !44
  %val8 = load i64, ptr %val, align 8, !dbg !44
  %ty_i19 = load i64, ptr %ty_i1, align 8, !dbg !44
  %call10 = call i64 @LLVMBuildTrunc(i64 %builder7, i64 %val8, i64 %ty_i19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !44
  ret i64 %call10, !dbg !44

else:                                             ; preds = %or.merge
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %type_name11 = load ptr, ptr %type_name, align 8, !dbg !44
  %v.i6412 = ptrtoint ptr %type_name11 to i64, !dbg !44
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !44
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !44
  %p.nat15 = zext i1 %call14 to i64, !dbg !44
  %or.l16 = trunc i64 %p.nat15 to i1, !dbg !44
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !44

or.rhs17:                                         ; preds = %merge
  %type_name19 = load ptr, ptr %type_name, align 8, !dbg !44
  %v.i6420 = ptrtoint ptr %type_name19 to i64, !dbg !44
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !44
  %call22 = call i1 @__typed_str_eq(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !44
  %p.nat23 = zext i1 %call22 to i64, !dbg !44
  br label %or.merge18, !dbg !44

or.merge18:                                       ; preds = %or.rhs17, %merge
  %or24 = phi i64 [ 1, %merge ], [ %p.nat23, %or.rhs17 ], !dbg !44
  %or.l25 = trunc i64 %or24 to i1, !dbg !44
  br i1 %or.l25, label %or.merge27, label %or.rhs26, !dbg !44

or.rhs26:                                         ; preds = %or.merge18
  %type_name28 = load ptr, ptr %type_name, align 8, !dbg !44
  %v.i6429 = ptrtoint ptr %type_name28 to i64, !dbg !44
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !44
  %call31 = call i1 @__typed_str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !44
  %p.nat32 = zext i1 %call31 to i64, !dbg !44
  br label %or.merge27, !dbg !44

or.merge27:                                       ; preds = %or.rhs26, %or.merge18
  %or33 = phi i64 [ 1, %or.merge18 ], [ %p.nat32, %or.rhs26 ], !dbg !44
  %cond34 = trunc i64 %or33 to i1, !dbg !44
  br i1 %cond34, label %then35, label %else36, !dbg !44

then35:                                           ; preds = %or.merge27
  %builder38 = load i64, ptr %builder, align 8, !dbg !45
  %val39 = load i64, ptr %val, align 8, !dbg !45
  %ty_i840 = load i64, ptr %ty_i8, align 8, !dbg !45
  %call41 = call i64 @LLVMBuildTrunc(i64 %builder38, i64 %val39, i64 %ty_i840, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !45
  ret i64 %call41, !dbg !45

else36:                                           ; preds = %or.merge27
  br label %merge37, !dbg !45

merge37:                                          ; preds = %else36
  %type_name42 = load ptr, ptr %type_name, align 8, !dbg !45
  %v.i6443 = ptrtoint ptr %type_name42 to i64, !dbg !45
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !45
  %call45 = call i1 @__typed_str_eq(ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %p.nat46 = zext i1 %call45 to i64, !dbg !45
  %cond47 = trunc i64 %p.nat46 to i1, !dbg !45
  br i1 %cond47, label %then48, label %else49, !dbg !45

then48:                                           ; preds = %merge37
  %target_bits51 = load i64, ptr %target_bits, align 8, !dbg !45
  %gt = icmp sgt i64 %target_bits51, 16, !dbg !45
  %gt.i64 = zext i1 %gt to i64, !dbg !45
  %cond52 = trunc i64 %gt.i64 to i1, !dbg !45
  br i1 %cond52, label %then53, label %else54, !dbg !45

else49:                                           ; preds = %merge37
  br label %merge50, !dbg !46

merge50:                                          ; preds = %else49
  %type_name70 = load ptr, ptr %type_name, align 8, !dbg !46
  %v.i6471 = ptrtoint ptr %type_name70 to i64, !dbg !46
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !46
  %call73 = call i1 @__typed_str_eq(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !46
  %p.nat74 = zext i1 %call73 to i64, !dbg !46
  %cond75 = trunc i64 %p.nat74 to i1, !dbg !46
  br i1 %cond75, label %then76, label %else77, !dbg !46

then53:                                           ; preds = %then48
  %builder56 = load i64, ptr %builder, align 8, !dbg !47
  %val57 = load i64, ptr %val, align 8, !dbg !47
  %ty_i1658 = load i64, ptr %ty_i16, align 8, !dbg !47
  %call59 = call i64 @LLVMBuildTrunc(i64 %builder56, i64 %val57, i64 %ty_i1658, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !47
  ret i64 %call59, !dbg !47

else54:                                           ; preds = %then48
  br label %merge55, !dbg !47

merge55:                                          ; preds = %else54
  %target_bits60 = load i64, ptr %target_bits, align 8, !dbg !47
  %lt = icmp slt i64 %target_bits60, 16, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond61 = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond61, label %then62, label %else63, !dbg !47

then62:                                           ; preds = %merge55
  %builder65 = load i64, ptr %builder, align 8, !dbg !48
  %val66 = load i64, ptr %val, align 8, !dbg !48
  %ty_i1667 = load i64, ptr %ty_i16, align 8, !dbg !48
  %call68 = call i64 @LLVMBuildSExt(i64 %builder65, i64 %val66, i64 %ty_i1667, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !48
  ret i64 %call68, !dbg !48

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !48

merge64:                                          ; preds = %else63
  %val69 = load i64, ptr %val, align 8, !dbg !46
  ret i64 %val69, !dbg !46

then76:                                           ; preds = %merge50
  %target_bits79 = load i64, ptr %target_bits, align 8, !dbg !46
  %gt80 = icmp sgt i64 %target_bits79, 16, !dbg !46
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !46
  %cond82 = trunc i64 %gt.i6481 to i1, !dbg !46
  br i1 %cond82, label %then83, label %else84, !dbg !46

else77:                                           ; preds = %merge50
  br label %merge78, !dbg !49

merge78:                                          ; preds = %else77
  %type_name102 = load ptr, ptr %type_name, align 8, !dbg !49
  %v.i64103 = ptrtoint ptr %type_name102 to i64, !dbg !49
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !49
  %call105 = call i1 @__typed_str_eq(ptr %a.ptr104, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat106 = zext i1 %call105 to i64, !dbg !49
  %cond107 = trunc i64 %p.nat106 to i1, !dbg !49
  br i1 %cond107, label %then108, label %else109, !dbg !49

then83:                                           ; preds = %then76
  %builder86 = load i64, ptr %builder, align 8, !dbg !50
  %val87 = load i64, ptr %val, align 8, !dbg !50
  %ty_i1688 = load i64, ptr %ty_i16, align 8, !dbg !50
  %call89 = call i64 @LLVMBuildTrunc(i64 %builder86, i64 %val87, i64 %ty_i1688, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !50
  ret i64 %call89, !dbg !50

else84:                                           ; preds = %then76
  br label %merge85, !dbg !50

merge85:                                          ; preds = %else84
  %target_bits90 = load i64, ptr %target_bits, align 8, !dbg !50
  %lt91 = icmp slt i64 %target_bits90, 16, !dbg !50
  %lt.i6492 = zext i1 %lt91 to i64, !dbg !50
  %cond93 = trunc i64 %lt.i6492 to i1, !dbg !50
  br i1 %cond93, label %then94, label %else95, !dbg !50

then94:                                           ; preds = %merge85
  %builder97 = load i64, ptr %builder, align 8, !dbg !51
  %val98 = load i64, ptr %val, align 8, !dbg !51
  %ty_i1699 = load i64, ptr %ty_i16, align 8, !dbg !51
  %call100 = call i64 @LLVMBuildZExt(i64 %builder97, i64 %val98, i64 %ty_i1699, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !51
  ret i64 %call100, !dbg !51

else95:                                           ; preds = %merge85
  br label %merge96, !dbg !51

merge96:                                          ; preds = %else95
  %val101 = load i64, ptr %val, align 8, !dbg !49
  ret i64 %val101, !dbg !49

then108:                                          ; preds = %merge78
  %target_bits111 = load i64, ptr %target_bits, align 8, !dbg !49
  %gt112 = icmp sgt i64 %target_bits111, 32, !dbg !49
  %gt.i64113 = zext i1 %gt112 to i64, !dbg !49
  %cond114 = trunc i64 %gt.i64113 to i1, !dbg !49
  br i1 %cond114, label %then115, label %else116, !dbg !49

else109:                                          ; preds = %merge78
  br label %merge110, !dbg !52

merge110:                                         ; preds = %else109
  %type_name134 = load ptr, ptr %type_name, align 8, !dbg !52
  %v.i64135 = ptrtoint ptr %type_name134 to i64, !dbg !52
  %a.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !52
  %call137 = call i1 @__typed_str_eq(ptr %a.ptr136, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !52
  %p.nat138 = zext i1 %call137 to i64, !dbg !52
  %cond139 = trunc i64 %p.nat138 to i1, !dbg !52
  br i1 %cond139, label %then140, label %else141, !dbg !52

then115:                                          ; preds = %then108
  %builder118 = load i64, ptr %builder, align 8, !dbg !53
  %val119 = load i64, ptr %val, align 8, !dbg !53
  %ty_i32120 = load i64, ptr %ty_i32, align 8, !dbg !53
  %call121 = call i64 @LLVMBuildTrunc(i64 %builder118, i64 %val119, i64 %ty_i32120, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !53
  ret i64 %call121, !dbg !53

else116:                                          ; preds = %then108
  br label %merge117, !dbg !53

merge117:                                         ; preds = %else116
  %target_bits122 = load i64, ptr %target_bits, align 8, !dbg !53
  %lt123 = icmp slt i64 %target_bits122, 32, !dbg !53
  %lt.i64124 = zext i1 %lt123 to i64, !dbg !53
  %cond125 = trunc i64 %lt.i64124 to i1, !dbg !53
  br i1 %cond125, label %then126, label %else127, !dbg !53

then126:                                          ; preds = %merge117
  %builder129 = load i64, ptr %builder, align 8, !dbg !54
  %val130 = load i64, ptr %val, align 8, !dbg !54
  %ty_i32131 = load i64, ptr %ty_i32, align 8, !dbg !54
  %call132 = call i64 @LLVMBuildSExt(i64 %builder129, i64 %val130, i64 %ty_i32131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !54
  ret i64 %call132, !dbg !54

else127:                                          ; preds = %merge117
  br label %merge128, !dbg !54

merge128:                                         ; preds = %else127
  %val133 = load i64, ptr %val, align 8, !dbg !52
  ret i64 %val133, !dbg !52

then140:                                          ; preds = %merge110
  %target_bits143 = load i64, ptr %target_bits, align 8, !dbg !52
  %gt144 = icmp sgt i64 %target_bits143, 32, !dbg !52
  %gt.i64145 = zext i1 %gt144 to i64, !dbg !52
  %cond146 = trunc i64 %gt.i64145 to i1, !dbg !52
  br i1 %cond146, label %then147, label %else148, !dbg !52

else141:                                          ; preds = %merge110
  br label %merge142, !dbg !55

merge142:                                         ; preds = %else141
  %type_name166 = load ptr, ptr %type_name, align 8, !dbg !55
  %v.i64167 = ptrtoint ptr %type_name166 to i64, !dbg !55
  %a.ptr168 = inttoptr i64 %v.i64167 to ptr, !dbg !55
  %call169 = call i1 @__typed_str_eq(ptr %a.ptr168, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !55
  %p.nat170 = zext i1 %call169 to i64, !dbg !55
  %cond171 = trunc i64 %p.nat170 to i1, !dbg !55
  br i1 %cond171, label %then172, label %else173, !dbg !55

then147:                                          ; preds = %then140
  %builder150 = load i64, ptr %builder, align 8, !dbg !56
  %val151 = load i64, ptr %val, align 8, !dbg !56
  %ty_i32152 = load i64, ptr %ty_i32, align 8, !dbg !56
  %call153 = call i64 @LLVMBuildTrunc(i64 %builder150, i64 %val151, i64 %ty_i32152, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !56
  ret i64 %call153, !dbg !56

else148:                                          ; preds = %then140
  br label %merge149, !dbg !56

merge149:                                         ; preds = %else148
  %target_bits154 = load i64, ptr %target_bits, align 8, !dbg !56
  %lt155 = icmp slt i64 %target_bits154, 32, !dbg !56
  %lt.i64156 = zext i1 %lt155 to i64, !dbg !56
  %cond157 = trunc i64 %lt.i64156 to i1, !dbg !56
  br i1 %cond157, label %then158, label %else159, !dbg !56

then158:                                          ; preds = %merge149
  %builder161 = load i64, ptr %builder, align 8, !dbg !57
  %val162 = load i64, ptr %val, align 8, !dbg !57
  %ty_i32163 = load i64, ptr %ty_i32, align 8, !dbg !57
  %call164 = call i64 @LLVMBuildZExt(i64 %builder161, i64 %val162, i64 %ty_i32163, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !57
  ret i64 %call164, !dbg !57

else159:                                          ; preds = %merge149
  br label %merge160, !dbg !57

merge160:                                         ; preds = %else159
  %val165 = load i64, ptr %val, align 8, !dbg !55
  ret i64 %val165, !dbg !55

then172:                                          ; preds = %merge142
  %target_bits175 = load i64, ptr %target_bits, align 8, !dbg !55
  %lt176 = icmp slt i64 %target_bits175, 64, !dbg !55
  %lt.i64177 = zext i1 %lt176 to i64, !dbg !55
  %cond178 = trunc i64 %lt.i64177 to i1, !dbg !55
  br i1 %cond178, label %then179, label %else180, !dbg !55

else173:                                          ; preds = %merge142
  br label %merge174, !dbg !58

merge174:                                         ; preds = %else173
  %type_name187 = load ptr, ptr %type_name, align 8, !dbg !58
  %v.i64188 = ptrtoint ptr %type_name187 to i64, !dbg !58
  %a.ptr189 = inttoptr i64 %v.i64188 to ptr, !dbg !58
  %call190 = call i1 @__typed_str_eq(ptr %a.ptr189, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !58
  %p.nat191 = zext i1 %call190 to i64, !dbg !58
  %cond192 = trunc i64 %p.nat191 to i1, !dbg !58
  br i1 %cond192, label %then193, label %else194, !dbg !58

then179:                                          ; preds = %then172
  %builder182 = load i64, ptr %builder, align 8, !dbg !59
  %val183 = load i64, ptr %val, align 8, !dbg !59
  %ty_i64184 = load i64, ptr %ty_i64, align 8, !dbg !59
  %call185 = call i64 @LLVMBuildSExt(i64 %builder182, i64 %val183, i64 %ty_i64184, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !59
  ret i64 %call185, !dbg !59

else180:                                          ; preds = %then172
  br label %merge181, !dbg !59

merge181:                                         ; preds = %else180
  %val186 = load i64, ptr %val, align 8, !dbg !58
  ret i64 %val186, !dbg !58

then193:                                          ; preds = %merge174
  %target_bits196 = load i64, ptr %target_bits, align 8, !dbg !58
  %lt197 = icmp slt i64 %target_bits196, 64, !dbg !58
  %lt.i64198 = zext i1 %lt197 to i64, !dbg !58
  %cond199 = trunc i64 %lt.i64198 to i1, !dbg !58
  br i1 %cond199, label %then200, label %else201, !dbg !58

else194:                                          ; preds = %merge174
  br label %merge195, !dbg !60

merge195:                                         ; preds = %else194
  %type_name208 = load ptr, ptr %type_name, align 8, !dbg !60
  %v.i64209 = ptrtoint ptr %type_name208 to i64, !dbg !60
  %a.ptr210 = inttoptr i64 %v.i64209 to ptr, !dbg !60
  %call211 = call i1 @__typed_str_eq(ptr %a.ptr210, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !60
  %p.nat212 = zext i1 %call211 to i64, !dbg !60
  %cond213 = trunc i64 %p.nat212 to i1, !dbg !60
  br i1 %cond213, label %then214, label %else215, !dbg !60

then200:                                          ; preds = %then193
  %builder203 = load i64, ptr %builder, align 8, !dbg !61
  %val204 = load i64, ptr %val, align 8, !dbg !61
  %ty_i64205 = load i64, ptr %ty_i64, align 8, !dbg !61
  %call206 = call i64 @LLVMBuildZExt(i64 %builder203, i64 %val204, i64 %ty_i64205, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !61
  ret i64 %call206, !dbg !61

else201:                                          ; preds = %then193
  br label %merge202, !dbg !61

merge202:                                         ; preds = %else201
  %val207 = load i64, ptr %val, align 8, !dbg !60
  ret i64 %val207, !dbg !60

then214:                                          ; preds = %merge195
  %builder217 = load i64, ptr %builder, align 8, !dbg !62
  %val218 = load i64, ptr %val, align 8, !dbg !62
  %ty_f64219 = load i64, ptr %ty_f64, align 8, !dbg !62
  %call220 = call i64 @LLVMBuildBitCast(i64 %builder217, i64 %val218, i64 %ty_f64219, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !62
  ret i64 %call220, !dbg !62

else215:                                          ; preds = %merge195
  br label %merge216, !dbg !62

merge216:                                         ; preds = %else215
  %type_name221 = load ptr, ptr %type_name, align 8, !dbg !62
  %v.i64222 = ptrtoint ptr %type_name221 to i64, !dbg !62
  %a.ptr223 = inttoptr i64 %v.i64222 to ptr, !dbg !62
  %call224 = call i1 @is_ptr_type(ptr %a.ptr223), !dbg !62
  %p.nat225 = zext i1 %call224 to i64, !dbg !62
  %cond226 = trunc i64 %p.nat225 to i1, !dbg !62
  br i1 %cond226, label %then227, label %else228, !dbg !62

then227:                                          ; preds = %merge216
  %val230 = load i64, ptr %val, align 8, !dbg !63
  ret i64 %val230, !dbg !63

else228:                                          ; preds = %merge216
  br label %merge229, !dbg !63

merge229:                                         ; preds = %else228
  %val231 = load i64, ptr %val, align 8, !dbg !64
  ret i64 %val231, !dbg !64
}

define i64 @typed_result_to_i64(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4, i64 %5) !dbg !65 {
entry:
  %builder = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %builder, align 8, !dbg !64
  %val = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %val, align 8, !dbg !64
  %type_name = alloca ptr, align 8, !dbg !64
  store ptr %2, ptr %type_name, align 8, !dbg !64
  %ty_native = alloca i64, align 8, !dbg !64
  store i64 %3, ptr %ty_native, align 8, !dbg !64
  %ty_ptr = alloca i64, align 8, !dbg !64
  store i64 %4, ptr %ty_ptr, align 8, !dbg !64
  %target_bits = alloca i64, align 8, !dbg !64
  store i64 %5, ptr %target_bits, align 8, !dbg !64
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !64
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %p.nat = zext i1 %call to i64, !dbg !64
  %or.l = trunc i64 %p.nat to i1, !dbg !64
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !64

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !64
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !64
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %p.nat6 = zext i1 %call5 to i64, !dbg !64
  br label %or.merge, !dbg !64

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat6, %or.rhs ], !dbg !64
  %cond = trunc i64 %or to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %or.merge
  %ty_native7 = load i64, ptr %ty_native, align 8, !dbg !66
  %call8 = call i64 @LLVMConstInt(i64 %ty_native7, i64 0, i64 0), !dbg !66
  ret i64 %call8, !dbg !66

else:                                             ; preds = %or.merge
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !66
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !66
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !66
  %call12 = call i1 @is_ptr_type(ptr %a.ptr11), !dbg !66
  %p.nat13 = zext i1 %call12 to i64, !dbg !66
  %cond14 = trunc i64 %p.nat13 to i1, !dbg !66
  br i1 %cond14, label %then15, label %else16, !dbg !66

then15:                                           ; preds = %merge
  %builder18 = load i64, ptr %builder, align 8, !dbg !67
  %val19 = load i64, ptr %val, align 8, !dbg !67
  %ty_native20 = load i64, ptr %ty_native, align 8, !dbg !67
  %call21 = call i64 @LLVMBuildPtrToInt(i64 %builder18, i64 %val19, i64 %ty_native20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !67
  ret i64 %call21, !dbg !67

else16:                                           ; preds = %merge
  br label %merge17, !dbg !67

merge17:                                          ; preds = %else16
  %builder22 = load i64, ptr %builder, align 8, !dbg !68
  %val23 = load i64, ptr %val, align 8, !dbg !68
  %type_name24 = load ptr, ptr %type_name, align 8, !dbg !68
  %v.i6425 = ptrtoint ptr %type_name24 to i64, !dbg !68
  %ty_native26 = load i64, ptr %ty_native, align 8, !dbg !68
  %ty_ptr27 = load i64, ptr %ty_ptr, align 8, !dbg !68
  %target_bits28 = load i64, ptr %target_bits, align 8, !dbg !68
  %a.ptr29 = inttoptr i64 %v.i6425 to ptr, !dbg !68
  %call30 = call i64 @typed_param_to_i64(i64 %builder22, i64 %val23, ptr %a.ptr29, i64 %ty_native26, i64 %ty_ptr27, i64 %target_bits28), !dbg !68
  ret i64 %call30, !dbg !68
}

define i64 @i64_to_typed_arg(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10) !dbg !32 {
entry:
  %builder = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %builder, align 8, !dbg !68
  %val = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %val, align 8, !dbg !68
  %type_name = alloca ptr, align 8, !dbg !68
  store ptr %2, ptr %type_name, align 8, !dbg !68
  %ty_i1 = alloca i64, align 8, !dbg !68
  store i64 %3, ptr %ty_i1, align 8, !dbg !68
  %ty_i8 = alloca i64, align 8, !dbg !68
  store i64 %4, ptr %ty_i8, align 8, !dbg !68
  %ty_i16 = alloca i64, align 8, !dbg !68
  store i64 %5, ptr %ty_i16, align 8, !dbg !68
  %ty_i32 = alloca i64, align 8, !dbg !68
  store i64 %6, ptr %ty_i32, align 8, !dbg !68
  %ty_i64 = alloca i64, align 8, !dbg !68
  store i64 %7, ptr %ty_i64, align 8, !dbg !68
  %ty_f64 = alloca i64, align 8, !dbg !68
  store i64 %8, ptr %ty_f64, align 8, !dbg !68
  %ty_ptr = alloca i64, align 8, !dbg !68
  store i64 %9, ptr %ty_ptr, align 8, !dbg !68
  %target_bits = alloca i64, align 8, !dbg !68
  store i64 %10, ptr %target_bits, align 8, !dbg !68
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !68
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %p.nat = zext i1 %call to i64, !dbg !68
  %or.l = trunc i64 %p.nat to i1, !dbg !68
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !68

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !68
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !68
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !68
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %p.nat6 = zext i1 %call5 to i64, !dbg !68
  br label %or.merge, !dbg !68

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat6, %or.rhs ], !dbg !68
  %cond = trunc i64 %or to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %or.merge
  %builder7 = load i64, ptr %builder, align 8, !dbg !69
  %val8 = load i64, ptr %val, align 8, !dbg !69
  %ty_i19 = load i64, ptr %ty_i1, align 8, !dbg !69
  %call10 = call i64 @LLVMBuildTrunc(i64 %builder7, i64 %val8, i64 %ty_i19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !69
  ret i64 %call10, !dbg !69

else:                                             ; preds = %or.merge
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %type_name11 = load ptr, ptr %type_name, align 8, !dbg !69
  %v.i6412 = ptrtoint ptr %type_name11 to i64, !dbg !69
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !69
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %p.nat15 = zext i1 %call14 to i64, !dbg !69
  %or.l16 = trunc i64 %p.nat15 to i1, !dbg !69
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !69

or.rhs17:                                         ; preds = %merge
  %type_name19 = load ptr, ptr %type_name, align 8, !dbg !69
  %v.i6420 = ptrtoint ptr %type_name19 to i64, !dbg !69
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !69
  %call22 = call i1 @__typed_str_eq(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %p.nat23 = zext i1 %call22 to i64, !dbg !69
  br label %or.merge18, !dbg !69

or.merge18:                                       ; preds = %or.rhs17, %merge
  %or24 = phi i64 [ 1, %merge ], [ %p.nat23, %or.rhs17 ], !dbg !69
  %or.l25 = trunc i64 %or24 to i1, !dbg !69
  br i1 %or.l25, label %or.merge27, label %or.rhs26, !dbg !69

or.rhs26:                                         ; preds = %or.merge18
  %type_name28 = load ptr, ptr %type_name, align 8, !dbg !69
  %v.i6429 = ptrtoint ptr %type_name28 to i64, !dbg !69
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !69
  %call31 = call i1 @__typed_str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %p.nat32 = zext i1 %call31 to i64, !dbg !69
  br label %or.merge27, !dbg !69

or.merge27:                                       ; preds = %or.rhs26, %or.merge18
  %or33 = phi i64 [ 1, %or.merge18 ], [ %p.nat32, %or.rhs26 ], !dbg !69
  %cond34 = trunc i64 %or33 to i1, !dbg !69
  br i1 %cond34, label %then35, label %else36, !dbg !69

then35:                                           ; preds = %or.merge27
  %builder38 = load i64, ptr %builder, align 8, !dbg !70
  %val39 = load i64, ptr %val, align 8, !dbg !70
  %ty_i840 = load i64, ptr %ty_i8, align 8, !dbg !70
  %call41 = call i64 @LLVMBuildTrunc(i64 %builder38, i64 %val39, i64 %ty_i840, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !70
  ret i64 %call41, !dbg !70

else36:                                           ; preds = %or.merge27
  br label %merge37, !dbg !70

merge37:                                          ; preds = %else36
  %type_name42 = load ptr, ptr %type_name, align 8, !dbg !70
  %v.i6443 = ptrtoint ptr %type_name42 to i64, !dbg !70
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !70
  %call45 = call i1 @__typed_str_eq(ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !70
  %p.nat46 = zext i1 %call45 to i64, !dbg !70
  %cond47 = trunc i64 %p.nat46 to i1, !dbg !70
  br i1 %cond47, label %then48, label %else49, !dbg !70

then48:                                           ; preds = %merge37
  %target_bits51 = load i64, ptr %target_bits, align 8, !dbg !70
  %gt = icmp sgt i64 %target_bits51, 16, !dbg !70
  %gt.i64 = zext i1 %gt to i64, !dbg !70
  %cond52 = trunc i64 %gt.i64 to i1, !dbg !70
  br i1 %cond52, label %then53, label %else54, !dbg !70

else49:                                           ; preds = %merge37
  br label %merge50, !dbg !71

merge50:                                          ; preds = %else49
  %type_name70 = load ptr, ptr %type_name, align 8, !dbg !71
  %v.i6471 = ptrtoint ptr %type_name70 to i64, !dbg !71
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !71
  %call73 = call i1 @__typed_str_eq(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !71
  %p.nat74 = zext i1 %call73 to i64, !dbg !71
  %cond75 = trunc i64 %p.nat74 to i1, !dbg !71
  br i1 %cond75, label %then76, label %else77, !dbg !71

then53:                                           ; preds = %then48
  %builder56 = load i64, ptr %builder, align 8, !dbg !72
  %val57 = load i64, ptr %val, align 8, !dbg !72
  %ty_i1658 = load i64, ptr %ty_i16, align 8, !dbg !72
  %call59 = call i64 @LLVMBuildTrunc(i64 %builder56, i64 %val57, i64 %ty_i1658, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !72
  ret i64 %call59, !dbg !72

else54:                                           ; preds = %then48
  br label %merge55, !dbg !72

merge55:                                          ; preds = %else54
  %target_bits60 = load i64, ptr %target_bits, align 8, !dbg !72
  %lt = icmp slt i64 %target_bits60, 16, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond61 = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond61, label %then62, label %else63, !dbg !72

then62:                                           ; preds = %merge55
  %builder65 = load i64, ptr %builder, align 8, !dbg !73
  %val66 = load i64, ptr %val, align 8, !dbg !73
  %ty_i1667 = load i64, ptr %ty_i16, align 8, !dbg !73
  %call68 = call i64 @LLVMBuildSExt(i64 %builder65, i64 %val66, i64 %ty_i1667, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !73
  ret i64 %call68, !dbg !73

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !73

merge64:                                          ; preds = %else63
  %val69 = load i64, ptr %val, align 8, !dbg !71
  ret i64 %val69, !dbg !71

then76:                                           ; preds = %merge50
  %target_bits79 = load i64, ptr %target_bits, align 8, !dbg !71
  %gt80 = icmp sgt i64 %target_bits79, 16, !dbg !71
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !71
  %cond82 = trunc i64 %gt.i6481 to i1, !dbg !71
  br i1 %cond82, label %then83, label %else84, !dbg !71

else77:                                           ; preds = %merge50
  br label %merge78, !dbg !74

merge78:                                          ; preds = %else77
  %type_name102 = load ptr, ptr %type_name, align 8, !dbg !74
  %v.i64103 = ptrtoint ptr %type_name102 to i64, !dbg !74
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !74
  %call105 = call i1 @__typed_str_eq(ptr %a.ptr104, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !74
  %p.nat106 = zext i1 %call105 to i64, !dbg !74
  %cond107 = trunc i64 %p.nat106 to i1, !dbg !74
  br i1 %cond107, label %then108, label %else109, !dbg !74

then83:                                           ; preds = %then76
  %builder86 = load i64, ptr %builder, align 8, !dbg !75
  %val87 = load i64, ptr %val, align 8, !dbg !75
  %ty_i1688 = load i64, ptr %ty_i16, align 8, !dbg !75
  %call89 = call i64 @LLVMBuildTrunc(i64 %builder86, i64 %val87, i64 %ty_i1688, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !75
  ret i64 %call89, !dbg !75

else84:                                           ; preds = %then76
  br label %merge85, !dbg !75

merge85:                                          ; preds = %else84
  %target_bits90 = load i64, ptr %target_bits, align 8, !dbg !75
  %lt91 = icmp slt i64 %target_bits90, 16, !dbg !75
  %lt.i6492 = zext i1 %lt91 to i64, !dbg !75
  %cond93 = trunc i64 %lt.i6492 to i1, !dbg !75
  br i1 %cond93, label %then94, label %else95, !dbg !75

then94:                                           ; preds = %merge85
  %builder97 = load i64, ptr %builder, align 8, !dbg !76
  %val98 = load i64, ptr %val, align 8, !dbg !76
  %ty_i1699 = load i64, ptr %ty_i16, align 8, !dbg !76
  %call100 = call i64 @LLVMBuildZExt(i64 %builder97, i64 %val98, i64 %ty_i1699, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !76
  ret i64 %call100, !dbg !76

else95:                                           ; preds = %merge85
  br label %merge96, !dbg !76

merge96:                                          ; preds = %else95
  %val101 = load i64, ptr %val, align 8, !dbg !74
  ret i64 %val101, !dbg !74

then108:                                          ; preds = %merge78
  %target_bits111 = load i64, ptr %target_bits, align 8, !dbg !74
  %gt112 = icmp sgt i64 %target_bits111, 32, !dbg !74
  %gt.i64113 = zext i1 %gt112 to i64, !dbg !74
  %cond114 = trunc i64 %gt.i64113 to i1, !dbg !74
  br i1 %cond114, label %then115, label %else116, !dbg !74

else109:                                          ; preds = %merge78
  br label %merge110, !dbg !77

merge110:                                         ; preds = %else109
  %type_name134 = load ptr, ptr %type_name, align 8, !dbg !77
  %v.i64135 = ptrtoint ptr %type_name134 to i64, !dbg !77
  %a.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !77
  %call137 = call i1 @__typed_str_eq(ptr %a.ptr136, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !77
  %p.nat138 = zext i1 %call137 to i64, !dbg !77
  %cond139 = trunc i64 %p.nat138 to i1, !dbg !77
  br i1 %cond139, label %then140, label %else141, !dbg !77

then115:                                          ; preds = %then108
  %builder118 = load i64, ptr %builder, align 8, !dbg !78
  %val119 = load i64, ptr %val, align 8, !dbg !78
  %ty_i32120 = load i64, ptr %ty_i32, align 8, !dbg !78
  %call121 = call i64 @LLVMBuildTrunc(i64 %builder118, i64 %val119, i64 %ty_i32120, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !78
  ret i64 %call121, !dbg !78

else116:                                          ; preds = %then108
  br label %merge117, !dbg !78

merge117:                                         ; preds = %else116
  %target_bits122 = load i64, ptr %target_bits, align 8, !dbg !78
  %lt123 = icmp slt i64 %target_bits122, 32, !dbg !78
  %lt.i64124 = zext i1 %lt123 to i64, !dbg !78
  %cond125 = trunc i64 %lt.i64124 to i1, !dbg !78
  br i1 %cond125, label %then126, label %else127, !dbg !78

then126:                                          ; preds = %merge117
  %builder129 = load i64, ptr %builder, align 8, !dbg !79
  %val130 = load i64, ptr %val, align 8, !dbg !79
  %ty_i32131 = load i64, ptr %ty_i32, align 8, !dbg !79
  %call132 = call i64 @LLVMBuildSExt(i64 %builder129, i64 %val130, i64 %ty_i32131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !79
  ret i64 %call132, !dbg !79

else127:                                          ; preds = %merge117
  br label %merge128, !dbg !79

merge128:                                         ; preds = %else127
  %val133 = load i64, ptr %val, align 8, !dbg !77
  ret i64 %val133, !dbg !77

then140:                                          ; preds = %merge110
  %target_bits143 = load i64, ptr %target_bits, align 8, !dbg !77
  %gt144 = icmp sgt i64 %target_bits143, 32, !dbg !77
  %gt.i64145 = zext i1 %gt144 to i64, !dbg !77
  %cond146 = trunc i64 %gt.i64145 to i1, !dbg !77
  br i1 %cond146, label %then147, label %else148, !dbg !77

else141:                                          ; preds = %merge110
  br label %merge142, !dbg !80

merge142:                                         ; preds = %else141
  %type_name166 = load ptr, ptr %type_name, align 8, !dbg !80
  %v.i64167 = ptrtoint ptr %type_name166 to i64, !dbg !80
  %a.ptr168 = inttoptr i64 %v.i64167 to ptr, !dbg !80
  %call169 = call i1 @__typed_str_eq(ptr %a.ptr168, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %p.nat170 = zext i1 %call169 to i64, !dbg !80
  %cond171 = trunc i64 %p.nat170 to i1, !dbg !80
  br i1 %cond171, label %then172, label %else173, !dbg !80

then147:                                          ; preds = %then140
  %builder150 = load i64, ptr %builder, align 8, !dbg !81
  %val151 = load i64, ptr %val, align 8, !dbg !81
  %ty_i32152 = load i64, ptr %ty_i32, align 8, !dbg !81
  %call153 = call i64 @LLVMBuildTrunc(i64 %builder150, i64 %val151, i64 %ty_i32152, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !81
  ret i64 %call153, !dbg !81

else148:                                          ; preds = %then140
  br label %merge149, !dbg !81

merge149:                                         ; preds = %else148
  %target_bits154 = load i64, ptr %target_bits, align 8, !dbg !81
  %lt155 = icmp slt i64 %target_bits154, 32, !dbg !81
  %lt.i64156 = zext i1 %lt155 to i64, !dbg !81
  %cond157 = trunc i64 %lt.i64156 to i1, !dbg !81
  br i1 %cond157, label %then158, label %else159, !dbg !81

then158:                                          ; preds = %merge149
  %builder161 = load i64, ptr %builder, align 8, !dbg !82
  %val162 = load i64, ptr %val, align 8, !dbg !82
  %ty_i32163 = load i64, ptr %ty_i32, align 8, !dbg !82
  %call164 = call i64 @LLVMBuildZExt(i64 %builder161, i64 %val162, i64 %ty_i32163, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !82
  ret i64 %call164, !dbg !82

else159:                                          ; preds = %merge149
  br label %merge160, !dbg !82

merge160:                                         ; preds = %else159
  %val165 = load i64, ptr %val, align 8, !dbg !80
  ret i64 %val165, !dbg !80

then172:                                          ; preds = %merge142
  %target_bits175 = load i64, ptr %target_bits, align 8, !dbg !80
  %lt176 = icmp slt i64 %target_bits175, 64, !dbg !80
  %lt.i64177 = zext i1 %lt176 to i64, !dbg !80
  %cond178 = trunc i64 %lt.i64177 to i1, !dbg !80
  br i1 %cond178, label %then179, label %else180, !dbg !80

else173:                                          ; preds = %merge142
  br label %merge174, !dbg !83

merge174:                                         ; preds = %else173
  %type_name187 = load ptr, ptr %type_name, align 8, !dbg !83
  %v.i64188 = ptrtoint ptr %type_name187 to i64, !dbg !83
  %a.ptr189 = inttoptr i64 %v.i64188 to ptr, !dbg !83
  %call190 = call i1 @__typed_str_eq(ptr %a.ptr189, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !83
  %p.nat191 = zext i1 %call190 to i64, !dbg !83
  %cond192 = trunc i64 %p.nat191 to i1, !dbg !83
  br i1 %cond192, label %then193, label %else194, !dbg !83

then179:                                          ; preds = %then172
  %builder182 = load i64, ptr %builder, align 8, !dbg !84
  %val183 = load i64, ptr %val, align 8, !dbg !84
  %ty_i64184 = load i64, ptr %ty_i64, align 8, !dbg !84
  %call185 = call i64 @LLVMBuildSExt(i64 %builder182, i64 %val183, i64 %ty_i64184, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !84
  ret i64 %call185, !dbg !84

else180:                                          ; preds = %then172
  br label %merge181, !dbg !84

merge181:                                         ; preds = %else180
  %val186 = load i64, ptr %val, align 8, !dbg !83
  ret i64 %val186, !dbg !83

then193:                                          ; preds = %merge174
  %target_bits196 = load i64, ptr %target_bits, align 8, !dbg !83
  %lt197 = icmp slt i64 %target_bits196, 64, !dbg !83
  %lt.i64198 = zext i1 %lt197 to i64, !dbg !83
  %cond199 = trunc i64 %lt.i64198 to i1, !dbg !83
  br i1 %cond199, label %then200, label %else201, !dbg !83

else194:                                          ; preds = %merge174
  br label %merge195, !dbg !85

merge195:                                         ; preds = %else194
  %type_name208 = load ptr, ptr %type_name, align 8, !dbg !85
  %v.i64209 = ptrtoint ptr %type_name208 to i64, !dbg !85
  %a.ptr210 = inttoptr i64 %v.i64209 to ptr, !dbg !85
  %call211 = call i1 @__typed_str_eq(ptr %a.ptr210, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !85
  %p.nat212 = zext i1 %call211 to i64, !dbg !85
  %cond213 = trunc i64 %p.nat212 to i1, !dbg !85
  br i1 %cond213, label %then214, label %else215, !dbg !85

then200:                                          ; preds = %then193
  %builder203 = load i64, ptr %builder, align 8, !dbg !86
  %val204 = load i64, ptr %val, align 8, !dbg !86
  %ty_i64205 = load i64, ptr %ty_i64, align 8, !dbg !86
  %call206 = call i64 @LLVMBuildZExt(i64 %builder203, i64 %val204, i64 %ty_i64205, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !86
  ret i64 %call206, !dbg !86

else201:                                          ; preds = %then193
  br label %merge202, !dbg !86

merge202:                                         ; preds = %else201
  %val207 = load i64, ptr %val, align 8, !dbg !85
  ret i64 %val207, !dbg !85

then214:                                          ; preds = %merge195
  %builder217 = load i64, ptr %builder, align 8, !dbg !87
  %val218 = load i64, ptr %val, align 8, !dbg !87
  %ty_f64219 = load i64, ptr %ty_f64, align 8, !dbg !87
  %call220 = call i64 @LLVMBuildBitCast(i64 %builder217, i64 %val218, i64 %ty_f64219, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !87
  ret i64 %call220, !dbg !87

else215:                                          ; preds = %merge195
  br label %merge216, !dbg !87

merge216:                                         ; preds = %else215
  %type_name221 = load ptr, ptr %type_name, align 8, !dbg !87
  %v.i64222 = ptrtoint ptr %type_name221 to i64, !dbg !87
  %a.ptr223 = inttoptr i64 %v.i64222 to ptr, !dbg !87
  %call224 = call i1 @is_ptr_type(ptr %a.ptr223), !dbg !87
  %p.nat225 = zext i1 %call224 to i64, !dbg !87
  %cond226 = trunc i64 %p.nat225 to i1, !dbg !87
  br i1 %cond226, label %then227, label %else228, !dbg !87

then227:                                          ; preds = %merge216
  %builder230 = load i64, ptr %builder, align 8, !dbg !88
  %val231 = load i64, ptr %val, align 8, !dbg !88
  %ty_ptr232 = load i64, ptr %ty_ptr, align 8, !dbg !88
  %call233 = call i64 @LLVMBuildIntToPtr(i64 %builder230, i64 %val231, i64 %ty_ptr232, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !88
  ret i64 %call233, !dbg !88

else228:                                          ; preds = %merge216
  br label %merge229, !dbg !88

merge229:                                         ; preds = %else228
  %val234 = load i64, ptr %val, align 8, !dbg !31
  ret i64 %val234, !dbg !31
}

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

define internal void @register_rt1(ptr %0, ptr %1, i64 %2, i64 %3, ptr %4) !dbg !89 {
entry:
  %ctx = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %ctx, align 8, !dbg !42
  %name = alloca ptr, align 8, !dbg !42
  store ptr %1, ptr %name, align 8, !dbg !42
  %ret_ty = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %ret_ty, align 8, !dbg !42
  %p0 = alloca i64, align 8, !dbg !42
  store i64 %3, ptr %p0, align 8, !dbg !42
  %ret_name = alloca ptr, align 8, !dbg !42
  store ptr %4, ptr %ret_name, align 8, !dbg !42
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !42
  %name2 = load ptr, ptr %name, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !42
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !42
  %ne = icmp ne i64 %call, 0, !dbg !42
  %ne.i64 = zext i1 %ne to i64, !dbg !42
  %cond = trunc i64 %ne.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret void, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !94
  %call3 = call i64 @List.new(), !dbg !94
  store i64 %call3, ptr %params, align 8, !dbg !94
    #dbg_declare(ptr %params, !91, !DIExpression(), !95)
  %params4 = load i64, ptr %params, align 8, !dbg !94
  %p05 = load i64, ptr %p0, align 8, !dbg !94
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !94
  %ret_ty7 = load i64, ptr %ret_ty, align 8, !dbg !96
  %params8 = load i64, ptr %params, align 8, !dbg !96
  %call9 = call i64 @vela_make_fn_type_typed(i64 %ret_ty7, i64 %params8, i64 0), !dbg !96
  %fn_ty = alloca i64, align 8, !dbg !96
  store i64 %call9, ptr %fn_ty, align 8, !dbg !96
    #dbg_declare(ptr %fn_ty, !92, !DIExpression(), !97)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !96
  %name11 = load ptr, ptr %name, align 8, !dbg !96
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !96
  %call13 = call i64 @CodegenCtx.register_fn_type(i64 %ctx10, i64 %v.i6412, i64 %call9), !dbg !96
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !96
  %name15 = load ptr, ptr %name, align 8, !dbg !96
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !96
  %ret_name17 = load ptr, ptr %ret_name, align 8, !dbg !96
  %v.i6418 = ptrtoint ptr %ret_name17 to i64, !dbg !96
  %call19 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx14, i64 %v.i6416, i64 %v.i6418), !dbg !96
  ret void, !dbg !96
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

define internal void @register_rt2(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, ptr %5) !dbg !98 {
entry:
  %ctx = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %ctx, align 8, !dbg !96
  %name = alloca ptr, align 8, !dbg !96
  store ptr %1, ptr %name, align 8, !dbg !96
  %ret_ty = alloca i64, align 8, !dbg !96
  store i64 %2, ptr %ret_ty, align 8, !dbg !96
  %p0 = alloca i64, align 8, !dbg !96
  store i64 %3, ptr %p0, align 8, !dbg !96
  %p1 = alloca i64, align 8, !dbg !96
  store i64 %4, ptr %p1, align 8, !dbg !96
  %ret_name = alloca ptr, align 8, !dbg !96
  store ptr %5, ptr %ret_name, align 8, !dbg !96
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !96
  %name2 = load ptr, ptr %name, align 8, !dbg !96
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !96
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !96
  %ne = icmp ne i64 %call, 0, !dbg !96
  %ne.i64 = zext i1 %ne to i64, !dbg !96
  %cond = trunc i64 %ne.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret void, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !103
  %call3 = call i64 @List.new(), !dbg !103
  store i64 %call3, ptr %params, align 8, !dbg !103
    #dbg_declare(ptr %params, !100, !DIExpression(), !104)
  %params4 = load i64, ptr %params, align 8, !dbg !103
  %p05 = load i64, ptr %p0, align 8, !dbg !103
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !103
  %params7 = load i64, ptr %params, align 8, !dbg !103
  %p18 = load i64, ptr %p1, align 8, !dbg !103
  %call9 = call i64 @List.push(i64 %params7, i64 %p18), !dbg !103
  %ret_ty10 = load i64, ptr %ret_ty, align 8, !dbg !105
  %params11 = load i64, ptr %params, align 8, !dbg !105
  %call12 = call i64 @vela_make_fn_type_typed(i64 %ret_ty10, i64 %params11, i64 0), !dbg !105
  %fn_ty = alloca i64, align 8, !dbg !105
  store i64 %call12, ptr %fn_ty, align 8, !dbg !105
    #dbg_declare(ptr %fn_ty, !101, !DIExpression(), !106)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !105
  %name14 = load ptr, ptr %name, align 8, !dbg !105
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !105
  %call16 = call i64 @CodegenCtx.register_fn_type(i64 %ctx13, i64 %v.i6415, i64 %call12), !dbg !105
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !105
  %name18 = load ptr, ptr %name, align 8, !dbg !105
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !105
  %ret_name20 = load ptr, ptr %ret_name, align 8, !dbg !105
  %v.i6421 = ptrtoint ptr %ret_name20 to i64, !dbg !105
  %call22 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx17, i64 %v.i6419, i64 %v.i6421), !dbg !105
  ret void, !dbg !105
}

define internal void @register_rt3(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i64 %5, ptr %6) !dbg !107 {
entry:
  %ctx = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %ctx, align 8, !dbg !105
  %name = alloca ptr, align 8, !dbg !105
  store ptr %1, ptr %name, align 8, !dbg !105
  %ret_ty = alloca i64, align 8, !dbg !105
  store i64 %2, ptr %ret_ty, align 8, !dbg !105
  %p0 = alloca i64, align 8, !dbg !105
  store i64 %3, ptr %p0, align 8, !dbg !105
  %p1 = alloca i64, align 8, !dbg !105
  store i64 %4, ptr %p1, align 8, !dbg !105
  %p2 = alloca i64, align 8, !dbg !105
  store i64 %5, ptr %p2, align 8, !dbg !105
  %ret_name = alloca ptr, align 8, !dbg !105
  store ptr %6, ptr %ret_name, align 8, !dbg !105
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !105
  %name2 = load ptr, ptr %name, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !105
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !105
  %ne = icmp ne i64 %call, 0, !dbg !105
  %ne.i64 = zext i1 %ne to i64, !dbg !105
  %cond = trunc i64 %ne.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret void, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !112
  %call3 = call i64 @List.new(), !dbg !112
  store i64 %call3, ptr %params, align 8, !dbg !112
    #dbg_declare(ptr %params, !109, !DIExpression(), !113)
  %params4 = load i64, ptr %params, align 8, !dbg !112
  %p05 = load i64, ptr %p0, align 8, !dbg !112
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !112
  %params7 = load i64, ptr %params, align 8, !dbg !112
  %p18 = load i64, ptr %p1, align 8, !dbg !112
  %call9 = call i64 @List.push(i64 %params7, i64 %p18), !dbg !112
  %params10 = load i64, ptr %params, align 8, !dbg !112
  %p211 = load i64, ptr %p2, align 8, !dbg !112
  %call12 = call i64 @List.push(i64 %params10, i64 %p211), !dbg !112
  %ret_ty13 = load i64, ptr %ret_ty, align 8, !dbg !114
  %params14 = load i64, ptr %params, align 8, !dbg !114
  %call15 = call i64 @vela_make_fn_type_typed(i64 %ret_ty13, i64 %params14, i64 0), !dbg !114
  %fn_ty = alloca i64, align 8, !dbg !114
  store i64 %call15, ptr %fn_ty, align 8, !dbg !114
    #dbg_declare(ptr %fn_ty, !110, !DIExpression(), !115)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !114
  %name17 = load ptr, ptr %name, align 8, !dbg !114
  %v.i6418 = ptrtoint ptr %name17 to i64, !dbg !114
  %call19 = call i64 @CodegenCtx.register_fn_type(i64 %ctx16, i64 %v.i6418, i64 %call15), !dbg !114
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !114
  %name21 = load ptr, ptr %name, align 8, !dbg !114
  %v.i6422 = ptrtoint ptr %name21 to i64, !dbg !114
  %ret_name23 = load ptr, ptr %ret_name, align 8, !dbg !114
  %v.i6424 = ptrtoint ptr %ret_name23 to i64, !dbg !114
  %call25 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx20, i64 %v.i6422, i64 %v.i6424), !dbg !114
  ret void, !dbg !114
}

define void @register_runtime_typed_fns(ptr %0) !dbg !116 {
entry:
  %ctx = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %ctx, align 8, !dbg !114
  %call = call i64 @abi_is_typed(), !dbg !114
  %eq = icmp eq i64 %call, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  ret void, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !117
  %call3 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !117
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr = inttoptr i64 %ctx4 to ptr, !dbg !117
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !117
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !117
  %call7 = call i64 @codegen_target_ty_size(ptr %a.ptr6), !dbg !117
  %a.ptr8 = inttoptr i64 %ctx1 to ptr, !dbg !117
  call void @register_rt2(ptr %a.ptr8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), i64 %call3, i64 %fget, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !117
  %fget12 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr11), !dbg !117
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !117
  %fget15 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr14), !dbg !117
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !117
  %call18 = call i64 @codegen_target_ty_size(ptr %a.ptr17), !dbg !117
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !117
  %call21 = call i64 @codegen_target_ty_size(ptr %a.ptr20), !dbg !117
  %a.ptr22 = inttoptr i64 %ctx9 to ptr, !dbg !117
  call void @register_rt3(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), i64 %fget12, i64 %fget15, i64 %call18, i64 %call21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !117
  %call26 = call i64 @codegen_target_ty_size(ptr %a.ptr25), !dbg !117
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !117
  %fget29 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr28), !dbg !117
  %a.ptr30 = inttoptr i64 %ctx23 to ptr, !dbg !117
  call void @register_rt1(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), i64 %call26, i64 %fget29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !117
  %call34 = call i64 @codegen_target_ty_size(ptr %a.ptr33), !dbg !117
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !117
  %fget37 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr36), !dbg !117
  %a.ptr38 = inttoptr i64 %ctx31 to ptr, !dbg !117
  call void @register_rt1(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), i64 %call34, i64 %fget37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !117
  %call42 = call i64 @codegen_target_ty_size(ptr %a.ptr41), !dbg !117
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !117
  %fget45 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr44), !dbg !117
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !117
  %fget48 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr47), !dbg !117
  %a.ptr49 = inttoptr i64 %ctx39 to ptr, !dbg !117
  call void @register_rt2(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), i64 %call42, i64 %fget45, i64 %fget48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !117
  %call53 = call i64 @codegen_target_ty_size(ptr %a.ptr52), !dbg !117
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !117
  %fget56 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr55), !dbg !117
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !117
  %fget59 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr58), !dbg !117
  %a.ptr60 = inttoptr i64 %ctx50 to ptr, !dbg !117
  call void @register_rt2(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), i64 %call53, i64 %fget56, i64 %fget59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !117
  %fget64 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr63), !dbg !117
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !117
  %fget67 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr66), !dbg !117
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !117
  %fget70 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr69), !dbg !117
  %a.ptr71 = inttoptr i64 %ctx61 to ptr, !dbg !117
  call void @register_rt2(ptr %a.ptr71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), i64 %fget64, i64 %fget67, i64 %fget70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !117
  %call75 = call i64 @codegen_target_ty_size(ptr %a.ptr74), !dbg !117
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !117
  %fget78 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr77), !dbg !117
  %a.ptr79 = inttoptr i64 %ctx72 to ptr, !dbg !117
  call void @register_rt1(ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), i64 %call75, i64 %fget78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !117
  %fget83 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr82), !dbg !117
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !117
  %call86 = call i64 @codegen_target_ty_size(ptr %a.ptr85), !dbg !117
  %a.ptr87 = inttoptr i64 %ctx80 to ptr, !dbg !117
  call void @register_rt1(ptr %a.ptr87, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), i64 %fget83, i64 %call86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !117
  %fget91 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr90), !dbg !117
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !117
  %fget94 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr93), !dbg !117
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !117
  %call97 = call i64 @codegen_target_ty_size(ptr %a.ptr96), !dbg !117
  %a.ptr98 = inttoptr i64 %ctx88 to ptr, !dbg !117
  call void @register_rt2(ptr %a.ptr98, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), i64 %fget91, i64 %fget94, i64 %call97, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr101 = inttoptr i64 %ctx100 to ptr, !dbg !117
  %call102 = call i64 @codegen_target_ty_size(ptr %a.ptr101), !dbg !117
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !117
  %fget105 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr104), !dbg !117
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !117
  %fget108 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr107), !dbg !117
  %a.ptr109 = inttoptr i64 %ctx99 to ptr, !dbg !117
  call void @register_rt2(ptr %a.ptr109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr), i64 %call102, i64 %fget105, i64 %fget108, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !117
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !117
  %call113 = call i64 @codegen_target_ty_size(ptr %a.ptr112), !dbg !117
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !117
  %fget116 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr115), !dbg !117
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !117
  %fget119 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr118), !dbg !117
  %a.ptr120 = inttoptr i64 %ctx110 to ptr, !dbg !117
  call void @register_rt2(ptr %a.ptr120, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), i64 %call113, i64 %fget116, i64 %fget119, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr)), !dbg !117
  ret void, !dbg !117
}

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/typed_abi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__typed_str_eq", linkageName: "__typed_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 22, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "typed_param_to_i64", linkageName: "typed_param_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 35, column: 9, scope: !6)
!8 = !DILocation(line: 39, column: 9, scope: !6)
!9 = !DILocation(line: 42, column: 9, scope: !6)
!10 = !DILocation(line: 48, column: 9, scope: !6)
!11 = !DILocation(line: 46, column: 31, scope: !6)
!12 = !DILocation(line: 47, column: 31, scope: !6)
!13 = !DILocation(line: 53, column: 9, scope: !6)
!14 = !DILocation(line: 51, column: 31, scope: !6)
!15 = !DILocation(line: 52, column: 31, scope: !6)
!16 = !DILocation(line: 59, column: 9, scope: !6)
!17 = !DILocation(line: 57, column: 31, scope: !6)
!18 = !DILocation(line: 58, column: 31, scope: !6)
!19 = !DILocation(line: 64, column: 9, scope: !6)
!20 = !DILocation(line: 62, column: 31, scope: !6)
!21 = !DILocation(line: 63, column: 31, scope: !6)
!22 = !DILocation(line: 69, column: 9, scope: !6)
!23 = !DILocation(line: 68, column: 31, scope: !6)
!24 = !DILocation(line: 73, column: 9, scope: !6)
!25 = !DILocation(line: 77, column: 9, scope: !6)
!26 = !DILocation(line: 79, column: 5, scope: !6)
!27 = distinct !DISubprogram(name: "is_ptr_type", linkageName: "is_ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "first", scope: !27, file: !1, line: 219, type: !30)
!30 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!31 = !DILocation(line: 203, column: 5, scope: !32)
!32 = distinct !DISubprogram(name: "i64_to_typed_arg", linkageName: "i64_to_typed_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 208, column: 41, scope: !27)
!34 = !DILocation(line: 209, column: 41, scope: !27)
!35 = !DILocation(line: 210, column: 41, scope: !27)
!36 = !DILocation(line: 211, column: 39, scope: !27)
!37 = !DILocation(line: 212, column: 38, scope: !27)
!38 = !DILocation(line: 215, column: 37, scope: !27)
!39 = !DILocation(line: 219, column: 9, scope: !27)
!40 = !DILocation(line: 219, scope: !27)
!41 = !DILocation(line: 220, column: 42, scope: !27)
!42 = !DILocation(line: 222, column: 5, scope: !27)
!43 = distinct !DISubprogram(name: "i64_to_typed_ret", linkageName: "i64_to_typed_ret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 88, column: 9, scope: !43)
!45 = !DILocation(line: 92, column: 9, scope: !43)
!46 = !DILocation(line: 98, column: 9, scope: !43)
!47 = !DILocation(line: 96, column: 31, scope: !43)
!48 = !DILocation(line: 97, column: 31, scope: !43)
!49 = !DILocation(line: 103, column: 9, scope: !43)
!50 = !DILocation(line: 101, column: 31, scope: !43)
!51 = !DILocation(line: 102, column: 31, scope: !43)
!52 = !DILocation(line: 109, column: 9, scope: !43)
!53 = !DILocation(line: 107, column: 31, scope: !43)
!54 = !DILocation(line: 108, column: 31, scope: !43)
!55 = !DILocation(line: 114, column: 9, scope: !43)
!56 = !DILocation(line: 112, column: 31, scope: !43)
!57 = !DILocation(line: 113, column: 31, scope: !43)
!58 = !DILocation(line: 119, column: 9, scope: !43)
!59 = !DILocation(line: 118, column: 31, scope: !43)
!60 = !DILocation(line: 123, column: 9, scope: !43)
!61 = !DILocation(line: 122, column: 31, scope: !43)
!62 = !DILocation(line: 127, column: 9, scope: !43)
!63 = !DILocation(line: 131, column: 9, scope: !43)
!64 = !DILocation(line: 133, column: 5, scope: !43)
!65 = distinct !DISubprogram(name: "typed_result_to_i64", linkageName: "typed_result_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 141, column: 9, scope: !65)
!67 = !DILocation(line: 145, column: 9, scope: !65)
!68 = !DILocation(line: 148, column: 5, scope: !65)
!69 = !DILocation(line: 158, column: 9, scope: !32)
!70 = !DILocation(line: 162, column: 9, scope: !32)
!71 = !DILocation(line: 168, column: 9, scope: !32)
!72 = !DILocation(line: 166, column: 31, scope: !32)
!73 = !DILocation(line: 167, column: 31, scope: !32)
!74 = !DILocation(line: 173, column: 9, scope: !32)
!75 = !DILocation(line: 171, column: 31, scope: !32)
!76 = !DILocation(line: 172, column: 31, scope: !32)
!77 = !DILocation(line: 179, column: 9, scope: !32)
!78 = !DILocation(line: 177, column: 31, scope: !32)
!79 = !DILocation(line: 178, column: 31, scope: !32)
!80 = !DILocation(line: 184, column: 9, scope: !32)
!81 = !DILocation(line: 182, column: 31, scope: !32)
!82 = !DILocation(line: 183, column: 31, scope: !32)
!83 = !DILocation(line: 189, column: 9, scope: !32)
!84 = !DILocation(line: 188, column: 31, scope: !32)
!85 = !DILocation(line: 193, column: 9, scope: !32)
!86 = !DILocation(line: 192, column: 31, scope: !32)
!87 = !DILocation(line: 197, column: 9, scope: !32)
!88 = !DILocation(line: 201, column: 9, scope: !32)
!89 = distinct !DISubprogram(name: "register_rt1", linkageName: "register_rt1", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92}
!91 = !DILocalVariable(name: "params", scope: !89, file: !1, line: 243, type: !30)
!92 = !DILocalVariable(name: "fn_ty", scope: !89, file: !1, line: 245, type: !30)
!93 = !DILocation(line: 242, column: 40, scope: !89)
!94 = !DILocation(line: 243, column: 5, scope: !89)
!95 = !DILocation(line: 243, scope: !89)
!96 = !DILocation(line: 245, column: 5, scope: !89)
!97 = !DILocation(line: 245, scope: !89)
!98 = distinct !DISubprogram(name: "register_rt2", linkageName: "register_rt2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100, !101}
!100 = !DILocalVariable(name: "params", scope: !98, file: !1, line: 253, type: !30)
!101 = !DILocalVariable(name: "fn_ty", scope: !98, file: !1, line: 256, type: !30)
!102 = !DILocation(line: 252, column: 40, scope: !98)
!103 = !DILocation(line: 253, column: 5, scope: !98)
!104 = !DILocation(line: 253, scope: !98)
!105 = !DILocation(line: 256, column: 5, scope: !98)
!106 = !DILocation(line: 256, scope: !98)
!107 = distinct !DISubprogram(name: "register_rt3", linkageName: "register_rt3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110}
!109 = !DILocalVariable(name: "params", scope: !107, file: !1, line: 264, type: !30)
!110 = !DILocalVariable(name: "fn_ty", scope: !107, file: !1, line: 268, type: !30)
!111 = !DILocation(line: 263, column: 40, scope: !107)
!112 = !DILocation(line: 264, column: 5, scope: !107)
!113 = !DILocation(line: 264, scope: !107)
!114 = !DILocation(line: 268, column: 5, scope: !107)
!115 = !DILocation(line: 268, scope: !107)
!116 = distinct !DISubprogram(name: "register_runtime_typed_fns", linkageName: "register_runtime_typed_fns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 275, column: 30, scope: !116)
