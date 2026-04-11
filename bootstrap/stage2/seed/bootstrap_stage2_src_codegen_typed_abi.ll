; ModuleID = 'bootstrap/stage2/src/codegen/typed_abi.vl'
source_filename = "bootstrap/stage2/src/codegen/typed_abi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"p.i64\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"r.i1\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"r.i8\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i16\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i32\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.f64\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i1\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i8\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.48 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.f64\00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.54 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.57 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.59 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"is_empty\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"eq\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.67 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.69 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_string_concat\00" }>
@.vstr.70 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlen\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.73 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_i64_to_string\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.75 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_string_from_ptr_len\00" }>
@.vstr.76 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.77 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_eq_str\00" }>
@.vstr.78 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.79 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_ne_str\00" }>
@.vstr.80 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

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

define i64 @typed_param_to_i64(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !6 {
entry:
  %builder = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %builder, align 8, !dbg !5
  %val = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %val, align 8, !dbg !5
  %type_name = alloca ptr, align 8, !dbg !5
  store ptr %2, ptr %type_name, align 8, !dbg !5
  %ty_i64 = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %ty_i64, align 8, !dbg !5
  %ty_ptr = alloca i64, align 8, !dbg !5
  store i64 %4, ptr %ty_ptr, align 8, !dbg !5
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !5
  %p.i64 = zext i1 %call to i64, !dbg !5
  %or.l = trunc i64 %p.i64 to i1, !dbg !5
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !5

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !5
  %p.i646 = zext i1 %call5 to i64, !dbg !5
  br label %or.merge, !dbg !5

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.i646, %or.rhs ], !dbg !5
  %cond = trunc i64 %or to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %or.merge
  %builder7 = load i64, ptr %builder, align 8, !dbg !7
  %val8 = load i64, ptr %val, align 8, !dbg !7
  %ty_i649 = load i64, ptr %ty_i64, align 8, !dbg !7
  %call10 = call i64 @LLVMBuildZExt(i64 %builder7, i64 %val8, i64 %ty_i649, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !7
  ret i64 %call10, !dbg !7

else:                                             ; preds = %or.merge
  br label %merge, !dbg !7

merge:                                            ; preds = %else
  %type_name11 = load ptr, ptr %type_name, align 8, !dbg !7
  %v.i6412 = ptrtoint ptr %type_name11 to i64, !dbg !7
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !7
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !7
  %p.i6415 = zext i1 %call14 to i64, !dbg !7
  %cond16 = trunc i64 %p.i6415 to i1, !dbg !7
  br i1 %cond16, label %then17, label %else18, !dbg !7

then17:                                           ; preds = %merge
  %builder20 = load i64, ptr %builder, align 8, !dbg !8
  %val21 = load i64, ptr %val, align 8, !dbg !8
  %ty_i6422 = load i64, ptr %ty_i64, align 8, !dbg !8
  %call23 = call i64 @LLVMBuildSExt(i64 %builder20, i64 %val21, i64 %ty_i6422, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !8
  ret i64 %call23, !dbg !8

else18:                                           ; preds = %merge
  br label %merge19, !dbg !8

merge19:                                          ; preds = %else18
  %type_name24 = load ptr, ptr %type_name, align 8, !dbg !8
  %v.i6425 = ptrtoint ptr %type_name24 to i64, !dbg !8
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !8
  %call27 = call i1 @__typed_str_eq(ptr %a.ptr26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !8
  %p.i6428 = zext i1 %call27 to i64, !dbg !8
  %cond29 = trunc i64 %p.i6428 to i1, !dbg !8
  br i1 %cond29, label %then30, label %else31, !dbg !8

then30:                                           ; preds = %merge19
  %builder33 = load i64, ptr %builder, align 8, !dbg !9
  %val34 = load i64, ptr %val, align 8, !dbg !9
  %ty_i6435 = load i64, ptr %ty_i64, align 8, !dbg !9
  %call36 = call i64 @LLVMBuildSExt(i64 %builder33, i64 %val34, i64 %ty_i6435, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !9
  ret i64 %call36, !dbg !9

else31:                                           ; preds = %merge19
  br label %merge32, !dbg !9

merge32:                                          ; preds = %else31
  %type_name37 = load ptr, ptr %type_name, align 8, !dbg !9
  %v.i6438 = ptrtoint ptr %type_name37 to i64, !dbg !9
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !9
  %call40 = call i1 @__typed_str_eq(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !9
  %p.i6441 = zext i1 %call40 to i64, !dbg !9
  %cond42 = trunc i64 %p.i6441 to i1, !dbg !9
  br i1 %cond42, label %then43, label %else44, !dbg !9

then43:                                           ; preds = %merge32
  %builder46 = load i64, ptr %builder, align 8, !dbg !10
  %val47 = load i64, ptr %val, align 8, !dbg !10
  %ty_i6448 = load i64, ptr %ty_i64, align 8, !dbg !10
  %call49 = call i64 @LLVMBuildSExt(i64 %builder46, i64 %val47, i64 %ty_i6448, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !10
  ret i64 %call49, !dbg !10

else44:                                           ; preds = %merge32
  br label %merge45, !dbg !10

merge45:                                          ; preds = %else44
  %type_name50 = load ptr, ptr %type_name, align 8, !dbg !10
  %v.i6451 = ptrtoint ptr %type_name50 to i64, !dbg !10
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !10
  %call53 = call i1 @__typed_str_eq(ptr %a.ptr52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !10
  %p.i6454 = zext i1 %call53 to i64, !dbg !10
  %or.l55 = trunc i64 %p.i6454 to i1, !dbg !10
  br i1 %or.l55, label %or.merge57, label %or.rhs56, !dbg !10

or.rhs56:                                         ; preds = %merge45
  %type_name58 = load ptr, ptr %type_name, align 8, !dbg !10
  %v.i6459 = ptrtoint ptr %type_name58 to i64, !dbg !10
  %a.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !10
  %call61 = call i1 @__typed_str_eq(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !10
  %p.i6462 = zext i1 %call61 to i64, !dbg !10
  br label %or.merge57, !dbg !10

or.merge57:                                       ; preds = %or.rhs56, %merge45
  %or63 = phi i64 [ 1, %merge45 ], [ %p.i6462, %or.rhs56 ], !dbg !10
  %cond64 = trunc i64 %or63 to i1, !dbg !10
  br i1 %cond64, label %then65, label %else66, !dbg !10

then65:                                           ; preds = %or.merge57
  %builder68 = load i64, ptr %builder, align 8, !dbg !11
  %val69 = load i64, ptr %val, align 8, !dbg !11
  %ty_i6470 = load i64, ptr %ty_i64, align 8, !dbg !11
  %call71 = call i64 @LLVMBuildZExt(i64 %builder68, i64 %val69, i64 %ty_i6470, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !11
  ret i64 %call71, !dbg !11

else66:                                           ; preds = %or.merge57
  br label %merge67, !dbg !11

merge67:                                          ; preds = %else66
  %type_name72 = load ptr, ptr %type_name, align 8, !dbg !11
  %v.i6473 = ptrtoint ptr %type_name72 to i64, !dbg !11
  %a.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !11
  %call75 = call i1 @__typed_str_eq(ptr %a.ptr74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !11
  %p.i6476 = zext i1 %call75 to i64, !dbg !11
  %cond77 = trunc i64 %p.i6476 to i1, !dbg !11
  br i1 %cond77, label %then78, label %else79, !dbg !11

then78:                                           ; preds = %merge67
  %builder81 = load i64, ptr %builder, align 8, !dbg !12
  %val82 = load i64, ptr %val, align 8, !dbg !12
  %ty_i6483 = load i64, ptr %ty_i64, align 8, !dbg !12
  %call84 = call i64 @LLVMBuildZExt(i64 %builder81, i64 %val82, i64 %ty_i6483, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !12
  ret i64 %call84, !dbg !12

else79:                                           ; preds = %merge67
  br label %merge80, !dbg !12

merge80:                                          ; preds = %else79
  %type_name85 = load ptr, ptr %type_name, align 8, !dbg !12
  %v.i6486 = ptrtoint ptr %type_name85 to i64, !dbg !12
  %a.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !12
  %call88 = call i1 @__typed_str_eq(ptr %a.ptr87, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %p.i6489 = zext i1 %call88 to i64, !dbg !12
  %cond90 = trunc i64 %p.i6489 to i1, !dbg !12
  br i1 %cond90, label %then91, label %else92, !dbg !12

then91:                                           ; preds = %merge80
  %builder94 = load i64, ptr %builder, align 8, !dbg !13
  %val95 = load i64, ptr %val, align 8, !dbg !13
  %ty_i6496 = load i64, ptr %ty_i64, align 8, !dbg !13
  %call97 = call i64 @LLVMBuildZExt(i64 %builder94, i64 %val95, i64 %ty_i6496, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !13
  ret i64 %call97, !dbg !13

else92:                                           ; preds = %merge80
  br label %merge93, !dbg !13

merge93:                                          ; preds = %else92
  %type_name98 = load ptr, ptr %type_name, align 8, !dbg !13
  %v.i6499 = ptrtoint ptr %type_name98 to i64, !dbg !13
  %a.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !13
  %call101 = call i1 @__typed_str_eq(ptr %a.ptr100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !13
  %p.i64102 = zext i1 %call101 to i64, !dbg !13
  %cond103 = trunc i64 %p.i64102 to i1, !dbg !13
  br i1 %cond103, label %then104, label %else105, !dbg !13

then104:                                          ; preds = %merge93
  %builder107 = load i64, ptr %builder, align 8, !dbg !14
  %val108 = load i64, ptr %val, align 8, !dbg !14
  %ty_i64109 = load i64, ptr %ty_i64, align 8, !dbg !14
  %call110 = call i64 @LLVMBuildBitCast(i64 %builder107, i64 %val108, i64 %ty_i64109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !14
  ret i64 %call110, !dbg !14

else105:                                          ; preds = %merge93
  br label %merge106, !dbg !14

merge106:                                         ; preds = %else105
  %type_name111 = load ptr, ptr %type_name, align 8, !dbg !14
  %v.i64112 = ptrtoint ptr %type_name111 to i64, !dbg !14
  %a.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !14
  %call114 = call i1 @is_ptr_type(ptr %a.ptr113), !dbg !14
  %p.i64115 = zext i1 %call114 to i64, !dbg !14
  %cond116 = trunc i64 %p.i64115 to i1, !dbg !14
  br i1 %cond116, label %then117, label %else118, !dbg !14

then117:                                          ; preds = %merge106
  %val120 = load i64, ptr %val, align 8, !dbg !15
  ret i64 %val120, !dbg !15

else118:                                          ; preds = %merge106
  br label %merge119, !dbg !15

merge119:                                         ; preds = %else118
  %val121 = load i64, ptr %val, align 8, !dbg !16
  ret i64 %val121, !dbg !16
}

define internal i1 @is_ptr_type(ptr %0) !dbg !17 {
entry:
  %name = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %name, align 8, !dbg !21
  %name1 = load ptr, ptr %name, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !21
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !21
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !21
  %p.i64 = zext i1 %call to i64, !dbg !21
  %cond = trunc i64 %p.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i1 true, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !23
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !23
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !23
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !23
  %p.i646 = zext i1 %call5 to i64, !dbg !23
  %cond7 = trunc i64 %p.i646 to i1, !dbg !23
  br i1 %cond7, label %then8, label %else9, !dbg !23

then8:                                            ; preds = %merge
  ret i1 true, !dbg !24

else9:                                            ; preds = %merge
  br label %merge10, !dbg !24

merge10:                                          ; preds = %else9
  %name11 = load ptr, ptr %name, align 8, !dbg !24
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !24
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !24
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !24
  %p.i6415 = zext i1 %call14 to i64, !dbg !24
  %cond16 = trunc i64 %p.i6415 to i1, !dbg !24
  br i1 %cond16, label %then17, label %else18, !dbg !24

then17:                                           ; preds = %merge10
  ret i1 true, !dbg !25

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !25

merge19:                                          ; preds = %else18
  %name20 = load ptr, ptr %name, align 8, !dbg !25
  %v.i6421 = ptrtoint ptr %name20 to i64, !dbg !25
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !25
  %call23 = call i1 @__typed_str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %p.i6424 = zext i1 %call23 to i64, !dbg !25
  %cond25 = trunc i64 %p.i6424 to i1, !dbg !25
  br i1 %cond25, label %then26, label %else27, !dbg !25

then26:                                           ; preds = %merge19
  ret i1 true, !dbg !26

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !26

merge28:                                          ; preds = %else27
  %name29 = load ptr, ptr %name, align 8, !dbg !26
  %v.i6430 = ptrtoint ptr %name29 to i64, !dbg !26
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !26
  %call32 = call i1 @__typed_str_eq(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %p.i6433 = zext i1 %call32 to i64, !dbg !26
  %cond34 = trunc i64 %p.i6433 to i1, !dbg !26
  br i1 %cond34, label %then35, label %else36, !dbg !26

then35:                                           ; preds = %merge28
  ret i1 true, !dbg !27

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !27

merge37:                                          ; preds = %else36
  %name38 = load ptr, ptr %name, align 8, !dbg !27
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !27
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !27
  %call41 = call i64 @strlen(ptr %a.ptr40), !dbg !27
  %gt = icmp sgt i64 %call41, 0, !dbg !27
  %gt.i64 = zext i1 %gt to i64, !dbg !27
  %cond42 = trunc i64 %gt.i64 to i1, !dbg !27
  br i1 %cond42, label %then43, label %else44, !dbg !27

then43:                                           ; preds = %merge37
  %name46 = load ptr, ptr %name, align 8, !dbg !27
  %v.i6447 = ptrtoint ptr %name46 to i64, !dbg !27
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !27
  %call49 = call i64 @byte_at(ptr %a.ptr48, i64 0), !dbg !27
  %eq = icmp eq i64 %call49, 38, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond50 = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond50, label %then51, label %else52, !dbg !27

else44:                                           ; preds = %merge37
  br label %merge45, !dbg !28

merge45:                                          ; preds = %else44, %merge53
  %ifval = phi i64 [ 0, %merge53 ], [ 0, %else44 ], !dbg !28
  %name54 = load ptr, ptr %name, align 8, !dbg !28
  %v.i6455 = ptrtoint ptr %name54 to i64, !dbg !28
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !28
  %call57 = call i64 @strlen(ptr %a.ptr56), !dbg !28
  %gt58 = icmp sgt i64 %call57, 0, !dbg !28
  %gt.i6459 = zext i1 %gt58 to i64, !dbg !28
  %cond60 = trunc i64 %gt.i6459 to i1, !dbg !28
  br i1 %cond60, label %then61, label %else62, !dbg !28

then51:                                           ; preds = %then43
  ret i1 true, !dbg !28

else52:                                           ; preds = %then43
  br label %merge53, !dbg !28

merge53:                                          ; preds = %else52
  br label %merge45, !dbg !28

then61:                                           ; preds = %merge45
  %name64 = load ptr, ptr %name, align 8, !dbg !29
  %v.i6465 = ptrtoint ptr %name64 to i64, !dbg !29
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !29
  %call67 = call i64 @byte_at(ptr %a.ptr66, i64 0), !dbg !29
  %first = alloca i64, align 8, !dbg !29
  store i64 %call67, ptr %first, align 8, !dbg !29
    #dbg_declare(ptr %first, !19, !DIExpression(), !30)
  %ge = icmp sge i64 %call67, 65, !dbg !29
  %ge.i64 = zext i1 %ge to i64, !dbg !29
  %and.l = trunc i64 %ge.i64 to i1, !dbg !29
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !29

else62:                                           ; preds = %merge45
  br label %merge63, !dbg !31

merge63:                                          ; preds = %else62, %merge71
  %ifval72 = phi i64 [ 0, %merge71 ], [ 0, %else62 ], !dbg !31
  ret i1 false, !dbg !32

and.rhs:                                          ; preds = %then61
  %le = icmp sle i64 %call67, 90, !dbg !29
  %le.i64 = zext i1 %le to i64, !dbg !29
  %and.r = trunc i64 %le.i64 to i1, !dbg !29
  br label %and.merge, !dbg !29

and.merge:                                        ; preds = %and.rhs, %then61
  %and = phi i64 [ 0, %then61 ], [ %le.i64, %and.rhs ], !dbg !29
  %cond68 = trunc i64 %and to i1, !dbg !29
  br i1 %cond68, label %then69, label %else70, !dbg !29

then69:                                           ; preds = %and.merge
  ret i1 true, !dbg !31

else70:                                           ; preds = %and.merge
  br label %merge71, !dbg !31

merge71:                                          ; preds = %else70
  br label %merge63, !dbg !31
}

define i64 @i64_to_typed_ret(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8) !dbg !33 {
entry:
  %builder = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %builder, align 8, !dbg !16
  %val = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %val, align 8, !dbg !16
  %type_name = alloca ptr, align 8, !dbg !16
  store ptr %2, ptr %type_name, align 8, !dbg !16
  %ty_i1 = alloca i64, align 8, !dbg !16
  store i64 %3, ptr %ty_i1, align 8, !dbg !16
  %ty_i8 = alloca i64, align 8, !dbg !16
  store i64 %4, ptr %ty_i8, align 8, !dbg !16
  %ty_i16 = alloca i64, align 8, !dbg !16
  store i64 %5, ptr %ty_i16, align 8, !dbg !16
  %ty_i32 = alloca i64, align 8, !dbg !16
  store i64 %6, ptr %ty_i32, align 8, !dbg !16
  %ty_f64 = alloca i64, align 8, !dbg !16
  store i64 %7, ptr %ty_f64, align 8, !dbg !16
  %ty_ptr = alloca i64, align 8, !dbg !16
  store i64 %8, ptr %ty_ptr, align 8, !dbg !16
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !16
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !16
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !16
  %p.i64 = zext i1 %call to i64, !dbg !16
  %or.l = trunc i64 %p.i64 to i1, !dbg !16
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !16

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !16
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !16
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !16
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !16
  %p.i646 = zext i1 %call5 to i64, !dbg !16
  br label %or.merge, !dbg !16

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.i646, %or.rhs ], !dbg !16
  %cond = trunc i64 %or to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %or.merge
  %builder7 = load i64, ptr %builder, align 8, !dbg !34
  %val8 = load i64, ptr %val, align 8, !dbg !34
  %ty_i19 = load i64, ptr %ty_i1, align 8, !dbg !34
  %call10 = call i64 @LLVMBuildTrunc(i64 %builder7, i64 %val8, i64 %ty_i19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !34
  ret i64 %call10, !dbg !34

else:                                             ; preds = %or.merge
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %type_name11 = load ptr, ptr %type_name, align 8, !dbg !34
  %v.i6412 = ptrtoint ptr %type_name11 to i64, !dbg !34
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !34
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !34
  %p.i6415 = zext i1 %call14 to i64, !dbg !34
  %or.l16 = trunc i64 %p.i6415 to i1, !dbg !34
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !34

or.rhs17:                                         ; preds = %merge
  %type_name19 = load ptr, ptr %type_name, align 8, !dbg !34
  %v.i6420 = ptrtoint ptr %type_name19 to i64, !dbg !34
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !34
  %call22 = call i1 @__typed_str_eq(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !34
  %p.i6423 = zext i1 %call22 to i64, !dbg !34
  br label %or.merge18, !dbg !34

or.merge18:                                       ; preds = %or.rhs17, %merge
  %or24 = phi i64 [ 1, %merge ], [ %p.i6423, %or.rhs17 ], !dbg !34
  %or.l25 = trunc i64 %or24 to i1, !dbg !34
  br i1 %or.l25, label %or.merge27, label %or.rhs26, !dbg !34

or.rhs26:                                         ; preds = %or.merge18
  %type_name28 = load ptr, ptr %type_name, align 8, !dbg !34
  %v.i6429 = ptrtoint ptr %type_name28 to i64, !dbg !34
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !34
  %call31 = call i1 @__typed_str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !34
  %p.i6432 = zext i1 %call31 to i64, !dbg !34
  br label %or.merge27, !dbg !34

or.merge27:                                       ; preds = %or.rhs26, %or.merge18
  %or33 = phi i64 [ 1, %or.merge18 ], [ %p.i6432, %or.rhs26 ], !dbg !34
  %cond34 = trunc i64 %or33 to i1, !dbg !34
  br i1 %cond34, label %then35, label %else36, !dbg !34

then35:                                           ; preds = %or.merge27
  %builder38 = load i64, ptr %builder, align 8, !dbg !35
  %val39 = load i64, ptr %val, align 8, !dbg !35
  %ty_i840 = load i64, ptr %ty_i8, align 8, !dbg !35
  %call41 = call i64 @LLVMBuildTrunc(i64 %builder38, i64 %val39, i64 %ty_i840, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !35
  ret i64 %call41, !dbg !35

else36:                                           ; preds = %or.merge27
  br label %merge37, !dbg !35

merge37:                                          ; preds = %else36
  %type_name42 = load ptr, ptr %type_name, align 8, !dbg !35
  %v.i6443 = ptrtoint ptr %type_name42 to i64, !dbg !35
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !35
  %call45 = call i1 @__typed_str_eq(ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !35
  %p.i6446 = zext i1 %call45 to i64, !dbg !35
  %or.l47 = trunc i64 %p.i6446 to i1, !dbg !35
  br i1 %or.l47, label %or.merge49, label %or.rhs48, !dbg !35

or.rhs48:                                         ; preds = %merge37
  %type_name50 = load ptr, ptr %type_name, align 8, !dbg !35
  %v.i6451 = ptrtoint ptr %type_name50 to i64, !dbg !35
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !35
  %call53 = call i1 @__typed_str_eq(ptr %a.ptr52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !35
  %p.i6454 = zext i1 %call53 to i64, !dbg !35
  br label %or.merge49, !dbg !35

or.merge49:                                       ; preds = %or.rhs48, %merge37
  %or55 = phi i64 [ 1, %merge37 ], [ %p.i6454, %or.rhs48 ], !dbg !35
  %cond56 = trunc i64 %or55 to i1, !dbg !35
  br i1 %cond56, label %then57, label %else58, !dbg !35

then57:                                           ; preds = %or.merge49
  %builder60 = load i64, ptr %builder, align 8, !dbg !36
  %val61 = load i64, ptr %val, align 8, !dbg !36
  %ty_i1662 = load i64, ptr %ty_i16, align 8, !dbg !36
  %call63 = call i64 @LLVMBuildTrunc(i64 %builder60, i64 %val61, i64 %ty_i1662, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !36
  ret i64 %call63, !dbg !36

else58:                                           ; preds = %or.merge49
  br label %merge59, !dbg !36

merge59:                                          ; preds = %else58
  %type_name64 = load ptr, ptr %type_name, align 8, !dbg !36
  %v.i6465 = ptrtoint ptr %type_name64 to i64, !dbg !36
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !36
  %call67 = call i1 @__typed_str_eq(ptr %a.ptr66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %p.i6468 = zext i1 %call67 to i64, !dbg !36
  %or.l69 = trunc i64 %p.i6468 to i1, !dbg !36
  br i1 %or.l69, label %or.merge71, label %or.rhs70, !dbg !36

or.rhs70:                                         ; preds = %merge59
  %type_name72 = load ptr, ptr %type_name, align 8, !dbg !36
  %v.i6473 = ptrtoint ptr %type_name72 to i64, !dbg !36
  %a.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !36
  %call75 = call i1 @__typed_str_eq(ptr %a.ptr74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %p.i6476 = zext i1 %call75 to i64, !dbg !36
  br label %or.merge71, !dbg !36

or.merge71:                                       ; preds = %or.rhs70, %merge59
  %or77 = phi i64 [ 1, %merge59 ], [ %p.i6476, %or.rhs70 ], !dbg !36
  %cond78 = trunc i64 %or77 to i1, !dbg !36
  br i1 %cond78, label %then79, label %else80, !dbg !36

then79:                                           ; preds = %or.merge71
  %builder82 = load i64, ptr %builder, align 8, !dbg !37
  %val83 = load i64, ptr %val, align 8, !dbg !37
  %ty_i3284 = load i64, ptr %ty_i32, align 8, !dbg !37
  %call85 = call i64 @LLVMBuildTrunc(i64 %builder82, i64 %val83, i64 %ty_i3284, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !37
  ret i64 %call85, !dbg !37

else80:                                           ; preds = %or.merge71
  br label %merge81, !dbg !37

merge81:                                          ; preds = %else80
  %type_name86 = load ptr, ptr %type_name, align 8, !dbg !37
  %v.i6487 = ptrtoint ptr %type_name86 to i64, !dbg !37
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !37
  %call89 = call i1 @__typed_str_eq(ptr %a.ptr88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !37
  %p.i6490 = zext i1 %call89 to i64, !dbg !37
  %cond91 = trunc i64 %p.i6490 to i1, !dbg !37
  br i1 %cond91, label %then92, label %else93, !dbg !37

then92:                                           ; preds = %merge81
  %builder95 = load i64, ptr %builder, align 8, !dbg !38
  %val96 = load i64, ptr %val, align 8, !dbg !38
  %ty_f6497 = load i64, ptr %ty_f64, align 8, !dbg !38
  %call98 = call i64 @LLVMBuildBitCast(i64 %builder95, i64 %val96, i64 %ty_f6497, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !38
  ret i64 %call98, !dbg !38

else93:                                           ; preds = %merge81
  br label %merge94, !dbg !38

merge94:                                          ; preds = %else93
  %type_name99 = load ptr, ptr %type_name, align 8, !dbg !38
  %v.i64100 = ptrtoint ptr %type_name99 to i64, !dbg !38
  %a.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !38
  %call102 = call i1 @is_ptr_type(ptr %a.ptr101), !dbg !38
  %p.i64103 = zext i1 %call102 to i64, !dbg !38
  %cond104 = trunc i64 %p.i64103 to i1, !dbg !38
  br i1 %cond104, label %then105, label %else106, !dbg !38

then105:                                          ; preds = %merge94
  %val108 = load i64, ptr %val, align 8, !dbg !39
  ret i64 %val108, !dbg !39

else106:                                          ; preds = %merge94
  br label %merge107, !dbg !39

merge107:                                         ; preds = %else106
  %val109 = load i64, ptr %val, align 8, !dbg !40
  ret i64 %val109, !dbg !40
}

define i64 @typed_result_to_i64(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !41 {
entry:
  %builder = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %builder, align 8, !dbg !40
  %val = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %val, align 8, !dbg !40
  %type_name = alloca ptr, align 8, !dbg !40
  store ptr %2, ptr %type_name, align 8, !dbg !40
  %ty_i64 = alloca i64, align 8, !dbg !40
  store i64 %3, ptr %ty_i64, align 8, !dbg !40
  %ty_ptr = alloca i64, align 8, !dbg !40
  store i64 %4, ptr %ty_ptr, align 8, !dbg !40
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !40
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !40
  %p.i64 = zext i1 %call to i64, !dbg !40
  %or.l = trunc i64 %p.i64 to i1, !dbg !40
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !40

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !40
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !40
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !40
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !40
  %p.i646 = zext i1 %call5 to i64, !dbg !40
  br label %or.merge, !dbg !40

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.i646, %or.rhs ], !dbg !40
  %cond = trunc i64 %or to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %or.merge
  %ty_i647 = load i64, ptr %ty_i64, align 8, !dbg !42
  %call8 = call i64 @LLVMConstInt(i64 %ty_i647, i64 0, i64 0), !dbg !42
  ret i64 %call8, !dbg !42

else:                                             ; preds = %or.merge
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !42
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !42
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !42
  %call12 = call i1 @is_ptr_type(ptr %a.ptr11), !dbg !42
  %p.i6413 = zext i1 %call12 to i64, !dbg !42
  %cond14 = trunc i64 %p.i6413 to i1, !dbg !42
  br i1 %cond14, label %then15, label %else16, !dbg !42

then15:                                           ; preds = %merge
  %builder18 = load i64, ptr %builder, align 8, !dbg !43
  %val19 = load i64, ptr %val, align 8, !dbg !43
  %ty_i6420 = load i64, ptr %ty_i64, align 8, !dbg !43
  %call21 = call i64 @LLVMBuildPtrToInt(i64 %builder18, i64 %val19, i64 %ty_i6420, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !43
  ret i64 %call21, !dbg !43

else16:                                           ; preds = %merge
  br label %merge17, !dbg !43

merge17:                                          ; preds = %else16
  %builder22 = load i64, ptr %builder, align 8, !dbg !44
  %val23 = load i64, ptr %val, align 8, !dbg !44
  %type_name24 = load ptr, ptr %type_name, align 8, !dbg !44
  %v.i6425 = ptrtoint ptr %type_name24 to i64, !dbg !44
  %ty_i6426 = load i64, ptr %ty_i64, align 8, !dbg !44
  %ty_ptr27 = load i64, ptr %ty_ptr, align 8, !dbg !44
  %a.ptr28 = inttoptr i64 %v.i6425 to ptr, !dbg !44
  %call29 = call i64 @typed_param_to_i64(i64 %builder22, i64 %val23, ptr %a.ptr28, i64 %ty_i6426, i64 %ty_ptr27), !dbg !44
  ret i64 %call29, !dbg !44
}

define i64 @i64_to_typed_arg(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8) !dbg !22 {
entry:
  %builder = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %builder, align 8, !dbg !44
  %val = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %val, align 8, !dbg !44
  %type_name = alloca ptr, align 8, !dbg !44
  store ptr %2, ptr %type_name, align 8, !dbg !44
  %ty_i1 = alloca i64, align 8, !dbg !44
  store i64 %3, ptr %ty_i1, align 8, !dbg !44
  %ty_i8 = alloca i64, align 8, !dbg !44
  store i64 %4, ptr %ty_i8, align 8, !dbg !44
  %ty_i16 = alloca i64, align 8, !dbg !44
  store i64 %5, ptr %ty_i16, align 8, !dbg !44
  %ty_i32 = alloca i64, align 8, !dbg !44
  store i64 %6, ptr %ty_i32, align 8, !dbg !44
  %ty_f64 = alloca i64, align 8, !dbg !44
  store i64 %7, ptr %ty_f64, align 8, !dbg !44
  %ty_ptr = alloca i64, align 8, !dbg !44
  store i64 %8, ptr %ty_ptr, align 8, !dbg !44
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !44
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %call = call i1 @__typed_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !44
  %p.i64 = zext i1 %call to i64, !dbg !44
  %or.l = trunc i64 %p.i64 to i1, !dbg !44
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !44

or.rhs:                                           ; preds = %entry
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !44
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !44
  %call5 = call i1 @__typed_str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !44
  %p.i646 = zext i1 %call5 to i64, !dbg !44
  br label %or.merge, !dbg !44

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.i646, %or.rhs ], !dbg !44
  %cond = trunc i64 %or to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %or.merge
  %builder7 = load i64, ptr %builder, align 8, !dbg !45
  %val8 = load i64, ptr %val, align 8, !dbg !45
  %ty_i19 = load i64, ptr %ty_i1, align 8, !dbg !45
  %call10 = call i64 @LLVMBuildTrunc(i64 %builder7, i64 %val8, i64 %ty_i19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !45
  ret i64 %call10, !dbg !45

else:                                             ; preds = %or.merge
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %type_name11 = load ptr, ptr %type_name, align 8, !dbg !45
  %v.i6412 = ptrtoint ptr %type_name11 to i64, !dbg !45
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !45
  %call14 = call i1 @__typed_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %p.i6415 = zext i1 %call14 to i64, !dbg !45
  %or.l16 = trunc i64 %p.i6415 to i1, !dbg !45
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !45

or.rhs17:                                         ; preds = %merge
  %type_name19 = load ptr, ptr %type_name, align 8, !dbg !45
  %v.i6420 = ptrtoint ptr %type_name19 to i64, !dbg !45
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !45
  %call22 = call i1 @__typed_str_eq(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %p.i6423 = zext i1 %call22 to i64, !dbg !45
  br label %or.merge18, !dbg !45

or.merge18:                                       ; preds = %or.rhs17, %merge
  %or24 = phi i64 [ 1, %merge ], [ %p.i6423, %or.rhs17 ], !dbg !45
  %or.l25 = trunc i64 %or24 to i1, !dbg !45
  br i1 %or.l25, label %or.merge27, label %or.rhs26, !dbg !45

or.rhs26:                                         ; preds = %or.merge18
  %type_name28 = load ptr, ptr %type_name, align 8, !dbg !45
  %v.i6429 = ptrtoint ptr %type_name28 to i64, !dbg !45
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !45
  %call31 = call i1 @__typed_str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %p.i6432 = zext i1 %call31 to i64, !dbg !45
  br label %or.merge27, !dbg !45

or.merge27:                                       ; preds = %or.rhs26, %or.merge18
  %or33 = phi i64 [ 1, %or.merge18 ], [ %p.i6432, %or.rhs26 ], !dbg !45
  %cond34 = trunc i64 %or33 to i1, !dbg !45
  br i1 %cond34, label %then35, label %else36, !dbg !45

then35:                                           ; preds = %or.merge27
  %builder38 = load i64, ptr %builder, align 8, !dbg !46
  %val39 = load i64, ptr %val, align 8, !dbg !46
  %ty_i840 = load i64, ptr %ty_i8, align 8, !dbg !46
  %call41 = call i64 @LLVMBuildTrunc(i64 %builder38, i64 %val39, i64 %ty_i840, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !46
  ret i64 %call41, !dbg !46

else36:                                           ; preds = %or.merge27
  br label %merge37, !dbg !46

merge37:                                          ; preds = %else36
  %type_name42 = load ptr, ptr %type_name, align 8, !dbg !46
  %v.i6443 = ptrtoint ptr %type_name42 to i64, !dbg !46
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !46
  %call45 = call i1 @__typed_str_eq(ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !46
  %p.i6446 = zext i1 %call45 to i64, !dbg !46
  %or.l47 = trunc i64 %p.i6446 to i1, !dbg !46
  br i1 %or.l47, label %or.merge49, label %or.rhs48, !dbg !46

or.rhs48:                                         ; preds = %merge37
  %type_name50 = load ptr, ptr %type_name, align 8, !dbg !46
  %v.i6451 = ptrtoint ptr %type_name50 to i64, !dbg !46
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !46
  %call53 = call i1 @__typed_str_eq(ptr %a.ptr52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !46
  %p.i6454 = zext i1 %call53 to i64, !dbg !46
  br label %or.merge49, !dbg !46

or.merge49:                                       ; preds = %or.rhs48, %merge37
  %or55 = phi i64 [ 1, %merge37 ], [ %p.i6454, %or.rhs48 ], !dbg !46
  %cond56 = trunc i64 %or55 to i1, !dbg !46
  br i1 %cond56, label %then57, label %else58, !dbg !46

then57:                                           ; preds = %or.merge49
  %builder60 = load i64, ptr %builder, align 8, !dbg !47
  %val61 = load i64, ptr %val, align 8, !dbg !47
  %ty_i1662 = load i64, ptr %ty_i16, align 8, !dbg !47
  %call63 = call i64 @LLVMBuildTrunc(i64 %builder60, i64 %val61, i64 %ty_i1662, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !47
  ret i64 %call63, !dbg !47

else58:                                           ; preds = %or.merge49
  br label %merge59, !dbg !47

merge59:                                          ; preds = %else58
  %type_name64 = load ptr, ptr %type_name, align 8, !dbg !47
  %v.i6465 = ptrtoint ptr %type_name64 to i64, !dbg !47
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !47
  %call67 = call i1 @__typed_str_eq(ptr %a.ptr66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !47
  %p.i6468 = zext i1 %call67 to i64, !dbg !47
  %or.l69 = trunc i64 %p.i6468 to i1, !dbg !47
  br i1 %or.l69, label %or.merge71, label %or.rhs70, !dbg !47

or.rhs70:                                         ; preds = %merge59
  %type_name72 = load ptr, ptr %type_name, align 8, !dbg !47
  %v.i6473 = ptrtoint ptr %type_name72 to i64, !dbg !47
  %a.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !47
  %call75 = call i1 @__typed_str_eq(ptr %a.ptr74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !47
  %p.i6476 = zext i1 %call75 to i64, !dbg !47
  br label %or.merge71, !dbg !47

or.merge71:                                       ; preds = %or.rhs70, %merge59
  %or77 = phi i64 [ 1, %merge59 ], [ %p.i6476, %or.rhs70 ], !dbg !47
  %cond78 = trunc i64 %or77 to i1, !dbg !47
  br i1 %cond78, label %then79, label %else80, !dbg !47

then79:                                           ; preds = %or.merge71
  %builder82 = load i64, ptr %builder, align 8, !dbg !48
  %val83 = load i64, ptr %val, align 8, !dbg !48
  %ty_i3284 = load i64, ptr %ty_i32, align 8, !dbg !48
  %call85 = call i64 @LLVMBuildTrunc(i64 %builder82, i64 %val83, i64 %ty_i3284, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !48
  ret i64 %call85, !dbg !48

else80:                                           ; preds = %or.merge71
  br label %merge81, !dbg !48

merge81:                                          ; preds = %else80
  %type_name86 = load ptr, ptr %type_name, align 8, !dbg !48
  %v.i6487 = ptrtoint ptr %type_name86 to i64, !dbg !48
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !48
  %call89 = call i1 @__typed_str_eq(ptr %a.ptr88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !48
  %p.i6490 = zext i1 %call89 to i64, !dbg !48
  %cond91 = trunc i64 %p.i6490 to i1, !dbg !48
  br i1 %cond91, label %then92, label %else93, !dbg !48

then92:                                           ; preds = %merge81
  %builder95 = load i64, ptr %builder, align 8, !dbg !49
  %val96 = load i64, ptr %val, align 8, !dbg !49
  %ty_f6497 = load i64, ptr %ty_f64, align 8, !dbg !49
  %call98 = call i64 @LLVMBuildBitCast(i64 %builder95, i64 %val96, i64 %ty_f6497, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !49
  ret i64 %call98, !dbg !49

else93:                                           ; preds = %merge81
  br label %merge94, !dbg !49

merge94:                                          ; preds = %else93
  %type_name99 = load ptr, ptr %type_name, align 8, !dbg !49
  %v.i64100 = ptrtoint ptr %type_name99 to i64, !dbg !49
  %a.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !49
  %call102 = call i1 @is_ptr_type(ptr %a.ptr101), !dbg !49
  %p.i64103 = zext i1 %call102 to i64, !dbg !49
  %cond104 = trunc i64 %p.i64103 to i1, !dbg !49
  br i1 %cond104, label %then105, label %else106, !dbg !49

then105:                                          ; preds = %merge94
  %builder108 = load i64, ptr %builder, align 8, !dbg !50
  %val109 = load i64, ptr %val, align 8, !dbg !50
  %ty_ptr110 = load i64, ptr %ty_ptr, align 8, !dbg !50
  %call111 = call i64 @LLVMBuildIntToPtr(i64 %builder108, i64 %val109, i64 %ty_ptr110, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !50
  ret i64 %call111, !dbg !50

else106:                                          ; preds = %merge94
  br label %merge107, !dbg !50

merge107:                                         ; preds = %else106
  %val112 = load i64, ptr %val, align 8, !dbg !21
  ret i64 %val112, !dbg !21
}

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

define internal void @register_rt1(ptr %0, ptr %1, i64 %2, i64 %3, ptr %4) !dbg !51 {
entry:
  %ctx = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %ctx, align 8, !dbg !32
  %name = alloca ptr, align 8, !dbg !32
  store ptr %1, ptr %name, align 8, !dbg !32
  %ret_ty = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %ret_ty, align 8, !dbg !32
  %p0 = alloca i64, align 8, !dbg !32
  store i64 %3, ptr %p0, align 8, !dbg !32
  %ret_name = alloca ptr, align 8, !dbg !32
  store ptr %4, ptr %ret_name, align 8, !dbg !32
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !32
  %name2 = load ptr, ptr %name, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !32
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !32
  %ne = icmp ne i64 %call, 0, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %cond = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret void, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !56
  %call3 = call i64 @List.new(), !dbg !56
  store i64 %call3, ptr %params, align 8, !dbg !56
    #dbg_declare(ptr %params, !53, !DIExpression(), !57)
  %params4 = load i64, ptr %params, align 8, !dbg !56
  %p05 = load i64, ptr %p0, align 8, !dbg !56
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !56
  %ret_ty7 = load i64, ptr %ret_ty, align 8, !dbg !58
  %params8 = load i64, ptr %params, align 8, !dbg !58
  %call9 = call i64 @vela_make_fn_type_typed(i64 %ret_ty7, i64 %params8, i64 0), !dbg !58
  %fn_ty = alloca i64, align 8, !dbg !58
  store i64 %call9, ptr %fn_ty, align 8, !dbg !58
    #dbg_declare(ptr %fn_ty, !54, !DIExpression(), !59)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !58
  %name11 = load ptr, ptr %name, align 8, !dbg !58
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !58
  %call13 = call i64 @CodegenCtx.register_fn_type(i64 %ctx10, i64 %v.i6412, i64 %call9), !dbg !58
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !58
  %name15 = load ptr, ptr %name, align 8, !dbg !58
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !58
  %ret_name17 = load ptr, ptr %ret_name, align 8, !dbg !58
  %v.i6418 = ptrtoint ptr %ret_name17 to i64, !dbg !58
  %call19 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx14, i64 %v.i6416, i64 %v.i6418), !dbg !58
  ret void, !dbg !58
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

define internal void @register_rt2(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, ptr %5) !dbg !60 {
entry:
  %ctx = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %ctx, align 8, !dbg !58
  %name = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %name, align 8, !dbg !58
  %ret_ty = alloca i64, align 8, !dbg !58
  store i64 %2, ptr %ret_ty, align 8, !dbg !58
  %p0 = alloca i64, align 8, !dbg !58
  store i64 %3, ptr %p0, align 8, !dbg !58
  %p1 = alloca i64, align 8, !dbg !58
  store i64 %4, ptr %p1, align 8, !dbg !58
  %ret_name = alloca ptr, align 8, !dbg !58
  store ptr %5, ptr %ret_name, align 8, !dbg !58
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !58
  %name2 = load ptr, ptr %name, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !58
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !58
  %ne = icmp ne i64 %call, 0, !dbg !58
  %ne.i64 = zext i1 %ne to i64, !dbg !58
  %cond = trunc i64 %ne.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret void, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !65
  %call3 = call i64 @List.new(), !dbg !65
  store i64 %call3, ptr %params, align 8, !dbg !65
    #dbg_declare(ptr %params, !62, !DIExpression(), !66)
  %params4 = load i64, ptr %params, align 8, !dbg !65
  %p05 = load i64, ptr %p0, align 8, !dbg !65
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !65
  %params7 = load i64, ptr %params, align 8, !dbg !65
  %p18 = load i64, ptr %p1, align 8, !dbg !65
  %call9 = call i64 @List.push(i64 %params7, i64 %p18), !dbg !65
  %ret_ty10 = load i64, ptr %ret_ty, align 8, !dbg !67
  %params11 = load i64, ptr %params, align 8, !dbg !67
  %call12 = call i64 @vela_make_fn_type_typed(i64 %ret_ty10, i64 %params11, i64 0), !dbg !67
  %fn_ty = alloca i64, align 8, !dbg !67
  store i64 %call12, ptr %fn_ty, align 8, !dbg !67
    #dbg_declare(ptr %fn_ty, !63, !DIExpression(), !68)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !67
  %name14 = load ptr, ptr %name, align 8, !dbg !67
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !67
  %call16 = call i64 @CodegenCtx.register_fn_type(i64 %ctx13, i64 %v.i6415, i64 %call12), !dbg !67
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !67
  %name18 = load ptr, ptr %name, align 8, !dbg !67
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !67
  %ret_name20 = load ptr, ptr %ret_name, align 8, !dbg !67
  %v.i6421 = ptrtoint ptr %ret_name20 to i64, !dbg !67
  %call22 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx17, i64 %v.i6419, i64 %v.i6421), !dbg !67
  ret void, !dbg !67
}

define internal void @register_rt3(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i64 %5, ptr %6) !dbg !69 {
entry:
  %ctx = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %ctx, align 8, !dbg !67
  %name = alloca ptr, align 8, !dbg !67
  store ptr %1, ptr %name, align 8, !dbg !67
  %ret_ty = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %ret_ty, align 8, !dbg !67
  %p0 = alloca i64, align 8, !dbg !67
  store i64 %3, ptr %p0, align 8, !dbg !67
  %p1 = alloca i64, align 8, !dbg !67
  store i64 %4, ptr %p1, align 8, !dbg !67
  %p2 = alloca i64, align 8, !dbg !67
  store i64 %5, ptr %p2, align 8, !dbg !67
  %ret_name = alloca ptr, align 8, !dbg !67
  store ptr %6, ptr %ret_name, align 8, !dbg !67
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !67
  %name2 = load ptr, ptr %name, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !67
  %call = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !67
  %ne = icmp ne i64 %call, 0, !dbg !67
  %ne.i64 = zext i1 %ne to i64, !dbg !67
  %cond = trunc i64 %ne.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret void, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !74
  %call3 = call i64 @List.new(), !dbg !74
  store i64 %call3, ptr %params, align 8, !dbg !74
    #dbg_declare(ptr %params, !71, !DIExpression(), !75)
  %params4 = load i64, ptr %params, align 8, !dbg !74
  %p05 = load i64, ptr %p0, align 8, !dbg !74
  %call6 = call i64 @List.push(i64 %params4, i64 %p05), !dbg !74
  %params7 = load i64, ptr %params, align 8, !dbg !74
  %p18 = load i64, ptr %p1, align 8, !dbg !74
  %call9 = call i64 @List.push(i64 %params7, i64 %p18), !dbg !74
  %params10 = load i64, ptr %params, align 8, !dbg !74
  %p211 = load i64, ptr %p2, align 8, !dbg !74
  %call12 = call i64 @List.push(i64 %params10, i64 %p211), !dbg !74
  %ret_ty13 = load i64, ptr %ret_ty, align 8, !dbg !76
  %params14 = load i64, ptr %params, align 8, !dbg !76
  %call15 = call i64 @vela_make_fn_type_typed(i64 %ret_ty13, i64 %params14, i64 0), !dbg !76
  %fn_ty = alloca i64, align 8, !dbg !76
  store i64 %call15, ptr %fn_ty, align 8, !dbg !76
    #dbg_declare(ptr %fn_ty, !72, !DIExpression(), !77)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !76
  %name17 = load ptr, ptr %name, align 8, !dbg !76
  %v.i6418 = ptrtoint ptr %name17 to i64, !dbg !76
  %call19 = call i64 @CodegenCtx.register_fn_type(i64 %ctx16, i64 %v.i6418, i64 %call15), !dbg !76
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !76
  %name21 = load ptr, ptr %name, align 8, !dbg !76
  %v.i6422 = ptrtoint ptr %name21 to i64, !dbg !76
  %ret_name23 = load ptr, ptr %ret_name, align 8, !dbg !76
  %v.i6424 = ptrtoint ptr %ret_name23 to i64, !dbg !76
  %call25 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx20, i64 %v.i6422, i64 %v.i6424), !dbg !76
  ret void, !dbg !76
}

define void @register_runtime_typed_fns(ptr %0) !dbg !78 {
entry:
  %ctx = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %ctx, align 8, !dbg !76
  %call = call i64 @abi_is_typed(), !dbg !76
  %eq = icmp eq i64 %call, 0, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret void, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !79
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !79
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !79
  %fget5 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr4), !dbg !79
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !79
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr7), !dbg !79
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !79
  call void @register_rt2(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), i64 %fget, i64 %fget5, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !79
  %fget12 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr11), !dbg !79
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !79
  %fget15 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr14), !dbg !79
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !79
  %fget18 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr17), !dbg !79
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !79
  %fget21 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr20), !dbg !79
  %a.ptr22 = inttoptr i64 %ctx9 to ptr, !dbg !79
  call void @register_rt3(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), i64 %fget12, i64 %fget15, i64 %fget18, i64 %fget21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !79
  %fget26 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr25), !dbg !79
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !79
  %fget29 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr28), !dbg !79
  %a.ptr30 = inttoptr i64 %ctx23 to ptr, !dbg !79
  call void @register_rt1(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), i64 %fget26, i64 %fget29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !79
  %fget34 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr33), !dbg !79
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !79
  %fget37 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr36), !dbg !79
  %a.ptr38 = inttoptr i64 %ctx31 to ptr, !dbg !79
  call void @register_rt1(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), i64 %fget34, i64 %fget37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !79
  %fget42 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr41), !dbg !79
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !79
  %fget45 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr44), !dbg !79
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !79
  %fget48 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr47), !dbg !79
  %a.ptr49 = inttoptr i64 %ctx39 to ptr, !dbg !79
  call void @register_rt2(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), i64 %fget42, i64 %fget45, i64 %fget48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !79
  %fget53 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr52), !dbg !79
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !79
  %fget56 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr55), !dbg !79
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !79
  %fget59 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr58), !dbg !79
  %a.ptr60 = inttoptr i64 %ctx50 to ptr, !dbg !79
  call void @register_rt2(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), i64 %fget53, i64 %fget56, i64 %fget59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !79
  %fget64 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr63), !dbg !79
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !79
  %fget67 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr66), !dbg !79
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !79
  %fget70 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr69), !dbg !79
  %a.ptr71 = inttoptr i64 %ctx61 to ptr, !dbg !79
  call void @register_rt2(ptr %a.ptr71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), i64 %fget64, i64 %fget67, i64 %fget70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !79
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr74), !dbg !79
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !79
  %fget78 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr77), !dbg !79
  %a.ptr79 = inttoptr i64 %ctx72 to ptr, !dbg !79
  call void @register_rt1(ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i64 %fget75, i64 %fget78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !79
  %fget83 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr82), !dbg !79
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !79
  %fget86 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr85), !dbg !79
  %a.ptr87 = inttoptr i64 %ctx80 to ptr, !dbg !79
  call void @register_rt1(ptr %a.ptr87, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), i64 %fget83, i64 %fget86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !79
  %fget91 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr90), !dbg !79
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !79
  %fget94 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr93), !dbg !79
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !79
  %fget97 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr96), !dbg !79
  %a.ptr98 = inttoptr i64 %ctx88 to ptr, !dbg !79
  call void @register_rt2(ptr %a.ptr98, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), i64 %fget91, i64 %fget94, i64 %fget97, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr101 = inttoptr i64 %ctx100 to ptr, !dbg !79
  %fget102 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr101), !dbg !79
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !79
  %fget105 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr104), !dbg !79
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !79
  %fget108 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr107), !dbg !79
  %a.ptr109 = inttoptr i64 %ctx99 to ptr, !dbg !79
  call void @register_rt2(ptr %a.ptr109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), i64 %fget102, i64 %fget105, i64 %fget108, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !79
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !79
  %fget113 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr112), !dbg !79
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !79
  %fget116 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr115), !dbg !79
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !79
  %fget119 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr118), !dbg !79
  %a.ptr120 = inttoptr i64 %ctx110 to ptr, !dbg !79
  call void @register_rt2(ptr %a.ptr120, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), i64 %fget113, i64 %fget116, i64 %fget119, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !79
  ret void, !dbg !79
}

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/typed_abi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__typed_str_eq", linkageName: "__typed_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 22, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "typed_param_to_i64", linkageName: "typed_param_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 30, column: 9, scope: !6)
!8 = !DILocation(line: 34, column: 9, scope: !6)
!9 = !DILocation(line: 37, column: 9, scope: !6)
!10 = !DILocation(line: 40, column: 9, scope: !6)
!11 = !DILocation(line: 44, column: 9, scope: !6)
!12 = !DILocation(line: 47, column: 9, scope: !6)
!13 = !DILocation(line: 50, column: 9, scope: !6)
!14 = !DILocation(line: 54, column: 9, scope: !6)
!15 = !DILocation(line: 59, column: 9, scope: !6)
!16 = !DILocation(line: 62, column: 5, scope: !6)
!17 = distinct !DISubprogram(name: "is_ptr_type", linkageName: "is_ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "first", scope: !17, file: !1, line: 151, type: !20)
!20 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!21 = !DILocation(line: 135, column: 5, scope: !22)
!22 = distinct !DISubprogram(name: "i64_to_typed_arg", linkageName: "i64_to_typed_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 140, column: 41, scope: !17)
!24 = !DILocation(line: 141, column: 41, scope: !17)
!25 = !DILocation(line: 142, column: 41, scope: !17)
!26 = !DILocation(line: 143, column: 39, scope: !17)
!27 = !DILocation(line: 144, column: 38, scope: !17)
!28 = !DILocation(line: 147, column: 37, scope: !17)
!29 = !DILocation(line: 151, column: 9, scope: !17)
!30 = !DILocation(line: 151, scope: !17)
!31 = !DILocation(line: 152, column: 42, scope: !17)
!32 = !DILocation(line: 154, column: 5, scope: !17)
!33 = distinct !DISubprogram(name: "i64_to_typed_ret", linkageName: "i64_to_typed_ret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 70, column: 9, scope: !33)
!35 = !DILocation(line: 73, column: 9, scope: !33)
!36 = !DILocation(line: 76, column: 9, scope: !33)
!37 = !DILocation(line: 79, column: 9, scope: !33)
!38 = !DILocation(line: 83, column: 9, scope: !33)
!39 = !DILocation(line: 88, column: 9, scope: !33)
!40 = !DILocation(line: 91, column: 5, scope: !33)
!41 = distinct !DISubprogram(name: "typed_result_to_i64", linkageName: "typed_result_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 99, column: 9, scope: !41)
!43 = !DILocation(line: 103, column: 9, scope: !41)
!44 = !DILocation(line: 106, column: 5, scope: !41)
!45 = !DILocation(line: 115, column: 9, scope: !22)
!46 = !DILocation(line: 118, column: 9, scope: !22)
!47 = !DILocation(line: 121, column: 9, scope: !22)
!48 = !DILocation(line: 124, column: 9, scope: !22)
!49 = !DILocation(line: 128, column: 9, scope: !22)
!50 = !DILocation(line: 132, column: 9, scope: !22)
!51 = distinct !DISubprogram(name: "register_rt1", linkageName: "register_rt1", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54}
!53 = !DILocalVariable(name: "params", scope: !51, file: !1, line: 175, type: !20)
!54 = !DILocalVariable(name: "fn_ty", scope: !51, file: !1, line: 177, type: !20)
!55 = !DILocation(line: 174, column: 40, scope: !51)
!56 = !DILocation(line: 175, column: 5, scope: !51)
!57 = !DILocation(line: 175, scope: !51)
!58 = !DILocation(line: 177, column: 5, scope: !51)
!59 = !DILocation(line: 177, scope: !51)
!60 = distinct !DISubprogram(name: "register_rt2", linkageName: "register_rt2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63}
!62 = !DILocalVariable(name: "params", scope: !60, file: !1, line: 185, type: !20)
!63 = !DILocalVariable(name: "fn_ty", scope: !60, file: !1, line: 188, type: !20)
!64 = !DILocation(line: 184, column: 40, scope: !60)
!65 = !DILocation(line: 185, column: 5, scope: !60)
!66 = !DILocation(line: 185, scope: !60)
!67 = !DILocation(line: 188, column: 5, scope: !60)
!68 = !DILocation(line: 188, scope: !60)
!69 = distinct !DISubprogram(name: "register_rt3", linkageName: "register_rt3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72}
!71 = !DILocalVariable(name: "params", scope: !69, file: !1, line: 196, type: !20)
!72 = !DILocalVariable(name: "fn_ty", scope: !69, file: !1, line: 200, type: !20)
!73 = !DILocation(line: 195, column: 40, scope: !69)
!74 = !DILocation(line: 196, column: 5, scope: !69)
!75 = !DILocation(line: 196, scope: !69)
!76 = !DILocation(line: 200, column: 5, scope: !69)
!77 = !DILocation(line: 200, scope: !69)
!78 = distinct !DISubprogram(name: "register_runtime_typed_fns", linkageName: "register_runtime_typed_fns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 207, column: 30, scope: !78)
