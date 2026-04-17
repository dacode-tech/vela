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
@.vstr.48 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.51 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"non-exhaustive match on 'bool': missing 'true'\00" }>
@.vstr.52 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"non-exhaustive match on 'bool': missing 'false'\00" }>
@.vstr.53 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"non-exhaustive match on '\00" }>
@.vstr.54 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"': missing variants: \00" }>
@.vstr.55 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"match on '\00" }>
@.vstr.56 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"' requires a wildcard '_' pattern\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.58 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.59 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unused Result from '\00" }>
@.vstr.60 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' must be handled\00" }>
@.vstr.61 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.62 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unused Option from '\00" }>
@.vstr.63 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' must be handled\00" }>
@.vstr.64 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.65 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unused return value from '\00" }>
@.vstr.66 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"' must be used (@must_use)\00" }>
@.vstr.67 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unused return value from '\00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>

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

match.end:                                        ; preds = %match.next1141, %match.end781, %match.end415, %match.end273, %match.end44
  %match.val1204 = load i64, ptr %match.res, align 8, !dbg !137
  ret i64 %match.val1204, !dbg !137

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
  %ctor.ptr60 = call ptr @Expr.IntLit(), !dbg !138
  %ctag.ptr61 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr60, i32 0, i32 0, !dbg !138
  %ctag.i862 = load i8, ptr %ctag.ptr61, align 1, !dbg !138
  %ctag63 = zext i8 %ctag.i862 to i64, !dbg !138
  %match.cmp64 = icmp eq i64 %tag, %ctag63, !dbg !138
  br i1 %match.cmp64, label %match.arm59, label %match.next65, !dbg !138

then:                                             ; preds = %match.arm
  %call = call i64 @mk_void(), !dbg !139
  ret i64 %call, !dbg !139

else:                                             ; preds = %match.arm
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !140
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !140
  %fget4 = call i64 @Checker.__field_get_locals(ptr %xm.ptr3), !dbg !140
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !140
  %fget6 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr5), !dbg !140
  %call7 = call i64 @Map.get(i64 %fget4, i64 %fget6), !dbg !140
  %local = alloca i64, align 8, !dbg !140
  store i64 %call7, ptr %local, align 8, !dbg !140
    #dbg_declare(ptr %local, !92, !DIExpression(), !141)
  %match.res8 = alloca i64, align 8, !dbg !140
  store i64 0, ptr %match.res8, align 8, !dbg !140
  %tag9 = and i64 %call7, 255, !dbg !140
  %tag.val = call i64 @Option.Some(), !dbg !140
  %match.cmp12 = icmp eq i64 %tag9, %tag.val, !dbg !140
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !140

match.end10:                                      ; preds = %match.arm15, %match.next13
  %match.val = load i64, ptr %match.res8, align 8, !dbg !142
  %self18 = load i64, ptr %self, align 8, !dbg !143
  %xm.ptr19 = inttoptr i64 %self18 to ptr, !dbg !143
  %fget20 = call i64 @Checker.__field_get_types(ptr %xm.ptr19), !dbg !143
  %xm.ptr21 = inttoptr i64 %payload to ptr, !dbg !143
  %fget22 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr21), !dbg !143
  %call23 = call i64 @Map.get(i64 %fget20, i64 %fget22), !dbg !143
  %ty = alloca i64, align 8, !dbg !143
  store i64 %call23, ptr %ty, align 8, !dbg !143
    #dbg_declare(ptr %ty, !93, !DIExpression(), !144)
  %match.res24 = alloca i64, align 8, !dbg !143
  store i64 0, ptr %match.res24, align 8, !dbg !143
  %tag25 = and i64 %call23, 255, !dbg !143
  %tag.val28 = call i64 @Option.Some(), !dbg !143
  %match.cmp29 = icmp eq i64 %tag25, %tag.val28, !dbg !143
  br i1 %match.cmp29, label %match.arm27, label %match.next30, !dbg !143

match.arm11:                                      ; preds = %merge
  %payload14 = ashr i64 %call7, 8, !dbg !140
  ret i64 %payload14, !dbg !142

match.next13:                                     ; preds = %merge
  %tag.val16 = call i64 @Option.None(), !dbg !142
  %match.cmp17 = icmp eq i64 %tag9, %tag.val16, !dbg !142
  br i1 %match.cmp17, label %match.arm15, label %match.end10, !dbg !142

match.arm15:                                      ; preds = %match.next13
  br label %match.end10, !dbg !142

match.end26:                                      ; preds = %match.arm32, %match.next30
  %match.val35 = load i64, ptr %match.res24, align 8, !dbg !145
  %self36 = load i64, ptr %self, align 8, !dbg !146
  %xm.ptr37 = inttoptr i64 %self36 to ptr, !dbg !146
  %fget38 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr37), !dbg !146
  %xm.ptr39 = inttoptr i64 %payload to ptr, !dbg !146
  %fget40 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr39), !dbg !146
  %call41 = call i64 @Map.get(i64 %fget38, i64 %fget40), !dbg !146
  %fi = alloca i64, align 8, !dbg !146
  store i64 %call41, ptr %fi, align 8, !dbg !146
    #dbg_declare(ptr %fi, !94, !DIExpression(), !147)
  %match.res42 = alloca i64, align 8, !dbg !146
  store i64 0, ptr %match.res42, align 8, !dbg !146
  %tag43 = and i64 %call41, 255, !dbg !146
  %tag.val46 = call i64 @Option.Some(), !dbg !146
  %match.cmp47 = icmp eq i64 %tag43, %tag.val46, !dbg !146
  br i1 %match.cmp47, label %match.arm45, label %match.next48, !dbg !146

match.arm27:                                      ; preds = %match.end10
  %payload31 = ashr i64 %call23, 8, !dbg !143
  ret i64 %payload31, !dbg !145

match.next30:                                     ; preds = %match.end10
  %tag.val33 = call i64 @Option.None(), !dbg !145
  %match.cmp34 = icmp eq i64 %tag25, %tag.val33, !dbg !145
  br i1 %match.cmp34, label %match.arm32, label %match.end26, !dbg !145

match.arm32:                                      ; preds = %match.next30
  br label %match.end26, !dbg !145

match.end44:                                      ; preds = %match.next48
  %match.val58 = load i64, ptr %match.res42, align 8, !dbg !138
  store i64 %match.val58, ptr %match.res, align 8, !dbg !138
  br label %match.end, !dbg !138

match.arm45:                                      ; preds = %match.end26
  %payload49 = ashr i64 %call41, 8, !dbg !146
  ret i64 %payload49, !dbg !148

match.next48:                                     ; preds = %match.end26
  %tag.val51 = call i64 @Option.None(), !dbg !148
  %match.cmp52 = icmp eq i64 %tag43, %tag.val51, !dbg !148
  br i1 %match.cmp52, label %match.arm50, label %match.end44, !dbg !148

match.arm50:                                      ; preds = %match.next48
  %self53 = load i64, ptr %self, align 8, !dbg !148
  %xm.ptr54 = inttoptr i64 %payload to ptr, !dbg !148
  %fget55 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr54), !dbg !148
  %call56 = call i64 @Checker.error(i64 %self53, i64 %fget55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !148
  %call57 = call i64 @mk_void(), !dbg !138
  ret i64 %call57, !dbg !138

match.arm59:                                      ; preds = %match.next
  %subj.ptr266 = inttoptr i64 %v.i64 to ptr, !dbg !138
  %pay.ptr67 = getelementptr inbounds nuw %Expr, ptr %subj.ptr266, i32 0, i32 1, !dbg !138
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !138
  %call69 = call i64 @mk_i64(), !dbg !149
  ret i64 %call69, !dbg !149

match.next65:                                     ; preds = %match.next
  %ctor.ptr71 = call ptr @Expr.FloatLit(), !dbg !149
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !149
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !149
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !149
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !149
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !149

match.arm70:                                      ; preds = %match.next65
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !149
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !149
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !149
  %call80 = call i64 @mk_f64(), !dbg !150
  ret i64 %call80, !dbg !150

match.next76:                                     ; preds = %match.next65
  %ctor.ptr82 = call ptr @Expr.StringLit(), !dbg !150
  %ctag.ptr83 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr82, i32 0, i32 0, !dbg !150
  %ctag.i884 = load i8, ptr %ctag.ptr83, align 1, !dbg !150
  %ctag85 = zext i8 %ctag.i884 to i64, !dbg !150
  %match.cmp86 = icmp eq i64 %tag, %ctag85, !dbg !150
  br i1 %match.cmp86, label %match.arm81, label %match.next87, !dbg !150

match.arm81:                                      ; preds = %match.next76
  %subj.ptr288 = inttoptr i64 %v.i64 to ptr, !dbg !150
  %pay.ptr89 = getelementptr inbounds nuw %Expr, ptr %subj.ptr288, i32 0, i32 1, !dbg !150
  %payload90 = load i64, ptr %pay.ptr89, align 8, !dbg !150
  %call91 = call i64 @mk_string(), !dbg !151
  ret i64 %call91, !dbg !151

match.next87:                                     ; preds = %match.next76
  %ctor.ptr93 = call ptr @Expr.BoolLit(), !dbg !151
  %ctag.ptr94 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr93, i32 0, i32 0, !dbg !151
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !151
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !151
  %match.cmp97 = icmp eq i64 %tag, %ctag96, !dbg !151
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !151

match.arm92:                                      ; preds = %match.next87
  %subj.ptr299 = inttoptr i64 %v.i64 to ptr, !dbg !151
  %pay.ptr100 = getelementptr inbounds nuw %Expr, ptr %subj.ptr299, i32 0, i32 1, !dbg !151
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !151
  %call102 = call i64 @mk_bool(), !dbg !152
  ret i64 %call102, !dbg !152

match.next98:                                     ; preds = %match.next87
  %ctor.ptr104 = call ptr @Expr.Binary(), !dbg !152
  %ctag.ptr105 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr104, i32 0, i32 0, !dbg !152
  %ctag.i8106 = load i8, ptr %ctag.ptr105, align 1, !dbg !152
  %ctag107 = zext i8 %ctag.i8106 to i64, !dbg !152
  %match.cmp108 = icmp eq i64 %tag, %ctag107, !dbg !152
  br i1 %match.cmp108, label %match.arm103, label %match.next109, !dbg !152

match.arm103:                                     ; preds = %match.next98
  %subj.ptr2110 = inttoptr i64 %v.i64 to ptr, !dbg !152
  %pay.ptr111 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2110, i32 0, i32 1, !dbg !152
  %payload112 = load i64, ptr %pay.ptr111, align 8, !dbg !152
  %self113 = load i64, ptr %self, align 8, !dbg !153
  %xm.ptr114 = inttoptr i64 %payload112 to ptr, !dbg !153
  %fget115 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr114), !dbg !153
  %a.ptr = inttoptr i64 %self113 to ptr, !dbg !153
  %a.ptr116 = inttoptr i64 %fget115 to ptr, !dbg !153
  %call117 = call ptr @Checker.check_expr(ptr %a.ptr, ptr %a.ptr116), !dbg !153
  %r.nat = ptrtoint ptr %call117 to i64, !dbg !153
  %lt = alloca i64, align 8, !dbg !153
  store i64 %r.nat, ptr %lt, align 8, !dbg !153
    #dbg_declare(ptr %lt, !95, !DIExpression(), !154)
  %self118 = load i64, ptr %self, align 8, !dbg !155
  %xm.ptr119 = inttoptr i64 %payload112 to ptr, !dbg !155
  %fget120 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr119), !dbg !155
  %a.ptr121 = inttoptr i64 %self118 to ptr, !dbg !155
  %a.ptr122 = inttoptr i64 %fget120 to ptr, !dbg !155
  %call123 = call ptr @Checker.check_expr(ptr %a.ptr121, ptr %a.ptr122), !dbg !155
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !155
  %rt = alloca i64, align 8, !dbg !155
  store i64 %r.nat124, ptr %rt, align 8, !dbg !155
    #dbg_declare(ptr %rt, !96, !DIExpression(), !156)
  %self125 = load i64, ptr %self, align 8, !dbg !155
  %call126 = call i64 @Checker.check_mixed_precedence(i64 %self125, i64 %payload112), !dbg !155
  %xm.ptr127 = inttoptr i64 %payload112 to ptr, !dbg !155
  %fget128 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr127), !dbg !155
  %match.res129 = alloca i64, align 8, !dbg !155
  store i64 0, ptr %match.res129, align 8, !dbg !155
  %tag130 = and i64 %fget128, 255, !dbg !155
  %tag.val133 = call i64 @TokenKind.KwAnd(), !dbg !155
  %match.cmp134 = icmp eq i64 %tag130, %tag.val133, !dbg !155
  br i1 %match.cmp134, label %match.arm132, label %match.next135, !dbg !155

match.next109:                                    ; preds = %match.next98
  %ctor.ptr253 = call ptr @Expr.Unary(), !dbg !157
  %ctag.ptr254 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr253, i32 0, i32 0, !dbg !157
  %ctag.i8255 = load i8, ptr %ctag.ptr254, align 1, !dbg !157
  %ctag256 = zext i8 %ctag.i8255 to i64, !dbg !157
  %match.cmp257 = icmp eq i64 %tag, %ctag256, !dbg !157
  br i1 %match.cmp257, label %match.arm252, label %match.next258, !dbg !157

match.end131:                                     ; preds = %match.arm236
  %match.val239 = load i64, ptr %match.res129, align 8, !dbg !158
  %call240 = call i64 @compatible(i64 %r.nat, i64 %r.nat124), !dbg !158
  %not.cmp241 = icmp eq i64 %call240, 0, !dbg !158
  %not242 = zext i1 %not.cmp241 to i64, !dbg !158
  %cond243 = trunc i64 %not242 to i1, !dbg !158
  br i1 %cond243, label %then244, label %else245, !dbg !158

match.arm132:                                     ; preds = %match.arm103
  %call136 = call i64 @mk_bool(), !dbg !159
  %bool_t = alloca i64, align 8, !dbg !159
  store i64 %call136, ptr %bool_t, align 8, !dbg !159
    #dbg_declare(ptr %bool_t, !97, !DIExpression(), !160)
  %call137 = call i64 @types_equal(i64 %r.nat, i64 %call136), !dbg !159
  %not.cmp = icmp eq i64 %call137, 0, !dbg !159
  %not = zext i1 %not.cmp to i64, !dbg !159
  %cond138 = trunc i64 %not to i1, !dbg !159
  br i1 %cond138, label %then139, label %else140, !dbg !159

match.next135:                                    ; preds = %match.arm103
  %tag.val160 = call i64 @TokenKind.KwOr(), !dbg !161
  %match.cmp161 = icmp eq i64 %tag130, %tag.val160, !dbg !161
  br i1 %match.cmp161, label %match.arm159, label %match.next162, !dbg !161

then139:                                          ; preds = %match.arm132
  %self142 = load i64, ptr %self, align 8, !dbg !159
  %xm.ptr143 = inttoptr i64 %payload112 to ptr, !dbg !159
  %fget144 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr143), !dbg !159
  %call145 = call i64 @Checker.error(i64 %self142, i64 %fget144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !159
  br label %merge141, !dbg !159

else140:                                          ; preds = %match.arm132
  br label %merge141, !dbg !159

merge141:                                         ; preds = %else140, %then139
  %ifval = phi i64 [ %call145, %then139 ], [ 0, %else140 ], !dbg !159
  %call146 = call i64 @types_equal(i64 %r.nat124, i64 %call136), !dbg !159
  %not.cmp147 = icmp eq i64 %call146, 0, !dbg !159
  %not148 = zext i1 %not.cmp147 to i64, !dbg !159
  %cond149 = trunc i64 %not148 to i1, !dbg !159
  br i1 %cond149, label %then150, label %else151, !dbg !159

then150:                                          ; preds = %merge141
  %self153 = load i64, ptr %self, align 8, !dbg !159
  %xm.ptr154 = inttoptr i64 %payload112 to ptr, !dbg !159
  %fget155 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr154), !dbg !159
  %call156 = call i64 @Checker.error(i64 %self153, i64 %fget155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !159
  br label %merge152, !dbg !159

else151:                                          ; preds = %merge141
  br label %merge152, !dbg !159

merge152:                                         ; preds = %else151, %then150
  %ifval157 = phi i64 [ %call156, %then150 ], [ 0, %else151 ], !dbg !159
  %call158 = call i64 @mk_bool(), !dbg !161
  ret i64 %call158, !dbg !161

match.arm159:                                     ; preds = %match.next135
  %call163 = call i64 @mk_bool(), !dbg !162
  %bool_t164 = alloca i64, align 8, !dbg !162
  store i64 %call163, ptr %bool_t164, align 8, !dbg !162
    #dbg_declare(ptr %bool_t164, !98, !DIExpression(), !163)
  %call165 = call i64 @types_equal(i64 %r.nat, i64 %call163), !dbg !162
  %not.cmp166 = icmp eq i64 %call165, 0, !dbg !162
  %not167 = zext i1 %not.cmp166 to i64, !dbg !162
  %cond168 = trunc i64 %not167 to i1, !dbg !162
  br i1 %cond168, label %then169, label %else170, !dbg !162

match.next162:                                    ; preds = %match.next135
  %tag.val191 = call i64 @TokenKind.Eq(), !dbg !164
  %match.cmp192 = icmp eq i64 %tag130, %tag.val191, !dbg !164
  br i1 %match.cmp192, label %match.arm190, label %match.next193, !dbg !164

then169:                                          ; preds = %match.arm159
  %self172 = load i64, ptr %self, align 8, !dbg !162
  %xm.ptr173 = inttoptr i64 %payload112 to ptr, !dbg !162
  %fget174 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr173), !dbg !162
  %call175 = call i64 @Checker.error(i64 %self172, i64 %fget174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !162
  br label %merge171, !dbg !162

else170:                                          ; preds = %match.arm159
  br label %merge171, !dbg !162

merge171:                                         ; preds = %else170, %then169
  %ifval176 = phi i64 [ %call175, %then169 ], [ 0, %else170 ], !dbg !162
  %call177 = call i64 @types_equal(i64 %r.nat124, i64 %call163), !dbg !162
  %not.cmp178 = icmp eq i64 %call177, 0, !dbg !162
  %not179 = zext i1 %not.cmp178 to i64, !dbg !162
  %cond180 = trunc i64 %not179 to i1, !dbg !162
  br i1 %cond180, label %then181, label %else182, !dbg !162

then181:                                          ; preds = %merge171
  %self184 = load i64, ptr %self, align 8, !dbg !162
  %xm.ptr185 = inttoptr i64 %payload112 to ptr, !dbg !162
  %fget186 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr185), !dbg !162
  %call187 = call i64 @Checker.error(i64 %self184, i64 %fget186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !162
  br label %merge183, !dbg !162

else182:                                          ; preds = %merge171
  br label %merge183, !dbg !162

merge183:                                         ; preds = %else182, %then181
  %ifval188 = phi i64 [ %call187, %then181 ], [ 0, %else182 ], !dbg !162
  %call189 = call i64 @mk_bool(), !dbg !164
  ret i64 %call189, !dbg !164

match.arm190:                                     ; preds = %match.next162
  %self194 = load i64, ptr %self, align 8, !dbg !164
  %xm.ptr195 = inttoptr i64 %payload112 to ptr, !dbg !164
  %fget196 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr195), !dbg !164
  %call197 = call i64 @Checker.check_secret_forbidden_ops(i64 %self194, i64 %fget196, i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !164
  %self198 = load i64, ptr %self, align 8, !dbg !164
  %xm.ptr199 = inttoptr i64 %payload112 to ptr, !dbg !164
  %fget200 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr199), !dbg !164
  %call201 = call i64 @Checker.check_secret_forbidden_ops(i64 %self198, i64 %fget200, i64 %r.nat124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !164
  %call202 = call i64 @mk_bool(), !dbg !165
  ret i64 %call202, !dbg !165

match.next193:                                    ; preds = %match.next162
  %tag.val204 = call i64 @TokenKind.NotEq(), !dbg !165
  %match.cmp205 = icmp eq i64 %tag130, %tag.val204, !dbg !165
  br i1 %match.cmp205, label %match.arm203, label %match.next206, !dbg !165

match.arm203:                                     ; preds = %match.next193
  %self207 = load i64, ptr %self, align 8, !dbg !165
  %xm.ptr208 = inttoptr i64 %payload112 to ptr, !dbg !165
  %fget209 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr208), !dbg !165
  %call210 = call i64 @Checker.check_secret_forbidden_ops(i64 %self207, i64 %fget209, i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !165
  %self211 = load i64, ptr %self, align 8, !dbg !165
  %xm.ptr212 = inttoptr i64 %payload112 to ptr, !dbg !165
  %fget213 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr212), !dbg !165
  %call214 = call i64 @Checker.check_secret_forbidden_ops(i64 %self211, i64 %fget213, i64 %r.nat124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !165
  %call215 = call i64 @mk_bool(), !dbg !166
  ret i64 %call215, !dbg !166

match.next206:                                    ; preds = %match.next193
  %tag.val217 = call i64 @TokenKind.Lt(), !dbg !166
  %match.cmp218 = icmp eq i64 %tag130, %tag.val217, !dbg !166
  br i1 %match.cmp218, label %match.arm216, label %match.next219, !dbg !166

match.arm216:                                     ; preds = %match.next206
  %call220 = call i64 @mk_bool(), !dbg !167
  ret i64 %call220, !dbg !167

match.next219:                                    ; preds = %match.next206
  %tag.val222 = call i64 @TokenKind.Gt(), !dbg !167
  %match.cmp223 = icmp eq i64 %tag130, %tag.val222, !dbg !167
  br i1 %match.cmp223, label %match.arm221, label %match.next224, !dbg !167

match.arm221:                                     ; preds = %match.next219
  %call225 = call i64 @mk_bool(), !dbg !168
  ret i64 %call225, !dbg !168

match.next224:                                    ; preds = %match.next219
  %tag.val227 = call i64 @TokenKind.LtEq(), !dbg !168
  %match.cmp228 = icmp eq i64 %tag130, %tag.val227, !dbg !168
  br i1 %match.cmp228, label %match.arm226, label %match.next229, !dbg !168

match.arm226:                                     ; preds = %match.next224
  %call230 = call i64 @mk_bool(), !dbg !169
  ret i64 %call230, !dbg !169

match.next229:                                    ; preds = %match.next224
  %tag.val232 = call i64 @TokenKind.GtEq(), !dbg !169
  %match.cmp233 = icmp eq i64 %tag130, %tag.val232, !dbg !169
  br i1 %match.cmp233, label %match.arm231, label %match.next234, !dbg !169

match.arm231:                                     ; preds = %match.next229
  %call235 = call i64 @mk_bool(), !dbg !158
  ret i64 %call235, !dbg !158

match.next234:                                    ; preds = %match.next229
  br label %match.arm236, !dbg !158

match.arm236:                                     ; preds = %match.next234
  %self237 = load i64, ptr %self, align 8, !dbg !158
  %call238 = call i64 @Checker.check_overflow(i64 %self237, i64 %payload112, i64 %r.nat, i64 %r.nat124), !dbg !158
  store i64 %call238, ptr %match.res129, align 8, !dbg !158
  br label %match.end131, !dbg !158

then244:                                          ; preds = %match.end131
  %self247 = load i64, ptr %self, align 8, !dbg !158
  %xm.ptr248 = inttoptr i64 %payload112 to ptr, !dbg !158
  %fget249 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr248), !dbg !158
  %call250 = call i64 @Checker.error(i64 %self247, i64 %fget249, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !158
  br label %merge246, !dbg !158

else245:                                          ; preds = %match.end131
  br label %merge246, !dbg !158

merge246:                                         ; preds = %else245, %then244
  %ifval251 = phi i64 [ %call250, %then244 ], [ 0, %else245 ], !dbg !158
  ret i64 %r.nat, !dbg !157

match.arm252:                                     ; preds = %match.next109
  %subj.ptr2259 = inttoptr i64 %v.i64 to ptr, !dbg !157
  %pay.ptr260 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2259, i32 0, i32 1, !dbg !157
  %payload261 = load i64, ptr %pay.ptr260, align 8, !dbg !157
  %self262 = load i64, ptr %self, align 8, !dbg !170
  %xm.ptr263 = inttoptr i64 %payload261 to ptr, !dbg !170
  %fget264 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr263), !dbg !170
  %a.ptr265 = inttoptr i64 %self262 to ptr, !dbg !170
  %a.ptr266 = inttoptr i64 %fget264 to ptr, !dbg !170
  %call267 = call ptr @Checker.check_expr(ptr %a.ptr265, ptr %a.ptr266), !dbg !170
  %r.nat268 = ptrtoint ptr %call267 to i64, !dbg !170
  %xt = alloca i64, align 8, !dbg !170
  store i64 %r.nat268, ptr %xt, align 8, !dbg !170
    #dbg_declare(ptr %xt, !99, !DIExpression(), !171)
  %xm.ptr269 = inttoptr i64 %payload261 to ptr, !dbg !170
  %fget270 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr269), !dbg !170
  %match.res271 = alloca i64, align 8, !dbg !170
  store i64 0, ptr %match.res271, align 8, !dbg !170
  %tag272 = and i64 %fget270, 255, !dbg !170
  %tag.val275 = call i64 @TokenKind.KwNot(), !dbg !170
  %match.cmp276 = icmp eq i64 %tag272, %tag.val275, !dbg !170
  br i1 %match.cmp276, label %match.arm274, label %match.next277, !dbg !170

match.next258:                                    ; preds = %match.next109
  %ctor.ptr307 = call ptr @Expr.Call(), !dbg !172
  %ctag.ptr308 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr307, i32 0, i32 0, !dbg !172
  %ctag.i8309 = load i8, ptr %ctag.ptr308, align 1, !dbg !172
  %ctag310 = zext i8 %ctag.i8309 to i64, !dbg !172
  %match.cmp311 = icmp eq i64 %tag, %ctag310, !dbg !172
  br i1 %match.cmp311, label %match.arm306, label %match.next312, !dbg !172

match.end273:                                     ; No predecessors!
  %match.val305 = load i64, ptr %match.res271, align 8, !dbg !172
  store i64 %match.val305, ptr %match.res, align 8, !dbg !172
  br label %match.end, !dbg !172

match.arm274:                                     ; preds = %match.arm252
  %call278 = call i64 @mk_bool(), !dbg !173
  %bool_t279 = alloca i64, align 8, !dbg !173
  store i64 %call278, ptr %bool_t279, align 8, !dbg !173
    #dbg_declare(ptr %bool_t279, !100, !DIExpression(), !174)
  %call280 = call i64 @compatible(i64 %r.nat268, i64 %call278), !dbg !173
  %not.cmp281 = icmp eq i64 %call280, 0, !dbg !173
  %not282 = zext i1 %not.cmp281 to i64, !dbg !173
  %cond283 = trunc i64 %not282 to i1, !dbg !173
  br i1 %cond283, label %then284, label %else285, !dbg !173

match.next277:                                    ; preds = %match.arm252
  %tag.val294 = call i64 @TokenKind.Minus(), !dbg !175
  %match.cmp295 = icmp eq i64 %tag272, %tag.val294, !dbg !175
  br i1 %match.cmp295, label %match.arm293, label %match.next296, !dbg !175

then284:                                          ; preds = %match.arm274
  %self287 = load i64, ptr %self, align 8, !dbg !173
  %xm.ptr288 = inttoptr i64 %payload261 to ptr, !dbg !173
  %fget289 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr288), !dbg !173
  %call290 = call i64 @Checker.error(i64 %self287, i64 %fget289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !173
  br label %merge286, !dbg !173

else285:                                          ; preds = %match.arm274
  br label %merge286, !dbg !173

merge286:                                         ; preds = %else285, %then284
  %ifval291 = phi i64 [ %call290, %then284 ], [ 0, %else285 ], !dbg !173
  %call292 = call i64 @mk_bool(), !dbg !175
  ret i64 %call292, !dbg !175

match.arm293:                                     ; preds = %match.next277
  ret i64 %r.nat268, !dbg !176

match.next296:                                    ; preds = %match.next277
  %tag.val298 = call i64 @TokenKind.Amp(), !dbg !176
  %match.cmp299 = icmp eq i64 %tag272, %tag.val298, !dbg !176
  br i1 %match.cmp299, label %match.arm297, label %match.next300, !dbg !176

match.arm297:                                     ; preds = %match.next296
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %xm.ptr301 = inttoptr i64 %payload261 to ptr, !dbg !177
  %fget302 = call i64 @UnaryExpr.__field_get_is_mut(ptr %xm.ptr301), !dbg !177
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !177
  store i64 %fget302, ptr %field, align 8, !dbg !177
  %field303 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !177
  store i64 %r.nat268, ptr %field303, align 8, !dbg !177
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !177
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i64), !dbg !177
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !177
  ret i64 %enum.i64, !dbg !177

match.next300:                                    ; preds = %match.next296
  br label %match.arm304, !dbg !177

match.arm304:                                     ; preds = %match.next300
  ret i64 %r.nat268, !dbg !172

match.arm306:                                     ; preds = %match.next258
  %subj.ptr2313 = inttoptr i64 %v.i64 to ptr, !dbg !172
  %pay.ptr314 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2313, i32 0, i32 1, !dbg !172
  %payload315 = load i64, ptr %pay.ptr314, align 8, !dbg !172
  %self316 = load i64, ptr %self, align 8, !dbg !172
  %xm.ptr317 = inttoptr i64 %self316 to ptr, !dbg !172
  %fget318 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr317), !dbg !172
  %and.l = trunc i64 %fget318 to i1, !dbg !172
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !172

match.next312:                                    ; preds = %match.next258
  %ctor.ptr612 = call ptr @Expr.Field(), !dbg !178
  %ctag.ptr613 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr612, i32 0, i32 0, !dbg !178
  %ctag.i8614 = load i8, ptr %ctag.ptr613, align 1, !dbg !178
  %ctag615 = zext i8 %ctag.i8614 to i64, !dbg !178
  %match.cmp616 = icmp eq i64 %tag, %ctag615, !dbg !178
  br i1 %match.cmp616, label %match.arm611, label %match.next617, !dbg !178

and.rhs:                                          ; preds = %match.arm306
  %self319 = load i64, ptr %self, align 8, !dbg !172
  %xm.ptr320 = inttoptr i64 %self319 to ptr, !dbg !172
  %fget321 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr320), !dbg !172
  %eq = icmp eq i64 %fget321, 0, !dbg !172
  %eq.i64 = zext i1 %eq to i64, !dbg !172
  %and.r = trunc i64 %eq.i64 to i1, !dbg !172
  br label %and.merge, !dbg !172

and.merge:                                        ; preds = %and.rhs, %match.arm306
  %and = phi i64 [ 0, %match.arm306 ], [ %eq.i64, %and.rhs ], !dbg !172
  %cond322 = trunc i64 %and to i1, !dbg !172
  br i1 %cond322, label %then323, label %else324, !dbg !172

then323:                                          ; preds = %and.merge
  %xm.ptr326 = inttoptr i64 %payload315 to ptr, !dbg !172
  %fget327 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr326), !dbg !172
  %match.res328 = alloca i64, align 8, !dbg !172
  store i64 0, ptr %match.res328, align 8, !dbg !172
  %is.null329 = icmp eq i64 %fget327, 0, !dbg !172
  br i1 %is.null329, label %tag.null331, label %tag.gep330, !dbg !172

else324:                                          ; preds = %and.merge
  br label %merge325, !dbg !179

merge325:                                         ; preds = %else324, %match.end339
  %ifval401 = phi i64 [ %match.val400, %match.end339 ], [ 0, %else324 ], !dbg !179
  %xm.ptr402 = inttoptr i64 %payload315 to ptr, !dbg !179
  %fget403 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr402), !dbg !179
  %match.res404 = alloca i64, align 8, !dbg !179
  store i64 0, ptr %match.res404, align 8, !dbg !179
  %is.null405 = icmp eq i64 %fget403, 0, !dbg !179
  br i1 %is.null405, label %tag.null407, label %tag.gep406, !dbg !179

tag.gep330:                                       ; preds = %then323
  %subj.ptr333 = inttoptr i64 %fget327 to ptr, !dbg !172
  %tag.ptr334 = getelementptr inbounds nuw %Expr, ptr %subj.ptr333, i32 0, i32 0, !dbg !172
  %tag.i8335 = load i8, ptr %tag.ptr334, align 1, !dbg !172
  %tag.ext336 = zext i8 %tag.i8335 to i64, !dbg !172
  br label %tag.done332, !dbg !172

tag.null331:                                      ; preds = %then323
  %tag.mask337 = and i64 %fget327, 255, !dbg !172
  br label %tag.done332, !dbg !172

tag.done332:                                      ; preds = %tag.null331, %tag.gep330
  %tag338 = phi i64 [ %tag.ext336, %tag.gep330 ], [ %tag.mask337, %tag.null331 ], !dbg !172
  %ctor.ptr341 = call ptr @Expr.Ident(), !dbg !172
  %ctag.ptr342 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr341, i32 0, i32 0, !dbg !172
  %ctag.i8343 = load i8, ptr %ctag.ptr342, align 1, !dbg !172
  %ctag344 = zext i8 %ctag.i8343 to i64, !dbg !172
  %match.cmp345 = icmp eq i64 %tag338, %ctag344, !dbg !172
  br i1 %match.cmp345, label %match.arm340, label %match.next346, !dbg !172

match.end339:                                     ; preds = %match.arm395, %merge356
  %match.val400 = load i64, ptr %match.res328, align 8, !dbg !179
  br label %merge325, !dbg !179

match.arm340:                                     ; preds = %tag.done332
  %subj.ptr2347 = inttoptr i64 %fget327 to ptr, !dbg !172
  %pay.ptr348 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2347, i32 0, i32 1, !dbg !172
  %payload349 = load i64, ptr %pay.ptr348, align 8, !dbg !172
  %xm.ptr350 = inttoptr i64 %payload349 to ptr, !dbg !172
  %fget351 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr350), !dbg !172
  %call352 = call i64 @str_eq(i64 %fget351, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !172
  %cond353 = trunc i64 %call352 to i1, !dbg !172
  br i1 %cond353, label %then354, label %else355, !dbg !172

match.next346:                                    ; preds = %tag.done332
  br label %match.arm395, !dbg !179

then354:                                          ; preds = %match.arm340
  %self357 = load i64, ptr %self, align 8, !dbg !180
  %fset = call i64 @Checker.__field_set_stackless_stack_enabled(i64 %self357, i64 1), !dbg !180
  %call358 = call i64 @Map.new(), !dbg !181
  %self359 = load i64, ptr %self, align 8, !dbg !181
  %fset360 = call i64 @Checker.__field_set_mutables(i64 %self359, i64 %call358), !dbg !181
  br label %merge356, !dbg !181

else355:                                          ; preds = %match.arm340
  %xm.ptr361 = inttoptr i64 %payload349 to ptr, !dbg !181
  %fget362 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr361), !dbg !181
  %call363 = call i64 @str_eq(i64 %fget362, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !181
  %or.l = trunc i64 %call363 to i1, !dbg !181
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !181

merge356:                                         ; preds = %merge370, %then354
  %ifval394 = phi i64 [ %call358, %then354 ], [ %ifval393, %merge370 ], !dbg !179
  store i64 %ifval394, ptr %match.res328, align 8, !dbg !179
  br label %match.end339, !dbg !179

or.rhs:                                           ; preds = %else355
  %xm.ptr364 = inttoptr i64 %payload349 to ptr, !dbg !181
  %fget365 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr364), !dbg !181
  %call366 = call i64 @str_eq(i64 %fget365, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !181
  br label %or.merge, !dbg !181

or.merge:                                         ; preds = %or.rhs, %else355
  %or = phi i64 [ 1, %else355 ], [ %call366, %or.rhs ], !dbg !181
  %cond367 = trunc i64 %or to i1, !dbg !181
  br i1 %cond367, label %then368, label %else369, !dbg !181

then368:                                          ; preds = %or.merge
  br label %merge370, !dbg !181

else369:                                          ; preds = %or.merge
  %self371 = load i64, ptr %self, align 8, !dbg !179
  %xm.ptr372 = inttoptr i64 %self371 to ptr, !dbg !179
  %fget373 = call i64 @Checker.__field_get_stackless_fns(ptr %xm.ptr372), !dbg !179
  %xm.ptr374 = inttoptr i64 %payload349 to ptr, !dbg !179
  %fget375 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr374), !dbg !179
  %call376 = call i64 @Map.get(i64 %fget373, i64 %fget375), !dbg !179
  %callee_stackless = alloca i64, align 8, !dbg !179
  store i64 %call376, ptr %callee_stackless, align 8, !dbg !179
    #dbg_declare(ptr %callee_stackless, !101, !DIExpression(), !182)
  %match.res377 = alloca i64, align 8, !dbg !179
  store i64 0, ptr %match.res377, align 8, !dbg !179
  %tag378 = and i64 %call376, 255, !dbg !179
  %tag.val381 = call i64 @Option.Some(), !dbg !179
  %match.cmp382 = icmp eq i64 %tag378, %tag.val381, !dbg !179
  br i1 %match.cmp382, label %match.arm380, label %match.next383, !dbg !179

merge370:                                         ; preds = %match.end379, %then368
  %ifval393 = phi i64 [ 0, %then368 ], [ %match.val392, %match.end379 ], !dbg !179
  br label %merge356, !dbg !179

match.end379:                                     ; preds = %match.arm385, %match.next383, %match.arm380
  %match.val392 = load i64, ptr %match.res377, align 8, !dbg !179
  br label %merge370, !dbg !179

match.arm380:                                     ; preds = %else369
  %payload384 = ashr i64 %call376, 8, !dbg !179
  br label %match.end379, !dbg !179

match.next383:                                    ; preds = %else369
  %tag.val386 = call i64 @Option.None(), !dbg !179
  %match.cmp387 = icmp eq i64 %tag378, %tag.val386, !dbg !179
  br i1 %match.cmp387, label %match.arm385, label %match.end379, !dbg !179

match.arm385:                                     ; preds = %match.next383
  %self388 = load i64, ptr %self, align 8, !dbg !179
  %xm.ptr389 = inttoptr i64 %payload315 to ptr, !dbg !179
  %fget390 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr389), !dbg !179
  %call391 = call i64 @Checker.error(i64 %self388, i64 %fget390, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !179
  store i64 %call391, ptr %match.res377, align 8, !dbg !179
  br label %match.end379, !dbg !179

match.arm395:                                     ; preds = %match.next346
  %self396 = load i64, ptr %self, align 8, !dbg !179
  %xm.ptr397 = inttoptr i64 %payload315 to ptr, !dbg !179
  %fget398 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr397), !dbg !179
  %call399 = call i64 @Checker.error(i64 %self396, i64 %fget398, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !179
  store i64 %call399, ptr %match.res328, align 8, !dbg !179
  br label %match.end339, !dbg !179

tag.gep406:                                       ; preds = %merge325
  %subj.ptr409 = inttoptr i64 %fget403 to ptr, !dbg !179
  %tag.ptr410 = getelementptr inbounds nuw %Expr, ptr %subj.ptr409, i32 0, i32 0, !dbg !179
  %tag.i8411 = load i8, ptr %tag.ptr410, align 1, !dbg !179
  %tag.ext412 = zext i8 %tag.i8411 to i64, !dbg !179
  br label %tag.done408, !dbg !179

tag.null407:                                      ; preds = %merge325
  %tag.mask413 = and i64 %fget403, 255, !dbg !179
  br label %tag.done408, !dbg !179

tag.done408:                                      ; preds = %tag.null407, %tag.gep406
  %tag414 = phi i64 [ %tag.ext412, %tag.gep406 ], [ %tag.mask413, %tag.null407 ], !dbg !179
  %ctor.ptr417 = call ptr @Expr.Field(), !dbg !179
  %ctag.ptr418 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr417, i32 0, i32 0, !dbg !179
  %ctag.i8419 = load i8, ptr %ctag.ptr418, align 1, !dbg !179
  %ctag420 = zext i8 %ctag.i8419 to i64, !dbg !179
  %match.cmp421 = icmp eq i64 %tag414, %ctag420, !dbg !179
  br i1 %match.cmp421, label %match.arm416, label %match.next422, !dbg !179

match.end415:                                     ; preds = %match.end528
  %match.val610 = load i64, ptr %match.res404, align 8, !dbg !178
  store i64 %match.val610, ptr %match.res, align 8, !dbg !178
  br label %match.end, !dbg !178

match.arm416:                                     ; preds = %tag.done408
  %subj.ptr2423 = inttoptr i64 %fget403 to ptr, !dbg !179
  %pay.ptr424 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2423, i32 0, i32 1, !dbg !179
  %payload425 = load i64, ptr %pay.ptr424, align 8, !dbg !179
  %xm.ptr426 = inttoptr i64 %payload425 to ptr, !dbg !179
  %fget427 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr426), !dbg !179
  %match.res428 = alloca i64, align 8, !dbg !179
  store i64 0, ptr %match.res428, align 8, !dbg !179
  %is.null429 = icmp eq i64 %fget427, 0, !dbg !179
  br i1 %is.null429, label %tag.null431, label %tag.gep430, !dbg !179

match.next422:                                    ; preds = %tag.done408
  %ctor.ptr511 = call ptr @Expr.Ident(), !dbg !183
  %ctag.ptr512 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr511, i32 0, i32 0, !dbg !183
  %ctag.i8513 = load i8, ptr %ctag.ptr512, align 1, !dbg !183
  %ctag514 = zext i8 %ctag.i8513 to i64, !dbg !183
  %match.cmp515 = icmp eq i64 %tag414, %ctag514, !dbg !183
  br i1 %match.cmp515, label %match.arm510, label %match.next516, !dbg !183

tag.gep430:                                       ; preds = %match.arm416
  %subj.ptr433 = inttoptr i64 %fget427 to ptr, !dbg !179
  %tag.ptr434 = getelementptr inbounds nuw %Expr, ptr %subj.ptr433, i32 0, i32 0, !dbg !179
  %tag.i8435 = load i8, ptr %tag.ptr434, align 1, !dbg !179
  %tag.ext436 = zext i8 %tag.i8435 to i64, !dbg !179
  br label %tag.done432, !dbg !179

tag.null431:                                      ; preds = %match.arm416
  %tag.mask437 = and i64 %fget427, 255, !dbg !179
  br label %tag.done432, !dbg !179

tag.done432:                                      ; preds = %tag.null431, %tag.gep430
  %tag438 = phi i64 [ %tag.ext436, %tag.gep430 ], [ %tag.mask437, %tag.null431 ], !dbg !179
  %ctor.ptr441 = call ptr @Expr.Ident(), !dbg !179
  %ctag.ptr442 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr441, i32 0, i32 0, !dbg !179
  %ctag.i8443 = load i8, ptr %ctag.ptr442, align 1, !dbg !179
  %ctag444 = zext i8 %ctag.i8443 to i64, !dbg !179
  %match.cmp445 = icmp eq i64 %tag438, %ctag444, !dbg !179
  br i1 %match.cmp445, label %match.arm440, label %match.next446, !dbg !179

match.end439:                                     ; preds = %match.arm507, %match.end458
  %match.val508 = load i64, ptr %match.res428, align 8, !dbg !184
  %call509 = call i64 @mk_void(), !dbg !183
  ret i64 %call509, !dbg !183

match.arm440:                                     ; preds = %tag.done432
  %subj.ptr2447 = inttoptr i64 %fget427 to ptr, !dbg !179
  %pay.ptr448 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2447, i32 0, i32 1, !dbg !179
  %payload449 = load i64, ptr %pay.ptr448, align 8, !dbg !179
  %self450 = load i64, ptr %self, align 8, !dbg !185
  %xm.ptr451 = inttoptr i64 %self450 to ptr, !dbg !185
  %fget452 = call i64 @Checker.__field_get_locals(ptr %xm.ptr451), !dbg !185
  %xm.ptr453 = inttoptr i64 %payload449 to ptr, !dbg !185
  %fget454 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr453), !dbg !185
  %call455 = call i64 @Map.get(i64 %fget452, i64 %fget454), !dbg !185
  %recv_type = alloca i64, align 8, !dbg !185
  store i64 %call455, ptr %recv_type, align 8, !dbg !185
    #dbg_declare(ptr %recv_type, !102, !DIExpression(), !186)
  %match.res456 = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res456, align 8, !dbg !185
  %tag457 = and i64 %call455, 255, !dbg !185
  %tag.val460 = call i64 @Option.Some(), !dbg !185
  %match.cmp461 = icmp eq i64 %tag457, %tag.val460, !dbg !185
  br i1 %match.cmp461, label %match.arm459, label %match.next462, !dbg !185

match.next446:                                    ; preds = %tag.done432
  br label %match.arm507, !dbg !184

match.end458:                                     ; preds = %match.end484, %match.next462, %merge468
  %match.val506 = load i64, ptr %match.res456, align 8, !dbg !184
  store i64 %match.val506, ptr %match.res428, align 8, !dbg !184
  br label %match.end439, !dbg !184

match.arm459:                                     ; preds = %match.arm440
  %payload463 = ashr i64 %call455, 8, !dbg !185
  %call464 = call i64 @is_secret_type(i64 %payload463), !dbg !185
  %cond465 = trunc i64 %call464 to i1, !dbg !185
  br i1 %cond465, label %then466, label %else467, !dbg !185

match.next462:                                    ; preds = %match.arm440
  %tag.val474 = call i64 @Option.None(), !dbg !187
  %match.cmp475 = icmp eq i64 %tag457, %tag.val474, !dbg !187
  br i1 %match.cmp475, label %match.arm473, label %match.end458, !dbg !187

then466:                                          ; preds = %match.arm459
  %self469 = load i64, ptr %self, align 8, !dbg !187
  %xm.ptr470 = inttoptr i64 %payload425 to ptr, !dbg !187
  %fget471 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr470), !dbg !187
  %call472 = call i64 @Checker.check_secret_method_call(i64 %self469, i64 %fget471, i64 %payload315, i64 %payload463), !dbg !187
  ret i64 %call472, !dbg !187

else467:                                          ; preds = %match.arm459
  br label %merge468, !dbg !187

merge468:                                         ; preds = %else467
  store i64 0, ptr %match.res456, align 8, !dbg !187
  br label %match.end458, !dbg !187

match.arm473:                                     ; preds = %match.next462
  %self476 = load i64, ptr %self, align 8, !dbg !188
  %xm.ptr477 = inttoptr i64 %self476 to ptr, !dbg !188
  %fget478 = call i64 @Checker.__field_get_types(ptr %xm.ptr477), !dbg !188
  %xm.ptr479 = inttoptr i64 %payload449 to ptr, !dbg !188
  %fget480 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr479), !dbg !188
  %call481 = call i64 @Map.get(i64 %fget478, i64 %fget480), !dbg !188
  %type_lookup = alloca i64, align 8, !dbg !188
  store i64 %call481, ptr %type_lookup, align 8, !dbg !188
    #dbg_declare(ptr %type_lookup, !103, !DIExpression(), !189)
  %match.res482 = alloca i64, align 8, !dbg !188
  store i64 0, ptr %match.res482, align 8, !dbg !188
  %tag483 = and i64 %call481, 255, !dbg !188
  %tag.val486 = call i64 @Option.Some(), !dbg !188
  %match.cmp487 = icmp eq i64 %tag483, %tag.val486, !dbg !188
  br i1 %match.cmp487, label %match.arm485, label %match.next488, !dbg !188

match.end484:                                     ; preds = %match.arm502, %match.next488, %merge497
  %match.val505 = load i64, ptr %match.res482, align 8, !dbg !184
  store i64 %match.val505, ptr %match.res456, align 8, !dbg !184
  br label %match.end458, !dbg !184

match.arm485:                                     ; preds = %match.arm473
  %payload489 = ashr i64 %call481, 8, !dbg !188
  %self490 = load i64, ptr %self, align 8, !dbg !188
  %xm.ptr491 = inttoptr i64 %payload449 to ptr, !dbg !188
  %fget492 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr491), !dbg !188
  %call493 = call i64 @Checker.is_secret_type_name(i64 %self490, i64 %fget492), !dbg !188
  %cond494 = trunc i64 %call493 to i1, !dbg !188
  br i1 %cond494, label %then495, label %else496, !dbg !188

match.next488:                                    ; preds = %match.arm473
  %tag.val503 = call i64 @Option.None(), !dbg !184
  %match.cmp504 = icmp eq i64 %tag483, %tag.val503, !dbg !184
  br i1 %match.cmp504, label %match.arm502, label %match.end484, !dbg !184

then495:                                          ; preds = %match.arm485
  %self498 = load i64, ptr %self, align 8, !dbg !184
  %xm.ptr499 = inttoptr i64 %payload425 to ptr, !dbg !184
  %fget500 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr499), !dbg !184
  %call501 = call i64 @Checker.check_secret_method_call(i64 %self498, i64 %fget500, i64 %payload315, i64 %payload489), !dbg !184
  ret i64 %call501, !dbg !184

else496:                                          ; preds = %match.arm485
  br label %merge497, !dbg !184

merge497:                                         ; preds = %else496
  store i64 0, ptr %match.res482, align 8, !dbg !184
  br label %match.end484, !dbg !184

match.arm502:                                     ; preds = %match.next488
  br label %match.end484, !dbg !184

match.arm507:                                     ; preds = %match.next446
  br label %match.end439, !dbg !184

match.arm510:                                     ; preds = %match.next422
  %subj.ptr2517 = inttoptr i64 %fget403 to ptr, !dbg !183
  %pay.ptr518 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2517, i32 0, i32 1, !dbg !183
  %payload519 = load i64, ptr %pay.ptr518, align 8, !dbg !183
  %self520 = load i64, ptr %self, align 8, !dbg !190
  %xm.ptr521 = inttoptr i64 %self520 to ptr, !dbg !190
  %fget522 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr521), !dbg !190
  %xm.ptr523 = inttoptr i64 %payload519 to ptr, !dbg !190
  %fget524 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr523), !dbg !190
  %call525 = call i64 @Map.get(i64 %fget522, i64 %fget524), !dbg !190
  %found = alloca i64, align 8, !dbg !190
  store i64 %call525, ptr %found, align 8, !dbg !190
    #dbg_declare(ptr %found, !104, !DIExpression(), !191)
  %match.res526 = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res526, align 8, !dbg !190
  %tag527 = and i64 %call525, 255, !dbg !190
  %tag.val530 = call i64 @Option.Some(), !dbg !190
  %match.cmp531 = icmp eq i64 %tag527, %tag.val530, !dbg !190
  br i1 %match.cmp531, label %match.arm529, label %match.next532, !dbg !190

match.next516:                                    ; preds = %match.next422
  br label %match.arm608, !dbg !192

match.end528:                                     ; preds = %match.next532
  %match.val607 = load i64, ptr %match.res526, align 8, !dbg !192
  store i64 %match.val607, ptr %match.res404, align 8, !dbg !192
  br label %match.end415, !dbg !192

match.arm529:                                     ; preds = %match.arm510
  %payload533 = ashr i64 %call525, 8, !dbg !190
  %call534 = call i64 @CallExpr.__field_get_type_args(i64 %payload315), !dbg !193
  %ta_list = alloca i64, align 8, !dbg !193
  store i64 %call534, ptr %ta_list, align 8, !dbg !193
    #dbg_declare(ptr %ta_list, !105, !DIExpression(), !194)
  %call535 = call i64 @List.len(i64 %call534), !dbg !195
  %ta_count = alloca i64, align 8, !dbg !195
  store i64 %call535, ptr %ta_count, align 8, !dbg !195
    #dbg_declare(ptr %ta_count, !106, !DIExpression(), !196)
  %tai = alloca i64, align 8, !dbg !197
  store i64 0, ptr %tai, align 8, !dbg !197
    #dbg_declare(ptr %tai, !107, !DIExpression(), !198)
  br label %while.cond, !dbg !199

match.next532:                                    ; preds = %match.arm510
  %tag.val604 = call i64 @Option.None(), !dbg !200
  %match.cmp605 = icmp eq i64 %tag527, %tag.val604, !dbg !200
  br i1 %match.cmp605, label %match.arm603, label %match.end528, !dbg !200

while.cond:                                       ; preds = %merge546, %match.arm529
  %tai536 = load i64, ptr %tai, align 8, !dbg !199
  %lt537 = icmp slt i64 %tai536, %call535, !dbg !199
  %lt.i64 = zext i1 %lt537 to i64, !dbg !199
  %cond538 = trunc i64 %lt.i64 to i1, !dbg !199
  br i1 %cond538, label %while.body, label %while.end, !dbg !199

while.body:                                       ; preds = %while.cond
  %tai539 = load i64, ptr %tai, align 8, !dbg !201
  %idx = call i64 @List.__index(i64 %call534, i64 %tai539), !dbg !201
  %ta = alloca i64, align 8, !dbg !201
  store i64 %idx, ptr %ta, align 8, !dbg !201
    #dbg_declare(ptr %ta, !108, !DIExpression(), !202)
  %self540 = load i64, ptr %self, align 8, !dbg !203
  %call541 = call i64 @Checker.resolve_type_arg_name(i64 %self540, i64 %idx), !dbg !203
  %concrete = alloca i64, align 8, !dbg !203
  store i64 %call541, ptr %concrete, align 8, !dbg !203
    #dbg_declare(ptr %concrete, !109, !DIExpression(), !204)
  %streq542 = call i64 @str_eq(i64 %call541, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !203
  %strne.cmp = icmp eq i64 %streq542, 0, !dbg !203
  %strne = zext i1 %strne.cmp to i64, !dbg !203
  %cond543 = trunc i64 %strne to i1, !dbg !203
  br i1 %cond543, label %then544, label %else545, !dbg !203

while.end:                                        ; preds = %while.cond
  %call556 = call i64 @FuncTypeInfo.__field_get_effects(i64 %payload533), !dbg !205
  %callee_effects = alloca i64, align 8, !dbg !205
  store i64 %call556, ptr %callee_effects, align 8, !dbg !205
    #dbg_declare(ptr %callee_effects, !110, !DIExpression(), !206)
  %call557 = call i64 @List.len(i64 %call556), !dbg !207
  %callee_eff_count = alloca i64, align 8, !dbg !207
  store i64 %call557, ptr %callee_eff_count, align 8, !dbg !207
    #dbg_declare(ptr %callee_eff_count, !111, !DIExpression(), !208)
  %ei = alloca i64, align 8, !dbg !209
  store i64 0, ptr %ei, align 8, !dbg !209
    #dbg_declare(ptr %ei, !112, !DIExpression(), !210)
  br label %while.cond558, !dbg !211

then544:                                          ; preds = %while.body
  %self547 = load i64, ptr %self, align 8, !dbg !203
  %xm.ptr548 = inttoptr i64 %payload519 to ptr, !dbg !203
  %fget549 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr548), !dbg !203
  %tai550 = load i64, ptr %tai, align 8, !dbg !203
  %xm.ptr551 = inttoptr i64 %payload315 to ptr, !dbg !203
  %fget552 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr551), !dbg !203
  %call553 = call i64 @Checker.check_call_bounds(i64 %self547, i64 %fget549, i64 %tai550, i64 %call541, i64 %fget552), !dbg !203
  br label %merge546, !dbg !203

else545:                                          ; preds = %while.body
  br label %merge546, !dbg !203

merge546:                                         ; preds = %else545, %then544
  %ifval554 = phi i64 [ %call553, %then544 ], [ 0, %else545 ], !dbg !203
  %tai555 = load i64, ptr %tai, align 8, !dbg !212
  %add = add i64 %tai555, 1, !dbg !212
  store i64 %add, ptr %tai, align 8, !dbg !212
  br label %while.cond, !dbg !212

while.cond558:                                    ; preds = %merge574, %while.end
  %ei561 = load i64, ptr %ei, align 8, !dbg !211
  %lt562 = icmp slt i64 %ei561, %call557, !dbg !211
  %lt.i64563 = zext i1 %lt562 to i64, !dbg !211
  %cond564 = trunc i64 %lt.i64563 to i1, !dbg !211
  br i1 %cond564, label %while.body559, label %while.end560, !dbg !211

while.body559:                                    ; preds = %while.cond558
  %ei565 = load i64, ptr %ei, align 8, !dbg !213
  %idx566 = call i64 @List.__index(i64 %call556, i64 %ei565), !dbg !213
  %eff = alloca i64, align 8, !dbg !213
  store i64 %idx566, ptr %eff, align 8, !dbg !213
    #dbg_declare(ptr %eff, !113, !DIExpression(), !214)
  %self567 = load i64, ptr %self, align 8, !dbg !213
  %call568 = call i64 @Checker.current_fn_has_effect(i64 %self567, i64 %idx566), !dbg !213
  %eq569 = icmp eq i64 %call568, 0, !dbg !213
  %eq.i64570 = zext i1 %eq569 to i64, !dbg !213
  %cond571 = trunc i64 %eq.i64570 to i1, !dbg !213
  br i1 %cond571, label %then572, label %else573, !dbg !213

while.end560:                                     ; preds = %while.cond558
  %self587 = load i64, ptr %self, align 8, !dbg !215
  %xm.ptr588 = inttoptr i64 %payload519 to ptr, !dbg !215
  %fget589 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr588), !dbg !215
  %call590 = call i64 @Checker.is_deprecated(i64 %self587, i64 %fget589), !dbg !215
  %cond591 = trunc i64 %call590 to i1, !dbg !215
  br i1 %cond591, label %then592, label %else593, !dbg !215

then572:                                          ; preds = %while.body559
  %self575 = load i64, ptr %self, align 8, !dbg !213
  %xm.ptr576 = inttoptr i64 %payload315 to ptr, !dbg !213
  %fget577 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr576), !dbg !213
  %xm.ptr578 = inttoptr i64 %payload519 to ptr, !dbg !213
  %fget579 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr578), !dbg !213
  %a.ptr580 = inttoptr i64 %self575 to ptr, !dbg !213
  %a.ptr581 = inttoptr i64 %fget577 to ptr, !dbg !213
  %a.ptr582 = inttoptr i64 %fget579 to ptr, !dbg !213
  %a.ptr583 = inttoptr i64 %idx566 to ptr, !dbg !213
  call void @Checker.emit_effect_error(ptr %a.ptr580, ptr %a.ptr581, ptr %a.ptr582, ptr %a.ptr583), !dbg !213
  br label %merge574, !dbg !213

else573:                                          ; preds = %while.body559
  br label %merge574, !dbg !213

merge574:                                         ; preds = %else573, %then572
  %ifval584 = phi i64 [ 0, %then572 ], [ 0, %else573 ], !dbg !213
  %ei585 = load i64, ptr %ei, align 8, !dbg !215
  %add586 = add i64 %ei585, 1, !dbg !215
  store i64 %add586, ptr %ei, align 8, !dbg !215
  br label %while.cond558, !dbg !215

then592:                                          ; preds = %while.end560
  %self595 = load i64, ptr %self, align 8, !dbg !215
  %xm.ptr596 = inttoptr i64 %payload315 to ptr, !dbg !215
  %fget597 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr596), !dbg !215
  %field598 = call i64 @IdentExpr.__field_get_name(i64 %payload519), !dbg !215
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %field598), !dbg !215
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !215
  %concat599 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64600 = ptrtoint ptr %concat599 to i64, !dbg !215
  %call601 = call i64 @Checker.warning(i64 %self595, i64 %fget597, i64 %concat.i64600), !dbg !215
  br label %merge594, !dbg !215

else593:                                          ; preds = %while.end560
  br label %merge594, !dbg !215

merge594:                                         ; preds = %else593, %then592
  %ifval602 = phi i64 [ %call601, %then592 ], [ 0, %else593 ], !dbg !215
  ret i64 %payload533, !dbg !200

match.arm603:                                     ; preds = %match.next532
  %call606 = call i64 @mk_void(), !dbg !192
  ret i64 %call606, !dbg !192

match.arm608:                                     ; preds = %match.next516
  %call609 = call i64 @mk_void(), !dbg !178
  ret i64 %call609, !dbg !178

match.arm611:                                     ; preds = %match.next312
  %subj.ptr2618 = inttoptr i64 %v.i64 to ptr, !dbg !178
  %pay.ptr619 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2618, i32 0, i32 1, !dbg !178
  %payload620 = load i64, ptr %pay.ptr619, align 8, !dbg !178
  %self621 = load i64, ptr %self, align 8, !dbg !216
  %xm.ptr622 = inttoptr i64 %payload620 to ptr, !dbg !216
  %fget623 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr622), !dbg !216
  %a.ptr624 = inttoptr i64 %self621 to ptr, !dbg !216
  %a.ptr625 = inttoptr i64 %fget623 to ptr, !dbg !216
  %call626 = call ptr @Checker.check_expr(ptr %a.ptr624, ptr %a.ptr625), !dbg !216
  %r.nat627 = ptrtoint ptr %call626 to i64, !dbg !216
  %xt628 = alloca i64, align 8, !dbg !216
  store i64 %r.nat627, ptr %xt628, align 8, !dbg !216
    #dbg_declare(ptr %xt628, !114, !DIExpression(), !217)
  %call629 = call i64 @mk_void(), !dbg !218
  ret i64 %call629, !dbg !218

match.next617:                                    ; preds = %match.next312
  %ctor.ptr631 = call ptr @Expr.Index(), !dbg !218
  %ctag.ptr632 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr631, i32 0, i32 0, !dbg !218
  %ctag.i8633 = load i8, ptr %ctag.ptr632, align 1, !dbg !218
  %ctag634 = zext i8 %ctag.i8633 to i64, !dbg !218
  %match.cmp635 = icmp eq i64 %tag, %ctag634, !dbg !218
  br i1 %match.cmp635, label %match.arm630, label %match.next636, !dbg !218

match.arm630:                                     ; preds = %match.next617
  %subj.ptr2637 = inttoptr i64 %v.i64 to ptr, !dbg !218
  %pay.ptr638 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2637, i32 0, i32 1, !dbg !218
  %payload639 = load i64, ptr %pay.ptr638, align 8, !dbg !218
  %self640 = load i64, ptr %self, align 8, !dbg !219
  %xm.ptr641 = inttoptr i64 %payload639 to ptr, !dbg !219
  %fget642 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr641), !dbg !219
  %a.ptr643 = inttoptr i64 %self640 to ptr, !dbg !219
  %a.ptr644 = inttoptr i64 %fget642 to ptr, !dbg !219
  %call645 = call ptr @Checker.check_expr(ptr %a.ptr643, ptr %a.ptr644), !dbg !219
  %r.nat646 = ptrtoint ptr %call645 to i64, !dbg !219
  %base_type = alloca i64, align 8, !dbg !219
  store i64 %r.nat646, ptr %base_type, align 8, !dbg !219
    #dbg_declare(ptr %base_type, !115, !DIExpression(), !220)
  %self647 = load i64, ptr %self, align 8, !dbg !221
  %xm.ptr648 = inttoptr i64 %payload639 to ptr, !dbg !221
  %fget649 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr648), !dbg !221
  %a.ptr650 = inttoptr i64 %self647 to ptr, !dbg !221
  %a.ptr651 = inttoptr i64 %fget649 to ptr, !dbg !221
  %call652 = call ptr @Checker.check_expr(ptr %a.ptr650, ptr %a.ptr651), !dbg !221
  %r.nat653 = ptrtoint ptr %call652 to i64, !dbg !221
  %index_type = alloca i64, align 8, !dbg !221
  store i64 %r.nat653, ptr %index_type, align 8, !dbg !221
    #dbg_declare(ptr %index_type, !116, !DIExpression(), !222)
  %self654 = load i64, ptr %self, align 8, !dbg !221
  %call655 = call i64 @Checker.check_index_bounds(i64 %self654, i64 %payload639, i64 %r.nat646, i64 %r.nat653), !dbg !221
  %self656 = load i64, ptr %self, align 8, !dbg !223
  %call657 = call i64 @Checker.element_type(i64 %self656, i64 %r.nat646), !dbg !223
  ret i64 %call657, !dbg !223

match.next636:                                    ; preds = %match.next617
  %ctor.ptr659 = call ptr @Expr.Slice(), !dbg !223
  %ctag.ptr660 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr659, i32 0, i32 0, !dbg !223
  %ctag.i8661 = load i8, ptr %ctag.ptr660, align 1, !dbg !223
  %ctag662 = zext i8 %ctag.i8661 to i64, !dbg !223
  %match.cmp663 = icmp eq i64 %tag, %ctag662, !dbg !223
  br i1 %match.cmp663, label %match.arm658, label %match.next664, !dbg !223

match.arm658:                                     ; preds = %match.next636
  %subj.ptr2665 = inttoptr i64 %v.i64 to ptr, !dbg !223
  %pay.ptr666 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2665, i32 0, i32 1, !dbg !223
  %payload667 = load i64, ptr %pay.ptr666, align 8, !dbg !223
  %self668 = load i64, ptr %self, align 8, !dbg !224
  %xm.ptr669 = inttoptr i64 %payload667 to ptr, !dbg !224
  %fget670 = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr669), !dbg !224
  %a.ptr671 = inttoptr i64 %self668 to ptr, !dbg !224
  %a.ptr672 = inttoptr i64 %fget670 to ptr, !dbg !224
  %call673 = call ptr @Checker.check_expr(ptr %a.ptr671, ptr %a.ptr672), !dbg !224
  %r.nat674 = ptrtoint ptr %call673 to i64, !dbg !224
  %base_type675 = alloca i64, align 8, !dbg !224
  store i64 %r.nat674, ptr %base_type675, align 8, !dbg !224
    #dbg_declare(ptr %base_type675, !117, !DIExpression(), !225)
  %low_type = alloca i64, align 8, !dbg !226
  %call676 = call i64 @mk_void(), !dbg !226
  store i64 %call676, ptr %low_type, align 8, !dbg !226
    #dbg_declare(ptr %low_type, !118, !DIExpression(), !227)
  %high_type = alloca i64, align 8, !dbg !228
  %call677 = call i64 @mk_void(), !dbg !228
  store i64 %call677, ptr %high_type, align 8, !dbg !228
    #dbg_declare(ptr %high_type, !119, !DIExpression(), !229)
  %xm.ptr678 = inttoptr i64 %payload667 to ptr, !dbg !228
  %fget679 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr678), !dbg !228
  %match.res680 = alloca i64, align 8, !dbg !228
  store i64 0, ptr %match.res680, align 8, !dbg !228
  %tag681 = and i64 %fget679, 255, !dbg !228
  %tag.val684 = call i64 @Option.Some(), !dbg !228
  %match.cmp685 = icmp eq i64 %tag681, %tag.val684, !dbg !228
  br i1 %match.cmp685, label %match.arm683, label %match.next686, !dbg !228

match.next664:                                    ; preds = %match.next636
  %ctor.ptr721 = call ptr @Expr.Propagate(), !dbg !230
  %ctag.ptr722 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr721, i32 0, i32 0, !dbg !230
  %ctag.i8723 = load i8, ptr %ctag.ptr722, align 1, !dbg !230
  %ctag724 = zext i8 %ctag.i8723 to i64, !dbg !230
  %match.cmp725 = icmp eq i64 %tag, %ctag724, !dbg !230
  br i1 %match.cmp725, label %match.arm720, label %match.next726, !dbg !230

match.end682:                                     ; preds = %match.arm693, %match.next686, %match.arm683
  %match.val696 = load i64, ptr %match.res680, align 8, !dbg !231
  %xm.ptr697 = inttoptr i64 %payload667 to ptr, !dbg !231
  %fget698 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr697), !dbg !231
  %match.res699 = alloca i64, align 8, !dbg !231
  store i64 0, ptr %match.res699, align 8, !dbg !231
  %tag700 = and i64 %fget698, 255, !dbg !231
  %tag.val703 = call i64 @Option.Some(), !dbg !231
  %match.cmp704 = icmp eq i64 %tag700, %tag.val703, !dbg !231
  br i1 %match.cmp704, label %match.arm702, label %match.next705, !dbg !231

match.arm683:                                     ; preds = %match.arm658
  %payload687 = ashr i64 %fget679, 8, !dbg !228
  %self688 = load i64, ptr %self, align 8, !dbg !231
  %a.ptr689 = inttoptr i64 %self688 to ptr, !dbg !231
  %a.ptr690 = inttoptr i64 %payload687 to ptr, !dbg !231
  %call691 = call ptr @Checker.check_expr(ptr %a.ptr689, ptr %a.ptr690), !dbg !231
  %r.nat692 = ptrtoint ptr %call691 to i64, !dbg !231
  store i64 %r.nat692, ptr %low_type, align 8, !dbg !231
  store i64 %r.nat692, ptr %match.res680, align 8, !dbg !231
  br label %match.end682, !dbg !231

match.next686:                                    ; preds = %match.arm658
  %tag.val694 = call i64 @Option.None(), !dbg !231
  %match.cmp695 = icmp eq i64 %tag681, %tag.val694, !dbg !231
  br i1 %match.cmp695, label %match.arm693, label %match.end682, !dbg !231

match.arm693:                                     ; preds = %match.next686
  br label %match.end682, !dbg !231

match.end701:                                     ; preds = %match.arm712, %match.next705, %match.arm702
  %match.val715 = load i64, ptr %match.res699, align 8, !dbg !232
  %self716 = load i64, ptr %self, align 8, !dbg !232
  %low_type717 = load i64, ptr %low_type, align 8, !dbg !232
  %high_type718 = load i64, ptr %high_type, align 8, !dbg !232
  %call719 = call i64 @Checker.check_slice_bounds(i64 %self716, i64 %payload667, i64 %r.nat674, i64 %low_type717, i64 %high_type718), !dbg !232
  ret i64 %r.nat674, !dbg !230

match.arm702:                                     ; preds = %match.end682
  %payload706 = ashr i64 %fget698, 8, !dbg !231
  %self707 = load i64, ptr %self, align 8, !dbg !232
  %a.ptr708 = inttoptr i64 %self707 to ptr, !dbg !232
  %a.ptr709 = inttoptr i64 %payload706 to ptr, !dbg !232
  %call710 = call ptr @Checker.check_expr(ptr %a.ptr708, ptr %a.ptr709), !dbg !232
  %r.nat711 = ptrtoint ptr %call710 to i64, !dbg !232
  store i64 %r.nat711, ptr %high_type, align 8, !dbg !232
  store i64 %r.nat711, ptr %match.res699, align 8, !dbg !232
  br label %match.end701, !dbg !232

match.next705:                                    ; preds = %match.end682
  %tag.val713 = call i64 @Option.None(), !dbg !232
  %match.cmp714 = icmp eq i64 %tag700, %tag.val713, !dbg !232
  br i1 %match.cmp714, label %match.arm712, label %match.end701, !dbg !232

match.arm712:                                     ; preds = %match.next705
  br label %match.end701, !dbg !232

match.arm720:                                     ; preds = %match.next664
  %subj.ptr2727 = inttoptr i64 %v.i64 to ptr, !dbg !230
  %pay.ptr728 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2727, i32 0, i32 1, !dbg !230
  %payload729 = load i64, ptr %pay.ptr728, align 8, !dbg !230
  %self730 = load i64, ptr %self, align 8, !dbg !230
  %xm.ptr731 = inttoptr i64 %payload729 to ptr, !dbg !230
  %fget732 = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr731), !dbg !230
  %a.ptr733 = inttoptr i64 %self730 to ptr, !dbg !230
  %a.ptr734 = inttoptr i64 %fget732 to ptr, !dbg !230
  %call735 = call ptr @Checker.check_expr(ptr %a.ptr733, ptr %a.ptr734), !dbg !230
  %r.nat736 = ptrtoint ptr %call735 to i64, !dbg !230
  %call737 = call i64 @mk_void(), !dbg !233
  ret i64 %call737, !dbg !233

match.next726:                                    ; preds = %match.next664
  %ctor.ptr739 = call ptr @Expr.Fallback(), !dbg !233
  %ctag.ptr740 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr739, i32 0, i32 0, !dbg !233
  %ctag.i8741 = load i8, ptr %ctag.ptr740, align 1, !dbg !233
  %ctag742 = zext i8 %ctag.i8741 to i64, !dbg !233
  %match.cmp743 = icmp eq i64 %tag, %ctag742, !dbg !233
  br i1 %match.cmp743, label %match.arm738, label %match.next744, !dbg !233

match.arm738:                                     ; preds = %match.next726
  %subj.ptr2745 = inttoptr i64 %v.i64 to ptr, !dbg !233
  %pay.ptr746 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2745, i32 0, i32 1, !dbg !233
  %payload747 = load i64, ptr %pay.ptr746, align 8, !dbg !233
  %self748 = load i64, ptr %self, align 8, !dbg !234
  %xm.ptr749 = inttoptr i64 %payload747 to ptr, !dbg !234
  %fget750 = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr749), !dbg !234
  %a.ptr751 = inttoptr i64 %self748 to ptr, !dbg !234
  %a.ptr752 = inttoptr i64 %fget750 to ptr, !dbg !234
  %call753 = call ptr @Checker.check_expr(ptr %a.ptr751, ptr %a.ptr752), !dbg !234
  %r.nat754 = ptrtoint ptr %call753 to i64, !dbg !234
  %left = alloca i64, align 8, !dbg !234
  store i64 %r.nat754, ptr %left, align 8, !dbg !234
    #dbg_declare(ptr %left, !120, !DIExpression(), !235)
  %self755 = load i64, ptr %self, align 8, !dbg !234
  %xm.ptr756 = inttoptr i64 %payload747 to ptr, !dbg !234
  %fget757 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr756), !dbg !234
  %a.ptr758 = inttoptr i64 %self755 to ptr, !dbg !234
  %a.ptr759 = inttoptr i64 %fget757 to ptr, !dbg !234
  %call760 = call ptr @Checker.check_expr(ptr %a.ptr758, ptr %a.ptr759), !dbg !234
  %r.nat761 = ptrtoint ptr %call760 to i64, !dbg !234
  ret i64 %r.nat754, !dbg !236

match.next744:                                    ; preds = %match.next726
  %ctor.ptr763 = call ptr @Expr.StructLiteral(), !dbg !236
  %ctag.ptr764 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr763, i32 0, i32 0, !dbg !236
  %ctag.i8765 = load i8, ptr %ctag.ptr764, align 1, !dbg !236
  %ctag766 = zext i8 %ctag.i8765 to i64, !dbg !236
  %match.cmp767 = icmp eq i64 %tag, %ctag766, !dbg !236
  br i1 %match.cmp767, label %match.arm762, label %match.next768, !dbg !236

match.arm762:                                     ; preds = %match.next744
  %subj.ptr2769 = inttoptr i64 %v.i64 to ptr, !dbg !236
  %pay.ptr770 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2769, i32 0, i32 1, !dbg !236
  %payload771 = load i64, ptr %pay.ptr770, align 8, !dbg !236
  %self772 = load i64, ptr %self, align 8, !dbg !237
  %xm.ptr773 = inttoptr i64 %self772 to ptr, !dbg !237
  %fget774 = call i64 @Checker.__field_get_types(ptr %xm.ptr773), !dbg !237
  %xm.ptr775 = inttoptr i64 %payload771 to ptr, !dbg !237
  %fget776 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr775), !dbg !237
  %call777 = call i64 @Map.get(i64 %fget774, i64 %fget776), !dbg !237
  %found778 = alloca i64, align 8, !dbg !237
  store i64 %call777, ptr %found778, align 8, !dbg !237
    #dbg_declare(ptr %found778, !121, !DIExpression(), !238)
  %match.res779 = alloca i64, align 8, !dbg !237
  store i64 0, ptr %match.res779, align 8, !dbg !237
  %tag780 = and i64 %call777, 255, !dbg !237
  %tag.val783 = call i64 @Option.Some(), !dbg !237
  %match.cmp784 = icmp eq i64 %tag780, %tag.val783, !dbg !237
  br i1 %match.cmp784, label %match.arm782, label %match.next785, !dbg !237

match.next768:                                    ; preds = %match.next744
  %ctor.ptr793 = call ptr @Expr.ArrayLiteral(), !dbg !239
  %ctag.ptr794 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr793, i32 0, i32 0, !dbg !239
  %ctag.i8795 = load i8, ptr %ctag.ptr794, align 1, !dbg !239
  %ctag796 = zext i8 %ctag.i8795 to i64, !dbg !239
  %match.cmp797 = icmp eq i64 %tag, %ctag796, !dbg !239
  br i1 %match.cmp797, label %match.arm792, label %match.next798, !dbg !239

match.end781:                                     ; preds = %match.next785
  %match.val791 = load i64, ptr %match.res779, align 8, !dbg !239
  store i64 %match.val791, ptr %match.res, align 8, !dbg !239
  br label %match.end, !dbg !239

match.arm782:                                     ; preds = %match.arm762
  %payload786 = ashr i64 %call777, 8, !dbg !237
  ret i64 %payload786, !dbg !240

match.next785:                                    ; preds = %match.arm762
  %tag.val788 = call i64 @Option.None(), !dbg !240
  %match.cmp789 = icmp eq i64 %tag780, %tag.val788, !dbg !240
  br i1 %match.cmp789, label %match.arm787, label %match.end781, !dbg !240

match.arm787:                                     ; preds = %match.next785
  %call790 = call i64 @mk_error(), !dbg !239
  ret i64 %call790, !dbg !239

match.arm792:                                     ; preds = %match.next768
  %subj.ptr2799 = inttoptr i64 %v.i64 to ptr, !dbg !239
  %pay.ptr800 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2799, i32 0, i32 1, !dbg !239
  %payload801 = load i64, ptr %pay.ptr800, align 8, !dbg !239
  %call802 = call i64 @mk_void(), !dbg !241
  ret i64 %call802, !dbg !241

match.next798:                                    ; preds = %match.next768
  %ctor.ptr804 = call ptr @Expr.If(), !dbg !241
  %ctag.ptr805 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr804, i32 0, i32 0, !dbg !241
  %ctag.i8806 = load i8, ptr %ctag.ptr805, align 1, !dbg !241
  %ctag807 = zext i8 %ctag.i8806 to i64, !dbg !241
  %match.cmp808 = icmp eq i64 %tag, %ctag807, !dbg !241
  br i1 %match.cmp808, label %match.arm803, label %match.next809, !dbg !241

match.arm803:                                     ; preds = %match.next798
  %subj.ptr2810 = inttoptr i64 %v.i64 to ptr, !dbg !241
  %pay.ptr811 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2810, i32 0, i32 1, !dbg !241
  %payload812 = load i64, ptr %pay.ptr811, align 8, !dbg !241
  %self813 = load i64, ptr %self, align 8, !dbg !241
  %xm.ptr814 = inttoptr i64 %self813 to ptr, !dbg !241
  %fget815 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr814), !dbg !241
  %and.l816 = trunc i64 %fget815 to i1, !dbg !241
  br i1 %and.l816, label %and.rhs817, label %and.merge818, !dbg !241

match.next809:                                    ; preds = %match.next798
  %ctor.ptr882 = call ptr @Expr.Match(), !dbg !242
  %ctag.ptr883 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr882, i32 0, i32 0, !dbg !242
  %ctag.i8884 = load i8, ptr %ctag.ptr883, align 1, !dbg !242
  %ctag885 = zext i8 %ctag.i8884 to i64, !dbg !242
  %match.cmp886 = icmp eq i64 %tag, %ctag885, !dbg !242
  br i1 %match.cmp886, label %match.arm881, label %match.next887, !dbg !242

and.rhs817:                                       ; preds = %match.arm803
  %self819 = load i64, ptr %self, align 8, !dbg !241
  %xm.ptr820 = inttoptr i64 %self819 to ptr, !dbg !241
  %fget821 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr820), !dbg !241
  %eq822 = icmp eq i64 %fget821, 0, !dbg !241
  %eq.i64823 = zext i1 %eq822 to i64, !dbg !241
  %and.r824 = trunc i64 %eq.i64823 to i1, !dbg !241
  br label %and.merge818, !dbg !241

and.merge818:                                     ; preds = %and.rhs817, %match.arm803
  %and825 = phi i64 [ 0, %match.arm803 ], [ %eq.i64823, %and.rhs817 ], !dbg !241
  %cond826 = trunc i64 %and825 to i1, !dbg !241
  br i1 %cond826, label %then827, label %else828, !dbg !241

then827:                                          ; preds = %and.merge818
  %self830 = load i64, ptr %self, align 8, !dbg !241
  %xm.ptr831 = inttoptr i64 %payload812 to ptr, !dbg !241
  %fget832 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr831), !dbg !241
  %call833 = call i64 @Checker.error(i64 %self830, i64 %fget832, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !241
  br label %merge829, !dbg !241

else828:                                          ; preds = %and.merge818
  br label %merge829, !dbg !241

merge829:                                         ; preds = %else828, %then827
  %ifval834 = phi i64 [ %call833, %then827 ], [ 0, %else828 ], !dbg !241
  %self835 = load i64, ptr %self, align 8, !dbg !243
  %xm.ptr836 = inttoptr i64 %payload812 to ptr, !dbg !243
  %fget837 = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr836), !dbg !243
  %a.ptr838 = inttoptr i64 %self835 to ptr, !dbg !243
  %a.ptr839 = inttoptr i64 %fget837 to ptr, !dbg !243
  %call840 = call ptr @Checker.check_expr(ptr %a.ptr838, ptr %a.ptr839), !dbg !243
  %r.nat841 = ptrtoint ptr %call840 to i64, !dbg !243
  %cond_type = alloca i64, align 8, !dbg !243
  store i64 %r.nat841, ptr %cond_type, align 8, !dbg !243
    #dbg_declare(ptr %cond_type, !122, !DIExpression(), !244)
  %call842 = call i64 @mk_bool(), !dbg !245
  %bool_t843 = alloca i64, align 8, !dbg !245
  store i64 %call842, ptr %bool_t843, align 8, !dbg !245
    #dbg_declare(ptr %bool_t843, !123, !DIExpression(), !246)
  %call844 = call i64 @compatible(i64 %r.nat841, i64 %call842), !dbg !245
  %not.cmp845 = icmp eq i64 %call844, 0, !dbg !245
  %not846 = zext i1 %not.cmp845 to i64, !dbg !245
  %cond847 = trunc i64 %not846 to i1, !dbg !245
  br i1 %cond847, label %then848, label %else849, !dbg !245

then848:                                          ; preds = %merge829
  %self851 = load i64, ptr %self, align 8, !dbg !245
  %xm.ptr852 = inttoptr i64 %payload812 to ptr, !dbg !245
  %fget853 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr852), !dbg !245
  %call854 = call i64 @Checker.error(i64 %self851, i64 %fget853, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !245
  br label %merge850, !dbg !245

else849:                                          ; preds = %merge829
  br label %merge850, !dbg !245

merge850:                                         ; preds = %else849, %then848
  %ifval855 = phi i64 [ %call854, %then848 ], [ 0, %else849 ], !dbg !245
  %self856 = load i64, ptr %self, align 8, !dbg !245
  %xm.ptr857 = inttoptr i64 %payload812 to ptr, !dbg !245
  %fget858 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr857), !dbg !245
  %a.ptr859 = inttoptr i64 %self856 to ptr, !dbg !245
  %a.ptr860 = inttoptr i64 %fget858 to ptr, !dbg !245
  call void @Checker.check_expr_block(ptr %a.ptr859, ptr %a.ptr860), !dbg !245
  %xm.ptr861 = inttoptr i64 %payload812 to ptr, !dbg !245
  %fget862 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr861), !dbg !245
  %match.res863 = alloca i64, align 8, !dbg !245
  store i64 0, ptr %match.res863, align 8, !dbg !245
  %tag864 = and i64 %fget862, 255, !dbg !245
  %tag.val867 = call i64 @Option.Some(), !dbg !245
  %match.cmp868 = icmp eq i64 %tag864, %tag.val867, !dbg !245
  br i1 %match.cmp868, label %match.arm866, label %match.next869, !dbg !245

match.end865:                                     ; preds = %match.arm876, %match.next869, %match.arm866
  %match.val879 = load i64, ptr %match.res863, align 8, !dbg !245
  %call880 = call i64 @mk_void(), !dbg !242
  ret i64 %call880, !dbg !242

match.arm866:                                     ; preds = %merge850
  %payload870 = ashr i64 %fget862, 8, !dbg !245
  %self871 = load i64, ptr %self, align 8, !dbg !245
  %a.ptr872 = inttoptr i64 %self871 to ptr, !dbg !245
  %a.ptr873 = inttoptr i64 %payload870 to ptr, !dbg !245
  %call874 = call ptr @Checker.check_expr(ptr %a.ptr872, ptr %a.ptr873), !dbg !245
  %r.nat875 = ptrtoint ptr %call874 to i64, !dbg !245
  store i64 %r.nat875, ptr %match.res863, align 8, !dbg !245
  br label %match.end865, !dbg !245

match.next869:                                    ; preds = %merge850
  %tag.val877 = call i64 @Option.None(), !dbg !245
  %match.cmp878 = icmp eq i64 %tag864, %tag.val877, !dbg !245
  br i1 %match.cmp878, label %match.arm876, label %match.end865, !dbg !245

match.arm876:                                     ; preds = %match.next869
  br label %match.end865, !dbg !245

match.arm881:                                     ; preds = %match.next809
  %subj.ptr2888 = inttoptr i64 %v.i64 to ptr, !dbg !242
  %pay.ptr889 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2888, i32 0, i32 1, !dbg !242
  %payload890 = load i64, ptr %pay.ptr889, align 8, !dbg !242
  %self891 = load i64, ptr %self, align 8, !dbg !242
  %xm.ptr892 = inttoptr i64 %self891 to ptr, !dbg !242
  %fget893 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr892), !dbg !242
  %and.l894 = trunc i64 %fget893 to i1, !dbg !242
  br i1 %and.l894, label %and.rhs895, label %and.merge896, !dbg !242

match.next887:                                    ; preds = %match.next809
  %ctor.ptr1086 = call ptr @Expr.Block(), !dbg !247
  %ctag.ptr1087 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1086, i32 0, i32 0, !dbg !247
  %ctag.i81088 = load i8, ptr %ctag.ptr1087, align 1, !dbg !247
  %ctag1089 = zext i8 %ctag.i81088 to i64, !dbg !247
  %match.cmp1090 = icmp eq i64 %tag, %ctag1089, !dbg !247
  br i1 %match.cmp1090, label %match.arm1085, label %match.next1091, !dbg !247

and.rhs895:                                       ; preds = %match.arm881
  %self897 = load i64, ptr %self, align 8, !dbg !242
  %xm.ptr898 = inttoptr i64 %self897 to ptr, !dbg !242
  %fget899 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr898), !dbg !242
  %eq900 = icmp eq i64 %fget899, 0, !dbg !242
  %eq.i64901 = zext i1 %eq900 to i64, !dbg !242
  %and.r902 = trunc i64 %eq.i64901 to i1, !dbg !242
  br label %and.merge896, !dbg !242

and.merge896:                                     ; preds = %and.rhs895, %match.arm881
  %and903 = phi i64 [ 0, %match.arm881 ], [ %eq.i64901, %and.rhs895 ], !dbg !242
  %cond904 = trunc i64 %and903 to i1, !dbg !242
  br i1 %cond904, label %then905, label %else906, !dbg !242

then905:                                          ; preds = %and.merge896
  %self908 = load i64, ptr %self, align 8, !dbg !242
  %xm.ptr909 = inttoptr i64 %payload890 to ptr, !dbg !242
  %fget910 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr909), !dbg !242
  %call911 = call i64 @Checker.error(i64 %self908, i64 %fget910, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !242
  br label %merge907, !dbg !242

else906:                                          ; preds = %and.merge896
  br label %merge907, !dbg !242

merge907:                                         ; preds = %else906, %then905
  %ifval912 = phi i64 [ %call911, %then905 ], [ 0, %else906 ], !dbg !242
  %self913 = load i64, ptr %self, align 8, !dbg !248
  %xm.ptr914 = inttoptr i64 %payload890 to ptr, !dbg !248
  %fget915 = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr914), !dbg !248
  %a.ptr916 = inttoptr i64 %self913 to ptr, !dbg !248
  %a.ptr917 = inttoptr i64 %fget915 to ptr, !dbg !248
  %call918 = call ptr @Checker.check_expr(ptr %a.ptr916, ptr %a.ptr917), !dbg !248
  %r.nat919 = ptrtoint ptr %call918 to i64, !dbg !248
  %subject_type = alloca i64, align 8, !dbg !248
  store i64 %r.nat919, ptr %subject_type, align 8, !dbg !248
    #dbg_declare(ptr %subject_type, !124, !DIExpression(), !249)
  %has_wildcard = alloca i64, align 8, !dbg !250
  store i64 0, ptr %has_wildcard, align 8, !dbg !250
    #dbg_declare(ptr %has_wildcard, !125, !DIExpression(), !251)
  %has_true = alloca i64, align 8, !dbg !252
  store i64 0, ptr %has_true, align 8, !dbg !252
    #dbg_declare(ptr %has_true, !126, !DIExpression(), !253)
  %has_false = alloca i64, align 8, !dbg !254
  store i64 0, ptr %has_false, align 8, !dbg !254
    #dbg_declare(ptr %has_false, !127, !DIExpression(), !255)
  %covered = alloca i64, align 8, !dbg !256
  %call920 = call i64 @List.new(), !dbg !256
  store i64 %call920, ptr %covered, align 8, !dbg !256
    #dbg_declare(ptr %covered, !128, !DIExpression(), !257)
  %xm.ptr921 = inttoptr i64 %payload890 to ptr, !dbg !258
  %fget922 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr921), !dbg !258
  %len = call i64 @List.len(i64 %fget922), !dbg !258
  %__iter_i = alloca i64, align 8, !dbg !258
  %arm = alloca i64, align 8, !dbg !258
  store i64 0, ptr %__iter_i, align 8, !dbg !258
  br label %iter.cond, !dbg !258

iter.cond:                                        ; preds = %iter.inc, %merge907
  %i = load i64, ptr %__iter_i, align 8, !dbg !258
  %cmp = icmp slt i64 %i, %len, !dbg !258
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !258

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !258
  %elem = call i64 @List.__index(i64 %fget922, i64 %i.cur), !dbg !258
  store i64 %elem, ptr %arm, align 8, !dbg !258
  %arm923 = load i64, ptr %arm, align 8, !dbg !259
  %call924 = call i64 @MatchArm.__field_get_pattern(i64 %arm923), !dbg !259
  %pat = alloca i64, align 8, !dbg !259
  store i64 %call924, ptr %pat, align 8, !dbg !259
    #dbg_declare(ptr %pat, !129, !DIExpression(), !260)
  %has_binding = alloca i64, align 8, !dbg !261
  store i64 0, ptr %has_binding, align 8, !dbg !261
    #dbg_declare(ptr %has_binding, !130, !DIExpression(), !262)
  %match.res925 = alloca i64, align 8, !dbg !261
  store i64 0, ptr %match.res925, align 8, !dbg !261
  %is.null926 = icmp eq i64 %call924, 0, !dbg !261
  br i1 %is.null926, label %tag.null928, label %tag.gep927, !dbg !261

iter.inc:                                         ; preds = %merge1056
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !263
  %i.next = add i64 %i.inc, 1, !dbg !263
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !263
  br label %iter.cond, !dbg !263

iter.end:                                         ; preds = %iter.cond
  %has_wildcard1065 = load i64, ptr %has_wildcard, align 8, !dbg !263
  %eq1066 = icmp eq i64 %has_wildcard1065, 0, !dbg !263
  %eq.i641067 = zext i1 %eq1066 to i64, !dbg !263
  %cond1068 = trunc i64 %eq.i641067 to i1, !dbg !263
  br i1 %cond1068, label %then1069, label %else1070, !dbg !263

tag.gep927:                                       ; preds = %iter.body
  %subj.ptr930 = inttoptr i64 %call924 to ptr, !dbg !261
  %tag.ptr931 = getelementptr inbounds nuw %Expr, ptr %subj.ptr930, i32 0, i32 0, !dbg !261
  %tag.i8932 = load i8, ptr %tag.ptr931, align 1, !dbg !261
  %tag.ext933 = zext i8 %tag.i8932 to i64, !dbg !261
  br label %tag.done929, !dbg !261

tag.null928:                                      ; preds = %iter.body
  %tag.mask934 = and i64 %call924, 255, !dbg !261
  br label %tag.done929, !dbg !261

tag.done929:                                      ; preds = %tag.null928, %tag.gep927
  %tag935 = phi i64 [ %tag.ext933, %tag.gep927 ], [ %tag.mask934, %tag.null928 ], !dbg !261
  %ctor.ptr938 = call ptr @Expr.Ident(), !dbg !261
  %ctag.ptr939 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr938, i32 0, i32 0, !dbg !261
  %ctag.i8940 = load i8, ptr %ctag.ptr939, align 1, !dbg !261
  %ctag941 = zext i8 %ctag.i8940 to i64, !dbg !261
  %match.cmp942 = icmp eq i64 %tag935, %ctag941, !dbg !261
  br i1 %match.cmp942, label %match.arm937, label %match.next943, !dbg !261

match.end936:                                     ; preds = %match.arm1048, %match.end1017, %match.arm980, %merge978, %merge953
  %match.val1049 = load i64, ptr %match.res925, align 8, !dbg !264
  %has_binding1050 = load i64, ptr %has_binding, align 8, !dbg !264
  %eq1051 = icmp eq i64 %has_binding1050, 0, !dbg !264
  %eq.i641052 = zext i1 %eq1051 to i64, !dbg !264
  %cond1053 = trunc i64 %eq.i641052 to i1, !dbg !264
  br i1 %cond1053, label %then1054, label %else1055, !dbg !264

match.arm937:                                     ; preds = %tag.done929
  %subj.ptr2944 = inttoptr i64 %call924 to ptr, !dbg !261
  %pay.ptr945 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2944, i32 0, i32 1, !dbg !261
  %payload946 = load i64, ptr %pay.ptr945, align 8, !dbg !261
  %xm.ptr947 = inttoptr i64 %payload946 to ptr, !dbg !261
  %fget948 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr947), !dbg !261
  %call949 = call i64 @str_eq(i64 %fget948, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !261
  %cond950 = trunc i64 %call949 to i1, !dbg !261
  br i1 %cond950, label %then951, label %else952, !dbg !261

match.next943:                                    ; preds = %tag.done929
  %ctor.ptr956 = call ptr @Expr.BoolLit(), !dbg !265
  %ctag.ptr957 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr956, i32 0, i32 0, !dbg !265
  %ctag.i8958 = load i8, ptr %ctag.ptr957, align 1, !dbg !265
  %ctag959 = zext i8 %ctag.i8958 to i64, !dbg !265
  %match.cmp960 = icmp eq i64 %tag935, %ctag959, !dbg !265
  br i1 %match.cmp960, label %match.arm955, label %match.next961, !dbg !265

then951:                                          ; preds = %match.arm937
  store i64 1, ptr %has_wildcard, align 8, !dbg !265
  br label %merge953, !dbg !265

else952:                                          ; preds = %match.arm937
  br label %merge953, !dbg !265

merge953:                                         ; preds = %else952, %then951
  %ifval954 = phi i64 [ 1, %then951 ], [ 0, %else952 ], !dbg !265
  store i64 %ifval954, ptr %match.res925, align 8, !dbg !265
  br label %match.end936, !dbg !265

match.arm955:                                     ; preds = %match.next943
  %subj.ptr2962 = inttoptr i64 %call924 to ptr, !dbg !265
  %pay.ptr963 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2962, i32 0, i32 1, !dbg !265
  %payload964 = load i64, ptr %pay.ptr963, align 8, !dbg !265
  %call965 = call i64 @BoolLitExpr.__field_get_value(i64 %payload964), !dbg !266
  %bval = alloca i64, align 8, !dbg !266
  store i64 %call965, ptr %bval, align 8, !dbg !266
    #dbg_declare(ptr %bval, !131, !DIExpression(), !267)
  %eq966 = icmp eq i64 %call965, 1, !dbg !266
  %eq.i64967 = zext i1 %eq966 to i64, !dbg !266
  %cond968 = trunc i64 %eq.i64967 to i1, !dbg !266
  br i1 %cond968, label %then969, label %else970, !dbg !266

match.next961:                                    ; preds = %match.next943
  %ctor.ptr981 = call ptr @Expr.Field(), !dbg !268
  %ctag.ptr982 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr981, i32 0, i32 0, !dbg !268
  %ctag.i8983 = load i8, ptr %ctag.ptr982, align 1, !dbg !268
  %ctag984 = zext i8 %ctag.i8983 to i64, !dbg !268
  %match.cmp985 = icmp eq i64 %tag935, %ctag984, !dbg !268
  br i1 %match.cmp985, label %match.arm980, label %match.next986, !dbg !268

then969:                                          ; preds = %match.arm955
  store i64 1, ptr %has_true, align 8, !dbg !269
  br label %merge971, !dbg !269

else970:                                          ; preds = %match.arm955
  br label %merge971, !dbg !269

merge971:                                         ; preds = %else970, %then969
  %ifval972 = phi i64 [ 1, %then969 ], [ 0, %else970 ], !dbg !269
  %eq973 = icmp eq i64 %call965, 0, !dbg !269
  %eq.i64974 = zext i1 %eq973 to i64, !dbg !269
  %cond975 = trunc i64 %eq.i64974 to i1, !dbg !269
  br i1 %cond975, label %then976, label %else977, !dbg !269

then976:                                          ; preds = %merge971
  store i64 1, ptr %has_false, align 8, !dbg !268
  br label %merge978, !dbg !268

else977:                                          ; preds = %merge971
  br label %merge978, !dbg !268

merge978:                                         ; preds = %else977, %then976
  %ifval979 = phi i64 [ 1, %then976 ], [ 0, %else977 ], !dbg !268
  store i64 %ifval979, ptr %match.res925, align 8, !dbg !268
  br label %match.end936, !dbg !268

match.arm980:                                     ; preds = %match.next961
  %subj.ptr2987 = inttoptr i64 %call924 to ptr, !dbg !268
  %pay.ptr988 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2987, i32 0, i32 1, !dbg !268
  %payload989 = load i64, ptr %pay.ptr988, align 8, !dbg !268
  %covered990 = load i64, ptr %covered, align 8, !dbg !268
  %xm.ptr991 = inttoptr i64 %payload989 to ptr, !dbg !268
  %fget992 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr991), !dbg !268
  %call993 = call i64 @List.push(i64 %covered990, i64 %fget992), !dbg !268
  store i64 %call993, ptr %match.res925, align 8, !dbg !268
  br label %match.end936, !dbg !268

match.next986:                                    ; preds = %match.next961
  %ctor.ptr995 = call ptr @Expr.Call(), !dbg !268
  %ctag.ptr996 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr995, i32 0, i32 0, !dbg !268
  %ctag.i8997 = load i8, ptr %ctag.ptr996, align 1, !dbg !268
  %ctag998 = zext i8 %ctag.i8997 to i64, !dbg !268
  %match.cmp999 = icmp eq i64 %tag935, %ctag998, !dbg !268
  br i1 %match.cmp999, label %match.arm994, label %match.next1000, !dbg !268

match.arm994:                                     ; preds = %match.next986
  %subj.ptr21001 = inttoptr i64 %call924 to ptr, !dbg !268
  %pay.ptr1002 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21001, i32 0, i32 1, !dbg !268
  %payload1003 = load i64, ptr %pay.ptr1002, align 8, !dbg !268
  store i64 1, ptr %has_binding, align 8, !dbg !264
  %xm.ptr1004 = inttoptr i64 %payload1003 to ptr, !dbg !264
  %fget1005 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr1004), !dbg !264
  %match.res1006 = alloca i64, align 8, !dbg !264
  store i64 0, ptr %match.res1006, align 8, !dbg !264
  %is.null1007 = icmp eq i64 %fget1005, 0, !dbg !264
  br i1 %is.null1007, label %tag.null1009, label %tag.gep1008, !dbg !264

match.next1000:                                   ; preds = %match.next986
  br label %match.arm1048, !dbg !264

tag.gep1008:                                      ; preds = %match.arm994
  %subj.ptr1011 = inttoptr i64 %fget1005 to ptr, !dbg !264
  %tag.ptr1012 = getelementptr inbounds nuw %Expr, ptr %subj.ptr1011, i32 0, i32 0, !dbg !264
  %tag.i81013 = load i8, ptr %tag.ptr1012, align 1, !dbg !264
  %tag.ext1014 = zext i8 %tag.i81013 to i64, !dbg !264
  br label %tag.done1010, !dbg !264

tag.null1009:                                     ; preds = %match.arm994
  %tag.mask1015 = and i64 %fget1005, 255, !dbg !264
  br label %tag.done1010, !dbg !264

tag.done1010:                                     ; preds = %tag.null1009, %tag.gep1008
  %tag1016 = phi i64 [ %tag.ext1014, %tag.gep1008 ], [ %tag.mask1015, %tag.null1009 ], !dbg !264
  %ctor.ptr1019 = call ptr @Expr.Field(), !dbg !264
  %ctag.ptr1020 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1019, i32 0, i32 0, !dbg !264
  %ctag.i81021 = load i8, ptr %ctag.ptr1020, align 1, !dbg !264
  %ctag1022 = zext i8 %ctag.i81021 to i64, !dbg !264
  %match.cmp1023 = icmp eq i64 %tag1016, %ctag1022, !dbg !264
  br i1 %match.cmp1023, label %match.arm1018, label %match.next1024, !dbg !264

match.end1017:                                    ; preds = %match.arm1046, %match.arm1032, %match.arm1018
  %match.val1047 = load i64, ptr %match.res1006, align 8, !dbg !264
  store i64 %match.val1047, ptr %match.res925, align 8, !dbg !264
  br label %match.end936, !dbg !264

match.arm1018:                                    ; preds = %tag.done1010
  %subj.ptr21025 = inttoptr i64 %fget1005 to ptr, !dbg !264
  %pay.ptr1026 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21025, i32 0, i32 1, !dbg !264
  %payload1027 = load i64, ptr %pay.ptr1026, align 8, !dbg !264
  %covered1028 = load i64, ptr %covered, align 8, !dbg !264
  %xm.ptr1029 = inttoptr i64 %payload1027 to ptr, !dbg !264
  %fget1030 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr1029), !dbg !264
  %call1031 = call i64 @List.push(i64 %covered1028, i64 %fget1030), !dbg !264
  store i64 %call1031, ptr %match.res1006, align 8, !dbg !264
  br label %match.end1017, !dbg !264

match.next1024:                                   ; preds = %tag.done1010
  %ctor.ptr1033 = call ptr @Expr.Ident(), !dbg !264
  %ctag.ptr1034 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1033, i32 0, i32 0, !dbg !264
  %ctag.i81035 = load i8, ptr %ctag.ptr1034, align 1, !dbg !264
  %ctag1036 = zext i8 %ctag.i81035 to i64, !dbg !264
  %match.cmp1037 = icmp eq i64 %tag1016, %ctag1036, !dbg !264
  br i1 %match.cmp1037, label %match.arm1032, label %match.next1038, !dbg !264

match.arm1032:                                    ; preds = %match.next1024
  %subj.ptr21039 = inttoptr i64 %fget1005 to ptr, !dbg !264
  %pay.ptr1040 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21039, i32 0, i32 1, !dbg !264
  %payload1041 = load i64, ptr %pay.ptr1040, align 8, !dbg !264
  %covered1042 = load i64, ptr %covered, align 8, !dbg !264
  %xm.ptr1043 = inttoptr i64 %payload1041 to ptr, !dbg !264
  %fget1044 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr1043), !dbg !264
  %call1045 = call i64 @List.push(i64 %covered1042, i64 %fget1044), !dbg !264
  store i64 %call1045, ptr %match.res1006, align 8, !dbg !264
  br label %match.end1017, !dbg !264

match.next1038:                                   ; preds = %match.next1024
  br label %match.arm1046, !dbg !264

match.arm1046:                                    ; preds = %match.next1038
  br label %match.end1017, !dbg !264

match.arm1048:                                    ; preds = %match.next1000
  br label %match.end936, !dbg !264

then1054:                                         ; preds = %match.end936
  %arm1057 = load i64, ptr %arm, align 8, !dbg !263
  %call1058 = call i64 @MatchArm.__field_get_body(i64 %arm1057), !dbg !263
  %body = alloca i64, align 8, !dbg !263
  store i64 %call1058, ptr %body, align 8, !dbg !263
    #dbg_declare(ptr %body, !132, !DIExpression(), !270)
  %self1059 = load i64, ptr %self, align 8, !dbg !263
  %a.ptr1060 = inttoptr i64 %self1059 to ptr, !dbg !263
  %a.ptr1061 = inttoptr i64 %call1058 to ptr, !dbg !263
  %call1062 = call ptr @Checker.check_expr(ptr %a.ptr1060, ptr %a.ptr1061), !dbg !263
  %r.nat1063 = ptrtoint ptr %call1062 to i64, !dbg !263
  br label %merge1056, !dbg !263

else1055:                                         ; preds = %match.end936
  br label %merge1056, !dbg !263

merge1056:                                        ; preds = %else1055, %then1054
  %ifval1064 = phi i64 [ %r.nat1063, %then1054 ], [ 0, %else1055 ], !dbg !263
  br label %iter.inc, !dbg !263

then1069:                                         ; preds = %iter.end
  %self1072 = load i64, ptr %self, align 8, !dbg !263
  %xm.ptr1073 = inttoptr i64 %payload890 to ptr, !dbg !263
  %fget1074 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr1073), !dbg !263
  %has_true1075 = load i64, ptr %has_true, align 8, !dbg !263
  %has_false1076 = load i64, ptr %has_false, align 8, !dbg !263
  %covered1077 = load i64, ptr %covered, align 8, !dbg !263
  %a.ptr1078 = inttoptr i64 %self1072 to ptr, !dbg !263
  %a.ptr1079 = inttoptr i64 %fget1074 to ptr, !dbg !263
  %a.ptr1080 = inttoptr i64 %r.nat919 to ptr, !dbg !263
  %a.i1 = trunc i64 %has_true1075 to i1, !dbg !263
  %a.i11081 = trunc i64 %has_false1076 to i1, !dbg !263
  %a.ptr1082 = inttoptr i64 %covered1077 to ptr, !dbg !263
  call void @Checker.check_exhaustive_coverage(ptr %a.ptr1078, ptr %a.ptr1079, ptr %a.ptr1080, i1 %a.i1, i1 %a.i11081, ptr %a.ptr1082), !dbg !263
  br label %merge1071, !dbg !263

else1070:                                         ; preds = %iter.end
  br label %merge1071, !dbg !263

merge1071:                                        ; preds = %else1070, %then1069
  %ifval1083 = phi i64 [ 0, %then1069 ], [ 0, %else1070 ], !dbg !263
  %call1084 = call i64 @mk_void(), !dbg !247
  ret i64 %call1084, !dbg !247

match.arm1085:                                    ; preds = %match.next887
  %subj.ptr21092 = inttoptr i64 %v.i64 to ptr, !dbg !247
  %pay.ptr1093 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21092, i32 0, i32 1, !dbg !247
  %payload1094 = load i64, ptr %pay.ptr1093, align 8, !dbg !247
  %self1095 = load i64, ptr %self, align 8, !dbg !247
  %a.ptr1096 = inttoptr i64 %self1095 to ptr, !dbg !247
  %a.ptr1097 = inttoptr i64 %payload1094 to ptr, !dbg !247
  call void @Checker.check_expr_block(ptr %a.ptr1096, ptr %a.ptr1097), !dbg !247
  %call1098 = call i64 @mk_void(), !dbg !271
  ret i64 %call1098, !dbg !271

match.next1091:                                   ; preds = %match.next887
  %ctor.ptr1100 = call ptr @Expr.Range(), !dbg !271
  %ctag.ptr1101 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1100, i32 0, i32 0, !dbg !271
  %ctag.i81102 = load i8, ptr %ctag.ptr1101, align 1, !dbg !271
  %ctag1103 = zext i8 %ctag.i81102 to i64, !dbg !271
  %match.cmp1104 = icmp eq i64 %tag, %ctag1103, !dbg !271
  br i1 %match.cmp1104, label %match.arm1099, label %match.next1105, !dbg !271

match.arm1099:                                    ; preds = %match.next1091
  %subj.ptr21106 = inttoptr i64 %v.i64 to ptr, !dbg !271
  %pay.ptr1107 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21106, i32 0, i32 1, !dbg !271
  %payload1108 = load i64, ptr %pay.ptr1107, align 8, !dbg !271
  %self1109 = load i64, ptr %self, align 8, !dbg !271
  %xm.ptr1110 = inttoptr i64 %payload1108 to ptr, !dbg !271
  %fget1111 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr1110), !dbg !271
  %a.ptr1112 = inttoptr i64 %self1109 to ptr, !dbg !271
  %a.ptr1113 = inttoptr i64 %fget1111 to ptr, !dbg !271
  %call1114 = call ptr @Checker.check_expr(ptr %a.ptr1112, ptr %a.ptr1113), !dbg !271
  %r.nat1115 = ptrtoint ptr %call1114 to i64, !dbg !271
  %self1116 = load i64, ptr %self, align 8, !dbg !271
  %xm.ptr1117 = inttoptr i64 %payload1108 to ptr, !dbg !271
  %fget1118 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr1117), !dbg !271
  %a.ptr1119 = inttoptr i64 %self1116 to ptr, !dbg !271
  %a.ptr1120 = inttoptr i64 %fget1118 to ptr, !dbg !271
  %call1121 = call ptr @Checker.check_expr(ptr %a.ptr1119, ptr %a.ptr1120), !dbg !271
  %r.nat1122 = ptrtoint ptr %call1121 to i64, !dbg !271
  %call1123 = call i64 @mk_void(), !dbg !272
  ret i64 %call1123, !dbg !272

match.next1105:                                   ; preds = %match.next1091
  %ctor.ptr1125 = call ptr @Expr.Closure(), !dbg !272
  %ctag.ptr1126 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1125, i32 0, i32 0, !dbg !272
  %ctag.i81127 = load i8, ptr %ctag.ptr1126, align 1, !dbg !272
  %ctag1128 = zext i8 %ctag.i81127 to i64, !dbg !272
  %match.cmp1129 = icmp eq i64 %tag, %ctag1128, !dbg !272
  br i1 %match.cmp1129, label %match.arm1124, label %match.next1130, !dbg !272

match.arm1124:                                    ; preds = %match.next1105
  %subj.ptr21131 = inttoptr i64 %v.i64 to ptr, !dbg !272
  %pay.ptr1132 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21131, i32 0, i32 1, !dbg !272
  %payload1133 = load i64, ptr %pay.ptr1132, align 8, !dbg !272
  %call1134 = call i64 @mk_void(), !dbg !273
  ret i64 %call1134, !dbg !273

match.next1130:                                   ; preds = %match.next1105
  %ctor.ptr1136 = call ptr @Expr.Spread(), !dbg !273
  %ctag.ptr1137 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1136, i32 0, i32 0, !dbg !273
  %ctag.i81138 = load i8, ptr %ctag.ptr1137, align 1, !dbg !273
  %ctag1139 = zext i8 %ctag.i81138 to i64, !dbg !273
  %match.cmp1140 = icmp eq i64 %tag, %ctag1139, !dbg !273
  br i1 %match.cmp1140, label %match.arm1135, label %match.next1141, !dbg !273

match.arm1135:                                    ; preds = %match.next1130
  %subj.ptr21142 = inttoptr i64 %v.i64 to ptr, !dbg !273
  %pay.ptr1143 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21142, i32 0, i32 1, !dbg !273
  %payload1144 = load i64, ptr %pay.ptr1143, align 8, !dbg !273
  %self1145 = load i64, ptr %self, align 8, !dbg !274
  %xm.ptr1146 = inttoptr i64 %payload1144 to ptr, !dbg !274
  %fget1147 = call i64 @SpreadExpr.__field_get_x(ptr %xm.ptr1146), !dbg !274
  %a.ptr1148 = inttoptr i64 %self1145 to ptr, !dbg !274
  %a.ptr1149 = inttoptr i64 %fget1147 to ptr, !dbg !274
  %call1150 = call ptr @Checker.check_expr(ptr %a.ptr1148, ptr %a.ptr1149), !dbg !274
  %r.nat1151 = ptrtoint ptr %call1150 to i64, !dbg !274
  ret i64 %r.nat1151, !dbg !274

match.next1141:                                   ; preds = %match.next1130
  %ctor.ptr1153 = call ptr @Expr.BitSlice(), !dbg !274
  %ctag.ptr1154 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1153, i32 0, i32 0, !dbg !274
  %ctag.i81155 = load i8, ptr %ctag.ptr1154, align 1, !dbg !274
  %ctag1156 = zext i8 %ctag.i81155 to i64, !dbg !274
  %match.cmp1157 = icmp eq i64 %tag, %ctag1156, !dbg !274
  br i1 %match.cmp1157, label %match.arm1152, label %match.end, !dbg !274

match.arm1152:                                    ; preds = %match.next1141
  %subj.ptr21158 = inttoptr i64 %v.i64 to ptr, !dbg !274
  %pay.ptr1159 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21158, i32 0, i32 1, !dbg !274
  %payload1160 = load i64, ptr %pay.ptr1159, align 8, !dbg !274
  %self1161 = load i64, ptr %self, align 8, !dbg !275
  %xm.ptr1162 = inttoptr i64 %payload1160 to ptr, !dbg !275
  %fget1163 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr1162), !dbg !275
  %a.ptr1164 = inttoptr i64 %self1161 to ptr, !dbg !275
  %a.ptr1165 = inttoptr i64 %fget1163 to ptr, !dbg !275
  %call1166 = call ptr @Checker.check_expr(ptr %a.ptr1164, ptr %a.ptr1165), !dbg !275
  %r.nat1167 = ptrtoint ptr %call1166 to i64, !dbg !275
  %x_ty = alloca i64, align 8, !dbg !275
  store i64 %r.nat1167, ptr %x_ty, align 8, !dbg !275
    #dbg_declare(ptr %x_ty, !133, !DIExpression(), !276)
  %self1168 = load i64, ptr %self, align 8, !dbg !277
  %xm.ptr1169 = inttoptr i64 %payload1160 to ptr, !dbg !277
  %fget1170 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr1169), !dbg !277
  %a.ptr1171 = inttoptr i64 %self1168 to ptr, !dbg !277
  %a.ptr1172 = inttoptr i64 %fget1170 to ptr, !dbg !277
  %call1173 = call ptr @Checker.check_expr(ptr %a.ptr1171, ptr %a.ptr1172), !dbg !277
  %r.nat1174 = ptrtoint ptr %call1173 to i64, !dbg !277
  %hi_ty = alloca i64, align 8, !dbg !277
  store i64 %r.nat1174, ptr %hi_ty, align 8, !dbg !277
    #dbg_declare(ptr %hi_ty, !134, !DIExpression(), !278)
  %self1175 = load i64, ptr %self, align 8, !dbg !279
  %xm.ptr1176 = inttoptr i64 %payload1160 to ptr, !dbg !279
  %fget1177 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr1176), !dbg !279
  %a.ptr1178 = inttoptr i64 %self1175 to ptr, !dbg !279
  %a.ptr1179 = inttoptr i64 %fget1177 to ptr, !dbg !279
  %call1180 = call ptr @Checker.check_expr(ptr %a.ptr1178, ptr %a.ptr1179), !dbg !279
  %r.nat1181 = ptrtoint ptr %call1180 to i64, !dbg !279
  %lo_ty = alloca i64, align 8, !dbg !279
  store i64 %r.nat1181, ptr %lo_ty, align 8, !dbg !279
    #dbg_declare(ptr %lo_ty, !135, !DIExpression(), !280)
  %call1182 = call i64 @type_name(i64 %r.nat1167), !dbg !281
  %xtn = alloca i64, align 8, !dbg !281
  store i64 %call1182, ptr %xtn, align 8, !dbg !281
    #dbg_declare(ptr %xtn, !136, !DIExpression(), !282)
  %streq1183 = call i64 @str_eq(i64 %call1182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !281
  %cond1184 = trunc i64 %streq1183 to i1, !dbg !281
  br i1 %cond1184, label %then1185, label %else1186, !dbg !281

then1185:                                         ; preds = %match.arm1152
  %self1188 = load i64, ptr %self, align 8, !dbg !281
  %xm.ptr1189 = inttoptr i64 %payload1160 to ptr, !dbg !281
  %fget1190 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr1189), !dbg !281
  %call1191 = call i64 @Checker.error(i64 %self1188, i64 %fget1190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !281
  br label %merge1187, !dbg !281

else1186:                                         ; preds = %match.arm1152
  br label %merge1187, !dbg !281

merge1187:                                        ; preds = %else1186, %then1185
  %ifval1192 = phi i64 [ %call1191, %then1185 ], [ 0, %else1186 ], !dbg !281
  %streq1193 = call i64 @str_eq(i64 %call1182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !281
  %cond1194 = trunc i64 %streq1193 to i1, !dbg !281
  br i1 %cond1194, label %then1195, label %else1196, !dbg !281

then1195:                                         ; preds = %merge1187
  %self1198 = load i64, ptr %self, align 8, !dbg !281
  %xm.ptr1199 = inttoptr i64 %payload1160 to ptr, !dbg !281
  %fget1200 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr1199), !dbg !281
  %call1201 = call i64 @Checker.error(i64 %self1198, i64 %fget1200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !281
  br label %merge1197, !dbg !281

else1196:                                         ; preds = %merge1187
  br label %merge1197, !dbg !281

merge1197:                                        ; preds = %else1196, %then1195
  %ifval1202 = phi i64 [ %call1201, %then1195 ], [ 0, %else1196 ], !dbg !281
  %call1203 = call i64 @mk_i64(), !dbg !137
  ret i64 %call1203, !dbg !137
}

declare i64 @ExprStmt.__field_get_expr(i64)

define void @Checker.check_unused_result(ptr %0, ptr %1) !dbg !283 {
entry:
  %self = alloca ptr, align 8, !dbg !286
  store ptr %0, ptr %self, align 8, !dbg !286
  %e = alloca ptr, align 8, !dbg !286
  store ptr %1, ptr %e, align 8, !dbg !286
  %e1 = load ptr, ptr %e, align 8, !dbg !286
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !286
  %match.res = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res, align 8, !dbg !286
  %is.null = icmp eq i64 %v.i64, 0, !dbg !286
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !286

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !286
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !286
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !286
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !286
  br label %tag.done, !dbg !286

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !286
  br label %tag.done, !dbg !286

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !286
  %ctor.ptr = call ptr @Expr.Call(), !dbg !286
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !286
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !286
  %ctag = zext i8 %ctag.i8 to i64, !dbg !286
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !286
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !286

match.end:                                        ; preds = %match.arm77, %match.end13
  %match.val78 = load i64, ptr %match.res, align 8, !dbg !292
  ret void, !dbg !292

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !286
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !286
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !286
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !286
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !286
  %match.res2 = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res2, align 8, !dbg !286
  %is.null3 = icmp eq i64 %fget, 0, !dbg !286
  br i1 %is.null3, label %tag.null5, label %tag.gep4, !dbg !286

match.next:                                       ; preds = %tag.done
  br label %match.arm77, !dbg !292

tag.gep4:                                         ; preds = %match.arm
  %subj.ptr7 = inttoptr i64 %fget to ptr, !dbg !286
  %tag.ptr8 = getelementptr inbounds nuw %Expr, ptr %subj.ptr7, i32 0, i32 0, !dbg !286
  %tag.i89 = load i8, ptr %tag.ptr8, align 1, !dbg !286
  %tag.ext10 = zext i8 %tag.i89 to i64, !dbg !286
  br label %tag.done6, !dbg !286

tag.null5:                                        ; preds = %match.arm
  %tag.mask11 = and i64 %fget, 255, !dbg !286
  br label %tag.done6, !dbg !286

tag.done6:                                        ; preds = %tag.null5, %tag.gep4
  %tag12 = phi i64 [ %tag.ext10, %tag.gep4 ], [ %tag.mask11, %tag.null5 ], !dbg !286
  %ctor.ptr15 = call ptr @Expr.Ident(), !dbg !286
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !286
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !286
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !286
  %match.cmp19 = icmp eq i64 %tag12, %ctag18, !dbg !286
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !286

match.end13:                                      ; preds = %match.arm76, %merge57
  %match.val = load i64, ptr %match.res2, align 8, !dbg !292
  store i64 %match.val, ptr %match.res, align 8, !dbg !292
  br label %match.end, !dbg !292

match.arm14:                                      ; preds = %tag.done6
  %subj.ptr221 = inttoptr i64 %fget to ptr, !dbg !286
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !286
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !286
  %self24 = load i64, ptr %self, align 8, !dbg !293
  %xm.ptr25 = inttoptr i64 %payload23 to ptr, !dbg !293
  %fget26 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr25), !dbg !293
  %call = call i64 @Checker.get_ret_kind(i64 %self24, i64 %fget26), !dbg !293
  %kind = alloca i64, align 8, !dbg !293
  store i64 %call, ptr %kind, align 8, !dbg !293
    #dbg_declare(ptr %kind, !285, !DIExpression(), !294)
  %call27 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !293
  %cond = trunc i64 %call27 to i1, !dbg !293
  br i1 %cond, label %then, label %else, !dbg !293

match.next20:                                     ; preds = %tag.done6
  br label %match.arm76, !dbg !292

then:                                             ; preds = %match.arm14
  ret void, !dbg !295

else:                                             ; preds = %match.arm14
  br label %merge, !dbg !295

merge:                                            ; preds = %else
  %call28 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !295
  %cond29 = trunc i64 %call28 to i1, !dbg !295
  br i1 %cond29, label %then30, label %else31, !dbg !295

then30:                                           ; preds = %merge
  %self33 = load i64, ptr %self, align 8, !dbg !295
  %xm.ptr34 = inttoptr i64 %payload to ptr, !dbg !295
  %fget35 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr34), !dbg !295
  %field = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !295
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %field), !dbg !295
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !295
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !295
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !295
  %call38 = call i64 @Checker.error(i64 %self33, i64 %fget35, i64 %concat.i6437), !dbg !295
  ret void, !dbg !296

else31:                                           ; preds = %merge
  br label %merge32, !dbg !296

merge32:                                          ; preds = %else31
  %call39 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !296
  %cond40 = trunc i64 %call39 to i1, !dbg !296
  br i1 %cond40, label %then41, label %else42, !dbg !296

then41:                                           ; preds = %merge32
  %self44 = load i64, ptr %self, align 8, !dbg !296
  %xm.ptr45 = inttoptr i64 %payload to ptr, !dbg !296
  %fget46 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr45), !dbg !296
  %field47 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !296
  %concat48 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 %field47), !dbg !296
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !296
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !296
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !296
  %call52 = call i64 @Checker.error(i64 %self44, i64 %fget46, i64 %concat.i6451), !dbg !296
  ret void, !dbg !297

else42:                                           ; preds = %merge32
  br label %merge43, !dbg !297

merge43:                                          ; preds = %else42
  %call53 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !297
  %cond54 = trunc i64 %call53 to i1, !dbg !297
  br i1 %cond54, label %then55, label %else56, !dbg !297

then55:                                           ; preds = %merge43
  %self58 = load i64, ptr %self, align 8, !dbg !297
  %xm.ptr59 = inttoptr i64 %payload to ptr, !dbg !297
  %fget60 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr59), !dbg !297
  %field61 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !297
  %concat62 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 %field61), !dbg !297
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !297
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !297
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !297
  %call66 = call i64 @Checker.error(i64 %self58, i64 %fget60, i64 %concat.i6465), !dbg !297
  ret void, !dbg !292

else56:                                           ; preds = %merge43
  br label %merge57, !dbg !292

merge57:                                          ; preds = %else56
  %self67 = load i64, ptr %self, align 8, !dbg !292
  %xm.ptr68 = inttoptr i64 %payload to ptr, !dbg !292
  %fget69 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr68), !dbg !292
  %field70 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !292
  %concat71 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 %field70), !dbg !292
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !292
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !292
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !292
  %call75 = call i64 @Checker.warning(i64 %self67, i64 %fget69, i64 %concat.i6474), !dbg !292
  store i64 %call75, ptr %match.res2, align 8, !dbg !292
  br label %match.end13, !dbg !292

match.arm76:                                      ; preds = %match.next20
  br label %match.end13, !dbg !292

match.arm77:                                      ; preds = %match.next
  br label %match.end, !dbg !292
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

define void @Checker.emit_effect_error(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !298 {
entry:
  %self = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %self, align 8, !dbg !137
  %pos = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %pos, align 8, !dbg !137
  %callee = alloca ptr, align 8, !dbg !137
  store ptr %2, ptr %callee, align 8, !dbg !137
  %eff = alloca ptr, align 8, !dbg !137
  store ptr %3, ptr %eff, align 8, !dbg !137
  %self1 = load i64, ptr %self, align 8, !dbg !137
  %pos2 = load i64, ptr %pos, align 8, !dbg !137
  %callee3 = load ptr, ptr %callee, align 8, !dbg !137
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %callee3), !dbg !137
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !137
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !137
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !137
  %eff6 = load ptr, ptr %eff, align 8, !dbg !137
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %eff6), !dbg !137
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !137
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !137
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !137
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6410), !dbg !137
  ret void, !dbg !137
}

declare i64 @Checker.is_deprecated(i64, i64)

declare i64 @Checker.warning(i64, i64, i64)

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

define void @Checker.check_exhaustive_coverage(ptr %0, i64 %1, ptr %2, i1 %3, i1 %4, ptr %5) !dbg !299 {
entry:
  %self = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %self, align 8, !dbg !137
  %pos = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %pos, align 8, !dbg !137
  %subject_type = alloca ptr, align 8, !dbg !137
  store ptr %2, ptr %subject_type, align 8, !dbg !137
  %has_true = alloca i64, align 8, !dbg !137
  %p.nat = zext i1 %3 to i64, !dbg !137
  store i64 %p.nat, ptr %has_true, align 8, !dbg !137
  %has_false = alloca i64, align 8, !dbg !137
  %p.nat1 = zext i1 %4 to i64, !dbg !137
  store i64 %p.nat1, ptr %has_false, align 8, !dbg !137
  %covered = alloca ptr, align 8, !dbg !137
  store ptr %5, ptr %covered, align 8, !dbg !137
  %subject_type2 = load ptr, ptr %subject_type, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %subject_type2 to i64, !dbg !137
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %is.null = icmp eq i64 %v.i64, 0, !dbg !137
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !137

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !137
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !137
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !137
  br label %tag.done, !dbg !137

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !137
  br label %tag.done, !dbg !137

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !137
  %ctor.ptr = call ptr @Type.Enum(), !dbg !137
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !137
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !137
  %ctag = zext i8 %ctag.i8 to i64, !dbg !137
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.arm83, %match.arm76, %match.arm69, %merge53, %merge22
  %match.val = load i64, ptr %match.res, align 8, !dbg !309
  ret void, !dbg !309

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !137
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !137
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !137
  %missing = alloca i64, align 8, !dbg !310
  %call = call i64 @List.new(), !dbg !310
  store i64 %call, ptr %missing, align 8, !dbg !310
    #dbg_declare(ptr %missing, !301, !DIExpression(), !311)
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !312
  %fget = call i64 @EnumTypeInfo.__field_get_variants(ptr %xm.ptr), !dbg !312
  %variants = alloca i64, align 8, !dbg !312
  store i64 %fget, ptr %variants, align 8, !dbg !312
    #dbg_declare(ptr %variants, !302, !DIExpression(), !313)
  %call3 = call i64 @List.len(i64 %fget), !dbg !314
  %vcount = alloca i64, align 8, !dbg !314
  store i64 %call3, ptr %vcount, align 8, !dbg !314
    #dbg_declare(ptr %vcount, !303, !DIExpression(), !315)
  %vi = alloca i64, align 8, !dbg !316
  store i64 0, ptr %vi, align 8, !dbg !316
    #dbg_declare(ptr %vi, !304, !DIExpression(), !317)
  br label %while.cond, !dbg !318

match.next:                                       ; preds = %tag.done
  %ctor.ptr38 = call ptr @Type.Prim(), !dbg !319
  %ctag.ptr39 = getelementptr inbounds nuw %Type, ptr %ctor.ptr38, i32 0, i32 0, !dbg !319
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !319
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !319
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !319
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !319

while.cond:                                       ; preds = %merge, %match.arm
  %vi4 = load i64, ptr %vi, align 8, !dbg !318
  %lt = icmp slt i64 %vi4, %call3, !dbg !318
  %lt.i64 = zext i1 %lt to i64, !dbg !318
  %cond = trunc i64 %lt.i64 to i1, !dbg !318
  br i1 %cond, label %while.body, label %while.end, !dbg !318

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !320
  %idx = call i64 @List.__index(i64 %fget, i64 %vi5), !dbg !320
  %v = alloca i64, align 8, !dbg !320
  store i64 %idx, ptr %v, align 8, !dbg !320
    #dbg_declare(ptr %v, !305, !DIExpression(), !321)
  %call6 = call i64 @VariantInfo.__field_get_name(i64 %idx), !dbg !322
  %vname = alloca i64, align 8, !dbg !322
  store i64 %call6, ptr %vname, align 8, !dbg !322
    #dbg_declare(ptr %vname, !306, !DIExpression(), !323)
  %self7 = load i64, ptr %self, align 8, !dbg !322
  %covered8 = load i64, ptr %covered, align 8, !dbg !322
  %a.ptr = inttoptr i64 %self7 to ptr, !dbg !322
  %a.ptr9 = inttoptr i64 %covered8 to ptr, !dbg !322
  %a.ptr10 = inttoptr i64 %call6 to ptr, !dbg !322
  %call11 = call i1 @Checker.is_variant_covered(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !322
  %p.nat12 = zext i1 %call11 to i64, !dbg !322
  %eq = icmp eq i64 %p.nat12, 0, !dbg !322
  %eq.i64 = zext i1 %eq to i64, !dbg !322
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !322
  br i1 %cond13, label %then, label %else, !dbg !322

while.end:                                        ; preds = %while.cond
  %missing17 = load i64, ptr %missing, align 8, !dbg !324
  %call18 = call i64 @List.len(i64 %missing17), !dbg !324
  %gt = icmp sgt i64 %call18, 0, !dbg !324
  %gt.i64 = zext i1 %gt to i64, !dbg !324
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !324
  br i1 %cond19, label %then20, label %else21, !dbg !324

then:                                             ; preds = %while.body
  %missing14 = load i64, ptr %missing, align 8, !dbg !322
  %call15 = call i64 @List.push(i64 %missing14, i64 %call6), !dbg !322
  br label %merge, !dbg !322

else:                                             ; preds = %while.body
  br label %merge, !dbg !322

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !322
  %vi16 = load i64, ptr %vi, align 8, !dbg !324
  %add = add i64 %vi16, 1, !dbg !324
  store i64 %add, ptr %vi, align 8, !dbg !324
  br label %while.cond, !dbg !324

then20:                                           ; preds = %while.end
  %self23 = load i64, ptr %self, align 8, !dbg !319
  %missing24 = load i64, ptr %missing, align 8, !dbg !319
  %a.ptr25 = inttoptr i64 %self23 to ptr, !dbg !319
  %a.ptr26 = inttoptr i64 %missing24 to ptr, !dbg !319
  %call27 = call ptr @Checker.join_names(ptr %a.ptr25, ptr %a.ptr26), !dbg !319
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !319
  %missing_str = alloca i64, align 8, !dbg !319
  store i64 %r.nat, ptr %missing_str, align 8, !dbg !319
    #dbg_declare(ptr %missing_str, !307, !DIExpression(), !325)
  %self28 = load i64, ptr %self, align 8, !dbg !319
  %pos29 = load i64, ptr %pos, align 8, !dbg !319
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !319
  %fget31 = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr30), !dbg !319
  %a.ptr32 = inttoptr i64 %self28 to ptr, !dbg !319
  %a.ptr33 = inttoptr i64 %pos29 to ptr, !dbg !319
  %a.ptr34 = inttoptr i64 %fget31 to ptr, !dbg !319
  %a.ptr35 = inttoptr i64 %r.nat to ptr, !dbg !319
  call void @Checker.emit_non_exhaustive_enum(ptr %a.ptr32, ptr %a.ptr33, ptr %a.ptr34, ptr %a.ptr35), !dbg !319
  br label %merge22, !dbg !319

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !319

merge22:                                          ; preds = %else21, %then20
  %ifval36 = phi i64 [ 0, %then20 ], [ 0, %else21 ], !dbg !319
  store i64 %ifval36, ptr %match.res, align 8, !dbg !319
  br label %match.end, !dbg !319

match.arm37:                                      ; preds = %match.next
  %subj.ptr244 = inttoptr i64 %v.i64 to ptr, !dbg !319
  %pay.ptr45 = getelementptr inbounds nuw %Type, ptr %subj.ptr244, i32 0, i32 1, !dbg !319
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !319
  %xm.ptr47 = inttoptr i64 %payload46 to ptr, !dbg !319
  %fget48 = call i64 @PrimType.__field_get_name(ptr %xm.ptr47), !dbg !319
  %call49 = call i64 @str_eq(i64 %fget48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !319
  %cond50 = trunc i64 %call49 to i1, !dbg !319
  br i1 %cond50, label %then51, label %else52, !dbg !319

match.next43:                                     ; preds = %match.next
  %ctor.ptr70 = call ptr @Type.Void(), !dbg !319
  %ctag.ptr71 = getelementptr inbounds nuw %Type, ptr %ctor.ptr70, i32 0, i32 0, !dbg !319
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !319
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !319
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !319
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !319

then51:                                           ; preds = %match.arm37
  %self54 = load i64, ptr %self, align 8, !dbg !319
  %pos55 = load i64, ptr %pos, align 8, !dbg !319
  %has_true56 = load i64, ptr %has_true, align 8, !dbg !319
  %has_false57 = load i64, ptr %has_false, align 8, !dbg !319
  %a.ptr58 = inttoptr i64 %self54 to ptr, !dbg !319
  %a.ptr59 = inttoptr i64 %pos55 to ptr, !dbg !319
  %a.i1 = trunc i64 %has_true56 to i1, !dbg !319
  %a.i160 = trunc i64 %has_false57 to i1, !dbg !319
  call void @Checker.check_bool_exhaustive(ptr %a.ptr58, ptr %a.ptr59, i1 %a.i1, i1 %a.i160), !dbg !319
  br label %merge53, !dbg !319

else52:                                           ; preds = %match.arm37
  %self61 = load i64, ptr %self, align 8, !dbg !319
  %pos62 = load i64, ptr %pos, align 8, !dbg !319
  %xm.ptr63 = inttoptr i64 %payload46 to ptr, !dbg !319
  %fget64 = call i64 @PrimType.__field_get_name(ptr %xm.ptr63), !dbg !319
  %a.ptr65 = inttoptr i64 %self61 to ptr, !dbg !319
  %a.ptr66 = inttoptr i64 %pos62 to ptr, !dbg !319
  %a.ptr67 = inttoptr i64 %fget64 to ptr, !dbg !319
  call void @Checker.emit_wildcard_required(ptr %a.ptr65, ptr %a.ptr66, ptr %a.ptr67), !dbg !319
  br label %merge53, !dbg !319

merge53:                                          ; preds = %else52, %then51
  %ifval68 = phi i64 [ 0, %then51 ], [ 0, %else52 ], !dbg !319
  store i64 %ifval68, ptr %match.res, align 8, !dbg !319
  br label %match.end, !dbg !319

match.arm69:                                      ; preds = %match.next43
  br label %match.end, !dbg !319

match.next75:                                     ; preds = %match.next43
  %ctor.ptr77 = call ptr @Type.Error(), !dbg !319
  %ctag.ptr78 = getelementptr inbounds nuw %Type, ptr %ctor.ptr77, i32 0, i32 0, !dbg !319
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !319
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !319
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !319
  br i1 %match.cmp81, label %match.arm76, label %match.next82, !dbg !319

match.arm76:                                      ; preds = %match.next75
  br label %match.end, !dbg !319

match.next82:                                     ; preds = %match.next75
  br label %match.arm83, !dbg !319

match.arm83:                                      ; preds = %match.next82
  %subject_type84 = load ptr, ptr %subject_type, align 8, !dbg !309
  %v.i6485 = ptrtoint ptr %subject_type84 to i64, !dbg !309
  %call86 = call i64 @type_name(i64 %v.i6485), !dbg !309
  %tname = alloca i64, align 8, !dbg !309
  store i64 %call86, ptr %tname, align 8, !dbg !309
    #dbg_declare(ptr %tname, !308, !DIExpression(), !326)
  %self87 = load i64, ptr %self, align 8, !dbg !309
  %pos88 = load i64, ptr %pos, align 8, !dbg !309
  %a.ptr89 = inttoptr i64 %self87 to ptr, !dbg !309
  %a.ptr90 = inttoptr i64 %pos88 to ptr, !dbg !309
  %a.ptr91 = inttoptr i64 %call86 to ptr, !dbg !309
  call void @Checker.emit_wildcard_required(ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91), !dbg !309
  store i64 0, ptr %match.res, align 8, !dbg !309
  br label %match.end, !dbg !309
}

declare i64 @Expr.Block()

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

define i1 @Checker.is_variant_covered(ptr %0, ptr %1, ptr %2) !dbg !327 {
entry:
  %self = alloca ptr, align 8, !dbg !309
  store ptr %0, ptr %self, align 8, !dbg !309
  %covered = alloca ptr, align 8, !dbg !309
  store ptr %1, ptr %covered, align 8, !dbg !309
  %name = alloca ptr, align 8, !dbg !309
  store ptr %2, ptr %name, align 8, !dbg !309
  %covered1 = load i64, ptr %covered, align 8, !dbg !332
  %call = call i64 @List.len(i64 %covered1), !dbg !332
  %count = alloca i64, align 8, !dbg !332
  store i64 %call, ptr %count, align 8, !dbg !332
    #dbg_declare(ptr %count, !329, !DIExpression(), !333)
  %i = alloca i64, align 8, !dbg !334
  store i64 0, ptr %i, align 8, !dbg !334
    #dbg_declare(ptr %i, !330, !DIExpression(), !335)
  br label %while.cond, !dbg !336

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !336
  %lt = icmp slt i64 %i2, %call, !dbg !336
  %lt.i64 = zext i1 %lt to i64, !dbg !336
  %cond = trunc i64 %lt.i64 to i1, !dbg !336
  br i1 %cond, label %while.body, label %while.end, !dbg !336

while.body:                                       ; preds = %while.cond
  %covered3 = load i64, ptr %covered, align 8, !dbg !337
  %i4 = load i64, ptr %i, align 8, !dbg !337
  %idx = call i64 @List.__index(i64 %covered3, i64 %i4), !dbg !337
  %c = alloca i64, align 8, !dbg !337
  store i64 %idx, ptr %c, align 8, !dbg !337
    #dbg_declare(ptr %c, !331, !DIExpression(), !338)
  %name5 = load ptr, ptr %name, align 8, !dbg !337
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !337
  %call6 = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !337
  %cond7 = trunc i64 %call6 to i1, !dbg !337
  br i1 %cond7, label %then, label %else, !dbg !337

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !339

then:                                             ; preds = %while.body
  ret i1 true, !dbg !340

else:                                             ; preds = %while.body
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !341
  %add = add i64 %i8, 1, !dbg !341
  store i64 %add, ptr %i, align 8, !dbg !341
  br label %while.cond, !dbg !341
}

define ptr @Checker.join_names(ptr %0, ptr %1) !dbg !287 {
entry:
  %self = alloca ptr, align 8, !dbg !339
  store ptr %0, ptr %self, align 8, !dbg !339
  %names = alloca ptr, align 8, !dbg !339
  store ptr %1, ptr %names, align 8, !dbg !339
  %result = alloca ptr, align 8, !dbg !342
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !342
    #dbg_declare(ptr %result, !289, !DIExpression(), !343)
  %names1 = load i64, ptr %names, align 8, !dbg !344
  %call = call i64 @List.len(i64 %names1), !dbg !344
  %count = alloca i64, align 8, !dbg !344
  store i64 %call, ptr %count, align 8, !dbg !344
    #dbg_declare(ptr %count, !290, !DIExpression(), !345)
  %i = alloca i64, align 8, !dbg !346
  store i64 0, ptr %i, align 8, !dbg !346
    #dbg_declare(ptr %i, !291, !DIExpression(), !347)
  br label %while.cond, !dbg !348

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !348
  %lt = icmp slt i64 %i2, %call, !dbg !348
  %lt.i64 = zext i1 %lt to i64, !dbg !348
  %cond = trunc i64 %lt.i64 to i1, !dbg !348
  br i1 %cond, label %while.body, label %while.end, !dbg !348

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !348
  %gt = icmp sgt i64 %i3, 0, !dbg !348
  %gt.i64 = zext i1 %gt to i64, !dbg !348
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !348
  br i1 %cond4, label %then, label %else, !dbg !348

while.end:                                        ; preds = %while.cond
  %result16 = load ptr, ptr %result, align 8, !dbg !286
  %v.i6417 = ptrtoint ptr %result16 to i64, !dbg !286
  %ret.ptr = inttoptr i64 %v.i6417 to ptr, !dbg !286
  ret ptr %ret.ptr, !dbg !286

then:                                             ; preds = %while.body
  %result5 = load ptr, ptr %result, align 8, !dbg !349
  %v.i64 = ptrtoint ptr %result5 to i64, !dbg !349
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !349
  %call6 = call ptr @__vela_string_concat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !349
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !349
  store i64 %r.nat, ptr %result, align 8, !dbg !349
  br label %merge, !dbg !349

else:                                             ; preds = %while.body
  br label %merge, !dbg !349

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ 0, %else ], !dbg !349
  %result7 = load ptr, ptr %result, align 8, !dbg !350
  %v.i648 = ptrtoint ptr %result7 to i64, !dbg !350
  %names9 = load i64, ptr %names, align 8, !dbg !350
  %i10 = load i64, ptr %i, align 8, !dbg !350
  %idx = call i64 @List.__index(i64 %names9, i64 %i10), !dbg !350
  %a.ptr11 = inttoptr i64 %v.i648 to ptr, !dbg !350
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !350
  %call13 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr %a.ptr12), !dbg !350
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !350
  store i64 %r.nat14, ptr %result, align 8, !dbg !350
  %i15 = load i64, ptr %i, align 8, !dbg !351
  %add = add i64 %i15, 1, !dbg !351
  store i64 %add, ptr %i, align 8, !dbg !351
  br label %while.cond, !dbg !351
}

define void @Checker.emit_non_exhaustive_enum(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !352 {
entry:
  %self = alloca ptr, align 8, !dbg !286
  store ptr %0, ptr %self, align 8, !dbg !286
  %pos = alloca i64, align 8, !dbg !286
  store i64 %1, ptr %pos, align 8, !dbg !286
  %enum_name = alloca ptr, align 8, !dbg !286
  store ptr %2, ptr %enum_name, align 8, !dbg !286
  %missing = alloca ptr, align 8, !dbg !286
  store ptr %3, ptr %missing, align 8, !dbg !286
  %self1 = load i64, ptr %self, align 8, !dbg !286
  %pos2 = load i64, ptr %pos, align 8, !dbg !286
  %enum_name3 = load ptr, ptr %enum_name, align 8, !dbg !286
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %enum_name3), !dbg !286
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !286
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !286
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !286
  %missing6 = load ptr, ptr %missing, align 8, !dbg !286
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %missing6), !dbg !286
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !286
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i648), !dbg !286
  ret void, !dbg !286
}

declare i64 @EnumTypeInfo.__field_get_name(i64)

declare i64 @Type.Prim()

declare i64 @PrimType.__field_get_name(i64)

define void @Checker.check_bool_exhaustive(ptr %0, i64 %1, i1 %2, i1 %3) !dbg !353 {
entry:
  %self = alloca ptr, align 8, !dbg !286
  store ptr %0, ptr %self, align 8, !dbg !286
  %pos = alloca i64, align 8, !dbg !286
  store i64 %1, ptr %pos, align 8, !dbg !286
  %has_true = alloca i64, align 8, !dbg !286
  %p.nat = zext i1 %2 to i64, !dbg !286
  store i64 %p.nat, ptr %has_true, align 8, !dbg !286
  %has_false = alloca i64, align 8, !dbg !286
  %p.nat1 = zext i1 %3 to i64, !dbg !286
  store i64 %p.nat1, ptr %has_false, align 8, !dbg !286
  %has_true2 = load i64, ptr %has_true, align 8, !dbg !286
  %eq = icmp eq i64 %has_true2, 0, !dbg !286
  %eq.i64 = zext i1 %eq to i64, !dbg !286
  %cond = trunc i64 %eq.i64 to i1, !dbg !286
  br i1 %cond, label %then, label %else, !dbg !286

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !286
  %pos4 = load i64, ptr %pos, align 8, !dbg !286
  %call = call i64 @Checker.error(i64 %self3, i64 %pos4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !286
  br label %merge, !dbg !286

else:                                             ; preds = %entry
  br label %merge, !dbg !286

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !286
  %has_false5 = load i64, ptr %has_false, align 8, !dbg !286
  %eq6 = icmp eq i64 %has_false5, 0, !dbg !286
  %eq.i647 = zext i1 %eq6 to i64, !dbg !286
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !286
  br i1 %cond8, label %then9, label %else10, !dbg !286

then9:                                            ; preds = %merge
  %self12 = load i64, ptr %self, align 8, !dbg !286
  %pos13 = load i64, ptr %pos, align 8, !dbg !286
  %call14 = call i64 @Checker.error(i64 %self12, i64 %pos13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !286
  br label %merge11, !dbg !286

else10:                                           ; preds = %merge
  br label %merge11, !dbg !286

merge11:                                          ; preds = %else10, %then9
  %ifval15 = phi i64 [ %call14, %then9 ], [ 0, %else10 ], !dbg !286
  ret void, !dbg !286
}

define void @Checker.emit_wildcard_required(ptr %0, i64 %1, ptr %2) !dbg !354 {
entry:
  %self = alloca ptr, align 8, !dbg !286
  store ptr %0, ptr %self, align 8, !dbg !286
  %pos = alloca i64, align 8, !dbg !286
  store i64 %1, ptr %pos, align 8, !dbg !286
  %tname = alloca ptr, align 8, !dbg !286
  store ptr %2, ptr %tname, align 8, !dbg !286
  %self1 = load i64, ptr %self, align 8, !dbg !286
  %pos2 = load i64, ptr %pos, align 8, !dbg !286
  %tname3 = load ptr, ptr %tname, align 8, !dbg !286
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %tname3), !dbg !286
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !286
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !286
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !286
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i645), !dbg !286
  ret void, !dbg !286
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
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136}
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
!114 = !DILocalVariable(name: "xt", scope: !90, file: !1, line: 455, type: !7)
!115 = !DILocalVariable(name: "base_type", scope: !90, file: !1, line: 461, type: !7)
!116 = !DILocalVariable(name: "index_type", scope: !90, file: !1, line: 462, type: !7)
!117 = !DILocalVariable(name: "base_type", scope: !90, file: !1, line: 467, type: !7)
!118 = !DILocalVariable(name: "low_type", scope: !90, file: !1, line: 468, type: !7)
!119 = !DILocalVariable(name: "high_type", scope: !90, file: !1, line: 469, type: !7)
!120 = !DILocalVariable(name: "left", scope: !90, file: !1, line: 490, type: !7)
!121 = !DILocalVariable(name: "found", scope: !90, file: !1, line: 497, type: !7)
!122 = !DILocalVariable(name: "cond_type", scope: !90, file: !1, line: 516, type: !7)
!123 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 517, type: !7)
!124 = !DILocalVariable(name: "subject_type", scope: !90, file: !1, line: 535, type: !7)
!125 = !DILocalVariable(name: "has_wildcard", scope: !90, file: !1, line: 538, type: !7)
!126 = !DILocalVariable(name: "has_true", scope: !90, file: !1, line: 539, type: !7)
!127 = !DILocalVariable(name: "has_false", scope: !90, file: !1, line: 540, type: !7)
!128 = !DILocalVariable(name: "covered", scope: !90, file: !1, line: 541, type: !7)
!129 = !DILocalVariable(name: "pat", scope: !90, file: !1, line: 544, type: !7)
!130 = !DILocalVariable(name: "has_binding", scope: !90, file: !1, line: 545, type: !7)
!131 = !DILocalVariable(name: "bval", scope: !90, file: !1, line: 552, type: !7)
!132 = !DILocalVariable(name: "body", scope: !90, file: !1, line: 576, type: !7)
!133 = !DILocalVariable(name: "x_ty", scope: !90, file: !1, line: 605, type: !7)
!134 = !DILocalVariable(name: "hi_ty", scope: !90, file: !1, line: 606, type: !7)
!135 = !DILocalVariable(name: "lo_ty", scope: !90, file: !1, line: 607, type: !7)
!136 = !DILocalVariable(name: "xtn", scope: !90, file: !1, line: 609, type: !7)
!137 = !DILocation(line: 616, column: 17, scope: !90)
!138 = !DILocation(line: 259, column: 25, scope: !90)
!139 = !DILocation(line: 233, column: 21, scope: !90)
!140 = !DILocation(line: 236, column: 17, scope: !90)
!141 = !DILocation(line: 236, scope: !90)
!142 = !DILocation(line: 239, column: 25, scope: !90)
!143 = !DILocation(line: 244, column: 17, scope: !90)
!144 = !DILocation(line: 244, scope: !90)
!145 = !DILocation(line: 247, column: 25, scope: !90)
!146 = !DILocation(line: 252, column: 17, scope: !90)
!147 = !DILocation(line: 252, scope: !90)
!148 = !DILocation(line: 255, column: 25, scope: !90)
!149 = !DILocation(line: 264, column: 17, scope: !90)
!150 = !DILocation(line: 267, column: 17, scope: !90)
!151 = !DILocation(line: 270, column: 17, scope: !90)
!152 = !DILocation(line: 273, column: 17, scope: !90)
!153 = !DILocation(line: 276, column: 17, scope: !90)
!154 = !DILocation(line: 276, scope: !90)
!155 = !DILocation(line: 277, column: 17, scope: !90)
!156 = !DILocation(line: 277, scope: !90)
!157 = !DILocation(line: 324, column: 17, scope: !90)
!158 = !DILocation(line: 316, column: 41, scope: !90)
!159 = !DILocation(line: 284, column: 25, scope: !90)
!160 = !DILocation(line: 284, scope: !90)
!161 = !DILocation(line: 291, column: 25, scope: !90)
!162 = !DILocation(line: 294, column: 25, scope: !90)
!163 = !DILocation(line: 294, scope: !90)
!164 = !DILocation(line: 301, column: 25, scope: !90)
!165 = !DILocation(line: 306, column: 25, scope: !90)
!166 = !DILocation(line: 311, column: 25, scope: !90)
!167 = !DILocation(line: 313, column: 39, scope: !90)
!168 = !DILocation(line: 314, column: 39, scope: !90)
!169 = !DILocation(line: 315, column: 41, scope: !90)
!170 = !DILocation(line: 327, column: 17, scope: !90)
!171 = !DILocation(line: 327, scope: !90)
!172 = !DILocation(line: 343, column: 25, scope: !90)
!173 = !DILocation(line: 330, column: 25, scope: !90)
!174 = !DILocation(line: 330, scope: !90)
!175 = !DILocation(line: 334, column: 25, scope: !90)
!176 = !DILocation(line: 337, column: 25, scope: !90)
!177 = !DILocation(line: 340, column: 25, scope: !90)
!178 = !DILocation(line: 450, column: 25, scope: !90)
!179 = !DILocation(line: 361, column: 33, scope: !90)
!180 = !DILocation(line: 353, column: 62, scope: !90)
!181 = !DILocation(line: 356, column: 47, scope: !90)
!182 = !DILocation(line: 361, scope: !90)
!183 = !DILocation(line: 409, column: 25, scope: !90)
!184 = !DILocation(line: 398, column: 53, scope: !90)
!185 = !DILocation(line: 385, column: 33, scope: !90)
!186 = !DILocation(line: 385, scope: !90)
!187 = !DILocation(line: 389, column: 45, scope: !90)
!188 = !DILocation(line: 394, column: 41, scope: !90)
!189 = !DILocation(line: 394, scope: !90)
!190 = !DILocation(line: 412, column: 25, scope: !90)
!191 = !DILocation(line: 412, scope: !90)
!192 = !DILocation(line: 445, column: 33, scope: !90)
!193 = !DILocation(line: 416, column: 33, scope: !90)
!194 = !DILocation(line: 416, scope: !90)
!195 = !DILocation(line: 417, column: 33, scope: !90)
!196 = !DILocation(line: 417, scope: !90)
!197 = !DILocation(line: 418, column: 33, scope: !90)
!198 = !DILocation(line: 418, scope: !90)
!199 = !DILocation(line: 419, column: 33, scope: !90)
!200 = !DILocation(line: 442, column: 33, scope: !90)
!201 = !DILocation(line: 420, column: 37, scope: !90)
!202 = !DILocation(line: 420, scope: !90)
!203 = !DILocation(line: 421, column: 37, scope: !90)
!204 = !DILocation(line: 421, scope: !90)
!205 = !DILocation(line: 428, column: 33, scope: !90)
!206 = !DILocation(line: 428, scope: !90)
!207 = !DILocation(line: 429, column: 33, scope: !90)
!208 = !DILocation(line: 429, scope: !90)
!209 = !DILocation(line: 430, column: 33, scope: !90)
!210 = !DILocation(line: 430, scope: !90)
!211 = !DILocation(line: 431, column: 33, scope: !90)
!212 = !DILocation(line: 425, column: 41, scope: !90)
!213 = !DILocation(line: 432, column: 37, scope: !90)
!214 = !DILocation(line: 432, scope: !90)
!215 = !DILocation(line: 436, column: 40, scope: !90)
!216 = !DILocation(line: 455, column: 17, scope: !90)
!217 = !DILocation(line: 455, scope: !90)
!218 = !DILocation(line: 458, column: 17, scope: !90)
!219 = !DILocation(line: 461, column: 17, scope: !90)
!220 = !DILocation(line: 461, scope: !90)
!221 = !DILocation(line: 462, column: 17, scope: !90)
!222 = !DILocation(line: 462, scope: !90)
!223 = !DILocation(line: 464, column: 17, scope: !90)
!224 = !DILocation(line: 467, column: 17, scope: !90)
!225 = !DILocation(line: 467, scope: !90)
!226 = !DILocation(line: 468, column: 17, scope: !90)
!227 = !DILocation(line: 468, scope: !90)
!228 = !DILocation(line: 469, column: 17, scope: !90)
!229 = !DILocation(line: 469, scope: !90)
!230 = !DILocation(line: 483, column: 17, scope: !90)
!231 = !DILocation(line: 472, column: 34, scope: !90)
!232 = !DILocation(line: 478, column: 35, scope: !90)
!233 = !DILocation(line: 487, column: 17, scope: !90)
!234 = !DILocation(line: 490, column: 17, scope: !90)
!235 = !DILocation(line: 490, scope: !90)
!236 = !DILocation(line: 492, column: 17, scope: !90)
!237 = !DILocation(line: 497, column: 17, scope: !90)
!238 = !DILocation(line: 497, scope: !90)
!239 = !DILocation(line: 503, column: 25, scope: !90)
!240 = !DILocation(line: 500, column: 25, scope: !90)
!241 = !DILocation(line: 509, column: 17, scope: !90)
!242 = !DILocation(line: 528, column: 17, scope: !90)
!243 = !DILocation(line: 516, column: 17, scope: !90)
!244 = !DILocation(line: 516, scope: !90)
!245 = !DILocation(line: 517, column: 17, scope: !90)
!246 = !DILocation(line: 517, scope: !90)
!247 = !DILocation(line: 584, column: 17, scope: !90)
!248 = !DILocation(line: 535, column: 17, scope: !90)
!249 = !DILocation(line: 535, scope: !90)
!250 = !DILocation(line: 538, column: 17, scope: !90)
!251 = !DILocation(line: 538, scope: !90)
!252 = !DILocation(line: 539, column: 17, scope: !90)
!253 = !DILocation(line: 539, scope: !90)
!254 = !DILocation(line: 540, column: 17, scope: !90)
!255 = !DILocation(line: 540, scope: !90)
!256 = !DILocation(line: 541, column: 17, scope: !90)
!257 = !DILocation(line: 541, scope: !90)
!258 = !DILocation(line: 543, column: 17, scope: !90)
!259 = !DILocation(line: 544, column: 21, scope: !90)
!260 = !DILocation(line: 544, scope: !90)
!261 = !DILocation(line: 545, column: 21, scope: !90)
!262 = !DILocation(line: 545, scope: !90)
!263 = !DILocation(line: 576, column: 25, scope: !90)
!264 = !DILocation(line: 560, column: 41, scope: !90)
!265 = !DILocation(line: 549, column: 68, scope: !90)
!266 = !DILocation(line: 552, column: 29, scope: !90)
!267 = !DILocation(line: 552, scope: !90)
!268 = !DILocation(line: 554, column: 58, scope: !90)
!269 = !DILocation(line: 553, column: 56, scope: !90)
!270 = !DILocation(line: 576, scope: !90)
!271 = !DILocation(line: 588, column: 17, scope: !90)
!272 = !DILocation(line: 593, column: 17, scope: !90)
!273 = !DILocation(line: 597, column: 17, scope: !90)
!274 = !DILocation(line: 600, column: 17, scope: !90)
!275 = !DILocation(line: 605, column: 17, scope: !90)
!276 = !DILocation(line: 605, scope: !90)
!277 = !DILocation(line: 606, column: 17, scope: !90)
!278 = !DILocation(line: 606, scope: !90)
!279 = !DILocation(line: 607, column: 17, scope: !90)
!280 = !DILocation(line: 607, scope: !90)
!281 = !DILocation(line: 609, column: 17, scope: !90)
!282 = !DILocation(line: 609, scope: !90)
!283 = distinct !DISubprogram(name: "Checker.check_unused_result", linkageName: "Checker.check_unused_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285}
!285 = !DILocalVariable(name: "kind", scope: !283, file: !1, line: 713, type: !7)
!286 = !DILocation(line: 686, column: 9, scope: !287)
!287 = distinct !DISubprogram(name: "Checker.join_names", linkageName: "Checker.join_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291}
!289 = !DILocalVariable(name: "result", scope: !287, file: !1, line: 676, type: !7)
!290 = !DILocalVariable(name: "count", scope: !287, file: !1, line: 677, type: !7)
!291 = !DILocalVariable(name: "i", scope: !287, file: !1, line: 678, type: !7)
!292 = !DILocation(line: 725, column: 29, scope: !283)
!293 = !DILocation(line: 713, column: 25, scope: !283)
!294 = !DILocation(line: 713, scope: !283)
!295 = !DILocation(line: 714, column: 51, scope: !283)
!296 = !DILocation(line: 717, column: 29, scope: !283)
!297 = !DILocation(line: 721, column: 29, scope: !283)
!298 = distinct !DISubprogram(name: "Checker.emit_effect_error", linkageName: "Checker.emit_effect_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!299 = distinct !DISubprogram(name: "Checker.check_exhaustive_coverage", linkageName: "Checker.check_exhaustive_coverage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !300)
!300 = !{!301, !302, !303, !304, !305, !306, !307, !308}
!301 = !DILocalVariable(name: "missing", scope: !299, file: !1, line: 631, type: !7)
!302 = !DILocalVariable(name: "variants", scope: !299, file: !1, line: 632, type: !7)
!303 = !DILocalVariable(name: "vcount", scope: !299, file: !1, line: 633, type: !7)
!304 = !DILocalVariable(name: "vi", scope: !299, file: !1, line: 634, type: !7)
!305 = !DILocalVariable(name: "v", scope: !299, file: !1, line: 636, type: !7)
!306 = !DILocalVariable(name: "vname", scope: !299, file: !1, line: 637, type: !7)
!307 = !DILocalVariable(name: "missing_str", scope: !299, file: !1, line: 644, type: !7)
!308 = !DILocalVariable(name: "tname", scope: !299, file: !1, line: 658, type: !7)
!309 = !DILocation(line: 658, column: 17, scope: !299)
!310 = !DILocation(line: 631, column: 17, scope: !299)
!311 = !DILocation(line: 631, scope: !299)
!312 = !DILocation(line: 632, column: 17, scope: !299)
!313 = !DILocation(line: 632, scope: !299)
!314 = !DILocation(line: 633, column: 17, scope: !299)
!315 = !DILocation(line: 633, scope: !299)
!316 = !DILocation(line: 634, column: 17, scope: !299)
!317 = !DILocation(line: 634, scope: !299)
!318 = !DILocation(line: 635, column: 17, scope: !299)
!319 = !DILocation(line: 644, column: 21, scope: !299)
!320 = !DILocation(line: 636, column: 21, scope: !299)
!321 = !DILocation(line: 636, scope: !299)
!322 = !DILocation(line: 637, column: 21, scope: !299)
!323 = !DILocation(line: 637, scope: !299)
!324 = !DILocation(line: 641, column: 24, scope: !299)
!325 = !DILocation(line: 644, scope: !299)
!326 = !DILocation(line: 658, scope: !299)
!327 = distinct !DISubprogram(name: "Checker.is_variant_covered", linkageName: "Checker.is_variant_covered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !328)
!328 = !{!329, !330, !331}
!329 = !DILocalVariable(name: "count", scope: !327, file: !1, line: 665, type: !7)
!330 = !DILocalVariable(name: "i", scope: !327, file: !1, line: 666, type: !7)
!331 = !DILocalVariable(name: "c", scope: !327, file: !1, line: 668, type: !7)
!332 = !DILocation(line: 665, column: 9, scope: !327)
!333 = !DILocation(line: 665, scope: !327)
!334 = !DILocation(line: 666, column: 9, scope: !327)
!335 = !DILocation(line: 666, scope: !327)
!336 = !DILocation(line: 667, column: 9, scope: !327)
!337 = !DILocation(line: 668, column: 13, scope: !327)
!338 = !DILocation(line: 668, scope: !327)
!339 = !DILocation(line: 672, column: 9, scope: !327)
!340 = !DILocation(line: 669, column: 34, scope: !327)
!341 = !DILocation(line: 670, column: 15, scope: !327)
!342 = !DILocation(line: 676, column: 9, scope: !287)
!343 = !DILocation(line: 676, scope: !287)
!344 = !DILocation(line: 677, column: 9, scope: !287)
!345 = !DILocation(line: 677, scope: !287)
!346 = !DILocation(line: 678, column: 9, scope: !287)
!347 = !DILocation(line: 678, scope: !287)
!348 = !DILocation(line: 679, column: 9, scope: !287)
!349 = !DILocation(line: 681, column: 24, scope: !287)
!350 = !DILocation(line: 683, column: 20, scope: !287)
!351 = !DILocation(line: 684, column: 15, scope: !287)
!352 = distinct !DISubprogram(name: "Checker.emit_non_exhaustive_enum", linkageName: "Checker.emit_non_exhaustive_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!353 = distinct !DISubprogram(name: "Checker.check_bool_exhaustive", linkageName: "Checker.check_bool_exhaustive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!354 = distinct !DISubprogram(name: "Checker.emit_wildcard_required", linkageName: "Checker.emit_wildcard_required", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
