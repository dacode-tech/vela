; ModuleID = 'bootstrap/stage2/src/checker/expr.vl'
source_filename = "bootstrap/stage2/src/checker/expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Stmt = type { i8, i64 }
%Expr = type { i8, i64 }
%Type = type { i8, i64 }

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.10 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"cannot assign to immutable variable\00" }>
@.vstr.11 = internal constant <{ i64, [72 x i8] }> <{ i64 71, [72 x i8] c"for loop not allowed in stackless function before __vela_enable_stack()\00" }>
@.vstr.12 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"for condition must be bool\00" }>
@.vstr.13 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"break outside of loop\00" }>
@.vstr.14 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"continue outside of loop\00" }>
@.vstr.15 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c"defer not allowed in stackless function before __vela_enable_stack()\00" }>
@.vstr.16 = internal constant <{ i64, [72 x i8] }> <{ i64 71, [72 x i8] c"errdefer not allowed in stackless function before __vela_enable_stack()\00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"undefined\00" }>
@.vstr.18 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"undefined variable\00" }>
@.vstr.19 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"left operand must be bool\00" }>
@.vstr.20 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"right operand must be bool\00" }>
@.vstr.21 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"left operand must be bool\00" }>
@.vstr.22 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"right operand must be bool\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.27 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"type mismatch in binary op\00" }>
@.vstr.28 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"operand must be bool\00" }>
@.vstr.29 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_enable_stack\00" }>
@.vstr.30 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_volatile_store\00" }>
@.vstr.31 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_volatile_load\00" }>
@.vstr.32 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"call not allowed in stackless function before __vela_enable_stack()\00" }>
@.vstr.33 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"call not allowed in stackless function before __vela_enable_stack()\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.36 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' is deprecated\00" }>
@.vstr.37 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c"if expression not allowed in stackless function before __vela_enable_stack()\00" }>
@.vstr.38 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"if condition must be bool\00" }>
@.vstr.39 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"match expression not allowed in stackless function before __vela_enable_stack()\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.42 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"bit-slice .[hi:lo] requires integer operand, found 'string'\00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.44 = internal constant <{ i64, [58 x i8] }> <{ i64 57, [58 x i8] c"bit-slice .[hi:lo] requires integer operand, found 'bool'\00" }>
@.vstr.45 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"calling '\00" }>
@.vstr.46 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"' requires '\00" }>
@.vstr.47 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"' effect annotation on caller\00" }>
@.vstr.48 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"FFI: call to foreign function \22\00" }>
@.vstr.49 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"\22 must be inside an `unsafe(\22...\22)` block\00" }>
@.vstr.50 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.53 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"non-exhaustive match on 'bool': missing 'true'\00" }>
@.vstr.54 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"non-exhaustive match on 'bool': missing 'false'\00" }>
@.vstr.55 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"non-exhaustive match on '\00" }>
@.vstr.56 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"': missing variants: \00" }>
@.vstr.57 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"match on '\00" }>
@.vstr.58 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"' requires a wildcard '_' pattern\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.61 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unused Result from '\00" }>
@.vstr.62 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' must be handled\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.64 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unused Option from '\00" }>
@.vstr.65 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' must be handled\00" }>
@.vstr.66 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.67 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unused return value from '\00" }>
@.vstr.68 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"' must be used (@must_use)\00" }>
@.vstr.69 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unused return value from '\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @Checker.is_integer_narrow(ptr %0, ptr %1, ptr %2) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %from = alloca ptr, align 8
  store ptr %1, ptr %from, align 8
  %to = alloca ptr, align 8
  store ptr %2, ptr %to, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !9
  %from2 = load ptr, ptr %from, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %from2 to i64, !dbg !9
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !9
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %call = call i64 @Checker.int_rank(ptr %a.ptr, ptr %a.ptr3), !dbg !9
  %from_rank = alloca i64, align 8, !dbg !9
  store i64 %call, ptr %from_rank, align 8, !dbg !9
    #dbg_declare(ptr %from_rank, !6, !DIExpression(), !10)
  %self4 = load i64, ptr %self, align 8, !dbg !11
  %to5 = load ptr, ptr %to, align 8, !dbg !11
  %v.i646 = ptrtoint ptr %to5 to i64, !dbg !11
  %a.ptr7 = inttoptr i64 %self4 to ptr, !dbg !11
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !11
  %call9 = call i64 @Checker.int_rank(ptr %a.ptr7, ptr %a.ptr8), !dbg !11
  %to_rank = alloca i64, align 8, !dbg !11
  store i64 %call9, ptr %to_rank, align 8, !dbg !11
    #dbg_declare(ptr %to_rank, !8, !DIExpression(), !12)
  %eq = icmp eq i64 %call, 0, !dbg !11
  %eq.i64 = zext i1 %eq to i64, !dbg !11
  %cond = trunc i64 %eq.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret i1 false, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %eq10 = icmp eq i64 %call9, 0, !dbg !13
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !13
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !13
  br i1 %cond12, label %then13, label %else14, !dbg !13

then13:                                           ; preds = %merge
  ret i1 false, !dbg !14

else14:                                           ; preds = %merge
  br label %merge15, !dbg !14

merge15:                                          ; preds = %else14
  %from16 = load ptr, ptr %from, align 8, !dbg !14
  %v.i6417 = ptrtoint ptr %from16 to i64, !dbg !14
  %to18 = load ptr, ptr %to, align 8, !dbg !14
  %v.i6419 = ptrtoint ptr %to18 to i64, !dbg !14
  %streq = call i64 @str_eq(i64 %v.i6417, i64 %v.i6419), !dbg !14
  %cond20 = trunc i64 %streq to i1, !dbg !14
  br i1 %cond20, label %then21, label %else22, !dbg !14

then21:                                           ; preds = %merge15
  ret i1 false, !dbg !15

else22:                                           ; preds = %merge15
  br label %merge23, !dbg !15

merge23:                                          ; preds = %else22
  %gt = icmp sgt i64 %call, %call9, !dbg !15
  %gt.i64 = zext i1 %gt to i64, !dbg !15
  %cond24 = trunc i64 %gt.i64 to i1, !dbg !15
  br i1 %cond24, label %then25, label %else26, !dbg !15

then25:                                           ; preds = %merge23
  ret i1 true, !dbg !16

else26:                                           ; preds = %merge23
  br label %merge27, !dbg !16

merge27:                                          ; preds = %else26
  %eq28 = icmp eq i64 %call, %call9, !dbg !16
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !16
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !16
  br i1 %cond30, label %then31, label %else32, !dbg !16

then31:                                           ; preds = %merge27
  ret i1 true, !dbg !17

else32:                                           ; preds = %merge27
  br label %merge33, !dbg !17

merge33:                                          ; preds = %else32
  ret i1 false, !dbg !18
}

define i64 @Checker.int_rank(ptr %0, ptr %1) !dbg !19 {
entry:
  %self = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %self, align 8, !dbg !18
  %name = alloca ptr, align 8, !dbg !18
  store ptr %1, ptr %name, align 8, !dbg !18
  %name1 = load ptr, ptr %name, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !18
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !18
  %cond = trunc i64 %streq to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 1, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !20
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !20
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !20
  %cond5 = trunc i64 %streq4 to i1, !dbg !20
  br i1 %cond5, label %then6, label %else7, !dbg !20

then6:                                            ; preds = %merge
  ret i64 1, !dbg !21

else7:                                            ; preds = %merge
  br label %merge8, !dbg !21

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !21
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !21
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !21
  %cond12 = trunc i64 %streq11 to i1, !dbg !21
  br i1 %cond12, label %then13, label %else14, !dbg !21

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !22

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !22

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !22
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !22
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !22
  %cond19 = trunc i64 %streq18 to i1, !dbg !22
  br i1 %cond19, label %then20, label %else21, !dbg !22

then20:                                           ; preds = %merge15
  ret i64 2, !dbg !23

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !23

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !23
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !23
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !23
  %cond26 = trunc i64 %streq25 to i1, !dbg !23
  br i1 %cond26, label %then27, label %else28, !dbg !23

then27:                                           ; preds = %merge22
  ret i64 3, !dbg !24

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !24

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !24
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !24
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !24
  %cond33 = trunc i64 %streq32 to i1, !dbg !24
  br i1 %cond33, label %then34, label %else35, !dbg !24

then34:                                           ; preds = %merge29
  ret i64 3, !dbg !25

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !25

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !25
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !25
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !25
  %cond40 = trunc i64 %streq39 to i1, !dbg !25
  br i1 %cond40, label %then41, label %else42, !dbg !25

then41:                                           ; preds = %merge36
  ret i64 3, !dbg !26

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !26

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !26
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !26
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !26
  %cond47 = trunc i64 %streq46 to i1, !dbg !26
  br i1 %cond47, label %then48, label %else49, !dbg !26

then48:                                           ; preds = %merge43
  ret i64 4, !dbg !27

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !27

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !27
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !27
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !27
  %cond54 = trunc i64 %streq53 to i1, !dbg !27
  br i1 %cond54, label %then55, label %else56, !dbg !27

then55:                                           ; preds = %merge50
  ret i64 4, !dbg !28

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !28

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !28
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !28
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !28
  %cond61 = trunc i64 %streq60 to i1, !dbg !28
  br i1 %cond61, label %then62, label %else63, !dbg !28

then62:                                           ; preds = %merge57
  ret i64 4, !dbg !29

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !29

merge64:                                          ; preds = %else63
  ret i64 0, !dbg !30
}

declare i64 @str_eq(ptr, ptr)

define void @Checker.check_block(ptr %0, ptr %1) !dbg !31 {
entry:
  %self = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %self, align 8, !dbg !30
  %b = alloca ptr, align 8, !dbg !30
  store ptr %1, ptr %b, align 8, !dbg !30
  %self1 = load i64, ptr %self, align 8, !dbg !30
  %b2 = load i64, ptr %b, align 8, !dbg !30
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !30
  %a.ptr3 = inttoptr i64 %b2 to ptr, !dbg !30
  call void @Checker.check_expr_block(ptr %a.ptr, ptr %a.ptr3), !dbg !30
  ret void, !dbg !30
}

define void @Checker.check_expr_block(ptr %0, ptr %1) !dbg !32 {
entry:
  %self = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %self, align 8, !dbg !30
  %b = alloca ptr, align 8, !dbg !30
  store ptr %1, ptr %b, align 8, !dbg !30
  %b1 = load i64, ptr %b, align 8, !dbg !38
  %call = call i64 @Block.__field_get_stmts(i64 %b1), !dbg !38
  %slist = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %slist, align 8, !dbg !38
    #dbg_declare(ptr %slist, !34, !DIExpression(), !39)
  %call2 = call i64 @List.len(i64 %call), !dbg !40
  %scount = alloca i64, align 8, !dbg !40
  store i64 %call2, ptr %scount, align 8, !dbg !40
    #dbg_declare(ptr %scount, !35, !DIExpression(), !41)
  %si = alloca i64, align 8, !dbg !42
  store i64 0, ptr %si, align 8, !dbg !42
    #dbg_declare(ptr %si, !36, !DIExpression(), !43)
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %while.body, %entry
  %si3 = load i64, ptr %si, align 8, !dbg !44
  %lt = icmp slt i64 %si3, %call2, !dbg !44
  %lt.i64 = zext i1 %lt to i64, !dbg !44
  %cond = trunc i64 %lt.i64 to i1, !dbg !44
  br i1 %cond, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %si4 = load i64, ptr %si, align 8, !dbg !45
  %idx = call i64 @List.__index(i64 %call, i64 %si4), !dbg !45
  %s = alloca i64, align 8, !dbg !45
  store i64 %idx, ptr %s, align 8, !dbg !45
    #dbg_declare(ptr %s, !37, !DIExpression(), !46)
  %self5 = load i64, ptr %self, align 8, !dbg !45
  %a.ptr = inttoptr i64 %self5 to ptr, !dbg !45
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !45
  call void @Checker.check_stmt(ptr %a.ptr, ptr %a.ptr6), !dbg !45
  %si7 = load i64, ptr %si, align 8, !dbg !47
  %add = add i64 %si7, 1, !dbg !47
  store i64 %add, ptr %si, align 8, !dbg !47
  br label %while.cond, !dbg !47

while.end:                                        ; preds = %while.cond
  ret void, !dbg !47
}

define void @Checker.check_stmt(ptr %0, ptr %1) !dbg !48 {
entry:
  %self = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %self, align 8, !dbg !30
  %s = alloca ptr, align 8, !dbg !30
  store ptr %1, ptr %s, align 8, !dbg !30
  %self1 = load i64, ptr %self, align 8, !dbg !30
  %s2 = load ptr, ptr %s, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !30
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !30
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !30
  call void @Checker.check_expr_stmt(ptr %a.ptr, ptr %a.ptr3), !dbg !30
  ret void, !dbg !30
}

define void @Checker.check_expr_stmt(ptr %0, ptr %1) !dbg !49 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %s = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %s, align 8, !dbg !47
  %s1 = load ptr, ptr %s, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !47
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %is.null = icmp eq i64 %v.i64, 0, !dbg !47
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !47

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !47
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !47
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !47
  br label %tag.done, !dbg !47

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !47
  br label %tag.done, !dbg !47

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !47
  %ctor.ptr = call ptr @Stmt.Expr(), !dbg !47
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !47
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !47
  %ctag = zext i8 %ctag.i8 to i64, !dbg !47
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %merge515, %match.next458, %merge478, %merge446, %merge422, %match.end370, %match.end256, %match.end162, %match.end78, %match.end23, %match.arm
  %match.val527 = load i64, ptr %match.res, align 8, !dbg !62
  ret void, !dbg !62

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !47
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !47
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !47
  %self2 = load i64, ptr %self, align 8, !dbg !47
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !47
  %fget = call i64 @ExprStmt.__field_get_expr(ptr %xm.ptr), !dbg !47
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !47
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !47
  %call = call i64 @Checker.check_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !47
  %self4 = load i64, ptr %self, align 8, !dbg !47
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !47
  %fget6 = call i64 @ExprStmt.__field_get_expr(ptr %xm.ptr5), !dbg !47
  %a.ptr7 = inttoptr i64 %self4 to ptr, !dbg !47
  %a.ptr8 = inttoptr i64 %fget6 to ptr, !dbg !47
  call void @Checker.check_unused_result(ptr %a.ptr7, ptr %a.ptr8), !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next:                                       ; preds = %tag.done
  %ctor.ptr10 = call ptr @Stmt.Return(), !dbg !47
  %ctag.ptr11 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr10, i32 0, i32 0, !dbg !47
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !47
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !47
  %match.cmp14 = icmp eq i64 %tag, %ctag13, !dbg !47
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !47

match.arm9:                                       ; preds = %match.next
  %subj.ptr216 = inttoptr i64 %v.i64 to ptr, !dbg !47
  %pay.ptr17 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr216, i32 0, i32 1, !dbg !47
  %payload18 = load i64, ptr %pay.ptr17, align 8, !dbg !47
  %xm.ptr19 = inttoptr i64 %payload18 to ptr, !dbg !47
  %fget20 = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr19), !dbg !47
  %match.res21 = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res21, align 8, !dbg !47
  %tag22 = and i64 %fget20, 255, !dbg !47
  %tag.val = call i64 @Option.Some(), !dbg !47
  %match.cmp25 = icmp eq i64 %tag22, %tag.val, !dbg !47
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !47

match.next15:                                     ; preds = %match.next
  %ctor.ptr44 = call ptr @Stmt.Assign(), !dbg !63
  %ctag.ptr45 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr44, i32 0, i32 0, !dbg !63
  %ctag.i846 = load i8, ptr %ctag.ptr45, align 1, !dbg !63
  %ctag47 = zext i8 %ctag.i846 to i64, !dbg !63
  %match.cmp48 = icmp eq i64 %tag, %ctag47, !dbg !63
  br i1 %match.cmp48, label %match.arm43, label %match.next49, !dbg !63

match.end23:                                      ; preds = %match.arm40, %match.next26, %merge
  %match.val = load i64, ptr %match.res21, align 8, !dbg !63
  store i64 %match.val, ptr %match.res, align 8, !dbg !63
  br label %match.end, !dbg !63

match.arm24:                                      ; preds = %match.arm9
  %payload27 = ashr i64 %fget20, 8, !dbg !47
  %self28 = load i64, ptr %self, align 8, !dbg !64
  %a.ptr29 = inttoptr i64 %self28 to ptr, !dbg !64
  %a.ptr30 = inttoptr i64 %payload27 to ptr, !dbg !64
  %call31 = call i64 @Checker.check_expr(ptr %a.ptr29, ptr %a.ptr30), !dbg !64
  %vt = alloca i64, align 8, !dbg !64
  store i64 %call31, ptr %vt, align 8, !dbg !64
    #dbg_declare(ptr %vt, !51, !DIExpression(), !65)
  %self32 = load i64, ptr %self, align 8, !dbg !63
  %xm.ptr33 = inttoptr i64 %self32 to ptr, !dbg !63
  %fget34 = call i64 @Checker.__field_get_ret_type(ptr %xm.ptr33), !dbg !63
  %ret_copy = alloca i64, align 8, !dbg !63
  store i64 %fget34, ptr %ret_copy, align 8, !dbg !63
    #dbg_declare(ptr %ret_copy, !52, !DIExpression(), !66)
  %call35 = call i64 @compatible(i64 %fget34, i64 %call31), !dbg !63
  %not.cmp = icmp eq i64 %call35, 0, !dbg !63
  %not = zext i1 %not.cmp to i64, !dbg !63
  %cond = trunc i64 %not to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

match.next26:                                     ; preds = %match.arm9
  %tag.val41 = call i64 @Option.None(), !dbg !63
  %match.cmp42 = icmp eq i64 %tag22, %tag.val41, !dbg !63
  br i1 %match.cmp42, label %match.arm40, label %match.end23, !dbg !63

then:                                             ; preds = %match.arm24
  %self36 = load i64, ptr %self, align 8, !dbg !63
  %xm.ptr37 = inttoptr i64 %payload18 to ptr, !dbg !63
  %fget38 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr37), !dbg !63
  %call39 = call i64 @Checker.check_narrowing_conversion(i64 %self36, i64 %fget38, i64 %call31, i64 %fget34), !dbg !63
  br label %merge, !dbg !63

else:                                             ; preds = %match.arm24
  br label %merge, !dbg !63

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call39, %then ], [ 0, %else ], !dbg !63
  store i64 %ifval, ptr %match.res21, align 8, !dbg !63
  br label %match.end23, !dbg !63

match.arm40:                                      ; preds = %match.next26
  br label %match.end23, !dbg !63

match.arm43:                                      ; preds = %match.next15
  %subj.ptr250 = inttoptr i64 %v.i64 to ptr, !dbg !63
  %pay.ptr51 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr250, i32 0, i32 1, !dbg !63
  %payload52 = load i64, ptr %pay.ptr51, align 8, !dbg !63
  %self53 = load i64, ptr %self, align 8, !dbg !63
  %xm.ptr54 = inttoptr i64 %payload52 to ptr, !dbg !63
  %fget55 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr54), !dbg !63
  %a.ptr56 = inttoptr i64 %self53 to ptr, !dbg !63
  %a.ptr57 = inttoptr i64 %fget55 to ptr, !dbg !63
  %call58 = call i64 @Checker.check_expr(ptr %a.ptr56, ptr %a.ptr57), !dbg !63
  %self59 = load i64, ptr %self, align 8, !dbg !63
  %xm.ptr60 = inttoptr i64 %payload52 to ptr, !dbg !63
  %fget61 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr60), !dbg !63
  %a.ptr62 = inttoptr i64 %self59 to ptr, !dbg !63
  %a.ptr63 = inttoptr i64 %fget61 to ptr, !dbg !63
  %call64 = call i64 @Checker.check_expr(ptr %a.ptr62, ptr %a.ptr63), !dbg !63
  %xm.ptr65 = inttoptr i64 %payload52 to ptr, !dbg !63
  %fget66 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr65), !dbg !63
  %match.res67 = alloca i64, align 8, !dbg !63
  store i64 0, ptr %match.res67, align 8, !dbg !63
  %is.null68 = icmp eq i64 %fget66, 0, !dbg !63
  br i1 %is.null68, label %tag.null70, label %tag.gep69, !dbg !63

match.next49:                                     ; preds = %match.next15
  %ctor.ptr132 = call ptr @Stmt.VarDecl(), !dbg !67
  %ctag.ptr133 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr132, i32 0, i32 0, !dbg !67
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !67
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !67
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !67
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !67

tag.gep69:                                        ; preds = %match.arm43
  %subj.ptr72 = inttoptr i64 %fget66 to ptr, !dbg !63
  %tag.ptr73 = getelementptr inbounds nuw %Expr, ptr %subj.ptr72, i32 0, i32 0, !dbg !63
  %tag.i874 = load i8, ptr %tag.ptr73, align 1, !dbg !63
  %tag.ext75 = zext i8 %tag.i874 to i64, !dbg !63
  br label %tag.done71, !dbg !63

tag.null70:                                       ; preds = %match.arm43
  %tag.mask76 = and i64 %fget66, 255, !dbg !63
  br label %tag.done71, !dbg !63

tag.done71:                                       ; preds = %tag.null70, %tag.gep69
  %tag77 = phi i64 [ %tag.ext75, %tag.gep69 ], [ %tag.mask76, %tag.null70 ], !dbg !63
  %ctor.ptr80 = call ptr @Expr.Ident(), !dbg !63
  %ctag.ptr81 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !63
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !63
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !63
  %match.cmp84 = icmp eq i64 %tag77, %ctag83, !dbg !63
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !63

match.end78:                                      ; preds = %match.arm129, %match.end97
  %match.val130 = load i64, ptr %match.res67, align 8, !dbg !67
  store i64 %match.val130, ptr %match.res, align 8, !dbg !67
  br label %match.end, !dbg !67

match.arm79:                                      ; preds = %tag.done71
  %subj.ptr286 = inttoptr i64 %fget66 to ptr, !dbg !63
  %pay.ptr87 = getelementptr inbounds nuw %Expr, ptr %subj.ptr286, i32 0, i32 1, !dbg !63
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !63
  %self89 = load i64, ptr %self, align 8, !dbg !68
  %xm.ptr90 = inttoptr i64 %self89 to ptr, !dbg !68
  %fget91 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr90), !dbg !68
  %xm.ptr92 = inttoptr i64 %payload88 to ptr, !dbg !68
  %fget93 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr92), !dbg !68
  %call94 = call i64 @Map.get(i64 %fget91, i64 %fget93), !dbg !68
  %is_mut = alloca i64, align 8, !dbg !68
  store i64 %call94, ptr %is_mut, align 8, !dbg !68
    #dbg_declare(ptr %is_mut, !53, !DIExpression(), !69)
  %match.res95 = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res95, align 8, !dbg !68
  %tag96 = and i64 %call94, 255, !dbg !68
  %tag.val99 = call i64 @Option.Some(), !dbg !68
  %match.cmp100 = icmp eq i64 %tag96, %tag.val99, !dbg !68
  br i1 %match.cmp100, label %match.arm98, label %match.next101, !dbg !68

match.next85:                                     ; preds = %tag.done71
  br label %match.arm129, !dbg !67

match.end97:                                      ; preds = %match.end114, %match.next101, %match.arm98
  %match.val128 = load i64, ptr %match.res95, align 8, !dbg !67
  store i64 %match.val128, ptr %match.res67, align 8, !dbg !67
  br label %match.end78, !dbg !67

match.arm98:                                      ; preds = %match.arm79
  %payload102 = ashr i64 %call94, 8, !dbg !68
  br label %match.end97, !dbg !68

match.next101:                                    ; preds = %match.arm79
  %tag.val104 = call i64 @Option.None(), !dbg !68
  %match.cmp105 = icmp eq i64 %tag96, %tag.val104, !dbg !68
  br i1 %match.cmp105, label %match.arm103, label %match.end97, !dbg !68

match.arm103:                                     ; preds = %match.next101
  %self106 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr107 = inttoptr i64 %self106 to ptr, !dbg !67
  %fget108 = call i64 @Checker.__field_get_locals(ptr %xm.ptr107), !dbg !67
  %xm.ptr109 = inttoptr i64 %payload88 to ptr, !dbg !67
  %fget110 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr109), !dbg !67
  %call111 = call i64 @Map.get(i64 %fget108, i64 %fget110), !dbg !67
  %exists = alloca i64, align 8, !dbg !67
  store i64 %call111, ptr %exists, align 8, !dbg !67
    #dbg_declare(ptr %exists, !54, !DIExpression(), !70)
  %match.res112 = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res112, align 8, !dbg !67
  %tag113 = and i64 %call111, 255, !dbg !67
  %tag.val116 = call i64 @Option.Some(), !dbg !67
  %match.cmp117 = icmp eq i64 %tag113, %tag.val116, !dbg !67
  br i1 %match.cmp117, label %match.arm115, label %match.next118, !dbg !67

match.end114:                                     ; preds = %match.arm124, %match.next118, %match.arm115
  %match.val127 = load i64, ptr %match.res112, align 8, !dbg !67
  store i64 %match.val127, ptr %match.res95, align 8, !dbg !67
  br label %match.end97, !dbg !67

match.arm115:                                     ; preds = %match.arm103
  %payload119 = ashr i64 %call111, 8, !dbg !67
  %self120 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr121 = inttoptr i64 %payload52 to ptr, !dbg !67
  %fget122 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr121), !dbg !67
  %call123 = call i64 @Checker.error(i64 %self120, i64 %fget122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !67
  store i64 %call123, ptr %match.res112, align 8, !dbg !67
  br label %match.end114, !dbg !67

match.next118:                                    ; preds = %match.arm103
  %tag.val125 = call i64 @Option.None(), !dbg !67
  %match.cmp126 = icmp eq i64 %tag113, %tag.val125, !dbg !67
  br i1 %match.cmp126, label %match.arm124, label %match.end114, !dbg !67

match.arm124:                                     ; preds = %match.next118
  br label %match.end114, !dbg !67

match.arm129:                                     ; preds = %match.next85
  br label %match.end78, !dbg !67

match.arm131:                                     ; preds = %match.next49
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr139 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2138, i32 0, i32 1, !dbg !67
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !67
  %decl_type = alloca i64, align 8, !dbg !71
  %call141 = call i64 @mk_void(), !dbg !71
  store i64 %call141, ptr %decl_type, align 8, !dbg !71
    #dbg_declare(ptr %decl_type, !55, !DIExpression(), !72)
  %xm.ptr142 = inttoptr i64 %payload140 to ptr, !dbg !71
  %fget143 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr142), !dbg !71
  %match.res144 = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res144, align 8, !dbg !71
  %tag145 = and i64 %fget143, 255, !dbg !71
  %tag.val148 = call i64 @Option.Some(), !dbg !71
  %match.cmp149 = icmp eq i64 %tag145, %tag.val148, !dbg !71
  br i1 %match.cmp149, label %match.arm147, label %match.next150, !dbg !71

match.next137:                                    ; preds = %match.next49
  %ctor.ptr218 = call ptr @Stmt.ConstDecl(), !dbg !73
  %ctag.ptr219 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr218, i32 0, i32 0, !dbg !73
  %ctag.i8220 = load i8, ptr %ctag.ptr219, align 1, !dbg !73
  %ctag221 = zext i8 %ctag.i8220 to i64, !dbg !73
  %match.cmp222 = icmp eq i64 %tag, %ctag221, !dbg !73
  br i1 %match.cmp222, label %match.arm217, label %match.next223, !dbg !73

match.end146:                                     ; preds = %match.arm154, %match.next150, %match.arm147
  %match.val157 = load i64, ptr %match.res144, align 8, !dbg !74
  %xm.ptr158 = inttoptr i64 %payload140 to ptr, !dbg !74
  %fget159 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr158), !dbg !74
  %match.res160 = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res160, align 8, !dbg !74
  %tag161 = and i64 %fget159, 255, !dbg !74
  %tag.val164 = call i64 @Option.Some(), !dbg !74
  %match.cmp165 = icmp eq i64 %tag161, %tag.val164, !dbg !74
  br i1 %match.cmp165, label %match.arm163, label %match.next166, !dbg !74

match.arm147:                                     ; preds = %match.arm131
  %payload151 = ashr i64 %fget143, 8, !dbg !71
  %self152 = load i64, ptr %self, align 8, !dbg !74
  %call153 = call i64 @Checker.resolve_type(i64 %self152, i64 %payload151), !dbg !74
  store i64 %call153, ptr %decl_type, align 8, !dbg !74
  store i64 %call153, ptr %match.res144, align 8, !dbg !74
  br label %match.end146, !dbg !74

match.next150:                                    ; preds = %match.arm131
  %tag.val155 = call i64 @Option.None(), !dbg !74
  %match.cmp156 = icmp eq i64 %tag145, %tag.val155, !dbg !74
  br i1 %match.cmp156, label %match.arm154, label %match.end146, !dbg !74

match.arm154:                                     ; preds = %match.next150
  br label %match.end146, !dbg !74

match.end162:                                     ; preds = %match.arm200, %match.next166, %match.end176
  %match.val203 = load i64, ptr %match.res160, align 8, !dbg !73
  %self204 = load i64, ptr %self, align 8, !dbg !73
  %xm.ptr205 = inttoptr i64 %self204 to ptr, !dbg !73
  %fget206 = call i64 @Checker.__field_get_locals(ptr %xm.ptr205), !dbg !73
  %xm.ptr207 = inttoptr i64 %payload140 to ptr, !dbg !73
  %fget208 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr207), !dbg !73
  %decl_type209 = load i64, ptr %decl_type, align 8, !dbg !73
  %call210 = call i64 @Map.set(i64 %fget206, i64 %fget208, i64 %decl_type209), !dbg !73
  %self211 = load i64, ptr %self, align 8, !dbg !73
  %xm.ptr212 = inttoptr i64 %self211 to ptr, !dbg !73
  %fget213 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr212), !dbg !73
  %xm.ptr214 = inttoptr i64 %payload140 to ptr, !dbg !73
  %fget215 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr214), !dbg !73
  %call216 = call i64 @Map.set(i64 %fget213, i64 %fget215, i64 1), !dbg !73
  store i64 %call216, ptr %match.res, align 8, !dbg !73
  br label %match.end, !dbg !73

match.arm163:                                     ; preds = %match.end146
  %payload167 = ashr i64 %fget159, 8, !dbg !74
  %self168 = load i64, ptr %self, align 8, !dbg !75
  %a.ptr169 = inttoptr i64 %self168 to ptr, !dbg !75
  %a.ptr170 = inttoptr i64 %payload167 to ptr, !dbg !75
  %call171 = call i64 @Checker.check_expr(ptr %a.ptr169, ptr %a.ptr170), !dbg !75
  %val_type = alloca i64, align 8, !dbg !75
  store i64 %call171, ptr %val_type, align 8, !dbg !75
    #dbg_declare(ptr %val_type, !56, !DIExpression(), !76)
  %xm.ptr172 = inttoptr i64 %payload140 to ptr, !dbg !75
  %fget173 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr172), !dbg !75
  %match.res174 = alloca i64, align 8, !dbg !75
  store i64 0, ptr %match.res174, align 8, !dbg !75
  %tag175 = and i64 %fget173, 255, !dbg !75
  %tag.val178 = call i64 @Option.Some(), !dbg !75
  %match.cmp179 = icmp eq i64 %tag175, %tag.val178, !dbg !75
  br i1 %match.cmp179, label %match.arm177, label %match.next180, !dbg !75

match.next166:                                    ; preds = %match.end146
  %tag.val201 = call i64 @Option.None(), !dbg !73
  %match.cmp202 = icmp eq i64 %tag161, %tag.val201, !dbg !73
  br i1 %match.cmp202, label %match.arm200, label %match.end162, !dbg !73

match.end176:                                     ; preds = %match.arm196, %match.next180, %merge189
  %match.val199 = load i64, ptr %match.res174, align 8, !dbg !73
  store i64 %match.val199, ptr %match.res160, align 8, !dbg !73
  br label %match.end162, !dbg !73

match.arm177:                                     ; preds = %match.arm163
  %payload181 = ashr i64 %fget173, 8, !dbg !75
  %decl_type182 = load i64, ptr %decl_type, align 8, !dbg !75
  %call183 = call i64 @compatible(i64 %decl_type182, i64 %call171), !dbg !75
  %not.cmp184 = icmp eq i64 %call183, 0, !dbg !75
  %not185 = zext i1 %not.cmp184 to i64, !dbg !75
  %cond186 = trunc i64 %not185 to i1, !dbg !75
  br i1 %cond186, label %then187, label %else188, !dbg !75

match.next180:                                    ; preds = %match.arm163
  %tag.val197 = call i64 @Option.None(), !dbg !75
  %match.cmp198 = icmp eq i64 %tag175, %tag.val197, !dbg !75
  br i1 %match.cmp198, label %match.arm196, label %match.end176, !dbg !75

then187:                                          ; preds = %match.arm177
  %self190 = load i64, ptr %self, align 8, !dbg !75
  %xm.ptr191 = inttoptr i64 %payload140 to ptr, !dbg !75
  %fget192 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr191), !dbg !75
  %decl_type193 = load i64, ptr %decl_type, align 8, !dbg !75
  %call194 = call i64 @Checker.check_narrowing_conversion(i64 %self190, i64 %fget192, i64 %call171, i64 %decl_type193), !dbg !75
  br label %merge189, !dbg !75

else188:                                          ; preds = %match.arm177
  br label %merge189, !dbg !75

merge189:                                         ; preds = %else188, %then187
  %ifval195 = phi i64 [ %call194, %then187 ], [ 0, %else188 ], !dbg !75
  store i64 %ifval195, ptr %match.res174, align 8, !dbg !75
  br label %match.end176, !dbg !75

match.arm196:                                     ; preds = %match.next180
  store i64 %call171, ptr %decl_type, align 8, !dbg !73
  store i64 %call171, ptr %match.res174, align 8, !dbg !73
  br label %match.end176, !dbg !73

match.arm200:                                     ; preds = %match.next166
  br label %match.end162, !dbg !73

match.arm217:                                     ; preds = %match.next137
  %subj.ptr2224 = inttoptr i64 %v.i64 to ptr, !dbg !73
  %pay.ptr225 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2224, i32 0, i32 1, !dbg !73
  %payload226 = load i64, ptr %pay.ptr225, align 8, !dbg !73
  %decl_type227 = alloca i64, align 8, !dbg !77
  %call228 = call i64 @mk_void(), !dbg !77
  store i64 %call228, ptr %decl_type227, align 8, !dbg !77
    #dbg_declare(ptr %decl_type227, !57, !DIExpression(), !78)
  %xm.ptr229 = inttoptr i64 %payload226 to ptr, !dbg !77
  %fget230 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr229), !dbg !77
  %match.res231 = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res231, align 8, !dbg !77
  %tag232 = and i64 %fget230, 255, !dbg !77
  %tag.val235 = call i64 @Option.Some(), !dbg !77
  %match.cmp236 = icmp eq i64 %tag232, %tag.val235, !dbg !77
  br i1 %match.cmp236, label %match.arm234, label %match.next237, !dbg !77

match.next223:                                    ; preds = %match.next137
  %ctor.ptr288 = call ptr @Stmt.For(), !dbg !79
  %ctag.ptr289 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr288, i32 0, i32 0, !dbg !79
  %ctag.i8290 = load i8, ptr %ctag.ptr289, align 1, !dbg !79
  %ctag291 = zext i8 %ctag.i8290 to i64, !dbg !79
  %match.cmp292 = icmp eq i64 %tag, %ctag291, !dbg !79
  br i1 %match.cmp292, label %match.arm287, label %match.next293, !dbg !79

match.end233:                                     ; preds = %match.arm241, %match.next237, %match.arm234
  %match.val244 = load i64, ptr %match.res231, align 8, !dbg !80
  %self245 = load i64, ptr %self, align 8, !dbg !81
  %xm.ptr246 = inttoptr i64 %payload226 to ptr, !dbg !81
  %fget247 = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr246), !dbg !81
  %a.ptr248 = inttoptr i64 %self245 to ptr, !dbg !81
  %a.ptr249 = inttoptr i64 %fget247 to ptr, !dbg !81
  %call250 = call i64 @Checker.check_expr(ptr %a.ptr248, ptr %a.ptr249), !dbg !81
  %val_type251 = alloca i64, align 8, !dbg !81
  store i64 %call250, ptr %val_type251, align 8, !dbg !81
    #dbg_declare(ptr %val_type251, !58, !DIExpression(), !82)
  %xm.ptr252 = inttoptr i64 %payload226 to ptr, !dbg !81
  %fget253 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr252), !dbg !81
  %match.res254 = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res254, align 8, !dbg !81
  %tag255 = and i64 %fget253, 255, !dbg !81
  %tag.val258 = call i64 @Option.Some(), !dbg !81
  %match.cmp259 = icmp eq i64 %tag255, %tag.val258, !dbg !81
  br i1 %match.cmp259, label %match.arm257, label %match.next260, !dbg !81

match.arm234:                                     ; preds = %match.arm217
  %payload238 = ashr i64 %fget230, 8, !dbg !77
  %self239 = load i64, ptr %self, align 8, !dbg !80
  %call240 = call i64 @Checker.resolve_type(i64 %self239, i64 %payload238), !dbg !80
  store i64 %call240, ptr %decl_type227, align 8, !dbg !80
  store i64 %call240, ptr %match.res231, align 8, !dbg !80
  br label %match.end233, !dbg !80

match.next237:                                    ; preds = %match.arm217
  %tag.val242 = call i64 @Option.None(), !dbg !80
  %match.cmp243 = icmp eq i64 %tag232, %tag.val242, !dbg !80
  br i1 %match.cmp243, label %match.arm241, label %match.end233, !dbg !80

match.arm241:                                     ; preds = %match.next237
  br label %match.end233, !dbg !80

match.end256:                                     ; preds = %match.arm276, %match.next260, %merge269
  %match.val279 = load i64, ptr %match.res254, align 8, !dbg !79
  %self280 = load i64, ptr %self, align 8, !dbg !79
  %xm.ptr281 = inttoptr i64 %self280 to ptr, !dbg !79
  %fget282 = call i64 @Checker.__field_get_locals(ptr %xm.ptr281), !dbg !79
  %xm.ptr283 = inttoptr i64 %payload226 to ptr, !dbg !79
  %fget284 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr283), !dbg !79
  %decl_type285 = load i64, ptr %decl_type227, align 8, !dbg !79
  %call286 = call i64 @Map.set(i64 %fget282, i64 %fget284, i64 %decl_type285), !dbg !79
  store i64 %call286, ptr %match.res, align 8, !dbg !79
  br label %match.end, !dbg !79

match.arm257:                                     ; preds = %match.end233
  %payload261 = ashr i64 %fget253, 8, !dbg !81
  %decl_type262 = load i64, ptr %decl_type227, align 8, !dbg !81
  %call263 = call i64 @compatible(i64 %decl_type262, i64 %call250), !dbg !81
  %not.cmp264 = icmp eq i64 %call263, 0, !dbg !81
  %not265 = zext i1 %not.cmp264 to i64, !dbg !81
  %cond266 = trunc i64 %not265 to i1, !dbg !81
  br i1 %cond266, label %then267, label %else268, !dbg !81

match.next260:                                    ; preds = %match.end233
  %tag.val277 = call i64 @Option.None(), !dbg !81
  %match.cmp278 = icmp eq i64 %tag255, %tag.val277, !dbg !81
  br i1 %match.cmp278, label %match.arm276, label %match.end256, !dbg !81

then267:                                          ; preds = %match.arm257
  %self270 = load i64, ptr %self, align 8, !dbg !81
  %xm.ptr271 = inttoptr i64 %payload226 to ptr, !dbg !81
  %fget272 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr271), !dbg !81
  %decl_type273 = load i64, ptr %decl_type227, align 8, !dbg !81
  %call274 = call i64 @Checker.check_narrowing_conversion(i64 %self270, i64 %fget272, i64 %call250, i64 %decl_type273), !dbg !81
  br label %merge269, !dbg !81

else268:                                          ; preds = %match.arm257
  br label %merge269, !dbg !81

merge269:                                         ; preds = %else268, %then267
  %ifval275 = phi i64 [ %call274, %then267 ], [ 0, %else268 ], !dbg !81
  store i64 %ifval275, ptr %match.res254, align 8, !dbg !81
  br label %match.end256, !dbg !81

match.arm276:                                     ; preds = %match.next260
  store i64 %call250, ptr %decl_type227, align 8, !dbg !79
  store i64 %call250, ptr %match.res254, align 8, !dbg !79
  br label %match.end256, !dbg !79

match.arm287:                                     ; preds = %match.next223
  %subj.ptr2294 = inttoptr i64 %v.i64 to ptr, !dbg !79
  %pay.ptr295 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2294, i32 0, i32 1, !dbg !79
  %payload296 = load i64, ptr %pay.ptr295, align 8, !dbg !79
  %self297 = load i64, ptr %self, align 8, !dbg !79
  %xm.ptr298 = inttoptr i64 %self297 to ptr, !dbg !79
  %fget299 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr298), !dbg !79
  %and.l = trunc i64 %fget299 to i1, !dbg !79
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !79

match.next293:                                    ; preds = %match.next223
  %ctor.ptr405 = call ptr @Stmt.Break(), !dbg !62
  %ctag.ptr406 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr405, i32 0, i32 0, !dbg !62
  %ctag.i8407 = load i8, ptr %ctag.ptr406, align 1, !dbg !62
  %ctag408 = zext i8 %ctag.i8407 to i64, !dbg !62
  %match.cmp409 = icmp eq i64 %tag, %ctag408, !dbg !62
  br i1 %match.cmp409, label %match.arm404, label %match.next410, !dbg !62

and.rhs:                                          ; preds = %match.arm287
  %self300 = load i64, ptr %self, align 8, !dbg !79
  %xm.ptr301 = inttoptr i64 %self300 to ptr, !dbg !79
  %fget302 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr301), !dbg !79
  %eq = icmp eq i64 %fget302, 0, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %and.r = trunc i64 %eq.i64 to i1, !dbg !79
  br label %and.merge, !dbg !79

and.merge:                                        ; preds = %and.rhs, %match.arm287
  %and = phi i64 [ 0, %match.arm287 ], [ %eq.i64, %and.rhs ], !dbg !79
  %cond303 = trunc i64 %and to i1, !dbg !79
  br i1 %cond303, label %then304, label %else305, !dbg !79

then304:                                          ; preds = %and.merge
  %self307 = load i64, ptr %self, align 8, !dbg !79
  %xm.ptr308 = inttoptr i64 %payload296 to ptr, !dbg !79
  %fget309 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr308), !dbg !79
  %call310 = call i64 @Checker.error(i64 %self307, i64 %fget309, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [72 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !79
  br label %merge306, !dbg !79

else305:                                          ; preds = %and.merge
  br label %merge306, !dbg !79

merge306:                                         ; preds = %else305, %then304
  %ifval311 = phi i64 [ %call310, %then304 ], [ 0, %else305 ], !dbg !79
  %self312 = load i64, ptr %self, align 8, !dbg !83
  %xm.ptr313 = inttoptr i64 %self312 to ptr, !dbg !83
  %fget314 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr313), !dbg !83
  %saved_loop = alloca i64, align 8, !dbg !83
  store i64 %fget314, ptr %saved_loop, align 8, !dbg !83
    #dbg_declare(ptr %saved_loop, !59, !DIExpression(), !84)
  %self315 = load i64, ptr %self, align 8, !dbg !85
  %fset = call i64 @Checker.__field_set_in_loop(i64 %self315, i64 1), !dbg !85
  %xm.ptr316 = inttoptr i64 %payload296 to ptr, !dbg !85
  %fget317 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr316), !dbg !85
  %match.res318 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res318, align 8, !dbg !85
  %tag319 = and i64 %fget317, 255, !dbg !85
  %tag.val322 = call i64 @Option.Some(), !dbg !85
  %match.cmp323 = icmp eq i64 %tag319, %tag.val322, !dbg !85
  br i1 %match.cmp323, label %match.arm321, label %match.next324, !dbg !85

match.end320:                                     ; preds = %match.arm335, %match.next324, %match.arm321
  %match.val338 = load i64, ptr %match.res318, align 8, !dbg !85
  %xm.ptr339 = inttoptr i64 %payload296 to ptr, !dbg !85
  %fget340 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr339), !dbg !85
  %match.res341 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res341, align 8, !dbg !85
  %tag342 = and i64 %fget340, 255, !dbg !85
  %tag.val345 = call i64 @Option.Some(), !dbg !85
  %match.cmp346 = icmp eq i64 %tag342, %tag.val345, !dbg !85
  br i1 %match.cmp346, label %match.arm344, label %match.next347, !dbg !85

match.arm321:                                     ; preds = %merge306
  %payload325 = ashr i64 %fget317, 8, !dbg !85
  %self326 = load i64, ptr %self, align 8, !dbg !85
  %a.ptr327 = inttoptr i64 %self326 to ptr, !dbg !85
  %a.ptr328 = inttoptr i64 %payload325 to ptr, !dbg !85
  %call329 = call i64 @Checker.check_expr(ptr %a.ptr327, ptr %a.ptr328), !dbg !85
  %self330 = load i64, ptr %self, align 8, !dbg !85
  %xm.ptr331 = inttoptr i64 %self330 to ptr, !dbg !85
  %fget332 = call i64 @Checker.__field_get_locals(ptr %xm.ptr331), !dbg !85
  %call333 = call i64 @mk_void(), !dbg !85
  %call334 = call i64 @Map.set(i64 %fget332, i64 %payload325, i64 %call333), !dbg !85
  store i64 %call334, ptr %match.res318, align 8, !dbg !85
  br label %match.end320, !dbg !85

match.next324:                                    ; preds = %merge306
  %tag.val336 = call i64 @Option.None(), !dbg !85
  %match.cmp337 = icmp eq i64 %tag319, %tag.val336, !dbg !85
  br i1 %match.cmp337, label %match.arm335, label %match.end320, !dbg !85

match.arm335:                                     ; preds = %match.next324
  br label %match.end320, !dbg !85

match.end343:                                     ; preds = %match.arm362, %match.next347, %match.arm344
  %match.val365 = load i64, ptr %match.res341, align 8, !dbg !85
  %xm.ptr366 = inttoptr i64 %payload296 to ptr, !dbg !85
  %fget367 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr366), !dbg !85
  %match.res368 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res368, align 8, !dbg !85
  %tag369 = and i64 %fget367, 255, !dbg !85
  %tag.val372 = call i64 @Option.Some(), !dbg !85
  %match.cmp373 = icmp eq i64 %tag369, %tag.val372, !dbg !85
  br i1 %match.cmp373, label %match.arm371, label %match.next374, !dbg !85

match.arm344:                                     ; preds = %match.end320
  %payload348 = ashr i64 %fget340, 8, !dbg !85
  %self349 = load i64, ptr %self, align 8, !dbg !85
  %a.ptr350 = inttoptr i64 %self349 to ptr, !dbg !85
  %a.ptr351 = inttoptr i64 %payload348 to ptr, !dbg !85
  %call352 = call i64 @Checker.check_expr(ptr %a.ptr350, ptr %a.ptr351), !dbg !85
  %self353 = load i64, ptr %self, align 8, !dbg !85
  %a.ptr354 = inttoptr i64 %self353 to ptr, !dbg !85
  %a.ptr355 = inttoptr i64 %payload348 to ptr, !dbg !85
  %call356 = call i64 @Checker.check_expr(ptr %a.ptr354, ptr %a.ptr355), !dbg !85
  %self357 = load i64, ptr %self, align 8, !dbg !85
  %xm.ptr358 = inttoptr i64 %self357 to ptr, !dbg !85
  %fget359 = call i64 @Checker.__field_get_locals(ptr %xm.ptr358), !dbg !85
  %call360 = call i64 @mk_i64(), !dbg !85
  %call361 = call i64 @Map.set(i64 %fget359, i64 %payload348, i64 %call360), !dbg !85
  store i64 %call361, ptr %match.res341, align 8, !dbg !85
  br label %match.end343, !dbg !85

match.next347:                                    ; preds = %match.end320
  %tag.val363 = call i64 @Option.None(), !dbg !85
  %match.cmp364 = icmp eq i64 %tag342, %tag.val363, !dbg !85
  br i1 %match.cmp364, label %match.arm362, label %match.end343, !dbg !85

match.arm362:                                     ; preds = %match.next347
  br label %match.end343, !dbg !85

match.end370:                                     ; preds = %match.arm393, %match.next374, %merge387
  %match.val396 = load i64, ptr %match.res368, align 8, !dbg !86
  %self397 = load i64, ptr %self, align 8, !dbg !86
  %xm.ptr398 = inttoptr i64 %payload296 to ptr, !dbg !86
  %fget399 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr398), !dbg !86
  %a.ptr400 = inttoptr i64 %self397 to ptr, !dbg !86
  %a.ptr401 = inttoptr i64 %fget399 to ptr, !dbg !86
  call void @Checker.check_expr_block(ptr %a.ptr400, ptr %a.ptr401), !dbg !86
  %self402 = load i64, ptr %self, align 8, !dbg !62
  %fset403 = call i64 @Checker.__field_set_in_loop(i64 %self402, i64 %fget314), !dbg !62
  store i64 %fget314, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm371:                                     ; preds = %match.end343
  %payload375 = ashr i64 %fget367, 8, !dbg !85
  %self376 = load i64, ptr %self, align 8, !dbg !87
  %a.ptr377 = inttoptr i64 %self376 to ptr, !dbg !87
  %a.ptr378 = inttoptr i64 %payload375 to ptr, !dbg !87
  %call379 = call i64 @Checker.check_expr(ptr %a.ptr377, ptr %a.ptr378), !dbg !87
  %cond_type = alloca i64, align 8, !dbg !87
  store i64 %call379, ptr %cond_type, align 8, !dbg !87
    #dbg_declare(ptr %cond_type, !60, !DIExpression(), !88)
  %call380 = call i64 @mk_bool(), !dbg !86
  %bool_t = alloca i64, align 8, !dbg !86
  store i64 %call380, ptr %bool_t, align 8, !dbg !86
    #dbg_declare(ptr %bool_t, !61, !DIExpression(), !89)
  %call381 = call i64 @compatible(i64 %call379, i64 %call380), !dbg !86
  %not.cmp382 = icmp eq i64 %call381, 0, !dbg !86
  %not383 = zext i1 %not.cmp382 to i64, !dbg !86
  %cond384 = trunc i64 %not383 to i1, !dbg !86
  br i1 %cond384, label %then385, label %else386, !dbg !86

match.next374:                                    ; preds = %match.end343
  %tag.val394 = call i64 @Option.None(), !dbg !86
  %match.cmp395 = icmp eq i64 %tag369, %tag.val394, !dbg !86
  br i1 %match.cmp395, label %match.arm393, label %match.end370, !dbg !86

then385:                                          ; preds = %match.arm371
  %self388 = load i64, ptr %self, align 8, !dbg !86
  %xm.ptr389 = inttoptr i64 %payload296 to ptr, !dbg !86
  %fget390 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr389), !dbg !86
  %call391 = call i64 @Checker.error(i64 %self388, i64 %fget390, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !86
  br label %merge387, !dbg !86

else386:                                          ; preds = %match.arm371
  br label %merge387, !dbg !86

merge387:                                         ; preds = %else386, %then385
  %ifval392 = phi i64 [ %call391, %then385 ], [ 0, %else386 ], !dbg !86
  store i64 %ifval392, ptr %match.res368, align 8, !dbg !86
  br label %match.end370, !dbg !86

match.arm393:                                     ; preds = %match.next374
  br label %match.end370, !dbg !86

match.arm404:                                     ; preds = %match.next293
  %subj.ptr2411 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr412 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2411, i32 0, i32 1, !dbg !62
  %payload413 = load i64, ptr %pay.ptr412, align 8, !dbg !62
  %self414 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr415 = inttoptr i64 %self414 to ptr, !dbg !62
  %fget416 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr415), !dbg !62
  %not.cmp417 = icmp eq i64 %fget416, 0, !dbg !62
  %not418 = zext i1 %not.cmp417 to i64, !dbg !62
  %cond419 = trunc i64 %not418 to i1, !dbg !62
  br i1 %cond419, label %then420, label %else421, !dbg !62

match.next410:                                    ; preds = %match.next293
  %ctor.ptr429 = call ptr @Stmt.Continue(), !dbg !62
  %ctag.ptr430 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr429, i32 0, i32 0, !dbg !62
  %ctag.i8431 = load i8, ptr %ctag.ptr430, align 1, !dbg !62
  %ctag432 = zext i8 %ctag.i8431 to i64, !dbg !62
  %match.cmp433 = icmp eq i64 %tag, %ctag432, !dbg !62
  br i1 %match.cmp433, label %match.arm428, label %match.next434, !dbg !62

then420:                                          ; preds = %match.arm404
  %self423 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr424 = inttoptr i64 %payload413 to ptr, !dbg !62
  %fget425 = call i64 @BreakStmt.__field_get_pos(ptr %xm.ptr424), !dbg !62
  %call426 = call i64 @Checker.error(i64 %self423, i64 %fget425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !62
  br label %merge422, !dbg !62

else421:                                          ; preds = %match.arm404
  br label %merge422, !dbg !62

merge422:                                         ; preds = %else421, %then420
  %ifval427 = phi i64 [ %call426, %then420 ], [ 0, %else421 ], !dbg !62
  store i64 %ifval427, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm428:                                     ; preds = %match.next410
  %subj.ptr2435 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr436 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2435, i32 0, i32 1, !dbg !62
  %payload437 = load i64, ptr %pay.ptr436, align 8, !dbg !62
  %self438 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr439 = inttoptr i64 %self438 to ptr, !dbg !62
  %fget440 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr439), !dbg !62
  %not.cmp441 = icmp eq i64 %fget440, 0, !dbg !62
  %not442 = zext i1 %not.cmp441 to i64, !dbg !62
  %cond443 = trunc i64 %not442 to i1, !dbg !62
  br i1 %cond443, label %then444, label %else445, !dbg !62

match.next434:                                    ; preds = %match.next410
  %ctor.ptr453 = call ptr @Stmt.Defer(), !dbg !62
  %ctag.ptr454 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr453, i32 0, i32 0, !dbg !62
  %ctag.i8455 = load i8, ptr %ctag.ptr454, align 1, !dbg !62
  %ctag456 = zext i8 %ctag.i8455 to i64, !dbg !62
  %match.cmp457 = icmp eq i64 %tag, %ctag456, !dbg !62
  br i1 %match.cmp457, label %match.arm452, label %match.next458, !dbg !62

then444:                                          ; preds = %match.arm428
  %self447 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr448 = inttoptr i64 %payload437 to ptr, !dbg !62
  %fget449 = call i64 @ContinueStmt.__field_get_pos(ptr %xm.ptr448), !dbg !62
  %call450 = call i64 @Checker.error(i64 %self447, i64 %fget449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !62
  br label %merge446, !dbg !62

else445:                                          ; preds = %match.arm428
  br label %merge446, !dbg !62

merge446:                                         ; preds = %else445, %then444
  %ifval451 = phi i64 [ %call450, %then444 ], [ 0, %else445 ], !dbg !62
  store i64 %ifval451, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm452:                                     ; preds = %match.next434
  %subj.ptr2459 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr460 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2459, i32 0, i32 1, !dbg !62
  %payload461 = load i64, ptr %pay.ptr460, align 8, !dbg !62
  %self462 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr463 = inttoptr i64 %self462 to ptr, !dbg !62
  %fget464 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr463), !dbg !62
  %and.l465 = trunc i64 %fget464 to i1, !dbg !62
  br i1 %and.l465, label %and.rhs466, label %and.merge467, !dbg !62

match.next458:                                    ; preds = %match.next434
  %ctor.ptr491 = call ptr @Stmt.Errdefer(), !dbg !62
  %ctag.ptr492 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr491, i32 0, i32 0, !dbg !62
  %ctag.i8493 = load i8, ptr %ctag.ptr492, align 1, !dbg !62
  %ctag494 = zext i8 %ctag.i8493 to i64, !dbg !62
  %match.cmp495 = icmp eq i64 %tag, %ctag494, !dbg !62
  br i1 %match.cmp495, label %match.arm490, label %match.end, !dbg !62

and.rhs466:                                       ; preds = %match.arm452
  %self468 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr469 = inttoptr i64 %self468 to ptr, !dbg !62
  %fget470 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr469), !dbg !62
  %eq471 = icmp eq i64 %fget470, 0, !dbg !62
  %eq.i64472 = zext i1 %eq471 to i64, !dbg !62
  %and.r473 = trunc i64 %eq.i64472 to i1, !dbg !62
  br label %and.merge467, !dbg !62

and.merge467:                                     ; preds = %and.rhs466, %match.arm452
  %and474 = phi i64 [ 0, %match.arm452 ], [ %eq.i64472, %and.rhs466 ], !dbg !62
  %cond475 = trunc i64 %and474 to i1, !dbg !62
  br i1 %cond475, label %then476, label %else477, !dbg !62

then476:                                          ; preds = %and.merge467
  %self479 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr480 = inttoptr i64 %payload461 to ptr, !dbg !62
  %fget481 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr480), !dbg !62
  %call482 = call i64 @Checker.error(i64 %self479, i64 %fget481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !62
  br label %merge478, !dbg !62

else477:                                          ; preds = %and.merge467
  br label %merge478, !dbg !62

merge478:                                         ; preds = %else477, %then476
  %ifval483 = phi i64 [ %call482, %then476 ], [ 0, %else477 ], !dbg !62
  %self484 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr485 = inttoptr i64 %payload461 to ptr, !dbg !62
  %fget486 = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr485), !dbg !62
  %a.ptr487 = inttoptr i64 %self484 to ptr, !dbg !62
  %a.ptr488 = inttoptr i64 %fget486 to ptr, !dbg !62
  %call489 = call i64 @Checker.check_expr(ptr %a.ptr487, ptr %a.ptr488), !dbg !62
  store i64 %call489, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm490:                                     ; preds = %match.next458
  %subj.ptr2496 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr497 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2496, i32 0, i32 1, !dbg !62
  %payload498 = load i64, ptr %pay.ptr497, align 8, !dbg !62
  %self499 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr500 = inttoptr i64 %self499 to ptr, !dbg !62
  %fget501 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr500), !dbg !62
  %and.l502 = trunc i64 %fget501 to i1, !dbg !62
  br i1 %and.l502, label %and.rhs503, label %and.merge504, !dbg !62

and.rhs503:                                       ; preds = %match.arm490
  %self505 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr506 = inttoptr i64 %self505 to ptr, !dbg !62
  %fget507 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr506), !dbg !62
  %eq508 = icmp eq i64 %fget507, 0, !dbg !62
  %eq.i64509 = zext i1 %eq508 to i64, !dbg !62
  %and.r510 = trunc i64 %eq.i64509 to i1, !dbg !62
  br label %and.merge504, !dbg !62

and.merge504:                                     ; preds = %and.rhs503, %match.arm490
  %and511 = phi i64 [ 0, %match.arm490 ], [ %eq.i64509, %and.rhs503 ], !dbg !62
  %cond512 = trunc i64 %and511 to i1, !dbg !62
  br i1 %cond512, label %then513, label %else514, !dbg !62

then513:                                          ; preds = %and.merge504
  %self516 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr517 = inttoptr i64 %payload498 to ptr, !dbg !62
  %fget518 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr517), !dbg !62
  %call519 = call i64 @Checker.error(i64 %self516, i64 %fget518, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [72 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !62
  br label %merge515, !dbg !62

else514:                                          ; preds = %and.merge504
  br label %merge515, !dbg !62

merge515:                                         ; preds = %else514, %then513
  %ifval520 = phi i64 [ %call519, %then513 ], [ 0, %else514 ], !dbg !62
  %self521 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr522 = inttoptr i64 %payload498 to ptr, !dbg !62
  %fget523 = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr522), !dbg !62
  %a.ptr524 = inttoptr i64 %self521 to ptr, !dbg !62
  %a.ptr525 = inttoptr i64 %fget523 to ptr, !dbg !62
  %call526 = call i64 @Checker.check_expr(ptr %a.ptr524, ptr %a.ptr525), !dbg !62
  store i64 %call526, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62
}

declare i64 @Block.__field_get_stmts(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Stmt.Expr()

define i64 @Checker.check_expr(ptr %0, ptr %1) !dbg !90 {
entry:
  %self = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %self, align 8, !dbg !62
  %e = alloca ptr, align 8, !dbg !62
  store ptr %1, ptr %e, align 8, !dbg !62
  %e1 = load ptr, ptr %e, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !62
  %match.res = alloca i64, align 8, !dbg !62
  store i64 0, ptr %match.res, align 8, !dbg !62
  %is.null = icmp eq i64 %v.i64, 0, !dbg !62
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !62

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !62
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !62
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !62
  br label %tag.done, !dbg !62

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !62
  br label %tag.done, !dbg !62

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !62
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !62
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !62
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !62
  %ctag = zext i8 %ctag.i8 to i64, !dbg !62
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !62
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !62

match.end:                                        ; preds = %match.next1204, %match.end817, %match.end415, %match.end273, %match.end44
  %match.val1267 = load i64, ptr %match.res, align 8, !dbg !139
  ret i64 %match.val1267, !dbg !139

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !62
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !62
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !62
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !62
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !62
  %cond = trunc i64 %streq to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

match.next:                                       ; preds = %tag.done
  %ctor.ptr60 = call ptr @Expr.IntLit(), !dbg !140
  %ctag.ptr61 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr60, i32 0, i32 0, !dbg !140
  %ctag.i862 = load i8, ptr %ctag.ptr61, align 1, !dbg !140
  %ctag63 = zext i8 %ctag.i862 to i64, !dbg !140
  %match.cmp64 = icmp eq i64 %tag, %ctag63, !dbg !140
  br i1 %match.cmp64, label %match.arm59, label %match.next65, !dbg !140

then:                                             ; preds = %match.arm
  %call = call i64 @mk_void(), !dbg !141
  ret i64 %call, !dbg !141

else:                                             ; preds = %match.arm
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !142
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !142
  %fget4 = call i64 @Checker.__field_get_locals(ptr %xm.ptr3), !dbg !142
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !142
  %fget6 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr5), !dbg !142
  %call7 = call i64 @Map.get(i64 %fget4, i64 %fget6), !dbg !142
  %local = alloca i64, align 8, !dbg !142
  store i64 %call7, ptr %local, align 8, !dbg !142
    #dbg_declare(ptr %local, !92, !DIExpression(), !143)
  %match.res8 = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res8, align 8, !dbg !142
  %tag9 = and i64 %call7, 255, !dbg !142
  %tag.val = call i64 @Option.Some(), !dbg !142
  %match.cmp12 = icmp eq i64 %tag9, %tag.val, !dbg !142
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !142

match.end10:                                      ; preds = %match.arm15, %match.next13
  %match.val = load i64, ptr %match.res8, align 8, !dbg !144
  %self18 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr19 = inttoptr i64 %self18 to ptr, !dbg !145
  %fget20 = call i64 @Checker.__field_get_types(ptr %xm.ptr19), !dbg !145
  %xm.ptr21 = inttoptr i64 %payload to ptr, !dbg !145
  %fget22 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr21), !dbg !145
  %call23 = call i64 @Map.get(i64 %fget20, i64 %fget22), !dbg !145
  %ty = alloca i64, align 8, !dbg !145
  store i64 %call23, ptr %ty, align 8, !dbg !145
    #dbg_declare(ptr %ty, !93, !DIExpression(), !146)
  %match.res24 = alloca i64, align 8, !dbg !145
  store i64 0, ptr %match.res24, align 8, !dbg !145
  %tag25 = and i64 %call23, 255, !dbg !145
  %tag.val28 = call i64 @Option.Some(), !dbg !145
  %match.cmp29 = icmp eq i64 %tag25, %tag.val28, !dbg !145
  br i1 %match.cmp29, label %match.arm27, label %match.next30, !dbg !145

match.arm11:                                      ; preds = %merge
  %payload14 = ashr i64 %call7, 8, !dbg !142
  ret i64 %payload14, !dbg !144

match.next13:                                     ; preds = %merge
  %tag.val16 = call i64 @Option.None(), !dbg !144
  %match.cmp17 = icmp eq i64 %tag9, %tag.val16, !dbg !144
  br i1 %match.cmp17, label %match.arm15, label %match.end10, !dbg !144

match.arm15:                                      ; preds = %match.next13
  br label %match.end10, !dbg !144

match.end26:                                      ; preds = %match.arm32, %match.next30
  %match.val35 = load i64, ptr %match.res24, align 8, !dbg !147
  %self36 = load i64, ptr %self, align 8, !dbg !148
  %xm.ptr37 = inttoptr i64 %self36 to ptr, !dbg !148
  %fget38 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr37), !dbg !148
  %xm.ptr39 = inttoptr i64 %payload to ptr, !dbg !148
  %fget40 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr39), !dbg !148
  %call41 = call i64 @Map.get(i64 %fget38, i64 %fget40), !dbg !148
  %fi = alloca i64, align 8, !dbg !148
  store i64 %call41, ptr %fi, align 8, !dbg !148
    #dbg_declare(ptr %fi, !94, !DIExpression(), !149)
  %match.res42 = alloca i64, align 8, !dbg !148
  store i64 0, ptr %match.res42, align 8, !dbg !148
  %tag43 = and i64 %call41, 255, !dbg !148
  %tag.val46 = call i64 @Option.Some(), !dbg !148
  %match.cmp47 = icmp eq i64 %tag43, %tag.val46, !dbg !148
  br i1 %match.cmp47, label %match.arm45, label %match.next48, !dbg !148

match.arm27:                                      ; preds = %match.end10
  %payload31 = ashr i64 %call23, 8, !dbg !145
  ret i64 %payload31, !dbg !147

match.next30:                                     ; preds = %match.end10
  %tag.val33 = call i64 @Option.None(), !dbg !147
  %match.cmp34 = icmp eq i64 %tag25, %tag.val33, !dbg !147
  br i1 %match.cmp34, label %match.arm32, label %match.end26, !dbg !147

match.arm32:                                      ; preds = %match.next30
  br label %match.end26, !dbg !147

match.end44:                                      ; preds = %match.next48
  %match.val58 = load i64, ptr %match.res42, align 8, !dbg !140
  store i64 %match.val58, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140

match.arm45:                                      ; preds = %match.end26
  %payload49 = ashr i64 %call41, 8, !dbg !148
  ret i64 %payload49, !dbg !150

match.next48:                                     ; preds = %match.end26
  %tag.val51 = call i64 @Option.None(), !dbg !150
  %match.cmp52 = icmp eq i64 %tag43, %tag.val51, !dbg !150
  br i1 %match.cmp52, label %match.arm50, label %match.end44, !dbg !150

match.arm50:                                      ; preds = %match.next48
  %self53 = load i64, ptr %self, align 8, !dbg !150
  %xm.ptr54 = inttoptr i64 %payload to ptr, !dbg !150
  %fget55 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr54), !dbg !150
  %call56 = call i64 @Checker.error(i64 %self53, i64 %fget55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !150
  %call57 = call i64 @mk_void(), !dbg !140
  ret i64 %call57, !dbg !140

match.arm59:                                      ; preds = %match.next
  %subj.ptr266 = inttoptr i64 %v.i64 to ptr, !dbg !140
  %pay.ptr67 = getelementptr inbounds nuw %Expr, ptr %subj.ptr266, i32 0, i32 1, !dbg !140
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !140
  %call69 = call i64 @mk_i64(), !dbg !151
  ret i64 %call69, !dbg !151

match.next65:                                     ; preds = %match.next
  %ctor.ptr71 = call ptr @Expr.FloatLit(), !dbg !151
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !151
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !151
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !151
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !151
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !151

match.arm70:                                      ; preds = %match.next65
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !151
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !151
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !151
  %call80 = call i64 @mk_f64(), !dbg !152
  ret i64 %call80, !dbg !152

match.next76:                                     ; preds = %match.next65
  %ctor.ptr82 = call ptr @Expr.StringLit(), !dbg !152
  %ctag.ptr83 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr82, i32 0, i32 0, !dbg !152
  %ctag.i884 = load i8, ptr %ctag.ptr83, align 1, !dbg !152
  %ctag85 = zext i8 %ctag.i884 to i64, !dbg !152
  %match.cmp86 = icmp eq i64 %tag, %ctag85, !dbg !152
  br i1 %match.cmp86, label %match.arm81, label %match.next87, !dbg !152

match.arm81:                                      ; preds = %match.next76
  %subj.ptr288 = inttoptr i64 %v.i64 to ptr, !dbg !152
  %pay.ptr89 = getelementptr inbounds nuw %Expr, ptr %subj.ptr288, i32 0, i32 1, !dbg !152
  %payload90 = load i64, ptr %pay.ptr89, align 8, !dbg !152
  %call91 = call i64 @mk_string(), !dbg !153
  ret i64 %call91, !dbg !153

match.next87:                                     ; preds = %match.next76
  %ctor.ptr93 = call ptr @Expr.BoolLit(), !dbg !153
  %ctag.ptr94 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr93, i32 0, i32 0, !dbg !153
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !153
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !153
  %match.cmp97 = icmp eq i64 %tag, %ctag96, !dbg !153
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !153

match.arm92:                                      ; preds = %match.next87
  %subj.ptr299 = inttoptr i64 %v.i64 to ptr, !dbg !153
  %pay.ptr100 = getelementptr inbounds nuw %Expr, ptr %subj.ptr299, i32 0, i32 1, !dbg !153
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !153
  %call102 = call i64 @mk_bool(), !dbg !154
  ret i64 %call102, !dbg !154

match.next98:                                     ; preds = %match.next87
  %ctor.ptr104 = call ptr @Expr.Binary(), !dbg !154
  %ctag.ptr105 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr104, i32 0, i32 0, !dbg !154
  %ctag.i8106 = load i8, ptr %ctag.ptr105, align 1, !dbg !154
  %ctag107 = zext i8 %ctag.i8106 to i64, !dbg !154
  %match.cmp108 = icmp eq i64 %tag, %ctag107, !dbg !154
  br i1 %match.cmp108, label %match.arm103, label %match.next109, !dbg !154

match.arm103:                                     ; preds = %match.next98
  %subj.ptr2110 = inttoptr i64 %v.i64 to ptr, !dbg !154
  %pay.ptr111 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2110, i32 0, i32 1, !dbg !154
  %payload112 = load i64, ptr %pay.ptr111, align 8, !dbg !154
  %self113 = load i64, ptr %self, align 8, !dbg !155
  %xm.ptr114 = inttoptr i64 %payload112 to ptr, !dbg !155
  %fget115 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr114), !dbg !155
  %a.ptr = inttoptr i64 %self113 to ptr, !dbg !155
  %a.ptr116 = inttoptr i64 %fget115 to ptr, !dbg !155
  %call117 = call ptr @Checker.check_expr(ptr %a.ptr, ptr %a.ptr116), !dbg !155
  %r.nat = ptrtoint ptr %call117 to i64, !dbg !155
  %lt = alloca i64, align 8, !dbg !155
  store i64 %r.nat, ptr %lt, align 8, !dbg !155
    #dbg_declare(ptr %lt, !95, !DIExpression(), !156)
  %self118 = load i64, ptr %self, align 8, !dbg !157
  %xm.ptr119 = inttoptr i64 %payload112 to ptr, !dbg !157
  %fget120 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr119), !dbg !157
  %a.ptr121 = inttoptr i64 %self118 to ptr, !dbg !157
  %a.ptr122 = inttoptr i64 %fget120 to ptr, !dbg !157
  %call123 = call ptr @Checker.check_expr(ptr %a.ptr121, ptr %a.ptr122), !dbg !157
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !157
  %rt = alloca i64, align 8, !dbg !157
  store i64 %r.nat124, ptr %rt, align 8, !dbg !157
    #dbg_declare(ptr %rt, !96, !DIExpression(), !158)
  %self125 = load i64, ptr %self, align 8, !dbg !157
  %call126 = call i64 @Checker.check_mixed_precedence(i64 %self125, i64 %payload112), !dbg !157
  %xm.ptr127 = inttoptr i64 %payload112 to ptr, !dbg !157
  %fget128 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr127), !dbg !157
  %match.res129 = alloca i64, align 8, !dbg !157
  store i64 0, ptr %match.res129, align 8, !dbg !157
  %tag130 = and i64 %fget128, 255, !dbg !157
  %tag.val133 = call i64 @TokenKind.KwAnd(), !dbg !157
  %match.cmp134 = icmp eq i64 %tag130, %tag.val133, !dbg !157
  br i1 %match.cmp134, label %match.arm132, label %match.next135, !dbg !157

match.next109:                                    ; preds = %match.next98
  %ctor.ptr253 = call ptr @Expr.Unary(), !dbg !159
  %ctag.ptr254 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr253, i32 0, i32 0, !dbg !159
  %ctag.i8255 = load i8, ptr %ctag.ptr254, align 1, !dbg !159
  %ctag256 = zext i8 %ctag.i8255 to i64, !dbg !159
  %match.cmp257 = icmp eq i64 %tag, %ctag256, !dbg !159
  br i1 %match.cmp257, label %match.arm252, label %match.next258, !dbg !159

match.end131:                                     ; preds = %match.arm236
  %match.val239 = load i64, ptr %match.res129, align 8, !dbg !160
  %call240 = call i64 @compatible(i64 %r.nat, i64 %r.nat124), !dbg !160
  %not.cmp241 = icmp eq i64 %call240, 0, !dbg !160
  %not242 = zext i1 %not.cmp241 to i64, !dbg !160
  %cond243 = trunc i64 %not242 to i1, !dbg !160
  br i1 %cond243, label %then244, label %else245, !dbg !160

match.arm132:                                     ; preds = %match.arm103
  %call136 = call i64 @mk_bool(), !dbg !161
  %bool_t = alloca i64, align 8, !dbg !161
  store i64 %call136, ptr %bool_t, align 8, !dbg !161
    #dbg_declare(ptr %bool_t, !97, !DIExpression(), !162)
  %call137 = call i64 @types_equal(i64 %r.nat, i64 %call136), !dbg !161
  %not.cmp = icmp eq i64 %call137, 0, !dbg !161
  %not = zext i1 %not.cmp to i64, !dbg !161
  %cond138 = trunc i64 %not to i1, !dbg !161
  br i1 %cond138, label %then139, label %else140, !dbg !161

match.next135:                                    ; preds = %match.arm103
  %tag.val160 = call i64 @TokenKind.KwOr(), !dbg !163
  %match.cmp161 = icmp eq i64 %tag130, %tag.val160, !dbg !163
  br i1 %match.cmp161, label %match.arm159, label %match.next162, !dbg !163

then139:                                          ; preds = %match.arm132
  %self142 = load i64, ptr %self, align 8, !dbg !161
  %xm.ptr143 = inttoptr i64 %payload112 to ptr, !dbg !161
  %fget144 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr143), !dbg !161
  %call145 = call i64 @Checker.error(i64 %self142, i64 %fget144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !161
  br label %merge141, !dbg !161

else140:                                          ; preds = %match.arm132
  br label %merge141, !dbg !161

merge141:                                         ; preds = %else140, %then139
  %ifval = phi i64 [ %call145, %then139 ], [ 0, %else140 ], !dbg !161
  %call146 = call i64 @types_equal(i64 %r.nat124, i64 %call136), !dbg !161
  %not.cmp147 = icmp eq i64 %call146, 0, !dbg !161
  %not148 = zext i1 %not.cmp147 to i64, !dbg !161
  %cond149 = trunc i64 %not148 to i1, !dbg !161
  br i1 %cond149, label %then150, label %else151, !dbg !161

then150:                                          ; preds = %merge141
  %self153 = load i64, ptr %self, align 8, !dbg !161
  %xm.ptr154 = inttoptr i64 %payload112 to ptr, !dbg !161
  %fget155 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr154), !dbg !161
  %call156 = call i64 @Checker.error(i64 %self153, i64 %fget155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !161
  br label %merge152, !dbg !161

else151:                                          ; preds = %merge141
  br label %merge152, !dbg !161

merge152:                                         ; preds = %else151, %then150
  %ifval157 = phi i64 [ %call156, %then150 ], [ 0, %else151 ], !dbg !161
  %call158 = call i64 @mk_bool(), !dbg !163
  ret i64 %call158, !dbg !163

match.arm159:                                     ; preds = %match.next135
  %call163 = call i64 @mk_bool(), !dbg !164
  %bool_t164 = alloca i64, align 8, !dbg !164
  store i64 %call163, ptr %bool_t164, align 8, !dbg !164
    #dbg_declare(ptr %bool_t164, !98, !DIExpression(), !165)
  %call165 = call i64 @types_equal(i64 %r.nat, i64 %call163), !dbg !164
  %not.cmp166 = icmp eq i64 %call165, 0, !dbg !164
  %not167 = zext i1 %not.cmp166 to i64, !dbg !164
  %cond168 = trunc i64 %not167 to i1, !dbg !164
  br i1 %cond168, label %then169, label %else170, !dbg !164

match.next162:                                    ; preds = %match.next135
  %tag.val191 = call i64 @TokenKind.Eq(), !dbg !166
  %match.cmp192 = icmp eq i64 %tag130, %tag.val191, !dbg !166
  br i1 %match.cmp192, label %match.arm190, label %match.next193, !dbg !166

then169:                                          ; preds = %match.arm159
  %self172 = load i64, ptr %self, align 8, !dbg !164
  %xm.ptr173 = inttoptr i64 %payload112 to ptr, !dbg !164
  %fget174 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr173), !dbg !164
  %call175 = call i64 @Checker.error(i64 %self172, i64 %fget174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !164
  br label %merge171, !dbg !164

else170:                                          ; preds = %match.arm159
  br label %merge171, !dbg !164

merge171:                                         ; preds = %else170, %then169
  %ifval176 = phi i64 [ %call175, %then169 ], [ 0, %else170 ], !dbg !164
  %call177 = call i64 @types_equal(i64 %r.nat124, i64 %call163), !dbg !164
  %not.cmp178 = icmp eq i64 %call177, 0, !dbg !164
  %not179 = zext i1 %not.cmp178 to i64, !dbg !164
  %cond180 = trunc i64 %not179 to i1, !dbg !164
  br i1 %cond180, label %then181, label %else182, !dbg !164

then181:                                          ; preds = %merge171
  %self184 = load i64, ptr %self, align 8, !dbg !164
  %xm.ptr185 = inttoptr i64 %payload112 to ptr, !dbg !164
  %fget186 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr185), !dbg !164
  %call187 = call i64 @Checker.error(i64 %self184, i64 %fget186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !164
  br label %merge183, !dbg !164

else182:                                          ; preds = %merge171
  br label %merge183, !dbg !164

merge183:                                         ; preds = %else182, %then181
  %ifval188 = phi i64 [ %call187, %then181 ], [ 0, %else182 ], !dbg !164
  %call189 = call i64 @mk_bool(), !dbg !166
  ret i64 %call189, !dbg !166

match.arm190:                                     ; preds = %match.next162
  %self194 = load i64, ptr %self, align 8, !dbg !166
  %xm.ptr195 = inttoptr i64 %payload112 to ptr, !dbg !166
  %fget196 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr195), !dbg !166
  %call197 = call i64 @Checker.check_secret_forbidden_ops(i64 %self194, i64 %fget196, i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !166
  %self198 = load i64, ptr %self, align 8, !dbg !166
  %xm.ptr199 = inttoptr i64 %payload112 to ptr, !dbg !166
  %fget200 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr199), !dbg !166
  %call201 = call i64 @Checker.check_secret_forbidden_ops(i64 %self198, i64 %fget200, i64 %r.nat124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !166
  %call202 = call i64 @mk_bool(), !dbg !167
  ret i64 %call202, !dbg !167

match.next193:                                    ; preds = %match.next162
  %tag.val204 = call i64 @TokenKind.NotEq(), !dbg !167
  %match.cmp205 = icmp eq i64 %tag130, %tag.val204, !dbg !167
  br i1 %match.cmp205, label %match.arm203, label %match.next206, !dbg !167

match.arm203:                                     ; preds = %match.next193
  %self207 = load i64, ptr %self, align 8, !dbg !167
  %xm.ptr208 = inttoptr i64 %payload112 to ptr, !dbg !167
  %fget209 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr208), !dbg !167
  %call210 = call i64 @Checker.check_secret_forbidden_ops(i64 %self207, i64 %fget209, i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !167
  %self211 = load i64, ptr %self, align 8, !dbg !167
  %xm.ptr212 = inttoptr i64 %payload112 to ptr, !dbg !167
  %fget213 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr212), !dbg !167
  %call214 = call i64 @Checker.check_secret_forbidden_ops(i64 %self211, i64 %fget213, i64 %r.nat124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !167
  %call215 = call i64 @mk_bool(), !dbg !168
  ret i64 %call215, !dbg !168

match.next206:                                    ; preds = %match.next193
  %tag.val217 = call i64 @TokenKind.Lt(), !dbg !168
  %match.cmp218 = icmp eq i64 %tag130, %tag.val217, !dbg !168
  br i1 %match.cmp218, label %match.arm216, label %match.next219, !dbg !168

match.arm216:                                     ; preds = %match.next206
  %call220 = call i64 @mk_bool(), !dbg !169
  ret i64 %call220, !dbg !169

match.next219:                                    ; preds = %match.next206
  %tag.val222 = call i64 @TokenKind.Gt(), !dbg !169
  %match.cmp223 = icmp eq i64 %tag130, %tag.val222, !dbg !169
  br i1 %match.cmp223, label %match.arm221, label %match.next224, !dbg !169

match.arm221:                                     ; preds = %match.next219
  %call225 = call i64 @mk_bool(), !dbg !170
  ret i64 %call225, !dbg !170

match.next224:                                    ; preds = %match.next219
  %tag.val227 = call i64 @TokenKind.LtEq(), !dbg !170
  %match.cmp228 = icmp eq i64 %tag130, %tag.val227, !dbg !170
  br i1 %match.cmp228, label %match.arm226, label %match.next229, !dbg !170

match.arm226:                                     ; preds = %match.next224
  %call230 = call i64 @mk_bool(), !dbg !171
  ret i64 %call230, !dbg !171

match.next229:                                    ; preds = %match.next224
  %tag.val232 = call i64 @TokenKind.GtEq(), !dbg !171
  %match.cmp233 = icmp eq i64 %tag130, %tag.val232, !dbg !171
  br i1 %match.cmp233, label %match.arm231, label %match.next234, !dbg !171

match.arm231:                                     ; preds = %match.next229
  %call235 = call i64 @mk_bool(), !dbg !160
  ret i64 %call235, !dbg !160

match.next234:                                    ; preds = %match.next229
  br label %match.arm236, !dbg !160

match.arm236:                                     ; preds = %match.next234
  %self237 = load i64, ptr %self, align 8, !dbg !160
  %call238 = call i64 @Checker.check_overflow(i64 %self237, i64 %payload112, i64 %r.nat, i64 %r.nat124), !dbg !160
  store i64 %call238, ptr %match.res129, align 8, !dbg !160
  br label %match.end131, !dbg !160

then244:                                          ; preds = %match.end131
  %self247 = load i64, ptr %self, align 8, !dbg !160
  %xm.ptr248 = inttoptr i64 %payload112 to ptr, !dbg !160
  %fget249 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr248), !dbg !160
  %call250 = call i64 @Checker.error(i64 %self247, i64 %fget249, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !160
  br label %merge246, !dbg !160

else245:                                          ; preds = %match.end131
  br label %merge246, !dbg !160

merge246:                                         ; preds = %else245, %then244
  %ifval251 = phi i64 [ %call250, %then244 ], [ 0, %else245 ], !dbg !160
  ret i64 %r.nat, !dbg !159

match.arm252:                                     ; preds = %match.next109
  %subj.ptr2259 = inttoptr i64 %v.i64 to ptr, !dbg !159
  %pay.ptr260 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2259, i32 0, i32 1, !dbg !159
  %payload261 = load i64, ptr %pay.ptr260, align 8, !dbg !159
  %self262 = load i64, ptr %self, align 8, !dbg !172
  %xm.ptr263 = inttoptr i64 %payload261 to ptr, !dbg !172
  %fget264 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr263), !dbg !172
  %a.ptr265 = inttoptr i64 %self262 to ptr, !dbg !172
  %a.ptr266 = inttoptr i64 %fget264 to ptr, !dbg !172
  %call267 = call ptr @Checker.check_expr(ptr %a.ptr265, ptr %a.ptr266), !dbg !172
  %r.nat268 = ptrtoint ptr %call267 to i64, !dbg !172
  %xt = alloca i64, align 8, !dbg !172
  store i64 %r.nat268, ptr %xt, align 8, !dbg !172
    #dbg_declare(ptr %xt, !99, !DIExpression(), !173)
  %xm.ptr269 = inttoptr i64 %payload261 to ptr, !dbg !172
  %fget270 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr269), !dbg !172
  %match.res271 = alloca i64, align 8, !dbg !172
  store i64 0, ptr %match.res271, align 8, !dbg !172
  %tag272 = and i64 %fget270, 255, !dbg !172
  %tag.val275 = call i64 @TokenKind.KwNot(), !dbg !172
  %match.cmp276 = icmp eq i64 %tag272, %tag.val275, !dbg !172
  br i1 %match.cmp276, label %match.arm274, label %match.next277, !dbg !172

match.next258:                                    ; preds = %match.next109
  %ctor.ptr307 = call ptr @Expr.Call(), !dbg !174
  %ctag.ptr308 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr307, i32 0, i32 0, !dbg !174
  %ctag.i8309 = load i8, ptr %ctag.ptr308, align 1, !dbg !174
  %ctag310 = zext i8 %ctag.i8309 to i64, !dbg !174
  %match.cmp311 = icmp eq i64 %tag, %ctag310, !dbg !174
  br i1 %match.cmp311, label %match.arm306, label %match.next312, !dbg !174

match.end273:                                     ; No predecessors!
  %match.val305 = load i64, ptr %match.res271, align 8, !dbg !174
  store i64 %match.val305, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.arm274:                                     ; preds = %match.arm252
  %call278 = call i64 @mk_bool(), !dbg !175
  %bool_t279 = alloca i64, align 8, !dbg !175
  store i64 %call278, ptr %bool_t279, align 8, !dbg !175
    #dbg_declare(ptr %bool_t279, !100, !DIExpression(), !176)
  %call280 = call i64 @compatible(i64 %r.nat268, i64 %call278), !dbg !175
  %not.cmp281 = icmp eq i64 %call280, 0, !dbg !175
  %not282 = zext i1 %not.cmp281 to i64, !dbg !175
  %cond283 = trunc i64 %not282 to i1, !dbg !175
  br i1 %cond283, label %then284, label %else285, !dbg !175

match.next277:                                    ; preds = %match.arm252
  %tag.val294 = call i64 @TokenKind.Minus(), !dbg !177
  %match.cmp295 = icmp eq i64 %tag272, %tag.val294, !dbg !177
  br i1 %match.cmp295, label %match.arm293, label %match.next296, !dbg !177

then284:                                          ; preds = %match.arm274
  %self287 = load i64, ptr %self, align 8, !dbg !175
  %xm.ptr288 = inttoptr i64 %payload261 to ptr, !dbg !175
  %fget289 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr288), !dbg !175
  %call290 = call i64 @Checker.error(i64 %self287, i64 %fget289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !175
  br label %merge286, !dbg !175

else285:                                          ; preds = %match.arm274
  br label %merge286, !dbg !175

merge286:                                         ; preds = %else285, %then284
  %ifval291 = phi i64 [ %call290, %then284 ], [ 0, %else285 ], !dbg !175
  %call292 = call i64 @mk_bool(), !dbg !177
  ret i64 %call292, !dbg !177

match.arm293:                                     ; preds = %match.next277
  ret i64 %r.nat268, !dbg !178

match.next296:                                    ; preds = %match.next277
  %tag.val298 = call i64 @TokenKind.Amp(), !dbg !178
  %match.cmp299 = icmp eq i64 %tag272, %tag.val298, !dbg !178
  br i1 %match.cmp299, label %match.arm297, label %match.next300, !dbg !178

match.arm297:                                     ; preds = %match.next296
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !179
  %xm.ptr301 = inttoptr i64 %payload261 to ptr, !dbg !179
  %fget302 = call i64 @UnaryExpr.__field_get_is_mut(ptr %xm.ptr301), !dbg !179
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !179
  store i64 %fget302, ptr %field, align 8, !dbg !179
  %field303 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !179
  store i64 %r.nat268, ptr %field303, align 8, !dbg !179
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !179
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i64), !dbg !179
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !179
  ret i64 %enum.i64, !dbg !179

match.next300:                                    ; preds = %match.next296
  br label %match.arm304, !dbg !179

match.arm304:                                     ; preds = %match.next300
  ret i64 %r.nat268, !dbg !174

match.arm306:                                     ; preds = %match.next258
  %subj.ptr2313 = inttoptr i64 %v.i64 to ptr, !dbg !174
  %pay.ptr314 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2313, i32 0, i32 1, !dbg !174
  %payload315 = load i64, ptr %pay.ptr314, align 8, !dbg !174
  %self316 = load i64, ptr %self, align 8, !dbg !174
  %xm.ptr317 = inttoptr i64 %self316 to ptr, !dbg !174
  %fget318 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr317), !dbg !174
  %and.l = trunc i64 %fget318 to i1, !dbg !174
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !174

match.next312:                                    ; preds = %match.next258
  %ctor.ptr648 = call ptr @Expr.Field(), !dbg !180
  %ctag.ptr649 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr648, i32 0, i32 0, !dbg !180
  %ctag.i8650 = load i8, ptr %ctag.ptr649, align 1, !dbg !180
  %ctag651 = zext i8 %ctag.i8650 to i64, !dbg !180
  %match.cmp652 = icmp eq i64 %tag, %ctag651, !dbg !180
  br i1 %match.cmp652, label %match.arm647, label %match.next653, !dbg !180

and.rhs:                                          ; preds = %match.arm306
  %self319 = load i64, ptr %self, align 8, !dbg !174
  %xm.ptr320 = inttoptr i64 %self319 to ptr, !dbg !174
  %fget321 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr320), !dbg !174
  %eq = icmp eq i64 %fget321, 0, !dbg !174
  %eq.i64 = zext i1 %eq to i64, !dbg !174
  %and.r = trunc i64 %eq.i64 to i1, !dbg !174
  br label %and.merge, !dbg !174

and.merge:                                        ; preds = %and.rhs, %match.arm306
  %and = phi i64 [ 0, %match.arm306 ], [ %eq.i64, %and.rhs ], !dbg !174
  %cond322 = trunc i64 %and to i1, !dbg !174
  br i1 %cond322, label %then323, label %else324, !dbg !174

then323:                                          ; preds = %and.merge
  %xm.ptr326 = inttoptr i64 %payload315 to ptr, !dbg !174
  %fget327 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr326), !dbg !174
  %match.res328 = alloca i64, align 8, !dbg !174
  store i64 0, ptr %match.res328, align 8, !dbg !174
  %is.null329 = icmp eq i64 %fget327, 0, !dbg !174
  br i1 %is.null329, label %tag.null331, label %tag.gep330, !dbg !174

else324:                                          ; preds = %and.merge
  br label %merge325, !dbg !181

merge325:                                         ; preds = %else324, %match.end339
  %ifval401 = phi i64 [ %match.val400, %match.end339 ], [ 0, %else324 ], !dbg !181
  %xm.ptr402 = inttoptr i64 %payload315 to ptr, !dbg !181
  %fget403 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr402), !dbg !181
  %match.res404 = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res404, align 8, !dbg !181
  %is.null405 = icmp eq i64 %fget403, 0, !dbg !181
  br i1 %is.null405, label %tag.null407, label %tag.gep406, !dbg !181

tag.gep330:                                       ; preds = %then323
  %subj.ptr333 = inttoptr i64 %fget327 to ptr, !dbg !174
  %tag.ptr334 = getelementptr inbounds nuw %Expr, ptr %subj.ptr333, i32 0, i32 0, !dbg !174
  %tag.i8335 = load i8, ptr %tag.ptr334, align 1, !dbg !174
  %tag.ext336 = zext i8 %tag.i8335 to i64, !dbg !174
  br label %tag.done332, !dbg !174

tag.null331:                                      ; preds = %then323
  %tag.mask337 = and i64 %fget327, 255, !dbg !174
  br label %tag.done332, !dbg !174

tag.done332:                                      ; preds = %tag.null331, %tag.gep330
  %tag338 = phi i64 [ %tag.ext336, %tag.gep330 ], [ %tag.mask337, %tag.null331 ], !dbg !174
  %ctor.ptr341 = call ptr @Expr.Ident(), !dbg !174
  %ctag.ptr342 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr341, i32 0, i32 0, !dbg !174
  %ctag.i8343 = load i8, ptr %ctag.ptr342, align 1, !dbg !174
  %ctag344 = zext i8 %ctag.i8343 to i64, !dbg !174
  %match.cmp345 = icmp eq i64 %tag338, %ctag344, !dbg !174
  br i1 %match.cmp345, label %match.arm340, label %match.next346, !dbg !174

match.end339:                                     ; preds = %match.arm395, %merge356
  %match.val400 = load i64, ptr %match.res328, align 8, !dbg !181
  br label %merge325, !dbg !181

match.arm340:                                     ; preds = %tag.done332
  %subj.ptr2347 = inttoptr i64 %fget327 to ptr, !dbg !174
  %pay.ptr348 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2347, i32 0, i32 1, !dbg !174
  %payload349 = load i64, ptr %pay.ptr348, align 8, !dbg !174
  %xm.ptr350 = inttoptr i64 %payload349 to ptr, !dbg !174
  %fget351 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr350), !dbg !174
  %call352 = call i64 @str_eq(i64 %fget351, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !174
  %cond353 = trunc i64 %call352 to i1, !dbg !174
  br i1 %cond353, label %then354, label %else355, !dbg !174

match.next346:                                    ; preds = %tag.done332
  br label %match.arm395, !dbg !181

then354:                                          ; preds = %match.arm340
  %self357 = load i64, ptr %self, align 8, !dbg !182
  %fset = call i64 @Checker.__field_set_stackless_stack_enabled(i64 %self357, i64 1), !dbg !182
  %call358 = call i64 @Map.new(), !dbg !183
  %self359 = load i64, ptr %self, align 8, !dbg !183
  %fset360 = call i64 @Checker.__field_set_mutables(i64 %self359, i64 %call358), !dbg !183
  br label %merge356, !dbg !183

else355:                                          ; preds = %match.arm340
  %xm.ptr361 = inttoptr i64 %payload349 to ptr, !dbg !183
  %fget362 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr361), !dbg !183
  %call363 = call i64 @str_eq(i64 %fget362, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !183
  %or.l = trunc i64 %call363 to i1, !dbg !183
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !183

merge356:                                         ; preds = %merge370, %then354
  %ifval394 = phi i64 [ %call358, %then354 ], [ %ifval393, %merge370 ], !dbg !181
  store i64 %ifval394, ptr %match.res328, align 8, !dbg !181
  br label %match.end339, !dbg !181

or.rhs:                                           ; preds = %else355
  %xm.ptr364 = inttoptr i64 %payload349 to ptr, !dbg !183
  %fget365 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr364), !dbg !183
  %call366 = call i64 @str_eq(i64 %fget365, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !183
  br label %or.merge, !dbg !183

or.merge:                                         ; preds = %or.rhs, %else355
  %or = phi i64 [ 1, %else355 ], [ %call366, %or.rhs ], !dbg !183
  %cond367 = trunc i64 %or to i1, !dbg !183
  br i1 %cond367, label %then368, label %else369, !dbg !183

then368:                                          ; preds = %or.merge
  br label %merge370, !dbg !183

else369:                                          ; preds = %or.merge
  %self371 = load i64, ptr %self, align 8, !dbg !181
  %xm.ptr372 = inttoptr i64 %self371 to ptr, !dbg !181
  %fget373 = call i64 @Checker.__field_get_stackless_fns(ptr %xm.ptr372), !dbg !181
  %xm.ptr374 = inttoptr i64 %payload349 to ptr, !dbg !181
  %fget375 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr374), !dbg !181
  %call376 = call i64 @Map.get(i64 %fget373, i64 %fget375), !dbg !181
  %callee_stackless = alloca i64, align 8, !dbg !181
  store i64 %call376, ptr %callee_stackless, align 8, !dbg !181
    #dbg_declare(ptr %callee_stackless, !101, !DIExpression(), !184)
  %match.res377 = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res377, align 8, !dbg !181
  %tag378 = and i64 %call376, 255, !dbg !181
  %tag.val381 = call i64 @Option.Some(), !dbg !181
  %match.cmp382 = icmp eq i64 %tag378, %tag.val381, !dbg !181
  br i1 %match.cmp382, label %match.arm380, label %match.next383, !dbg !181

merge370:                                         ; preds = %match.end379, %then368
  %ifval393 = phi i64 [ 0, %then368 ], [ %match.val392, %match.end379 ], !dbg !181
  br label %merge356, !dbg !181

match.end379:                                     ; preds = %match.arm385, %match.next383, %match.arm380
  %match.val392 = load i64, ptr %match.res377, align 8, !dbg !181
  br label %merge370, !dbg !181

match.arm380:                                     ; preds = %else369
  %payload384 = ashr i64 %call376, 8, !dbg !181
  br label %match.end379, !dbg !181

match.next383:                                    ; preds = %else369
  %tag.val386 = call i64 @Option.None(), !dbg !181
  %match.cmp387 = icmp eq i64 %tag378, %tag.val386, !dbg !181
  br i1 %match.cmp387, label %match.arm385, label %match.end379, !dbg !181

match.arm385:                                     ; preds = %match.next383
  %self388 = load i64, ptr %self, align 8, !dbg !181
  %xm.ptr389 = inttoptr i64 %payload315 to ptr, !dbg !181
  %fget390 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr389), !dbg !181
  %call391 = call i64 @Checker.error(i64 %self388, i64 %fget390, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !181
  store i64 %call391, ptr %match.res377, align 8, !dbg !181
  br label %match.end379, !dbg !181

match.arm395:                                     ; preds = %match.next346
  %self396 = load i64, ptr %self, align 8, !dbg !181
  %xm.ptr397 = inttoptr i64 %payload315 to ptr, !dbg !181
  %fget398 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr397), !dbg !181
  %call399 = call i64 @Checker.error(i64 %self396, i64 %fget398, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !181
  store i64 %call399, ptr %match.res328, align 8, !dbg !181
  br label %match.end339, !dbg !181

tag.gep406:                                       ; preds = %merge325
  %subj.ptr409 = inttoptr i64 %fget403 to ptr, !dbg !181
  %tag.ptr410 = getelementptr inbounds nuw %Expr, ptr %subj.ptr409, i32 0, i32 0, !dbg !181
  %tag.i8411 = load i8, ptr %tag.ptr410, align 1, !dbg !181
  %tag.ext412 = zext i8 %tag.i8411 to i64, !dbg !181
  br label %tag.done408, !dbg !181

tag.null407:                                      ; preds = %merge325
  %tag.mask413 = and i64 %fget403, 255, !dbg !181
  br label %tag.done408, !dbg !181

tag.done408:                                      ; preds = %tag.null407, %tag.gep406
  %tag414 = phi i64 [ %tag.ext412, %tag.gep406 ], [ %tag.mask413, %tag.null407 ], !dbg !181
  %ctor.ptr417 = call ptr @Expr.Field(), !dbg !181
  %ctag.ptr418 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr417, i32 0, i32 0, !dbg !181
  %ctag.i8419 = load i8, ptr %ctag.ptr418, align 1, !dbg !181
  %ctag420 = zext i8 %ctag.i8419 to i64, !dbg !181
  %match.cmp421 = icmp eq i64 %tag414, %ctag420, !dbg !181
  br i1 %match.cmp421, label %match.arm416, label %match.next422, !dbg !181

match.end415:                                     ; preds = %match.end528
  %match.val646 = load i64, ptr %match.res404, align 8, !dbg !180
  store i64 %match.val646, ptr %match.res, align 8, !dbg !180
  br label %match.end, !dbg !180

match.arm416:                                     ; preds = %tag.done408
  %subj.ptr2423 = inttoptr i64 %fget403 to ptr, !dbg !181
  %pay.ptr424 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2423, i32 0, i32 1, !dbg !181
  %payload425 = load i64, ptr %pay.ptr424, align 8, !dbg !181
  %xm.ptr426 = inttoptr i64 %payload425 to ptr, !dbg !181
  %fget427 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr426), !dbg !181
  %match.res428 = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res428, align 8, !dbg !181
  %is.null429 = icmp eq i64 %fget427, 0, !dbg !181
  br i1 %is.null429, label %tag.null431, label %tag.gep430, !dbg !181

match.next422:                                    ; preds = %tag.done408
  %ctor.ptr511 = call ptr @Expr.Ident(), !dbg !185
  %ctag.ptr512 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr511, i32 0, i32 0, !dbg !185
  %ctag.i8513 = load i8, ptr %ctag.ptr512, align 1, !dbg !185
  %ctag514 = zext i8 %ctag.i8513 to i64, !dbg !185
  %match.cmp515 = icmp eq i64 %tag414, %ctag514, !dbg !185
  br i1 %match.cmp515, label %match.arm510, label %match.next516, !dbg !185

tag.gep430:                                       ; preds = %match.arm416
  %subj.ptr433 = inttoptr i64 %fget427 to ptr, !dbg !181
  %tag.ptr434 = getelementptr inbounds nuw %Expr, ptr %subj.ptr433, i32 0, i32 0, !dbg !181
  %tag.i8435 = load i8, ptr %tag.ptr434, align 1, !dbg !181
  %tag.ext436 = zext i8 %tag.i8435 to i64, !dbg !181
  br label %tag.done432, !dbg !181

tag.null431:                                      ; preds = %match.arm416
  %tag.mask437 = and i64 %fget427, 255, !dbg !181
  br label %tag.done432, !dbg !181

tag.done432:                                      ; preds = %tag.null431, %tag.gep430
  %tag438 = phi i64 [ %tag.ext436, %tag.gep430 ], [ %tag.mask437, %tag.null431 ], !dbg !181
  %ctor.ptr441 = call ptr @Expr.Ident(), !dbg !181
  %ctag.ptr442 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr441, i32 0, i32 0, !dbg !181
  %ctag.i8443 = load i8, ptr %ctag.ptr442, align 1, !dbg !181
  %ctag444 = zext i8 %ctag.i8443 to i64, !dbg !181
  %match.cmp445 = icmp eq i64 %tag438, %ctag444, !dbg !181
  br i1 %match.cmp445, label %match.arm440, label %match.next446, !dbg !181

match.end439:                                     ; preds = %match.arm507, %match.end458
  %match.val508 = load i64, ptr %match.res428, align 8, !dbg !186
  %call509 = call i64 @mk_void(), !dbg !185
  ret i64 %call509, !dbg !185

match.arm440:                                     ; preds = %tag.done432
  %subj.ptr2447 = inttoptr i64 %fget427 to ptr, !dbg !181
  %pay.ptr448 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2447, i32 0, i32 1, !dbg !181
  %payload449 = load i64, ptr %pay.ptr448, align 8, !dbg !181
  %self450 = load i64, ptr %self, align 8, !dbg !187
  %xm.ptr451 = inttoptr i64 %self450 to ptr, !dbg !187
  %fget452 = call i64 @Checker.__field_get_locals(ptr %xm.ptr451), !dbg !187
  %xm.ptr453 = inttoptr i64 %payload449 to ptr, !dbg !187
  %fget454 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr453), !dbg !187
  %call455 = call i64 @Map.get(i64 %fget452, i64 %fget454), !dbg !187
  %recv_type = alloca i64, align 8, !dbg !187
  store i64 %call455, ptr %recv_type, align 8, !dbg !187
    #dbg_declare(ptr %recv_type, !102, !DIExpression(), !188)
  %match.res456 = alloca i64, align 8, !dbg !187
  store i64 0, ptr %match.res456, align 8, !dbg !187
  %tag457 = and i64 %call455, 255, !dbg !187
  %tag.val460 = call i64 @Option.Some(), !dbg !187
  %match.cmp461 = icmp eq i64 %tag457, %tag.val460, !dbg !187
  br i1 %match.cmp461, label %match.arm459, label %match.next462, !dbg !187

match.next446:                                    ; preds = %tag.done432
  br label %match.arm507, !dbg !186

match.end458:                                     ; preds = %match.end484, %match.next462, %merge468
  %match.val506 = load i64, ptr %match.res456, align 8, !dbg !186
  store i64 %match.val506, ptr %match.res428, align 8, !dbg !186
  br label %match.end439, !dbg !186

match.arm459:                                     ; preds = %match.arm440
  %payload463 = ashr i64 %call455, 8, !dbg !187
  %call464 = call i64 @is_secret_type(i64 %payload463), !dbg !187
  %cond465 = trunc i64 %call464 to i1, !dbg !187
  br i1 %cond465, label %then466, label %else467, !dbg !187

match.next462:                                    ; preds = %match.arm440
  %tag.val474 = call i64 @Option.None(), !dbg !189
  %match.cmp475 = icmp eq i64 %tag457, %tag.val474, !dbg !189
  br i1 %match.cmp475, label %match.arm473, label %match.end458, !dbg !189

then466:                                          ; preds = %match.arm459
  %self469 = load i64, ptr %self, align 8, !dbg !189
  %xm.ptr470 = inttoptr i64 %payload425 to ptr, !dbg !189
  %fget471 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr470), !dbg !189
  %call472 = call i64 @Checker.check_secret_method_call(i64 %self469, i64 %fget471, i64 %payload315, i64 %payload463), !dbg !189
  ret i64 %call472, !dbg !189

else467:                                          ; preds = %match.arm459
  br label %merge468, !dbg !189

merge468:                                         ; preds = %else467
  store i64 0, ptr %match.res456, align 8, !dbg !189
  br label %match.end458, !dbg !189

match.arm473:                                     ; preds = %match.next462
  %self476 = load i64, ptr %self, align 8, !dbg !190
  %xm.ptr477 = inttoptr i64 %self476 to ptr, !dbg !190
  %fget478 = call i64 @Checker.__field_get_types(ptr %xm.ptr477), !dbg !190
  %xm.ptr479 = inttoptr i64 %payload449 to ptr, !dbg !190
  %fget480 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr479), !dbg !190
  %call481 = call i64 @Map.get(i64 %fget478, i64 %fget480), !dbg !190
  %type_lookup = alloca i64, align 8, !dbg !190
  store i64 %call481, ptr %type_lookup, align 8, !dbg !190
    #dbg_declare(ptr %type_lookup, !103, !DIExpression(), !191)
  %match.res482 = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res482, align 8, !dbg !190
  %tag483 = and i64 %call481, 255, !dbg !190
  %tag.val486 = call i64 @Option.Some(), !dbg !190
  %match.cmp487 = icmp eq i64 %tag483, %tag.val486, !dbg !190
  br i1 %match.cmp487, label %match.arm485, label %match.next488, !dbg !190

match.end484:                                     ; preds = %match.arm502, %match.next488, %merge497
  %match.val505 = load i64, ptr %match.res482, align 8, !dbg !186
  store i64 %match.val505, ptr %match.res456, align 8, !dbg !186
  br label %match.end458, !dbg !186

match.arm485:                                     ; preds = %match.arm473
  %payload489 = ashr i64 %call481, 8, !dbg !190
  %self490 = load i64, ptr %self, align 8, !dbg !190
  %xm.ptr491 = inttoptr i64 %payload449 to ptr, !dbg !190
  %fget492 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr491), !dbg !190
  %call493 = call i64 @Checker.is_secret_type_name(i64 %self490, i64 %fget492), !dbg !190
  %cond494 = trunc i64 %call493 to i1, !dbg !190
  br i1 %cond494, label %then495, label %else496, !dbg !190

match.next488:                                    ; preds = %match.arm473
  %tag.val503 = call i64 @Option.None(), !dbg !186
  %match.cmp504 = icmp eq i64 %tag483, %tag.val503, !dbg !186
  br i1 %match.cmp504, label %match.arm502, label %match.end484, !dbg !186

then495:                                          ; preds = %match.arm485
  %self498 = load i64, ptr %self, align 8, !dbg !186
  %xm.ptr499 = inttoptr i64 %payload425 to ptr, !dbg !186
  %fget500 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr499), !dbg !186
  %call501 = call i64 @Checker.check_secret_method_call(i64 %self498, i64 %fget500, i64 %payload315, i64 %payload489), !dbg !186
  ret i64 %call501, !dbg !186

else496:                                          ; preds = %match.arm485
  br label %merge497, !dbg !186

merge497:                                         ; preds = %else496
  store i64 0, ptr %match.res482, align 8, !dbg !186
  br label %match.end484, !dbg !186

match.arm502:                                     ; preds = %match.next488
  br label %match.end484, !dbg !186

match.arm507:                                     ; preds = %match.next446
  br label %match.end439, !dbg !186

match.arm510:                                     ; preds = %match.next422
  %subj.ptr2517 = inttoptr i64 %fget403 to ptr, !dbg !185
  %pay.ptr518 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2517, i32 0, i32 1, !dbg !185
  %payload519 = load i64, ptr %pay.ptr518, align 8, !dbg !185
  %self520 = load i64, ptr %self, align 8, !dbg !192
  %xm.ptr521 = inttoptr i64 %self520 to ptr, !dbg !192
  %fget522 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr521), !dbg !192
  %xm.ptr523 = inttoptr i64 %payload519 to ptr, !dbg !192
  %fget524 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr523), !dbg !192
  %call525 = call i64 @Map.get(i64 %fget522, i64 %fget524), !dbg !192
  %found = alloca i64, align 8, !dbg !192
  store i64 %call525, ptr %found, align 8, !dbg !192
    #dbg_declare(ptr %found, !104, !DIExpression(), !193)
  %match.res526 = alloca i64, align 8, !dbg !192
  store i64 0, ptr %match.res526, align 8, !dbg !192
  %tag527 = and i64 %call525, 255, !dbg !192
  %tag.val530 = call i64 @Option.Some(), !dbg !192
  %match.cmp531 = icmp eq i64 %tag527, %tag.val530, !dbg !192
  br i1 %match.cmp531, label %match.arm529, label %match.next532, !dbg !192

match.next516:                                    ; preds = %match.next422
  br label %match.arm644, !dbg !194

match.end528:                                     ; preds = %match.next532
  %match.val643 = load i64, ptr %match.res526, align 8, !dbg !194
  store i64 %match.val643, ptr %match.res404, align 8, !dbg !194
  br label %match.end415, !dbg !194

match.arm529:                                     ; preds = %match.arm510
  %payload533 = ashr i64 %call525, 8, !dbg !192
  %call534 = call i64 @CallExpr.__field_get_type_args(i64 %payload315), !dbg !195
  %ta_list = alloca i64, align 8, !dbg !195
  store i64 %call534, ptr %ta_list, align 8, !dbg !195
    #dbg_declare(ptr %ta_list, !105, !DIExpression(), !196)
  %call535 = call i64 @List.len(i64 %call534), !dbg !197
  %ta_count = alloca i64, align 8, !dbg !197
  store i64 %call535, ptr %ta_count, align 8, !dbg !197
    #dbg_declare(ptr %ta_count, !106, !DIExpression(), !198)
  %tai = alloca i64, align 8, !dbg !199
  store i64 0, ptr %tai, align 8, !dbg !199
    #dbg_declare(ptr %tai, !107, !DIExpression(), !200)
  br label %while.cond, !dbg !201

match.next532:                                    ; preds = %match.arm510
  %tag.val640 = call i64 @Option.None(), !dbg !202
  %match.cmp641 = icmp eq i64 %tag527, %tag.val640, !dbg !202
  br i1 %match.cmp641, label %match.arm639, label %match.end528, !dbg !202

while.cond:                                       ; preds = %merge546, %match.arm529
  %tai536 = load i64, ptr %tai, align 8, !dbg !201
  %lt537 = icmp slt i64 %tai536, %call535, !dbg !201
  %lt.i64 = zext i1 %lt537 to i64, !dbg !201
  %cond538 = trunc i64 %lt.i64 to i1, !dbg !201
  br i1 %cond538, label %while.body, label %while.end, !dbg !201

while.body:                                       ; preds = %while.cond
  %tai539 = load i64, ptr %tai, align 8, !dbg !203
  %idx = call i64 @List.__index(i64 %call534, i64 %tai539), !dbg !203
  %ta = alloca i64, align 8, !dbg !203
  store i64 %idx, ptr %ta, align 8, !dbg !203
    #dbg_declare(ptr %ta, !108, !DIExpression(), !204)
  %self540 = load i64, ptr %self, align 8, !dbg !205
  %call541 = call i64 @Checker.resolve_type_arg_name(i64 %self540, i64 %idx), !dbg !205
  %concrete = alloca i64, align 8, !dbg !205
  store i64 %call541, ptr %concrete, align 8, !dbg !205
    #dbg_declare(ptr %concrete, !109, !DIExpression(), !206)
  %streq542 = call i64 @str_eq(i64 %call541, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !205
  %strne.cmp = icmp eq i64 %streq542, 0, !dbg !205
  %strne = zext i1 %strne.cmp to i64, !dbg !205
  %cond543 = trunc i64 %strne to i1, !dbg !205
  br i1 %cond543, label %then544, label %else545, !dbg !205

while.end:                                        ; preds = %while.cond
  %call556 = call i64 @FuncTypeInfo.__field_get_effects(i64 %payload533), !dbg !207
  %callee_effects = alloca i64, align 8, !dbg !207
  store i64 %call556, ptr %callee_effects, align 8, !dbg !207
    #dbg_declare(ptr %callee_effects, !110, !DIExpression(), !208)
  %call557 = call i64 @List.len(i64 %call556), !dbg !209
  %callee_eff_count = alloca i64, align 8, !dbg !209
  store i64 %call557, ptr %callee_eff_count, align 8, !dbg !209
    #dbg_declare(ptr %callee_eff_count, !111, !DIExpression(), !210)
  %ei = alloca i64, align 8, !dbg !211
  store i64 0, ptr %ei, align 8, !dbg !211
    #dbg_declare(ptr %ei, !112, !DIExpression(), !212)
  br label %while.cond558, !dbg !213

then544:                                          ; preds = %while.body
  %self547 = load i64, ptr %self, align 8, !dbg !205
  %xm.ptr548 = inttoptr i64 %payload519 to ptr, !dbg !205
  %fget549 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr548), !dbg !205
  %tai550 = load i64, ptr %tai, align 8, !dbg !205
  %xm.ptr551 = inttoptr i64 %payload315 to ptr, !dbg !205
  %fget552 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr551), !dbg !205
  %call553 = call i64 @Checker.check_call_bounds(i64 %self547, i64 %fget549, i64 %tai550, i64 %call541, i64 %fget552), !dbg !205
  br label %merge546, !dbg !205

else545:                                          ; preds = %while.body
  br label %merge546, !dbg !205

merge546:                                         ; preds = %else545, %then544
  %ifval554 = phi i64 [ %call553, %then544 ], [ 0, %else545 ], !dbg !205
  %tai555 = load i64, ptr %tai, align 8, !dbg !214
  %add = add i64 %tai555, 1, !dbg !214
  store i64 %add, ptr %tai, align 8, !dbg !214
  br label %while.cond, !dbg !214

while.cond558:                                    ; preds = %merge574, %while.end
  %ei561 = load i64, ptr %ei, align 8, !dbg !213
  %lt562 = icmp slt i64 %ei561, %call557, !dbg !213
  %lt.i64563 = zext i1 %lt562 to i64, !dbg !213
  %cond564 = trunc i64 %lt.i64563 to i1, !dbg !213
  br i1 %cond564, label %while.body559, label %while.end560, !dbg !213

while.body559:                                    ; preds = %while.cond558
  %ei565 = load i64, ptr %ei, align 8, !dbg !215
  %idx566 = call i64 @List.__index(i64 %call556, i64 %ei565), !dbg !215
  %eff = alloca i64, align 8, !dbg !215
  store i64 %idx566, ptr %eff, align 8, !dbg !215
    #dbg_declare(ptr %eff, !113, !DIExpression(), !216)
  %self567 = load i64, ptr %self, align 8, !dbg !215
  %call568 = call i64 @Checker.current_fn_has_effect(i64 %self567, i64 %idx566), !dbg !215
  %eq569 = icmp eq i64 %call568, 0, !dbg !215
  %eq.i64570 = zext i1 %eq569 to i64, !dbg !215
  %cond571 = trunc i64 %eq.i64570 to i1, !dbg !215
  br i1 %cond571, label %then572, label %else573, !dbg !215

while.end560:                                     ; preds = %while.cond558
  %self587 = load i64, ptr %self, align 8, !dbg !217
  %xm.ptr588 = inttoptr i64 %payload519 to ptr, !dbg !217
  %fget589 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr588), !dbg !217
  %call590 = call i64 @Checker.is_deprecated(i64 %self587, i64 %fget589), !dbg !217
  %cond591 = trunc i64 %call590 to i1, !dbg !217
  br i1 %cond591, label %then592, label %else593, !dbg !217

then572:                                          ; preds = %while.body559
  %self575 = load i64, ptr %self, align 8, !dbg !215
  %xm.ptr576 = inttoptr i64 %payload315 to ptr, !dbg !215
  %fget577 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr576), !dbg !215
  %xm.ptr578 = inttoptr i64 %payload519 to ptr, !dbg !215
  %fget579 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr578), !dbg !215
  %a.ptr580 = inttoptr i64 %self575 to ptr, !dbg !215
  %a.ptr581 = inttoptr i64 %fget577 to ptr, !dbg !215
  %a.ptr582 = inttoptr i64 %fget579 to ptr, !dbg !215
  %a.ptr583 = inttoptr i64 %idx566 to ptr, !dbg !215
  call void @Checker.emit_effect_error(ptr %a.ptr580, ptr %a.ptr581, ptr %a.ptr582, ptr %a.ptr583), !dbg !215
  br label %merge574, !dbg !215

else573:                                          ; preds = %while.body559
  br label %merge574, !dbg !215

merge574:                                         ; preds = %else573, %then572
  %ifval584 = phi i64 [ 0, %then572 ], [ 0, %else573 ], !dbg !215
  %ei585 = load i64, ptr %ei, align 8, !dbg !217
  %add586 = add i64 %ei585, 1, !dbg !217
  store i64 %add586, ptr %ei, align 8, !dbg !217
  br label %while.cond558, !dbg !217

then592:                                          ; preds = %while.end560
  %self595 = load i64, ptr %self, align 8, !dbg !217
  %xm.ptr596 = inttoptr i64 %payload315 to ptr, !dbg !217
  %fget597 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr596), !dbg !217
  %field598 = call i64 @IdentExpr.__field_get_name(i64 %payload519), !dbg !217
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %field598), !dbg !217
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !217
  %concat599 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !217
  %concat.i64600 = ptrtoint ptr %concat599 to i64, !dbg !217
  %call601 = call i64 @Checker.warning(i64 %self595, i64 %fget597, i64 %concat.i64600), !dbg !217
  br label %merge594, !dbg !217

else593:                                          ; preds = %while.end560
  br label %merge594, !dbg !217

merge594:                                         ; preds = %else593, %then592
  %ifval602 = phi i64 [ %call601, %then592 ], [ 0, %else593 ], !dbg !217
  %self603 = load i64, ptr %self, align 8, !dbg !218
  %xm.ptr604 = inttoptr i64 %self603 to ptr, !dbg !218
  %fget605 = call i64 @Checker.__field_get_foreign_fns(ptr %xm.ptr604), !dbg !218
  %xm.ptr606 = inttoptr i64 %payload519 to ptr, !dbg !218
  %fget607 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr606), !dbg !218
  %call608 = call i64 @Map.get(i64 %fget605, i64 %fget607), !dbg !218
  %is_foreign = alloca i64, align 8, !dbg !218
  store i64 %call608, ptr %is_foreign, align 8, !dbg !218
    #dbg_declare(ptr %is_foreign, !114, !DIExpression(), !219)
  %match.res609 = alloca i64, align 8, !dbg !218
  store i64 0, ptr %match.res609, align 8, !dbg !218
  %tag610 = and i64 %call608, 255, !dbg !218
  %tag.val613 = call i64 @Option.Some(), !dbg !218
  %match.cmp614 = icmp eq i64 %tag610, %tag.val613, !dbg !218
  br i1 %match.cmp614, label %match.arm612, label %match.next615, !dbg !218

match.end611:                                     ; preds = %match.arm635, %match.next615, %merge625
  %match.val638 = load i64, ptr %match.res609, align 8, !dbg !218
  ret i64 %payload533, !dbg !202

match.arm612:                                     ; preds = %merge594
  %payload616 = ashr i64 %call608, 8, !dbg !218
  %self617 = load i64, ptr %self, align 8, !dbg !218
  %xm.ptr618 = inttoptr i64 %self617 to ptr, !dbg !218
  %fget619 = call i64 @Checker.__field_get_in_unsafe_depth(ptr %xm.ptr618), !dbg !218
  %eq620 = icmp eq i64 %fget619, 0, !dbg !218
  %eq.i64621 = zext i1 %eq620 to i64, !dbg !218
  %cond622 = trunc i64 %eq.i64621 to i1, !dbg !218
  br i1 %cond622, label %then623, label %else624, !dbg !218

match.next615:                                    ; preds = %merge594
  %tag.val636 = call i64 @Option.None(), !dbg !218
  %match.cmp637 = icmp eq i64 %tag610, %tag.val636, !dbg !218
  br i1 %match.cmp637, label %match.arm635, label %match.end611, !dbg !218

then623:                                          ; preds = %match.arm612
  %self626 = load i64, ptr %self, align 8, !dbg !218
  %xm.ptr627 = inttoptr i64 %payload315 to ptr, !dbg !218
  %fget628 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr627), !dbg !218
  %xm.ptr629 = inttoptr i64 %payload519 to ptr, !dbg !218
  %fget630 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr629), !dbg !218
  %a.ptr631 = inttoptr i64 %self626 to ptr, !dbg !218
  %a.ptr632 = inttoptr i64 %fget628 to ptr, !dbg !218
  %a.ptr633 = inttoptr i64 %fget630 to ptr, !dbg !218
  call void @Checker.emit_ffi_unsafe_error(ptr %a.ptr631, ptr %a.ptr632, ptr %a.ptr633), !dbg !218
  br label %merge625, !dbg !218

else624:                                          ; preds = %match.arm612
  br label %merge625, !dbg !218

merge625:                                         ; preds = %else624, %then623
  %ifval634 = phi i64 [ 0, %then623 ], [ 0, %else624 ], !dbg !218
  store i64 %ifval634, ptr %match.res609, align 8, !dbg !218
  br label %match.end611, !dbg !218

match.arm635:                                     ; preds = %match.next615
  br label %match.end611, !dbg !218

match.arm639:                                     ; preds = %match.next532
  %call642 = call i64 @mk_void(), !dbg !194
  ret i64 %call642, !dbg !194

match.arm644:                                     ; preds = %match.next516
  %call645 = call i64 @mk_void(), !dbg !180
  ret i64 %call645, !dbg !180

match.arm647:                                     ; preds = %match.next312
  %subj.ptr2654 = inttoptr i64 %v.i64 to ptr, !dbg !180
  %pay.ptr655 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2654, i32 0, i32 1, !dbg !180
  %payload656 = load i64, ptr %pay.ptr655, align 8, !dbg !180
  %self657 = load i64, ptr %self, align 8, !dbg !220
  %xm.ptr658 = inttoptr i64 %payload656 to ptr, !dbg !220
  %fget659 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr658), !dbg !220
  %a.ptr660 = inttoptr i64 %self657 to ptr, !dbg !220
  %a.ptr661 = inttoptr i64 %fget659 to ptr, !dbg !220
  %call662 = call ptr @Checker.check_expr(ptr %a.ptr660, ptr %a.ptr661), !dbg !220
  %r.nat663 = ptrtoint ptr %call662 to i64, !dbg !220
  %xt664 = alloca i64, align 8, !dbg !220
  store i64 %r.nat663, ptr %xt664, align 8, !dbg !220
    #dbg_declare(ptr %xt664, !115, !DIExpression(), !221)
  %call665 = call i64 @mk_void(), !dbg !222
  ret i64 %call665, !dbg !222

match.next653:                                    ; preds = %match.next312
  %ctor.ptr667 = call ptr @Expr.Index(), !dbg !222
  %ctag.ptr668 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr667, i32 0, i32 0, !dbg !222
  %ctag.i8669 = load i8, ptr %ctag.ptr668, align 1, !dbg !222
  %ctag670 = zext i8 %ctag.i8669 to i64, !dbg !222
  %match.cmp671 = icmp eq i64 %tag, %ctag670, !dbg !222
  br i1 %match.cmp671, label %match.arm666, label %match.next672, !dbg !222

match.arm666:                                     ; preds = %match.next653
  %subj.ptr2673 = inttoptr i64 %v.i64 to ptr, !dbg !222
  %pay.ptr674 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2673, i32 0, i32 1, !dbg !222
  %payload675 = load i64, ptr %pay.ptr674, align 8, !dbg !222
  %self676 = load i64, ptr %self, align 8, !dbg !223
  %xm.ptr677 = inttoptr i64 %payload675 to ptr, !dbg !223
  %fget678 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr677), !dbg !223
  %a.ptr679 = inttoptr i64 %self676 to ptr, !dbg !223
  %a.ptr680 = inttoptr i64 %fget678 to ptr, !dbg !223
  %call681 = call ptr @Checker.check_expr(ptr %a.ptr679, ptr %a.ptr680), !dbg !223
  %r.nat682 = ptrtoint ptr %call681 to i64, !dbg !223
  %base_type = alloca i64, align 8, !dbg !223
  store i64 %r.nat682, ptr %base_type, align 8, !dbg !223
    #dbg_declare(ptr %base_type, !116, !DIExpression(), !224)
  %self683 = load i64, ptr %self, align 8, !dbg !225
  %xm.ptr684 = inttoptr i64 %payload675 to ptr, !dbg !225
  %fget685 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr684), !dbg !225
  %a.ptr686 = inttoptr i64 %self683 to ptr, !dbg !225
  %a.ptr687 = inttoptr i64 %fget685 to ptr, !dbg !225
  %call688 = call ptr @Checker.check_expr(ptr %a.ptr686, ptr %a.ptr687), !dbg !225
  %r.nat689 = ptrtoint ptr %call688 to i64, !dbg !225
  %index_type = alloca i64, align 8, !dbg !225
  store i64 %r.nat689, ptr %index_type, align 8, !dbg !225
    #dbg_declare(ptr %index_type, !117, !DIExpression(), !226)
  %self690 = load i64, ptr %self, align 8, !dbg !225
  %call691 = call i64 @Checker.check_index_bounds(i64 %self690, i64 %payload675, i64 %r.nat682, i64 %r.nat689), !dbg !225
  %self692 = load i64, ptr %self, align 8, !dbg !227
  %call693 = call i64 @Checker.element_type(i64 %self692, i64 %r.nat682), !dbg !227
  ret i64 %call693, !dbg !227

match.next672:                                    ; preds = %match.next653
  %ctor.ptr695 = call ptr @Expr.Slice(), !dbg !227
  %ctag.ptr696 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr695, i32 0, i32 0, !dbg !227
  %ctag.i8697 = load i8, ptr %ctag.ptr696, align 1, !dbg !227
  %ctag698 = zext i8 %ctag.i8697 to i64, !dbg !227
  %match.cmp699 = icmp eq i64 %tag, %ctag698, !dbg !227
  br i1 %match.cmp699, label %match.arm694, label %match.next700, !dbg !227

match.arm694:                                     ; preds = %match.next672
  %subj.ptr2701 = inttoptr i64 %v.i64 to ptr, !dbg !227
  %pay.ptr702 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2701, i32 0, i32 1, !dbg !227
  %payload703 = load i64, ptr %pay.ptr702, align 8, !dbg !227
  %self704 = load i64, ptr %self, align 8, !dbg !228
  %xm.ptr705 = inttoptr i64 %payload703 to ptr, !dbg !228
  %fget706 = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr705), !dbg !228
  %a.ptr707 = inttoptr i64 %self704 to ptr, !dbg !228
  %a.ptr708 = inttoptr i64 %fget706 to ptr, !dbg !228
  %call709 = call ptr @Checker.check_expr(ptr %a.ptr707, ptr %a.ptr708), !dbg !228
  %r.nat710 = ptrtoint ptr %call709 to i64, !dbg !228
  %base_type711 = alloca i64, align 8, !dbg !228
  store i64 %r.nat710, ptr %base_type711, align 8, !dbg !228
    #dbg_declare(ptr %base_type711, !118, !DIExpression(), !229)
  %low_type = alloca i64, align 8, !dbg !230
  %call712 = call i64 @mk_void(), !dbg !230
  store i64 %call712, ptr %low_type, align 8, !dbg !230
    #dbg_declare(ptr %low_type, !119, !DIExpression(), !231)
  %high_type = alloca i64, align 8, !dbg !232
  %call713 = call i64 @mk_void(), !dbg !232
  store i64 %call713, ptr %high_type, align 8, !dbg !232
    #dbg_declare(ptr %high_type, !120, !DIExpression(), !233)
  %xm.ptr714 = inttoptr i64 %payload703 to ptr, !dbg !232
  %fget715 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr714), !dbg !232
  %match.res716 = alloca i64, align 8, !dbg !232
  store i64 0, ptr %match.res716, align 8, !dbg !232
  %tag717 = and i64 %fget715, 255, !dbg !232
  %tag.val720 = call i64 @Option.Some(), !dbg !232
  %match.cmp721 = icmp eq i64 %tag717, %tag.val720, !dbg !232
  br i1 %match.cmp721, label %match.arm719, label %match.next722, !dbg !232

match.next700:                                    ; preds = %match.next672
  %ctor.ptr757 = call ptr @Expr.Propagate(), !dbg !234
  %ctag.ptr758 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr757, i32 0, i32 0, !dbg !234
  %ctag.i8759 = load i8, ptr %ctag.ptr758, align 1, !dbg !234
  %ctag760 = zext i8 %ctag.i8759 to i64, !dbg !234
  %match.cmp761 = icmp eq i64 %tag, %ctag760, !dbg !234
  br i1 %match.cmp761, label %match.arm756, label %match.next762, !dbg !234

match.end718:                                     ; preds = %match.arm729, %match.next722, %match.arm719
  %match.val732 = load i64, ptr %match.res716, align 8, !dbg !235
  %xm.ptr733 = inttoptr i64 %payload703 to ptr, !dbg !235
  %fget734 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr733), !dbg !235
  %match.res735 = alloca i64, align 8, !dbg !235
  store i64 0, ptr %match.res735, align 8, !dbg !235
  %tag736 = and i64 %fget734, 255, !dbg !235
  %tag.val739 = call i64 @Option.Some(), !dbg !235
  %match.cmp740 = icmp eq i64 %tag736, %tag.val739, !dbg !235
  br i1 %match.cmp740, label %match.arm738, label %match.next741, !dbg !235

match.arm719:                                     ; preds = %match.arm694
  %payload723 = ashr i64 %fget715, 8, !dbg !232
  %self724 = load i64, ptr %self, align 8, !dbg !235
  %a.ptr725 = inttoptr i64 %self724 to ptr, !dbg !235
  %a.ptr726 = inttoptr i64 %payload723 to ptr, !dbg !235
  %call727 = call ptr @Checker.check_expr(ptr %a.ptr725, ptr %a.ptr726), !dbg !235
  %r.nat728 = ptrtoint ptr %call727 to i64, !dbg !235
  store i64 %r.nat728, ptr %low_type, align 8, !dbg !235
  store i64 %r.nat728, ptr %match.res716, align 8, !dbg !235
  br label %match.end718, !dbg !235

match.next722:                                    ; preds = %match.arm694
  %tag.val730 = call i64 @Option.None(), !dbg !235
  %match.cmp731 = icmp eq i64 %tag717, %tag.val730, !dbg !235
  br i1 %match.cmp731, label %match.arm729, label %match.end718, !dbg !235

match.arm729:                                     ; preds = %match.next722
  br label %match.end718, !dbg !235

match.end737:                                     ; preds = %match.arm748, %match.next741, %match.arm738
  %match.val751 = load i64, ptr %match.res735, align 8, !dbg !236
  %self752 = load i64, ptr %self, align 8, !dbg !236
  %low_type753 = load i64, ptr %low_type, align 8, !dbg !236
  %high_type754 = load i64, ptr %high_type, align 8, !dbg !236
  %call755 = call i64 @Checker.check_slice_bounds(i64 %self752, i64 %payload703, i64 %r.nat710, i64 %low_type753, i64 %high_type754), !dbg !236
  ret i64 %r.nat710, !dbg !234

match.arm738:                                     ; preds = %match.end718
  %payload742 = ashr i64 %fget734, 8, !dbg !235
  %self743 = load i64, ptr %self, align 8, !dbg !236
  %a.ptr744 = inttoptr i64 %self743 to ptr, !dbg !236
  %a.ptr745 = inttoptr i64 %payload742 to ptr, !dbg !236
  %call746 = call ptr @Checker.check_expr(ptr %a.ptr744, ptr %a.ptr745), !dbg !236
  %r.nat747 = ptrtoint ptr %call746 to i64, !dbg !236
  store i64 %r.nat747, ptr %high_type, align 8, !dbg !236
  store i64 %r.nat747, ptr %match.res735, align 8, !dbg !236
  br label %match.end737, !dbg !236

match.next741:                                    ; preds = %match.end718
  %tag.val749 = call i64 @Option.None(), !dbg !236
  %match.cmp750 = icmp eq i64 %tag736, %tag.val749, !dbg !236
  br i1 %match.cmp750, label %match.arm748, label %match.end737, !dbg !236

match.arm748:                                     ; preds = %match.next741
  br label %match.end737, !dbg !236

match.arm756:                                     ; preds = %match.next700
  %subj.ptr2763 = inttoptr i64 %v.i64 to ptr, !dbg !234
  %pay.ptr764 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2763, i32 0, i32 1, !dbg !234
  %payload765 = load i64, ptr %pay.ptr764, align 8, !dbg !234
  %self766 = load i64, ptr %self, align 8, !dbg !234
  %xm.ptr767 = inttoptr i64 %payload765 to ptr, !dbg !234
  %fget768 = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr767), !dbg !234
  %a.ptr769 = inttoptr i64 %self766 to ptr, !dbg !234
  %a.ptr770 = inttoptr i64 %fget768 to ptr, !dbg !234
  %call771 = call ptr @Checker.check_expr(ptr %a.ptr769, ptr %a.ptr770), !dbg !234
  %r.nat772 = ptrtoint ptr %call771 to i64, !dbg !234
  %call773 = call i64 @mk_void(), !dbg !237
  ret i64 %call773, !dbg !237

match.next762:                                    ; preds = %match.next700
  %ctor.ptr775 = call ptr @Expr.Fallback(), !dbg !237
  %ctag.ptr776 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr775, i32 0, i32 0, !dbg !237
  %ctag.i8777 = load i8, ptr %ctag.ptr776, align 1, !dbg !237
  %ctag778 = zext i8 %ctag.i8777 to i64, !dbg !237
  %match.cmp779 = icmp eq i64 %tag, %ctag778, !dbg !237
  br i1 %match.cmp779, label %match.arm774, label %match.next780, !dbg !237

match.arm774:                                     ; preds = %match.next762
  %subj.ptr2781 = inttoptr i64 %v.i64 to ptr, !dbg !237
  %pay.ptr782 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2781, i32 0, i32 1, !dbg !237
  %payload783 = load i64, ptr %pay.ptr782, align 8, !dbg !237
  %self784 = load i64, ptr %self, align 8, !dbg !238
  %xm.ptr785 = inttoptr i64 %payload783 to ptr, !dbg !238
  %fget786 = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr785), !dbg !238
  %a.ptr787 = inttoptr i64 %self784 to ptr, !dbg !238
  %a.ptr788 = inttoptr i64 %fget786 to ptr, !dbg !238
  %call789 = call ptr @Checker.check_expr(ptr %a.ptr787, ptr %a.ptr788), !dbg !238
  %r.nat790 = ptrtoint ptr %call789 to i64, !dbg !238
  %left = alloca i64, align 8, !dbg !238
  store i64 %r.nat790, ptr %left, align 8, !dbg !238
    #dbg_declare(ptr %left, !121, !DIExpression(), !239)
  %self791 = load i64, ptr %self, align 8, !dbg !238
  %xm.ptr792 = inttoptr i64 %payload783 to ptr, !dbg !238
  %fget793 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr792), !dbg !238
  %a.ptr794 = inttoptr i64 %self791 to ptr, !dbg !238
  %a.ptr795 = inttoptr i64 %fget793 to ptr, !dbg !238
  %call796 = call ptr @Checker.check_expr(ptr %a.ptr794, ptr %a.ptr795), !dbg !238
  %r.nat797 = ptrtoint ptr %call796 to i64, !dbg !238
  ret i64 %r.nat790, !dbg !240

match.next780:                                    ; preds = %match.next762
  %ctor.ptr799 = call ptr @Expr.StructLiteral(), !dbg !240
  %ctag.ptr800 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr799, i32 0, i32 0, !dbg !240
  %ctag.i8801 = load i8, ptr %ctag.ptr800, align 1, !dbg !240
  %ctag802 = zext i8 %ctag.i8801 to i64, !dbg !240
  %match.cmp803 = icmp eq i64 %tag, %ctag802, !dbg !240
  br i1 %match.cmp803, label %match.arm798, label %match.next804, !dbg !240

match.arm798:                                     ; preds = %match.next780
  %subj.ptr2805 = inttoptr i64 %v.i64 to ptr, !dbg !240
  %pay.ptr806 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2805, i32 0, i32 1, !dbg !240
  %payload807 = load i64, ptr %pay.ptr806, align 8, !dbg !240
  %self808 = load i64, ptr %self, align 8, !dbg !241
  %xm.ptr809 = inttoptr i64 %self808 to ptr, !dbg !241
  %fget810 = call i64 @Checker.__field_get_types(ptr %xm.ptr809), !dbg !241
  %xm.ptr811 = inttoptr i64 %payload807 to ptr, !dbg !241
  %fget812 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr811), !dbg !241
  %call813 = call i64 @Map.get(i64 %fget810, i64 %fget812), !dbg !241
  %found814 = alloca i64, align 8, !dbg !241
  store i64 %call813, ptr %found814, align 8, !dbg !241
    #dbg_declare(ptr %found814, !122, !DIExpression(), !242)
  %match.res815 = alloca i64, align 8, !dbg !241
  store i64 0, ptr %match.res815, align 8, !dbg !241
  %tag816 = and i64 %call813, 255, !dbg !241
  %tag.val819 = call i64 @Option.Some(), !dbg !241
  %match.cmp820 = icmp eq i64 %tag816, %tag.val819, !dbg !241
  br i1 %match.cmp820, label %match.arm818, label %match.next821, !dbg !241

match.next804:                                    ; preds = %match.next780
  %ctor.ptr829 = call ptr @Expr.ArrayLiteral(), !dbg !243
  %ctag.ptr830 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr829, i32 0, i32 0, !dbg !243
  %ctag.i8831 = load i8, ptr %ctag.ptr830, align 1, !dbg !243
  %ctag832 = zext i8 %ctag.i8831 to i64, !dbg !243
  %match.cmp833 = icmp eq i64 %tag, %ctag832, !dbg !243
  br i1 %match.cmp833, label %match.arm828, label %match.next834, !dbg !243

match.end817:                                     ; preds = %match.next821
  %match.val827 = load i64, ptr %match.res815, align 8, !dbg !243
  store i64 %match.val827, ptr %match.res, align 8, !dbg !243
  br label %match.end, !dbg !243

match.arm818:                                     ; preds = %match.arm798
  %payload822 = ashr i64 %call813, 8, !dbg !241
  ret i64 %payload822, !dbg !244

match.next821:                                    ; preds = %match.arm798
  %tag.val824 = call i64 @Option.None(), !dbg !244
  %match.cmp825 = icmp eq i64 %tag816, %tag.val824, !dbg !244
  br i1 %match.cmp825, label %match.arm823, label %match.end817, !dbg !244

match.arm823:                                     ; preds = %match.next821
  %call826 = call i64 @mk_error(), !dbg !243
  ret i64 %call826, !dbg !243

match.arm828:                                     ; preds = %match.next804
  %subj.ptr2835 = inttoptr i64 %v.i64 to ptr, !dbg !243
  %pay.ptr836 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2835, i32 0, i32 1, !dbg !243
  %payload837 = load i64, ptr %pay.ptr836, align 8, !dbg !243
  %call838 = call i64 @mk_void(), !dbg !245
  ret i64 %call838, !dbg !245

match.next834:                                    ; preds = %match.next804
  %ctor.ptr840 = call ptr @Expr.If(), !dbg !245
  %ctag.ptr841 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr840, i32 0, i32 0, !dbg !245
  %ctag.i8842 = load i8, ptr %ctag.ptr841, align 1, !dbg !245
  %ctag843 = zext i8 %ctag.i8842 to i64, !dbg !245
  %match.cmp844 = icmp eq i64 %tag, %ctag843, !dbg !245
  br i1 %match.cmp844, label %match.arm839, label %match.next845, !dbg !245

match.arm839:                                     ; preds = %match.next834
  %subj.ptr2846 = inttoptr i64 %v.i64 to ptr, !dbg !245
  %pay.ptr847 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2846, i32 0, i32 1, !dbg !245
  %payload848 = load i64, ptr %pay.ptr847, align 8, !dbg !245
  %self849 = load i64, ptr %self, align 8, !dbg !245
  %xm.ptr850 = inttoptr i64 %self849 to ptr, !dbg !245
  %fget851 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr850), !dbg !245
  %and.l852 = trunc i64 %fget851 to i1, !dbg !245
  br i1 %and.l852, label %and.rhs853, label %and.merge854, !dbg !245

match.next845:                                    ; preds = %match.next834
  %ctor.ptr918 = call ptr @Expr.Match(), !dbg !246
  %ctag.ptr919 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr918, i32 0, i32 0, !dbg !246
  %ctag.i8920 = load i8, ptr %ctag.ptr919, align 1, !dbg !246
  %ctag921 = zext i8 %ctag.i8920 to i64, !dbg !246
  %match.cmp922 = icmp eq i64 %tag, %ctag921, !dbg !246
  br i1 %match.cmp922, label %match.arm917, label %match.next923, !dbg !246

and.rhs853:                                       ; preds = %match.arm839
  %self855 = load i64, ptr %self, align 8, !dbg !245
  %xm.ptr856 = inttoptr i64 %self855 to ptr, !dbg !245
  %fget857 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr856), !dbg !245
  %eq858 = icmp eq i64 %fget857, 0, !dbg !245
  %eq.i64859 = zext i1 %eq858 to i64, !dbg !245
  %and.r860 = trunc i64 %eq.i64859 to i1, !dbg !245
  br label %and.merge854, !dbg !245

and.merge854:                                     ; preds = %and.rhs853, %match.arm839
  %and861 = phi i64 [ 0, %match.arm839 ], [ %eq.i64859, %and.rhs853 ], !dbg !245
  %cond862 = trunc i64 %and861 to i1, !dbg !245
  br i1 %cond862, label %then863, label %else864, !dbg !245

then863:                                          ; preds = %and.merge854
  %self866 = load i64, ptr %self, align 8, !dbg !245
  %xm.ptr867 = inttoptr i64 %payload848 to ptr, !dbg !245
  %fget868 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr867), !dbg !245
  %call869 = call i64 @Checker.error(i64 %self866, i64 %fget868, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !245
  br label %merge865, !dbg !245

else864:                                          ; preds = %and.merge854
  br label %merge865, !dbg !245

merge865:                                         ; preds = %else864, %then863
  %ifval870 = phi i64 [ %call869, %then863 ], [ 0, %else864 ], !dbg !245
  %self871 = load i64, ptr %self, align 8, !dbg !247
  %xm.ptr872 = inttoptr i64 %payload848 to ptr, !dbg !247
  %fget873 = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr872), !dbg !247
  %a.ptr874 = inttoptr i64 %self871 to ptr, !dbg !247
  %a.ptr875 = inttoptr i64 %fget873 to ptr, !dbg !247
  %call876 = call ptr @Checker.check_expr(ptr %a.ptr874, ptr %a.ptr875), !dbg !247
  %r.nat877 = ptrtoint ptr %call876 to i64, !dbg !247
  %cond_type = alloca i64, align 8, !dbg !247
  store i64 %r.nat877, ptr %cond_type, align 8, !dbg !247
    #dbg_declare(ptr %cond_type, !123, !DIExpression(), !248)
  %call878 = call i64 @mk_bool(), !dbg !249
  %bool_t879 = alloca i64, align 8, !dbg !249
  store i64 %call878, ptr %bool_t879, align 8, !dbg !249
    #dbg_declare(ptr %bool_t879, !124, !DIExpression(), !250)
  %call880 = call i64 @compatible(i64 %r.nat877, i64 %call878), !dbg !249
  %not.cmp881 = icmp eq i64 %call880, 0, !dbg !249
  %not882 = zext i1 %not.cmp881 to i64, !dbg !249
  %cond883 = trunc i64 %not882 to i1, !dbg !249
  br i1 %cond883, label %then884, label %else885, !dbg !249

then884:                                          ; preds = %merge865
  %self887 = load i64, ptr %self, align 8, !dbg !249
  %xm.ptr888 = inttoptr i64 %payload848 to ptr, !dbg !249
  %fget889 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr888), !dbg !249
  %call890 = call i64 @Checker.error(i64 %self887, i64 %fget889, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !249
  br label %merge886, !dbg !249

else885:                                          ; preds = %merge865
  br label %merge886, !dbg !249

merge886:                                         ; preds = %else885, %then884
  %ifval891 = phi i64 [ %call890, %then884 ], [ 0, %else885 ], !dbg !249
  %self892 = load i64, ptr %self, align 8, !dbg !249
  %xm.ptr893 = inttoptr i64 %payload848 to ptr, !dbg !249
  %fget894 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr893), !dbg !249
  %a.ptr895 = inttoptr i64 %self892 to ptr, !dbg !249
  %a.ptr896 = inttoptr i64 %fget894 to ptr, !dbg !249
  call void @Checker.check_expr_block(ptr %a.ptr895, ptr %a.ptr896), !dbg !249
  %xm.ptr897 = inttoptr i64 %payload848 to ptr, !dbg !249
  %fget898 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr897), !dbg !249
  %match.res899 = alloca i64, align 8, !dbg !249
  store i64 0, ptr %match.res899, align 8, !dbg !249
  %tag900 = and i64 %fget898, 255, !dbg !249
  %tag.val903 = call i64 @Option.Some(), !dbg !249
  %match.cmp904 = icmp eq i64 %tag900, %tag.val903, !dbg !249
  br i1 %match.cmp904, label %match.arm902, label %match.next905, !dbg !249

match.end901:                                     ; preds = %match.arm912, %match.next905, %match.arm902
  %match.val915 = load i64, ptr %match.res899, align 8, !dbg !249
  %call916 = call i64 @mk_void(), !dbg !246
  ret i64 %call916, !dbg !246

match.arm902:                                     ; preds = %merge886
  %payload906 = ashr i64 %fget898, 8, !dbg !249
  %self907 = load i64, ptr %self, align 8, !dbg !249
  %a.ptr908 = inttoptr i64 %self907 to ptr, !dbg !249
  %a.ptr909 = inttoptr i64 %payload906 to ptr, !dbg !249
  %call910 = call ptr @Checker.check_expr(ptr %a.ptr908, ptr %a.ptr909), !dbg !249
  %r.nat911 = ptrtoint ptr %call910 to i64, !dbg !249
  store i64 %r.nat911, ptr %match.res899, align 8, !dbg !249
  br label %match.end901, !dbg !249

match.next905:                                    ; preds = %merge886
  %tag.val913 = call i64 @Option.None(), !dbg !249
  %match.cmp914 = icmp eq i64 %tag900, %tag.val913, !dbg !249
  br i1 %match.cmp914, label %match.arm912, label %match.end901, !dbg !249

match.arm912:                                     ; preds = %match.next905
  br label %match.end901, !dbg !249

match.arm917:                                     ; preds = %match.next845
  %subj.ptr2924 = inttoptr i64 %v.i64 to ptr, !dbg !246
  %pay.ptr925 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2924, i32 0, i32 1, !dbg !246
  %payload926 = load i64, ptr %pay.ptr925, align 8, !dbg !246
  %self927 = load i64, ptr %self, align 8, !dbg !246
  %xm.ptr928 = inttoptr i64 %self927 to ptr, !dbg !246
  %fget929 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr928), !dbg !246
  %and.l930 = trunc i64 %fget929 to i1, !dbg !246
  br i1 %and.l930, label %and.rhs931, label %and.merge932, !dbg !246

match.next923:                                    ; preds = %match.next845
  %ctor.ptr1122 = call ptr @Expr.Block(), !dbg !251
  %ctag.ptr1123 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1122, i32 0, i32 0, !dbg !251
  %ctag.i81124 = load i8, ptr %ctag.ptr1123, align 1, !dbg !251
  %ctag1125 = zext i8 %ctag.i81124 to i64, !dbg !251
  %match.cmp1126 = icmp eq i64 %tag, %ctag1125, !dbg !251
  br i1 %match.cmp1126, label %match.arm1121, label %match.next1127, !dbg !251

and.rhs931:                                       ; preds = %match.arm917
  %self933 = load i64, ptr %self, align 8, !dbg !246
  %xm.ptr934 = inttoptr i64 %self933 to ptr, !dbg !246
  %fget935 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr934), !dbg !246
  %eq936 = icmp eq i64 %fget935, 0, !dbg !246
  %eq.i64937 = zext i1 %eq936 to i64, !dbg !246
  %and.r938 = trunc i64 %eq.i64937 to i1, !dbg !246
  br label %and.merge932, !dbg !246

and.merge932:                                     ; preds = %and.rhs931, %match.arm917
  %and939 = phi i64 [ 0, %match.arm917 ], [ %eq.i64937, %and.rhs931 ], !dbg !246
  %cond940 = trunc i64 %and939 to i1, !dbg !246
  br i1 %cond940, label %then941, label %else942, !dbg !246

then941:                                          ; preds = %and.merge932
  %self944 = load i64, ptr %self, align 8, !dbg !246
  %xm.ptr945 = inttoptr i64 %payload926 to ptr, !dbg !246
  %fget946 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr945), !dbg !246
  %call947 = call i64 @Checker.error(i64 %self944, i64 %fget946, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !246
  br label %merge943, !dbg !246

else942:                                          ; preds = %and.merge932
  br label %merge943, !dbg !246

merge943:                                         ; preds = %else942, %then941
  %ifval948 = phi i64 [ %call947, %then941 ], [ 0, %else942 ], !dbg !246
  %self949 = load i64, ptr %self, align 8, !dbg !252
  %xm.ptr950 = inttoptr i64 %payload926 to ptr, !dbg !252
  %fget951 = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr950), !dbg !252
  %a.ptr952 = inttoptr i64 %self949 to ptr, !dbg !252
  %a.ptr953 = inttoptr i64 %fget951 to ptr, !dbg !252
  %call954 = call ptr @Checker.check_expr(ptr %a.ptr952, ptr %a.ptr953), !dbg !252
  %r.nat955 = ptrtoint ptr %call954 to i64, !dbg !252
  %subject_type = alloca i64, align 8, !dbg !252
  store i64 %r.nat955, ptr %subject_type, align 8, !dbg !252
    #dbg_declare(ptr %subject_type, !125, !DIExpression(), !253)
  %has_wildcard = alloca i64, align 8, !dbg !254
  store i64 0, ptr %has_wildcard, align 8, !dbg !254
    #dbg_declare(ptr %has_wildcard, !126, !DIExpression(), !255)
  %has_true = alloca i64, align 8, !dbg !256
  store i64 0, ptr %has_true, align 8, !dbg !256
    #dbg_declare(ptr %has_true, !127, !DIExpression(), !257)
  %has_false = alloca i64, align 8, !dbg !258
  store i64 0, ptr %has_false, align 8, !dbg !258
    #dbg_declare(ptr %has_false, !128, !DIExpression(), !259)
  %covered = alloca i64, align 8, !dbg !260
  %call956 = call i64 @List.new(), !dbg !260
  store i64 %call956, ptr %covered, align 8, !dbg !260
    #dbg_declare(ptr %covered, !129, !DIExpression(), !261)
  %xm.ptr957 = inttoptr i64 %payload926 to ptr, !dbg !262
  %fget958 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr957), !dbg !262
  %len = call i64 @List.len(i64 %fget958), !dbg !262
  %__iter_i = alloca i64, align 8, !dbg !262
  %arm = alloca i64, align 8, !dbg !262
  store i64 0, ptr %__iter_i, align 8, !dbg !262
  br label %iter.cond, !dbg !262

iter.cond:                                        ; preds = %iter.inc, %merge943
  %i = load i64, ptr %__iter_i, align 8, !dbg !262
  %cmp = icmp slt i64 %i, %len, !dbg !262
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !262

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !262
  %elem = call i64 @List.__index(i64 %fget958, i64 %i.cur), !dbg !262
  store i64 %elem, ptr %arm, align 8, !dbg !262
  %arm959 = load i64, ptr %arm, align 8, !dbg !263
  %call960 = call i64 @MatchArm.__field_get_pattern(i64 %arm959), !dbg !263
  %pat = alloca i64, align 8, !dbg !263
  store i64 %call960, ptr %pat, align 8, !dbg !263
    #dbg_declare(ptr %pat, !130, !DIExpression(), !264)
  %has_binding = alloca i64, align 8, !dbg !265
  store i64 0, ptr %has_binding, align 8, !dbg !265
    #dbg_declare(ptr %has_binding, !131, !DIExpression(), !266)
  %match.res961 = alloca i64, align 8, !dbg !265
  store i64 0, ptr %match.res961, align 8, !dbg !265
  %is.null962 = icmp eq i64 %call960, 0, !dbg !265
  br i1 %is.null962, label %tag.null964, label %tag.gep963, !dbg !265

iter.inc:                                         ; preds = %merge1092
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !267
  %i.next = add i64 %i.inc, 1, !dbg !267
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !267
  br label %iter.cond, !dbg !267

iter.end:                                         ; preds = %iter.cond
  %has_wildcard1101 = load i64, ptr %has_wildcard, align 8, !dbg !267
  %eq1102 = icmp eq i64 %has_wildcard1101, 0, !dbg !267
  %eq.i641103 = zext i1 %eq1102 to i64, !dbg !267
  %cond1104 = trunc i64 %eq.i641103 to i1, !dbg !267
  br i1 %cond1104, label %then1105, label %else1106, !dbg !267

tag.gep963:                                       ; preds = %iter.body
  %subj.ptr966 = inttoptr i64 %call960 to ptr, !dbg !265
  %tag.ptr967 = getelementptr inbounds nuw %Expr, ptr %subj.ptr966, i32 0, i32 0, !dbg !265
  %tag.i8968 = load i8, ptr %tag.ptr967, align 1, !dbg !265
  %tag.ext969 = zext i8 %tag.i8968 to i64, !dbg !265
  br label %tag.done965, !dbg !265

tag.null964:                                      ; preds = %iter.body
  %tag.mask970 = and i64 %call960, 255, !dbg !265
  br label %tag.done965, !dbg !265

tag.done965:                                      ; preds = %tag.null964, %tag.gep963
  %tag971 = phi i64 [ %tag.ext969, %tag.gep963 ], [ %tag.mask970, %tag.null964 ], !dbg !265
  %ctor.ptr974 = call ptr @Expr.Ident(), !dbg !265
  %ctag.ptr975 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr974, i32 0, i32 0, !dbg !265
  %ctag.i8976 = load i8, ptr %ctag.ptr975, align 1, !dbg !265
  %ctag977 = zext i8 %ctag.i8976 to i64, !dbg !265
  %match.cmp978 = icmp eq i64 %tag971, %ctag977, !dbg !265
  br i1 %match.cmp978, label %match.arm973, label %match.next979, !dbg !265

match.end972:                                     ; preds = %match.arm1084, %match.end1053, %match.arm1016, %merge1014, %merge989
  %match.val1085 = load i64, ptr %match.res961, align 8, !dbg !268
  %has_binding1086 = load i64, ptr %has_binding, align 8, !dbg !268
  %eq1087 = icmp eq i64 %has_binding1086, 0, !dbg !268
  %eq.i641088 = zext i1 %eq1087 to i64, !dbg !268
  %cond1089 = trunc i64 %eq.i641088 to i1, !dbg !268
  br i1 %cond1089, label %then1090, label %else1091, !dbg !268

match.arm973:                                     ; preds = %tag.done965
  %subj.ptr2980 = inttoptr i64 %call960 to ptr, !dbg !265
  %pay.ptr981 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2980, i32 0, i32 1, !dbg !265
  %payload982 = load i64, ptr %pay.ptr981, align 8, !dbg !265
  %xm.ptr983 = inttoptr i64 %payload982 to ptr, !dbg !265
  %fget984 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr983), !dbg !265
  %call985 = call i64 @str_eq(i64 %fget984, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !265
  %cond986 = trunc i64 %call985 to i1, !dbg !265
  br i1 %cond986, label %then987, label %else988, !dbg !265

match.next979:                                    ; preds = %tag.done965
  %ctor.ptr992 = call ptr @Expr.BoolLit(), !dbg !269
  %ctag.ptr993 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr992, i32 0, i32 0, !dbg !269
  %ctag.i8994 = load i8, ptr %ctag.ptr993, align 1, !dbg !269
  %ctag995 = zext i8 %ctag.i8994 to i64, !dbg !269
  %match.cmp996 = icmp eq i64 %tag971, %ctag995, !dbg !269
  br i1 %match.cmp996, label %match.arm991, label %match.next997, !dbg !269

then987:                                          ; preds = %match.arm973
  store i64 1, ptr %has_wildcard, align 8, !dbg !269
  br label %merge989, !dbg !269

else988:                                          ; preds = %match.arm973
  br label %merge989, !dbg !269

merge989:                                         ; preds = %else988, %then987
  %ifval990 = phi i64 [ 1, %then987 ], [ 0, %else988 ], !dbg !269
  store i64 %ifval990, ptr %match.res961, align 8, !dbg !269
  br label %match.end972, !dbg !269

match.arm991:                                     ; preds = %match.next979
  %subj.ptr2998 = inttoptr i64 %call960 to ptr, !dbg !269
  %pay.ptr999 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2998, i32 0, i32 1, !dbg !269
  %payload1000 = load i64, ptr %pay.ptr999, align 8, !dbg !269
  %call1001 = call i64 @BoolLitExpr.__field_get_value(i64 %payload1000), !dbg !270
  %bval = alloca i64, align 8, !dbg !270
  store i64 %call1001, ptr %bval, align 8, !dbg !270
    #dbg_declare(ptr %bval, !132, !DIExpression(), !271)
  %eq1002 = icmp eq i64 %call1001, 1, !dbg !270
  %eq.i641003 = zext i1 %eq1002 to i64, !dbg !270
  %cond1004 = trunc i64 %eq.i641003 to i1, !dbg !270
  br i1 %cond1004, label %then1005, label %else1006, !dbg !270

match.next997:                                    ; preds = %match.next979
  %ctor.ptr1017 = call ptr @Expr.Field(), !dbg !272
  %ctag.ptr1018 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1017, i32 0, i32 0, !dbg !272
  %ctag.i81019 = load i8, ptr %ctag.ptr1018, align 1, !dbg !272
  %ctag1020 = zext i8 %ctag.i81019 to i64, !dbg !272
  %match.cmp1021 = icmp eq i64 %tag971, %ctag1020, !dbg !272
  br i1 %match.cmp1021, label %match.arm1016, label %match.next1022, !dbg !272

then1005:                                         ; preds = %match.arm991
  store i64 1, ptr %has_true, align 8, !dbg !273
  br label %merge1007, !dbg !273

else1006:                                         ; preds = %match.arm991
  br label %merge1007, !dbg !273

merge1007:                                        ; preds = %else1006, %then1005
  %ifval1008 = phi i64 [ 1, %then1005 ], [ 0, %else1006 ], !dbg !273
  %eq1009 = icmp eq i64 %call1001, 0, !dbg !273
  %eq.i641010 = zext i1 %eq1009 to i64, !dbg !273
  %cond1011 = trunc i64 %eq.i641010 to i1, !dbg !273
  br i1 %cond1011, label %then1012, label %else1013, !dbg !273

then1012:                                         ; preds = %merge1007
  store i64 1, ptr %has_false, align 8, !dbg !272
  br label %merge1014, !dbg !272

else1013:                                         ; preds = %merge1007
  br label %merge1014, !dbg !272

merge1014:                                        ; preds = %else1013, %then1012
  %ifval1015 = phi i64 [ 1, %then1012 ], [ 0, %else1013 ], !dbg !272
  store i64 %ifval1015, ptr %match.res961, align 8, !dbg !272
  br label %match.end972, !dbg !272

match.arm1016:                                    ; preds = %match.next997
  %subj.ptr21023 = inttoptr i64 %call960 to ptr, !dbg !272
  %pay.ptr1024 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21023, i32 0, i32 1, !dbg !272
  %payload1025 = load i64, ptr %pay.ptr1024, align 8, !dbg !272
  %covered1026 = load i64, ptr %covered, align 8, !dbg !272
  %xm.ptr1027 = inttoptr i64 %payload1025 to ptr, !dbg !272
  %fget1028 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr1027), !dbg !272
  %call1029 = call i64 @List.push(i64 %covered1026, i64 %fget1028), !dbg !272
  store i64 %call1029, ptr %match.res961, align 8, !dbg !272
  br label %match.end972, !dbg !272

match.next1022:                                   ; preds = %match.next997
  %ctor.ptr1031 = call ptr @Expr.Call(), !dbg !272
  %ctag.ptr1032 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1031, i32 0, i32 0, !dbg !272
  %ctag.i81033 = load i8, ptr %ctag.ptr1032, align 1, !dbg !272
  %ctag1034 = zext i8 %ctag.i81033 to i64, !dbg !272
  %match.cmp1035 = icmp eq i64 %tag971, %ctag1034, !dbg !272
  br i1 %match.cmp1035, label %match.arm1030, label %match.next1036, !dbg !272

match.arm1030:                                    ; preds = %match.next1022
  %subj.ptr21037 = inttoptr i64 %call960 to ptr, !dbg !272
  %pay.ptr1038 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21037, i32 0, i32 1, !dbg !272
  %payload1039 = load i64, ptr %pay.ptr1038, align 8, !dbg !272
  store i64 1, ptr %has_binding, align 8, !dbg !268
  %xm.ptr1040 = inttoptr i64 %payload1039 to ptr, !dbg !268
  %fget1041 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr1040), !dbg !268
  %match.res1042 = alloca i64, align 8, !dbg !268
  store i64 0, ptr %match.res1042, align 8, !dbg !268
  %is.null1043 = icmp eq i64 %fget1041, 0, !dbg !268
  br i1 %is.null1043, label %tag.null1045, label %tag.gep1044, !dbg !268

match.next1036:                                   ; preds = %match.next1022
  br label %match.arm1084, !dbg !268

tag.gep1044:                                      ; preds = %match.arm1030
  %subj.ptr1047 = inttoptr i64 %fget1041 to ptr, !dbg !268
  %tag.ptr1048 = getelementptr inbounds nuw %Expr, ptr %subj.ptr1047, i32 0, i32 0, !dbg !268
  %tag.i81049 = load i8, ptr %tag.ptr1048, align 1, !dbg !268
  %tag.ext1050 = zext i8 %tag.i81049 to i64, !dbg !268
  br label %tag.done1046, !dbg !268

tag.null1045:                                     ; preds = %match.arm1030
  %tag.mask1051 = and i64 %fget1041, 255, !dbg !268
  br label %tag.done1046, !dbg !268

tag.done1046:                                     ; preds = %tag.null1045, %tag.gep1044
  %tag1052 = phi i64 [ %tag.ext1050, %tag.gep1044 ], [ %tag.mask1051, %tag.null1045 ], !dbg !268
  %ctor.ptr1055 = call ptr @Expr.Field(), !dbg !268
  %ctag.ptr1056 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1055, i32 0, i32 0, !dbg !268
  %ctag.i81057 = load i8, ptr %ctag.ptr1056, align 1, !dbg !268
  %ctag1058 = zext i8 %ctag.i81057 to i64, !dbg !268
  %match.cmp1059 = icmp eq i64 %tag1052, %ctag1058, !dbg !268
  br i1 %match.cmp1059, label %match.arm1054, label %match.next1060, !dbg !268

match.end1053:                                    ; preds = %match.arm1082, %match.arm1068, %match.arm1054
  %match.val1083 = load i64, ptr %match.res1042, align 8, !dbg !268
  store i64 %match.val1083, ptr %match.res961, align 8, !dbg !268
  br label %match.end972, !dbg !268

match.arm1054:                                    ; preds = %tag.done1046
  %subj.ptr21061 = inttoptr i64 %fget1041 to ptr, !dbg !268
  %pay.ptr1062 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21061, i32 0, i32 1, !dbg !268
  %payload1063 = load i64, ptr %pay.ptr1062, align 8, !dbg !268
  %covered1064 = load i64, ptr %covered, align 8, !dbg !268
  %xm.ptr1065 = inttoptr i64 %payload1063 to ptr, !dbg !268
  %fget1066 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr1065), !dbg !268
  %call1067 = call i64 @List.push(i64 %covered1064, i64 %fget1066), !dbg !268
  store i64 %call1067, ptr %match.res1042, align 8, !dbg !268
  br label %match.end1053, !dbg !268

match.next1060:                                   ; preds = %tag.done1046
  %ctor.ptr1069 = call ptr @Expr.Ident(), !dbg !268
  %ctag.ptr1070 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1069, i32 0, i32 0, !dbg !268
  %ctag.i81071 = load i8, ptr %ctag.ptr1070, align 1, !dbg !268
  %ctag1072 = zext i8 %ctag.i81071 to i64, !dbg !268
  %match.cmp1073 = icmp eq i64 %tag1052, %ctag1072, !dbg !268
  br i1 %match.cmp1073, label %match.arm1068, label %match.next1074, !dbg !268

match.arm1068:                                    ; preds = %match.next1060
  %subj.ptr21075 = inttoptr i64 %fget1041 to ptr, !dbg !268
  %pay.ptr1076 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21075, i32 0, i32 1, !dbg !268
  %payload1077 = load i64, ptr %pay.ptr1076, align 8, !dbg !268
  %covered1078 = load i64, ptr %covered, align 8, !dbg !268
  %xm.ptr1079 = inttoptr i64 %payload1077 to ptr, !dbg !268
  %fget1080 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr1079), !dbg !268
  %call1081 = call i64 @List.push(i64 %covered1078, i64 %fget1080), !dbg !268
  store i64 %call1081, ptr %match.res1042, align 8, !dbg !268
  br label %match.end1053, !dbg !268

match.next1074:                                   ; preds = %match.next1060
  br label %match.arm1082, !dbg !268

match.arm1082:                                    ; preds = %match.next1074
  br label %match.end1053, !dbg !268

match.arm1084:                                    ; preds = %match.next1036
  br label %match.end972, !dbg !268

then1090:                                         ; preds = %match.end972
  %arm1093 = load i64, ptr %arm, align 8, !dbg !267
  %call1094 = call i64 @MatchArm.__field_get_body(i64 %arm1093), !dbg !267
  %body = alloca i64, align 8, !dbg !267
  store i64 %call1094, ptr %body, align 8, !dbg !267
    #dbg_declare(ptr %body, !133, !DIExpression(), !274)
  %self1095 = load i64, ptr %self, align 8, !dbg !267
  %a.ptr1096 = inttoptr i64 %self1095 to ptr, !dbg !267
  %a.ptr1097 = inttoptr i64 %call1094 to ptr, !dbg !267
  %call1098 = call ptr @Checker.check_expr(ptr %a.ptr1096, ptr %a.ptr1097), !dbg !267
  %r.nat1099 = ptrtoint ptr %call1098 to i64, !dbg !267
  br label %merge1092, !dbg !267

else1091:                                         ; preds = %match.end972
  br label %merge1092, !dbg !267

merge1092:                                        ; preds = %else1091, %then1090
  %ifval1100 = phi i64 [ %r.nat1099, %then1090 ], [ 0, %else1091 ], !dbg !267
  br label %iter.inc, !dbg !267

then1105:                                         ; preds = %iter.end
  %self1108 = load i64, ptr %self, align 8, !dbg !267
  %xm.ptr1109 = inttoptr i64 %payload926 to ptr, !dbg !267
  %fget1110 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr1109), !dbg !267
  %has_true1111 = load i64, ptr %has_true, align 8, !dbg !267
  %has_false1112 = load i64, ptr %has_false, align 8, !dbg !267
  %covered1113 = load i64, ptr %covered, align 8, !dbg !267
  %a.ptr1114 = inttoptr i64 %self1108 to ptr, !dbg !267
  %a.ptr1115 = inttoptr i64 %fget1110 to ptr, !dbg !267
  %a.ptr1116 = inttoptr i64 %r.nat955 to ptr, !dbg !267
  %a.i1 = trunc i64 %has_true1111 to i1, !dbg !267
  %a.i11117 = trunc i64 %has_false1112 to i1, !dbg !267
  %a.ptr1118 = inttoptr i64 %covered1113 to ptr, !dbg !267
  call void @Checker.check_exhaustive_coverage(ptr %a.ptr1114, ptr %a.ptr1115, ptr %a.ptr1116, i1 %a.i1, i1 %a.i11117, ptr %a.ptr1118), !dbg !267
  br label %merge1107, !dbg !267

else1106:                                         ; preds = %iter.end
  br label %merge1107, !dbg !267

merge1107:                                        ; preds = %else1106, %then1105
  %ifval1119 = phi i64 [ 0, %then1105 ], [ 0, %else1106 ], !dbg !267
  %call1120 = call i64 @mk_void(), !dbg !251
  ret i64 %call1120, !dbg !251

match.arm1121:                                    ; preds = %match.next923
  %subj.ptr21128 = inttoptr i64 %v.i64 to ptr, !dbg !251
  %pay.ptr1129 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21128, i32 0, i32 1, !dbg !251
  %payload1130 = load i64, ptr %pay.ptr1129, align 8, !dbg !251
  %self1131 = load i64, ptr %self, align 8, !dbg !251
  %a.ptr1132 = inttoptr i64 %self1131 to ptr, !dbg !251
  %a.ptr1133 = inttoptr i64 %payload1130 to ptr, !dbg !251
  call void @Checker.check_expr_block(ptr %a.ptr1132, ptr %a.ptr1133), !dbg !251
  %call1134 = call i64 @mk_void(), !dbg !275
  ret i64 %call1134, !dbg !275

match.next1127:                                   ; preds = %match.next923
  %ctor.ptr1136 = call ptr @Expr.Unsafe(), !dbg !275
  %ctag.ptr1137 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1136, i32 0, i32 0, !dbg !275
  %ctag.i81138 = load i8, ptr %ctag.ptr1137, align 1, !dbg !275
  %ctag1139 = zext i8 %ctag.i81138 to i64, !dbg !275
  %match.cmp1140 = icmp eq i64 %tag, %ctag1139, !dbg !275
  br i1 %match.cmp1140, label %match.arm1135, label %match.next1141, !dbg !275

match.arm1135:                                    ; preds = %match.next1127
  %subj.ptr21142 = inttoptr i64 %v.i64 to ptr, !dbg !275
  %pay.ptr1143 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21142, i32 0, i32 1, !dbg !275
  %payload1144 = load i64, ptr %pay.ptr1143, align 8, !dbg !275
  %call1145 = call i64 @UnsafeExpr.__field_get_body(i64 %payload1144), !dbg !276
  %body1146 = alloca i64, align 8, !dbg !276
  store i64 %call1145, ptr %body1146, align 8, !dbg !276
    #dbg_declare(ptr %body1146, !134, !DIExpression(), !277)
  %self1147 = load i64, ptr %self, align 8, !dbg !278
  %xm.ptr1148 = inttoptr i64 %self1147 to ptr, !dbg !278
  %fget1149 = call i64 @Checker.__field_get_in_unsafe_depth(ptr %xm.ptr1148), !dbg !278
  %add1150 = add i64 %fget1149, 1, !dbg !278
  %self1151 = load i64, ptr %self, align 8, !dbg !278
  %fset1152 = call i64 @Checker.__field_set_in_unsafe_depth(i64 %self1151, i64 %add1150), !dbg !278
  %self1153 = load i64, ptr %self, align 8, !dbg !278
  %a.ptr1154 = inttoptr i64 %self1153 to ptr, !dbg !278
  %a.ptr1155 = inttoptr i64 %call1145 to ptr, !dbg !278
  call void @Checker.check_expr_block(ptr %a.ptr1154, ptr %a.ptr1155), !dbg !278
  %self1156 = load i64, ptr %self, align 8, !dbg !279
  %xm.ptr1157 = inttoptr i64 %self1156 to ptr, !dbg !279
  %fget1158 = call i64 @Checker.__field_get_in_unsafe_depth(ptr %xm.ptr1157), !dbg !279
  %sub = sub i64 %fget1158, 1, !dbg !279
  %self1159 = load i64, ptr %self, align 8, !dbg !279
  %fset1160 = call i64 @Checker.__field_set_in_unsafe_depth(i64 %self1159, i64 %sub), !dbg !279
  %call1161 = call i64 @mk_void(), !dbg !280
  ret i64 %call1161, !dbg !280

match.next1141:                                   ; preds = %match.next1127
  %ctor.ptr1163 = call ptr @Expr.Range(), !dbg !280
  %ctag.ptr1164 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1163, i32 0, i32 0, !dbg !280
  %ctag.i81165 = load i8, ptr %ctag.ptr1164, align 1, !dbg !280
  %ctag1166 = zext i8 %ctag.i81165 to i64, !dbg !280
  %match.cmp1167 = icmp eq i64 %tag, %ctag1166, !dbg !280
  br i1 %match.cmp1167, label %match.arm1162, label %match.next1168, !dbg !280

match.arm1162:                                    ; preds = %match.next1141
  %subj.ptr21169 = inttoptr i64 %v.i64 to ptr, !dbg !280
  %pay.ptr1170 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21169, i32 0, i32 1, !dbg !280
  %payload1171 = load i64, ptr %pay.ptr1170, align 8, !dbg !280
  %self1172 = load i64, ptr %self, align 8, !dbg !280
  %xm.ptr1173 = inttoptr i64 %payload1171 to ptr, !dbg !280
  %fget1174 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr1173), !dbg !280
  %a.ptr1175 = inttoptr i64 %self1172 to ptr, !dbg !280
  %a.ptr1176 = inttoptr i64 %fget1174 to ptr, !dbg !280
  %call1177 = call ptr @Checker.check_expr(ptr %a.ptr1175, ptr %a.ptr1176), !dbg !280
  %r.nat1178 = ptrtoint ptr %call1177 to i64, !dbg !280
  %self1179 = load i64, ptr %self, align 8, !dbg !280
  %xm.ptr1180 = inttoptr i64 %payload1171 to ptr, !dbg !280
  %fget1181 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr1180), !dbg !280
  %a.ptr1182 = inttoptr i64 %self1179 to ptr, !dbg !280
  %a.ptr1183 = inttoptr i64 %fget1181 to ptr, !dbg !280
  %call1184 = call ptr @Checker.check_expr(ptr %a.ptr1182, ptr %a.ptr1183), !dbg !280
  %r.nat1185 = ptrtoint ptr %call1184 to i64, !dbg !280
  %call1186 = call i64 @mk_void(), !dbg !281
  ret i64 %call1186, !dbg !281

match.next1168:                                   ; preds = %match.next1141
  %ctor.ptr1188 = call ptr @Expr.Closure(), !dbg !281
  %ctag.ptr1189 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1188, i32 0, i32 0, !dbg !281
  %ctag.i81190 = load i8, ptr %ctag.ptr1189, align 1, !dbg !281
  %ctag1191 = zext i8 %ctag.i81190 to i64, !dbg !281
  %match.cmp1192 = icmp eq i64 %tag, %ctag1191, !dbg !281
  br i1 %match.cmp1192, label %match.arm1187, label %match.next1193, !dbg !281

match.arm1187:                                    ; preds = %match.next1168
  %subj.ptr21194 = inttoptr i64 %v.i64 to ptr, !dbg !281
  %pay.ptr1195 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21194, i32 0, i32 1, !dbg !281
  %payload1196 = load i64, ptr %pay.ptr1195, align 8, !dbg !281
  %call1197 = call i64 @mk_void(), !dbg !282
  ret i64 %call1197, !dbg !282

match.next1193:                                   ; preds = %match.next1168
  %ctor.ptr1199 = call ptr @Expr.Spread(), !dbg !282
  %ctag.ptr1200 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1199, i32 0, i32 0, !dbg !282
  %ctag.i81201 = load i8, ptr %ctag.ptr1200, align 1, !dbg !282
  %ctag1202 = zext i8 %ctag.i81201 to i64, !dbg !282
  %match.cmp1203 = icmp eq i64 %tag, %ctag1202, !dbg !282
  br i1 %match.cmp1203, label %match.arm1198, label %match.next1204, !dbg !282

match.arm1198:                                    ; preds = %match.next1193
  %subj.ptr21205 = inttoptr i64 %v.i64 to ptr, !dbg !282
  %pay.ptr1206 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21205, i32 0, i32 1, !dbg !282
  %payload1207 = load i64, ptr %pay.ptr1206, align 8, !dbg !282
  %self1208 = load i64, ptr %self, align 8, !dbg !283
  %xm.ptr1209 = inttoptr i64 %payload1207 to ptr, !dbg !283
  %fget1210 = call i64 @SpreadExpr.__field_get_x(ptr %xm.ptr1209), !dbg !283
  %a.ptr1211 = inttoptr i64 %self1208 to ptr, !dbg !283
  %a.ptr1212 = inttoptr i64 %fget1210 to ptr, !dbg !283
  %call1213 = call ptr @Checker.check_expr(ptr %a.ptr1211, ptr %a.ptr1212), !dbg !283
  %r.nat1214 = ptrtoint ptr %call1213 to i64, !dbg !283
  ret i64 %r.nat1214, !dbg !283

match.next1204:                                   ; preds = %match.next1193
  %ctor.ptr1216 = call ptr @Expr.BitSlice(), !dbg !283
  %ctag.ptr1217 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1216, i32 0, i32 0, !dbg !283
  %ctag.i81218 = load i8, ptr %ctag.ptr1217, align 1, !dbg !283
  %ctag1219 = zext i8 %ctag.i81218 to i64, !dbg !283
  %match.cmp1220 = icmp eq i64 %tag, %ctag1219, !dbg !283
  br i1 %match.cmp1220, label %match.arm1215, label %match.end, !dbg !283

match.arm1215:                                    ; preds = %match.next1204
  %subj.ptr21221 = inttoptr i64 %v.i64 to ptr, !dbg !283
  %pay.ptr1222 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21221, i32 0, i32 1, !dbg !283
  %payload1223 = load i64, ptr %pay.ptr1222, align 8, !dbg !283
  %self1224 = load i64, ptr %self, align 8, !dbg !284
  %xm.ptr1225 = inttoptr i64 %payload1223 to ptr, !dbg !284
  %fget1226 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr1225), !dbg !284
  %a.ptr1227 = inttoptr i64 %self1224 to ptr, !dbg !284
  %a.ptr1228 = inttoptr i64 %fget1226 to ptr, !dbg !284
  %call1229 = call ptr @Checker.check_expr(ptr %a.ptr1227, ptr %a.ptr1228), !dbg !284
  %r.nat1230 = ptrtoint ptr %call1229 to i64, !dbg !284
  %x_ty = alloca i64, align 8, !dbg !284
  store i64 %r.nat1230, ptr %x_ty, align 8, !dbg !284
    #dbg_declare(ptr %x_ty, !135, !DIExpression(), !285)
  %self1231 = load i64, ptr %self, align 8, !dbg !286
  %xm.ptr1232 = inttoptr i64 %payload1223 to ptr, !dbg !286
  %fget1233 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr1232), !dbg !286
  %a.ptr1234 = inttoptr i64 %self1231 to ptr, !dbg !286
  %a.ptr1235 = inttoptr i64 %fget1233 to ptr, !dbg !286
  %call1236 = call ptr @Checker.check_expr(ptr %a.ptr1234, ptr %a.ptr1235), !dbg !286
  %r.nat1237 = ptrtoint ptr %call1236 to i64, !dbg !286
  %hi_ty = alloca i64, align 8, !dbg !286
  store i64 %r.nat1237, ptr %hi_ty, align 8, !dbg !286
    #dbg_declare(ptr %hi_ty, !136, !DIExpression(), !287)
  %self1238 = load i64, ptr %self, align 8, !dbg !288
  %xm.ptr1239 = inttoptr i64 %payload1223 to ptr, !dbg !288
  %fget1240 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr1239), !dbg !288
  %a.ptr1241 = inttoptr i64 %self1238 to ptr, !dbg !288
  %a.ptr1242 = inttoptr i64 %fget1240 to ptr, !dbg !288
  %call1243 = call ptr @Checker.check_expr(ptr %a.ptr1241, ptr %a.ptr1242), !dbg !288
  %r.nat1244 = ptrtoint ptr %call1243 to i64, !dbg !288
  %lo_ty = alloca i64, align 8, !dbg !288
  store i64 %r.nat1244, ptr %lo_ty, align 8, !dbg !288
    #dbg_declare(ptr %lo_ty, !137, !DIExpression(), !289)
  %call1245 = call i64 @type_name(i64 %r.nat1230), !dbg !290
  %xtn = alloca i64, align 8, !dbg !290
  store i64 %call1245, ptr %xtn, align 8, !dbg !290
    #dbg_declare(ptr %xtn, !138, !DIExpression(), !291)
  %streq1246 = call i64 @str_eq(i64 %call1245, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !290
  %cond1247 = trunc i64 %streq1246 to i1, !dbg !290
  br i1 %cond1247, label %then1248, label %else1249, !dbg !290

then1248:                                         ; preds = %match.arm1215
  %self1251 = load i64, ptr %self, align 8, !dbg !290
  %xm.ptr1252 = inttoptr i64 %payload1223 to ptr, !dbg !290
  %fget1253 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr1252), !dbg !290
  %call1254 = call i64 @Checker.error(i64 %self1251, i64 %fget1253, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !290
  br label %merge1250, !dbg !290

else1249:                                         ; preds = %match.arm1215
  br label %merge1250, !dbg !290

merge1250:                                        ; preds = %else1249, %then1248
  %ifval1255 = phi i64 [ %call1254, %then1248 ], [ 0, %else1249 ], !dbg !290
  %streq1256 = call i64 @str_eq(i64 %call1245, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !290
  %cond1257 = trunc i64 %streq1256 to i1, !dbg !290
  br i1 %cond1257, label %then1258, label %else1259, !dbg !290

then1258:                                         ; preds = %merge1250
  %self1261 = load i64, ptr %self, align 8, !dbg !290
  %xm.ptr1262 = inttoptr i64 %payload1223 to ptr, !dbg !290
  %fget1263 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr1262), !dbg !290
  %call1264 = call i64 @Checker.error(i64 %self1261, i64 %fget1263, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !290
  br label %merge1260, !dbg !290

else1259:                                         ; preds = %merge1250
  br label %merge1260, !dbg !290

merge1260:                                        ; preds = %else1259, %then1258
  %ifval1265 = phi i64 [ %call1264, %then1258 ], [ 0, %else1259 ], !dbg !290
  %call1266 = call i64 @mk_i64(), !dbg !139
  ret i64 %call1266, !dbg !139
}

declare i64 @ExprStmt.__field_get_expr(i64)

define void @Checker.check_unused_result(ptr %0, ptr %1) !dbg !292 {
entry:
  %self = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %self, align 8, !dbg !295
  %e = alloca ptr, align 8, !dbg !295
  store ptr %1, ptr %e, align 8, !dbg !295
  %e1 = load ptr, ptr %e, align 8, !dbg !295
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !295
  %match.res = alloca i64, align 8, !dbg !295
  store i64 0, ptr %match.res, align 8, !dbg !295
  %is.null = icmp eq i64 %v.i64, 0, !dbg !295
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !295

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !295
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !295
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !295
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !295
  br label %tag.done, !dbg !295

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !295
  br label %tag.done, !dbg !295

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !295
  %ctor.ptr = call ptr @Expr.Call(), !dbg !295
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !295
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !295
  %ctag = zext i8 %ctag.i8 to i64, !dbg !295
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !295
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !295

match.end:                                        ; preds = %match.arm77, %match.end13
  %match.val78 = load i64, ptr %match.res, align 8, !dbg !301
  ret void, !dbg !301

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !295
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !295
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !295
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !295
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !295
  %match.res2 = alloca i64, align 8, !dbg !295
  store i64 0, ptr %match.res2, align 8, !dbg !295
  %is.null3 = icmp eq i64 %fget, 0, !dbg !295
  br i1 %is.null3, label %tag.null5, label %tag.gep4, !dbg !295

match.next:                                       ; preds = %tag.done
  br label %match.arm77, !dbg !301

tag.gep4:                                         ; preds = %match.arm
  %subj.ptr7 = inttoptr i64 %fget to ptr, !dbg !295
  %tag.ptr8 = getelementptr inbounds nuw %Expr, ptr %subj.ptr7, i32 0, i32 0, !dbg !295
  %tag.i89 = load i8, ptr %tag.ptr8, align 1, !dbg !295
  %tag.ext10 = zext i8 %tag.i89 to i64, !dbg !295
  br label %tag.done6, !dbg !295

tag.null5:                                        ; preds = %match.arm
  %tag.mask11 = and i64 %fget, 255, !dbg !295
  br label %tag.done6, !dbg !295

tag.done6:                                        ; preds = %tag.null5, %tag.gep4
  %tag12 = phi i64 [ %tag.ext10, %tag.gep4 ], [ %tag.mask11, %tag.null5 ], !dbg !295
  %ctor.ptr15 = call ptr @Expr.Ident(), !dbg !295
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !295
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !295
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !295
  %match.cmp19 = icmp eq i64 %tag12, %ctag18, !dbg !295
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !295

match.end13:                                      ; preds = %match.arm76, %merge57
  %match.val = load i64, ptr %match.res2, align 8, !dbg !301
  store i64 %match.val, ptr %match.res, align 8, !dbg !301
  br label %match.end, !dbg !301

match.arm14:                                      ; preds = %tag.done6
  %subj.ptr221 = inttoptr i64 %fget to ptr, !dbg !295
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !295
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !295
  %self24 = load i64, ptr %self, align 8, !dbg !302
  %xm.ptr25 = inttoptr i64 %payload23 to ptr, !dbg !302
  %fget26 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr25), !dbg !302
  %call = call i64 @Checker.get_ret_kind(i64 %self24, i64 %fget26), !dbg !302
  %kind = alloca i64, align 8, !dbg !302
  store i64 %call, ptr %kind, align 8, !dbg !302
    #dbg_declare(ptr %kind, !294, !DIExpression(), !303)
  %call27 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !302
  %cond = trunc i64 %call27 to i1, !dbg !302
  br i1 %cond, label %then, label %else, !dbg !302

match.next20:                                     ; preds = %tag.done6
  br label %match.arm76, !dbg !301

then:                                             ; preds = %match.arm14
  ret void, !dbg !304

else:                                             ; preds = %match.arm14
  br label %merge, !dbg !304

merge:                                            ; preds = %else
  %call28 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !304
  %cond29 = trunc i64 %call28 to i1, !dbg !304
  br i1 %cond29, label %then30, label %else31, !dbg !304

then30:                                           ; preds = %merge
  %self33 = load i64, ptr %self, align 8, !dbg !304
  %xm.ptr34 = inttoptr i64 %payload to ptr, !dbg !304
  %fget35 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr34), !dbg !304
  %field = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !304
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %field), !dbg !304
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !304
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !304
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !304
  %call38 = call i64 @Checker.error(i64 %self33, i64 %fget35, i64 %concat.i6437), !dbg !304
  ret void, !dbg !305

else31:                                           ; preds = %merge
  br label %merge32, !dbg !305

merge32:                                          ; preds = %else31
  %call39 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !305
  %cond40 = trunc i64 %call39 to i1, !dbg !305
  br i1 %cond40, label %then41, label %else42, !dbg !305

then41:                                           ; preds = %merge32
  %self44 = load i64, ptr %self, align 8, !dbg !305
  %xm.ptr45 = inttoptr i64 %payload to ptr, !dbg !305
  %fget46 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr45), !dbg !305
  %field47 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !305
  %concat48 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 %field47), !dbg !305
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !305
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !305
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !305
  %call52 = call i64 @Checker.error(i64 %self44, i64 %fget46, i64 %concat.i6451), !dbg !305
  ret void, !dbg !306

else42:                                           ; preds = %merge32
  br label %merge43, !dbg !306

merge43:                                          ; preds = %else42
  %call53 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !306
  %cond54 = trunc i64 %call53 to i1, !dbg !306
  br i1 %cond54, label %then55, label %else56, !dbg !306

then55:                                           ; preds = %merge43
  %self58 = load i64, ptr %self, align 8, !dbg !306
  %xm.ptr59 = inttoptr i64 %payload to ptr, !dbg !306
  %fget60 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr59), !dbg !306
  %field61 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !306
  %concat62 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 %field61), !dbg !306
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !306
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !306
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !306
  %call66 = call i64 @Checker.error(i64 %self58, i64 %fget60, i64 %concat.i6465), !dbg !306
  ret void, !dbg !301

else56:                                           ; preds = %merge43
  br label %merge57, !dbg !301

merge57:                                          ; preds = %else56
  %self67 = load i64, ptr %self, align 8, !dbg !301
  %xm.ptr68 = inttoptr i64 %payload to ptr, !dbg !301
  %fget69 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr68), !dbg !301
  %field70 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !301
  %concat71 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 %field70), !dbg !301
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !301
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !301
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !301
  %call75 = call i64 @Checker.warning(i64 %self67, i64 %fget69, i64 %concat.i6474), !dbg !301
  store i64 %call75, ptr %match.res2, align 8, !dbg !301
  br label %match.end13, !dbg !301

match.arm76:                                      ; preds = %match.next20
  br label %match.end13, !dbg !301

match.arm77:                                      ; preds = %match.next
  br label %match.end, !dbg !301
}

declare i64 @Stmt.Return()

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @Option.Some()

declare i64 @Checker.__field_get_ret_type(i64)

declare i64 @compatible(i64, i64)

declare i64 @Checker.check_narrowing_conversion(i64, i64, i64, i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

declare i64 @Option.None()

declare i64 @Stmt.Assign()

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @Expr.Ident()

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_mutables(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @Checker.__field_get_locals(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @AssignStmt.__field_get_op_pos(i64)

declare i64 @Stmt.VarDecl()

declare i64 @mk_void()

declare i64 @VarDeclStmt.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @Stmt.ConstDecl()

declare i64 @ConstDeclStmt.__field_get_type_expr(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @Stmt.For()

declare i64 @Checker.__field_get_current_fn_is_stackless(i64)

declare i64 @Checker.__field_get_stackless_stack_enabled(i64)

declare i64 @ForStmt.__field_get_pos(i64)

declare i64 @Checker.__field_get_in_loop(i64)

declare i64 @Checker.__field_set_in_loop(i64, i64)

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @mk_i64()

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @mk_bool()

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @Stmt.Break()

declare i64 @BreakStmt.__field_get_pos(i64)

declare i64 @Stmt.Continue()

declare i64 @ContinueStmt.__field_get_pos(i64)

declare i64 @Stmt.Defer()

declare i64 @DeferStmt.__field_get_pos(i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @Stmt.Errdefer()

declare i64 @ErrdeferStmt.__field_get_pos(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @Checker.__field_get_types(i64)

declare i64 @Checker.__field_get_funcs(i64)

declare i64 @IdentExpr.__field_get_pos(i64)

declare i64 @Expr.IntLit()

declare i64 @Expr.FloatLit()

declare i64 @mk_f64()

declare i64 @Expr.StringLit()

declare i64 @mk_string()

declare i64 @Expr.BoolLit()

declare i64 @Expr.Binary()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @Checker.check_mixed_precedence(i64, i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @TokenKind.KwAnd()

declare i64 @types_equal(i64, i64)

declare i64 @BinaryExpr.__field_get_op_pos(i64)

declare i64 @TokenKind.KwOr()

declare i64 @TokenKind.Eq()

declare i64 @Checker.check_secret_forbidden_ops(i64, i64, i64, i64)

declare i64 @TokenKind.NotEq()

declare i64 @TokenKind.Lt()

declare i64 @TokenKind.Gt()

declare i64 @TokenKind.LtEq()

declare i64 @TokenKind.GtEq()

declare i64 @Checker.check_overflow(i64, i64, i64, i64)

declare i64 @Expr.Unary()

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @TokenKind.KwNot()

declare i64 @UnaryExpr.__field_get_op_pos(i64)

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.Amp()

declare i64 @Type.Ref(i64)

declare noalias ptr @malloc(i32)

declare i64 @UnaryExpr.__field_get_is_mut(i64)

declare i64 @Expr.Call()

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Checker.__field_set_stackless_stack_enabled(i64, i64)

declare i64 @Map.new()

declare i64 @Checker.__field_set_mutables(i64, i64)

declare i64 @Checker.__field_get_stackless_fns(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @is_secret_type(i64)

declare i64 @Checker.check_secret_method_call(i64, i64, i64, i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @Checker.is_secret_type_name(i64, i64)

declare i64 @CallExpr.__field_get_type_args(i64)

declare i64 @Checker.resolve_type_arg_name(i64, i64)

declare i64 @Checker.check_call_bounds(i64, i64, i64, i64, i64)

declare i64 @FuncTypeInfo.__field_get_effects(i64)

declare i64 @Checker.current_fn_has_effect(i64, i64)

define void @Checker.emit_effect_error(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !307 {
entry:
  %self = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %self, align 8, !dbg !139
  %pos = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %pos, align 8, !dbg !139
  %callee = alloca ptr, align 8, !dbg !139
  store ptr %2, ptr %callee, align 8, !dbg !139
  %eff = alloca ptr, align 8, !dbg !139
  store ptr %3, ptr %eff, align 8, !dbg !139
  %self1 = load i64, ptr %self, align 8, !dbg !139
  %pos2 = load i64, ptr %pos, align 8, !dbg !139
  %callee3 = load ptr, ptr %callee, align 8, !dbg !139
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %callee3), !dbg !139
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !139
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !139
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !139
  %eff6 = load ptr, ptr %eff, align 8, !dbg !139
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %eff6), !dbg !139
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !139
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !139
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6410), !dbg !139
  ret void, !dbg !139
}

declare i64 @Checker.is_deprecated(i64, i64)

declare i64 @Checker.warning(i64, i64, i64)

declare i64 @Checker.__field_get_foreign_fns(i64)

declare i64 @Checker.__field_get_in_unsafe_depth(i64)

define void @Checker.emit_ffi_unsafe_error(ptr %0, i64 %1, ptr %2) !dbg !308 {
entry:
  %self = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %self, align 8, !dbg !139
  %pos = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %pos, align 8, !dbg !139
  %callee = alloca ptr, align 8, !dbg !139
  store ptr %2, ptr %callee, align 8, !dbg !139
  %callee1 = load ptr, ptr %callee, align 8, !dbg !311
  %v.i64 = ptrtoint ptr %callee1 to i64, !dbg !311
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !311
  %call = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !311
  %r.nat = ptrtoint ptr %call to i64, !dbg !311
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !311
  %call3 = call ptr @__vela_string_concat(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !311
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !311
  %msg = alloca i64, align 8, !dbg !311
  store i64 %r.nat4, ptr %msg, align 8, !dbg !311
    #dbg_declare(ptr %msg, !310, !DIExpression(), !312)
  %self5 = load i64, ptr %self, align 8, !dbg !311
  %pos6 = load i64, ptr %pos, align 8, !dbg !311
  %call7 = call i64 @Checker.error(i64 %self5, i64 %pos6, i64 %r.nat4), !dbg !311
  ret void, !dbg !311
}

declare i64 @Expr.Index()

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @Checker.check_index_bounds(i64, i64, i64, i64)

declare i64 @Checker.element_type(i64, i64)

declare i64 @Expr.Slice()

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare i64 @Checker.check_slice_bounds(i64, i64, i64, i64, i64)

declare i64 @Expr.Propagate()

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @Expr.Fallback()

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare i64 @Expr.StructLiteral()

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @mk_error()

declare i64 @Expr.ArrayLiteral()

declare i64 @Expr.If()

declare i64 @IfExpr.__field_get_pos(i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare i64 @Expr.Match()

declare i64 @MatchExpr.__field_get_pos(i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @List.new()

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @BoolLitExpr.__field_get_value(i64)

declare i64 @List.push(i64, i64)

declare i64 @MatchArm.__field_get_body(i64)

define void @Checker.check_exhaustive_coverage(ptr %0, i64 %1, ptr %2, i1 %3, i1 %4, ptr %5) !dbg !313 {
entry:
  %self = alloca ptr, align 8, !dbg !311
  store ptr %0, ptr %self, align 8, !dbg !311
  %pos = alloca i64, align 8, !dbg !311
  store i64 %1, ptr %pos, align 8, !dbg !311
  %subject_type = alloca ptr, align 8, !dbg !311
  store ptr %2, ptr %subject_type, align 8, !dbg !311
  %has_true = alloca i64, align 8, !dbg !311
  %p.nat = zext i1 %3 to i64, !dbg !311
  store i64 %p.nat, ptr %has_true, align 8, !dbg !311
  %has_false = alloca i64, align 8, !dbg !311
  %p.nat1 = zext i1 %4 to i64, !dbg !311
  store i64 %p.nat1, ptr %has_false, align 8, !dbg !311
  %covered = alloca ptr, align 8, !dbg !311
  store ptr %5, ptr %covered, align 8, !dbg !311
  %subject_type2 = load ptr, ptr %subject_type, align 8, !dbg !311
  %v.i64 = ptrtoint ptr %subject_type2 to i64, !dbg !311
  %match.res = alloca i64, align 8, !dbg !311
  store i64 0, ptr %match.res, align 8, !dbg !311
  %is.null = icmp eq i64 %v.i64, 0, !dbg !311
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !311

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !311
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !311
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !311
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !311
  br label %tag.done, !dbg !311

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !311
  br label %tag.done, !dbg !311

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !311
  %ctor.ptr = call ptr @Type.Enum(), !dbg !311
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !311
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !311
  %ctag = zext i8 %ctag.i8 to i64, !dbg !311
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !311
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !311

match.end:                                        ; preds = %match.arm83, %match.arm76, %match.arm69, %merge53, %merge22
  %match.val = load i64, ptr %match.res, align 8, !dbg !323
  ret void, !dbg !323

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !311
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !311
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !311
  %missing = alloca i64, align 8, !dbg !324
  %call = call i64 @List.new(), !dbg !324
  store i64 %call, ptr %missing, align 8, !dbg !324
    #dbg_declare(ptr %missing, !315, !DIExpression(), !325)
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !326
  %fget = call i64 @EnumTypeInfo.__field_get_variants(ptr %xm.ptr), !dbg !326
  %variants = alloca i64, align 8, !dbg !326
  store i64 %fget, ptr %variants, align 8, !dbg !326
    #dbg_declare(ptr %variants, !316, !DIExpression(), !327)
  %call3 = call i64 @List.len(i64 %fget), !dbg !328
  %vcount = alloca i64, align 8, !dbg !328
  store i64 %call3, ptr %vcount, align 8, !dbg !328
    #dbg_declare(ptr %vcount, !317, !DIExpression(), !329)
  %vi = alloca i64, align 8, !dbg !330
  store i64 0, ptr %vi, align 8, !dbg !330
    #dbg_declare(ptr %vi, !318, !DIExpression(), !331)
  br label %while.cond, !dbg !332

match.next:                                       ; preds = %tag.done
  %ctor.ptr38 = call ptr @Type.Prim(), !dbg !333
  %ctag.ptr39 = getelementptr inbounds nuw %Type, ptr %ctor.ptr38, i32 0, i32 0, !dbg !333
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !333
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !333
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !333
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !333

while.cond:                                       ; preds = %merge, %match.arm
  %vi4 = load i64, ptr %vi, align 8, !dbg !332
  %lt = icmp slt i64 %vi4, %call3, !dbg !332
  %lt.i64 = zext i1 %lt to i64, !dbg !332
  %cond = trunc i64 %lt.i64 to i1, !dbg !332
  br i1 %cond, label %while.body, label %while.end, !dbg !332

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !334
  %idx = call i64 @List.__index(i64 %fget, i64 %vi5), !dbg !334
  %v = alloca i64, align 8, !dbg !334
  store i64 %idx, ptr %v, align 8, !dbg !334
    #dbg_declare(ptr %v, !319, !DIExpression(), !335)
  %call6 = call i64 @VariantInfo.__field_get_name(i64 %idx), !dbg !336
  %vname = alloca i64, align 8, !dbg !336
  store i64 %call6, ptr %vname, align 8, !dbg !336
    #dbg_declare(ptr %vname, !320, !DIExpression(), !337)
  %self7 = load i64, ptr %self, align 8, !dbg !336
  %covered8 = load i64, ptr %covered, align 8, !dbg !336
  %a.ptr = inttoptr i64 %self7 to ptr, !dbg !336
  %a.ptr9 = inttoptr i64 %covered8 to ptr, !dbg !336
  %a.ptr10 = inttoptr i64 %call6 to ptr, !dbg !336
  %call11 = call i1 @Checker.is_variant_covered(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !336
  %p.nat12 = zext i1 %call11 to i64, !dbg !336
  %eq = icmp eq i64 %p.nat12, 0, !dbg !336
  %eq.i64 = zext i1 %eq to i64, !dbg !336
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !336
  br i1 %cond13, label %then, label %else, !dbg !336

while.end:                                        ; preds = %while.cond
  %missing17 = load i64, ptr %missing, align 8, !dbg !338
  %call18 = call i64 @List.len(i64 %missing17), !dbg !338
  %gt = icmp sgt i64 %call18, 0, !dbg !338
  %gt.i64 = zext i1 %gt to i64, !dbg !338
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !338
  br i1 %cond19, label %then20, label %else21, !dbg !338

then:                                             ; preds = %while.body
  %missing14 = load i64, ptr %missing, align 8, !dbg !336
  %call15 = call i64 @List.push(i64 %missing14, i64 %call6), !dbg !336
  br label %merge, !dbg !336

else:                                             ; preds = %while.body
  br label %merge, !dbg !336

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !336
  %vi16 = load i64, ptr %vi, align 8, !dbg !338
  %add = add i64 %vi16, 1, !dbg !338
  store i64 %add, ptr %vi, align 8, !dbg !338
  br label %while.cond, !dbg !338

then20:                                           ; preds = %while.end
  %self23 = load i64, ptr %self, align 8, !dbg !333
  %missing24 = load i64, ptr %missing, align 8, !dbg !333
  %a.ptr25 = inttoptr i64 %self23 to ptr, !dbg !333
  %a.ptr26 = inttoptr i64 %missing24 to ptr, !dbg !333
  %call27 = call ptr @Checker.join_names(ptr %a.ptr25, ptr %a.ptr26), !dbg !333
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !333
  %missing_str = alloca i64, align 8, !dbg !333
  store i64 %r.nat, ptr %missing_str, align 8, !dbg !333
    #dbg_declare(ptr %missing_str, !321, !DIExpression(), !339)
  %self28 = load i64, ptr %self, align 8, !dbg !333
  %pos29 = load i64, ptr %pos, align 8, !dbg !333
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !333
  %fget31 = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr30), !dbg !333
  %a.ptr32 = inttoptr i64 %self28 to ptr, !dbg !333
  %a.ptr33 = inttoptr i64 %pos29 to ptr, !dbg !333
  %a.ptr34 = inttoptr i64 %fget31 to ptr, !dbg !333
  %a.ptr35 = inttoptr i64 %r.nat to ptr, !dbg !333
  call void @Checker.emit_non_exhaustive_enum(ptr %a.ptr32, ptr %a.ptr33, ptr %a.ptr34, ptr %a.ptr35), !dbg !333
  br label %merge22, !dbg !333

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !333

merge22:                                          ; preds = %else21, %then20
  %ifval36 = phi i64 [ 0, %then20 ], [ 0, %else21 ], !dbg !333
  store i64 %ifval36, ptr %match.res, align 8, !dbg !333
  br label %match.end, !dbg !333

match.arm37:                                      ; preds = %match.next
  %subj.ptr244 = inttoptr i64 %v.i64 to ptr, !dbg !333
  %pay.ptr45 = getelementptr inbounds nuw %Type, ptr %subj.ptr244, i32 0, i32 1, !dbg !333
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !333
  %xm.ptr47 = inttoptr i64 %payload46 to ptr, !dbg !333
  %fget48 = call i64 @PrimType.__field_get_name(ptr %xm.ptr47), !dbg !333
  %call49 = call i64 @str_eq(i64 %fget48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !333
  %cond50 = trunc i64 %call49 to i1, !dbg !333
  br i1 %cond50, label %then51, label %else52, !dbg !333

match.next43:                                     ; preds = %match.next
  %ctor.ptr70 = call ptr @Type.Void(), !dbg !333
  %ctag.ptr71 = getelementptr inbounds nuw %Type, ptr %ctor.ptr70, i32 0, i32 0, !dbg !333
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !333
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !333
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !333
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !333

then51:                                           ; preds = %match.arm37
  %self54 = load i64, ptr %self, align 8, !dbg !333
  %pos55 = load i64, ptr %pos, align 8, !dbg !333
  %has_true56 = load i64, ptr %has_true, align 8, !dbg !333
  %has_false57 = load i64, ptr %has_false, align 8, !dbg !333
  %a.ptr58 = inttoptr i64 %self54 to ptr, !dbg !333
  %a.ptr59 = inttoptr i64 %pos55 to ptr, !dbg !333
  %a.i1 = trunc i64 %has_true56 to i1, !dbg !333
  %a.i160 = trunc i64 %has_false57 to i1, !dbg !333
  call void @Checker.check_bool_exhaustive(ptr %a.ptr58, ptr %a.ptr59, i1 %a.i1, i1 %a.i160), !dbg !333
  br label %merge53, !dbg !333

else52:                                           ; preds = %match.arm37
  %self61 = load i64, ptr %self, align 8, !dbg !333
  %pos62 = load i64, ptr %pos, align 8, !dbg !333
  %xm.ptr63 = inttoptr i64 %payload46 to ptr, !dbg !333
  %fget64 = call i64 @PrimType.__field_get_name(ptr %xm.ptr63), !dbg !333
  %a.ptr65 = inttoptr i64 %self61 to ptr, !dbg !333
  %a.ptr66 = inttoptr i64 %pos62 to ptr, !dbg !333
  %a.ptr67 = inttoptr i64 %fget64 to ptr, !dbg !333
  call void @Checker.emit_wildcard_required(ptr %a.ptr65, ptr %a.ptr66, ptr %a.ptr67), !dbg !333
  br label %merge53, !dbg !333

merge53:                                          ; preds = %else52, %then51
  %ifval68 = phi i64 [ 0, %then51 ], [ 0, %else52 ], !dbg !333
  store i64 %ifval68, ptr %match.res, align 8, !dbg !333
  br label %match.end, !dbg !333

match.arm69:                                      ; preds = %match.next43
  br label %match.end, !dbg !333

match.next75:                                     ; preds = %match.next43
  %ctor.ptr77 = call ptr @Type.Error(), !dbg !333
  %ctag.ptr78 = getelementptr inbounds nuw %Type, ptr %ctor.ptr77, i32 0, i32 0, !dbg !333
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !333
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !333
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !333
  br i1 %match.cmp81, label %match.arm76, label %match.next82, !dbg !333

match.arm76:                                      ; preds = %match.next75
  br label %match.end, !dbg !333

match.next82:                                     ; preds = %match.next75
  br label %match.arm83, !dbg !333

match.arm83:                                      ; preds = %match.next82
  %subject_type84 = load ptr, ptr %subject_type, align 8, !dbg !323
  %v.i6485 = ptrtoint ptr %subject_type84 to i64, !dbg !323
  %call86 = call i64 @type_name(i64 %v.i6485), !dbg !323
  %tname = alloca i64, align 8, !dbg !323
  store i64 %call86, ptr %tname, align 8, !dbg !323
    #dbg_declare(ptr %tname, !322, !DIExpression(), !340)
  %self87 = load i64, ptr %self, align 8, !dbg !323
  %pos88 = load i64, ptr %pos, align 8, !dbg !323
  %a.ptr89 = inttoptr i64 %self87 to ptr, !dbg !323
  %a.ptr90 = inttoptr i64 %pos88 to ptr, !dbg !323
  %a.ptr91 = inttoptr i64 %call86 to ptr, !dbg !323
  call void @Checker.emit_wildcard_required(ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91), !dbg !323
  store i64 0, ptr %match.res, align 8, !dbg !323
  br label %match.end, !dbg !323
}

declare i64 @Expr.Block()

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @Checker.__field_set_in_unsafe_depth(i64, i64)

declare i64 @Expr.Range()

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @Expr.Closure()

declare i64 @Expr.Spread()

declare i64 @SpreadExpr.__field_get_x(i64)

declare i64 @Expr.BitSlice()

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @type_name(i64)

declare i64 @BitSliceExpr.__field_get_dot_pos(i64)

declare i64 @Type.Enum()

declare i64 @EnumTypeInfo.__field_get_variants(i64)

declare i64 @VariantInfo.__field_get_name(i64)

define i1 @Checker.is_variant_covered(ptr %0, ptr %1, ptr %2) !dbg !341 {
entry:
  %self = alloca ptr, align 8, !dbg !323
  store ptr %0, ptr %self, align 8, !dbg !323
  %covered = alloca ptr, align 8, !dbg !323
  store ptr %1, ptr %covered, align 8, !dbg !323
  %name = alloca ptr, align 8, !dbg !323
  store ptr %2, ptr %name, align 8, !dbg !323
  %covered1 = load i64, ptr %covered, align 8, !dbg !346
  %call = call i64 @List.len(i64 %covered1), !dbg !346
  %count = alloca i64, align 8, !dbg !346
  store i64 %call, ptr %count, align 8, !dbg !346
    #dbg_declare(ptr %count, !343, !DIExpression(), !347)
  %i = alloca i64, align 8, !dbg !348
  store i64 0, ptr %i, align 8, !dbg !348
    #dbg_declare(ptr %i, !344, !DIExpression(), !349)
  br label %while.cond, !dbg !350

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !350
  %lt = icmp slt i64 %i2, %call, !dbg !350
  %lt.i64 = zext i1 %lt to i64, !dbg !350
  %cond = trunc i64 %lt.i64 to i1, !dbg !350
  br i1 %cond, label %while.body, label %while.end, !dbg !350

while.body:                                       ; preds = %while.cond
  %covered3 = load i64, ptr %covered, align 8, !dbg !351
  %i4 = load i64, ptr %i, align 8, !dbg !351
  %idx = call i64 @List.__index(i64 %covered3, i64 %i4), !dbg !351
  %c = alloca i64, align 8, !dbg !351
  store i64 %idx, ptr %c, align 8, !dbg !351
    #dbg_declare(ptr %c, !345, !DIExpression(), !352)
  %name5 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !351
  %call6 = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !351
  %cond7 = trunc i64 %call6 to i1, !dbg !351
  br i1 %cond7, label %then, label %else, !dbg !351

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !353

then:                                             ; preds = %while.body
  ret i1 true, !dbg !354

else:                                             ; preds = %while.body
  br label %merge, !dbg !354

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !355
  %add = add i64 %i8, 1, !dbg !355
  store i64 %add, ptr %i, align 8, !dbg !355
  br label %while.cond, !dbg !355
}

define ptr @Checker.join_names(ptr %0, ptr %1) !dbg !296 {
entry:
  %self = alloca ptr, align 8, !dbg !353
  store ptr %0, ptr %self, align 8, !dbg !353
  %names = alloca ptr, align 8, !dbg !353
  store ptr %1, ptr %names, align 8, !dbg !353
  %result = alloca ptr, align 8, !dbg !356
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !356
    #dbg_declare(ptr %result, !298, !DIExpression(), !357)
  %names1 = load i64, ptr %names, align 8, !dbg !358
  %call = call i64 @List.len(i64 %names1), !dbg !358
  %count = alloca i64, align 8, !dbg !358
  store i64 %call, ptr %count, align 8, !dbg !358
    #dbg_declare(ptr %count, !299, !DIExpression(), !359)
  %i = alloca i64, align 8, !dbg !360
  store i64 0, ptr %i, align 8, !dbg !360
    #dbg_declare(ptr %i, !300, !DIExpression(), !361)
  br label %while.cond, !dbg !362

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !362
  %lt = icmp slt i64 %i2, %call, !dbg !362
  %lt.i64 = zext i1 %lt to i64, !dbg !362
  %cond = trunc i64 %lt.i64 to i1, !dbg !362
  br i1 %cond, label %while.body, label %while.end, !dbg !362

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !362
  %gt = icmp sgt i64 %i3, 0, !dbg !362
  %gt.i64 = zext i1 %gt to i64, !dbg !362
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !362
  br i1 %cond4, label %then, label %else, !dbg !362

while.end:                                        ; preds = %while.cond
  %result16 = load ptr, ptr %result, align 8, !dbg !295
  %v.i6417 = ptrtoint ptr %result16 to i64, !dbg !295
  %ret.ptr = inttoptr i64 %v.i6417 to ptr, !dbg !295
  ret ptr %ret.ptr, !dbg !295

then:                                             ; preds = %while.body
  %result5 = load ptr, ptr %result, align 8, !dbg !363
  %v.i64 = ptrtoint ptr %result5 to i64, !dbg !363
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !363
  %call6 = call ptr @__vela_string_concat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !363
  store i64 %r.nat, ptr %result, align 8, !dbg !363
  br label %merge, !dbg !363

else:                                             ; preds = %while.body
  br label %merge, !dbg !363

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ 0, %else ], !dbg !363
  %result7 = load ptr, ptr %result, align 8, !dbg !364
  %v.i648 = ptrtoint ptr %result7 to i64, !dbg !364
  %names9 = load i64, ptr %names, align 8, !dbg !364
  %i10 = load i64, ptr %i, align 8, !dbg !364
  %idx = call i64 @List.__index(i64 %names9, i64 %i10), !dbg !364
  %a.ptr11 = inttoptr i64 %v.i648 to ptr, !dbg !364
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !364
  %call13 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr %a.ptr12), !dbg !364
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !364
  store i64 %r.nat14, ptr %result, align 8, !dbg !364
  %i15 = load i64, ptr %i, align 8, !dbg !365
  %add = add i64 %i15, 1, !dbg !365
  store i64 %add, ptr %i, align 8, !dbg !365
  br label %while.cond, !dbg !365
}

define void @Checker.emit_non_exhaustive_enum(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !366 {
entry:
  %self = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %self, align 8, !dbg !295
  %pos = alloca i64, align 8, !dbg !295
  store i64 %1, ptr %pos, align 8, !dbg !295
  %enum_name = alloca ptr, align 8, !dbg !295
  store ptr %2, ptr %enum_name, align 8, !dbg !295
  %missing = alloca ptr, align 8, !dbg !295
  store ptr %3, ptr %missing, align 8, !dbg !295
  %self1 = load i64, ptr %self, align 8, !dbg !295
  %pos2 = load i64, ptr %pos, align 8, !dbg !295
  %enum_name3 = load ptr, ptr %enum_name, align 8, !dbg !295
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %enum_name3), !dbg !295
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !295
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !295
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !295
  %missing6 = load ptr, ptr %missing, align 8, !dbg !295
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %missing6), !dbg !295
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !295
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i648), !dbg !295
  ret void, !dbg !295
}

declare i64 @EnumTypeInfo.__field_get_name(i64)

declare i64 @Type.Prim()

declare i64 @PrimType.__field_get_name(i64)

define void @Checker.check_bool_exhaustive(ptr %0, i64 %1, i1 %2, i1 %3) !dbg !367 {
entry:
  %self = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %self, align 8, !dbg !295
  %pos = alloca i64, align 8, !dbg !295
  store i64 %1, ptr %pos, align 8, !dbg !295
  %has_true = alloca i64, align 8, !dbg !295
  %p.nat = zext i1 %2 to i64, !dbg !295
  store i64 %p.nat, ptr %has_true, align 8, !dbg !295
  %has_false = alloca i64, align 8, !dbg !295
  %p.nat1 = zext i1 %3 to i64, !dbg !295
  store i64 %p.nat1, ptr %has_false, align 8, !dbg !295
  %has_true2 = load i64, ptr %has_true, align 8, !dbg !295
  %eq = icmp eq i64 %has_true2, 0, !dbg !295
  %eq.i64 = zext i1 %eq to i64, !dbg !295
  %cond = trunc i64 %eq.i64 to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !295
  %pos4 = load i64, ptr %pos, align 8, !dbg !295
  %call = call i64 @Checker.error(i64 %self3, i64 %pos4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !295
  br label %merge, !dbg !295

else:                                             ; preds = %entry
  br label %merge, !dbg !295

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !295
  %has_false5 = load i64, ptr %has_false, align 8, !dbg !295
  %eq6 = icmp eq i64 %has_false5, 0, !dbg !295
  %eq.i647 = zext i1 %eq6 to i64, !dbg !295
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !295
  br i1 %cond8, label %then9, label %else10, !dbg !295

then9:                                            ; preds = %merge
  %self12 = load i64, ptr %self, align 8, !dbg !295
  %pos13 = load i64, ptr %pos, align 8, !dbg !295
  %call14 = call i64 @Checker.error(i64 %self12, i64 %pos13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !295
  br label %merge11, !dbg !295

else10:                                           ; preds = %merge
  br label %merge11, !dbg !295

merge11:                                          ; preds = %else10, %then9
  %ifval15 = phi i64 [ %call14, %then9 ], [ 0, %else10 ], !dbg !295
  ret void, !dbg !295
}

define void @Checker.emit_wildcard_required(ptr %0, i64 %1, ptr %2) !dbg !368 {
entry:
  %self = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %self, align 8, !dbg !295
  %pos = alloca i64, align 8, !dbg !295
  store i64 %1, ptr %pos, align 8, !dbg !295
  %tname = alloca ptr, align 8, !dbg !295
  store ptr %2, ptr %tname, align 8, !dbg !295
  %self1 = load i64, ptr %self, align 8, !dbg !295
  %pos2 = load i64, ptr %pos, align 8, !dbg !295
  %tname3 = load ptr, ptr %tname, align 8, !dbg !295
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %tname3), !dbg !295
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !295
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !295
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !295
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i645), !dbg !295
  ret void, !dbg !295
}

declare i64 @Type.Void()

declare i64 @Type.Error()

declare i64 @Checker.get_ret_kind(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.is_integer_narrow", linkageName: "Checker.is_integer_narrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "from_rank", scope: !2, file: !1, line: 22, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "to_rank", scope: !2, file: !1, line: 23, type: !7)
!9 = !DILocation(line: 22, column: 9, scope: !2)
!10 = !DILocation(line: 22, scope: !2)
!11 = !DILocation(line: 23, column: 9, scope: !2)
!12 = !DILocation(line: 23, scope: !2)
!13 = !DILocation(line: 25, column: 29, scope: !2)
!14 = !DILocation(line: 26, column: 27, scope: !2)
!15 = !DILocation(line: 28, column: 25, scope: !2)
!16 = !DILocation(line: 30, column: 34, scope: !2)
!17 = !DILocation(line: 32, column: 35, scope: !2)
!18 = !DILocation(line: 33, column: 9, scope: !2)
!19 = distinct !DISubprogram(name: "Checker.int_rank", linkageName: "Checker.int_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 37, column: 27, scope: !19)
!21 = !DILocation(line: 38, column: 27, scope: !19)
!22 = !DILocation(line: 39, column: 28, scope: !19)
!23 = !DILocation(line: 40, column: 28, scope: !19)
!24 = !DILocation(line: 41, column: 28, scope: !19)
!25 = !DILocation(line: 42, column: 28, scope: !19)
!26 = !DILocation(line: 43, column: 28, scope: !19)
!27 = !DILocation(line: 44, column: 28, scope: !19)
!28 = !DILocation(line: 45, column: 28, scope: !19)
!29 = !DILocation(line: 46, column: 28, scope: !19)
!30 = !DILocation(line: 47, column: 9, scope: !19)
!31 = distinct !DISubprogram(name: "Checker.check_block", linkageName: "Checker.check_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = distinct !DISubprogram(name: "Checker.check_expr_block", linkageName: "Checker.check_expr_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36, !37}
!34 = !DILocalVariable(name: "slist", scope: !32, file: !1, line: 59, type: !7)
!35 = !DILocalVariable(name: "scount", scope: !32, file: !1, line: 60, type: !7)
!36 = !DILocalVariable(name: "si", scope: !32, file: !1, line: 61, type: !7)
!37 = !DILocalVariable(name: "s", scope: !32, file: !1, line: 63, type: !7)
!38 = !DILocation(line: 59, column: 9, scope: !32)
!39 = !DILocation(line: 59, scope: !32)
!40 = !DILocation(line: 60, column: 9, scope: !32)
!41 = !DILocation(line: 60, scope: !32)
!42 = !DILocation(line: 61, column: 9, scope: !32)
!43 = !DILocation(line: 61, scope: !32)
!44 = !DILocation(line: 62, column: 9, scope: !32)
!45 = !DILocation(line: 63, column: 13, scope: !32)
!46 = !DILocation(line: 63, scope: !32)
!47 = !DILocation(line: 65, column: 16, scope: !32)
!48 = distinct !DISubprogram(name: "Checker.check_stmt", linkageName: "Checker.check_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = distinct !DISubprogram(name: "Checker.check_expr_stmt", linkageName: "Checker.check_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!51 = !DILocalVariable(name: "vt", scope: !49, file: !1, line: 79, type: !7)
!52 = !DILocalVariable(name: "ret_copy", scope: !49, file: !1, line: 80, type: !7)
!53 = !DILocalVariable(name: "is_mut", scope: !49, file: !1, line: 95, type: !7)
!54 = !DILocalVariable(name: "exists", scope: !49, file: !1, line: 102, type: !7)
!55 = !DILocalVariable(name: "decl_type", scope: !49, file: !1, line: 117, type: !7)
!56 = !DILocalVariable(name: "val_type", scope: !49, file: !1, line: 126, type: !7)
!57 = !DILocalVariable(name: "decl_type", scope: !49, file: !1, line: 144, type: !7)
!58 = !DILocalVariable(name: "val_type", scope: !49, file: !1, line: 151, type: !7)
!59 = !DILocalVariable(name: "saved_loop", scope: !49, file: !1, line: 170, type: !7)
!60 = !DILocalVariable(name: "cond_type", scope: !49, file: !1, line: 190, type: !7)
!61 = !DILocalVariable(name: "bool_t", scope: !49, file: !1, line: 191, type: !7)
!62 = !DILocation(line: 200, column: 30, scope: !49)
!63 = !DILocation(line: 80, column: 25, scope: !49)
!64 = !DILocation(line: 79, column: 25, scope: !49)
!65 = !DILocation(line: 79, scope: !49)
!66 = !DILocation(line: 80, scope: !49)
!67 = !DILocation(line: 102, column: 33, scope: !49)
!68 = !DILocation(line: 95, column: 25, scope: !49)
!69 = !DILocation(line: 95, scope: !49)
!70 = !DILocation(line: 102, scope: !49)
!71 = !DILocation(line: 117, column: 17, scope: !49)
!72 = !DILocation(line: 117, scope: !49)
!73 = !DILocation(line: 134, column: 43, scope: !49)
!74 = !DILocation(line: 120, column: 35, scope: !49)
!75 = !DILocation(line: 126, column: 25, scope: !49)
!76 = !DILocation(line: 126, scope: !49)
!77 = !DILocation(line: 144, column: 17, scope: !49)
!78 = !DILocation(line: 144, scope: !49)
!79 = !DILocation(line: 159, column: 35, scope: !49)
!80 = !DILocation(line: 147, column: 35, scope: !49)
!81 = !DILocation(line: 151, column: 17, scope: !49)
!82 = !DILocation(line: 151, scope: !49)
!83 = !DILocation(line: 170, column: 17, scope: !49)
!84 = !DILocation(line: 170, scope: !49)
!85 = !DILocation(line: 171, column: 30, scope: !49)
!86 = !DILocation(line: 191, column: 25, scope: !49)
!87 = !DILocation(line: 190, column: 25, scope: !49)
!88 = !DILocation(line: 190, scope: !49)
!89 = !DILocation(line: 191, scope: !49)
!90 = distinct !DISubprogram(name: "Checker.check_expr", linkageName: "Checker.check_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138}
!92 = !DILocalVariable(name: "local", scope: !90, file: !1, line: 236, type: !7)
!93 = !DILocalVariable(name: "ty", scope: !90, file: !1, line: 244, type: !7)
!94 = !DILocalVariable(name: "fi", scope: !90, file: !1, line: 252, type: !7)
!95 = !DILocalVariable(name: "lt", scope: !90, file: !1, line: 276, type: !7)
!96 = !DILocalVariable(name: "rt", scope: !90, file: !1, line: 277, type: !7)
!97 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 284, type: !7)
!98 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 294, type: !7)
!99 = !DILocalVariable(name: "xt", scope: !90, file: !1, line: 327, type: !7)
!100 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 330, type: !7)
!101 = !DILocalVariable(name: "callee_stackless", scope: !90, file: !1, line: 361, type: !7)
!102 = !DILocalVariable(name: "recv_type", scope: !90, file: !1, line: 385, type: !7)
!103 = !DILocalVariable(name: "type_lookup", scope: !90, file: !1, line: 394, type: !7)
!104 = !DILocalVariable(name: "found", scope: !90, file: !1, line: 412, type: !7)
!105 = !DILocalVariable(name: "ta_list", scope: !90, file: !1, line: 416, type: !7)
!106 = !DILocalVariable(name: "ta_count", scope: !90, file: !1, line: 417, type: !7)
!107 = !DILocalVariable(name: "tai", scope: !90, file: !1, line: 418, type: !7)
!108 = !DILocalVariable(name: "ta", scope: !90, file: !1, line: 420, type: !7)
!109 = !DILocalVariable(name: "concrete", scope: !90, file: !1, line: 421, type: !7)
!110 = !DILocalVariable(name: "callee_effects", scope: !90, file: !1, line: 428, type: !7)
!111 = !DILocalVariable(name: "callee_eff_count", scope: !90, file: !1, line: 429, type: !7)
!112 = !DILocalVariable(name: "ei", scope: !90, file: !1, line: 430, type: !7)
!113 = !DILocalVariable(name: "eff", scope: !90, file: !1, line: 432, type: !7)
!114 = !DILocalVariable(name: "is_foreign", scope: !90, file: !1, line: 443, type: !7)
!115 = !DILocalVariable(name: "xt", scope: !90, file: !1, line: 465, type: !7)
!116 = !DILocalVariable(name: "base_type", scope: !90, file: !1, line: 471, type: !7)
!117 = !DILocalVariable(name: "index_type", scope: !90, file: !1, line: 472, type: !7)
!118 = !DILocalVariable(name: "base_type", scope: !90, file: !1, line: 477, type: !7)
!119 = !DILocalVariable(name: "low_type", scope: !90, file: !1, line: 478, type: !7)
!120 = !DILocalVariable(name: "high_type", scope: !90, file: !1, line: 479, type: !7)
!121 = !DILocalVariable(name: "left", scope: !90, file: !1, line: 500, type: !7)
!122 = !DILocalVariable(name: "found", scope: !90, file: !1, line: 507, type: !7)
!123 = !DILocalVariable(name: "cond_type", scope: !90, file: !1, line: 526, type: !7)
!124 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 527, type: !7)
!125 = !DILocalVariable(name: "subject_type", scope: !90, file: !1, line: 545, type: !7)
!126 = !DILocalVariable(name: "has_wildcard", scope: !90, file: !1, line: 548, type: !7)
!127 = !DILocalVariable(name: "has_true", scope: !90, file: !1, line: 549, type: !7)
!128 = !DILocalVariable(name: "has_false", scope: !90, file: !1, line: 550, type: !7)
!129 = !DILocalVariable(name: "covered", scope: !90, file: !1, line: 551, type: !7)
!130 = !DILocalVariable(name: "pat", scope: !90, file: !1, line: 554, type: !7)
!131 = !DILocalVariable(name: "has_binding", scope: !90, file: !1, line: 555, type: !7)
!132 = !DILocalVariable(name: "bval", scope: !90, file: !1, line: 562, type: !7)
!133 = !DILocalVariable(name: "body", scope: !90, file: !1, line: 586, type: !7)
!134 = !DILocalVariable(name: "body", scope: !90, file: !1, line: 601, type: !7)
!135 = !DILocalVariable(name: "x_ty", scope: !90, file: !1, line: 622, type: !7)
!136 = !DILocalVariable(name: "hi_ty", scope: !90, file: !1, line: 623, type: !7)
!137 = !DILocalVariable(name: "lo_ty", scope: !90, file: !1, line: 624, type: !7)
!138 = !DILocalVariable(name: "xtn", scope: !90, file: !1, line: 626, type: !7)
!139 = !DILocation(line: 633, column: 17, scope: !90)
!140 = !DILocation(line: 259, column: 25, scope: !90)
!141 = !DILocation(line: 233, column: 21, scope: !90)
!142 = !DILocation(line: 236, column: 17, scope: !90)
!143 = !DILocation(line: 236, scope: !90)
!144 = !DILocation(line: 239, column: 25, scope: !90)
!145 = !DILocation(line: 244, column: 17, scope: !90)
!146 = !DILocation(line: 244, scope: !90)
!147 = !DILocation(line: 247, column: 25, scope: !90)
!148 = !DILocation(line: 252, column: 17, scope: !90)
!149 = !DILocation(line: 252, scope: !90)
!150 = !DILocation(line: 255, column: 25, scope: !90)
!151 = !DILocation(line: 264, column: 17, scope: !90)
!152 = !DILocation(line: 267, column: 17, scope: !90)
!153 = !DILocation(line: 270, column: 17, scope: !90)
!154 = !DILocation(line: 273, column: 17, scope: !90)
!155 = !DILocation(line: 276, column: 17, scope: !90)
!156 = !DILocation(line: 276, scope: !90)
!157 = !DILocation(line: 277, column: 17, scope: !90)
!158 = !DILocation(line: 277, scope: !90)
!159 = !DILocation(line: 324, column: 17, scope: !90)
!160 = !DILocation(line: 316, column: 41, scope: !90)
!161 = !DILocation(line: 284, column: 25, scope: !90)
!162 = !DILocation(line: 284, scope: !90)
!163 = !DILocation(line: 291, column: 25, scope: !90)
!164 = !DILocation(line: 294, column: 25, scope: !90)
!165 = !DILocation(line: 294, scope: !90)
!166 = !DILocation(line: 301, column: 25, scope: !90)
!167 = !DILocation(line: 306, column: 25, scope: !90)
!168 = !DILocation(line: 311, column: 25, scope: !90)
!169 = !DILocation(line: 313, column: 39, scope: !90)
!170 = !DILocation(line: 314, column: 39, scope: !90)
!171 = !DILocation(line: 315, column: 41, scope: !90)
!172 = !DILocation(line: 327, column: 17, scope: !90)
!173 = !DILocation(line: 327, scope: !90)
!174 = !DILocation(line: 343, column: 25, scope: !90)
!175 = !DILocation(line: 330, column: 25, scope: !90)
!176 = !DILocation(line: 330, scope: !90)
!177 = !DILocation(line: 334, column: 25, scope: !90)
!178 = !DILocation(line: 337, column: 25, scope: !90)
!179 = !DILocation(line: 340, column: 25, scope: !90)
!180 = !DILocation(line: 460, column: 25, scope: !90)
!181 = !DILocation(line: 361, column: 33, scope: !90)
!182 = !DILocation(line: 353, column: 62, scope: !90)
!183 = !DILocation(line: 356, column: 47, scope: !90)
!184 = !DILocation(line: 361, scope: !90)
!185 = !DILocation(line: 409, column: 25, scope: !90)
!186 = !DILocation(line: 398, column: 53, scope: !90)
!187 = !DILocation(line: 385, column: 33, scope: !90)
!188 = !DILocation(line: 385, scope: !90)
!189 = !DILocation(line: 389, column: 45, scope: !90)
!190 = !DILocation(line: 394, column: 41, scope: !90)
!191 = !DILocation(line: 394, scope: !90)
!192 = !DILocation(line: 412, column: 25, scope: !90)
!193 = !DILocation(line: 412, scope: !90)
!194 = !DILocation(line: 455, column: 33, scope: !90)
!195 = !DILocation(line: 416, column: 33, scope: !90)
!196 = !DILocation(line: 416, scope: !90)
!197 = !DILocation(line: 417, column: 33, scope: !90)
!198 = !DILocation(line: 417, scope: !90)
!199 = !DILocation(line: 418, column: 33, scope: !90)
!200 = !DILocation(line: 418, scope: !90)
!201 = !DILocation(line: 419, column: 33, scope: !90)
!202 = !DILocation(line: 452, column: 33, scope: !90)
!203 = !DILocation(line: 420, column: 37, scope: !90)
!204 = !DILocation(line: 420, scope: !90)
!205 = !DILocation(line: 421, column: 37, scope: !90)
!206 = !DILocation(line: 421, scope: !90)
!207 = !DILocation(line: 428, column: 33, scope: !90)
!208 = !DILocation(line: 428, scope: !90)
!209 = !DILocation(line: 429, column: 33, scope: !90)
!210 = !DILocation(line: 429, scope: !90)
!211 = !DILocation(line: 430, column: 33, scope: !90)
!212 = !DILocation(line: 430, scope: !90)
!213 = !DILocation(line: 431, column: 33, scope: !90)
!214 = !DILocation(line: 425, column: 41, scope: !90)
!215 = !DILocation(line: 432, column: 37, scope: !90)
!216 = !DILocation(line: 432, scope: !90)
!217 = !DILocation(line: 436, column: 40, scope: !90)
!218 = !DILocation(line: 443, column: 33, scope: !90)
!219 = !DILocation(line: 443, scope: !90)
!220 = !DILocation(line: 465, column: 17, scope: !90)
!221 = !DILocation(line: 465, scope: !90)
!222 = !DILocation(line: 468, column: 17, scope: !90)
!223 = !DILocation(line: 471, column: 17, scope: !90)
!224 = !DILocation(line: 471, scope: !90)
!225 = !DILocation(line: 472, column: 17, scope: !90)
!226 = !DILocation(line: 472, scope: !90)
!227 = !DILocation(line: 474, column: 17, scope: !90)
!228 = !DILocation(line: 477, column: 17, scope: !90)
!229 = !DILocation(line: 477, scope: !90)
!230 = !DILocation(line: 478, column: 17, scope: !90)
!231 = !DILocation(line: 478, scope: !90)
!232 = !DILocation(line: 479, column: 17, scope: !90)
!233 = !DILocation(line: 479, scope: !90)
!234 = !DILocation(line: 493, column: 17, scope: !90)
!235 = !DILocation(line: 482, column: 34, scope: !90)
!236 = !DILocation(line: 488, column: 35, scope: !90)
!237 = !DILocation(line: 497, column: 17, scope: !90)
!238 = !DILocation(line: 500, column: 17, scope: !90)
!239 = !DILocation(line: 500, scope: !90)
!240 = !DILocation(line: 502, column: 17, scope: !90)
!241 = !DILocation(line: 507, column: 17, scope: !90)
!242 = !DILocation(line: 507, scope: !90)
!243 = !DILocation(line: 513, column: 25, scope: !90)
!244 = !DILocation(line: 510, column: 25, scope: !90)
!245 = !DILocation(line: 519, column: 17, scope: !90)
!246 = !DILocation(line: 538, column: 17, scope: !90)
!247 = !DILocation(line: 526, column: 17, scope: !90)
!248 = !DILocation(line: 526, scope: !90)
!249 = !DILocation(line: 527, column: 17, scope: !90)
!250 = !DILocation(line: 527, scope: !90)
!251 = !DILocation(line: 594, column: 17, scope: !90)
!252 = !DILocation(line: 545, column: 17, scope: !90)
!253 = !DILocation(line: 545, scope: !90)
!254 = !DILocation(line: 548, column: 17, scope: !90)
!255 = !DILocation(line: 548, scope: !90)
!256 = !DILocation(line: 549, column: 17, scope: !90)
!257 = !DILocation(line: 549, scope: !90)
!258 = !DILocation(line: 550, column: 17, scope: !90)
!259 = !DILocation(line: 550, scope: !90)
!260 = !DILocation(line: 551, column: 17, scope: !90)
!261 = !DILocation(line: 551, scope: !90)
!262 = !DILocation(line: 553, column: 17, scope: !90)
!263 = !DILocation(line: 554, column: 21, scope: !90)
!264 = !DILocation(line: 554, scope: !90)
!265 = !DILocation(line: 555, column: 21, scope: !90)
!266 = !DILocation(line: 555, scope: !90)
!267 = !DILocation(line: 586, column: 25, scope: !90)
!268 = !DILocation(line: 570, column: 41, scope: !90)
!269 = !DILocation(line: 559, column: 68, scope: !90)
!270 = !DILocation(line: 562, column: 29, scope: !90)
!271 = !DILocation(line: 562, scope: !90)
!272 = !DILocation(line: 564, column: 58, scope: !90)
!273 = !DILocation(line: 563, column: 56, scope: !90)
!274 = !DILocation(line: 586, scope: !90)
!275 = !DILocation(line: 598, column: 17, scope: !90)
!276 = !DILocation(line: 601, column: 17, scope: !90)
!277 = !DILocation(line: 601, scope: !90)
!278 = !DILocation(line: 602, column: 38, scope: !90)
!279 = !DILocation(line: 604, column: 38, scope: !90)
!280 = !DILocation(line: 605, column: 17, scope: !90)
!281 = !DILocation(line: 610, column: 17, scope: !90)
!282 = !DILocation(line: 614, column: 17, scope: !90)
!283 = !DILocation(line: 617, column: 17, scope: !90)
!284 = !DILocation(line: 622, column: 17, scope: !90)
!285 = !DILocation(line: 622, scope: !90)
!286 = !DILocation(line: 623, column: 17, scope: !90)
!287 = !DILocation(line: 623, scope: !90)
!288 = !DILocation(line: 624, column: 17, scope: !90)
!289 = !DILocation(line: 624, scope: !90)
!290 = !DILocation(line: 626, column: 17, scope: !90)
!291 = !DILocation(line: 626, scope: !90)
!292 = distinct !DISubprogram(name: "Checker.check_unused_result", linkageName: "Checker.check_unused_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !293)
!293 = !{!294}
!294 = !DILocalVariable(name: "kind", scope: !292, file: !1, line: 738, type: !7)
!295 = !DILocation(line: 711, column: 9, scope: !296)
!296 = distinct !DISubprogram(name: "Checker.join_names", linkageName: "Checker.join_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !297)
!297 = !{!298, !299, !300}
!298 = !DILocalVariable(name: "result", scope: !296, file: !1, line: 701, type: !7)
!299 = !DILocalVariable(name: "count", scope: !296, file: !1, line: 702, type: !7)
!300 = !DILocalVariable(name: "i", scope: !296, file: !1, line: 703, type: !7)
!301 = !DILocation(line: 750, column: 29, scope: !292)
!302 = !DILocation(line: 738, column: 25, scope: !292)
!303 = !DILocation(line: 738, scope: !292)
!304 = !DILocation(line: 739, column: 51, scope: !292)
!305 = !DILocation(line: 742, column: 29, scope: !292)
!306 = !DILocation(line: 746, column: 29, scope: !292)
!307 = distinct !DISubprogram(name: "Checker.emit_effect_error", linkageName: "Checker.emit_effect_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!308 = distinct !DISubprogram(name: "Checker.emit_ffi_unsafe_error", linkageName: "Checker.emit_ffi_unsafe_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !309)
!309 = !{!310}
!310 = !DILocalVariable(name: "msg", scope: !308, file: !1, line: 645, type: !7)
!311 = !DILocation(line: 645, column: 9, scope: !308)
!312 = !DILocation(line: 645, scope: !308)
!313 = distinct !DISubprogram(name: "Checker.check_exhaustive_coverage", linkageName: "Checker.check_exhaustive_coverage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315, !316, !317, !318, !319, !320, !321, !322}
!315 = !DILocalVariable(name: "missing", scope: !313, file: !1, line: 656, type: !7)
!316 = !DILocalVariable(name: "variants", scope: !313, file: !1, line: 657, type: !7)
!317 = !DILocalVariable(name: "vcount", scope: !313, file: !1, line: 658, type: !7)
!318 = !DILocalVariable(name: "vi", scope: !313, file: !1, line: 659, type: !7)
!319 = !DILocalVariable(name: "v", scope: !313, file: !1, line: 661, type: !7)
!320 = !DILocalVariable(name: "vname", scope: !313, file: !1, line: 662, type: !7)
!321 = !DILocalVariable(name: "missing_str", scope: !313, file: !1, line: 669, type: !7)
!322 = !DILocalVariable(name: "tname", scope: !313, file: !1, line: 683, type: !7)
!323 = !DILocation(line: 683, column: 17, scope: !313)
!324 = !DILocation(line: 656, column: 17, scope: !313)
!325 = !DILocation(line: 656, scope: !313)
!326 = !DILocation(line: 657, column: 17, scope: !313)
!327 = !DILocation(line: 657, scope: !313)
!328 = !DILocation(line: 658, column: 17, scope: !313)
!329 = !DILocation(line: 658, scope: !313)
!330 = !DILocation(line: 659, column: 17, scope: !313)
!331 = !DILocation(line: 659, scope: !313)
!332 = !DILocation(line: 660, column: 17, scope: !313)
!333 = !DILocation(line: 669, column: 21, scope: !313)
!334 = !DILocation(line: 661, column: 21, scope: !313)
!335 = !DILocation(line: 661, scope: !313)
!336 = !DILocation(line: 662, column: 21, scope: !313)
!337 = !DILocation(line: 662, scope: !313)
!338 = !DILocation(line: 666, column: 24, scope: !313)
!339 = !DILocation(line: 669, scope: !313)
!340 = !DILocation(line: 683, scope: !313)
!341 = distinct !DISubprogram(name: "Checker.is_variant_covered", linkageName: "Checker.is_variant_covered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !342)
!342 = !{!343, !344, !345}
!343 = !DILocalVariable(name: "count", scope: !341, file: !1, line: 690, type: !7)
!344 = !DILocalVariable(name: "i", scope: !341, file: !1, line: 691, type: !7)
!345 = !DILocalVariable(name: "c", scope: !341, file: !1, line: 693, type: !7)
!346 = !DILocation(line: 690, column: 9, scope: !341)
!347 = !DILocation(line: 690, scope: !341)
!348 = !DILocation(line: 691, column: 9, scope: !341)
!349 = !DILocation(line: 691, scope: !341)
!350 = !DILocation(line: 692, column: 9, scope: !341)
!351 = !DILocation(line: 693, column: 13, scope: !341)
!352 = !DILocation(line: 693, scope: !341)
!353 = !DILocation(line: 697, column: 9, scope: !341)
!354 = !DILocation(line: 694, column: 34, scope: !341)
!355 = !DILocation(line: 695, column: 15, scope: !341)
!356 = !DILocation(line: 701, column: 9, scope: !296)
!357 = !DILocation(line: 701, scope: !296)
!358 = !DILocation(line: 702, column: 9, scope: !296)
!359 = !DILocation(line: 702, scope: !296)
!360 = !DILocation(line: 703, column: 9, scope: !296)
!361 = !DILocation(line: 703, scope: !296)
!362 = !DILocation(line: 704, column: 9, scope: !296)
!363 = !DILocation(line: 706, column: 24, scope: !296)
!364 = !DILocation(line: 708, column: 20, scope: !296)
!365 = !DILocation(line: 709, column: 15, scope: !296)
!366 = distinct !DISubprogram(name: "Checker.emit_non_exhaustive_enum", linkageName: "Checker.emit_non_exhaustive_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!367 = distinct !DISubprogram(name: "Checker.check_bool_exhaustive", linkageName: "Checker.check_bool_exhaustive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!368 = distinct !DISubprogram(name: "Checker.emit_wildcard_required", linkageName: "Checker.emit_wildcard_required", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
