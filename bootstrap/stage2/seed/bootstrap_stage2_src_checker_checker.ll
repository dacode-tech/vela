; ModuleID = 'bootstrap/stage2/src/checker/checker.vl'
source_filename = "bootstrap/stage2/src/checker/checker.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Eq\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Ord\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Hash\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Format\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Clone\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Copy\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Error\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"size_of\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"size_of\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"align_of\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"align_of\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"other\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unknown trait '\00" }>
@.vstr.42 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' in type param bound\00" }>
@.vstr.43 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"function \22\00" }>
@.vstr.44 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"\22 conflicts with a foreign function of the same name\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.48 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.49 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.50 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.51 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"duplicate @feature declaration: \00" }>
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"std\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @tier_gate_check(i64, i64)

declare i64 @use_path_to_module(i64)

declare i64 @triple_to_tier_target(i64)

define i64 @Symbol.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @Symbol.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Symbol.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @Symbol.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Symbol.__field_get_mutable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @Symbol.__field_set_mutable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Scope.__field_get_parent(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %parent = load i64, ptr %f.ptr, align 8
  ret i64 %parent
}

define i64 @Scope.__field_set_parent(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Scope.__field_get_symbols(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %symbols = load i64, ptr %f.ptr, align 8
  ret i64 %symbols
}

define i64 @Scope.__field_set_symbols(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Scope.new(i64 %0) !dbg !2 {
entry:
  %parent = alloca i64, align 8
  store i64 %0, ptr %parent, align 8
  %call = call i64 @Map.new(), !dbg !8
  %symbols = alloca i64, align 8, !dbg !8
  store i64 %call, ptr %symbols, align 8, !dbg !8
    #dbg_declare(ptr %symbols, !6, !DIExpression(), !9)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !10
  %parent1 = load i64, ptr %parent, align 8, !dbg !10, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !10
  store i64 %parent1, ptr %field, align 8, !dbg !10
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !10
  store i64 %call, ptr %field2, align 8, !dbg !10
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !10
  ret i64 %struct.i64, !dbg !10
}

declare i64 @Map.new()

declare noalias ptr @malloc(i32)

define i64 @Scope.define(i64 %0, i64 %1, i64 %2) !dbg !15 {
entry:
  %self = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %self, align 8, !dbg !10
  %name = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %name, align 8, !dbg !10
  %sym = alloca i64, align 8, !dbg !10
  store i64 %2, ptr %sym, align 8, !dbg !10
  %self1 = load i64, ptr %self, align 8, !dbg !10, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !10
  %symbols = load i64, ptr %field, align 8, !dbg !10
  %name2 = load i64, ptr %name, align 8, !dbg !10, !tbaa !11
  %sym3 = load i64, ptr %sym, align 8, !dbg !10, !tbaa !11
  %call = call i64 @Map.set(i64 %symbols, i64 %name2, i64 %sym3), !dbg !10
  ret i64 %call, !dbg !10
}

declare i64 @Map.set(i64, i64, i64)

define i64 @Scope.lookup(i64 %0, i64 %1) !dbg !16 {
entry:
  %self = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %self, align 8, !dbg !10
  %name = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %name, align 8, !dbg !10
  %self1 = load i64, ptr %self, align 8, !dbg !19, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %symbols = load i64, ptr %field, align 8, !dbg !19
  %name2 = load i64, ptr %name, align 8, !dbg !19, !tbaa !11
  %call = call i64 @Map.get(i64 %symbols, i64 %name2), !dbg !19
  %found = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %found, align 8, !dbg !19
    #dbg_declare(ptr %found, !18, !DIExpression(), !20)
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %call, 255, !dbg !19
  %tag.val = call i64 @Option.Some(), !dbg !19
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.end12, %match.next
  %match.val23 = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 %match.val23, !dbg !21

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !19
  %tag3 = call i64 @Option.Some(), !dbg !22
  %shl = shl i64 %payload, 8, !dbg !22
  %enum = or i64 %shl, %tag3, !dbg !22
  ret i64 %enum, !dbg !22

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !22
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !22
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !22

match.arm4:                                       ; preds = %match.next
  %self7 = load i64, ptr %self, align 8, !dbg !22, !tbaa !11
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !22
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !22
  %parent = load i64, ptr %field9, align 8, !dbg !22
  %match.res10 = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res10, align 8, !dbg !22
  %tag11 = and i64 %parent, 255, !dbg !22
  %tag.val14 = call i64 @Option.Some(), !dbg !22
  %match.cmp15 = icmp eq i64 %tag11, %tag.val14, !dbg !22
  br i1 %match.cmp15, label %match.arm13, label %match.next16, !dbg !22

match.end12:                                      ; preds = %match.next16
  %match.val = load i64, ptr %match.res10, align 8, !dbg !21
  store i64 %match.val, ptr %match.res, align 8, !dbg !21
  br label %match.end, !dbg !21

match.arm13:                                      ; preds = %match.arm4
  %payload17 = ashr i64 %parent, 8, !dbg !22
  %name18 = load i64, ptr %name, align 8, !dbg !23, !tbaa !11
  %call19 = call i64 @Scope.lookup(i64 %payload17, i64 %name18), !dbg !23
  ret i64 %call19, !dbg !23

match.next16:                                     ; preds = %match.arm4
  %tag.val21 = call i64 @Option.None(), !dbg !23
  %match.cmp22 = icmp eq i64 %tag11, %tag.val21, !dbg !23
  br i1 %match.cmp22, label %match.arm20, label %match.end12, !dbg !23

match.arm20:                                      ; preds = %match.next16
  %etag = call i64 @Option.None(), !dbg !21
  ret i64 %etag, !dbg !21
}

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @ImplRecord.__field_get_type_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %type_name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %type_name, !dbg !21
}

define i64 @ImplRecord.__field_set_type_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @ImplRecord.__field_get_trait_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  %trait_name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %trait_name, !dbg !21
}

define i64 @ImplRecord.__field_set_trait_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BoundRecord.__field_get_func_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %func_name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %func_name, !dbg !21
}

define i64 @BoundRecord.__field_set_func_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BoundRecord.__field_get_param_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %param_index, !dbg !21
}

define i64 @BoundRecord.__field_set_param_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BoundRecord.__field_get_trait_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !21
  %trait_name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %trait_name, !dbg !21
}

define i64 @BoundRecord.__field_set_trait_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %errors = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %errors, !dbg !21
}

define i64 @Checker.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %warnings, !dbg !21
}

define i64 @Checker.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_scope(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !21
  %scope = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %scope, !dbg !21
}

define i64 @Checker.__field_set_scope(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !21
  %types = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %types, !dbg !21
}

define i64 @Checker.__field_set_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_funcs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !21
  %funcs = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %funcs, !dbg !21
}

define i64 @Checker.__field_set_funcs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_traits(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !21
  %traits = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %traits, !dbg !21
}

define i64 @Checker.__field_set_traits(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_impls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !21
  %impls = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %impls, !dbg !21
}

define i64 @Checker.__field_set_impls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_func_bounds(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !21
  %func_bounds = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %func_bounds, !dbg !21
}

define i64 @Checker.__field_set_func_bounds(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_ret_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !21
  %ret_type = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %ret_type, !dbg !21
}

define i64 @Checker.__field_set_ret_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_in_loop(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !21
  %in_loop = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %in_loop, !dbg !21
}

define i64 @Checker.__field_set_in_loop(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_type_aliases(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !21
  %type_aliases = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %type_aliases, !dbg !21
}

define i64 @Checker.__field_set_type_aliases(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_locals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !21
  %locals = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %locals, !dbg !21
}

define i64 @Checker.__field_set_locals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_mutables(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !21
  %mutables = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %mutables, !dbg !21
}

define i64 @Checker.__field_set_mutables(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_self_type_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !21
  %self_type_name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %self_type_name, !dbg !21
}

define i64 @Checker.__field_set_self_type_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_features(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !21
  %features = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %features, !dbg !21
}

define i64 @Checker.__field_set_features(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_current_fn_effects(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !21
  %current_fn_effects = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %current_fn_effects, !dbg !21
}

define i64 @Checker.__field_set_current_fn_effects(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_func_ret_kinds(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !21
  %func_ret_kinds = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %func_ret_kinds, !dbg !21
}

define i64 @Checker.__field_set_func_ret_kinds(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_deprecated_fns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !21
  %deprecated_fns = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %deprecated_fns, !dbg !21
}

define i64 @Checker.__field_set_deprecated_fns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_current_fn_is_stackless(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 18, !dbg !21
  %current_fn_is_stackless = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %current_fn_is_stackless, !dbg !21
}

define i64 @Checker.__field_set_current_fn_is_stackless(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 18, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_stackless_stack_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19, !dbg !21
  %stackless_stack_enabled = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %stackless_stack_enabled, !dbg !21
}

define i64 @Checker.__field_set_stackless_stack_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_stackless_fns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 20, !dbg !21
  %stackless_fns = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %stackless_fns, !dbg !21
}

define i64 @Checker.__field_set_stackless_fns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 20, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_bitfields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !21
  %bitfields = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %bitfields, !dbg !21
}

define i64 @Checker.__field_set_bitfields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_foreign_modules(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !21
  %foreign_modules = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %foreign_modules, !dbg !21
}

define i64 @Checker.__field_set_foreign_modules(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_foreign_fns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !21
  %foreign_fns = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %foreign_fns, !dbg !21
}

define i64 @Checker.__field_set_foreign_fns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_isolated_foreign_fns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !21
  %isolated_foreign_fns = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %isolated_foreign_fns, !dbg !21
}

define i64 @Checker.__field_set_isolated_foreign_fns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_capabilities_foreign_fns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !21
  %capabilities_foreign_fns = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %capabilities_foreign_fns, !dbg !21
}

define i64 @Checker.__field_set_capabilities_foreign_fns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_in_unsafe_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !21
  %in_unsafe_depth = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %in_unsafe_depth, !dbg !21
}

define i64 @Checker.__field_set_in_unsafe_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.__field_get_target_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !21
  %target_name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %target_name, !dbg !21
}

define i64 @Checker.__field_set_target_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !21
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @Checker.new() !dbg !24 {
entry:
  %c = alloca i64, align 8, !dbg !27
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %call = call i64 @List.new(), !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %call, ptr %field, align 8, !dbg !27
  %call1 = call i64 @List.new(), !dbg !27
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %call1, ptr %field2, align 8, !dbg !27
  %etag = call i64 @Option.None(), !dbg !27
  %call3 = call i64 @Scope.new(i64 %etag), !dbg !27
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %call3, ptr %field4, align 8, !dbg !27
  %call5 = call i64 @Map.new(), !dbg !27
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %call5, ptr %field6, align 8, !dbg !27
  %call7 = call i64 @Map.new(), !dbg !27
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 %call7, ptr %field8, align 8, !dbg !27
  %call9 = call i64 @Map.new(), !dbg !27
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !27
  store i64 %call9, ptr %field10, align 8, !dbg !27
  %call11 = call i64 @List.new(), !dbg !27
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !27
  store i64 %call11, ptr %field12, align 8, !dbg !27
  %call13 = call i64 @List.new(), !dbg !27
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !27
  store i64 %call13, ptr %field14, align 8, !dbg !27
  %call15 = call i64 @mk_void(), !dbg !27
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !27
  store i64 %call15, ptr %field16, align 8, !dbg !27
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !27
  store i64 0, ptr %field17, align 8, !dbg !27
  %call18 = call i64 @Map.new(), !dbg !27
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !27
  store i64 %call18, ptr %field19, align 8, !dbg !27
  %call20 = call i64 @Map.new(), !dbg !27
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !27
  store i64 %call20, ptr %field21, align 8, !dbg !27
  %call22 = call i64 @Map.new(), !dbg !27
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !27
  store i64 %call22, ptr %field23, align 8, !dbg !27
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !27
  %call25 = call i64 @Map.new(), !dbg !27
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !27
  store i64 %call25, ptr %field26, align 8, !dbg !27
  %call27 = call i64 @List.new(), !dbg !27
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !27
  store i64 %call27, ptr %field28, align 8, !dbg !27
  %call29 = call i64 @Map.new(), !dbg !27
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !27
  store i64 %call29, ptr %field30, align 8, !dbg !27
  %call31 = call i64 @Map.new(), !dbg !27
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !27
  store i64 %call31, ptr %field32, align 8, !dbg !27
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !27
  store i64 0, ptr %field33, align 8, !dbg !27
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !27
  store i64 0, ptr %field34, align 8, !dbg !27
  %call35 = call i64 @Map.new(), !dbg !27
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !27
  store i64 %call35, ptr %field36, align 8, !dbg !27
  %call37 = call i64 @Map.new(), !dbg !27
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !27
  store i64 %call37, ptr %field38, align 8, !dbg !27
  %call39 = call i64 @List.new(), !dbg !27
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !27
  store i64 %call39, ptr %field40, align 8, !dbg !27
  %call41 = call i64 @Map.new(), !dbg !27
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !27
  store i64 %call41, ptr %field42, align 8, !dbg !27
  %call43 = call i64 @Map.new(), !dbg !27
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !27
  store i64 %call43, ptr %field44, align 8, !dbg !27
  %call45 = call i64 @Map.new(), !dbg !27
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !27
  store i64 %call45, ptr %field46, align 8, !dbg !27
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !27
  store i64 0, ptr %field47, align 8, !dbg !27
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field48, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  store i64 %struct.i64, ptr %c, align 8, !dbg !27, !tbaa !11
    #dbg_declare(ptr %c, !26, !DIExpression(), !28)
  %c49 = load i64, ptr %c, align 8, !dbg !27, !tbaa !11
  %call50 = call i64 @Checker.define_builtins(i64 %c49), !dbg !27
  %c51 = load i64, ptr %c, align 8, !dbg !29, !tbaa !11
  ret i64 %c51, !dbg !29
}

declare i64 @List.new()

declare i64 @mk_void()

define i64 @Checker.define_builtins(i64 %0) !dbg !30 {
entry:
  %self = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %self, align 8, !dbg !31
  %self1 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !31
  %types = load i64, ptr %field, align 8, !dbg !31
  %call = call i64 @mk_i8(), !dbg !31
  %call2 = call i64 @Map.set(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call), !dbg !31
  %self3 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !31
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !31
  %types6 = load i64, ptr %field5, align 8, !dbg !31
  %call7 = call i64 @mk_i16(), !dbg !31
  %call8 = call i64 @Map.set(i64 %types6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call7), !dbg !31
  %self9 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !31
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !31
  %types12 = load i64, ptr %field11, align 8, !dbg !31
  %call13 = call i64 @mk_i32(), !dbg !31
  %call14 = call i64 @Map.set(i64 %types12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call13), !dbg !31
  %self15 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr16 = inttoptr i64 %self15 to ptr, !dbg !31
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !31
  %types18 = load i64, ptr %field17, align 8, !dbg !31
  %call19 = call i64 @mk_i64(), !dbg !31
  %call20 = call i64 @Map.set(i64 %types18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call19), !dbg !31
  %self21 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr22 = inttoptr i64 %self21 to ptr, !dbg !31
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 3, !dbg !31
  %types24 = load i64, ptr %field23, align 8, !dbg !31
  %call25 = call i64 @mk_u8(), !dbg !31
  %call26 = call i64 @Map.set(i64 %types24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call25), !dbg !31
  %self27 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr28 = inttoptr i64 %self27 to ptr, !dbg !31
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !31
  %types30 = load i64, ptr %field29, align 8, !dbg !31
  %call31 = call i64 @mk_u16(), !dbg !31
  %call32 = call i64 @Map.set(i64 %types30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call31), !dbg !31
  %self33 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !31
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !31
  %types36 = load i64, ptr %field35, align 8, !dbg !31
  %call37 = call i64 @mk_u32(), !dbg !31
  %call38 = call i64 @Map.set(i64 %types36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call37), !dbg !31
  %self39 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr40 = inttoptr i64 %self39 to ptr, !dbg !31
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !31
  %types42 = load i64, ptr %field41, align 8, !dbg !31
  %call43 = call i64 @mk_u64(), !dbg !31
  %call44 = call i64 @Map.set(i64 %types42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call43), !dbg !31
  %self45 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr46 = inttoptr i64 %self45 to ptr, !dbg !31
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !31
  %types48 = load i64, ptr %field47, align 8, !dbg !31
  %call49 = call i64 @mk_f32(), !dbg !31
  %call50 = call i64 @Map.set(i64 %types48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call49), !dbg !31
  %self51 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr52 = inttoptr i64 %self51 to ptr, !dbg !31
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 3, !dbg !31
  %types54 = load i64, ptr %field53, align 8, !dbg !31
  %call55 = call i64 @mk_f64(), !dbg !31
  %call56 = call i64 @Map.set(i64 %types54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call55), !dbg !31
  %self57 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr58 = inttoptr i64 %self57 to ptr, !dbg !31
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 3, !dbg !31
  %types60 = load i64, ptr %field59, align 8, !dbg !31
  %call61 = call i64 @mk_bool(), !dbg !31
  %call62 = call i64 @Map.set(i64 %types60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call61), !dbg !31
  %self63 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr64 = inttoptr i64 %self63 to ptr, !dbg !31
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 3, !dbg !31
  %types66 = load i64, ptr %field65, align 8, !dbg !31
  %call67 = call i64 @mk_string(), !dbg !31
  %call68 = call i64 @Map.set(i64 %types66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call67), !dbg !31
  %self69 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr70 = inttoptr i64 %self69 to ptr, !dbg !31
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !31
  %types72 = load i64, ptr %field71, align 8, !dbg !31
  %call73 = call i64 @mk_byte(), !dbg !31
  %call74 = call i64 @Map.set(i64 %types72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call73), !dbg !31
  %self75 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr76 = inttoptr i64 %self75 to ptr, !dbg !31
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 3, !dbg !31
  %types78 = load i64, ptr %field77, align 8, !dbg !31
  %call79 = call i64 @mk_usize(), !dbg !31
  %call80 = call i64 @Map.set(i64 %types78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call79), !dbg !31
  %self81 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr82 = inttoptr i64 %self81 to ptr, !dbg !31
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 3, !dbg !31
  %types84 = load i64, ptr %field83, align 8, !dbg !31
  %call85 = call i64 @mk_isize(), !dbg !31
  %call86 = call i64 @Map.set(i64 %types84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call85), !dbg !31
  %self87 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr88 = inttoptr i64 %self87 to ptr, !dbg !31
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 3, !dbg !31
  %types90 = load i64, ptr %field89, align 8, !dbg !31
  %call91 = call i64 @mk_void(), !dbg !31
  %call92 = call i64 @Map.set(i64 %types90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call91), !dbg !31
  %self93 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call94 = call i64 @Checker.register_layout_intrinsics(i64 %self93), !dbg !31
  %self95 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call96 = call i64 @Checker.register_core_trait(i64 %self95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !31
  %self97 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call98 = call i64 @Checker.register_core_trait(i64 %self97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !31
  %self99 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call100 = call i64 @Checker.register_core_trait(i64 %self99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !31
  %self101 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call102 = call i64 @Checker.register_core_trait(i64 %self101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !31
  %self103 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call104 = call i64 @Checker.register_core_trait(i64 %self103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !31
  %self105 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call106 = call i64 @Checker.register_core_trait(i64 %self105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !31
  %self107 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call108 = call i64 @Checker.register_core_trait(i64 %self107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !31
  %self109 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %call110 = call i64 @Checker.register_secret_type(i64 %self109), !dbg !31
  ret i64 %call110, !dbg !31
}

define i64 @Checker.set_target(i64 %0, i64 %1) !dbg !32 {
entry:
  %self = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %self, align 8, !dbg !29
  %triple = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %triple, align 8, !dbg !29
  %triple1 = load i64, ptr %triple, align 8, !dbg !31, !tbaa !11
  %call = call i64 @triple_to_tier_target(i64 %triple1), !dbg !31
  %self2 = load i64, ptr %self, align 8, !dbg !31, !tbaa !11
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !31
  store i64 %call, ptr %field, align 8, !dbg !31
  ret i64 %call, !dbg !31
}

declare i64 @mk_i8()

declare i64 @mk_i16()

declare i64 @mk_i32()

declare i64 @mk_i64()

declare i64 @mk_u8()

declare i64 @mk_u16()

declare i64 @mk_u32()

declare i64 @mk_u64()

declare i64 @mk_f32()

declare i64 @mk_f64()

declare i64 @mk_bool()

declare i64 @mk_string()

declare i64 @mk_byte()

declare i64 @mk_usize()

declare i64 @mk_isize()

define i64 @Checker.register_layout_intrinsics(i64 %0) !dbg !33 {
entry:
  %self = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %self, align 8, !dbg !43
  %no_params = alloca i64, align 8, !dbg !49
  %call = call i64 @List.new(), !dbg !49
  store i64 %call, ptr %no_params, align 8, !dbg !49, !tbaa !11
    #dbg_declare(ptr %no_params, !35, !DIExpression(), !50)
  %tp = alloca i64, align 8, !dbg !51
  %call1 = call i64 @List.new(), !dbg !51
  store i64 %call1, ptr %tp, align 8, !dbg !51, !tbaa !11
    #dbg_declare(ptr %tp, !36, !DIExpression(), !52)
  %tp2 = load i64, ptr %tp, align 8, !dbg !51, !tbaa !11
  %call3 = call i64 @List.push(i64 %tp2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !51
  %no_effects = alloca i64, align 8, !dbg !53
  %call4 = call i64 @List.new(), !dbg !53
  store i64 %call4, ptr %no_effects, align 8, !dbg !53, !tbaa !11
    #dbg_declare(ptr %no_effects, !37, !DIExpression(), !54)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !55
  %no_params5 = load i64, ptr %no_params, align 8, !dbg !55, !tbaa !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %no_params5, ptr %field6, align 8, !dbg !55
  %call7 = call i64 @mk_usize(), !dbg !55
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %call7, ptr %field8, align 8, !dbg !55
  %tp9 = load i64, ptr %tp, align 8, !dbg !55, !tbaa !11
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %tp9, ptr %field10, align 8, !dbg !55
  %no_effects11 = load i64, ptr %no_effects, align 8, !dbg !55, !tbaa !11
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 %no_effects11, ptr %field12, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %size_of_fi = alloca i64, align 8, !dbg !55
  store i64 %struct.i64, ptr %size_of_fi, align 8, !dbg !55
    #dbg_declare(ptr %size_of_fi, !38, !DIExpression(), !56)
  %self13 = load i64, ptr %self, align 8, !dbg !55, !tbaa !11
  %s.ptr = inttoptr i64 %self13 to ptr, !dbg !55
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !55
  %funcs = load i64, ptr %field14, align 8, !dbg !55
  %call15 = call i64 @Map.set(i64 %funcs, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %struct.i64), !dbg !55
  %tp216 = alloca i64, align 8, !dbg !57
  %call17 = call i64 @List.new(), !dbg !57
  store i64 %call17, ptr %tp216, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %tp216, !39, !DIExpression(), !58)
  %tp218 = load i64, ptr %tp216, align 8, !dbg !57, !tbaa !11
  %call19 = call i64 @List.push(i64 %tp218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !57
  %no_params2 = alloca i64, align 8, !dbg !59
  %call20 = call i64 @List.new(), !dbg !59
  store i64 %call20, ptr %no_params2, align 8, !dbg !59, !tbaa !11
    #dbg_declare(ptr %no_params2, !40, !DIExpression(), !60)
  %no_effects2 = alloca i64, align 8, !dbg !61
  %call21 = call i64 @List.new(), !dbg !61
  store i64 %call21, ptr %no_effects2, align 8, !dbg !61, !tbaa !11
    #dbg_declare(ptr %no_effects2, !41, !DIExpression(), !62)
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field23, align 8, !dbg !63
  %no_params224 = load i64, ptr %no_params2, align 8, !dbg !63, !tbaa !11
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !63
  store i64 %no_params224, ptr %field25, align 8, !dbg !63
  %call26 = call i64 @mk_usize(), !dbg !63
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !63
  store i64 %call26, ptr %field27, align 8, !dbg !63
  %tp228 = load i64, ptr %tp216, align 8, !dbg !63, !tbaa !11
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 3, !dbg !63
  store i64 %tp228, ptr %field29, align 8, !dbg !63
  %no_effects230 = load i64, ptr %no_effects2, align 8, !dbg !63, !tbaa !11
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 4, !dbg !63
  store i64 %no_effects230, ptr %field31, align 8, !dbg !63
  %struct.i6432 = ptrtoint ptr %struct22 to i64, !dbg !63
  %align_of_fi = alloca i64, align 8, !dbg !63
  store i64 %struct.i6432, ptr %align_of_fi, align 8, !dbg !63
    #dbg_declare(ptr %align_of_fi, !42, !DIExpression(), !64)
  %self33 = load i64, ptr %self, align 8, !dbg !63, !tbaa !11
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !63
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !63
  %funcs36 = load i64, ptr %field35, align 8, !dbg !63
  %call37 = call i64 @Map.set(i64 %funcs36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %struct.i6432), !dbg !63
  ret i64 %call37, !dbg !63
}

define i64 @Checker.register_core_trait(i64 %0, i64 %1) !dbg !44 {
entry:
  %self = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %self, align 8, !dbg !31
  %name = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %name, align 8, !dbg !31
  %methods = alloca i64, align 8, !dbg !65
  %call = call i64 @List.new(), !dbg !65
  store i64 %call, ptr %methods, align 8, !dbg !65, !tbaa !11
    #dbg_declare(ptr %methods, !46, !DIExpression(), !66)
  %tparams = alloca i64, align 8, !dbg !67
  %call1 = call i64 @List.new(), !dbg !67
  store i64 %call1, ptr %tparams, align 8, !dbg !67, !tbaa !11
    #dbg_declare(ptr %tparams, !47, !DIExpression(), !68)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %name2 = load i64, ptr %name, align 8, !dbg !43, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %name2, ptr %field, align 8, !dbg !43
  %methods3 = load i64, ptr %methods, align 8, !dbg !43, !tbaa !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %methods3, ptr %field4, align 8, !dbg !43
  %tparams5 = load i64, ptr %tparams, align 8, !dbg !43, !tbaa !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 %tparams5, ptr %field6, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ti = alloca i64, align 8, !dbg !43
  store i64 %struct.i64, ptr %ti, align 8, !dbg !43
    #dbg_declare(ptr %ti, !48, !DIExpression(), !69)
  %self7 = load i64, ptr %self, align 8, !dbg !43, !tbaa !11
  %s.ptr = inttoptr i64 %self7 to ptr, !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !43
  %traits = load i64, ptr %field8, align 8, !dbg !43
  %name9 = load i64, ptr %name, align 8, !dbg !43, !tbaa !11
  %call10 = call i64 @Map.set(i64 %traits, i64 %name9, i64 %struct.i64), !dbg !43
  %self11 = load i64, ptr %self, align 8, !dbg !43, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !43
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !43
  %types = load i64, ptr %field13, align 8, !dbg !43
  %name14 = load i64, ptr %name, align 8, !dbg !43, !tbaa !11
  %shl = shl i64 %struct.i64, 8, !dbg !43
  %enum = or i64 %shl, 10, !dbg !43
  %call15 = call i64 @Map.set(i64 %types, i64 %name14, i64 %enum), !dbg !43
  ret i64 %call15, !dbg !43
}

declare i64 @Checker.register_secret_type(i64)

declare i64 @List.push(i64, i64)

define i64 @Checker.get_errors(i64 %0) !dbg !70 {
entry:
  %self = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %self, align 8, !dbg !63
  %self1 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %errors = load i64, ptr %field, align 8, !dbg !71
  ret i64 %errors, !dbg !71
}

define i64 @Checker.error(i64 %0, i64 %1, i64 %2) !dbg !72 {
entry:
  %self = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %self, align 8, !dbg !71
  %pos = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %pos, align 8, !dbg !71
  %msg = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %msg, align 8, !dbg !71
  %self1 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %errors = load i64, ptr %field, align 8, !dbg !71
  %msg2 = load i64, ptr %msg, align 8, !dbg !71, !tbaa !11
  %call = call i64 @List.push(i64 %errors, i64 %msg2), !dbg !71
  ret i64 %call, !dbg !71
}

define i64 @Checker.warning(i64 %0, i64 %1, i64 %2) !dbg !73 {
entry:
  %self = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %self, align 8, !dbg !71
  %pos = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %pos, align 8, !dbg !71
  %msg = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %msg, align 8, !dbg !71
  %self1 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !71
  %warnings = load i64, ptr %field, align 8, !dbg !71
  %msg2 = load i64, ptr %msg, align 8, !dbg !71, !tbaa !11
  %call = call i64 @List.push(i64 %warnings, i64 %msg2), !dbg !71
  ret i64 %call, !dbg !71
}

define i64 @Checker.get_warnings(i64 %0) !dbg !74 {
entry:
  %self = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %self, align 8, !dbg !71
  %self1 = load i64, ptr %self, align 8, !dbg !75, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !75
  %warnings = load i64, ptr %field, align 8, !dbg !75
  ret i64 %warnings, !dbg !75
}

define i64 @Checker.get_ret_kind(i64 %0, i64 %1) !dbg !76 {
entry:
  %self = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %self, align 8, !dbg !75
  %fname = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %fname, align 8, !dbg !75
  %self1 = load i64, ptr %self, align 8, !dbg !79, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !79
  %func_ret_kinds = load i64, ptr %field, align 8, !dbg !79
  %fname2 = load i64, ptr %fname, align 8, !dbg !79, !tbaa !11
  %call = call i64 @Map.get(i64 %func_ret_kinds, i64 %fname2), !dbg !79
  %found = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %found, align 8, !dbg !79
    #dbg_declare(ptr %found, !78, !DIExpression(), !80)
  %match.res = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res, align 8, !dbg !79
  %tag = and i64 %call, 255, !dbg !79
  %tag.val = call i64 @Option.Some(), !dbg !79
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !79
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !79

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  ret i64 %match.val, !dbg !81

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !79
  ret i64 %payload, !dbg !82

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !82
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !82
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !82

match.arm3:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !81
}

define i64 @Checker.is_secret_type_name(i64 %0, i64 %1) !dbg !83 {
entry:
  %self = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %self, align 8, !dbg !81
  %name = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %name, align 8, !dbg !81
  %name1 = load i64, ptr %name, align 8, !dbg !84, !tbaa !11
  %call = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !84
  ret i64 %call, !dbg !84
}

define i64 @Checker.classify_ret_kind(i64 %0, i64 %1, i64 %2) !dbg !85 {
entry:
  %self = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %self, align 8, !dbg !84
  %fname = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %fname, align 8, !dbg !84
  %te = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %te, align 8, !dbg !84
  %te1 = load i64, ptr %te, align 8, !dbg !84, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res, align 8, !dbg !84
  %tag = and i64 %te1, 255, !dbg !84
  %match.cmp = icmp eq i64 %tag, 1, !dbg !84
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !84

match.end:                                        ; preds = %match.arm33, %merge26, %merge10
  %match.val = load i64, ptr %match.res, align 8, !dbg !89
  ret i64 %match.val, !dbg !89

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !84
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !90
  %gname = alloca i64, align 8, !dbg !90
  store i64 %call, ptr %gname, align 8, !dbg !90
    #dbg_declare(ptr %gname, !87, !DIExpression(), !91)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !90
  %cond = trunc i64 %call2 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

match.next:                                       ; preds = %entry
  %match.cmp18 = icmp eq i64 %tag, 0, !dbg !92
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !92

then:                                             ; preds = %match.arm
  %self3 = load i64, ptr %self, align 8, !dbg !90, !tbaa !11
  %s.ptr = inttoptr i64 %self3 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !90
  %func_ret_kinds = load i64, ptr %field, align 8, !dbg !90
  %fname4 = load i64, ptr %fname, align 8, !dbg !90, !tbaa !11
  %call5 = call i64 @Map.set(i64 %func_ret_kinds, i64 %fname4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !90
  ret i64 0, !dbg !93

else:                                             ; preds = %match.arm
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %call6 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !93
  %cond7 = trunc i64 %call6 to i1, !dbg !93
  br i1 %cond7, label %then8, label %else9, !dbg !93

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !93, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !93
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !93
  %func_ret_kinds14 = load i64, ptr %field13, align 8, !dbg !93
  %fname15 = load i64, ptr %fname, align 8, !dbg !93, !tbaa !11
  %call16 = call i64 @Map.set(i64 %func_ret_kinds14, i64 %fname15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !93
  ret i64 0, !dbg !92

else9:                                            ; preds = %merge
  br label %merge10, !dbg !92

merge10:                                          ; preds = %else9
  store i64 0, ptr %match.res, align 8, !dbg !92
  br label %match.end, !dbg !92

match.arm17:                                      ; preds = %match.next
  %payload20 = ashr i64 %te1, 8, !dbg !92
  %call21 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload20), !dbg !94
  %nname = alloca i64, align 8, !dbg !94
  store i64 %call21, ptr %nname, align 8, !dbg !94
    #dbg_declare(ptr %nname, !88, !DIExpression(), !95)
  %call22 = call i64 @str_eq(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !94
  %cond23 = trunc i64 %call22 to i1, !dbg !94
  br i1 %cond23, label %then24, label %else25, !dbg !94

match.next19:                                     ; preds = %match.next
  br label %match.arm33, !dbg !89

then24:                                           ; preds = %match.arm17
  %self27 = load i64, ptr %self, align 8, !dbg !94, !tbaa !11
  %s.ptr28 = inttoptr i64 %self27 to ptr, !dbg !94
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 16, !dbg !94
  %func_ret_kinds30 = load i64, ptr %field29, align 8, !dbg !94
  %fname31 = load i64, ptr %fname, align 8, !dbg !94, !tbaa !11
  %call32 = call i64 @Map.set(i64 %func_ret_kinds30, i64 %fname31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !94
  ret i64 0, !dbg !89

else25:                                           ; preds = %match.arm17
  br label %merge26, !dbg !89

merge26:                                          ; preds = %else25
  store i64 0, ptr %match.res, align 8, !dbg !89
  br label %match.end, !dbg !89

match.arm33:                                      ; preds = %match.next19
  br label %match.end, !dbg !89
}

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

define i64 @Checker.implements_trait(i64 %0, i64 %1, i64 %2) !dbg !96 {
entry:
  %self = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %self, align 8, !dbg !89
  %type_name = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %type_name, align 8, !dbg !89
  %trait_name = alloca i64, align 8, !dbg !89
  store i64 %2, ptr %trait_name, align 8, !dbg !89
  %self1 = load i64, ptr %self, align 8, !dbg !103, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !103
  %impls = load i64, ptr %field, align 8, !dbg !103
  %call = call i64 @List.len(i64 %impls), !dbg !103
  %count = alloca i64, align 8, !dbg !103
  store i64 %call, ptr %count, align 8, !dbg !103
    #dbg_declare(ptr %count, !98, !DIExpression(), !104)
  %i = alloca i64, align 8, !dbg !105
  store i64 0, ptr %i, align 8, !dbg !105, !tbaa !11
    #dbg_declare(ptr %i, !99, !DIExpression(), !106)
  br label %while.cond, !dbg !107

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !107, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond, label %while.body, label %while.end, !dbg !107

while.body:                                       ; preds = %while.cond
  %self3 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !108
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !108
  %impls6 = load i64, ptr %field5, align 8, !dbg !108
  %i7 = load i64, ptr %i, align 8, !dbg !108, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %impls6, i64 %i7), !dbg !108
  %rec = alloca i64, align 8, !dbg !108
  store i64 %tget, ptr %rec, align 8, !dbg !108
    #dbg_declare(ptr %rec, !100, !DIExpression(), !109)
  %call8 = call i64 @ImplRecord.__field_get_type_name(i64 %tget), !dbg !110
  %rec_type = alloca i64, align 8, !dbg !110
  store i64 %call8, ptr %rec_type, align 8, !dbg !110
    #dbg_declare(ptr %rec_type, !101, !DIExpression(), !111)
  %type_name9 = load i64, ptr %type_name, align 8, !dbg !110, !tbaa !11
  %call10 = call i64 @str_eq(i64 %call8, i64 %type_name9), !dbg !110
  %cond11 = trunc i64 %call10 to i1, !dbg !110
  br i1 %cond11, label %then, label %else, !dbg !110

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !112

then:                                             ; preds = %while.body
  %call12 = call i64 @ImplRecord.__field_get_trait_name(i64 %tget), !dbg !113
  %rec_trait = alloca i64, align 8, !dbg !113
  store i64 %call12, ptr %rec_trait, align 8, !dbg !113
    #dbg_declare(ptr %rec_trait, !102, !DIExpression(), !114)
  %match.res = alloca i64, align 8, !dbg !113
  store i64 0, ptr %match.res, align 8, !dbg !113
  %tag = and i64 %call12, 255, !dbg !113
  %tag.val = call i64 @Option.Some(), !dbg !113
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !113
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !113

else:                                             ; preds = %while.body
  br label %merge, !dbg !115

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !115
  %i22 = load i64, ptr %i, align 8, !dbg !116, !tbaa !11
  %add = add i64 %i22, 1, !dbg !116
  store i64 %add, ptr %i, align 8, !dbg !116, !tbaa !11
  br label %while.cond, !dbg !116

match.end:                                        ; preds = %match.arm19, %match.next, %merge18
  %match.val = load i64, ptr %match.res, align 8, !dbg !115
  br label %merge, !dbg !115

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call12, 8, !dbg !113
  %trait_name13 = load i64, ptr %trait_name, align 8, !dbg !113, !tbaa !11
  %call14 = call i64 @str_eq(i64 %payload, i64 %trait_name13), !dbg !113
  %cond15 = trunc i64 %call14 to i1, !dbg !113
  br i1 %cond15, label %then16, label %else17, !dbg !113

match.next:                                       ; preds = %then
  %tag.val20 = call i64 @Option.None(), !dbg !115
  %match.cmp21 = icmp eq i64 %tag, %tag.val20, !dbg !115
  br i1 %match.cmp21, label %match.arm19, label %match.end, !dbg !115

then16:                                           ; preds = %match.arm
  ret i64 1, !dbg !115

else17:                                           ; preds = %match.arm
  br label %merge18, !dbg !115

merge18:                                          ; preds = %else17
  store i64 0, ptr %match.res, align 8, !dbg !115
  br label %match.end, !dbg !115

match.arm19:                                      ; preds = %match.next
  br label %match.end, !dbg !115
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @Checker.check(i64 %0, i64 %1) !dbg !117 {
entry:
  %self = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %self, align 8, !dbg !112
  %file = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %file, align 8, !dbg !112
  %file1 = load i64, ptr %file, align 8, !dbg !129, !tbaa !11
  %call = call i64 @File.__field_get_decls(i64 %file1), !dbg !129
  %decls = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %decls, align 8, !dbg !129
    #dbg_declare(ptr %decls, !119, !DIExpression(), !130)
  %call2 = call i64 @List.len(i64 %call), !dbg !131
  %decl_count = alloca i64, align 8, !dbg !131
  store i64 %call2, ptr %decl_count, align 8, !dbg !131
    #dbg_declare(ptr %decl_count, !120, !DIExpression(), !132)
  %di = alloca i64, align 8, !dbg !133
  store i64 0, ptr %di, align 8, !dbg !133, !tbaa !11
    #dbg_declare(ptr %di, !121, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %match.end, %entry
  %di3 = load i64, ptr %di, align 8, !dbg !135, !tbaa !11
  %lt = icmp slt i64 %di3, %call2, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %di4 = load i64, ptr %di, align 8, !dbg !136, !tbaa !11
  %idx = call i64 @List.__index(i64 %call, i64 %di4), !dbg !136
  %decl = alloca i64, align 8, !dbg !136
  store i64 %idx, ptr %decl, align 8, !dbg !136
    #dbg_declare(ptr %decl, !122, !DIExpression(), !137)
  %match.res = alloca i64, align 8, !dbg !136
  store i64 0, ptr %match.res, align 8, !dbg !136
  %tag = and i64 %idx, 255, !dbg !136
  %match.cmp = icmp eq i64 %tag, 1, !dbg !136
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !136

while.end:                                        ; preds = %while.cond
  %di1b = alloca i64, align 8, !dbg !138
  store i64 0, ptr %di1b, align 8, !dbg !138, !tbaa !11
    #dbg_declare(ptr %di1b, !123, !DIExpression(), !139)
  br label %while.cond51, !dbg !140

match.end:                                        ; preds = %match.arm49, %match.arm43, %match.arm37, %match.arm31, %match.arm25, %match.arm19, %match.arm13, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !136
  %di50 = load i64, ptr %di, align 8, !dbg !141, !tbaa !11
  %add = add i64 %di50, 1, !dbg !141
  store i64 %add, ptr %di, align 8, !dbg !141, !tbaa !11
  br label %while.cond, !dbg !141

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %idx, 8, !dbg !136
  %self5 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call6 = call i64 @Checker.register_struct(i64 %self5, i64 %payload), !dbg !136
  store i64 %call6, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next:                                       ; preds = %while.body
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !136
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !136

match.arm7:                                       ; preds = %match.next
  %payload10 = ashr i64 %idx, 8, !dbg !136
  %self11 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call12 = call i64 @Checker.register_enum(i64 %self11, i64 %payload10), !dbg !136
  store i64 %call12, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next9:                                      ; preds = %match.next
  %match.cmp14 = icmp eq i64 %tag, 0, !dbg !136
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !136

match.arm13:                                      ; preds = %match.next9
  %payload16 = ashr i64 %idx, 8, !dbg !136
  %self17 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call18 = call i64 @Checker.register_func(i64 %self17, i64 %payload16), !dbg !136
  store i64 %call18, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next15:                                     ; preds = %match.next9
  %match.cmp20 = icmp eq i64 %tag, 7, !dbg !136
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !136

match.arm19:                                      ; preds = %match.next15
  %payload22 = ashr i64 %idx, 8, !dbg !136
  %self23 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call24 = call i64 @Checker.register_trait(i64 %self23, i64 %payload22), !dbg !136
  store i64 %call24, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next21:                                     ; preds = %match.next15
  %match.cmp26 = icmp eq i64 %tag, 10, !dbg !136
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !136

match.arm25:                                      ; preds = %match.next21
  %payload28 = ashr i64 %idx, 8, !dbg !136
  %self29 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call30 = call i64 @Checker.register_type_alias(i64 %self29, i64 %payload28), !dbg !136
  store i64 %call30, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next27:                                     ; preds = %match.next21
  %match.cmp32 = icmp eq i64 %tag, 13, !dbg !136
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !136

match.arm31:                                      ; preds = %match.next27
  %payload34 = ashr i64 %idx, 8, !dbg !136
  %self35 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call36 = call i64 @Checker.register_feature(i64 %self35, i64 %payload34), !dbg !136
  store i64 %call36, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next33:                                     ; preds = %match.next27
  %match.cmp38 = icmp eq i64 %tag, 3, !dbg !136
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !136

match.arm37:                                      ; preds = %match.next33
  %payload40 = ashr i64 %idx, 8, !dbg !136
  %self41 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call42 = call i64 @Checker.register_bitfield(i64 %self41, i64 %payload40), !dbg !136
  store i64 %call42, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next39:                                     ; preds = %match.next33
  %match.cmp44 = icmp eq i64 %tag, 14, !dbg !136
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !136

match.arm43:                                      ; preds = %match.next39
  %payload46 = ashr i64 %idx, 8, !dbg !136
  %self47 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call48 = call i64 @Checker.register_foreign_block(i64 %self47, i64 %payload46), !dbg !136
  store i64 %call48, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next45:                                     ; preds = %match.next39
  br label %match.arm49, !dbg !136

match.arm49:                                      ; preds = %match.next45
  br label %match.end, !dbg !136

while.cond51:                                     ; preds = %match.end63, %while.end
  %di1b54 = load i64, ptr %di1b, align 8, !dbg !140, !tbaa !11
  %lt55 = icmp slt i64 %di1b54, %call2, !dbg !140
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !140
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !140
  br i1 %cond57, label %while.body52, label %while.end53, !dbg !140

while.body52:                                     ; preds = %while.cond51
  %di1b58 = load i64, ptr %di1b, align 8, !dbg !142, !tbaa !11
  %idx59 = call i64 @List.__index(i64 %call, i64 %di1b58), !dbg !142
  %decl60 = alloca i64, align 8, !dbg !142
  store i64 %idx59, ptr %decl60, align 8, !dbg !142
    #dbg_declare(ptr %decl60, !124, !DIExpression(), !143)
  %match.res61 = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res61, align 8, !dbg !142
  %tag62 = and i64 %idx59, 255, !dbg !142
  %match.cmp65 = icmp eq i64 %tag62, 4, !dbg !142
  br i1 %match.cmp65, label %match.arm64, label %match.next66, !dbg !142

while.end53:                                      ; preds = %while.cond51
  %self80 = load i64, ptr %self, align 8, !dbg !144, !tbaa !11
  %s.ptr = inttoptr i64 %self80 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !144
  %target_name = load i64, ptr %field, align 8, !dbg !144
  %streq = call i64 @str_eq(i64 %target_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !144
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !144
  %strne = zext i1 %strne.cmp to i64, !dbg !144
  %cond81 = trunc i64 %strne to i1, !dbg !144
  br i1 %cond81, label %then, label %else, !dbg !144

match.end63:                                      ; preds = %match.arm76, %match.arm70, %match.arm64
  %match.val77 = load i64, ptr %match.res61, align 8, !dbg !142
  %di1b78 = load i64, ptr %di1b, align 8, !dbg !144, !tbaa !11
  %add79 = add i64 %di1b78, 1, !dbg !144
  store i64 %add79, ptr %di1b, align 8, !dbg !144, !tbaa !11
  br label %while.cond51, !dbg !144

match.arm64:                                      ; preds = %while.body52
  %payload67 = ashr i64 %idx59, 8, !dbg !142
  %self68 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call69 = call i64 @Checker.validate_register(i64 %self68, i64 %payload67), !dbg !142
  store i64 %call69, ptr %match.res61, align 8, !dbg !142
  br label %match.end63, !dbg !142

match.next66:                                     ; preds = %while.body52
  %match.cmp71 = icmp eq i64 %tag62, 5, !dbg !142
  br i1 %match.cmp71, label %match.arm70, label %match.next72, !dbg !142

match.arm70:                                      ; preds = %match.next66
  %payload73 = ashr i64 %idx59, 8, !dbg !142
  %self74 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call75 = call i64 @Checker.validate_periph(i64 %self74, i64 %payload73), !dbg !142
  store i64 %call75, ptr %match.res61, align 8, !dbg !142
  br label %match.end63, !dbg !142

match.next72:                                     ; preds = %match.next66
  br label %match.arm76, !dbg !142

match.arm76:                                      ; preds = %match.next72
  br label %match.end63, !dbg !142

then:                                             ; preds = %while.end53
  %di1c = alloca i64, align 8, !dbg !145
  store i64 0, ptr %di1c, align 8, !dbg !145, !tbaa !11
    #dbg_declare(ptr %di1c, !125, !DIExpression(), !146)
  br label %while.cond82, !dbg !147

else:                                             ; preds = %while.end53
  br label %merge, !dbg !148

merge:                                            ; preds = %else, %while.end84
  %ifval = phi i64 [ 0, %while.end84 ], [ 0, %else ], !dbg !148
  %di2 = alloca i64, align 8, !dbg !149
  store i64 0, ptr %di2, align 8, !dbg !149, !tbaa !11
    #dbg_declare(ptr %di2, !127, !DIExpression(), !150)
  br label %while.cond105, !dbg !151

while.cond82:                                     ; preds = %match.end94, %then
  %di1c85 = load i64, ptr %di1c, align 8, !dbg !147, !tbaa !11
  %lt86 = icmp slt i64 %di1c85, %call2, !dbg !147
  %lt.i6487 = zext i1 %lt86 to i64, !dbg !147
  %cond88 = trunc i64 %lt.i6487 to i1, !dbg !147
  br i1 %cond88, label %while.body83, label %while.end84, !dbg !147

while.body83:                                     ; preds = %while.cond82
  %di1c89 = load i64, ptr %di1c, align 8, !dbg !152, !tbaa !11
  %idx90 = call i64 @List.__index(i64 %call, i64 %di1c89), !dbg !152
  %decl91 = alloca i64, align 8, !dbg !152
  store i64 %idx90, ptr %decl91, align 8, !dbg !152
    #dbg_declare(ptr %decl91, !126, !DIExpression(), !153)
  %match.res92 = alloca i64, align 8, !dbg !152
  store i64 0, ptr %match.res92, align 8, !dbg !152
  %tag93 = and i64 %idx90, 255, !dbg !152
  %match.cmp96 = icmp eq i64 %tag93, 8, !dbg !152
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !152

while.end84:                                      ; preds = %while.cond82
  br label %merge, !dbg !148

match.end94:                                      ; preds = %match.arm101, %match.arm95
  %match.val102 = load i64, ptr %match.res92, align 8, !dbg !152
  %di1c103 = load i64, ptr %di1c, align 8, !dbg !148, !tbaa !11
  %add104 = add i64 %di1c103, 1, !dbg !148
  store i64 %add104, ptr %di1c, align 8, !dbg !148, !tbaa !11
  br label %while.cond82, !dbg !148

match.arm95:                                      ; preds = %while.body83
  %payload98 = ashr i64 %idx90, 8, !dbg !152
  %self99 = load i64, ptr %self, align 8, !dbg !152, !tbaa !11
  %call100 = call i64 @Checker.check_use_tier(i64 %self99, i64 %payload98), !dbg !152
  store i64 %call100, ptr %match.res92, align 8, !dbg !152
  br label %match.end94, !dbg !152

match.next97:                                     ; preds = %while.body83
  br label %match.arm101, !dbg !152

match.arm101:                                     ; preds = %match.next97
  br label %match.end94, !dbg !152

while.cond105:                                    ; preds = %match.end117, %merge
  %di2108 = load i64, ptr %di2, align 8, !dbg !151, !tbaa !11
  %lt109 = icmp slt i64 %di2108, %call2, !dbg !151
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !151
  %cond111 = trunc i64 %lt.i64110 to i1, !dbg !151
  br i1 %cond111, label %while.body106, label %while.end107, !dbg !151

while.body106:                                    ; preds = %while.cond105
  %di2112 = load i64, ptr %di2, align 8, !dbg !154, !tbaa !11
  %idx113 = call i64 @List.__index(i64 %call, i64 %di2112), !dbg !154
  %decl114 = alloca i64, align 8, !dbg !154
  store i64 %idx113, ptr %decl114, align 8, !dbg !154
    #dbg_declare(ptr %decl114, !128, !DIExpression(), !155)
  %match.res115 = alloca i64, align 8, !dbg !154
  store i64 0, ptr %match.res115, align 8, !dbg !154
  %tag116 = and i64 %idx113, 255, !dbg !154
  %match.cmp119 = icmp eq i64 %tag116, 0, !dbg !154
  br i1 %match.cmp119, label %match.arm118, label %match.next120, !dbg !154

while.end107:                                     ; preds = %while.cond105
  %self140 = load i64, ptr %self, align 8, !dbg !156, !tbaa !11
  %file141 = load i64, ptr %file, align 8, !dbg !156, !tbaa !11
  %call142 = call i64 @Checker.check_async_calls(i64 %self140, i64 %file141), !dbg !156
  ret i64 %call142, !dbg !156

match.end117:                                     ; preds = %match.arm136, %match.arm130, %match.arm124, %match.arm118
  %match.val137 = load i64, ptr %match.res115, align 8, !dbg !154
  %di2138 = load i64, ptr %di2, align 8, !dbg !156, !tbaa !11
  %add139 = add i64 %di2138, 1, !dbg !156
  store i64 %add139, ptr %di2, align 8, !dbg !156, !tbaa !11
  br label %while.cond105, !dbg !156

match.arm118:                                     ; preds = %while.body106
  %payload121 = ashr i64 %idx113, 8, !dbg !154
  %self122 = load i64, ptr %self, align 8, !dbg !154, !tbaa !11
  %call123 = call i64 @Checker.check_fn_decl(i64 %self122, i64 %payload121), !dbg !154
  store i64 %call123, ptr %match.res115, align 8, !dbg !154
  br label %match.end117, !dbg !154

match.next120:                                    ; preds = %while.body106
  %match.cmp125 = icmp eq i64 %tag116, 6, !dbg !154
  br i1 %match.cmp125, label %match.arm124, label %match.next126, !dbg !154

match.arm124:                                     ; preds = %match.next120
  %payload127 = ashr i64 %idx113, 8, !dbg !154
  %self128 = load i64, ptr %self, align 8, !dbg !154, !tbaa !11
  %call129 = call i64 @Checker.check_impl_decl(i64 %self128, i64 %payload127), !dbg !154
  store i64 %call129, ptr %match.res115, align 8, !dbg !154
  br label %match.end117, !dbg !154

match.next126:                                    ; preds = %match.next120
  %match.cmp131 = icmp eq i64 %tag116, 9, !dbg !154
  br i1 %match.cmp131, label %match.arm130, label %match.next132, !dbg !154

match.arm130:                                     ; preds = %match.next126
  %payload133 = ashr i64 %idx113, 8, !dbg !154
  %self134 = load i64, ptr %self, align 8, !dbg !154, !tbaa !11
  %call135 = call i64 @Checker.check_test_decl(i64 %self134, i64 %payload133), !dbg !154
  store i64 %call135, ptr %match.res115, align 8, !dbg !154
  br label %match.end117, !dbg !154

match.next132:                                    ; preds = %match.next126
  br label %match.arm136, !dbg !154

match.arm136:                                     ; preds = %match.next132
  br label %match.end117, !dbg !154
}

declare i64 @File.__field_get_decls(i64)

declare i64 @List.__index(i64, i64)

define i64 @Checker.register_struct(i64 %0, i64 %1) !dbg !157 {
entry:
  %self = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %self, align 8, !dbg !156
  %d = alloca i64, align 8, !dbg !156
  store i64 %1, ptr %d, align 8, !dbg !156
  %fields = alloca i64, align 8, !dbg !180
  %call = call i64 @List.new(), !dbg !180
  store i64 %call, ptr %fields, align 8, !dbg !180, !tbaa !11
    #dbg_declare(ptr %fields, !159, !DIExpression(), !181)
  %d1 = load i64, ptr %d, align 8, !dbg !182, !tbaa !11
  %call2 = call i64 @StructDecl.__field_get_fields(i64 %d1), !dbg !182
  %flist = alloca i64, align 8, !dbg !182
  store i64 %call2, ptr %flist, align 8, !dbg !182
    #dbg_declare(ptr %flist, !160, !DIExpression(), !183)
  %call3 = call i64 @List.len(i64 %call2), !dbg !184
  %fcount = alloca i64, align 8, !dbg !184
  store i64 %call3, ptr %fcount, align 8, !dbg !184
    #dbg_declare(ptr %fcount, !161, !DIExpression(), !185)
  %fi = alloca i64, align 8, !dbg !186
  store i64 0, ptr %fi, align 8, !dbg !186, !tbaa !11
    #dbg_declare(ptr %fi, !162, !DIExpression(), !187)
  br label %while.cond, !dbg !188

while.cond:                                       ; preds = %while.body, %entry
  %fi4 = load i64, ptr %fi, align 8, !dbg !188, !tbaa !11
  %lt = icmp slt i64 %fi4, %call3, !dbg !188
  %lt.i64 = zext i1 %lt to i64, !dbg !188
  %cond = trunc i64 %lt.i64 to i1, !dbg !188
  br i1 %cond, label %while.body, label %while.end, !dbg !188

while.body:                                       ; preds = %while.cond
  %fi5 = load i64, ptr %fi, align 8, !dbg !189, !tbaa !11
  %idx = call i64 @List.__index(i64 %call2, i64 %fi5), !dbg !189
  %f = alloca i64, align 8, !dbg !189
  store i64 %idx, ptr %f, align 8, !dbg !189
    #dbg_declare(ptr %f, !163, !DIExpression(), !190)
  %call6 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !191
  %fname = alloca i64, align 8, !dbg !191
  store i64 %call6, ptr %fname, align 8, !dbg !191
    #dbg_declare(ptr %fname, !164, !DIExpression(), !192)
  %call7 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx), !dbg !193
  %fte = alloca i64, align 8, !dbg !193
  store i64 %call7, ptr %fte, align 8, !dbg !193
    #dbg_declare(ptr %fte, !165, !DIExpression(), !194)
  %self8 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call9 = call i64 @Checker.resolve_type(i64 %self8, i64 %call7), !dbg !195
  %ft = alloca i64, align 8, !dbg !195
  store i64 %call9, ptr %ft, align 8, !dbg !195
    #dbg_declare(ptr %ft, !166, !DIExpression(), !196)
  %fields10 = load i64, ptr %fields, align 8, !dbg !195, !tbaa !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !195
  store i64 %call6, ptr %field, align 8, !dbg !195
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !195
  store i64 %call9, ptr %field11, align 8, !dbg !195
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !195
  store i64 0, ptr %field12, align 8, !dbg !195
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !195
  %call13 = call i64 @List.push(i64 %fields10, i64 %struct.i64), !dbg !195
  %fi14 = load i64, ptr %fi, align 8, !dbg !197, !tbaa !11
  %add = add i64 %fi14, 1, !dbg !197
  store i64 %add, ptr %fi, align 8, !dbg !197, !tbaa !11
  br label %while.cond, !dbg !197

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !198
  %call15 = call i64 @List.new(), !dbg !198
  store i64 %call15, ptr %tparams, align 8, !dbg !198, !tbaa !11
    #dbg_declare(ptr %tparams, !167, !DIExpression(), !199)
  %d16 = load i64, ptr %d, align 8, !dbg !200, !tbaa !11
  %call17 = call i64 @StructDecl.__field_get_type_params(i64 %d16), !dbg !200
  %tplist = alloca i64, align 8, !dbg !200
  store i64 %call17, ptr %tplist, align 8, !dbg !200
    #dbg_declare(ptr %tplist, !168, !DIExpression(), !201)
  %call18 = call i64 @List.len(i64 %call17), !dbg !202
  %tpcount = alloca i64, align 8, !dbg !202
  store i64 %call18, ptr %tpcount, align 8, !dbg !202
    #dbg_declare(ptr %tpcount, !169, !DIExpression(), !203)
  %ti = alloca i64, align 8, !dbg !204
  store i64 0, ptr %ti, align 8, !dbg !204, !tbaa !11
    #dbg_declare(ptr %ti, !170, !DIExpression(), !205)
  br label %while.cond19, !dbg !206

while.cond19:                                     ; preds = %while.end35, %while.end
  %ti22 = load i64, ptr %ti, align 8, !dbg !206, !tbaa !11
  %lt23 = icmp slt i64 %ti22, %call18, !dbg !206
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !206
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !206
  br i1 %cond25, label %while.body20, label %while.end21, !dbg !206

while.body20:                                     ; preds = %while.cond19
  %ti26 = load i64, ptr %ti, align 8, !dbg !207, !tbaa !11
  %idx27 = call i64 @List.__index(i64 %call17, i64 %ti26), !dbg !207
  %tp = alloca i64, align 8, !dbg !207
  store i64 %idx27, ptr %tp, align 8, !dbg !207
    #dbg_declare(ptr %tp, !171, !DIExpression(), !208)
  %tparams28 = load i64, ptr %tparams, align 8, !dbg !207, !tbaa !11
  %call29 = call i64 @TypeParam.__field_get_name(i64 %idx27), !dbg !207
  %call30 = call i64 @List.push(i64 %tparams28, i64 %call29), !dbg !207
  %call31 = call i64 @TypeParam.__field_get_bounds(i64 %idx27), !dbg !209
  %tp_bounds = alloca i64, align 8, !dbg !209
  store i64 %call31, ptr %tp_bounds, align 8, !dbg !209
    #dbg_declare(ptr %tp_bounds, !172, !DIExpression(), !210)
  %call32 = call i64 @List.len(i64 %call31), !dbg !211
  %bcount = alloca i64, align 8, !dbg !211
  store i64 %call32, ptr %bcount, align 8, !dbg !211
    #dbg_declare(ptr %bcount, !173, !DIExpression(), !212)
  %bi = alloca i64, align 8, !dbg !213
  store i64 0, ptr %bi, align 8, !dbg !213, !tbaa !11
    #dbg_declare(ptr %bi, !174, !DIExpression(), !214)
  br label %while.cond33, !dbg !215

while.end21:                                      ; preds = %while.cond19
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %d61 = load i64, ptr %d, align 8, !dbg !216, !tbaa !11
  %s.ptr62 = inttoptr i64 %d61 to ptr, !dbg !216
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !216
  %name = load i64, ptr %field63, align 8, !dbg !216
  %field64 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !216
  store i64 %name, ptr %field64, align 8, !dbg !216
  %fields65 = load i64, ptr %fields, align 8, !dbg !216, !tbaa !11
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !216
  store i64 %fields65, ptr %field66, align 8, !dbg !216
  %tparams67 = load i64, ptr %tparams, align 8, !dbg !216, !tbaa !11
  %field68 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct60, i32 0, i32 2, !dbg !216
  store i64 %tparams67, ptr %field68, align 8, !dbg !216
  %struct.i6469 = ptrtoint ptr %struct60 to i64, !dbg !216
  %shl = shl i64 %struct.i6469, 8, !dbg !216
  %enum = or i64 %shl, 5, !dbg !216
  %st = alloca i64, align 8, !dbg !216
  store i64 %enum, ptr %st, align 8, !dbg !216
    #dbg_declare(ptr %st, !179, !DIExpression(), !217)
  %self70 = load i64, ptr %self, align 8, !dbg !216, !tbaa !11
  %s.ptr71 = inttoptr i64 %self70 to ptr, !dbg !216
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !216
  %types = load i64, ptr %field72, align 8, !dbg !216
  %d73 = load i64, ptr %d, align 8, !dbg !216, !tbaa !11
  %s.ptr74 = inttoptr i64 %d73 to ptr, !dbg !216
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !216
  %name76 = load i64, ptr %field75, align 8, !dbg !216
  %call77 = call i64 @Map.set(i64 %types, i64 %name76, i64 %enum), !dbg !216
  ret i64 %call77, !dbg !216

while.cond33:                                     ; preds = %merge, %while.body20
  %bi36 = load i64, ptr %bi, align 8, !dbg !215, !tbaa !11
  %lt37 = icmp slt i64 %bi36, %call32, !dbg !215
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !215
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !215
  br i1 %cond39, label %while.body34, label %while.end35, !dbg !215

while.body34:                                     ; preds = %while.cond33
  %bi40 = load i64, ptr %bi, align 8, !dbg !218, !tbaa !11
  %idx41 = call i64 @List.__index(i64 %call31, i64 %bi40), !dbg !218
  %bound = alloca i64, align 8, !dbg !218
  store i64 %idx41, ptr %bound, align 8, !dbg !218
    #dbg_declare(ptr %bound, !175, !DIExpression(), !219)
  %self42 = load i64, ptr %self, align 8, !dbg !220, !tbaa !11
  %call43 = call i64 @Checker.resolve_bound_name(i64 %self42, i64 %idx41), !dbg !220
  %bname = alloca i64, align 8, !dbg !220
  store i64 %call43, ptr %bname, align 8, !dbg !220
    #dbg_declare(ptr %bname, !176, !DIExpression(), !221)
  %streq = call i64 @str_eq(i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !220
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !220
  %strne = zext i1 %strne.cmp to i64, !dbg !220
  %cond44 = trunc i64 %strne to i1, !dbg !220
  br i1 %cond44, label %then, label %else, !dbg !220

while.end35:                                      ; preds = %while.cond33
  %ti58 = load i64, ptr %ti, align 8, !dbg !222, !tbaa !11
  %add59 = add i64 %ti58, 1, !dbg !222
  store i64 %add59, ptr %ti, align 8, !dbg !222, !tbaa !11
  br label %while.cond19, !dbg !222

then:                                             ; preds = %while.body34
  %self45 = load i64, ptr %self, align 8, !dbg !223, !tbaa !11
  %s.ptr = inttoptr i64 %self45 to ptr, !dbg !223
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !223
  %traits = load i64, ptr %field46, align 8, !dbg !223
  %call47 = call i64 @Map.get(i64 %traits, i64 %call43), !dbg !223
  %found = alloca i64, align 8, !dbg !223
  store i64 %call47, ptr %found, align 8, !dbg !223
    #dbg_declare(ptr %found, !177, !DIExpression(), !224)
  %match.res = alloca i64, align 8, !dbg !223
  store i64 0, ptr %match.res, align 8, !dbg !223
  %tag = and i64 %call47, 255, !dbg !223
  %tag.val = call i64 @Option.Some(), !dbg !223
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !223
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !223

else:                                             ; preds = %while.body34
  br label %merge, !dbg !225

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !225
  %bi56 = load i64, ptr %bi, align 8, !dbg !226, !tbaa !11
  %add57 = add i64 %bi56, 1, !dbg !226
  store i64 %add57, ptr %bi, align 8, !dbg !226, !tbaa !11
  br label %while.cond33, !dbg !226

match.end:                                        ; preds = %match.arm48, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !225
  br label %merge, !dbg !225

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call47, 8, !dbg !223
  br label %match.end, !dbg !223

match.next:                                       ; preds = %then
  %tag.val49 = call i64 @Option.None(), !dbg !223
  %match.cmp50 = icmp eq i64 %tag, %tag.val49, !dbg !223
  br i1 %match.cmp50, label %match.arm48, label %match.end, !dbg !223

match.arm48:                                      ; preds = %match.next
  %d51 = load i64, ptr %d, align 8, !dbg !225, !tbaa !11
  %call52 = call i64 @StructDecl.__field_get_pos(i64 %d51), !dbg !225
  %spos = alloca i64, align 8, !dbg !225
  store i64 %call52, ptr %spos, align 8, !dbg !225
    #dbg_declare(ptr %spos, !178, !DIExpression(), !227)
  %self53 = load i64, ptr %self, align 8, !dbg !225, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %call43), !dbg !225
  %concat54 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !225
  %call55 = call i64 @Checker.error(i64 %self53, i64 %call52, i64 %concat54), !dbg !225
  store i64 %call55, ptr %match.res, align 8, !dbg !225
  br label %match.end, !dbg !225
}

define i64 @Checker.register_enum(i64 %0, i64 %1) !dbg !228 {
entry:
  %self = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %self, align 8, !dbg !216
  %d = alloca i64, align 8, !dbg !216
  store i64 %1, ptr %d, align 8, !dbg !216
  %variants = alloca i64, align 8, !dbg !247
  %call = call i64 @List.new(), !dbg !247
  store i64 %call, ptr %variants, align 8, !dbg !247, !tbaa !11
    #dbg_declare(ptr %variants, !230, !DIExpression(), !248)
  %d1 = load i64, ptr %d, align 8, !dbg !249, !tbaa !11
  %call2 = call i64 @EnumDecl.__field_get_variants(i64 %d1), !dbg !249
  %vlist = alloca i64, align 8, !dbg !249
  store i64 %call2, ptr %vlist, align 8, !dbg !249
    #dbg_declare(ptr %vlist, !231, !DIExpression(), !250)
  %call3 = call i64 @List.len(i64 %call2), !dbg !251
  %vcount = alloca i64, align 8, !dbg !251
  store i64 %call3, ptr %vcount, align 8, !dbg !251
    #dbg_declare(ptr %vcount, !232, !DIExpression(), !252)
  %vi = alloca i64, align 8, !dbg !253
  store i64 0, ptr %vi, align 8, !dbg !253, !tbaa !11
    #dbg_declare(ptr %vi, !233, !DIExpression(), !254)
  br label %while.cond, !dbg !255

while.cond:                                       ; preds = %while.end11, %entry
  %vi4 = load i64, ptr %vi, align 8, !dbg !255, !tbaa !11
  %lt = icmp slt i64 %vi4, %call3, !dbg !255
  %lt.i64 = zext i1 %lt to i64, !dbg !255
  %cond = trunc i64 %lt.i64 to i1, !dbg !255
  br i1 %cond, label %while.body, label %while.end, !dbg !255

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !256, !tbaa !11
  %idx = call i64 @List.__index(i64 %call2, i64 %vi5), !dbg !256
  %v = alloca i64, align 8, !dbg !256
  store i64 %idx, ptr %v, align 8, !dbg !256
    #dbg_declare(ptr %v, !234, !DIExpression(), !257)
  %vtypes = alloca i64, align 8, !dbg !258
  %call6 = call i64 @List.new(), !dbg !258
  store i64 %call6, ptr %vtypes, align 8, !dbg !258, !tbaa !11
    #dbg_declare(ptr %vtypes, !235, !DIExpression(), !259)
  %call7 = call i64 @VariantDecl.__field_get_types(i64 %idx), !dbg !260
  %vtlist = alloca i64, align 8, !dbg !260
  store i64 %call7, ptr %vtlist, align 8, !dbg !260
    #dbg_declare(ptr %vtlist, !236, !DIExpression(), !261)
  %call8 = call i64 @List.len(i64 %call7), !dbg !262
  %vtcount = alloca i64, align 8, !dbg !262
  store i64 %call8, ptr %vtcount, align 8, !dbg !262
    #dbg_declare(ptr %vtcount, !237, !DIExpression(), !263)
  %vti = alloca i64, align 8, !dbg !264
  store i64 0, ptr %vti, align 8, !dbg !264, !tbaa !11
    #dbg_declare(ptr %vti, !238, !DIExpression(), !265)
  br label %while.cond9, !dbg !266

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !267
  %call30 = call i64 @List.new(), !dbg !267
  store i64 %call30, ptr %tparams, align 8, !dbg !267, !tbaa !11
    #dbg_declare(ptr %tparams, !241, !DIExpression(), !268)
  %d31 = load i64, ptr %d, align 8, !dbg !269, !tbaa !11
  %call32 = call i64 @EnumDecl.__field_get_type_params(i64 %d31), !dbg !269
  %tplist = alloca i64, align 8, !dbg !269
  store i64 %call32, ptr %tplist, align 8, !dbg !269
    #dbg_declare(ptr %tplist, !242, !DIExpression(), !270)
  %call33 = call i64 @List.len(i64 %call32), !dbg !271
  %tpcount = alloca i64, align 8, !dbg !271
  store i64 %call33, ptr %tpcount, align 8, !dbg !271
    #dbg_declare(ptr %tpcount, !243, !DIExpression(), !272)
  %ti = alloca i64, align 8, !dbg !273
  store i64 0, ptr %ti, align 8, !dbg !273, !tbaa !11
    #dbg_declare(ptr %ti, !244, !DIExpression(), !274)
  br label %while.cond34, !dbg !275

while.cond9:                                      ; preds = %while.body10, %while.body
  %vti12 = load i64, ptr %vti, align 8, !dbg !266, !tbaa !11
  %lt13 = icmp slt i64 %vti12, %call8, !dbg !266
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !266
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !266
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !266

while.body10:                                     ; preds = %while.cond9
  %vti16 = load i64, ptr %vti, align 8, !dbg !276, !tbaa !11
  %idx17 = call i64 @List.__index(i64 %call7, i64 %vti16), !dbg !276
  %t = alloca i64, align 8, !dbg !276
  store i64 %idx17, ptr %t, align 8, !dbg !276
    #dbg_declare(ptr %t, !239, !DIExpression(), !277)
  %vtypes18 = load i64, ptr %vtypes, align 8, !dbg !276, !tbaa !11
  %self19 = load i64, ptr %self, align 8, !dbg !276, !tbaa !11
  %call20 = call i64 @Checker.resolve_type(i64 %self19, i64 %idx17), !dbg !276
  %call21 = call i64 @List.push(i64 %vtypes18, i64 %call20), !dbg !276
  %vti22 = load i64, ptr %vti, align 8, !dbg !278, !tbaa !11
  %add = add i64 %vti22, 1, !dbg !278
  store i64 %add, ptr %vti, align 8, !dbg !278, !tbaa !11
  br label %while.cond9, !dbg !278

while.end11:                                      ; preds = %while.cond9
  %call23 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !279
  %vname = alloca i64, align 8, !dbg !279
  store i64 %call23, ptr %vname, align 8, !dbg !279
    #dbg_declare(ptr %vname, !240, !DIExpression(), !280)
  %variants24 = load i64, ptr %variants, align 8, !dbg !279, !tbaa !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !279
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !279
  store i64 %call23, ptr %field, align 8, !dbg !279
  %vtypes25 = load i64, ptr %vtypes, align 8, !dbg !279, !tbaa !11
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !279
  store i64 %vtypes25, ptr %field26, align 8, !dbg !279
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !279
  %call27 = call i64 @List.push(i64 %variants24, i64 %struct.i64), !dbg !279
  %vi28 = load i64, ptr %vi, align 8, !dbg !281, !tbaa !11
  %add29 = add i64 %vi28, 1, !dbg !281
  store i64 %add29, ptr %vi, align 8, !dbg !281, !tbaa !11
  br label %while.cond, !dbg !281

while.cond34:                                     ; preds = %while.body35, %while.end
  %ti37 = load i64, ptr %ti, align 8, !dbg !275, !tbaa !11
  %lt38 = icmp slt i64 %ti37, %call33, !dbg !275
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !275
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !275
  br i1 %cond40, label %while.body35, label %while.end36, !dbg !275

while.body35:                                     ; preds = %while.cond34
  %ti41 = load i64, ptr %ti, align 8, !dbg !282, !tbaa !11
  %idx42 = call i64 @List.__index(i64 %call32, i64 %ti41), !dbg !282
  %tp = alloca i64, align 8, !dbg !282
  store i64 %idx42, ptr %tp, align 8, !dbg !282
    #dbg_declare(ptr %tp, !245, !DIExpression(), !283)
  %tparams43 = load i64, ptr %tparams, align 8, !dbg !282, !tbaa !11
  %call44 = call i64 @TypeParam.__field_get_name(i64 %idx42), !dbg !282
  %call45 = call i64 @List.push(i64 %tparams43, i64 %call44), !dbg !282
  %ti46 = load i64, ptr %ti, align 8, !dbg !284, !tbaa !11
  %add47 = add i64 %ti46, 1, !dbg !284
  store i64 %add47, ptr %ti, align 8, !dbg !284, !tbaa !11
  br label %while.cond34, !dbg !284

while.end36:                                      ; preds = %while.cond34
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !285
  %d49 = load i64, ptr %d, align 8, !dbg !285, !tbaa !11
  %s.ptr = inttoptr i64 %d49 to ptr, !dbg !285
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !285
  %name = load i64, ptr %field50, align 8, !dbg !285
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !285
  store i64 %name, ptr %field51, align 8, !dbg !285
  %variants52 = load i64, ptr %variants, align 8, !dbg !285, !tbaa !11
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !285
  store i64 %variants52, ptr %field53, align 8, !dbg !285
  %tparams54 = load i64, ptr %tparams, align 8, !dbg !285, !tbaa !11
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !285
  store i64 %tparams54, ptr %field55, align 8, !dbg !285
  %struct.i6456 = ptrtoint ptr %struct48 to i64, !dbg !285
  %shl = shl i64 %struct.i6456, 8, !dbg !285
  %enum = or i64 %shl, 6, !dbg !285
  %et = alloca i64, align 8, !dbg !285
  store i64 %enum, ptr %et, align 8, !dbg !285
    #dbg_declare(ptr %et, !246, !DIExpression(), !286)
  %self57 = load i64, ptr %self, align 8, !dbg !285, !tbaa !11
  %s.ptr58 = inttoptr i64 %self57 to ptr, !dbg !285
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 3, !dbg !285
  %types = load i64, ptr %field59, align 8, !dbg !285
  %d60 = load i64, ptr %d, align 8, !dbg !285, !tbaa !11
  %s.ptr61 = inttoptr i64 %d60 to ptr, !dbg !285
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 2, !dbg !285
  %name63 = load i64, ptr %field62, align 8, !dbg !285
  %call64 = call i64 @Map.set(i64 %types, i64 %name63, i64 %enum), !dbg !285
  ret i64 %call64, !dbg !285
}

define i64 @Checker.register_func(i64 %0, i64 %1) !dbg !287 {
entry:
  %self = alloca i64, align 8, !dbg !285
  store i64 %0, ptr %self, align 8, !dbg !285
  %d = alloca i64, align 8, !dbg !285
  store i64 %1, ptr %d, align 8, !dbg !285
  %self1 = load i64, ptr %self, align 8, !dbg !316, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !316
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !316
  %foreign_fns = load i64, ptr %field, align 8, !dbg !316
  %d2 = load i64, ptr %d, align 8, !dbg !316, !tbaa !11
  %s.ptr3 = inttoptr i64 %d2 to ptr, !dbg !316
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !316
  %name = load i64, ptr %field4, align 8, !dbg !316
  %call = call i64 @Map.get(i64 %foreign_fns, i64 %name), !dbg !316
  %dup_foreign = alloca i64, align 8, !dbg !316
  store i64 %call, ptr %dup_foreign, align 8, !dbg !316
    #dbg_declare(ptr %dup_foreign, !289, !DIExpression(), !317)
  %match.res = alloca i64, align 8, !dbg !316
  store i64 0, ptr %match.res, align 8, !dbg !316
  %tag = and i64 %call, 255, !dbg !316
  %tag.val = call i64 @Option.Some(), !dbg !316
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !316
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !316

match.end:                                        ; preds = %match.arm16, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !318
  %tparams = alloca i64, align 8, !dbg !319
  %call19 = call i64 @List.new(), !dbg !319
  store i64 %call19, ptr %tparams, align 8, !dbg !319, !tbaa !11
    #dbg_declare(ptr %tparams, !291, !DIExpression(), !320)
  %d20 = load i64, ptr %d, align 8, !dbg !321, !tbaa !11
  %s.ptr21 = inttoptr i64 %d20 to ptr, !dbg !321
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !321
  %type_params = load i64, ptr %field22, align 8, !dbg !321
  %tplist = alloca i64, align 8, !dbg !321
  store i64 %type_params, ptr %tplist, align 8, !dbg !321
    #dbg_declare(ptr %tplist, !292, !DIExpression(), !322)
  %call23 = call i64 @List.len(i64 %type_params), !dbg !323
  %tpcount = alloca i64, align 8, !dbg !323
  store i64 %call23, ptr %tpcount, align 8, !dbg !323
    #dbg_declare(ptr %tpcount, !293, !DIExpression(), !324)
  %ti = alloca i64, align 8, !dbg !325
  store i64 0, ptr %ti, align 8, !dbg !325, !tbaa !11
    #dbg_declare(ptr %ti, !294, !DIExpression(), !326)
  br label %while.cond, !dbg !327

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !316
  %d5 = load i64, ptr %d, align 8, !dbg !328, !tbaa !11
  %s.ptr6 = inttoptr i64 %d5 to ptr, !dbg !328
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !328
  %name8 = load i64, ptr %field7, align 8, !dbg !328
  %call9 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %name8), !dbg !328
  %call10 = call i64 @__vela_string_concat(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !328
  %msg = alloca i64, align 8, !dbg !328
  store i64 %call10, ptr %msg, align 8, !dbg !328
    #dbg_declare(ptr %msg, !290, !DIExpression(), !329)
  %self11 = load i64, ptr %self, align 8, !dbg !328, !tbaa !11
  %d12 = load i64, ptr %d, align 8, !dbg !328, !tbaa !11
  %s.ptr13 = inttoptr i64 %d12 to ptr, !dbg !328
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !328
  %pos = load i64, ptr %field14, align 8, !dbg !328
  %call15 = call i64 @Checker.error(i64 %self11, i64 %pos, i64 %call10), !dbg !328
  ret i64 0, !dbg !318

match.next:                                       ; preds = %entry
  %tag.val17 = call i64 @Option.None(), !dbg !318
  %match.cmp18 = icmp eq i64 %tag, %tag.val17, !dbg !318
  br i1 %match.cmp18, label %match.arm16, label %match.end, !dbg !318

match.arm16:                                      ; preds = %match.next
  br label %match.end, !dbg !318

while.cond:                                       ; preds = %while.end40, %match.end
  %ti24 = load i64, ptr %ti, align 8, !dbg !327, !tbaa !11
  %lt = icmp slt i64 %ti24, %call23, !dbg !327
  %lt.i64 = zext i1 %lt to i64, !dbg !327
  %cond = trunc i64 %lt.i64 to i1, !dbg !327
  br i1 %cond, label %while.body, label %while.end, !dbg !327

while.body:                                       ; preds = %while.cond
  %ti25 = load i64, ptr %ti, align 8, !dbg !330, !tbaa !11
  %idx = call i64 @List.__index(i64 %type_params, i64 %ti25), !dbg !330
  %tp = alloca i64, align 8, !dbg !330
  store i64 %idx, ptr %tp, align 8, !dbg !330
    #dbg_declare(ptr %tp, !295, !DIExpression(), !331)
  %call26 = call i64 @TypeParam.__field_get_name(i64 %idx), !dbg !332
  %tp_name = alloca i64, align 8, !dbg !332
  store i64 %call26, ptr %tp_name, align 8, !dbg !332
    #dbg_declare(ptr %tp_name, !296, !DIExpression(), !333)
  %tparams27 = load i64, ptr %tparams, align 8, !dbg !332, !tbaa !11
  %call28 = call i64 @List.push(i64 %tparams27, i64 %call26), !dbg !332
  %self29 = load i64, ptr %self, align 8, !dbg !332, !tbaa !11
  %s.ptr30 = inttoptr i64 %self29 to ptr, !dbg !332
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !332
  %types = load i64, ptr %field31, align 8, !dbg !332
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !332
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !332
  store i64 %call26, ptr %field32, align 8, !dbg !332
  %call33 = call i64 @List.new(), !dbg !332
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !332
  store i64 %call33, ptr %field34, align 8, !dbg !332
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !332
  %shl = shl i64 %struct.i64, 8, !dbg !332
  %enum = or i64 %shl, 9, !dbg !332
  %call35 = call i64 @Map.set(i64 %types, i64 %call26, i64 %enum), !dbg !332
  %call36 = call i64 @TypeParam.__field_get_bounds(i64 %idx), !dbg !334
  %tp_bounds = alloca i64, align 8, !dbg !334
  store i64 %call36, ptr %tp_bounds, align 8, !dbg !334
    #dbg_declare(ptr %tp_bounds, !297, !DIExpression(), !335)
  %call37 = call i64 @List.len(i64 %call36), !dbg !336
  %bcount = alloca i64, align 8, !dbg !336
  store i64 %call37, ptr %bcount, align 8, !dbg !336
    #dbg_declare(ptr %bcount, !298, !DIExpression(), !337)
  %bi = alloca i64, align 8, !dbg !338
  store i64 0, ptr %bi, align 8, !dbg !338, !tbaa !11
    #dbg_declare(ptr %bi, !299, !DIExpression(), !339)
  br label %while.cond38, !dbg !340

while.end:                                        ; preds = %while.cond
  %params = alloca i64, align 8, !dbg !341
  %call67 = call i64 @List.new(), !dbg !341
  store i64 %call67, ptr %params, align 8, !dbg !341, !tbaa !11
    #dbg_declare(ptr %params, !302, !DIExpression(), !342)
  %d68 = load i64, ptr %d, align 8, !dbg !343, !tbaa !11
  %s.ptr69 = inttoptr i64 %d68 to ptr, !dbg !343
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 4, !dbg !343
  %params71 = load i64, ptr %field70, align 8, !dbg !343
  %plist = alloca i64, align 8, !dbg !343
  store i64 %params71, ptr %plist, align 8, !dbg !343
    #dbg_declare(ptr %plist, !303, !DIExpression(), !344)
  %call72 = call i64 @List.len(i64 %params71), !dbg !345
  %pcount = alloca i64, align 8, !dbg !345
  store i64 %call72, ptr %pcount, align 8, !dbg !345
    #dbg_declare(ptr %pcount, !304, !DIExpression(), !346)
  %pi = alloca i64, align 8, !dbg !347
  store i64 0, ptr %pi, align 8, !dbg !347, !tbaa !11
    #dbg_declare(ptr %pi, !305, !DIExpression(), !348)
  br label %while.cond73, !dbg !349

while.cond38:                                     ; preds = %merge, %while.body
  %bi41 = load i64, ptr %bi, align 8, !dbg !340, !tbaa !11
  %lt42 = icmp slt i64 %bi41, %call37, !dbg !340
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !340
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !340
  br i1 %cond44, label %while.body39, label %while.end40, !dbg !340

while.body39:                                     ; preds = %while.cond38
  %bi45 = load i64, ptr %bi, align 8, !dbg !350, !tbaa !11
  %idx46 = call i64 @List.__index(i64 %call36, i64 %bi45), !dbg !350
  %bound = alloca i64, align 8, !dbg !350
  store i64 %idx46, ptr %bound, align 8, !dbg !350
    #dbg_declare(ptr %bound, !300, !DIExpression(), !351)
  %self47 = load i64, ptr %self, align 8, !dbg !352, !tbaa !11
  %call48 = call i64 @Checker.resolve_bound_name(i64 %self47, i64 %idx46), !dbg !352
  %bname = alloca i64, align 8, !dbg !352
  store i64 %call48, ptr %bname, align 8, !dbg !352
    #dbg_declare(ptr %bname, !301, !DIExpression(), !353)
  %streq = call i64 @str_eq(i64 %call48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !352
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !352
  %strne = zext i1 %strne.cmp to i64, !dbg !352
  %cond49 = trunc i64 %strne to i1, !dbg !352
  br i1 %cond49, label %then, label %else, !dbg !352

while.end40:                                      ; preds = %while.cond38
  %ti65 = load i64, ptr %ti, align 8, !dbg !354, !tbaa !11
  %add66 = add i64 %ti65, 1, !dbg !354
  store i64 %add66, ptr %ti, align 8, !dbg !354, !tbaa !11
  br label %while.cond, !dbg !354

then:                                             ; preds = %while.body39
  %self50 = load i64, ptr %self, align 8, !dbg !352, !tbaa !11
  %s.ptr51 = inttoptr i64 %self50 to ptr, !dbg !352
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 7, !dbg !352
  %func_bounds = load i64, ptr %field52, align 8, !dbg !352
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %d54 = load i64, ptr %d, align 8, !dbg !352, !tbaa !11
  %s.ptr55 = inttoptr i64 %d54 to ptr, !dbg !352
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !352
  %name57 = load i64, ptr %field56, align 8, !dbg !352
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !352
  store i64 %name57, ptr %field58, align 8, !dbg !352
  %ti59 = load i64, ptr %ti, align 8, !dbg !352, !tbaa !11
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !352
  store i64 %ti59, ptr %field60, align 8, !dbg !352
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !352
  store i64 %call48, ptr %field61, align 8, !dbg !352
  %struct.i6462 = ptrtoint ptr %struct53 to i64, !dbg !352
  %call63 = call i64 @List.push(i64 %func_bounds, i64 %struct.i6462), !dbg !352
  br label %merge, !dbg !352

else:                                             ; preds = %while.body39
  br label %merge, !dbg !352

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call63, %then ], [ 0, %else ], !dbg !352
  %bi64 = load i64, ptr %bi, align 8, !dbg !355, !tbaa !11
  %add = add i64 %bi64, 1, !dbg !355
  store i64 %add, ptr %bi, align 8, !dbg !355, !tbaa !11
  br label %while.cond38, !dbg !355

while.cond73:                                     ; preds = %while.body74, %while.end
  %pi76 = load i64, ptr %pi, align 8, !dbg !349, !tbaa !11
  %lt77 = icmp slt i64 %pi76, %call72, !dbg !349
  %lt.i6478 = zext i1 %lt77 to i64, !dbg !349
  %cond79 = trunc i64 %lt.i6478 to i1, !dbg !349
  br i1 %cond79, label %while.body74, label %while.end75, !dbg !349

while.body74:                                     ; preds = %while.cond73
  %pi80 = load i64, ptr %pi, align 8, !dbg !356, !tbaa !11
  %idx81 = call i64 @List.__index(i64 %params71, i64 %pi80), !dbg !356
  %p = alloca i64, align 8, !dbg !356
  store i64 %idx81, ptr %p, align 8, !dbg !356
    #dbg_declare(ptr %p, !306, !DIExpression(), !357)
  %call82 = call i64 @Param.__field_get_type_expr(i64 %idx81), !dbg !358
  %pte = alloca i64, align 8, !dbg !358
  store i64 %call82, ptr %pte, align 8, !dbg !358
    #dbg_declare(ptr %pte, !307, !DIExpression(), !359)
  %params83 = load i64, ptr %params, align 8, !dbg !358, !tbaa !11
  %self84 = load i64, ptr %self, align 8, !dbg !358, !tbaa !11
  %call85 = call i64 @Checker.resolve_type(i64 %self84, i64 %call82), !dbg !358
  %call86 = call i64 @List.push(i64 %params83, i64 %call85), !dbg !358
  %pi87 = load i64, ptr %pi, align 8, !dbg !360, !tbaa !11
  %add88 = add i64 %pi87, 1, !dbg !360
  store i64 %add88, ptr %pi, align 8, !dbg !360, !tbaa !11
  br label %while.cond73, !dbg !360

while.end75:                                      ; preds = %while.cond73
  %ret = alloca i64, align 8, !dbg !361
  %call89 = call i64 @mk_void(), !dbg !361
  store i64 %call89, ptr %ret, align 8, !dbg !361, !tbaa !11
    #dbg_declare(ptr %ret, !308, !DIExpression(), !362)
  %d90 = load i64, ptr %d, align 8, !dbg !361, !tbaa !11
  %s.ptr91 = inttoptr i64 %d90 to ptr, !dbg !361
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 5, !dbg !361
  %ret_type = load i64, ptr %field92, align 8, !dbg !361
  %match.res93 = alloca i64, align 8, !dbg !361
  store i64 0, ptr %match.res93, align 8, !dbg !361
  %tag94 = and i64 %ret_type, 255, !dbg !361
  %tag.val97 = call i64 @Option.Some(), !dbg !361
  %match.cmp98 = icmp eq i64 %tag94, %tag.val97, !dbg !361
  br i1 %match.cmp98, label %match.arm96, label %match.next99, !dbg !361

match.end95:                                      ; preds = %match.arm109, %match.next99, %match.arm96
  %match.val120 = load i64, ptr %match.res93, align 8, !dbg !363
  %effects = alloca i64, align 8, !dbg !364
  %call121 = call i64 @List.new(), !dbg !364
  store i64 %call121, ptr %effects, align 8, !dbg !364, !tbaa !11
    #dbg_declare(ptr %effects, !309, !DIExpression(), !365)
  %d122 = load i64, ptr %d, align 8, !dbg !364, !tbaa !11
  %s.ptr123 = inttoptr i64 %d122 to ptr, !dbg !364
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 10, !dbg !364
  %effect = load i64, ptr %field124, align 8, !dbg !364
  %match.res125 = alloca i64, align 8, !dbg !364
  store i64 0, ptr %match.res125, align 8, !dbg !364
  %tag126 = and i64 %effect, 255, !dbg !364
  %tag.val129 = call i64 @Option.Some(), !dbg !364
  %match.cmp130 = icmp eq i64 %tag126, %tag.val129, !dbg !364
  br i1 %match.cmp130, label %match.arm128, label %match.next131, !dbg !364

match.arm96:                                      ; preds = %while.end75
  %payload100 = ashr i64 %ret_type, 8, !dbg !361
  %self101 = load i64, ptr %self, align 8, !dbg !363, !tbaa !11
  %call102 = call i64 @Checker.resolve_type(i64 %self101, i64 %payload100), !dbg !363
  store i64 %call102, ptr %ret, align 8, !dbg !363, !tbaa !11
  %self103 = load i64, ptr %self, align 8, !dbg !363, !tbaa !11
  %d104 = load i64, ptr %d, align 8, !dbg !363, !tbaa !11
  %s.ptr105 = inttoptr i64 %d104 to ptr, !dbg !363
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !363
  %name107 = load i64, ptr %field106, align 8, !dbg !363
  %call108 = call i64 @Checker.classify_ret_kind(i64 %self103, i64 %name107, i64 %payload100), !dbg !363
  store i64 %call108, ptr %match.res93, align 8, !dbg !363
  br label %match.end95, !dbg !363

match.next99:                                     ; preds = %while.end75
  %tag.val110 = call i64 @Option.None(), !dbg !363
  %match.cmp111 = icmp eq i64 %tag94, %tag.val110, !dbg !363
  br i1 %match.cmp111, label %match.arm109, label %match.end95, !dbg !363

match.arm109:                                     ; preds = %match.next99
  %self112 = load i64, ptr %self, align 8, !dbg !363, !tbaa !11
  %s.ptr113 = inttoptr i64 %self112 to ptr, !dbg !363
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 16, !dbg !363
  %func_ret_kinds = load i64, ptr %field114, align 8, !dbg !363
  %d115 = load i64, ptr %d, align 8, !dbg !363, !tbaa !11
  %s.ptr116 = inttoptr i64 %d115 to ptr, !dbg !363
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 2, !dbg !363
  %name118 = load i64, ptr %field117, align 8, !dbg !363
  %call119 = call i64 @Map.set(i64 %func_ret_kinds, i64 %name118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !363
  store i64 %call119, ptr %match.res93, align 8, !dbg !363
  br label %match.end95, !dbg !363

match.end127:                                     ; preds = %match.arm135, %match.next131, %match.arm128
  %match.val138 = load i64, ptr %match.res125, align 8, !dbg !364
  %d139 = load i64, ptr %d, align 8, !dbg !366, !tbaa !11
  %call140 = call i64 @FnDecl.__field_get_annotations(i64 %d139), !dbg !366
  %ann_list = alloca i64, align 8, !dbg !366
  store i64 %call140, ptr %ann_list, align 8, !dbg !366
    #dbg_declare(ptr %ann_list, !310, !DIExpression(), !367)
  %call141 = call i64 @List.len(i64 %call140), !dbg !368
  %ann_count = alloca i64, align 8, !dbg !368
  store i64 %call141, ptr %ann_count, align 8, !dbg !368
    #dbg_declare(ptr %ann_count, !311, !DIExpression(), !369)
  %ai = alloca i64, align 8, !dbg !370
  store i64 0, ptr %ai, align 8, !dbg !370, !tbaa !11
    #dbg_declare(ptr %ai, !312, !DIExpression(), !371)
  br label %while.cond142, !dbg !372

match.arm128:                                     ; preds = %match.end95
  %payload132 = ashr i64 %effect, 8, !dbg !364
  %effects133 = load i64, ptr %effects, align 8, !dbg !364, !tbaa !11
  %call134 = call i64 @List.push(i64 %effects133, i64 %payload132), !dbg !364
  store i64 %call134, ptr %match.res125, align 8, !dbg !364
  br label %match.end127, !dbg !364

match.next131:                                    ; preds = %match.end95
  %tag.val136 = call i64 @Option.None(), !dbg !364
  %match.cmp137 = icmp eq i64 %tag126, %tag.val136, !dbg !364
  br i1 %match.cmp137, label %match.arm135, label %match.end127, !dbg !364

match.arm135:                                     ; preds = %match.next131
  br label %match.end127, !dbg !364

while.cond142:                                    ; preds = %merge184, %match.end127
  %ai145 = load i64, ptr %ai, align 8, !dbg !372, !tbaa !11
  %lt146 = icmp slt i64 %ai145, %call141, !dbg !372
  %lt.i64147 = zext i1 %lt146 to i64, !dbg !372
  %cond148 = trunc i64 %lt.i64147 to i1, !dbg !372
  br i1 %cond148, label %while.body143, label %while.end144, !dbg !372

while.body143:                                    ; preds = %while.cond142
  %ai149 = load i64, ptr %ai, align 8, !dbg !373, !tbaa !11
  %idx150 = call i64 @List.__index(i64 %call140, i64 %ai149), !dbg !373
  %ann = alloca i64, align 8, !dbg !373
  store i64 %idx150, ptr %ann, align 8, !dbg !373
    #dbg_declare(ptr %ann, !313, !DIExpression(), !374)
  %call151 = call i64 @str_eq(i64 %idx150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !373
  %cond152 = trunc i64 %call151 to i1, !dbg !373
  br i1 %cond152, label %then153, label %else154, !dbg !373

while.end144:                                     ; preds = %while.cond142
  %struct196 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !375
  %d197 = load i64, ptr %d, align 8, !dbg !375, !tbaa !11
  %s.ptr198 = inttoptr i64 %d197 to ptr, !dbg !375
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 2, !dbg !375
  %name200 = load i64, ptr %field199, align 8, !dbg !375
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct196, i32 0, i32 0, !dbg !375
  store i64 %name200, ptr %field201, align 8, !dbg !375
  %params202 = load i64, ptr %params, align 8, !dbg !375, !tbaa !11
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct196, i32 0, i32 1, !dbg !375
  store i64 %params202, ptr %field203, align 8, !dbg !375
  %ret204 = load i64, ptr %ret, align 8, !dbg !375, !tbaa !11
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct196, i32 0, i32 2, !dbg !375
  store i64 %ret204, ptr %field205, align 8, !dbg !375
  %tparams206 = load i64, ptr %tparams, align 8, !dbg !375, !tbaa !11
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct196, i32 0, i32 3, !dbg !375
  store i64 %tparams206, ptr %field207, align 8, !dbg !375
  %effects208 = load i64, ptr %effects, align 8, !dbg !375, !tbaa !11
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct196, i32 0, i32 4, !dbg !375
  store i64 %effects208, ptr %field209, align 8, !dbg !375
  %struct.i64210 = ptrtoint ptr %struct196 to i64, !dbg !375
  %fi = alloca i64, align 8, !dbg !375
  store i64 %struct.i64210, ptr %fi, align 8, !dbg !375
    #dbg_declare(ptr %fi, !314, !DIExpression(), !376)
  %self211 = load i64, ptr %self, align 8, !dbg !375, !tbaa !11
  %s.ptr212 = inttoptr i64 %self211 to ptr, !dbg !375
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr212, i32 0, i32 4, !dbg !375
  %funcs = load i64, ptr %field213, align 8, !dbg !375
  %d214 = load i64, ptr %d, align 8, !dbg !375, !tbaa !11
  %s.ptr215 = inttoptr i64 %d214 to ptr, !dbg !375
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 2, !dbg !375
  %name217 = load i64, ptr %field216, align 8, !dbg !375
  %call218 = call i64 @Map.set(i64 %funcs, i64 %name217, i64 %struct.i64210), !dbg !375
  %self219 = load i64, ptr %self, align 8, !dbg !375, !tbaa !11
  %s.ptr220 = inttoptr i64 %self219 to ptr, !dbg !375
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr220, i32 0, i32 2, !dbg !375
  %scope = load i64, ptr %field221, align 8, !dbg !375
  %d222 = load i64, ptr %d, align 8, !dbg !375, !tbaa !11
  %s.ptr223 = inttoptr i64 %d222 to ptr, !dbg !375
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr223, i32 0, i32 2, !dbg !375
  %name225 = load i64, ptr %field224, align 8, !dbg !375
  %struct226 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !375
  %d227 = load i64, ptr %d, align 8, !dbg !375, !tbaa !11
  %s.ptr228 = inttoptr i64 %d227 to ptr, !dbg !375
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr228, i32 0, i32 2, !dbg !375
  %name230 = load i64, ptr %field229, align 8, !dbg !375
  %field231 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct226, i32 0, i32 0, !dbg !375
  store i64 %name230, ptr %field231, align 8, !dbg !375
  %shl232 = shl i64 %struct.i64210, 8, !dbg !375
  %enum233 = or i64 %shl232, 7, !dbg !375
  %field234 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct226, i32 0, i32 1, !dbg !375
  store i64 %enum233, ptr %field234, align 8, !dbg !375
  %field235 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct226, i32 0, i32 2, !dbg !375
  store i64 0, ptr %field235, align 8, !dbg !375
  %struct.i64236 = ptrtoint ptr %struct226 to i64, !dbg !375
  %call237 = call i64 @Scope.define(i64 %scope, i64 %name225, i64 %struct.i64236), !dbg !375
  %ci = alloca i64, align 8, !dbg !377
  store i64 0, ptr %ci, align 8, !dbg !377, !tbaa !11
    #dbg_declare(ptr %ci, !315, !DIExpression(), !378)
  br label %while.cond238, !dbg !379

then153:                                          ; preds = %while.body143
  %self156 = load i64, ptr %self, align 8, !dbg !373, !tbaa !11
  %s.ptr157 = inttoptr i64 %self156 to ptr, !dbg !373
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 16, !dbg !373
  %func_ret_kinds159 = load i64, ptr %field158, align 8, !dbg !373
  %d160 = load i64, ptr %d, align 8, !dbg !373, !tbaa !11
  %s.ptr161 = inttoptr i64 %d160 to ptr, !dbg !373
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 2, !dbg !373
  %name163 = load i64, ptr %field162, align 8, !dbg !373
  %call164 = call i64 @Map.set(i64 %func_ret_kinds159, i64 %name163, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !373
  br label %merge155, !dbg !373

else154:                                          ; preds = %while.body143
  br label %merge155, !dbg !373

merge155:                                         ; preds = %else154, %then153
  %ifval165 = phi i64 [ %call164, %then153 ], [ 0, %else154 ], !dbg !373
  %call166 = call i64 @str_eq(i64 %idx150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !373
  %cond167 = trunc i64 %call166 to i1, !dbg !373
  br i1 %cond167, label %then168, label %else169, !dbg !373

then168:                                          ; preds = %merge155
  %self171 = load i64, ptr %self, align 8, !dbg !373, !tbaa !11
  %s.ptr172 = inttoptr i64 %self171 to ptr, !dbg !373
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 17, !dbg !373
  %deprecated_fns = load i64, ptr %field173, align 8, !dbg !373
  %d174 = load i64, ptr %d, align 8, !dbg !373, !tbaa !11
  %s.ptr175 = inttoptr i64 %d174 to ptr, !dbg !373
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 2, !dbg !373
  %name177 = load i64, ptr %field176, align 8, !dbg !373
  %call178 = call i64 @Map.set(i64 %deprecated_fns, i64 %name177, i64 1), !dbg !373
  br label %merge170, !dbg !373

else169:                                          ; preds = %merge155
  br label %merge170, !dbg !373

merge170:                                         ; preds = %else169, %then168
  %ifval179 = phi i64 [ %call178, %then168 ], [ 0, %else169 ], !dbg !373
  %call180 = call i64 @str_eq(i64 %idx150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !373
  %cond181 = trunc i64 %call180 to i1, !dbg !373
  br i1 %cond181, label %then182, label %else183, !dbg !373

then182:                                          ; preds = %merge170
  %self185 = load i64, ptr %self, align 8, !dbg !373, !tbaa !11
  %s.ptr186 = inttoptr i64 %self185 to ptr, !dbg !373
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 20, !dbg !373
  %stackless_fns = load i64, ptr %field187, align 8, !dbg !373
  %d188 = load i64, ptr %d, align 8, !dbg !373, !tbaa !11
  %s.ptr189 = inttoptr i64 %d188 to ptr, !dbg !373
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 2, !dbg !373
  %name191 = load i64, ptr %field190, align 8, !dbg !373
  %call192 = call i64 @Map.set(i64 %stackless_fns, i64 %name191, i64 1), !dbg !373
  br label %merge184, !dbg !373

else183:                                          ; preds = %merge170
  br label %merge184, !dbg !373

merge184:                                         ; preds = %else183, %then182
  %ifval193 = phi i64 [ %call192, %then182 ], [ 0, %else183 ], !dbg !373
  %ai194 = load i64, ptr %ai, align 8, !dbg !380, !tbaa !11
  %add195 = add i64 %ai194, 1, !dbg !380
  store i64 %add195, ptr %ai, align 8, !dbg !380, !tbaa !11
  br label %while.cond142, !dbg !380

while.cond238:                                    ; preds = %while.body239, %while.end144
  %ci241 = load i64, ptr %ci, align 8, !dbg !379, !tbaa !11
  %lt242 = icmp slt i64 %ci241, %call23, !dbg !379
  %lt.i64243 = zext i1 %lt242 to i64, !dbg !379
  %cond244 = trunc i64 %lt.i64243 to i1, !dbg !379
  br i1 %cond244, label %while.body239, label %while.end240, !dbg !379

while.body239:                                    ; preds = %while.cond238
  %self245 = load i64, ptr %self, align 8, !dbg !379, !tbaa !11
  %s.ptr246 = inttoptr i64 %self245 to ptr, !dbg !379
  %field247 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr246, i32 0, i32 3, !dbg !379
  %types248 = load i64, ptr %field247, align 8, !dbg !379
  %tparams249 = load i64, ptr %tparams, align 8, !dbg !379, !tbaa !11
  %ci250 = load i64, ptr %ci, align 8, !dbg !379, !tbaa !11
  %idx251 = call i64 @List.__index(i64 %tparams249, i64 %ci250), !dbg !379
  %call252 = call i64 @Map.remove(i64 %types248, i64 %idx251), !dbg !379
  %ci253 = load i64, ptr %ci, align 8, !dbg !381, !tbaa !11
  %add254 = add i64 %ci253, 1, !dbg !381
  store i64 %add254, ptr %ci, align 8, !dbg !381, !tbaa !11
  br label %while.cond238, !dbg !381

while.end240:                                     ; preds = %while.cond238
  ret i64 0, !dbg !381
}

define i64 @Checker.register_trait(i64 %0, i64 %1) !dbg !382 {
entry:
  %self = alloca i64, align 8, !dbg !381
  store i64 %0, ptr %self, align 8, !dbg !381
  %d = alloca i64, align 8, !dbg !381
  store i64 %1, ptr %d, align 8, !dbg !381
  %d1 = load i64, ptr %d, align 8, !dbg !401, !tbaa !11
  %call = call i64 @TraitDecl.__field_get_name(i64 %d1), !dbg !401
  %trait_name = alloca i64, align 8, !dbg !401
  store i64 %call, ptr %trait_name, align 8, !dbg !401
    #dbg_declare(ptr %trait_name, !384, !DIExpression(), !402)
  %methods = alloca i64, align 8, !dbg !403
  %call2 = call i64 @List.new(), !dbg !403
  store i64 %call2, ptr %methods, align 8, !dbg !403, !tbaa !11
    #dbg_declare(ptr %methods, !385, !DIExpression(), !404)
  %d3 = load i64, ptr %d, align 8, !dbg !405, !tbaa !11
  %call4 = call i64 @TraitDecl.__field_get_methods(i64 %d3), !dbg !405
  %mlist = alloca i64, align 8, !dbg !405
  store i64 %call4, ptr %mlist, align 8, !dbg !405
    #dbg_declare(ptr %mlist, !386, !DIExpression(), !406)
  %call5 = call i64 @List.len(i64 %call4), !dbg !407
  %mcount = alloca i64, align 8, !dbg !407
  store i64 %call5, ptr %mcount, align 8, !dbg !407
    #dbg_declare(ptr %mcount, !387, !DIExpression(), !408)
  %mi = alloca i64, align 8, !dbg !409
  store i64 0, ptr %mi, align 8, !dbg !409, !tbaa !11
    #dbg_declare(ptr %mi, !388, !DIExpression(), !410)
  br label %while.cond, !dbg !411

while.cond:                                       ; preds = %while.end13, %entry
  %mi6 = load i64, ptr %mi, align 8, !dbg !411, !tbaa !11
  %lt = icmp slt i64 %mi6, %call5, !dbg !411
  %lt.i64 = zext i1 %lt to i64, !dbg !411
  %cond = trunc i64 %lt.i64 to i1, !dbg !411
  br i1 %cond, label %while.body, label %while.end, !dbg !411

while.body:                                       ; preds = %while.cond
  %mi7 = load i64, ptr %mi, align 8, !dbg !412, !tbaa !11
  %idx = call i64 @List.__index(i64 %call4, i64 %mi7), !dbg !412
  %m = alloca i64, align 8, !dbg !412
  store i64 %idx, ptr %m, align 8, !dbg !412
    #dbg_declare(ptr %m, !389, !DIExpression(), !413)
  %call8 = call i64 @FnDecl.__field_get_params(i64 %idx), !dbg !414
  %mplist = alloca i64, align 8, !dbg !414
  store i64 %call8, ptr %mplist, align 8, !dbg !414
    #dbg_declare(ptr %mplist, !390, !DIExpression(), !415)
  %call9 = call i64 @List.len(i64 %call8), !dbg !416
  %mpcount = alloca i64, align 8, !dbg !416
  store i64 %call9, ptr %mpcount, align 8, !dbg !416
    #dbg_declare(ptr %mpcount, !391, !DIExpression(), !417)
  %mparams = alloca i64, align 8, !dbg !418
  %call10 = call i64 @List.new(), !dbg !418
  store i64 %call10, ptr %mparams, align 8, !dbg !418, !tbaa !11
    #dbg_declare(ptr %mparams, !392, !DIExpression(), !419)
  %mpi = alloca i64, align 8, !dbg !420
  store i64 0, ptr %mpi, align 8, !dbg !420, !tbaa !11
    #dbg_declare(ptr %mpi, !393, !DIExpression(), !421)
  br label %while.cond11, !dbg !422

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !423
  %call35 = call i64 @List.new(), !dbg !423
  store i64 %call35, ptr %tparams, align 8, !dbg !423, !tbaa !11
    #dbg_declare(ptr %tparams, !395, !DIExpression(), !424)
  %d36 = load i64, ptr %d, align 8, !dbg !425, !tbaa !11
  %call37 = call i64 @TraitDecl.__field_get_type_params(i64 %d36), !dbg !425
  %tplist = alloca i64, align 8, !dbg !425
  store i64 %call37, ptr %tplist, align 8, !dbg !425
    #dbg_declare(ptr %tplist, !396, !DIExpression(), !426)
  %call38 = call i64 @List.len(i64 %call37), !dbg !427
  %tpcount = alloca i64, align 8, !dbg !427
  store i64 %call38, ptr %tpcount, align 8, !dbg !427
    #dbg_declare(ptr %tpcount, !397, !DIExpression(), !428)
  %ti = alloca i64, align 8, !dbg !429
  store i64 0, ptr %ti, align 8, !dbg !429, !tbaa !11
    #dbg_declare(ptr %ti, !398, !DIExpression(), !430)
  br label %while.cond39, !dbg !431

while.cond11:                                     ; preds = %while.body12, %while.body
  %mpi14 = load i64, ptr %mpi, align 8, !dbg !422, !tbaa !11
  %lt15 = icmp slt i64 %mpi14, %call9, !dbg !422
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !422
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !422
  br i1 %cond17, label %while.body12, label %while.end13, !dbg !422

while.body12:                                     ; preds = %while.cond11
  %mparams18 = load i64, ptr %mparams, align 8, !dbg !422, !tbaa !11
  %call19 = call i64 @mk_void(), !dbg !422
  %call20 = call i64 @List.push(i64 %mparams18, i64 %call19), !dbg !422
  %mpi21 = load i64, ptr %mpi, align 8, !dbg !432, !tbaa !11
  %add = add i64 %mpi21, 1, !dbg !432
  store i64 %add, ptr %mpi, align 8, !dbg !432, !tbaa !11
  br label %while.cond11, !dbg !432

while.end13:                                      ; preds = %while.cond11
  %call22 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !433
  %raw_name = alloca i64, align 8, !dbg !433
  store i64 %call22, ptr %raw_name, align 8, !dbg !433
    #dbg_declare(ptr %raw_name, !394, !DIExpression(), !434)
  %methods23 = load i64, ptr %methods, align 8, !dbg !433, !tbaa !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !433
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !433
  store i64 %call22, ptr %field, align 8, !dbg !433
  %mparams24 = load i64, ptr %mparams, align 8, !dbg !433, !tbaa !11
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !433
  store i64 %mparams24, ptr %field25, align 8, !dbg !433
  %call26 = call i64 @mk_void(), !dbg !433
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !433
  store i64 %call26, ptr %field27, align 8, !dbg !433
  %call28 = call i64 @List.new(), !dbg !433
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !433
  store i64 %call28, ptr %field29, align 8, !dbg !433
  %call30 = call i64 @List.new(), !dbg !433
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !433
  store i64 %call30, ptr %field31, align 8, !dbg !433
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !433
  %call32 = call i64 @List.push(i64 %methods23, i64 %struct.i64), !dbg !433
  %mi33 = load i64, ptr %mi, align 8, !dbg !435, !tbaa !11
  %add34 = add i64 %mi33, 1, !dbg !435
  store i64 %add34, ptr %mi, align 8, !dbg !435, !tbaa !11
  br label %while.cond, !dbg !435

while.cond39:                                     ; preds = %while.body40, %while.end
  %ti42 = load i64, ptr %ti, align 8, !dbg !431, !tbaa !11
  %lt43 = icmp slt i64 %ti42, %call38, !dbg !431
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !431
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !431
  br i1 %cond45, label %while.body40, label %while.end41, !dbg !431

while.body40:                                     ; preds = %while.cond39
  %ti46 = load i64, ptr %ti, align 8, !dbg !436, !tbaa !11
  %idx47 = call i64 @List.__index(i64 %call37, i64 %ti46), !dbg !436
  %tp = alloca i64, align 8, !dbg !436
  store i64 %idx47, ptr %tp, align 8, !dbg !436
    #dbg_declare(ptr %tp, !399, !DIExpression(), !437)
  %tparams48 = load i64, ptr %tparams, align 8, !dbg !436, !tbaa !11
  %call49 = call i64 @TypeParam.__field_get_name(i64 %idx47), !dbg !436
  %call50 = call i64 @List.push(i64 %tparams48, i64 %call49), !dbg !436
  %ti51 = load i64, ptr %ti, align 8, !dbg !438, !tbaa !11
  %add52 = add i64 %ti51, 1, !dbg !438
  store i64 %add52, ptr %ti, align 8, !dbg !438, !tbaa !11
  br label %while.cond39, !dbg !438

while.end41:                                      ; preds = %while.cond39
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !439
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !439
  store i64 %call, ptr %field54, align 8, !dbg !439
  %methods55 = load i64, ptr %methods, align 8, !dbg !439, !tbaa !11
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !439
  store i64 %methods55, ptr %field56, align 8, !dbg !439
  %tparams57 = load i64, ptr %tparams, align 8, !dbg !439, !tbaa !11
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !439
  store i64 %tparams57, ptr %field58, align 8, !dbg !439
  %struct.i6459 = ptrtoint ptr %struct53 to i64, !dbg !439
  %ti_info = alloca i64, align 8, !dbg !439
  store i64 %struct.i6459, ptr %ti_info, align 8, !dbg !439
    #dbg_declare(ptr %ti_info, !400, !DIExpression(), !440)
  %self60 = load i64, ptr %self, align 8, !dbg !439, !tbaa !11
  %s.ptr = inttoptr i64 %self60 to ptr, !dbg !439
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !439
  %traits = load i64, ptr %field61, align 8, !dbg !439
  %call62 = call i64 @Map.set(i64 %traits, i64 %call, i64 %struct.i6459), !dbg !439
  %self63 = load i64, ptr %self, align 8, !dbg !439, !tbaa !11
  %s.ptr64 = inttoptr i64 %self63 to ptr, !dbg !439
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 3, !dbg !439
  %types = load i64, ptr %field65, align 8, !dbg !439
  %shl = shl i64 %struct.i6459, 8, !dbg !439
  %enum = or i64 %shl, 10, !dbg !439
  %call66 = call i64 @Map.set(i64 %types, i64 %call, i64 %enum), !dbg !439
  ret i64 %call66, !dbg !439
}

define i64 @Checker.register_type_alias(i64 %0, i64 %1) !dbg !441 {
entry:
  %self = alloca i64, align 8, !dbg !439
  store i64 %0, ptr %self, align 8, !dbg !439
  %d = alloca i64, align 8, !dbg !439
  store i64 %1, ptr %d, align 8, !dbg !439
  %self1 = load i64, ptr %self, align 8, !dbg !444, !tbaa !11
  %d2 = load i64, ptr %d, align 8, !dbg !444, !tbaa !11
  %s.ptr = inttoptr i64 %d2 to ptr, !dbg !444
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !444
  %type_expr = load i64, ptr %field, align 8, !dbg !444
  %call = call i64 @Checker.resolve_type(i64 %self1, i64 %type_expr), !dbg !444
  %resolved = alloca i64, align 8, !dbg !444
  store i64 %call, ptr %resolved, align 8, !dbg !444
    #dbg_declare(ptr %resolved, !443, !DIExpression(), !445)
  %self3 = load i64, ptr %self, align 8, !dbg !444, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !444
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 10, !dbg !444
  %type_aliases = load i64, ptr %field5, align 8, !dbg !444
  %d6 = load i64, ptr %d, align 8, !dbg !444, !tbaa !11
  %s.ptr7 = inttoptr i64 %d6 to ptr, !dbg !444
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !444
  %name = load i64, ptr %field8, align 8, !dbg !444
  %call9 = call i64 @Map.set(i64 %type_aliases, i64 %name, i64 %call), !dbg !444
  %self10 = load i64, ptr %self, align 8, !dbg !444, !tbaa !11
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !444
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !444
  %types = load i64, ptr %field12, align 8, !dbg !444
  %d13 = load i64, ptr %d, align 8, !dbg !444, !tbaa !11
  %s.ptr14 = inttoptr i64 %d13 to ptr, !dbg !444
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !444
  %name16 = load i64, ptr %field15, align 8, !dbg !444
  %call17 = call i64 @Map.set(i64 %types, i64 %name16, i64 %call), !dbg !444
  ret i64 %call17, !dbg !444
}

define i64 @Checker.register_feature(i64 %0, i64 %1) !dbg !446 {
entry:
  %self = alloca i64, align 8, !dbg !444
  store i64 %0, ptr %self, align 8, !dbg !444
  %d = alloca i64, align 8, !dbg !444
  store i64 %1, ptr %d, align 8, !dbg !444
  %d1 = load i64, ptr %d, align 8, !dbg !452, !tbaa !11
  %call = call i64 @FeatureDecl.__field_get_name(i64 %d1), !dbg !452
  %name = alloca i64, align 8, !dbg !452
  store i64 %call, ptr %name, align 8, !dbg !452
    #dbg_declare(ptr %name, !448, !DIExpression(), !453)
  %self2 = load i64, ptr %self, align 8, !dbg !454, !tbaa !11
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !454
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !454
  %features = load i64, ptr %field, align 8, !dbg !454
  %call3 = call i64 @Map.get(i64 %features, i64 %call), !dbg !454
  %has = alloca i64, align 8, !dbg !454
  store i64 %call3, ptr %has, align 8, !dbg !454
    #dbg_declare(ptr %has, !449, !DIExpression(), !455)
  %match.res = alloca i64, align 8, !dbg !454
  store i64 0, ptr %match.res, align 8, !dbg !454
  %tag = and i64 %call3, 255, !dbg !454
  %tag.val = call i64 @Option.Some(), !dbg !454
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !454
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !454

match.end:                                        ; preds = %match.arm8, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !456
  %d11 = load i64, ptr %d, align 8, !dbg !457, !tbaa !11
  %call12 = call i64 @FeatureDecl.__field_get_default_val(i64 %d11), !dbg !457
  %default_val = alloca i64, align 8, !dbg !457
  store i64 %call12, ptr %default_val, align 8, !dbg !457
    #dbg_declare(ptr %default_val, !451, !DIExpression(), !458)
  %self13 = load i64, ptr %self, align 8, !dbg !457, !tbaa !11
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !457
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 14, !dbg !457
  %features16 = load i64, ptr %field15, align 8, !dbg !457
  %call17 = call i64 @Map.set(i64 %features16, i64 %call, i64 %call12), !dbg !457
  ret i64 %call17, !dbg !457

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call3, 8, !dbg !454
  %call4 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %call), !dbg !456
  %msg = alloca i64, align 8, !dbg !456
  store i64 %call4, ptr %msg, align 8, !dbg !456
    #dbg_declare(ptr %msg, !450, !DIExpression(), !459)
  %self5 = load i64, ptr %self, align 8, !dbg !456, !tbaa !11
  %call6 = call i64 @Pos.new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 0, i64 0, i64 0), !dbg !456
  %call7 = call i64 @Checker.error(i64 %self5, i64 %call6, i64 %call4), !dbg !456
  store i64 %call7, ptr %match.res, align 8, !dbg !456
  br label %match.end, !dbg !456

match.next:                                       ; preds = %entry
  %tag.val9 = call i64 @Option.None(), !dbg !456
  %match.cmp10 = icmp eq i64 %tag, %tag.val9, !dbg !456
  br i1 %match.cmp10, label %match.arm8, label %match.end, !dbg !456

match.arm8:                                       ; preds = %match.next
  br label %match.end, !dbg !456
}

declare i64 @Checker.register_bitfield(i64, i64)

declare i64 @Checker.register_foreign_block(i64, i64)

declare i64 @Checker.validate_register(i64, i64)

declare i64 @Checker.validate_periph(i64, i64)

define i64 @Checker.check_use_tier(i64 %0, i64 %1) !dbg !460 {
entry:
  %self = alloca i64, align 8, !dbg !467
  store i64 %0, ptr %self, align 8, !dbg !467
  %d = alloca i64, align 8, !dbg !467
  store i64 %1, ptr %d, align 8, !dbg !467
  %d1 = load i64, ptr %d, align 8, !dbg !471, !tbaa !11
  %call = call i64 @UseDecl.__field_get_path(i64 %d1), !dbg !471
  %path = alloca i64, align 8, !dbg !471
  store i64 %call, ptr %path, align 8, !dbg !471
    #dbg_declare(ptr %path, !462, !DIExpression(), !472)
  %call2 = call i64 @use_path_to_module(i64 %call), !dbg !473
  %module_path = alloca i64, align 8, !dbg !473
  store i64 %call2, ptr %module_path, align 8, !dbg !473
    #dbg_declare(ptr %module_path, !463, !DIExpression(), !474)
  %call3 = call i64 @List.len(i64 %call), !dbg !473
  %lt = icmp slt i64 %call3, 2, !dbg !473
  %lt.i64 = zext i1 %lt to i64, !dbg !473
  %cond = trunc i64 %lt.i64 to i1, !dbg !473
  br i1 %cond, label %then, label %else, !dbg !473

then:                                             ; preds = %entry
  ret i64 0, !dbg !475

else:                                             ; preds = %entry
  br label %merge, !dbg !475

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call, i64 0), !dbg !476
  %first = alloca i64, align 8, !dbg !476
  store i64 %idx, ptr %first, align 8, !dbg !476
    #dbg_declare(ptr %first, !464, !DIExpression(), !477)
  %call4 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !476
  %ne = icmp ne i64 %call4, 1, !dbg !476
  %ne.i64 = zext i1 %ne to i64, !dbg !476
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !476
  br i1 %cond5, label %then6, label %else7, !dbg !476

then6:                                            ; preds = %merge
  ret i64 0, !dbg !478

else7:                                            ; preds = %merge
  br label %merge8, !dbg !478

merge8:                                           ; preds = %else7
  %self9 = load i64, ptr %self, align 8, !dbg !479, !tbaa !11
  %s.ptr = inttoptr i64 %self9 to ptr, !dbg !479
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !479
  %target_name = load i64, ptr %field, align 8, !dbg !479
  %call10 = call i64 @tier_gate_check(i64 %call2, i64 %target_name), !dbg !479
  %result = alloca i64, align 8, !dbg !479
  store i64 %call10, ptr %result, align 8, !dbg !479
    #dbg_declare(ptr %result, !465, !DIExpression(), !480)
  %s.ptr11 = inttoptr i64 %call10 to ptr, !dbg !479
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !479
  %allowed = load i64, ptr %field12, align 8, !dbg !479
  %not.cmp = icmp eq i64 %allowed, 0, !dbg !479
  %not = zext i1 %not.cmp to i64, !dbg !479
  %cond13 = trunc i64 %not to i1, !dbg !479
  br i1 %cond13, label %then14, label %else15, !dbg !479

then14:                                           ; preds = %merge8
  %d17 = load i64, ptr %d, align 8, !dbg !481, !tbaa !11
  %call18 = call i64 @UseDecl.__field_get_pos(i64 %d17), !dbg !481
  %pos = alloca i64, align 8, !dbg !481
  store i64 %call18, ptr %pos, align 8, !dbg !481
    #dbg_declare(ptr %pos, !466, !DIExpression(), !482)
  %self19 = load i64, ptr %self, align 8, !dbg !481, !tbaa !11
  %s.ptr20 = inttoptr i64 %call10 to ptr, !dbg !481
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !481
  %reason = load i64, ptr %field21, align 8, !dbg !481
  %call22 = call i64 @Checker.error(i64 %self19, i64 %call18, i64 %reason), !dbg !481
  br label %merge16, !dbg !481

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !481

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call22, %then14 ], [ 0, %else15 ], !dbg !481
  ret i64 %ifval, !dbg !481
}

declare i64 @Checker.check_fn_decl(i64, i64)

declare i64 @Checker.check_impl_decl(i64, i64)

declare i64 @Checker.check_test_decl(i64, i64)

declare i64 @Checker.check_async_calls(i64, i64)

declare i64 @StructDecl.__field_get_fields(i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @StructDecl.__field_get_type_params(i64)

declare i64 @TypeParam.__field_get_name(i64)

declare i64 @TypeParam.__field_get_bounds(i64)

declare i64 @Checker.resolve_bound_name(i64, i64)

declare i64 @StructDecl.__field_get_pos(i64)

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_types(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_type_params(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @FnDecl.__field_get_annotations(i64)

declare i64 @Map.remove(i64, i64)

declare i64 @TraitDecl.__field_get_name(i64)

declare i64 @TraitDecl.__field_get_methods(i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @TraitDecl.__field_get_type_params(i64)

declare i64 @FeatureDecl.__field_get_name(i64)

declare i64 @Pos.new(i64, i64, i64, i64)

declare i64 @FeatureDecl.__field_get_default_val(i64)

define i64 @Checker.current_fn_has_effect(i64 %0, i64 %1) !dbg !483 {
entry:
  %self = alloca i64, align 8, !dbg !457
  store i64 %0, ptr %self, align 8, !dbg !457
  %eff = alloca i64, align 8, !dbg !457
  store i64 %1, ptr %eff, align 8, !dbg !457
  %self1 = load i64, ptr %self, align 8, !dbg !488, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !488
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !488
  %current_fn_effects = load i64, ptr %field, align 8, !dbg !488
  %call = call i64 @List.len(i64 %current_fn_effects), !dbg !488
  %count = alloca i64, align 8, !dbg !488
  store i64 %call, ptr %count, align 8, !dbg !488
    #dbg_declare(ptr %count, !485, !DIExpression(), !489)
  %i = alloca i64, align 8, !dbg !490
  store i64 0, ptr %i, align 8, !dbg !490, !tbaa !11
    #dbg_declare(ptr %i, !486, !DIExpression(), !491)
  br label %while.cond, !dbg !492

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !492, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !492
  %lt.i64 = zext i1 %lt to i64, !dbg !492
  %cond = trunc i64 %lt.i64 to i1, !dbg !492
  br i1 %cond, label %while.body, label %while.end, !dbg !492

while.body:                                       ; preds = %while.cond
  %self3 = load i64, ptr %self, align 8, !dbg !493, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !493
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 15, !dbg !493
  %current_fn_effects6 = load i64, ptr %field5, align 8, !dbg !493
  %i7 = load i64, ptr %i, align 8, !dbg !493, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %current_fn_effects6, i64 %i7), !dbg !493
  %e = alloca i64, align 8, !dbg !493
  store i64 %tget, ptr %e, align 8, !dbg !493
    #dbg_declare(ptr %e, !487, !DIExpression(), !494)
  %eff8 = load i64, ptr %eff, align 8, !dbg !493, !tbaa !11
  %call9 = call i64 @str_eq(i64 %tget, i64 %eff8), !dbg !493
  %cond10 = trunc i64 %call9 to i1, !dbg !493
  br i1 %cond10, label %then, label %else, !dbg !493

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !495

then:                                             ; preds = %while.body
  ret i64 1, !dbg !496

else:                                             ; preds = %while.body
  br label %merge, !dbg !496

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !497, !tbaa !11
  %add = add i64 %i11, 1, !dbg !497
  store i64 %add, ptr %i, align 8, !dbg !497, !tbaa !11
  br label %while.cond, !dbg !497
}

define i64 @Checker.is_deprecated(i64 %0, i64 %1) !dbg !468 {
entry:
  %self = alloca i64, align 8, !dbg !495
  store i64 %0, ptr %self, align 8, !dbg !495
  %name = alloca i64, align 8, !dbg !495
  store i64 %1, ptr %name, align 8, !dbg !495
  %self1 = load i64, ptr %self, align 8, !dbg !498, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !498
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !498
  %deprecated_fns = load i64, ptr %field, align 8, !dbg !498
  %name2 = load i64, ptr %name, align 8, !dbg !498, !tbaa !11
  %call = call i64 @Map.get(i64 %deprecated_fns, i64 %name2), !dbg !498
  %found = alloca i64, align 8, !dbg !498
  store i64 %call, ptr %found, align 8, !dbg !498
    #dbg_declare(ptr %found, !470, !DIExpression(), !499)
  %match.res = alloca i64, align 8, !dbg !498
  store i64 0, ptr %match.res, align 8, !dbg !498
  %tag = and i64 %call, 255, !dbg !498
  %tag.val = call i64 @Option.Some(), !dbg !498
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !498
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !498

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !467
  ret i64 %match.val, !dbg !467

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !498
  ret i64 1, !dbg !500

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !500
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !500
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !500

match.arm3:                                       ; preds = %match.next
  ret i64 0, !dbg !467
}

declare i64 @UseDecl.__field_get_path(i64)

declare i64 @UseDecl.__field_get_pos(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/checker.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Scope.new", linkageName: "Scope.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "symbols", scope: !2, file: !1, line: 49, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 49, column: 9, scope: !2)
!9 = !DILocation(line: 49, scope: !2)
!10 = !DILocation(line: 50, column: 9, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = distinct !DISubprogram(name: "Scope.define", linkageName: "Scope.define", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = distinct !DISubprogram(name: "Scope.lookup", linkageName: "Scope.lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "found", scope: !16, file: !1, line: 58, type: !7)
!19 = !DILocation(line: 58, column: 9, scope: !16)
!20 = !DILocation(line: 58, scope: !16)
!21 = !DILocation(line: 69, column: 25, scope: !16)
!22 = !DILocation(line: 61, column: 17, scope: !16)
!23 = !DILocation(line: 66, column: 25, scope: !16)
!24 = distinct !DISubprogram(name: "Checker.new", linkageName: "Checker.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "c", scope: !24, file: !1, line: 133, type: !7)
!27 = !DILocation(line: 133, column: 9, scope: !24)
!28 = !DILocation(line: 133, scope: !24)
!29 = !DILocation(line: 164, column: 9, scope: !24)
!30 = distinct !DISubprogram(name: "Checker.define_builtins", linkageName: "Checker.define_builtins", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 169, column: 26, scope: !32)
!32 = distinct !DISubprogram(name: "Checker.set_target", linkageName: "Checker.set_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "Checker.register_layout_intrinsics", linkageName: "Checker.register_layout_intrinsics", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38, !39, !40, !41, !42}
!35 = !DILocalVariable(name: "no_params", scope: !33, file: !1, line: 214, type: !7)
!36 = !DILocalVariable(name: "tp", scope: !33, file: !1, line: 215, type: !7)
!37 = !DILocalVariable(name: "no_effects", scope: !33, file: !1, line: 217, type: !7)
!38 = !DILocalVariable(name: "size_of_fi", scope: !33, file: !1, line: 218, type: !7)
!39 = !DILocalVariable(name: "tp2", scope: !33, file: !1, line: 223, type: !7)
!40 = !DILocalVariable(name: "no_params2", scope: !33, file: !1, line: 225, type: !7)
!41 = !DILocalVariable(name: "no_effects2", scope: !33, file: !1, line: 226, type: !7)
!42 = !DILocalVariable(name: "align_of_fi", scope: !33, file: !1, line: 227, type: !7)
!43 = !DILocation(line: 207, column: 9, scope: !44)
!44 = distinct !DISubprogram(name: "Checker.register_core_trait", linkageName: "Checker.register_core_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48}
!46 = !DILocalVariable(name: "methods", scope: !44, file: !1, line: 205, type: !7)
!47 = !DILocalVariable(name: "tparams", scope: !44, file: !1, line: 206, type: !7)
!48 = !DILocalVariable(name: "ti", scope: !44, file: !1, line: 207, type: !7)
!49 = !DILocation(line: 214, column: 9, scope: !33)
!50 = !DILocation(line: 214, scope: !33)
!51 = !DILocation(line: 215, column: 9, scope: !33)
!52 = !DILocation(line: 215, scope: !33)
!53 = !DILocation(line: 217, column: 9, scope: !33)
!54 = !DILocation(line: 217, scope: !33)
!55 = !DILocation(line: 218, column: 9, scope: !33)
!56 = !DILocation(line: 218, scope: !33)
!57 = !DILocation(line: 223, column: 9, scope: !33)
!58 = !DILocation(line: 223, scope: !33)
!59 = !DILocation(line: 225, column: 9, scope: !33)
!60 = !DILocation(line: 225, scope: !33)
!61 = !DILocation(line: 226, column: 9, scope: !33)
!62 = !DILocation(line: 226, scope: !33)
!63 = !DILocation(line: 227, column: 9, scope: !33)
!64 = !DILocation(line: 227, scope: !33)
!65 = !DILocation(line: 205, column: 9, scope: !44)
!66 = !DILocation(line: 205, scope: !44)
!67 = !DILocation(line: 206, column: 9, scope: !44)
!68 = !DILocation(line: 206, scope: !44)
!69 = !DILocation(line: 207, scope: !44)
!70 = distinct !DISubprogram(name: "Checker.get_errors", linkageName: "Checker.get_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 235, column: 9, scope: !70)
!72 = distinct !DISubprogram(name: "Checker.error", linkageName: "Checker.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = distinct !DISubprogram(name: "Checker.warning", linkageName: "Checker.warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = distinct !DISubprogram(name: "Checker.get_warnings", linkageName: "Checker.get_warnings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 247, column: 9, scope: !74)
!76 = distinct !DISubprogram(name: "Checker.get_ret_kind", linkageName: "Checker.get_ret_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78}
!78 = !DILocalVariable(name: "found", scope: !76, file: !1, line: 252, type: !7)
!79 = !DILocation(line: 252, column: 9, scope: !76)
!80 = !DILocation(line: 252, scope: !76)
!81 = !DILocation(line: 255, column: 30, scope: !76)
!82 = !DILocation(line: 254, column: 33, scope: !76)
!83 = distinct !DISubprogram(name: "Checker.is_secret_type_name", linkageName: "Checker.is_secret_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 261, column: 9, scope: !83)
!85 = distinct !DISubprogram(name: "Checker.classify_ret_kind", linkageName: "Checker.classify_ret_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88}
!87 = !DILocalVariable(name: "gname", scope: !85, file: !1, line: 268, type: !7)
!88 = !DILocalVariable(name: "nname", scope: !85, file: !1, line: 279, type: !7)
!89 = !DILocation(line: 282, column: 21, scope: !85)
!90 = !DILocation(line: 268, column: 17, scope: !85)
!91 = !DILocation(line: 268, scope: !85)
!92 = !DILocation(line: 275, column: 21, scope: !85)
!93 = !DILocation(line: 271, column: 21, scope: !85)
!94 = !DILocation(line: 279, column: 17, scope: !85)
!95 = !DILocation(line: 279, scope: !85)
!96 = distinct !DISubprogram(name: "Checker.implements_trait", linkageName: "Checker.implements_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100, !101, !102}
!98 = !DILocalVariable(name: "count", scope: !96, file: !1, line: 291, type: !7)
!99 = !DILocalVariable(name: "i", scope: !96, file: !1, line: 292, type: !7)
!100 = !DILocalVariable(name: "rec", scope: !96, file: !1, line: 294, type: !7)
!101 = !DILocalVariable(name: "rec_type", scope: !96, file: !1, line: 295, type: !7)
!102 = !DILocalVariable(name: "rec_trait", scope: !96, file: !1, line: 297, type: !7)
!103 = !DILocation(line: 291, column: 9, scope: !96)
!104 = !DILocation(line: 291, scope: !96)
!105 = !DILocation(line: 292, column: 9, scope: !96)
!106 = !DILocation(line: 292, scope: !96)
!107 = !DILocation(line: 293, column: 9, scope: !96)
!108 = !DILocation(line: 294, column: 13, scope: !96)
!109 = !DILocation(line: 294, scope: !96)
!110 = !DILocation(line: 295, column: 13, scope: !96)
!111 = !DILocation(line: 295, scope: !96)
!112 = !DILocation(line: 309, column: 9, scope: !96)
!113 = !DILocation(line: 297, column: 17, scope: !96)
!114 = !DILocation(line: 297, scope: !96)
!115 = !DILocation(line: 301, column: 29, scope: !96)
!116 = !DILocation(line: 307, column: 15, scope: !96)
!117 = distinct !DISubprogram(name: "Checker.check", linkageName: "Checker.check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120, !121, !122, !123, !124, !125, !126, !127, !128}
!119 = !DILocalVariable(name: "decls", scope: !117, file: !1, line: 318, type: !7)
!120 = !DILocalVariable(name: "decl_count", scope: !117, file: !1, line: 319, type: !7)
!121 = !DILocalVariable(name: "di", scope: !117, file: !1, line: 320, type: !7)
!122 = !DILocalVariable(name: "decl", scope: !117, file: !1, line: 322, type: !7)
!123 = !DILocalVariable(name: "di1b", scope: !117, file: !1, line: 339, type: !7)
!124 = !DILocalVariable(name: "decl", scope: !117, file: !1, line: 341, type: !7)
!125 = !DILocalVariable(name: "di1c", scope: !117, file: !1, line: 352, type: !7)
!126 = !DILocalVariable(name: "decl", scope: !117, file: !1, line: 354, type: !7)
!127 = !DILocalVariable(name: "di2", scope: !117, file: !1, line: 364, type: !7)
!128 = !DILocalVariable(name: "decl", scope: !117, file: !1, line: 366, type: !7)
!129 = !DILocation(line: 318, column: 9, scope: !117)
!130 = !DILocation(line: 318, scope: !117)
!131 = !DILocation(line: 319, column: 9, scope: !117)
!132 = !DILocation(line: 319, scope: !117)
!133 = !DILocation(line: 320, column: 9, scope: !117)
!134 = !DILocation(line: 320, scope: !117)
!135 = !DILocation(line: 321, column: 9, scope: !117)
!136 = !DILocation(line: 322, column: 13, scope: !117)
!137 = !DILocation(line: 322, scope: !117)
!138 = !DILocation(line: 339, column: 9, scope: !117)
!139 = !DILocation(line: 339, scope: !117)
!140 = !DILocation(line: 340, column: 9, scope: !117)
!141 = !DILocation(line: 334, column: 16, scope: !117)
!142 = !DILocation(line: 341, column: 13, scope: !117)
!143 = !DILocation(line: 341, scope: !117)
!144 = !DILocation(line: 347, column: 18, scope: !117)
!145 = !DILocation(line: 352, column: 13, scope: !117)
!146 = !DILocation(line: 352, scope: !117)
!147 = !DILocation(line: 353, column: 13, scope: !117)
!148 = !DILocation(line: 359, column: 22, scope: !117)
!149 = !DILocation(line: 364, column: 9, scope: !117)
!150 = !DILocation(line: 364, scope: !117)
!151 = !DILocation(line: 365, column: 9, scope: !117)
!152 = !DILocation(line: 354, column: 17, scope: !117)
!153 = !DILocation(line: 354, scope: !117)
!154 = !DILocation(line: 366, column: 13, scope: !117)
!155 = !DILocation(line: 366, scope: !117)
!156 = !DILocation(line: 373, column: 17, scope: !117)
!157 = distinct !DISubprogram(name: "Checker.register_struct", linkageName: "Checker.register_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179}
!159 = !DILocalVariable(name: "fields", scope: !157, file: !1, line: 386, type: !7)
!160 = !DILocalVariable(name: "flist", scope: !157, file: !1, line: 387, type: !7)
!161 = !DILocalVariable(name: "fcount", scope: !157, file: !1, line: 388, type: !7)
!162 = !DILocalVariable(name: "fi", scope: !157, file: !1, line: 389, type: !7)
!163 = !DILocalVariable(name: "f", scope: !157, file: !1, line: 391, type: !7)
!164 = !DILocalVariable(name: "fname", scope: !157, file: !1, line: 392, type: !7)
!165 = !DILocalVariable(name: "fte", scope: !157, file: !1, line: 393, type: !7)
!166 = !DILocalVariable(name: "ft", scope: !157, file: !1, line: 394, type: !7)
!167 = !DILocalVariable(name: "tparams", scope: !157, file: !1, line: 398, type: !7)
!168 = !DILocalVariable(name: "tplist", scope: !157, file: !1, line: 399, type: !7)
!169 = !DILocalVariable(name: "tpcount", scope: !157, file: !1, line: 400, type: !7)
!170 = !DILocalVariable(name: "ti", scope: !157, file: !1, line: 401, type: !7)
!171 = !DILocalVariable(name: "tp", scope: !157, file: !1, line: 403, type: !7)
!172 = !DILocalVariable(name: "tp_bounds", scope: !157, file: !1, line: 406, type: !7)
!173 = !DILocalVariable(name: "bcount", scope: !157, file: !1, line: 407, type: !7)
!174 = !DILocalVariable(name: "bi", scope: !157, file: !1, line: 408, type: !7)
!175 = !DILocalVariable(name: "bound", scope: !157, file: !1, line: 410, type: !7)
!176 = !DILocalVariable(name: "bname", scope: !157, file: !1, line: 411, type: !7)
!177 = !DILocalVariable(name: "found", scope: !157, file: !1, line: 413, type: !7)
!178 = !DILocalVariable(name: "spos", scope: !157, file: !1, line: 417, type: !7)
!179 = !DILocalVariable(name: "st", scope: !157, file: !1, line: 426, type: !7)
!180 = !DILocation(line: 386, column: 9, scope: !157)
!181 = !DILocation(line: 386, scope: !157)
!182 = !DILocation(line: 387, column: 9, scope: !157)
!183 = !DILocation(line: 387, scope: !157)
!184 = !DILocation(line: 388, column: 9, scope: !157)
!185 = !DILocation(line: 388, scope: !157)
!186 = !DILocation(line: 389, column: 9, scope: !157)
!187 = !DILocation(line: 389, scope: !157)
!188 = !DILocation(line: 390, column: 9, scope: !157)
!189 = !DILocation(line: 391, column: 13, scope: !157)
!190 = !DILocation(line: 391, scope: !157)
!191 = !DILocation(line: 392, column: 13, scope: !157)
!192 = !DILocation(line: 392, scope: !157)
!193 = !DILocation(line: 393, column: 13, scope: !157)
!194 = !DILocation(line: 393, scope: !157)
!195 = !DILocation(line: 394, column: 13, scope: !157)
!196 = !DILocation(line: 394, scope: !157)
!197 = !DILocation(line: 396, column: 16, scope: !157)
!198 = !DILocation(line: 398, column: 9, scope: !157)
!199 = !DILocation(line: 398, scope: !157)
!200 = !DILocation(line: 399, column: 9, scope: !157)
!201 = !DILocation(line: 399, scope: !157)
!202 = !DILocation(line: 400, column: 9, scope: !157)
!203 = !DILocation(line: 400, scope: !157)
!204 = !DILocation(line: 401, column: 9, scope: !157)
!205 = !DILocation(line: 401, scope: !157)
!206 = !DILocation(line: 402, column: 9, scope: !157)
!207 = !DILocation(line: 403, column: 13, scope: !157)
!208 = !DILocation(line: 403, scope: !157)
!209 = !DILocation(line: 406, column: 13, scope: !157)
!210 = !DILocation(line: 406, scope: !157)
!211 = !DILocation(line: 407, column: 13, scope: !157)
!212 = !DILocation(line: 407, scope: !157)
!213 = !DILocation(line: 408, column: 13, scope: !157)
!214 = !DILocation(line: 408, scope: !157)
!215 = !DILocation(line: 409, column: 13, scope: !157)
!216 = !DILocation(line: 426, column: 9, scope: !157)
!217 = !DILocation(line: 426, scope: !157)
!218 = !DILocation(line: 410, column: 17, scope: !157)
!219 = !DILocation(line: 410, scope: !157)
!220 = !DILocation(line: 411, column: 17, scope: !157)
!221 = !DILocation(line: 411, scope: !157)
!222 = !DILocation(line: 424, column: 16, scope: !157)
!223 = !DILocation(line: 413, column: 21, scope: !157)
!224 = !DILocation(line: 413, scope: !157)
!225 = !DILocation(line: 417, column: 29, scope: !157)
!226 = !DILocation(line: 422, column: 20, scope: !157)
!227 = !DILocation(line: 417, scope: !157)
!228 = distinct !DISubprogram(name: "Checker.register_enum", linkageName: "Checker.register_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246}
!230 = !DILocalVariable(name: "variants", scope: !228, file: !1, line: 431, type: !7)
!231 = !DILocalVariable(name: "vlist", scope: !228, file: !1, line: 432, type: !7)
!232 = !DILocalVariable(name: "vcount", scope: !228, file: !1, line: 433, type: !7)
!233 = !DILocalVariable(name: "vi", scope: !228, file: !1, line: 434, type: !7)
!234 = !DILocalVariable(name: "v", scope: !228, file: !1, line: 436, type: !7)
!235 = !DILocalVariable(name: "vtypes", scope: !228, file: !1, line: 437, type: !7)
!236 = !DILocalVariable(name: "vtlist", scope: !228, file: !1, line: 438, type: !7)
!237 = !DILocalVariable(name: "vtcount", scope: !228, file: !1, line: 439, type: !7)
!238 = !DILocalVariable(name: "vti", scope: !228, file: !1, line: 440, type: !7)
!239 = !DILocalVariable(name: "t", scope: !228, file: !1, line: 442, type: !7)
!240 = !DILocalVariable(name: "vname", scope: !228, file: !1, line: 446, type: !7)
!241 = !DILocalVariable(name: "tparams", scope: !228, file: !1, line: 450, type: !7)
!242 = !DILocalVariable(name: "tplist", scope: !228, file: !1, line: 451, type: !7)
!243 = !DILocalVariable(name: "tpcount", scope: !228, file: !1, line: 452, type: !7)
!244 = !DILocalVariable(name: "ti", scope: !228, file: !1, line: 453, type: !7)
!245 = !DILocalVariable(name: "tp", scope: !228, file: !1, line: 455, type: !7)
!246 = !DILocalVariable(name: "et", scope: !228, file: !1, line: 459, type: !7)
!247 = !DILocation(line: 431, column: 9, scope: !228)
!248 = !DILocation(line: 431, scope: !228)
!249 = !DILocation(line: 432, column: 9, scope: !228)
!250 = !DILocation(line: 432, scope: !228)
!251 = !DILocation(line: 433, column: 9, scope: !228)
!252 = !DILocation(line: 433, scope: !228)
!253 = !DILocation(line: 434, column: 9, scope: !228)
!254 = !DILocation(line: 434, scope: !228)
!255 = !DILocation(line: 435, column: 9, scope: !228)
!256 = !DILocation(line: 436, column: 13, scope: !228)
!257 = !DILocation(line: 436, scope: !228)
!258 = !DILocation(line: 437, column: 13, scope: !228)
!259 = !DILocation(line: 437, scope: !228)
!260 = !DILocation(line: 438, column: 13, scope: !228)
!261 = !DILocation(line: 438, scope: !228)
!262 = !DILocation(line: 439, column: 13, scope: !228)
!263 = !DILocation(line: 439, scope: !228)
!264 = !DILocation(line: 440, column: 13, scope: !228)
!265 = !DILocation(line: 440, scope: !228)
!266 = !DILocation(line: 441, column: 13, scope: !228)
!267 = !DILocation(line: 450, column: 9, scope: !228)
!268 = !DILocation(line: 450, scope: !228)
!269 = !DILocation(line: 451, column: 9, scope: !228)
!270 = !DILocation(line: 451, scope: !228)
!271 = !DILocation(line: 452, column: 9, scope: !228)
!272 = !DILocation(line: 452, scope: !228)
!273 = !DILocation(line: 453, column: 9, scope: !228)
!274 = !DILocation(line: 453, scope: !228)
!275 = !DILocation(line: 454, column: 9, scope: !228)
!276 = !DILocation(line: 442, column: 17, scope: !228)
!277 = !DILocation(line: 442, scope: !228)
!278 = !DILocation(line: 444, column: 21, scope: !228)
!279 = !DILocation(line: 446, column: 13, scope: !228)
!280 = !DILocation(line: 446, scope: !228)
!281 = !DILocation(line: 448, column: 16, scope: !228)
!282 = !DILocation(line: 455, column: 13, scope: !228)
!283 = !DILocation(line: 455, scope: !228)
!284 = !DILocation(line: 457, column: 16, scope: !228)
!285 = !DILocation(line: 459, column: 9, scope: !228)
!286 = !DILocation(line: 459, scope: !228)
!287 = distinct !DISubprogram(name: "Checker.register_func", linkageName: "Checker.register_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315}
!289 = !DILocalVariable(name: "dup_foreign", scope: !287, file: !1, line: 468, type: !7)
!290 = !DILocalVariable(name: "msg", scope: !287, file: !1, line: 471, type: !7)
!291 = !DILocalVariable(name: "tparams", scope: !287, file: !1, line: 481, type: !7)
!292 = !DILocalVariable(name: "tplist", scope: !287, file: !1, line: 482, type: !7)
!293 = !DILocalVariable(name: "tpcount", scope: !287, file: !1, line: 483, type: !7)
!294 = !DILocalVariable(name: "ti", scope: !287, file: !1, line: 484, type: !7)
!295 = !DILocalVariable(name: "tp", scope: !287, file: !1, line: 486, type: !7)
!296 = !DILocalVariable(name: "tp_name", scope: !287, file: !1, line: 487, type: !7)
!297 = !DILocalVariable(name: "tp_bounds", scope: !287, file: !1, line: 491, type: !7)
!298 = !DILocalVariable(name: "bcount", scope: !287, file: !1, line: 492, type: !7)
!299 = !DILocalVariable(name: "bi", scope: !287, file: !1, line: 493, type: !7)
!300 = !DILocalVariable(name: "bound", scope: !287, file: !1, line: 495, type: !7)
!301 = !DILocalVariable(name: "bname", scope: !287, file: !1, line: 496, type: !7)
!302 = !DILocalVariable(name: "params", scope: !287, file: !1, line: 506, type: !7)
!303 = !DILocalVariable(name: "plist", scope: !287, file: !1, line: 507, type: !7)
!304 = !DILocalVariable(name: "pcount", scope: !287, file: !1, line: 508, type: !7)
!305 = !DILocalVariable(name: "pi", scope: !287, file: !1, line: 509, type: !7)
!306 = !DILocalVariable(name: "p", scope: !287, file: !1, line: 511, type: !7)
!307 = !DILocalVariable(name: "pte", scope: !287, file: !1, line: 512, type: !7)
!308 = !DILocalVariable(name: "ret", scope: !287, file: !1, line: 516, type: !7)
!309 = !DILocalVariable(name: "effects", scope: !287, file: !1, line: 529, type: !7)
!310 = !DILocalVariable(name: "ann_list", scope: !287, file: !1, line: 536, type: !7)
!311 = !DILocalVariable(name: "ann_count", scope: !287, file: !1, line: 537, type: !7)
!312 = !DILocalVariable(name: "ai", scope: !287, file: !1, line: 538, type: !7)
!313 = !DILocalVariable(name: "ann", scope: !287, file: !1, line: 540, type: !7)
!314 = !DILocalVariable(name: "fi", scope: !287, file: !1, line: 553, type: !7)
!315 = !DILocalVariable(name: "ci", scope: !287, file: !1, line: 564, type: !7)
!316 = !DILocation(line: 468, column: 9, scope: !287)
!317 = !DILocation(line: 468, scope: !287)
!318 = !DILocation(line: 475, column: 17, scope: !287)
!319 = !DILocation(line: 481, column: 9, scope: !287)
!320 = !DILocation(line: 481, scope: !287)
!321 = !DILocation(line: 482, column: 9, scope: !287)
!322 = !DILocation(line: 482, scope: !287)
!323 = !DILocation(line: 483, column: 9, scope: !287)
!324 = !DILocation(line: 483, scope: !287)
!325 = !DILocation(line: 484, column: 9, scope: !287)
!326 = !DILocation(line: 484, scope: !287)
!327 = !DILocation(line: 485, column: 9, scope: !287)
!328 = !DILocation(line: 471, column: 17, scope: !287)
!329 = !DILocation(line: 471, scope: !287)
!330 = !DILocation(line: 486, column: 13, scope: !287)
!331 = !DILocation(line: 486, scope: !287)
!332 = !DILocation(line: 487, column: 13, scope: !287)
!333 = !DILocation(line: 487, scope: !287)
!334 = !DILocation(line: 491, column: 13, scope: !287)
!335 = !DILocation(line: 491, scope: !287)
!336 = !DILocation(line: 492, column: 13, scope: !287)
!337 = !DILocation(line: 492, scope: !287)
!338 = !DILocation(line: 493, column: 13, scope: !287)
!339 = !DILocation(line: 493, scope: !287)
!340 = !DILocation(line: 494, column: 13, scope: !287)
!341 = !DILocation(line: 506, column: 9, scope: !287)
!342 = !DILocation(line: 506, scope: !287)
!343 = !DILocation(line: 507, column: 9, scope: !287)
!344 = !DILocation(line: 507, scope: !287)
!345 = !DILocation(line: 508, column: 9, scope: !287)
!346 = !DILocation(line: 508, scope: !287)
!347 = !DILocation(line: 509, column: 9, scope: !287)
!348 = !DILocation(line: 509, scope: !287)
!349 = !DILocation(line: 510, column: 9, scope: !287)
!350 = !DILocation(line: 495, column: 17, scope: !287)
!351 = !DILocation(line: 495, scope: !287)
!352 = !DILocation(line: 496, column: 17, scope: !287)
!353 = !DILocation(line: 496, scope: !287)
!354 = !DILocation(line: 502, column: 16, scope: !287)
!355 = !DILocation(line: 500, column: 20, scope: !287)
!356 = !DILocation(line: 511, column: 13, scope: !287)
!357 = !DILocation(line: 511, scope: !287)
!358 = !DILocation(line: 512, column: 13, scope: !287)
!359 = !DILocation(line: 512, scope: !287)
!360 = !DILocation(line: 514, column: 16, scope: !287)
!361 = !DILocation(line: 516, column: 9, scope: !287)
!362 = !DILocation(line: 516, scope: !287)
!363 = !DILocation(line: 519, column: 21, scope: !287)
!364 = !DILocation(line: 529, column: 9, scope: !287)
!365 = !DILocation(line: 529, scope: !287)
!366 = !DILocation(line: 536, column: 9, scope: !287)
!367 = !DILocation(line: 536, scope: !287)
!368 = !DILocation(line: 537, column: 9, scope: !287)
!369 = !DILocation(line: 537, scope: !287)
!370 = !DILocation(line: 538, column: 9, scope: !287)
!371 = !DILocation(line: 538, scope: !287)
!372 = !DILocation(line: 539, column: 9, scope: !287)
!373 = !DILocation(line: 540, column: 13, scope: !287)
!374 = !DILocation(line: 540, scope: !287)
!375 = !DILocation(line: 553, column: 9, scope: !287)
!376 = !DILocation(line: 553, scope: !287)
!377 = !DILocation(line: 564, column: 9, scope: !287)
!378 = !DILocation(line: 564, scope: !287)
!379 = !DILocation(line: 565, column: 9, scope: !287)
!380 = !DILocation(line: 550, column: 16, scope: !287)
!381 = !DILocation(line: 567, column: 16, scope: !287)
!382 = distinct !DISubprogram(name: "Checker.register_trait", linkageName: "Checker.register_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !383)
!383 = !{!384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !399, !400}
!384 = !DILocalVariable(name: "trait_name", scope: !382, file: !1, line: 572, type: !7)
!385 = !DILocalVariable(name: "methods", scope: !382, file: !1, line: 577, type: !7)
!386 = !DILocalVariable(name: "mlist", scope: !382, file: !1, line: 578, type: !7)
!387 = !DILocalVariable(name: "mcount", scope: !382, file: !1, line: 579, type: !7)
!388 = !DILocalVariable(name: "mi", scope: !382, file: !1, line: 584, type: !7)
!389 = !DILocalVariable(name: "m", scope: !382, file: !1, line: 586, type: !7)
!390 = !DILocalVariable(name: "mplist", scope: !382, file: !1, line: 588, type: !7)
!391 = !DILocalVariable(name: "mpcount", scope: !382, file: !1, line: 589, type: !7)
!392 = !DILocalVariable(name: "mparams", scope: !382, file: !1, line: 590, type: !7)
!393 = !DILocalVariable(name: "mpi", scope: !382, file: !1, line: 591, type: !7)
!394 = !DILocalVariable(name: "raw_name", scope: !382, file: !1, line: 598, type: !7)
!395 = !DILocalVariable(name: "tparams", scope: !382, file: !1, line: 609, type: !7)
!396 = !DILocalVariable(name: "tplist", scope: !382, file: !1, line: 610, type: !7)
!397 = !DILocalVariable(name: "tpcount", scope: !382, file: !1, line: 611, type: !7)
!398 = !DILocalVariable(name: "ti", scope: !382, file: !1, line: 612, type: !7)
!399 = !DILocalVariable(name: "tp", scope: !382, file: !1, line: 614, type: !7)
!400 = !DILocalVariable(name: "ti_info", scope: !382, file: !1, line: 619, type: !7)
!401 = !DILocation(line: 572, column: 9, scope: !382)
!402 = !DILocation(line: 572, scope: !382)
!403 = !DILocation(line: 577, column: 9, scope: !382)
!404 = !DILocation(line: 577, scope: !382)
!405 = !DILocation(line: 578, column: 9, scope: !382)
!406 = !DILocation(line: 578, scope: !382)
!407 = !DILocation(line: 579, column: 9, scope: !382)
!408 = !DILocation(line: 579, scope: !382)
!409 = !DILocation(line: 584, column: 9, scope: !382)
!410 = !DILocation(line: 584, scope: !382)
!411 = !DILocation(line: 585, column: 9, scope: !382)
!412 = !DILocation(line: 586, column: 13, scope: !382)
!413 = !DILocation(line: 586, scope: !382)
!414 = !DILocation(line: 588, column: 13, scope: !382)
!415 = !DILocation(line: 588, scope: !382)
!416 = !DILocation(line: 589, column: 13, scope: !382)
!417 = !DILocation(line: 589, scope: !382)
!418 = !DILocation(line: 590, column: 13, scope: !382)
!419 = !DILocation(line: 590, scope: !382)
!420 = !DILocation(line: 591, column: 13, scope: !382)
!421 = !DILocation(line: 591, scope: !382)
!422 = !DILocation(line: 592, column: 13, scope: !382)
!423 = !DILocation(line: 609, column: 9, scope: !382)
!424 = !DILocation(line: 609, scope: !382)
!425 = !DILocation(line: 610, column: 9, scope: !382)
!426 = !DILocation(line: 610, scope: !382)
!427 = !DILocation(line: 611, column: 9, scope: !382)
!428 = !DILocation(line: 611, scope: !382)
!429 = !DILocation(line: 612, column: 9, scope: !382)
!430 = !DILocation(line: 612, scope: !382)
!431 = !DILocation(line: 613, column: 9, scope: !382)
!432 = !DILocation(line: 594, column: 21, scope: !382)
!433 = !DILocation(line: 598, column: 13, scope: !382)
!434 = !DILocation(line: 598, scope: !382)
!435 = !DILocation(line: 606, column: 16, scope: !382)
!436 = !DILocation(line: 614, column: 13, scope: !382)
!437 = !DILocation(line: 614, scope: !382)
!438 = !DILocation(line: 616, column: 16, scope: !382)
!439 = !DILocation(line: 619, column: 9, scope: !382)
!440 = !DILocation(line: 619, scope: !382)
!441 = distinct !DISubprogram(name: "Checker.register_type_alias", linkageName: "Checker.register_type_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !442)
!442 = !{!443}
!443 = !DILocalVariable(name: "resolved", scope: !441, file: !1, line: 625, type: !7)
!444 = !DILocation(line: 625, column: 9, scope: !441)
!445 = !DILocation(line: 625, scope: !441)
!446 = distinct !DISubprogram(name: "Checker.register_feature", linkageName: "Checker.register_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !447)
!447 = !{!448, !449, !450, !451}
!448 = !DILocalVariable(name: "name", scope: !446, file: !1, line: 631, type: !7)
!449 = !DILocalVariable(name: "has", scope: !446, file: !1, line: 632, type: !7)
!450 = !DILocalVariable(name: "msg", scope: !446, file: !1, line: 635, type: !7)
!451 = !DILocalVariable(name: "default_val", scope: !446, file: !1, line: 640, type: !7)
!452 = !DILocation(line: 631, column: 9, scope: !446)
!453 = !DILocation(line: 631, scope: !446)
!454 = !DILocation(line: 632, column: 9, scope: !446)
!455 = !DILocation(line: 632, scope: !446)
!456 = !DILocation(line: 635, column: 17, scope: !446)
!457 = !DILocation(line: 640, column: 9, scope: !446)
!458 = !DILocation(line: 640, scope: !446)
!459 = !DILocation(line: 635, scope: !446)
!460 = distinct !DISubprogram(name: "Checker.check_use_tier", linkageName: "Checker.check_use_tier", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !461)
!461 = !{!462, !463, !464, !465, !466}
!462 = !DILocalVariable(name: "path", scope: !460, file: !1, line: 669, type: !7)
!463 = !DILocalVariable(name: "module_path", scope: !460, file: !1, line: 670, type: !7)
!464 = !DILocalVariable(name: "first", scope: !460, file: !1, line: 673, type: !7)
!465 = !DILocalVariable(name: "result", scope: !460, file: !1, line: 675, type: !7)
!466 = !DILocalVariable(name: "pos", scope: !460, file: !1, line: 677, type: !7)
!467 = !DILocation(line: 663, column: 30, scope: !468)
!468 = distinct !DISubprogram(name: "Checker.is_deprecated", linkageName: "Checker.is_deprecated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !469)
!469 = !{!470}
!470 = !DILocalVariable(name: "found", scope: !468, file: !1, line: 660, type: !7)
!471 = !DILocation(line: 669, column: 9, scope: !460)
!472 = !DILocation(line: 669, scope: !460)
!473 = !DILocation(line: 670, column: 9, scope: !460)
!474 = !DILocation(line: 670, scope: !460)
!475 = !DILocation(line: 672, column: 29, scope: !460)
!476 = !DILocation(line: 673, column: 9, scope: !460)
!477 = !DILocation(line: 673, scope: !460)
!478 = !DILocation(line: 674, column: 40, scope: !460)
!479 = !DILocation(line: 675, column: 9, scope: !460)
!480 = !DILocation(line: 675, scope: !460)
!481 = !DILocation(line: 677, column: 13, scope: !460)
!482 = !DILocation(line: 677, scope: !460)
!483 = distinct !DISubprogram(name: "Checker.current_fn_has_effect", linkageName: "Checker.current_fn_has_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !484)
!484 = !{!485, !486, !487}
!485 = !DILocalVariable(name: "count", scope: !483, file: !1, line: 646, type: !7)
!486 = !DILocalVariable(name: "i", scope: !483, file: !1, line: 647, type: !7)
!487 = !DILocalVariable(name: "e", scope: !483, file: !1, line: 649, type: !7)
!488 = !DILocation(line: 646, column: 9, scope: !483)
!489 = !DILocation(line: 646, scope: !483)
!490 = !DILocation(line: 647, column: 9, scope: !483)
!491 = !DILocation(line: 647, scope: !483)
!492 = !DILocation(line: 648, column: 9, scope: !483)
!493 = !DILocation(line: 649, column: 13, scope: !483)
!494 = !DILocation(line: 649, scope: !483)
!495 = !DILocation(line: 655, column: 9, scope: !483)
!496 = !DILocation(line: 651, column: 17, scope: !483)
!497 = !DILocation(line: 653, column: 15, scope: !483)
!498 = !DILocation(line: 660, column: 9, scope: !468)
!499 = !DILocation(line: 660, scope: !468)
!500 = !DILocation(line: 662, column: 33, scope: !468)
