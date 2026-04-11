; ModuleID = 'bootstrap/stage2/src/checker/checker.vl'
source_filename = "bootstrap/stage2/src/checker/checker.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }
%Decl = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Eq\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Ord\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Hash\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Format\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Clone\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Copy\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Error\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"other\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unknown trait '\00" }>
@.vstr.32 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' in type param bound\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.36 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.38 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"duplicate @feature declaration: \00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @Symbol.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @Symbol.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Symbol.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @Symbol.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Symbol.__field_get_mutable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @Symbol.__field_set_mutable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Scope.__field_get_parent(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %parent = load i64, ptr %f.ptr, align 8
  ret i64 %parent
}

define i64 @Scope.__field_set_parent(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Scope.__field_get_symbols(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %symbols = load i64, ptr %f.ptr, align 8
  ret i64 %symbols
}

define i64 @Scope.__field_set_symbols(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Scope.new(ptr %0) !dbg !2 {
entry:
  %parent = alloca i64, align 8
  store ptr %0, ptr %parent, align 8
  %call = call i64 @Map.new(), !dbg !8
  %symbols = alloca i64, align 8, !dbg !8
  store i64 %call, ptr %symbols, align 8, !dbg !8
    #dbg_declare(ptr %symbols, !6, !DIExpression(), !9)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !10
  %parent1 = load i64, ptr %parent, align 8, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !10
  store i64 %parent1, ptr %field, align 8, !dbg !10
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !10
  store i64 %call, ptr %field2, align 8, !dbg !10
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !10
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10
}

declare i64 @Map.new()

declare noalias ptr @malloc(i32)

define void @Scope.define(ptr %0, ptr %1, ptr %2) !dbg !11 {
entry:
  %self = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %self, align 8, !dbg !10
  %name = alloca ptr, align 8, !dbg !10
  store ptr %1, ptr %name, align 8, !dbg !10
  %sym = alloca ptr, align 8, !dbg !10
  store ptr %2, ptr %sym, align 8, !dbg !10
  %self1 = load ptr, ptr %self, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !10
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !10
  %symbols = load i64, ptr %field, align 8, !dbg !10
  %name2 = load ptr, ptr %name, align 8, !dbg !10
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !10
  %sym4 = load ptr, ptr %sym, align 8, !dbg !10
  %v.i645 = ptrtoint ptr %sym4 to i64, !dbg !10
  %call = call i64 @Map.set(i64 %symbols, i64 %v.i643, i64 %v.i645), !dbg !10
  ret void, !dbg !10
}

declare i64 @Map.set(i64, i64, i64)

define ptr @Scope.lookup(ptr %0, ptr %1) !dbg !12 {
entry:
  %self = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %self, align 8, !dbg !10
  %name = alloca ptr, align 8, !dbg !10
  store ptr %1, ptr %name, align 8, !dbg !10
  %self1 = load ptr, ptr %self, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %symbols = load i64, ptr %field, align 8, !dbg !15
  %name2 = load ptr, ptr %name, align 8, !dbg !15
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !15
  %call = call i64 @Map.get(i64 %symbols, i64 %v.i643), !dbg !15
  %found = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %found, align 8, !dbg !15
    #dbg_declare(ptr %found, !14, !DIExpression(), !16)
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %call, 255, !dbg !15
  %tag.val = call i64 @Option.Some(), !dbg !15
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.end14, %match.next
  %match.val29 = load i64, ptr %match.res, align 8, !dbg !17
  %ret.ptr30 = inttoptr i64 %match.val29 to ptr, !dbg !17
  ret ptr %ret.ptr30, !dbg !17

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !15
  %tag4 = call i64 @Option.Some(), !dbg !18
  %shl = shl i64 %payload, 8, !dbg !18
  %enum = or i64 %shl, %tag4, !dbg !18
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !18
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !18
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !18

match.arm5:                                       ; preds = %match.next
  %self8 = load ptr, ptr %self, align 8, !dbg !18
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !18
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !18
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !18
  %parent = load i64, ptr %field11, align 8, !dbg !18
  %match.res12 = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res12, align 8, !dbg !18
  %tag13 = and i64 %parent, 255, !dbg !18
  %tag.val16 = call i64 @Option.Some(), !dbg !18
  %match.cmp17 = icmp eq i64 %tag13, %tag.val16, !dbg !18
  br i1 %match.cmp17, label %match.arm15, label %match.next18, !dbg !18

match.end14:                                      ; preds = %match.next18
  %match.val = load i64, ptr %match.res12, align 8, !dbg !17
  store i64 %match.val, ptr %match.res, align 8, !dbg !17
  br label %match.end, !dbg !17

match.arm15:                                      ; preds = %match.arm5
  %payload19 = ashr i64 %parent, 8, !dbg !18
  %name20 = load ptr, ptr %name, align 8, !dbg !19
  %v.i6421 = ptrtoint ptr %name20 to i64, !dbg !19
  %a.ptr = inttoptr i64 %payload19 to ptr, !dbg !19
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !19
  %call23 = call ptr @Scope.lookup(ptr %a.ptr, ptr %a.ptr22), !dbg !19
  %r.i64 = ptrtoint ptr %call23 to i64, !dbg !19
  %ret.ptr24 = inttoptr i64 %r.i64 to ptr, !dbg !19
  ret ptr %ret.ptr24, !dbg !19

match.next18:                                     ; preds = %match.arm5
  %tag.val26 = call i64 @Option.None(), !dbg !19
  %match.cmp27 = icmp eq i64 %tag13, %tag.val26, !dbg !19
  br i1 %match.cmp27, label %match.arm25, label %match.end14, !dbg !19

match.arm25:                                      ; preds = %match.next18
  %etag = call i64 @Option.None(), !dbg !17
  %ret.ptr28 = inttoptr i64 %etag to ptr, !dbg !17
  ret ptr %ret.ptr28, !dbg !17
}

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @ImplRecord.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  %type_name = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %type_name, !dbg !17
}

define i64 @ImplRecord.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @ImplRecord.__field_get_trait_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  %trait_name = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %trait_name, !dbg !17
}

define i64 @ImplRecord.__field_set_trait_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @BoundRecord.__field_get_func_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  %func_name = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %func_name, !dbg !17
}

define i64 @BoundRecord.__field_set_func_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @BoundRecord.__field_get_param_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %param_index, !dbg !17
}

define i64 @BoundRecord.__field_set_param_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @BoundRecord.__field_get_trait_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !17
  %trait_name = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %trait_name, !dbg !17
}

define i64 @BoundRecord.__field_set_trait_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  %errors = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %errors, !dbg !17
}

define i64 @Checker.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %warnings, !dbg !17
}

define i64 @Checker.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_scope(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !17
  %scope = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %scope, !dbg !17
}

define i64 @Checker.__field_set_scope(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !17
  %types = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %types, !dbg !17
}

define i64 @Checker.__field_set_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_funcs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !17
  %funcs = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %funcs, !dbg !17
}

define i64 @Checker.__field_set_funcs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_traits(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !17
  %traits = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %traits, !dbg !17
}

define i64 @Checker.__field_set_traits(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_impls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !17
  %impls = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %impls, !dbg !17
}

define i64 @Checker.__field_set_impls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_func_bounds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !17
  %func_bounds = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %func_bounds, !dbg !17
}

define i64 @Checker.__field_set_func_bounds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !17
  %ret_type = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %ret_type, !dbg !17
}

define i64 @Checker.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_in_loop(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !17
  %in_loop = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %in_loop, !dbg !17
}

define i64 @Checker.__field_set_in_loop(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_type_aliases(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !17
  %type_aliases = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %type_aliases, !dbg !17
}

define i64 @Checker.__field_set_type_aliases(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !17
  %locals = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %locals, !dbg !17
}

define i64 @Checker.__field_set_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_mutables(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !17
  %mutables = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %mutables, !dbg !17
}

define i64 @Checker.__field_set_mutables(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_self_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !17
  %self_type_name = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %self_type_name, !dbg !17
}

define i64 @Checker.__field_set_self_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_features(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !17
  %features = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %features, !dbg !17
}

define i64 @Checker.__field_set_features(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_current_fn_effects(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !17
  %current_fn_effects = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %current_fn_effects, !dbg !17
}

define i64 @Checker.__field_set_current_fn_effects(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_func_ret_kinds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !17
  %func_ret_kinds = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %func_ret_kinds, !dbg !17
}

define i64 @Checker.__field_set_func_ret_kinds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_deprecated_fns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !17
  %deprecated_fns = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %deprecated_fns, !dbg !17
}

define i64 @Checker.__field_set_deprecated_fns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define ptr @Checker.new() !dbg !20 {
entry:
  %c = alloca ptr, align 8, !dbg !23
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %call = call i64 @List.new(), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %call, ptr %field, align 8, !dbg !23
  %call1 = call i64 @List.new(), !dbg !23
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %call1, ptr %field2, align 8, !dbg !23
  %etag = call i64 @Option.None(), !dbg !23
  %a.ptr = inttoptr i64 %etag to ptr, !dbg !23
  %call3 = call ptr @Scope.new(ptr %a.ptr), !dbg !23
  %r.i64 = ptrtoint ptr %call3 to i64, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %r.i64, ptr %field4, align 8, !dbg !23
  %call5 = call i64 @Map.new(), !dbg !23
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 %call5, ptr %field6, align 8, !dbg !23
  %call7 = call i64 @Map.new(), !dbg !23
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 %call7, ptr %field8, align 8, !dbg !23
  %call9 = call i64 @Map.new(), !dbg !23
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !23
  store i64 %call9, ptr %field10, align 8, !dbg !23
  %call11 = call i64 @List.new(), !dbg !23
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !23
  store i64 %call11, ptr %field12, align 8, !dbg !23
  %call13 = call i64 @List.new(), !dbg !23
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !23
  store i64 %call13, ptr %field14, align 8, !dbg !23
  %call15 = call i64 @mk_void(), !dbg !23
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !23
  store i64 %call15, ptr %field16, align 8, !dbg !23
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !23
  store i64 0, ptr %field17, align 8, !dbg !23
  %call18 = call i64 @Map.new(), !dbg !23
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !23
  store i64 %call18, ptr %field19, align 8, !dbg !23
  %call20 = call i64 @Map.new(), !dbg !23
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !23
  store i64 %call20, ptr %field21, align 8, !dbg !23
  %call22 = call i64 @Map.new(), !dbg !23
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !23
  store i64 %call22, ptr %field23, align 8, !dbg !23
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !23
  %call25 = call i64 @Map.new(), !dbg !23
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !23
  store i64 %call25, ptr %field26, align 8, !dbg !23
  %call27 = call i64 @List.new(), !dbg !23
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !23
  store i64 %call27, ptr %field28, align 8, !dbg !23
  %call29 = call i64 @Map.new(), !dbg !23
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !23
  store i64 %call29, ptr %field30, align 8, !dbg !23
  %call31 = call i64 @Map.new(), !dbg !23
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !23
  store i64 %call31, ptr %field32, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  store i64 %struct.i64, ptr %c, align 8, !dbg !23
    #dbg_declare(ptr %c, !22, !DIExpression(), !24)
  %c33 = load ptr, ptr %c, align 8, !dbg !23
  %v.i64 = ptrtoint ptr %c33 to i64, !dbg !23
  %a.ptr34 = inttoptr i64 %v.i64 to ptr, !dbg !23
  call void @Checker.define_builtins(ptr %a.ptr34), !dbg !23
  %c35 = load ptr, ptr %c, align 8, !dbg !25
  %v.i6436 = ptrtoint ptr %c35 to i64, !dbg !25
  %ret.ptr = inttoptr i64 %v.i6436 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25
}

declare i64 @List.new()

declare i64 @mk_void()

define void @Checker.define_builtins(ptr %0) !dbg !26 {
entry:
  %self = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %self, align 8, !dbg !25
  %self1 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %types = load i64, ptr %field, align 8, !dbg !25
  %call = call i64 @mk_i8(), !dbg !25
  %call2 = call i64 @Map.set(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call), !dbg !25
  %self3 = load ptr, ptr %self, align 8, !dbg !25
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !25
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !25
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !25
  %types7 = load i64, ptr %field6, align 8, !dbg !25
  %call8 = call i64 @mk_i16(), !dbg !25
  %call9 = call i64 @Map.set(i64 %types7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call8), !dbg !25
  %self10 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !25
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !25
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !25
  %types14 = load i64, ptr %field13, align 8, !dbg !25
  %call15 = call i64 @mk_i32(), !dbg !25
  %call16 = call i64 @Map.set(i64 %types14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call15), !dbg !25
  %self17 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !25
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !25
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !25
  %types21 = load i64, ptr %field20, align 8, !dbg !25
  %call22 = call i64 @mk_i64(), !dbg !25
  %call23 = call i64 @Map.set(i64 %types21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call22), !dbg !25
  %self24 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !25
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !25
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !25
  %types28 = load i64, ptr %field27, align 8, !dbg !25
  %call29 = call i64 @mk_u8(), !dbg !25
  %call30 = call i64 @Map.set(i64 %types28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call29), !dbg !25
  %self31 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !25
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !25
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !25
  %types35 = load i64, ptr %field34, align 8, !dbg !25
  %call36 = call i64 @mk_u16(), !dbg !25
  %call37 = call i64 @Map.set(i64 %types35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call36), !dbg !25
  %self38 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6439 = ptrtoint ptr %self38 to i64, !dbg !25
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !25
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !25
  %types42 = load i64, ptr %field41, align 8, !dbg !25
  %call43 = call i64 @mk_u32(), !dbg !25
  %call44 = call i64 @Map.set(i64 %types42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call43), !dbg !25
  %self45 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !25
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !25
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !25
  %types49 = load i64, ptr %field48, align 8, !dbg !25
  %call50 = call i64 @mk_u64(), !dbg !25
  %call51 = call i64 @Map.set(i64 %types49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call50), !dbg !25
  %self52 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6453 = ptrtoint ptr %self52 to i64, !dbg !25
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !25
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 3, !dbg !25
  %types56 = load i64, ptr %field55, align 8, !dbg !25
  %call57 = call i64 @mk_f32(), !dbg !25
  %call58 = call i64 @Map.set(i64 %types56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call57), !dbg !25
  %self59 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !25
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !25
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !25
  %types63 = load i64, ptr %field62, align 8, !dbg !25
  %call64 = call i64 @mk_f64(), !dbg !25
  %call65 = call i64 @Map.set(i64 %types63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call64), !dbg !25
  %self66 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6467 = ptrtoint ptr %self66 to i64, !dbg !25
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !25
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !25
  %types70 = load i64, ptr %field69, align 8, !dbg !25
  %call71 = call i64 @mk_bool(), !dbg !25
  %call72 = call i64 @Map.set(i64 %types70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call71), !dbg !25
  %self73 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !25
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !25
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !25
  %types77 = load i64, ptr %field76, align 8, !dbg !25
  %call78 = call i64 @mk_string(), !dbg !25
  %call79 = call i64 @Map.set(i64 %types77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call78), !dbg !25
  %self80 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !25
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !25
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 3, !dbg !25
  %types84 = load i64, ptr %field83, align 8, !dbg !25
  %call85 = call i64 @mk_byte(), !dbg !25
  %call86 = call i64 @Map.set(i64 %types84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call85), !dbg !25
  %self87 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !25
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !25
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 3, !dbg !25
  %types91 = load i64, ptr %field90, align 8, !dbg !25
  %call92 = call i64 @mk_void(), !dbg !25
  %call93 = call i64 @Map.set(i64 %types91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call92), !dbg !25
  %self94 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6495 = ptrtoint ptr %self94 to i64, !dbg !25
  %a.ptr = inttoptr i64 %v.i6495 to ptr, !dbg !25
  call void @Checker.register_core_trait(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %self96 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6497 = ptrtoint ptr %self96 to i64, !dbg !25
  %a.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !25
  call void @Checker.register_core_trait(ptr %a.ptr98, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %self99 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64100 = ptrtoint ptr %self99 to i64, !dbg !25
  %a.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !25
  call void @Checker.register_core_trait(ptr %a.ptr101, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %self102 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !25
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !25
  call void @Checker.register_core_trait(ptr %a.ptr104, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %self105 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64106 = ptrtoint ptr %self105 to i64, !dbg !25
  %a.ptr107 = inttoptr i64 %v.i64106 to ptr, !dbg !25
  call void @Checker.register_core_trait(ptr %a.ptr107, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %self108 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !25
  %a.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !25
  call void @Checker.register_core_trait(ptr %a.ptr110, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %self111 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64112 = ptrtoint ptr %self111 to i64, !dbg !25
  %a.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !25
  call void @Checker.register_core_trait(ptr %a.ptr113, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %self114 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64115 = ptrtoint ptr %self114 to i64, !dbg !25
  %call116 = call i64 @Checker.register_secret_type(i64 %v.i64115), !dbg !25
  ret void, !dbg !25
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

define void @Checker.register_core_trait(ptr %0, ptr %1) !dbg !27 {
entry:
  %self = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %self, align 8, !dbg !25
  %name = alloca ptr, align 8, !dbg !25
  store ptr %1, ptr %name, align 8, !dbg !25
  %methods = alloca i64, align 8, !dbg !32
  %call = call i64 @List.new(), !dbg !32
  store i64 %call, ptr %methods, align 8, !dbg !32
    #dbg_declare(ptr %methods, !29, !DIExpression(), !33)
  %tparams = alloca i64, align 8, !dbg !34
  %call1 = call i64 @List.new(), !dbg !34
  store i64 %call1, ptr %tparams, align 8, !dbg !34
    #dbg_declare(ptr %tparams, !30, !DIExpression(), !35)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %name2 = load ptr, ptr %name, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %v.i64, ptr %field, align 8, !dbg !36
  %methods3 = load i64, ptr %methods, align 8, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 %methods3, ptr %field4, align 8, !dbg !36
  %tparams5 = load i64, ptr %tparams, align 8, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 %tparams5, ptr %field6, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  %ti = alloca i64, align 8, !dbg !36
  store i64 %struct.i64, ptr %ti, align 8, !dbg !36
    #dbg_declare(ptr %ti, !31, !DIExpression(), !37)
  %self7 = load ptr, ptr %self, align 8, !dbg !36
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !36
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !36
  %traits = load i64, ptr %field9, align 8, !dbg !36
  %name10 = load ptr, ptr %name, align 8, !dbg !36
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !36
  %call12 = call i64 @Map.set(i64 %traits, i64 %v.i6411, i64 %struct.i64), !dbg !36
  %self13 = load ptr, ptr %self, align 8, !dbg !36
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !36
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !36
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !36
  %types = load i64, ptr %field16, align 8, !dbg !36
  %name17 = load ptr, ptr %name, align 8, !dbg !36
  %v.i6418 = ptrtoint ptr %name17 to i64, !dbg !36
  %enum.ptr = call ptr @Type.Trait(i64 %struct.i64), !dbg !36
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !36
  %call19 = call i64 @Map.set(i64 %types, i64 %v.i6418, i64 %enum.i64), !dbg !36
  ret void, !dbg !36
}

declare i64 @Checker.register_secret_type(i64)

declare i64 @Type.Trait(i64)

define ptr @Checker.get_errors(ptr %0) !dbg !38 {
entry:
  %self = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %self, align 8, !dbg !36
  %self1 = load ptr, ptr %self, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %errors = load i64, ptr %field, align 8, !dbg !39
  %ret.ptr = inttoptr i64 %errors to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39
}

define void @Checker.error(ptr %0, i64 %1, ptr %2) !dbg !40 {
entry:
  %self = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %self, align 8, !dbg !39
  %pos = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %pos, align 8, !dbg !39
  %msg = alloca ptr, align 8, !dbg !39
  store ptr %2, ptr %msg, align 8, !dbg !39
  %self1 = load ptr, ptr %self, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %errors = load i64, ptr %field, align 8, !dbg !39
  %msg2 = load ptr, ptr %msg, align 8, !dbg !39
  %v.i643 = ptrtoint ptr %msg2 to i64, !dbg !39
  %call = call i64 @List.push(i64 %errors, i64 %v.i643), !dbg !39
  ret void, !dbg !39
}

declare i64 @List.push(i64, i64)

define void @Checker.warning(ptr %0, i64 %1, ptr %2) !dbg !41 {
entry:
  %self = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %self, align 8, !dbg !39
  %pos = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %pos, align 8, !dbg !39
  %msg = alloca ptr, align 8, !dbg !39
  store ptr %2, ptr %msg, align 8, !dbg !39
  %self1 = load ptr, ptr %self, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  %warnings = load i64, ptr %field, align 8, !dbg !39
  %msg2 = load ptr, ptr %msg, align 8, !dbg !39
  %v.i643 = ptrtoint ptr %msg2 to i64, !dbg !39
  %call = call i64 @List.push(i64 %warnings, i64 %v.i643), !dbg !39
  ret void, !dbg !39
}

define ptr @Checker.get_warnings(ptr %0) !dbg !42 {
entry:
  %self = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %self, align 8, !dbg !39
  %self1 = load ptr, ptr %self, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !43
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !43
  %warnings = load i64, ptr %field, align 8, !dbg !43
  %ret.ptr = inttoptr i64 %warnings to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

define ptr @Checker.get_ret_kind(ptr %0, ptr %1) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %self, align 8, !dbg !43
  %fname = alloca ptr, align 8, !dbg !43
  store ptr %1, ptr %fname, align 8, !dbg !43
  %self1 = load ptr, ptr %self, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !47
  %func_ret_kinds = load i64, ptr %field, align 8, !dbg !47
  %fname2 = load ptr, ptr %fname, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !47
  %call = call i64 @Map.get(i64 %func_ret_kinds, i64 %v.i643), !dbg !47
  %found = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %found, align 8, !dbg !47
    #dbg_declare(ptr %found, !46, !DIExpression(), !48)
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %call, 255, !dbg !47
  %tag.val = call i64 @Option.Some(), !dbg !47
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  %ret.ptr7 = inttoptr i64 %match.val to ptr, !dbg !49
  ret ptr %ret.ptr7, !dbg !49

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !47
  %ret.ptr = inttoptr i64 %payload to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !50
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !50
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !50

match.arm4:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !49
}

define i1 @Checker.is_secret_type_name(ptr %0, ptr %1) !dbg !51 {
entry:
  %self = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %self, align 8, !dbg !49
  %name = alloca ptr, align 8, !dbg !49
  store ptr %1, ptr %name, align 8, !dbg !49
  %name1 = load ptr, ptr %name, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !52
  %call = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !52
  %r.i1 = trunc i64 %call to i1, !dbg !52
  ret i1 %r.i1, !dbg !52
}

declare i64 @str_eq(ptr, ptr)

define void @Checker.classify_ret_kind(ptr %0, ptr %1, ptr %2) !dbg !53 {
entry:
  %self = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %self, align 8, !dbg !52
  %fname = alloca ptr, align 8, !dbg !52
  store ptr %1, ptr %fname, align 8, !dbg !52
  %te = alloca ptr, align 8, !dbg !52
  store ptr %2, ptr %te, align 8, !dbg !52
  %te1 = load ptr, ptr %te, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !52
  %match.res = alloca i64, align 8, !dbg !52
  store i64 0, ptr %match.res, align 8, !dbg !52
  %is.null = icmp eq i64 %v.i64, 0, !dbg !52
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !52

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !52
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !52
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !52
  br label %tag.done, !dbg !52

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !52
  br label %tag.done, !dbg !52

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !52
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !52
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !52
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !52
  %ctag = zext i8 %ctag.i8 to i64, !dbg !52
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !52
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !52

match.end:                                        ; preds = %match.arm45, %merge36, %merge12
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  ret void, !dbg !57

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !52
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !52
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !52
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !58
  %gname = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %gname, align 8, !dbg !58
    #dbg_declare(ptr %gname, !55, !DIExpression(), !59)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !58
  %cond = trunc i64 %call2 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

match.next:                                       ; preds = %tag.done
  %ctor.ptr22 = call ptr @TypeExpr.Named(), !dbg !60
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !60
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !60
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !60
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !60
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !60

then:                                             ; preds = %match.arm
  %self3 = load ptr, ptr %self, align 8, !dbg !58
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !58
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !58
  %func_ret_kinds = load i64, ptr %field, align 8, !dbg !58
  %fname5 = load ptr, ptr %fname, align 8, !dbg !58
  %v.i646 = ptrtoint ptr %fname5 to i64, !dbg !58
  %call7 = call i64 @Map.set(i64 %func_ret_kinds, i64 %v.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !58
  ret void, !dbg !61

else:                                             ; preds = %match.arm
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %call8 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !61
  %cond9 = trunc i64 %call8 to i1, !dbg !61
  br i1 %cond9, label %then10, label %else11, !dbg !61

then10:                                           ; preds = %merge
  %self13 = load ptr, ptr %self, align 8, !dbg !61
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !61
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !61
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 16, !dbg !61
  %func_ret_kinds17 = load i64, ptr %field16, align 8, !dbg !61
  %fname18 = load ptr, ptr %fname, align 8, !dbg !61
  %v.i6419 = ptrtoint ptr %fname18 to i64, !dbg !61
  %call20 = call i64 @Map.set(i64 %func_ret_kinds17, i64 %v.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !61
  ret void, !dbg !60

else11:                                           ; preds = %merge
  br label %merge12, !dbg !60

merge12:                                          ; preds = %else11
  store i64 0, ptr %match.res, align 8, !dbg !60
  br label %match.end, !dbg !60

match.arm21:                                      ; preds = %match.next
  %subj.ptr228 = inttoptr i64 %v.i64 to ptr, !dbg !60
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !60
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !60
  %call31 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload30), !dbg !62
  %nname = alloca i64, align 8, !dbg !62
  store i64 %call31, ptr %nname, align 8, !dbg !62
    #dbg_declare(ptr %nname, !56, !DIExpression(), !63)
  %call32 = call i64 @str_eq(i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !62
  %cond33 = trunc i64 %call32 to i1, !dbg !62
  br i1 %cond33, label %then34, label %else35, !dbg !62

match.next27:                                     ; preds = %match.next
  br label %match.arm45, !dbg !57

then34:                                           ; preds = %match.arm21
  %self37 = load ptr, ptr %self, align 8, !dbg !62
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !62
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !62
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !62
  %func_ret_kinds41 = load i64, ptr %field40, align 8, !dbg !62
  %fname42 = load ptr, ptr %fname, align 8, !dbg !62
  %v.i6443 = ptrtoint ptr %fname42 to i64, !dbg !62
  %call44 = call i64 @Map.set(i64 %func_ret_kinds41, i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !62
  ret void, !dbg !57

else35:                                           ; preds = %match.arm21
  br label %merge36, !dbg !57

merge36:                                          ; preds = %else35
  store i64 0, ptr %match.res, align 8, !dbg !57
  br label %match.end, !dbg !57

match.arm45:                                      ; preds = %match.next27
  br label %match.end, !dbg !57
}

declare i64 @TypeExpr.Generic()

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

define i1 @Checker.implements_trait(ptr %0, ptr %1, ptr %2) !dbg !64 {
entry:
  %self = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %self, align 8, !dbg !57
  %type_name = alloca ptr, align 8, !dbg !57
  store ptr %1, ptr %type_name, align 8, !dbg !57
  %trait_name = alloca ptr, align 8, !dbg !57
  store ptr %2, ptr %trait_name, align 8, !dbg !57
  %self1 = load ptr, ptr %self, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !71
  %impls = load i64, ptr %field, align 8, !dbg !71
  %call = call i64 @List.len(i64 %impls), !dbg !71
  %count = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %count, align 8, !dbg !71
    #dbg_declare(ptr %count, !66, !DIExpression(), !72)
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73
    #dbg_declare(ptr %i, !67, !DIExpression(), !74)
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !75
  %lt = icmp slt i64 %i2, %call, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  %self3 = load ptr, ptr %self, align 8, !dbg !76
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !76
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !76
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !76
  %impls7 = load i64, ptr %field6, align 8, !dbg !76
  %i8 = load i64, ptr %i, align 8, !dbg !76
  %idx = call i64 @List.__index(i64 %impls7, i64 %i8), !dbg !76
  %rec = alloca i64, align 8, !dbg !76
  store i64 %idx, ptr %rec, align 8, !dbg !76
    #dbg_declare(ptr %rec, !68, !DIExpression(), !77)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !78
  %call9 = call i64 @ImplRecord.__field_get_type_name(ptr %a.ptr), !dbg !78
  %rec_type = alloca i64, align 8, !dbg !78
  store i64 %call9, ptr %rec_type, align 8, !dbg !78
    #dbg_declare(ptr %rec_type, !69, !DIExpression(), !79)
  %type_name10 = load ptr, ptr %type_name, align 8, !dbg !78
  %v.i6411 = ptrtoint ptr %type_name10 to i64, !dbg !78
  %call12 = call i64 @str_eq(i64 %call9, i64 %v.i6411), !dbg !78
  %cond13 = trunc i64 %call12 to i1, !dbg !78
  br i1 %cond13, label %then, label %else, !dbg !78

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !80

then:                                             ; preds = %while.body
  %a.ptr14 = inttoptr i64 %idx to ptr, !dbg !81
  %call15 = call i64 @ImplRecord.__field_get_trait_name(ptr %a.ptr14), !dbg !81
  %rec_trait = alloca i64, align 8, !dbg !81
  store i64 %call15, ptr %rec_trait, align 8, !dbg !81
    #dbg_declare(ptr %rec_trait, !70, !DIExpression(), !82)
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %tag = and i64 %call15, 255, !dbg !81
  %tag.val = call i64 @Option.Some(), !dbg !81
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

else:                                             ; preds = %while.body
  br label %merge, !dbg !83

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !83
  %i26 = load i64, ptr %i, align 8, !dbg !84
  %add = add i64 %i26, 1, !dbg !84
  store i64 %add, ptr %i, align 8, !dbg !84
  br label %while.cond, !dbg !84

match.end:                                        ; preds = %match.arm23, %match.next, %merge22
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  br label %merge, !dbg !83

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call15, 8, !dbg !81
  %trait_name16 = load ptr, ptr %trait_name, align 8, !dbg !81
  %v.i6417 = ptrtoint ptr %trait_name16 to i64, !dbg !81
  %call18 = call i64 @str_eq(i64 %payload, i64 %v.i6417), !dbg !81
  %cond19 = trunc i64 %call18 to i1, !dbg !81
  br i1 %cond19, label %then20, label %else21, !dbg !81

match.next:                                       ; preds = %then
  %tag.val24 = call i64 @Option.None(), !dbg !83
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !83
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !83

then20:                                           ; preds = %match.arm
  ret i1 true, !dbg !83

else21:                                           ; preds = %match.arm
  br label %merge22, !dbg !83

merge22:                                          ; preds = %else21
  store i64 0, ptr %match.res, align 8, !dbg !83
  br label %match.end, !dbg !83

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !83
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define void @Checker.check(ptr %0, ptr %1) !dbg !85 {
entry:
  %self = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %self, align 8, !dbg !80
  %file = alloca ptr, align 8, !dbg !80
  store ptr %1, ptr %file, align 8, !dbg !80
  %file1 = load i64, ptr %file, align 8, !dbg !93
  %call = call i64 @File.__field_get_decls(i64 %file1), !dbg !93
  %decls = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %decls, align 8, !dbg !93
    #dbg_declare(ptr %decls, !87, !DIExpression(), !94)
  %call2 = call i64 @List.len(i64 %call), !dbg !95
  %decl_count = alloca i64, align 8, !dbg !95
  store i64 %call2, ptr %decl_count, align 8, !dbg !95
    #dbg_declare(ptr %decl_count, !88, !DIExpression(), !96)
  %di = alloca i64, align 8, !dbg !97
  store i64 0, ptr %di, align 8, !dbg !97
    #dbg_declare(ptr %di, !89, !DIExpression(), !98)
  br label %while.cond, !dbg !99

while.cond:                                       ; preds = %match.end, %entry
  %di3 = load i64, ptr %di, align 8, !dbg !99
  %lt = icmp slt i64 %di3, %call2, !dbg !99
  %lt.i64 = zext i1 %lt to i64, !dbg !99
  %cond = trunc i64 %lt.i64 to i1, !dbg !99
  br i1 %cond, label %while.body, label %while.end, !dbg !99

while.body:                                       ; preds = %while.cond
  %di4 = load i64, ptr %di, align 8, !dbg !100
  %idx = call i64 @List.__index(i64 %call, i64 %di4), !dbg !100
  %decl = alloca i64, align 8, !dbg !100
  store i64 %idx, ptr %decl, align 8, !dbg !100
    #dbg_declare(ptr %decl, !90, !DIExpression(), !101)
  %match.res = alloca i64, align 8, !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  %is.null = icmp eq i64 %idx, 0, !dbg !100
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !100

while.end:                                        ; preds = %while.cond
  %di2 = alloca i64, align 8, !dbg !102
  store i64 0, ptr %di2, align 8, !dbg !102
    #dbg_declare(ptr %di2, !91, !DIExpression(), !103)
  br label %while.cond79, !dbg !104

tag.gep:                                          ; preds = %while.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !100
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !100
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !100
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !100
  br label %tag.done, !dbg !100

tag.null:                                         ; preds = %while.body
  %tag.mask = and i64 %idx, 255, !dbg !100
  br label %tag.done, !dbg !100

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !100
  %ctor.ptr = call ptr @Decl.Struct(), !dbg !100
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !100
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !100
  %ctag = zext i8 %ctag.i8 to i64, !dbg !100
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !100
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !100

match.end:                                        ; preds = %match.arm77, %match.arm63, %match.arm49, %match.arm35, %match.arm21, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !100
  %di78 = load i64, ptr %di, align 8, !dbg !105
  %add = add i64 %di78, 1, !dbg !105
  store i64 %add, ptr %di, align 8, !dbg !105
  br label %while.cond, !dbg !105

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !100
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !100
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !100
  %self5 = load ptr, ptr %self, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %self5 to i64, !dbg !100
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !100
  %a.ptr6 = inttoptr i64 %payload to ptr, !dbg !100
  call void @Checker.register_struct(ptr %a.ptr, ptr %a.ptr6), !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  br label %match.end, !dbg !100

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Enum(), !dbg !100
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !100
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !100
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !100
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !100
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !100

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %idx to ptr, !dbg !100
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !100
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !100
  %self17 = load ptr, ptr %self, align 8, !dbg !100
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !100
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !100
  %a.ptr20 = inttoptr i64 %payload16 to ptr, !dbg !100
  call void @Checker.register_enum(ptr %a.ptr19, ptr %a.ptr20), !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  br label %match.end, !dbg !100

match.next13:                                     ; preds = %match.next
  %ctor.ptr22 = call ptr @Decl.Fn(), !dbg !100
  %ctag.ptr23 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr22, i32 0, i32 0, !dbg !100
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !100
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !100
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !100
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !100

match.arm21:                                      ; preds = %match.next13
  %subj.ptr228 = inttoptr i64 %idx to ptr, !dbg !100
  %pay.ptr29 = getelementptr inbounds nuw %Decl, ptr %subj.ptr228, i32 0, i32 1, !dbg !100
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !100
  %self31 = load ptr, ptr %self, align 8, !dbg !100
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !100
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !100
  %a.ptr34 = inttoptr i64 %payload30 to ptr, !dbg !100
  call void @Checker.register_func(ptr %a.ptr33, ptr %a.ptr34), !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  br label %match.end, !dbg !100

match.next27:                                     ; preds = %match.next13
  %ctor.ptr36 = call ptr @Decl.Trait(), !dbg !100
  %ctag.ptr37 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr36, i32 0, i32 0, !dbg !100
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !100
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !100
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !100
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !100

match.arm35:                                      ; preds = %match.next27
  %subj.ptr242 = inttoptr i64 %idx to ptr, !dbg !100
  %pay.ptr43 = getelementptr inbounds nuw %Decl, ptr %subj.ptr242, i32 0, i32 1, !dbg !100
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !100
  %self45 = load ptr, ptr %self, align 8, !dbg !100
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !100
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !100
  %a.ptr48 = inttoptr i64 %payload44 to ptr, !dbg !100
  call void @Checker.register_trait(ptr %a.ptr47, ptr %a.ptr48), !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  br label %match.end, !dbg !100

match.next41:                                     ; preds = %match.next27
  %ctor.ptr50 = call ptr @Decl.TypeAlias(), !dbg !100
  %ctag.ptr51 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr50, i32 0, i32 0, !dbg !100
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !100
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !100
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !100
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !100

match.arm49:                                      ; preds = %match.next41
  %subj.ptr256 = inttoptr i64 %idx to ptr, !dbg !100
  %pay.ptr57 = getelementptr inbounds nuw %Decl, ptr %subj.ptr256, i32 0, i32 1, !dbg !100
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !100
  %self59 = load ptr, ptr %self, align 8, !dbg !100
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !100
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !100
  %a.ptr62 = inttoptr i64 %payload58 to ptr, !dbg !100
  call void @Checker.register_type_alias(ptr %a.ptr61, ptr %a.ptr62), !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  br label %match.end, !dbg !100

match.next55:                                     ; preds = %match.next41
  %ctor.ptr64 = call ptr @Decl.Feature(), !dbg !100
  %ctag.ptr65 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr64, i32 0, i32 0, !dbg !100
  %ctag.i866 = load i8, ptr %ctag.ptr65, align 1, !dbg !100
  %ctag67 = zext i8 %ctag.i866 to i64, !dbg !100
  %match.cmp68 = icmp eq i64 %tag, %ctag67, !dbg !100
  br i1 %match.cmp68, label %match.arm63, label %match.next69, !dbg !100

match.arm63:                                      ; preds = %match.next55
  %subj.ptr270 = inttoptr i64 %idx to ptr, !dbg !100
  %pay.ptr71 = getelementptr inbounds nuw %Decl, ptr %subj.ptr270, i32 0, i32 1, !dbg !100
  %payload72 = load i64, ptr %pay.ptr71, align 8, !dbg !100
  %self73 = load ptr, ptr %self, align 8, !dbg !100
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !100
  %a.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !100
  %a.ptr76 = inttoptr i64 %payload72 to ptr, !dbg !100
  call void @Checker.register_feature(ptr %a.ptr75, ptr %a.ptr76), !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  br label %match.end, !dbg !100

match.next69:                                     ; preds = %match.next55
  br label %match.arm77, !dbg !100

match.arm77:                                      ; preds = %match.next69
  br label %match.end, !dbg !100

while.cond79:                                     ; preds = %match.end100, %while.end
  %di282 = load i64, ptr %di2, align 8, !dbg !104
  %lt83 = icmp slt i64 %di282, %call2, !dbg !104
  %lt.i6484 = zext i1 %lt83 to i64, !dbg !104
  %cond85 = trunc i64 %lt.i6484 to i1, !dbg !104
  br i1 %cond85, label %while.body80, label %while.end81, !dbg !104

while.body80:                                     ; preds = %while.cond79
  %di286 = load i64, ptr %di2, align 8, !dbg !106
  %idx87 = call i64 @List.__index(i64 %call, i64 %di286), !dbg !106
  %decl88 = alloca i64, align 8, !dbg !106
  store i64 %idx87, ptr %decl88, align 8, !dbg !106
    #dbg_declare(ptr %decl88, !92, !DIExpression(), !107)
  %match.res89 = alloca i64, align 8, !dbg !106
  store i64 0, ptr %match.res89, align 8, !dbg !106
  %is.null90 = icmp eq i64 %idx87, 0, !dbg !106
  br i1 %is.null90, label %tag.null92, label %tag.gep91, !dbg !106

while.end81:                                      ; preds = %while.cond79
  ret void, !dbg !108

tag.gep91:                                        ; preds = %while.body80
  %subj.ptr94 = inttoptr i64 %idx87 to ptr, !dbg !106
  %tag.ptr95 = getelementptr inbounds nuw %Decl, ptr %subj.ptr94, i32 0, i32 0, !dbg !106
  %tag.i896 = load i8, ptr %tag.ptr95, align 1, !dbg !106
  %tag.ext97 = zext i8 %tag.i896 to i64, !dbg !106
  br label %tag.done93, !dbg !106

tag.null92:                                       ; preds = %while.body80
  %tag.mask98 = and i64 %idx87, 255, !dbg !106
  br label %tag.done93, !dbg !106

tag.done93:                                       ; preds = %tag.null92, %tag.gep91
  %tag99 = phi i64 [ %tag.ext97, %tag.gep91 ], [ %tag.mask98, %tag.null92 ], !dbg !106
  %ctor.ptr102 = call ptr @Decl.Fn(), !dbg !106
  %ctag.ptr103 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr102, i32 0, i32 0, !dbg !106
  %ctag.i8104 = load i8, ptr %ctag.ptr103, align 1, !dbg !106
  %ctag105 = zext i8 %ctag.i8104 to i64, !dbg !106
  %match.cmp106 = icmp eq i64 %tag99, %ctag105, !dbg !106
  br i1 %match.cmp106, label %match.arm101, label %match.next107, !dbg !106

match.end100:                                     ; preds = %match.arm140, %match.arm127, %match.arm114, %match.arm101
  %match.val141 = load i64, ptr %match.res89, align 8, !dbg !106
  %di2142 = load i64, ptr %di2, align 8, !dbg !108
  %add143 = add i64 %di2142, 1, !dbg !108
  store i64 %add143, ptr %di2, align 8, !dbg !108
  br label %while.cond79, !dbg !108

match.arm101:                                     ; preds = %tag.done93
  %subj.ptr2108 = inttoptr i64 %idx87 to ptr, !dbg !106
  %pay.ptr109 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2108, i32 0, i32 1, !dbg !106
  %payload110 = load i64, ptr %pay.ptr109, align 8, !dbg !106
  %self111 = load ptr, ptr %self, align 8, !dbg !106
  %v.i64112 = ptrtoint ptr %self111 to i64, !dbg !106
  %call113 = call i64 @Checker.check_fn_decl(i64 %v.i64112, i64 %payload110), !dbg !106
  store i64 %call113, ptr %match.res89, align 8, !dbg !106
  br label %match.end100, !dbg !106

match.next107:                                    ; preds = %tag.done93
  %ctor.ptr115 = call ptr @Decl.Impl(), !dbg !106
  %ctag.ptr116 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr115, i32 0, i32 0, !dbg !106
  %ctag.i8117 = load i8, ptr %ctag.ptr116, align 1, !dbg !106
  %ctag118 = zext i8 %ctag.i8117 to i64, !dbg !106
  %match.cmp119 = icmp eq i64 %tag99, %ctag118, !dbg !106
  br i1 %match.cmp119, label %match.arm114, label %match.next120, !dbg !106

match.arm114:                                     ; preds = %match.next107
  %subj.ptr2121 = inttoptr i64 %idx87 to ptr, !dbg !106
  %pay.ptr122 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2121, i32 0, i32 1, !dbg !106
  %payload123 = load i64, ptr %pay.ptr122, align 8, !dbg !106
  %self124 = load ptr, ptr %self, align 8, !dbg !106
  %v.i64125 = ptrtoint ptr %self124 to i64, !dbg !106
  %call126 = call i64 @Checker.check_impl_decl(i64 %v.i64125, i64 %payload123), !dbg !106
  store i64 %call126, ptr %match.res89, align 8, !dbg !106
  br label %match.end100, !dbg !106

match.next120:                                    ; preds = %match.next107
  %ctor.ptr128 = call ptr @Decl.Test(), !dbg !106
  %ctag.ptr129 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr128, i32 0, i32 0, !dbg !106
  %ctag.i8130 = load i8, ptr %ctag.ptr129, align 1, !dbg !106
  %ctag131 = zext i8 %ctag.i8130 to i64, !dbg !106
  %match.cmp132 = icmp eq i64 %tag99, %ctag131, !dbg !106
  br i1 %match.cmp132, label %match.arm127, label %match.next133, !dbg !106

match.arm127:                                     ; preds = %match.next120
  %subj.ptr2134 = inttoptr i64 %idx87 to ptr, !dbg !106
  %pay.ptr135 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2134, i32 0, i32 1, !dbg !106
  %payload136 = load i64, ptr %pay.ptr135, align 8, !dbg !106
  %self137 = load ptr, ptr %self, align 8, !dbg !106
  %v.i64138 = ptrtoint ptr %self137 to i64, !dbg !106
  %call139 = call i64 @Checker.check_test_decl(i64 %v.i64138, i64 %payload136), !dbg !106
  store i64 %call139, ptr %match.res89, align 8, !dbg !106
  br label %match.end100, !dbg !106

match.next133:                                    ; preds = %match.next120
  br label %match.arm140, !dbg !106

match.arm140:                                     ; preds = %match.next133
  br label %match.end100, !dbg !106
}

declare i64 @File.__field_get_decls(i64)

declare i64 @Decl.Struct()

define void @Checker.register_struct(ptr %0, ptr %1) !dbg !109 {
entry:
  %self = alloca ptr, align 8, !dbg !108
  store ptr %0, ptr %self, align 8, !dbg !108
  %d = alloca ptr, align 8, !dbg !108
  store ptr %1, ptr %d, align 8, !dbg !108
  %fields = alloca i64, align 8, !dbg !132
  %call = call i64 @List.new(), !dbg !132
  store i64 %call, ptr %fields, align 8, !dbg !132
    #dbg_declare(ptr %fields, !111, !DIExpression(), !133)
  %d1 = load i64, ptr %d, align 8, !dbg !134
  %call2 = call i64 @StructDecl.__field_get_fields(i64 %d1), !dbg !134
  %flist = alloca i64, align 8, !dbg !134
  store i64 %call2, ptr %flist, align 8, !dbg !134
    #dbg_declare(ptr %flist, !112, !DIExpression(), !135)
  %call3 = call i64 @List.len(i64 %call2), !dbg !136
  %fcount = alloca i64, align 8, !dbg !136
  store i64 %call3, ptr %fcount, align 8, !dbg !136
    #dbg_declare(ptr %fcount, !113, !DIExpression(), !137)
  %fi = alloca i64, align 8, !dbg !138
  store i64 0, ptr %fi, align 8, !dbg !138
    #dbg_declare(ptr %fi, !114, !DIExpression(), !139)
  br label %while.cond, !dbg !140

while.cond:                                       ; preds = %while.body, %entry
  %fi4 = load i64, ptr %fi, align 8, !dbg !140
  %lt = icmp slt i64 %fi4, %call3, !dbg !140
  %lt.i64 = zext i1 %lt to i64, !dbg !140
  %cond = trunc i64 %lt.i64 to i1, !dbg !140
  br i1 %cond, label %while.body, label %while.end, !dbg !140

while.body:                                       ; preds = %while.cond
  %fi5 = load i64, ptr %fi, align 8, !dbg !141
  %idx = call i64 @List.__index(i64 %call2, i64 %fi5), !dbg !141
  %f = alloca i64, align 8, !dbg !141
  store i64 %idx, ptr %f, align 8, !dbg !141
    #dbg_declare(ptr %f, !115, !DIExpression(), !142)
  %call6 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !143
  %fname = alloca i64, align 8, !dbg !143
  store i64 %call6, ptr %fname, align 8, !dbg !143
    #dbg_declare(ptr %fname, !116, !DIExpression(), !144)
  %call7 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx), !dbg !145
  %fte = alloca i64, align 8, !dbg !145
  store i64 %call7, ptr %fte, align 8, !dbg !145
    #dbg_declare(ptr %fte, !117, !DIExpression(), !146)
  %self8 = load ptr, ptr %self, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %self8 to i64, !dbg !147
  %call9 = call i64 @Checker.resolve_type(i64 %v.i64, i64 %call7), !dbg !147
  %ft = alloca i64, align 8, !dbg !147
  store i64 %call9, ptr %ft, align 8, !dbg !147
    #dbg_declare(ptr %ft, !118, !DIExpression(), !148)
  %fields10 = load i64, ptr %fields, align 8, !dbg !147
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !147
  store i64 %call6, ptr %field, align 8, !dbg !147
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !147
  store i64 %call9, ptr %field11, align 8, !dbg !147
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !147
  store i64 0, ptr %field12, align 8, !dbg !147
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !147
  %call13 = call i64 @List.push(i64 %fields10, i64 %struct.i64), !dbg !147
  %fi14 = load i64, ptr %fi, align 8, !dbg !149
  %add = add i64 %fi14, 1, !dbg !149
  store i64 %add, ptr %fi, align 8, !dbg !149
  br label %while.cond, !dbg !149

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !150
  %call15 = call i64 @List.new(), !dbg !150
  store i64 %call15, ptr %tparams, align 8, !dbg !150
    #dbg_declare(ptr %tparams, !119, !DIExpression(), !151)
  %d16 = load i64, ptr %d, align 8, !dbg !152
  %call17 = call i64 @StructDecl.__field_get_type_params(i64 %d16), !dbg !152
  %tplist = alloca i64, align 8, !dbg !152
  store i64 %call17, ptr %tplist, align 8, !dbg !152
    #dbg_declare(ptr %tplist, !120, !DIExpression(), !153)
  %call18 = call i64 @List.len(i64 %call17), !dbg !154
  %tpcount = alloca i64, align 8, !dbg !154
  store i64 %call18, ptr %tpcount, align 8, !dbg !154
    #dbg_declare(ptr %tpcount, !121, !DIExpression(), !155)
  %ti = alloca i64, align 8, !dbg !156
  store i64 0, ptr %ti, align 8, !dbg !156
    #dbg_declare(ptr %ti, !122, !DIExpression(), !157)
  br label %while.cond19, !dbg !158

while.cond19:                                     ; preds = %while.end35, %while.end
  %ti22 = load i64, ptr %ti, align 8, !dbg !158
  %lt23 = icmp slt i64 %ti22, %call18, !dbg !158
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !158
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !158
  br i1 %cond25, label %while.body20, label %while.end21, !dbg !158

while.body20:                                     ; preds = %while.cond19
  %ti26 = load i64, ptr %ti, align 8, !dbg !159
  %idx27 = call i64 @List.__index(i64 %call17, i64 %ti26), !dbg !159
  %tp = alloca i64, align 8, !dbg !159
  store i64 %idx27, ptr %tp, align 8, !dbg !159
    #dbg_declare(ptr %tp, !123, !DIExpression(), !160)
  %tparams28 = load i64, ptr %tparams, align 8, !dbg !159
  %call29 = call i64 @TypeParam.__field_get_name(i64 %idx27), !dbg !159
  %call30 = call i64 @List.push(i64 %tparams28, i64 %call29), !dbg !159
  %call31 = call i64 @TypeParam.__field_get_bounds(i64 %idx27), !dbg !161
  %tp_bounds = alloca i64, align 8, !dbg !161
  store i64 %call31, ptr %tp_bounds, align 8, !dbg !161
    #dbg_declare(ptr %tp_bounds, !124, !DIExpression(), !162)
  %call32 = call i64 @List.len(i64 %call31), !dbg !163
  %bcount = alloca i64, align 8, !dbg !163
  store i64 %call32, ptr %bcount, align 8, !dbg !163
    #dbg_declare(ptr %bcount, !125, !DIExpression(), !164)
  %bi = alloca i64, align 8, !dbg !165
  store i64 0, ptr %bi, align 8, !dbg !165
    #dbg_declare(ptr %bi, !126, !DIExpression(), !166)
  br label %while.cond33, !dbg !167

while.end21:                                      ; preds = %while.cond19
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !168
  %d66 = load i64, ptr %d, align 8, !dbg !168
  %xm.ptr = inttoptr i64 %d66 to ptr, !dbg !168
  %fget = call i64 @StructDecl.__field_get_name(ptr %xm.ptr), !dbg !168
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !168
  store i64 %fget, ptr %field67, align 8, !dbg !168
  %fields68 = load i64, ptr %fields, align 8, !dbg !168
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !168
  store i64 %fields68, ptr %field69, align 8, !dbg !168
  %tparams70 = load i64, ptr %tparams, align 8, !dbg !168
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !168
  store i64 %tparams70, ptr %field71, align 8, !dbg !168
  %struct.i6472 = ptrtoint ptr %struct65 to i64, !dbg !168
  %enum.ptr = call ptr @Type.Struct(i64 %struct.i6472), !dbg !168
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !168
  %st = alloca i64, align 8, !dbg !168
  store i64 %enum.i64, ptr %st, align 8, !dbg !168
    #dbg_declare(ptr %st, !131, !DIExpression(), !169)
  %self73 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !168
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !168
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !168
  %types = load i64, ptr %field76, align 8, !dbg !168
  %d77 = load i64, ptr %d, align 8, !dbg !168
  %xm.ptr78 = inttoptr i64 %d77 to ptr, !dbg !168
  %fget79 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr78), !dbg !168
  %call80 = call i64 @Map.set(i64 %types, i64 %fget79, i64 %enum.i64), !dbg !168
  ret void, !dbg !168

while.cond33:                                     ; preds = %merge, %while.body20
  %bi36 = load i64, ptr %bi, align 8, !dbg !167
  %lt37 = icmp slt i64 %bi36, %call32, !dbg !167
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !167
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !167
  br i1 %cond39, label %while.body34, label %while.end35, !dbg !167

while.body34:                                     ; preds = %while.cond33
  %bi40 = load i64, ptr %bi, align 8, !dbg !170
  %idx41 = call i64 @List.__index(i64 %call31, i64 %bi40), !dbg !170
  %bound = alloca i64, align 8, !dbg !170
  store i64 %idx41, ptr %bound, align 8, !dbg !170
    #dbg_declare(ptr %bound, !127, !DIExpression(), !171)
  %self42 = load ptr, ptr %self, align 8, !dbg !172
  %v.i6443 = ptrtoint ptr %self42 to i64, !dbg !172
  %call44 = call i64 @Checker.resolve_bound_name(i64 %v.i6443, i64 %idx41), !dbg !172
  %bname = alloca i64, align 8, !dbg !172
  store i64 %call44, ptr %bname, align 8, !dbg !172
    #dbg_declare(ptr %bname, !128, !DIExpression(), !173)
  %streq = call i64 @str_eq(i64 %call44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !172
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !172
  %strne = zext i1 %strne.cmp to i64, !dbg !172
  %cond45 = trunc i64 %strne to i1, !dbg !172
  br i1 %cond45, label %then, label %else, !dbg !172

while.end35:                                      ; preds = %while.cond33
  %ti63 = load i64, ptr %ti, align 8, !dbg !174
  %add64 = add i64 %ti63, 1, !dbg !174
  store i64 %add64, ptr %ti, align 8, !dbg !174
  br label %while.cond19, !dbg !174

then:                                             ; preds = %while.body34
  %self46 = load ptr, ptr %self, align 8, !dbg !175
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i6447 to ptr, !dbg !175
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !175
  %traits = load i64, ptr %field48, align 8, !dbg !175
  %call49 = call i64 @Map.get(i64 %traits, i64 %call44), !dbg !175
  %found = alloca i64, align 8, !dbg !175
  store i64 %call49, ptr %found, align 8, !dbg !175
    #dbg_declare(ptr %found, !129, !DIExpression(), !176)
  %match.res = alloca i64, align 8, !dbg !175
  store i64 0, ptr %match.res, align 8, !dbg !175
  %tag = and i64 %call49, 255, !dbg !175
  %tag.val = call i64 @Option.Some(), !dbg !175
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !175
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !175

else:                                             ; preds = %while.body34
  br label %merge, !dbg !177

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !177
  %bi61 = load i64, ptr %bi, align 8, !dbg !178
  %add62 = add i64 %bi61, 1, !dbg !178
  store i64 %add62, ptr %bi, align 8, !dbg !178
  br label %while.cond33, !dbg !178

match.end:                                        ; preds = %match.arm50, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !177
  br label %merge, !dbg !177

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call49, 8, !dbg !175
  br label %match.end, !dbg !175

match.next:                                       ; preds = %then
  %tag.val51 = call i64 @Option.None(), !dbg !175
  %match.cmp52 = icmp eq i64 %tag, %tag.val51, !dbg !175
  br i1 %match.cmp52, label %match.arm50, label %match.end, !dbg !175

match.arm50:                                      ; preds = %match.next
  %d53 = load i64, ptr %d, align 8, !dbg !177
  %call54 = call i64 @StructDecl.__field_get_pos(i64 %d53), !dbg !177
  %spos = alloca i64, align 8, !dbg !177
  store i64 %call54, ptr %spos, align 8, !dbg !177
    #dbg_declare(ptr %spos, !130, !DIExpression(), !179)
  %self55 = load ptr, ptr %self, align 8, !dbg !177
  %v.i6456 = ptrtoint ptr %self55 to i64, !dbg !177
  %istr = call ptr @__vela_i64_to_string(i64 %call44), !dbg !177
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !177
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !177
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !177
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !177
  %a.ptr = inttoptr i64 %v.i6456 to ptr, !dbg !177
  %a.ptr59 = inttoptr i64 %call54 to ptr, !dbg !177
  %a.ptr60 = inttoptr i64 %concat.i6458 to ptr, !dbg !177
  call void @Checker.error(ptr %a.ptr, ptr %a.ptr59, ptr %a.ptr60), !dbg !177
  store i64 0, ptr %match.res, align 8, !dbg !177
  br label %match.end, !dbg !177
}

declare i64 @Decl.Enum()

define void @Checker.register_enum(ptr %0, ptr %1) !dbg !180 {
entry:
  %self = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %self, align 8, !dbg !168
  %d = alloca ptr, align 8, !dbg !168
  store ptr %1, ptr %d, align 8, !dbg !168
  %variants = alloca i64, align 8, !dbg !199
  %call = call i64 @List.new(), !dbg !199
  store i64 %call, ptr %variants, align 8, !dbg !199
    #dbg_declare(ptr %variants, !182, !DIExpression(), !200)
  %d1 = load i64, ptr %d, align 8, !dbg !201
  %call2 = call i64 @EnumDecl.__field_get_variants(i64 %d1), !dbg !201
  %vlist = alloca i64, align 8, !dbg !201
  store i64 %call2, ptr %vlist, align 8, !dbg !201
    #dbg_declare(ptr %vlist, !183, !DIExpression(), !202)
  %call3 = call i64 @List.len(i64 %call2), !dbg !203
  %vcount = alloca i64, align 8, !dbg !203
  store i64 %call3, ptr %vcount, align 8, !dbg !203
    #dbg_declare(ptr %vcount, !184, !DIExpression(), !204)
  %vi = alloca i64, align 8, !dbg !205
  store i64 0, ptr %vi, align 8, !dbg !205
    #dbg_declare(ptr %vi, !185, !DIExpression(), !206)
  br label %while.cond, !dbg !207

while.cond:                                       ; preds = %while.end11, %entry
  %vi4 = load i64, ptr %vi, align 8, !dbg !207
  %lt = icmp slt i64 %vi4, %call3, !dbg !207
  %lt.i64 = zext i1 %lt to i64, !dbg !207
  %cond = trunc i64 %lt.i64 to i1, !dbg !207
  br i1 %cond, label %while.body, label %while.end, !dbg !207

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !208
  %idx = call i64 @List.__index(i64 %call2, i64 %vi5), !dbg !208
  %v = alloca i64, align 8, !dbg !208
  store i64 %idx, ptr %v, align 8, !dbg !208
    #dbg_declare(ptr %v, !186, !DIExpression(), !209)
  %vtypes = alloca i64, align 8, !dbg !210
  %call6 = call i64 @List.new(), !dbg !210
  store i64 %call6, ptr %vtypes, align 8, !dbg !210
    #dbg_declare(ptr %vtypes, !187, !DIExpression(), !211)
  %call7 = call i64 @VariantDecl.__field_get_types(i64 %idx), !dbg !212
  %vtlist = alloca i64, align 8, !dbg !212
  store i64 %call7, ptr %vtlist, align 8, !dbg !212
    #dbg_declare(ptr %vtlist, !188, !DIExpression(), !213)
  %call8 = call i64 @List.len(i64 %call7), !dbg !214
  %vtcount = alloca i64, align 8, !dbg !214
  store i64 %call8, ptr %vtcount, align 8, !dbg !214
    #dbg_declare(ptr %vtcount, !189, !DIExpression(), !215)
  %vti = alloca i64, align 8, !dbg !216
  store i64 0, ptr %vti, align 8, !dbg !216
    #dbg_declare(ptr %vti, !190, !DIExpression(), !217)
  br label %while.cond9, !dbg !218

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !219
  %call30 = call i64 @List.new(), !dbg !219
  store i64 %call30, ptr %tparams, align 8, !dbg !219
    #dbg_declare(ptr %tparams, !193, !DIExpression(), !220)
  %d31 = load i64, ptr %d, align 8, !dbg !221
  %call32 = call i64 @EnumDecl.__field_get_type_params(i64 %d31), !dbg !221
  %tplist = alloca i64, align 8, !dbg !221
  store i64 %call32, ptr %tplist, align 8, !dbg !221
    #dbg_declare(ptr %tplist, !194, !DIExpression(), !222)
  %call33 = call i64 @List.len(i64 %call32), !dbg !223
  %tpcount = alloca i64, align 8, !dbg !223
  store i64 %call33, ptr %tpcount, align 8, !dbg !223
    #dbg_declare(ptr %tpcount, !195, !DIExpression(), !224)
  %ti = alloca i64, align 8, !dbg !225
  store i64 0, ptr %ti, align 8, !dbg !225
    #dbg_declare(ptr %ti, !196, !DIExpression(), !226)
  br label %while.cond34, !dbg !227

while.cond9:                                      ; preds = %while.body10, %while.body
  %vti12 = load i64, ptr %vti, align 8, !dbg !218
  %lt13 = icmp slt i64 %vti12, %call8, !dbg !218
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !218
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !218
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !218

while.body10:                                     ; preds = %while.cond9
  %vti16 = load i64, ptr %vti, align 8, !dbg !228
  %idx17 = call i64 @List.__index(i64 %call7, i64 %vti16), !dbg !228
  %t = alloca i64, align 8, !dbg !228
  store i64 %idx17, ptr %t, align 8, !dbg !228
    #dbg_declare(ptr %t, !191, !DIExpression(), !229)
  %vtypes18 = load i64, ptr %vtypes, align 8, !dbg !228
  %self19 = load ptr, ptr %self, align 8, !dbg !228
  %v.i64 = ptrtoint ptr %self19 to i64, !dbg !228
  %call20 = call i64 @Checker.resolve_type(i64 %v.i64, i64 %idx17), !dbg !228
  %call21 = call i64 @List.push(i64 %vtypes18, i64 %call20), !dbg !228
  %vti22 = load i64, ptr %vti, align 8, !dbg !230
  %add = add i64 %vti22, 1, !dbg !230
  store i64 %add, ptr %vti, align 8, !dbg !230
  br label %while.cond9, !dbg !230

while.end11:                                      ; preds = %while.cond9
  %call23 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !231
  %vname = alloca i64, align 8, !dbg !231
  store i64 %call23, ptr %vname, align 8, !dbg !231
    #dbg_declare(ptr %vname, !192, !DIExpression(), !232)
  %variants24 = load i64, ptr %variants, align 8, !dbg !231
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !231
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !231
  store i64 %call23, ptr %field, align 8, !dbg !231
  %vtypes25 = load i64, ptr %vtypes, align 8, !dbg !231
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !231
  store i64 %vtypes25, ptr %field26, align 8, !dbg !231
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !231
  %call27 = call i64 @List.push(i64 %variants24, i64 %struct.i64), !dbg !231
  %vi28 = load i64, ptr %vi, align 8, !dbg !233
  %add29 = add i64 %vi28, 1, !dbg !233
  store i64 %add29, ptr %vi, align 8, !dbg !233
  br label %while.cond, !dbg !233

while.cond34:                                     ; preds = %while.body35, %while.end
  %ti37 = load i64, ptr %ti, align 8, !dbg !227
  %lt38 = icmp slt i64 %ti37, %call33, !dbg !227
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !227
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !227
  br i1 %cond40, label %while.body35, label %while.end36, !dbg !227

while.body35:                                     ; preds = %while.cond34
  %ti41 = load i64, ptr %ti, align 8, !dbg !234
  %idx42 = call i64 @List.__index(i64 %call32, i64 %ti41), !dbg !234
  %tp = alloca i64, align 8, !dbg !234
  store i64 %idx42, ptr %tp, align 8, !dbg !234
    #dbg_declare(ptr %tp, !197, !DIExpression(), !235)
  %tparams43 = load i64, ptr %tparams, align 8, !dbg !234
  %call44 = call i64 @TypeParam.__field_get_name(i64 %idx42), !dbg !234
  %call45 = call i64 @List.push(i64 %tparams43, i64 %call44), !dbg !234
  %ti46 = load i64, ptr %ti, align 8, !dbg !236
  %add47 = add i64 %ti46, 1, !dbg !236
  store i64 %add47, ptr %ti, align 8, !dbg !236
  br label %while.cond34, !dbg !236

while.end36:                                      ; preds = %while.cond34
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %d49 = load i64, ptr %d, align 8, !dbg !237
  %xm.ptr = inttoptr i64 %d49 to ptr, !dbg !237
  %fget = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr), !dbg !237
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !237
  store i64 %fget, ptr %field50, align 8, !dbg !237
  %variants51 = load i64, ptr %variants, align 8, !dbg !237
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !237
  store i64 %variants51, ptr %field52, align 8, !dbg !237
  %tparams53 = load i64, ptr %tparams, align 8, !dbg !237
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !237
  store i64 %tparams53, ptr %field54, align 8, !dbg !237
  %struct.i6455 = ptrtoint ptr %struct48 to i64, !dbg !237
  %enum.ptr = call ptr @Type.Enum(i64 %struct.i6455), !dbg !237
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !237
  %et = alloca i64, align 8, !dbg !237
  store i64 %enum.i64, ptr %et, align 8, !dbg !237
    #dbg_declare(ptr %et, !198, !DIExpression(), !238)
  %self56 = load ptr, ptr %self, align 8, !dbg !237
  %v.i6457 = ptrtoint ptr %self56 to i64, !dbg !237
  %s.ptr = inttoptr i64 %v.i6457 to ptr, !dbg !237
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !237
  %types = load i64, ptr %field58, align 8, !dbg !237
  %d59 = load i64, ptr %d, align 8, !dbg !237
  %xm.ptr60 = inttoptr i64 %d59 to ptr, !dbg !237
  %fget61 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr60), !dbg !237
  %call62 = call i64 @Map.set(i64 %types, i64 %fget61, i64 %enum.i64), !dbg !237
  ret void, !dbg !237
}

declare i64 @Decl.Fn()

define void @Checker.register_func(ptr %0, ptr %1) !dbg !239 {
entry:
  %self = alloca ptr, align 8, !dbg !237
  store ptr %0, ptr %self, align 8, !dbg !237
  %d = alloca ptr, align 8, !dbg !237
  store ptr %1, ptr %d, align 8, !dbg !237
  %tparams = alloca i64, align 8, !dbg !266
  %call = call i64 @List.new(), !dbg !266
  store i64 %call, ptr %tparams, align 8, !dbg !266
    #dbg_declare(ptr %tparams, !241, !DIExpression(), !267)
  %d1 = load i64, ptr %d, align 8, !dbg !268
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !268
  %fget = call i64 @FnDecl.__field_get_type_params(ptr %xm.ptr), !dbg !268
  %tplist = alloca i64, align 8, !dbg !268
  store i64 %fget, ptr %tplist, align 8, !dbg !268
    #dbg_declare(ptr %tplist, !242, !DIExpression(), !269)
  %call2 = call i64 @List.len(i64 %fget), !dbg !270
  %tpcount = alloca i64, align 8, !dbg !270
  store i64 %call2, ptr %tpcount, align 8, !dbg !270
    #dbg_declare(ptr %tpcount, !243, !DIExpression(), !271)
  %ti = alloca i64, align 8, !dbg !272
  store i64 0, ptr %ti, align 8, !dbg !272
    #dbg_declare(ptr %ti, !244, !DIExpression(), !273)
  br label %while.cond, !dbg !274

while.cond:                                       ; preds = %while.end17, %entry
  %ti3 = load i64, ptr %ti, align 8, !dbg !274
  %lt = icmp slt i64 %ti3, %call2, !dbg !274
  %lt.i64 = zext i1 %lt to i64, !dbg !274
  %cond = trunc i64 %lt.i64 to i1, !dbg !274
  br i1 %cond, label %while.body, label %while.end, !dbg !274

while.body:                                       ; preds = %while.cond
  %ti4 = load i64, ptr %ti, align 8, !dbg !275
  %idx = call i64 @List.__index(i64 %fget, i64 %ti4), !dbg !275
  %tp = alloca i64, align 8, !dbg !275
  store i64 %idx, ptr %tp, align 8, !dbg !275
    #dbg_declare(ptr %tp, !245, !DIExpression(), !276)
  %call5 = call i64 @TypeParam.__field_get_name(i64 %idx), !dbg !277
  %tp_name = alloca i64, align 8, !dbg !277
  store i64 %call5, ptr %tp_name, align 8, !dbg !277
    #dbg_declare(ptr %tp_name, !246, !DIExpression(), !278)
  %tparams6 = load i64, ptr %tparams, align 8, !dbg !277
  %call7 = call i64 @List.push(i64 %tparams6, i64 %call5), !dbg !277
  %self8 = load ptr, ptr %self, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %self8 to i64, !dbg !277
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !277
  %types = load i64, ptr %field, align 8, !dbg !277
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !277
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !277
  store i64 %call5, ptr %field9, align 8, !dbg !277
  %call10 = call i64 @List.new(), !dbg !277
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !277
  store i64 %call10, ptr %field11, align 8, !dbg !277
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !277
  %enum.ptr = call ptr @Type.TypeParam(i64 %struct.i64), !dbg !277
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !277
  %call12 = call i64 @Map.set(i64 %types, i64 %call5, i64 %enum.i64), !dbg !277
  %call13 = call i64 @TypeParam.__field_get_bounds(i64 %idx), !dbg !279
  %tp_bounds = alloca i64, align 8, !dbg !279
  store i64 %call13, ptr %tp_bounds, align 8, !dbg !279
    #dbg_declare(ptr %tp_bounds, !247, !DIExpression(), !280)
  %call14 = call i64 @List.len(i64 %call13), !dbg !281
  %bcount = alloca i64, align 8, !dbg !281
  store i64 %call14, ptr %bcount, align 8, !dbg !281
    #dbg_declare(ptr %bcount, !248, !DIExpression(), !282)
  %bi = alloca i64, align 8, !dbg !283
  store i64 0, ptr %bi, align 8, !dbg !283
    #dbg_declare(ptr %bi, !249, !DIExpression(), !284)
  br label %while.cond15, !dbg !285

while.end:                                        ; preds = %while.cond
  %params = alloca i64, align 8, !dbg !286
  %call45 = call i64 @List.new(), !dbg !286
  store i64 %call45, ptr %params, align 8, !dbg !286
    #dbg_declare(ptr %params, !252, !DIExpression(), !287)
  %d46 = load i64, ptr %d, align 8, !dbg !288
  %xm.ptr47 = inttoptr i64 %d46 to ptr, !dbg !288
  %fget48 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr47), !dbg !288
  %plist = alloca i64, align 8, !dbg !288
  store i64 %fget48, ptr %plist, align 8, !dbg !288
    #dbg_declare(ptr %plist, !253, !DIExpression(), !289)
  %call49 = call i64 @List.len(i64 %fget48), !dbg !290
  %pcount = alloca i64, align 8, !dbg !290
  store i64 %call49, ptr %pcount, align 8, !dbg !290
    #dbg_declare(ptr %pcount, !254, !DIExpression(), !291)
  %pi = alloca i64, align 8, !dbg !292
  store i64 0, ptr %pi, align 8, !dbg !292
    #dbg_declare(ptr %pi, !255, !DIExpression(), !293)
  br label %while.cond50, !dbg !294

while.cond15:                                     ; preds = %merge, %while.body
  %bi18 = load i64, ptr %bi, align 8, !dbg !285
  %lt19 = icmp slt i64 %bi18, %call14, !dbg !285
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !285
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !285
  br i1 %cond21, label %while.body16, label %while.end17, !dbg !285

while.body16:                                     ; preds = %while.cond15
  %bi22 = load i64, ptr %bi, align 8, !dbg !295
  %idx23 = call i64 @List.__index(i64 %call13, i64 %bi22), !dbg !295
  %bound = alloca i64, align 8, !dbg !295
  store i64 %idx23, ptr %bound, align 8, !dbg !295
    #dbg_declare(ptr %bound, !250, !DIExpression(), !296)
  %self24 = load ptr, ptr %self, align 8, !dbg !297
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !297
  %call26 = call i64 @Checker.resolve_bound_name(i64 %v.i6425, i64 %idx23), !dbg !297
  %bname = alloca i64, align 8, !dbg !297
  store i64 %call26, ptr %bname, align 8, !dbg !297
    #dbg_declare(ptr %bname, !251, !DIExpression(), !298)
  %streq = call i64 @str_eq(i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !297
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !297
  %strne = zext i1 %strne.cmp to i64, !dbg !297
  %cond27 = trunc i64 %strne to i1, !dbg !297
  br i1 %cond27, label %then, label %else, !dbg !297

while.end17:                                      ; preds = %while.cond15
  %ti43 = load i64, ptr %ti, align 8, !dbg !299
  %add44 = add i64 %ti43, 1, !dbg !299
  store i64 %add44, ptr %ti, align 8, !dbg !299
  br label %while.cond, !dbg !299

then:                                             ; preds = %while.body16
  %self28 = load ptr, ptr %self, align 8, !dbg !297
  %v.i6429 = ptrtoint ptr %self28 to i64, !dbg !297
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !297
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 7, !dbg !297
  %func_bounds = load i64, ptr %field31, align 8, !dbg !297
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !297
  %d33 = load i64, ptr %d, align 8, !dbg !297
  %xm.ptr34 = inttoptr i64 %d33 to ptr, !dbg !297
  %fget35 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr34), !dbg !297
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !297
  store i64 %fget35, ptr %field36, align 8, !dbg !297
  %ti37 = load i64, ptr %ti, align 8, !dbg !297
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !297
  store i64 %ti37, ptr %field38, align 8, !dbg !297
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !297
  store i64 %call26, ptr %field39, align 8, !dbg !297
  %struct.i6440 = ptrtoint ptr %struct32 to i64, !dbg !297
  %call41 = call i64 @List.push(i64 %func_bounds, i64 %struct.i6440), !dbg !297
  br label %merge, !dbg !297

else:                                             ; preds = %while.body16
  br label %merge, !dbg !297

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call41, %then ], [ 0, %else ], !dbg !297
  %bi42 = load i64, ptr %bi, align 8, !dbg !300
  %add = add i64 %bi42, 1, !dbg !300
  store i64 %add, ptr %bi, align 8, !dbg !300
  br label %while.cond15, !dbg !300

while.cond50:                                     ; preds = %while.body51, %while.end
  %pi53 = load i64, ptr %pi, align 8, !dbg !294
  %lt54 = icmp slt i64 %pi53, %call49, !dbg !294
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !294
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !294
  br i1 %cond56, label %while.body51, label %while.end52, !dbg !294

while.body51:                                     ; preds = %while.cond50
  %pi57 = load i64, ptr %pi, align 8, !dbg !301
  %idx58 = call i64 @List.__index(i64 %fget48, i64 %pi57), !dbg !301
  %p = alloca i64, align 8, !dbg !301
  store i64 %idx58, ptr %p, align 8, !dbg !301
    #dbg_declare(ptr %p, !256, !DIExpression(), !302)
  %call59 = call i64 @Param.__field_get_type_expr(i64 %idx58), !dbg !303
  %pte = alloca i64, align 8, !dbg !303
  store i64 %call59, ptr %pte, align 8, !dbg !303
    #dbg_declare(ptr %pte, !257, !DIExpression(), !304)
  %params60 = load i64, ptr %params, align 8, !dbg !303
  %self61 = load ptr, ptr %self, align 8, !dbg !303
  %v.i6462 = ptrtoint ptr %self61 to i64, !dbg !303
  %call63 = call i64 @Checker.resolve_type(i64 %v.i6462, i64 %call59), !dbg !303
  %call64 = call i64 @List.push(i64 %params60, i64 %call63), !dbg !303
  %pi65 = load i64, ptr %pi, align 8, !dbg !305
  %add66 = add i64 %pi65, 1, !dbg !305
  store i64 %add66, ptr %pi, align 8, !dbg !305
  br label %while.cond50, !dbg !305

while.end52:                                      ; preds = %while.cond50
  %ret = alloca i64, align 8, !dbg !306
  %call67 = call i64 @mk_void(), !dbg !306
  store i64 %call67, ptr %ret, align 8, !dbg !306
    #dbg_declare(ptr %ret, !258, !DIExpression(), !307)
  %d68 = load i64, ptr %d, align 8, !dbg !306
  %xm.ptr69 = inttoptr i64 %d68 to ptr, !dbg !306
  %fget70 = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr69), !dbg !306
  %match.res = alloca i64, align 8, !dbg !306
  store i64 0, ptr %match.res, align 8, !dbg !306
  %tag = and i64 %fget70, 255, !dbg !306
  %tag.val = call i64 @Option.Some(), !dbg !306
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !306
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !306

match.end:                                        ; preds = %match.arm81, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !308
  %effects = alloca i64, align 8, !dbg !309
  %call92 = call i64 @List.new(), !dbg !309
  store i64 %call92, ptr %effects, align 8, !dbg !309
    #dbg_declare(ptr %effects, !259, !DIExpression(), !310)
  %d93 = load i64, ptr %d, align 8, !dbg !309
  %xm.ptr94 = inttoptr i64 %d93 to ptr, !dbg !309
  %fget95 = call i64 @FnDecl.__field_get_effect(ptr %xm.ptr94), !dbg !309
  %match.res96 = alloca i64, align 8, !dbg !309
  store i64 0, ptr %match.res96, align 8, !dbg !309
  %tag97 = and i64 %fget95, 255, !dbg !309
  %tag.val100 = call i64 @Option.Some(), !dbg !309
  %match.cmp101 = icmp eq i64 %tag97, %tag.val100, !dbg !309
  br i1 %match.cmp101, label %match.arm99, label %match.next102, !dbg !309

match.arm:                                        ; preds = %while.end52
  %payload = ashr i64 %fget70, 8, !dbg !306
  %self71 = load ptr, ptr %self, align 8, !dbg !308
  %v.i6472 = ptrtoint ptr %self71 to i64, !dbg !308
  %call73 = call i64 @Checker.resolve_type(i64 %v.i6472, i64 %payload), !dbg !308
  store i64 %call73, ptr %ret, align 8, !dbg !308
  %self74 = load ptr, ptr %self, align 8, !dbg !308
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !308
  %d76 = load i64, ptr %d, align 8, !dbg !308
  %xm.ptr77 = inttoptr i64 %d76 to ptr, !dbg !308
  %fget78 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr77), !dbg !308
  %a.ptr = inttoptr i64 %v.i6475 to ptr, !dbg !308
  %a.ptr79 = inttoptr i64 %fget78 to ptr, !dbg !308
  %a.ptr80 = inttoptr i64 %payload to ptr, !dbg !308
  call void @Checker.classify_ret_kind(ptr %a.ptr, ptr %a.ptr79, ptr %a.ptr80), !dbg !308
  store i64 0, ptr %match.res, align 8, !dbg !308
  br label %match.end, !dbg !308

match.next:                                       ; preds = %while.end52
  %tag.val82 = call i64 @Option.None(), !dbg !308
  %match.cmp83 = icmp eq i64 %tag, %tag.val82, !dbg !308
  br i1 %match.cmp83, label %match.arm81, label %match.end, !dbg !308

match.arm81:                                      ; preds = %match.next
  %self84 = load ptr, ptr %self, align 8, !dbg !308
  %v.i6485 = ptrtoint ptr %self84 to i64, !dbg !308
  %s.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !308
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 16, !dbg !308
  %func_ret_kinds = load i64, ptr %field87, align 8, !dbg !308
  %d88 = load i64, ptr %d, align 8, !dbg !308
  %xm.ptr89 = inttoptr i64 %d88 to ptr, !dbg !308
  %fget90 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr89), !dbg !308
  %call91 = call i64 @Map.set(i64 %func_ret_kinds, i64 %fget90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !308
  store i64 %call91, ptr %match.res, align 8, !dbg !308
  br label %match.end, !dbg !308

match.end98:                                      ; preds = %match.arm106, %match.next102, %match.arm99
  %match.val109 = load i64, ptr %match.res96, align 8, !dbg !309
  %d110 = load i64, ptr %d, align 8, !dbg !311
  %call111 = call i64 @FnDecl.__field_get_annotations(i64 %d110), !dbg !311
  %ann_list = alloca i64, align 8, !dbg !311
  store i64 %call111, ptr %ann_list, align 8, !dbg !311
    #dbg_declare(ptr %ann_list, !260, !DIExpression(), !312)
  %call112 = call i64 @List.len(i64 %call111), !dbg !313
  %ann_count = alloca i64, align 8, !dbg !313
  store i64 %call112, ptr %ann_count, align 8, !dbg !313
    #dbg_declare(ptr %ann_count, !261, !DIExpression(), !314)
  %ai = alloca i64, align 8, !dbg !315
  store i64 0, ptr %ai, align 8, !dbg !315
    #dbg_declare(ptr %ai, !262, !DIExpression(), !316)
  br label %while.cond113, !dbg !317

match.arm99:                                      ; preds = %match.end
  %payload103 = ashr i64 %fget95, 8, !dbg !309
  %effects104 = load i64, ptr %effects, align 8, !dbg !309
  %call105 = call i64 @List.push(i64 %effects104, i64 %payload103), !dbg !309
  store i64 %call105, ptr %match.res96, align 8, !dbg !309
  br label %match.end98, !dbg !309

match.next102:                                    ; preds = %match.end
  %tag.val107 = call i64 @Option.None(), !dbg !309
  %match.cmp108 = icmp eq i64 %tag97, %tag.val107, !dbg !309
  br i1 %match.cmp108, label %match.arm106, label %match.end98, !dbg !309

match.arm106:                                     ; preds = %match.next102
  br label %match.end98, !dbg !309

while.cond113:                                    ; preds = %merge141, %match.end98
  %ai116 = load i64, ptr %ai, align 8, !dbg !317
  %lt117 = icmp slt i64 %ai116, %call112, !dbg !317
  %lt.i64118 = zext i1 %lt117 to i64, !dbg !317
  %cond119 = trunc i64 %lt.i64118 to i1, !dbg !317
  br i1 %cond119, label %while.body114, label %while.end115, !dbg !317

while.body114:                                    ; preds = %while.cond113
  %ai120 = load i64, ptr %ai, align 8, !dbg !318
  %idx121 = call i64 @List.__index(i64 %call111, i64 %ai120), !dbg !318
  %ann = alloca i64, align 8, !dbg !318
  store i64 %idx121, ptr %ann, align 8, !dbg !318
    #dbg_declare(ptr %ann, !263, !DIExpression(), !319)
  %call122 = call i64 @str_eq(i64 %idx121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !318
  %cond123 = trunc i64 %call122 to i1, !dbg !318
  br i1 %cond123, label %then124, label %else125, !dbg !318

while.end115:                                     ; preds = %while.cond113
  %struct153 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !320
  %d154 = load i64, ptr %d, align 8, !dbg !320
  %xm.ptr155 = inttoptr i64 %d154 to ptr, !dbg !320
  %fget156 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr155), !dbg !320
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct153, i32 0, i32 0, !dbg !320
  store i64 %fget156, ptr %field157, align 8, !dbg !320
  %params158 = load i64, ptr %params, align 8, !dbg !320
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct153, i32 0, i32 1, !dbg !320
  store i64 %params158, ptr %field159, align 8, !dbg !320
  %ret160 = load i64, ptr %ret, align 8, !dbg !320
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct153, i32 0, i32 2, !dbg !320
  store i64 %ret160, ptr %field161, align 8, !dbg !320
  %tparams162 = load i64, ptr %tparams, align 8, !dbg !320
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct153, i32 0, i32 3, !dbg !320
  store i64 %tparams162, ptr %field163, align 8, !dbg !320
  %effects164 = load i64, ptr %effects, align 8, !dbg !320
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct153, i32 0, i32 4, !dbg !320
  store i64 %effects164, ptr %field165, align 8, !dbg !320
  %struct.i64166 = ptrtoint ptr %struct153 to i64, !dbg !320
  %fi = alloca i64, align 8, !dbg !320
  store i64 %struct.i64166, ptr %fi, align 8, !dbg !320
    #dbg_declare(ptr %fi, !264, !DIExpression(), !321)
  %self167 = load ptr, ptr %self, align 8, !dbg !320
  %v.i64168 = ptrtoint ptr %self167 to i64, !dbg !320
  %s.ptr169 = inttoptr i64 %v.i64168 to ptr, !dbg !320
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 4, !dbg !320
  %funcs = load i64, ptr %field170, align 8, !dbg !320
  %d171 = load i64, ptr %d, align 8, !dbg !320
  %xm.ptr172 = inttoptr i64 %d171 to ptr, !dbg !320
  %fget173 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr172), !dbg !320
  %call174 = call i64 @Map.set(i64 %funcs, i64 %fget173, i64 %struct.i64166), !dbg !320
  %self175 = load ptr, ptr %self, align 8, !dbg !320
  %v.i64176 = ptrtoint ptr %self175 to i64, !dbg !320
  %s.ptr177 = inttoptr i64 %v.i64176 to ptr, !dbg !320
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 2, !dbg !320
  %scope = load i64, ptr %field178, align 8, !dbg !320
  %d179 = load i64, ptr %d, align 8, !dbg !320
  %xm.ptr180 = inttoptr i64 %d179 to ptr, !dbg !320
  %fget181 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr180), !dbg !320
  %struct182 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !320
  %d183 = load i64, ptr %d, align 8, !dbg !320
  %xm.ptr184 = inttoptr i64 %d183 to ptr, !dbg !320
  %fget185 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr184), !dbg !320
  %field186 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct182, i32 0, i32 0, !dbg !320
  store i64 %fget185, ptr %field186, align 8, !dbg !320
  %enum.ptr187 = call ptr @Type.Func(i64 %struct.i64166), !dbg !320
  %enum.i64188 = ptrtoint ptr %enum.ptr187 to i64, !dbg !320
  %field189 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct182, i32 0, i32 1, !dbg !320
  store i64 %enum.i64188, ptr %field189, align 8, !dbg !320
  %field190 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct182, i32 0, i32 2, !dbg !320
  store i64 0, ptr %field190, align 8, !dbg !320
  %struct.i64191 = ptrtoint ptr %struct182 to i64, !dbg !320
  %a.ptr192 = inttoptr i64 %scope to ptr, !dbg !320
  %a.ptr193 = inttoptr i64 %fget181 to ptr, !dbg !320
  %a.ptr194 = inttoptr i64 %struct.i64191 to ptr, !dbg !320
  call void @Scope.define(ptr %a.ptr192, ptr %a.ptr193, ptr %a.ptr194), !dbg !320
  %ci = alloca i64, align 8, !dbg !322
  store i64 0, ptr %ci, align 8, !dbg !322
    #dbg_declare(ptr %ci, !265, !DIExpression(), !323)
  br label %while.cond195, !dbg !324

then124:                                          ; preds = %while.body114
  %self127 = load ptr, ptr %self, align 8, !dbg !318
  %v.i64128 = ptrtoint ptr %self127 to i64, !dbg !318
  %s.ptr129 = inttoptr i64 %v.i64128 to ptr, !dbg !318
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 16, !dbg !318
  %func_ret_kinds131 = load i64, ptr %field130, align 8, !dbg !318
  %d132 = load i64, ptr %d, align 8, !dbg !318
  %xm.ptr133 = inttoptr i64 %d132 to ptr, !dbg !318
  %fget134 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr133), !dbg !318
  %call135 = call i64 @Map.set(i64 %func_ret_kinds131, i64 %fget134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !318
  br label %merge126, !dbg !318

else125:                                          ; preds = %while.body114
  br label %merge126, !dbg !318

merge126:                                         ; preds = %else125, %then124
  %ifval136 = phi i64 [ %call135, %then124 ], [ 0, %else125 ], !dbg !318
  %call137 = call i64 @str_eq(i64 %idx121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !318
  %cond138 = trunc i64 %call137 to i1, !dbg !318
  br i1 %cond138, label %then139, label %else140, !dbg !318

then139:                                          ; preds = %merge126
  %self142 = load ptr, ptr %self, align 8, !dbg !318
  %v.i64143 = ptrtoint ptr %self142 to i64, !dbg !318
  %s.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !318
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 17, !dbg !318
  %deprecated_fns = load i64, ptr %field145, align 8, !dbg !318
  %d146 = load i64, ptr %d, align 8, !dbg !318
  %xm.ptr147 = inttoptr i64 %d146 to ptr, !dbg !318
  %fget148 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr147), !dbg !318
  %call149 = call i64 @Map.set(i64 %deprecated_fns, i64 %fget148, i64 1), !dbg !318
  br label %merge141, !dbg !318

else140:                                          ; preds = %merge126
  br label %merge141, !dbg !318

merge141:                                         ; preds = %else140, %then139
  %ifval150 = phi i64 [ %call149, %then139 ], [ 0, %else140 ], !dbg !318
  %ai151 = load i64, ptr %ai, align 8, !dbg !325
  %add152 = add i64 %ai151, 1, !dbg !325
  store i64 %add152, ptr %ai, align 8, !dbg !325
  br label %while.cond113, !dbg !325

while.cond195:                                    ; preds = %while.body196, %while.end115
  %ci198 = load i64, ptr %ci, align 8, !dbg !324
  %lt199 = icmp slt i64 %ci198, %call2, !dbg !324
  %lt.i64200 = zext i1 %lt199 to i64, !dbg !324
  %cond201 = trunc i64 %lt.i64200 to i1, !dbg !324
  br i1 %cond201, label %while.body196, label %while.end197, !dbg !324

while.body196:                                    ; preds = %while.cond195
  %self202 = load ptr, ptr %self, align 8, !dbg !324
  %v.i64203 = ptrtoint ptr %self202 to i64, !dbg !324
  %s.ptr204 = inttoptr i64 %v.i64203 to ptr, !dbg !324
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 3, !dbg !324
  %types206 = load i64, ptr %field205, align 8, !dbg !324
  %tparams207 = load i64, ptr %tparams, align 8, !dbg !324
  %ci208 = load i64, ptr %ci, align 8, !dbg !324
  %idx209 = call i64 @List.__index(i64 %tparams207, i64 %ci208), !dbg !324
  %call210 = call i64 @Map.remove(i64 %types206, i64 %idx209), !dbg !324
  %ci211 = load i64, ptr %ci, align 8, !dbg !326
  %add212 = add i64 %ci211, 1, !dbg !326
  store i64 %add212, ptr %ci, align 8, !dbg !326
  br label %while.cond195, !dbg !326

while.end197:                                     ; preds = %while.cond195
  ret void, !dbg !326
}

declare i64 @Decl.Trait()

define void @Checker.register_trait(ptr %0, ptr %1) !dbg !327 {
entry:
  %self = alloca ptr, align 8, !dbg !326
  store ptr %0, ptr %self, align 8, !dbg !326
  %d = alloca ptr, align 8, !dbg !326
  store ptr %1, ptr %d, align 8, !dbg !326
  %d1 = load i64, ptr %d, align 8, !dbg !346
  %call = call i64 @TraitDecl.__field_get_name(i64 %d1), !dbg !346
  %trait_name = alloca i64, align 8, !dbg !346
  store i64 %call, ptr %trait_name, align 8, !dbg !346
    #dbg_declare(ptr %trait_name, !329, !DIExpression(), !347)
  %methods = alloca i64, align 8, !dbg !348
  %call2 = call i64 @List.new(), !dbg !348
  store i64 %call2, ptr %methods, align 8, !dbg !348
    #dbg_declare(ptr %methods, !330, !DIExpression(), !349)
  %d3 = load i64, ptr %d, align 8, !dbg !350
  %call4 = call i64 @TraitDecl.__field_get_methods(i64 %d3), !dbg !350
  %mlist = alloca i64, align 8, !dbg !350
  store i64 %call4, ptr %mlist, align 8, !dbg !350
    #dbg_declare(ptr %mlist, !331, !DIExpression(), !351)
  %call5 = call i64 @List.len(i64 %call4), !dbg !352
  %mcount = alloca i64, align 8, !dbg !352
  store i64 %call5, ptr %mcount, align 8, !dbg !352
    #dbg_declare(ptr %mcount, !332, !DIExpression(), !353)
  %mi = alloca i64, align 8, !dbg !354
  store i64 0, ptr %mi, align 8, !dbg !354
    #dbg_declare(ptr %mi, !333, !DIExpression(), !355)
  br label %while.cond, !dbg !356

while.cond:                                       ; preds = %while.end13, %entry
  %mi6 = load i64, ptr %mi, align 8, !dbg !356
  %lt = icmp slt i64 %mi6, %call5, !dbg !356
  %lt.i64 = zext i1 %lt to i64, !dbg !356
  %cond = trunc i64 %lt.i64 to i1, !dbg !356
  br i1 %cond, label %while.body, label %while.end, !dbg !356

while.body:                                       ; preds = %while.cond
  %mi7 = load i64, ptr %mi, align 8, !dbg !357
  %idx = call i64 @List.__index(i64 %call4, i64 %mi7), !dbg !357
  %m = alloca i64, align 8, !dbg !357
  store i64 %idx, ptr %m, align 8, !dbg !357
    #dbg_declare(ptr %m, !334, !DIExpression(), !358)
  %call8 = call i64 @FnDecl.__field_get_params(i64 %idx), !dbg !359
  %mplist = alloca i64, align 8, !dbg !359
  store i64 %call8, ptr %mplist, align 8, !dbg !359
    #dbg_declare(ptr %mplist, !335, !DIExpression(), !360)
  %call9 = call i64 @List.len(i64 %call8), !dbg !361
  %mpcount = alloca i64, align 8, !dbg !361
  store i64 %call9, ptr %mpcount, align 8, !dbg !361
    #dbg_declare(ptr %mpcount, !336, !DIExpression(), !362)
  %mparams = alloca i64, align 8, !dbg !363
  %call10 = call i64 @List.new(), !dbg !363
  store i64 %call10, ptr %mparams, align 8, !dbg !363
    #dbg_declare(ptr %mparams, !337, !DIExpression(), !364)
  %mpi = alloca i64, align 8, !dbg !365
  store i64 0, ptr %mpi, align 8, !dbg !365
    #dbg_declare(ptr %mpi, !338, !DIExpression(), !366)
  br label %while.cond11, !dbg !367

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !368
  %call35 = call i64 @List.new(), !dbg !368
  store i64 %call35, ptr %tparams, align 8, !dbg !368
    #dbg_declare(ptr %tparams, !340, !DIExpression(), !369)
  %d36 = load i64, ptr %d, align 8, !dbg !370
  %call37 = call i64 @TraitDecl.__field_get_type_params(i64 %d36), !dbg !370
  %tplist = alloca i64, align 8, !dbg !370
  store i64 %call37, ptr %tplist, align 8, !dbg !370
    #dbg_declare(ptr %tplist, !341, !DIExpression(), !371)
  %call38 = call i64 @List.len(i64 %call37), !dbg !372
  %tpcount = alloca i64, align 8, !dbg !372
  store i64 %call38, ptr %tpcount, align 8, !dbg !372
    #dbg_declare(ptr %tpcount, !342, !DIExpression(), !373)
  %ti = alloca i64, align 8, !dbg !374
  store i64 0, ptr %ti, align 8, !dbg !374
    #dbg_declare(ptr %ti, !343, !DIExpression(), !375)
  br label %while.cond39, !dbg !376

while.cond11:                                     ; preds = %while.body12, %while.body
  %mpi14 = load i64, ptr %mpi, align 8, !dbg !367
  %lt15 = icmp slt i64 %mpi14, %call9, !dbg !367
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !367
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !367
  br i1 %cond17, label %while.body12, label %while.end13, !dbg !367

while.body12:                                     ; preds = %while.cond11
  %mparams18 = load i64, ptr %mparams, align 8, !dbg !367
  %call19 = call i64 @mk_void(), !dbg !367
  %call20 = call i64 @List.push(i64 %mparams18, i64 %call19), !dbg !367
  %mpi21 = load i64, ptr %mpi, align 8, !dbg !377
  %add = add i64 %mpi21, 1, !dbg !377
  store i64 %add, ptr %mpi, align 8, !dbg !377
  br label %while.cond11, !dbg !377

while.end13:                                      ; preds = %while.cond11
  %call22 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !378
  %raw_name = alloca i64, align 8, !dbg !378
  store i64 %call22, ptr %raw_name, align 8, !dbg !378
    #dbg_declare(ptr %raw_name, !339, !DIExpression(), !379)
  %methods23 = load i64, ptr %methods, align 8, !dbg !378
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !378
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !378
  store i64 %call22, ptr %field, align 8, !dbg !378
  %mparams24 = load i64, ptr %mparams, align 8, !dbg !378
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !378
  store i64 %mparams24, ptr %field25, align 8, !dbg !378
  %call26 = call i64 @mk_void(), !dbg !378
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !378
  store i64 %call26, ptr %field27, align 8, !dbg !378
  %call28 = call i64 @List.new(), !dbg !378
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !378
  store i64 %call28, ptr %field29, align 8, !dbg !378
  %call30 = call i64 @List.new(), !dbg !378
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !378
  store i64 %call30, ptr %field31, align 8, !dbg !378
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !378
  %call32 = call i64 @List.push(i64 %methods23, i64 %struct.i64), !dbg !378
  %mi33 = load i64, ptr %mi, align 8, !dbg !380
  %add34 = add i64 %mi33, 1, !dbg !380
  store i64 %add34, ptr %mi, align 8, !dbg !380
  br label %while.cond, !dbg !380

while.cond39:                                     ; preds = %while.body40, %while.end
  %ti42 = load i64, ptr %ti, align 8, !dbg !376
  %lt43 = icmp slt i64 %ti42, %call38, !dbg !376
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !376
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !376
  br i1 %cond45, label %while.body40, label %while.end41, !dbg !376

while.body40:                                     ; preds = %while.cond39
  %ti46 = load i64, ptr %ti, align 8, !dbg !381
  %idx47 = call i64 @List.__index(i64 %call37, i64 %ti46), !dbg !381
  %tp = alloca i64, align 8, !dbg !381
  store i64 %idx47, ptr %tp, align 8, !dbg !381
    #dbg_declare(ptr %tp, !344, !DIExpression(), !382)
  %tparams48 = load i64, ptr %tparams, align 8, !dbg !381
  %call49 = call i64 @TypeParam.__field_get_name(i64 %idx47), !dbg !381
  %call50 = call i64 @List.push(i64 %tparams48, i64 %call49), !dbg !381
  %ti51 = load i64, ptr %ti, align 8, !dbg !383
  %add52 = add i64 %ti51, 1, !dbg !383
  store i64 %add52, ptr %ti, align 8, !dbg !383
  br label %while.cond39, !dbg !383

while.end41:                                      ; preds = %while.cond39
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !384
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !384
  store i64 %call, ptr %field54, align 8, !dbg !384
  %methods55 = load i64, ptr %methods, align 8, !dbg !384
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !384
  store i64 %methods55, ptr %field56, align 8, !dbg !384
  %tparams57 = load i64, ptr %tparams, align 8, !dbg !384
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !384
  store i64 %tparams57, ptr %field58, align 8, !dbg !384
  %struct.i6459 = ptrtoint ptr %struct53 to i64, !dbg !384
  %ti_info = alloca i64, align 8, !dbg !384
  store i64 %struct.i6459, ptr %ti_info, align 8, !dbg !384
    #dbg_declare(ptr %ti_info, !345, !DIExpression(), !385)
  %self60 = load ptr, ptr %self, align 8, !dbg !384
  %v.i64 = ptrtoint ptr %self60 to i64, !dbg !384
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !384
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !384
  %traits = load i64, ptr %field61, align 8, !dbg !384
  %call62 = call i64 @Map.set(i64 %traits, i64 %call, i64 %struct.i6459), !dbg !384
  %self63 = load ptr, ptr %self, align 8, !dbg !384
  %v.i6464 = ptrtoint ptr %self63 to i64, !dbg !384
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !384
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 3, !dbg !384
  %types = load i64, ptr %field66, align 8, !dbg !384
  %enum.ptr = call ptr @Type.Trait(i64 %struct.i6459), !dbg !384
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !384
  %call67 = call i64 @Map.set(i64 %types, i64 %call, i64 %enum.i64), !dbg !384
  ret void, !dbg !384
}

declare i64 @Decl.TypeAlias()

define void @Checker.register_type_alias(ptr %0, ptr %1) !dbg !386 {
entry:
  %self = alloca ptr, align 8, !dbg !384
  store ptr %0, ptr %self, align 8, !dbg !384
  %d = alloca ptr, align 8, !dbg !384
  store ptr %1, ptr %d, align 8, !dbg !384
  %self1 = load ptr, ptr %self, align 8, !dbg !389
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !389
  %d2 = load i64, ptr %d, align 8, !dbg !389
  %xm.ptr = inttoptr i64 %d2 to ptr, !dbg !389
  %fget = call i64 @TypeAliasDecl.__field_get_type_expr(ptr %xm.ptr), !dbg !389
  %call = call i64 @Checker.resolve_type(i64 %v.i64, i64 %fget), !dbg !389
  %resolved = alloca i64, align 8, !dbg !389
  store i64 %call, ptr %resolved, align 8, !dbg !389
    #dbg_declare(ptr %resolved, !388, !DIExpression(), !390)
  %self3 = load ptr, ptr %self, align 8, !dbg !389
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !389
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !389
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !389
  %type_aliases = load i64, ptr %field, align 8, !dbg !389
  %d5 = load i64, ptr %d, align 8, !dbg !389
  %xm.ptr6 = inttoptr i64 %d5 to ptr, !dbg !389
  %fget7 = call i64 @TypeAliasDecl.__field_get_name(ptr %xm.ptr6), !dbg !389
  %call8 = call i64 @Map.set(i64 %type_aliases, i64 %fget7, i64 %call), !dbg !389
  %self9 = load ptr, ptr %self, align 8, !dbg !389
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !389
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !389
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !389
  %types = load i64, ptr %field12, align 8, !dbg !389
  %d13 = load i64, ptr %d, align 8, !dbg !389
  %xm.ptr14 = inttoptr i64 %d13 to ptr, !dbg !389
  %fget15 = call i64 @TypeAliasDecl.__field_get_name(ptr %xm.ptr14), !dbg !389
  %call16 = call i64 @Map.set(i64 %types, i64 %fget15, i64 %call), !dbg !389
  ret void, !dbg !389
}

declare i64 @Decl.Feature()

define void @Checker.register_feature(ptr %0, ptr %1) !dbg !391 {
entry:
  %self = alloca ptr, align 8, !dbg !389
  store ptr %0, ptr %self, align 8, !dbg !389
  %d = alloca ptr, align 8, !dbg !389
  store ptr %1, ptr %d, align 8, !dbg !389
  %d1 = load i64, ptr %d, align 8, !dbg !397
  %call = call i64 @FeatureDecl.__field_get_name(i64 %d1), !dbg !397
  %name = alloca i64, align 8, !dbg !397
  store i64 %call, ptr %name, align 8, !dbg !397
    #dbg_declare(ptr %name, !393, !DIExpression(), !398)
  %self2 = load ptr, ptr %self, align 8, !dbg !399
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !399
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !399
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !399
  %features = load i64, ptr %field, align 8, !dbg !399
  %call3 = call i64 @Map.get(i64 %features, i64 %call), !dbg !399
  %has = alloca i64, align 8, !dbg !399
  store i64 %call3, ptr %has, align 8, !dbg !399
    #dbg_declare(ptr %has, !394, !DIExpression(), !400)
  %match.res = alloca i64, align 8, !dbg !399
  store i64 0, ptr %match.res, align 8, !dbg !399
  %tag = and i64 %call3, 255, !dbg !399
  %tag.val = call i64 @Option.Some(), !dbg !399
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !399
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !399

match.end:                                        ; preds = %match.arm11, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !401
  %d14 = load i64, ptr %d, align 8, !dbg !402
  %call15 = call i64 @FeatureDecl.__field_get_default_val(i64 %d14), !dbg !402
  %default_val = alloca i64, align 8, !dbg !402
  store i64 %call15, ptr %default_val, align 8, !dbg !402
    #dbg_declare(ptr %default_val, !396, !DIExpression(), !403)
  %self16 = load ptr, ptr %self, align 8, !dbg !402
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !402
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !402
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 14, !dbg !402
  %features20 = load i64, ptr %field19, align 8, !dbg !402
  %call21 = call i64 @Map.set(i64 %features20, i64 %call, i64 %call15), !dbg !402
  ret void, !dbg !402

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call3, 8, !dbg !399
  %a.ptr = inttoptr i64 %call to ptr, !dbg !401
  %call4 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !401
  %r.i64 = ptrtoint ptr %call4 to i64, !dbg !401
  %msg = alloca i64, align 8, !dbg !401
  store i64 %r.i64, ptr %msg, align 8, !dbg !401
    #dbg_declare(ptr %msg, !395, !DIExpression(), !404)
  %self5 = load ptr, ptr %self, align 8, !dbg !401
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !401
  %call7 = call i64 @Pos.new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 0, i64 0, i64 0), !dbg !401
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !401
  %a.ptr9 = inttoptr i64 %call7 to ptr, !dbg !401
  %a.ptr10 = inttoptr i64 %r.i64 to ptr, !dbg !401
  call void @Checker.error(ptr %a.ptr8, ptr %a.ptr9, ptr %a.ptr10), !dbg !401
  store i64 0, ptr %match.res, align 8, !dbg !401
  br label %match.end, !dbg !401

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @Option.None(), !dbg !401
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !401
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !401

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !401
}

declare i64 @Checker.check_fn_decl(i64, i64)

declare i64 @Decl.Impl()

declare i64 @Checker.check_impl_decl(i64, i64)

declare i64 @Decl.Test()

declare i64 @Checker.check_test_decl(i64, i64)

declare i64 @StructDecl.__field_get_fields(i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @StructDecl.__field_get_type_params(i64)

declare i64 @TypeParam.__field_get_name(i64)

declare i64 @TypeParam.__field_get_bounds(i64)

declare i64 @Checker.resolve_bound_name(i64, i64)

declare i64 @StructDecl.__field_get_pos(i64)

declare ptr @__vela_i64_to_string(i64)

declare i64 @Type.Struct(i64)

declare i64 @StructDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_types(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_type_params(i64)

declare i64 @Type.Enum(i64)

declare i64 @EnumDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_type_params(i64)

declare i64 @Type.TypeParam(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @FnDecl.__field_get_ret_type(i64)

declare i64 @FnDecl.__field_get_effect(i64)

declare i64 @FnDecl.__field_get_annotations(i64)

declare i64 @Type.Func(i64)

declare i64 @Map.remove(i64, i64)

declare i64 @TraitDecl.__field_get_name(i64)

declare i64 @TraitDecl.__field_get_methods(i64)

declare i64 @TraitDecl.__field_get_type_params(i64)

declare i64 @TypeAliasDecl.__field_get_type_expr(i64)

declare i64 @TypeAliasDecl.__field_get_name(i64)

declare i64 @FeatureDecl.__field_get_name(i64)

declare i64 @Pos.new(i64, i64, i64, i64)

declare i64 @FeatureDecl.__field_get_default_val(i64)

define i1 @Checker.current_fn_has_effect(ptr %0, ptr %1) !dbg !405 {
entry:
  %self = alloca ptr, align 8, !dbg !402
  store ptr %0, ptr %self, align 8, !dbg !402
  %eff = alloca ptr, align 8, !dbg !402
  store ptr %1, ptr %eff, align 8, !dbg !402
  %self1 = load ptr, ptr %self, align 8, !dbg !410
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !410
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !410
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !410
  %current_fn_effects = load i64, ptr %field, align 8, !dbg !410
  %call = call i64 @List.len(i64 %current_fn_effects), !dbg !410
  %count = alloca i64, align 8, !dbg !410
  store i64 %call, ptr %count, align 8, !dbg !410
    #dbg_declare(ptr %count, !407, !DIExpression(), !411)
  %i = alloca i64, align 8, !dbg !412
  store i64 0, ptr %i, align 8, !dbg !412
    #dbg_declare(ptr %i, !408, !DIExpression(), !413)
  br label %while.cond, !dbg !414

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !414
  %lt = icmp slt i64 %i2, %call, !dbg !414
  %lt.i64 = zext i1 %lt to i64, !dbg !414
  %cond = trunc i64 %lt.i64 to i1, !dbg !414
  br i1 %cond, label %while.body, label %while.end, !dbg !414

while.body:                                       ; preds = %while.cond
  %self3 = load ptr, ptr %self, align 8, !dbg !415
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !415
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !415
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 15, !dbg !415
  %current_fn_effects7 = load i64, ptr %field6, align 8, !dbg !415
  %i8 = load i64, ptr %i, align 8, !dbg !415
  %idx = call i64 @List.__index(i64 %current_fn_effects7, i64 %i8), !dbg !415
  %e = alloca i64, align 8, !dbg !415
  store i64 %idx, ptr %e, align 8, !dbg !415
    #dbg_declare(ptr %e, !409, !DIExpression(), !416)
  %eff9 = load ptr, ptr %eff, align 8, !dbg !415
  %v.i6410 = ptrtoint ptr %eff9 to i64, !dbg !415
  %call11 = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !415
  %cond12 = trunc i64 %call11 to i1, !dbg !415
  br i1 %cond12, label %then, label %else, !dbg !415

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !417

then:                                             ; preds = %while.body
  ret i1 true, !dbg !418

else:                                             ; preds = %while.body
  br label %merge, !dbg !418

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !419
  %add = add i64 %i13, 1, !dbg !419
  store i64 %add, ptr %i, align 8, !dbg !419
  br label %while.cond, !dbg !419
}

define i1 @Checker.is_deprecated(ptr %0, ptr %1) !dbg !420 {
entry:
  %self = alloca ptr, align 8, !dbg !417
  store ptr %0, ptr %self, align 8, !dbg !417
  %name = alloca ptr, align 8, !dbg !417
  store ptr %1, ptr %name, align 8, !dbg !417
  %self1 = load ptr, ptr %self, align 8, !dbg !423
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !423
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !423
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !423
  %deprecated_fns = load i64, ptr %field, align 8, !dbg !423
  %name2 = load ptr, ptr %name, align 8, !dbg !423
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !423
  %call = call i64 @Map.get(i64 %deprecated_fns, i64 %v.i643), !dbg !423
  %found = alloca i64, align 8, !dbg !423
  store i64 %call, ptr %found, align 8, !dbg !423
    #dbg_declare(ptr %found, !422, !DIExpression(), !424)
  %match.res = alloca i64, align 8, !dbg !423
  store i64 0, ptr %match.res, align 8, !dbg !423
  %tag = and i64 %call, 255, !dbg !423
  %tag.val = call i64 @Option.Some(), !dbg !423
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !423
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !423

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !425
  %r.i1 = trunc i64 %match.val to i1, !dbg !425
  ret i1 %r.i1, !dbg !425

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !423
  ret i1 true, !dbg !426

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !426
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !426
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !426

match.arm4:                                       ; preds = %match.next
  ret i1 false, !dbg !425
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/checker.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Scope.new", linkageName: "Scope.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "symbols", scope: !2, file: !1, line: 39, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 39, column: 9, scope: !2)
!9 = !DILocation(line: 39, scope: !2)
!10 = !DILocation(line: 40, column: 9, scope: !2)
!11 = distinct !DISubprogram(name: "Scope.define", linkageName: "Scope.define", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "Scope.lookup", linkageName: "Scope.lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "found", scope: !12, file: !1, line: 48, type: !7)
!15 = !DILocation(line: 48, column: 9, scope: !12)
!16 = !DILocation(line: 48, scope: !12)
!17 = !DILocation(line: 59, column: 25, scope: !12)
!18 = !DILocation(line: 51, column: 17, scope: !12)
!19 = !DILocation(line: 56, column: 25, scope: !12)
!20 = distinct !DISubprogram(name: "Checker.new", linkageName: "Checker.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "c", scope: !20, file: !1, line: 105, type: !7)
!23 = !DILocation(line: 105, column: 9, scope: !20)
!24 = !DILocation(line: 105, scope: !20)
!25 = !DILocation(line: 126, column: 9, scope: !20)
!26 = distinct !DISubprogram(name: "Checker.define_builtins", linkageName: "Checker.define_builtins", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = distinct !DISubprogram(name: "Checker.register_core_trait", linkageName: "Checker.register_core_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30, !31}
!29 = !DILocalVariable(name: "methods", scope: !27, file: !1, line: 158, type: !7)
!30 = !DILocalVariable(name: "tparams", scope: !27, file: !1, line: 159, type: !7)
!31 = !DILocalVariable(name: "ti", scope: !27, file: !1, line: 160, type: !7)
!32 = !DILocation(line: 158, column: 9, scope: !27)
!33 = !DILocation(line: 158, scope: !27)
!34 = !DILocation(line: 159, column: 9, scope: !27)
!35 = !DILocation(line: 159, scope: !27)
!36 = !DILocation(line: 160, column: 9, scope: !27)
!37 = !DILocation(line: 160, scope: !27)
!38 = distinct !DISubprogram(name: "Checker.get_errors", linkageName: "Checker.get_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 166, column: 9, scope: !38)
!40 = distinct !DISubprogram(name: "Checker.error", linkageName: "Checker.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = distinct !DISubprogram(name: "Checker.warning", linkageName: "Checker.warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = distinct !DISubprogram(name: "Checker.get_warnings", linkageName: "Checker.get_warnings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 178, column: 9, scope: !42)
!44 = distinct !DISubprogram(name: "Checker.get_ret_kind", linkageName: "Checker.get_ret_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "found", scope: !44, file: !1, line: 183, type: !7)
!47 = !DILocation(line: 183, column: 9, scope: !44)
!48 = !DILocation(line: 183, scope: !44)
!49 = !DILocation(line: 186, column: 30, scope: !44)
!50 = !DILocation(line: 185, column: 33, scope: !44)
!51 = distinct !DISubprogram(name: "Checker.is_secret_type_name", linkageName: "Checker.is_secret_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 192, column: 9, scope: !51)
!53 = distinct !DISubprogram(name: "Checker.classify_ret_kind", linkageName: "Checker.classify_ret_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56}
!55 = !DILocalVariable(name: "gname", scope: !53, file: !1, line: 199, type: !7)
!56 = !DILocalVariable(name: "nname", scope: !53, file: !1, line: 210, type: !7)
!57 = !DILocation(line: 213, column: 21, scope: !53)
!58 = !DILocation(line: 199, column: 17, scope: !53)
!59 = !DILocation(line: 199, scope: !53)
!60 = !DILocation(line: 206, column: 21, scope: !53)
!61 = !DILocation(line: 202, column: 21, scope: !53)
!62 = !DILocation(line: 210, column: 17, scope: !53)
!63 = !DILocation(line: 210, scope: !53)
!64 = distinct !DISubprogram(name: "Checker.implements_trait", linkageName: "Checker.implements_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70}
!66 = !DILocalVariable(name: "count", scope: !64, file: !1, line: 222, type: !7)
!67 = !DILocalVariable(name: "i", scope: !64, file: !1, line: 223, type: !7)
!68 = !DILocalVariable(name: "rec", scope: !64, file: !1, line: 225, type: !7)
!69 = !DILocalVariable(name: "rec_type", scope: !64, file: !1, line: 226, type: !7)
!70 = !DILocalVariable(name: "rec_trait", scope: !64, file: !1, line: 228, type: !7)
!71 = !DILocation(line: 222, column: 9, scope: !64)
!72 = !DILocation(line: 222, scope: !64)
!73 = !DILocation(line: 223, column: 9, scope: !64)
!74 = !DILocation(line: 223, scope: !64)
!75 = !DILocation(line: 224, column: 9, scope: !64)
!76 = !DILocation(line: 225, column: 13, scope: !64)
!77 = !DILocation(line: 225, scope: !64)
!78 = !DILocation(line: 226, column: 13, scope: !64)
!79 = !DILocation(line: 226, scope: !64)
!80 = !DILocation(line: 240, column: 9, scope: !64)
!81 = !DILocation(line: 228, column: 17, scope: !64)
!82 = !DILocation(line: 228, scope: !64)
!83 = !DILocation(line: 232, column: 29, scope: !64)
!84 = !DILocation(line: 238, column: 15, scope: !64)
!85 = distinct !DISubprogram(name: "Checker.check", linkageName: "Checker.check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90, !91, !92}
!87 = !DILocalVariable(name: "decls", scope: !85, file: !1, line: 249, type: !7)
!88 = !DILocalVariable(name: "decl_count", scope: !85, file: !1, line: 250, type: !7)
!89 = !DILocalVariable(name: "di", scope: !85, file: !1, line: 251, type: !7)
!90 = !DILocalVariable(name: "decl", scope: !85, file: !1, line: 253, type: !7)
!91 = !DILocalVariable(name: "di2", scope: !85, file: !1, line: 267, type: !7)
!92 = !DILocalVariable(name: "decl", scope: !85, file: !1, line: 269, type: !7)
!93 = !DILocation(line: 249, column: 9, scope: !85)
!94 = !DILocation(line: 249, scope: !85)
!95 = !DILocation(line: 250, column: 9, scope: !85)
!96 = !DILocation(line: 250, scope: !85)
!97 = !DILocation(line: 251, column: 9, scope: !85)
!98 = !DILocation(line: 251, scope: !85)
!99 = !DILocation(line: 252, column: 9, scope: !85)
!100 = !DILocation(line: 253, column: 13, scope: !85)
!101 = !DILocation(line: 253, scope: !85)
!102 = !DILocation(line: 267, column: 9, scope: !85)
!103 = !DILocation(line: 267, scope: !85)
!104 = !DILocation(line: 268, column: 9, scope: !85)
!105 = !DILocation(line: 263, column: 16, scope: !85)
!106 = !DILocation(line: 269, column: 13, scope: !85)
!107 = !DILocation(line: 269, scope: !85)
!108 = !DILocation(line: 276, column: 17, scope: !85)
!109 = distinct !DISubprogram(name: "Checker.register_struct", linkageName: "Checker.register_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131}
!111 = !DILocalVariable(name: "fields", scope: !109, file: !1, line: 285, type: !7)
!112 = !DILocalVariable(name: "flist", scope: !109, file: !1, line: 286, type: !7)
!113 = !DILocalVariable(name: "fcount", scope: !109, file: !1, line: 287, type: !7)
!114 = !DILocalVariable(name: "fi", scope: !109, file: !1, line: 288, type: !7)
!115 = !DILocalVariable(name: "f", scope: !109, file: !1, line: 290, type: !7)
!116 = !DILocalVariable(name: "fname", scope: !109, file: !1, line: 291, type: !7)
!117 = !DILocalVariable(name: "fte", scope: !109, file: !1, line: 292, type: !7)
!118 = !DILocalVariable(name: "ft", scope: !109, file: !1, line: 293, type: !7)
!119 = !DILocalVariable(name: "tparams", scope: !109, file: !1, line: 297, type: !7)
!120 = !DILocalVariable(name: "tplist", scope: !109, file: !1, line: 298, type: !7)
!121 = !DILocalVariable(name: "tpcount", scope: !109, file: !1, line: 299, type: !7)
!122 = !DILocalVariable(name: "ti", scope: !109, file: !1, line: 300, type: !7)
!123 = !DILocalVariable(name: "tp", scope: !109, file: !1, line: 302, type: !7)
!124 = !DILocalVariable(name: "tp_bounds", scope: !109, file: !1, line: 305, type: !7)
!125 = !DILocalVariable(name: "bcount", scope: !109, file: !1, line: 306, type: !7)
!126 = !DILocalVariable(name: "bi", scope: !109, file: !1, line: 307, type: !7)
!127 = !DILocalVariable(name: "bound", scope: !109, file: !1, line: 309, type: !7)
!128 = !DILocalVariable(name: "bname", scope: !109, file: !1, line: 310, type: !7)
!129 = !DILocalVariable(name: "found", scope: !109, file: !1, line: 312, type: !7)
!130 = !DILocalVariable(name: "spos", scope: !109, file: !1, line: 316, type: !7)
!131 = !DILocalVariable(name: "st", scope: !109, file: !1, line: 325, type: !7)
!132 = !DILocation(line: 285, column: 9, scope: !109)
!133 = !DILocation(line: 285, scope: !109)
!134 = !DILocation(line: 286, column: 9, scope: !109)
!135 = !DILocation(line: 286, scope: !109)
!136 = !DILocation(line: 287, column: 9, scope: !109)
!137 = !DILocation(line: 287, scope: !109)
!138 = !DILocation(line: 288, column: 9, scope: !109)
!139 = !DILocation(line: 288, scope: !109)
!140 = !DILocation(line: 289, column: 9, scope: !109)
!141 = !DILocation(line: 290, column: 13, scope: !109)
!142 = !DILocation(line: 290, scope: !109)
!143 = !DILocation(line: 291, column: 13, scope: !109)
!144 = !DILocation(line: 291, scope: !109)
!145 = !DILocation(line: 292, column: 13, scope: !109)
!146 = !DILocation(line: 292, scope: !109)
!147 = !DILocation(line: 293, column: 13, scope: !109)
!148 = !DILocation(line: 293, scope: !109)
!149 = !DILocation(line: 295, column: 16, scope: !109)
!150 = !DILocation(line: 297, column: 9, scope: !109)
!151 = !DILocation(line: 297, scope: !109)
!152 = !DILocation(line: 298, column: 9, scope: !109)
!153 = !DILocation(line: 298, scope: !109)
!154 = !DILocation(line: 299, column: 9, scope: !109)
!155 = !DILocation(line: 299, scope: !109)
!156 = !DILocation(line: 300, column: 9, scope: !109)
!157 = !DILocation(line: 300, scope: !109)
!158 = !DILocation(line: 301, column: 9, scope: !109)
!159 = !DILocation(line: 302, column: 13, scope: !109)
!160 = !DILocation(line: 302, scope: !109)
!161 = !DILocation(line: 305, column: 13, scope: !109)
!162 = !DILocation(line: 305, scope: !109)
!163 = !DILocation(line: 306, column: 13, scope: !109)
!164 = !DILocation(line: 306, scope: !109)
!165 = !DILocation(line: 307, column: 13, scope: !109)
!166 = !DILocation(line: 307, scope: !109)
!167 = !DILocation(line: 308, column: 13, scope: !109)
!168 = !DILocation(line: 325, column: 9, scope: !109)
!169 = !DILocation(line: 325, scope: !109)
!170 = !DILocation(line: 309, column: 17, scope: !109)
!171 = !DILocation(line: 309, scope: !109)
!172 = !DILocation(line: 310, column: 17, scope: !109)
!173 = !DILocation(line: 310, scope: !109)
!174 = !DILocation(line: 323, column: 16, scope: !109)
!175 = !DILocation(line: 312, column: 21, scope: !109)
!176 = !DILocation(line: 312, scope: !109)
!177 = !DILocation(line: 316, column: 29, scope: !109)
!178 = !DILocation(line: 321, column: 20, scope: !109)
!179 = !DILocation(line: 316, scope: !109)
!180 = distinct !DISubprogram(name: "Checker.register_enum", linkageName: "Checker.register_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198}
!182 = !DILocalVariable(name: "variants", scope: !180, file: !1, line: 330, type: !7)
!183 = !DILocalVariable(name: "vlist", scope: !180, file: !1, line: 331, type: !7)
!184 = !DILocalVariable(name: "vcount", scope: !180, file: !1, line: 332, type: !7)
!185 = !DILocalVariable(name: "vi", scope: !180, file: !1, line: 333, type: !7)
!186 = !DILocalVariable(name: "v", scope: !180, file: !1, line: 335, type: !7)
!187 = !DILocalVariable(name: "vtypes", scope: !180, file: !1, line: 336, type: !7)
!188 = !DILocalVariable(name: "vtlist", scope: !180, file: !1, line: 337, type: !7)
!189 = !DILocalVariable(name: "vtcount", scope: !180, file: !1, line: 338, type: !7)
!190 = !DILocalVariable(name: "vti", scope: !180, file: !1, line: 339, type: !7)
!191 = !DILocalVariable(name: "t", scope: !180, file: !1, line: 341, type: !7)
!192 = !DILocalVariable(name: "vname", scope: !180, file: !1, line: 345, type: !7)
!193 = !DILocalVariable(name: "tparams", scope: !180, file: !1, line: 349, type: !7)
!194 = !DILocalVariable(name: "tplist", scope: !180, file: !1, line: 350, type: !7)
!195 = !DILocalVariable(name: "tpcount", scope: !180, file: !1, line: 351, type: !7)
!196 = !DILocalVariable(name: "ti", scope: !180, file: !1, line: 352, type: !7)
!197 = !DILocalVariable(name: "tp", scope: !180, file: !1, line: 354, type: !7)
!198 = !DILocalVariable(name: "et", scope: !180, file: !1, line: 358, type: !7)
!199 = !DILocation(line: 330, column: 9, scope: !180)
!200 = !DILocation(line: 330, scope: !180)
!201 = !DILocation(line: 331, column: 9, scope: !180)
!202 = !DILocation(line: 331, scope: !180)
!203 = !DILocation(line: 332, column: 9, scope: !180)
!204 = !DILocation(line: 332, scope: !180)
!205 = !DILocation(line: 333, column: 9, scope: !180)
!206 = !DILocation(line: 333, scope: !180)
!207 = !DILocation(line: 334, column: 9, scope: !180)
!208 = !DILocation(line: 335, column: 13, scope: !180)
!209 = !DILocation(line: 335, scope: !180)
!210 = !DILocation(line: 336, column: 13, scope: !180)
!211 = !DILocation(line: 336, scope: !180)
!212 = !DILocation(line: 337, column: 13, scope: !180)
!213 = !DILocation(line: 337, scope: !180)
!214 = !DILocation(line: 338, column: 13, scope: !180)
!215 = !DILocation(line: 338, scope: !180)
!216 = !DILocation(line: 339, column: 13, scope: !180)
!217 = !DILocation(line: 339, scope: !180)
!218 = !DILocation(line: 340, column: 13, scope: !180)
!219 = !DILocation(line: 349, column: 9, scope: !180)
!220 = !DILocation(line: 349, scope: !180)
!221 = !DILocation(line: 350, column: 9, scope: !180)
!222 = !DILocation(line: 350, scope: !180)
!223 = !DILocation(line: 351, column: 9, scope: !180)
!224 = !DILocation(line: 351, scope: !180)
!225 = !DILocation(line: 352, column: 9, scope: !180)
!226 = !DILocation(line: 352, scope: !180)
!227 = !DILocation(line: 353, column: 9, scope: !180)
!228 = !DILocation(line: 341, column: 17, scope: !180)
!229 = !DILocation(line: 341, scope: !180)
!230 = !DILocation(line: 343, column: 21, scope: !180)
!231 = !DILocation(line: 345, column: 13, scope: !180)
!232 = !DILocation(line: 345, scope: !180)
!233 = !DILocation(line: 347, column: 16, scope: !180)
!234 = !DILocation(line: 354, column: 13, scope: !180)
!235 = !DILocation(line: 354, scope: !180)
!236 = !DILocation(line: 356, column: 16, scope: !180)
!237 = !DILocation(line: 358, column: 9, scope: !180)
!238 = !DILocation(line: 358, scope: !180)
!239 = distinct !DISubprogram(name: "Checker.register_func", linkageName: "Checker.register_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265}
!241 = !DILocalVariable(name: "tparams", scope: !239, file: !1, line: 364, type: !7)
!242 = !DILocalVariable(name: "tplist", scope: !239, file: !1, line: 365, type: !7)
!243 = !DILocalVariable(name: "tpcount", scope: !239, file: !1, line: 366, type: !7)
!244 = !DILocalVariable(name: "ti", scope: !239, file: !1, line: 367, type: !7)
!245 = !DILocalVariable(name: "tp", scope: !239, file: !1, line: 369, type: !7)
!246 = !DILocalVariable(name: "tp_name", scope: !239, file: !1, line: 370, type: !7)
!247 = !DILocalVariable(name: "tp_bounds", scope: !239, file: !1, line: 374, type: !7)
!248 = !DILocalVariable(name: "bcount", scope: !239, file: !1, line: 375, type: !7)
!249 = !DILocalVariable(name: "bi", scope: !239, file: !1, line: 376, type: !7)
!250 = !DILocalVariable(name: "bound", scope: !239, file: !1, line: 378, type: !7)
!251 = !DILocalVariable(name: "bname", scope: !239, file: !1, line: 379, type: !7)
!252 = !DILocalVariable(name: "params", scope: !239, file: !1, line: 389, type: !7)
!253 = !DILocalVariable(name: "plist", scope: !239, file: !1, line: 390, type: !7)
!254 = !DILocalVariable(name: "pcount", scope: !239, file: !1, line: 391, type: !7)
!255 = !DILocalVariable(name: "pi", scope: !239, file: !1, line: 392, type: !7)
!256 = !DILocalVariable(name: "p", scope: !239, file: !1, line: 394, type: !7)
!257 = !DILocalVariable(name: "pte", scope: !239, file: !1, line: 395, type: !7)
!258 = !DILocalVariable(name: "ret", scope: !239, file: !1, line: 399, type: !7)
!259 = !DILocalVariable(name: "effects", scope: !239, file: !1, line: 412, type: !7)
!260 = !DILocalVariable(name: "ann_list", scope: !239, file: !1, line: 419, type: !7)
!261 = !DILocalVariable(name: "ann_count", scope: !239, file: !1, line: 420, type: !7)
!262 = !DILocalVariable(name: "ai", scope: !239, file: !1, line: 421, type: !7)
!263 = !DILocalVariable(name: "ann", scope: !239, file: !1, line: 423, type: !7)
!264 = !DILocalVariable(name: "fi", scope: !239, file: !1, line: 433, type: !7)
!265 = !DILocalVariable(name: "ci", scope: !239, file: !1, line: 444, type: !7)
!266 = !DILocation(line: 364, column: 9, scope: !239)
!267 = !DILocation(line: 364, scope: !239)
!268 = !DILocation(line: 365, column: 9, scope: !239)
!269 = !DILocation(line: 365, scope: !239)
!270 = !DILocation(line: 366, column: 9, scope: !239)
!271 = !DILocation(line: 366, scope: !239)
!272 = !DILocation(line: 367, column: 9, scope: !239)
!273 = !DILocation(line: 367, scope: !239)
!274 = !DILocation(line: 368, column: 9, scope: !239)
!275 = !DILocation(line: 369, column: 13, scope: !239)
!276 = !DILocation(line: 369, scope: !239)
!277 = !DILocation(line: 370, column: 13, scope: !239)
!278 = !DILocation(line: 370, scope: !239)
!279 = !DILocation(line: 374, column: 13, scope: !239)
!280 = !DILocation(line: 374, scope: !239)
!281 = !DILocation(line: 375, column: 13, scope: !239)
!282 = !DILocation(line: 375, scope: !239)
!283 = !DILocation(line: 376, column: 13, scope: !239)
!284 = !DILocation(line: 376, scope: !239)
!285 = !DILocation(line: 377, column: 13, scope: !239)
!286 = !DILocation(line: 389, column: 9, scope: !239)
!287 = !DILocation(line: 389, scope: !239)
!288 = !DILocation(line: 390, column: 9, scope: !239)
!289 = !DILocation(line: 390, scope: !239)
!290 = !DILocation(line: 391, column: 9, scope: !239)
!291 = !DILocation(line: 391, scope: !239)
!292 = !DILocation(line: 392, column: 9, scope: !239)
!293 = !DILocation(line: 392, scope: !239)
!294 = !DILocation(line: 393, column: 9, scope: !239)
!295 = !DILocation(line: 378, column: 17, scope: !239)
!296 = !DILocation(line: 378, scope: !239)
!297 = !DILocation(line: 379, column: 17, scope: !239)
!298 = !DILocation(line: 379, scope: !239)
!299 = !DILocation(line: 385, column: 16, scope: !239)
!300 = !DILocation(line: 383, column: 20, scope: !239)
!301 = !DILocation(line: 394, column: 13, scope: !239)
!302 = !DILocation(line: 394, scope: !239)
!303 = !DILocation(line: 395, column: 13, scope: !239)
!304 = !DILocation(line: 395, scope: !239)
!305 = !DILocation(line: 397, column: 16, scope: !239)
!306 = !DILocation(line: 399, column: 9, scope: !239)
!307 = !DILocation(line: 399, scope: !239)
!308 = !DILocation(line: 402, column: 21, scope: !239)
!309 = !DILocation(line: 412, column: 9, scope: !239)
!310 = !DILocation(line: 412, scope: !239)
!311 = !DILocation(line: 419, column: 9, scope: !239)
!312 = !DILocation(line: 419, scope: !239)
!313 = !DILocation(line: 420, column: 9, scope: !239)
!314 = !DILocation(line: 420, scope: !239)
!315 = !DILocation(line: 421, column: 9, scope: !239)
!316 = !DILocation(line: 421, scope: !239)
!317 = !DILocation(line: 422, column: 9, scope: !239)
!318 = !DILocation(line: 423, column: 13, scope: !239)
!319 = !DILocation(line: 423, scope: !239)
!320 = !DILocation(line: 433, column: 9, scope: !239)
!321 = !DILocation(line: 433, scope: !239)
!322 = !DILocation(line: 444, column: 9, scope: !239)
!323 = !DILocation(line: 444, scope: !239)
!324 = !DILocation(line: 445, column: 9, scope: !239)
!325 = !DILocation(line: 430, column: 16, scope: !239)
!326 = !DILocation(line: 447, column: 16, scope: !239)
!327 = distinct !DISubprogram(name: "Checker.register_trait", linkageName: "Checker.register_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !328)
!328 = !{!329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345}
!329 = !DILocalVariable(name: "trait_name", scope: !327, file: !1, line: 452, type: !7)
!330 = !DILocalVariable(name: "methods", scope: !327, file: !1, line: 457, type: !7)
!331 = !DILocalVariable(name: "mlist", scope: !327, file: !1, line: 458, type: !7)
!332 = !DILocalVariable(name: "mcount", scope: !327, file: !1, line: 459, type: !7)
!333 = !DILocalVariable(name: "mi", scope: !327, file: !1, line: 464, type: !7)
!334 = !DILocalVariable(name: "m", scope: !327, file: !1, line: 466, type: !7)
!335 = !DILocalVariable(name: "mplist", scope: !327, file: !1, line: 468, type: !7)
!336 = !DILocalVariable(name: "mpcount", scope: !327, file: !1, line: 469, type: !7)
!337 = !DILocalVariable(name: "mparams", scope: !327, file: !1, line: 470, type: !7)
!338 = !DILocalVariable(name: "mpi", scope: !327, file: !1, line: 471, type: !7)
!339 = !DILocalVariable(name: "raw_name", scope: !327, file: !1, line: 478, type: !7)
!340 = !DILocalVariable(name: "tparams", scope: !327, file: !1, line: 489, type: !7)
!341 = !DILocalVariable(name: "tplist", scope: !327, file: !1, line: 490, type: !7)
!342 = !DILocalVariable(name: "tpcount", scope: !327, file: !1, line: 491, type: !7)
!343 = !DILocalVariable(name: "ti", scope: !327, file: !1, line: 492, type: !7)
!344 = !DILocalVariable(name: "tp", scope: !327, file: !1, line: 494, type: !7)
!345 = !DILocalVariable(name: "ti_info", scope: !327, file: !1, line: 499, type: !7)
!346 = !DILocation(line: 452, column: 9, scope: !327)
!347 = !DILocation(line: 452, scope: !327)
!348 = !DILocation(line: 457, column: 9, scope: !327)
!349 = !DILocation(line: 457, scope: !327)
!350 = !DILocation(line: 458, column: 9, scope: !327)
!351 = !DILocation(line: 458, scope: !327)
!352 = !DILocation(line: 459, column: 9, scope: !327)
!353 = !DILocation(line: 459, scope: !327)
!354 = !DILocation(line: 464, column: 9, scope: !327)
!355 = !DILocation(line: 464, scope: !327)
!356 = !DILocation(line: 465, column: 9, scope: !327)
!357 = !DILocation(line: 466, column: 13, scope: !327)
!358 = !DILocation(line: 466, scope: !327)
!359 = !DILocation(line: 468, column: 13, scope: !327)
!360 = !DILocation(line: 468, scope: !327)
!361 = !DILocation(line: 469, column: 13, scope: !327)
!362 = !DILocation(line: 469, scope: !327)
!363 = !DILocation(line: 470, column: 13, scope: !327)
!364 = !DILocation(line: 470, scope: !327)
!365 = !DILocation(line: 471, column: 13, scope: !327)
!366 = !DILocation(line: 471, scope: !327)
!367 = !DILocation(line: 472, column: 13, scope: !327)
!368 = !DILocation(line: 489, column: 9, scope: !327)
!369 = !DILocation(line: 489, scope: !327)
!370 = !DILocation(line: 490, column: 9, scope: !327)
!371 = !DILocation(line: 490, scope: !327)
!372 = !DILocation(line: 491, column: 9, scope: !327)
!373 = !DILocation(line: 491, scope: !327)
!374 = !DILocation(line: 492, column: 9, scope: !327)
!375 = !DILocation(line: 492, scope: !327)
!376 = !DILocation(line: 493, column: 9, scope: !327)
!377 = !DILocation(line: 474, column: 21, scope: !327)
!378 = !DILocation(line: 478, column: 13, scope: !327)
!379 = !DILocation(line: 478, scope: !327)
!380 = !DILocation(line: 486, column: 16, scope: !327)
!381 = !DILocation(line: 494, column: 13, scope: !327)
!382 = !DILocation(line: 494, scope: !327)
!383 = !DILocation(line: 496, column: 16, scope: !327)
!384 = !DILocation(line: 499, column: 9, scope: !327)
!385 = !DILocation(line: 499, scope: !327)
!386 = distinct !DISubprogram(name: "Checker.register_type_alias", linkageName: "Checker.register_type_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !387)
!387 = !{!388}
!388 = !DILocalVariable(name: "resolved", scope: !386, file: !1, line: 505, type: !7)
!389 = !DILocation(line: 505, column: 9, scope: !386)
!390 = !DILocation(line: 505, scope: !386)
!391 = distinct !DISubprogram(name: "Checker.register_feature", linkageName: "Checker.register_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !392)
!392 = !{!393, !394, !395, !396}
!393 = !DILocalVariable(name: "name", scope: !391, file: !1, line: 511, type: !7)
!394 = !DILocalVariable(name: "has", scope: !391, file: !1, line: 512, type: !7)
!395 = !DILocalVariable(name: "msg", scope: !391, file: !1, line: 515, type: !7)
!396 = !DILocalVariable(name: "default_val", scope: !391, file: !1, line: 520, type: !7)
!397 = !DILocation(line: 511, column: 9, scope: !391)
!398 = !DILocation(line: 511, scope: !391)
!399 = !DILocation(line: 512, column: 9, scope: !391)
!400 = !DILocation(line: 512, scope: !391)
!401 = !DILocation(line: 515, column: 17, scope: !391)
!402 = !DILocation(line: 520, column: 9, scope: !391)
!403 = !DILocation(line: 520, scope: !391)
!404 = !DILocation(line: 515, scope: !391)
!405 = distinct !DISubprogram(name: "Checker.current_fn_has_effect", linkageName: "Checker.current_fn_has_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !406)
!406 = !{!407, !408, !409}
!407 = !DILocalVariable(name: "count", scope: !405, file: !1, line: 526, type: !7)
!408 = !DILocalVariable(name: "i", scope: !405, file: !1, line: 527, type: !7)
!409 = !DILocalVariable(name: "e", scope: !405, file: !1, line: 529, type: !7)
!410 = !DILocation(line: 526, column: 9, scope: !405)
!411 = !DILocation(line: 526, scope: !405)
!412 = !DILocation(line: 527, column: 9, scope: !405)
!413 = !DILocation(line: 527, scope: !405)
!414 = !DILocation(line: 528, column: 9, scope: !405)
!415 = !DILocation(line: 529, column: 13, scope: !405)
!416 = !DILocation(line: 529, scope: !405)
!417 = !DILocation(line: 535, column: 9, scope: !405)
!418 = !DILocation(line: 531, column: 17, scope: !405)
!419 = !DILocation(line: 533, column: 15, scope: !405)
!420 = distinct !DISubprogram(name: "Checker.is_deprecated", linkageName: "Checker.is_deprecated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !421)
!421 = !{!422}
!422 = !DILocalVariable(name: "found", scope: !420, file: !1, line: 540, type: !7)
!423 = !DILocation(line: 540, column: 9, scope: !420)
!424 = !DILocation(line: 540, scope: !420)
!425 = !DILocation(line: 543, column: 30, scope: !420)
!426 = !DILocation(line: 542, column: 33, scope: !420)
