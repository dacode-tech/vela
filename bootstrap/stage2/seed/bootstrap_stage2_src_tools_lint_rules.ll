; ModuleID = 'bootstrap/stage2/src/tools/lint/rules.vl'
source_filename = "bootstrap/stage2/src/tools/lint/rules.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E001\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E002\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E003\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E004\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E005\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W001\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W002\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W004\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W005\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W007\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I002\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E001\00" }>
@.vstr.17 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unused_result\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E002\00" }>
@.vstr.19 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"unreachable_pattern\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E003\00" }>
@.vstr.21 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"missing_return\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E004\00" }>
@.vstr.23 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"effect_violation\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E005\00" }>
@.vstr.25 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"trust_level_mismatch\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W001\00" }>
@.vstr.27 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unused_variable\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W002\00" }>
@.vstr.29 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unused_import\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"dead_code\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W004\00" }>
@.vstr.33 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"shadow_variable\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W005\00" }>
@.vstr.35 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unnecessary_mut\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.37 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"trailing_whitespace\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W007\00" }>
@.vstr.39 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"implicit_discard\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.41 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"todo_comment\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I002\00" }>
@.vstr.43 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"complexity_high\00" }>
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.45 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"file_too_long\00" }>
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E001\00" }>
@.vstr.48 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"Result<T,E> return value ignored (DEC-035)\00" }>
@.vstr.49 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E002\00" }>
@.vstr.50 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"match arm can never match\00" }>
@.vstr.51 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E003\00" }>
@.vstr.52 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"function missing return on some paths\00" }>
@.vstr.53 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E004\00" }>
@.vstr.54 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"calling io fn from non-io fn (DEC-011)\00" }>
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E005\00" }>
@.vstr.56 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"unsafe block without proper trust tier (DEC-025)\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W001\00" }>
@.vstr.58 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"variable declared but never used\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W002\00" }>
@.vstr.60 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"import never referenced in this file\00" }>
@.vstr.61 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.62 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"unreachable code after return or break\00" }>
@.vstr.63 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W004\00" }>
@.vstr.64 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"variable shadows outer scope binding\00" }>
@.vstr.65 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W005\00" }>
@.vstr.66 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"mutable reference never mutated\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.68 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"trailing whitespace on non-blank line\00" }>
@.vstr.69 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W007\00" }>
@.vstr.70 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"function result discarded without explicit _\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.72 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"TODO or FIXME comment found\00" }>
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I002\00" }>
@.vstr.74 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"function cyclomatic complexity exceeds 15\00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.76 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"file exceeds 500 LOC recommendation\00" }>
@.vstr.77 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.78 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E001\00" }>
@.vstr.79 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E002\00" }>
@.vstr.80 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E003\00" }>
@.vstr.81 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E004\00" }>
@.vstr.82 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E005\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W001\00" }>
@.vstr.84 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W002\00" }>
@.vstr.85 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.86 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W004\00" }>
@.vstr.87 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W005\00" }>
@.vstr.88 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.89 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W007\00" }>
@.vstr.90 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.91 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I002\00" }>
@.vstr.92 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.93 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"error  \00" }>
@.vstr.94 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"warning\00" }>
@.vstr.95 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"info   \00" }>
@.vstr.96 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"hint   \00" }>
@.vstr.97 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E001\00" }>
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E002\00" }>
@.vstr.99 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E003\00" }>
@.vstr.100 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E004\00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"E005\00" }>
@.vstr.102 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W001\00" }>
@.vstr.103 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W002\00" }>
@.vstr.104 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.105 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W004\00" }>
@.vstr.106 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W005\00" }>
@.vstr.107 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.108 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W007\00" }>
@.vstr.109 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.110 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I002\00" }>
@.vstr.111 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.112 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"correctness\00" }>
@.vstr.113 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"safety\00" }>
@.vstr.114 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"performance\00" }>
@.vstr.115 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"style\00" }>
@.vstr.116 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"complexity\00" }>
@.vstr.117 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"security\00" }>
@.vstr.118 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.119 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.120 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.121 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.122 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.123 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W002\00" }>
@.vstr.124 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W005\00" }>
@.vstr.125 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.126 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"Available lint rules:\00" }>
@.vstr.127 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.128 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.129 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.130 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.131 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c" (not yet implemented)\00" }>
@.vstr.132 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"         \00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare void @print(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @rules_scat(ptr %0, ptr %1) !dbg !2 {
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
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define i64 @builtin_rule_count() !dbg !6 {
entry:
  ret i64 15, !dbg !7
}

define ptr @rule_id_for_index(i64 %0) !dbg !8 {
entry:
  %index = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %index, align 8, !dbg !7
  %index1 = load i64, ptr %index, align 8, !dbg !7
  %eq = icmp eq i64 %index1, 0, !dbg !7
  %eq.i64 = zext i1 %eq to i64, !dbg !7
  %cond = trunc i64 %eq.i64 to i1, !dbg !7
  br i1 %cond, label %then, label %else, !dbg !7

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !9
  %eq3 = icmp eq i64 %index2, 1, !dbg !9
  %eq.i644 = zext i1 %eq3 to i64, !dbg !9
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !9
  br i1 %cond5, label %then6, label %else7, !dbg !9

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !10

else7:                                            ; preds = %merge
  br label %merge8, !dbg !10

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !10
  %eq10 = icmp eq i64 %index9, 2, !dbg !10
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !10
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !10
  br i1 %cond12, label %then13, label %else14, !dbg !10

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !11

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !11

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !11
  %eq17 = icmp eq i64 %index16, 3, !dbg !11
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !11
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !11
  br i1 %cond19, label %then20, label %else21, !dbg !11

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !12

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !12

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !12
  %eq24 = icmp eq i64 %index23, 4, !dbg !12
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !12
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !12
  br i1 %cond26, label %then27, label %else28, !dbg !12

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !13

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !13

merge29:                                          ; preds = %else28
  %index30 = load i64, ptr %index, align 8, !dbg !13
  %eq31 = icmp eq i64 %index30, 5, !dbg !13
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !13
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !13
  br i1 %cond33, label %then34, label %else35, !dbg !13

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !14

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !14

merge36:                                          ; preds = %else35
  %index37 = load i64, ptr %index, align 8, !dbg !14
  %eq38 = icmp eq i64 %index37, 6, !dbg !14
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !14
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !14
  br i1 %cond40, label %then41, label %else42, !dbg !14

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !15

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !15

merge43:                                          ; preds = %else42
  %index44 = load i64, ptr %index, align 8, !dbg !15
  %eq45 = icmp eq i64 %index44, 7, !dbg !15
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !15
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !15
  br i1 %cond47, label %then48, label %else49, !dbg !15

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !16

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !16

merge50:                                          ; preds = %else49
  %index51 = load i64, ptr %index, align 8, !dbg !16
  %eq52 = icmp eq i64 %index51, 8, !dbg !16
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !16
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !16
  br i1 %cond54, label %then55, label %else56, !dbg !16

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !17

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !17

merge57:                                          ; preds = %else56
  %index58 = load i64, ptr %index, align 8, !dbg !17
  %eq59 = icmp eq i64 %index58, 9, !dbg !17
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !17
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !17
  br i1 %cond61, label %then62, label %else63, !dbg !17

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !18

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !18

merge64:                                          ; preds = %else63
  %index65 = load i64, ptr %index, align 8, !dbg !18
  %eq66 = icmp eq i64 %index65, 10, !dbg !18
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !18
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !18
  br i1 %cond68, label %then69, label %else70, !dbg !18

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !19

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !19

merge71:                                          ; preds = %else70
  %index72 = load i64, ptr %index, align 8, !dbg !19
  %eq73 = icmp eq i64 %index72, 11, !dbg !19
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !19
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !19
  br i1 %cond75, label %then76, label %else77, !dbg !19

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !20

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !20

merge78:                                          ; preds = %else77
  %index79 = load i64, ptr %index, align 8, !dbg !20
  %eq80 = icmp eq i64 %index79, 12, !dbg !20
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !20
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !20
  br i1 %cond82, label %then83, label %else84, !dbg !20

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !21

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !21

merge85:                                          ; preds = %else84
  %index86 = load i64, ptr %index, align 8, !dbg !21
  %eq87 = icmp eq i64 %index86, 13, !dbg !21
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !21
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !21
  br i1 %cond89, label %then90, label %else91, !dbg !21

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !22

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !22

merge92:                                          ; preds = %else91
  %index93 = load i64, ptr %index, align 8, !dbg !22
  %eq94 = icmp eq i64 %index93, 14, !dbg !22
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !22
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !22
  br i1 %cond96, label %then97, label %else98, !dbg !22

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !23

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !23

merge99:                                          ; preds = %else98
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !24
}

define ptr @rule_name_for_id(ptr %0) !dbg !25 {
entry:
  %id = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %id, align 8, !dbg !24
  %id1 = load ptr, ptr %id, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %id1 to i64, !dbg !24
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !24
  %cond = trunc i64 %streq to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %id2 = load ptr, ptr %id, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %id2 to i64, !dbg !26
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !26
  %cond5 = trunc i64 %streq4 to i1, !dbg !26
  br i1 %cond5, label %then6, label %else7, !dbg !26

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !27

else7:                                            ; preds = %merge
  br label %merge8, !dbg !27

merge8:                                           ; preds = %else7
  %id9 = load ptr, ptr %id, align 8, !dbg !27
  %v.i6410 = ptrtoint ptr %id9 to i64, !dbg !27
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !27
  %cond12 = trunc i64 %streq11 to i1, !dbg !27
  br i1 %cond12, label %then13, label %else14, !dbg !27

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !28

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !28

merge15:                                          ; preds = %else14
  %id16 = load ptr, ptr %id, align 8, !dbg !28
  %v.i6417 = ptrtoint ptr %id16 to i64, !dbg !28
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !28
  %cond19 = trunc i64 %streq18 to i1, !dbg !28
  br i1 %cond19, label %then20, label %else21, !dbg !28

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !29

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !29

merge22:                                          ; preds = %else21
  %id23 = load ptr, ptr %id, align 8, !dbg !29
  %v.i6424 = ptrtoint ptr %id23 to i64, !dbg !29
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !29
  %cond26 = trunc i64 %streq25 to i1, !dbg !29
  br i1 %cond26, label %then27, label %else28, !dbg !29

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !30

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !30

merge29:                                          ; preds = %else28
  %id30 = load ptr, ptr %id, align 8, !dbg !30
  %v.i6431 = ptrtoint ptr %id30 to i64, !dbg !30
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !30
  %cond33 = trunc i64 %streq32 to i1, !dbg !30
  br i1 %cond33, label %then34, label %else35, !dbg !30

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !31

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !31

merge36:                                          ; preds = %else35
  %id37 = load ptr, ptr %id, align 8, !dbg !31
  %v.i6438 = ptrtoint ptr %id37 to i64, !dbg !31
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !31
  %cond40 = trunc i64 %streq39 to i1, !dbg !31
  br i1 %cond40, label %then41, label %else42, !dbg !31

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !32

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !32

merge43:                                          ; preds = %else42
  %id44 = load ptr, ptr %id, align 8, !dbg !32
  %v.i6445 = ptrtoint ptr %id44 to i64, !dbg !32
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !32
  %cond47 = trunc i64 %streq46 to i1, !dbg !32
  br i1 %cond47, label %then48, label %else49, !dbg !32

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !33

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !33

merge50:                                          ; preds = %else49
  %id51 = load ptr, ptr %id, align 8, !dbg !33
  %v.i6452 = ptrtoint ptr %id51 to i64, !dbg !33
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !33
  %cond54 = trunc i64 %streq53 to i1, !dbg !33
  br i1 %cond54, label %then55, label %else56, !dbg !33

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !34

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !34

merge57:                                          ; preds = %else56
  %id58 = load ptr, ptr %id, align 8, !dbg !34
  %v.i6459 = ptrtoint ptr %id58 to i64, !dbg !34
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !34
  %cond61 = trunc i64 %streq60 to i1, !dbg !34
  br i1 %cond61, label %then62, label %else63, !dbg !34

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !35

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !35

merge64:                                          ; preds = %else63
  %id65 = load ptr, ptr %id, align 8, !dbg !35
  %v.i6466 = ptrtoint ptr %id65 to i64, !dbg !35
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !35
  %cond68 = trunc i64 %streq67 to i1, !dbg !35
  br i1 %cond68, label %then69, label %else70, !dbg !35

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !36

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !36

merge71:                                          ; preds = %else70
  %id72 = load ptr, ptr %id, align 8, !dbg !36
  %v.i6473 = ptrtoint ptr %id72 to i64, !dbg !36
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !36
  %cond75 = trunc i64 %streq74 to i1, !dbg !36
  br i1 %cond75, label %then76, label %else77, !dbg !36

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !37

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !37

merge78:                                          ; preds = %else77
  %id79 = load ptr, ptr %id, align 8, !dbg !37
  %v.i6480 = ptrtoint ptr %id79 to i64, !dbg !37
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !37
  %cond82 = trunc i64 %streq81 to i1, !dbg !37
  br i1 %cond82, label %then83, label %else84, !dbg !37

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !38

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !38

merge85:                                          ; preds = %else84
  %id86 = load ptr, ptr %id, align 8, !dbg !38
  %v.i6487 = ptrtoint ptr %id86 to i64, !dbg !38
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !38
  %cond89 = trunc i64 %streq88 to i1, !dbg !38
  br i1 %cond89, label %then90, label %else91, !dbg !38

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !39

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !39

merge92:                                          ; preds = %else91
  %id93 = load ptr, ptr %id, align 8, !dbg !39
  %v.i6494 = ptrtoint ptr %id93 to i64, !dbg !39
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !39
  %cond96 = trunc i64 %streq95 to i1, !dbg !39
  br i1 %cond96, label %then97, label %else98, !dbg !39

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !40

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !40

merge99:                                          ; preds = %else98
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !41
}

declare i64 @str_eq(ptr, ptr)

define ptr @rule_description_for_id(ptr %0) !dbg !42 {
entry:
  %id = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %id, align 8, !dbg !41
  %id1 = load ptr, ptr %id, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %id1 to i64, !dbg !41
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !41
  %cond = trunc i64 %streq to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %id2 = load ptr, ptr %id, align 8, !dbg !43
  %v.i643 = ptrtoint ptr %id2 to i64, !dbg !43
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !43
  %cond5 = trunc i64 %streq4 to i1, !dbg !43
  br i1 %cond5, label %then6, label %else7, !dbg !43

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !44

else7:                                            ; preds = %merge
  br label %merge8, !dbg !44

merge8:                                           ; preds = %else7
  %id9 = load ptr, ptr %id, align 8, !dbg !44
  %v.i6410 = ptrtoint ptr %id9 to i64, !dbg !44
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !44
  %cond12 = trunc i64 %streq11 to i1, !dbg !44
  br i1 %cond12, label %then13, label %else14, !dbg !44

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !45

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !45

merge15:                                          ; preds = %else14
  %id16 = load ptr, ptr %id, align 8, !dbg !45
  %v.i6417 = ptrtoint ptr %id16 to i64, !dbg !45
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !45
  %cond19 = trunc i64 %streq18 to i1, !dbg !45
  br i1 %cond19, label %then20, label %else21, !dbg !45

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !46

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !46

merge22:                                          ; preds = %else21
  %id23 = load ptr, ptr %id, align 8, !dbg !46
  %v.i6424 = ptrtoint ptr %id23 to i64, !dbg !46
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !46
  %cond26 = trunc i64 %streq25 to i1, !dbg !46
  br i1 %cond26, label %then27, label %else28, !dbg !46

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !47

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !47

merge29:                                          ; preds = %else28
  %id30 = load ptr, ptr %id, align 8, !dbg !47
  %v.i6431 = ptrtoint ptr %id30 to i64, !dbg !47
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !47
  %cond33 = trunc i64 %streq32 to i1, !dbg !47
  br i1 %cond33, label %then34, label %else35, !dbg !47

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !48

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !48

merge36:                                          ; preds = %else35
  %id37 = load ptr, ptr %id, align 8, !dbg !48
  %v.i6438 = ptrtoint ptr %id37 to i64, !dbg !48
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !48
  %cond40 = trunc i64 %streq39 to i1, !dbg !48
  br i1 %cond40, label %then41, label %else42, !dbg !48

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !49

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !49

merge43:                                          ; preds = %else42
  %id44 = load ptr, ptr %id, align 8, !dbg !49
  %v.i6445 = ptrtoint ptr %id44 to i64, !dbg !49
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !49
  %cond47 = trunc i64 %streq46 to i1, !dbg !49
  br i1 %cond47, label %then48, label %else49, !dbg !49

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !50

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !50

merge50:                                          ; preds = %else49
  %id51 = load ptr, ptr %id, align 8, !dbg !50
  %v.i6452 = ptrtoint ptr %id51 to i64, !dbg !50
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !50
  %cond54 = trunc i64 %streq53 to i1, !dbg !50
  br i1 %cond54, label %then55, label %else56, !dbg !50

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !51

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !51

merge57:                                          ; preds = %else56
  %id58 = load ptr, ptr %id, align 8, !dbg !51
  %v.i6459 = ptrtoint ptr %id58 to i64, !dbg !51
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !51
  %cond61 = trunc i64 %streq60 to i1, !dbg !51
  br i1 %cond61, label %then62, label %else63, !dbg !51

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !52

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !52

merge64:                                          ; preds = %else63
  %id65 = load ptr, ptr %id, align 8, !dbg !52
  %v.i6466 = ptrtoint ptr %id65 to i64, !dbg !52
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !52
  %cond68 = trunc i64 %streq67 to i1, !dbg !52
  br i1 %cond68, label %then69, label %else70, !dbg !52

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !53

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !53

merge71:                                          ; preds = %else70
  %id72 = load ptr, ptr %id, align 8, !dbg !53
  %v.i6473 = ptrtoint ptr %id72 to i64, !dbg !53
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !53
  %cond75 = trunc i64 %streq74 to i1, !dbg !53
  br i1 %cond75, label %then76, label %else77, !dbg !53

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !54

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !54

merge78:                                          ; preds = %else77
  %id79 = load ptr, ptr %id, align 8, !dbg !54
  %v.i6480 = ptrtoint ptr %id79 to i64, !dbg !54
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !54
  %cond82 = trunc i64 %streq81 to i1, !dbg !54
  br i1 %cond82, label %then83, label %else84, !dbg !54

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !55

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !55

merge85:                                          ; preds = %else84
  %id86 = load ptr, ptr %id, align 8, !dbg !55
  %v.i6487 = ptrtoint ptr %id86 to i64, !dbg !55
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !55
  %cond89 = trunc i64 %streq88 to i1, !dbg !55
  br i1 %cond89, label %then90, label %else91, !dbg !55

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !56

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !56

merge92:                                          ; preds = %else91
  %id93 = load ptr, ptr %id, align 8, !dbg !56
  %v.i6494 = ptrtoint ptr %id93 to i64, !dbg !56
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !56
  %cond96 = trunc i64 %streq95 to i1, !dbg !56
  br i1 %cond96, label %then97, label %else98, !dbg !56

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !57

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !57

merge99:                                          ; preds = %else98
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !58
}

define i64 @rule_severity_for_id(ptr %0) !dbg !59 {
entry:
  %id = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %id, align 8, !dbg !58
  %id1 = load ptr, ptr %id, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %id1 to i64, !dbg !58
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !58
  %cond = trunc i64 %streq to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret i64 3, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %id2 = load ptr, ptr %id, align 8, !dbg !60
  %v.i643 = ptrtoint ptr %id2 to i64, !dbg !60
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !60
  %cond5 = trunc i64 %streq4 to i1, !dbg !60
  br i1 %cond5, label %then6, label %else7, !dbg !60

then6:                                            ; preds = %merge
  ret i64 3, !dbg !61

else7:                                            ; preds = %merge
  br label %merge8, !dbg !61

merge8:                                           ; preds = %else7
  %id9 = load ptr, ptr %id, align 8, !dbg !61
  %v.i6410 = ptrtoint ptr %id9 to i64, !dbg !61
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !61
  %cond12 = trunc i64 %streq11 to i1, !dbg !61
  br i1 %cond12, label %then13, label %else14, !dbg !61

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !62

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !62

merge15:                                          ; preds = %else14
  %id16 = load ptr, ptr %id, align 8, !dbg !62
  %v.i6417 = ptrtoint ptr %id16 to i64, !dbg !62
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !62
  %cond19 = trunc i64 %streq18 to i1, !dbg !62
  br i1 %cond19, label %then20, label %else21, !dbg !62

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !63

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !63

merge22:                                          ; preds = %else21
  %id23 = load ptr, ptr %id, align 8, !dbg !63
  %v.i6424 = ptrtoint ptr %id23 to i64, !dbg !63
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !63
  %cond26 = trunc i64 %streq25 to i1, !dbg !63
  br i1 %cond26, label %then27, label %else28, !dbg !63

then27:                                           ; preds = %merge22
  ret i64 3, !dbg !64

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !64

merge29:                                          ; preds = %else28
  %id30 = load ptr, ptr %id, align 8, !dbg !64
  %v.i6431 = ptrtoint ptr %id30 to i64, !dbg !64
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !64
  %cond33 = trunc i64 %streq32 to i1, !dbg !64
  br i1 %cond33, label %then34, label %else35, !dbg !64

then34:                                           ; preds = %merge29
  ret i64 2, !dbg !65

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !65

merge36:                                          ; preds = %else35
  %id37 = load ptr, ptr %id, align 8, !dbg !65
  %v.i6438 = ptrtoint ptr %id37 to i64, !dbg !65
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !65
  %cond40 = trunc i64 %streq39 to i1, !dbg !65
  br i1 %cond40, label %then41, label %else42, !dbg !65

then41:                                           ; preds = %merge36
  ret i64 2, !dbg !66

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !66

merge43:                                          ; preds = %else42
  %id44 = load ptr, ptr %id, align 8, !dbg !66
  %v.i6445 = ptrtoint ptr %id44 to i64, !dbg !66
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !66
  %cond47 = trunc i64 %streq46 to i1, !dbg !66
  br i1 %cond47, label %then48, label %else49, !dbg !66

then48:                                           ; preds = %merge43
  ret i64 2, !dbg !67

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !67

merge50:                                          ; preds = %else49
  %id51 = load ptr, ptr %id, align 8, !dbg !67
  %v.i6452 = ptrtoint ptr %id51 to i64, !dbg !67
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !67
  %cond54 = trunc i64 %streq53 to i1, !dbg !67
  br i1 %cond54, label %then55, label %else56, !dbg !67

then55:                                           ; preds = %merge50
  ret i64 2, !dbg !68

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !68

merge57:                                          ; preds = %else56
  %id58 = load ptr, ptr %id, align 8, !dbg !68
  %v.i6459 = ptrtoint ptr %id58 to i64, !dbg !68
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !68
  %cond61 = trunc i64 %streq60 to i1, !dbg !68
  br i1 %cond61, label %then62, label %else63, !dbg !68

then62:                                           ; preds = %merge57
  ret i64 2, !dbg !69

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !69

merge64:                                          ; preds = %else63
  %id65 = load ptr, ptr %id, align 8, !dbg !69
  %v.i6466 = ptrtoint ptr %id65 to i64, !dbg !69
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !69
  %cond68 = trunc i64 %streq67 to i1, !dbg !69
  br i1 %cond68, label %then69, label %else70, !dbg !69

then69:                                           ; preds = %merge64
  ret i64 2, !dbg !70

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !70

merge71:                                          ; preds = %else70
  %id72 = load ptr, ptr %id, align 8, !dbg !70
  %v.i6473 = ptrtoint ptr %id72 to i64, !dbg !70
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !70
  %cond75 = trunc i64 %streq74 to i1, !dbg !70
  br i1 %cond75, label %then76, label %else77, !dbg !70

then76:                                           ; preds = %merge71
  ret i64 2, !dbg !71

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !71

merge78:                                          ; preds = %else77
  %id79 = load ptr, ptr %id, align 8, !dbg !71
  %v.i6480 = ptrtoint ptr %id79 to i64, !dbg !71
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !71
  %cond82 = trunc i64 %streq81 to i1, !dbg !71
  br i1 %cond82, label %then83, label %else84, !dbg !71

then83:                                           ; preds = %merge78
  ret i64 1, !dbg !72

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !72

merge85:                                          ; preds = %else84
  %id86 = load ptr, ptr %id, align 8, !dbg !72
  %v.i6487 = ptrtoint ptr %id86 to i64, !dbg !72
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !72
  %cond89 = trunc i64 %streq88 to i1, !dbg !72
  br i1 %cond89, label %then90, label %else91, !dbg !72

then90:                                           ; preds = %merge85
  ret i64 1, !dbg !73

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !73

merge92:                                          ; preds = %else91
  %id93 = load ptr, ptr %id, align 8, !dbg !73
  %v.i6494 = ptrtoint ptr %id93 to i64, !dbg !73
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !73
  %cond96 = trunc i64 %streq95 to i1, !dbg !73
  br i1 %cond96, label %then97, label %else98, !dbg !73

then97:                                           ; preds = %merge92
  ret i64 1, !dbg !74

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !74

merge99:                                          ; preds = %else98
  ret i64 0, !dbg !75
}

define internal ptr @sev_display(i64 %0) !dbg !76 {
entry:
  %level = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %level, align 8, !dbg !75
  %level1 = load i64, ptr %level, align 8, !dbg !75
  %eq = icmp eq i64 %level1, 3, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !77
  %eq3 = icmp eq i64 %level2, 2, !dbg !77
  %eq.i644 = zext i1 %eq3 to i64, !dbg !77
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !77
  br i1 %cond5, label %then6, label %else7, !dbg !77

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !78

else7:                                            ; preds = %merge
  br label %merge8, !dbg !78

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !78
  %eq10 = icmp eq i64 %level9, 1, !dbg !78
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !78
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !78
  br i1 %cond12, label %then13, label %else14, !dbg !78

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !79

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !79

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !80
}

define i64 @rule_category_for_id(ptr %0) !dbg !81 {
entry:
  %id = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %id, align 8, !dbg !80
  %id1 = load ptr, ptr %id, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %id1 to i64, !dbg !80
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !80
  %cond = trunc i64 %streq to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  ret i64 0, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %id2 = load ptr, ptr %id, align 8, !dbg !82
  %v.i643 = ptrtoint ptr %id2 to i64, !dbg !82
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !82
  %cond5 = trunc i64 %streq4 to i1, !dbg !82
  br i1 %cond5, label %then6, label %else7, !dbg !82

then6:                                            ; preds = %merge
  ret i64 0, !dbg !83

else7:                                            ; preds = %merge
  br label %merge8, !dbg !83

merge8:                                           ; preds = %else7
  %id9 = load ptr, ptr %id, align 8, !dbg !83
  %v.i6410 = ptrtoint ptr %id9 to i64, !dbg !83
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !83
  %cond12 = trunc i64 %streq11 to i1, !dbg !83
  br i1 %cond12, label %then13, label %else14, !dbg !83

then13:                                           ; preds = %merge8
  ret i64 0, !dbg !84

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !84

merge15:                                          ; preds = %else14
  %id16 = load ptr, ptr %id, align 8, !dbg !84
  %v.i6417 = ptrtoint ptr %id16 to i64, !dbg !84
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !84
  %cond19 = trunc i64 %streq18 to i1, !dbg !84
  br i1 %cond19, label %then20, label %else21, !dbg !84

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !85

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !85

merge22:                                          ; preds = %else21
  %id23 = load ptr, ptr %id, align 8, !dbg !85
  %v.i6424 = ptrtoint ptr %id23 to i64, !dbg !85
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !85
  %cond26 = trunc i64 %streq25 to i1, !dbg !85
  br i1 %cond26, label %then27, label %else28, !dbg !85

then27:                                           ; preds = %merge22
  ret i64 5, !dbg !86

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !86

merge29:                                          ; preds = %else28
  %id30 = load ptr, ptr %id, align 8, !dbg !86
  %v.i6431 = ptrtoint ptr %id30 to i64, !dbg !86
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !86
  %cond33 = trunc i64 %streq32 to i1, !dbg !86
  br i1 %cond33, label %then34, label %else35, !dbg !86

then34:                                           ; preds = %merge29
  ret i64 3, !dbg !87

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !87

merge36:                                          ; preds = %else35
  %id37 = load ptr, ptr %id, align 8, !dbg !87
  %v.i6438 = ptrtoint ptr %id37 to i64, !dbg !87
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !87
  %cond40 = trunc i64 %streq39 to i1, !dbg !87
  br i1 %cond40, label %then41, label %else42, !dbg !87

then41:                                           ; preds = %merge36
  ret i64 3, !dbg !88

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !88

merge43:                                          ; preds = %else42
  %id44 = load ptr, ptr %id, align 8, !dbg !88
  %v.i6445 = ptrtoint ptr %id44 to i64, !dbg !88
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !88
  %cond47 = trunc i64 %streq46 to i1, !dbg !88
  br i1 %cond47, label %then48, label %else49, !dbg !88

then48:                                           ; preds = %merge43
  ret i64 0, !dbg !89

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !89

merge50:                                          ; preds = %else49
  %id51 = load ptr, ptr %id, align 8, !dbg !89
  %v.i6452 = ptrtoint ptr %id51 to i64, !dbg !89
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !89
  %cond54 = trunc i64 %streq53 to i1, !dbg !89
  br i1 %cond54, label %then55, label %else56, !dbg !89

then55:                                           ; preds = %merge50
  ret i64 3, !dbg !90

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !90

merge57:                                          ; preds = %else56
  %id58 = load ptr, ptr %id, align 8, !dbg !90
  %v.i6459 = ptrtoint ptr %id58 to i64, !dbg !90
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !90
  %cond61 = trunc i64 %streq60 to i1, !dbg !90
  br i1 %cond61, label %then62, label %else63, !dbg !90

then62:                                           ; preds = %merge57
  ret i64 3, !dbg !91

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !91

merge64:                                          ; preds = %else63
  %id65 = load ptr, ptr %id, align 8, !dbg !91
  %v.i6466 = ptrtoint ptr %id65 to i64, !dbg !91
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !91
  %cond68 = trunc i64 %streq67 to i1, !dbg !91
  br i1 %cond68, label %then69, label %else70, !dbg !91

then69:                                           ; preds = %merge64
  ret i64 3, !dbg !92

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !92

merge71:                                          ; preds = %else70
  %id72 = load ptr, ptr %id, align 8, !dbg !92
  %v.i6473 = ptrtoint ptr %id72 to i64, !dbg !92
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !92
  %cond75 = trunc i64 %streq74 to i1, !dbg !92
  br i1 %cond75, label %then76, label %else77, !dbg !92

then76:                                           ; preds = %merge71
  ret i64 0, !dbg !93

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !93

merge78:                                          ; preds = %else77
  %id79 = load ptr, ptr %id, align 8, !dbg !93
  %v.i6480 = ptrtoint ptr %id79 to i64, !dbg !93
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !93
  %cond82 = trunc i64 %streq81 to i1, !dbg !93
  br i1 %cond82, label %then83, label %else84, !dbg !93

then83:                                           ; preds = %merge78
  ret i64 3, !dbg !94

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !94

merge85:                                          ; preds = %else84
  %id86 = load ptr, ptr %id, align 8, !dbg !94
  %v.i6487 = ptrtoint ptr %id86 to i64, !dbg !94
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !94
  %cond89 = trunc i64 %streq88 to i1, !dbg !94
  br i1 %cond89, label %then90, label %else91, !dbg !94

then90:                                           ; preds = %merge85
  ret i64 4, !dbg !95

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !95

merge92:                                          ; preds = %else91
  %id93 = load ptr, ptr %id, align 8, !dbg !95
  %v.i6494 = ptrtoint ptr %id93 to i64, !dbg !95
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !95
  %cond96 = trunc i64 %streq95 to i1, !dbg !95
  br i1 %cond96, label %then97, label %else98, !dbg !95

then97:                                           ; preds = %merge92
  ret i64 4, !dbg !96

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !96

merge99:                                          ; preds = %else98
  ret i64 0, !dbg !97
}

define internal ptr @cat_display(i64 %0) !dbg !98 {
entry:
  %cat = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %cat, align 8, !dbg !97
  %cat1 = load i64, ptr %cat, align 8, !dbg !97
  %eq = icmp eq i64 %cat1, 0, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %cat2 = load i64, ptr %cat, align 8, !dbg !99
  %eq3 = icmp eq i64 %cat2, 1, !dbg !99
  %eq.i644 = zext i1 %eq3 to i64, !dbg !99
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !99
  br i1 %cond5, label %then6, label %else7, !dbg !99

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), !dbg !100

else7:                                            ; preds = %merge
  br label %merge8, !dbg !100

merge8:                                           ; preds = %else7
  %cat9 = load i64, ptr %cat, align 8, !dbg !100
  %eq10 = icmp eq i64 %cat9, 2, !dbg !100
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !100
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !100
  br i1 %cond12, label %then13, label %else14, !dbg !100

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr), !dbg !101

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !101

merge15:                                          ; preds = %else14
  %cat16 = load i64, ptr %cat, align 8, !dbg !101
  %eq17 = icmp eq i64 %cat16, 3, !dbg !101
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !101
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !101
  br i1 %cond19, label %then20, label %else21, !dbg !101

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), !dbg !102

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !102

merge22:                                          ; preds = %else21
  %cat23 = load i64, ptr %cat, align 8, !dbg !102
  %eq24 = icmp eq i64 %cat23, 4, !dbg !102
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !102
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !102
  br i1 %cond26, label %then27, label %else28, !dbg !102

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr), !dbg !103

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !103

merge29:                                          ; preds = %else28
  %cat30 = load i64, ptr %cat, align 8, !dbg !103
  %eq31 = icmp eq i64 %cat30, 5, !dbg !103
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !103
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !103
  br i1 %cond33, label %then34, label %else35, !dbg !103

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), !dbg !104

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !104

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr), !dbg !105
}

define i1 @rule_implemented(ptr %0) !dbg !106 {
entry:
  %id = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %id, align 8, !dbg !105
  %id1 = load ptr, ptr %id, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %id1 to i64, !dbg !105
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !105
  %cond = trunc i64 %streq to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret i1 true, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %id2 = load ptr, ptr %id, align 8, !dbg !107
  %v.i643 = ptrtoint ptr %id2 to i64, !dbg !107
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !107
  %cond5 = trunc i64 %streq4 to i1, !dbg !107
  br i1 %cond5, label %then6, label %else7, !dbg !107

then6:                                            ; preds = %merge
  ret i1 true, !dbg !108

else7:                                            ; preds = %merge
  br label %merge8, !dbg !108

merge8:                                           ; preds = %else7
  %id9 = load ptr, ptr %id, align 8, !dbg !108
  %v.i6410 = ptrtoint ptr %id9 to i64, !dbg !108
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !108
  %cond12 = trunc i64 %streq11 to i1, !dbg !108
  br i1 %cond12, label %then13, label %else14, !dbg !108

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !109

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !109

merge15:                                          ; preds = %else14
  %id16 = load ptr, ptr %id, align 8, !dbg !109
  %v.i6417 = ptrtoint ptr %id16 to i64, !dbg !109
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !109
  %cond19 = trunc i64 %streq18 to i1, !dbg !109
  br i1 %cond19, label %then20, label %else21, !dbg !109

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !110

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !110

merge22:                                          ; preds = %else21
  ret i1 false, !dbg !111
}

define i1 @rule_is_fixable(ptr %0) !dbg !112 {
entry:
  %id = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %id, align 8, !dbg !111
  %id1 = load ptr, ptr %id, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %id1 to i64, !dbg !111
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !111
  %cond = trunc i64 %streq to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret i1 true, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %id2 = load ptr, ptr %id, align 8, !dbg !113
  %v.i643 = ptrtoint ptr %id2 to i64, !dbg !113
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !113
  %cond5 = trunc i64 %streq4 to i1, !dbg !113
  br i1 %cond5, label %then6, label %else7, !dbg !113

then6:                                            ; preds = %merge
  ret i1 true, !dbg !114

else7:                                            ; preds = %merge
  br label %merge8, !dbg !114

merge8:                                           ; preds = %else7
  %id9 = load ptr, ptr %id, align 8, !dbg !114
  %v.i6410 = ptrtoint ptr %id9 to i64, !dbg !114
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !114
  %cond12 = trunc i64 %streq11 to i1, !dbg !114
  br i1 %cond12, label %then13, label %else14, !dbg !114

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !115

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !115

merge15:                                          ; preds = %else14
  ret i1 false, !dbg !116
}

define void @lint_list_rules(i64 %0) !dbg !117 {
entry:
  %profile = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %profile, align 8, !dbg !116
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr)), !dbg !116
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
    #dbg_declare(ptr %i, !119, !DIExpression(), !130)
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !131
  %call = call i64 @builtin_rule_count(), !dbg !131
  %lt = icmp slt i64 %i1, %call, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !132
  %call3 = call ptr @rule_id_for_index(i64 %i2), !dbg !132
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !132
  %id = alloca i64, align 8, !dbg !132
  store i64 %r.nat, ptr %id, align 8, !dbg !132
    #dbg_declare(ptr %id, !121, !DIExpression(), !133)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !134
  %call4 = call ptr @rule_name_for_id(ptr %a.ptr), !dbg !134
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !134
  %name = alloca i64, align 8, !dbg !134
  store i64 %r.nat5, ptr %name, align 8, !dbg !134
    #dbg_declare(ptr %name, !122, !DIExpression(), !135)
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !136
  %call7 = call ptr @rule_description_for_id(ptr %a.ptr6), !dbg !136
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !136
  %desc = alloca i64, align 8, !dbg !136
  store i64 %r.nat8, ptr %desc, align 8, !dbg !136
    #dbg_declare(ptr %desc, !123, !DIExpression(), !137)
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !138
  %call10 = call i64 @rule_severity_for_id(ptr %a.ptr9), !dbg !138
  %sev = alloca i64, align 8, !dbg !138
  store i64 %call10, ptr %sev, align 8, !dbg !138
    #dbg_declare(ptr %sev, !124, !DIExpression(), !139)
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !140
  %call12 = call i64 @rule_category_for_id(ptr %a.ptr11), !dbg !140
  %cat = alloca i64, align 8, !dbg !140
  store i64 %call12, ptr %cat, align 8, !dbg !140
    #dbg_declare(ptr %cat, !125, !DIExpression(), !141)
  %a.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !142
  %call14 = call i1 @rule_implemented(ptr %a.ptr13), !dbg !142
  %p.nat = zext i1 %call14 to i64, !dbg !142
  %is_impl = alloca i64, align 8, !dbg !142
  store i64 %p.nat, ptr %is_impl, align 8, !dbg !142
    #dbg_declare(ptr %is_impl, !126, !DIExpression(), !143)
  %line = alloca ptr, align 8, !dbg !144
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), ptr %line, align 8, !dbg !144
    #dbg_declare(ptr %line, !127, !DIExpression(), !145)
  %line15 = load ptr, ptr %line, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %line15 to i64, !dbg !146
  %a.ptr16 = inttoptr i64 %v.i64 to ptr, !dbg !146
  %a.ptr17 = inttoptr i64 %r.nat to ptr, !dbg !146
  %call18 = call ptr @rules_scat(ptr %a.ptr16, ptr %a.ptr17), !dbg !146
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !146
  store i64 %r.nat19, ptr %line, align 8, !dbg !146
  %line20 = load ptr, ptr %line, align 8, !dbg !147
  %v.i6421 = ptrtoint ptr %line20 to i64, !dbg !147
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !147
  %call23 = call ptr @rules_scat(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr)), !dbg !147
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !147
  store i64 %r.nat24, ptr %line, align 8, !dbg !147
  %line25 = load ptr, ptr %line, align 8, !dbg !148
  %v.i6426 = ptrtoint ptr %line25 to i64, !dbg !148
  %call27 = call ptr @sev_display(i64 %call10), !dbg !148
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !148
  %a.ptr29 = inttoptr i64 %v.i6426 to ptr, !dbg !148
  %a.ptr30 = inttoptr i64 %r.nat28 to ptr, !dbg !148
  %call31 = call ptr @rules_scat(ptr %a.ptr29, ptr %a.ptr30), !dbg !148
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !148
  store i64 %r.nat32, ptr %line, align 8, !dbg !148
  %line33 = load ptr, ptr %line, align 8, !dbg !149
  %v.i6434 = ptrtoint ptr %line33 to i64, !dbg !149
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !149
  %call36 = call ptr @rules_scat(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64) to ptr)), !dbg !149
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !149
  store i64 %r.nat37, ptr %line, align 8, !dbg !149
  %line38 = load ptr, ptr %line, align 8, !dbg !150
  %v.i6439 = ptrtoint ptr %line38 to i64, !dbg !150
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !150
  %a.ptr41 = inttoptr i64 %r.nat5 to ptr, !dbg !150
  %call42 = call ptr @rules_scat(ptr %a.ptr40, ptr %a.ptr41), !dbg !150
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !150
  store i64 %r.nat43, ptr %line, align 8, !dbg !150
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %cond44 = trunc i64 %not to i1, !dbg !150
  br i1 %cond44, label %then, label %else, !dbg !150

while.end:                                        ; preds = %while.cond
  ret void, !dbg !151

then:                                             ; preds = %while.body
  %line45 = load ptr, ptr %line, align 8, !dbg !152
  %v.i6446 = ptrtoint ptr %line45 to i64, !dbg !152
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !152
  %call48 = call ptr @rules_scat(ptr %a.ptr47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64) to ptr)), !dbg !152
  %r.nat49 = ptrtoint ptr %call48 to i64, !dbg !152
  store i64 %r.nat49, ptr %line, align 8, !dbg !152
  br label %merge, !dbg !152

else:                                             ; preds = %while.body
  br label %merge, !dbg !152

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat49, %then ], [ 0, %else ], !dbg !152
  %line50 = load ptr, ptr %line, align 8, !dbg !152
  %v.i6451 = ptrtoint ptr %line50 to i64, !dbg !152
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !152
  call void @println(ptr %a.ptr52), !dbg !152
  %detail = alloca ptr, align 8, !dbg !153
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64), ptr %detail, align 8, !dbg !153
    #dbg_declare(ptr %detail, !128, !DIExpression(), !154)
  %detail53 = load ptr, ptr %detail, align 8, !dbg !155
  %v.i6454 = ptrtoint ptr %detail53 to i64, !dbg !155
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !155
  %a.ptr56 = inttoptr i64 %r.nat8 to ptr, !dbg !155
  %call57 = call ptr @rules_scat(ptr %a.ptr55, ptr %a.ptr56), !dbg !155
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !155
  store i64 %r.nat58, ptr %detail, align 8, !dbg !155
  %detail59 = load ptr, ptr %detail, align 8, !dbg !155
  %v.i6460 = ptrtoint ptr %detail59 to i64, !dbg !155
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !155
  call void @println(ptr %a.ptr61), !dbg !155
  %i62 = load i64, ptr %i, align 8, !dbg !151
  %add = add i64 %i62, 1, !dbg !151
  store i64 %add, ptr %i, align 8, !dbg !151
  br label %while.cond, !dbg !151
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/lint/rules.vl", directory: ".")
!2 = distinct !DISubprogram(name: "rules_scat", linkageName: "rules_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 12, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "builtin_rule_count", linkageName: "builtin_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 17, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "rule_id_for_index", linkageName: "rule_id_for_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 22, column: 21, scope: !8)
!10 = !DILocation(line: 23, column: 21, scope: !8)
!11 = !DILocation(line: 24, column: 21, scope: !8)
!12 = !DILocation(line: 25, column: 21, scope: !8)
!13 = !DILocation(line: 26, column: 21, scope: !8)
!14 = !DILocation(line: 27, column: 21, scope: !8)
!15 = !DILocation(line: 28, column: 21, scope: !8)
!16 = !DILocation(line: 29, column: 21, scope: !8)
!17 = !DILocation(line: 30, column: 21, scope: !8)
!18 = !DILocation(line: 31, column: 21, scope: !8)
!19 = !DILocation(line: 32, column: 22, scope: !8)
!20 = !DILocation(line: 33, column: 22, scope: !8)
!21 = !DILocation(line: 34, column: 22, scope: !8)
!22 = !DILocation(line: 35, column: 22, scope: !8)
!23 = !DILocation(line: 36, column: 22, scope: !8)
!24 = !DILocation(line: 37, column: 5, scope: !8)
!25 = distinct !DISubprogram(name: "rule_name_for_id", linkageName: "rule_name_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 42, column: 23, scope: !25)
!27 = !DILocation(line: 43, column: 23, scope: !25)
!28 = !DILocation(line: 44, column: 23, scope: !25)
!29 = !DILocation(line: 45, column: 23, scope: !25)
!30 = !DILocation(line: 46, column: 23, scope: !25)
!31 = !DILocation(line: 47, column: 23, scope: !25)
!32 = !DILocation(line: 48, column: 23, scope: !25)
!33 = !DILocation(line: 49, column: 23, scope: !25)
!34 = !DILocation(line: 50, column: 23, scope: !25)
!35 = !DILocation(line: 51, column: 23, scope: !25)
!36 = !DILocation(line: 52, column: 23, scope: !25)
!37 = !DILocation(line: 53, column: 23, scope: !25)
!38 = !DILocation(line: 54, column: 23, scope: !25)
!39 = !DILocation(line: 55, column: 23, scope: !25)
!40 = !DILocation(line: 56, column: 23, scope: !25)
!41 = !DILocation(line: 57, column: 5, scope: !25)
!42 = distinct !DISubprogram(name: "rule_description_for_id", linkageName: "rule_description_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 62, column: 23, scope: !42)
!44 = !DILocation(line: 63, column: 23, scope: !42)
!45 = !DILocation(line: 64, column: 23, scope: !42)
!46 = !DILocation(line: 65, column: 23, scope: !42)
!47 = !DILocation(line: 66, column: 23, scope: !42)
!48 = !DILocation(line: 67, column: 23, scope: !42)
!49 = !DILocation(line: 68, column: 23, scope: !42)
!50 = !DILocation(line: 69, column: 23, scope: !42)
!51 = !DILocation(line: 70, column: 23, scope: !42)
!52 = !DILocation(line: 71, column: 23, scope: !42)
!53 = !DILocation(line: 72, column: 23, scope: !42)
!54 = !DILocation(line: 73, column: 23, scope: !42)
!55 = !DILocation(line: 74, column: 23, scope: !42)
!56 = !DILocation(line: 75, column: 23, scope: !42)
!57 = !DILocation(line: 76, column: 23, scope: !42)
!58 = !DILocation(line: 77, column: 5, scope: !42)
!59 = distinct !DISubprogram(name: "rule_severity_for_id", linkageName: "rule_severity_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 82, column: 23, scope: !59)
!61 = !DILocation(line: 83, column: 23, scope: !59)
!62 = !DILocation(line: 84, column: 23, scope: !59)
!63 = !DILocation(line: 85, column: 23, scope: !59)
!64 = !DILocation(line: 86, column: 23, scope: !59)
!65 = !DILocation(line: 87, column: 23, scope: !59)
!66 = !DILocation(line: 88, column: 23, scope: !59)
!67 = !DILocation(line: 89, column: 23, scope: !59)
!68 = !DILocation(line: 90, column: 23, scope: !59)
!69 = !DILocation(line: 91, column: 23, scope: !59)
!70 = !DILocation(line: 92, column: 23, scope: !59)
!71 = !DILocation(line: 93, column: 23, scope: !59)
!72 = !DILocation(line: 94, column: 23, scope: !59)
!73 = !DILocation(line: 95, column: 23, scope: !59)
!74 = !DILocation(line: 96, column: 23, scope: !59)
!75 = !DILocation(line: 97, column: 5, scope: !59)
!76 = distinct !DISubprogram(name: "sev_display", linkageName: "sev_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 102, column: 21, scope: !76)
!78 = !DILocation(line: 103, column: 21, scope: !76)
!79 = !DILocation(line: 104, column: 21, scope: !76)
!80 = !DILocation(line: 105, column: 5, scope: !76)
!81 = distinct !DISubprogram(name: "rule_category_for_id", linkageName: "rule_category_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 110, column: 23, scope: !81)
!83 = !DILocation(line: 111, column: 23, scope: !81)
!84 = !DILocation(line: 112, column: 23, scope: !81)
!85 = !DILocation(line: 113, column: 23, scope: !81)
!86 = !DILocation(line: 114, column: 23, scope: !81)
!87 = !DILocation(line: 115, column: 23, scope: !81)
!88 = !DILocation(line: 116, column: 23, scope: !81)
!89 = !DILocation(line: 117, column: 23, scope: !81)
!90 = !DILocation(line: 118, column: 23, scope: !81)
!91 = !DILocation(line: 119, column: 23, scope: !81)
!92 = !DILocation(line: 120, column: 23, scope: !81)
!93 = !DILocation(line: 121, column: 23, scope: !81)
!94 = !DILocation(line: 122, column: 23, scope: !81)
!95 = !DILocation(line: 123, column: 23, scope: !81)
!96 = !DILocation(line: 124, column: 23, scope: !81)
!97 = !DILocation(line: 125, column: 5, scope: !81)
!98 = distinct !DISubprogram(name: "cat_display", linkageName: "cat_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 129, column: 19, scope: !98)
!100 = !DILocation(line: 130, column: 19, scope: !98)
!101 = !DILocation(line: 131, column: 19, scope: !98)
!102 = !DILocation(line: 132, column: 19, scope: !98)
!103 = !DILocation(line: 133, column: 19, scope: !98)
!104 = !DILocation(line: 134, column: 19, scope: !98)
!105 = !DILocation(line: 135, column: 5, scope: !98)
!106 = distinct !DISubprogram(name: "rule_implemented", linkageName: "rule_implemented", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 140, column: 23, scope: !106)
!108 = !DILocation(line: 141, column: 23, scope: !106)
!109 = !DILocation(line: 142, column: 23, scope: !106)
!110 = !DILocation(line: 143, column: 23, scope: !106)
!111 = !DILocation(line: 144, column: 5, scope: !106)
!112 = distinct !DISubprogram(name: "rule_is_fixable", linkageName: "rule_is_fixable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 149, column: 23, scope: !112)
!114 = !DILocation(line: 150, column: 23, scope: !112)
!115 = !DILocation(line: 151, column: 23, scope: !112)
!116 = !DILocation(line: 152, column: 5, scope: !112)
!117 = distinct !DISubprogram(name: "lint_list_rules", linkageName: "lint_list_rules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !121, !122, !123, !124, !125, !126, !127, !128}
!119 = !DILocalVariable(name: "i", scope: !117, file: !1, line: 160, type: !120)
!120 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!121 = !DILocalVariable(name: "id", scope: !117, file: !1, line: 162, type: !120)
!122 = !DILocalVariable(name: "name", scope: !117, file: !1, line: 163, type: !120)
!123 = !DILocalVariable(name: "desc", scope: !117, file: !1, line: 164, type: !120)
!124 = !DILocalVariable(name: "sev", scope: !117, file: !1, line: 165, type: !120)
!125 = !DILocalVariable(name: "cat", scope: !117, file: !1, line: 166, type: !120)
!126 = !DILocalVariable(name: "is_impl", scope: !117, file: !1, line: 167, type: !120)
!127 = !DILocalVariable(name: "line", scope: !117, file: !1, line: 169, type: !120)
!128 = !DILocalVariable(name: "detail", scope: !117, file: !1, line: 181, type: !120)
!129 = !DILocation(line: 160, column: 5, scope: !117)
!130 = !DILocation(line: 160, scope: !117)
!131 = !DILocation(line: 161, column: 5, scope: !117)
!132 = !DILocation(line: 162, column: 9, scope: !117)
!133 = !DILocation(line: 162, scope: !117)
!134 = !DILocation(line: 163, column: 9, scope: !117)
!135 = !DILocation(line: 163, scope: !117)
!136 = !DILocation(line: 164, column: 9, scope: !117)
!137 = !DILocation(line: 164, scope: !117)
!138 = !DILocation(line: 165, column: 9, scope: !117)
!139 = !DILocation(line: 165, scope: !117)
!140 = !DILocation(line: 166, column: 9, scope: !117)
!141 = !DILocation(line: 166, scope: !117)
!142 = !DILocation(line: 167, column: 9, scope: !117)
!143 = !DILocation(line: 167, scope: !117)
!144 = !DILocation(line: 169, column: 9, scope: !117)
!145 = !DILocation(line: 169, scope: !117)
!146 = !DILocation(line: 170, column: 14, scope: !117)
!147 = !DILocation(line: 171, column: 14, scope: !117)
!148 = !DILocation(line: 172, column: 14, scope: !117)
!149 = !DILocation(line: 173, column: 14, scope: !117)
!150 = !DILocation(line: 174, column: 14, scope: !117)
!151 = !DILocation(line: 184, column: 11, scope: !117)
!152 = !DILocation(line: 177, column: 18, scope: !117)
!153 = !DILocation(line: 181, column: 9, scope: !117)
!154 = !DILocation(line: 181, scope: !117)
!155 = !DILocation(line: 182, column: 16, scope: !117)
