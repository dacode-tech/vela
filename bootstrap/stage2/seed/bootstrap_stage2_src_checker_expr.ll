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

match.end:                                        ; preds = %merge522, %match.next465, %merge485, %merge453, %merge429, %match.end376, %match.end256, %match.end162, %match.end78, %match.end23, %match.arm
  %match.val534 = load i64, ptr %match.res, align 8, !dbg !67
  ret void, !dbg !67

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
  %ctor.ptr44 = call ptr @Stmt.Assign(), !dbg !68
  %ctag.ptr45 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr44, i32 0, i32 0, !dbg !68
  %ctag.i846 = load i8, ptr %ctag.ptr45, align 1, !dbg !68
  %ctag47 = zext i8 %ctag.i846 to i64, !dbg !68
  %match.cmp48 = icmp eq i64 %tag, %ctag47, !dbg !68
  br i1 %match.cmp48, label %match.arm43, label %match.next49, !dbg !68

match.end23:                                      ; preds = %match.arm40, %match.next26, %merge
  %match.val = load i64, ptr %match.res21, align 8, !dbg !68
  store i64 %match.val, ptr %match.res, align 8, !dbg !68
  br label %match.end, !dbg !68

match.arm24:                                      ; preds = %match.arm9
  %payload27 = ashr i64 %fget20, 8, !dbg !47
  %self28 = load i64, ptr %self, align 8, !dbg !69
  %a.ptr29 = inttoptr i64 %self28 to ptr, !dbg !69
  %a.ptr30 = inttoptr i64 %payload27 to ptr, !dbg !69
  %call31 = call i64 @Checker.check_expr(ptr %a.ptr29, ptr %a.ptr30), !dbg !69
  %vt = alloca i64, align 8, !dbg !69
  store i64 %call31, ptr %vt, align 8, !dbg !69
    #dbg_declare(ptr %vt, !51, !DIExpression(), !70)
  %self32 = load i64, ptr %self, align 8, !dbg !68
  %xm.ptr33 = inttoptr i64 %self32 to ptr, !dbg !68
  %fget34 = call i64 @Checker.__field_get_ret_type(ptr %xm.ptr33), !dbg !68
  %ret_copy = alloca i64, align 8, !dbg !68
  store i64 %fget34, ptr %ret_copy, align 8, !dbg !68
    #dbg_declare(ptr %ret_copy, !52, !DIExpression(), !71)
  %call35 = call i64 @compatible(i64 %fget34, i64 %call31), !dbg !68
  %not.cmp = icmp eq i64 %call35, 0, !dbg !68
  %not = zext i1 %not.cmp to i64, !dbg !68
  %cond = trunc i64 %not to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

match.next26:                                     ; preds = %match.arm9
  %tag.val41 = call i64 @Option.None(), !dbg !68
  %match.cmp42 = icmp eq i64 %tag22, %tag.val41, !dbg !68
  br i1 %match.cmp42, label %match.arm40, label %match.end23, !dbg !68

then:                                             ; preds = %match.arm24
  %self36 = load i64, ptr %self, align 8, !dbg !68
  %xm.ptr37 = inttoptr i64 %payload18 to ptr, !dbg !68
  %fget38 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr37), !dbg !68
  %call39 = call i64 @Checker.check_narrowing_conversion(i64 %self36, i64 %fget38, i64 %call31, i64 %fget34), !dbg !68
  br label %merge, !dbg !68

else:                                             ; preds = %match.arm24
  br label %merge, !dbg !68

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call39, %then ], [ 0, %else ], !dbg !68
  store i64 %ifval, ptr %match.res21, align 8, !dbg !68
  br label %match.end23, !dbg !68

match.arm40:                                      ; preds = %match.next26
  br label %match.end23, !dbg !68

match.arm43:                                      ; preds = %match.next15
  %subj.ptr250 = inttoptr i64 %v.i64 to ptr, !dbg !68
  %pay.ptr51 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr250, i32 0, i32 1, !dbg !68
  %payload52 = load i64, ptr %pay.ptr51, align 8, !dbg !68
  %self53 = load i64, ptr %self, align 8, !dbg !68
  %xm.ptr54 = inttoptr i64 %payload52 to ptr, !dbg !68
  %fget55 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr54), !dbg !68
  %a.ptr56 = inttoptr i64 %self53 to ptr, !dbg !68
  %a.ptr57 = inttoptr i64 %fget55 to ptr, !dbg !68
  %call58 = call i64 @Checker.check_expr(ptr %a.ptr56, ptr %a.ptr57), !dbg !68
  %self59 = load i64, ptr %self, align 8, !dbg !68
  %xm.ptr60 = inttoptr i64 %payload52 to ptr, !dbg !68
  %fget61 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr60), !dbg !68
  %a.ptr62 = inttoptr i64 %self59 to ptr, !dbg !68
  %a.ptr63 = inttoptr i64 %fget61 to ptr, !dbg !68
  %call64 = call i64 @Checker.check_expr(ptr %a.ptr62, ptr %a.ptr63), !dbg !68
  %xm.ptr65 = inttoptr i64 %payload52 to ptr, !dbg !68
  %fget66 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr65), !dbg !68
  %match.res67 = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res67, align 8, !dbg !68
  %is.null68 = icmp eq i64 %fget66, 0, !dbg !68
  br i1 %is.null68, label %tag.null70, label %tag.gep69, !dbg !68

match.next49:                                     ; preds = %match.next15
  %ctor.ptr132 = call ptr @Stmt.VarDecl(), !dbg !72
  %ctag.ptr133 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr132, i32 0, i32 0, !dbg !72
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !72
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !72
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !72
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !72

tag.gep69:                                        ; preds = %match.arm43
  %subj.ptr72 = inttoptr i64 %fget66 to ptr, !dbg !68
  %tag.ptr73 = getelementptr inbounds nuw %Expr, ptr %subj.ptr72, i32 0, i32 0, !dbg !68
  %tag.i874 = load i8, ptr %tag.ptr73, align 1, !dbg !68
  %tag.ext75 = zext i8 %tag.i874 to i64, !dbg !68
  br label %tag.done71, !dbg !68

tag.null70:                                       ; preds = %match.arm43
  %tag.mask76 = and i64 %fget66, 255, !dbg !68
  br label %tag.done71, !dbg !68

tag.done71:                                       ; preds = %tag.null70, %tag.gep69
  %tag77 = phi i64 [ %tag.ext75, %tag.gep69 ], [ %tag.mask76, %tag.null70 ], !dbg !68
  %ctor.ptr80 = call ptr @Expr.Ident(), !dbg !68
  %ctag.ptr81 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !68
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !68
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !68
  %match.cmp84 = icmp eq i64 %tag77, %ctag83, !dbg !68
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !68

match.end78:                                      ; preds = %match.arm129, %match.end97
  %match.val130 = load i64, ptr %match.res67, align 8, !dbg !72
  store i64 %match.val130, ptr %match.res, align 8, !dbg !72
  br label %match.end, !dbg !72

match.arm79:                                      ; preds = %tag.done71
  %subj.ptr286 = inttoptr i64 %fget66 to ptr, !dbg !68
  %pay.ptr87 = getelementptr inbounds nuw %Expr, ptr %subj.ptr286, i32 0, i32 1, !dbg !68
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !68
  %self89 = load i64, ptr %self, align 8, !dbg !73
  %xm.ptr90 = inttoptr i64 %self89 to ptr, !dbg !73
  %fget91 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr90), !dbg !73
  %xm.ptr92 = inttoptr i64 %payload88 to ptr, !dbg !73
  %fget93 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr92), !dbg !73
  %call94 = call i64 @Map.get(i64 %fget91, i64 %fget93), !dbg !73
  %is_mut = alloca i64, align 8, !dbg !73
  store i64 %call94, ptr %is_mut, align 8, !dbg !73
    #dbg_declare(ptr %is_mut, !53, !DIExpression(), !74)
  %match.res95 = alloca i64, align 8, !dbg !73
  store i64 0, ptr %match.res95, align 8, !dbg !73
  %tag96 = and i64 %call94, 255, !dbg !73
  %tag.val99 = call i64 @Option.Some(), !dbg !73
  %match.cmp100 = icmp eq i64 %tag96, %tag.val99, !dbg !73
  br i1 %match.cmp100, label %match.arm98, label %match.next101, !dbg !73

match.next85:                                     ; preds = %tag.done71
  br label %match.arm129, !dbg !72

match.end97:                                      ; preds = %match.end114, %match.next101, %match.arm98
  %match.val128 = load i64, ptr %match.res95, align 8, !dbg !72
  store i64 %match.val128, ptr %match.res67, align 8, !dbg !72
  br label %match.end78, !dbg !72

match.arm98:                                      ; preds = %match.arm79
  %payload102 = ashr i64 %call94, 8, !dbg !73
  br label %match.end97, !dbg !73

match.next101:                                    ; preds = %match.arm79
  %tag.val104 = call i64 @Option.None(), !dbg !73
  %match.cmp105 = icmp eq i64 %tag96, %tag.val104, !dbg !73
  br i1 %match.cmp105, label %match.arm103, label %match.end97, !dbg !73

match.arm103:                                     ; preds = %match.next101
  %self106 = load i64, ptr %self, align 8, !dbg !72
  %xm.ptr107 = inttoptr i64 %self106 to ptr, !dbg !72
  %fget108 = call i64 @Checker.__field_get_locals(ptr %xm.ptr107), !dbg !72
  %xm.ptr109 = inttoptr i64 %payload88 to ptr, !dbg !72
  %fget110 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr109), !dbg !72
  %call111 = call i64 @Map.get(i64 %fget108, i64 %fget110), !dbg !72
  %exists = alloca i64, align 8, !dbg !72
  store i64 %call111, ptr %exists, align 8, !dbg !72
    #dbg_declare(ptr %exists, !54, !DIExpression(), !75)
  %match.res112 = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res112, align 8, !dbg !72
  %tag113 = and i64 %call111, 255, !dbg !72
  %tag.val116 = call i64 @Option.Some(), !dbg !72
  %match.cmp117 = icmp eq i64 %tag113, %tag.val116, !dbg !72
  br i1 %match.cmp117, label %match.arm115, label %match.next118, !dbg !72

match.end114:                                     ; preds = %match.arm124, %match.next118, %match.arm115
  %match.val127 = load i64, ptr %match.res112, align 8, !dbg !72
  store i64 %match.val127, ptr %match.res95, align 8, !dbg !72
  br label %match.end97, !dbg !72

match.arm115:                                     ; preds = %match.arm103
  %payload119 = ashr i64 %call111, 8, !dbg !72
  %self120 = load i64, ptr %self, align 8, !dbg !72
  %xm.ptr121 = inttoptr i64 %payload52 to ptr, !dbg !72
  %fget122 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr121), !dbg !72
  %call123 = call i64 @Checker.error(i64 %self120, i64 %fget122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !72
  store i64 %call123, ptr %match.res112, align 8, !dbg !72
  br label %match.end114, !dbg !72

match.next118:                                    ; preds = %match.arm103
  %tag.val125 = call i64 @Option.None(), !dbg !72
  %match.cmp126 = icmp eq i64 %tag113, %tag.val125, !dbg !72
  br i1 %match.cmp126, label %match.arm124, label %match.end114, !dbg !72

match.arm124:                                     ; preds = %match.next118
  br label %match.end114, !dbg !72

match.arm129:                                     ; preds = %match.next85
  br label %match.end78, !dbg !72

match.arm131:                                     ; preds = %match.next49
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !72
  %pay.ptr139 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2138, i32 0, i32 1, !dbg !72
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !72
  %decl_type = alloca i64, align 8, !dbg !76
  %call141 = call i64 @mk_void(), !dbg !76
  store i64 %call141, ptr %decl_type, align 8, !dbg !76
    #dbg_declare(ptr %decl_type, !55, !DIExpression(), !77)
  %xm.ptr142 = inttoptr i64 %payload140 to ptr, !dbg !76
  %fget143 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr142), !dbg !76
  %match.res144 = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res144, align 8, !dbg !76
  %tag145 = and i64 %fget143, 255, !dbg !76
  %tag.val148 = call i64 @Option.Some(), !dbg !76
  %match.cmp149 = icmp eq i64 %tag145, %tag.val148, !dbg !76
  br i1 %match.cmp149, label %match.arm147, label %match.next150, !dbg !76

match.next137:                                    ; preds = %match.next49
  %ctor.ptr218 = call ptr @Stmt.ConstDecl(), !dbg !78
  %ctag.ptr219 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr218, i32 0, i32 0, !dbg !78
  %ctag.i8220 = load i8, ptr %ctag.ptr219, align 1, !dbg !78
  %ctag221 = zext i8 %ctag.i8220 to i64, !dbg !78
  %match.cmp222 = icmp eq i64 %tag, %ctag221, !dbg !78
  br i1 %match.cmp222, label %match.arm217, label %match.next223, !dbg !78

match.end146:                                     ; preds = %match.arm154, %match.next150, %match.arm147
  %match.val157 = load i64, ptr %match.res144, align 8, !dbg !79
  %xm.ptr158 = inttoptr i64 %payload140 to ptr, !dbg !79
  %fget159 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr158), !dbg !79
  %match.res160 = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res160, align 8, !dbg !79
  %tag161 = and i64 %fget159, 255, !dbg !79
  %tag.val164 = call i64 @Option.Some(), !dbg !79
  %match.cmp165 = icmp eq i64 %tag161, %tag.val164, !dbg !79
  br i1 %match.cmp165, label %match.arm163, label %match.next166, !dbg !79

match.arm147:                                     ; preds = %match.arm131
  %payload151 = ashr i64 %fget143, 8, !dbg !76
  %self152 = load i64, ptr %self, align 8, !dbg !79
  %call153 = call i64 @Checker.resolve_type(i64 %self152, i64 %payload151), !dbg !79
  store i64 %call153, ptr %decl_type, align 8, !dbg !79
  store i64 %call153, ptr %match.res144, align 8, !dbg !79
  br label %match.end146, !dbg !79

match.next150:                                    ; preds = %match.arm131
  %tag.val155 = call i64 @Option.None(), !dbg !79
  %match.cmp156 = icmp eq i64 %tag145, %tag.val155, !dbg !79
  br i1 %match.cmp156, label %match.arm154, label %match.end146, !dbg !79

match.arm154:                                     ; preds = %match.next150
  br label %match.end146, !dbg !79

match.end162:                                     ; preds = %match.arm200, %match.next166, %match.end176
  %match.val203 = load i64, ptr %match.res160, align 8, !dbg !78
  %self204 = load i64, ptr %self, align 8, !dbg !78
  %xm.ptr205 = inttoptr i64 %self204 to ptr, !dbg !78
  %fget206 = call i64 @Checker.__field_get_locals(ptr %xm.ptr205), !dbg !78
  %xm.ptr207 = inttoptr i64 %payload140 to ptr, !dbg !78
  %fget208 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr207), !dbg !78
  %decl_type209 = load i64, ptr %decl_type, align 8, !dbg !78
  %call210 = call i64 @Map.set(i64 %fget206, i64 %fget208, i64 %decl_type209), !dbg !78
  %self211 = load i64, ptr %self, align 8, !dbg !78
  %xm.ptr212 = inttoptr i64 %self211 to ptr, !dbg !78
  %fget213 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr212), !dbg !78
  %xm.ptr214 = inttoptr i64 %payload140 to ptr, !dbg !78
  %fget215 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr214), !dbg !78
  %call216 = call i64 @Map.set(i64 %fget213, i64 %fget215, i64 1), !dbg !78
  store i64 %call216, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.arm163:                                     ; preds = %match.end146
  %payload167 = ashr i64 %fget159, 8, !dbg !79
  %self168 = load i64, ptr %self, align 8, !dbg !80
  %a.ptr169 = inttoptr i64 %self168 to ptr, !dbg !80
  %a.ptr170 = inttoptr i64 %payload167 to ptr, !dbg !80
  %call171 = call i64 @Checker.check_expr(ptr %a.ptr169, ptr %a.ptr170), !dbg !80
  %val_type = alloca i64, align 8, !dbg !80
  store i64 %call171, ptr %val_type, align 8, !dbg !80
    #dbg_declare(ptr %val_type, !56, !DIExpression(), !81)
  %xm.ptr172 = inttoptr i64 %payload140 to ptr, !dbg !80
  %fget173 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr172), !dbg !80
  %match.res174 = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res174, align 8, !dbg !80
  %tag175 = and i64 %fget173, 255, !dbg !80
  %tag.val178 = call i64 @Option.Some(), !dbg !80
  %match.cmp179 = icmp eq i64 %tag175, %tag.val178, !dbg !80
  br i1 %match.cmp179, label %match.arm177, label %match.next180, !dbg !80

match.next166:                                    ; preds = %match.end146
  %tag.val201 = call i64 @Option.None(), !dbg !78
  %match.cmp202 = icmp eq i64 %tag161, %tag.val201, !dbg !78
  br i1 %match.cmp202, label %match.arm200, label %match.end162, !dbg !78

match.end176:                                     ; preds = %match.arm196, %match.next180, %merge189
  %match.val199 = load i64, ptr %match.res174, align 8, !dbg !78
  store i64 %match.val199, ptr %match.res160, align 8, !dbg !78
  br label %match.end162, !dbg !78

match.arm177:                                     ; preds = %match.arm163
  %payload181 = ashr i64 %fget173, 8, !dbg !80
  %decl_type182 = load i64, ptr %decl_type, align 8, !dbg !80
  %call183 = call i64 @compatible(i64 %decl_type182, i64 %call171), !dbg !80
  %not.cmp184 = icmp eq i64 %call183, 0, !dbg !80
  %not185 = zext i1 %not.cmp184 to i64, !dbg !80
  %cond186 = trunc i64 %not185 to i1, !dbg !80
  br i1 %cond186, label %then187, label %else188, !dbg !80

match.next180:                                    ; preds = %match.arm163
  %tag.val197 = call i64 @Option.None(), !dbg !80
  %match.cmp198 = icmp eq i64 %tag175, %tag.val197, !dbg !80
  br i1 %match.cmp198, label %match.arm196, label %match.end176, !dbg !80

then187:                                          ; preds = %match.arm177
  %self190 = load i64, ptr %self, align 8, !dbg !80
  %xm.ptr191 = inttoptr i64 %payload140 to ptr, !dbg !80
  %fget192 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr191), !dbg !80
  %decl_type193 = load i64, ptr %decl_type, align 8, !dbg !80
  %call194 = call i64 @Checker.check_narrowing_conversion(i64 %self190, i64 %fget192, i64 %call171, i64 %decl_type193), !dbg !80
  br label %merge189, !dbg !80

else188:                                          ; preds = %match.arm177
  br label %merge189, !dbg !80

merge189:                                         ; preds = %else188, %then187
  %ifval195 = phi i64 [ %call194, %then187 ], [ 0, %else188 ], !dbg !80
  store i64 %ifval195, ptr %match.res174, align 8, !dbg !80
  br label %match.end176, !dbg !80

match.arm196:                                     ; preds = %match.next180
  store i64 %call171, ptr %decl_type, align 8, !dbg !78
  store i64 %call171, ptr %match.res174, align 8, !dbg !78
  br label %match.end176, !dbg !78

match.arm200:                                     ; preds = %match.next166
  br label %match.end162, !dbg !78

match.arm217:                                     ; preds = %match.next137
  %subj.ptr2224 = inttoptr i64 %v.i64 to ptr, !dbg !78
  %pay.ptr225 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2224, i32 0, i32 1, !dbg !78
  %payload226 = load i64, ptr %pay.ptr225, align 8, !dbg !78
  %decl_type227 = alloca i64, align 8, !dbg !82
  %call228 = call i64 @mk_void(), !dbg !82
  store i64 %call228, ptr %decl_type227, align 8, !dbg !82
    #dbg_declare(ptr %decl_type227, !57, !DIExpression(), !83)
  %xm.ptr229 = inttoptr i64 %payload226 to ptr, !dbg !82
  %fget230 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr229), !dbg !82
  %match.res231 = alloca i64, align 8, !dbg !82
  store i64 0, ptr %match.res231, align 8, !dbg !82
  %tag232 = and i64 %fget230, 255, !dbg !82
  %tag.val235 = call i64 @Option.Some(), !dbg !82
  %match.cmp236 = icmp eq i64 %tag232, %tag.val235, !dbg !82
  br i1 %match.cmp236, label %match.arm234, label %match.next237, !dbg !82

match.next223:                                    ; preds = %match.next137
  %ctor.ptr288 = call ptr @Stmt.For(), !dbg !84
  %ctag.ptr289 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr288, i32 0, i32 0, !dbg !84
  %ctag.i8290 = load i8, ptr %ctag.ptr289, align 1, !dbg !84
  %ctag291 = zext i8 %ctag.i8290 to i64, !dbg !84
  %match.cmp292 = icmp eq i64 %tag, %ctag291, !dbg !84
  br i1 %match.cmp292, label %match.arm287, label %match.next293, !dbg !84

match.end233:                                     ; preds = %match.arm241, %match.next237, %match.arm234
  %match.val244 = load i64, ptr %match.res231, align 8, !dbg !85
  %self245 = load i64, ptr %self, align 8, !dbg !86
  %xm.ptr246 = inttoptr i64 %payload226 to ptr, !dbg !86
  %fget247 = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr246), !dbg !86
  %a.ptr248 = inttoptr i64 %self245 to ptr, !dbg !86
  %a.ptr249 = inttoptr i64 %fget247 to ptr, !dbg !86
  %call250 = call i64 @Checker.check_expr(ptr %a.ptr248, ptr %a.ptr249), !dbg !86
  %val_type251 = alloca i64, align 8, !dbg !86
  store i64 %call250, ptr %val_type251, align 8, !dbg !86
    #dbg_declare(ptr %val_type251, !58, !DIExpression(), !87)
  %xm.ptr252 = inttoptr i64 %payload226 to ptr, !dbg !86
  %fget253 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr252), !dbg !86
  %match.res254 = alloca i64, align 8, !dbg !86
  store i64 0, ptr %match.res254, align 8, !dbg !86
  %tag255 = and i64 %fget253, 255, !dbg !86
  %tag.val258 = call i64 @Option.Some(), !dbg !86
  %match.cmp259 = icmp eq i64 %tag255, %tag.val258, !dbg !86
  br i1 %match.cmp259, label %match.arm257, label %match.next260, !dbg !86

match.arm234:                                     ; preds = %match.arm217
  %payload238 = ashr i64 %fget230, 8, !dbg !82
  %self239 = load i64, ptr %self, align 8, !dbg !85
  %call240 = call i64 @Checker.resolve_type(i64 %self239, i64 %payload238), !dbg !85
  store i64 %call240, ptr %decl_type227, align 8, !dbg !85
  store i64 %call240, ptr %match.res231, align 8, !dbg !85
  br label %match.end233, !dbg !85

match.next237:                                    ; preds = %match.arm217
  %tag.val242 = call i64 @Option.None(), !dbg !85
  %match.cmp243 = icmp eq i64 %tag232, %tag.val242, !dbg !85
  br i1 %match.cmp243, label %match.arm241, label %match.end233, !dbg !85

match.arm241:                                     ; preds = %match.next237
  br label %match.end233, !dbg !85

match.end256:                                     ; preds = %match.arm276, %match.next260, %merge269
  %match.val279 = load i64, ptr %match.res254, align 8, !dbg !84
  %self280 = load i64, ptr %self, align 8, !dbg !84
  %xm.ptr281 = inttoptr i64 %self280 to ptr, !dbg !84
  %fget282 = call i64 @Checker.__field_get_locals(ptr %xm.ptr281), !dbg !84
  %xm.ptr283 = inttoptr i64 %payload226 to ptr, !dbg !84
  %fget284 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr283), !dbg !84
  %decl_type285 = load i64, ptr %decl_type227, align 8, !dbg !84
  %call286 = call i64 @Map.set(i64 %fget282, i64 %fget284, i64 %decl_type285), !dbg !84
  store i64 %call286, ptr %match.res, align 8, !dbg !84
  br label %match.end, !dbg !84

match.arm257:                                     ; preds = %match.end233
  %payload261 = ashr i64 %fget253, 8, !dbg !86
  %decl_type262 = load i64, ptr %decl_type227, align 8, !dbg !86
  %call263 = call i64 @compatible(i64 %decl_type262, i64 %call250), !dbg !86
  %not.cmp264 = icmp eq i64 %call263, 0, !dbg !86
  %not265 = zext i1 %not.cmp264 to i64, !dbg !86
  %cond266 = trunc i64 %not265 to i1, !dbg !86
  br i1 %cond266, label %then267, label %else268, !dbg !86

match.next260:                                    ; preds = %match.end233
  %tag.val277 = call i64 @Option.None(), !dbg !86
  %match.cmp278 = icmp eq i64 %tag255, %tag.val277, !dbg !86
  br i1 %match.cmp278, label %match.arm276, label %match.end256, !dbg !86

then267:                                          ; preds = %match.arm257
  %self270 = load i64, ptr %self, align 8, !dbg !86
  %xm.ptr271 = inttoptr i64 %payload226 to ptr, !dbg !86
  %fget272 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr271), !dbg !86
  %decl_type273 = load i64, ptr %decl_type227, align 8, !dbg !86
  %call274 = call i64 @Checker.check_narrowing_conversion(i64 %self270, i64 %fget272, i64 %call250, i64 %decl_type273), !dbg !86
  br label %merge269, !dbg !86

else268:                                          ; preds = %match.arm257
  br label %merge269, !dbg !86

merge269:                                         ; preds = %else268, %then267
  %ifval275 = phi i64 [ %call274, %then267 ], [ 0, %else268 ], !dbg !86
  store i64 %ifval275, ptr %match.res254, align 8, !dbg !86
  br label %match.end256, !dbg !86

match.arm276:                                     ; preds = %match.next260
  store i64 %call250, ptr %decl_type227, align 8, !dbg !84
  store i64 %call250, ptr %match.res254, align 8, !dbg !84
  br label %match.end256, !dbg !84

match.arm287:                                     ; preds = %match.next223
  %subj.ptr2294 = inttoptr i64 %v.i64 to ptr, !dbg !84
  %pay.ptr295 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2294, i32 0, i32 1, !dbg !84
  %payload296 = load i64, ptr %pay.ptr295, align 8, !dbg !84
  %self297 = load i64, ptr %self, align 8, !dbg !84
  %xm.ptr298 = inttoptr i64 %self297 to ptr, !dbg !84
  %fget299 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr298), !dbg !84
  %and.l = trunc i64 %fget299 to i1, !dbg !84
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !84

match.next293:                                    ; preds = %match.next223
  %ctor.ptr412 = call ptr @Stmt.Break(), !dbg !67
  %ctag.ptr413 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr412, i32 0, i32 0, !dbg !67
  %ctag.i8414 = load i8, ptr %ctag.ptr413, align 1, !dbg !67
  %ctag415 = zext i8 %ctag.i8414 to i64, !dbg !67
  %match.cmp416 = icmp eq i64 %tag, %ctag415, !dbg !67
  br i1 %match.cmp416, label %match.arm411, label %match.next417, !dbg !67

and.rhs:                                          ; preds = %match.arm287
  %self300 = load i64, ptr %self, align 8, !dbg !84
  %xm.ptr301 = inttoptr i64 %self300 to ptr, !dbg !84
  %fget302 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr301), !dbg !84
  %eq = icmp eq i64 %fget302, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %and.r = trunc i64 %eq.i64 to i1, !dbg !84
  br label %and.merge, !dbg !84

and.merge:                                        ; preds = %and.rhs, %match.arm287
  %and = phi i64 [ 0, %match.arm287 ], [ %eq.i64, %and.rhs ], !dbg !84
  %cond303 = trunc i64 %and to i1, !dbg !84
  br i1 %cond303, label %then304, label %else305, !dbg !84

then304:                                          ; preds = %and.merge
  %self307 = load i64, ptr %self, align 8, !dbg !84
  %xm.ptr308 = inttoptr i64 %payload296 to ptr, !dbg !84
  %fget309 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr308), !dbg !84
  %call310 = call i64 @Checker.error(i64 %self307, i64 %fget309, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [72 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !84
  br label %merge306, !dbg !84

else305:                                          ; preds = %and.merge
  br label %merge306, !dbg !84

merge306:                                         ; preds = %else305, %then304
  %ifval311 = phi i64 [ %call310, %then304 ], [ 0, %else305 ], !dbg !84
  %self312 = load i64, ptr %self, align 8, !dbg !88
  %xm.ptr313 = inttoptr i64 %self312 to ptr, !dbg !88
  %fget314 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr313), !dbg !88
  %saved_loop = alloca i64, align 8, !dbg !88
  store i64 %fget314, ptr %saved_loop, align 8, !dbg !88
    #dbg_declare(ptr %saved_loop, !59, !DIExpression(), !89)
  %self315 = load i64, ptr %self, align 8, !dbg !90
  %xm.ptr316 = inttoptr i64 %self315 to ptr, !dbg !90
  %fset = call i64 @Checker.__field_set_in_loop(ptr %xm.ptr316, i64 1), !dbg !90
  %xm.ptr317 = inttoptr i64 %payload296 to ptr, !dbg !90
  %fget318 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr317), !dbg !90
  %match.res319 = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res319, align 8, !dbg !90
  %tag320 = and i64 %fget318, 255, !dbg !90
  %tag.val323 = call i64 @Option.Some(), !dbg !90
  %match.cmp324 = icmp eq i64 %tag320, %tag.val323, !dbg !90
  br i1 %match.cmp324, label %match.arm322, label %match.next325, !dbg !90

match.end321:                                     ; preds = %match.arm338, %match.next325, %match.arm322
  %match.val341 = load i64, ptr %match.res319, align 8, !dbg !91
  %xm.ptr342 = inttoptr i64 %payload296 to ptr, !dbg !91
  %fget343 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr342), !dbg !91
  %match.res344 = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res344, align 8, !dbg !91
  %tag345 = and i64 %fget343, 255, !dbg !91
  %tag.val348 = call i64 @Option.Some(), !dbg !91
  %match.cmp349 = icmp eq i64 %tag345, %tag.val348, !dbg !91
  br i1 %match.cmp349, label %match.arm347, label %match.next350, !dbg !91

match.arm322:                                     ; preds = %merge306
  %payload326 = ashr i64 %fget318, 8, !dbg !90
  %call327 = call i64 @ForIter.__field_get_expr(i64 %payload326), !dbg !92
  %iter_expr = alloca i64, align 8, !dbg !92
  store i64 %call327, ptr %iter_expr, align 8, !dbg !92
    #dbg_declare(ptr %iter_expr, !60, !DIExpression(), !93)
  %call328 = call i64 @ForIter.__field_get_name(i64 %payload326), !dbg !91
  %iter_name = alloca i64, align 8, !dbg !91
  store i64 %call328, ptr %iter_name, align 8, !dbg !91
    #dbg_declare(ptr %iter_name, !61, !DIExpression(), !94)
  %self329 = load i64, ptr %self, align 8, !dbg !91
  %a.ptr330 = inttoptr i64 %self329 to ptr, !dbg !91
  %a.ptr331 = inttoptr i64 %call327 to ptr, !dbg !91
  %call332 = call i64 @Checker.check_expr(ptr %a.ptr330, ptr %a.ptr331), !dbg !91
  %self333 = load i64, ptr %self, align 8, !dbg !91
  %xm.ptr334 = inttoptr i64 %self333 to ptr, !dbg !91
  %fget335 = call i64 @Checker.__field_get_locals(ptr %xm.ptr334), !dbg !91
  %call336 = call i64 @mk_void(), !dbg !91
  %call337 = call i64 @Map.set(i64 %fget335, i64 %call328, i64 %call336), !dbg !91
  store i64 %call337, ptr %match.res319, align 8, !dbg !91
  br label %match.end321, !dbg !91

match.next325:                                    ; preds = %merge306
  %tag.val339 = call i64 @Option.None(), !dbg !91
  %match.cmp340 = icmp eq i64 %tag320, %tag.val339, !dbg !91
  br i1 %match.cmp340, label %match.arm338, label %match.end321, !dbg !91

match.arm338:                                     ; preds = %match.next325
  br label %match.end321, !dbg !91

match.end346:                                     ; preds = %match.arm368, %match.next350, %match.arm347
  %match.val371 = load i64, ptr %match.res344, align 8, !dbg !95
  %xm.ptr372 = inttoptr i64 %payload296 to ptr, !dbg !95
  %fget373 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr372), !dbg !95
  %match.res374 = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res374, align 8, !dbg !95
  %tag375 = and i64 %fget373, 255, !dbg !95
  %tag.val378 = call i64 @Option.Some(), !dbg !95
  %match.cmp379 = icmp eq i64 %tag375, %tag.val378, !dbg !95
  br i1 %match.cmp379, label %match.arm377, label %match.next380, !dbg !95

match.arm347:                                     ; preds = %match.end321
  %payload351 = ashr i64 %fget343, 8, !dbg !91
  %call352 = call i64 @ForRange.__field_get_start(i64 %payload351), !dbg !96
  %r_start = alloca i64, align 8, !dbg !96
  store i64 %call352, ptr %r_start, align 8, !dbg !96
    #dbg_declare(ptr %r_start, !62, !DIExpression(), !97)
  %call353 = call i64 @ForRange.__field_get_end(i64 %payload351), !dbg !98
  %r_end = alloca i64, align 8, !dbg !98
  store i64 %call353, ptr %r_end, align 8, !dbg !98
    #dbg_declare(ptr %r_end, !63, !DIExpression(), !99)
  %call354 = call i64 @ForRange.__field_get_name(i64 %payload351), !dbg !95
  %r_name = alloca i64, align 8, !dbg !95
  store i64 %call354, ptr %r_name, align 8, !dbg !95
    #dbg_declare(ptr %r_name, !64, !DIExpression(), !100)
  %self355 = load i64, ptr %self, align 8, !dbg !95
  %a.ptr356 = inttoptr i64 %self355 to ptr, !dbg !95
  %a.ptr357 = inttoptr i64 %call352 to ptr, !dbg !95
  %call358 = call i64 @Checker.check_expr(ptr %a.ptr356, ptr %a.ptr357), !dbg !95
  %self359 = load i64, ptr %self, align 8, !dbg !95
  %a.ptr360 = inttoptr i64 %self359 to ptr, !dbg !95
  %a.ptr361 = inttoptr i64 %call353 to ptr, !dbg !95
  %call362 = call i64 @Checker.check_expr(ptr %a.ptr360, ptr %a.ptr361), !dbg !95
  %self363 = load i64, ptr %self, align 8, !dbg !95
  %xm.ptr364 = inttoptr i64 %self363 to ptr, !dbg !95
  %fget365 = call i64 @Checker.__field_get_locals(ptr %xm.ptr364), !dbg !95
  %call366 = call i64 @mk_i64(), !dbg !95
  %call367 = call i64 @Map.set(i64 %fget365, i64 %call354, i64 %call366), !dbg !95
  store i64 %call367, ptr %match.res344, align 8, !dbg !95
  br label %match.end346, !dbg !95

match.next350:                                    ; preds = %match.end321
  %tag.val369 = call i64 @Option.None(), !dbg !95
  %match.cmp370 = icmp eq i64 %tag345, %tag.val369, !dbg !95
  br i1 %match.cmp370, label %match.arm368, label %match.end346, !dbg !95

match.arm368:                                     ; preds = %match.next350
  br label %match.end346, !dbg !95

match.end376:                                     ; preds = %match.arm399, %match.next380, %merge393
  %match.val402 = load i64, ptr %match.res374, align 8, !dbg !101
  %self403 = load i64, ptr %self, align 8, !dbg !101
  %xm.ptr404 = inttoptr i64 %payload296 to ptr, !dbg !101
  %fget405 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr404), !dbg !101
  %a.ptr406 = inttoptr i64 %self403 to ptr, !dbg !101
  %a.ptr407 = inttoptr i64 %fget405 to ptr, !dbg !101
  call void @Checker.check_expr_block(ptr %a.ptr406, ptr %a.ptr407), !dbg !101
  %self408 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr409 = inttoptr i64 %self408 to ptr, !dbg !67
  %fset410 = call i64 @Checker.__field_set_in_loop(ptr %xm.ptr409, i64 %fget314), !dbg !67
  store i64 %fget314, ptr %match.res, align 8, !dbg !67
  br label %match.end, !dbg !67

match.arm377:                                     ; preds = %match.end346
  %payload381 = ashr i64 %fget373, 8, !dbg !95
  %self382 = load i64, ptr %self, align 8, !dbg !102
  %a.ptr383 = inttoptr i64 %self382 to ptr, !dbg !102
  %a.ptr384 = inttoptr i64 %payload381 to ptr, !dbg !102
  %call385 = call i64 @Checker.check_expr(ptr %a.ptr383, ptr %a.ptr384), !dbg !102
  %cond_type = alloca i64, align 8, !dbg !102
  store i64 %call385, ptr %cond_type, align 8, !dbg !102
    #dbg_declare(ptr %cond_type, !65, !DIExpression(), !103)
  %call386 = call i64 @mk_bool(), !dbg !101
  %bool_t = alloca i64, align 8, !dbg !101
  store i64 %call386, ptr %bool_t, align 8, !dbg !101
    #dbg_declare(ptr %bool_t, !66, !DIExpression(), !104)
  %call387 = call i64 @compatible(i64 %call385, i64 %call386), !dbg !101
  %not.cmp388 = icmp eq i64 %call387, 0, !dbg !101
  %not389 = zext i1 %not.cmp388 to i64, !dbg !101
  %cond390 = trunc i64 %not389 to i1, !dbg !101
  br i1 %cond390, label %then391, label %else392, !dbg !101

match.next380:                                    ; preds = %match.end346
  %tag.val400 = call i64 @Option.None(), !dbg !101
  %match.cmp401 = icmp eq i64 %tag375, %tag.val400, !dbg !101
  br i1 %match.cmp401, label %match.arm399, label %match.end376, !dbg !101

then391:                                          ; preds = %match.arm377
  %self394 = load i64, ptr %self, align 8, !dbg !101
  %xm.ptr395 = inttoptr i64 %payload296 to ptr, !dbg !101
  %fget396 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr395), !dbg !101
  %call397 = call i64 @Checker.error(i64 %self394, i64 %fget396, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !101
  br label %merge393, !dbg !101

else392:                                          ; preds = %match.arm377
  br label %merge393, !dbg !101

merge393:                                         ; preds = %else392, %then391
  %ifval398 = phi i64 [ %call397, %then391 ], [ 0, %else392 ], !dbg !101
  store i64 %ifval398, ptr %match.res374, align 8, !dbg !101
  br label %match.end376, !dbg !101

match.arm399:                                     ; preds = %match.next380
  br label %match.end376, !dbg !101

match.arm411:                                     ; preds = %match.next293
  %subj.ptr2418 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr419 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2418, i32 0, i32 1, !dbg !67
  %payload420 = load i64, ptr %pay.ptr419, align 8, !dbg !67
  %self421 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr422 = inttoptr i64 %self421 to ptr, !dbg !67
  %fget423 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr422), !dbg !67
  %not.cmp424 = icmp eq i64 %fget423, 0, !dbg !67
  %not425 = zext i1 %not.cmp424 to i64, !dbg !67
  %cond426 = trunc i64 %not425 to i1, !dbg !67
  br i1 %cond426, label %then427, label %else428, !dbg !67

match.next417:                                    ; preds = %match.next293
  %ctor.ptr436 = call ptr @Stmt.Continue(), !dbg !67
  %ctag.ptr437 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr436, i32 0, i32 0, !dbg !67
  %ctag.i8438 = load i8, ptr %ctag.ptr437, align 1, !dbg !67
  %ctag439 = zext i8 %ctag.i8438 to i64, !dbg !67
  %match.cmp440 = icmp eq i64 %tag, %ctag439, !dbg !67
  br i1 %match.cmp440, label %match.arm435, label %match.next441, !dbg !67

then427:                                          ; preds = %match.arm411
  %self430 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr431 = inttoptr i64 %payload420 to ptr, !dbg !67
  %fget432 = call i64 @BreakStmt.__field_get_pos(ptr %xm.ptr431), !dbg !67
  %call433 = call i64 @Checker.error(i64 %self430, i64 %fget432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !67
  br label %merge429, !dbg !67

else428:                                          ; preds = %match.arm411
  br label %merge429, !dbg !67

merge429:                                         ; preds = %else428, %then427
  %ifval434 = phi i64 [ %call433, %then427 ], [ 0, %else428 ], !dbg !67
  store i64 %ifval434, ptr %match.res, align 8, !dbg !67
  br label %match.end, !dbg !67

match.arm435:                                     ; preds = %match.next417
  %subj.ptr2442 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr443 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2442, i32 0, i32 1, !dbg !67
  %payload444 = load i64, ptr %pay.ptr443, align 8, !dbg !67
  %self445 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr446 = inttoptr i64 %self445 to ptr, !dbg !67
  %fget447 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr446), !dbg !67
  %not.cmp448 = icmp eq i64 %fget447, 0, !dbg !67
  %not449 = zext i1 %not.cmp448 to i64, !dbg !67
  %cond450 = trunc i64 %not449 to i1, !dbg !67
  br i1 %cond450, label %then451, label %else452, !dbg !67

match.next441:                                    ; preds = %match.next417
  %ctor.ptr460 = call ptr @Stmt.Defer(), !dbg !67
  %ctag.ptr461 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr460, i32 0, i32 0, !dbg !67
  %ctag.i8462 = load i8, ptr %ctag.ptr461, align 1, !dbg !67
  %ctag463 = zext i8 %ctag.i8462 to i64, !dbg !67
  %match.cmp464 = icmp eq i64 %tag, %ctag463, !dbg !67
  br i1 %match.cmp464, label %match.arm459, label %match.next465, !dbg !67

then451:                                          ; preds = %match.arm435
  %self454 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr455 = inttoptr i64 %payload444 to ptr, !dbg !67
  %fget456 = call i64 @ContinueStmt.__field_get_pos(ptr %xm.ptr455), !dbg !67
  %call457 = call i64 @Checker.error(i64 %self454, i64 %fget456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !67
  br label %merge453, !dbg !67

else452:                                          ; preds = %match.arm435
  br label %merge453, !dbg !67

merge453:                                         ; preds = %else452, %then451
  %ifval458 = phi i64 [ %call457, %then451 ], [ 0, %else452 ], !dbg !67
  store i64 %ifval458, ptr %match.res, align 8, !dbg !67
  br label %match.end, !dbg !67

match.arm459:                                     ; preds = %match.next441
  %subj.ptr2466 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr467 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2466, i32 0, i32 1, !dbg !67
  %payload468 = load i64, ptr %pay.ptr467, align 8, !dbg !67
  %self469 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr470 = inttoptr i64 %self469 to ptr, !dbg !67
  %fget471 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr470), !dbg !67
  %and.l472 = trunc i64 %fget471 to i1, !dbg !67
  br i1 %and.l472, label %and.rhs473, label %and.merge474, !dbg !67

match.next465:                                    ; preds = %match.next441
  %ctor.ptr498 = call ptr @Stmt.Errdefer(), !dbg !67
  %ctag.ptr499 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr498, i32 0, i32 0, !dbg !67
  %ctag.i8500 = load i8, ptr %ctag.ptr499, align 1, !dbg !67
  %ctag501 = zext i8 %ctag.i8500 to i64, !dbg !67
  %match.cmp502 = icmp eq i64 %tag, %ctag501, !dbg !67
  br i1 %match.cmp502, label %match.arm497, label %match.end, !dbg !67

and.rhs473:                                       ; preds = %match.arm459
  %self475 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr476 = inttoptr i64 %self475 to ptr, !dbg !67
  %fget477 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr476), !dbg !67
  %eq478 = icmp eq i64 %fget477, 0, !dbg !67
  %eq.i64479 = zext i1 %eq478 to i64, !dbg !67
  %and.r480 = trunc i64 %eq.i64479 to i1, !dbg !67
  br label %and.merge474, !dbg !67

and.merge474:                                     ; preds = %and.rhs473, %match.arm459
  %and481 = phi i64 [ 0, %match.arm459 ], [ %eq.i64479, %and.rhs473 ], !dbg !67
  %cond482 = trunc i64 %and481 to i1, !dbg !67
  br i1 %cond482, label %then483, label %else484, !dbg !67

then483:                                          ; preds = %and.merge474
  %self486 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr487 = inttoptr i64 %payload468 to ptr, !dbg !67
  %fget488 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr487), !dbg !67
  %call489 = call i64 @Checker.error(i64 %self486, i64 %fget488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !67
  br label %merge485, !dbg !67

else484:                                          ; preds = %and.merge474
  br label %merge485, !dbg !67

merge485:                                         ; preds = %else484, %then483
  %ifval490 = phi i64 [ %call489, %then483 ], [ 0, %else484 ], !dbg !67
  %self491 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr492 = inttoptr i64 %payload468 to ptr, !dbg !67
  %fget493 = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr492), !dbg !67
  %a.ptr494 = inttoptr i64 %self491 to ptr, !dbg !67
  %a.ptr495 = inttoptr i64 %fget493 to ptr, !dbg !67
  %call496 = call i64 @Checker.check_expr(ptr %a.ptr494, ptr %a.ptr495), !dbg !67
  store i64 %call496, ptr %match.res, align 8, !dbg !67
  br label %match.end, !dbg !67

match.arm497:                                     ; preds = %match.next465
  %subj.ptr2503 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr504 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2503, i32 0, i32 1, !dbg !67
  %payload505 = load i64, ptr %pay.ptr504, align 8, !dbg !67
  %self506 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr507 = inttoptr i64 %self506 to ptr, !dbg !67
  %fget508 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr507), !dbg !67
  %and.l509 = trunc i64 %fget508 to i1, !dbg !67
  br i1 %and.l509, label %and.rhs510, label %and.merge511, !dbg !67

and.rhs510:                                       ; preds = %match.arm497
  %self512 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr513 = inttoptr i64 %self512 to ptr, !dbg !67
  %fget514 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr513), !dbg !67
  %eq515 = icmp eq i64 %fget514, 0, !dbg !67
  %eq.i64516 = zext i1 %eq515 to i64, !dbg !67
  %and.r517 = trunc i64 %eq.i64516 to i1, !dbg !67
  br label %and.merge511, !dbg !67

and.merge511:                                     ; preds = %and.rhs510, %match.arm497
  %and518 = phi i64 [ 0, %match.arm497 ], [ %eq.i64516, %and.rhs510 ], !dbg !67
  %cond519 = trunc i64 %and518 to i1, !dbg !67
  br i1 %cond519, label %then520, label %else521, !dbg !67

then520:                                          ; preds = %and.merge511
  %self523 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr524 = inttoptr i64 %payload505 to ptr, !dbg !67
  %fget525 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr524), !dbg !67
  %call526 = call i64 @Checker.error(i64 %self523, i64 %fget525, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [72 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !67
  br label %merge522, !dbg !67

else521:                                          ; preds = %and.merge511
  br label %merge522, !dbg !67

merge522:                                         ; preds = %else521, %then520
  %ifval527 = phi i64 [ %call526, %then520 ], [ 0, %else521 ], !dbg !67
  %self528 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr529 = inttoptr i64 %payload505 to ptr, !dbg !67
  %fget530 = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr529), !dbg !67
  %a.ptr531 = inttoptr i64 %self528 to ptr, !dbg !67
  %a.ptr532 = inttoptr i64 %fget530 to ptr, !dbg !67
  %call533 = call i64 @Checker.check_expr(ptr %a.ptr531, ptr %a.ptr532), !dbg !67
  store i64 %call533, ptr %match.res, align 8, !dbg !67
  br label %match.end, !dbg !67
}

declare i64 @Block.__field_get_stmts(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @Stmt.Expr(i64)

define i64 @Checker.check_expr(ptr %0, ptr %1) !dbg !105 {
entry:
  %self = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %self, align 8, !dbg !67
  %e = alloca ptr, align 8, !dbg !67
  store ptr %1, ptr %e, align 8, !dbg !67
  %e1 = load ptr, ptr %e, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !67
  %match.res = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res, align 8, !dbg !67
  %is.null = icmp eq i64 %v.i64, 0, !dbg !67
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !67

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !67
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !67
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !67
  br label %tag.done, !dbg !67

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !67
  br label %tag.done, !dbg !67

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !67
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !67
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !67
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !67
  %ctag = zext i8 %ctag.i8 to i64, !dbg !67
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !67
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !67

match.end:                                        ; preds = %match.next1227, %match.end821, %match.end418, %match.end274, %match.end44
  %match.val1289 = load i64, ptr %match.res, align 8, !dbg !155
  ret i64 %match.val1289, !dbg !155

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !67
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !67
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !67
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !67
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !67
  %cond = trunc i64 %streq to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

match.next:                                       ; preds = %tag.done
  %ctor.ptr61 = call ptr @Expr.IntLit(), !dbg !156
  %ctag.ptr62 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr61, i32 0, i32 0, !dbg !156
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !156
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !156
  %match.cmp65 = icmp eq i64 %tag, %ctag64, !dbg !156
  br i1 %match.cmp65, label %match.arm60, label %match.next66, !dbg !156

then:                                             ; preds = %match.arm
  %call = call i64 @mk_void(), !dbg !157
  ret i64 %call, !dbg !157

else:                                             ; preds = %match.arm
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !158
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !158
  %fget4 = call i64 @Checker.__field_get_locals(ptr %xm.ptr3), !dbg !158
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !158
  %fget6 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr5), !dbg !158
  %call7 = call i64 @Map.get(i64 %fget4, i64 %fget6), !dbg !158
  %local = alloca i64, align 8, !dbg !158
  store i64 %call7, ptr %local, align 8, !dbg !158
    #dbg_declare(ptr %local, !107, !DIExpression(), !159)
  %match.res8 = alloca i64, align 8, !dbg !158
  store i64 0, ptr %match.res8, align 8, !dbg !158
  %tag9 = and i64 %call7, 255, !dbg !158
  %tag.val = call i64 @Option.Some(), !dbg !158
  %match.cmp12 = icmp eq i64 %tag9, %tag.val, !dbg !158
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !158

match.end10:                                      ; preds = %match.arm15, %match.next13
  %match.val = load i64, ptr %match.res8, align 8, !dbg !160
  %self18 = load i64, ptr %self, align 8, !dbg !161
  %xm.ptr19 = inttoptr i64 %self18 to ptr, !dbg !161
  %fget20 = call i64 @Checker.__field_get_types(ptr %xm.ptr19), !dbg !161
  %xm.ptr21 = inttoptr i64 %payload to ptr, !dbg !161
  %fget22 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr21), !dbg !161
  %call23 = call i64 @Map.get(i64 %fget20, i64 %fget22), !dbg !161
  %ty = alloca i64, align 8, !dbg !161
  store i64 %call23, ptr %ty, align 8, !dbg !161
    #dbg_declare(ptr %ty, !108, !DIExpression(), !162)
  %match.res24 = alloca i64, align 8, !dbg !161
  store i64 0, ptr %match.res24, align 8, !dbg !161
  %tag25 = and i64 %call23, 255, !dbg !161
  %tag.val28 = call i64 @Option.Some(), !dbg !161
  %match.cmp29 = icmp eq i64 %tag25, %tag.val28, !dbg !161
  br i1 %match.cmp29, label %match.arm27, label %match.next30, !dbg !161

match.arm11:                                      ; preds = %merge
  %payload14 = ashr i64 %call7, 8, !dbg !158
  ret i64 %payload14, !dbg !160

match.next13:                                     ; preds = %merge
  %tag.val16 = call i64 @Option.None(), !dbg !160
  %match.cmp17 = icmp eq i64 %tag9, %tag.val16, !dbg !160
  br i1 %match.cmp17, label %match.arm15, label %match.end10, !dbg !160

match.arm15:                                      ; preds = %match.next13
  br label %match.end10, !dbg !160

match.end26:                                      ; preds = %match.arm32, %match.next30
  %match.val35 = load i64, ptr %match.res24, align 8, !dbg !163
  %self36 = load i64, ptr %self, align 8, !dbg !164
  %xm.ptr37 = inttoptr i64 %self36 to ptr, !dbg !164
  %fget38 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr37), !dbg !164
  %xm.ptr39 = inttoptr i64 %payload to ptr, !dbg !164
  %fget40 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr39), !dbg !164
  %call41 = call i64 @Map.get(i64 %fget38, i64 %fget40), !dbg !164
  %fi = alloca i64, align 8, !dbg !164
  store i64 %call41, ptr %fi, align 8, !dbg !164
    #dbg_declare(ptr %fi, !109, !DIExpression(), !165)
  %match.res42 = alloca i64, align 8, !dbg !164
  store i64 0, ptr %match.res42, align 8, !dbg !164
  %tag43 = and i64 %call41, 255, !dbg !164
  %tag.val46 = call i64 @Option.Some(), !dbg !164
  %match.cmp47 = icmp eq i64 %tag43, %tag.val46, !dbg !164
  br i1 %match.cmp47, label %match.arm45, label %match.next48, !dbg !164

match.arm27:                                      ; preds = %match.end10
  %payload31 = ashr i64 %call23, 8, !dbg !161
  ret i64 %payload31, !dbg !163

match.next30:                                     ; preds = %match.end10
  %tag.val33 = call i64 @Option.None(), !dbg !163
  %match.cmp34 = icmp eq i64 %tag25, %tag.val33, !dbg !163
  br i1 %match.cmp34, label %match.arm32, label %match.end26, !dbg !163

match.arm32:                                      ; preds = %match.next30
  br label %match.end26, !dbg !163

match.end44:                                      ; preds = %match.next48
  %match.val59 = load i64, ptr %match.res42, align 8, !dbg !156
  store i64 %match.val59, ptr %match.res, align 8, !dbg !156
  br label %match.end, !dbg !156

match.arm45:                                      ; preds = %match.end26
  %payload49 = ashr i64 %call41, 8, !dbg !164
  %call50 = call i64 @FuncTypeInfo.__field_get_ret(i64 %payload49), !dbg !166
  ret i64 %call50, !dbg !166

match.next48:                                     ; preds = %match.end26
  %tag.val52 = call i64 @Option.None(), !dbg !166
  %match.cmp53 = icmp eq i64 %tag43, %tag.val52, !dbg !166
  br i1 %match.cmp53, label %match.arm51, label %match.end44, !dbg !166

match.arm51:                                      ; preds = %match.next48
  %self54 = load i64, ptr %self, align 8, !dbg !166
  %xm.ptr55 = inttoptr i64 %payload to ptr, !dbg !166
  %fget56 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr55), !dbg !166
  %call57 = call i64 @Checker.error(i64 %self54, i64 %fget56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !166
  %call58 = call i64 @mk_void(), !dbg !156
  ret i64 %call58, !dbg !156

match.arm60:                                      ; preds = %match.next
  %subj.ptr267 = inttoptr i64 %v.i64 to ptr, !dbg !156
  %pay.ptr68 = getelementptr inbounds nuw %Expr, ptr %subj.ptr267, i32 0, i32 1, !dbg !156
  %payload69 = load i64, ptr %pay.ptr68, align 8, !dbg !156
  %call70 = call i64 @mk_i64(), !dbg !167
  ret i64 %call70, !dbg !167

match.next66:                                     ; preds = %match.next
  %ctor.ptr72 = call ptr @Expr.FloatLit(), !dbg !167
  %ctag.ptr73 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr72, i32 0, i32 0, !dbg !167
  %ctag.i874 = load i8, ptr %ctag.ptr73, align 1, !dbg !167
  %ctag75 = zext i8 %ctag.i874 to i64, !dbg !167
  %match.cmp76 = icmp eq i64 %tag, %ctag75, !dbg !167
  br i1 %match.cmp76, label %match.arm71, label %match.next77, !dbg !167

match.arm71:                                      ; preds = %match.next66
  %subj.ptr278 = inttoptr i64 %v.i64 to ptr, !dbg !167
  %pay.ptr79 = getelementptr inbounds nuw %Expr, ptr %subj.ptr278, i32 0, i32 1, !dbg !167
  %payload80 = load i64, ptr %pay.ptr79, align 8, !dbg !167
  %call81 = call i64 @mk_f64(), !dbg !168
  ret i64 %call81, !dbg !168

match.next77:                                     ; preds = %match.next66
  %ctor.ptr83 = call ptr @Expr.StringLit(), !dbg !168
  %ctag.ptr84 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr83, i32 0, i32 0, !dbg !168
  %ctag.i885 = load i8, ptr %ctag.ptr84, align 1, !dbg !168
  %ctag86 = zext i8 %ctag.i885 to i64, !dbg !168
  %match.cmp87 = icmp eq i64 %tag, %ctag86, !dbg !168
  br i1 %match.cmp87, label %match.arm82, label %match.next88, !dbg !168

match.arm82:                                      ; preds = %match.next77
  %subj.ptr289 = inttoptr i64 %v.i64 to ptr, !dbg !168
  %pay.ptr90 = getelementptr inbounds nuw %Expr, ptr %subj.ptr289, i32 0, i32 1, !dbg !168
  %payload91 = load i64, ptr %pay.ptr90, align 8, !dbg !168
  %call92 = call i64 @mk_string(), !dbg !169
  ret i64 %call92, !dbg !169

match.next88:                                     ; preds = %match.next77
  %ctor.ptr94 = call ptr @Expr.BoolLit(), !dbg !169
  %ctag.ptr95 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr94, i32 0, i32 0, !dbg !169
  %ctag.i896 = load i8, ptr %ctag.ptr95, align 1, !dbg !169
  %ctag97 = zext i8 %ctag.i896 to i64, !dbg !169
  %match.cmp98 = icmp eq i64 %tag, %ctag97, !dbg !169
  br i1 %match.cmp98, label %match.arm93, label %match.next99, !dbg !169

match.arm93:                                      ; preds = %match.next88
  %subj.ptr2100 = inttoptr i64 %v.i64 to ptr, !dbg !169
  %pay.ptr101 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2100, i32 0, i32 1, !dbg !169
  %payload102 = load i64, ptr %pay.ptr101, align 8, !dbg !169
  %call103 = call i64 @mk_bool(), !dbg !170
  ret i64 %call103, !dbg !170

match.next99:                                     ; preds = %match.next88
  %ctor.ptr105 = call ptr @Expr.Binary(), !dbg !170
  %ctag.ptr106 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr105, i32 0, i32 0, !dbg !170
  %ctag.i8107 = load i8, ptr %ctag.ptr106, align 1, !dbg !170
  %ctag108 = zext i8 %ctag.i8107 to i64, !dbg !170
  %match.cmp109 = icmp eq i64 %tag, %ctag108, !dbg !170
  br i1 %match.cmp109, label %match.arm104, label %match.next110, !dbg !170

match.arm104:                                     ; preds = %match.next99
  %subj.ptr2111 = inttoptr i64 %v.i64 to ptr, !dbg !170
  %pay.ptr112 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2111, i32 0, i32 1, !dbg !170
  %payload113 = load i64, ptr %pay.ptr112, align 8, !dbg !170
  %self114 = load i64, ptr %self, align 8, !dbg !171
  %xm.ptr115 = inttoptr i64 %payload113 to ptr, !dbg !171
  %fget116 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr115), !dbg !171
  %a.ptr = inttoptr i64 %self114 to ptr, !dbg !171
  %a.ptr117 = inttoptr i64 %fget116 to ptr, !dbg !171
  %call118 = call ptr @Checker.check_expr(ptr %a.ptr, ptr %a.ptr117), !dbg !171
  %r.nat = ptrtoint ptr %call118 to i64, !dbg !171
  %lt = alloca i64, align 8, !dbg !171
  store i64 %r.nat, ptr %lt, align 8, !dbg !171
    #dbg_declare(ptr %lt, !110, !DIExpression(), !172)
  %self119 = load i64, ptr %self, align 8, !dbg !173
  %xm.ptr120 = inttoptr i64 %payload113 to ptr, !dbg !173
  %fget121 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr120), !dbg !173
  %a.ptr122 = inttoptr i64 %self119 to ptr, !dbg !173
  %a.ptr123 = inttoptr i64 %fget121 to ptr, !dbg !173
  %call124 = call ptr @Checker.check_expr(ptr %a.ptr122, ptr %a.ptr123), !dbg !173
  %r.nat125 = ptrtoint ptr %call124 to i64, !dbg !173
  %rt = alloca i64, align 8, !dbg !173
  store i64 %r.nat125, ptr %rt, align 8, !dbg !173
    #dbg_declare(ptr %rt, !111, !DIExpression(), !174)
  %self126 = load i64, ptr %self, align 8, !dbg !173
  %call127 = call i64 @Checker.check_mixed_precedence(i64 %self126, i64 %payload113), !dbg !173
  %xm.ptr128 = inttoptr i64 %payload113 to ptr, !dbg !173
  %fget129 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr128), !dbg !173
  %match.res130 = alloca i64, align 8, !dbg !173
  store i64 0, ptr %match.res130, align 8, !dbg !173
  %tag131 = and i64 %fget129, 255, !dbg !173
  %tag.val134 = call i64 @TokenKind.KwAnd(), !dbg !173
  %match.cmp135 = icmp eq i64 %tag131, %tag.val134, !dbg !173
  br i1 %match.cmp135, label %match.arm133, label %match.next136, !dbg !173

match.next110:                                    ; preds = %match.next99
  %ctor.ptr254 = call ptr @Expr.Unary(), !dbg !175
  %ctag.ptr255 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr254, i32 0, i32 0, !dbg !175
  %ctag.i8256 = load i8, ptr %ctag.ptr255, align 1, !dbg !175
  %ctag257 = zext i8 %ctag.i8256 to i64, !dbg !175
  %match.cmp258 = icmp eq i64 %tag, %ctag257, !dbg !175
  br i1 %match.cmp258, label %match.arm253, label %match.next259, !dbg !175

match.end132:                                     ; preds = %match.arm237
  %match.val240 = load i64, ptr %match.res130, align 8, !dbg !176
  %call241 = call i64 @compatible(i64 %r.nat, i64 %r.nat125), !dbg !176
  %not.cmp242 = icmp eq i64 %call241, 0, !dbg !176
  %not243 = zext i1 %not.cmp242 to i64, !dbg !176
  %cond244 = trunc i64 %not243 to i1, !dbg !176
  br i1 %cond244, label %then245, label %else246, !dbg !176

match.arm133:                                     ; preds = %match.arm104
  %call137 = call i64 @mk_bool(), !dbg !177
  %bool_t = alloca i64, align 8, !dbg !177
  store i64 %call137, ptr %bool_t, align 8, !dbg !177
    #dbg_declare(ptr %bool_t, !112, !DIExpression(), !178)
  %call138 = call i64 @types_equal(i64 %r.nat, i64 %call137), !dbg !177
  %not.cmp = icmp eq i64 %call138, 0, !dbg !177
  %not = zext i1 %not.cmp to i64, !dbg !177
  %cond139 = trunc i64 %not to i1, !dbg !177
  br i1 %cond139, label %then140, label %else141, !dbg !177

match.next136:                                    ; preds = %match.arm104
  %tag.val161 = call i64 @TokenKind.KwOr(), !dbg !179
  %match.cmp162 = icmp eq i64 %tag131, %tag.val161, !dbg !179
  br i1 %match.cmp162, label %match.arm160, label %match.next163, !dbg !179

then140:                                          ; preds = %match.arm133
  %self143 = load i64, ptr %self, align 8, !dbg !177
  %xm.ptr144 = inttoptr i64 %payload113 to ptr, !dbg !177
  %fget145 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr144), !dbg !177
  %call146 = call i64 @Checker.error(i64 %self143, i64 %fget145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !177
  br label %merge142, !dbg !177

else141:                                          ; preds = %match.arm133
  br label %merge142, !dbg !177

merge142:                                         ; preds = %else141, %then140
  %ifval = phi i64 [ %call146, %then140 ], [ 0, %else141 ], !dbg !177
  %call147 = call i64 @types_equal(i64 %r.nat125, i64 %call137), !dbg !177
  %not.cmp148 = icmp eq i64 %call147, 0, !dbg !177
  %not149 = zext i1 %not.cmp148 to i64, !dbg !177
  %cond150 = trunc i64 %not149 to i1, !dbg !177
  br i1 %cond150, label %then151, label %else152, !dbg !177

then151:                                          ; preds = %merge142
  %self154 = load i64, ptr %self, align 8, !dbg !177
  %xm.ptr155 = inttoptr i64 %payload113 to ptr, !dbg !177
  %fget156 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr155), !dbg !177
  %call157 = call i64 @Checker.error(i64 %self154, i64 %fget156, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !177
  br label %merge153, !dbg !177

else152:                                          ; preds = %merge142
  br label %merge153, !dbg !177

merge153:                                         ; preds = %else152, %then151
  %ifval158 = phi i64 [ %call157, %then151 ], [ 0, %else152 ], !dbg !177
  %call159 = call i64 @mk_bool(), !dbg !179
  ret i64 %call159, !dbg !179

match.arm160:                                     ; preds = %match.next136
  %call164 = call i64 @mk_bool(), !dbg !180
  %bool_t165 = alloca i64, align 8, !dbg !180
  store i64 %call164, ptr %bool_t165, align 8, !dbg !180
    #dbg_declare(ptr %bool_t165, !113, !DIExpression(), !181)
  %call166 = call i64 @types_equal(i64 %r.nat, i64 %call164), !dbg !180
  %not.cmp167 = icmp eq i64 %call166, 0, !dbg !180
  %not168 = zext i1 %not.cmp167 to i64, !dbg !180
  %cond169 = trunc i64 %not168 to i1, !dbg !180
  br i1 %cond169, label %then170, label %else171, !dbg !180

match.next163:                                    ; preds = %match.next136
  %tag.val192 = call i64 @TokenKind.Eq(), !dbg !182
  %match.cmp193 = icmp eq i64 %tag131, %tag.val192, !dbg !182
  br i1 %match.cmp193, label %match.arm191, label %match.next194, !dbg !182

then170:                                          ; preds = %match.arm160
  %self173 = load i64, ptr %self, align 8, !dbg !180
  %xm.ptr174 = inttoptr i64 %payload113 to ptr, !dbg !180
  %fget175 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr174), !dbg !180
  %call176 = call i64 @Checker.error(i64 %self173, i64 %fget175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !180
  br label %merge172, !dbg !180

else171:                                          ; preds = %match.arm160
  br label %merge172, !dbg !180

merge172:                                         ; preds = %else171, %then170
  %ifval177 = phi i64 [ %call176, %then170 ], [ 0, %else171 ], !dbg !180
  %call178 = call i64 @types_equal(i64 %r.nat125, i64 %call164), !dbg !180
  %not.cmp179 = icmp eq i64 %call178, 0, !dbg !180
  %not180 = zext i1 %not.cmp179 to i64, !dbg !180
  %cond181 = trunc i64 %not180 to i1, !dbg !180
  br i1 %cond181, label %then182, label %else183, !dbg !180

then182:                                          ; preds = %merge172
  %self185 = load i64, ptr %self, align 8, !dbg !180
  %xm.ptr186 = inttoptr i64 %payload113 to ptr, !dbg !180
  %fget187 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr186), !dbg !180
  %call188 = call i64 @Checker.error(i64 %self185, i64 %fget187, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !180
  br label %merge184, !dbg !180

else183:                                          ; preds = %merge172
  br label %merge184, !dbg !180

merge184:                                         ; preds = %else183, %then182
  %ifval189 = phi i64 [ %call188, %then182 ], [ 0, %else183 ], !dbg !180
  %call190 = call i64 @mk_bool(), !dbg !182
  ret i64 %call190, !dbg !182

match.arm191:                                     ; preds = %match.next163
  %self195 = load i64, ptr %self, align 8, !dbg !182
  %xm.ptr196 = inttoptr i64 %payload113 to ptr, !dbg !182
  %fget197 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr196), !dbg !182
  %call198 = call i64 @Checker.check_secret_forbidden_ops(i64 %self195, i64 %fget197, i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !182
  %self199 = load i64, ptr %self, align 8, !dbg !182
  %xm.ptr200 = inttoptr i64 %payload113 to ptr, !dbg !182
  %fget201 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr200), !dbg !182
  %call202 = call i64 @Checker.check_secret_forbidden_ops(i64 %self199, i64 %fget201, i64 %r.nat125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !182
  %call203 = call i64 @mk_bool(), !dbg !183
  ret i64 %call203, !dbg !183

match.next194:                                    ; preds = %match.next163
  %tag.val205 = call i64 @TokenKind.NotEq(), !dbg !183
  %match.cmp206 = icmp eq i64 %tag131, %tag.val205, !dbg !183
  br i1 %match.cmp206, label %match.arm204, label %match.next207, !dbg !183

match.arm204:                                     ; preds = %match.next194
  %self208 = load i64, ptr %self, align 8, !dbg !183
  %xm.ptr209 = inttoptr i64 %payload113 to ptr, !dbg !183
  %fget210 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr209), !dbg !183
  %call211 = call i64 @Checker.check_secret_forbidden_ops(i64 %self208, i64 %fget210, i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !183
  %self212 = load i64, ptr %self, align 8, !dbg !183
  %xm.ptr213 = inttoptr i64 %payload113 to ptr, !dbg !183
  %fget214 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr213), !dbg !183
  %call215 = call i64 @Checker.check_secret_forbidden_ops(i64 %self212, i64 %fget214, i64 %r.nat125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !183
  %call216 = call i64 @mk_bool(), !dbg !184
  ret i64 %call216, !dbg !184

match.next207:                                    ; preds = %match.next194
  %tag.val218 = call i64 @TokenKind.Lt(), !dbg !184
  %match.cmp219 = icmp eq i64 %tag131, %tag.val218, !dbg !184
  br i1 %match.cmp219, label %match.arm217, label %match.next220, !dbg !184

match.arm217:                                     ; preds = %match.next207
  %call221 = call i64 @mk_bool(), !dbg !185
  ret i64 %call221, !dbg !185

match.next220:                                    ; preds = %match.next207
  %tag.val223 = call i64 @TokenKind.Gt(), !dbg !185
  %match.cmp224 = icmp eq i64 %tag131, %tag.val223, !dbg !185
  br i1 %match.cmp224, label %match.arm222, label %match.next225, !dbg !185

match.arm222:                                     ; preds = %match.next220
  %call226 = call i64 @mk_bool(), !dbg !186
  ret i64 %call226, !dbg !186

match.next225:                                    ; preds = %match.next220
  %tag.val228 = call i64 @TokenKind.LtEq(), !dbg !186
  %match.cmp229 = icmp eq i64 %tag131, %tag.val228, !dbg !186
  br i1 %match.cmp229, label %match.arm227, label %match.next230, !dbg !186

match.arm227:                                     ; preds = %match.next225
  %call231 = call i64 @mk_bool(), !dbg !187
  ret i64 %call231, !dbg !187

match.next230:                                    ; preds = %match.next225
  %tag.val233 = call i64 @TokenKind.GtEq(), !dbg !187
  %match.cmp234 = icmp eq i64 %tag131, %tag.val233, !dbg !187
  br i1 %match.cmp234, label %match.arm232, label %match.next235, !dbg !187

match.arm232:                                     ; preds = %match.next230
  %call236 = call i64 @mk_bool(), !dbg !176
  ret i64 %call236, !dbg !176

match.next235:                                    ; preds = %match.next230
  br label %match.arm237, !dbg !176

match.arm237:                                     ; preds = %match.next235
  %self238 = load i64, ptr %self, align 8, !dbg !176
  %call239 = call i64 @Checker.check_overflow(i64 %self238, i64 %payload113, i64 %r.nat, i64 %r.nat125), !dbg !176
  store i64 %call239, ptr %match.res130, align 8, !dbg !176
  br label %match.end132, !dbg !176

then245:                                          ; preds = %match.end132
  %self248 = load i64, ptr %self, align 8, !dbg !176
  %xm.ptr249 = inttoptr i64 %payload113 to ptr, !dbg !176
  %fget250 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr249), !dbg !176
  %call251 = call i64 @Checker.error(i64 %self248, i64 %fget250, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !176
  br label %merge247, !dbg !176

else246:                                          ; preds = %match.end132
  br label %merge247, !dbg !176

merge247:                                         ; preds = %else246, %then245
  %ifval252 = phi i64 [ %call251, %then245 ], [ 0, %else246 ], !dbg !176
  ret i64 %r.nat, !dbg !175

match.arm253:                                     ; preds = %match.next110
  %subj.ptr2260 = inttoptr i64 %v.i64 to ptr, !dbg !175
  %pay.ptr261 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2260, i32 0, i32 1, !dbg !175
  %payload262 = load i64, ptr %pay.ptr261, align 8, !dbg !175
  %self263 = load i64, ptr %self, align 8, !dbg !188
  %xm.ptr264 = inttoptr i64 %payload262 to ptr, !dbg !188
  %fget265 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr264), !dbg !188
  %a.ptr266 = inttoptr i64 %self263 to ptr, !dbg !188
  %a.ptr267 = inttoptr i64 %fget265 to ptr, !dbg !188
  %call268 = call ptr @Checker.check_expr(ptr %a.ptr266, ptr %a.ptr267), !dbg !188
  %r.nat269 = ptrtoint ptr %call268 to i64, !dbg !188
  %xt = alloca i64, align 8, !dbg !188
  store i64 %r.nat269, ptr %xt, align 8, !dbg !188
    #dbg_declare(ptr %xt, !114, !DIExpression(), !189)
  %xm.ptr270 = inttoptr i64 %payload262 to ptr, !dbg !188
  %fget271 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr270), !dbg !188
  %match.res272 = alloca i64, align 8, !dbg !188
  store i64 0, ptr %match.res272, align 8, !dbg !188
  %tag273 = and i64 %fget271, 255, !dbg !188
  %tag.val276 = call i64 @TokenKind.KwNot(), !dbg !188
  %match.cmp277 = icmp eq i64 %tag273, %tag.val276, !dbg !188
  br i1 %match.cmp277, label %match.arm275, label %match.next278, !dbg !188

match.next259:                                    ; preds = %match.next110
  %ctor.ptr308 = call ptr @Expr.Call(), !dbg !190
  %ctag.ptr309 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr308, i32 0, i32 0, !dbg !190
  %ctag.i8310 = load i8, ptr %ctag.ptr309, align 1, !dbg !190
  %ctag311 = zext i8 %ctag.i8310 to i64, !dbg !190
  %match.cmp312 = icmp eq i64 %tag, %ctag311, !dbg !190
  br i1 %match.cmp312, label %match.arm307, label %match.next313, !dbg !190

match.end274:                                     ; No predecessors!
  %match.val306 = load i64, ptr %match.res272, align 8, !dbg !190
  store i64 %match.val306, ptr %match.res, align 8, !dbg !190
  br label %match.end, !dbg !190

match.arm275:                                     ; preds = %match.arm253
  %call279 = call i64 @mk_bool(), !dbg !191
  %bool_t280 = alloca i64, align 8, !dbg !191
  store i64 %call279, ptr %bool_t280, align 8, !dbg !191
    #dbg_declare(ptr %bool_t280, !115, !DIExpression(), !192)
  %call281 = call i64 @compatible(i64 %r.nat269, i64 %call279), !dbg !191
  %not.cmp282 = icmp eq i64 %call281, 0, !dbg !191
  %not283 = zext i1 %not.cmp282 to i64, !dbg !191
  %cond284 = trunc i64 %not283 to i1, !dbg !191
  br i1 %cond284, label %then285, label %else286, !dbg !191

match.next278:                                    ; preds = %match.arm253
  %tag.val295 = call i64 @TokenKind.Minus(), !dbg !193
  %match.cmp296 = icmp eq i64 %tag273, %tag.val295, !dbg !193
  br i1 %match.cmp296, label %match.arm294, label %match.next297, !dbg !193

then285:                                          ; preds = %match.arm275
  %self288 = load i64, ptr %self, align 8, !dbg !191
  %xm.ptr289 = inttoptr i64 %payload262 to ptr, !dbg !191
  %fget290 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr289), !dbg !191
  %call291 = call i64 @Checker.error(i64 %self288, i64 %fget290, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !191
  br label %merge287, !dbg !191

else286:                                          ; preds = %match.arm275
  br label %merge287, !dbg !191

merge287:                                         ; preds = %else286, %then285
  %ifval292 = phi i64 [ %call291, %then285 ], [ 0, %else286 ], !dbg !191
  %call293 = call i64 @mk_bool(), !dbg !193
  ret i64 %call293, !dbg !193

match.arm294:                                     ; preds = %match.next278
  ret i64 %r.nat269, !dbg !194

match.next297:                                    ; preds = %match.next278
  %tag.val299 = call i64 @TokenKind.Amp(), !dbg !194
  %match.cmp300 = icmp eq i64 %tag273, %tag.val299, !dbg !194
  br i1 %match.cmp300, label %match.arm298, label %match.next301, !dbg !194

match.arm298:                                     ; preds = %match.next297
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %xm.ptr302 = inttoptr i64 %payload262 to ptr, !dbg !195
  %fget303 = call i64 @UnaryExpr.__field_get_is_mut(ptr %xm.ptr302), !dbg !195
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !195
  store i64 %fget303, ptr %field, align 8, !dbg !195
  %field304 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !195
  store i64 %r.nat269, ptr %field304, align 8, !dbg !195
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !195
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i64), !dbg !195
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !195
  ret i64 %enum.i64, !dbg !195

match.next301:                                    ; preds = %match.next297
  br label %match.arm305, !dbg !195

match.arm305:                                     ; preds = %match.next301
  ret i64 %r.nat269, !dbg !190

match.arm307:                                     ; preds = %match.next259
  %subj.ptr2314 = inttoptr i64 %v.i64 to ptr, !dbg !190
  %pay.ptr315 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2314, i32 0, i32 1, !dbg !190
  %payload316 = load i64, ptr %pay.ptr315, align 8, !dbg !190
  %self317 = load i64, ptr %self, align 8, !dbg !190
  %xm.ptr318 = inttoptr i64 %self317 to ptr, !dbg !190
  %fget319 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr318), !dbg !190
  %and.l = trunc i64 %fget319 to i1, !dbg !190
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !190

match.next313:                                    ; preds = %match.next259
  %ctor.ptr652 = call ptr @Expr.Field(), !dbg !196
  %ctag.ptr653 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr652, i32 0, i32 0, !dbg !196
  %ctag.i8654 = load i8, ptr %ctag.ptr653, align 1, !dbg !196
  %ctag655 = zext i8 %ctag.i8654 to i64, !dbg !196
  %match.cmp656 = icmp eq i64 %tag, %ctag655, !dbg !196
  br i1 %match.cmp656, label %match.arm651, label %match.next657, !dbg !196

and.rhs:                                          ; preds = %match.arm307
  %self320 = load i64, ptr %self, align 8, !dbg !190
  %xm.ptr321 = inttoptr i64 %self320 to ptr, !dbg !190
  %fget322 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr321), !dbg !190
  %eq = icmp eq i64 %fget322, 0, !dbg !190
  %eq.i64 = zext i1 %eq to i64, !dbg !190
  %and.r = trunc i64 %eq.i64 to i1, !dbg !190
  br label %and.merge, !dbg !190

and.merge:                                        ; preds = %and.rhs, %match.arm307
  %and = phi i64 [ 0, %match.arm307 ], [ %eq.i64, %and.rhs ], !dbg !190
  %cond323 = trunc i64 %and to i1, !dbg !190
  br i1 %cond323, label %then324, label %else325, !dbg !190

then324:                                          ; preds = %and.merge
  %xm.ptr327 = inttoptr i64 %payload316 to ptr, !dbg !190
  %fget328 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr327), !dbg !190
  %match.res329 = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res329, align 8, !dbg !190
  %is.null330 = icmp eq i64 %fget328, 0, !dbg !190
  br i1 %is.null330, label %tag.null332, label %tag.gep331, !dbg !190

else325:                                          ; preds = %and.merge
  br label %merge326, !dbg !197

merge326:                                         ; preds = %else325, %match.end340
  %ifval404 = phi i64 [ %match.val403, %match.end340 ], [ 0, %else325 ], !dbg !197
  %xm.ptr405 = inttoptr i64 %payload316 to ptr, !dbg !197
  %fget406 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr405), !dbg !197
  %match.res407 = alloca i64, align 8, !dbg !197
  store i64 0, ptr %match.res407, align 8, !dbg !197
  %is.null408 = icmp eq i64 %fget406, 0, !dbg !197
  br i1 %is.null408, label %tag.null410, label %tag.gep409, !dbg !197

tag.gep331:                                       ; preds = %then324
  %subj.ptr334 = inttoptr i64 %fget328 to ptr, !dbg !190
  %tag.ptr335 = getelementptr inbounds nuw %Expr, ptr %subj.ptr334, i32 0, i32 0, !dbg !190
  %tag.i8336 = load i8, ptr %tag.ptr335, align 1, !dbg !190
  %tag.ext337 = zext i8 %tag.i8336 to i64, !dbg !190
  br label %tag.done333, !dbg !190

tag.null332:                                      ; preds = %then324
  %tag.mask338 = and i64 %fget328, 255, !dbg !190
  br label %tag.done333, !dbg !190

tag.done333:                                      ; preds = %tag.null332, %tag.gep331
  %tag339 = phi i64 [ %tag.ext337, %tag.gep331 ], [ %tag.mask338, %tag.null332 ], !dbg !190
  %ctor.ptr342 = call ptr @Expr.Ident(), !dbg !190
  %ctag.ptr343 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr342, i32 0, i32 0, !dbg !190
  %ctag.i8344 = load i8, ptr %ctag.ptr343, align 1, !dbg !190
  %ctag345 = zext i8 %ctag.i8344 to i64, !dbg !190
  %match.cmp346 = icmp eq i64 %tag339, %ctag345, !dbg !190
  br i1 %match.cmp346, label %match.arm341, label %match.next347, !dbg !190

match.end340:                                     ; preds = %match.arm398, %merge357
  %match.val403 = load i64, ptr %match.res329, align 8, !dbg !197
  br label %merge326, !dbg !197

match.arm341:                                     ; preds = %tag.done333
  %subj.ptr2348 = inttoptr i64 %fget328 to ptr, !dbg !190
  %pay.ptr349 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2348, i32 0, i32 1, !dbg !190
  %payload350 = load i64, ptr %pay.ptr349, align 8, !dbg !190
  %xm.ptr351 = inttoptr i64 %payload350 to ptr, !dbg !190
  %fget352 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr351), !dbg !190
  %call353 = call i64 @str_eq(i64 %fget352, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !190
  %cond354 = trunc i64 %call353 to i1, !dbg !190
  br i1 %cond354, label %then355, label %else356, !dbg !190

match.next347:                                    ; preds = %tag.done333
  br label %match.arm398, !dbg !197

then355:                                          ; preds = %match.arm341
  %self358 = load i64, ptr %self, align 8, !dbg !198
  %xm.ptr359 = inttoptr i64 %self358 to ptr, !dbg !198
  %fset = call i64 @Checker.__field_set_stackless_stack_enabled(ptr %xm.ptr359, i64 1), !dbg !198
  %call360 = call i64 @Map.new(), !dbg !199
  %self361 = load i64, ptr %self, align 8, !dbg !199
  %xm.ptr362 = inttoptr i64 %self361 to ptr, !dbg !199
  %fset363 = call i64 @Checker.__field_set_mutables(ptr %xm.ptr362, i64 %call360), !dbg !199
  br label %merge357, !dbg !199

else356:                                          ; preds = %match.arm341
  %xm.ptr364 = inttoptr i64 %payload350 to ptr, !dbg !199
  %fget365 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr364), !dbg !199
  %call366 = call i64 @str_eq(i64 %fget365, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !199
  %or.l = trunc i64 %call366 to i1, !dbg !199
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !199

merge357:                                         ; preds = %merge373, %then355
  %ifval397 = phi i64 [ %call360, %then355 ], [ %ifval396, %merge373 ], !dbg !197
  store i64 %ifval397, ptr %match.res329, align 8, !dbg !197
  br label %match.end340, !dbg !197

or.rhs:                                           ; preds = %else356
  %xm.ptr367 = inttoptr i64 %payload350 to ptr, !dbg !199
  %fget368 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr367), !dbg !199
  %call369 = call i64 @str_eq(i64 %fget368, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !199
  br label %or.merge, !dbg !199

or.merge:                                         ; preds = %or.rhs, %else356
  %or = phi i64 [ 1, %else356 ], [ %call369, %or.rhs ], !dbg !199
  %cond370 = trunc i64 %or to i1, !dbg !199
  br i1 %cond370, label %then371, label %else372, !dbg !199

then371:                                          ; preds = %or.merge
  br label %merge373, !dbg !199

else372:                                          ; preds = %or.merge
  %self374 = load i64, ptr %self, align 8, !dbg !197
  %xm.ptr375 = inttoptr i64 %self374 to ptr, !dbg !197
  %fget376 = call i64 @Checker.__field_get_stackless_fns(ptr %xm.ptr375), !dbg !197
  %xm.ptr377 = inttoptr i64 %payload350 to ptr, !dbg !197
  %fget378 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr377), !dbg !197
  %call379 = call i64 @Map.get(i64 %fget376, i64 %fget378), !dbg !197
  %callee_stackless = alloca i64, align 8, !dbg !197
  store i64 %call379, ptr %callee_stackless, align 8, !dbg !197
    #dbg_declare(ptr %callee_stackless, !116, !DIExpression(), !200)
  %match.res380 = alloca i64, align 8, !dbg !197
  store i64 0, ptr %match.res380, align 8, !dbg !197
  %tag381 = and i64 %call379, 255, !dbg !197
  %tag.val384 = call i64 @Option.Some(), !dbg !197
  %match.cmp385 = icmp eq i64 %tag381, %tag.val384, !dbg !197
  br i1 %match.cmp385, label %match.arm383, label %match.next386, !dbg !197

merge373:                                         ; preds = %match.end382, %then371
  %ifval396 = phi i64 [ 0, %then371 ], [ %match.val395, %match.end382 ], !dbg !197
  br label %merge357, !dbg !197

match.end382:                                     ; preds = %match.arm388, %match.next386, %match.arm383
  %match.val395 = load i64, ptr %match.res380, align 8, !dbg !197
  br label %merge373, !dbg !197

match.arm383:                                     ; preds = %else372
  %payload387 = ashr i64 %call379, 8, !dbg !197
  br label %match.end382, !dbg !197

match.next386:                                    ; preds = %else372
  %tag.val389 = call i64 @Option.None(), !dbg !197
  %match.cmp390 = icmp eq i64 %tag381, %tag.val389, !dbg !197
  br i1 %match.cmp390, label %match.arm388, label %match.end382, !dbg !197

match.arm388:                                     ; preds = %match.next386
  %self391 = load i64, ptr %self, align 8, !dbg !197
  %xm.ptr392 = inttoptr i64 %payload316 to ptr, !dbg !197
  %fget393 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr392), !dbg !197
  %call394 = call i64 @Checker.error(i64 %self391, i64 %fget393, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !197
  store i64 %call394, ptr %match.res380, align 8, !dbg !197
  br label %match.end382, !dbg !197

match.arm398:                                     ; preds = %match.next347
  %self399 = load i64, ptr %self, align 8, !dbg !197
  %xm.ptr400 = inttoptr i64 %payload316 to ptr, !dbg !197
  %fget401 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr400), !dbg !197
  %call402 = call i64 @Checker.error(i64 %self399, i64 %fget401, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !197
  store i64 %call402, ptr %match.res329, align 8, !dbg !197
  br label %match.end340, !dbg !197

tag.gep409:                                       ; preds = %merge326
  %subj.ptr412 = inttoptr i64 %fget406 to ptr, !dbg !197
  %tag.ptr413 = getelementptr inbounds nuw %Expr, ptr %subj.ptr412, i32 0, i32 0, !dbg !197
  %tag.i8414 = load i8, ptr %tag.ptr413, align 1, !dbg !197
  %tag.ext415 = zext i8 %tag.i8414 to i64, !dbg !197
  br label %tag.done411, !dbg !197

tag.null410:                                      ; preds = %merge326
  %tag.mask416 = and i64 %fget406, 255, !dbg !197
  br label %tag.done411, !dbg !197

tag.done411:                                      ; preds = %tag.null410, %tag.gep409
  %tag417 = phi i64 [ %tag.ext415, %tag.gep409 ], [ %tag.mask416, %tag.null410 ], !dbg !197
  %ctor.ptr420 = call ptr @Expr.Field(), !dbg !197
  %ctag.ptr421 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr420, i32 0, i32 0, !dbg !197
  %ctag.i8422 = load i8, ptr %ctag.ptr421, align 1, !dbg !197
  %ctag423 = zext i8 %ctag.i8422 to i64, !dbg !197
  %match.cmp424 = icmp eq i64 %tag417, %ctag423, !dbg !197
  br i1 %match.cmp424, label %match.arm419, label %match.next425, !dbg !197

match.end418:                                     ; preds = %match.end531
  %match.val650 = load i64, ptr %match.res407, align 8, !dbg !196
  store i64 %match.val650, ptr %match.res, align 8, !dbg !196
  br label %match.end, !dbg !196

match.arm419:                                     ; preds = %tag.done411
  %subj.ptr2426 = inttoptr i64 %fget406 to ptr, !dbg !197
  %pay.ptr427 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2426, i32 0, i32 1, !dbg !197
  %payload428 = load i64, ptr %pay.ptr427, align 8, !dbg !197
  %xm.ptr429 = inttoptr i64 %payload428 to ptr, !dbg !197
  %fget430 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr429), !dbg !197
  %match.res431 = alloca i64, align 8, !dbg !197
  store i64 0, ptr %match.res431, align 8, !dbg !197
  %is.null432 = icmp eq i64 %fget430, 0, !dbg !197
  br i1 %is.null432, label %tag.null434, label %tag.gep433, !dbg !197

match.next425:                                    ; preds = %tag.done411
  %ctor.ptr514 = call ptr @Expr.Ident(), !dbg !201
  %ctag.ptr515 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr514, i32 0, i32 0, !dbg !201
  %ctag.i8516 = load i8, ptr %ctag.ptr515, align 1, !dbg !201
  %ctag517 = zext i8 %ctag.i8516 to i64, !dbg !201
  %match.cmp518 = icmp eq i64 %tag417, %ctag517, !dbg !201
  br i1 %match.cmp518, label %match.arm513, label %match.next519, !dbg !201

tag.gep433:                                       ; preds = %match.arm419
  %subj.ptr436 = inttoptr i64 %fget430 to ptr, !dbg !197
  %tag.ptr437 = getelementptr inbounds nuw %Expr, ptr %subj.ptr436, i32 0, i32 0, !dbg !197
  %tag.i8438 = load i8, ptr %tag.ptr437, align 1, !dbg !197
  %tag.ext439 = zext i8 %tag.i8438 to i64, !dbg !197
  br label %tag.done435, !dbg !197

tag.null434:                                      ; preds = %match.arm419
  %tag.mask440 = and i64 %fget430, 255, !dbg !197
  br label %tag.done435, !dbg !197

tag.done435:                                      ; preds = %tag.null434, %tag.gep433
  %tag441 = phi i64 [ %tag.ext439, %tag.gep433 ], [ %tag.mask440, %tag.null434 ], !dbg !197
  %ctor.ptr444 = call ptr @Expr.Ident(), !dbg !197
  %ctag.ptr445 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr444, i32 0, i32 0, !dbg !197
  %ctag.i8446 = load i8, ptr %ctag.ptr445, align 1, !dbg !197
  %ctag447 = zext i8 %ctag.i8446 to i64, !dbg !197
  %match.cmp448 = icmp eq i64 %tag441, %ctag447, !dbg !197
  br i1 %match.cmp448, label %match.arm443, label %match.next449, !dbg !197

match.end442:                                     ; preds = %match.arm510, %match.end461
  %match.val511 = load i64, ptr %match.res431, align 8, !dbg !202
  %call512 = call i64 @mk_void(), !dbg !201
  ret i64 %call512, !dbg !201

match.arm443:                                     ; preds = %tag.done435
  %subj.ptr2450 = inttoptr i64 %fget430 to ptr, !dbg !197
  %pay.ptr451 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2450, i32 0, i32 1, !dbg !197
  %payload452 = load i64, ptr %pay.ptr451, align 8, !dbg !197
  %self453 = load i64, ptr %self, align 8, !dbg !203
  %xm.ptr454 = inttoptr i64 %self453 to ptr, !dbg !203
  %fget455 = call i64 @Checker.__field_get_locals(ptr %xm.ptr454), !dbg !203
  %xm.ptr456 = inttoptr i64 %payload452 to ptr, !dbg !203
  %fget457 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr456), !dbg !203
  %call458 = call i64 @Map.get(i64 %fget455, i64 %fget457), !dbg !203
  %recv_type = alloca i64, align 8, !dbg !203
  store i64 %call458, ptr %recv_type, align 8, !dbg !203
    #dbg_declare(ptr %recv_type, !117, !DIExpression(), !204)
  %match.res459 = alloca i64, align 8, !dbg !203
  store i64 0, ptr %match.res459, align 8, !dbg !203
  %tag460 = and i64 %call458, 255, !dbg !203
  %tag.val463 = call i64 @Option.Some(), !dbg !203
  %match.cmp464 = icmp eq i64 %tag460, %tag.val463, !dbg !203
  br i1 %match.cmp464, label %match.arm462, label %match.next465, !dbg !203

match.next449:                                    ; preds = %tag.done435
  br label %match.arm510, !dbg !202

match.end461:                                     ; preds = %match.end487, %match.next465, %merge471
  %match.val509 = load i64, ptr %match.res459, align 8, !dbg !202
  store i64 %match.val509, ptr %match.res431, align 8, !dbg !202
  br label %match.end442, !dbg !202

match.arm462:                                     ; preds = %match.arm443
  %payload466 = ashr i64 %call458, 8, !dbg !203
  %call467 = call i64 @is_secret_type(i64 %payload466), !dbg !203
  %cond468 = trunc i64 %call467 to i1, !dbg !203
  br i1 %cond468, label %then469, label %else470, !dbg !203

match.next465:                                    ; preds = %match.arm443
  %tag.val477 = call i64 @Option.None(), !dbg !205
  %match.cmp478 = icmp eq i64 %tag460, %tag.val477, !dbg !205
  br i1 %match.cmp478, label %match.arm476, label %match.end461, !dbg !205

then469:                                          ; preds = %match.arm462
  %self472 = load i64, ptr %self, align 8, !dbg !205
  %xm.ptr473 = inttoptr i64 %payload428 to ptr, !dbg !205
  %fget474 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr473), !dbg !205
  %call475 = call i64 @Checker.check_secret_method_call(i64 %self472, i64 %fget474, i64 %payload316, i64 %payload466), !dbg !205
  ret i64 %call475, !dbg !205

else470:                                          ; preds = %match.arm462
  br label %merge471, !dbg !205

merge471:                                         ; preds = %else470
  store i64 0, ptr %match.res459, align 8, !dbg !205
  br label %match.end461, !dbg !205

match.arm476:                                     ; preds = %match.next465
  %self479 = load i64, ptr %self, align 8, !dbg !206
  %xm.ptr480 = inttoptr i64 %self479 to ptr, !dbg !206
  %fget481 = call i64 @Checker.__field_get_types(ptr %xm.ptr480), !dbg !206
  %xm.ptr482 = inttoptr i64 %payload452 to ptr, !dbg !206
  %fget483 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr482), !dbg !206
  %call484 = call i64 @Map.get(i64 %fget481, i64 %fget483), !dbg !206
  %type_lookup = alloca i64, align 8, !dbg !206
  store i64 %call484, ptr %type_lookup, align 8, !dbg !206
    #dbg_declare(ptr %type_lookup, !118, !DIExpression(), !207)
  %match.res485 = alloca i64, align 8, !dbg !206
  store i64 0, ptr %match.res485, align 8, !dbg !206
  %tag486 = and i64 %call484, 255, !dbg !206
  %tag.val489 = call i64 @Option.Some(), !dbg !206
  %match.cmp490 = icmp eq i64 %tag486, %tag.val489, !dbg !206
  br i1 %match.cmp490, label %match.arm488, label %match.next491, !dbg !206

match.end487:                                     ; preds = %match.arm505, %match.next491, %merge500
  %match.val508 = load i64, ptr %match.res485, align 8, !dbg !202
  store i64 %match.val508, ptr %match.res459, align 8, !dbg !202
  br label %match.end461, !dbg !202

match.arm488:                                     ; preds = %match.arm476
  %payload492 = ashr i64 %call484, 8, !dbg !206
  %self493 = load i64, ptr %self, align 8, !dbg !206
  %xm.ptr494 = inttoptr i64 %payload452 to ptr, !dbg !206
  %fget495 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr494), !dbg !206
  %call496 = call i64 @Checker.is_secret_type_name(i64 %self493, i64 %fget495), !dbg !206
  %cond497 = trunc i64 %call496 to i1, !dbg !206
  br i1 %cond497, label %then498, label %else499, !dbg !206

match.next491:                                    ; preds = %match.arm476
  %tag.val506 = call i64 @Option.None(), !dbg !202
  %match.cmp507 = icmp eq i64 %tag486, %tag.val506, !dbg !202
  br i1 %match.cmp507, label %match.arm505, label %match.end487, !dbg !202

then498:                                          ; preds = %match.arm488
  %self501 = load i64, ptr %self, align 8, !dbg !202
  %xm.ptr502 = inttoptr i64 %payload428 to ptr, !dbg !202
  %fget503 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr502), !dbg !202
  %call504 = call i64 @Checker.check_secret_method_call(i64 %self501, i64 %fget503, i64 %payload316, i64 %payload492), !dbg !202
  ret i64 %call504, !dbg !202

else499:                                          ; preds = %match.arm488
  br label %merge500, !dbg !202

merge500:                                         ; preds = %else499
  store i64 0, ptr %match.res485, align 8, !dbg !202
  br label %match.end487, !dbg !202

match.arm505:                                     ; preds = %match.next491
  br label %match.end487, !dbg !202

match.arm510:                                     ; preds = %match.next449
  br label %match.end442, !dbg !202

match.arm513:                                     ; preds = %match.next425
  %subj.ptr2520 = inttoptr i64 %fget406 to ptr, !dbg !201
  %pay.ptr521 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2520, i32 0, i32 1, !dbg !201
  %payload522 = load i64, ptr %pay.ptr521, align 8, !dbg !201
  %self523 = load i64, ptr %self, align 8, !dbg !208
  %xm.ptr524 = inttoptr i64 %self523 to ptr, !dbg !208
  %fget525 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr524), !dbg !208
  %xm.ptr526 = inttoptr i64 %payload522 to ptr, !dbg !208
  %fget527 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr526), !dbg !208
  %call528 = call i64 @Map.get(i64 %fget525, i64 %fget527), !dbg !208
  %found = alloca i64, align 8, !dbg !208
  store i64 %call528, ptr %found, align 8, !dbg !208
    #dbg_declare(ptr %found, !119, !DIExpression(), !209)
  %match.res529 = alloca i64, align 8, !dbg !208
  store i64 0, ptr %match.res529, align 8, !dbg !208
  %tag530 = and i64 %call528, 255, !dbg !208
  %tag.val533 = call i64 @Option.Some(), !dbg !208
  %match.cmp534 = icmp eq i64 %tag530, %tag.val533, !dbg !208
  br i1 %match.cmp534, label %match.arm532, label %match.next535, !dbg !208

match.next519:                                    ; preds = %match.next425
  br label %match.arm648, !dbg !210

match.end531:                                     ; preds = %match.next535
  %match.val647 = load i64, ptr %match.res529, align 8, !dbg !210
  store i64 %match.val647, ptr %match.res407, align 8, !dbg !210
  br label %match.end418, !dbg !210

match.arm532:                                     ; preds = %match.arm513
  %payload536 = ashr i64 %call528, 8, !dbg !208
  %call537 = call i64 @CallExpr.__field_get_type_args(i64 %payload316), !dbg !211
  %ta_list = alloca i64, align 8, !dbg !211
  store i64 %call537, ptr %ta_list, align 8, !dbg !211
    #dbg_declare(ptr %ta_list, !120, !DIExpression(), !212)
  %call538 = call i64 @List.len(i64 %call537), !dbg !213
  %ta_count = alloca i64, align 8, !dbg !213
  store i64 %call538, ptr %ta_count, align 8, !dbg !213
    #dbg_declare(ptr %ta_count, !121, !DIExpression(), !214)
  %tai = alloca i64, align 8, !dbg !215
  store i64 0, ptr %tai, align 8, !dbg !215
    #dbg_declare(ptr %tai, !122, !DIExpression(), !216)
  br label %while.cond, !dbg !217

match.next535:                                    ; preds = %match.arm513
  %tag.val644 = call i64 @Option.None(), !dbg !218
  %match.cmp645 = icmp eq i64 %tag530, %tag.val644, !dbg !218
  br i1 %match.cmp645, label %match.arm643, label %match.end531, !dbg !218

while.cond:                                       ; preds = %merge549, %match.arm532
  %tai539 = load i64, ptr %tai, align 8, !dbg !217
  %lt540 = icmp slt i64 %tai539, %call538, !dbg !217
  %lt.i64 = zext i1 %lt540 to i64, !dbg !217
  %cond541 = trunc i64 %lt.i64 to i1, !dbg !217
  br i1 %cond541, label %while.body, label %while.end, !dbg !217

while.body:                                       ; preds = %while.cond
  %tai542 = load i64, ptr %tai, align 8, !dbg !219
  %idx = call i64 @List.__index(i64 %call537, i64 %tai542), !dbg !219
  %ta = alloca i64, align 8, !dbg !219
  store i64 %idx, ptr %ta, align 8, !dbg !219
    #dbg_declare(ptr %ta, !123, !DIExpression(), !220)
  %self543 = load i64, ptr %self, align 8, !dbg !221
  %call544 = call i64 @Checker.resolve_type_arg_name(i64 %self543, i64 %idx), !dbg !221
  %concrete = alloca i64, align 8, !dbg !221
  store i64 %call544, ptr %concrete, align 8, !dbg !221
    #dbg_declare(ptr %concrete, !124, !DIExpression(), !222)
  %streq545 = call i64 @str_eq(i64 %call544, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !221
  %strne.cmp = icmp eq i64 %streq545, 0, !dbg !221
  %strne = zext i1 %strne.cmp to i64, !dbg !221
  %cond546 = trunc i64 %strne to i1, !dbg !221
  br i1 %cond546, label %then547, label %else548, !dbg !221

while.end:                                        ; preds = %while.cond
  %call559 = call i64 @FuncTypeInfo.__field_get_effects(i64 %payload536), !dbg !223
  %callee_effects = alloca i64, align 8, !dbg !223
  store i64 %call559, ptr %callee_effects, align 8, !dbg !223
    #dbg_declare(ptr %callee_effects, !125, !DIExpression(), !224)
  %call560 = call i64 @List.len(i64 %call559), !dbg !225
  %callee_eff_count = alloca i64, align 8, !dbg !225
  store i64 %call560, ptr %callee_eff_count, align 8, !dbg !225
    #dbg_declare(ptr %callee_eff_count, !126, !DIExpression(), !226)
  %ei = alloca i64, align 8, !dbg !227
  store i64 0, ptr %ei, align 8, !dbg !227
    #dbg_declare(ptr %ei, !127, !DIExpression(), !228)
  br label %while.cond561, !dbg !229

then547:                                          ; preds = %while.body
  %self550 = load i64, ptr %self, align 8, !dbg !221
  %xm.ptr551 = inttoptr i64 %payload522 to ptr, !dbg !221
  %fget552 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr551), !dbg !221
  %tai553 = load i64, ptr %tai, align 8, !dbg !221
  %xm.ptr554 = inttoptr i64 %payload316 to ptr, !dbg !221
  %fget555 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr554), !dbg !221
  %call556 = call i64 @Checker.check_call_bounds(i64 %self550, i64 %fget552, i64 %tai553, i64 %call544, i64 %fget555), !dbg !221
  br label %merge549, !dbg !221

else548:                                          ; preds = %while.body
  br label %merge549, !dbg !221

merge549:                                         ; preds = %else548, %then547
  %ifval557 = phi i64 [ %call556, %then547 ], [ 0, %else548 ], !dbg !221
  %tai558 = load i64, ptr %tai, align 8, !dbg !230
  %add = add i64 %tai558, 1, !dbg !230
  store i64 %add, ptr %tai, align 8, !dbg !230
  br label %while.cond, !dbg !230

while.cond561:                                    ; preds = %merge577, %while.end
  %ei564 = load i64, ptr %ei, align 8, !dbg !229
  %lt565 = icmp slt i64 %ei564, %call560, !dbg !229
  %lt.i64566 = zext i1 %lt565 to i64, !dbg !229
  %cond567 = trunc i64 %lt.i64566 to i1, !dbg !229
  br i1 %cond567, label %while.body562, label %while.end563, !dbg !229

while.body562:                                    ; preds = %while.cond561
  %ei568 = load i64, ptr %ei, align 8, !dbg !231
  %idx569 = call i64 @List.__index(i64 %call559, i64 %ei568), !dbg !231
  %eff = alloca i64, align 8, !dbg !231
  store i64 %idx569, ptr %eff, align 8, !dbg !231
    #dbg_declare(ptr %eff, !128, !DIExpression(), !232)
  %self570 = load i64, ptr %self, align 8, !dbg !231
  %call571 = call i64 @Checker.current_fn_has_effect(i64 %self570, i64 %idx569), !dbg !231
  %eq572 = icmp eq i64 %call571, 0, !dbg !231
  %eq.i64573 = zext i1 %eq572 to i64, !dbg !231
  %cond574 = trunc i64 %eq.i64573 to i1, !dbg !231
  br i1 %cond574, label %then575, label %else576, !dbg !231

while.end563:                                     ; preds = %while.cond561
  %self590 = load i64, ptr %self, align 8, !dbg !233
  %xm.ptr591 = inttoptr i64 %payload522 to ptr, !dbg !233
  %fget592 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr591), !dbg !233
  %call593 = call i64 @Checker.is_deprecated(i64 %self590, i64 %fget592), !dbg !233
  %cond594 = trunc i64 %call593 to i1, !dbg !233
  br i1 %cond594, label %then595, label %else596, !dbg !233

then575:                                          ; preds = %while.body562
  %self578 = load i64, ptr %self, align 8, !dbg !231
  %xm.ptr579 = inttoptr i64 %payload316 to ptr, !dbg !231
  %fget580 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr579), !dbg !231
  %xm.ptr581 = inttoptr i64 %payload522 to ptr, !dbg !231
  %fget582 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr581), !dbg !231
  %a.ptr583 = inttoptr i64 %self578 to ptr, !dbg !231
  %a.ptr584 = inttoptr i64 %fget580 to ptr, !dbg !231
  %a.ptr585 = inttoptr i64 %fget582 to ptr, !dbg !231
  %a.ptr586 = inttoptr i64 %idx569 to ptr, !dbg !231
  call void @Checker.emit_effect_error(ptr %a.ptr583, ptr %a.ptr584, ptr %a.ptr585, ptr %a.ptr586), !dbg !231
  br label %merge577, !dbg !231

else576:                                          ; preds = %while.body562
  br label %merge577, !dbg !231

merge577:                                         ; preds = %else576, %then575
  %ifval587 = phi i64 [ 0, %then575 ], [ 0, %else576 ], !dbg !231
  %ei588 = load i64, ptr %ei, align 8, !dbg !233
  %add589 = add i64 %ei588, 1, !dbg !233
  store i64 %add589, ptr %ei, align 8, !dbg !233
  br label %while.cond561, !dbg !233

then595:                                          ; preds = %while.end563
  %self598 = load i64, ptr %self, align 8, !dbg !233
  %xm.ptr599 = inttoptr i64 %payload316 to ptr, !dbg !233
  %fget600 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr599), !dbg !233
  %field601 = call i64 @IdentExpr.__field_get_name(i64 %payload522), !dbg !233
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %field601), !dbg !233
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !233
  %concat602 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !233
  %concat.i64603 = ptrtoint ptr %concat602 to i64, !dbg !233
  %call604 = call i64 @Checker.warning(i64 %self598, i64 %fget600, i64 %concat.i64603), !dbg !233
  br label %merge597, !dbg !233

else596:                                          ; preds = %while.end563
  br label %merge597, !dbg !233

merge597:                                         ; preds = %else596, %then595
  %ifval605 = phi i64 [ %call604, %then595 ], [ 0, %else596 ], !dbg !233
  %self606 = load i64, ptr %self, align 8, !dbg !234
  %xm.ptr607 = inttoptr i64 %self606 to ptr, !dbg !234
  %fget608 = call i64 @Checker.__field_get_foreign_fns(ptr %xm.ptr607), !dbg !234
  %xm.ptr609 = inttoptr i64 %payload522 to ptr, !dbg !234
  %fget610 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr609), !dbg !234
  %call611 = call i64 @Map.get(i64 %fget608, i64 %fget610), !dbg !234
  %is_foreign = alloca i64, align 8, !dbg !234
  store i64 %call611, ptr %is_foreign, align 8, !dbg !234
    #dbg_declare(ptr %is_foreign, !129, !DIExpression(), !235)
  %match.res612 = alloca i64, align 8, !dbg !234
  store i64 0, ptr %match.res612, align 8, !dbg !234
  %tag613 = and i64 %call611, 255, !dbg !234
  %tag.val616 = call i64 @Option.Some(), !dbg !234
  %match.cmp617 = icmp eq i64 %tag613, %tag.val616, !dbg !234
  br i1 %match.cmp617, label %match.arm615, label %match.next618, !dbg !234

match.end614:                                     ; preds = %match.arm638, %match.next618, %merge628
  %match.val641 = load i64, ptr %match.res612, align 8, !dbg !234
  %call642 = call i64 @FuncTypeInfo.__field_get_ret(i64 %payload536), !dbg !218
  ret i64 %call642, !dbg !218

match.arm615:                                     ; preds = %merge597
  %payload619 = ashr i64 %call611, 8, !dbg !234
  %self620 = load i64, ptr %self, align 8, !dbg !234
  %xm.ptr621 = inttoptr i64 %self620 to ptr, !dbg !234
  %fget622 = call i64 @Checker.__field_get_in_unsafe_depth(ptr %xm.ptr621), !dbg !234
  %eq623 = icmp eq i64 %fget622, 0, !dbg !234
  %eq.i64624 = zext i1 %eq623 to i64, !dbg !234
  %cond625 = trunc i64 %eq.i64624 to i1, !dbg !234
  br i1 %cond625, label %then626, label %else627, !dbg !234

match.next618:                                    ; preds = %merge597
  %tag.val639 = call i64 @Option.None(), !dbg !234
  %match.cmp640 = icmp eq i64 %tag613, %tag.val639, !dbg !234
  br i1 %match.cmp640, label %match.arm638, label %match.end614, !dbg !234

then626:                                          ; preds = %match.arm615
  %self629 = load i64, ptr %self, align 8, !dbg !234
  %xm.ptr630 = inttoptr i64 %payload316 to ptr, !dbg !234
  %fget631 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr630), !dbg !234
  %xm.ptr632 = inttoptr i64 %payload522 to ptr, !dbg !234
  %fget633 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr632), !dbg !234
  %a.ptr634 = inttoptr i64 %self629 to ptr, !dbg !234
  %a.ptr635 = inttoptr i64 %fget631 to ptr, !dbg !234
  %a.ptr636 = inttoptr i64 %fget633 to ptr, !dbg !234
  call void @Checker.emit_ffi_unsafe_error(ptr %a.ptr634, ptr %a.ptr635, ptr %a.ptr636), !dbg !234
  br label %merge628, !dbg !234

else627:                                          ; preds = %match.arm615
  br label %merge628, !dbg !234

merge628:                                         ; preds = %else627, %then626
  %ifval637 = phi i64 [ 0, %then626 ], [ 0, %else627 ], !dbg !234
  store i64 %ifval637, ptr %match.res612, align 8, !dbg !234
  br label %match.end614, !dbg !234

match.arm638:                                     ; preds = %match.next618
  br label %match.end614, !dbg !234

match.arm643:                                     ; preds = %match.next535
  %call646 = call i64 @mk_void(), !dbg !210
  ret i64 %call646, !dbg !210

match.arm648:                                     ; preds = %match.next519
  %call649 = call i64 @mk_void(), !dbg !196
  ret i64 %call649, !dbg !196

match.arm651:                                     ; preds = %match.next313
  %subj.ptr2658 = inttoptr i64 %v.i64 to ptr, !dbg !196
  %pay.ptr659 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2658, i32 0, i32 1, !dbg !196
  %payload660 = load i64, ptr %pay.ptr659, align 8, !dbg !196
  %self661 = load i64, ptr %self, align 8, !dbg !236
  %xm.ptr662 = inttoptr i64 %payload660 to ptr, !dbg !236
  %fget663 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr662), !dbg !236
  %a.ptr664 = inttoptr i64 %self661 to ptr, !dbg !236
  %a.ptr665 = inttoptr i64 %fget663 to ptr, !dbg !236
  %call666 = call ptr @Checker.check_expr(ptr %a.ptr664, ptr %a.ptr665), !dbg !236
  %r.nat667 = ptrtoint ptr %call666 to i64, !dbg !236
  %xt668 = alloca i64, align 8, !dbg !236
  store i64 %r.nat667, ptr %xt668, align 8, !dbg !236
    #dbg_declare(ptr %xt668, !130, !DIExpression(), !237)
  %call669 = call i64 @mk_void(), !dbg !238
  ret i64 %call669, !dbg !238

match.next657:                                    ; preds = %match.next313
  %ctor.ptr671 = call ptr @Expr.Index(), !dbg !238
  %ctag.ptr672 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr671, i32 0, i32 0, !dbg !238
  %ctag.i8673 = load i8, ptr %ctag.ptr672, align 1, !dbg !238
  %ctag674 = zext i8 %ctag.i8673 to i64, !dbg !238
  %match.cmp675 = icmp eq i64 %tag, %ctag674, !dbg !238
  br i1 %match.cmp675, label %match.arm670, label %match.next676, !dbg !238

match.arm670:                                     ; preds = %match.next657
  %subj.ptr2677 = inttoptr i64 %v.i64 to ptr, !dbg !238
  %pay.ptr678 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2677, i32 0, i32 1, !dbg !238
  %payload679 = load i64, ptr %pay.ptr678, align 8, !dbg !238
  %self680 = load i64, ptr %self, align 8, !dbg !239
  %xm.ptr681 = inttoptr i64 %payload679 to ptr, !dbg !239
  %fget682 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr681), !dbg !239
  %a.ptr683 = inttoptr i64 %self680 to ptr, !dbg !239
  %a.ptr684 = inttoptr i64 %fget682 to ptr, !dbg !239
  %call685 = call ptr @Checker.check_expr(ptr %a.ptr683, ptr %a.ptr684), !dbg !239
  %r.nat686 = ptrtoint ptr %call685 to i64, !dbg !239
  %base_type = alloca i64, align 8, !dbg !239
  store i64 %r.nat686, ptr %base_type, align 8, !dbg !239
    #dbg_declare(ptr %base_type, !131, !DIExpression(), !240)
  %self687 = load i64, ptr %self, align 8, !dbg !241
  %xm.ptr688 = inttoptr i64 %payload679 to ptr, !dbg !241
  %fget689 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr688), !dbg !241
  %a.ptr690 = inttoptr i64 %self687 to ptr, !dbg !241
  %a.ptr691 = inttoptr i64 %fget689 to ptr, !dbg !241
  %call692 = call ptr @Checker.check_expr(ptr %a.ptr690, ptr %a.ptr691), !dbg !241
  %r.nat693 = ptrtoint ptr %call692 to i64, !dbg !241
  %index_type = alloca i64, align 8, !dbg !241
  store i64 %r.nat693, ptr %index_type, align 8, !dbg !241
    #dbg_declare(ptr %index_type, !132, !DIExpression(), !242)
  %self694 = load i64, ptr %self, align 8, !dbg !241
  %call695 = call i64 @Checker.check_index_bounds(i64 %self694, i64 %payload679, i64 %r.nat686, i64 %r.nat693), !dbg !241
  %self696 = load i64, ptr %self, align 8, !dbg !243
  %call697 = call i64 @Checker.element_type(i64 %self696, i64 %r.nat686), !dbg !243
  ret i64 %call697, !dbg !243

match.next676:                                    ; preds = %match.next657
  %ctor.ptr699 = call ptr @Expr.Slice(), !dbg !243
  %ctag.ptr700 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr699, i32 0, i32 0, !dbg !243
  %ctag.i8701 = load i8, ptr %ctag.ptr700, align 1, !dbg !243
  %ctag702 = zext i8 %ctag.i8701 to i64, !dbg !243
  %match.cmp703 = icmp eq i64 %tag, %ctag702, !dbg !243
  br i1 %match.cmp703, label %match.arm698, label %match.next704, !dbg !243

match.arm698:                                     ; preds = %match.next676
  %subj.ptr2705 = inttoptr i64 %v.i64 to ptr, !dbg !243
  %pay.ptr706 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2705, i32 0, i32 1, !dbg !243
  %payload707 = load i64, ptr %pay.ptr706, align 8, !dbg !243
  %self708 = load i64, ptr %self, align 8, !dbg !244
  %xm.ptr709 = inttoptr i64 %payload707 to ptr, !dbg !244
  %fget710 = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr709), !dbg !244
  %a.ptr711 = inttoptr i64 %self708 to ptr, !dbg !244
  %a.ptr712 = inttoptr i64 %fget710 to ptr, !dbg !244
  %call713 = call ptr @Checker.check_expr(ptr %a.ptr711, ptr %a.ptr712), !dbg !244
  %r.nat714 = ptrtoint ptr %call713 to i64, !dbg !244
  %base_type715 = alloca i64, align 8, !dbg !244
  store i64 %r.nat714, ptr %base_type715, align 8, !dbg !244
    #dbg_declare(ptr %base_type715, !133, !DIExpression(), !245)
  %low_type = alloca i64, align 8, !dbg !246
  %call716 = call i64 @mk_void(), !dbg !246
  store i64 %call716, ptr %low_type, align 8, !dbg !246
    #dbg_declare(ptr %low_type, !134, !DIExpression(), !247)
  %high_type = alloca i64, align 8, !dbg !248
  %call717 = call i64 @mk_void(), !dbg !248
  store i64 %call717, ptr %high_type, align 8, !dbg !248
    #dbg_declare(ptr %high_type, !135, !DIExpression(), !249)
  %xm.ptr718 = inttoptr i64 %payload707 to ptr, !dbg !248
  %fget719 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr718), !dbg !248
  %match.res720 = alloca i64, align 8, !dbg !248
  store i64 0, ptr %match.res720, align 8, !dbg !248
  %tag721 = and i64 %fget719, 255, !dbg !248
  %tag.val724 = call i64 @Option.Some(), !dbg !248
  %match.cmp725 = icmp eq i64 %tag721, %tag.val724, !dbg !248
  br i1 %match.cmp725, label %match.arm723, label %match.next726, !dbg !248

match.next704:                                    ; preds = %match.next676
  %ctor.ptr761 = call ptr @Expr.Propagate(), !dbg !250
  %ctag.ptr762 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr761, i32 0, i32 0, !dbg !250
  %ctag.i8763 = load i8, ptr %ctag.ptr762, align 1, !dbg !250
  %ctag764 = zext i8 %ctag.i8763 to i64, !dbg !250
  %match.cmp765 = icmp eq i64 %tag, %ctag764, !dbg !250
  br i1 %match.cmp765, label %match.arm760, label %match.next766, !dbg !250

match.end722:                                     ; preds = %match.arm733, %match.next726, %match.arm723
  %match.val736 = load i64, ptr %match.res720, align 8, !dbg !251
  %xm.ptr737 = inttoptr i64 %payload707 to ptr, !dbg !251
  %fget738 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr737), !dbg !251
  %match.res739 = alloca i64, align 8, !dbg !251
  store i64 0, ptr %match.res739, align 8, !dbg !251
  %tag740 = and i64 %fget738, 255, !dbg !251
  %tag.val743 = call i64 @Option.Some(), !dbg !251
  %match.cmp744 = icmp eq i64 %tag740, %tag.val743, !dbg !251
  br i1 %match.cmp744, label %match.arm742, label %match.next745, !dbg !251

match.arm723:                                     ; preds = %match.arm698
  %payload727 = ashr i64 %fget719, 8, !dbg !248
  %self728 = load i64, ptr %self, align 8, !dbg !251
  %a.ptr729 = inttoptr i64 %self728 to ptr, !dbg !251
  %a.ptr730 = inttoptr i64 %payload727 to ptr, !dbg !251
  %call731 = call ptr @Checker.check_expr(ptr %a.ptr729, ptr %a.ptr730), !dbg !251
  %r.nat732 = ptrtoint ptr %call731 to i64, !dbg !251
  store i64 %r.nat732, ptr %low_type, align 8, !dbg !251
  store i64 %r.nat732, ptr %match.res720, align 8, !dbg !251
  br label %match.end722, !dbg !251

match.next726:                                    ; preds = %match.arm698
  %tag.val734 = call i64 @Option.None(), !dbg !251
  %match.cmp735 = icmp eq i64 %tag721, %tag.val734, !dbg !251
  br i1 %match.cmp735, label %match.arm733, label %match.end722, !dbg !251

match.arm733:                                     ; preds = %match.next726
  br label %match.end722, !dbg !251

match.end741:                                     ; preds = %match.arm752, %match.next745, %match.arm742
  %match.val755 = load i64, ptr %match.res739, align 8, !dbg !252
  %self756 = load i64, ptr %self, align 8, !dbg !252
  %low_type757 = load i64, ptr %low_type, align 8, !dbg !252
  %high_type758 = load i64, ptr %high_type, align 8, !dbg !252
  %call759 = call i64 @Checker.check_slice_bounds(i64 %self756, i64 %payload707, i64 %r.nat714, i64 %low_type757, i64 %high_type758), !dbg !252
  ret i64 %r.nat714, !dbg !250

match.arm742:                                     ; preds = %match.end722
  %payload746 = ashr i64 %fget738, 8, !dbg !251
  %self747 = load i64, ptr %self, align 8, !dbg !252
  %a.ptr748 = inttoptr i64 %self747 to ptr, !dbg !252
  %a.ptr749 = inttoptr i64 %payload746 to ptr, !dbg !252
  %call750 = call ptr @Checker.check_expr(ptr %a.ptr748, ptr %a.ptr749), !dbg !252
  %r.nat751 = ptrtoint ptr %call750 to i64, !dbg !252
  store i64 %r.nat751, ptr %high_type, align 8, !dbg !252
  store i64 %r.nat751, ptr %match.res739, align 8, !dbg !252
  br label %match.end741, !dbg !252

match.next745:                                    ; preds = %match.end722
  %tag.val753 = call i64 @Option.None(), !dbg !252
  %match.cmp754 = icmp eq i64 %tag740, %tag.val753, !dbg !252
  br i1 %match.cmp754, label %match.arm752, label %match.end741, !dbg !252

match.arm752:                                     ; preds = %match.next745
  br label %match.end741, !dbg !252

match.arm760:                                     ; preds = %match.next704
  %subj.ptr2767 = inttoptr i64 %v.i64 to ptr, !dbg !250
  %pay.ptr768 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2767, i32 0, i32 1, !dbg !250
  %payload769 = load i64, ptr %pay.ptr768, align 8, !dbg !250
  %self770 = load i64, ptr %self, align 8, !dbg !250
  %xm.ptr771 = inttoptr i64 %payload769 to ptr, !dbg !250
  %fget772 = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr771), !dbg !250
  %a.ptr773 = inttoptr i64 %self770 to ptr, !dbg !250
  %a.ptr774 = inttoptr i64 %fget772 to ptr, !dbg !250
  %call775 = call ptr @Checker.check_expr(ptr %a.ptr773, ptr %a.ptr774), !dbg !250
  %r.nat776 = ptrtoint ptr %call775 to i64, !dbg !250
  %call777 = call i64 @mk_void(), !dbg !253
  ret i64 %call777, !dbg !253

match.next766:                                    ; preds = %match.next704
  %ctor.ptr779 = call ptr @Expr.Fallback(), !dbg !253
  %ctag.ptr780 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr779, i32 0, i32 0, !dbg !253
  %ctag.i8781 = load i8, ptr %ctag.ptr780, align 1, !dbg !253
  %ctag782 = zext i8 %ctag.i8781 to i64, !dbg !253
  %match.cmp783 = icmp eq i64 %tag, %ctag782, !dbg !253
  br i1 %match.cmp783, label %match.arm778, label %match.next784, !dbg !253

match.arm778:                                     ; preds = %match.next766
  %subj.ptr2785 = inttoptr i64 %v.i64 to ptr, !dbg !253
  %pay.ptr786 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2785, i32 0, i32 1, !dbg !253
  %payload787 = load i64, ptr %pay.ptr786, align 8, !dbg !253
  %self788 = load i64, ptr %self, align 8, !dbg !254
  %xm.ptr789 = inttoptr i64 %payload787 to ptr, !dbg !254
  %fget790 = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr789), !dbg !254
  %a.ptr791 = inttoptr i64 %self788 to ptr, !dbg !254
  %a.ptr792 = inttoptr i64 %fget790 to ptr, !dbg !254
  %call793 = call ptr @Checker.check_expr(ptr %a.ptr791, ptr %a.ptr792), !dbg !254
  %r.nat794 = ptrtoint ptr %call793 to i64, !dbg !254
  %left = alloca i64, align 8, !dbg !254
  store i64 %r.nat794, ptr %left, align 8, !dbg !254
    #dbg_declare(ptr %left, !136, !DIExpression(), !255)
  %self795 = load i64, ptr %self, align 8, !dbg !254
  %xm.ptr796 = inttoptr i64 %payload787 to ptr, !dbg !254
  %fget797 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr796), !dbg !254
  %a.ptr798 = inttoptr i64 %self795 to ptr, !dbg !254
  %a.ptr799 = inttoptr i64 %fget797 to ptr, !dbg !254
  %call800 = call ptr @Checker.check_expr(ptr %a.ptr798, ptr %a.ptr799), !dbg !254
  %r.nat801 = ptrtoint ptr %call800 to i64, !dbg !254
  ret i64 %r.nat794, !dbg !256

match.next784:                                    ; preds = %match.next766
  %ctor.ptr803 = call ptr @Expr.StructLiteral(), !dbg !256
  %ctag.ptr804 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr803, i32 0, i32 0, !dbg !256
  %ctag.i8805 = load i8, ptr %ctag.ptr804, align 1, !dbg !256
  %ctag806 = zext i8 %ctag.i8805 to i64, !dbg !256
  %match.cmp807 = icmp eq i64 %tag, %ctag806, !dbg !256
  br i1 %match.cmp807, label %match.arm802, label %match.next808, !dbg !256

match.arm802:                                     ; preds = %match.next784
  %subj.ptr2809 = inttoptr i64 %v.i64 to ptr, !dbg !256
  %pay.ptr810 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2809, i32 0, i32 1, !dbg !256
  %payload811 = load i64, ptr %pay.ptr810, align 8, !dbg !256
  %self812 = load i64, ptr %self, align 8, !dbg !257
  %xm.ptr813 = inttoptr i64 %self812 to ptr, !dbg !257
  %fget814 = call i64 @Checker.__field_get_types(ptr %xm.ptr813), !dbg !257
  %xm.ptr815 = inttoptr i64 %payload811 to ptr, !dbg !257
  %fget816 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr815), !dbg !257
  %call817 = call i64 @Map.get(i64 %fget814, i64 %fget816), !dbg !257
  %found818 = alloca i64, align 8, !dbg !257
  store i64 %call817, ptr %found818, align 8, !dbg !257
    #dbg_declare(ptr %found818, !137, !DIExpression(), !258)
  %match.res819 = alloca i64, align 8, !dbg !257
  store i64 0, ptr %match.res819, align 8, !dbg !257
  %tag820 = and i64 %call817, 255, !dbg !257
  %tag.val823 = call i64 @Option.Some(), !dbg !257
  %match.cmp824 = icmp eq i64 %tag820, %tag.val823, !dbg !257
  br i1 %match.cmp824, label %match.arm822, label %match.next825, !dbg !257

match.next808:                                    ; preds = %match.next784
  %ctor.ptr833 = call ptr @Expr.ArrayLiteral(), !dbg !259
  %ctag.ptr834 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr833, i32 0, i32 0, !dbg !259
  %ctag.i8835 = load i8, ptr %ctag.ptr834, align 1, !dbg !259
  %ctag836 = zext i8 %ctag.i8835 to i64, !dbg !259
  %match.cmp837 = icmp eq i64 %tag, %ctag836, !dbg !259
  br i1 %match.cmp837, label %match.arm832, label %match.next838, !dbg !259

match.end821:                                     ; preds = %match.next825
  %match.val831 = load i64, ptr %match.res819, align 8, !dbg !259
  store i64 %match.val831, ptr %match.res, align 8, !dbg !259
  br label %match.end, !dbg !259

match.arm822:                                     ; preds = %match.arm802
  %payload826 = ashr i64 %call817, 8, !dbg !257
  ret i64 %payload826, !dbg !260

match.next825:                                    ; preds = %match.arm802
  %tag.val828 = call i64 @Option.None(), !dbg !260
  %match.cmp829 = icmp eq i64 %tag820, %tag.val828, !dbg !260
  br i1 %match.cmp829, label %match.arm827, label %match.end821, !dbg !260

match.arm827:                                     ; preds = %match.next825
  %call830 = call i64 @mk_error(), !dbg !259
  ret i64 %call830, !dbg !259

match.arm832:                                     ; preds = %match.next808
  %subj.ptr2839 = inttoptr i64 %v.i64 to ptr, !dbg !259
  %pay.ptr840 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2839, i32 0, i32 1, !dbg !259
  %payload841 = load i64, ptr %pay.ptr840, align 8, !dbg !259
  %call842 = call i64 @mk_void(), !dbg !261
  ret i64 %call842, !dbg !261

match.next838:                                    ; preds = %match.next808
  %ctor.ptr844 = call ptr @Expr.If(), !dbg !261
  %ctag.ptr845 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr844, i32 0, i32 0, !dbg !261
  %ctag.i8846 = load i8, ptr %ctag.ptr845, align 1, !dbg !261
  %ctag847 = zext i8 %ctag.i8846 to i64, !dbg !261
  %match.cmp848 = icmp eq i64 %tag, %ctag847, !dbg !261
  br i1 %match.cmp848, label %match.arm843, label %match.next849, !dbg !261

match.arm843:                                     ; preds = %match.next838
  %subj.ptr2850 = inttoptr i64 %v.i64 to ptr, !dbg !261
  %pay.ptr851 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2850, i32 0, i32 1, !dbg !261
  %payload852 = load i64, ptr %pay.ptr851, align 8, !dbg !261
  %self853 = load i64, ptr %self, align 8, !dbg !261
  %xm.ptr854 = inttoptr i64 %self853 to ptr, !dbg !261
  %fget855 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr854), !dbg !261
  %and.l856 = trunc i64 %fget855 to i1, !dbg !261
  br i1 %and.l856, label %and.rhs857, label %and.merge858, !dbg !261

match.next849:                                    ; preds = %match.next838
  %ctor.ptr922 = call ptr @Expr.Match(), !dbg !262
  %ctag.ptr923 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr922, i32 0, i32 0, !dbg !262
  %ctag.i8924 = load i8, ptr %ctag.ptr923, align 1, !dbg !262
  %ctag925 = zext i8 %ctag.i8924 to i64, !dbg !262
  %match.cmp926 = icmp eq i64 %tag, %ctag925, !dbg !262
  br i1 %match.cmp926, label %match.arm921, label %match.next927, !dbg !262

and.rhs857:                                       ; preds = %match.arm843
  %self859 = load i64, ptr %self, align 8, !dbg !261
  %xm.ptr860 = inttoptr i64 %self859 to ptr, !dbg !261
  %fget861 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr860), !dbg !261
  %eq862 = icmp eq i64 %fget861, 0, !dbg !261
  %eq.i64863 = zext i1 %eq862 to i64, !dbg !261
  %and.r864 = trunc i64 %eq.i64863 to i1, !dbg !261
  br label %and.merge858, !dbg !261

and.merge858:                                     ; preds = %and.rhs857, %match.arm843
  %and865 = phi i64 [ 0, %match.arm843 ], [ %eq.i64863, %and.rhs857 ], !dbg !261
  %cond866 = trunc i64 %and865 to i1, !dbg !261
  br i1 %cond866, label %then867, label %else868, !dbg !261

then867:                                          ; preds = %and.merge858
  %self870 = load i64, ptr %self, align 8, !dbg !261
  %xm.ptr871 = inttoptr i64 %payload852 to ptr, !dbg !261
  %fget872 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr871), !dbg !261
  %call873 = call i64 @Checker.error(i64 %self870, i64 %fget872, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !261
  br label %merge869, !dbg !261

else868:                                          ; preds = %and.merge858
  br label %merge869, !dbg !261

merge869:                                         ; preds = %else868, %then867
  %ifval874 = phi i64 [ %call873, %then867 ], [ 0, %else868 ], !dbg !261
  %self875 = load i64, ptr %self, align 8, !dbg !263
  %xm.ptr876 = inttoptr i64 %payload852 to ptr, !dbg !263
  %fget877 = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr876), !dbg !263
  %a.ptr878 = inttoptr i64 %self875 to ptr, !dbg !263
  %a.ptr879 = inttoptr i64 %fget877 to ptr, !dbg !263
  %call880 = call ptr @Checker.check_expr(ptr %a.ptr878, ptr %a.ptr879), !dbg !263
  %r.nat881 = ptrtoint ptr %call880 to i64, !dbg !263
  %cond_type = alloca i64, align 8, !dbg !263
  store i64 %r.nat881, ptr %cond_type, align 8, !dbg !263
    #dbg_declare(ptr %cond_type, !138, !DIExpression(), !264)
  %call882 = call i64 @mk_bool(), !dbg !265
  %bool_t883 = alloca i64, align 8, !dbg !265
  store i64 %call882, ptr %bool_t883, align 8, !dbg !265
    #dbg_declare(ptr %bool_t883, !139, !DIExpression(), !266)
  %call884 = call i64 @compatible(i64 %r.nat881, i64 %call882), !dbg !265
  %not.cmp885 = icmp eq i64 %call884, 0, !dbg !265
  %not886 = zext i1 %not.cmp885 to i64, !dbg !265
  %cond887 = trunc i64 %not886 to i1, !dbg !265
  br i1 %cond887, label %then888, label %else889, !dbg !265

then888:                                          ; preds = %merge869
  %self891 = load i64, ptr %self, align 8, !dbg !265
  %xm.ptr892 = inttoptr i64 %payload852 to ptr, !dbg !265
  %fget893 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr892), !dbg !265
  %call894 = call i64 @Checker.error(i64 %self891, i64 %fget893, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !265
  br label %merge890, !dbg !265

else889:                                          ; preds = %merge869
  br label %merge890, !dbg !265

merge890:                                         ; preds = %else889, %then888
  %ifval895 = phi i64 [ %call894, %then888 ], [ 0, %else889 ], !dbg !265
  %self896 = load i64, ptr %self, align 8, !dbg !265
  %xm.ptr897 = inttoptr i64 %payload852 to ptr, !dbg !265
  %fget898 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr897), !dbg !265
  %a.ptr899 = inttoptr i64 %self896 to ptr, !dbg !265
  %a.ptr900 = inttoptr i64 %fget898 to ptr, !dbg !265
  call void @Checker.check_expr_block(ptr %a.ptr899, ptr %a.ptr900), !dbg !265
  %xm.ptr901 = inttoptr i64 %payload852 to ptr, !dbg !265
  %fget902 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr901), !dbg !265
  %match.res903 = alloca i64, align 8, !dbg !265
  store i64 0, ptr %match.res903, align 8, !dbg !265
  %tag904 = and i64 %fget902, 255, !dbg !265
  %tag.val907 = call i64 @Option.Some(), !dbg !265
  %match.cmp908 = icmp eq i64 %tag904, %tag.val907, !dbg !265
  br i1 %match.cmp908, label %match.arm906, label %match.next909, !dbg !265

match.end905:                                     ; preds = %match.arm916, %match.next909, %match.arm906
  %match.val919 = load i64, ptr %match.res903, align 8, !dbg !265
  %call920 = call i64 @mk_void(), !dbg !262
  ret i64 %call920, !dbg !262

match.arm906:                                     ; preds = %merge890
  %payload910 = ashr i64 %fget902, 8, !dbg !265
  %self911 = load i64, ptr %self, align 8, !dbg !265
  %a.ptr912 = inttoptr i64 %self911 to ptr, !dbg !265
  %a.ptr913 = inttoptr i64 %payload910 to ptr, !dbg !265
  %call914 = call ptr @Checker.check_expr(ptr %a.ptr912, ptr %a.ptr913), !dbg !265
  %r.nat915 = ptrtoint ptr %call914 to i64, !dbg !265
  store i64 %r.nat915, ptr %match.res903, align 8, !dbg !265
  br label %match.end905, !dbg !265

match.next909:                                    ; preds = %merge890
  %tag.val917 = call i64 @Option.None(), !dbg !265
  %match.cmp918 = icmp eq i64 %tag904, %tag.val917, !dbg !265
  br i1 %match.cmp918, label %match.arm916, label %match.end905, !dbg !265

match.arm916:                                     ; preds = %match.next909
  br label %match.end905, !dbg !265

match.arm921:                                     ; preds = %match.next849
  %subj.ptr2928 = inttoptr i64 %v.i64 to ptr, !dbg !262
  %pay.ptr929 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2928, i32 0, i32 1, !dbg !262
  %payload930 = load i64, ptr %pay.ptr929, align 8, !dbg !262
  %self931 = load i64, ptr %self, align 8, !dbg !262
  %xm.ptr932 = inttoptr i64 %self931 to ptr, !dbg !262
  %fget933 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr932), !dbg !262
  %and.l934 = trunc i64 %fget933 to i1, !dbg !262
  br i1 %and.l934, label %and.rhs935, label %and.merge936, !dbg !262

match.next927:                                    ; preds = %match.next849
  %ctor.ptr1126 = call ptr @Expr.Block(), !dbg !267
  %ctag.ptr1127 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1126, i32 0, i32 0, !dbg !267
  %ctag.i81128 = load i8, ptr %ctag.ptr1127, align 1, !dbg !267
  %ctag1129 = zext i8 %ctag.i81128 to i64, !dbg !267
  %match.cmp1130 = icmp eq i64 %tag, %ctag1129, !dbg !267
  br i1 %match.cmp1130, label %match.arm1125, label %match.next1131, !dbg !267

and.rhs935:                                       ; preds = %match.arm921
  %self937 = load i64, ptr %self, align 8, !dbg !262
  %xm.ptr938 = inttoptr i64 %self937 to ptr, !dbg !262
  %fget939 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr938), !dbg !262
  %eq940 = icmp eq i64 %fget939, 0, !dbg !262
  %eq.i64941 = zext i1 %eq940 to i64, !dbg !262
  %and.r942 = trunc i64 %eq.i64941 to i1, !dbg !262
  br label %and.merge936, !dbg !262

and.merge936:                                     ; preds = %and.rhs935, %match.arm921
  %and943 = phi i64 [ 0, %match.arm921 ], [ %eq.i64941, %and.rhs935 ], !dbg !262
  %cond944 = trunc i64 %and943 to i1, !dbg !262
  br i1 %cond944, label %then945, label %else946, !dbg !262

then945:                                          ; preds = %and.merge936
  %self948 = load i64, ptr %self, align 8, !dbg !262
  %xm.ptr949 = inttoptr i64 %payload930 to ptr, !dbg !262
  %fget950 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr949), !dbg !262
  %call951 = call i64 @Checker.error(i64 %self948, i64 %fget950, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !262
  br label %merge947, !dbg !262

else946:                                          ; preds = %and.merge936
  br label %merge947, !dbg !262

merge947:                                         ; preds = %else946, %then945
  %ifval952 = phi i64 [ %call951, %then945 ], [ 0, %else946 ], !dbg !262
  %self953 = load i64, ptr %self, align 8, !dbg !268
  %xm.ptr954 = inttoptr i64 %payload930 to ptr, !dbg !268
  %fget955 = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr954), !dbg !268
  %a.ptr956 = inttoptr i64 %self953 to ptr, !dbg !268
  %a.ptr957 = inttoptr i64 %fget955 to ptr, !dbg !268
  %call958 = call ptr @Checker.check_expr(ptr %a.ptr956, ptr %a.ptr957), !dbg !268
  %r.nat959 = ptrtoint ptr %call958 to i64, !dbg !268
  %subject_type = alloca i64, align 8, !dbg !268
  store i64 %r.nat959, ptr %subject_type, align 8, !dbg !268
    #dbg_declare(ptr %subject_type, !140, !DIExpression(), !269)
  %has_wildcard = alloca i64, align 8, !dbg !270
  store i64 0, ptr %has_wildcard, align 8, !dbg !270
    #dbg_declare(ptr %has_wildcard, !141, !DIExpression(), !271)
  %has_true = alloca i64, align 8, !dbg !272
  store i64 0, ptr %has_true, align 8, !dbg !272
    #dbg_declare(ptr %has_true, !142, !DIExpression(), !273)
  %has_false = alloca i64, align 8, !dbg !274
  store i64 0, ptr %has_false, align 8, !dbg !274
    #dbg_declare(ptr %has_false, !143, !DIExpression(), !275)
  %covered = alloca i64, align 8, !dbg !276
  %call960 = call i64 @List.new(), !dbg !276
  store i64 %call960, ptr %covered, align 8, !dbg !276
    #dbg_declare(ptr %covered, !144, !DIExpression(), !277)
  %xm.ptr961 = inttoptr i64 %payload930 to ptr, !dbg !278
  %fget962 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr961), !dbg !278
  %len = call i64 @List.len(i64 %fget962), !dbg !278
  %__iter_i = alloca i64, align 8, !dbg !278
  %arm = alloca i64, align 8, !dbg !278
  store i64 0, ptr %__iter_i, align 8, !dbg !278
  br label %iter.cond, !dbg !278

iter.cond:                                        ; preds = %iter.inc, %merge947
  %i = load i64, ptr %__iter_i, align 8, !dbg !278
  %cmp = icmp slt i64 %i, %len, !dbg !278
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !278

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !278
  %elem = call i64 @List.__index(i64 %fget962, i64 %i.cur), !dbg !278
  store i64 %elem, ptr %arm, align 8, !dbg !278
  %arm963 = load i64, ptr %arm, align 8, !dbg !279
  %call964 = call i64 @MatchArm.__field_get_pattern(i64 %arm963), !dbg !279
  %pat = alloca i64, align 8, !dbg !279
  store i64 %call964, ptr %pat, align 8, !dbg !279
    #dbg_declare(ptr %pat, !145, !DIExpression(), !280)
  %has_binding = alloca i64, align 8, !dbg !281
  store i64 0, ptr %has_binding, align 8, !dbg !281
    #dbg_declare(ptr %has_binding, !146, !DIExpression(), !282)
  %match.res965 = alloca i64, align 8, !dbg !281
  store i64 0, ptr %match.res965, align 8, !dbg !281
  %is.null966 = icmp eq i64 %call964, 0, !dbg !281
  br i1 %is.null966, label %tag.null968, label %tag.gep967, !dbg !281

iter.inc:                                         ; preds = %merge1096
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !283
  %i.next = add i64 %i.inc, 1, !dbg !283
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !283
  br label %iter.cond, !dbg !283

iter.end:                                         ; preds = %iter.cond
  %has_wildcard1105 = load i64, ptr %has_wildcard, align 8, !dbg !283
  %eq1106 = icmp eq i64 %has_wildcard1105, 0, !dbg !283
  %eq.i641107 = zext i1 %eq1106 to i64, !dbg !283
  %cond1108 = trunc i64 %eq.i641107 to i1, !dbg !283
  br i1 %cond1108, label %then1109, label %else1110, !dbg !283

tag.gep967:                                       ; preds = %iter.body
  %subj.ptr970 = inttoptr i64 %call964 to ptr, !dbg !281
  %tag.ptr971 = getelementptr inbounds nuw %Expr, ptr %subj.ptr970, i32 0, i32 0, !dbg !281
  %tag.i8972 = load i8, ptr %tag.ptr971, align 1, !dbg !281
  %tag.ext973 = zext i8 %tag.i8972 to i64, !dbg !281
  br label %tag.done969, !dbg !281

tag.null968:                                      ; preds = %iter.body
  %tag.mask974 = and i64 %call964, 255, !dbg !281
  br label %tag.done969, !dbg !281

tag.done969:                                      ; preds = %tag.null968, %tag.gep967
  %tag975 = phi i64 [ %tag.ext973, %tag.gep967 ], [ %tag.mask974, %tag.null968 ], !dbg !281
  %ctor.ptr978 = call ptr @Expr.Ident(), !dbg !281
  %ctag.ptr979 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr978, i32 0, i32 0, !dbg !281
  %ctag.i8980 = load i8, ptr %ctag.ptr979, align 1, !dbg !281
  %ctag981 = zext i8 %ctag.i8980 to i64, !dbg !281
  %match.cmp982 = icmp eq i64 %tag975, %ctag981, !dbg !281
  br i1 %match.cmp982, label %match.arm977, label %match.next983, !dbg !281

match.end976:                                     ; preds = %match.arm1088, %match.end1057, %match.arm1020, %merge1018, %merge993
  %match.val1089 = load i64, ptr %match.res965, align 8, !dbg !284
  %has_binding1090 = load i64, ptr %has_binding, align 8, !dbg !284
  %eq1091 = icmp eq i64 %has_binding1090, 0, !dbg !284
  %eq.i641092 = zext i1 %eq1091 to i64, !dbg !284
  %cond1093 = trunc i64 %eq.i641092 to i1, !dbg !284
  br i1 %cond1093, label %then1094, label %else1095, !dbg !284

match.arm977:                                     ; preds = %tag.done969
  %subj.ptr2984 = inttoptr i64 %call964 to ptr, !dbg !281
  %pay.ptr985 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2984, i32 0, i32 1, !dbg !281
  %payload986 = load i64, ptr %pay.ptr985, align 8, !dbg !281
  %xm.ptr987 = inttoptr i64 %payload986 to ptr, !dbg !281
  %fget988 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr987), !dbg !281
  %call989 = call i64 @str_eq(i64 %fget988, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !281
  %cond990 = trunc i64 %call989 to i1, !dbg !281
  br i1 %cond990, label %then991, label %else992, !dbg !281

match.next983:                                    ; preds = %tag.done969
  %ctor.ptr996 = call ptr @Expr.BoolLit(), !dbg !285
  %ctag.ptr997 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr996, i32 0, i32 0, !dbg !285
  %ctag.i8998 = load i8, ptr %ctag.ptr997, align 1, !dbg !285
  %ctag999 = zext i8 %ctag.i8998 to i64, !dbg !285
  %match.cmp1000 = icmp eq i64 %tag975, %ctag999, !dbg !285
  br i1 %match.cmp1000, label %match.arm995, label %match.next1001, !dbg !285

then991:                                          ; preds = %match.arm977
  store i64 1, ptr %has_wildcard, align 8, !dbg !285
  br label %merge993, !dbg !285

else992:                                          ; preds = %match.arm977
  br label %merge993, !dbg !285

merge993:                                         ; preds = %else992, %then991
  %ifval994 = phi i64 [ 1, %then991 ], [ 0, %else992 ], !dbg !285
  store i64 %ifval994, ptr %match.res965, align 8, !dbg !285
  br label %match.end976, !dbg !285

match.arm995:                                     ; preds = %match.next983
  %subj.ptr21002 = inttoptr i64 %call964 to ptr, !dbg !285
  %pay.ptr1003 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21002, i32 0, i32 1, !dbg !285
  %payload1004 = load i64, ptr %pay.ptr1003, align 8, !dbg !285
  %call1005 = call i64 @BoolLitExpr.__field_get_value(i64 %payload1004), !dbg !286
  %bval = alloca i64, align 8, !dbg !286
  store i64 %call1005, ptr %bval, align 8, !dbg !286
    #dbg_declare(ptr %bval, !147, !DIExpression(), !287)
  %eq1006 = icmp eq i64 %call1005, 1, !dbg !286
  %eq.i641007 = zext i1 %eq1006 to i64, !dbg !286
  %cond1008 = trunc i64 %eq.i641007 to i1, !dbg !286
  br i1 %cond1008, label %then1009, label %else1010, !dbg !286

match.next1001:                                   ; preds = %match.next983
  %ctor.ptr1021 = call ptr @Expr.Field(), !dbg !288
  %ctag.ptr1022 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1021, i32 0, i32 0, !dbg !288
  %ctag.i81023 = load i8, ptr %ctag.ptr1022, align 1, !dbg !288
  %ctag1024 = zext i8 %ctag.i81023 to i64, !dbg !288
  %match.cmp1025 = icmp eq i64 %tag975, %ctag1024, !dbg !288
  br i1 %match.cmp1025, label %match.arm1020, label %match.next1026, !dbg !288

then1009:                                         ; preds = %match.arm995
  store i64 1, ptr %has_true, align 8, !dbg !289
  br label %merge1011, !dbg !289

else1010:                                         ; preds = %match.arm995
  br label %merge1011, !dbg !289

merge1011:                                        ; preds = %else1010, %then1009
  %ifval1012 = phi i64 [ 1, %then1009 ], [ 0, %else1010 ], !dbg !289
  %eq1013 = icmp eq i64 %call1005, 0, !dbg !289
  %eq.i641014 = zext i1 %eq1013 to i64, !dbg !289
  %cond1015 = trunc i64 %eq.i641014 to i1, !dbg !289
  br i1 %cond1015, label %then1016, label %else1017, !dbg !289

then1016:                                         ; preds = %merge1011
  store i64 1, ptr %has_false, align 8, !dbg !288
  br label %merge1018, !dbg !288

else1017:                                         ; preds = %merge1011
  br label %merge1018, !dbg !288

merge1018:                                        ; preds = %else1017, %then1016
  %ifval1019 = phi i64 [ 1, %then1016 ], [ 0, %else1017 ], !dbg !288
  store i64 %ifval1019, ptr %match.res965, align 8, !dbg !288
  br label %match.end976, !dbg !288

match.arm1020:                                    ; preds = %match.next1001
  %subj.ptr21027 = inttoptr i64 %call964 to ptr, !dbg !288
  %pay.ptr1028 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21027, i32 0, i32 1, !dbg !288
  %payload1029 = load i64, ptr %pay.ptr1028, align 8, !dbg !288
  %covered1030 = load i64, ptr %covered, align 8, !dbg !288
  %xm.ptr1031 = inttoptr i64 %payload1029 to ptr, !dbg !288
  %fget1032 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr1031), !dbg !288
  %call1033 = call i64 @List.push(i64 %covered1030, i64 %fget1032), !dbg !288
  store i64 %call1033, ptr %match.res965, align 8, !dbg !288
  br label %match.end976, !dbg !288

match.next1026:                                   ; preds = %match.next1001
  %ctor.ptr1035 = call ptr @Expr.Call(), !dbg !288
  %ctag.ptr1036 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1035, i32 0, i32 0, !dbg !288
  %ctag.i81037 = load i8, ptr %ctag.ptr1036, align 1, !dbg !288
  %ctag1038 = zext i8 %ctag.i81037 to i64, !dbg !288
  %match.cmp1039 = icmp eq i64 %tag975, %ctag1038, !dbg !288
  br i1 %match.cmp1039, label %match.arm1034, label %match.next1040, !dbg !288

match.arm1034:                                    ; preds = %match.next1026
  %subj.ptr21041 = inttoptr i64 %call964 to ptr, !dbg !288
  %pay.ptr1042 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21041, i32 0, i32 1, !dbg !288
  %payload1043 = load i64, ptr %pay.ptr1042, align 8, !dbg !288
  store i64 1, ptr %has_binding, align 8, !dbg !284
  %xm.ptr1044 = inttoptr i64 %payload1043 to ptr, !dbg !284
  %fget1045 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr1044), !dbg !284
  %match.res1046 = alloca i64, align 8, !dbg !284
  store i64 0, ptr %match.res1046, align 8, !dbg !284
  %is.null1047 = icmp eq i64 %fget1045, 0, !dbg !284
  br i1 %is.null1047, label %tag.null1049, label %tag.gep1048, !dbg !284

match.next1040:                                   ; preds = %match.next1026
  br label %match.arm1088, !dbg !284

tag.gep1048:                                      ; preds = %match.arm1034
  %subj.ptr1051 = inttoptr i64 %fget1045 to ptr, !dbg !284
  %tag.ptr1052 = getelementptr inbounds nuw %Expr, ptr %subj.ptr1051, i32 0, i32 0, !dbg !284
  %tag.i81053 = load i8, ptr %tag.ptr1052, align 1, !dbg !284
  %tag.ext1054 = zext i8 %tag.i81053 to i64, !dbg !284
  br label %tag.done1050, !dbg !284

tag.null1049:                                     ; preds = %match.arm1034
  %tag.mask1055 = and i64 %fget1045, 255, !dbg !284
  br label %tag.done1050, !dbg !284

tag.done1050:                                     ; preds = %tag.null1049, %tag.gep1048
  %tag1056 = phi i64 [ %tag.ext1054, %tag.gep1048 ], [ %tag.mask1055, %tag.null1049 ], !dbg !284
  %ctor.ptr1059 = call ptr @Expr.Field(), !dbg !284
  %ctag.ptr1060 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1059, i32 0, i32 0, !dbg !284
  %ctag.i81061 = load i8, ptr %ctag.ptr1060, align 1, !dbg !284
  %ctag1062 = zext i8 %ctag.i81061 to i64, !dbg !284
  %match.cmp1063 = icmp eq i64 %tag1056, %ctag1062, !dbg !284
  br i1 %match.cmp1063, label %match.arm1058, label %match.next1064, !dbg !284

match.end1057:                                    ; preds = %match.arm1086, %match.arm1072, %match.arm1058
  %match.val1087 = load i64, ptr %match.res1046, align 8, !dbg !284
  store i64 %match.val1087, ptr %match.res965, align 8, !dbg !284
  br label %match.end976, !dbg !284

match.arm1058:                                    ; preds = %tag.done1050
  %subj.ptr21065 = inttoptr i64 %fget1045 to ptr, !dbg !284
  %pay.ptr1066 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21065, i32 0, i32 1, !dbg !284
  %payload1067 = load i64, ptr %pay.ptr1066, align 8, !dbg !284
  %covered1068 = load i64, ptr %covered, align 8, !dbg !284
  %xm.ptr1069 = inttoptr i64 %payload1067 to ptr, !dbg !284
  %fget1070 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr1069), !dbg !284
  %call1071 = call i64 @List.push(i64 %covered1068, i64 %fget1070), !dbg !284
  store i64 %call1071, ptr %match.res1046, align 8, !dbg !284
  br label %match.end1057, !dbg !284

match.next1064:                                   ; preds = %tag.done1050
  %ctor.ptr1073 = call ptr @Expr.Ident(), !dbg !284
  %ctag.ptr1074 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1073, i32 0, i32 0, !dbg !284
  %ctag.i81075 = load i8, ptr %ctag.ptr1074, align 1, !dbg !284
  %ctag1076 = zext i8 %ctag.i81075 to i64, !dbg !284
  %match.cmp1077 = icmp eq i64 %tag1056, %ctag1076, !dbg !284
  br i1 %match.cmp1077, label %match.arm1072, label %match.next1078, !dbg !284

match.arm1072:                                    ; preds = %match.next1064
  %subj.ptr21079 = inttoptr i64 %fget1045 to ptr, !dbg !284
  %pay.ptr1080 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21079, i32 0, i32 1, !dbg !284
  %payload1081 = load i64, ptr %pay.ptr1080, align 8, !dbg !284
  %covered1082 = load i64, ptr %covered, align 8, !dbg !284
  %xm.ptr1083 = inttoptr i64 %payload1081 to ptr, !dbg !284
  %fget1084 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr1083), !dbg !284
  %call1085 = call i64 @List.push(i64 %covered1082, i64 %fget1084), !dbg !284
  store i64 %call1085, ptr %match.res1046, align 8, !dbg !284
  br label %match.end1057, !dbg !284

match.next1078:                                   ; preds = %match.next1064
  br label %match.arm1086, !dbg !284

match.arm1086:                                    ; preds = %match.next1078
  br label %match.end1057, !dbg !284

match.arm1088:                                    ; preds = %match.next1040
  br label %match.end976, !dbg !284

then1094:                                         ; preds = %match.end976
  %arm1097 = load i64, ptr %arm, align 8, !dbg !283
  %call1098 = call i64 @MatchArm.__field_get_body(i64 %arm1097), !dbg !283
  %body = alloca i64, align 8, !dbg !283
  store i64 %call1098, ptr %body, align 8, !dbg !283
    #dbg_declare(ptr %body, !148, !DIExpression(), !290)
  %self1099 = load i64, ptr %self, align 8, !dbg !283
  %a.ptr1100 = inttoptr i64 %self1099 to ptr, !dbg !283
  %a.ptr1101 = inttoptr i64 %call1098 to ptr, !dbg !283
  %call1102 = call ptr @Checker.check_expr(ptr %a.ptr1100, ptr %a.ptr1101), !dbg !283
  %r.nat1103 = ptrtoint ptr %call1102 to i64, !dbg !283
  br label %merge1096, !dbg !283

else1095:                                         ; preds = %match.end976
  br label %merge1096, !dbg !283

merge1096:                                        ; preds = %else1095, %then1094
  %ifval1104 = phi i64 [ %r.nat1103, %then1094 ], [ 0, %else1095 ], !dbg !283
  br label %iter.inc, !dbg !283

then1109:                                         ; preds = %iter.end
  %self1112 = load i64, ptr %self, align 8, !dbg !283
  %xm.ptr1113 = inttoptr i64 %payload930 to ptr, !dbg !283
  %fget1114 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr1113), !dbg !283
  %has_true1115 = load i64, ptr %has_true, align 8, !dbg !283
  %has_false1116 = load i64, ptr %has_false, align 8, !dbg !283
  %covered1117 = load i64, ptr %covered, align 8, !dbg !283
  %a.ptr1118 = inttoptr i64 %self1112 to ptr, !dbg !283
  %a.ptr1119 = inttoptr i64 %fget1114 to ptr, !dbg !283
  %a.ptr1120 = inttoptr i64 %r.nat959 to ptr, !dbg !283
  %a.i1 = trunc i64 %has_true1115 to i1, !dbg !283
  %a.i11121 = trunc i64 %has_false1116 to i1, !dbg !283
  %a.ptr1122 = inttoptr i64 %covered1117 to ptr, !dbg !283
  call void @Checker.check_exhaustive_coverage(ptr %a.ptr1118, ptr %a.ptr1119, ptr %a.ptr1120, i1 %a.i1, i1 %a.i11121, ptr %a.ptr1122), !dbg !283
  br label %merge1111, !dbg !283

else1110:                                         ; preds = %iter.end
  br label %merge1111, !dbg !283

merge1111:                                        ; preds = %else1110, %then1109
  %ifval1123 = phi i64 [ 0, %then1109 ], [ 0, %else1110 ], !dbg !283
  %call1124 = call i64 @mk_void(), !dbg !267
  ret i64 %call1124, !dbg !267

match.arm1125:                                    ; preds = %match.next927
  %subj.ptr21132 = inttoptr i64 %v.i64 to ptr, !dbg !267
  %pay.ptr1133 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21132, i32 0, i32 1, !dbg !267
  %payload1134 = load i64, ptr %pay.ptr1133, align 8, !dbg !267
  %self1135 = load i64, ptr %self, align 8, !dbg !267
  %a.ptr1136 = inttoptr i64 %self1135 to ptr, !dbg !267
  %a.ptr1137 = inttoptr i64 %payload1134 to ptr, !dbg !267
  call void @Checker.check_expr_block(ptr %a.ptr1136, ptr %a.ptr1137), !dbg !267
  %call1138 = call i64 @mk_void(), !dbg !291
  ret i64 %call1138, !dbg !291

match.next1131:                                   ; preds = %match.next927
  %ctor.ptr1140 = call ptr @Expr.Unsafe(), !dbg !291
  %ctag.ptr1141 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1140, i32 0, i32 0, !dbg !291
  %ctag.i81142 = load i8, ptr %ctag.ptr1141, align 1, !dbg !291
  %ctag1143 = zext i8 %ctag.i81142 to i64, !dbg !291
  %match.cmp1144 = icmp eq i64 %tag, %ctag1143, !dbg !291
  br i1 %match.cmp1144, label %match.arm1139, label %match.next1145, !dbg !291

match.arm1139:                                    ; preds = %match.next1131
  %subj.ptr21146 = inttoptr i64 %v.i64 to ptr, !dbg !291
  %pay.ptr1147 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21146, i32 0, i32 1, !dbg !291
  %payload1148 = load i64, ptr %pay.ptr1147, align 8, !dbg !291
  %call1149 = call i64 @UnsafeExpr.__field_get_body(i64 %payload1148), !dbg !292
  %body1150 = alloca i64, align 8, !dbg !292
  store i64 %call1149, ptr %body1150, align 8, !dbg !292
    #dbg_declare(ptr %body1150, !149, !DIExpression(), !293)
  %self1151 = load i64, ptr %self, align 8, !dbg !294
  %xm.ptr1152 = inttoptr i64 %self1151 to ptr, !dbg !294
  %fget1153 = call i64 @Checker.__field_get_in_unsafe_depth(ptr %xm.ptr1152), !dbg !294
  %add1154 = add i64 %fget1153, 1, !dbg !294
  %self1155 = load i64, ptr %self, align 8, !dbg !294
  %xm.ptr1156 = inttoptr i64 %self1155 to ptr, !dbg !294
  %fset1157 = call i64 @Checker.__field_set_in_unsafe_depth(ptr %xm.ptr1156, i64 %add1154), !dbg !294
  %self1158 = load i64, ptr %self, align 8, !dbg !294
  %a.ptr1159 = inttoptr i64 %self1158 to ptr, !dbg !294
  %a.ptr1160 = inttoptr i64 %call1149 to ptr, !dbg !294
  call void @Checker.check_expr_block(ptr %a.ptr1159, ptr %a.ptr1160), !dbg !294
  %self1161 = load i64, ptr %self, align 8, !dbg !295
  %xm.ptr1162 = inttoptr i64 %self1161 to ptr, !dbg !295
  %fget1163 = call i64 @Checker.__field_get_in_unsafe_depth(ptr %xm.ptr1162), !dbg !295
  %sub = sub i64 %fget1163, 1, !dbg !295
  %self1164 = load i64, ptr %self, align 8, !dbg !295
  %xm.ptr1165 = inttoptr i64 %self1164 to ptr, !dbg !295
  %fset1166 = call i64 @Checker.__field_set_in_unsafe_depth(ptr %xm.ptr1165, i64 %sub), !dbg !295
  %call1167 = call i64 @mk_void(), !dbg !296
  ret i64 %call1167, !dbg !296

match.next1145:                                   ; preds = %match.next1131
  %ctor.ptr1169 = call ptr @Expr.Range(), !dbg !296
  %ctag.ptr1170 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1169, i32 0, i32 0, !dbg !296
  %ctag.i81171 = load i8, ptr %ctag.ptr1170, align 1, !dbg !296
  %ctag1172 = zext i8 %ctag.i81171 to i64, !dbg !296
  %match.cmp1173 = icmp eq i64 %tag, %ctag1172, !dbg !296
  br i1 %match.cmp1173, label %match.arm1168, label %match.next1174, !dbg !296

match.arm1168:                                    ; preds = %match.next1145
  %subj.ptr21175 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %pay.ptr1176 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21175, i32 0, i32 1, !dbg !296
  %payload1177 = load i64, ptr %pay.ptr1176, align 8, !dbg !296
  %self1178 = load i64, ptr %self, align 8, !dbg !296
  %xm.ptr1179 = inttoptr i64 %payload1177 to ptr, !dbg !296
  %fget1180 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr1179), !dbg !296
  %a.ptr1181 = inttoptr i64 %self1178 to ptr, !dbg !296
  %a.ptr1182 = inttoptr i64 %fget1180 to ptr, !dbg !296
  %call1183 = call ptr @Checker.check_expr(ptr %a.ptr1181, ptr %a.ptr1182), !dbg !296
  %r.nat1184 = ptrtoint ptr %call1183 to i64, !dbg !296
  %self1185 = load i64, ptr %self, align 8, !dbg !296
  %xm.ptr1186 = inttoptr i64 %payload1177 to ptr, !dbg !296
  %fget1187 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr1186), !dbg !296
  %a.ptr1188 = inttoptr i64 %self1185 to ptr, !dbg !296
  %a.ptr1189 = inttoptr i64 %fget1187 to ptr, !dbg !296
  %call1190 = call ptr @Checker.check_expr(ptr %a.ptr1188, ptr %a.ptr1189), !dbg !296
  %r.nat1191 = ptrtoint ptr %call1190 to i64, !dbg !296
  %call1192 = call i64 @mk_void(), !dbg !297
  ret i64 %call1192, !dbg !297

match.next1174:                                   ; preds = %match.next1145
  %ctor.ptr1194 = call ptr @Expr.Closure(), !dbg !297
  %ctag.ptr1195 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1194, i32 0, i32 0, !dbg !297
  %ctag.i81196 = load i8, ptr %ctag.ptr1195, align 1, !dbg !297
  %ctag1197 = zext i8 %ctag.i81196 to i64, !dbg !297
  %match.cmp1198 = icmp eq i64 %tag, %ctag1197, !dbg !297
  br i1 %match.cmp1198, label %match.arm1193, label %match.next1199, !dbg !297

match.arm1193:                                    ; preds = %match.next1174
  %subj.ptr21200 = inttoptr i64 %v.i64 to ptr, !dbg !297
  %pay.ptr1201 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21200, i32 0, i32 1, !dbg !297
  %payload1202 = load i64, ptr %pay.ptr1201, align 8, !dbg !297
  %call1203 = call i64 @mk_void(), !dbg !298
  ret i64 %call1203, !dbg !298

match.next1199:                                   ; preds = %match.next1174
  %ctor.ptr1205 = call ptr @Expr.Spread(), !dbg !298
  %ctag.ptr1206 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1205, i32 0, i32 0, !dbg !298
  %ctag.i81207 = load i8, ptr %ctag.ptr1206, align 1, !dbg !298
  %ctag1208 = zext i8 %ctag.i81207 to i64, !dbg !298
  %match.cmp1209 = icmp eq i64 %tag, %ctag1208, !dbg !298
  br i1 %match.cmp1209, label %match.arm1204, label %match.next1210, !dbg !298

match.arm1204:                                    ; preds = %match.next1199
  %subj.ptr21211 = inttoptr i64 %v.i64 to ptr, !dbg !298
  %pay.ptr1212 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21211, i32 0, i32 1, !dbg !298
  %payload1213 = load i64, ptr %pay.ptr1212, align 8, !dbg !298
  %self1214 = load i64, ptr %self, align 8, !dbg !299
  %xm.ptr1215 = inttoptr i64 %payload1213 to ptr, !dbg !299
  %fget1216 = call i64 @SpreadExpr.__field_get_x(ptr %xm.ptr1215), !dbg !299
  %a.ptr1217 = inttoptr i64 %self1214 to ptr, !dbg !299
  %a.ptr1218 = inttoptr i64 %fget1216 to ptr, !dbg !299
  %call1219 = call ptr @Checker.check_expr(ptr %a.ptr1217, ptr %a.ptr1218), !dbg !299
  %r.nat1220 = ptrtoint ptr %call1219 to i64, !dbg !299
  ret i64 %r.nat1220, !dbg !299

match.next1210:                                   ; preds = %match.next1199
  %ctor.ptr1222 = call ptr @Expr.Await(), !dbg !299
  %ctag.ptr1223 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1222, i32 0, i32 0, !dbg !299
  %ctag.i81224 = load i8, ptr %ctag.ptr1223, align 1, !dbg !299
  %ctag1225 = zext i8 %ctag.i81224 to i64, !dbg !299
  %match.cmp1226 = icmp eq i64 %tag, %ctag1225, !dbg !299
  br i1 %match.cmp1226, label %match.arm1221, label %match.next1227, !dbg !299

match.arm1221:                                    ; preds = %match.next1210
  %subj.ptr21228 = inttoptr i64 %v.i64 to ptr, !dbg !299
  %pay.ptr1229 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21228, i32 0, i32 1, !dbg !299
  %payload1230 = load i64, ptr %pay.ptr1229, align 8, !dbg !299
  %call1231 = call i64 @AwaitExpr.__field_get_inner(i64 %payload1230), !dbg !300
  %inner = alloca i64, align 8, !dbg !300
  store i64 %call1231, ptr %inner, align 8, !dbg !300
    #dbg_declare(ptr %inner, !150, !DIExpression(), !301)
  %self1232 = load i64, ptr %self, align 8, !dbg !302
  %a.ptr1233 = inttoptr i64 %self1232 to ptr, !dbg !302
  %a.ptr1234 = inttoptr i64 %call1231 to ptr, !dbg !302
  %call1235 = call ptr @Checker.check_expr(ptr %a.ptr1233, ptr %a.ptr1234), !dbg !302
  %r.nat1236 = ptrtoint ptr %call1235 to i64, !dbg !302
  ret i64 %r.nat1236, !dbg !302

match.next1227:                                   ; preds = %match.next1210
  %ctor.ptr1238 = call ptr @Expr.BitSlice(), !dbg !302
  %ctag.ptr1239 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1238, i32 0, i32 0, !dbg !302
  %ctag.i81240 = load i8, ptr %ctag.ptr1239, align 1, !dbg !302
  %ctag1241 = zext i8 %ctag.i81240 to i64, !dbg !302
  %match.cmp1242 = icmp eq i64 %tag, %ctag1241, !dbg !302
  br i1 %match.cmp1242, label %match.arm1237, label %match.end, !dbg !302

match.arm1237:                                    ; preds = %match.next1227
  %subj.ptr21243 = inttoptr i64 %v.i64 to ptr, !dbg !302
  %pay.ptr1244 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21243, i32 0, i32 1, !dbg !302
  %payload1245 = load i64, ptr %pay.ptr1244, align 8, !dbg !302
  %self1246 = load i64, ptr %self, align 8, !dbg !303
  %xm.ptr1247 = inttoptr i64 %payload1245 to ptr, !dbg !303
  %fget1248 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr1247), !dbg !303
  %a.ptr1249 = inttoptr i64 %self1246 to ptr, !dbg !303
  %a.ptr1250 = inttoptr i64 %fget1248 to ptr, !dbg !303
  %call1251 = call ptr @Checker.check_expr(ptr %a.ptr1249, ptr %a.ptr1250), !dbg !303
  %r.nat1252 = ptrtoint ptr %call1251 to i64, !dbg !303
  %x_ty = alloca i64, align 8, !dbg !303
  store i64 %r.nat1252, ptr %x_ty, align 8, !dbg !303
    #dbg_declare(ptr %x_ty, !151, !DIExpression(), !304)
  %self1253 = load i64, ptr %self, align 8, !dbg !305
  %xm.ptr1254 = inttoptr i64 %payload1245 to ptr, !dbg !305
  %fget1255 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr1254), !dbg !305
  %a.ptr1256 = inttoptr i64 %self1253 to ptr, !dbg !305
  %a.ptr1257 = inttoptr i64 %fget1255 to ptr, !dbg !305
  %call1258 = call ptr @Checker.check_expr(ptr %a.ptr1256, ptr %a.ptr1257), !dbg !305
  %r.nat1259 = ptrtoint ptr %call1258 to i64, !dbg !305
  %hi_ty = alloca i64, align 8, !dbg !305
  store i64 %r.nat1259, ptr %hi_ty, align 8, !dbg !305
    #dbg_declare(ptr %hi_ty, !152, !DIExpression(), !306)
  %self1260 = load i64, ptr %self, align 8, !dbg !307
  %xm.ptr1261 = inttoptr i64 %payload1245 to ptr, !dbg !307
  %fget1262 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr1261), !dbg !307
  %a.ptr1263 = inttoptr i64 %self1260 to ptr, !dbg !307
  %a.ptr1264 = inttoptr i64 %fget1262 to ptr, !dbg !307
  %call1265 = call ptr @Checker.check_expr(ptr %a.ptr1263, ptr %a.ptr1264), !dbg !307
  %r.nat1266 = ptrtoint ptr %call1265 to i64, !dbg !307
  %lo_ty = alloca i64, align 8, !dbg !307
  store i64 %r.nat1266, ptr %lo_ty, align 8, !dbg !307
    #dbg_declare(ptr %lo_ty, !153, !DIExpression(), !308)
  %call1267 = call i64 @type_name(i64 %r.nat1252), !dbg !309
  %xtn = alloca i64, align 8, !dbg !309
  store i64 %call1267, ptr %xtn, align 8, !dbg !309
    #dbg_declare(ptr %xtn, !154, !DIExpression(), !310)
  %streq1268 = call i64 @str_eq(i64 %call1267, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !309
  %cond1269 = trunc i64 %streq1268 to i1, !dbg !309
  br i1 %cond1269, label %then1270, label %else1271, !dbg !309

then1270:                                         ; preds = %match.arm1237
  %self1273 = load i64, ptr %self, align 8, !dbg !309
  %xm.ptr1274 = inttoptr i64 %payload1245 to ptr, !dbg !309
  %fget1275 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr1274), !dbg !309
  %call1276 = call i64 @Checker.error(i64 %self1273, i64 %fget1275, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !309
  br label %merge1272, !dbg !309

else1271:                                         ; preds = %match.arm1237
  br label %merge1272, !dbg !309

merge1272:                                        ; preds = %else1271, %then1270
  %ifval1277 = phi i64 [ %call1276, %then1270 ], [ 0, %else1271 ], !dbg !309
  %streq1278 = call i64 @str_eq(i64 %call1267, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !309
  %cond1279 = trunc i64 %streq1278 to i1, !dbg !309
  br i1 %cond1279, label %then1280, label %else1281, !dbg !309

then1280:                                         ; preds = %merge1272
  %self1283 = load i64, ptr %self, align 8, !dbg !309
  %xm.ptr1284 = inttoptr i64 %payload1245 to ptr, !dbg !309
  %fget1285 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr1284), !dbg !309
  %call1286 = call i64 @Checker.error(i64 %self1283, i64 %fget1285, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !309
  br label %merge1282, !dbg !309

else1281:                                         ; preds = %merge1272
  br label %merge1282, !dbg !309

merge1282:                                        ; preds = %else1281, %then1280
  %ifval1287 = phi i64 [ %call1286, %then1280 ], [ 0, %else1281 ], !dbg !309
  %call1288 = call i64 @mk_i64(), !dbg !155
  ret i64 %call1288, !dbg !155
}

declare i64 @ExprStmt.__field_get_expr(i64)

define void @Checker.check_unused_result(ptr %0, ptr %1) !dbg !311 {
entry:
  %self = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %self, align 8, !dbg !314
  %e = alloca ptr, align 8, !dbg !314
  store ptr %1, ptr %e, align 8, !dbg !314
  %e1 = load ptr, ptr %e, align 8, !dbg !314
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !314
  %match.res = alloca i64, align 8, !dbg !314
  store i64 0, ptr %match.res, align 8, !dbg !314
  %is.null = icmp eq i64 %v.i64, 0, !dbg !314
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !314

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !314
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !314
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !314
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !314
  br label %tag.done, !dbg !314

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !314
  br label %tag.done, !dbg !314

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !314
  %ctor.ptr = call ptr @Expr.Call(), !dbg !314
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !314
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !314
  %ctag = zext i8 %ctag.i8 to i64, !dbg !314
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !314
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !314

match.end:                                        ; preds = %match.arm77, %match.end13
  %match.val78 = load i64, ptr %match.res, align 8, !dbg !320
  ret void, !dbg !320

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !314
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !314
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !314
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !314
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !314
  %match.res2 = alloca i64, align 8, !dbg !314
  store i64 0, ptr %match.res2, align 8, !dbg !314
  %is.null3 = icmp eq i64 %fget, 0, !dbg !314
  br i1 %is.null3, label %tag.null5, label %tag.gep4, !dbg !314

match.next:                                       ; preds = %tag.done
  br label %match.arm77, !dbg !320

tag.gep4:                                         ; preds = %match.arm
  %subj.ptr7 = inttoptr i64 %fget to ptr, !dbg !314
  %tag.ptr8 = getelementptr inbounds nuw %Expr, ptr %subj.ptr7, i32 0, i32 0, !dbg !314
  %tag.i89 = load i8, ptr %tag.ptr8, align 1, !dbg !314
  %tag.ext10 = zext i8 %tag.i89 to i64, !dbg !314
  br label %tag.done6, !dbg !314

tag.null5:                                        ; preds = %match.arm
  %tag.mask11 = and i64 %fget, 255, !dbg !314
  br label %tag.done6, !dbg !314

tag.done6:                                        ; preds = %tag.null5, %tag.gep4
  %tag12 = phi i64 [ %tag.ext10, %tag.gep4 ], [ %tag.mask11, %tag.null5 ], !dbg !314
  %ctor.ptr15 = call ptr @Expr.Ident(), !dbg !314
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !314
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !314
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !314
  %match.cmp19 = icmp eq i64 %tag12, %ctag18, !dbg !314
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !314

match.end13:                                      ; preds = %match.arm76, %merge57
  %match.val = load i64, ptr %match.res2, align 8, !dbg !320
  store i64 %match.val, ptr %match.res, align 8, !dbg !320
  br label %match.end, !dbg !320

match.arm14:                                      ; preds = %tag.done6
  %subj.ptr221 = inttoptr i64 %fget to ptr, !dbg !314
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !314
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !314
  %self24 = load i64, ptr %self, align 8, !dbg !321
  %xm.ptr25 = inttoptr i64 %payload23 to ptr, !dbg !321
  %fget26 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr25), !dbg !321
  %call = call i64 @Checker.get_ret_kind(i64 %self24, i64 %fget26), !dbg !321
  %kind = alloca i64, align 8, !dbg !321
  store i64 %call, ptr %kind, align 8, !dbg !321
    #dbg_declare(ptr %kind, !313, !DIExpression(), !322)
  %call27 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !321
  %cond = trunc i64 %call27 to i1, !dbg !321
  br i1 %cond, label %then, label %else, !dbg !321

match.next20:                                     ; preds = %tag.done6
  br label %match.arm76, !dbg !320

then:                                             ; preds = %match.arm14
  ret void, !dbg !323

else:                                             ; preds = %match.arm14
  br label %merge, !dbg !323

merge:                                            ; preds = %else
  %call28 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !323
  %cond29 = trunc i64 %call28 to i1, !dbg !323
  br i1 %cond29, label %then30, label %else31, !dbg !323

then30:                                           ; preds = %merge
  %self33 = load i64, ptr %self, align 8, !dbg !323
  %xm.ptr34 = inttoptr i64 %payload to ptr, !dbg !323
  %fget35 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr34), !dbg !323
  %field = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !323
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %field), !dbg !323
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !323
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !323
  %call38 = call i64 @Checker.error(i64 %self33, i64 %fget35, i64 %concat.i6437), !dbg !323
  ret void, !dbg !324

else31:                                           ; preds = %merge
  br label %merge32, !dbg !324

merge32:                                          ; preds = %else31
  %call39 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !324
  %cond40 = trunc i64 %call39 to i1, !dbg !324
  br i1 %cond40, label %then41, label %else42, !dbg !324

then41:                                           ; preds = %merge32
  %self44 = load i64, ptr %self, align 8, !dbg !324
  %xm.ptr45 = inttoptr i64 %payload to ptr, !dbg !324
  %fget46 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr45), !dbg !324
  %field47 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !324
  %concat48 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 %field47), !dbg !324
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !324
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !324
  %call52 = call i64 @Checker.error(i64 %self44, i64 %fget46, i64 %concat.i6451), !dbg !324
  ret void, !dbg !325

else42:                                           ; preds = %merge32
  br label %merge43, !dbg !325

merge43:                                          ; preds = %else42
  %call53 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !325
  %cond54 = trunc i64 %call53 to i1, !dbg !325
  br i1 %cond54, label %then55, label %else56, !dbg !325

then55:                                           ; preds = %merge43
  %self58 = load i64, ptr %self, align 8, !dbg !325
  %xm.ptr59 = inttoptr i64 %payload to ptr, !dbg !325
  %fget60 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr59), !dbg !325
  %field61 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !325
  %concat62 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 %field61), !dbg !325
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !325
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !325
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !325
  %call66 = call i64 @Checker.error(i64 %self58, i64 %fget60, i64 %concat.i6465), !dbg !325
  ret void, !dbg !320

else56:                                           ; preds = %merge43
  br label %merge57, !dbg !320

merge57:                                          ; preds = %else56
  %self67 = load i64, ptr %self, align 8, !dbg !320
  %xm.ptr68 = inttoptr i64 %payload to ptr, !dbg !320
  %fget69 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr68), !dbg !320
  %field70 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !320
  %concat71 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 %field70), !dbg !320
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !320
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !320
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !320
  %call75 = call i64 @Checker.warning(i64 %self67, i64 %fget69, i64 %concat.i6474), !dbg !320
  store i64 %call75, ptr %match.res2, align 8, !dbg !320
  br label %match.end13, !dbg !320

match.arm76:                                      ; preds = %match.next20
  br label %match.end13, !dbg !320

match.arm77:                                      ; preds = %match.next
  br label %match.end, !dbg !320
}

declare ptr @Stmt.Return(i64)

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @Option.Some()

declare i64 @Checker.__field_get_ret_type(i64)

declare i64 @compatible(i64, i64)

declare i64 @Checker.check_narrowing_conversion(i64, i64, i64, i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

declare i64 @Option.None()

declare ptr @Stmt.Assign(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare ptr @Expr.Ident(i64)

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_mutables(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @Checker.__field_get_locals(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @AssignStmt.__field_get_op_pos(i64)

declare ptr @Stmt.VarDecl(i64)

declare i64 @mk_void()

declare i64 @VarDeclStmt.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare ptr @Stmt.ConstDecl(i64)

declare i64 @ConstDeclStmt.__field_get_type_expr(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare ptr @Stmt.For(i64)

declare i64 @Checker.__field_get_current_fn_is_stackless(i64)

declare i64 @Checker.__field_get_stackless_stack_enabled(i64)

declare i64 @ForStmt.__field_get_pos(i64)

declare i64 @Checker.__field_get_in_loop(i64)

declare i64 @Checker.__field_set_in_loop(i64, i64)

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForIter.__field_get_name(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @ForRange.__field_get_name(i64)

declare i64 @mk_i64()

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @mk_bool()

declare i64 @ForStmt.__field_get_body(i64)

declare ptr @Stmt.Break(i64)

declare i64 @BreakStmt.__field_get_pos(i64)

declare ptr @Stmt.Continue(i64)

declare i64 @ContinueStmt.__field_get_pos(i64)

declare ptr @Stmt.Defer(i64)

declare i64 @DeferStmt.__field_get_pos(i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare ptr @Stmt.Errdefer(i64)

declare i64 @ErrdeferStmt.__field_get_pos(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @Checker.__field_get_types(i64)

declare i64 @Checker.__field_get_funcs(i64)

declare i64 @FuncTypeInfo.__field_get_ret(i64)

declare i64 @IdentExpr.__field_get_pos(i64)

declare ptr @Expr.IntLit(i64)

declare ptr @Expr.FloatLit(i64)

declare i64 @mk_f64()

declare ptr @Expr.StringLit(i64)

declare i64 @mk_string()

declare ptr @Expr.BoolLit(i64)

declare ptr @Expr.Binary(i64)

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

declare ptr @Expr.Unary(i64)

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @TokenKind.KwNot()

declare i64 @UnaryExpr.__field_get_op_pos(i64)

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.Amp()

declare ptr @Type.Ref(i64)

declare noalias ptr @malloc(i32)

declare i64 @UnaryExpr.__field_get_is_mut(i64)

declare ptr @Expr.Call(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Checker.__field_set_stackless_stack_enabled(i64, i64)

declare i64 @Map.new()

declare i64 @Checker.__field_set_mutables(i64, i64)

declare i64 @Checker.__field_get_stackless_fns(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare ptr @Expr.Field(i64)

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

define void @Checker.emit_effect_error(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !326 {
entry:
  %self = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %self, align 8, !dbg !155
  %pos = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %pos, align 8, !dbg !155
  %callee = alloca ptr, align 8, !dbg !155
  store ptr %2, ptr %callee, align 8, !dbg !155
  %eff = alloca ptr, align 8, !dbg !155
  store ptr %3, ptr %eff, align 8, !dbg !155
  %self1 = load i64, ptr %self, align 8, !dbg !155
  %pos2 = load i64, ptr %pos, align 8, !dbg !155
  %callee3 = load ptr, ptr %callee, align 8, !dbg !155
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %callee3), !dbg !155
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !155
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !155
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !155
  %eff6 = load ptr, ptr %eff, align 8, !dbg !155
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %eff6), !dbg !155
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !155
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !155
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !155
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6410), !dbg !155
  ret void, !dbg !155
}

declare i64 @Checker.is_deprecated(i64, i64)

declare i64 @Checker.warning(i64, i64, i64)

declare i64 @Checker.__field_get_foreign_fns(i64)

declare i64 @Checker.__field_get_in_unsafe_depth(i64)

define void @Checker.emit_ffi_unsafe_error(ptr %0, i64 %1, ptr %2) !dbg !327 {
entry:
  %self = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %self, align 8, !dbg !155
  %pos = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %pos, align 8, !dbg !155
  %callee = alloca ptr, align 8, !dbg !155
  store ptr %2, ptr %callee, align 8, !dbg !155
  %callee1 = load ptr, ptr %callee, align 8, !dbg !330
  %v.i64 = ptrtoint ptr %callee1 to i64, !dbg !330
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !330
  %call = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !330
  %r.nat = ptrtoint ptr %call to i64, !dbg !330
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !330
  %call3 = call ptr @__vela_string_concat(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !330
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !330
  %msg = alloca i64, align 8, !dbg !330
  store i64 %r.nat4, ptr %msg, align 8, !dbg !330
    #dbg_declare(ptr %msg, !329, !DIExpression(), !331)
  %self5 = load i64, ptr %self, align 8, !dbg !330
  %pos6 = load i64, ptr %pos, align 8, !dbg !330
  %call7 = call i64 @Checker.error(i64 %self5, i64 %pos6, i64 %r.nat4), !dbg !330
  ret void, !dbg !330
}

declare ptr @Expr.Index(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @Checker.check_index_bounds(i64, i64, i64, i64)

declare i64 @Checker.element_type(i64, i64)

declare ptr @Expr.Slice(i64)

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare i64 @Checker.check_slice_bounds(i64, i64, i64, i64, i64)

declare ptr @Expr.Propagate(i64)

declare i64 @PropagateExpr.__field_get_x(i64)

declare ptr @Expr.Fallback(i64)

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare ptr @Expr.StructLiteral(i64)

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @mk_error()

declare ptr @Expr.ArrayLiteral(i64)

declare ptr @Expr.If(i64)

declare i64 @IfExpr.__field_get_pos(i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare ptr @Expr.Match(i64)

declare i64 @MatchExpr.__field_get_pos(i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @List.new()

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @BoolLitExpr.__field_get_value(i64)

declare i64 @List.push(i64, i64)

declare i64 @MatchArm.__field_get_body(i64)

define void @Checker.check_exhaustive_coverage(ptr %0, i64 %1, ptr %2, i1 %3, i1 %4, ptr %5) !dbg !332 {
entry:
  %self = alloca ptr, align 8, !dbg !330
  store ptr %0, ptr %self, align 8, !dbg !330
  %pos = alloca i64, align 8, !dbg !330
  store i64 %1, ptr %pos, align 8, !dbg !330
  %subject_type = alloca ptr, align 8, !dbg !330
  store ptr %2, ptr %subject_type, align 8, !dbg !330
  %has_true = alloca i64, align 8, !dbg !330
  %p.nat = zext i1 %3 to i64, !dbg !330
  store i64 %p.nat, ptr %has_true, align 8, !dbg !330
  %has_false = alloca i64, align 8, !dbg !330
  %p.nat1 = zext i1 %4 to i64, !dbg !330
  store i64 %p.nat1, ptr %has_false, align 8, !dbg !330
  %covered = alloca ptr, align 8, !dbg !330
  store ptr %5, ptr %covered, align 8, !dbg !330
  %subject_type2 = load ptr, ptr %subject_type, align 8, !dbg !330
  %v.i64 = ptrtoint ptr %subject_type2 to i64, !dbg !330
  %match.res = alloca i64, align 8, !dbg !330
  store i64 0, ptr %match.res, align 8, !dbg !330
  %is.null = icmp eq i64 %v.i64, 0, !dbg !330
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !330

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !330
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !330
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !330
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !330
  br label %tag.done, !dbg !330

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !330
  br label %tag.done, !dbg !330

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !330
  %ctor.ptr = call ptr @Type.Enum(), !dbg !330
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !330
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !330
  %ctag = zext i8 %ctag.i8 to i64, !dbg !330
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !330
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !330

match.end:                                        ; preds = %match.arm83, %match.arm76, %match.arm69, %merge53, %merge22
  %match.val = load i64, ptr %match.res, align 8, !dbg !342
  ret void, !dbg !342

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !330
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !330
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !330
  %missing = alloca i64, align 8, !dbg !343
  %call = call i64 @List.new(), !dbg !343
  store i64 %call, ptr %missing, align 8, !dbg !343
    #dbg_declare(ptr %missing, !334, !DIExpression(), !344)
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !345
  %fget = call i64 @EnumTypeInfo.__field_get_variants(ptr %xm.ptr), !dbg !345
  %variants = alloca i64, align 8, !dbg !345
  store i64 %fget, ptr %variants, align 8, !dbg !345
    #dbg_declare(ptr %variants, !335, !DIExpression(), !346)
  %call3 = call i64 @List.len(i64 %fget), !dbg !347
  %vcount = alloca i64, align 8, !dbg !347
  store i64 %call3, ptr %vcount, align 8, !dbg !347
    #dbg_declare(ptr %vcount, !336, !DIExpression(), !348)
  %vi = alloca i64, align 8, !dbg !349
  store i64 0, ptr %vi, align 8, !dbg !349
    #dbg_declare(ptr %vi, !337, !DIExpression(), !350)
  br label %while.cond, !dbg !351

match.next:                                       ; preds = %tag.done
  %ctor.ptr38 = call ptr @Type.Prim(), !dbg !352
  %ctag.ptr39 = getelementptr inbounds nuw %Type, ptr %ctor.ptr38, i32 0, i32 0, !dbg !352
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !352
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !352
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !352
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !352

while.cond:                                       ; preds = %merge, %match.arm
  %vi4 = load i64, ptr %vi, align 8, !dbg !351
  %lt = icmp slt i64 %vi4, %call3, !dbg !351
  %lt.i64 = zext i1 %lt to i64, !dbg !351
  %cond = trunc i64 %lt.i64 to i1, !dbg !351
  br i1 %cond, label %while.body, label %while.end, !dbg !351

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !353
  %idx = call i64 @List.__index(i64 %fget, i64 %vi5), !dbg !353
  %v = alloca i64, align 8, !dbg !353
  store i64 %idx, ptr %v, align 8, !dbg !353
    #dbg_declare(ptr %v, !338, !DIExpression(), !354)
  %call6 = call i64 @VariantInfo.__field_get_name(i64 %idx), !dbg !355
  %vname = alloca i64, align 8, !dbg !355
  store i64 %call6, ptr %vname, align 8, !dbg !355
    #dbg_declare(ptr %vname, !339, !DIExpression(), !356)
  %self7 = load i64, ptr %self, align 8, !dbg !355
  %covered8 = load i64, ptr %covered, align 8, !dbg !355
  %a.ptr = inttoptr i64 %self7 to ptr, !dbg !355
  %a.ptr9 = inttoptr i64 %covered8 to ptr, !dbg !355
  %a.ptr10 = inttoptr i64 %call6 to ptr, !dbg !355
  %call11 = call i1 @Checker.is_variant_covered(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !355
  %p.nat12 = zext i1 %call11 to i64, !dbg !355
  %eq = icmp eq i64 %p.nat12, 0, !dbg !355
  %eq.i64 = zext i1 %eq to i64, !dbg !355
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !355
  br i1 %cond13, label %then, label %else, !dbg !355

while.end:                                        ; preds = %while.cond
  %missing17 = load i64, ptr %missing, align 8, !dbg !357
  %call18 = call i64 @List.len(i64 %missing17), !dbg !357
  %gt = icmp sgt i64 %call18, 0, !dbg !357
  %gt.i64 = zext i1 %gt to i64, !dbg !357
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !357
  br i1 %cond19, label %then20, label %else21, !dbg !357

then:                                             ; preds = %while.body
  %missing14 = load i64, ptr %missing, align 8, !dbg !355
  %call15 = call i64 @List.push(i64 %missing14, i64 %call6), !dbg !355
  br label %merge, !dbg !355

else:                                             ; preds = %while.body
  br label %merge, !dbg !355

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !355
  %vi16 = load i64, ptr %vi, align 8, !dbg !357
  %add = add i64 %vi16, 1, !dbg !357
  store i64 %add, ptr %vi, align 8, !dbg !357
  br label %while.cond, !dbg !357

then20:                                           ; preds = %while.end
  %self23 = load i64, ptr %self, align 8, !dbg !352
  %missing24 = load i64, ptr %missing, align 8, !dbg !352
  %a.ptr25 = inttoptr i64 %self23 to ptr, !dbg !352
  %a.ptr26 = inttoptr i64 %missing24 to ptr, !dbg !352
  %call27 = call ptr @Checker.join_names(ptr %a.ptr25, ptr %a.ptr26), !dbg !352
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !352
  %missing_str = alloca i64, align 8, !dbg !352
  store i64 %r.nat, ptr %missing_str, align 8, !dbg !352
    #dbg_declare(ptr %missing_str, !340, !DIExpression(), !358)
  %self28 = load i64, ptr %self, align 8, !dbg !352
  %pos29 = load i64, ptr %pos, align 8, !dbg !352
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !352
  %fget31 = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr30), !dbg !352
  %a.ptr32 = inttoptr i64 %self28 to ptr, !dbg !352
  %a.ptr33 = inttoptr i64 %pos29 to ptr, !dbg !352
  %a.ptr34 = inttoptr i64 %fget31 to ptr, !dbg !352
  %a.ptr35 = inttoptr i64 %r.nat to ptr, !dbg !352
  call void @Checker.emit_non_exhaustive_enum(ptr %a.ptr32, ptr %a.ptr33, ptr %a.ptr34, ptr %a.ptr35), !dbg !352
  br label %merge22, !dbg !352

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !352

merge22:                                          ; preds = %else21, %then20
  %ifval36 = phi i64 [ 0, %then20 ], [ 0, %else21 ], !dbg !352
  store i64 %ifval36, ptr %match.res, align 8, !dbg !352
  br label %match.end, !dbg !352

match.arm37:                                      ; preds = %match.next
  %subj.ptr244 = inttoptr i64 %v.i64 to ptr, !dbg !352
  %pay.ptr45 = getelementptr inbounds nuw %Type, ptr %subj.ptr244, i32 0, i32 1, !dbg !352
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !352
  %xm.ptr47 = inttoptr i64 %payload46 to ptr, !dbg !352
  %fget48 = call i64 @PrimType.__field_get_name(ptr %xm.ptr47), !dbg !352
  %call49 = call i64 @str_eq(i64 %fget48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !352
  %cond50 = trunc i64 %call49 to i1, !dbg !352
  br i1 %cond50, label %then51, label %else52, !dbg !352

match.next43:                                     ; preds = %match.next
  %ctor.ptr70 = call ptr @Type.Void(), !dbg !352
  %ctag.ptr71 = getelementptr inbounds nuw %Type, ptr %ctor.ptr70, i32 0, i32 0, !dbg !352
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !352
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !352
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !352
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !352

then51:                                           ; preds = %match.arm37
  %self54 = load i64, ptr %self, align 8, !dbg !352
  %pos55 = load i64, ptr %pos, align 8, !dbg !352
  %has_true56 = load i64, ptr %has_true, align 8, !dbg !352
  %has_false57 = load i64, ptr %has_false, align 8, !dbg !352
  %a.ptr58 = inttoptr i64 %self54 to ptr, !dbg !352
  %a.ptr59 = inttoptr i64 %pos55 to ptr, !dbg !352
  %a.i1 = trunc i64 %has_true56 to i1, !dbg !352
  %a.i160 = trunc i64 %has_false57 to i1, !dbg !352
  call void @Checker.check_bool_exhaustive(ptr %a.ptr58, ptr %a.ptr59, i1 %a.i1, i1 %a.i160), !dbg !352
  br label %merge53, !dbg !352

else52:                                           ; preds = %match.arm37
  %self61 = load i64, ptr %self, align 8, !dbg !352
  %pos62 = load i64, ptr %pos, align 8, !dbg !352
  %xm.ptr63 = inttoptr i64 %payload46 to ptr, !dbg !352
  %fget64 = call i64 @PrimType.__field_get_name(ptr %xm.ptr63), !dbg !352
  %a.ptr65 = inttoptr i64 %self61 to ptr, !dbg !352
  %a.ptr66 = inttoptr i64 %pos62 to ptr, !dbg !352
  %a.ptr67 = inttoptr i64 %fget64 to ptr, !dbg !352
  call void @Checker.emit_wildcard_required(ptr %a.ptr65, ptr %a.ptr66, ptr %a.ptr67), !dbg !352
  br label %merge53, !dbg !352

merge53:                                          ; preds = %else52, %then51
  %ifval68 = phi i64 [ 0, %then51 ], [ 0, %else52 ], !dbg !352
  store i64 %ifval68, ptr %match.res, align 8, !dbg !352
  br label %match.end, !dbg !352

match.arm69:                                      ; preds = %match.next43
  br label %match.end, !dbg !352

match.next75:                                     ; preds = %match.next43
  %ctor.ptr77 = call ptr @Type.Error(), !dbg !352
  %ctag.ptr78 = getelementptr inbounds nuw %Type, ptr %ctor.ptr77, i32 0, i32 0, !dbg !352
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !352
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !352
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !352
  br i1 %match.cmp81, label %match.arm76, label %match.next82, !dbg !352

match.arm76:                                      ; preds = %match.next75
  br label %match.end, !dbg !352

match.next82:                                     ; preds = %match.next75
  br label %match.arm83, !dbg !352

match.arm83:                                      ; preds = %match.next82
  %subject_type84 = load ptr, ptr %subject_type, align 8, !dbg !342
  %v.i6485 = ptrtoint ptr %subject_type84 to i64, !dbg !342
  %call86 = call i64 @type_name(i64 %v.i6485), !dbg !342
  %tname = alloca i64, align 8, !dbg !342
  store i64 %call86, ptr %tname, align 8, !dbg !342
    #dbg_declare(ptr %tname, !341, !DIExpression(), !359)
  %self87 = load i64, ptr %self, align 8, !dbg !342
  %pos88 = load i64, ptr %pos, align 8, !dbg !342
  %a.ptr89 = inttoptr i64 %self87 to ptr, !dbg !342
  %a.ptr90 = inttoptr i64 %pos88 to ptr, !dbg !342
  %a.ptr91 = inttoptr i64 %call86 to ptr, !dbg !342
  call void @Checker.emit_wildcard_required(ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91), !dbg !342
  store i64 0, ptr %match.res, align 8, !dbg !342
  br label %match.end, !dbg !342
}

declare ptr @Expr.Block(i64)

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @Checker.__field_set_in_unsafe_depth(i64, i64)

declare ptr @Expr.Range(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare ptr @Expr.Closure(i64)

declare ptr @Expr.Spread(i64)

declare i64 @SpreadExpr.__field_get_x(i64)

declare i64 @Expr.Await()

declare i64 @AwaitExpr.__field_get_inner(i64)

declare ptr @Expr.BitSlice(i64)

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @type_name(i64)

declare i64 @BitSliceExpr.__field_get_dot_pos(i64)

declare ptr @Type.Enum(i64)

declare i64 @EnumTypeInfo.__field_get_variants(i64)

declare i64 @VariantInfo.__field_get_name(i64)

define i1 @Checker.is_variant_covered(ptr %0, ptr %1, ptr %2) !dbg !360 {
entry:
  %self = alloca ptr, align 8, !dbg !342
  store ptr %0, ptr %self, align 8, !dbg !342
  %covered = alloca ptr, align 8, !dbg !342
  store ptr %1, ptr %covered, align 8, !dbg !342
  %name = alloca ptr, align 8, !dbg !342
  store ptr %2, ptr %name, align 8, !dbg !342
  %covered1 = load i64, ptr %covered, align 8, !dbg !365
  %call = call i64 @List.len(i64 %covered1), !dbg !365
  %count = alloca i64, align 8, !dbg !365
  store i64 %call, ptr %count, align 8, !dbg !365
    #dbg_declare(ptr %count, !362, !DIExpression(), !366)
  %i = alloca i64, align 8, !dbg !367
  store i64 0, ptr %i, align 8, !dbg !367
    #dbg_declare(ptr %i, !363, !DIExpression(), !368)
  br label %while.cond, !dbg !369

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !369
  %lt = icmp slt i64 %i2, %call, !dbg !369
  %lt.i64 = zext i1 %lt to i64, !dbg !369
  %cond = trunc i64 %lt.i64 to i1, !dbg !369
  br i1 %cond, label %while.body, label %while.end, !dbg !369

while.body:                                       ; preds = %while.cond
  %covered3 = load i64, ptr %covered, align 8, !dbg !370
  %i4 = load i64, ptr %i, align 8, !dbg !370
  %idx = call i64 @List.__index(i64 %covered3, i64 %i4), !dbg !370
  %c = alloca i64, align 8, !dbg !370
  store i64 %idx, ptr %c, align 8, !dbg !370
    #dbg_declare(ptr %c, !364, !DIExpression(), !371)
  %name5 = load ptr, ptr %name, align 8, !dbg !370
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !370
  %call6 = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !370
  %cond7 = trunc i64 %call6 to i1, !dbg !370
  br i1 %cond7, label %then, label %else, !dbg !370

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !372

then:                                             ; preds = %while.body
  ret i1 true, !dbg !373

else:                                             ; preds = %while.body
  br label %merge, !dbg !373

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !374
  %add = add i64 %i8, 1, !dbg !374
  store i64 %add, ptr %i, align 8, !dbg !374
  br label %while.cond, !dbg !374
}

define ptr @Checker.join_names(ptr %0, ptr %1) !dbg !315 {
entry:
  %self = alloca ptr, align 8, !dbg !372
  store ptr %0, ptr %self, align 8, !dbg !372
  %names = alloca ptr, align 8, !dbg !372
  store ptr %1, ptr %names, align 8, !dbg !372
  %result = alloca ptr, align 8, !dbg !375
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !375
    #dbg_declare(ptr %result, !317, !DIExpression(), !376)
  %names1 = load i64, ptr %names, align 8, !dbg !377
  %call = call i64 @List.len(i64 %names1), !dbg !377
  %count = alloca i64, align 8, !dbg !377
  store i64 %call, ptr %count, align 8, !dbg !377
    #dbg_declare(ptr %count, !318, !DIExpression(), !378)
  %i = alloca i64, align 8, !dbg !379
  store i64 0, ptr %i, align 8, !dbg !379
    #dbg_declare(ptr %i, !319, !DIExpression(), !380)
  br label %while.cond, !dbg !381

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !381
  %lt = icmp slt i64 %i2, %call, !dbg !381
  %lt.i64 = zext i1 %lt to i64, !dbg !381
  %cond = trunc i64 %lt.i64 to i1, !dbg !381
  br i1 %cond, label %while.body, label %while.end, !dbg !381

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !381
  %gt = icmp sgt i64 %i3, 0, !dbg !381
  %gt.i64 = zext i1 %gt to i64, !dbg !381
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !381
  br i1 %cond4, label %then, label %else, !dbg !381

while.end:                                        ; preds = %while.cond
  %result16 = load ptr, ptr %result, align 8, !dbg !314
  %v.i6417 = ptrtoint ptr %result16 to i64, !dbg !314
  %ret.ptr = inttoptr i64 %v.i6417 to ptr, !dbg !314
  ret ptr %ret.ptr, !dbg !314

then:                                             ; preds = %while.body
  %result5 = load ptr, ptr %result, align 8, !dbg !382
  %v.i64 = ptrtoint ptr %result5 to i64, !dbg !382
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !382
  %call6 = call ptr @__vela_string_concat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !382
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !382
  store i64 %r.nat, ptr %result, align 8, !dbg !382
  br label %merge, !dbg !382

else:                                             ; preds = %while.body
  br label %merge, !dbg !382

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ 0, %else ], !dbg !382
  %result7 = load ptr, ptr %result, align 8, !dbg !383
  %v.i648 = ptrtoint ptr %result7 to i64, !dbg !383
  %names9 = load i64, ptr %names, align 8, !dbg !383
  %i10 = load i64, ptr %i, align 8, !dbg !383
  %idx = call i64 @List.__index(i64 %names9, i64 %i10), !dbg !383
  %a.ptr11 = inttoptr i64 %v.i648 to ptr, !dbg !383
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !383
  %call13 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr %a.ptr12), !dbg !383
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !383
  store i64 %r.nat14, ptr %result, align 8, !dbg !383
  %i15 = load i64, ptr %i, align 8, !dbg !384
  %add = add i64 %i15, 1, !dbg !384
  store i64 %add, ptr %i, align 8, !dbg !384
  br label %while.cond, !dbg !384
}

define void @Checker.emit_non_exhaustive_enum(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !385 {
entry:
  %self = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %self, align 8, !dbg !314
  %pos = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %pos, align 8, !dbg !314
  %enum_name = alloca ptr, align 8, !dbg !314
  store ptr %2, ptr %enum_name, align 8, !dbg !314
  %missing = alloca ptr, align 8, !dbg !314
  store ptr %3, ptr %missing, align 8, !dbg !314
  %self1 = load i64, ptr %self, align 8, !dbg !314
  %pos2 = load i64, ptr %pos, align 8, !dbg !314
  %enum_name3 = load ptr, ptr %enum_name, align 8, !dbg !314
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %enum_name3), !dbg !314
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !314
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !314
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !314
  %missing6 = load ptr, ptr %missing, align 8, !dbg !314
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %missing6), !dbg !314
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !314
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i648), !dbg !314
  ret void, !dbg !314
}

declare i64 @EnumTypeInfo.__field_get_name(i64)

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

define void @Checker.check_bool_exhaustive(ptr %0, i64 %1, i1 %2, i1 %3) !dbg !386 {
entry:
  %self = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %self, align 8, !dbg !314
  %pos = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %pos, align 8, !dbg !314
  %has_true = alloca i64, align 8, !dbg !314
  %p.nat = zext i1 %2 to i64, !dbg !314
  store i64 %p.nat, ptr %has_true, align 8, !dbg !314
  %has_false = alloca i64, align 8, !dbg !314
  %p.nat1 = zext i1 %3 to i64, !dbg !314
  store i64 %p.nat1, ptr %has_false, align 8, !dbg !314
  %has_true2 = load i64, ptr %has_true, align 8, !dbg !314
  %eq = icmp eq i64 %has_true2, 0, !dbg !314
  %eq.i64 = zext i1 %eq to i64, !dbg !314
  %cond = trunc i64 %eq.i64 to i1, !dbg !314
  br i1 %cond, label %then, label %else, !dbg !314

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !314
  %pos4 = load i64, ptr %pos, align 8, !dbg !314
  %call = call i64 @Checker.error(i64 %self3, i64 %pos4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !314
  br label %merge, !dbg !314

else:                                             ; preds = %entry
  br label %merge, !dbg !314

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !314
  %has_false5 = load i64, ptr %has_false, align 8, !dbg !314
  %eq6 = icmp eq i64 %has_false5, 0, !dbg !314
  %eq.i647 = zext i1 %eq6 to i64, !dbg !314
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !314
  br i1 %cond8, label %then9, label %else10, !dbg !314

then9:                                            ; preds = %merge
  %self12 = load i64, ptr %self, align 8, !dbg !314
  %pos13 = load i64, ptr %pos, align 8, !dbg !314
  %call14 = call i64 @Checker.error(i64 %self12, i64 %pos13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !314
  br label %merge11, !dbg !314

else10:                                           ; preds = %merge
  br label %merge11, !dbg !314

merge11:                                          ; preds = %else10, %then9
  %ifval15 = phi i64 [ %call14, %then9 ], [ 0, %else10 ], !dbg !314
  ret void, !dbg !314
}

define void @Checker.emit_wildcard_required(ptr %0, i64 %1, ptr %2) !dbg !387 {
entry:
  %self = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %self, align 8, !dbg !314
  %pos = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %pos, align 8, !dbg !314
  %tname = alloca ptr, align 8, !dbg !314
  store ptr %2, ptr %tname, align 8, !dbg !314
  %self1 = load i64, ptr %self, align 8, !dbg !314
  %pos2 = load i64, ptr %pos, align 8, !dbg !314
  %tname3 = load ptr, ptr %tname, align 8, !dbg !314
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %tname3), !dbg !314
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !314
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !314
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !314
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i645), !dbg !314
  ret void, !dbg !314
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
!6 = !DILocalVariable(name: "from_rank", scope: !2, file: !1, line: 23, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "to_rank", scope: !2, file: !1, line: 24, type: !7)
!9 = !DILocation(line: 23, column: 9, scope: !2)
!10 = !DILocation(line: 23, scope: !2)
!11 = !DILocation(line: 24, column: 9, scope: !2)
!12 = !DILocation(line: 24, scope: !2)
!13 = !DILocation(line: 26, column: 29, scope: !2)
!14 = !DILocation(line: 27, column: 27, scope: !2)
!15 = !DILocation(line: 29, column: 25, scope: !2)
!16 = !DILocation(line: 31, column: 34, scope: !2)
!17 = !DILocation(line: 33, column: 35, scope: !2)
!18 = !DILocation(line: 34, column: 9, scope: !2)
!19 = distinct !DISubprogram(name: "Checker.int_rank", linkageName: "Checker.int_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 38, column: 27, scope: !19)
!21 = !DILocation(line: 39, column: 27, scope: !19)
!22 = !DILocation(line: 40, column: 28, scope: !19)
!23 = !DILocation(line: 41, column: 28, scope: !19)
!24 = !DILocation(line: 42, column: 28, scope: !19)
!25 = !DILocation(line: 43, column: 28, scope: !19)
!26 = !DILocation(line: 44, column: 28, scope: !19)
!27 = !DILocation(line: 45, column: 28, scope: !19)
!28 = !DILocation(line: 46, column: 28, scope: !19)
!29 = !DILocation(line: 47, column: 28, scope: !19)
!30 = !DILocation(line: 48, column: 9, scope: !19)
!31 = distinct !DISubprogram(name: "Checker.check_block", linkageName: "Checker.check_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = distinct !DISubprogram(name: "Checker.check_expr_block", linkageName: "Checker.check_expr_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36, !37}
!34 = !DILocalVariable(name: "slist", scope: !32, file: !1, line: 60, type: !7)
!35 = !DILocalVariable(name: "scount", scope: !32, file: !1, line: 61, type: !7)
!36 = !DILocalVariable(name: "si", scope: !32, file: !1, line: 62, type: !7)
!37 = !DILocalVariable(name: "s", scope: !32, file: !1, line: 64, type: !7)
!38 = !DILocation(line: 60, column: 9, scope: !32)
!39 = !DILocation(line: 60, scope: !32)
!40 = !DILocation(line: 61, column: 9, scope: !32)
!41 = !DILocation(line: 61, scope: !32)
!42 = !DILocation(line: 62, column: 9, scope: !32)
!43 = !DILocation(line: 62, scope: !32)
!44 = !DILocation(line: 63, column: 9, scope: !32)
!45 = !DILocation(line: 64, column: 13, scope: !32)
!46 = !DILocation(line: 64, scope: !32)
!47 = !DILocation(line: 66, column: 16, scope: !32)
!48 = distinct !DISubprogram(name: "Checker.check_stmt", linkageName: "Checker.check_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = distinct !DISubprogram(name: "Checker.check_expr_stmt", linkageName: "Checker.check_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66}
!51 = !DILocalVariable(name: "vt", scope: !49, file: !1, line: 80, type: !7)
!52 = !DILocalVariable(name: "ret_copy", scope: !49, file: !1, line: 81, type: !7)
!53 = !DILocalVariable(name: "is_mut", scope: !49, file: !1, line: 96, type: !7)
!54 = !DILocalVariable(name: "exists", scope: !49, file: !1, line: 103, type: !7)
!55 = !DILocalVariable(name: "decl_type", scope: !49, file: !1, line: 118, type: !7)
!56 = !DILocalVariable(name: "val_type", scope: !49, file: !1, line: 127, type: !7)
!57 = !DILocalVariable(name: "decl_type", scope: !49, file: !1, line: 145, type: !7)
!58 = !DILocalVariable(name: "val_type", scope: !49, file: !1, line: 152, type: !7)
!59 = !DILocalVariable(name: "saved_loop", scope: !49, file: !1, line: 171, type: !7)
!60 = !DILocalVariable(name: "iter_expr", scope: !49, file: !1, line: 177, type: !7)
!61 = !DILocalVariable(name: "iter_name", scope: !49, file: !1, line: 178, type: !7)
!62 = !DILocalVariable(name: "r_start", scope: !49, file: !1, line: 186, type: !7)
!63 = !DILocalVariable(name: "r_end", scope: !49, file: !1, line: 187, type: !7)
!64 = !DILocalVariable(name: "r_name", scope: !49, file: !1, line: 188, type: !7)
!65 = !DILocalVariable(name: "cond_type", scope: !49, file: !1, line: 197, type: !7)
!66 = !DILocalVariable(name: "bool_t", scope: !49, file: !1, line: 198, type: !7)
!67 = !DILocation(line: 207, column: 30, scope: !49)
!68 = !DILocation(line: 81, column: 25, scope: !49)
!69 = !DILocation(line: 80, column: 25, scope: !49)
!70 = !DILocation(line: 80, scope: !49)
!71 = !DILocation(line: 81, scope: !49)
!72 = !DILocation(line: 103, column: 33, scope: !49)
!73 = !DILocation(line: 96, column: 25, scope: !49)
!74 = !DILocation(line: 96, scope: !49)
!75 = !DILocation(line: 103, scope: !49)
!76 = !DILocation(line: 118, column: 17, scope: !49)
!77 = !DILocation(line: 118, scope: !49)
!78 = !DILocation(line: 135, column: 43, scope: !49)
!79 = !DILocation(line: 121, column: 35, scope: !49)
!80 = !DILocation(line: 127, column: 25, scope: !49)
!81 = !DILocation(line: 127, scope: !49)
!82 = !DILocation(line: 145, column: 17, scope: !49)
!83 = !DILocation(line: 145, scope: !49)
!84 = !DILocation(line: 160, column: 35, scope: !49)
!85 = !DILocation(line: 148, column: 35, scope: !49)
!86 = !DILocation(line: 152, column: 17, scope: !49)
!87 = !DILocation(line: 152, scope: !49)
!88 = !DILocation(line: 171, column: 17, scope: !49)
!89 = !DILocation(line: 171, scope: !49)
!90 = !DILocation(line: 172, column: 30, scope: !49)
!91 = !DILocation(line: 178, column: 25, scope: !49)
!92 = !DILocation(line: 177, column: 25, scope: !49)
!93 = !DILocation(line: 177, scope: !49)
!94 = !DILocation(line: 178, scope: !49)
!95 = !DILocation(line: 188, column: 25, scope: !49)
!96 = !DILocation(line: 186, column: 25, scope: !49)
!97 = !DILocation(line: 186, scope: !49)
!98 = !DILocation(line: 187, column: 25, scope: !49)
!99 = !DILocation(line: 187, scope: !49)
!100 = !DILocation(line: 188, scope: !49)
!101 = !DILocation(line: 198, column: 25, scope: !49)
!102 = !DILocation(line: 197, column: 25, scope: !49)
!103 = !DILocation(line: 197, scope: !49)
!104 = !DILocation(line: 198, scope: !49)
!105 = distinct !DISubprogram(name: "Checker.check_expr", linkageName: "Checker.check_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154}
!107 = !DILocalVariable(name: "local", scope: !105, file: !1, line: 243, type: !7)
!108 = !DILocalVariable(name: "ty", scope: !105, file: !1, line: 251, type: !7)
!109 = !DILocalVariable(name: "fi", scope: !105, file: !1, line: 259, type: !7)
!110 = !DILocalVariable(name: "lt", scope: !105, file: !1, line: 284, type: !7)
!111 = !DILocalVariable(name: "rt", scope: !105, file: !1, line: 285, type: !7)
!112 = !DILocalVariable(name: "bool_t", scope: !105, file: !1, line: 292, type: !7)
!113 = !DILocalVariable(name: "bool_t", scope: !105, file: !1, line: 302, type: !7)
!114 = !DILocalVariable(name: "xt", scope: !105, file: !1, line: 335, type: !7)
!115 = !DILocalVariable(name: "bool_t", scope: !105, file: !1, line: 338, type: !7)
!116 = !DILocalVariable(name: "callee_stackless", scope: !105, file: !1, line: 369, type: !7)
!117 = !DILocalVariable(name: "recv_type", scope: !105, file: !1, line: 393, type: !7)
!118 = !DILocalVariable(name: "type_lookup", scope: !105, file: !1, line: 402, type: !7)
!119 = !DILocalVariable(name: "found", scope: !105, file: !1, line: 420, type: !7)
!120 = !DILocalVariable(name: "ta_list", scope: !105, file: !1, line: 424, type: !7)
!121 = !DILocalVariable(name: "ta_count", scope: !105, file: !1, line: 425, type: !7)
!122 = !DILocalVariable(name: "tai", scope: !105, file: !1, line: 426, type: !7)
!123 = !DILocalVariable(name: "ta", scope: !105, file: !1, line: 428, type: !7)
!124 = !DILocalVariable(name: "concrete", scope: !105, file: !1, line: 429, type: !7)
!125 = !DILocalVariable(name: "callee_effects", scope: !105, file: !1, line: 436, type: !7)
!126 = !DILocalVariable(name: "callee_eff_count", scope: !105, file: !1, line: 437, type: !7)
!127 = !DILocalVariable(name: "ei", scope: !105, file: !1, line: 438, type: !7)
!128 = !DILocalVariable(name: "eff", scope: !105, file: !1, line: 440, type: !7)
!129 = !DILocalVariable(name: "is_foreign", scope: !105, file: !1, line: 451, type: !7)
!130 = !DILocalVariable(name: "xt", scope: !105, file: !1, line: 473, type: !7)
!131 = !DILocalVariable(name: "base_type", scope: !105, file: !1, line: 479, type: !7)
!132 = !DILocalVariable(name: "index_type", scope: !105, file: !1, line: 480, type: !7)
!133 = !DILocalVariable(name: "base_type", scope: !105, file: !1, line: 485, type: !7)
!134 = !DILocalVariable(name: "low_type", scope: !105, file: !1, line: 486, type: !7)
!135 = !DILocalVariable(name: "high_type", scope: !105, file: !1, line: 487, type: !7)
!136 = !DILocalVariable(name: "left", scope: !105, file: !1, line: 508, type: !7)
!137 = !DILocalVariable(name: "found", scope: !105, file: !1, line: 515, type: !7)
!138 = !DILocalVariable(name: "cond_type", scope: !105, file: !1, line: 534, type: !7)
!139 = !DILocalVariable(name: "bool_t", scope: !105, file: !1, line: 535, type: !7)
!140 = !DILocalVariable(name: "subject_type", scope: !105, file: !1, line: 553, type: !7)
!141 = !DILocalVariable(name: "has_wildcard", scope: !105, file: !1, line: 556, type: !7)
!142 = !DILocalVariable(name: "has_true", scope: !105, file: !1, line: 557, type: !7)
!143 = !DILocalVariable(name: "has_false", scope: !105, file: !1, line: 558, type: !7)
!144 = !DILocalVariable(name: "covered", scope: !105, file: !1, line: 559, type: !7)
!145 = !DILocalVariable(name: "pat", scope: !105, file: !1, line: 562, type: !7)
!146 = !DILocalVariable(name: "has_binding", scope: !105, file: !1, line: 563, type: !7)
!147 = !DILocalVariable(name: "bval", scope: !105, file: !1, line: 570, type: !7)
!148 = !DILocalVariable(name: "body", scope: !105, file: !1, line: 594, type: !7)
!149 = !DILocalVariable(name: "body", scope: !105, file: !1, line: 609, type: !7)
!150 = !DILocalVariable(name: "inner", scope: !105, file: !1, line: 630, type: !7)
!151 = !DILocalVariable(name: "x_ty", scope: !105, file: !1, line: 636, type: !7)
!152 = !DILocalVariable(name: "hi_ty", scope: !105, file: !1, line: 637, type: !7)
!153 = !DILocalVariable(name: "lo_ty", scope: !105, file: !1, line: 638, type: !7)
!154 = !DILocalVariable(name: "xtn", scope: !105, file: !1, line: 640, type: !7)
!155 = !DILocation(line: 647, column: 17, scope: !105)
!156 = !DILocation(line: 267, column: 25, scope: !105)
!157 = !DILocation(line: 240, column: 21, scope: !105)
!158 = !DILocation(line: 243, column: 17, scope: !105)
!159 = !DILocation(line: 243, scope: !105)
!160 = !DILocation(line: 246, column: 25, scope: !105)
!161 = !DILocation(line: 251, column: 17, scope: !105)
!162 = !DILocation(line: 251, scope: !105)
!163 = !DILocation(line: 254, column: 25, scope: !105)
!164 = !DILocation(line: 259, column: 17, scope: !105)
!165 = !DILocation(line: 259, scope: !105)
!166 = !DILocation(line: 263, column: 25, scope: !105)
!167 = !DILocation(line: 272, column: 17, scope: !105)
!168 = !DILocation(line: 275, column: 17, scope: !105)
!169 = !DILocation(line: 278, column: 17, scope: !105)
!170 = !DILocation(line: 281, column: 17, scope: !105)
!171 = !DILocation(line: 284, column: 17, scope: !105)
!172 = !DILocation(line: 284, scope: !105)
!173 = !DILocation(line: 285, column: 17, scope: !105)
!174 = !DILocation(line: 285, scope: !105)
!175 = !DILocation(line: 332, column: 17, scope: !105)
!176 = !DILocation(line: 324, column: 41, scope: !105)
!177 = !DILocation(line: 292, column: 25, scope: !105)
!178 = !DILocation(line: 292, scope: !105)
!179 = !DILocation(line: 299, column: 25, scope: !105)
!180 = !DILocation(line: 302, column: 25, scope: !105)
!181 = !DILocation(line: 302, scope: !105)
!182 = !DILocation(line: 309, column: 25, scope: !105)
!183 = !DILocation(line: 314, column: 25, scope: !105)
!184 = !DILocation(line: 319, column: 25, scope: !105)
!185 = !DILocation(line: 321, column: 39, scope: !105)
!186 = !DILocation(line: 322, column: 39, scope: !105)
!187 = !DILocation(line: 323, column: 41, scope: !105)
!188 = !DILocation(line: 335, column: 17, scope: !105)
!189 = !DILocation(line: 335, scope: !105)
!190 = !DILocation(line: 351, column: 25, scope: !105)
!191 = !DILocation(line: 338, column: 25, scope: !105)
!192 = !DILocation(line: 338, scope: !105)
!193 = !DILocation(line: 342, column: 25, scope: !105)
!194 = !DILocation(line: 345, column: 25, scope: !105)
!195 = !DILocation(line: 348, column: 25, scope: !105)
!196 = !DILocation(line: 468, column: 25, scope: !105)
!197 = !DILocation(line: 369, column: 33, scope: !105)
!198 = !DILocation(line: 361, column: 62, scope: !105)
!199 = !DILocation(line: 364, column: 47, scope: !105)
!200 = !DILocation(line: 369, scope: !105)
!201 = !DILocation(line: 417, column: 25, scope: !105)
!202 = !DILocation(line: 406, column: 53, scope: !105)
!203 = !DILocation(line: 393, column: 33, scope: !105)
!204 = !DILocation(line: 393, scope: !105)
!205 = !DILocation(line: 397, column: 45, scope: !105)
!206 = !DILocation(line: 402, column: 41, scope: !105)
!207 = !DILocation(line: 402, scope: !105)
!208 = !DILocation(line: 420, column: 25, scope: !105)
!209 = !DILocation(line: 420, scope: !105)
!210 = !DILocation(line: 463, column: 33, scope: !105)
!211 = !DILocation(line: 424, column: 33, scope: !105)
!212 = !DILocation(line: 424, scope: !105)
!213 = !DILocation(line: 425, column: 33, scope: !105)
!214 = !DILocation(line: 425, scope: !105)
!215 = !DILocation(line: 426, column: 33, scope: !105)
!216 = !DILocation(line: 426, scope: !105)
!217 = !DILocation(line: 427, column: 33, scope: !105)
!218 = !DILocation(line: 460, column: 33, scope: !105)
!219 = !DILocation(line: 428, column: 37, scope: !105)
!220 = !DILocation(line: 428, scope: !105)
!221 = !DILocation(line: 429, column: 37, scope: !105)
!222 = !DILocation(line: 429, scope: !105)
!223 = !DILocation(line: 436, column: 33, scope: !105)
!224 = !DILocation(line: 436, scope: !105)
!225 = !DILocation(line: 437, column: 33, scope: !105)
!226 = !DILocation(line: 437, scope: !105)
!227 = !DILocation(line: 438, column: 33, scope: !105)
!228 = !DILocation(line: 438, scope: !105)
!229 = !DILocation(line: 439, column: 33, scope: !105)
!230 = !DILocation(line: 433, column: 41, scope: !105)
!231 = !DILocation(line: 440, column: 37, scope: !105)
!232 = !DILocation(line: 440, scope: !105)
!233 = !DILocation(line: 444, column: 40, scope: !105)
!234 = !DILocation(line: 451, column: 33, scope: !105)
!235 = !DILocation(line: 451, scope: !105)
!236 = !DILocation(line: 473, column: 17, scope: !105)
!237 = !DILocation(line: 473, scope: !105)
!238 = !DILocation(line: 476, column: 17, scope: !105)
!239 = !DILocation(line: 479, column: 17, scope: !105)
!240 = !DILocation(line: 479, scope: !105)
!241 = !DILocation(line: 480, column: 17, scope: !105)
!242 = !DILocation(line: 480, scope: !105)
!243 = !DILocation(line: 482, column: 17, scope: !105)
!244 = !DILocation(line: 485, column: 17, scope: !105)
!245 = !DILocation(line: 485, scope: !105)
!246 = !DILocation(line: 486, column: 17, scope: !105)
!247 = !DILocation(line: 486, scope: !105)
!248 = !DILocation(line: 487, column: 17, scope: !105)
!249 = !DILocation(line: 487, scope: !105)
!250 = !DILocation(line: 501, column: 17, scope: !105)
!251 = !DILocation(line: 490, column: 34, scope: !105)
!252 = !DILocation(line: 496, column: 35, scope: !105)
!253 = !DILocation(line: 505, column: 17, scope: !105)
!254 = !DILocation(line: 508, column: 17, scope: !105)
!255 = !DILocation(line: 508, scope: !105)
!256 = !DILocation(line: 510, column: 17, scope: !105)
!257 = !DILocation(line: 515, column: 17, scope: !105)
!258 = !DILocation(line: 515, scope: !105)
!259 = !DILocation(line: 521, column: 25, scope: !105)
!260 = !DILocation(line: 518, column: 25, scope: !105)
!261 = !DILocation(line: 527, column: 17, scope: !105)
!262 = !DILocation(line: 546, column: 17, scope: !105)
!263 = !DILocation(line: 534, column: 17, scope: !105)
!264 = !DILocation(line: 534, scope: !105)
!265 = !DILocation(line: 535, column: 17, scope: !105)
!266 = !DILocation(line: 535, scope: !105)
!267 = !DILocation(line: 602, column: 17, scope: !105)
!268 = !DILocation(line: 553, column: 17, scope: !105)
!269 = !DILocation(line: 553, scope: !105)
!270 = !DILocation(line: 556, column: 17, scope: !105)
!271 = !DILocation(line: 556, scope: !105)
!272 = !DILocation(line: 557, column: 17, scope: !105)
!273 = !DILocation(line: 557, scope: !105)
!274 = !DILocation(line: 558, column: 17, scope: !105)
!275 = !DILocation(line: 558, scope: !105)
!276 = !DILocation(line: 559, column: 17, scope: !105)
!277 = !DILocation(line: 559, scope: !105)
!278 = !DILocation(line: 561, column: 17, scope: !105)
!279 = !DILocation(line: 562, column: 21, scope: !105)
!280 = !DILocation(line: 562, scope: !105)
!281 = !DILocation(line: 563, column: 21, scope: !105)
!282 = !DILocation(line: 563, scope: !105)
!283 = !DILocation(line: 594, column: 25, scope: !105)
!284 = !DILocation(line: 578, column: 41, scope: !105)
!285 = !DILocation(line: 567, column: 68, scope: !105)
!286 = !DILocation(line: 570, column: 29, scope: !105)
!287 = !DILocation(line: 570, scope: !105)
!288 = !DILocation(line: 572, column: 58, scope: !105)
!289 = !DILocation(line: 571, column: 56, scope: !105)
!290 = !DILocation(line: 594, scope: !105)
!291 = !DILocation(line: 606, column: 17, scope: !105)
!292 = !DILocation(line: 609, column: 17, scope: !105)
!293 = !DILocation(line: 609, scope: !105)
!294 = !DILocation(line: 610, column: 38, scope: !105)
!295 = !DILocation(line: 612, column: 38, scope: !105)
!296 = !DILocation(line: 613, column: 17, scope: !105)
!297 = !DILocation(line: 618, column: 17, scope: !105)
!298 = !DILocation(line: 622, column: 17, scope: !105)
!299 = !DILocation(line: 625, column: 17, scope: !105)
!300 = !DILocation(line: 630, column: 17, scope: !105)
!301 = !DILocation(line: 630, scope: !105)
!302 = !DILocation(line: 631, column: 17, scope: !105)
!303 = !DILocation(line: 636, column: 17, scope: !105)
!304 = !DILocation(line: 636, scope: !105)
!305 = !DILocation(line: 637, column: 17, scope: !105)
!306 = !DILocation(line: 637, scope: !105)
!307 = !DILocation(line: 638, column: 17, scope: !105)
!308 = !DILocation(line: 638, scope: !105)
!309 = !DILocation(line: 640, column: 17, scope: !105)
!310 = !DILocation(line: 640, scope: !105)
!311 = distinct !DISubprogram(name: "Checker.check_unused_result", linkageName: "Checker.check_unused_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !312)
!312 = !{!313}
!313 = !DILocalVariable(name: "kind", scope: !311, file: !1, line: 752, type: !7)
!314 = !DILocation(line: 725, column: 9, scope: !315)
!315 = distinct !DISubprogram(name: "Checker.join_names", linkageName: "Checker.join_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !316)
!316 = !{!317, !318, !319}
!317 = !DILocalVariable(name: "result", scope: !315, file: !1, line: 715, type: !7)
!318 = !DILocalVariable(name: "count", scope: !315, file: !1, line: 716, type: !7)
!319 = !DILocalVariable(name: "i", scope: !315, file: !1, line: 717, type: !7)
!320 = !DILocation(line: 764, column: 29, scope: !311)
!321 = !DILocation(line: 752, column: 25, scope: !311)
!322 = !DILocation(line: 752, scope: !311)
!323 = !DILocation(line: 753, column: 51, scope: !311)
!324 = !DILocation(line: 756, column: 29, scope: !311)
!325 = !DILocation(line: 760, column: 29, scope: !311)
!326 = distinct !DISubprogram(name: "Checker.emit_effect_error", linkageName: "Checker.emit_effect_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!327 = distinct !DISubprogram(name: "Checker.emit_ffi_unsafe_error", linkageName: "Checker.emit_ffi_unsafe_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !328)
!328 = !{!329}
!329 = !DILocalVariable(name: "msg", scope: !327, file: !1, line: 659, type: !7)
!330 = !DILocation(line: 659, column: 9, scope: !327)
!331 = !DILocation(line: 659, scope: !327)
!332 = distinct !DISubprogram(name: "Checker.check_exhaustive_coverage", linkageName: "Checker.check_exhaustive_coverage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334, !335, !336, !337, !338, !339, !340, !341}
!334 = !DILocalVariable(name: "missing", scope: !332, file: !1, line: 670, type: !7)
!335 = !DILocalVariable(name: "variants", scope: !332, file: !1, line: 671, type: !7)
!336 = !DILocalVariable(name: "vcount", scope: !332, file: !1, line: 672, type: !7)
!337 = !DILocalVariable(name: "vi", scope: !332, file: !1, line: 673, type: !7)
!338 = !DILocalVariable(name: "v", scope: !332, file: !1, line: 675, type: !7)
!339 = !DILocalVariable(name: "vname", scope: !332, file: !1, line: 676, type: !7)
!340 = !DILocalVariable(name: "missing_str", scope: !332, file: !1, line: 683, type: !7)
!341 = !DILocalVariable(name: "tname", scope: !332, file: !1, line: 697, type: !7)
!342 = !DILocation(line: 697, column: 17, scope: !332)
!343 = !DILocation(line: 670, column: 17, scope: !332)
!344 = !DILocation(line: 670, scope: !332)
!345 = !DILocation(line: 671, column: 17, scope: !332)
!346 = !DILocation(line: 671, scope: !332)
!347 = !DILocation(line: 672, column: 17, scope: !332)
!348 = !DILocation(line: 672, scope: !332)
!349 = !DILocation(line: 673, column: 17, scope: !332)
!350 = !DILocation(line: 673, scope: !332)
!351 = !DILocation(line: 674, column: 17, scope: !332)
!352 = !DILocation(line: 683, column: 21, scope: !332)
!353 = !DILocation(line: 675, column: 21, scope: !332)
!354 = !DILocation(line: 675, scope: !332)
!355 = !DILocation(line: 676, column: 21, scope: !332)
!356 = !DILocation(line: 676, scope: !332)
!357 = !DILocation(line: 680, column: 24, scope: !332)
!358 = !DILocation(line: 683, scope: !332)
!359 = !DILocation(line: 697, scope: !332)
!360 = distinct !DISubprogram(name: "Checker.is_variant_covered", linkageName: "Checker.is_variant_covered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !361)
!361 = !{!362, !363, !364}
!362 = !DILocalVariable(name: "count", scope: !360, file: !1, line: 704, type: !7)
!363 = !DILocalVariable(name: "i", scope: !360, file: !1, line: 705, type: !7)
!364 = !DILocalVariable(name: "c", scope: !360, file: !1, line: 707, type: !7)
!365 = !DILocation(line: 704, column: 9, scope: !360)
!366 = !DILocation(line: 704, scope: !360)
!367 = !DILocation(line: 705, column: 9, scope: !360)
!368 = !DILocation(line: 705, scope: !360)
!369 = !DILocation(line: 706, column: 9, scope: !360)
!370 = !DILocation(line: 707, column: 13, scope: !360)
!371 = !DILocation(line: 707, scope: !360)
!372 = !DILocation(line: 711, column: 9, scope: !360)
!373 = !DILocation(line: 708, column: 34, scope: !360)
!374 = !DILocation(line: 709, column: 15, scope: !360)
!375 = !DILocation(line: 715, column: 9, scope: !315)
!376 = !DILocation(line: 715, scope: !315)
!377 = !DILocation(line: 716, column: 9, scope: !315)
!378 = !DILocation(line: 716, scope: !315)
!379 = !DILocation(line: 717, column: 9, scope: !315)
!380 = !DILocation(line: 717, scope: !315)
!381 = !DILocation(line: 718, column: 9, scope: !315)
!382 = !DILocation(line: 720, column: 24, scope: !315)
!383 = !DILocation(line: 722, column: 20, scope: !315)
!384 = !DILocation(line: 723, column: 15, scope: !315)
!385 = distinct !DISubprogram(name: "Checker.emit_non_exhaustive_enum", linkageName: "Checker.emit_non_exhaustive_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!386 = distinct !DISubprogram(name: "Checker.check_bool_exhaustive", linkageName: "Checker.check_bool_exhaustive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!387 = distinct !DISubprogram(name: "Checker.emit_wildcard_required", linkageName: "Checker.emit_wildcard_required", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
