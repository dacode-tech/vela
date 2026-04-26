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
@.vstr.33 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"function \22\00" }>
@.vstr.34 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"\22 conflicts with a foreign function of the same name\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.38 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.39 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.41 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"duplicate @feature declaration: \00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer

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
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !19
  %ret.ptr24 = inttoptr i64 %r.nat to ptr, !dbg !19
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
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  %errors = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %errors, !dbg !17
}

define i64 @Checker.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %warnings, !dbg !17
}

define i64 @Checker.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_scope(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !17
  %scope = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %scope, !dbg !17
}

define i64 @Checker.__field_set_scope(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !17
  %types = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %types, !dbg !17
}

define i64 @Checker.__field_set_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_funcs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !17
  %funcs = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %funcs, !dbg !17
}

define i64 @Checker.__field_set_funcs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_traits(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !17
  %traits = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %traits, !dbg !17
}

define i64 @Checker.__field_set_traits(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_impls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !17
  %impls = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %impls, !dbg !17
}

define i64 @Checker.__field_set_impls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_func_bounds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !17
  %func_bounds = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %func_bounds, !dbg !17
}

define i64 @Checker.__field_set_func_bounds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !17
  %ret_type = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %ret_type, !dbg !17
}

define i64 @Checker.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_in_loop(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !17
  %in_loop = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %in_loop, !dbg !17
}

define i64 @Checker.__field_set_in_loop(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_type_aliases(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !17
  %type_aliases = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %type_aliases, !dbg !17
}

define i64 @Checker.__field_set_type_aliases(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !17
  %locals = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %locals, !dbg !17
}

define i64 @Checker.__field_set_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_mutables(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !17
  %mutables = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %mutables, !dbg !17
}

define i64 @Checker.__field_set_mutables(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_self_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !17
  %self_type_name = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %self_type_name, !dbg !17
}

define i64 @Checker.__field_set_self_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_features(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !17
  %features = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %features, !dbg !17
}

define i64 @Checker.__field_set_features(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_current_fn_effects(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !17
  %current_fn_effects = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %current_fn_effects, !dbg !17
}

define i64 @Checker.__field_set_current_fn_effects(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_func_ret_kinds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !17
  %func_ret_kinds = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %func_ret_kinds, !dbg !17
}

define i64 @Checker.__field_set_func_ret_kinds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_deprecated_fns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !17
  %deprecated_fns = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %deprecated_fns, !dbg !17
}

define i64 @Checker.__field_set_deprecated_fns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_current_fn_is_stackless(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !17
  %current_fn_is_stackless = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %current_fn_is_stackless, !dbg !17
}

define i64 @Checker.__field_set_current_fn_is_stackless(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_stackless_stack_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !17
  %stackless_stack_enabled = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %stackless_stack_enabled, !dbg !17
}

define i64 @Checker.__field_set_stackless_stack_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_stackless_fns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !17
  %stackless_fns = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %stackless_fns, !dbg !17
}

define i64 @Checker.__field_set_stackless_fns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_bitfields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !17
  %bitfields = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %bitfields, !dbg !17
}

define i64 @Checker.__field_set_bitfields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_foreign_modules(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !17
  %foreign_modules = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %foreign_modules, !dbg !17
}

define i64 @Checker.__field_set_foreign_modules(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_foreign_fns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !17
  %foreign_fns = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %foreign_fns, !dbg !17
}

define i64 @Checker.__field_set_foreign_fns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_isolated_foreign_fns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !17
  %isolated_foreign_fns = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %isolated_foreign_fns, !dbg !17
}

define i64 @Checker.__field_set_isolated_foreign_fns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_capabilities_foreign_fns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !17
  %capabilities_foreign_fns = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %capabilities_foreign_fns, !dbg !17
}

define i64 @Checker.__field_set_capabilities_foreign_fns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @Checker.__field_get_in_unsafe_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !17
  %in_unsafe_depth = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %in_unsafe_depth, !dbg !17
}

define i64 @Checker.__field_set_in_unsafe_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define ptr @Checker.new() !dbg !20 {
entry:
  %c = alloca ptr, align 8, !dbg !23
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %call = call i64 @List.new(), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %call, ptr %field, align 8, !dbg !23
  %call1 = call i64 @List.new(), !dbg !23
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %call1, ptr %field2, align 8, !dbg !23
  %etag = call i64 @Option.None(), !dbg !23
  %a.ptr = inttoptr i64 %etag to ptr, !dbg !23
  %call3 = call ptr @Scope.new(ptr %a.ptr), !dbg !23
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %r.nat, ptr %field4, align 8, !dbg !23
  %call5 = call i64 @Map.new(), !dbg !23
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 %call5, ptr %field6, align 8, !dbg !23
  %call7 = call i64 @Map.new(), !dbg !23
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 %call7, ptr %field8, align 8, !dbg !23
  %call9 = call i64 @Map.new(), !dbg !23
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !23
  store i64 %call9, ptr %field10, align 8, !dbg !23
  %call11 = call i64 @List.new(), !dbg !23
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !23
  store i64 %call11, ptr %field12, align 8, !dbg !23
  %call13 = call i64 @List.new(), !dbg !23
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !23
  store i64 %call13, ptr %field14, align 8, !dbg !23
  %call15 = call i64 @mk_void(), !dbg !23
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !23
  store i64 %call15, ptr %field16, align 8, !dbg !23
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !23
  store i64 0, ptr %field17, align 8, !dbg !23
  %call18 = call i64 @Map.new(), !dbg !23
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !23
  store i64 %call18, ptr %field19, align 8, !dbg !23
  %call20 = call i64 @Map.new(), !dbg !23
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !23
  store i64 %call20, ptr %field21, align 8, !dbg !23
  %call22 = call i64 @Map.new(), !dbg !23
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !23
  store i64 %call22, ptr %field23, align 8, !dbg !23
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !23
  %call25 = call i64 @Map.new(), !dbg !23
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !23
  store i64 %call25, ptr %field26, align 8, !dbg !23
  %call27 = call i64 @List.new(), !dbg !23
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !23
  store i64 %call27, ptr %field28, align 8, !dbg !23
  %call29 = call i64 @Map.new(), !dbg !23
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !23
  store i64 %call29, ptr %field30, align 8, !dbg !23
  %call31 = call i64 @Map.new(), !dbg !23
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !23
  store i64 %call31, ptr %field32, align 8, !dbg !23
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !23
  store i64 0, ptr %field33, align 8, !dbg !23
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !23
  store i64 0, ptr %field34, align 8, !dbg !23
  %call35 = call i64 @Map.new(), !dbg !23
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !23
  store i64 %call35, ptr %field36, align 8, !dbg !23
  %call37 = call i64 @Map.new(), !dbg !23
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !23
  store i64 %call37, ptr %field38, align 8, !dbg !23
  %call39 = call i64 @List.new(), !dbg !23
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !23
  store i64 %call39, ptr %field40, align 8, !dbg !23
  %call41 = call i64 @Map.new(), !dbg !23
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !23
  store i64 %call41, ptr %field42, align 8, !dbg !23
  %call43 = call i64 @Map.new(), !dbg !23
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !23
  store i64 %call43, ptr %field44, align 8, !dbg !23
  %call45 = call i64 @Map.new(), !dbg !23
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !23
  store i64 %call45, ptr %field46, align 8, !dbg !23
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !23
  store i64 0, ptr %field47, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  store i64 %struct.i64, ptr %c, align 8, !dbg !23
    #dbg_declare(ptr %c, !22, !DIExpression(), !24)
  %c48 = load ptr, ptr %c, align 8, !dbg !23
  %v.i64 = ptrtoint ptr %c48 to i64, !dbg !23
  %a.ptr49 = inttoptr i64 %v.i64 to ptr, !dbg !23
  call void @Checker.define_builtins(ptr %a.ptr49), !dbg !23
  %c50 = load ptr, ptr %c, align 8, !dbg !25
  %v.i6451 = ptrtoint ptr %c50 to i64, !dbg !25
  %ret.ptr = inttoptr i64 %v.i6451 to ptr, !dbg !25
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %types = load i64, ptr %field, align 8, !dbg !25
  %call = call i64 @mk_i8(), !dbg !25
  %call2 = call i64 @Map.set(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call), !dbg !25
  %self3 = load ptr, ptr %self, align 8, !dbg !25
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !25
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !25
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !25
  %types7 = load i64, ptr %field6, align 8, !dbg !25
  %call8 = call i64 @mk_i16(), !dbg !25
  %call9 = call i64 @Map.set(i64 %types7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call8), !dbg !25
  %self10 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !25
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !25
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !25
  %types14 = load i64, ptr %field13, align 8, !dbg !25
  %call15 = call i64 @mk_i32(), !dbg !25
  %call16 = call i64 @Map.set(i64 %types14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call15), !dbg !25
  %self17 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !25
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !25
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !25
  %types21 = load i64, ptr %field20, align 8, !dbg !25
  %call22 = call i64 @mk_i64(), !dbg !25
  %call23 = call i64 @Map.set(i64 %types21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call22), !dbg !25
  %self24 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !25
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !25
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !25
  %types28 = load i64, ptr %field27, align 8, !dbg !25
  %call29 = call i64 @mk_u8(), !dbg !25
  %call30 = call i64 @Map.set(i64 %types28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call29), !dbg !25
  %self31 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !25
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !25
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !25
  %types35 = load i64, ptr %field34, align 8, !dbg !25
  %call36 = call i64 @mk_u16(), !dbg !25
  %call37 = call i64 @Map.set(i64 %types35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call36), !dbg !25
  %self38 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6439 = ptrtoint ptr %self38 to i64, !dbg !25
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !25
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !25
  %types42 = load i64, ptr %field41, align 8, !dbg !25
  %call43 = call i64 @mk_u32(), !dbg !25
  %call44 = call i64 @Map.set(i64 %types42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call43), !dbg !25
  %self45 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !25
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !25
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !25
  %types49 = load i64, ptr %field48, align 8, !dbg !25
  %call50 = call i64 @mk_u64(), !dbg !25
  %call51 = call i64 @Map.set(i64 %types49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call50), !dbg !25
  %self52 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6453 = ptrtoint ptr %self52 to i64, !dbg !25
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !25
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 3, !dbg !25
  %types56 = load i64, ptr %field55, align 8, !dbg !25
  %call57 = call i64 @mk_f32(), !dbg !25
  %call58 = call i64 @Map.set(i64 %types56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call57), !dbg !25
  %self59 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !25
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !25
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !25
  %types63 = load i64, ptr %field62, align 8, !dbg !25
  %call64 = call i64 @mk_f64(), !dbg !25
  %call65 = call i64 @Map.set(i64 %types63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call64), !dbg !25
  %self66 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6467 = ptrtoint ptr %self66 to i64, !dbg !25
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !25
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !25
  %types70 = load i64, ptr %field69, align 8, !dbg !25
  %call71 = call i64 @mk_bool(), !dbg !25
  %call72 = call i64 @Map.set(i64 %types70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call71), !dbg !25
  %self73 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !25
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !25
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !25
  %types77 = load i64, ptr %field76, align 8, !dbg !25
  %call78 = call i64 @mk_string(), !dbg !25
  %call79 = call i64 @Map.set(i64 %types77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call78), !dbg !25
  %self80 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !25
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !25
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 3, !dbg !25
  %types84 = load i64, ptr %field83, align 8, !dbg !25
  %call85 = call i64 @mk_byte(), !dbg !25
  %call86 = call i64 @Map.set(i64 %types84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call85), !dbg !25
  %self87 = load ptr, ptr %self, align 8, !dbg !25
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !25
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !25
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 3, !dbg !25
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
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !36
  %traits = load i64, ptr %field9, align 8, !dbg !36
  %name10 = load ptr, ptr %name, align 8, !dbg !36
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !36
  %call12 = call i64 @Map.set(i64 %traits, i64 %v.i6411, i64 %struct.i64), !dbg !36
  %self13 = load ptr, ptr %self, align 8, !dbg !36
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !36
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !36
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !36
  %types = load i64, ptr %field16, align 8, !dbg !36
  %name17 = load ptr, ptr %name, align 8, !dbg !36
  %v.i6418 = ptrtoint ptr %name17 to i64, !dbg !36
  %enum.ptr = call ptr @Type.Trait(i64 %struct.i64), !dbg !36
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !36
  %call19 = call i64 @Map.set(i64 %types, i64 %v.i6418, i64 %enum.i64), !dbg !36
  ret void, !dbg !36
}

declare i64 @Checker.register_secret_type(i64)

declare ptr @Type.Trait(i64)

define ptr @Checker.get_errors(ptr %0) !dbg !38 {
entry:
  %self = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %self, align 8, !dbg !36
  %self1 = load ptr, ptr %self, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !43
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !47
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !58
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
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 16, !dbg !61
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
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !62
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

declare ptr @TypeExpr.Generic(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare ptr @TypeExpr.Named(i64)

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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !71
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
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !76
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
  %file1 = load i64, ptr %file, align 8, !dbg !95
  %call = call i64 @File.__field_get_decls(i64 %file1), !dbg !95
  %decls = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %decls, align 8, !dbg !95
    #dbg_declare(ptr %decls, !87, !DIExpression(), !96)
  %call2 = call i64 @List.len(i64 %call), !dbg !97
  %decl_count = alloca i64, align 8, !dbg !97
  store i64 %call2, ptr %decl_count, align 8, !dbg !97
    #dbg_declare(ptr %decl_count, !88, !DIExpression(), !98)
  %di = alloca i64, align 8, !dbg !99
  store i64 0, ptr %di, align 8, !dbg !99
    #dbg_declare(ptr %di, !89, !DIExpression(), !100)
  br label %while.cond, !dbg !101

while.cond:                                       ; preds = %match.end, %entry
  %di3 = load i64, ptr %di, align 8, !dbg !101
  %lt = icmp slt i64 %di3, %call2, !dbg !101
  %lt.i64 = zext i1 %lt to i64, !dbg !101
  %cond = trunc i64 %lt.i64 to i1, !dbg !101
  br i1 %cond, label %while.body, label %while.end, !dbg !101

while.body:                                       ; preds = %while.cond
  %di4 = load i64, ptr %di, align 8, !dbg !102
  %idx = call i64 @List.__index(i64 %call, i64 %di4), !dbg !102
  %decl = alloca i64, align 8, !dbg !102
  store i64 %idx, ptr %decl, align 8, !dbg !102
    #dbg_declare(ptr %decl, !90, !DIExpression(), !103)
  %match.res = alloca i64, align 8, !dbg !102
  store i64 0, ptr %match.res, align 8, !dbg !102
  %is.null = icmp eq i64 %idx, 0, !dbg !102
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !102

while.end:                                        ; preds = %while.cond
  %di1b = alloca i64, align 8, !dbg !104
  store i64 0, ptr %di1b, align 8, !dbg !104
    #dbg_declare(ptr %di1b, !91, !DIExpression(), !105)
  br label %while.cond105, !dbg !106

tag.gep:                                          ; preds = %while.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !102
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !102
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !102
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !102
  br label %tag.done, !dbg !102

tag.null:                                         ; preds = %while.body
  %tag.mask = and i64 %idx, 255, !dbg !102
  br label %tag.done, !dbg !102

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !102
  %ctor.ptr = call ptr @Decl.Struct(), !dbg !102
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !102
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !102
  %ctag = zext i8 %ctag.i8 to i64, !dbg !102
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !102
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !102

match.end:                                        ; preds = %match.arm103, %match.arm90, %match.arm77, %match.arm63, %match.arm49, %match.arm35, %match.arm21, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !102
  %di104 = load i64, ptr %di, align 8, !dbg !107
  %add = add i64 %di104, 1, !dbg !107
  store i64 %add, ptr %di, align 8, !dbg !107
  br label %while.cond, !dbg !107

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !102
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !102
  %self5 = load ptr, ptr %self, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %self5 to i64, !dbg !102
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !102
  %a.ptr6 = inttoptr i64 %payload to ptr, !dbg !102
  call void @Checker.register_struct(ptr %a.ptr, ptr %a.ptr6), !dbg !102
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Enum(), !dbg !102
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !102
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !102
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !102
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !102
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !102

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !102
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !102
  %self17 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !102
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !102
  %a.ptr20 = inttoptr i64 %payload16 to ptr, !dbg !102
  call void @Checker.register_enum(ptr %a.ptr19, ptr %a.ptr20), !dbg !102
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next13:                                     ; preds = %match.next
  %ctor.ptr22 = call ptr @Decl.Fn(), !dbg !102
  %ctag.ptr23 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr22, i32 0, i32 0, !dbg !102
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !102
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !102
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !102
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !102

match.arm21:                                      ; preds = %match.next13
  %subj.ptr228 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr29 = getelementptr inbounds nuw %Decl, ptr %subj.ptr228, i32 0, i32 1, !dbg !102
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !102
  %self31 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !102
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !102
  %a.ptr34 = inttoptr i64 %payload30 to ptr, !dbg !102
  call void @Checker.register_func(ptr %a.ptr33, ptr %a.ptr34), !dbg !102
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next27:                                     ; preds = %match.next13
  %ctor.ptr36 = call ptr @Decl.Trait(), !dbg !102
  %ctag.ptr37 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr36, i32 0, i32 0, !dbg !102
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !102
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !102
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !102
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !102

match.arm35:                                      ; preds = %match.next27
  %subj.ptr242 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr43 = getelementptr inbounds nuw %Decl, ptr %subj.ptr242, i32 0, i32 1, !dbg !102
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !102
  %self45 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !102
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !102
  %a.ptr48 = inttoptr i64 %payload44 to ptr, !dbg !102
  call void @Checker.register_trait(ptr %a.ptr47, ptr %a.ptr48), !dbg !102
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next41:                                     ; preds = %match.next27
  %ctor.ptr50 = call ptr @Decl.TypeAlias(), !dbg !102
  %ctag.ptr51 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr50, i32 0, i32 0, !dbg !102
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !102
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !102
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !102
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !102

match.arm49:                                      ; preds = %match.next41
  %subj.ptr256 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr57 = getelementptr inbounds nuw %Decl, ptr %subj.ptr256, i32 0, i32 1, !dbg !102
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !102
  %self59 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !102
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !102
  %a.ptr62 = inttoptr i64 %payload58 to ptr, !dbg !102
  call void @Checker.register_type_alias(ptr %a.ptr61, ptr %a.ptr62), !dbg !102
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next55:                                     ; preds = %match.next41
  %ctor.ptr64 = call ptr @Decl.Feature(), !dbg !102
  %ctag.ptr65 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr64, i32 0, i32 0, !dbg !102
  %ctag.i866 = load i8, ptr %ctag.ptr65, align 1, !dbg !102
  %ctag67 = zext i8 %ctag.i866 to i64, !dbg !102
  %match.cmp68 = icmp eq i64 %tag, %ctag67, !dbg !102
  br i1 %match.cmp68, label %match.arm63, label %match.next69, !dbg !102

match.arm63:                                      ; preds = %match.next55
  %subj.ptr270 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr71 = getelementptr inbounds nuw %Decl, ptr %subj.ptr270, i32 0, i32 1, !dbg !102
  %payload72 = load i64, ptr %pay.ptr71, align 8, !dbg !102
  %self73 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !102
  %a.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !102
  %a.ptr76 = inttoptr i64 %payload72 to ptr, !dbg !102
  call void @Checker.register_feature(ptr %a.ptr75, ptr %a.ptr76), !dbg !102
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next69:                                     ; preds = %match.next55
  %ctor.ptr78 = call ptr @Decl.Bitfield(), !dbg !102
  %ctag.ptr79 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr78, i32 0, i32 0, !dbg !102
  %ctag.i880 = load i8, ptr %ctag.ptr79, align 1, !dbg !102
  %ctag81 = zext i8 %ctag.i880 to i64, !dbg !102
  %match.cmp82 = icmp eq i64 %tag, %ctag81, !dbg !102
  br i1 %match.cmp82, label %match.arm77, label %match.next83, !dbg !102

match.arm77:                                      ; preds = %match.next69
  %subj.ptr284 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr85 = getelementptr inbounds nuw %Decl, ptr %subj.ptr284, i32 0, i32 1, !dbg !102
  %payload86 = load i64, ptr %pay.ptr85, align 8, !dbg !102
  %self87 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !102
  %call89 = call i64 @Checker.register_bitfield(i64 %v.i6488, i64 %payload86), !dbg !102
  store i64 %call89, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next83:                                     ; preds = %match.next69
  %ctor.ptr91 = call ptr @Decl.ForeignBlock(), !dbg !102
  %ctag.ptr92 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr91, i32 0, i32 0, !dbg !102
  %ctag.i893 = load i8, ptr %ctag.ptr92, align 1, !dbg !102
  %ctag94 = zext i8 %ctag.i893 to i64, !dbg !102
  %match.cmp95 = icmp eq i64 %tag, %ctag94, !dbg !102
  br i1 %match.cmp95, label %match.arm90, label %match.next96, !dbg !102

match.arm90:                                      ; preds = %match.next83
  %subj.ptr297 = inttoptr i64 %idx to ptr, !dbg !102
  %pay.ptr98 = getelementptr inbounds nuw %Decl, ptr %subj.ptr297, i32 0, i32 1, !dbg !102
  %payload99 = load i64, ptr %pay.ptr98, align 8, !dbg !102
  %self100 = load ptr, ptr %self, align 8, !dbg !102
  %v.i64101 = ptrtoint ptr %self100 to i64, !dbg !102
  %call102 = call i64 @Checker.register_foreign_block(i64 %v.i64101, i64 %payload99), !dbg !102
  store i64 %call102, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.next96:                                     ; preds = %match.next83
  br label %match.arm103, !dbg !102

match.arm103:                                     ; preds = %match.next96
  br label %match.end, !dbg !102

while.cond105:                                    ; preds = %match.end126, %while.end
  %di1b108 = load i64, ptr %di1b, align 8, !dbg !106
  %lt109 = icmp slt i64 %di1b108, %call2, !dbg !106
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !106
  %cond111 = trunc i64 %lt.i64110 to i1, !dbg !106
  br i1 %cond111, label %while.body106, label %while.end107, !dbg !106

while.body106:                                    ; preds = %while.cond105
  %di1b112 = load i64, ptr %di1b, align 8, !dbg !108
  %idx113 = call i64 @List.__index(i64 %call, i64 %di1b112), !dbg !108
  %decl114 = alloca i64, align 8, !dbg !108
  store i64 %idx113, ptr %decl114, align 8, !dbg !108
    #dbg_declare(ptr %decl114, !92, !DIExpression(), !109)
  %match.res115 = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res115, align 8, !dbg !108
  %is.null116 = icmp eq i64 %idx113, 0, !dbg !108
  br i1 %is.null116, label %tag.null118, label %tag.gep117, !dbg !108

while.end107:                                     ; preds = %while.cond105
  %di2 = alloca i64, align 8, !dbg !110
  store i64 0, ptr %di2, align 8, !dbg !110
    #dbg_declare(ptr %di2, !93, !DIExpression(), !111)
  br label %while.cond157, !dbg !112

tag.gep117:                                       ; preds = %while.body106
  %subj.ptr120 = inttoptr i64 %idx113 to ptr, !dbg !108
  %tag.ptr121 = getelementptr inbounds nuw %Decl, ptr %subj.ptr120, i32 0, i32 0, !dbg !108
  %tag.i8122 = load i8, ptr %tag.ptr121, align 1, !dbg !108
  %tag.ext123 = zext i8 %tag.i8122 to i64, !dbg !108
  br label %tag.done119, !dbg !108

tag.null118:                                      ; preds = %while.body106
  %tag.mask124 = and i64 %idx113, 255, !dbg !108
  br label %tag.done119, !dbg !108

tag.done119:                                      ; preds = %tag.null118, %tag.gep117
  %tag125 = phi i64 [ %tag.ext123, %tag.gep117 ], [ %tag.mask124, %tag.null118 ], !dbg !108
  %ctor.ptr128 = call ptr @Decl.Register(), !dbg !108
  %ctag.ptr129 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr128, i32 0, i32 0, !dbg !108
  %ctag.i8130 = load i8, ptr %ctag.ptr129, align 1, !dbg !108
  %ctag131 = zext i8 %ctag.i8130 to i64, !dbg !108
  %match.cmp132 = icmp eq i64 %tag125, %ctag131, !dbg !108
  br i1 %match.cmp132, label %match.arm127, label %match.next133, !dbg !108

match.end126:                                     ; preds = %match.arm153, %match.arm140, %match.arm127
  %match.val154 = load i64, ptr %match.res115, align 8, !dbg !108
  %di1b155 = load i64, ptr %di1b, align 8, !dbg !113
  %add156 = add i64 %di1b155, 1, !dbg !113
  store i64 %add156, ptr %di1b, align 8, !dbg !113
  br label %while.cond105, !dbg !113

match.arm127:                                     ; preds = %tag.done119
  %subj.ptr2134 = inttoptr i64 %idx113 to ptr, !dbg !108
  %pay.ptr135 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2134, i32 0, i32 1, !dbg !108
  %payload136 = load i64, ptr %pay.ptr135, align 8, !dbg !108
  %self137 = load ptr, ptr %self, align 8, !dbg !108
  %v.i64138 = ptrtoint ptr %self137 to i64, !dbg !108
  %call139 = call i64 @Checker.validate_register(i64 %v.i64138, i64 %payload136), !dbg !108
  store i64 %call139, ptr %match.res115, align 8, !dbg !108
  br label %match.end126, !dbg !108

match.next133:                                    ; preds = %tag.done119
  %ctor.ptr141 = call ptr @Decl.Periph(), !dbg !108
  %ctag.ptr142 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr141, i32 0, i32 0, !dbg !108
  %ctag.i8143 = load i8, ptr %ctag.ptr142, align 1, !dbg !108
  %ctag144 = zext i8 %ctag.i8143 to i64, !dbg !108
  %match.cmp145 = icmp eq i64 %tag125, %ctag144, !dbg !108
  br i1 %match.cmp145, label %match.arm140, label %match.next146, !dbg !108

match.arm140:                                     ; preds = %match.next133
  %subj.ptr2147 = inttoptr i64 %idx113 to ptr, !dbg !108
  %pay.ptr148 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2147, i32 0, i32 1, !dbg !108
  %payload149 = load i64, ptr %pay.ptr148, align 8, !dbg !108
  %self150 = load ptr, ptr %self, align 8, !dbg !108
  %v.i64151 = ptrtoint ptr %self150 to i64, !dbg !108
  %call152 = call i64 @Checker.validate_periph(i64 %v.i64151, i64 %payload149), !dbg !108
  store i64 %call152, ptr %match.res115, align 8, !dbg !108
  br label %match.end126, !dbg !108

match.next146:                                    ; preds = %match.next133
  br label %match.arm153, !dbg !108

match.arm153:                                     ; preds = %match.next146
  br label %match.end126, !dbg !108

while.cond157:                                    ; preds = %match.end178, %while.end107
  %di2160 = load i64, ptr %di2, align 8, !dbg !112
  %lt161 = icmp slt i64 %di2160, %call2, !dbg !112
  %lt.i64162 = zext i1 %lt161 to i64, !dbg !112
  %cond163 = trunc i64 %lt.i64162 to i1, !dbg !112
  br i1 %cond163, label %while.body158, label %while.end159, !dbg !112

while.body158:                                    ; preds = %while.cond157
  %di2164 = load i64, ptr %di2, align 8, !dbg !114
  %idx165 = call i64 @List.__index(i64 %call, i64 %di2164), !dbg !114
  %decl166 = alloca i64, align 8, !dbg !114
  store i64 %idx165, ptr %decl166, align 8, !dbg !114
    #dbg_declare(ptr %decl166, !94, !DIExpression(), !115)
  %match.res167 = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res167, align 8, !dbg !114
  %is.null168 = icmp eq i64 %idx165, 0, !dbg !114
  br i1 %is.null168, label %tag.null170, label %tag.gep169, !dbg !114

while.end159:                                     ; preds = %while.cond157
  %self222 = load ptr, ptr %self, align 8, !dbg !116
  %v.i64223 = ptrtoint ptr %self222 to i64, !dbg !116
  %file224 = load i64, ptr %file, align 8, !dbg !116
  %call225 = call i64 @Checker.check_async_calls(i64 %v.i64223, i64 %file224), !dbg !116
  ret void, !dbg !116

tag.gep169:                                       ; preds = %while.body158
  %subj.ptr172 = inttoptr i64 %idx165 to ptr, !dbg !114
  %tag.ptr173 = getelementptr inbounds nuw %Decl, ptr %subj.ptr172, i32 0, i32 0, !dbg !114
  %tag.i8174 = load i8, ptr %tag.ptr173, align 1, !dbg !114
  %tag.ext175 = zext i8 %tag.i8174 to i64, !dbg !114
  br label %tag.done171, !dbg !114

tag.null170:                                      ; preds = %while.body158
  %tag.mask176 = and i64 %idx165, 255, !dbg !114
  br label %tag.done171, !dbg !114

tag.done171:                                      ; preds = %tag.null170, %tag.gep169
  %tag177 = phi i64 [ %tag.ext175, %tag.gep169 ], [ %tag.mask176, %tag.null170 ], !dbg !114
  %ctor.ptr180 = call ptr @Decl.Fn(), !dbg !114
  %ctag.ptr181 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr180, i32 0, i32 0, !dbg !114
  %ctag.i8182 = load i8, ptr %ctag.ptr181, align 1, !dbg !114
  %ctag183 = zext i8 %ctag.i8182 to i64, !dbg !114
  %match.cmp184 = icmp eq i64 %tag177, %ctag183, !dbg !114
  br i1 %match.cmp184, label %match.arm179, label %match.next185, !dbg !114

match.end178:                                     ; preds = %match.arm218, %match.arm205, %match.arm192, %match.arm179
  %match.val219 = load i64, ptr %match.res167, align 8, !dbg !114
  %di2220 = load i64, ptr %di2, align 8, !dbg !116
  %add221 = add i64 %di2220, 1, !dbg !116
  store i64 %add221, ptr %di2, align 8, !dbg !116
  br label %while.cond157, !dbg !116

match.arm179:                                     ; preds = %tag.done171
  %subj.ptr2186 = inttoptr i64 %idx165 to ptr, !dbg !114
  %pay.ptr187 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2186, i32 0, i32 1, !dbg !114
  %payload188 = load i64, ptr %pay.ptr187, align 8, !dbg !114
  %self189 = load ptr, ptr %self, align 8, !dbg !114
  %v.i64190 = ptrtoint ptr %self189 to i64, !dbg !114
  %call191 = call i64 @Checker.check_fn_decl(i64 %v.i64190, i64 %payload188), !dbg !114
  store i64 %call191, ptr %match.res167, align 8, !dbg !114
  br label %match.end178, !dbg !114

match.next185:                                    ; preds = %tag.done171
  %ctor.ptr193 = call ptr @Decl.Impl(), !dbg !114
  %ctag.ptr194 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr193, i32 0, i32 0, !dbg !114
  %ctag.i8195 = load i8, ptr %ctag.ptr194, align 1, !dbg !114
  %ctag196 = zext i8 %ctag.i8195 to i64, !dbg !114
  %match.cmp197 = icmp eq i64 %tag177, %ctag196, !dbg !114
  br i1 %match.cmp197, label %match.arm192, label %match.next198, !dbg !114

match.arm192:                                     ; preds = %match.next185
  %subj.ptr2199 = inttoptr i64 %idx165 to ptr, !dbg !114
  %pay.ptr200 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2199, i32 0, i32 1, !dbg !114
  %payload201 = load i64, ptr %pay.ptr200, align 8, !dbg !114
  %self202 = load ptr, ptr %self, align 8, !dbg !114
  %v.i64203 = ptrtoint ptr %self202 to i64, !dbg !114
  %call204 = call i64 @Checker.check_impl_decl(i64 %v.i64203, i64 %payload201), !dbg !114
  store i64 %call204, ptr %match.res167, align 8, !dbg !114
  br label %match.end178, !dbg !114

match.next198:                                    ; preds = %match.next185
  %ctor.ptr206 = call ptr @Decl.Test(), !dbg !114
  %ctag.ptr207 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr206, i32 0, i32 0, !dbg !114
  %ctag.i8208 = load i8, ptr %ctag.ptr207, align 1, !dbg !114
  %ctag209 = zext i8 %ctag.i8208 to i64, !dbg !114
  %match.cmp210 = icmp eq i64 %tag177, %ctag209, !dbg !114
  br i1 %match.cmp210, label %match.arm205, label %match.next211, !dbg !114

match.arm205:                                     ; preds = %match.next198
  %subj.ptr2212 = inttoptr i64 %idx165 to ptr, !dbg !114
  %pay.ptr213 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2212, i32 0, i32 1, !dbg !114
  %payload214 = load i64, ptr %pay.ptr213, align 8, !dbg !114
  %self215 = load ptr, ptr %self, align 8, !dbg !114
  %v.i64216 = ptrtoint ptr %self215 to i64, !dbg !114
  %call217 = call i64 @Checker.check_test_decl(i64 %v.i64216, i64 %payload214), !dbg !114
  store i64 %call217, ptr %match.res167, align 8, !dbg !114
  br label %match.end178, !dbg !114

match.next211:                                    ; preds = %match.next198
  br label %match.arm218, !dbg !114

match.arm218:                                     ; preds = %match.next211
  br label %match.end178, !dbg !114
}

declare i64 @File.__field_get_decls(i64)

declare ptr @Decl.Struct(i64)

define void @Checker.register_struct(ptr %0, ptr %1) !dbg !117 {
entry:
  %self = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %self, align 8, !dbg !116
  %d = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %d, align 8, !dbg !116
  %fields = alloca i64, align 8, !dbg !140
  %call = call i64 @List.new(), !dbg !140
  store i64 %call, ptr %fields, align 8, !dbg !140
    #dbg_declare(ptr %fields, !119, !DIExpression(), !141)
  %d1 = load i64, ptr %d, align 8, !dbg !142
  %call2 = call i64 @StructDecl.__field_get_fields(i64 %d1), !dbg !142
  %flist = alloca i64, align 8, !dbg !142
  store i64 %call2, ptr %flist, align 8, !dbg !142
    #dbg_declare(ptr %flist, !120, !DIExpression(), !143)
  %call3 = call i64 @List.len(i64 %call2), !dbg !144
  %fcount = alloca i64, align 8, !dbg !144
  store i64 %call3, ptr %fcount, align 8, !dbg !144
    #dbg_declare(ptr %fcount, !121, !DIExpression(), !145)
  %fi = alloca i64, align 8, !dbg !146
  store i64 0, ptr %fi, align 8, !dbg !146
    #dbg_declare(ptr %fi, !122, !DIExpression(), !147)
  br label %while.cond, !dbg !148

while.cond:                                       ; preds = %while.body, %entry
  %fi4 = load i64, ptr %fi, align 8, !dbg !148
  %lt = icmp slt i64 %fi4, %call3, !dbg !148
  %lt.i64 = zext i1 %lt to i64, !dbg !148
  %cond = trunc i64 %lt.i64 to i1, !dbg !148
  br i1 %cond, label %while.body, label %while.end, !dbg !148

while.body:                                       ; preds = %while.cond
  %fi5 = load i64, ptr %fi, align 8, !dbg !149
  %idx = call i64 @List.__index(i64 %call2, i64 %fi5), !dbg !149
  %f = alloca i64, align 8, !dbg !149
  store i64 %idx, ptr %f, align 8, !dbg !149
    #dbg_declare(ptr %f, !123, !DIExpression(), !150)
  %call6 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !151
  %fname = alloca i64, align 8, !dbg !151
  store i64 %call6, ptr %fname, align 8, !dbg !151
    #dbg_declare(ptr %fname, !124, !DIExpression(), !152)
  %call7 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx), !dbg !153
  %fte = alloca i64, align 8, !dbg !153
  store i64 %call7, ptr %fte, align 8, !dbg !153
    #dbg_declare(ptr %fte, !125, !DIExpression(), !154)
  %self8 = load ptr, ptr %self, align 8, !dbg !155
  %v.i64 = ptrtoint ptr %self8 to i64, !dbg !155
  %call9 = call i64 @Checker.resolve_type(i64 %v.i64, i64 %call7), !dbg !155
  %ft = alloca i64, align 8, !dbg !155
  store i64 %call9, ptr %ft, align 8, !dbg !155
    #dbg_declare(ptr %ft, !126, !DIExpression(), !156)
  %fields10 = load i64, ptr %fields, align 8, !dbg !155
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !155
  store i64 %call6, ptr %field, align 8, !dbg !155
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !155
  store i64 %call9, ptr %field11, align 8, !dbg !155
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !155
  store i64 0, ptr %field12, align 8, !dbg !155
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !155
  %call13 = call i64 @List.push(i64 %fields10, i64 %struct.i64), !dbg !155
  %fi14 = load i64, ptr %fi, align 8, !dbg !157
  %add = add i64 %fi14, 1, !dbg !157
  store i64 %add, ptr %fi, align 8, !dbg !157
  br label %while.cond, !dbg !157

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !158
  %call15 = call i64 @List.new(), !dbg !158
  store i64 %call15, ptr %tparams, align 8, !dbg !158
    #dbg_declare(ptr %tparams, !127, !DIExpression(), !159)
  %d16 = load i64, ptr %d, align 8, !dbg !160
  %call17 = call i64 @StructDecl.__field_get_type_params(i64 %d16), !dbg !160
  %tplist = alloca i64, align 8, !dbg !160
  store i64 %call17, ptr %tplist, align 8, !dbg !160
    #dbg_declare(ptr %tplist, !128, !DIExpression(), !161)
  %call18 = call i64 @List.len(i64 %call17), !dbg !162
  %tpcount = alloca i64, align 8, !dbg !162
  store i64 %call18, ptr %tpcount, align 8, !dbg !162
    #dbg_declare(ptr %tpcount, !129, !DIExpression(), !163)
  %ti = alloca i64, align 8, !dbg !164
  store i64 0, ptr %ti, align 8, !dbg !164
    #dbg_declare(ptr %ti, !130, !DIExpression(), !165)
  br label %while.cond19, !dbg !166

while.cond19:                                     ; preds = %while.end35, %while.end
  %ti22 = load i64, ptr %ti, align 8, !dbg !166
  %lt23 = icmp slt i64 %ti22, %call18, !dbg !166
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !166
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !166
  br i1 %cond25, label %while.body20, label %while.end21, !dbg !166

while.body20:                                     ; preds = %while.cond19
  %ti26 = load i64, ptr %ti, align 8, !dbg !167
  %idx27 = call i64 @List.__index(i64 %call17, i64 %ti26), !dbg !167
  %tp = alloca i64, align 8, !dbg !167
  store i64 %idx27, ptr %tp, align 8, !dbg !167
    #dbg_declare(ptr %tp, !131, !DIExpression(), !168)
  %tparams28 = load i64, ptr %tparams, align 8, !dbg !167
  %call29 = call i64 @TypeParam.__field_get_name(i64 %idx27), !dbg !167
  %call30 = call i64 @List.push(i64 %tparams28, i64 %call29), !dbg !167
  %call31 = call i64 @TypeParam.__field_get_bounds(i64 %idx27), !dbg !169
  %tp_bounds = alloca i64, align 8, !dbg !169
  store i64 %call31, ptr %tp_bounds, align 8, !dbg !169
    #dbg_declare(ptr %tp_bounds, !132, !DIExpression(), !170)
  %call32 = call i64 @List.len(i64 %call31), !dbg !171
  %bcount = alloca i64, align 8, !dbg !171
  store i64 %call32, ptr %bcount, align 8, !dbg !171
    #dbg_declare(ptr %bcount, !133, !DIExpression(), !172)
  %bi = alloca i64, align 8, !dbg !173
  store i64 0, ptr %bi, align 8, !dbg !173
    #dbg_declare(ptr %bi, !134, !DIExpression(), !174)
  br label %while.cond33, !dbg !175

while.end21:                                      ; preds = %while.cond19
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !176
  %d66 = load i64, ptr %d, align 8, !dbg !176
  %xm.ptr = inttoptr i64 %d66 to ptr, !dbg !176
  %fget = call i64 @StructDecl.__field_get_name(ptr %xm.ptr), !dbg !176
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !176
  store i64 %fget, ptr %field67, align 8, !dbg !176
  %fields68 = load i64, ptr %fields, align 8, !dbg !176
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !176
  store i64 %fields68, ptr %field69, align 8, !dbg !176
  %tparams70 = load i64, ptr %tparams, align 8, !dbg !176
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !176
  store i64 %tparams70, ptr %field71, align 8, !dbg !176
  %struct.i6472 = ptrtoint ptr %struct65 to i64, !dbg !176
  %enum.ptr = call ptr @Type.Struct(i64 %struct.i6472), !dbg !176
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !176
  %st = alloca i64, align 8, !dbg !176
  store i64 %enum.i64, ptr %st, align 8, !dbg !176
    #dbg_declare(ptr %st, !139, !DIExpression(), !177)
  %self73 = load ptr, ptr %self, align 8, !dbg !176
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !176
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !176
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !176
  %types = load i64, ptr %field76, align 8, !dbg !176
  %d77 = load i64, ptr %d, align 8, !dbg !176
  %xm.ptr78 = inttoptr i64 %d77 to ptr, !dbg !176
  %fget79 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr78), !dbg !176
  %call80 = call i64 @Map.set(i64 %types, i64 %fget79, i64 %enum.i64), !dbg !176
  ret void, !dbg !176

while.cond33:                                     ; preds = %merge, %while.body20
  %bi36 = load i64, ptr %bi, align 8, !dbg !175
  %lt37 = icmp slt i64 %bi36, %call32, !dbg !175
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !175
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !175
  br i1 %cond39, label %while.body34, label %while.end35, !dbg !175

while.body34:                                     ; preds = %while.cond33
  %bi40 = load i64, ptr %bi, align 8, !dbg !178
  %idx41 = call i64 @List.__index(i64 %call31, i64 %bi40), !dbg !178
  %bound = alloca i64, align 8, !dbg !178
  store i64 %idx41, ptr %bound, align 8, !dbg !178
    #dbg_declare(ptr %bound, !135, !DIExpression(), !179)
  %self42 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6443 = ptrtoint ptr %self42 to i64, !dbg !180
  %call44 = call i64 @Checker.resolve_bound_name(i64 %v.i6443, i64 %idx41), !dbg !180
  %bname = alloca i64, align 8, !dbg !180
  store i64 %call44, ptr %bname, align 8, !dbg !180
    #dbg_declare(ptr %bname, !136, !DIExpression(), !181)
  %streq = call i64 @str_eq(i64 %call44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !180
  %strne = zext i1 %strne.cmp to i64, !dbg !180
  %cond45 = trunc i64 %strne to i1, !dbg !180
  br i1 %cond45, label %then, label %else, !dbg !180

while.end35:                                      ; preds = %while.cond33
  %ti63 = load i64, ptr %ti, align 8, !dbg !182
  %add64 = add i64 %ti63, 1, !dbg !182
  store i64 %add64, ptr %ti, align 8, !dbg !182
  br label %while.cond19, !dbg !182

then:                                             ; preds = %while.body34
  %self46 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !183
  %s.ptr = inttoptr i64 %v.i6447 to ptr, !dbg !183
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !183
  %traits = load i64, ptr %field48, align 8, !dbg !183
  %call49 = call i64 @Map.get(i64 %traits, i64 %call44), !dbg !183
  %found = alloca i64, align 8, !dbg !183
  store i64 %call49, ptr %found, align 8, !dbg !183
    #dbg_declare(ptr %found, !137, !DIExpression(), !184)
  %match.res = alloca i64, align 8, !dbg !183
  store i64 0, ptr %match.res, align 8, !dbg !183
  %tag = and i64 %call49, 255, !dbg !183
  %tag.val = call i64 @Option.Some(), !dbg !183
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !183
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !183

else:                                             ; preds = %while.body34
  br label %merge, !dbg !185

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !185
  %bi61 = load i64, ptr %bi, align 8, !dbg !186
  %add62 = add i64 %bi61, 1, !dbg !186
  store i64 %add62, ptr %bi, align 8, !dbg !186
  br label %while.cond33, !dbg !186

match.end:                                        ; preds = %match.arm50, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !185
  br label %merge, !dbg !185

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call49, 8, !dbg !183
  br label %match.end, !dbg !183

match.next:                                       ; preds = %then
  %tag.val51 = call i64 @Option.None(), !dbg !183
  %match.cmp52 = icmp eq i64 %tag, %tag.val51, !dbg !183
  br i1 %match.cmp52, label %match.arm50, label %match.end, !dbg !183

match.arm50:                                      ; preds = %match.next
  %d53 = load i64, ptr %d, align 8, !dbg !185
  %call54 = call i64 @StructDecl.__field_get_pos(i64 %d53), !dbg !185
  %spos = alloca i64, align 8, !dbg !185
  store i64 %call54, ptr %spos, align 8, !dbg !185
    #dbg_declare(ptr %spos, !138, !DIExpression(), !187)
  %self55 = load ptr, ptr %self, align 8, !dbg !185
  %v.i6456 = ptrtoint ptr %self55 to i64, !dbg !185
  %istr = call ptr @__vela_i64_to_string(i64 %call44), !dbg !185
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !185
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !185
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !185
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !185
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !185
  %a.ptr = inttoptr i64 %v.i6456 to ptr, !dbg !185
  %a.ptr59 = inttoptr i64 %call54 to ptr, !dbg !185
  %a.ptr60 = inttoptr i64 %concat.i6458 to ptr, !dbg !185
  call void @Checker.error(ptr %a.ptr, ptr %a.ptr59, ptr %a.ptr60), !dbg !185
  store i64 0, ptr %match.res, align 8, !dbg !185
  br label %match.end, !dbg !185
}

declare ptr @Decl.Enum(i64)

define void @Checker.register_enum(ptr %0, ptr %1) !dbg !188 {
entry:
  %self = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %self, align 8, !dbg !176
  %d = alloca ptr, align 8, !dbg !176
  store ptr %1, ptr %d, align 8, !dbg !176
  %variants = alloca i64, align 8, !dbg !207
  %call = call i64 @List.new(), !dbg !207
  store i64 %call, ptr %variants, align 8, !dbg !207
    #dbg_declare(ptr %variants, !190, !DIExpression(), !208)
  %d1 = load i64, ptr %d, align 8, !dbg !209
  %call2 = call i64 @EnumDecl.__field_get_variants(i64 %d1), !dbg !209
  %vlist = alloca i64, align 8, !dbg !209
  store i64 %call2, ptr %vlist, align 8, !dbg !209
    #dbg_declare(ptr %vlist, !191, !DIExpression(), !210)
  %call3 = call i64 @List.len(i64 %call2), !dbg !211
  %vcount = alloca i64, align 8, !dbg !211
  store i64 %call3, ptr %vcount, align 8, !dbg !211
    #dbg_declare(ptr %vcount, !192, !DIExpression(), !212)
  %vi = alloca i64, align 8, !dbg !213
  store i64 0, ptr %vi, align 8, !dbg !213
    #dbg_declare(ptr %vi, !193, !DIExpression(), !214)
  br label %while.cond, !dbg !215

while.cond:                                       ; preds = %while.end11, %entry
  %vi4 = load i64, ptr %vi, align 8, !dbg !215
  %lt = icmp slt i64 %vi4, %call3, !dbg !215
  %lt.i64 = zext i1 %lt to i64, !dbg !215
  %cond = trunc i64 %lt.i64 to i1, !dbg !215
  br i1 %cond, label %while.body, label %while.end, !dbg !215

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !216
  %idx = call i64 @List.__index(i64 %call2, i64 %vi5), !dbg !216
  %v = alloca i64, align 8, !dbg !216
  store i64 %idx, ptr %v, align 8, !dbg !216
    #dbg_declare(ptr %v, !194, !DIExpression(), !217)
  %vtypes = alloca i64, align 8, !dbg !218
  %call6 = call i64 @List.new(), !dbg !218
  store i64 %call6, ptr %vtypes, align 8, !dbg !218
    #dbg_declare(ptr %vtypes, !195, !DIExpression(), !219)
  %call7 = call i64 @VariantDecl.__field_get_types(i64 %idx), !dbg !220
  %vtlist = alloca i64, align 8, !dbg !220
  store i64 %call7, ptr %vtlist, align 8, !dbg !220
    #dbg_declare(ptr %vtlist, !196, !DIExpression(), !221)
  %call8 = call i64 @List.len(i64 %call7), !dbg !222
  %vtcount = alloca i64, align 8, !dbg !222
  store i64 %call8, ptr %vtcount, align 8, !dbg !222
    #dbg_declare(ptr %vtcount, !197, !DIExpression(), !223)
  %vti = alloca i64, align 8, !dbg !224
  store i64 0, ptr %vti, align 8, !dbg !224
    #dbg_declare(ptr %vti, !198, !DIExpression(), !225)
  br label %while.cond9, !dbg !226

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !227
  %call30 = call i64 @List.new(), !dbg !227
  store i64 %call30, ptr %tparams, align 8, !dbg !227
    #dbg_declare(ptr %tparams, !201, !DIExpression(), !228)
  %d31 = load i64, ptr %d, align 8, !dbg !229
  %call32 = call i64 @EnumDecl.__field_get_type_params(i64 %d31), !dbg !229
  %tplist = alloca i64, align 8, !dbg !229
  store i64 %call32, ptr %tplist, align 8, !dbg !229
    #dbg_declare(ptr %tplist, !202, !DIExpression(), !230)
  %call33 = call i64 @List.len(i64 %call32), !dbg !231
  %tpcount = alloca i64, align 8, !dbg !231
  store i64 %call33, ptr %tpcount, align 8, !dbg !231
    #dbg_declare(ptr %tpcount, !203, !DIExpression(), !232)
  %ti = alloca i64, align 8, !dbg !233
  store i64 0, ptr %ti, align 8, !dbg !233
    #dbg_declare(ptr %ti, !204, !DIExpression(), !234)
  br label %while.cond34, !dbg !235

while.cond9:                                      ; preds = %while.body10, %while.body
  %vti12 = load i64, ptr %vti, align 8, !dbg !226
  %lt13 = icmp slt i64 %vti12, %call8, !dbg !226
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !226
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !226
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !226

while.body10:                                     ; preds = %while.cond9
  %vti16 = load i64, ptr %vti, align 8, !dbg !236
  %idx17 = call i64 @List.__index(i64 %call7, i64 %vti16), !dbg !236
  %t = alloca i64, align 8, !dbg !236
  store i64 %idx17, ptr %t, align 8, !dbg !236
    #dbg_declare(ptr %t, !199, !DIExpression(), !237)
  %vtypes18 = load i64, ptr %vtypes, align 8, !dbg !236
  %self19 = load ptr, ptr %self, align 8, !dbg !236
  %v.i64 = ptrtoint ptr %self19 to i64, !dbg !236
  %call20 = call i64 @Checker.resolve_type(i64 %v.i64, i64 %idx17), !dbg !236
  %call21 = call i64 @List.push(i64 %vtypes18, i64 %call20), !dbg !236
  %vti22 = load i64, ptr %vti, align 8, !dbg !238
  %add = add i64 %vti22, 1, !dbg !238
  store i64 %add, ptr %vti, align 8, !dbg !238
  br label %while.cond9, !dbg !238

while.end11:                                      ; preds = %while.cond9
  %call23 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !239
  %vname = alloca i64, align 8, !dbg !239
  store i64 %call23, ptr %vname, align 8, !dbg !239
    #dbg_declare(ptr %vname, !200, !DIExpression(), !240)
  %variants24 = load i64, ptr %variants, align 8, !dbg !239
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !239
  store i64 %call23, ptr %field, align 8, !dbg !239
  %vtypes25 = load i64, ptr %vtypes, align 8, !dbg !239
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !239
  store i64 %vtypes25, ptr %field26, align 8, !dbg !239
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !239
  %call27 = call i64 @List.push(i64 %variants24, i64 %struct.i64), !dbg !239
  %vi28 = load i64, ptr %vi, align 8, !dbg !241
  %add29 = add i64 %vi28, 1, !dbg !241
  store i64 %add29, ptr %vi, align 8, !dbg !241
  br label %while.cond, !dbg !241

while.cond34:                                     ; preds = %while.body35, %while.end
  %ti37 = load i64, ptr %ti, align 8, !dbg !235
  %lt38 = icmp slt i64 %ti37, %call33, !dbg !235
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !235
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !235
  br i1 %cond40, label %while.body35, label %while.end36, !dbg !235

while.body35:                                     ; preds = %while.cond34
  %ti41 = load i64, ptr %ti, align 8, !dbg !242
  %idx42 = call i64 @List.__index(i64 %call32, i64 %ti41), !dbg !242
  %tp = alloca i64, align 8, !dbg !242
  store i64 %idx42, ptr %tp, align 8, !dbg !242
    #dbg_declare(ptr %tp, !205, !DIExpression(), !243)
  %tparams43 = load i64, ptr %tparams, align 8, !dbg !242
  %call44 = call i64 @TypeParam.__field_get_name(i64 %idx42), !dbg !242
  %call45 = call i64 @List.push(i64 %tparams43, i64 %call44), !dbg !242
  %ti46 = load i64, ptr %ti, align 8, !dbg !244
  %add47 = add i64 %ti46, 1, !dbg !244
  store i64 %add47, ptr %ti, align 8, !dbg !244
  br label %while.cond34, !dbg !244

while.end36:                                      ; preds = %while.cond34
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !245
  %d49 = load i64, ptr %d, align 8, !dbg !245
  %xm.ptr = inttoptr i64 %d49 to ptr, !dbg !245
  %fget = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr), !dbg !245
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !245
  store i64 %fget, ptr %field50, align 8, !dbg !245
  %variants51 = load i64, ptr %variants, align 8, !dbg !245
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !245
  store i64 %variants51, ptr %field52, align 8, !dbg !245
  %tparams53 = load i64, ptr %tparams, align 8, !dbg !245
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !245
  store i64 %tparams53, ptr %field54, align 8, !dbg !245
  %struct.i6455 = ptrtoint ptr %struct48 to i64, !dbg !245
  %enum.ptr = call ptr @Type.Enum(i64 %struct.i6455), !dbg !245
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !245
  %et = alloca i64, align 8, !dbg !245
  store i64 %enum.i64, ptr %et, align 8, !dbg !245
    #dbg_declare(ptr %et, !206, !DIExpression(), !246)
  %self56 = load ptr, ptr %self, align 8, !dbg !245
  %v.i6457 = ptrtoint ptr %self56 to i64, !dbg !245
  %s.ptr = inttoptr i64 %v.i6457 to ptr, !dbg !245
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !245
  %types = load i64, ptr %field58, align 8, !dbg !245
  %d59 = load i64, ptr %d, align 8, !dbg !245
  %xm.ptr60 = inttoptr i64 %d59 to ptr, !dbg !245
  %fget61 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr60), !dbg !245
  %call62 = call i64 @Map.set(i64 %types, i64 %fget61, i64 %enum.i64), !dbg !245
  ret void, !dbg !245
}

declare ptr @Decl.Fn(i64)

define void @Checker.register_func(ptr %0, ptr %1) !dbg !247 {
entry:
  %self = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %self, align 8, !dbg !245
  %d = alloca ptr, align 8, !dbg !245
  store ptr %1, ptr %d, align 8, !dbg !245
  %self1 = load ptr, ptr %self, align 8, !dbg !276
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !276
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !276
  %foreign_fns = load i64, ptr %field, align 8, !dbg !276
  %d2 = load i64, ptr %d, align 8, !dbg !276
  %xm.ptr = inttoptr i64 %d2 to ptr, !dbg !276
  %fget = call i64 @FnDecl.__field_get_name(ptr %xm.ptr), !dbg !276
  %call = call i64 @Map.get(i64 %foreign_fns, i64 %fget), !dbg !276
  %dup_foreign = alloca i64, align 8, !dbg !276
  store i64 %call, ptr %dup_foreign, align 8, !dbg !276
    #dbg_declare(ptr %dup_foreign, !249, !DIExpression(), !277)
  %match.res = alloca i64, align 8, !dbg !276
  store i64 0, ptr %match.res, align 8, !dbg !276
  %tag = and i64 %call, 255, !dbg !276
  %tag.val = call i64 @Option.Some(), !dbg !276
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !276
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !276

match.end:                                        ; preds = %match.arm18, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !278
  %tparams = alloca i64, align 8, !dbg !279
  %call21 = call i64 @List.new(), !dbg !279
  store i64 %call21, ptr %tparams, align 8, !dbg !279
    #dbg_declare(ptr %tparams, !251, !DIExpression(), !280)
  %d22 = load i64, ptr %d, align 8, !dbg !281
  %xm.ptr23 = inttoptr i64 %d22 to ptr, !dbg !281
  %fget24 = call i64 @FnDecl.__field_get_type_params(ptr %xm.ptr23), !dbg !281
  %tplist = alloca i64, align 8, !dbg !281
  store i64 %fget24, ptr %tplist, align 8, !dbg !281
    #dbg_declare(ptr %tplist, !252, !DIExpression(), !282)
  %call25 = call i64 @List.len(i64 %fget24), !dbg !283
  %tpcount = alloca i64, align 8, !dbg !283
  store i64 %call25, ptr %tpcount, align 8, !dbg !283
    #dbg_declare(ptr %tpcount, !253, !DIExpression(), !284)
  %ti = alloca i64, align 8, !dbg !285
  store i64 0, ptr %ti, align 8, !dbg !285
    #dbg_declare(ptr %ti, !254, !DIExpression(), !286)
  br label %while.cond, !dbg !287

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !276
  %d3 = load i64, ptr %d, align 8, !dbg !288
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !288
  %fget5 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr4), !dbg !288
  %a.ptr = inttoptr i64 %fget5 to ptr, !dbg !288
  %call6 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !288
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !288
  %a.ptr7 = inttoptr i64 %r.nat to ptr, !dbg !288
  %call8 = call ptr @__vela_string_concat(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !288
  %msg = alloca i64, align 8, !dbg !288
  store i64 %r.nat9, ptr %msg, align 8, !dbg !288
    #dbg_declare(ptr %msg, !250, !DIExpression(), !289)
  %self10 = load ptr, ptr %self, align 8, !dbg !288
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !288
  %d12 = load i64, ptr %d, align 8, !dbg !288
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !288
  %fget14 = call i64 @FnDecl.__field_get_pos(ptr %xm.ptr13), !dbg !288
  %a.ptr15 = inttoptr i64 %v.i6411 to ptr, !dbg !288
  %a.ptr16 = inttoptr i64 %fget14 to ptr, !dbg !288
  %a.ptr17 = inttoptr i64 %r.nat9 to ptr, !dbg !288
  call void @Checker.error(ptr %a.ptr15, ptr %a.ptr16, ptr %a.ptr17), !dbg !288
  ret void, !dbg !278

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !278
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !278
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !278

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !278

while.cond:                                       ; preds = %while.end43, %match.end
  %ti26 = load i64, ptr %ti, align 8, !dbg !287
  %lt = icmp slt i64 %ti26, %call25, !dbg !287
  %lt.i64 = zext i1 %lt to i64, !dbg !287
  %cond = trunc i64 %lt.i64 to i1, !dbg !287
  br i1 %cond, label %while.body, label %while.end, !dbg !287

while.body:                                       ; preds = %while.cond
  %ti27 = load i64, ptr %ti, align 8, !dbg !290
  %idx = call i64 @List.__index(i64 %fget24, i64 %ti27), !dbg !290
  %tp = alloca i64, align 8, !dbg !290
  store i64 %idx, ptr %tp, align 8, !dbg !290
    #dbg_declare(ptr %tp, !255, !DIExpression(), !291)
  %call28 = call i64 @TypeParam.__field_get_name(i64 %idx), !dbg !292
  %tp_name = alloca i64, align 8, !dbg !292
  store i64 %call28, ptr %tp_name, align 8, !dbg !292
    #dbg_declare(ptr %tp_name, !256, !DIExpression(), !293)
  %tparams29 = load i64, ptr %tparams, align 8, !dbg !292
  %call30 = call i64 @List.push(i64 %tparams29, i64 %call28), !dbg !292
  %self31 = load ptr, ptr %self, align 8, !dbg !292
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !292
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !292
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !292
  %types = load i64, ptr %field34, align 8, !dbg !292
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !292
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !292
  store i64 %call28, ptr %field35, align 8, !dbg !292
  %call36 = call i64 @List.new(), !dbg !292
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !292
  store i64 %call36, ptr %field37, align 8, !dbg !292
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !292
  %enum.ptr = call ptr @Type.TypeParam(i64 %struct.i64), !dbg !292
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !292
  %call38 = call i64 @Map.set(i64 %types, i64 %call28, i64 %enum.i64), !dbg !292
  %call39 = call i64 @TypeParam.__field_get_bounds(i64 %idx), !dbg !294
  %tp_bounds = alloca i64, align 8, !dbg !294
  store i64 %call39, ptr %tp_bounds, align 8, !dbg !294
    #dbg_declare(ptr %tp_bounds, !257, !DIExpression(), !295)
  %call40 = call i64 @List.len(i64 %call39), !dbg !296
  %bcount = alloca i64, align 8, !dbg !296
  store i64 %call40, ptr %bcount, align 8, !dbg !296
    #dbg_declare(ptr %bcount, !258, !DIExpression(), !297)
  %bi = alloca i64, align 8, !dbg !298
  store i64 0, ptr %bi, align 8, !dbg !298
    #dbg_declare(ptr %bi, !259, !DIExpression(), !299)
  br label %while.cond41, !dbg !300

while.end:                                        ; preds = %while.cond
  %params = alloca i64, align 8, !dbg !301
  %call71 = call i64 @List.new(), !dbg !301
  store i64 %call71, ptr %params, align 8, !dbg !301
    #dbg_declare(ptr %params, !262, !DIExpression(), !302)
  %d72 = load i64, ptr %d, align 8, !dbg !303
  %xm.ptr73 = inttoptr i64 %d72 to ptr, !dbg !303
  %fget74 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr73), !dbg !303
  %plist = alloca i64, align 8, !dbg !303
  store i64 %fget74, ptr %plist, align 8, !dbg !303
    #dbg_declare(ptr %plist, !263, !DIExpression(), !304)
  %call75 = call i64 @List.len(i64 %fget74), !dbg !305
  %pcount = alloca i64, align 8, !dbg !305
  store i64 %call75, ptr %pcount, align 8, !dbg !305
    #dbg_declare(ptr %pcount, !264, !DIExpression(), !306)
  %pi = alloca i64, align 8, !dbg !307
  store i64 0, ptr %pi, align 8, !dbg !307
    #dbg_declare(ptr %pi, !265, !DIExpression(), !308)
  br label %while.cond76, !dbg !309

while.cond41:                                     ; preds = %merge, %while.body
  %bi44 = load i64, ptr %bi, align 8, !dbg !300
  %lt45 = icmp slt i64 %bi44, %call40, !dbg !300
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !300
  %cond47 = trunc i64 %lt.i6446 to i1, !dbg !300
  br i1 %cond47, label %while.body42, label %while.end43, !dbg !300

while.body42:                                     ; preds = %while.cond41
  %bi48 = load i64, ptr %bi, align 8, !dbg !310
  %idx49 = call i64 @List.__index(i64 %call39, i64 %bi48), !dbg !310
  %bound = alloca i64, align 8, !dbg !310
  store i64 %idx49, ptr %bound, align 8, !dbg !310
    #dbg_declare(ptr %bound, !260, !DIExpression(), !311)
  %self50 = load ptr, ptr %self, align 8, !dbg !312
  %v.i6451 = ptrtoint ptr %self50 to i64, !dbg !312
  %call52 = call i64 @Checker.resolve_bound_name(i64 %v.i6451, i64 %idx49), !dbg !312
  %bname = alloca i64, align 8, !dbg !312
  store i64 %call52, ptr %bname, align 8, !dbg !312
    #dbg_declare(ptr %bname, !261, !DIExpression(), !313)
  %streq = call i64 @str_eq(i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !312
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !312
  %strne = zext i1 %strne.cmp to i64, !dbg !312
  %cond53 = trunc i64 %strne to i1, !dbg !312
  br i1 %cond53, label %then, label %else, !dbg !312

while.end43:                                      ; preds = %while.cond41
  %ti69 = load i64, ptr %ti, align 8, !dbg !314
  %add70 = add i64 %ti69, 1, !dbg !314
  store i64 %add70, ptr %ti, align 8, !dbg !314
  br label %while.cond, !dbg !314

then:                                             ; preds = %while.body42
  %self54 = load ptr, ptr %self, align 8, !dbg !312
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !312
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !312
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 7, !dbg !312
  %func_bounds = load i64, ptr %field57, align 8, !dbg !312
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !312
  %d59 = load i64, ptr %d, align 8, !dbg !312
  %xm.ptr60 = inttoptr i64 %d59 to ptr, !dbg !312
  %fget61 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr60), !dbg !312
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !312
  store i64 %fget61, ptr %field62, align 8, !dbg !312
  %ti63 = load i64, ptr %ti, align 8, !dbg !312
  %field64 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !312
  store i64 %ti63, ptr %field64, align 8, !dbg !312
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 2, !dbg !312
  store i64 %call52, ptr %field65, align 8, !dbg !312
  %struct.i6466 = ptrtoint ptr %struct58 to i64, !dbg !312
  %call67 = call i64 @List.push(i64 %func_bounds, i64 %struct.i6466), !dbg !312
  br label %merge, !dbg !312

else:                                             ; preds = %while.body42
  br label %merge, !dbg !312

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call67, %then ], [ 0, %else ], !dbg !312
  %bi68 = load i64, ptr %bi, align 8, !dbg !315
  %add = add i64 %bi68, 1, !dbg !315
  store i64 %add, ptr %bi, align 8, !dbg !315
  br label %while.cond41, !dbg !315

while.cond76:                                     ; preds = %while.body77, %while.end
  %pi79 = load i64, ptr %pi, align 8, !dbg !309
  %lt80 = icmp slt i64 %pi79, %call75, !dbg !309
  %lt.i6481 = zext i1 %lt80 to i64, !dbg !309
  %cond82 = trunc i64 %lt.i6481 to i1, !dbg !309
  br i1 %cond82, label %while.body77, label %while.end78, !dbg !309

while.body77:                                     ; preds = %while.cond76
  %pi83 = load i64, ptr %pi, align 8, !dbg !316
  %idx84 = call i64 @List.__index(i64 %fget74, i64 %pi83), !dbg !316
  %p = alloca i64, align 8, !dbg !316
  store i64 %idx84, ptr %p, align 8, !dbg !316
    #dbg_declare(ptr %p, !266, !DIExpression(), !317)
  %call85 = call i64 @Param.__field_get_type_expr(i64 %idx84), !dbg !318
  %pte = alloca i64, align 8, !dbg !318
  store i64 %call85, ptr %pte, align 8, !dbg !318
    #dbg_declare(ptr %pte, !267, !DIExpression(), !319)
  %params86 = load i64, ptr %params, align 8, !dbg !318
  %self87 = load ptr, ptr %self, align 8, !dbg !318
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !318
  %call89 = call i64 @Checker.resolve_type(i64 %v.i6488, i64 %call85), !dbg !318
  %call90 = call i64 @List.push(i64 %params86, i64 %call89), !dbg !318
  %pi91 = load i64, ptr %pi, align 8, !dbg !320
  %add92 = add i64 %pi91, 1, !dbg !320
  store i64 %add92, ptr %pi, align 8, !dbg !320
  br label %while.cond76, !dbg !320

while.end78:                                      ; preds = %while.cond76
  %ret = alloca i64, align 8, !dbg !321
  %call93 = call i64 @mk_void(), !dbg !321
  store i64 %call93, ptr %ret, align 8, !dbg !321
    #dbg_declare(ptr %ret, !268, !DIExpression(), !322)
  %d94 = load i64, ptr %d, align 8, !dbg !321
  %xm.ptr95 = inttoptr i64 %d94 to ptr, !dbg !321
  %fget96 = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr95), !dbg !321
  %match.res97 = alloca i64, align 8, !dbg !321
  store i64 0, ptr %match.res97, align 8, !dbg !321
  %tag98 = and i64 %fget96, 255, !dbg !321
  %tag.val101 = call i64 @Option.Some(), !dbg !321
  %match.cmp102 = icmp eq i64 %tag98, %tag.val101, !dbg !321
  br i1 %match.cmp102, label %match.arm100, label %match.next103, !dbg !321

match.end99:                                      ; preds = %match.arm116, %match.next103, %match.arm100
  %match.val127 = load i64, ptr %match.res97, align 8, !dbg !323
  %effects = alloca i64, align 8, !dbg !324
  %call128 = call i64 @List.new(), !dbg !324
  store i64 %call128, ptr %effects, align 8, !dbg !324
    #dbg_declare(ptr %effects, !269, !DIExpression(), !325)
  %d129 = load i64, ptr %d, align 8, !dbg !324
  %xm.ptr130 = inttoptr i64 %d129 to ptr, !dbg !324
  %fget131 = call i64 @FnDecl.__field_get_effect(ptr %xm.ptr130), !dbg !324
  %match.res132 = alloca i64, align 8, !dbg !324
  store i64 0, ptr %match.res132, align 8, !dbg !324
  %tag133 = and i64 %fget131, 255, !dbg !324
  %tag.val136 = call i64 @Option.Some(), !dbg !324
  %match.cmp137 = icmp eq i64 %tag133, %tag.val136, !dbg !324
  br i1 %match.cmp137, label %match.arm135, label %match.next138, !dbg !324

match.arm100:                                     ; preds = %while.end78
  %payload104 = ashr i64 %fget96, 8, !dbg !321
  %self105 = load ptr, ptr %self, align 8, !dbg !323
  %v.i64106 = ptrtoint ptr %self105 to i64, !dbg !323
  %call107 = call i64 @Checker.resolve_type(i64 %v.i64106, i64 %payload104), !dbg !323
  store i64 %call107, ptr %ret, align 8, !dbg !323
  %self108 = load ptr, ptr %self, align 8, !dbg !323
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !323
  %d110 = load i64, ptr %d, align 8, !dbg !323
  %xm.ptr111 = inttoptr i64 %d110 to ptr, !dbg !323
  %fget112 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr111), !dbg !323
  %a.ptr113 = inttoptr i64 %v.i64109 to ptr, !dbg !323
  %a.ptr114 = inttoptr i64 %fget112 to ptr, !dbg !323
  %a.ptr115 = inttoptr i64 %payload104 to ptr, !dbg !323
  call void @Checker.classify_ret_kind(ptr %a.ptr113, ptr %a.ptr114, ptr %a.ptr115), !dbg !323
  store i64 0, ptr %match.res97, align 8, !dbg !323
  br label %match.end99, !dbg !323

match.next103:                                    ; preds = %while.end78
  %tag.val117 = call i64 @Option.None(), !dbg !323
  %match.cmp118 = icmp eq i64 %tag98, %tag.val117, !dbg !323
  br i1 %match.cmp118, label %match.arm116, label %match.end99, !dbg !323

match.arm116:                                     ; preds = %match.next103
  %self119 = load ptr, ptr %self, align 8, !dbg !323
  %v.i64120 = ptrtoint ptr %self119 to i64, !dbg !323
  %s.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !323
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 16, !dbg !323
  %func_ret_kinds = load i64, ptr %field122, align 8, !dbg !323
  %d123 = load i64, ptr %d, align 8, !dbg !323
  %xm.ptr124 = inttoptr i64 %d123 to ptr, !dbg !323
  %fget125 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr124), !dbg !323
  %call126 = call i64 @Map.set(i64 %func_ret_kinds, i64 %fget125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !323
  store i64 %call126, ptr %match.res97, align 8, !dbg !323
  br label %match.end99, !dbg !323

match.end134:                                     ; preds = %match.arm142, %match.next138, %match.arm135
  %match.val145 = load i64, ptr %match.res132, align 8, !dbg !324
  %d146 = load i64, ptr %d, align 8, !dbg !326
  %call147 = call i64 @FnDecl.__field_get_annotations(i64 %d146), !dbg !326
  %ann_list = alloca i64, align 8, !dbg !326
  store i64 %call147, ptr %ann_list, align 8, !dbg !326
    #dbg_declare(ptr %ann_list, !270, !DIExpression(), !327)
  %call148 = call i64 @List.len(i64 %call147), !dbg !328
  %ann_count = alloca i64, align 8, !dbg !328
  store i64 %call148, ptr %ann_count, align 8, !dbg !328
    #dbg_declare(ptr %ann_count, !271, !DIExpression(), !329)
  %ai = alloca i64, align 8, !dbg !330
  store i64 0, ptr %ai, align 8, !dbg !330
    #dbg_declare(ptr %ai, !272, !DIExpression(), !331)
  br label %while.cond149, !dbg !332

match.arm135:                                     ; preds = %match.end99
  %payload139 = ashr i64 %fget131, 8, !dbg !324
  %effects140 = load i64, ptr %effects, align 8, !dbg !324
  %call141 = call i64 @List.push(i64 %effects140, i64 %payload139), !dbg !324
  store i64 %call141, ptr %match.res132, align 8, !dbg !324
  br label %match.end134, !dbg !324

match.next138:                                    ; preds = %match.end99
  %tag.val143 = call i64 @Option.None(), !dbg !324
  %match.cmp144 = icmp eq i64 %tag133, %tag.val143, !dbg !324
  br i1 %match.cmp144, label %match.arm142, label %match.end134, !dbg !324

match.arm142:                                     ; preds = %match.next138
  br label %match.end134, !dbg !324

while.cond149:                                    ; preds = %merge191, %match.end134
  %ai152 = load i64, ptr %ai, align 8, !dbg !332
  %lt153 = icmp slt i64 %ai152, %call148, !dbg !332
  %lt.i64154 = zext i1 %lt153 to i64, !dbg !332
  %cond155 = trunc i64 %lt.i64154 to i1, !dbg !332
  br i1 %cond155, label %while.body150, label %while.end151, !dbg !332

while.body150:                                    ; preds = %while.cond149
  %ai156 = load i64, ptr %ai, align 8, !dbg !333
  %idx157 = call i64 @List.__index(i64 %call147, i64 %ai156), !dbg !333
  %ann = alloca i64, align 8, !dbg !333
  store i64 %idx157, ptr %ann, align 8, !dbg !333
    #dbg_declare(ptr %ann, !273, !DIExpression(), !334)
  %call158 = call i64 @str_eq(i64 %idx157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !333
  %cond159 = trunc i64 %call158 to i1, !dbg !333
  br i1 %cond159, label %then160, label %else161, !dbg !333

while.end151:                                     ; preds = %while.cond149
  %struct203 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !335
  %d204 = load i64, ptr %d, align 8, !dbg !335
  %xm.ptr205 = inttoptr i64 %d204 to ptr, !dbg !335
  %fget206 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr205), !dbg !335
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 0, !dbg !335
  store i64 %fget206, ptr %field207, align 8, !dbg !335
  %params208 = load i64, ptr %params, align 8, !dbg !335
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 1, !dbg !335
  store i64 %params208, ptr %field209, align 8, !dbg !335
  %ret210 = load i64, ptr %ret, align 8, !dbg !335
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 2, !dbg !335
  store i64 %ret210, ptr %field211, align 8, !dbg !335
  %tparams212 = load i64, ptr %tparams, align 8, !dbg !335
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 3, !dbg !335
  store i64 %tparams212, ptr %field213, align 8, !dbg !335
  %effects214 = load i64, ptr %effects, align 8, !dbg !335
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 4, !dbg !335
  store i64 %effects214, ptr %field215, align 8, !dbg !335
  %struct.i64216 = ptrtoint ptr %struct203 to i64, !dbg !335
  %fi = alloca i64, align 8, !dbg !335
  store i64 %struct.i64216, ptr %fi, align 8, !dbg !335
    #dbg_declare(ptr %fi, !274, !DIExpression(), !336)
  %self217 = load ptr, ptr %self, align 8, !dbg !335
  %v.i64218 = ptrtoint ptr %self217 to i64, !dbg !335
  %s.ptr219 = inttoptr i64 %v.i64218 to ptr, !dbg !335
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr219, i32 0, i32 4, !dbg !335
  %funcs = load i64, ptr %field220, align 8, !dbg !335
  %d221 = load i64, ptr %d, align 8, !dbg !335
  %xm.ptr222 = inttoptr i64 %d221 to ptr, !dbg !335
  %fget223 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr222), !dbg !335
  %call224 = call i64 @Map.set(i64 %funcs, i64 %fget223, i64 %struct.i64216), !dbg !335
  %self225 = load ptr, ptr %self, align 8, !dbg !335
  %v.i64226 = ptrtoint ptr %self225 to i64, !dbg !335
  %s.ptr227 = inttoptr i64 %v.i64226 to ptr, !dbg !335
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr227, i32 0, i32 2, !dbg !335
  %scope = load i64, ptr %field228, align 8, !dbg !335
  %d229 = load i64, ptr %d, align 8, !dbg !335
  %xm.ptr230 = inttoptr i64 %d229 to ptr, !dbg !335
  %fget231 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr230), !dbg !335
  %struct232 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !335
  %d233 = load i64, ptr %d, align 8, !dbg !335
  %xm.ptr234 = inttoptr i64 %d233 to ptr, !dbg !335
  %fget235 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr234), !dbg !335
  %field236 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct232, i32 0, i32 0, !dbg !335
  store i64 %fget235, ptr %field236, align 8, !dbg !335
  %enum.ptr237 = call ptr @Type.Func(i64 %struct.i64216), !dbg !335
  %enum.i64238 = ptrtoint ptr %enum.ptr237 to i64, !dbg !335
  %field239 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct232, i32 0, i32 1, !dbg !335
  store i64 %enum.i64238, ptr %field239, align 8, !dbg !335
  %field240 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct232, i32 0, i32 2, !dbg !335
  store i64 0, ptr %field240, align 8, !dbg !335
  %struct.i64241 = ptrtoint ptr %struct232 to i64, !dbg !335
  %a.ptr242 = inttoptr i64 %scope to ptr, !dbg !335
  %a.ptr243 = inttoptr i64 %fget231 to ptr, !dbg !335
  %a.ptr244 = inttoptr i64 %struct.i64241 to ptr, !dbg !335
  call void @Scope.define(ptr %a.ptr242, ptr %a.ptr243, ptr %a.ptr244), !dbg !335
  %ci = alloca i64, align 8, !dbg !337
  store i64 0, ptr %ci, align 8, !dbg !337
    #dbg_declare(ptr %ci, !275, !DIExpression(), !338)
  br label %while.cond245, !dbg !339

then160:                                          ; preds = %while.body150
  %self163 = load ptr, ptr %self, align 8, !dbg !333
  %v.i64164 = ptrtoint ptr %self163 to i64, !dbg !333
  %s.ptr165 = inttoptr i64 %v.i64164 to ptr, !dbg !333
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 16, !dbg !333
  %func_ret_kinds167 = load i64, ptr %field166, align 8, !dbg !333
  %d168 = load i64, ptr %d, align 8, !dbg !333
  %xm.ptr169 = inttoptr i64 %d168 to ptr, !dbg !333
  %fget170 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr169), !dbg !333
  %call171 = call i64 @Map.set(i64 %func_ret_kinds167, i64 %fget170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !333
  br label %merge162, !dbg !333

else161:                                          ; preds = %while.body150
  br label %merge162, !dbg !333

merge162:                                         ; preds = %else161, %then160
  %ifval172 = phi i64 [ %call171, %then160 ], [ 0, %else161 ], !dbg !333
  %call173 = call i64 @str_eq(i64 %idx157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !333
  %cond174 = trunc i64 %call173 to i1, !dbg !333
  br i1 %cond174, label %then175, label %else176, !dbg !333

then175:                                          ; preds = %merge162
  %self178 = load ptr, ptr %self, align 8, !dbg !333
  %v.i64179 = ptrtoint ptr %self178 to i64, !dbg !333
  %s.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !333
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 17, !dbg !333
  %deprecated_fns = load i64, ptr %field181, align 8, !dbg !333
  %d182 = load i64, ptr %d, align 8, !dbg !333
  %xm.ptr183 = inttoptr i64 %d182 to ptr, !dbg !333
  %fget184 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr183), !dbg !333
  %call185 = call i64 @Map.set(i64 %deprecated_fns, i64 %fget184, i64 1), !dbg !333
  br label %merge177, !dbg !333

else176:                                          ; preds = %merge162
  br label %merge177, !dbg !333

merge177:                                         ; preds = %else176, %then175
  %ifval186 = phi i64 [ %call185, %then175 ], [ 0, %else176 ], !dbg !333
  %call187 = call i64 @str_eq(i64 %idx157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !333
  %cond188 = trunc i64 %call187 to i1, !dbg !333
  br i1 %cond188, label %then189, label %else190, !dbg !333

then189:                                          ; preds = %merge177
  %self192 = load ptr, ptr %self, align 8, !dbg !333
  %v.i64193 = ptrtoint ptr %self192 to i64, !dbg !333
  %s.ptr194 = inttoptr i64 %v.i64193 to ptr, !dbg !333
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 20, !dbg !333
  %stackless_fns = load i64, ptr %field195, align 8, !dbg !333
  %d196 = load i64, ptr %d, align 8, !dbg !333
  %xm.ptr197 = inttoptr i64 %d196 to ptr, !dbg !333
  %fget198 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr197), !dbg !333
  %call199 = call i64 @Map.set(i64 %stackless_fns, i64 %fget198, i64 1), !dbg !333
  br label %merge191, !dbg !333

else190:                                          ; preds = %merge177
  br label %merge191, !dbg !333

merge191:                                         ; preds = %else190, %then189
  %ifval200 = phi i64 [ %call199, %then189 ], [ 0, %else190 ], !dbg !333
  %ai201 = load i64, ptr %ai, align 8, !dbg !340
  %add202 = add i64 %ai201, 1, !dbg !340
  store i64 %add202, ptr %ai, align 8, !dbg !340
  br label %while.cond149, !dbg !340

while.cond245:                                    ; preds = %while.body246, %while.end151
  %ci248 = load i64, ptr %ci, align 8, !dbg !339
  %lt249 = icmp slt i64 %ci248, %call25, !dbg !339
  %lt.i64250 = zext i1 %lt249 to i64, !dbg !339
  %cond251 = trunc i64 %lt.i64250 to i1, !dbg !339
  br i1 %cond251, label %while.body246, label %while.end247, !dbg !339

while.body246:                                    ; preds = %while.cond245
  %self252 = load ptr, ptr %self, align 8, !dbg !339
  %v.i64253 = ptrtoint ptr %self252 to i64, !dbg !339
  %s.ptr254 = inttoptr i64 %v.i64253 to ptr, !dbg !339
  %field255 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr254, i32 0, i32 3, !dbg !339
  %types256 = load i64, ptr %field255, align 8, !dbg !339
  %tparams257 = load i64, ptr %tparams, align 8, !dbg !339
  %ci258 = load i64, ptr %ci, align 8, !dbg !339
  %idx259 = call i64 @List.__index(i64 %tparams257, i64 %ci258), !dbg !339
  %call260 = call i64 @Map.remove(i64 %types256, i64 %idx259), !dbg !339
  %ci261 = load i64, ptr %ci, align 8, !dbg !341
  %add262 = add i64 %ci261, 1, !dbg !341
  store i64 %add262, ptr %ci, align 8, !dbg !341
  br label %while.cond245, !dbg !341

while.end247:                                     ; preds = %while.cond245
  ret void, !dbg !341
}

declare ptr @Decl.Trait(i64)

define void @Checker.register_trait(ptr %0, ptr %1) !dbg !342 {
entry:
  %self = alloca ptr, align 8, !dbg !341
  store ptr %0, ptr %self, align 8, !dbg !341
  %d = alloca ptr, align 8, !dbg !341
  store ptr %1, ptr %d, align 8, !dbg !341
  %d1 = load i64, ptr %d, align 8, !dbg !361
  %call = call i64 @TraitDecl.__field_get_name(i64 %d1), !dbg !361
  %trait_name = alloca i64, align 8, !dbg !361
  store i64 %call, ptr %trait_name, align 8, !dbg !361
    #dbg_declare(ptr %trait_name, !344, !DIExpression(), !362)
  %methods = alloca i64, align 8, !dbg !363
  %call2 = call i64 @List.new(), !dbg !363
  store i64 %call2, ptr %methods, align 8, !dbg !363
    #dbg_declare(ptr %methods, !345, !DIExpression(), !364)
  %d3 = load i64, ptr %d, align 8, !dbg !365
  %call4 = call i64 @TraitDecl.__field_get_methods(i64 %d3), !dbg !365
  %mlist = alloca i64, align 8, !dbg !365
  store i64 %call4, ptr %mlist, align 8, !dbg !365
    #dbg_declare(ptr %mlist, !346, !DIExpression(), !366)
  %call5 = call i64 @List.len(i64 %call4), !dbg !367
  %mcount = alloca i64, align 8, !dbg !367
  store i64 %call5, ptr %mcount, align 8, !dbg !367
    #dbg_declare(ptr %mcount, !347, !DIExpression(), !368)
  %mi = alloca i64, align 8, !dbg !369
  store i64 0, ptr %mi, align 8, !dbg !369
    #dbg_declare(ptr %mi, !348, !DIExpression(), !370)
  br label %while.cond, !dbg !371

while.cond:                                       ; preds = %while.end13, %entry
  %mi6 = load i64, ptr %mi, align 8, !dbg !371
  %lt = icmp slt i64 %mi6, %call5, !dbg !371
  %lt.i64 = zext i1 %lt to i64, !dbg !371
  %cond = trunc i64 %lt.i64 to i1, !dbg !371
  br i1 %cond, label %while.body, label %while.end, !dbg !371

while.body:                                       ; preds = %while.cond
  %mi7 = load i64, ptr %mi, align 8, !dbg !372
  %idx = call i64 @List.__index(i64 %call4, i64 %mi7), !dbg !372
  %m = alloca i64, align 8, !dbg !372
  store i64 %idx, ptr %m, align 8, !dbg !372
    #dbg_declare(ptr %m, !349, !DIExpression(), !373)
  %call8 = call i64 @FnDecl.__field_get_params(i64 %idx), !dbg !374
  %mplist = alloca i64, align 8, !dbg !374
  store i64 %call8, ptr %mplist, align 8, !dbg !374
    #dbg_declare(ptr %mplist, !350, !DIExpression(), !375)
  %call9 = call i64 @List.len(i64 %call8), !dbg !376
  %mpcount = alloca i64, align 8, !dbg !376
  store i64 %call9, ptr %mpcount, align 8, !dbg !376
    #dbg_declare(ptr %mpcount, !351, !DIExpression(), !377)
  %mparams = alloca i64, align 8, !dbg !378
  %call10 = call i64 @List.new(), !dbg !378
  store i64 %call10, ptr %mparams, align 8, !dbg !378
    #dbg_declare(ptr %mparams, !352, !DIExpression(), !379)
  %mpi = alloca i64, align 8, !dbg !380
  store i64 0, ptr %mpi, align 8, !dbg !380
    #dbg_declare(ptr %mpi, !353, !DIExpression(), !381)
  br label %while.cond11, !dbg !382

while.end:                                        ; preds = %while.cond
  %tparams = alloca i64, align 8, !dbg !383
  %call35 = call i64 @List.new(), !dbg !383
  store i64 %call35, ptr %tparams, align 8, !dbg !383
    #dbg_declare(ptr %tparams, !355, !DIExpression(), !384)
  %d36 = load i64, ptr %d, align 8, !dbg !385
  %call37 = call i64 @TraitDecl.__field_get_type_params(i64 %d36), !dbg !385
  %tplist = alloca i64, align 8, !dbg !385
  store i64 %call37, ptr %tplist, align 8, !dbg !385
    #dbg_declare(ptr %tplist, !356, !DIExpression(), !386)
  %call38 = call i64 @List.len(i64 %call37), !dbg !387
  %tpcount = alloca i64, align 8, !dbg !387
  store i64 %call38, ptr %tpcount, align 8, !dbg !387
    #dbg_declare(ptr %tpcount, !357, !DIExpression(), !388)
  %ti = alloca i64, align 8, !dbg !389
  store i64 0, ptr %ti, align 8, !dbg !389
    #dbg_declare(ptr %ti, !358, !DIExpression(), !390)
  br label %while.cond39, !dbg !391

while.cond11:                                     ; preds = %while.body12, %while.body
  %mpi14 = load i64, ptr %mpi, align 8, !dbg !382
  %lt15 = icmp slt i64 %mpi14, %call9, !dbg !382
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !382
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !382
  br i1 %cond17, label %while.body12, label %while.end13, !dbg !382

while.body12:                                     ; preds = %while.cond11
  %mparams18 = load i64, ptr %mparams, align 8, !dbg !382
  %call19 = call i64 @mk_void(), !dbg !382
  %call20 = call i64 @List.push(i64 %mparams18, i64 %call19), !dbg !382
  %mpi21 = load i64, ptr %mpi, align 8, !dbg !392
  %add = add i64 %mpi21, 1, !dbg !392
  store i64 %add, ptr %mpi, align 8, !dbg !392
  br label %while.cond11, !dbg !392

while.end13:                                      ; preds = %while.cond11
  %call22 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !393
  %raw_name = alloca i64, align 8, !dbg !393
  store i64 %call22, ptr %raw_name, align 8, !dbg !393
    #dbg_declare(ptr %raw_name, !354, !DIExpression(), !394)
  %methods23 = load i64, ptr %methods, align 8, !dbg !393
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !393
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !393
  store i64 %call22, ptr %field, align 8, !dbg !393
  %mparams24 = load i64, ptr %mparams, align 8, !dbg !393
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !393
  store i64 %mparams24, ptr %field25, align 8, !dbg !393
  %call26 = call i64 @mk_void(), !dbg !393
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !393
  store i64 %call26, ptr %field27, align 8, !dbg !393
  %call28 = call i64 @List.new(), !dbg !393
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !393
  store i64 %call28, ptr %field29, align 8, !dbg !393
  %call30 = call i64 @List.new(), !dbg !393
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !393
  store i64 %call30, ptr %field31, align 8, !dbg !393
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !393
  %call32 = call i64 @List.push(i64 %methods23, i64 %struct.i64), !dbg !393
  %mi33 = load i64, ptr %mi, align 8, !dbg !395
  %add34 = add i64 %mi33, 1, !dbg !395
  store i64 %add34, ptr %mi, align 8, !dbg !395
  br label %while.cond, !dbg !395

while.cond39:                                     ; preds = %while.body40, %while.end
  %ti42 = load i64, ptr %ti, align 8, !dbg !391
  %lt43 = icmp slt i64 %ti42, %call38, !dbg !391
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !391
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !391
  br i1 %cond45, label %while.body40, label %while.end41, !dbg !391

while.body40:                                     ; preds = %while.cond39
  %ti46 = load i64, ptr %ti, align 8, !dbg !396
  %idx47 = call i64 @List.__index(i64 %call37, i64 %ti46), !dbg !396
  %tp = alloca i64, align 8, !dbg !396
  store i64 %idx47, ptr %tp, align 8, !dbg !396
    #dbg_declare(ptr %tp, !359, !DIExpression(), !397)
  %tparams48 = load i64, ptr %tparams, align 8, !dbg !396
  %call49 = call i64 @TypeParam.__field_get_name(i64 %idx47), !dbg !396
  %call50 = call i64 @List.push(i64 %tparams48, i64 %call49), !dbg !396
  %ti51 = load i64, ptr %ti, align 8, !dbg !398
  %add52 = add i64 %ti51, 1, !dbg !398
  store i64 %add52, ptr %ti, align 8, !dbg !398
  br label %while.cond39, !dbg !398

while.end41:                                      ; preds = %while.cond39
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !399
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !399
  store i64 %call, ptr %field54, align 8, !dbg !399
  %methods55 = load i64, ptr %methods, align 8, !dbg !399
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !399
  store i64 %methods55, ptr %field56, align 8, !dbg !399
  %tparams57 = load i64, ptr %tparams, align 8, !dbg !399
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !399
  store i64 %tparams57, ptr %field58, align 8, !dbg !399
  %struct.i6459 = ptrtoint ptr %struct53 to i64, !dbg !399
  %ti_info = alloca i64, align 8, !dbg !399
  store i64 %struct.i6459, ptr %ti_info, align 8, !dbg !399
    #dbg_declare(ptr %ti_info, !360, !DIExpression(), !400)
  %self60 = load ptr, ptr %self, align 8, !dbg !399
  %v.i64 = ptrtoint ptr %self60 to i64, !dbg !399
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !399
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !399
  %traits = load i64, ptr %field61, align 8, !dbg !399
  %call62 = call i64 @Map.set(i64 %traits, i64 %call, i64 %struct.i6459), !dbg !399
  %self63 = load ptr, ptr %self, align 8, !dbg !399
  %v.i6464 = ptrtoint ptr %self63 to i64, !dbg !399
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !399
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 3, !dbg !399
  %types = load i64, ptr %field66, align 8, !dbg !399
  %enum.ptr = call ptr @Type.Trait(i64 %struct.i6459), !dbg !399
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !399
  %call67 = call i64 @Map.set(i64 %types, i64 %call, i64 %enum.i64), !dbg !399
  ret void, !dbg !399
}

declare ptr @Decl.TypeAlias(i64)

define void @Checker.register_type_alias(ptr %0, ptr %1) !dbg !401 {
entry:
  %self = alloca ptr, align 8, !dbg !399
  store ptr %0, ptr %self, align 8, !dbg !399
  %d = alloca ptr, align 8, !dbg !399
  store ptr %1, ptr %d, align 8, !dbg !399
  %self1 = load ptr, ptr %self, align 8, !dbg !404
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !404
  %d2 = load i64, ptr %d, align 8, !dbg !404
  %xm.ptr = inttoptr i64 %d2 to ptr, !dbg !404
  %fget = call i64 @TypeAliasDecl.__field_get_type_expr(ptr %xm.ptr), !dbg !404
  %call = call i64 @Checker.resolve_type(i64 %v.i64, i64 %fget), !dbg !404
  %resolved = alloca i64, align 8, !dbg !404
  store i64 %call, ptr %resolved, align 8, !dbg !404
    #dbg_declare(ptr %resolved, !403, !DIExpression(), !405)
  %self3 = load ptr, ptr %self, align 8, !dbg !404
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !404
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !404
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !404
  %type_aliases = load i64, ptr %field, align 8, !dbg !404
  %d5 = load i64, ptr %d, align 8, !dbg !404
  %xm.ptr6 = inttoptr i64 %d5 to ptr, !dbg !404
  %fget7 = call i64 @TypeAliasDecl.__field_get_name(ptr %xm.ptr6), !dbg !404
  %call8 = call i64 @Map.set(i64 %type_aliases, i64 %fget7, i64 %call), !dbg !404
  %self9 = load ptr, ptr %self, align 8, !dbg !404
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !404
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !404
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !404
  %types = load i64, ptr %field12, align 8, !dbg !404
  %d13 = load i64, ptr %d, align 8, !dbg !404
  %xm.ptr14 = inttoptr i64 %d13 to ptr, !dbg !404
  %fget15 = call i64 @TypeAliasDecl.__field_get_name(ptr %xm.ptr14), !dbg !404
  %call16 = call i64 @Map.set(i64 %types, i64 %fget15, i64 %call), !dbg !404
  ret void, !dbg !404
}

declare i64 @Decl.Feature()

define void @Checker.register_feature(ptr %0, ptr %1) !dbg !406 {
entry:
  %self = alloca ptr, align 8, !dbg !404
  store ptr %0, ptr %self, align 8, !dbg !404
  %d = alloca ptr, align 8, !dbg !404
  store ptr %1, ptr %d, align 8, !dbg !404
  %d1 = load i64, ptr %d, align 8, !dbg !412
  %call = call i64 @FeatureDecl.__field_get_name(i64 %d1), !dbg !412
  %name = alloca i64, align 8, !dbg !412
  store i64 %call, ptr %name, align 8, !dbg !412
    #dbg_declare(ptr %name, !408, !DIExpression(), !413)
  %self2 = load ptr, ptr %self, align 8, !dbg !414
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !414
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !414
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !414
  %features = load i64, ptr %field, align 8, !dbg !414
  %call3 = call i64 @Map.get(i64 %features, i64 %call), !dbg !414
  %has = alloca i64, align 8, !dbg !414
  store i64 %call3, ptr %has, align 8, !dbg !414
    #dbg_declare(ptr %has, !409, !DIExpression(), !415)
  %match.res = alloca i64, align 8, !dbg !414
  store i64 0, ptr %match.res, align 8, !dbg !414
  %tag = and i64 %call3, 255, !dbg !414
  %tag.val = call i64 @Option.Some(), !dbg !414
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !414
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !414

match.end:                                        ; preds = %match.arm11, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !416
  %d14 = load i64, ptr %d, align 8, !dbg !417
  %call15 = call i64 @FeatureDecl.__field_get_default_val(i64 %d14), !dbg !417
  %default_val = alloca i64, align 8, !dbg !417
  store i64 %call15, ptr %default_val, align 8, !dbg !417
    #dbg_declare(ptr %default_val, !411, !DIExpression(), !418)
  %self16 = load ptr, ptr %self, align 8, !dbg !417
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !417
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !417
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 14, !dbg !417
  %features20 = load i64, ptr %field19, align 8, !dbg !417
  %call21 = call i64 @Map.set(i64 %features20, i64 %call, i64 %call15), !dbg !417
  ret void, !dbg !417

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call3, 8, !dbg !414
  %a.ptr = inttoptr i64 %call to ptr, !dbg !416
  %call4 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !416
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !416
  %msg = alloca i64, align 8, !dbg !416
  store i64 %r.nat, ptr %msg, align 8, !dbg !416
    #dbg_declare(ptr %msg, !410, !DIExpression(), !419)
  %self5 = load ptr, ptr %self, align 8, !dbg !416
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !416
  %call7 = call i64 @Pos.new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 0, i64 0, i64 0), !dbg !416
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !416
  %a.ptr9 = inttoptr i64 %call7 to ptr, !dbg !416
  %a.ptr10 = inttoptr i64 %r.nat to ptr, !dbg !416
  call void @Checker.error(ptr %a.ptr8, ptr %a.ptr9, ptr %a.ptr10), !dbg !416
  store i64 0, ptr %match.res, align 8, !dbg !416
  br label %match.end, !dbg !416

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @Option.None(), !dbg !416
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !416
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !416

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !416
}

declare i64 @Decl.Bitfield()

declare i64 @Checker.register_bitfield(i64, i64)

declare i64 @Decl.ForeignBlock()

declare i64 @Checker.register_foreign_block(i64, i64)

declare i64 @Decl.Register()

declare i64 @Checker.validate_register(i64, i64)

declare i64 @Decl.Periph()

declare i64 @Checker.validate_periph(i64, i64)

declare i64 @Checker.check_fn_decl(i64, i64)

declare ptr @Decl.Impl(i64)

declare i64 @Checker.check_impl_decl(i64, i64)

declare ptr @Decl.Test(i64)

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

declare ptr @__vela_i64_to_string(i64)

declare ptr @Type.Struct(i64)

declare i64 @StructDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_types(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_type_params(i64)

declare ptr @Type.Enum(i64)

declare i64 @EnumDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @FnDecl.__field_get_type_params(i64)

declare ptr @Type.TypeParam(i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @FnDecl.__field_get_ret_type(i64)

declare i64 @FnDecl.__field_get_effect(i64)

declare i64 @FnDecl.__field_get_annotations(i64)

declare ptr @Type.Func(i64)

declare i64 @Map.remove(i64, i64)

declare i64 @TraitDecl.__field_get_name(i64)

declare i64 @TraitDecl.__field_get_methods(i64)

declare i64 @TraitDecl.__field_get_type_params(i64)

declare i64 @TypeAliasDecl.__field_get_type_expr(i64)

declare i64 @TypeAliasDecl.__field_get_name(i64)

declare i64 @FeatureDecl.__field_get_name(i64)

declare i64 @Pos.new(i64, i64, i64, i64)

declare i64 @FeatureDecl.__field_get_default_val(i64)

define i1 @Checker.current_fn_has_effect(ptr %0, ptr %1) !dbg !420 {
entry:
  %self = alloca ptr, align 8, !dbg !417
  store ptr %0, ptr %self, align 8, !dbg !417
  %eff = alloca ptr, align 8, !dbg !417
  store ptr %1, ptr %eff, align 8, !dbg !417
  %self1 = load ptr, ptr %self, align 8, !dbg !425
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !425
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !425
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !425
  %current_fn_effects = load i64, ptr %field, align 8, !dbg !425
  %call = call i64 @List.len(i64 %current_fn_effects), !dbg !425
  %count = alloca i64, align 8, !dbg !425
  store i64 %call, ptr %count, align 8, !dbg !425
    #dbg_declare(ptr %count, !422, !DIExpression(), !426)
  %i = alloca i64, align 8, !dbg !427
  store i64 0, ptr %i, align 8, !dbg !427
    #dbg_declare(ptr %i, !423, !DIExpression(), !428)
  br label %while.cond, !dbg !429

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !429
  %lt = icmp slt i64 %i2, %call, !dbg !429
  %lt.i64 = zext i1 %lt to i64, !dbg !429
  %cond = trunc i64 %lt.i64 to i1, !dbg !429
  br i1 %cond, label %while.body, label %while.end, !dbg !429

while.body:                                       ; preds = %while.cond
  %self3 = load ptr, ptr %self, align 8, !dbg !430
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !430
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !430
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 15, !dbg !430
  %current_fn_effects7 = load i64, ptr %field6, align 8, !dbg !430
  %i8 = load i64, ptr %i, align 8, !dbg !430
  %idx = call i64 @List.__index(i64 %current_fn_effects7, i64 %i8), !dbg !430
  %e = alloca i64, align 8, !dbg !430
  store i64 %idx, ptr %e, align 8, !dbg !430
    #dbg_declare(ptr %e, !424, !DIExpression(), !431)
  %eff9 = load ptr, ptr %eff, align 8, !dbg !430
  %v.i6410 = ptrtoint ptr %eff9 to i64, !dbg !430
  %call11 = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !430
  %cond12 = trunc i64 %call11 to i1, !dbg !430
  br i1 %cond12, label %then, label %else, !dbg !430

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !432

then:                                             ; preds = %while.body
  ret i1 true, !dbg !433

else:                                             ; preds = %while.body
  br label %merge, !dbg !433

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !434
  %add = add i64 %i13, 1, !dbg !434
  store i64 %add, ptr %i, align 8, !dbg !434
  br label %while.cond, !dbg !434
}

define i1 @Checker.is_deprecated(ptr %0, ptr %1) !dbg !435 {
entry:
  %self = alloca ptr, align 8, !dbg !432
  store ptr %0, ptr %self, align 8, !dbg !432
  %name = alloca ptr, align 8, !dbg !432
  store ptr %1, ptr %name, align 8, !dbg !432
  %self1 = load ptr, ptr %self, align 8, !dbg !438
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !438
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !438
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !438
  %deprecated_fns = load i64, ptr %field, align 8, !dbg !438
  %name2 = load ptr, ptr %name, align 8, !dbg !438
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !438
  %call = call i64 @Map.get(i64 %deprecated_fns, i64 %v.i643), !dbg !438
  %found = alloca i64, align 8, !dbg !438
  store i64 %call, ptr %found, align 8, !dbg !438
    #dbg_declare(ptr %found, !437, !DIExpression(), !439)
  %match.res = alloca i64, align 8, !dbg !438
  store i64 0, ptr %match.res, align 8, !dbg !438
  %tag = and i64 %call, 255, !dbg !438
  %tag.val = call i64 @Option.Some(), !dbg !438
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !438
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !438

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !440
  %r.i1 = trunc i64 %match.val to i1, !dbg !440
  ret i1 %r.i1, !dbg !440

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !438
  ret i1 true, !dbg !441

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !441
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !441
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !441

match.arm4:                                       ; preds = %match.next
  ret i1 false, !dbg !440
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/checker.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Scope.new", linkageName: "Scope.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "symbols", scope: !2, file: !1, line: 42, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 42, column: 9, scope: !2)
!9 = !DILocation(line: 42, scope: !2)
!10 = !DILocation(line: 43, column: 9, scope: !2)
!11 = distinct !DISubprogram(name: "Scope.define", linkageName: "Scope.define", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "Scope.lookup", linkageName: "Scope.lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "found", scope: !12, file: !1, line: 51, type: !7)
!15 = !DILocation(line: 51, column: 9, scope: !12)
!16 = !DILocation(line: 51, scope: !12)
!17 = !DILocation(line: 62, column: 25, scope: !12)
!18 = !DILocation(line: 54, column: 17, scope: !12)
!19 = !DILocation(line: 59, column: 25, scope: !12)
!20 = distinct !DISubprogram(name: "Checker.new", linkageName: "Checker.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "c", scope: !20, file: !1, line: 124, type: !7)
!23 = !DILocation(line: 124, column: 9, scope: !20)
!24 = !DILocation(line: 124, scope: !20)
!25 = !DILocation(line: 154, column: 9, scope: !20)
!26 = distinct !DISubprogram(name: "Checker.define_builtins", linkageName: "Checker.define_builtins", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = distinct !DISubprogram(name: "Checker.register_core_trait", linkageName: "Checker.register_core_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30, !31}
!29 = !DILocalVariable(name: "methods", scope: !27, file: !1, line: 186, type: !7)
!30 = !DILocalVariable(name: "tparams", scope: !27, file: !1, line: 187, type: !7)
!31 = !DILocalVariable(name: "ti", scope: !27, file: !1, line: 188, type: !7)
!32 = !DILocation(line: 186, column: 9, scope: !27)
!33 = !DILocation(line: 186, scope: !27)
!34 = !DILocation(line: 187, column: 9, scope: !27)
!35 = !DILocation(line: 187, scope: !27)
!36 = !DILocation(line: 188, column: 9, scope: !27)
!37 = !DILocation(line: 188, scope: !27)
!38 = distinct !DISubprogram(name: "Checker.get_errors", linkageName: "Checker.get_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 194, column: 9, scope: !38)
!40 = distinct !DISubprogram(name: "Checker.error", linkageName: "Checker.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = distinct !DISubprogram(name: "Checker.warning", linkageName: "Checker.warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = distinct !DISubprogram(name: "Checker.get_warnings", linkageName: "Checker.get_warnings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 206, column: 9, scope: !42)
!44 = distinct !DISubprogram(name: "Checker.get_ret_kind", linkageName: "Checker.get_ret_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "found", scope: !44, file: !1, line: 211, type: !7)
!47 = !DILocation(line: 211, column: 9, scope: !44)
!48 = !DILocation(line: 211, scope: !44)
!49 = !DILocation(line: 214, column: 30, scope: !44)
!50 = !DILocation(line: 213, column: 33, scope: !44)
!51 = distinct !DISubprogram(name: "Checker.is_secret_type_name", linkageName: "Checker.is_secret_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 220, column: 9, scope: !51)
!53 = distinct !DISubprogram(name: "Checker.classify_ret_kind", linkageName: "Checker.classify_ret_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56}
!55 = !DILocalVariable(name: "gname", scope: !53, file: !1, line: 227, type: !7)
!56 = !DILocalVariable(name: "nname", scope: !53, file: !1, line: 238, type: !7)
!57 = !DILocation(line: 241, column: 21, scope: !53)
!58 = !DILocation(line: 227, column: 17, scope: !53)
!59 = !DILocation(line: 227, scope: !53)
!60 = !DILocation(line: 234, column: 21, scope: !53)
!61 = !DILocation(line: 230, column: 21, scope: !53)
!62 = !DILocation(line: 238, column: 17, scope: !53)
!63 = !DILocation(line: 238, scope: !53)
!64 = distinct !DISubprogram(name: "Checker.implements_trait", linkageName: "Checker.implements_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70}
!66 = !DILocalVariable(name: "count", scope: !64, file: !1, line: 250, type: !7)
!67 = !DILocalVariable(name: "i", scope: !64, file: !1, line: 251, type: !7)
!68 = !DILocalVariable(name: "rec", scope: !64, file: !1, line: 253, type: !7)
!69 = !DILocalVariable(name: "rec_type", scope: !64, file: !1, line: 254, type: !7)
!70 = !DILocalVariable(name: "rec_trait", scope: !64, file: !1, line: 256, type: !7)
!71 = !DILocation(line: 250, column: 9, scope: !64)
!72 = !DILocation(line: 250, scope: !64)
!73 = !DILocation(line: 251, column: 9, scope: !64)
!74 = !DILocation(line: 251, scope: !64)
!75 = !DILocation(line: 252, column: 9, scope: !64)
!76 = !DILocation(line: 253, column: 13, scope: !64)
!77 = !DILocation(line: 253, scope: !64)
!78 = !DILocation(line: 254, column: 13, scope: !64)
!79 = !DILocation(line: 254, scope: !64)
!80 = !DILocation(line: 268, column: 9, scope: !64)
!81 = !DILocation(line: 256, column: 17, scope: !64)
!82 = !DILocation(line: 256, scope: !64)
!83 = !DILocation(line: 260, column: 29, scope: !64)
!84 = !DILocation(line: 266, column: 15, scope: !64)
!85 = distinct !DISubprogram(name: "Checker.check", linkageName: "Checker.check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90, !91, !92, !93, !94}
!87 = !DILocalVariable(name: "decls", scope: !85, file: !1, line: 277, type: !7)
!88 = !DILocalVariable(name: "decl_count", scope: !85, file: !1, line: 278, type: !7)
!89 = !DILocalVariable(name: "di", scope: !85, file: !1, line: 279, type: !7)
!90 = !DILocalVariable(name: "decl", scope: !85, file: !1, line: 281, type: !7)
!91 = !DILocalVariable(name: "di1b", scope: !85, file: !1, line: 298, type: !7)
!92 = !DILocalVariable(name: "decl", scope: !85, file: !1, line: 300, type: !7)
!93 = !DILocalVariable(name: "di2", scope: !85, file: !1, line: 310, type: !7)
!94 = !DILocalVariable(name: "decl", scope: !85, file: !1, line: 312, type: !7)
!95 = !DILocation(line: 277, column: 9, scope: !85)
!96 = !DILocation(line: 277, scope: !85)
!97 = !DILocation(line: 278, column: 9, scope: !85)
!98 = !DILocation(line: 278, scope: !85)
!99 = !DILocation(line: 279, column: 9, scope: !85)
!100 = !DILocation(line: 279, scope: !85)
!101 = !DILocation(line: 280, column: 9, scope: !85)
!102 = !DILocation(line: 281, column: 13, scope: !85)
!103 = !DILocation(line: 281, scope: !85)
!104 = !DILocation(line: 298, column: 9, scope: !85)
!105 = !DILocation(line: 298, scope: !85)
!106 = !DILocation(line: 299, column: 9, scope: !85)
!107 = !DILocation(line: 293, column: 16, scope: !85)
!108 = !DILocation(line: 300, column: 13, scope: !85)
!109 = !DILocation(line: 300, scope: !85)
!110 = !DILocation(line: 310, column: 9, scope: !85)
!111 = !DILocation(line: 310, scope: !85)
!112 = !DILocation(line: 311, column: 9, scope: !85)
!113 = !DILocation(line: 306, column: 18, scope: !85)
!114 = !DILocation(line: 312, column: 13, scope: !85)
!115 = !DILocation(line: 312, scope: !85)
!116 = !DILocation(line: 319, column: 17, scope: !85)
!117 = distinct !DISubprogram(name: "Checker.register_struct", linkageName: "Checker.register_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139}
!119 = !DILocalVariable(name: "fields", scope: !117, file: !1, line: 332, type: !7)
!120 = !DILocalVariable(name: "flist", scope: !117, file: !1, line: 333, type: !7)
!121 = !DILocalVariable(name: "fcount", scope: !117, file: !1, line: 334, type: !7)
!122 = !DILocalVariable(name: "fi", scope: !117, file: !1, line: 335, type: !7)
!123 = !DILocalVariable(name: "f", scope: !117, file: !1, line: 337, type: !7)
!124 = !DILocalVariable(name: "fname", scope: !117, file: !1, line: 338, type: !7)
!125 = !DILocalVariable(name: "fte", scope: !117, file: !1, line: 339, type: !7)
!126 = !DILocalVariable(name: "ft", scope: !117, file: !1, line: 340, type: !7)
!127 = !DILocalVariable(name: "tparams", scope: !117, file: !1, line: 344, type: !7)
!128 = !DILocalVariable(name: "tplist", scope: !117, file: !1, line: 345, type: !7)
!129 = !DILocalVariable(name: "tpcount", scope: !117, file: !1, line: 346, type: !7)
!130 = !DILocalVariable(name: "ti", scope: !117, file: !1, line: 347, type: !7)
!131 = !DILocalVariable(name: "tp", scope: !117, file: !1, line: 349, type: !7)
!132 = !DILocalVariable(name: "tp_bounds", scope: !117, file: !1, line: 352, type: !7)
!133 = !DILocalVariable(name: "bcount", scope: !117, file: !1, line: 353, type: !7)
!134 = !DILocalVariable(name: "bi", scope: !117, file: !1, line: 354, type: !7)
!135 = !DILocalVariable(name: "bound", scope: !117, file: !1, line: 356, type: !7)
!136 = !DILocalVariable(name: "bname", scope: !117, file: !1, line: 357, type: !7)
!137 = !DILocalVariable(name: "found", scope: !117, file: !1, line: 359, type: !7)
!138 = !DILocalVariable(name: "spos", scope: !117, file: !1, line: 363, type: !7)
!139 = !DILocalVariable(name: "st", scope: !117, file: !1, line: 372, type: !7)
!140 = !DILocation(line: 332, column: 9, scope: !117)
!141 = !DILocation(line: 332, scope: !117)
!142 = !DILocation(line: 333, column: 9, scope: !117)
!143 = !DILocation(line: 333, scope: !117)
!144 = !DILocation(line: 334, column: 9, scope: !117)
!145 = !DILocation(line: 334, scope: !117)
!146 = !DILocation(line: 335, column: 9, scope: !117)
!147 = !DILocation(line: 335, scope: !117)
!148 = !DILocation(line: 336, column: 9, scope: !117)
!149 = !DILocation(line: 337, column: 13, scope: !117)
!150 = !DILocation(line: 337, scope: !117)
!151 = !DILocation(line: 338, column: 13, scope: !117)
!152 = !DILocation(line: 338, scope: !117)
!153 = !DILocation(line: 339, column: 13, scope: !117)
!154 = !DILocation(line: 339, scope: !117)
!155 = !DILocation(line: 340, column: 13, scope: !117)
!156 = !DILocation(line: 340, scope: !117)
!157 = !DILocation(line: 342, column: 16, scope: !117)
!158 = !DILocation(line: 344, column: 9, scope: !117)
!159 = !DILocation(line: 344, scope: !117)
!160 = !DILocation(line: 345, column: 9, scope: !117)
!161 = !DILocation(line: 345, scope: !117)
!162 = !DILocation(line: 346, column: 9, scope: !117)
!163 = !DILocation(line: 346, scope: !117)
!164 = !DILocation(line: 347, column: 9, scope: !117)
!165 = !DILocation(line: 347, scope: !117)
!166 = !DILocation(line: 348, column: 9, scope: !117)
!167 = !DILocation(line: 349, column: 13, scope: !117)
!168 = !DILocation(line: 349, scope: !117)
!169 = !DILocation(line: 352, column: 13, scope: !117)
!170 = !DILocation(line: 352, scope: !117)
!171 = !DILocation(line: 353, column: 13, scope: !117)
!172 = !DILocation(line: 353, scope: !117)
!173 = !DILocation(line: 354, column: 13, scope: !117)
!174 = !DILocation(line: 354, scope: !117)
!175 = !DILocation(line: 355, column: 13, scope: !117)
!176 = !DILocation(line: 372, column: 9, scope: !117)
!177 = !DILocation(line: 372, scope: !117)
!178 = !DILocation(line: 356, column: 17, scope: !117)
!179 = !DILocation(line: 356, scope: !117)
!180 = !DILocation(line: 357, column: 17, scope: !117)
!181 = !DILocation(line: 357, scope: !117)
!182 = !DILocation(line: 370, column: 16, scope: !117)
!183 = !DILocation(line: 359, column: 21, scope: !117)
!184 = !DILocation(line: 359, scope: !117)
!185 = !DILocation(line: 363, column: 29, scope: !117)
!186 = !DILocation(line: 368, column: 20, scope: !117)
!187 = !DILocation(line: 363, scope: !117)
!188 = distinct !DISubprogram(name: "Checker.register_enum", linkageName: "Checker.register_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206}
!190 = !DILocalVariable(name: "variants", scope: !188, file: !1, line: 377, type: !7)
!191 = !DILocalVariable(name: "vlist", scope: !188, file: !1, line: 378, type: !7)
!192 = !DILocalVariable(name: "vcount", scope: !188, file: !1, line: 379, type: !7)
!193 = !DILocalVariable(name: "vi", scope: !188, file: !1, line: 380, type: !7)
!194 = !DILocalVariable(name: "v", scope: !188, file: !1, line: 382, type: !7)
!195 = !DILocalVariable(name: "vtypes", scope: !188, file: !1, line: 383, type: !7)
!196 = !DILocalVariable(name: "vtlist", scope: !188, file: !1, line: 384, type: !7)
!197 = !DILocalVariable(name: "vtcount", scope: !188, file: !1, line: 385, type: !7)
!198 = !DILocalVariable(name: "vti", scope: !188, file: !1, line: 386, type: !7)
!199 = !DILocalVariable(name: "t", scope: !188, file: !1, line: 388, type: !7)
!200 = !DILocalVariable(name: "vname", scope: !188, file: !1, line: 392, type: !7)
!201 = !DILocalVariable(name: "tparams", scope: !188, file: !1, line: 396, type: !7)
!202 = !DILocalVariable(name: "tplist", scope: !188, file: !1, line: 397, type: !7)
!203 = !DILocalVariable(name: "tpcount", scope: !188, file: !1, line: 398, type: !7)
!204 = !DILocalVariable(name: "ti", scope: !188, file: !1, line: 399, type: !7)
!205 = !DILocalVariable(name: "tp", scope: !188, file: !1, line: 401, type: !7)
!206 = !DILocalVariable(name: "et", scope: !188, file: !1, line: 405, type: !7)
!207 = !DILocation(line: 377, column: 9, scope: !188)
!208 = !DILocation(line: 377, scope: !188)
!209 = !DILocation(line: 378, column: 9, scope: !188)
!210 = !DILocation(line: 378, scope: !188)
!211 = !DILocation(line: 379, column: 9, scope: !188)
!212 = !DILocation(line: 379, scope: !188)
!213 = !DILocation(line: 380, column: 9, scope: !188)
!214 = !DILocation(line: 380, scope: !188)
!215 = !DILocation(line: 381, column: 9, scope: !188)
!216 = !DILocation(line: 382, column: 13, scope: !188)
!217 = !DILocation(line: 382, scope: !188)
!218 = !DILocation(line: 383, column: 13, scope: !188)
!219 = !DILocation(line: 383, scope: !188)
!220 = !DILocation(line: 384, column: 13, scope: !188)
!221 = !DILocation(line: 384, scope: !188)
!222 = !DILocation(line: 385, column: 13, scope: !188)
!223 = !DILocation(line: 385, scope: !188)
!224 = !DILocation(line: 386, column: 13, scope: !188)
!225 = !DILocation(line: 386, scope: !188)
!226 = !DILocation(line: 387, column: 13, scope: !188)
!227 = !DILocation(line: 396, column: 9, scope: !188)
!228 = !DILocation(line: 396, scope: !188)
!229 = !DILocation(line: 397, column: 9, scope: !188)
!230 = !DILocation(line: 397, scope: !188)
!231 = !DILocation(line: 398, column: 9, scope: !188)
!232 = !DILocation(line: 398, scope: !188)
!233 = !DILocation(line: 399, column: 9, scope: !188)
!234 = !DILocation(line: 399, scope: !188)
!235 = !DILocation(line: 400, column: 9, scope: !188)
!236 = !DILocation(line: 388, column: 17, scope: !188)
!237 = !DILocation(line: 388, scope: !188)
!238 = !DILocation(line: 390, column: 21, scope: !188)
!239 = !DILocation(line: 392, column: 13, scope: !188)
!240 = !DILocation(line: 392, scope: !188)
!241 = !DILocation(line: 394, column: 16, scope: !188)
!242 = !DILocation(line: 401, column: 13, scope: !188)
!243 = !DILocation(line: 401, scope: !188)
!244 = !DILocation(line: 403, column: 16, scope: !188)
!245 = !DILocation(line: 405, column: 9, scope: !188)
!246 = !DILocation(line: 405, scope: !188)
!247 = distinct !DISubprogram(name: "Checker.register_func", linkageName: "Checker.register_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275}
!249 = !DILocalVariable(name: "dup_foreign", scope: !247, file: !1, line: 414, type: !7)
!250 = !DILocalVariable(name: "msg", scope: !247, file: !1, line: 417, type: !7)
!251 = !DILocalVariable(name: "tparams", scope: !247, file: !1, line: 427, type: !7)
!252 = !DILocalVariable(name: "tplist", scope: !247, file: !1, line: 428, type: !7)
!253 = !DILocalVariable(name: "tpcount", scope: !247, file: !1, line: 429, type: !7)
!254 = !DILocalVariable(name: "ti", scope: !247, file: !1, line: 430, type: !7)
!255 = !DILocalVariable(name: "tp", scope: !247, file: !1, line: 432, type: !7)
!256 = !DILocalVariable(name: "tp_name", scope: !247, file: !1, line: 433, type: !7)
!257 = !DILocalVariable(name: "tp_bounds", scope: !247, file: !1, line: 437, type: !7)
!258 = !DILocalVariable(name: "bcount", scope: !247, file: !1, line: 438, type: !7)
!259 = !DILocalVariable(name: "bi", scope: !247, file: !1, line: 439, type: !7)
!260 = !DILocalVariable(name: "bound", scope: !247, file: !1, line: 441, type: !7)
!261 = !DILocalVariable(name: "bname", scope: !247, file: !1, line: 442, type: !7)
!262 = !DILocalVariable(name: "params", scope: !247, file: !1, line: 452, type: !7)
!263 = !DILocalVariable(name: "plist", scope: !247, file: !1, line: 453, type: !7)
!264 = !DILocalVariable(name: "pcount", scope: !247, file: !1, line: 454, type: !7)
!265 = !DILocalVariable(name: "pi", scope: !247, file: !1, line: 455, type: !7)
!266 = !DILocalVariable(name: "p", scope: !247, file: !1, line: 457, type: !7)
!267 = !DILocalVariable(name: "pte", scope: !247, file: !1, line: 458, type: !7)
!268 = !DILocalVariable(name: "ret", scope: !247, file: !1, line: 462, type: !7)
!269 = !DILocalVariable(name: "effects", scope: !247, file: !1, line: 475, type: !7)
!270 = !DILocalVariable(name: "ann_list", scope: !247, file: !1, line: 482, type: !7)
!271 = !DILocalVariable(name: "ann_count", scope: !247, file: !1, line: 483, type: !7)
!272 = !DILocalVariable(name: "ai", scope: !247, file: !1, line: 484, type: !7)
!273 = !DILocalVariable(name: "ann", scope: !247, file: !1, line: 486, type: !7)
!274 = !DILocalVariable(name: "fi", scope: !247, file: !1, line: 499, type: !7)
!275 = !DILocalVariable(name: "ci", scope: !247, file: !1, line: 510, type: !7)
!276 = !DILocation(line: 414, column: 9, scope: !247)
!277 = !DILocation(line: 414, scope: !247)
!278 = !DILocation(line: 421, column: 17, scope: !247)
!279 = !DILocation(line: 427, column: 9, scope: !247)
!280 = !DILocation(line: 427, scope: !247)
!281 = !DILocation(line: 428, column: 9, scope: !247)
!282 = !DILocation(line: 428, scope: !247)
!283 = !DILocation(line: 429, column: 9, scope: !247)
!284 = !DILocation(line: 429, scope: !247)
!285 = !DILocation(line: 430, column: 9, scope: !247)
!286 = !DILocation(line: 430, scope: !247)
!287 = !DILocation(line: 431, column: 9, scope: !247)
!288 = !DILocation(line: 417, column: 17, scope: !247)
!289 = !DILocation(line: 417, scope: !247)
!290 = !DILocation(line: 432, column: 13, scope: !247)
!291 = !DILocation(line: 432, scope: !247)
!292 = !DILocation(line: 433, column: 13, scope: !247)
!293 = !DILocation(line: 433, scope: !247)
!294 = !DILocation(line: 437, column: 13, scope: !247)
!295 = !DILocation(line: 437, scope: !247)
!296 = !DILocation(line: 438, column: 13, scope: !247)
!297 = !DILocation(line: 438, scope: !247)
!298 = !DILocation(line: 439, column: 13, scope: !247)
!299 = !DILocation(line: 439, scope: !247)
!300 = !DILocation(line: 440, column: 13, scope: !247)
!301 = !DILocation(line: 452, column: 9, scope: !247)
!302 = !DILocation(line: 452, scope: !247)
!303 = !DILocation(line: 453, column: 9, scope: !247)
!304 = !DILocation(line: 453, scope: !247)
!305 = !DILocation(line: 454, column: 9, scope: !247)
!306 = !DILocation(line: 454, scope: !247)
!307 = !DILocation(line: 455, column: 9, scope: !247)
!308 = !DILocation(line: 455, scope: !247)
!309 = !DILocation(line: 456, column: 9, scope: !247)
!310 = !DILocation(line: 441, column: 17, scope: !247)
!311 = !DILocation(line: 441, scope: !247)
!312 = !DILocation(line: 442, column: 17, scope: !247)
!313 = !DILocation(line: 442, scope: !247)
!314 = !DILocation(line: 448, column: 16, scope: !247)
!315 = !DILocation(line: 446, column: 20, scope: !247)
!316 = !DILocation(line: 457, column: 13, scope: !247)
!317 = !DILocation(line: 457, scope: !247)
!318 = !DILocation(line: 458, column: 13, scope: !247)
!319 = !DILocation(line: 458, scope: !247)
!320 = !DILocation(line: 460, column: 16, scope: !247)
!321 = !DILocation(line: 462, column: 9, scope: !247)
!322 = !DILocation(line: 462, scope: !247)
!323 = !DILocation(line: 465, column: 21, scope: !247)
!324 = !DILocation(line: 475, column: 9, scope: !247)
!325 = !DILocation(line: 475, scope: !247)
!326 = !DILocation(line: 482, column: 9, scope: !247)
!327 = !DILocation(line: 482, scope: !247)
!328 = !DILocation(line: 483, column: 9, scope: !247)
!329 = !DILocation(line: 483, scope: !247)
!330 = !DILocation(line: 484, column: 9, scope: !247)
!331 = !DILocation(line: 484, scope: !247)
!332 = !DILocation(line: 485, column: 9, scope: !247)
!333 = !DILocation(line: 486, column: 13, scope: !247)
!334 = !DILocation(line: 486, scope: !247)
!335 = !DILocation(line: 499, column: 9, scope: !247)
!336 = !DILocation(line: 499, scope: !247)
!337 = !DILocation(line: 510, column: 9, scope: !247)
!338 = !DILocation(line: 510, scope: !247)
!339 = !DILocation(line: 511, column: 9, scope: !247)
!340 = !DILocation(line: 496, column: 16, scope: !247)
!341 = !DILocation(line: 513, column: 16, scope: !247)
!342 = distinct !DISubprogram(name: "Checker.register_trait", linkageName: "Checker.register_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !343)
!343 = !{!344, !345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360}
!344 = !DILocalVariable(name: "trait_name", scope: !342, file: !1, line: 518, type: !7)
!345 = !DILocalVariable(name: "methods", scope: !342, file: !1, line: 523, type: !7)
!346 = !DILocalVariable(name: "mlist", scope: !342, file: !1, line: 524, type: !7)
!347 = !DILocalVariable(name: "mcount", scope: !342, file: !1, line: 525, type: !7)
!348 = !DILocalVariable(name: "mi", scope: !342, file: !1, line: 530, type: !7)
!349 = !DILocalVariable(name: "m", scope: !342, file: !1, line: 532, type: !7)
!350 = !DILocalVariable(name: "mplist", scope: !342, file: !1, line: 534, type: !7)
!351 = !DILocalVariable(name: "mpcount", scope: !342, file: !1, line: 535, type: !7)
!352 = !DILocalVariable(name: "mparams", scope: !342, file: !1, line: 536, type: !7)
!353 = !DILocalVariable(name: "mpi", scope: !342, file: !1, line: 537, type: !7)
!354 = !DILocalVariable(name: "raw_name", scope: !342, file: !1, line: 544, type: !7)
!355 = !DILocalVariable(name: "tparams", scope: !342, file: !1, line: 555, type: !7)
!356 = !DILocalVariable(name: "tplist", scope: !342, file: !1, line: 556, type: !7)
!357 = !DILocalVariable(name: "tpcount", scope: !342, file: !1, line: 557, type: !7)
!358 = !DILocalVariable(name: "ti", scope: !342, file: !1, line: 558, type: !7)
!359 = !DILocalVariable(name: "tp", scope: !342, file: !1, line: 560, type: !7)
!360 = !DILocalVariable(name: "ti_info", scope: !342, file: !1, line: 565, type: !7)
!361 = !DILocation(line: 518, column: 9, scope: !342)
!362 = !DILocation(line: 518, scope: !342)
!363 = !DILocation(line: 523, column: 9, scope: !342)
!364 = !DILocation(line: 523, scope: !342)
!365 = !DILocation(line: 524, column: 9, scope: !342)
!366 = !DILocation(line: 524, scope: !342)
!367 = !DILocation(line: 525, column: 9, scope: !342)
!368 = !DILocation(line: 525, scope: !342)
!369 = !DILocation(line: 530, column: 9, scope: !342)
!370 = !DILocation(line: 530, scope: !342)
!371 = !DILocation(line: 531, column: 9, scope: !342)
!372 = !DILocation(line: 532, column: 13, scope: !342)
!373 = !DILocation(line: 532, scope: !342)
!374 = !DILocation(line: 534, column: 13, scope: !342)
!375 = !DILocation(line: 534, scope: !342)
!376 = !DILocation(line: 535, column: 13, scope: !342)
!377 = !DILocation(line: 535, scope: !342)
!378 = !DILocation(line: 536, column: 13, scope: !342)
!379 = !DILocation(line: 536, scope: !342)
!380 = !DILocation(line: 537, column: 13, scope: !342)
!381 = !DILocation(line: 537, scope: !342)
!382 = !DILocation(line: 538, column: 13, scope: !342)
!383 = !DILocation(line: 555, column: 9, scope: !342)
!384 = !DILocation(line: 555, scope: !342)
!385 = !DILocation(line: 556, column: 9, scope: !342)
!386 = !DILocation(line: 556, scope: !342)
!387 = !DILocation(line: 557, column: 9, scope: !342)
!388 = !DILocation(line: 557, scope: !342)
!389 = !DILocation(line: 558, column: 9, scope: !342)
!390 = !DILocation(line: 558, scope: !342)
!391 = !DILocation(line: 559, column: 9, scope: !342)
!392 = !DILocation(line: 540, column: 21, scope: !342)
!393 = !DILocation(line: 544, column: 13, scope: !342)
!394 = !DILocation(line: 544, scope: !342)
!395 = !DILocation(line: 552, column: 16, scope: !342)
!396 = !DILocation(line: 560, column: 13, scope: !342)
!397 = !DILocation(line: 560, scope: !342)
!398 = !DILocation(line: 562, column: 16, scope: !342)
!399 = !DILocation(line: 565, column: 9, scope: !342)
!400 = !DILocation(line: 565, scope: !342)
!401 = distinct !DISubprogram(name: "Checker.register_type_alias", linkageName: "Checker.register_type_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !402)
!402 = !{!403}
!403 = !DILocalVariable(name: "resolved", scope: !401, file: !1, line: 571, type: !7)
!404 = !DILocation(line: 571, column: 9, scope: !401)
!405 = !DILocation(line: 571, scope: !401)
!406 = distinct !DISubprogram(name: "Checker.register_feature", linkageName: "Checker.register_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !407)
!407 = !{!408, !409, !410, !411}
!408 = !DILocalVariable(name: "name", scope: !406, file: !1, line: 577, type: !7)
!409 = !DILocalVariable(name: "has", scope: !406, file: !1, line: 578, type: !7)
!410 = !DILocalVariable(name: "msg", scope: !406, file: !1, line: 581, type: !7)
!411 = !DILocalVariable(name: "default_val", scope: !406, file: !1, line: 586, type: !7)
!412 = !DILocation(line: 577, column: 9, scope: !406)
!413 = !DILocation(line: 577, scope: !406)
!414 = !DILocation(line: 578, column: 9, scope: !406)
!415 = !DILocation(line: 578, scope: !406)
!416 = !DILocation(line: 581, column: 17, scope: !406)
!417 = !DILocation(line: 586, column: 9, scope: !406)
!418 = !DILocation(line: 586, scope: !406)
!419 = !DILocation(line: 581, scope: !406)
!420 = distinct !DISubprogram(name: "Checker.current_fn_has_effect", linkageName: "Checker.current_fn_has_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !421)
!421 = !{!422, !423, !424}
!422 = !DILocalVariable(name: "count", scope: !420, file: !1, line: 592, type: !7)
!423 = !DILocalVariable(name: "i", scope: !420, file: !1, line: 593, type: !7)
!424 = !DILocalVariable(name: "e", scope: !420, file: !1, line: 595, type: !7)
!425 = !DILocation(line: 592, column: 9, scope: !420)
!426 = !DILocation(line: 592, scope: !420)
!427 = !DILocation(line: 593, column: 9, scope: !420)
!428 = !DILocation(line: 593, scope: !420)
!429 = !DILocation(line: 594, column: 9, scope: !420)
!430 = !DILocation(line: 595, column: 13, scope: !420)
!431 = !DILocation(line: 595, scope: !420)
!432 = !DILocation(line: 601, column: 9, scope: !420)
!433 = !DILocation(line: 597, column: 17, scope: !420)
!434 = !DILocation(line: 599, column: 15, scope: !420)
!435 = distinct !DISubprogram(name: "Checker.is_deprecated", linkageName: "Checker.is_deprecated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !436)
!436 = !{!437}
!437 = !DILocalVariable(name: "found", scope: !435, file: !1, line: 606, type: !7)
!438 = !DILocation(line: 606, column: 9, scope: !435)
!439 = !DILocation(line: 606, scope: !435)
!440 = !DILocation(line: 609, column: 30, scope: !435)
!441 = !DILocation(line: 608, column: 33, scope: !435)
