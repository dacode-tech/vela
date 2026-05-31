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
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.nat\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"r.i1\00" }>
@.vstr.30 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"r.i8\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.36 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.41 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.49 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.53 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.f64\00" }>
@.vstr.54 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i1\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.61 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i8\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.64 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.67 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.68 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.70 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.71 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.73 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.74 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.76 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i64\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i64\00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.80 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.82 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.f64\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.ld\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.85 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.87 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.88 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.89 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.90 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.91 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.92 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.93 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.94 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.96 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"is_empty\00" }>
@.vstr.97 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.98 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"eq\00" }>
@.vstr.99 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.100 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.101 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.102 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_string_concat\00" }>
@.vstr.103 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.104 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlen\00" }>
@.vstr.105 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.106 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_i64_to_string\00" }>
@.vstr.107 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.108 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_string_from_ptr_len\00" }>
@.vstr.109 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.110 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_eq_str\00" }>
@.vstr.111 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.112 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_ne_str\00" }>
@.vstr.113 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMBuildBitCast(i64, i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @vela_is_addressable(i64)

declare i64 @str_eq(i64, i64)

declare i64 @abi_is_typed()

define internal i64 @__typed_str_eq(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @str_eq(i64 %a1, i64 %b2), !dbg !5
  %ne = icmp ne i64 %call, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  ret i64 %ne.i64, !dbg !5
}

declare i64 @codegen_target_ty_size(i64)

define i64 @typed_param_to_i64(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !10 {
entry:
  %builder = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %builder, align 8, !dbg !5
  %val = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %val, align 8, !dbg !5
  %type_name = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %type_name, align 8, !dbg !5
  %ty_native = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %ty_native, align 8, !dbg !5
  %ty_ptr = alloca i64, align 8, !dbg !5
  store i64 %4, ptr %ty_ptr, align 8, !dbg !5
  %target_bits = alloca i64, align 8, !dbg !5
  store i64 %5, ptr %target_bits, align 8, !dbg !5
  %type_name1 = load i64, ptr %type_name, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__typed_str_eq(i64 %type_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !5
  %or.l = trunc i64 %call to i1, !dbg !5
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !5

or.rhs:                                           ; preds = %entry
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !5, !tbaa !6
  %call3 = call i64 @__typed_str_eq(i64 %type_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !5
  br label %or.merge, !dbg !5

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !5
  %cond = trunc i64 %or to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %or.merge
  %builder4 = load i64, ptr %builder, align 8, !dbg !11, !tbaa !6
  %val5 = load i64, ptr %val, align 8, !dbg !11, !tbaa !6
  %ty_native6 = load i64, ptr %ty_native, align 8, !dbg !11, !tbaa !6
  %call7 = call i64 @LLVMBuildZExt(i64 %builder4, i64 %val5, i64 %ty_native6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !11
  ret i64 %call7, !dbg !11

else:                                             ; preds = %or.merge
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !11, !tbaa !6
  %call9 = call i64 @__typed_str_eq(i64 %type_name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  %cond10 = trunc i64 %call9 to i1, !dbg !11
  br i1 %cond10, label %then11, label %else12, !dbg !11

then11:                                           ; preds = %merge
  %builder14 = load i64, ptr %builder, align 8, !dbg !12, !tbaa !6
  %val15 = load i64, ptr %val, align 8, !dbg !12, !tbaa !6
  %ty_native16 = load i64, ptr %ty_native, align 8, !dbg !12, !tbaa !6
  %call17 = call i64 @LLVMBuildSExt(i64 %builder14, i64 %val15, i64 %ty_native16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !12
  ret i64 %call17, !dbg !12

else12:                                           ; preds = %merge
  br label %merge13, !dbg !12

merge13:                                          ; preds = %else12
  %type_name18 = load i64, ptr %type_name, align 8, !dbg !12, !tbaa !6
  %call19 = call i64 @__typed_str_eq(i64 %type_name18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !12
  %or.l20 = trunc i64 %call19 to i1, !dbg !12
  br i1 %or.l20, label %or.merge22, label %or.rhs21, !dbg !12

or.rhs21:                                         ; preds = %merge13
  %type_name23 = load i64, ptr %type_name, align 8, !dbg !12, !tbaa !6
  %call24 = call i64 @__typed_str_eq(i64 %type_name23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !12
  br label %or.merge22, !dbg !12

or.merge22:                                       ; preds = %or.rhs21, %merge13
  %or25 = phi i64 [ 1, %merge13 ], [ %call24, %or.rhs21 ], !dbg !12
  %cond26 = trunc i64 %or25 to i1, !dbg !12
  br i1 %cond26, label %then27, label %else28, !dbg !12

then27:                                           ; preds = %or.merge22
  %builder30 = load i64, ptr %builder, align 8, !dbg !13, !tbaa !6
  %val31 = load i64, ptr %val, align 8, !dbg !13, !tbaa !6
  %ty_native32 = load i64, ptr %ty_native, align 8, !dbg !13, !tbaa !6
  %call33 = call i64 @LLVMBuildZExt(i64 %builder30, i64 %val31, i64 %ty_native32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !13
  ret i64 %call33, !dbg !13

else28:                                           ; preds = %or.merge22
  br label %merge29, !dbg !13

merge29:                                          ; preds = %else28
  %type_name34 = load i64, ptr %type_name, align 8, !dbg !13, !tbaa !6
  %call35 = call i64 @__typed_str_eq(i64 %type_name34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !13
  %cond36 = trunc i64 %call35 to i1, !dbg !13
  br i1 %cond36, label %then37, label %else38, !dbg !13

then37:                                           ; preds = %merge29
  %target_bits40 = load i64, ptr %target_bits, align 8, !dbg !13, !tbaa !6
  %gt = icmp sgt i64 %target_bits40, 16, !dbg !13
  %gt.i64 = zext i1 %gt to i64, !dbg !13
  %cond41 = trunc i64 %gt.i64 to i1, !dbg !13
  br i1 %cond41, label %then42, label %else43, !dbg !13

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !14

merge39:                                          ; preds = %else38
  %type_name59 = load i64, ptr %type_name, align 8, !dbg !14, !tbaa !6
  %call60 = call i64 @__typed_str_eq(i64 %type_name59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !14
  %cond61 = trunc i64 %call60 to i1, !dbg !14
  br i1 %cond61, label %then62, label %else63, !dbg !14

then42:                                           ; preds = %then37
  %builder45 = load i64, ptr %builder, align 8, !dbg !15, !tbaa !6
  %val46 = load i64, ptr %val, align 8, !dbg !15, !tbaa !6
  %ty_native47 = load i64, ptr %ty_native, align 8, !dbg !15, !tbaa !6
  %call48 = call i64 @LLVMBuildSExt(i64 %builder45, i64 %val46, i64 %ty_native47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !15
  ret i64 %call48, !dbg !15

else43:                                           ; preds = %then37
  br label %merge44, !dbg !15

merge44:                                          ; preds = %else43
  %target_bits49 = load i64, ptr %target_bits, align 8, !dbg !15, !tbaa !6
  %lt = icmp slt i64 %target_bits49, 16, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond50 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond50, label %then51, label %else52, !dbg !15

then51:                                           ; preds = %merge44
  %builder54 = load i64, ptr %builder, align 8, !dbg !16, !tbaa !6
  %val55 = load i64, ptr %val, align 8, !dbg !16, !tbaa !6
  %ty_native56 = load i64, ptr %ty_native, align 8, !dbg !16, !tbaa !6
  %call57 = call i64 @LLVMBuildTrunc(i64 %builder54, i64 %val55, i64 %ty_native56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !16
  ret i64 %call57, !dbg !16

else52:                                           ; preds = %merge44
  br label %merge53, !dbg !16

merge53:                                          ; preds = %else52
  %val58 = load i64, ptr %val, align 8, !dbg !14, !tbaa !6
  ret i64 %val58, !dbg !14

then62:                                           ; preds = %merge39
  %target_bits65 = load i64, ptr %target_bits, align 8, !dbg !14, !tbaa !6
  %gt66 = icmp sgt i64 %target_bits65, 16, !dbg !14
  %gt.i6467 = zext i1 %gt66 to i64, !dbg !14
  %cond68 = trunc i64 %gt.i6467 to i1, !dbg !14
  br i1 %cond68, label %then69, label %else70, !dbg !14

else63:                                           ; preds = %merge39
  br label %merge64, !dbg !17

merge64:                                          ; preds = %else63
  %type_name88 = load i64, ptr %type_name, align 8, !dbg !17, !tbaa !6
  %call89 = call i64 @__typed_str_eq(i64 %type_name88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !17
  %cond90 = trunc i64 %call89 to i1, !dbg !17
  br i1 %cond90, label %then91, label %else92, !dbg !17

then69:                                           ; preds = %then62
  %builder72 = load i64, ptr %builder, align 8, !dbg !18, !tbaa !6
  %val73 = load i64, ptr %val, align 8, !dbg !18, !tbaa !6
  %ty_native74 = load i64, ptr %ty_native, align 8, !dbg !18, !tbaa !6
  %call75 = call i64 @LLVMBuildZExt(i64 %builder72, i64 %val73, i64 %ty_native74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !18
  ret i64 %call75, !dbg !18

else70:                                           ; preds = %then62
  br label %merge71, !dbg !18

merge71:                                          ; preds = %else70
  %target_bits76 = load i64, ptr %target_bits, align 8, !dbg !18, !tbaa !6
  %lt77 = icmp slt i64 %target_bits76, 16, !dbg !18
  %lt.i6478 = zext i1 %lt77 to i64, !dbg !18
  %cond79 = trunc i64 %lt.i6478 to i1, !dbg !18
  br i1 %cond79, label %then80, label %else81, !dbg !18

then80:                                           ; preds = %merge71
  %builder83 = load i64, ptr %builder, align 8, !dbg !19, !tbaa !6
  %val84 = load i64, ptr %val, align 8, !dbg !19, !tbaa !6
  %ty_native85 = load i64, ptr %ty_native, align 8, !dbg !19, !tbaa !6
  %call86 = call i64 @LLVMBuildTrunc(i64 %builder83, i64 %val84, i64 %ty_native85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !19
  ret i64 %call86, !dbg !19

else81:                                           ; preds = %merge71
  br label %merge82, !dbg !19

merge82:                                          ; preds = %else81
  %val87 = load i64, ptr %val, align 8, !dbg !17, !tbaa !6
  ret i64 %val87, !dbg !17

then91:                                           ; preds = %merge64
  %target_bits94 = load i64, ptr %target_bits, align 8, !dbg !17, !tbaa !6
  %gt95 = icmp sgt i64 %target_bits94, 32, !dbg !17
  %gt.i6496 = zext i1 %gt95 to i64, !dbg !17
  %cond97 = trunc i64 %gt.i6496 to i1, !dbg !17
  br i1 %cond97, label %then98, label %else99, !dbg !17

else92:                                           ; preds = %merge64
  br label %merge93, !dbg !20

merge93:                                          ; preds = %else92
  %type_name117 = load i64, ptr %type_name, align 8, !dbg !20, !tbaa !6
  %call118 = call i64 @__typed_str_eq(i64 %type_name117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !20
  %cond119 = trunc i64 %call118 to i1, !dbg !20
  br i1 %cond119, label %then120, label %else121, !dbg !20

then98:                                           ; preds = %then91
  %builder101 = load i64, ptr %builder, align 8, !dbg !21, !tbaa !6
  %val102 = load i64, ptr %val, align 8, !dbg !21, !tbaa !6
  %ty_native103 = load i64, ptr %ty_native, align 8, !dbg !21, !tbaa !6
  %call104 = call i64 @LLVMBuildSExt(i64 %builder101, i64 %val102, i64 %ty_native103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !21
  ret i64 %call104, !dbg !21

else99:                                           ; preds = %then91
  br label %merge100, !dbg !21

merge100:                                         ; preds = %else99
  %target_bits105 = load i64, ptr %target_bits, align 8, !dbg !21, !tbaa !6
  %lt106 = icmp slt i64 %target_bits105, 32, !dbg !21
  %lt.i64107 = zext i1 %lt106 to i64, !dbg !21
  %cond108 = trunc i64 %lt.i64107 to i1, !dbg !21
  br i1 %cond108, label %then109, label %else110, !dbg !21

then109:                                          ; preds = %merge100
  %builder112 = load i64, ptr %builder, align 8, !dbg !22, !tbaa !6
  %val113 = load i64, ptr %val, align 8, !dbg !22, !tbaa !6
  %ty_native114 = load i64, ptr %ty_native, align 8, !dbg !22, !tbaa !6
  %call115 = call i64 @LLVMBuildTrunc(i64 %builder112, i64 %val113, i64 %ty_native114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !22
  ret i64 %call115, !dbg !22

else110:                                          ; preds = %merge100
  br label %merge111, !dbg !22

merge111:                                         ; preds = %else110
  %val116 = load i64, ptr %val, align 8, !dbg !20, !tbaa !6
  ret i64 %val116, !dbg !20

then120:                                          ; preds = %merge93
  %target_bits123 = load i64, ptr %target_bits, align 8, !dbg !20, !tbaa !6
  %gt124 = icmp sgt i64 %target_bits123, 32, !dbg !20
  %gt.i64125 = zext i1 %gt124 to i64, !dbg !20
  %cond126 = trunc i64 %gt.i64125 to i1, !dbg !20
  br i1 %cond126, label %then127, label %else128, !dbg !20

else121:                                          ; preds = %merge93
  br label %merge122, !dbg !23

merge122:                                         ; preds = %else121
  %type_name146 = load i64, ptr %type_name, align 8, !dbg !23, !tbaa !6
  %call147 = call i64 @__typed_str_eq(i64 %type_name146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !23
  %or.l148 = trunc i64 %call147 to i1, !dbg !23
  br i1 %or.l148, label %or.merge150, label %or.rhs149, !dbg !23

then127:                                          ; preds = %then120
  %builder130 = load i64, ptr %builder, align 8, !dbg !24, !tbaa !6
  %val131 = load i64, ptr %val, align 8, !dbg !24, !tbaa !6
  %ty_native132 = load i64, ptr %ty_native, align 8, !dbg !24, !tbaa !6
  %call133 = call i64 @LLVMBuildZExt(i64 %builder130, i64 %val131, i64 %ty_native132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !24
  ret i64 %call133, !dbg !24

else128:                                          ; preds = %then120
  br label %merge129, !dbg !24

merge129:                                         ; preds = %else128
  %target_bits134 = load i64, ptr %target_bits, align 8, !dbg !24, !tbaa !6
  %lt135 = icmp slt i64 %target_bits134, 32, !dbg !24
  %lt.i64136 = zext i1 %lt135 to i64, !dbg !24
  %cond137 = trunc i64 %lt.i64136 to i1, !dbg !24
  br i1 %cond137, label %then138, label %else139, !dbg !24

then138:                                          ; preds = %merge129
  %builder141 = load i64, ptr %builder, align 8, !dbg !25, !tbaa !6
  %val142 = load i64, ptr %val, align 8, !dbg !25, !tbaa !6
  %ty_native143 = load i64, ptr %ty_native, align 8, !dbg !25, !tbaa !6
  %call144 = call i64 @LLVMBuildTrunc(i64 %builder141, i64 %val142, i64 %ty_native143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !25
  ret i64 %call144, !dbg !25

else139:                                          ; preds = %merge129
  br label %merge140, !dbg !25

merge140:                                         ; preds = %else139
  %val145 = load i64, ptr %val, align 8, !dbg !23, !tbaa !6
  ret i64 %val145, !dbg !23

or.rhs149:                                        ; preds = %merge122
  %type_name151 = load i64, ptr %type_name, align 8, !dbg !23, !tbaa !6
  %call152 = call i64 @__typed_str_eq(i64 %type_name151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !23
  br label %or.merge150, !dbg !23

or.merge150:                                      ; preds = %or.rhs149, %merge122
  %or153 = phi i64 [ 1, %merge122 ], [ %call152, %or.rhs149 ], !dbg !23
  %cond154 = trunc i64 %or153 to i1, !dbg !23
  br i1 %cond154, label %then155, label %else156, !dbg !23

then155:                                          ; preds = %or.merge150
  %target_bits158 = load i64, ptr %target_bits, align 8, !dbg !23, !tbaa !6
  %lt159 = icmp slt i64 %target_bits158, 64, !dbg !23
  %lt.i64160 = zext i1 %lt159 to i64, !dbg !23
  %cond161 = trunc i64 %lt.i64160 to i1, !dbg !23
  br i1 %cond161, label %then162, label %else163, !dbg !23

else156:                                          ; preds = %or.merge150
  br label %merge157, !dbg !26

merge157:                                         ; preds = %else156
  %type_name170 = load i64, ptr %type_name, align 8, !dbg !26, !tbaa !6
  %call171 = call i64 @__typed_str_eq(i64 %type_name170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !26
  %or.l172 = trunc i64 %call171 to i1, !dbg !26
  br i1 %or.l172, label %or.merge174, label %or.rhs173, !dbg !26

then162:                                          ; preds = %then155
  %builder165 = load i64, ptr %builder, align 8, !dbg !27, !tbaa !6
  %val166 = load i64, ptr %val, align 8, !dbg !27, !tbaa !6
  %ty_native167 = load i64, ptr %ty_native, align 8, !dbg !27, !tbaa !6
  %call168 = call i64 @LLVMBuildTrunc(i64 %builder165, i64 %val166, i64 %ty_native167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !27
  ret i64 %call168, !dbg !27

else163:                                          ; preds = %then155
  br label %merge164, !dbg !27

merge164:                                         ; preds = %else163
  %val169 = load i64, ptr %val, align 8, !dbg !26, !tbaa !6
  ret i64 %val169, !dbg !26

or.rhs173:                                        ; preds = %merge157
  %type_name175 = load i64, ptr %type_name, align 8, !dbg !26, !tbaa !6
  %call176 = call i64 @__typed_str_eq(i64 %type_name175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !26
  br label %or.merge174, !dbg !26

or.merge174:                                      ; preds = %or.rhs173, %merge157
  %or177 = phi i64 [ 1, %merge157 ], [ %call176, %or.rhs173 ], !dbg !26
  %cond178 = trunc i64 %or177 to i1, !dbg !26
  br i1 %cond178, label %then179, label %else180, !dbg !26

then179:                                          ; preds = %or.merge174
  %val182 = load i64, ptr %val, align 8, !dbg !28, !tbaa !6
  ret i64 %val182, !dbg !28

else180:                                          ; preds = %or.merge174
  br label %merge181, !dbg !28

merge181:                                         ; preds = %else180
  %type_name183 = load i64, ptr %type_name, align 8, !dbg !28, !tbaa !6
  %call184 = call i64 @__typed_str_eq(i64 %type_name183, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !28
  %cond185 = trunc i64 %call184 to i1, !dbg !28
  br i1 %cond185, label %then186, label %else187, !dbg !28

then186:                                          ; preds = %merge181
  %builder189 = load i64, ptr %builder, align 8, !dbg !29, !tbaa !6
  %val190 = load i64, ptr %val, align 8, !dbg !29, !tbaa !6
  %ty_native191 = load i64, ptr %ty_native, align 8, !dbg !29, !tbaa !6
  %call192 = call i64 @LLVMBuildBitCast(i64 %builder189, i64 %val190, i64 %ty_native191, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !29
  ret i64 %call192, !dbg !29

else187:                                          ; preds = %merge181
  br label %merge188, !dbg !29

merge188:                                         ; preds = %else187
  %type_name193 = load i64, ptr %type_name, align 8, !dbg !29, !tbaa !6
  %call194 = call i64 @is_ptr_type(i64 %type_name193), !dbg !29
  %cond195 = trunc i64 %call194 to i1, !dbg !29
  br i1 %cond195, label %then196, label %else197, !dbg !29

then196:                                          ; preds = %merge188
  %val199 = load i64, ptr %val, align 8, !dbg !30, !tbaa !6
  ret i64 %val199, !dbg !30

else197:                                          ; preds = %merge188
  br label %merge198, !dbg !30

merge198:                                         ; preds = %else197
  %val200 = load i64, ptr %val, align 8, !dbg !31, !tbaa !6
  ret i64 %val200, !dbg !31
}

define i64 @is_ptr_type(i64 %0) !dbg !32 {
entry:
  %name = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %name, align 8, !dbg !36
  %name1 = load i64, ptr %name, align 8, !dbg !36, !tbaa !6
  %call = call i64 @__typed_str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !36
  %cond = trunc i64 %call to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i64 1, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !38, !tbaa !6
  %call3 = call i64 @__typed_str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !38
  %cond4 = trunc i64 %call3 to i1, !dbg !38
  br i1 %cond4, label %then5, label %else6, !dbg !38

then5:                                            ; preds = %merge
  ret i64 1, !dbg !39

else6:                                            ; preds = %merge
  br label %merge7, !dbg !39

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !39, !tbaa !6
  %call9 = call i64 @__typed_str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !39
  %cond10 = trunc i64 %call9 to i1, !dbg !39
  br i1 %cond10, label %then11, label %else12, !dbg !39

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !40

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !40

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !40, !tbaa !6
  %call15 = call i64 @__typed_str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !40
  %cond16 = trunc i64 %call15 to i1, !dbg !40
  br i1 %cond16, label %then17, label %else18, !dbg !40

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !41

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !41

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !41, !tbaa !6
  %call21 = call i64 @__typed_str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !41
  %cond22 = trunc i64 %call21 to i1, !dbg !41
  br i1 %cond22, label %then23, label %else24, !dbg !41

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !42

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !42

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !42, !tbaa !6
  %call27 = call i64 @strlen(i64 %name26), !dbg !42
  %gt = icmp sgt i64 %call27, 0, !dbg !42
  %gt.i64 = zext i1 %gt to i64, !dbg !42
  %cond28 = trunc i64 %gt.i64 to i1, !dbg !42
  br i1 %cond28, label %then29, label %else30, !dbg !42

then29:                                           ; preds = %merge25
  %name32 = load i64, ptr %name, align 8, !dbg !42, !tbaa !6
  %call33 = call i64 @byte_at(i64 %name32, i64 0), !dbg !42
  %eq = icmp eq i64 %call33, 38, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond34 = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond34, label %then35, label %else36, !dbg !42

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !43

merge31:                                          ; preds = %else30, %merge37
  %ifval = phi i64 [ 0, %merge37 ], [ 0, %else30 ], !dbg !43
  %name38 = load i64, ptr %name, align 8, !dbg !43, !tbaa !6
  %call39 = call i64 @strlen(i64 %name38), !dbg !43
  %gt40 = icmp sgt i64 %call39, 0, !dbg !43
  %gt.i6441 = zext i1 %gt40 to i64, !dbg !43
  %cond42 = trunc i64 %gt.i6441 to i1, !dbg !43
  br i1 %cond42, label %then43, label %else44, !dbg !43

then35:                                           ; preds = %then29
  ret i64 1, !dbg !43

else36:                                           ; preds = %then29
  br label %merge37, !dbg !43

merge37:                                          ; preds = %else36
  br label %merge31, !dbg !43

then43:                                           ; preds = %merge31
  %name46 = load i64, ptr %name, align 8, !dbg !44, !tbaa !6
  %call47 = call i64 @byte_at(i64 %name46, i64 0), !dbg !44
  %first = alloca i64, align 8, !dbg !44
  store i64 %call47, ptr %first, align 8, !dbg !44
    #dbg_declare(ptr %first, !34, !DIExpression(), !45)
  %ge = icmp sge i64 %call47, 65, !dbg !44
  %ge.i64 = zext i1 %ge to i64, !dbg !44
  %and.l = trunc i64 %ge.i64 to i1, !dbg !44
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !44

else44:                                           ; preds = %merge31
  br label %merge45, !dbg !46

merge45:                                          ; preds = %else44, %merge51
  %ifval52 = phi i64 [ 0, %merge51 ], [ 0, %else44 ], !dbg !46
  ret i64 0, !dbg !47

and.rhs:                                          ; preds = %then43
  %le = icmp sle i64 %call47, 90, !dbg !44
  %le.i64 = zext i1 %le to i64, !dbg !44
  %and.r = trunc i64 %le.i64 to i1, !dbg !44
  br label %and.merge, !dbg !44

and.merge:                                        ; preds = %and.rhs, %then43
  %and = phi i64 [ 0, %then43 ], [ %le.i64, %and.rhs ], !dbg !44
  %cond48 = trunc i64 %and to i1, !dbg !44
  br i1 %cond48, label %then49, label %else50, !dbg !44

then49:                                           ; preds = %and.merge
  ret i64 1, !dbg !46

else50:                                           ; preds = %and.merge
  br label %merge51, !dbg !46

merge51:                                          ; preds = %else50
  br label %merge45, !dbg !46
}

define i64 @i64_to_typed_ret(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10) !dbg !48 {
entry:
  %builder = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %builder, align 8, !dbg !31
  %val = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %val, align 8, !dbg !31
  %type_name = alloca i64, align 8, !dbg !31
  store i64 %2, ptr %type_name, align 8, !dbg !31
  %ty_i1 = alloca i64, align 8, !dbg !31
  store i64 %3, ptr %ty_i1, align 8, !dbg !31
  %ty_i8 = alloca i64, align 8, !dbg !31
  store i64 %4, ptr %ty_i8, align 8, !dbg !31
  %ty_i16 = alloca i64, align 8, !dbg !31
  store i64 %5, ptr %ty_i16, align 8, !dbg !31
  %ty_i32 = alloca i64, align 8, !dbg !31
  store i64 %6, ptr %ty_i32, align 8, !dbg !31
  %ty_i64 = alloca i64, align 8, !dbg !31
  store i64 %7, ptr %ty_i64, align 8, !dbg !31
  %ty_f64 = alloca i64, align 8, !dbg !31
  store i64 %8, ptr %ty_f64, align 8, !dbg !31
  %ty_ptr = alloca i64, align 8, !dbg !31
  store i64 %9, ptr %ty_ptr, align 8, !dbg !31
  %target_bits = alloca i64, align 8, !dbg !31
  store i64 %10, ptr %target_bits, align 8, !dbg !31
  %type_name1 = load i64, ptr %type_name, align 8, !dbg !31, !tbaa !6
  %call = call i64 @__typed_str_eq(i64 %type_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !31
  %or.l = trunc i64 %call to i1, !dbg !31
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !31

or.rhs:                                           ; preds = %entry
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !31, !tbaa !6
  %call3 = call i64 @__typed_str_eq(i64 %type_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !31
  br label %or.merge, !dbg !31

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !31
  %cond = trunc i64 %or to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %or.merge
  %builder4 = load i64, ptr %builder, align 8, !dbg !49, !tbaa !6
  %val5 = load i64, ptr %val, align 8, !dbg !49, !tbaa !6
  %ty_i17 = load i64, ptr %ty_i1, align 8, !dbg !49, !tbaa !6
  %call8 = call i64 @LLVMBuildTrunc(i64 %builder4, i64 %val5, i64 %ty_i17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !49
  ret i64 %call8, !dbg !49

else:                                             ; preds = %or.merge
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %type_name9 = load i64, ptr %type_name, align 8, !dbg !49, !tbaa !6
  %call10 = call i64 @__typed_str_eq(i64 %type_name9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !49
  %or.l11 = trunc i64 %call10 to i1, !dbg !49
  br i1 %or.l11, label %or.merge13, label %or.rhs12, !dbg !49

or.rhs12:                                         ; preds = %merge
  %type_name14 = load i64, ptr %type_name, align 8, !dbg !49, !tbaa !6
  %call15 = call i64 @__typed_str_eq(i64 %type_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !49
  br label %or.merge13, !dbg !49

or.merge13:                                       ; preds = %or.rhs12, %merge
  %or16 = phi i64 [ 1, %merge ], [ %call15, %or.rhs12 ], !dbg !49
  %or.l17 = trunc i64 %or16 to i1, !dbg !49
  br i1 %or.l17, label %or.merge19, label %or.rhs18, !dbg !49

or.rhs18:                                         ; preds = %or.merge13
  %type_name20 = load i64, ptr %type_name, align 8, !dbg !49, !tbaa !6
  %call21 = call i64 @__typed_str_eq(i64 %type_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !49
  br label %or.merge19, !dbg !49

or.merge19:                                       ; preds = %or.rhs18, %or.merge13
  %or22 = phi i64 [ 1, %or.merge13 ], [ %call21, %or.rhs18 ], !dbg !49
  %cond23 = trunc i64 %or22 to i1, !dbg !49
  br i1 %cond23, label %then24, label %else25, !dbg !49

then24:                                           ; preds = %or.merge19
  %builder27 = load i64, ptr %builder, align 8, !dbg !50, !tbaa !6
  %val28 = load i64, ptr %val, align 8, !dbg !50, !tbaa !6
  %ty_i829 = load i64, ptr %ty_i8, align 8, !dbg !50, !tbaa !6
  %call30 = call i64 @LLVMBuildTrunc(i64 %builder27, i64 %val28, i64 %ty_i829, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !50
  ret i64 %call30, !dbg !50

else25:                                           ; preds = %or.merge19
  br label %merge26, !dbg !50

merge26:                                          ; preds = %else25
  %type_name31 = load i64, ptr %type_name, align 8, !dbg !50, !tbaa !6
  %call32 = call i64 @__typed_str_eq(i64 %type_name31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !50
  %cond33 = trunc i64 %call32 to i1, !dbg !50
  br i1 %cond33, label %then34, label %else35, !dbg !50

then34:                                           ; preds = %merge26
  %target_bits37 = load i64, ptr %target_bits, align 8, !dbg !50, !tbaa !6
  %gt = icmp sgt i64 %target_bits37, 16, !dbg !50
  %gt.i64 = zext i1 %gt to i64, !dbg !50
  %cond38 = trunc i64 %gt.i64 to i1, !dbg !50
  br i1 %cond38, label %then39, label %else40, !dbg !50

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !51

merge36:                                          ; preds = %else35
  %type_name56 = load i64, ptr %type_name, align 8, !dbg !51, !tbaa !6
  %call57 = call i64 @__typed_str_eq(i64 %type_name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !51
  %cond58 = trunc i64 %call57 to i1, !dbg !51
  br i1 %cond58, label %then59, label %else60, !dbg !51

then39:                                           ; preds = %then34
  %builder42 = load i64, ptr %builder, align 8, !dbg !52, !tbaa !6
  %val43 = load i64, ptr %val, align 8, !dbg !52, !tbaa !6
  %ty_i1644 = load i64, ptr %ty_i16, align 8, !dbg !52, !tbaa !6
  %call45 = call i64 @LLVMBuildTrunc(i64 %builder42, i64 %val43, i64 %ty_i1644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !52
  ret i64 %call45, !dbg !52

else40:                                           ; preds = %then34
  br label %merge41, !dbg !52

merge41:                                          ; preds = %else40
  %target_bits46 = load i64, ptr %target_bits, align 8, !dbg !52, !tbaa !6
  %lt = icmp slt i64 %target_bits46, 16, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond47 = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond47, label %then48, label %else49, !dbg !52

then48:                                           ; preds = %merge41
  %builder51 = load i64, ptr %builder, align 8, !dbg !53, !tbaa !6
  %val52 = load i64, ptr %val, align 8, !dbg !53, !tbaa !6
  %ty_i1653 = load i64, ptr %ty_i16, align 8, !dbg !53, !tbaa !6
  %call54 = call i64 @LLVMBuildSExt(i64 %builder51, i64 %val52, i64 %ty_i1653, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !53
  ret i64 %call54, !dbg !53

else49:                                           ; preds = %merge41
  br label %merge50, !dbg !53

merge50:                                          ; preds = %else49
  %val55 = load i64, ptr %val, align 8, !dbg !51, !tbaa !6
  ret i64 %val55, !dbg !51

then59:                                           ; preds = %merge36
  %target_bits62 = load i64, ptr %target_bits, align 8, !dbg !51, !tbaa !6
  %gt63 = icmp sgt i64 %target_bits62, 16, !dbg !51
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !51
  %cond65 = trunc i64 %gt.i6464 to i1, !dbg !51
  br i1 %cond65, label %then66, label %else67, !dbg !51

else60:                                           ; preds = %merge36
  br label %merge61, !dbg !54

merge61:                                          ; preds = %else60
  %type_name85 = load i64, ptr %type_name, align 8, !dbg !54, !tbaa !6
  %call86 = call i64 @__typed_str_eq(i64 %type_name85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !54
  %cond87 = trunc i64 %call86 to i1, !dbg !54
  br i1 %cond87, label %then88, label %else89, !dbg !54

then66:                                           ; preds = %then59
  %builder69 = load i64, ptr %builder, align 8, !dbg !55, !tbaa !6
  %val70 = load i64, ptr %val, align 8, !dbg !55, !tbaa !6
  %ty_i1671 = load i64, ptr %ty_i16, align 8, !dbg !55, !tbaa !6
  %call72 = call i64 @LLVMBuildTrunc(i64 %builder69, i64 %val70, i64 %ty_i1671, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !55
  ret i64 %call72, !dbg !55

else67:                                           ; preds = %then59
  br label %merge68, !dbg !55

merge68:                                          ; preds = %else67
  %target_bits73 = load i64, ptr %target_bits, align 8, !dbg !55, !tbaa !6
  %lt74 = icmp slt i64 %target_bits73, 16, !dbg !55
  %lt.i6475 = zext i1 %lt74 to i64, !dbg !55
  %cond76 = trunc i64 %lt.i6475 to i1, !dbg !55
  br i1 %cond76, label %then77, label %else78, !dbg !55

then77:                                           ; preds = %merge68
  %builder80 = load i64, ptr %builder, align 8, !dbg !56, !tbaa !6
  %val81 = load i64, ptr %val, align 8, !dbg !56, !tbaa !6
  %ty_i1682 = load i64, ptr %ty_i16, align 8, !dbg !56, !tbaa !6
  %call83 = call i64 @LLVMBuildZExt(i64 %builder80, i64 %val81, i64 %ty_i1682, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !56
  ret i64 %call83, !dbg !56

else78:                                           ; preds = %merge68
  br label %merge79, !dbg !56

merge79:                                          ; preds = %else78
  %val84 = load i64, ptr %val, align 8, !dbg !54, !tbaa !6
  ret i64 %val84, !dbg !54

then88:                                           ; preds = %merge61
  %target_bits91 = load i64, ptr %target_bits, align 8, !dbg !54, !tbaa !6
  %gt92 = icmp sgt i64 %target_bits91, 32, !dbg !54
  %gt.i6493 = zext i1 %gt92 to i64, !dbg !54
  %cond94 = trunc i64 %gt.i6493 to i1, !dbg !54
  br i1 %cond94, label %then95, label %else96, !dbg !54

else89:                                           ; preds = %merge61
  br label %merge90, !dbg !57

merge90:                                          ; preds = %else89
  %type_name114 = load i64, ptr %type_name, align 8, !dbg !57, !tbaa !6
  %call115 = call i64 @__typed_str_eq(i64 %type_name114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !57
  %cond116 = trunc i64 %call115 to i1, !dbg !57
  br i1 %cond116, label %then117, label %else118, !dbg !57

then95:                                           ; preds = %then88
  %builder98 = load i64, ptr %builder, align 8, !dbg !58, !tbaa !6
  %val99 = load i64, ptr %val, align 8, !dbg !58, !tbaa !6
  %ty_i32100 = load i64, ptr %ty_i32, align 8, !dbg !58, !tbaa !6
  %call101 = call i64 @LLVMBuildTrunc(i64 %builder98, i64 %val99, i64 %ty_i32100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !58
  ret i64 %call101, !dbg !58

else96:                                           ; preds = %then88
  br label %merge97, !dbg !58

merge97:                                          ; preds = %else96
  %target_bits102 = load i64, ptr %target_bits, align 8, !dbg !58, !tbaa !6
  %lt103 = icmp slt i64 %target_bits102, 32, !dbg !58
  %lt.i64104 = zext i1 %lt103 to i64, !dbg !58
  %cond105 = trunc i64 %lt.i64104 to i1, !dbg !58
  br i1 %cond105, label %then106, label %else107, !dbg !58

then106:                                          ; preds = %merge97
  %builder109 = load i64, ptr %builder, align 8, !dbg !59, !tbaa !6
  %val110 = load i64, ptr %val, align 8, !dbg !59, !tbaa !6
  %ty_i32111 = load i64, ptr %ty_i32, align 8, !dbg !59, !tbaa !6
  %call112 = call i64 @LLVMBuildSExt(i64 %builder109, i64 %val110, i64 %ty_i32111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !59
  ret i64 %call112, !dbg !59

else107:                                          ; preds = %merge97
  br label %merge108, !dbg !59

merge108:                                         ; preds = %else107
  %val113 = load i64, ptr %val, align 8, !dbg !57, !tbaa !6
  ret i64 %val113, !dbg !57

then117:                                          ; preds = %merge90
  %target_bits120 = load i64, ptr %target_bits, align 8, !dbg !57, !tbaa !6
  %gt121 = icmp sgt i64 %target_bits120, 32, !dbg !57
  %gt.i64122 = zext i1 %gt121 to i64, !dbg !57
  %cond123 = trunc i64 %gt.i64122 to i1, !dbg !57
  br i1 %cond123, label %then124, label %else125, !dbg !57

else118:                                          ; preds = %merge90
  br label %merge119, !dbg !60

merge119:                                         ; preds = %else118
  %type_name143 = load i64, ptr %type_name, align 8, !dbg !60, !tbaa !6
  %call144 = call i64 @__typed_str_eq(i64 %type_name143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !60
  %cond145 = trunc i64 %call144 to i1, !dbg !60
  br i1 %cond145, label %then146, label %else147, !dbg !60

then124:                                          ; preds = %then117
  %builder127 = load i64, ptr %builder, align 8, !dbg !61, !tbaa !6
  %val128 = load i64, ptr %val, align 8, !dbg !61, !tbaa !6
  %ty_i32129 = load i64, ptr %ty_i32, align 8, !dbg !61, !tbaa !6
  %call130 = call i64 @LLVMBuildTrunc(i64 %builder127, i64 %val128, i64 %ty_i32129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !61
  ret i64 %call130, !dbg !61

else125:                                          ; preds = %then117
  br label %merge126, !dbg !61

merge126:                                         ; preds = %else125
  %target_bits131 = load i64, ptr %target_bits, align 8, !dbg !61, !tbaa !6
  %lt132 = icmp slt i64 %target_bits131, 32, !dbg !61
  %lt.i64133 = zext i1 %lt132 to i64, !dbg !61
  %cond134 = trunc i64 %lt.i64133 to i1, !dbg !61
  br i1 %cond134, label %then135, label %else136, !dbg !61

then135:                                          ; preds = %merge126
  %builder138 = load i64, ptr %builder, align 8, !dbg !62, !tbaa !6
  %val139 = load i64, ptr %val, align 8, !dbg !62, !tbaa !6
  %ty_i32140 = load i64, ptr %ty_i32, align 8, !dbg !62, !tbaa !6
  %call141 = call i64 @LLVMBuildZExt(i64 %builder138, i64 %val139, i64 %ty_i32140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !62
  ret i64 %call141, !dbg !62

else136:                                          ; preds = %merge126
  br label %merge137, !dbg !62

merge137:                                         ; preds = %else136
  %val142 = load i64, ptr %val, align 8, !dbg !60, !tbaa !6
  ret i64 %val142, !dbg !60

then146:                                          ; preds = %merge119
  %target_bits149 = load i64, ptr %target_bits, align 8, !dbg !60, !tbaa !6
  %lt150 = icmp slt i64 %target_bits149, 64, !dbg !60
  %lt.i64151 = zext i1 %lt150 to i64, !dbg !60
  %cond152 = trunc i64 %lt.i64151 to i1, !dbg !60
  br i1 %cond152, label %then153, label %else154, !dbg !60

else147:                                          ; preds = %merge119
  br label %merge148, !dbg !63

merge148:                                         ; preds = %else147
  %type_name161 = load i64, ptr %type_name, align 8, !dbg !63, !tbaa !6
  %call162 = call i64 @__typed_str_eq(i64 %type_name161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !63
  %cond163 = trunc i64 %call162 to i1, !dbg !63
  br i1 %cond163, label %then164, label %else165, !dbg !63

then153:                                          ; preds = %then146
  %builder156 = load i64, ptr %builder, align 8, !dbg !64, !tbaa !6
  %val157 = load i64, ptr %val, align 8, !dbg !64, !tbaa !6
  %ty_i64158 = load i64, ptr %ty_i64, align 8, !dbg !64, !tbaa !6
  %call159 = call i64 @LLVMBuildSExt(i64 %builder156, i64 %val157, i64 %ty_i64158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !64
  ret i64 %call159, !dbg !64

else154:                                          ; preds = %then146
  br label %merge155, !dbg !64

merge155:                                         ; preds = %else154
  %val160 = load i64, ptr %val, align 8, !dbg !63, !tbaa !6
  ret i64 %val160, !dbg !63

then164:                                          ; preds = %merge148
  %target_bits167 = load i64, ptr %target_bits, align 8, !dbg !63, !tbaa !6
  %lt168 = icmp slt i64 %target_bits167, 64, !dbg !63
  %lt.i64169 = zext i1 %lt168 to i64, !dbg !63
  %cond170 = trunc i64 %lt.i64169 to i1, !dbg !63
  br i1 %cond170, label %then171, label %else172, !dbg !63

else165:                                          ; preds = %merge148
  br label %merge166, !dbg !65

merge166:                                         ; preds = %else165
  %type_name179 = load i64, ptr %type_name, align 8, !dbg !65, !tbaa !6
  %call180 = call i64 @__typed_str_eq(i64 %type_name179, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !65
  %or.l181 = trunc i64 %call180 to i1, !dbg !65
  br i1 %or.l181, label %or.merge183, label %or.rhs182, !dbg !65

then171:                                          ; preds = %then164
  %builder174 = load i64, ptr %builder, align 8, !dbg !66, !tbaa !6
  %val175 = load i64, ptr %val, align 8, !dbg !66, !tbaa !6
  %ty_i64176 = load i64, ptr %ty_i64, align 8, !dbg !66, !tbaa !6
  %call177 = call i64 @LLVMBuildZExt(i64 %builder174, i64 %val175, i64 %ty_i64176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !66
  ret i64 %call177, !dbg !66

else172:                                          ; preds = %then164
  br label %merge173, !dbg !66

merge173:                                         ; preds = %else172
  %val178 = load i64, ptr %val, align 8, !dbg !65, !tbaa !6
  ret i64 %val178, !dbg !65

or.rhs182:                                        ; preds = %merge166
  %type_name184 = load i64, ptr %type_name, align 8, !dbg !65, !tbaa !6
  %call185 = call i64 @__typed_str_eq(i64 %type_name184, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !65
  br label %or.merge183, !dbg !65

or.merge183:                                      ; preds = %or.rhs182, %merge166
  %or186 = phi i64 [ 1, %merge166 ], [ %call185, %or.rhs182 ], !dbg !65
  %cond187 = trunc i64 %or186 to i1, !dbg !65
  br i1 %cond187, label %then188, label %else189, !dbg !65

then188:                                          ; preds = %or.merge183
  %val191 = load i64, ptr %val, align 8, !dbg !67, !tbaa !6
  ret i64 %val191, !dbg !67

else189:                                          ; preds = %or.merge183
  br label %merge190, !dbg !67

merge190:                                         ; preds = %else189
  %type_name192 = load i64, ptr %type_name, align 8, !dbg !67, !tbaa !6
  %call193 = call i64 @__typed_str_eq(i64 %type_name192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !67
  %cond194 = trunc i64 %call193 to i1, !dbg !67
  br i1 %cond194, label %then195, label %else196, !dbg !67

then195:                                          ; preds = %merge190
  %builder198 = load i64, ptr %builder, align 8, !dbg !68, !tbaa !6
  %val199 = load i64, ptr %val, align 8, !dbg !68, !tbaa !6
  %ty_f64200 = load i64, ptr %ty_f64, align 8, !dbg !68, !tbaa !6
  %call201 = call i64 @LLVMBuildBitCast(i64 %builder198, i64 %val199, i64 %ty_f64200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !68
  ret i64 %call201, !dbg !68

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !68

merge197:                                         ; preds = %else196
  %type_name202 = load i64, ptr %type_name, align 8, !dbg !68, !tbaa !6
  %call203 = call i64 @is_ptr_type(i64 %type_name202), !dbg !68
  %cond204 = trunc i64 %call203 to i1, !dbg !68
  br i1 %cond204, label %then205, label %else206, !dbg !68

then205:                                          ; preds = %merge197
  %val208 = load i64, ptr %val, align 8, !dbg !69, !tbaa !6
  ret i64 %val208, !dbg !69

else206:                                          ; preds = %merge197
  br label %merge207, !dbg !69

merge207:                                         ; preds = %else206
  %val209 = load i64, ptr %val, align 8, !dbg !70, !tbaa !6
  ret i64 %val209, !dbg !70
}

define i64 @typed_result_to_i64(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !71 {
entry:
  %builder = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %builder, align 8, !dbg !70
  %val = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %val, align 8, !dbg !70
  %type_name = alloca i64, align 8, !dbg !70
  store i64 %2, ptr %type_name, align 8, !dbg !70
  %ty_native = alloca i64, align 8, !dbg !70
  store i64 %3, ptr %ty_native, align 8, !dbg !70
  %ty_ptr = alloca i64, align 8, !dbg !70
  store i64 %4, ptr %ty_ptr, align 8, !dbg !70
  %target_bits = alloca i64, align 8, !dbg !70
  store i64 %5, ptr %target_bits, align 8, !dbg !70
  %type_name1 = load i64, ptr %type_name, align 8, !dbg !70, !tbaa !6
  %call = call i64 @__typed_str_eq(i64 %type_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !70
  %or.l = trunc i64 %call to i1, !dbg !70
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !70

or.rhs:                                           ; preds = %entry
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !70, !tbaa !6
  %call3 = call i64 @__typed_str_eq(i64 %type_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !70
  br label %or.merge, !dbg !70

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !70
  %cond = trunc i64 %or to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %or.merge
  %ty_native4 = load i64, ptr %ty_native, align 8, !dbg !72, !tbaa !6
  %call5 = call i64 @LLVMConstInt(i64 %ty_native4, i64 0, i64 0), !dbg !72
  ret i64 %call5, !dbg !72

else:                                             ; preds = %or.merge
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  %type_name6 = load i64, ptr %type_name, align 8, !dbg !72, !tbaa !6
  %call7 = call i64 @is_ptr_type(i64 %type_name6), !dbg !72
  %cond8 = trunc i64 %call7 to i1, !dbg !72
  br i1 %cond8, label %then9, label %else10, !dbg !72

then9:                                            ; preds = %merge
  %val12 = load i64, ptr %val, align 8, !dbg !73, !tbaa !6
  ret i64 %val12, !dbg !73

else10:                                           ; preds = %merge
  br label %merge11, !dbg !73

merge11:                                          ; preds = %else10
  %builder13 = load i64, ptr %builder, align 8, !dbg !74, !tbaa !6
  %val14 = load i64, ptr %val, align 8, !dbg !74, !tbaa !6
  %type_name15 = load i64, ptr %type_name, align 8, !dbg !74, !tbaa !6
  %ty_native16 = load i64, ptr %ty_native, align 8, !dbg !74, !tbaa !6
  %ty_ptr17 = load i64, ptr %ty_ptr, align 8, !dbg !74, !tbaa !6
  %target_bits18 = load i64, ptr %target_bits, align 8, !dbg !74, !tbaa !6
  %call19 = call i64 @typed_param_to_i64(i64 %builder13, i64 %val14, i64 %type_name15, i64 %ty_native16, i64 %ty_ptr17, i64 %target_bits18), !dbg !74
  ret i64 %call19, !dbg !74
}

define i64 @i64_to_typed_arg(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10) !dbg !37 {
entry:
  %builder = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %builder, align 8, !dbg !74
  %val = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %val, align 8, !dbg !74
  %type_name = alloca i64, align 8, !dbg !74
  store i64 %2, ptr %type_name, align 8, !dbg !74
  %ty_i1 = alloca i64, align 8, !dbg !74
  store i64 %3, ptr %ty_i1, align 8, !dbg !74
  %ty_i8 = alloca i64, align 8, !dbg !74
  store i64 %4, ptr %ty_i8, align 8, !dbg !74
  %ty_i16 = alloca i64, align 8, !dbg !74
  store i64 %5, ptr %ty_i16, align 8, !dbg !74
  %ty_i32 = alloca i64, align 8, !dbg !74
  store i64 %6, ptr %ty_i32, align 8, !dbg !74
  %ty_i64 = alloca i64, align 8, !dbg !74
  store i64 %7, ptr %ty_i64, align 8, !dbg !74
  %ty_f64 = alloca i64, align 8, !dbg !74
  store i64 %8, ptr %ty_f64, align 8, !dbg !74
  %ty_ptr = alloca i64, align 8, !dbg !74
  store i64 %9, ptr %ty_ptr, align 8, !dbg !74
  %target_bits = alloca i64, align 8, !dbg !74
  store i64 %10, ptr %target_bits, align 8, !dbg !74
  %type_name1 = load i64, ptr %type_name, align 8, !dbg !74, !tbaa !6
  %call = call i64 @__typed_str_eq(i64 %type_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !74
  %or.l = trunc i64 %call to i1, !dbg !74
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !74

or.rhs:                                           ; preds = %entry
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !74, !tbaa !6
  %call3 = call i64 @__typed_str_eq(i64 %type_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !74
  br label %or.merge, !dbg !74

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !74
  %cond = trunc i64 %or to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %or.merge
  %builder4 = load i64, ptr %builder, align 8, !dbg !75, !tbaa !6
  %val5 = load i64, ptr %val, align 8, !dbg !75, !tbaa !6
  %ty_i17 = load i64, ptr %ty_i1, align 8, !dbg !75, !tbaa !6
  %call8 = call i64 @LLVMBuildTrunc(i64 %builder4, i64 %val5, i64 %ty_i17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !75
  ret i64 %call8, !dbg !75

else:                                             ; preds = %or.merge
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %type_name9 = load i64, ptr %type_name, align 8, !dbg !75, !tbaa !6
  %call10 = call i64 @__typed_str_eq(i64 %type_name9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !75
  %or.l11 = trunc i64 %call10 to i1, !dbg !75
  br i1 %or.l11, label %or.merge13, label %or.rhs12, !dbg !75

or.rhs12:                                         ; preds = %merge
  %type_name14 = load i64, ptr %type_name, align 8, !dbg !75, !tbaa !6
  %call15 = call i64 @__typed_str_eq(i64 %type_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !75
  br label %or.merge13, !dbg !75

or.merge13:                                       ; preds = %or.rhs12, %merge
  %or16 = phi i64 [ 1, %merge ], [ %call15, %or.rhs12 ], !dbg !75
  %or.l17 = trunc i64 %or16 to i1, !dbg !75
  br i1 %or.l17, label %or.merge19, label %or.rhs18, !dbg !75

or.rhs18:                                         ; preds = %or.merge13
  %type_name20 = load i64, ptr %type_name, align 8, !dbg !75, !tbaa !6
  %call21 = call i64 @__typed_str_eq(i64 %type_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !75
  br label %or.merge19, !dbg !75

or.merge19:                                       ; preds = %or.rhs18, %or.merge13
  %or22 = phi i64 [ 1, %or.merge13 ], [ %call21, %or.rhs18 ], !dbg !75
  %cond23 = trunc i64 %or22 to i1, !dbg !75
  br i1 %cond23, label %then24, label %else25, !dbg !75

then24:                                           ; preds = %or.merge19
  %builder27 = load i64, ptr %builder, align 8, !dbg !76, !tbaa !6
  %val28 = load i64, ptr %val, align 8, !dbg !76, !tbaa !6
  %ty_i829 = load i64, ptr %ty_i8, align 8, !dbg !76, !tbaa !6
  %call30 = call i64 @LLVMBuildTrunc(i64 %builder27, i64 %val28, i64 %ty_i829, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !76
  ret i64 %call30, !dbg !76

else25:                                           ; preds = %or.merge19
  br label %merge26, !dbg !76

merge26:                                          ; preds = %else25
  %type_name31 = load i64, ptr %type_name, align 8, !dbg !76, !tbaa !6
  %call32 = call i64 @__typed_str_eq(i64 %type_name31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !76
  %cond33 = trunc i64 %call32 to i1, !dbg !76
  br i1 %cond33, label %then34, label %else35, !dbg !76

then34:                                           ; preds = %merge26
  %target_bits37 = load i64, ptr %target_bits, align 8, !dbg !76, !tbaa !6
  %gt = icmp sgt i64 %target_bits37, 16, !dbg !76
  %gt.i64 = zext i1 %gt to i64, !dbg !76
  %cond38 = trunc i64 %gt.i64 to i1, !dbg !76
  br i1 %cond38, label %then39, label %else40, !dbg !76

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !77

merge36:                                          ; preds = %else35
  %type_name56 = load i64, ptr %type_name, align 8, !dbg !77, !tbaa !6
  %call57 = call i64 @__typed_str_eq(i64 %type_name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !77
  %cond58 = trunc i64 %call57 to i1, !dbg !77
  br i1 %cond58, label %then59, label %else60, !dbg !77

then39:                                           ; preds = %then34
  %builder42 = load i64, ptr %builder, align 8, !dbg !78, !tbaa !6
  %val43 = load i64, ptr %val, align 8, !dbg !78, !tbaa !6
  %ty_i1644 = load i64, ptr %ty_i16, align 8, !dbg !78, !tbaa !6
  %call45 = call i64 @LLVMBuildTrunc(i64 %builder42, i64 %val43, i64 %ty_i1644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !78
  ret i64 %call45, !dbg !78

else40:                                           ; preds = %then34
  br label %merge41, !dbg !78

merge41:                                          ; preds = %else40
  %target_bits46 = load i64, ptr %target_bits, align 8, !dbg !78, !tbaa !6
  %lt = icmp slt i64 %target_bits46, 16, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond47 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond47, label %then48, label %else49, !dbg !78

then48:                                           ; preds = %merge41
  %builder51 = load i64, ptr %builder, align 8, !dbg !79, !tbaa !6
  %val52 = load i64, ptr %val, align 8, !dbg !79, !tbaa !6
  %ty_i1653 = load i64, ptr %ty_i16, align 8, !dbg !79, !tbaa !6
  %call54 = call i64 @LLVMBuildSExt(i64 %builder51, i64 %val52, i64 %ty_i1653, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !79
  ret i64 %call54, !dbg !79

else49:                                           ; preds = %merge41
  br label %merge50, !dbg !79

merge50:                                          ; preds = %else49
  %val55 = load i64, ptr %val, align 8, !dbg !77, !tbaa !6
  ret i64 %val55, !dbg !77

then59:                                           ; preds = %merge36
  %target_bits62 = load i64, ptr %target_bits, align 8, !dbg !77, !tbaa !6
  %gt63 = icmp sgt i64 %target_bits62, 16, !dbg !77
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !77
  %cond65 = trunc i64 %gt.i6464 to i1, !dbg !77
  br i1 %cond65, label %then66, label %else67, !dbg !77

else60:                                           ; preds = %merge36
  br label %merge61, !dbg !80

merge61:                                          ; preds = %else60
  %type_name85 = load i64, ptr %type_name, align 8, !dbg !80, !tbaa !6
  %call86 = call i64 @__typed_str_eq(i64 %type_name85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !80
  %cond87 = trunc i64 %call86 to i1, !dbg !80
  br i1 %cond87, label %then88, label %else89, !dbg !80

then66:                                           ; preds = %then59
  %builder69 = load i64, ptr %builder, align 8, !dbg !81, !tbaa !6
  %val70 = load i64, ptr %val, align 8, !dbg !81, !tbaa !6
  %ty_i1671 = load i64, ptr %ty_i16, align 8, !dbg !81, !tbaa !6
  %call72 = call i64 @LLVMBuildTrunc(i64 %builder69, i64 %val70, i64 %ty_i1671, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !81
  ret i64 %call72, !dbg !81

else67:                                           ; preds = %then59
  br label %merge68, !dbg !81

merge68:                                          ; preds = %else67
  %target_bits73 = load i64, ptr %target_bits, align 8, !dbg !81, !tbaa !6
  %lt74 = icmp slt i64 %target_bits73, 16, !dbg !81
  %lt.i6475 = zext i1 %lt74 to i64, !dbg !81
  %cond76 = trunc i64 %lt.i6475 to i1, !dbg !81
  br i1 %cond76, label %then77, label %else78, !dbg !81

then77:                                           ; preds = %merge68
  %builder80 = load i64, ptr %builder, align 8, !dbg !82, !tbaa !6
  %val81 = load i64, ptr %val, align 8, !dbg !82, !tbaa !6
  %ty_i1682 = load i64, ptr %ty_i16, align 8, !dbg !82, !tbaa !6
  %call83 = call i64 @LLVMBuildZExt(i64 %builder80, i64 %val81, i64 %ty_i1682, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !82
  ret i64 %call83, !dbg !82

else78:                                           ; preds = %merge68
  br label %merge79, !dbg !82

merge79:                                          ; preds = %else78
  %val84 = load i64, ptr %val, align 8, !dbg !80, !tbaa !6
  ret i64 %val84, !dbg !80

then88:                                           ; preds = %merge61
  %target_bits91 = load i64, ptr %target_bits, align 8, !dbg !80, !tbaa !6
  %gt92 = icmp sgt i64 %target_bits91, 32, !dbg !80
  %gt.i6493 = zext i1 %gt92 to i64, !dbg !80
  %cond94 = trunc i64 %gt.i6493 to i1, !dbg !80
  br i1 %cond94, label %then95, label %else96, !dbg !80

else89:                                           ; preds = %merge61
  br label %merge90, !dbg !83

merge90:                                          ; preds = %else89
  %type_name114 = load i64, ptr %type_name, align 8, !dbg !83, !tbaa !6
  %call115 = call i64 @__typed_str_eq(i64 %type_name114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !83
  %cond116 = trunc i64 %call115 to i1, !dbg !83
  br i1 %cond116, label %then117, label %else118, !dbg !83

then95:                                           ; preds = %then88
  %builder98 = load i64, ptr %builder, align 8, !dbg !84, !tbaa !6
  %val99 = load i64, ptr %val, align 8, !dbg !84, !tbaa !6
  %ty_i32100 = load i64, ptr %ty_i32, align 8, !dbg !84, !tbaa !6
  %call101 = call i64 @LLVMBuildTrunc(i64 %builder98, i64 %val99, i64 %ty_i32100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !84
  ret i64 %call101, !dbg !84

else96:                                           ; preds = %then88
  br label %merge97, !dbg !84

merge97:                                          ; preds = %else96
  %target_bits102 = load i64, ptr %target_bits, align 8, !dbg !84, !tbaa !6
  %lt103 = icmp slt i64 %target_bits102, 32, !dbg !84
  %lt.i64104 = zext i1 %lt103 to i64, !dbg !84
  %cond105 = trunc i64 %lt.i64104 to i1, !dbg !84
  br i1 %cond105, label %then106, label %else107, !dbg !84

then106:                                          ; preds = %merge97
  %builder109 = load i64, ptr %builder, align 8, !dbg !85, !tbaa !6
  %val110 = load i64, ptr %val, align 8, !dbg !85, !tbaa !6
  %ty_i32111 = load i64, ptr %ty_i32, align 8, !dbg !85, !tbaa !6
  %call112 = call i64 @LLVMBuildSExt(i64 %builder109, i64 %val110, i64 %ty_i32111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !85
  ret i64 %call112, !dbg !85

else107:                                          ; preds = %merge97
  br label %merge108, !dbg !85

merge108:                                         ; preds = %else107
  %val113 = load i64, ptr %val, align 8, !dbg !83, !tbaa !6
  ret i64 %val113, !dbg !83

then117:                                          ; preds = %merge90
  %target_bits120 = load i64, ptr %target_bits, align 8, !dbg !83, !tbaa !6
  %gt121 = icmp sgt i64 %target_bits120, 32, !dbg !83
  %gt.i64122 = zext i1 %gt121 to i64, !dbg !83
  %cond123 = trunc i64 %gt.i64122 to i1, !dbg !83
  br i1 %cond123, label %then124, label %else125, !dbg !83

else118:                                          ; preds = %merge90
  br label %merge119, !dbg !86

merge119:                                         ; preds = %else118
  %type_name143 = load i64, ptr %type_name, align 8, !dbg !86, !tbaa !6
  %call144 = call i64 @__typed_str_eq(i64 %type_name143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !86
  %cond145 = trunc i64 %call144 to i1, !dbg !86
  br i1 %cond145, label %then146, label %else147, !dbg !86

then124:                                          ; preds = %then117
  %builder127 = load i64, ptr %builder, align 8, !dbg !87, !tbaa !6
  %val128 = load i64, ptr %val, align 8, !dbg !87, !tbaa !6
  %ty_i32129 = load i64, ptr %ty_i32, align 8, !dbg !87, !tbaa !6
  %call130 = call i64 @LLVMBuildTrunc(i64 %builder127, i64 %val128, i64 %ty_i32129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !87
  ret i64 %call130, !dbg !87

else125:                                          ; preds = %then117
  br label %merge126, !dbg !87

merge126:                                         ; preds = %else125
  %target_bits131 = load i64, ptr %target_bits, align 8, !dbg !87, !tbaa !6
  %lt132 = icmp slt i64 %target_bits131, 32, !dbg !87
  %lt.i64133 = zext i1 %lt132 to i64, !dbg !87
  %cond134 = trunc i64 %lt.i64133 to i1, !dbg !87
  br i1 %cond134, label %then135, label %else136, !dbg !87

then135:                                          ; preds = %merge126
  %builder138 = load i64, ptr %builder, align 8, !dbg !88, !tbaa !6
  %val139 = load i64, ptr %val, align 8, !dbg !88, !tbaa !6
  %ty_i32140 = load i64, ptr %ty_i32, align 8, !dbg !88, !tbaa !6
  %call141 = call i64 @LLVMBuildZExt(i64 %builder138, i64 %val139, i64 %ty_i32140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !88
  ret i64 %call141, !dbg !88

else136:                                          ; preds = %merge126
  br label %merge137, !dbg !88

merge137:                                         ; preds = %else136
  %val142 = load i64, ptr %val, align 8, !dbg !86, !tbaa !6
  ret i64 %val142, !dbg !86

then146:                                          ; preds = %merge119
  %target_bits149 = load i64, ptr %target_bits, align 8, !dbg !86, !tbaa !6
  %lt150 = icmp slt i64 %target_bits149, 64, !dbg !86
  %lt.i64151 = zext i1 %lt150 to i64, !dbg !86
  %cond152 = trunc i64 %lt.i64151 to i1, !dbg !86
  br i1 %cond152, label %then153, label %else154, !dbg !86

else147:                                          ; preds = %merge119
  br label %merge148, !dbg !89

merge148:                                         ; preds = %else147
  %type_name161 = load i64, ptr %type_name, align 8, !dbg !89, !tbaa !6
  %call162 = call i64 @__typed_str_eq(i64 %type_name161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !89
  %cond163 = trunc i64 %call162 to i1, !dbg !89
  br i1 %cond163, label %then164, label %else165, !dbg !89

then153:                                          ; preds = %then146
  %builder156 = load i64, ptr %builder, align 8, !dbg !90, !tbaa !6
  %val157 = load i64, ptr %val, align 8, !dbg !90, !tbaa !6
  %ty_i64158 = load i64, ptr %ty_i64, align 8, !dbg !90, !tbaa !6
  %call159 = call i64 @LLVMBuildSExt(i64 %builder156, i64 %val157, i64 %ty_i64158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !90
  ret i64 %call159, !dbg !90

else154:                                          ; preds = %then146
  br label %merge155, !dbg !90

merge155:                                         ; preds = %else154
  %val160 = load i64, ptr %val, align 8, !dbg !89, !tbaa !6
  ret i64 %val160, !dbg !89

then164:                                          ; preds = %merge148
  %target_bits167 = load i64, ptr %target_bits, align 8, !dbg !89, !tbaa !6
  %lt168 = icmp slt i64 %target_bits167, 64, !dbg !89
  %lt.i64169 = zext i1 %lt168 to i64, !dbg !89
  %cond170 = trunc i64 %lt.i64169 to i1, !dbg !89
  br i1 %cond170, label %then171, label %else172, !dbg !89

else165:                                          ; preds = %merge148
  br label %merge166, !dbg !91

merge166:                                         ; preds = %else165
  %type_name179 = load i64, ptr %type_name, align 8, !dbg !91, !tbaa !6
  %call180 = call i64 @__typed_str_eq(i64 %type_name179, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !91
  %or.l181 = trunc i64 %call180 to i1, !dbg !91
  br i1 %or.l181, label %or.merge183, label %or.rhs182, !dbg !91

then171:                                          ; preds = %then164
  %builder174 = load i64, ptr %builder, align 8, !dbg !92, !tbaa !6
  %val175 = load i64, ptr %val, align 8, !dbg !92, !tbaa !6
  %ty_i64176 = load i64, ptr %ty_i64, align 8, !dbg !92, !tbaa !6
  %call177 = call i64 @LLVMBuildZExt(i64 %builder174, i64 %val175, i64 %ty_i64176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !92
  ret i64 %call177, !dbg !92

else172:                                          ; preds = %then164
  br label %merge173, !dbg !92

merge173:                                         ; preds = %else172
  %val178 = load i64, ptr %val, align 8, !dbg !91, !tbaa !6
  ret i64 %val178, !dbg !91

or.rhs182:                                        ; preds = %merge166
  %type_name184 = load i64, ptr %type_name, align 8, !dbg !91, !tbaa !6
  %call185 = call i64 @__typed_str_eq(i64 %type_name184, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !91
  br label %or.merge183, !dbg !91

or.merge183:                                      ; preds = %or.rhs182, %merge166
  %or186 = phi i64 [ 1, %merge166 ], [ %call185, %or.rhs182 ], !dbg !91
  %cond187 = trunc i64 %or186 to i1, !dbg !91
  br i1 %cond187, label %then188, label %else189, !dbg !91

then188:                                          ; preds = %or.merge183
  %val191 = load i64, ptr %val, align 8, !dbg !93, !tbaa !6
  ret i64 %val191, !dbg !93

else189:                                          ; preds = %or.merge183
  br label %merge190, !dbg !93

merge190:                                         ; preds = %else189
  %type_name192 = load i64, ptr %type_name, align 8, !dbg !93, !tbaa !6
  %call193 = call i64 @__typed_str_eq(i64 %type_name192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !93
  %cond194 = trunc i64 %call193 to i1, !dbg !93
  br i1 %cond194, label %then195, label %else196, !dbg !93

then195:                                          ; preds = %merge190
  %builder198 = load i64, ptr %builder, align 8, !dbg !94, !tbaa !6
  %val199 = load i64, ptr %val, align 8, !dbg !94, !tbaa !6
  %ty_f64200 = load i64, ptr %ty_f64, align 8, !dbg !94, !tbaa !6
  %call201 = call i64 @LLVMBuildBitCast(i64 %builder198, i64 %val199, i64 %ty_f64200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !94
  ret i64 %call201, !dbg !94

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !94

merge197:                                         ; preds = %else196
  %type_name202 = load i64, ptr %type_name, align 8, !dbg !94, !tbaa !6
  %call203 = call i64 @is_ptr_type(i64 %type_name202), !dbg !94
  %cond204 = trunc i64 %call203 to i1, !dbg !94
  br i1 %cond204, label %then205, label %else206, !dbg !94

then205:                                          ; preds = %merge197
  %val208 = load i64, ptr %val, align 8, !dbg !94, !tbaa !6
  %call209 = call i64 @LLVMTypeOf(i64 %val208), !dbg !94
  %ty_ptr210 = load i64, ptr %ty_ptr, align 8, !dbg !94, !tbaa !6
  %eq = icmp eq i64 %call209, %ty_ptr210, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %cond211 = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %cond211, label %then212, label %else213, !dbg !94

else206:                                          ; preds = %merge197
  br label %merge207, !dbg !95

merge207:                                         ; preds = %else206
  %val230 = load i64, ptr %val, align 8, !dbg !36, !tbaa !6
  ret i64 %val230, !dbg !36

then212:                                          ; preds = %then205
  %val215 = load i64, ptr %val, align 8, !dbg !94, !tbaa !6
  %call216 = call i64 @vela_is_addressable(i64 %val215), !dbg !94
  %ne = icmp ne i64 %call216, 0, !dbg !94
  %ne.i64 = zext i1 %ne to i64, !dbg !94
  %cond217 = trunc i64 %ne.i64 to i1, !dbg !94
  br i1 %cond217, label %then218, label %else219, !dbg !94

else213:                                          ; preds = %then205
  br label %merge214, !dbg !96

merge214:                                         ; preds = %else213
  %builder226 = load i64, ptr %builder, align 8, !dbg !95, !tbaa !6
  %val227 = load i64, ptr %val, align 8, !dbg !95, !tbaa !6
  %ty_ptr228 = load i64, ptr %ty_ptr, align 8, !dbg !95, !tbaa !6
  %call229 = call i64 @LLVMBuildIntToPtr(i64 %builder226, i64 %val227, i64 %ty_ptr228, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !95
  ret i64 %call229, !dbg !95

then218:                                          ; preds = %then212
  %builder221 = load i64, ptr %builder, align 8, !dbg !97, !tbaa !6
  %ty_ptr222 = load i64, ptr %ty_ptr, align 8, !dbg !97, !tbaa !6
  %val223 = load i64, ptr %val, align 8, !dbg !97, !tbaa !6
  %call224 = call i64 @LLVMBuildLoad2(i64 %builder221, i64 %ty_ptr222, i64 %val223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !97
  ret i64 %call224, !dbg !97

else219:                                          ; preds = %then212
  br label %merge220, !dbg !97

merge220:                                         ; preds = %else219
  %val225 = load i64, ptr %val, align 8, !dbg !96, !tbaa !6
  ret i64 %val225, !dbg !96
}

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

define internal i64 @register_rt1(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !98 {
entry:
  %ctx = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %ctx, align 8, !dbg !47
  %name = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %name, align 8, !dbg !47
  %ret_ty = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %ret_ty, align 8, !dbg !47
  %p0 = alloca i64, align 8, !dbg !47
  store i64 %3, ptr %p0, align 8, !dbg !47
  %ret_name = alloca i64, align 8, !dbg !47
  store i64 %4, ptr %ret_name, align 8, !dbg !47
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !6
  %name2 = load i64, ptr %name, align 8, !dbg !47, !tbaa !6
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %name2), !dbg !47
  %ne = icmp ne i64 %call, 0, !dbg !47
  %ne.i64 = zext i1 %ne to i64, !dbg !47
  %cond = trunc i64 %ne.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  ret i64 0, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !103
  %call3 = call i64 @List.new(), !dbg !103
  store i64 %call3, ptr %params, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %params, !100, !DIExpression(), !104)
  %params4 = load i64, ptr %params, align 8, !dbg !103, !tbaa !6
  %p05 = load i64, ptr %p0, align 8, !dbg !103, !tbaa !6
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !103
  %ret_ty7 = load i64, ptr %ret_ty, align 8, !dbg !105, !tbaa !6
  %params8 = load i64, ptr %params, align 8, !dbg !105, !tbaa !6
  %call9 = call i64 @vela_make_fn_type_typed(i64 %ret_ty7, i64 %params8, i64 0), !dbg !105
  %fn_ty = alloca i64, align 8, !dbg !105
  store i64 %call9, ptr %fn_ty, align 8, !dbg !105
    #dbg_declare(ptr %fn_ty, !101, !DIExpression(), !106)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !105, !tbaa !6
  %name11 = load i64, ptr %name, align 8, !dbg !105, !tbaa !6
  %call12 = call i64 @CodegenCtx.register_fn_type(i64 %ctx10, i64 %name11, i64 %call9), !dbg !105
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !105, !tbaa !6
  %name14 = load i64, ptr %name, align 8, !dbg !105, !tbaa !6
  %ret_name15 = load i64, ptr %ret_name, align 8, !dbg !105, !tbaa !6
  %call16 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx13, i64 %name14, i64 %ret_name15), !dbg !105
  ret i64 %call16, !dbg !105
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

define internal i64 @register_rt2(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !107 {
entry:
  %ctx = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %ctx, align 8, !dbg !105
  %name = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %name, align 8, !dbg !105
  %ret_ty = alloca i64, align 8, !dbg !105
  store i64 %2, ptr %ret_ty, align 8, !dbg !105
  %p0 = alloca i64, align 8, !dbg !105
  store i64 %3, ptr %p0, align 8, !dbg !105
  %p1 = alloca i64, align 8, !dbg !105
  store i64 %4, ptr %p1, align 8, !dbg !105
  %ret_name = alloca i64, align 8, !dbg !105
  store i64 %5, ptr %ret_name, align 8, !dbg !105
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !105, !tbaa !6
  %name2 = load i64, ptr %name, align 8, !dbg !105, !tbaa !6
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %name2), !dbg !105
  %ne = icmp ne i64 %call, 0, !dbg !105
  %ne.i64 = zext i1 %ne to i64, !dbg !105
  %cond = trunc i64 %ne.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret i64 0, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !112
  %call3 = call i64 @List.new(), !dbg !112
  store i64 %call3, ptr %params, align 8, !dbg !112, !tbaa !6
    #dbg_declare(ptr %params, !109, !DIExpression(), !113)
  %params4 = load i64, ptr %params, align 8, !dbg !112, !tbaa !6
  %p05 = load i64, ptr %p0, align 8, !dbg !112, !tbaa !6
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !112
  %params7 = load i64, ptr %params, align 8, !dbg !112, !tbaa !6
  %p18 = load i64, ptr %p1, align 8, !dbg !112, !tbaa !6
  %call9 = call i64 @List.push(i64 %params7, i64 %p18), !dbg !112
  %ret_ty10 = load i64, ptr %ret_ty, align 8, !dbg !114, !tbaa !6
  %params11 = load i64, ptr %params, align 8, !dbg !114, !tbaa !6
  %call12 = call i64 @vela_make_fn_type_typed(i64 %ret_ty10, i64 %params11, i64 0), !dbg !114
  %fn_ty = alloca i64, align 8, !dbg !114
  store i64 %call12, ptr %fn_ty, align 8, !dbg !114
    #dbg_declare(ptr %fn_ty, !110, !DIExpression(), !115)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !6
  %name14 = load i64, ptr %name, align 8, !dbg !114, !tbaa !6
  %call15 = call i64 @CodegenCtx.register_fn_type(i64 %ctx13, i64 %name14, i64 %call12), !dbg !114
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !6
  %name17 = load i64, ptr %name, align 8, !dbg !114, !tbaa !6
  %ret_name18 = load i64, ptr %ret_name, align 8, !dbg !114, !tbaa !6
  %call19 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx16, i64 %name17, i64 %ret_name18), !dbg !114
  ret i64 %call19, !dbg !114
}

define internal i64 @register_rt3(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !116 {
entry:
  %ctx = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %ctx, align 8, !dbg !114
  %name = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %name, align 8, !dbg !114
  %ret_ty = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %ret_ty, align 8, !dbg !114
  %p0 = alloca i64, align 8, !dbg !114
  store i64 %3, ptr %p0, align 8, !dbg !114
  %p1 = alloca i64, align 8, !dbg !114
  store i64 %4, ptr %p1, align 8, !dbg !114
  %p2 = alloca i64, align 8, !dbg !114
  store i64 %5, ptr %p2, align 8, !dbg !114
  %ret_name = alloca i64, align 8, !dbg !114
  store i64 %6, ptr %ret_name, align 8, !dbg !114
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !6
  %name2 = load i64, ptr %name, align 8, !dbg !114, !tbaa !6
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %name2), !dbg !114
  %ne = icmp ne i64 %call, 0, !dbg !114
  %ne.i64 = zext i1 %ne to i64, !dbg !114
  %cond = trunc i64 %ne.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  ret i64 0, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !121
  %call3 = call i64 @List.new(), !dbg !121
  store i64 %call3, ptr %params, align 8, !dbg !121, !tbaa !6
    #dbg_declare(ptr %params, !118, !DIExpression(), !122)
  %params4 = load i64, ptr %params, align 8, !dbg !121, !tbaa !6
  %p05 = load i64, ptr %p0, align 8, !dbg !121, !tbaa !6
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !121
  %params7 = load i64, ptr %params, align 8, !dbg !121, !tbaa !6
  %p18 = load i64, ptr %p1, align 8, !dbg !121, !tbaa !6
  %call9 = call i64 @List.push(i64 %params7, i64 %p18), !dbg !121
  %params10 = load i64, ptr %params, align 8, !dbg !121, !tbaa !6
  %p211 = load i64, ptr %p2, align 8, !dbg !121, !tbaa !6
  %call12 = call i64 @List.push(i64 %params10, i64 %p211), !dbg !121
  %ret_ty13 = load i64, ptr %ret_ty, align 8, !dbg !123, !tbaa !6
  %params14 = load i64, ptr %params, align 8, !dbg !123, !tbaa !6
  %call15 = call i64 @vela_make_fn_type_typed(i64 %ret_ty13, i64 %params14, i64 0), !dbg !123
  %fn_ty = alloca i64, align 8, !dbg !123
  store i64 %call15, ptr %fn_ty, align 8, !dbg !123
    #dbg_declare(ptr %fn_ty, !119, !DIExpression(), !124)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !123, !tbaa !6
  %name17 = load i64, ptr %name, align 8, !dbg !123, !tbaa !6
  %call18 = call i64 @CodegenCtx.register_fn_type(i64 %ctx16, i64 %name17, i64 %call15), !dbg !123
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !123, !tbaa !6
  %name20 = load i64, ptr %name, align 8, !dbg !123, !tbaa !6
  %ret_name21 = load i64, ptr %ret_name, align 8, !dbg !123, !tbaa !6
  %call22 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx19, i64 %name20, i64 %ret_name21), !dbg !123
  ret i64 %call22, !dbg !123
}

define i64 @register_runtime_typed_fns(i64 %0) !dbg !125 {
entry:
  %ctx = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %ctx, align 8, !dbg !123
  %call = call i64 @abi_is_typed(), !dbg !123
  %eq = icmp eq i64 %call, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 0, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call3 = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !126
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr = inttoptr i64 %ctx4 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !126
  %ty_ptr = load i64, ptr %field, align 8, !dbg !126
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !126
  %call7 = call i64 @register_rt2(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), i64 %call3, i64 %ty_ptr, i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !126
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !126
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 13, !dbg !126
  %ty_ptr12 = load i64, ptr %field11, align 8, !dbg !126
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !126
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 13, !dbg !126
  %ty_ptr16 = load i64, ptr %field15, align 8, !dbg !126
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call18 = call i64 @codegen_target_ty_size(i64 %ctx17), !dbg !126
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call20 = call i64 @codegen_target_ty_size(i64 %ctx19), !dbg !126
  %call21 = call i64 @register_rt3(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 %ty_ptr12, i64 %ty_ptr16, i64 %call18, i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !126
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call24 = call i64 @codegen_target_ty_size(i64 %ctx23), !dbg !126
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !126
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 13, !dbg !126
  %ty_ptr28 = load i64, ptr %field27, align 8, !dbg !126
  %call29 = call i64 @register_rt1(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), i64 %call24, i64 %ty_ptr28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !126
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call32 = call i64 @codegen_target_ty_size(i64 %ctx31), !dbg !126
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !126
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 13, !dbg !126
  %ty_ptr36 = load i64, ptr %field35, align 8, !dbg !126
  %call37 = call i64 @register_rt1(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 %call32, i64 %ty_ptr36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !126
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call40 = call i64 @codegen_target_ty_size(i64 %ctx39), !dbg !126
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !126
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 13, !dbg !126
  %ty_ptr44 = load i64, ptr %field43, align 8, !dbg !126
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !126
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 13, !dbg !126
  %ty_ptr48 = load i64, ptr %field47, align 8, !dbg !126
  %call49 = call i64 @register_rt2(i64 %ctx38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), i64 %call40, i64 %ty_ptr44, i64 %ty_ptr48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !126
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call52 = call i64 @codegen_target_ty_size(i64 %ctx51), !dbg !126
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !126
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 13, !dbg !126
  %ty_ptr56 = load i64, ptr %field55, align 8, !dbg !126
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !126
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 13, !dbg !126
  %ty_ptr60 = load i64, ptr %field59, align 8, !dbg !126
  %call61 = call i64 @register_rt2(i64 %ctx50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), i64 %call52, i64 %ty_ptr56, i64 %ty_ptr60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !126
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !126
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 13, !dbg !126
  %ty_ptr66 = load i64, ptr %field65, align 8, !dbg !126
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !126
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 13, !dbg !126
  %ty_ptr70 = load i64, ptr %field69, align 8, !dbg !126
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !126
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 13, !dbg !126
  %ty_ptr74 = load i64, ptr %field73, align 8, !dbg !126
  %call75 = call i64 @register_rt2(i64 %ctx62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 %ty_ptr66, i64 %ty_ptr70, i64 %ty_ptr74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !126
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call78 = call i64 @codegen_target_ty_size(i64 %ctx77), !dbg !126
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !126
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 13, !dbg !126
  %ty_ptr82 = load i64, ptr %field81, align 8, !dbg !126
  %call83 = call i64 @register_rt1(i64 %ctx76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), i64 %call78, i64 %ty_ptr82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !126
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !126
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 13, !dbg !126
  %ty_ptr88 = load i64, ptr %field87, align 8, !dbg !126
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call90 = call i64 @codegen_target_ty_size(i64 %ctx89), !dbg !126
  %call91 = call i64 @register_rt1(i64 %ctx84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), i64 %ty_ptr88, i64 %call90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !126
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !126
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 13, !dbg !126
  %ty_ptr96 = load i64, ptr %field95, align 8, !dbg !126
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !126
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 13, !dbg !126
  %ty_ptr100 = load i64, ptr %field99, align 8, !dbg !126
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call102 = call i64 @codegen_target_ty_size(i64 %ctx101), !dbg !126
  %call103 = call i64 @register_rt2(i64 %ctx92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), i64 %ty_ptr96, i64 %ty_ptr100, i64 %call102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !126
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call106 = call i64 @codegen_target_ty_size(i64 %ctx105), !dbg !126
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !126
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 13, !dbg !126
  %ty_ptr110 = load i64, ptr %field109, align 8, !dbg !126
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !126
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 13, !dbg !126
  %ty_ptr114 = load i64, ptr %field113, align 8, !dbg !126
  %call115 = call i64 @register_rt2(i64 %ctx104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), i64 %call106, i64 %ty_ptr110, i64 %ty_ptr114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !126
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %call118 = call i64 @codegen_target_ty_size(i64 %ctx117), !dbg !126
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !126
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 13, !dbg !126
  %ty_ptr122 = load i64, ptr %field121, align 8, !dbg !126
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !126
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 13, !dbg !126
  %ty_ptr126 = load i64, ptr %field125, align 8, !dbg !126
  %call127 = call i64 @register_rt2(i64 %ctx116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), i64 %call118, i64 %ty_ptr122, i64 %ty_ptr126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !126
  ret i64 %call127, !dbg !126
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/typed_abi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__typed_str_eq", linkageName: "__typed_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 25, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "typed_param_to_i64", linkageName: "typed_param_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 38, column: 9, scope: !10)
!12 = !DILocation(line: 42, column: 9, scope: !10)
!13 = !DILocation(line: 45, column: 9, scope: !10)
!14 = !DILocation(line: 51, column: 9, scope: !10)
!15 = !DILocation(line: 49, column: 31, scope: !10)
!16 = !DILocation(line: 50, column: 31, scope: !10)
!17 = !DILocation(line: 56, column: 9, scope: !10)
!18 = !DILocation(line: 54, column: 31, scope: !10)
!19 = !DILocation(line: 55, column: 31, scope: !10)
!20 = !DILocation(line: 62, column: 9, scope: !10)
!21 = !DILocation(line: 60, column: 31, scope: !10)
!22 = !DILocation(line: 61, column: 31, scope: !10)
!23 = !DILocation(line: 67, column: 9, scope: !10)
!24 = !DILocation(line: 65, column: 31, scope: !10)
!25 = !DILocation(line: 66, column: 31, scope: !10)
!26 = !DILocation(line: 72, column: 9, scope: !10)
!27 = !DILocation(line: 71, column: 31, scope: !10)
!28 = !DILocation(line: 76, column: 9, scope: !10)
!29 = !DILocation(line: 80, column: 9, scope: !10)
!30 = !DILocation(line: 84, column: 9, scope: !10)
!31 = !DILocation(line: 86, column: 5, scope: !10)
!32 = distinct !DISubprogram(name: "is_ptr_type", linkageName: "is_ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34}
!34 = !DILocalVariable(name: "first", scope: !32, file: !1, line: 244, type: !35)
!35 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!36 = !DILocation(line: 228, column: 5, scope: !37)
!37 = distinct !DISubprogram(name: "i64_to_typed_arg", linkageName: "i64_to_typed_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 233, column: 41, scope: !32)
!39 = !DILocation(line: 234, column: 41, scope: !32)
!40 = !DILocation(line: 235, column: 41, scope: !32)
!41 = !DILocation(line: 236, column: 39, scope: !32)
!42 = !DILocation(line: 237, column: 38, scope: !32)
!43 = !DILocation(line: 240, column: 37, scope: !32)
!44 = !DILocation(line: 244, column: 9, scope: !32)
!45 = !DILocation(line: 244, scope: !32)
!46 = !DILocation(line: 245, column: 42, scope: !32)
!47 = !DILocation(line: 247, column: 5, scope: !32)
!48 = distinct !DISubprogram(name: "i64_to_typed_ret", linkageName: "i64_to_typed_ret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 95, column: 9, scope: !48)
!50 = !DILocation(line: 99, column: 9, scope: !48)
!51 = !DILocation(line: 105, column: 9, scope: !48)
!52 = !DILocation(line: 103, column: 31, scope: !48)
!53 = !DILocation(line: 104, column: 31, scope: !48)
!54 = !DILocation(line: 110, column: 9, scope: !48)
!55 = !DILocation(line: 108, column: 31, scope: !48)
!56 = !DILocation(line: 109, column: 31, scope: !48)
!57 = !DILocation(line: 116, column: 9, scope: !48)
!58 = !DILocation(line: 114, column: 31, scope: !48)
!59 = !DILocation(line: 115, column: 31, scope: !48)
!60 = !DILocation(line: 121, column: 9, scope: !48)
!61 = !DILocation(line: 119, column: 31, scope: !48)
!62 = !DILocation(line: 120, column: 31, scope: !48)
!63 = !DILocation(line: 126, column: 9, scope: !48)
!64 = !DILocation(line: 125, column: 31, scope: !48)
!65 = !DILocation(line: 130, column: 9, scope: !48)
!66 = !DILocation(line: 129, column: 31, scope: !48)
!67 = !DILocation(line: 134, column: 9, scope: !48)
!68 = !DILocation(line: 138, column: 9, scope: !48)
!69 = !DILocation(line: 142, column: 9, scope: !48)
!70 = !DILocation(line: 144, column: 5, scope: !48)
!71 = distinct !DISubprogram(name: "typed_result_to_i64", linkageName: "typed_result_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 152, column: 9, scope: !71)
!73 = !DILocation(line: 157, column: 9, scope: !71)
!74 = !DILocation(line: 160, column: 5, scope: !71)
!75 = !DILocation(line: 170, column: 9, scope: !37)
!76 = !DILocation(line: 174, column: 9, scope: !37)
!77 = !DILocation(line: 180, column: 9, scope: !37)
!78 = !DILocation(line: 178, column: 31, scope: !37)
!79 = !DILocation(line: 179, column: 31, scope: !37)
!80 = !DILocation(line: 185, column: 9, scope: !37)
!81 = !DILocation(line: 183, column: 31, scope: !37)
!82 = !DILocation(line: 184, column: 31, scope: !37)
!83 = !DILocation(line: 191, column: 9, scope: !37)
!84 = !DILocation(line: 189, column: 31, scope: !37)
!85 = !DILocation(line: 190, column: 31, scope: !37)
!86 = !DILocation(line: 196, column: 9, scope: !37)
!87 = !DILocation(line: 194, column: 31, scope: !37)
!88 = !DILocation(line: 195, column: 31, scope: !37)
!89 = !DILocation(line: 201, column: 9, scope: !37)
!90 = !DILocation(line: 200, column: 31, scope: !37)
!91 = !DILocation(line: 205, column: 9, scope: !37)
!92 = !DILocation(line: 204, column: 31, scope: !37)
!93 = !DILocation(line: 209, column: 9, scope: !37)
!94 = !DILocation(line: 213, column: 9, scope: !37)
!95 = !DILocation(line: 226, column: 9, scope: !37)
!96 = !DILocation(line: 224, column: 13, scope: !37)
!97 = !DILocation(line: 222, column: 17, scope: !37)
!98 = distinct !DISubprogram(name: "register_rt1", linkageName: "register_rt1", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100, !101}
!100 = !DILocalVariable(name: "params", scope: !98, file: !1, line: 268, type: !35)
!101 = !DILocalVariable(name: "fn_ty", scope: !98, file: !1, line: 270, type: !35)
!102 = !DILocation(line: 267, column: 40, scope: !98)
!103 = !DILocation(line: 268, column: 5, scope: !98)
!104 = !DILocation(line: 268, scope: !98)
!105 = !DILocation(line: 270, column: 5, scope: !98)
!106 = !DILocation(line: 270, scope: !98)
!107 = distinct !DISubprogram(name: "register_rt2", linkageName: "register_rt2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110}
!109 = !DILocalVariable(name: "params", scope: !107, file: !1, line: 278, type: !35)
!110 = !DILocalVariable(name: "fn_ty", scope: !107, file: !1, line: 281, type: !35)
!111 = !DILocation(line: 277, column: 40, scope: !107)
!112 = !DILocation(line: 278, column: 5, scope: !107)
!113 = !DILocation(line: 278, scope: !107)
!114 = !DILocation(line: 281, column: 5, scope: !107)
!115 = !DILocation(line: 281, scope: !107)
!116 = distinct !DISubprogram(name: "register_rt3", linkageName: "register_rt3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "params", scope: !116, file: !1, line: 289, type: !35)
!119 = !DILocalVariable(name: "fn_ty", scope: !116, file: !1, line: 293, type: !35)
!120 = !DILocation(line: 288, column: 40, scope: !116)
!121 = !DILocation(line: 289, column: 5, scope: !116)
!122 = !DILocation(line: 289, scope: !116)
!123 = !DILocation(line: 293, column: 5, scope: !116)
!124 = !DILocation(line: 293, scope: !116)
!125 = distinct !DISubprogram(name: "register_runtime_typed_fns", linkageName: "register_runtime_typed_fns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 300, column: 30, scope: !125)
