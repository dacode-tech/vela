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

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @print(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @rules_scat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @builtin_rule_count() !dbg !10 {
entry:
  ret i64 15, !dbg !11
}

define i64 @rule_id_for_index(i64 %0) !dbg !12 {
entry:
  %index = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %index, align 8, !dbg !11
  %index1 = load i64, ptr %index, align 8, !dbg !11, !tbaa !6
  %eq = icmp eq i64 %index1, 0, !dbg !11
  %eq.i64 = zext i1 %eq to i64, !dbg !11
  %cond = trunc i64 %eq.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !13, !tbaa !6
  %eq3 = icmp eq i64 %index2, 1, !dbg !13
  %eq.i644 = zext i1 %eq3 to i64, !dbg !13
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !13
  br i1 %cond5, label %then6, label %else7, !dbg !13

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !14

else7:                                            ; preds = %merge
  br label %merge8, !dbg !14

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !14, !tbaa !6
  %eq10 = icmp eq i64 %index9, 2, !dbg !14
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !14
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !14
  br i1 %cond12, label %then13, label %else14, !dbg !14

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !15

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !15

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !15, !tbaa !6
  %eq17 = icmp eq i64 %index16, 3, !dbg !15
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !15
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !15
  br i1 %cond19, label %then20, label %else21, !dbg !15

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !16

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !16

merge22:                                          ; preds = %else21
  %index23 = load i64, ptr %index, align 8, !dbg !16, !tbaa !6
  %eq24 = icmp eq i64 %index23, 4, !dbg !16
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !16
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !16
  br i1 %cond26, label %then27, label %else28, !dbg !16

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !17

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !17

merge29:                                          ; preds = %else28
  %index30 = load i64, ptr %index, align 8, !dbg !17, !tbaa !6
  %eq31 = icmp eq i64 %index30, 5, !dbg !17
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !17
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !17
  br i1 %cond33, label %then34, label %else35, !dbg !17

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !18

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !18

merge36:                                          ; preds = %else35
  %index37 = load i64, ptr %index, align 8, !dbg !18, !tbaa !6
  %eq38 = icmp eq i64 %index37, 6, !dbg !18
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !18
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !18
  br i1 %cond40, label %then41, label %else42, !dbg !18

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !19

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !19

merge43:                                          ; preds = %else42
  %index44 = load i64, ptr %index, align 8, !dbg !19, !tbaa !6
  %eq45 = icmp eq i64 %index44, 7, !dbg !19
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !19
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !19
  br i1 %cond47, label %then48, label %else49, !dbg !19

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !20

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !20

merge50:                                          ; preds = %else49
  %index51 = load i64, ptr %index, align 8, !dbg !20, !tbaa !6
  %eq52 = icmp eq i64 %index51, 8, !dbg !20
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !20
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !20
  br i1 %cond54, label %then55, label %else56, !dbg !20

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !21

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !21

merge57:                                          ; preds = %else56
  %index58 = load i64, ptr %index, align 8, !dbg !21, !tbaa !6
  %eq59 = icmp eq i64 %index58, 9, !dbg !21
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !21
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !21
  br i1 %cond61, label %then62, label %else63, !dbg !21

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !22

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !22

merge64:                                          ; preds = %else63
  %index65 = load i64, ptr %index, align 8, !dbg !22, !tbaa !6
  %eq66 = icmp eq i64 %index65, 10, !dbg !22
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !22
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !22
  br i1 %cond68, label %then69, label %else70, !dbg !22

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !23

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !23

merge71:                                          ; preds = %else70
  %index72 = load i64, ptr %index, align 8, !dbg !23, !tbaa !6
  %eq73 = icmp eq i64 %index72, 11, !dbg !23
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !23
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !23
  br i1 %cond75, label %then76, label %else77, !dbg !23

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !24

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !24

merge78:                                          ; preds = %else77
  %index79 = load i64, ptr %index, align 8, !dbg !24, !tbaa !6
  %eq80 = icmp eq i64 %index79, 12, !dbg !24
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !24
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !24
  br i1 %cond82, label %then83, label %else84, !dbg !24

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !25

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !25

merge85:                                          ; preds = %else84
  %index86 = load i64, ptr %index, align 8, !dbg !25, !tbaa !6
  %eq87 = icmp eq i64 %index86, 13, !dbg !25
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !25
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !25
  br i1 %cond89, label %then90, label %else91, !dbg !25

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !26

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !26

merge92:                                          ; preds = %else91
  %index93 = load i64, ptr %index, align 8, !dbg !26, !tbaa !6
  %eq94 = icmp eq i64 %index93, 14, !dbg !26
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !26
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !26
  br i1 %cond96, label %then97, label %else98, !dbg !26

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !27

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !27

merge99:                                          ; preds = %else98
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !28
}

define i64 @rule_name_for_id(i64 %0) !dbg !29 {
entry:
  %id = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %id, align 8, !dbg !28
  %id1 = load i64, ptr %id, align 8, !dbg !28, !tbaa !6
  %streq = call i64 @str_eq(i64 %id1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !28
  %cond = trunc i64 %streq to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !30, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %id2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !30
  %cond4 = trunc i64 %streq3 to i1, !dbg !30
  br i1 %cond4, label %then5, label %else6, !dbg !30

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !31

else6:                                            ; preds = %merge
  br label %merge7, !dbg !31

merge7:                                           ; preds = %else6
  %id8 = load i64, ptr %id, align 8, !dbg !31, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %id8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !31
  %cond10 = trunc i64 %streq9 to i1, !dbg !31
  br i1 %cond10, label %then11, label %else12, !dbg !31

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !32

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !32

merge13:                                          ; preds = %else12
  %id14 = load i64, ptr %id, align 8, !dbg !32, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %id14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !32
  %cond16 = trunc i64 %streq15 to i1, !dbg !32
  br i1 %cond16, label %then17, label %else18, !dbg !32

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !33

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !33

merge19:                                          ; preds = %else18
  %id20 = load i64, ptr %id, align 8, !dbg !33, !tbaa !6
  %streq21 = call i64 @str_eq(i64 %id20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !33
  %cond22 = trunc i64 %streq21 to i1, !dbg !33
  br i1 %cond22, label %then23, label %else24, !dbg !33

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !34

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !34

merge25:                                          ; preds = %else24
  %id26 = load i64, ptr %id, align 8, !dbg !34, !tbaa !6
  %streq27 = call i64 @str_eq(i64 %id26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !34
  %cond28 = trunc i64 %streq27 to i1, !dbg !34
  br i1 %cond28, label %then29, label %else30, !dbg !34

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !35

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !35

merge31:                                          ; preds = %else30
  %id32 = load i64, ptr %id, align 8, !dbg !35, !tbaa !6
  %streq33 = call i64 @str_eq(i64 %id32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !35
  %cond34 = trunc i64 %streq33 to i1, !dbg !35
  br i1 %cond34, label %then35, label %else36, !dbg !35

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !36

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !36

merge37:                                          ; preds = %else36
  %id38 = load i64, ptr %id, align 8, !dbg !36, !tbaa !6
  %streq39 = call i64 @str_eq(i64 %id38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !36
  %cond40 = trunc i64 %streq39 to i1, !dbg !36
  br i1 %cond40, label %then41, label %else42, !dbg !36

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !37

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !37

merge43:                                          ; preds = %else42
  %id44 = load i64, ptr %id, align 8, !dbg !37, !tbaa !6
  %streq45 = call i64 @str_eq(i64 %id44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !37
  %cond46 = trunc i64 %streq45 to i1, !dbg !37
  br i1 %cond46, label %then47, label %else48, !dbg !37

then47:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !38

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !38

merge49:                                          ; preds = %else48
  %id50 = load i64, ptr %id, align 8, !dbg !38, !tbaa !6
  %streq51 = call i64 @str_eq(i64 %id50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !38
  %cond52 = trunc i64 %streq51 to i1, !dbg !38
  br i1 %cond52, label %then53, label %else54, !dbg !38

then53:                                           ; preds = %merge49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !39

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !39

merge55:                                          ; preds = %else54
  %id56 = load i64, ptr %id, align 8, !dbg !39, !tbaa !6
  %streq57 = call i64 @str_eq(i64 %id56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !39
  %cond58 = trunc i64 %streq57 to i1, !dbg !39
  br i1 %cond58, label %then59, label %else60, !dbg !39

then59:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !40

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !40

merge61:                                          ; preds = %else60
  %id62 = load i64, ptr %id, align 8, !dbg !40, !tbaa !6
  %streq63 = call i64 @str_eq(i64 %id62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !40
  %cond64 = trunc i64 %streq63 to i1, !dbg !40
  br i1 %cond64, label %then65, label %else66, !dbg !40

then65:                                           ; preds = %merge61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !41

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !41

merge67:                                          ; preds = %else66
  %id68 = load i64, ptr %id, align 8, !dbg !41, !tbaa !6
  %streq69 = call i64 @str_eq(i64 %id68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !41
  %cond70 = trunc i64 %streq69 to i1, !dbg !41
  br i1 %cond70, label %then71, label %else72, !dbg !41

then71:                                           ; preds = %merge67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !42

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !42

merge73:                                          ; preds = %else72
  %id74 = load i64, ptr %id, align 8, !dbg !42, !tbaa !6
  %streq75 = call i64 @str_eq(i64 %id74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !42
  %cond76 = trunc i64 %streq75 to i1, !dbg !42
  br i1 %cond76, label %then77, label %else78, !dbg !42

then77:                                           ; preds = %merge73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !43

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !43

merge79:                                          ; preds = %else78
  %id80 = load i64, ptr %id, align 8, !dbg !43, !tbaa !6
  %streq81 = call i64 @str_eq(i64 %id80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !43
  %cond82 = trunc i64 %streq81 to i1, !dbg !43
  br i1 %cond82, label %then83, label %else84, !dbg !43

then83:                                           ; preds = %merge79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !44

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !44

merge85:                                          ; preds = %else84
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !45
}

declare i64 @str_eq(i64, i64)

define i64 @rule_description_for_id(i64 %0) !dbg !46 {
entry:
  %id = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %id, align 8, !dbg !45
  %id1 = load i64, ptr %id, align 8, !dbg !45, !tbaa !6
  %streq = call i64 @str_eq(i64 %id1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !45
  %cond = trunc i64 %streq to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !47, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %id2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !47
  %cond4 = trunc i64 %streq3 to i1, !dbg !47
  br i1 %cond4, label %then5, label %else6, !dbg !47

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !48

else6:                                            ; preds = %merge
  br label %merge7, !dbg !48

merge7:                                           ; preds = %else6
  %id8 = load i64, ptr %id, align 8, !dbg !48, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %id8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !48
  %cond10 = trunc i64 %streq9 to i1, !dbg !48
  br i1 %cond10, label %then11, label %else12, !dbg !48

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !49

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !49

merge13:                                          ; preds = %else12
  %id14 = load i64, ptr %id, align 8, !dbg !49, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %id14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !49
  %cond16 = trunc i64 %streq15 to i1, !dbg !49
  br i1 %cond16, label %then17, label %else18, !dbg !49

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !50

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !50

merge19:                                          ; preds = %else18
  %id20 = load i64, ptr %id, align 8, !dbg !50, !tbaa !6
  %streq21 = call i64 @str_eq(i64 %id20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !50
  %cond22 = trunc i64 %streq21 to i1, !dbg !50
  br i1 %cond22, label %then23, label %else24, !dbg !50

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !51

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !51

merge25:                                          ; preds = %else24
  %id26 = load i64, ptr %id, align 8, !dbg !51, !tbaa !6
  %streq27 = call i64 @str_eq(i64 %id26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !51
  %cond28 = trunc i64 %streq27 to i1, !dbg !51
  br i1 %cond28, label %then29, label %else30, !dbg !51

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !52

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !52

merge31:                                          ; preds = %else30
  %id32 = load i64, ptr %id, align 8, !dbg !52, !tbaa !6
  %streq33 = call i64 @str_eq(i64 %id32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !52
  %cond34 = trunc i64 %streq33 to i1, !dbg !52
  br i1 %cond34, label %then35, label %else36, !dbg !52

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !53

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !53

merge37:                                          ; preds = %else36
  %id38 = load i64, ptr %id, align 8, !dbg !53, !tbaa !6
  %streq39 = call i64 @str_eq(i64 %id38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !53
  %cond40 = trunc i64 %streq39 to i1, !dbg !53
  br i1 %cond40, label %then41, label %else42, !dbg !53

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !54

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !54

merge43:                                          ; preds = %else42
  %id44 = load i64, ptr %id, align 8, !dbg !54, !tbaa !6
  %streq45 = call i64 @str_eq(i64 %id44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !54
  %cond46 = trunc i64 %streq45 to i1, !dbg !54
  br i1 %cond46, label %then47, label %else48, !dbg !54

then47:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !55

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !55

merge49:                                          ; preds = %else48
  %id50 = load i64, ptr %id, align 8, !dbg !55, !tbaa !6
  %streq51 = call i64 @str_eq(i64 %id50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !55
  %cond52 = trunc i64 %streq51 to i1, !dbg !55
  br i1 %cond52, label %then53, label %else54, !dbg !55

then53:                                           ; preds = %merge49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !56

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !56

merge55:                                          ; preds = %else54
  %id56 = load i64, ptr %id, align 8, !dbg !56, !tbaa !6
  %streq57 = call i64 @str_eq(i64 %id56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !56
  %cond58 = trunc i64 %streq57 to i1, !dbg !56
  br i1 %cond58, label %then59, label %else60, !dbg !56

then59:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !57

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !57

merge61:                                          ; preds = %else60
  %id62 = load i64, ptr %id, align 8, !dbg !57, !tbaa !6
  %streq63 = call i64 @str_eq(i64 %id62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !57
  %cond64 = trunc i64 %streq63 to i1, !dbg !57
  br i1 %cond64, label %then65, label %else66, !dbg !57

then65:                                           ; preds = %merge61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !58

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !58

merge67:                                          ; preds = %else66
  %id68 = load i64, ptr %id, align 8, !dbg !58, !tbaa !6
  %streq69 = call i64 @str_eq(i64 %id68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !58
  %cond70 = trunc i64 %streq69 to i1, !dbg !58
  br i1 %cond70, label %then71, label %else72, !dbg !58

then71:                                           ; preds = %merge67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !59

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !59

merge73:                                          ; preds = %else72
  %id74 = load i64, ptr %id, align 8, !dbg !59, !tbaa !6
  %streq75 = call i64 @str_eq(i64 %id74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !59
  %cond76 = trunc i64 %streq75 to i1, !dbg !59
  br i1 %cond76, label %then77, label %else78, !dbg !59

then77:                                           ; preds = %merge73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !60

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !60

merge79:                                          ; preds = %else78
  %id80 = load i64, ptr %id, align 8, !dbg !60, !tbaa !6
  %streq81 = call i64 @str_eq(i64 %id80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !60
  %cond82 = trunc i64 %streq81 to i1, !dbg !60
  br i1 %cond82, label %then83, label %else84, !dbg !60

then83:                                           ; preds = %merge79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !61

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !61

merge85:                                          ; preds = %else84
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !62
}

define i64 @rule_severity_for_id(i64 %0) !dbg !63 {
entry:
  %id = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %id, align 8, !dbg !62
  %id1 = load i64, ptr %id, align 8, !dbg !62, !tbaa !6
  %streq = call i64 @str_eq(i64 %id1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !62
  %cond = trunc i64 %streq to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 3, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !64, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %id2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !64
  %cond4 = trunc i64 %streq3 to i1, !dbg !64
  br i1 %cond4, label %then5, label %else6, !dbg !64

then5:                                            ; preds = %merge
  ret i64 3, !dbg !65

else6:                                            ; preds = %merge
  br label %merge7, !dbg !65

merge7:                                           ; preds = %else6
  %id8 = load i64, ptr %id, align 8, !dbg !65, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %id8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !65
  %cond10 = trunc i64 %streq9 to i1, !dbg !65
  br i1 %cond10, label %then11, label %else12, !dbg !65

then11:                                           ; preds = %merge7
  ret i64 3, !dbg !66

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !66

merge13:                                          ; preds = %else12
  %id14 = load i64, ptr %id, align 8, !dbg !66, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %id14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !66
  %cond16 = trunc i64 %streq15 to i1, !dbg !66
  br i1 %cond16, label %then17, label %else18, !dbg !66

then17:                                           ; preds = %merge13
  ret i64 3, !dbg !67

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !67

merge19:                                          ; preds = %else18
  %id20 = load i64, ptr %id, align 8, !dbg !67, !tbaa !6
  %streq21 = call i64 @str_eq(i64 %id20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !67
  %cond22 = trunc i64 %streq21 to i1, !dbg !67
  br i1 %cond22, label %then23, label %else24, !dbg !67

then23:                                           ; preds = %merge19
  ret i64 3, !dbg !68

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !68

merge25:                                          ; preds = %else24
  %id26 = load i64, ptr %id, align 8, !dbg !68, !tbaa !6
  %streq27 = call i64 @str_eq(i64 %id26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !68
  %cond28 = trunc i64 %streq27 to i1, !dbg !68
  br i1 %cond28, label %then29, label %else30, !dbg !68

then29:                                           ; preds = %merge25
  ret i64 2, !dbg !69

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !69

merge31:                                          ; preds = %else30
  %id32 = load i64, ptr %id, align 8, !dbg !69, !tbaa !6
  %streq33 = call i64 @str_eq(i64 %id32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !69
  %cond34 = trunc i64 %streq33 to i1, !dbg !69
  br i1 %cond34, label %then35, label %else36, !dbg !69

then35:                                           ; preds = %merge31
  ret i64 2, !dbg !70

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !70

merge37:                                          ; preds = %else36
  %id38 = load i64, ptr %id, align 8, !dbg !70, !tbaa !6
  %streq39 = call i64 @str_eq(i64 %id38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !70
  %cond40 = trunc i64 %streq39 to i1, !dbg !70
  br i1 %cond40, label %then41, label %else42, !dbg !70

then41:                                           ; preds = %merge37
  ret i64 2, !dbg !71

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !71

merge43:                                          ; preds = %else42
  %id44 = load i64, ptr %id, align 8, !dbg !71, !tbaa !6
  %streq45 = call i64 @str_eq(i64 %id44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !71
  %cond46 = trunc i64 %streq45 to i1, !dbg !71
  br i1 %cond46, label %then47, label %else48, !dbg !71

then47:                                           ; preds = %merge43
  ret i64 2, !dbg !72

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !72

merge49:                                          ; preds = %else48
  %id50 = load i64, ptr %id, align 8, !dbg !72, !tbaa !6
  %streq51 = call i64 @str_eq(i64 %id50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !72
  %cond52 = trunc i64 %streq51 to i1, !dbg !72
  br i1 %cond52, label %then53, label %else54, !dbg !72

then53:                                           ; preds = %merge49
  ret i64 2, !dbg !73

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !73

merge55:                                          ; preds = %else54
  %id56 = load i64, ptr %id, align 8, !dbg !73, !tbaa !6
  %streq57 = call i64 @str_eq(i64 %id56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !73
  %cond58 = trunc i64 %streq57 to i1, !dbg !73
  br i1 %cond58, label %then59, label %else60, !dbg !73

then59:                                           ; preds = %merge55
  ret i64 2, !dbg !74

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !74

merge61:                                          ; preds = %else60
  %id62 = load i64, ptr %id, align 8, !dbg !74, !tbaa !6
  %streq63 = call i64 @str_eq(i64 %id62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !74
  %cond64 = trunc i64 %streq63 to i1, !dbg !74
  br i1 %cond64, label %then65, label %else66, !dbg !74

then65:                                           ; preds = %merge61
  ret i64 2, !dbg !75

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !75

merge67:                                          ; preds = %else66
  %id68 = load i64, ptr %id, align 8, !dbg !75, !tbaa !6
  %streq69 = call i64 @str_eq(i64 %id68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !75
  %cond70 = trunc i64 %streq69 to i1, !dbg !75
  br i1 %cond70, label %then71, label %else72, !dbg !75

then71:                                           ; preds = %merge67
  ret i64 1, !dbg !76

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !76

merge73:                                          ; preds = %else72
  %id74 = load i64, ptr %id, align 8, !dbg !76, !tbaa !6
  %streq75 = call i64 @str_eq(i64 %id74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !76
  %cond76 = trunc i64 %streq75 to i1, !dbg !76
  br i1 %cond76, label %then77, label %else78, !dbg !76

then77:                                           ; preds = %merge73
  ret i64 1, !dbg !77

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !77

merge79:                                          ; preds = %else78
  %id80 = load i64, ptr %id, align 8, !dbg !77, !tbaa !6
  %streq81 = call i64 @str_eq(i64 %id80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !77
  %cond82 = trunc i64 %streq81 to i1, !dbg !77
  br i1 %cond82, label %then83, label %else84, !dbg !77

then83:                                           ; preds = %merge79
  ret i64 1, !dbg !78

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !78

merge85:                                          ; preds = %else84
  ret i64 0, !dbg !79
}

define internal i64 @sev_display(i64 %0) !dbg !80 {
entry:
  %level = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %level, align 8, !dbg !79
  %level1 = load i64, ptr %level, align 8, !dbg !79, !tbaa !6
  %eq = icmp eq i64 %level1, 3, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !81, !tbaa !6
  %eq3 = icmp eq i64 %level2, 2, !dbg !81
  %eq.i644 = zext i1 %eq3 to i64, !dbg !81
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !81
  br i1 %cond5, label %then6, label %else7, !dbg !81

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !82

else7:                                            ; preds = %merge
  br label %merge8, !dbg !82

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !82, !tbaa !6
  %eq10 = icmp eq i64 %level9, 1, !dbg !82
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !82
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !82
  br i1 %cond12, label %then13, label %else14, !dbg !82

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !83

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !83

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !84
}

define i64 @rule_category_for_id(i64 %0) !dbg !85 {
entry:
  %id = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %id, align 8, !dbg !84
  %id1 = load i64, ptr %id, align 8, !dbg !84, !tbaa !6
  %streq = call i64 @str_eq(i64 %id1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !84
  %cond = trunc i64 %streq to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret i64 0, !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !86, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %id2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !86
  %cond4 = trunc i64 %streq3 to i1, !dbg !86
  br i1 %cond4, label %then5, label %else6, !dbg !86

then5:                                            ; preds = %merge
  ret i64 0, !dbg !87

else6:                                            ; preds = %merge
  br label %merge7, !dbg !87

merge7:                                           ; preds = %else6
  %id8 = load i64, ptr %id, align 8, !dbg !87, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %id8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !87
  %cond10 = trunc i64 %streq9 to i1, !dbg !87
  br i1 %cond10, label %then11, label %else12, !dbg !87

then11:                                           ; preds = %merge7
  ret i64 0, !dbg !88

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !88

merge13:                                          ; preds = %else12
  %id14 = load i64, ptr %id, align 8, !dbg !88, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %id14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !88
  %cond16 = trunc i64 %streq15 to i1, !dbg !88
  br i1 %cond16, label %then17, label %else18, !dbg !88

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !89

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !89

merge19:                                          ; preds = %else18
  %id20 = load i64, ptr %id, align 8, !dbg !89, !tbaa !6
  %streq21 = call i64 @str_eq(i64 %id20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !89
  %cond22 = trunc i64 %streq21 to i1, !dbg !89
  br i1 %cond22, label %then23, label %else24, !dbg !89

then23:                                           ; preds = %merge19
  ret i64 5, !dbg !90

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !90

merge25:                                          ; preds = %else24
  %id26 = load i64, ptr %id, align 8, !dbg !90, !tbaa !6
  %streq27 = call i64 @str_eq(i64 %id26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !90
  %cond28 = trunc i64 %streq27 to i1, !dbg !90
  br i1 %cond28, label %then29, label %else30, !dbg !90

then29:                                           ; preds = %merge25
  ret i64 3, !dbg !91

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !91

merge31:                                          ; preds = %else30
  %id32 = load i64, ptr %id, align 8, !dbg !91, !tbaa !6
  %streq33 = call i64 @str_eq(i64 %id32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !91
  %cond34 = trunc i64 %streq33 to i1, !dbg !91
  br i1 %cond34, label %then35, label %else36, !dbg !91

then35:                                           ; preds = %merge31
  ret i64 3, !dbg !92

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !92

merge37:                                          ; preds = %else36
  %id38 = load i64, ptr %id, align 8, !dbg !92, !tbaa !6
  %streq39 = call i64 @str_eq(i64 %id38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !92
  %cond40 = trunc i64 %streq39 to i1, !dbg !92
  br i1 %cond40, label %then41, label %else42, !dbg !92

then41:                                           ; preds = %merge37
  ret i64 0, !dbg !93

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !93

merge43:                                          ; preds = %else42
  %id44 = load i64, ptr %id, align 8, !dbg !93, !tbaa !6
  %streq45 = call i64 @str_eq(i64 %id44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !93
  %cond46 = trunc i64 %streq45 to i1, !dbg !93
  br i1 %cond46, label %then47, label %else48, !dbg !93

then47:                                           ; preds = %merge43
  ret i64 3, !dbg !94

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !94

merge49:                                          ; preds = %else48
  %id50 = load i64, ptr %id, align 8, !dbg !94, !tbaa !6
  %streq51 = call i64 @str_eq(i64 %id50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !94
  %cond52 = trunc i64 %streq51 to i1, !dbg !94
  br i1 %cond52, label %then53, label %else54, !dbg !94

then53:                                           ; preds = %merge49
  ret i64 3, !dbg !95

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !95

merge55:                                          ; preds = %else54
  %id56 = load i64, ptr %id, align 8, !dbg !95, !tbaa !6
  %streq57 = call i64 @str_eq(i64 %id56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !95
  %cond58 = trunc i64 %streq57 to i1, !dbg !95
  br i1 %cond58, label %then59, label %else60, !dbg !95

then59:                                           ; preds = %merge55
  ret i64 3, !dbg !96

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !96

merge61:                                          ; preds = %else60
  %id62 = load i64, ptr %id, align 8, !dbg !96, !tbaa !6
  %streq63 = call i64 @str_eq(i64 %id62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !96
  %cond64 = trunc i64 %streq63 to i1, !dbg !96
  br i1 %cond64, label %then65, label %else66, !dbg !96

then65:                                           ; preds = %merge61
  ret i64 0, !dbg !97

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !97

merge67:                                          ; preds = %else66
  %id68 = load i64, ptr %id, align 8, !dbg !97, !tbaa !6
  %streq69 = call i64 @str_eq(i64 %id68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !97
  %cond70 = trunc i64 %streq69 to i1, !dbg !97
  br i1 %cond70, label %then71, label %else72, !dbg !97

then71:                                           ; preds = %merge67
  ret i64 3, !dbg !98

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !98

merge73:                                          ; preds = %else72
  %id74 = load i64, ptr %id, align 8, !dbg !98, !tbaa !6
  %streq75 = call i64 @str_eq(i64 %id74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !98
  %cond76 = trunc i64 %streq75 to i1, !dbg !98
  br i1 %cond76, label %then77, label %else78, !dbg !98

then77:                                           ; preds = %merge73
  ret i64 4, !dbg !99

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !99

merge79:                                          ; preds = %else78
  %id80 = load i64, ptr %id, align 8, !dbg !99, !tbaa !6
  %streq81 = call i64 @str_eq(i64 %id80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !99
  %cond82 = trunc i64 %streq81 to i1, !dbg !99
  br i1 %cond82, label %then83, label %else84, !dbg !99

then83:                                           ; preds = %merge79
  ret i64 4, !dbg !100

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !100

merge85:                                          ; preds = %else84
  ret i64 0, !dbg !101
}

define internal i64 @cat_display(i64 %0) !dbg !102 {
entry:
  %cat = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %cat, align 8, !dbg !101
  %cat1 = load i64, ptr %cat, align 8, !dbg !101, !tbaa !6
  %eq = icmp eq i64 %cat1, 0, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %cat2 = load i64, ptr %cat, align 8, !dbg !103, !tbaa !6
  %eq3 = icmp eq i64 %cat2, 1, !dbg !103
  %eq.i644 = zext i1 %eq3 to i64, !dbg !103
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !103
  br i1 %cond5, label %then6, label %else7, !dbg !103

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), !dbg !104

else7:                                            ; preds = %merge
  br label %merge8, !dbg !104

merge8:                                           ; preds = %else7
  %cat9 = load i64, ptr %cat, align 8, !dbg !104, !tbaa !6
  %eq10 = icmp eq i64 %cat9, 2, !dbg !104
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !104
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !104
  br i1 %cond12, label %then13, label %else14, !dbg !104

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), !dbg !105

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !105

merge15:                                          ; preds = %else14
  %cat16 = load i64, ptr %cat, align 8, !dbg !105, !tbaa !6
  %eq17 = icmp eq i64 %cat16, 3, !dbg !105
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !105
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !105
  br i1 %cond19, label %then20, label %else21, !dbg !105

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), !dbg !106

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !106

merge22:                                          ; preds = %else21
  %cat23 = load i64, ptr %cat, align 8, !dbg !106, !tbaa !6
  %eq24 = icmp eq i64 %cat23, 4, !dbg !106
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !106
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !106
  br i1 %cond26, label %then27, label %else28, !dbg !106

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), !dbg !107

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !107

merge29:                                          ; preds = %else28
  %cat30 = load i64, ptr %cat, align 8, !dbg !107, !tbaa !6
  %eq31 = icmp eq i64 %cat30, 5, !dbg !107
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !107
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !107
  br i1 %cond33, label %then34, label %else35, !dbg !107

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), !dbg !108

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !108

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), !dbg !109
}

define i64 @rule_implemented(i64 %0) !dbg !110 {
entry:
  %id = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %id, align 8, !dbg !109
  %id1 = load i64, ptr %id, align 8, !dbg !109, !tbaa !6
  %streq = call i64 @str_eq(i64 %id1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !109
  %cond = trunc i64 %streq to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  ret i64 1, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !111, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %id2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !111
  %cond4 = trunc i64 %streq3 to i1, !dbg !111
  br i1 %cond4, label %then5, label %else6, !dbg !111

then5:                                            ; preds = %merge
  ret i64 1, !dbg !112

else6:                                            ; preds = %merge
  br label %merge7, !dbg !112

merge7:                                           ; preds = %else6
  %id8 = load i64, ptr %id, align 8, !dbg !112, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %id8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !112
  %cond10 = trunc i64 %streq9 to i1, !dbg !112
  br i1 %cond10, label %then11, label %else12, !dbg !112

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !113

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !113

merge13:                                          ; preds = %else12
  %id14 = load i64, ptr %id, align 8, !dbg !113, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %id14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !113
  %cond16 = trunc i64 %streq15 to i1, !dbg !113
  br i1 %cond16, label %then17, label %else18, !dbg !113

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !114

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !114

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !115
}

define i64 @rule_is_fixable(i64 %0) !dbg !116 {
entry:
  %id = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %id, align 8, !dbg !115
  %id1 = load i64, ptr %id, align 8, !dbg !115, !tbaa !6
  %streq = call i64 @str_eq(i64 %id1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !115
  %cond = trunc i64 %streq to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  ret i64 1, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !117, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %id2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !117
  %cond4 = trunc i64 %streq3 to i1, !dbg !117
  br i1 %cond4, label %then5, label %else6, !dbg !117

then5:                                            ; preds = %merge
  ret i64 1, !dbg !118

else6:                                            ; preds = %merge
  br label %merge7, !dbg !118

merge7:                                           ; preds = %else6
  %id8 = load i64, ptr %id, align 8, !dbg !118, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %id8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !118
  %cond10 = trunc i64 %streq9 to i1, !dbg !118
  br i1 %cond10, label %then11, label %else12, !dbg !118

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !119

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !119

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !120
}

define i64 @lint_list_rules(i64 %0) !dbg !121 {
entry:
  %profile = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %profile, align 8, !dbg !120
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !120
  %call1 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !120
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133, !tbaa !6
    #dbg_declare(ptr %i, !123, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !135, !tbaa !6
  %call3 = call i64 @builtin_rule_count(), !dbg !135
  %lt = icmp slt i64 %i2, %call3, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !136, !tbaa !6
  %call5 = call i64 @rule_id_for_index(i64 %i4), !dbg !136
  %id = alloca i64, align 8, !dbg !136
  store i64 %call5, ptr %id, align 8, !dbg !136
    #dbg_declare(ptr %id, !125, !DIExpression(), !137)
  %call6 = call i64 @rule_name_for_id(i64 %call5), !dbg !138
  %name = alloca i64, align 8, !dbg !138
  store i64 %call6, ptr %name, align 8, !dbg !138
    #dbg_declare(ptr %name, !126, !DIExpression(), !139)
  %call7 = call i64 @rule_description_for_id(i64 %call5), !dbg !140
  %desc = alloca i64, align 8, !dbg !140
  store i64 %call7, ptr %desc, align 8, !dbg !140
    #dbg_declare(ptr %desc, !127, !DIExpression(), !141)
  %call8 = call i64 @rule_severity_for_id(i64 %call5), !dbg !142
  %sev = alloca i64, align 8, !dbg !142
  store i64 %call8, ptr %sev, align 8, !dbg !142
    #dbg_declare(ptr %sev, !128, !DIExpression(), !143)
  %call9 = call i64 @rule_category_for_id(i64 %call5), !dbg !144
  %cat = alloca i64, align 8, !dbg !144
  store i64 %call9, ptr %cat, align 8, !dbg !144
    #dbg_declare(ptr %cat, !129, !DIExpression(), !145)
  %call10 = call i64 @rule_implemented(i64 %call5), !dbg !146
  %is_impl = alloca i64, align 8, !dbg !146
  store i64 %call10, ptr %is_impl, align 8, !dbg !146
    #dbg_declare(ptr %is_impl, !130, !DIExpression(), !147)
  %line = alloca i64, align 8, !dbg !148
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), ptr %line, align 8, !dbg !148, !tbaa !6
    #dbg_declare(ptr %line, !131, !DIExpression(), !149)
  %line11 = load i64, ptr %line, align 8, !dbg !150, !tbaa !6
  %call12 = call i64 @rules_scat(i64 %line11, i64 %call5), !dbg !150
  store i64 %call12, ptr %line, align 8, !dbg !150, !tbaa !6
  %line13 = load i64, ptr %line, align 8, !dbg !151, !tbaa !6
  %call14 = call i64 @rules_scat(i64 %line13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !151
  store i64 %call14, ptr %line, align 8, !dbg !151, !tbaa !6
  %line15 = load i64, ptr %line, align 8, !dbg !152, !tbaa !6
  %call16 = call i64 @sev_display(i64 %call8), !dbg !152
  %call17 = call i64 @rules_scat(i64 %line15, i64 %call16), !dbg !152
  store i64 %call17, ptr %line, align 8, !dbg !152, !tbaa !6
  %line18 = load i64, ptr %line, align 8, !dbg !153, !tbaa !6
  %call19 = call i64 @rules_scat(i64 %line18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !153
  store i64 %call19, ptr %line, align 8, !dbg !153, !tbaa !6
  %line20 = load i64, ptr %line, align 8, !dbg !154, !tbaa !6
  %call21 = call i64 @rules_scat(i64 %line20, i64 %call6), !dbg !154
  store i64 %call21, ptr %line, align 8, !dbg !154, !tbaa !6
  %not.cmp = icmp eq i64 %call10, 0, !dbg !154
  %not = zext i1 %not.cmp to i64, !dbg !154
  %cond22 = trunc i64 %not to i1, !dbg !154
  br i1 %cond22, label %then, label %else, !dbg !154

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !155

then:                                             ; preds = %while.body
  %line23 = load i64, ptr %line, align 8, !dbg !156, !tbaa !6
  %call24 = call i64 @rules_scat(i64 %line23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !156
  store i64 %call24, ptr %line, align 8, !dbg !156, !tbaa !6
  br label %merge, !dbg !156

else:                                             ; preds = %while.body
  br label %merge, !dbg !156

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ], !dbg !156
  %line25 = load i64, ptr %line, align 8, !dbg !156, !tbaa !6
  %call26 = call i64 @println(i64 %line25), !dbg !156
  %detail = alloca i64, align 8, !dbg !157
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64), ptr %detail, align 8, !dbg !157, !tbaa !6
    #dbg_declare(ptr %detail, !132, !DIExpression(), !158)
  %detail27 = load i64, ptr %detail, align 8, !dbg !159, !tbaa !6
  %call28 = call i64 @rules_scat(i64 %detail27, i64 %call7), !dbg !159
  store i64 %call28, ptr %detail, align 8, !dbg !159, !tbaa !6
  %detail29 = load i64, ptr %detail, align 8, !dbg !159, !tbaa !6
  %call30 = call i64 @println(i64 %detail29), !dbg !159
  %i31 = load i64, ptr %i, align 8, !dbg !155, !tbaa !6
  %add = add i64 %i31, 1, !dbg !155
  store i64 %add, ptr %i, align 8, !dbg !155, !tbaa !6
  br label %while.cond, !dbg !155
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/lint/rules.vl", directory: ".")
!2 = distinct !DISubprogram(name: "rules_scat", linkageName: "rules_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 12, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "builtin_rule_count", linkageName: "builtin_rule_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 17, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "rule_id_for_index", linkageName: "rule_id_for_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 22, column: 21, scope: !12)
!14 = !DILocation(line: 23, column: 21, scope: !12)
!15 = !DILocation(line: 24, column: 21, scope: !12)
!16 = !DILocation(line: 25, column: 21, scope: !12)
!17 = !DILocation(line: 26, column: 21, scope: !12)
!18 = !DILocation(line: 27, column: 21, scope: !12)
!19 = !DILocation(line: 28, column: 21, scope: !12)
!20 = !DILocation(line: 29, column: 21, scope: !12)
!21 = !DILocation(line: 30, column: 21, scope: !12)
!22 = !DILocation(line: 31, column: 21, scope: !12)
!23 = !DILocation(line: 32, column: 22, scope: !12)
!24 = !DILocation(line: 33, column: 22, scope: !12)
!25 = !DILocation(line: 34, column: 22, scope: !12)
!26 = !DILocation(line: 35, column: 22, scope: !12)
!27 = !DILocation(line: 36, column: 22, scope: !12)
!28 = !DILocation(line: 37, column: 5, scope: !12)
!29 = distinct !DISubprogram(name: "rule_name_for_id", linkageName: "rule_name_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 42, column: 23, scope: !29)
!31 = !DILocation(line: 43, column: 23, scope: !29)
!32 = !DILocation(line: 44, column: 23, scope: !29)
!33 = !DILocation(line: 45, column: 23, scope: !29)
!34 = !DILocation(line: 46, column: 23, scope: !29)
!35 = !DILocation(line: 47, column: 23, scope: !29)
!36 = !DILocation(line: 48, column: 23, scope: !29)
!37 = !DILocation(line: 49, column: 23, scope: !29)
!38 = !DILocation(line: 50, column: 23, scope: !29)
!39 = !DILocation(line: 51, column: 23, scope: !29)
!40 = !DILocation(line: 52, column: 23, scope: !29)
!41 = !DILocation(line: 53, column: 23, scope: !29)
!42 = !DILocation(line: 54, column: 23, scope: !29)
!43 = !DILocation(line: 55, column: 23, scope: !29)
!44 = !DILocation(line: 56, column: 23, scope: !29)
!45 = !DILocation(line: 57, column: 5, scope: !29)
!46 = distinct !DISubprogram(name: "rule_description_for_id", linkageName: "rule_description_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 62, column: 23, scope: !46)
!48 = !DILocation(line: 63, column: 23, scope: !46)
!49 = !DILocation(line: 64, column: 23, scope: !46)
!50 = !DILocation(line: 65, column: 23, scope: !46)
!51 = !DILocation(line: 66, column: 23, scope: !46)
!52 = !DILocation(line: 67, column: 23, scope: !46)
!53 = !DILocation(line: 68, column: 23, scope: !46)
!54 = !DILocation(line: 69, column: 23, scope: !46)
!55 = !DILocation(line: 70, column: 23, scope: !46)
!56 = !DILocation(line: 71, column: 23, scope: !46)
!57 = !DILocation(line: 72, column: 23, scope: !46)
!58 = !DILocation(line: 73, column: 23, scope: !46)
!59 = !DILocation(line: 74, column: 23, scope: !46)
!60 = !DILocation(line: 75, column: 23, scope: !46)
!61 = !DILocation(line: 76, column: 23, scope: !46)
!62 = !DILocation(line: 77, column: 5, scope: !46)
!63 = distinct !DISubprogram(name: "rule_severity_for_id", linkageName: "rule_severity_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 82, column: 23, scope: !63)
!65 = !DILocation(line: 83, column: 23, scope: !63)
!66 = !DILocation(line: 84, column: 23, scope: !63)
!67 = !DILocation(line: 85, column: 23, scope: !63)
!68 = !DILocation(line: 86, column: 23, scope: !63)
!69 = !DILocation(line: 87, column: 23, scope: !63)
!70 = !DILocation(line: 88, column: 23, scope: !63)
!71 = !DILocation(line: 89, column: 23, scope: !63)
!72 = !DILocation(line: 90, column: 23, scope: !63)
!73 = !DILocation(line: 91, column: 23, scope: !63)
!74 = !DILocation(line: 92, column: 23, scope: !63)
!75 = !DILocation(line: 93, column: 23, scope: !63)
!76 = !DILocation(line: 94, column: 23, scope: !63)
!77 = !DILocation(line: 95, column: 23, scope: !63)
!78 = !DILocation(line: 96, column: 23, scope: !63)
!79 = !DILocation(line: 97, column: 5, scope: !63)
!80 = distinct !DISubprogram(name: "sev_display", linkageName: "sev_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 102, column: 21, scope: !80)
!82 = !DILocation(line: 103, column: 21, scope: !80)
!83 = !DILocation(line: 104, column: 21, scope: !80)
!84 = !DILocation(line: 105, column: 5, scope: !80)
!85 = distinct !DISubprogram(name: "rule_category_for_id", linkageName: "rule_category_for_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 110, column: 23, scope: !85)
!87 = !DILocation(line: 111, column: 23, scope: !85)
!88 = !DILocation(line: 112, column: 23, scope: !85)
!89 = !DILocation(line: 113, column: 23, scope: !85)
!90 = !DILocation(line: 114, column: 23, scope: !85)
!91 = !DILocation(line: 115, column: 23, scope: !85)
!92 = !DILocation(line: 116, column: 23, scope: !85)
!93 = !DILocation(line: 117, column: 23, scope: !85)
!94 = !DILocation(line: 118, column: 23, scope: !85)
!95 = !DILocation(line: 119, column: 23, scope: !85)
!96 = !DILocation(line: 120, column: 23, scope: !85)
!97 = !DILocation(line: 121, column: 23, scope: !85)
!98 = !DILocation(line: 122, column: 23, scope: !85)
!99 = !DILocation(line: 123, column: 23, scope: !85)
!100 = !DILocation(line: 124, column: 23, scope: !85)
!101 = !DILocation(line: 125, column: 5, scope: !85)
!102 = distinct !DISubprogram(name: "cat_display", linkageName: "cat_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 129, column: 19, scope: !102)
!104 = !DILocation(line: 130, column: 19, scope: !102)
!105 = !DILocation(line: 131, column: 19, scope: !102)
!106 = !DILocation(line: 132, column: 19, scope: !102)
!107 = !DILocation(line: 133, column: 19, scope: !102)
!108 = !DILocation(line: 134, column: 19, scope: !102)
!109 = !DILocation(line: 135, column: 5, scope: !102)
!110 = distinct !DISubprogram(name: "rule_implemented", linkageName: "rule_implemented", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 140, column: 23, scope: !110)
!112 = !DILocation(line: 141, column: 23, scope: !110)
!113 = !DILocation(line: 142, column: 23, scope: !110)
!114 = !DILocation(line: 143, column: 23, scope: !110)
!115 = !DILocation(line: 144, column: 5, scope: !110)
!116 = distinct !DISubprogram(name: "rule_is_fixable", linkageName: "rule_is_fixable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 149, column: 23, scope: !116)
!118 = !DILocation(line: 150, column: 23, scope: !116)
!119 = !DILocation(line: 151, column: 23, scope: !116)
!120 = !DILocation(line: 152, column: 5, scope: !116)
!121 = distinct !DISubprogram(name: "lint_list_rules", linkageName: "lint_list_rules", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !125, !126, !127, !128, !129, !130, !131, !132}
!123 = !DILocalVariable(name: "i", scope: !121, file: !1, line: 160, type: !124)
!124 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!125 = !DILocalVariable(name: "id", scope: !121, file: !1, line: 162, type: !124)
!126 = !DILocalVariable(name: "name", scope: !121, file: !1, line: 163, type: !124)
!127 = !DILocalVariable(name: "desc", scope: !121, file: !1, line: 164, type: !124)
!128 = !DILocalVariable(name: "sev", scope: !121, file: !1, line: 165, type: !124)
!129 = !DILocalVariable(name: "cat", scope: !121, file: !1, line: 166, type: !124)
!130 = !DILocalVariable(name: "is_impl", scope: !121, file: !1, line: 167, type: !124)
!131 = !DILocalVariable(name: "line", scope: !121, file: !1, line: 169, type: !124)
!132 = !DILocalVariable(name: "detail", scope: !121, file: !1, line: 181, type: !124)
!133 = !DILocation(line: 160, column: 5, scope: !121)
!134 = !DILocation(line: 160, scope: !121)
!135 = !DILocation(line: 161, column: 5, scope: !121)
!136 = !DILocation(line: 162, column: 9, scope: !121)
!137 = !DILocation(line: 162, scope: !121)
!138 = !DILocation(line: 163, column: 9, scope: !121)
!139 = !DILocation(line: 163, scope: !121)
!140 = !DILocation(line: 164, column: 9, scope: !121)
!141 = !DILocation(line: 164, scope: !121)
!142 = !DILocation(line: 165, column: 9, scope: !121)
!143 = !DILocation(line: 165, scope: !121)
!144 = !DILocation(line: 166, column: 9, scope: !121)
!145 = !DILocation(line: 166, scope: !121)
!146 = !DILocation(line: 167, column: 9, scope: !121)
!147 = !DILocation(line: 167, scope: !121)
!148 = !DILocation(line: 169, column: 9, scope: !121)
!149 = !DILocation(line: 169, scope: !121)
!150 = !DILocation(line: 170, column: 14, scope: !121)
!151 = !DILocation(line: 171, column: 14, scope: !121)
!152 = !DILocation(line: 172, column: 14, scope: !121)
!153 = !DILocation(line: 173, column: 14, scope: !121)
!154 = !DILocation(line: 174, column: 14, scope: !121)
!155 = !DILocation(line: 184, column: 11, scope: !121)
!156 = !DILocation(line: 177, column: 18, scope: !121)
!157 = !DILocation(line: 181, column: 9, scope: !121)
!158 = !DILocation(line: 181, scope: !121)
!159 = !DILocation(line: 182, column: 16, scope: !121)
