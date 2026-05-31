; ModuleID = 'bootstrap/stage2/src/checker/expr.vl'
source_filename = "bootstrap/stage2/src/checker/expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

declare i64 @__vela_string_concat(i64, i64)

define i64 @Checker.is_integer_narrow(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %from = alloca i64, align 8
  store i64 %1, ptr %from, align 8
  %to = alloca i64, align 8
  store i64 %2, ptr %to, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !9, !tbaa !10
  %from2 = load i64, ptr %from, align 8, !dbg !9, !tbaa !10
  %call = call i64 @Checker.int_rank(i64 %self1, i64 %from2), !dbg !9
  %from_rank = alloca i64, align 8, !dbg !9
  store i64 %call, ptr %from_rank, align 8, !dbg !9
    #dbg_declare(ptr %from_rank, !6, !DIExpression(), !14)
  %self3 = load i64, ptr %self, align 8, !dbg !15, !tbaa !10
  %to4 = load i64, ptr %to, align 8, !dbg !15, !tbaa !10
  %call5 = call i64 @Checker.int_rank(i64 %self3, i64 %to4), !dbg !15
  %to_rank = alloca i64, align 8, !dbg !15
  store i64 %call5, ptr %to_rank, align 8, !dbg !15
    #dbg_declare(ptr %to_rank, !8, !DIExpression(), !16)
  %eq = icmp eq i64 %call, 0, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %eq6 = icmp eq i64 %call5, 0, !dbg !17
  %eq.i647 = zext i1 %eq6 to i64, !dbg !17
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !17
  br i1 %cond8, label %then9, label %else10, !dbg !17

then9:                                            ; preds = %merge
  ret i64 0, !dbg !18

else10:                                           ; preds = %merge
  br label %merge11, !dbg !18

merge11:                                          ; preds = %else10
  %from12 = load i64, ptr %from, align 8, !dbg !18, !tbaa !10
  %to13 = load i64, ptr %to, align 8, !dbg !18, !tbaa !10
  %streq = call i64 @str_eq(i64 %from12, i64 %to13), !dbg !18
  %cond14 = trunc i64 %streq to i1, !dbg !18
  br i1 %cond14, label %then15, label %else16, !dbg !18

then15:                                           ; preds = %merge11
  ret i64 0, !dbg !19

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !19

merge17:                                          ; preds = %else16
  %gt = icmp sgt i64 %call, %call5, !dbg !19
  %gt.i64 = zext i1 %gt to i64, !dbg !19
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !19
  br i1 %cond18, label %then19, label %else20, !dbg !19

then19:                                           ; preds = %merge17
  ret i64 1, !dbg !20

else20:                                           ; preds = %merge17
  br label %merge21, !dbg !20

merge21:                                          ; preds = %else20
  %eq22 = icmp eq i64 %call, %call5, !dbg !20
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !20
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !20
  br i1 %cond24, label %then25, label %else26, !dbg !20

then25:                                           ; preds = %merge21
  ret i64 1, !dbg !21

else26:                                           ; preds = %merge21
  br label %merge27, !dbg !21

merge27:                                          ; preds = %else26
  ret i64 0, !dbg !22
}

define i64 @Checker.int_rank(i64 %0, i64 %1) !dbg !23 {
entry:
  %self = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %self, align 8, !dbg !22
  %name = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %name, align 8, !dbg !22
  %name1 = load i64, ptr %name, align 8, !dbg !22, !tbaa !10
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !22
  %cond = trunc i64 %streq to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 1, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !24, !tbaa !10
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !24
  %cond4 = trunc i64 %streq3 to i1, !dbg !24
  br i1 %cond4, label %then5, label %else6, !dbg !24

then5:                                            ; preds = %merge
  ret i64 1, !dbg !25

else6:                                            ; preds = %merge
  br label %merge7, !dbg !25

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !25, !tbaa !10
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !25
  %cond10 = trunc i64 %streq9 to i1, !dbg !25
  br i1 %cond10, label %then11, label %else12, !dbg !25

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !26

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !26

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !26, !tbaa !10
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !26
  %cond16 = trunc i64 %streq15 to i1, !dbg !26
  br i1 %cond16, label %then17, label %else18, !dbg !26

then17:                                           ; preds = %merge13
  ret i64 2, !dbg !27

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !27

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !27, !tbaa !10
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !27
  %cond22 = trunc i64 %streq21 to i1, !dbg !27
  br i1 %cond22, label %then23, label %else24, !dbg !27

then23:                                           ; preds = %merge19
  ret i64 3, !dbg !28

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !28

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !28, !tbaa !10
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !28
  %cond28 = trunc i64 %streq27 to i1, !dbg !28
  br i1 %cond28, label %then29, label %else30, !dbg !28

then29:                                           ; preds = %merge25
  ret i64 3, !dbg !29

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !29

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !29, !tbaa !10
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !29
  %cond34 = trunc i64 %streq33 to i1, !dbg !29
  br i1 %cond34, label %then35, label %else36, !dbg !29

then35:                                           ; preds = %merge31
  ret i64 3, !dbg !30

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !30

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !30, !tbaa !10
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !30
  %cond40 = trunc i64 %streq39 to i1, !dbg !30
  br i1 %cond40, label %then41, label %else42, !dbg !30

then41:                                           ; preds = %merge37
  ret i64 4, !dbg !31

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !31

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !31, !tbaa !10
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !31
  %cond46 = trunc i64 %streq45 to i1, !dbg !31
  br i1 %cond46, label %then47, label %else48, !dbg !31

then47:                                           ; preds = %merge43
  ret i64 4, !dbg !32

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !32

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !32, !tbaa !10
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !32
  %cond52 = trunc i64 %streq51 to i1, !dbg !32
  br i1 %cond52, label %then53, label %else54, !dbg !32

then53:                                           ; preds = %merge49
  ret i64 4, !dbg !33

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !33

merge55:                                          ; preds = %else54
  ret i64 0, !dbg !34
}

declare i64 @str_eq(i64, i64)

define i64 @Checker.check_block(i64 %0, i64 %1) !dbg !35 {
entry:
  %self = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %self, align 8, !dbg !34
  %b = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %b, align 8, !dbg !34
  %self1 = load i64, ptr %self, align 8, !dbg !34, !tbaa !10
  %b2 = load i64, ptr %b, align 8, !dbg !34, !tbaa !10
  %call = call i64 @Checker.check_expr_block(i64 %self1, i64 %b2), !dbg !34
  ret i64 %call, !dbg !34
}

define i64 @Checker.check_expr_block(i64 %0, i64 %1) !dbg !36 {
entry:
  %self = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %self, align 8, !dbg !34
  %b = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %b, align 8, !dbg !34
  %b1 = load i64, ptr %b, align 8, !dbg !42, !tbaa !10
  %call = call i64 @Block.__field_get_stmts(i64 %b1), !dbg !42
  %slist = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %slist, align 8, !dbg !42
    #dbg_declare(ptr %slist, !38, !DIExpression(), !43)
  %call2 = call i64 @List.len(i64 %call), !dbg !44
  %scount = alloca i64, align 8, !dbg !44
  store i64 %call2, ptr %scount, align 8, !dbg !44
    #dbg_declare(ptr %scount, !39, !DIExpression(), !45)
  %si = alloca i64, align 8, !dbg !46
  store i64 0, ptr %si, align 8, !dbg !46, !tbaa !10
    #dbg_declare(ptr %si, !40, !DIExpression(), !47)
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %while.body, %entry
  %si3 = load i64, ptr %si, align 8, !dbg !48, !tbaa !10
  %lt = icmp slt i64 %si3, %call2, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %while.cond
  %si4 = load i64, ptr %si, align 8, !dbg !49, !tbaa !10
  %idx = call i64 @List.__index(i64 %call, i64 %si4), !dbg !49
  %s = alloca i64, align 8, !dbg !49
  store i64 %idx, ptr %s, align 8, !dbg !49
    #dbg_declare(ptr %s, !41, !DIExpression(), !50)
  %self5 = load i64, ptr %self, align 8, !dbg !49, !tbaa !10
  %call6 = call i64 @Checker.check_stmt(i64 %self5, i64 %idx), !dbg !49
  %si7 = load i64, ptr %si, align 8, !dbg !51, !tbaa !10
  %add = add i64 %si7, 1, !dbg !51
  store i64 %add, ptr %si, align 8, !dbg !51, !tbaa !10
  br label %while.cond, !dbg !51

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !51
}

define i64 @Checker.check_stmt(i64 %0, i64 %1) !dbg !52 {
entry:
  %self = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %self, align 8, !dbg !34
  %s = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %s, align 8, !dbg !34
  %self1 = load i64, ptr %self, align 8, !dbg !34, !tbaa !10
  %s2 = load i64, ptr %s, align 8, !dbg !34, !tbaa !10
  %call = call i64 @Checker.check_expr_stmt(i64 %self1, i64 %s2), !dbg !34
  ret i64 %call, !dbg !34
}

define i64 @Checker.check_expr_stmt(i64 %0, i64 %1) !dbg !53 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %s = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %s, align 8, !dbg !51
  %s1 = load i64, ptr %s, align 8, !dbg !51, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %s1, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 0, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %merge466, %match.next413, %merge433, %merge404, %merge384, %match.end338, %match.end220, %match.end126, %match.end52, %match.end16, %match.arm
  %match.val478 = load i64, ptr %match.res, align 8, !dbg !71
  ret i64 %match.val478, !dbg !71

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !51
  %self2 = load i64, ptr %self, align 8, !dbg !51, !tbaa !10
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %expr = load i64, ptr %field, align 8, !dbg !51
  %call = call i64 @Checker.check_expr(i64 %self2, i64 %expr), !dbg !51
  %self3 = load i64, ptr %self, align 8, !dbg !51, !tbaa !10
  %s.ptr4 = inttoptr i64 %payload to ptr, !dbg !51
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !51
  %expr6 = load i64, ptr %field5, align 8, !dbg !51
  %call7 = call i64 @Checker.check_unused_result(i64 %self3, i64 %expr6), !dbg !51
  store i64 %call7, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next:                                       ; preds = %entry
  %match.cmp9 = icmp eq i64 %tag, 1, !dbg !51
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !51

match.arm8:                                       ; preds = %match.next
  %payload11 = ashr i64 %s1, 8, !dbg !51
  %s.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !51
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !51
  %value = load i64, ptr %field13, align 8, !dbg !51
  %match.res14 = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res14, align 8, !dbg !51
  %tag15 = and i64 %value, 255, !dbg !51
  %tag.val = call i64 @Option.Some(), !dbg !51
  %match.cmp18 = icmp eq i64 %tag15, %tag.val, !dbg !51
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !51

match.next10:                                     ; preds = %match.next
  %match.cmp35 = icmp eq i64 %tag, 2, !dbg !72
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !72

match.end16:                                      ; preds = %match.arm31, %match.next19, %merge
  %match.val = load i64, ptr %match.res14, align 8, !dbg !72
  store i64 %match.val, ptr %match.res, align 8, !dbg !72
  br label %match.end, !dbg !72

match.arm17:                                      ; preds = %match.arm8
  %payload20 = ashr i64 %value, 8, !dbg !51
  %self21 = load i64, ptr %self, align 8, !dbg !73, !tbaa !10
  %call22 = call i64 @Checker.check_expr(i64 %self21, i64 %payload20), !dbg !73
  %vt = alloca i64, align 8, !dbg !73
  store i64 %call22, ptr %vt, align 8, !dbg !73
    #dbg_declare(ptr %vt, !55, !DIExpression(), !74)
  %self23 = load i64, ptr %self, align 8, !dbg !72, !tbaa !10
  %s.ptr24 = inttoptr i64 %self23 to ptr, !dbg !72
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 8, !dbg !72
  %ret_type = load i64, ptr %field25, align 8, !dbg !72
  %ret_copy = alloca i64, align 8, !dbg !72
  store i64 %ret_type, ptr %ret_copy, align 8, !dbg !72
    #dbg_declare(ptr %ret_copy, !56, !DIExpression(), !75)
  %call26 = call i64 @compatible(i64 %ret_type, i64 %call22), !dbg !72
  %not.cmp = icmp eq i64 %call26, 0, !dbg !72
  %not = zext i1 %not.cmp to i64, !dbg !72
  %cond = trunc i64 %not to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

match.next19:                                     ; preds = %match.arm8
  %tag.val32 = call i64 @Option.None(), !dbg !72
  %match.cmp33 = icmp eq i64 %tag15, %tag.val32, !dbg !72
  br i1 %match.cmp33, label %match.arm31, label %match.end16, !dbg !72

then:                                             ; preds = %match.arm17
  %self27 = load i64, ptr %self, align 8, !dbg !72, !tbaa !10
  %s.ptr28 = inttoptr i64 %payload11 to ptr, !dbg !72
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !72
  %pos = load i64, ptr %field29, align 8, !dbg !72
  %call30 = call i64 @Checker.check_narrowing_conversion(i64 %self27, i64 %pos, i64 %call22, i64 %ret_type), !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %match.arm17
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call30, %then ], [ 0, %else ], !dbg !72
  store i64 %ifval, ptr %match.res14, align 8, !dbg !72
  br label %match.end16, !dbg !72

match.arm31:                                      ; preds = %match.next19
  br label %match.end16, !dbg !72

match.arm34:                                      ; preds = %match.next10
  %payload37 = ashr i64 %s1, 8, !dbg !72
  %self38 = load i64, ptr %self, align 8, !dbg !72, !tbaa !10
  %s.ptr39 = inttoptr i64 %payload37 to ptr, !dbg !72
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !72
  %target = load i64, ptr %field40, align 8, !dbg !72
  %call41 = call i64 @Checker.check_expr(i64 %self38, i64 %target), !dbg !72
  %self42 = load i64, ptr %self, align 8, !dbg !72, !tbaa !10
  %s.ptr43 = inttoptr i64 %payload37 to ptr, !dbg !72
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !72
  %value45 = load i64, ptr %field44, align 8, !dbg !72
  %call46 = call i64 @Checker.check_expr(i64 %self42, i64 %value45), !dbg !72
  %s.ptr47 = inttoptr i64 %payload37 to ptr, !dbg !72
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !72
  %target49 = load i64, ptr %field48, align 8, !dbg !72
  %match.res50 = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res50, align 8, !dbg !72
  %tag51 = and i64 %target49, 255, !dbg !72
  %match.cmp54 = icmp eq i64 %tag51, 0, !dbg !72
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !72

match.next36:                                     ; preds = %match.next10
  %match.cmp101 = icmp eq i64 %tag, 3, !dbg !76
  br i1 %match.cmp101, label %match.arm100, label %match.next102, !dbg !76

match.end52:                                      ; preds = %match.arm98, %match.end65
  %match.val99 = load i64, ptr %match.res50, align 8, !dbg !76
  store i64 %match.val99, ptr %match.res, align 8, !dbg !76
  br label %match.end, !dbg !76

match.arm53:                                      ; preds = %match.arm34
  %payload56 = ashr i64 %target49, 8, !dbg !72
  %self57 = load i64, ptr %self, align 8, !dbg !77, !tbaa !10
  %s.ptr58 = inttoptr i64 %self57 to ptr, !dbg !77
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 12, !dbg !77
  %mutables = load i64, ptr %field59, align 8, !dbg !77
  %s.ptr60 = inttoptr i64 %payload56 to ptr, !dbg !77
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !77
  %name = load i64, ptr %field61, align 8, !dbg !77
  %call62 = call i64 @Map.get(i64 %mutables, i64 %name), !dbg !77
  %is_mut = alloca i64, align 8, !dbg !77
  store i64 %call62, ptr %is_mut, align 8, !dbg !77
    #dbg_declare(ptr %is_mut, !57, !DIExpression(), !78)
  %match.res63 = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res63, align 8, !dbg !77
  %tag64 = and i64 %call62, 255, !dbg !77
  %tag.val67 = call i64 @Option.Some(), !dbg !77
  %match.cmp68 = icmp eq i64 %tag64, %tag.val67, !dbg !77
  br i1 %match.cmp68, label %match.arm66, label %match.next69, !dbg !77

match.next55:                                     ; preds = %match.arm34
  br label %match.arm98, !dbg !76

match.end65:                                      ; preds = %match.end83, %match.next69, %match.arm66
  %match.val97 = load i64, ptr %match.res63, align 8, !dbg !76
  store i64 %match.val97, ptr %match.res50, align 8, !dbg !76
  br label %match.end52, !dbg !76

match.arm66:                                      ; preds = %match.arm53
  %payload70 = ashr i64 %call62, 8, !dbg !77
  br label %match.end65, !dbg !77

match.next69:                                     ; preds = %match.arm53
  %tag.val72 = call i64 @Option.None(), !dbg !77
  %match.cmp73 = icmp eq i64 %tag64, %tag.val72, !dbg !77
  br i1 %match.cmp73, label %match.arm71, label %match.end65, !dbg !77

match.arm71:                                      ; preds = %match.next69
  %self74 = load i64, ptr %self, align 8, !dbg !76, !tbaa !10
  %s.ptr75 = inttoptr i64 %self74 to ptr, !dbg !76
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 11, !dbg !76
  %locals = load i64, ptr %field76, align 8, !dbg !76
  %s.ptr77 = inttoptr i64 %payload56 to ptr, !dbg !76
  %field78 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr77, i32 0, i32 0, !dbg !76
  %name79 = load i64, ptr %field78, align 8, !dbg !76
  %call80 = call i64 @Map.get(i64 %locals, i64 %name79), !dbg !76
  %exists = alloca i64, align 8, !dbg !76
  store i64 %call80, ptr %exists, align 8, !dbg !76
    #dbg_declare(ptr %exists, !58, !DIExpression(), !79)
  %match.res81 = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res81, align 8, !dbg !76
  %tag82 = and i64 %call80, 255, !dbg !76
  %tag.val85 = call i64 @Option.Some(), !dbg !76
  %match.cmp86 = icmp eq i64 %tag82, %tag.val85, !dbg !76
  br i1 %match.cmp86, label %match.arm84, label %match.next87, !dbg !76

match.end83:                                      ; preds = %match.arm93, %match.next87, %match.arm84
  %match.val96 = load i64, ptr %match.res81, align 8, !dbg !76
  store i64 %match.val96, ptr %match.res63, align 8, !dbg !76
  br label %match.end65, !dbg !76

match.arm84:                                      ; preds = %match.arm71
  %payload88 = ashr i64 %call80, 8, !dbg !76
  %self89 = load i64, ptr %self, align 8, !dbg !76, !tbaa !10
  %s.ptr90 = inttoptr i64 %payload37 to ptr, !dbg !76
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 2, !dbg !76
  %op_pos = load i64, ptr %field91, align 8, !dbg !76
  %call92 = call i64 @Checker.error(i64 %self89, i64 %op_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !76
  store i64 %call92, ptr %match.res81, align 8, !dbg !76
  br label %match.end83, !dbg !76

match.next87:                                     ; preds = %match.arm71
  %tag.val94 = call i64 @Option.None(), !dbg !76
  %match.cmp95 = icmp eq i64 %tag82, %tag.val94, !dbg !76
  br i1 %match.cmp95, label %match.arm93, label %match.end83, !dbg !76

match.arm93:                                      ; preds = %match.next87
  br label %match.end83, !dbg !76

match.arm98:                                      ; preds = %match.next55
  br label %match.end52, !dbg !76

match.arm100:                                     ; preds = %match.next36
  %payload103 = ashr i64 %s1, 8, !dbg !76
  %decl_type = alloca i64, align 8, !dbg !80
  %call104 = call i64 @mk_void(), !dbg !80
  store i64 %call104, ptr %decl_type, align 8, !dbg !80, !tbaa !10
    #dbg_declare(ptr %decl_type, !59, !DIExpression(), !81)
  %s.ptr105 = inttoptr i64 %payload103 to ptr, !dbg !80
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !80
  %type_expr = load i64, ptr %field106, align 8, !dbg !80
  %match.res107 = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res107, align 8, !dbg !80
  %tag108 = and i64 %type_expr, 255, !dbg !80
  %tag.val111 = call i64 @Option.Some(), !dbg !80
  %match.cmp112 = icmp eq i64 %tag108, %tag.val111, !dbg !80
  br i1 %match.cmp112, label %match.arm110, label %match.next113, !dbg !80

match.next102:                                    ; preds = %match.next36
  %match.cmp187 = icmp eq i64 %tag, 4, !dbg !82
  br i1 %match.cmp187, label %match.arm186, label %match.next188, !dbg !82

match.end109:                                     ; preds = %match.arm117, %match.next113, %match.arm110
  %match.val120 = load i64, ptr %match.res107, align 8, !dbg !83
  %s.ptr121 = inttoptr i64 %payload103 to ptr, !dbg !83
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 3, !dbg !83
  %value123 = load i64, ptr %field122, align 8, !dbg !83
  %match.res124 = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res124, align 8, !dbg !83
  %tag125 = and i64 %value123, 255, !dbg !83
  %tag.val128 = call i64 @Option.Some(), !dbg !83
  %match.cmp129 = icmp eq i64 %tag125, %tag.val128, !dbg !83
  br i1 %match.cmp129, label %match.arm127, label %match.next130, !dbg !83

match.arm110:                                     ; preds = %match.arm100
  %payload114 = ashr i64 %type_expr, 8, !dbg !80
  %self115 = load i64, ptr %self, align 8, !dbg !83, !tbaa !10
  %call116 = call i64 @Checker.resolve_type(i64 %self115, i64 %payload114), !dbg !83
  store i64 %call116, ptr %decl_type, align 8, !dbg !83, !tbaa !10
  store i64 %call116, ptr %match.res107, align 8, !dbg !83
  br label %match.end109, !dbg !83

match.next113:                                    ; preds = %match.arm100
  %tag.val118 = call i64 @Option.None(), !dbg !83
  %match.cmp119 = icmp eq i64 %tag108, %tag.val118, !dbg !83
  br i1 %match.cmp119, label %match.arm117, label %match.end109, !dbg !83

match.arm117:                                     ; preds = %match.next113
  br label %match.end109, !dbg !83

match.end126:                                     ; preds = %match.arm165, %match.next130, %match.end139
  %match.val168 = load i64, ptr %match.res124, align 8, !dbg !82
  %self169 = load i64, ptr %self, align 8, !dbg !82, !tbaa !10
  %s.ptr170 = inttoptr i64 %self169 to ptr, !dbg !82
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 11, !dbg !82
  %locals172 = load i64, ptr %field171, align 8, !dbg !82
  %s.ptr173 = inttoptr i64 %payload103 to ptr, !dbg !82
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 1, !dbg !82
  %name175 = load i64, ptr %field174, align 8, !dbg !82
  %decl_type176 = load i64, ptr %decl_type, align 8, !dbg !82, !tbaa !10
  %call177 = call i64 @Map.set(i64 %locals172, i64 %name175, i64 %decl_type176), !dbg !82
  %self178 = load i64, ptr %self, align 8, !dbg !82, !tbaa !10
  %s.ptr179 = inttoptr i64 %self178 to ptr, !dbg !82
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 12, !dbg !82
  %mutables181 = load i64, ptr %field180, align 8, !dbg !82
  %s.ptr182 = inttoptr i64 %payload103 to ptr, !dbg !82
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 1, !dbg !82
  %name184 = load i64, ptr %field183, align 8, !dbg !82
  %call185 = call i64 @Map.set(i64 %mutables181, i64 %name184, i64 1), !dbg !82
  store i64 %call185, ptr %match.res, align 8, !dbg !82
  br label %match.end, !dbg !82

match.arm127:                                     ; preds = %match.end109
  %payload131 = ashr i64 %value123, 8, !dbg !83
  %self132 = load i64, ptr %self, align 8, !dbg !84, !tbaa !10
  %call133 = call i64 @Checker.check_expr(i64 %self132, i64 %payload131), !dbg !84
  %val_type = alloca i64, align 8, !dbg !84
  store i64 %call133, ptr %val_type, align 8, !dbg !84
    #dbg_declare(ptr %val_type, !60, !DIExpression(), !85)
  %s.ptr134 = inttoptr i64 %payload103 to ptr, !dbg !84
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 2, !dbg !84
  %type_expr136 = load i64, ptr %field135, align 8, !dbg !84
  %match.res137 = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res137, align 8, !dbg !84
  %tag138 = and i64 %type_expr136, 255, !dbg !84
  %tag.val141 = call i64 @Option.Some(), !dbg !84
  %match.cmp142 = icmp eq i64 %tag138, %tag.val141, !dbg !84
  br i1 %match.cmp142, label %match.arm140, label %match.next143, !dbg !84

match.next130:                                    ; preds = %match.end109
  %tag.val166 = call i64 @Option.None(), !dbg !82
  %match.cmp167 = icmp eq i64 %tag125, %tag.val166, !dbg !82
  br i1 %match.cmp167, label %match.arm165, label %match.end126, !dbg !82

match.end139:                                     ; preds = %match.arm161, %match.next143, %merge152
  %match.val164 = load i64, ptr %match.res137, align 8, !dbg !82
  store i64 %match.val164, ptr %match.res124, align 8, !dbg !82
  br label %match.end126, !dbg !82

match.arm140:                                     ; preds = %match.arm127
  %payload144 = ashr i64 %type_expr136, 8, !dbg !84
  %decl_type145 = load i64, ptr %decl_type, align 8, !dbg !84, !tbaa !10
  %ref = load ptr, ptr %decl_type, align 8, !dbg !84, !tbaa !86
  %call146 = call i64 @compatible(ptr %ref, i64 %call133), !dbg !84
  %not.cmp147 = icmp eq i64 %call146, 0, !dbg !84
  %not148 = zext i1 %not.cmp147 to i64, !dbg !84
  %cond149 = trunc i64 %not148 to i1, !dbg !84
  br i1 %cond149, label %then150, label %else151, !dbg !84

match.next143:                                    ; preds = %match.arm127
  %tag.val162 = call i64 @Option.None(), !dbg !84
  %match.cmp163 = icmp eq i64 %tag138, %tag.val162, !dbg !84
  br i1 %match.cmp163, label %match.arm161, label %match.end139, !dbg !84

then150:                                          ; preds = %match.arm140
  %self153 = load i64, ptr %self, align 8, !dbg !84, !tbaa !10
  %s.ptr154 = inttoptr i64 %payload103 to ptr, !dbg !84
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 0, !dbg !84
  %pos156 = load i64, ptr %field155, align 8, !dbg !84
  %decl_type157 = load i64, ptr %decl_type, align 8, !dbg !84, !tbaa !10
  %ref158 = load ptr, ptr %decl_type, align 8, !dbg !84, !tbaa !86
  %call159 = call i64 @Checker.check_narrowing_conversion(i64 %self153, i64 %pos156, i64 %call133, ptr %ref158), !dbg !84
  br label %merge152, !dbg !84

else151:                                          ; preds = %match.arm140
  br label %merge152, !dbg !84

merge152:                                         ; preds = %else151, %then150
  %ifval160 = phi i64 [ %call159, %then150 ], [ 0, %else151 ], !dbg !84
  store i64 %ifval160, ptr %match.res137, align 8, !dbg !84
  br label %match.end139, !dbg !84

match.arm161:                                     ; preds = %match.next143
  store i64 %call133, ptr %decl_type, align 8, !dbg !82, !tbaa !10
  store i64 %call133, ptr %match.res137, align 8, !dbg !82
  br label %match.end139, !dbg !82

match.arm165:                                     ; preds = %match.next130
  br label %match.end126, !dbg !82

match.arm186:                                     ; preds = %match.next102
  %payload189 = ashr i64 %s1, 8, !dbg !82
  %decl_type190 = alloca i64, align 8, !dbg !88
  %call191 = call i64 @mk_void(), !dbg !88
  store i64 %call191, ptr %decl_type190, align 8, !dbg !88, !tbaa !10
    #dbg_declare(ptr %decl_type190, !61, !DIExpression(), !89)
  %s.ptr192 = inttoptr i64 %payload189 to ptr, !dbg !88
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 2, !dbg !88
  %type_expr194 = load i64, ptr %field193, align 8, !dbg !88
  %match.res195 = alloca i64, align 8, !dbg !88
  store i64 0, ptr %match.res195, align 8, !dbg !88
  %tag196 = and i64 %type_expr194, 255, !dbg !88
  %tag.val199 = call i64 @Option.Some(), !dbg !88
  %match.cmp200 = icmp eq i64 %tag196, %tag.val199, !dbg !88
  br i1 %match.cmp200, label %match.arm198, label %match.next201, !dbg !88

match.next188:                                    ; preds = %match.next102
  %match.cmp257 = icmp eq i64 %tag, 5, !dbg !90
  br i1 %match.cmp257, label %match.arm256, label %match.next258, !dbg !90

match.end197:                                     ; preds = %match.arm205, %match.next201, %match.arm198
  %match.val208 = load i64, ptr %match.res195, align 8, !dbg !91
  %self209 = load i64, ptr %self, align 8, !dbg !92, !tbaa !10
  %s.ptr210 = inttoptr i64 %payload189 to ptr, !dbg !92
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 3, !dbg !92
  %value212 = load i64, ptr %field211, align 8, !dbg !92
  %call213 = call i64 @Checker.check_expr(i64 %self209, i64 %value212), !dbg !92
  %val_type214 = alloca i64, align 8, !dbg !92
  store i64 %call213, ptr %val_type214, align 8, !dbg !92
    #dbg_declare(ptr %val_type214, !62, !DIExpression(), !93)
  %s.ptr215 = inttoptr i64 %payload189 to ptr, !dbg !92
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 2, !dbg !92
  %type_expr217 = load i64, ptr %field216, align 8, !dbg !92
  %match.res218 = alloca i64, align 8, !dbg !92
  store i64 0, ptr %match.res218, align 8, !dbg !92
  %tag219 = and i64 %type_expr217, 255, !dbg !92
  %tag.val222 = call i64 @Option.Some(), !dbg !92
  %match.cmp223 = icmp eq i64 %tag219, %tag.val222, !dbg !92
  br i1 %match.cmp223, label %match.arm221, label %match.next224, !dbg !92

match.arm198:                                     ; preds = %match.arm186
  %payload202 = ashr i64 %type_expr194, 8, !dbg !88
  %self203 = load i64, ptr %self, align 8, !dbg !91, !tbaa !10
  %call204 = call i64 @Checker.resolve_type(i64 %self203, i64 %payload202), !dbg !91
  store i64 %call204, ptr %decl_type190, align 8, !dbg !91, !tbaa !10
  store i64 %call204, ptr %match.res195, align 8, !dbg !91
  br label %match.end197, !dbg !91

match.next201:                                    ; preds = %match.arm186
  %tag.val206 = call i64 @Option.None(), !dbg !91
  %match.cmp207 = icmp eq i64 %tag196, %tag.val206, !dbg !91
  br i1 %match.cmp207, label %match.arm205, label %match.end197, !dbg !91

match.arm205:                                     ; preds = %match.next201
  br label %match.end197, !dbg !91

match.end220:                                     ; preds = %match.arm243, %match.next224, %merge234
  %match.val246 = load i64, ptr %match.res218, align 8, !dbg !90
  %self247 = load i64, ptr %self, align 8, !dbg !90, !tbaa !10
  %s.ptr248 = inttoptr i64 %self247 to ptr, !dbg !90
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 11, !dbg !90
  %locals250 = load i64, ptr %field249, align 8, !dbg !90
  %s.ptr251 = inttoptr i64 %payload189 to ptr, !dbg !90
  %field252 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr251, i32 0, i32 1, !dbg !90
  %name253 = load i64, ptr %field252, align 8, !dbg !90
  %decl_type254 = load i64, ptr %decl_type190, align 8, !dbg !90, !tbaa !10
  %call255 = call i64 @Map.set(i64 %locals250, i64 %name253, i64 %decl_type254), !dbg !90
  store i64 %call255, ptr %match.res, align 8, !dbg !90
  br label %match.end, !dbg !90

match.arm221:                                     ; preds = %match.end197
  %payload225 = ashr i64 %type_expr217, 8, !dbg !92
  %decl_type226 = load i64, ptr %decl_type190, align 8, !dbg !92, !tbaa !10
  %ref227 = load ptr, ptr %decl_type190, align 8, !dbg !92, !tbaa !86
  %call228 = call i64 @compatible(ptr %ref227, i64 %call213), !dbg !92
  %not.cmp229 = icmp eq i64 %call228, 0, !dbg !92
  %not230 = zext i1 %not.cmp229 to i64, !dbg !92
  %cond231 = trunc i64 %not230 to i1, !dbg !92
  br i1 %cond231, label %then232, label %else233, !dbg !92

match.next224:                                    ; preds = %match.end197
  %tag.val244 = call i64 @Option.None(), !dbg !92
  %match.cmp245 = icmp eq i64 %tag219, %tag.val244, !dbg !92
  br i1 %match.cmp245, label %match.arm243, label %match.end220, !dbg !92

then232:                                          ; preds = %match.arm221
  %self235 = load i64, ptr %self, align 8, !dbg !92, !tbaa !10
  %s.ptr236 = inttoptr i64 %payload189 to ptr, !dbg !92
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 0, !dbg !92
  %pos238 = load i64, ptr %field237, align 8, !dbg !92
  %decl_type239 = load i64, ptr %decl_type190, align 8, !dbg !92, !tbaa !10
  %ref240 = load ptr, ptr %decl_type190, align 8, !dbg !92, !tbaa !86
  %call241 = call i64 @Checker.check_narrowing_conversion(i64 %self235, i64 %pos238, i64 %call213, ptr %ref240), !dbg !92
  br label %merge234, !dbg !92

else233:                                          ; preds = %match.arm221
  br label %merge234, !dbg !92

merge234:                                         ; preds = %else233, %then232
  %ifval242 = phi i64 [ %call241, %then232 ], [ 0, %else233 ], !dbg !92
  store i64 %ifval242, ptr %match.res218, align 8, !dbg !92
  br label %match.end220, !dbg !92

match.arm243:                                     ; preds = %match.next224
  store i64 %call213, ptr %decl_type190, align 8, !dbg !90, !tbaa !10
  store i64 %call213, ptr %match.res218, align 8, !dbg !90
  br label %match.end220, !dbg !90

match.arm256:                                     ; preds = %match.next188
  %payload259 = ashr i64 %s1, 8, !dbg !90
  %self260 = load i64, ptr %self, align 8, !dbg !90, !tbaa !10
  %s.ptr261 = inttoptr i64 %self260 to ptr, !dbg !90
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 18, !dbg !90
  %current_fn_is_stackless = load i64, ptr %field262, align 8, !dbg !90
  %and.l = trunc i64 %current_fn_is_stackless to i1, !dbg !90
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !90

match.next258:                                    ; preds = %match.next188
  %match.cmp372 = icmp eq i64 %tag, 6, !dbg !71
  br i1 %match.cmp372, label %match.arm371, label %match.next373, !dbg !71

and.rhs:                                          ; preds = %match.arm256
  %self263 = load i64, ptr %self, align 8, !dbg !90, !tbaa !10
  %s.ptr264 = inttoptr i64 %self263 to ptr, !dbg !90
  %field265 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr264, i32 0, i32 19, !dbg !90
  %stackless_stack_enabled = load i64, ptr %field265, align 8, !dbg !90
  %eq = icmp eq i64 %stackless_stack_enabled, 0, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %and.r = trunc i64 %eq.i64 to i1, !dbg !90
  br label %and.merge, !dbg !90

and.merge:                                        ; preds = %and.rhs, %match.arm256
  %and = phi i64 [ 0, %match.arm256 ], [ %eq.i64, %and.rhs ], !dbg !90
  %cond266 = trunc i64 %and to i1, !dbg !90
  br i1 %cond266, label %then267, label %else268, !dbg !90

then267:                                          ; preds = %and.merge
  %self270 = load i64, ptr %self, align 8, !dbg !90, !tbaa !10
  %s.ptr271 = inttoptr i64 %payload259 to ptr, !dbg !90
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr271, i32 0, i32 0, !dbg !90
  %pos273 = load i64, ptr %field272, align 8, !dbg !90
  %call274 = call i64 @Checker.error(i64 %self270, i64 %pos273, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [72 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !90
  br label %merge269, !dbg !90

else268:                                          ; preds = %and.merge
  br label %merge269, !dbg !90

merge269:                                         ; preds = %else268, %then267
  %ifval275 = phi i64 [ %call274, %then267 ], [ 0, %else268 ], !dbg !90
  %self276 = load i64, ptr %self, align 8, !dbg !94, !tbaa !10
  %s.ptr277 = inttoptr i64 %self276 to ptr, !dbg !94
  %field278 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr277, i32 0, i32 9, !dbg !94
  %in_loop = load i64, ptr %field278, align 8, !dbg !94
  %saved_loop = alloca i64, align 8, !dbg !94
  store i64 %in_loop, ptr %saved_loop, align 8, !dbg !94
    #dbg_declare(ptr %saved_loop, !63, !DIExpression(), !95)
  %self279 = load i64, ptr %self, align 8, !dbg !96, !tbaa !10
  %s.ptr280 = inttoptr i64 %self279 to ptr, !dbg !96
  %field281 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr280, i32 0, i32 9, !dbg !96
  store i64 1, ptr %field281, align 8, !dbg !96
  %s.ptr282 = inttoptr i64 %payload259 to ptr, !dbg !96
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr282, i32 0, i32 1, !dbg !96
  %iter = load i64, ptr %field283, align 8, !dbg !96
  %match.res284 = alloca i64, align 8, !dbg !96
  store i64 0, ptr %match.res284, align 8, !dbg !96
  %tag285 = and i64 %iter, 255, !dbg !96
  %tag.val288 = call i64 @Option.Some(), !dbg !96
  %match.cmp289 = icmp eq i64 %tag285, %tag.val288, !dbg !96
  br i1 %match.cmp289, label %match.arm287, label %match.next290, !dbg !96

match.end286:                                     ; preds = %match.arm302, %match.next290, %match.arm287
  %match.val305 = load i64, ptr %match.res284, align 8, !dbg !97
  %s.ptr306 = inttoptr i64 %payload259 to ptr, !dbg !97
  %field307 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr306, i32 0, i32 2, !dbg !97
  %range = load i64, ptr %field307, align 8, !dbg !97
  %match.res308 = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res308, align 8, !dbg !97
  %tag309 = and i64 %range, 255, !dbg !97
  %tag.val312 = call i64 @Option.Some(), !dbg !97
  %match.cmp313 = icmp eq i64 %tag309, %tag.val312, !dbg !97
  br i1 %match.cmp313, label %match.arm311, label %match.next314, !dbg !97

match.arm287:                                     ; preds = %merge269
  %payload291 = ashr i64 %iter, 8, !dbg !96
  %call292 = call i64 @ForIter.__field_get_expr(i64 %payload291), !dbg !98
  %iter_expr = alloca i64, align 8, !dbg !98
  store i64 %call292, ptr %iter_expr, align 8, !dbg !98
    #dbg_declare(ptr %iter_expr, !64, !DIExpression(), !99)
  %call293 = call i64 @ForIter.__field_get_name(i64 %payload291), !dbg !97
  %iter_name = alloca i64, align 8, !dbg !97
  store i64 %call293, ptr %iter_name, align 8, !dbg !97
    #dbg_declare(ptr %iter_name, !65, !DIExpression(), !100)
  %self294 = load i64, ptr %self, align 8, !dbg !97, !tbaa !10
  %call295 = call i64 @Checker.check_expr(i64 %self294, i64 %call292), !dbg !97
  %self296 = load i64, ptr %self, align 8, !dbg !97, !tbaa !10
  %s.ptr297 = inttoptr i64 %self296 to ptr, !dbg !97
  %field298 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr297, i32 0, i32 11, !dbg !97
  %locals299 = load i64, ptr %field298, align 8, !dbg !97
  %call300 = call i64 @mk_void(), !dbg !97
  %call301 = call i64 @Map.set(i64 %locals299, i64 %call293, i64 %call300), !dbg !97
  store i64 %call301, ptr %match.res284, align 8, !dbg !97
  br label %match.end286, !dbg !97

match.next290:                                    ; preds = %merge269
  %tag.val303 = call i64 @Option.None(), !dbg !97
  %match.cmp304 = icmp eq i64 %tag285, %tag.val303, !dbg !97
  br i1 %match.cmp304, label %match.arm302, label %match.end286, !dbg !97

match.arm302:                                     ; preds = %match.next290
  br label %match.end286, !dbg !97

match.end310:                                     ; preds = %match.arm329, %match.next314, %match.arm311
  %match.val332 = load i64, ptr %match.res308, align 8, !dbg !101
  %s.ptr333 = inttoptr i64 %payload259 to ptr, !dbg !101
  %field334 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr333, i32 0, i32 3, !dbg !101
  %cond335 = load i64, ptr %field334, align 8, !dbg !101
  %match.res336 = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res336, align 8, !dbg !101
  %tag337 = and i64 %cond335, 255, !dbg !101
  %tag.val340 = call i64 @Option.Some(), !dbg !101
  %match.cmp341 = icmp eq i64 %tag337, %tag.val340, !dbg !101
  br i1 %match.cmp341, label %match.arm339, label %match.next342, !dbg !101

match.arm311:                                     ; preds = %match.end286
  %payload315 = ashr i64 %range, 8, !dbg !97
  %call316 = call i64 @ForRange.__field_get_start(i64 %payload315), !dbg !102
  %r_start = alloca i64, align 8, !dbg !102
  store i64 %call316, ptr %r_start, align 8, !dbg !102
    #dbg_declare(ptr %r_start, !66, !DIExpression(), !103)
  %call317 = call i64 @ForRange.__field_get_end(i64 %payload315), !dbg !104
  %r_end = alloca i64, align 8, !dbg !104
  store i64 %call317, ptr %r_end, align 8, !dbg !104
    #dbg_declare(ptr %r_end, !67, !DIExpression(), !105)
  %call318 = call i64 @ForRange.__field_get_name(i64 %payload315), !dbg !101
  %r_name = alloca i64, align 8, !dbg !101
  store i64 %call318, ptr %r_name, align 8, !dbg !101
    #dbg_declare(ptr %r_name, !68, !DIExpression(), !106)
  %self319 = load i64, ptr %self, align 8, !dbg !101, !tbaa !10
  %call320 = call i64 @Checker.check_expr(i64 %self319, i64 %call316), !dbg !101
  %self321 = load i64, ptr %self, align 8, !dbg !101, !tbaa !10
  %call322 = call i64 @Checker.check_expr(i64 %self321, i64 %call317), !dbg !101
  %self323 = load i64, ptr %self, align 8, !dbg !101, !tbaa !10
  %s.ptr324 = inttoptr i64 %self323 to ptr, !dbg !101
  %field325 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr324, i32 0, i32 11, !dbg !101
  %locals326 = load i64, ptr %field325, align 8, !dbg !101
  %call327 = call i64 @mk_i64(), !dbg !101
  %call328 = call i64 @Map.set(i64 %locals326, i64 %call318, i64 %call327), !dbg !101
  store i64 %call328, ptr %match.res308, align 8, !dbg !101
  br label %match.end310, !dbg !101

match.next314:                                    ; preds = %match.end286
  %tag.val330 = call i64 @Option.None(), !dbg !101
  %match.cmp331 = icmp eq i64 %tag309, %tag.val330, !dbg !101
  br i1 %match.cmp331, label %match.arm329, label %match.end310, !dbg !101

match.arm329:                                     ; preds = %match.next314
  br label %match.end310, !dbg !101

match.end338:                                     ; preds = %match.arm360, %match.next342, %merge353
  %match.val363 = load i64, ptr %match.res336, align 8, !dbg !107
  %self364 = load i64, ptr %self, align 8, !dbg !107, !tbaa !10
  %s.ptr365 = inttoptr i64 %payload259 to ptr, !dbg !107
  %field366 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr365, i32 0, i32 4, !dbg !107
  %body = load i64, ptr %field366, align 8, !dbg !107
  %call367 = call i64 @Checker.check_expr_block(i64 %self364, i64 %body), !dbg !107
  %self368 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr369 = inttoptr i64 %self368 to ptr, !dbg !71
  %field370 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr369, i32 0, i32 9, !dbg !71
  store i64 %in_loop, ptr %field370, align 8, !dbg !71
  store i64 %in_loop, ptr %match.res, align 8, !dbg !71
  br label %match.end, !dbg !71

match.arm339:                                     ; preds = %match.end310
  %payload343 = ashr i64 %cond335, 8, !dbg !101
  %self344 = load i64, ptr %self, align 8, !dbg !108, !tbaa !10
  %call345 = call i64 @Checker.check_expr(i64 %self344, i64 %payload343), !dbg !108
  %cond_type = alloca i64, align 8, !dbg !108
  store i64 %call345, ptr %cond_type, align 8, !dbg !108
    #dbg_declare(ptr %cond_type, !69, !DIExpression(), !109)
  %call346 = call i64 @mk_bool(), !dbg !107
  %bool_t = alloca i64, align 8, !dbg !107
  store i64 %call346, ptr %bool_t, align 8, !dbg !107
    #dbg_declare(ptr %bool_t, !70, !DIExpression(), !110)
  %call347 = call i64 @compatible(i64 %call345, i64 %call346), !dbg !107
  %not.cmp348 = icmp eq i64 %call347, 0, !dbg !107
  %not349 = zext i1 %not.cmp348 to i64, !dbg !107
  %cond350 = trunc i64 %not349 to i1, !dbg !107
  br i1 %cond350, label %then351, label %else352, !dbg !107

match.next342:                                    ; preds = %match.end310
  %tag.val361 = call i64 @Option.None(), !dbg !107
  %match.cmp362 = icmp eq i64 %tag337, %tag.val361, !dbg !107
  br i1 %match.cmp362, label %match.arm360, label %match.end338, !dbg !107

then351:                                          ; preds = %match.arm339
  %self354 = load i64, ptr %self, align 8, !dbg !107, !tbaa !10
  %s.ptr355 = inttoptr i64 %payload259 to ptr, !dbg !107
  %field356 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr355, i32 0, i32 0, !dbg !107
  %pos357 = load i64, ptr %field356, align 8, !dbg !107
  %call358 = call i64 @Checker.error(i64 %self354, i64 %pos357, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !107
  br label %merge353, !dbg !107

else352:                                          ; preds = %match.arm339
  br label %merge353, !dbg !107

merge353:                                         ; preds = %else352, %then351
  %ifval359 = phi i64 [ %call358, %then351 ], [ 0, %else352 ], !dbg !107
  store i64 %ifval359, ptr %match.res336, align 8, !dbg !107
  br label %match.end338, !dbg !107

match.arm360:                                     ; preds = %match.next342
  br label %match.end338, !dbg !107

match.arm371:                                     ; preds = %match.next258
  %payload374 = ashr i64 %s1, 8, !dbg !71
  %self375 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr376 = inttoptr i64 %self375 to ptr, !dbg !71
  %field377 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr376, i32 0, i32 9, !dbg !71
  %in_loop378 = load i64, ptr %field377, align 8, !dbg !71
  %not.cmp379 = icmp eq i64 %in_loop378, 0, !dbg !71
  %not380 = zext i1 %not.cmp379 to i64, !dbg !71
  %cond381 = trunc i64 %not380 to i1, !dbg !71
  br i1 %cond381, label %then382, label %else383, !dbg !71

match.next373:                                    ; preds = %match.next258
  %match.cmp392 = icmp eq i64 %tag, 7, !dbg !71
  br i1 %match.cmp392, label %match.arm391, label %match.next393, !dbg !71

then382:                                          ; preds = %match.arm371
  %self385 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr386 = inttoptr i64 %payload374 to ptr, !dbg !71
  %field387 = getelementptr inbounds nuw { i64 }, ptr %s.ptr386, i32 0, i32 0, !dbg !71
  %pos388 = load i64, ptr %field387, align 8, !dbg !71
  %call389 = call i64 @Checker.error(i64 %self385, i64 %pos388, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !71
  br label %merge384, !dbg !71

else383:                                          ; preds = %match.arm371
  br label %merge384, !dbg !71

merge384:                                         ; preds = %else383, %then382
  %ifval390 = phi i64 [ %call389, %then382 ], [ 0, %else383 ], !dbg !71
  store i64 %ifval390, ptr %match.res, align 8, !dbg !71
  br label %match.end, !dbg !71

match.arm391:                                     ; preds = %match.next373
  %payload394 = ashr i64 %s1, 8, !dbg !71
  %self395 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr396 = inttoptr i64 %self395 to ptr, !dbg !71
  %field397 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr396, i32 0, i32 9, !dbg !71
  %in_loop398 = load i64, ptr %field397, align 8, !dbg !71
  %not.cmp399 = icmp eq i64 %in_loop398, 0, !dbg !71
  %not400 = zext i1 %not.cmp399 to i64, !dbg !71
  %cond401 = trunc i64 %not400 to i1, !dbg !71
  br i1 %cond401, label %then402, label %else403, !dbg !71

match.next393:                                    ; preds = %match.next373
  %match.cmp412 = icmp eq i64 %tag, 8, !dbg !71
  br i1 %match.cmp412, label %match.arm411, label %match.next413, !dbg !71

then402:                                          ; preds = %match.arm391
  %self405 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr406 = inttoptr i64 %payload394 to ptr, !dbg !71
  %field407 = getelementptr inbounds nuw { i64 }, ptr %s.ptr406, i32 0, i32 0, !dbg !71
  %pos408 = load i64, ptr %field407, align 8, !dbg !71
  %call409 = call i64 @Checker.error(i64 %self405, i64 %pos408, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !71
  br label %merge404, !dbg !71

else403:                                          ; preds = %match.arm391
  br label %merge404, !dbg !71

merge404:                                         ; preds = %else403, %then402
  %ifval410 = phi i64 [ %call409, %then402 ], [ 0, %else403 ], !dbg !71
  store i64 %ifval410, ptr %match.res, align 8, !dbg !71
  br label %match.end, !dbg !71

match.arm411:                                     ; preds = %match.next393
  %payload414 = ashr i64 %s1, 8, !dbg !71
  %self415 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr416 = inttoptr i64 %self415 to ptr, !dbg !71
  %field417 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr416, i32 0, i32 18, !dbg !71
  %current_fn_is_stackless418 = load i64, ptr %field417, align 8, !dbg !71
  %and.l419 = trunc i64 %current_fn_is_stackless418 to i1, !dbg !71
  br i1 %and.l419, label %and.rhs420, label %and.merge421, !dbg !71

match.next413:                                    ; preds = %match.next393
  %match.cmp446 = icmp eq i64 %tag, 9, !dbg !71
  br i1 %match.cmp446, label %match.arm445, label %match.end, !dbg !71

and.rhs420:                                       ; preds = %match.arm411
  %self422 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr423 = inttoptr i64 %self422 to ptr, !dbg !71
  %field424 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr423, i32 0, i32 19, !dbg !71
  %stackless_stack_enabled425 = load i64, ptr %field424, align 8, !dbg !71
  %eq426 = icmp eq i64 %stackless_stack_enabled425, 0, !dbg !71
  %eq.i64427 = zext i1 %eq426 to i64, !dbg !71
  %and.r428 = trunc i64 %eq.i64427 to i1, !dbg !71
  br label %and.merge421, !dbg !71

and.merge421:                                     ; preds = %and.rhs420, %match.arm411
  %and429 = phi i64 [ 0, %match.arm411 ], [ %eq.i64427, %and.rhs420 ], !dbg !71
  %cond430 = trunc i64 %and429 to i1, !dbg !71
  br i1 %cond430, label %then431, label %else432, !dbg !71

then431:                                          ; preds = %and.merge421
  %self434 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr435 = inttoptr i64 %payload414 to ptr, !dbg !71
  %field436 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr435, i32 0, i32 0, !dbg !71
  %pos437 = load i64, ptr %field436, align 8, !dbg !71
  %call438 = call i64 @Checker.error(i64 %self434, i64 %pos437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !71
  br label %merge433, !dbg !71

else432:                                          ; preds = %and.merge421
  br label %merge433, !dbg !71

merge433:                                         ; preds = %else432, %then431
  %ifval439 = phi i64 [ %call438, %then431 ], [ 0, %else432 ], !dbg !71
  %self440 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr441 = inttoptr i64 %payload414 to ptr, !dbg !71
  %field442 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr441, i32 0, i32 1, !dbg !71
  %call443 = load i64, ptr %field442, align 8, !dbg !71
  %call444 = call i64 @Checker.check_expr(i64 %self440, i64 %call443), !dbg !71
  store i64 %call444, ptr %match.res, align 8, !dbg !71
  br label %match.end, !dbg !71

match.arm445:                                     ; preds = %match.next413
  %payload447 = ashr i64 %s1, 8, !dbg !71
  %self448 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr449 = inttoptr i64 %self448 to ptr, !dbg !71
  %field450 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr449, i32 0, i32 18, !dbg !71
  %current_fn_is_stackless451 = load i64, ptr %field450, align 8, !dbg !71
  %and.l452 = trunc i64 %current_fn_is_stackless451 to i1, !dbg !71
  br i1 %and.l452, label %and.rhs453, label %and.merge454, !dbg !71

and.rhs453:                                       ; preds = %match.arm445
  %self455 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr456 = inttoptr i64 %self455 to ptr, !dbg !71
  %field457 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr456, i32 0, i32 19, !dbg !71
  %stackless_stack_enabled458 = load i64, ptr %field457, align 8, !dbg !71
  %eq459 = icmp eq i64 %stackless_stack_enabled458, 0, !dbg !71
  %eq.i64460 = zext i1 %eq459 to i64, !dbg !71
  %and.r461 = trunc i64 %eq.i64460 to i1, !dbg !71
  br label %and.merge454, !dbg !71

and.merge454:                                     ; preds = %and.rhs453, %match.arm445
  %and462 = phi i64 [ 0, %match.arm445 ], [ %eq.i64460, %and.rhs453 ], !dbg !71
  %cond463 = trunc i64 %and462 to i1, !dbg !71
  br i1 %cond463, label %then464, label %else465, !dbg !71

then464:                                          ; preds = %and.merge454
  %self467 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr468 = inttoptr i64 %payload447 to ptr, !dbg !71
  %field469 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr468, i32 0, i32 0, !dbg !71
  %pos470 = load i64, ptr %field469, align 8, !dbg !71
  %call471 = call i64 @Checker.error(i64 %self467, i64 %pos470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [72 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !71
  br label %merge466, !dbg !71

else465:                                          ; preds = %and.merge454
  br label %merge466, !dbg !71

merge466:                                         ; preds = %else465, %then464
  %ifval472 = phi i64 [ %call471, %then464 ], [ 0, %else465 ], !dbg !71
  %self473 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %s.ptr474 = inttoptr i64 %payload447 to ptr, !dbg !71
  %field475 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr474, i32 0, i32 1, !dbg !71
  %call476 = load i64, ptr %field475, align 8, !dbg !71
  %call477 = call i64 @Checker.check_expr(i64 %self473, i64 %call476), !dbg !71
  store i64 %call477, ptr %match.res, align 8, !dbg !71
  br label %match.end, !dbg !71
}

declare i64 @Block.__field_get_stmts(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @Checker.check_expr(i64 %0, i64 %1) !dbg !111 {
entry:
  %self = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %self, align 8, !dbg !71
  %e = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %e, align 8, !dbg !71
  %e1 = load i64, ptr %e, align 8, !dbg !71, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res, align 8, !dbg !71
  %tag = and i64 %e1, 255, !dbg !71
  %match.cmp = icmp eq i64 %tag, 0, !dbg !71
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !71

match.end:                                        ; preds = %match.next1002, %match.end711, %match.end369, %match.end249, %match.end47
  %match.val1046 = load i64, ptr %match.res, align 8, !dbg !165
  ret i64 %match.val1046, !dbg !165

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !71
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %name = load i64, ptr %field, align 8, !dbg !71
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !71
  %cond = trunc i64 %streq to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

match.next:                                       ; preds = %entry
  %match.cmp64 = icmp eq i64 %tag, 1, !dbg !166
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !166

then:                                             ; preds = %match.arm
  %call = call i64 @mk_void(), !dbg !167
  ret i64 %call, !dbg !167

else:                                             ; preds = %match.arm
  br label %merge, !dbg !167

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !168, !tbaa !10
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !168
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 11, !dbg !168
  %locals = load i64, ptr %field4, align 8, !dbg !168
  %s.ptr5 = inttoptr i64 %payload to ptr, !dbg !168
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !168
  %name7 = load i64, ptr %field6, align 8, !dbg !168
  %call8 = call i64 @Map.get(i64 %locals, i64 %name7), !dbg !168
  %local = alloca i64, align 8, !dbg !168
  store i64 %call8, ptr %local, align 8, !dbg !168
    #dbg_declare(ptr %local, !113, !DIExpression(), !169)
  %match.res9 = alloca i64, align 8, !dbg !168
  store i64 0, ptr %match.res9, align 8, !dbg !168
  %tag10 = and i64 %call8, 255, !dbg !168
  %tag.val = call i64 @Option.Some(), !dbg !168
  %match.cmp13 = icmp eq i64 %tag10, %tag.val, !dbg !168
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !168

match.end11:                                      ; preds = %match.arm16, %match.next14
  %match.val = load i64, ptr %match.res9, align 8, !dbg !170
  %self19 = load i64, ptr %self, align 8, !dbg !171, !tbaa !10
  %s.ptr20 = inttoptr i64 %self19 to ptr, !dbg !171
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !171
  %types = load i64, ptr %field21, align 8, !dbg !171
  %s.ptr22 = inttoptr i64 %payload to ptr, !dbg !171
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !171
  %name24 = load i64, ptr %field23, align 8, !dbg !171
  %call25 = call i64 @Map.get(i64 %types, i64 %name24), !dbg !171
  %ty = alloca i64, align 8, !dbg !171
  store i64 %call25, ptr %ty, align 8, !dbg !171
    #dbg_declare(ptr %ty, !114, !DIExpression(), !172)
  %match.res26 = alloca i64, align 8, !dbg !171
  store i64 0, ptr %match.res26, align 8, !dbg !171
  %tag27 = and i64 %call25, 255, !dbg !171
  %tag.val30 = call i64 @Option.Some(), !dbg !171
  %match.cmp31 = icmp eq i64 %tag27, %tag.val30, !dbg !171
  br i1 %match.cmp31, label %match.arm29, label %match.next32, !dbg !171

match.arm12:                                      ; preds = %merge
  %payload15 = ashr i64 %call8, 8, !dbg !168
  ret i64 %payload15, !dbg !170

match.next14:                                     ; preds = %merge
  %tag.val17 = call i64 @Option.None(), !dbg !170
  %match.cmp18 = icmp eq i64 %tag10, %tag.val17, !dbg !170
  br i1 %match.cmp18, label %match.arm16, label %match.end11, !dbg !170

match.arm16:                                      ; preds = %match.next14
  br label %match.end11, !dbg !170

match.end28:                                      ; preds = %match.arm34, %match.next32
  %match.val37 = load i64, ptr %match.res26, align 8, !dbg !173
  %self38 = load i64, ptr %self, align 8, !dbg !174, !tbaa !10
  %s.ptr39 = inttoptr i64 %self38 to ptr, !dbg !174
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !174
  %funcs = load i64, ptr %field40, align 8, !dbg !174
  %s.ptr41 = inttoptr i64 %payload to ptr, !dbg !174
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !174
  %name43 = load i64, ptr %field42, align 8, !dbg !174
  %call44 = call i64 @Map.get(i64 %funcs, i64 %name43), !dbg !174
  %fi = alloca i64, align 8, !dbg !174
  store i64 %call44, ptr %fi, align 8, !dbg !174
    #dbg_declare(ptr %fi, !115, !DIExpression(), !175)
  %match.res45 = alloca i64, align 8, !dbg !174
  store i64 0, ptr %match.res45, align 8, !dbg !174
  %tag46 = and i64 %call44, 255, !dbg !174
  %tag.val49 = call i64 @Option.Some(), !dbg !174
  %match.cmp50 = icmp eq i64 %tag46, %tag.val49, !dbg !174
  br i1 %match.cmp50, label %match.arm48, label %match.next51, !dbg !174

match.arm29:                                      ; preds = %match.end11
  %payload33 = ashr i64 %call25, 8, !dbg !171
  ret i64 %payload33, !dbg !173

match.next32:                                     ; preds = %match.end11
  %tag.val35 = call i64 @Option.None(), !dbg !173
  %match.cmp36 = icmp eq i64 %tag27, %tag.val35, !dbg !173
  br i1 %match.cmp36, label %match.arm34, label %match.end28, !dbg !173

match.arm34:                                      ; preds = %match.next32
  br label %match.end28, !dbg !173

match.end47:                                      ; preds = %match.next51
  %match.val62 = load i64, ptr %match.res45, align 8, !dbg !166
  store i64 %match.val62, ptr %match.res, align 8, !dbg !166
  br label %match.end, !dbg !166

match.arm48:                                      ; preds = %match.end28
  %payload52 = ashr i64 %call44, 8, !dbg !174
  %call53 = call i64 @FuncTypeInfo.__field_get_ret(i64 %payload52), !dbg !176
  ret i64 %call53, !dbg !176

match.next51:                                     ; preds = %match.end28
  %tag.val55 = call i64 @Option.None(), !dbg !176
  %match.cmp56 = icmp eq i64 %tag46, %tag.val55, !dbg !176
  br i1 %match.cmp56, label %match.arm54, label %match.end47, !dbg !176

match.arm54:                                      ; preds = %match.next51
  %self57 = load i64, ptr %self, align 8, !dbg !176, !tbaa !10
  %s.ptr58 = inttoptr i64 %payload to ptr, !dbg !176
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !176
  %pos = load i64, ptr %field59, align 8, !dbg !176
  %call60 = call i64 @Checker.error(i64 %self57, i64 %pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !176
  %call61 = call i64 @mk_void(), !dbg !166
  ret i64 %call61, !dbg !166

match.arm63:                                      ; preds = %match.next
  %payload66 = ashr i64 %e1, 8, !dbg !166
  %call67 = call i64 @mk_i64(), !dbg !177
  ret i64 %call67, !dbg !177

match.next65:                                     ; preds = %match.next
  %match.cmp69 = icmp eq i64 %tag, 2, !dbg !177
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !177

match.arm68:                                      ; preds = %match.next65
  %payload71 = ashr i64 %e1, 8, !dbg !177
  %call72 = call i64 @mk_f64(), !dbg !178
  ret i64 %call72, !dbg !178

match.next70:                                     ; preds = %match.next65
  %match.cmp74 = icmp eq i64 %tag, 3, !dbg !178
  br i1 %match.cmp74, label %match.arm73, label %match.next75, !dbg !178

match.arm73:                                      ; preds = %match.next70
  %payload76 = ashr i64 %e1, 8, !dbg !178
  %call77 = call i64 @mk_string(), !dbg !179
  ret i64 %call77, !dbg !179

match.next75:                                     ; preds = %match.next70
  %match.cmp79 = icmp eq i64 %tag, 24, !dbg !179
  br i1 %match.cmp79, label %match.arm78, label %match.next80, !dbg !179

match.arm78:                                      ; preds = %match.next75
  %payload81 = ashr i64 %e1, 8, !dbg !179
  %call82 = call i64 @InterpStrExpr.__field_get_exprs(i64 %payload81), !dbg !180
  %exprs = alloca i64, align 8, !dbg !180
  store i64 %call82, ptr %exprs, align 8, !dbg !180
    #dbg_declare(ptr %exprs, !116, !DIExpression(), !181)
  %call83 = call i64 @List.len(i64 %call82), !dbg !182
  %n = alloca i64, align 8, !dbg !182
  store i64 %call83, ptr %n, align 8, !dbg !182
    #dbg_declare(ptr %n, !117, !DIExpression(), !183)
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184, !tbaa !10
    #dbg_declare(ptr %i, !118, !DIExpression(), !185)
  br label %while.cond, !dbg !186

match.next80:                                     ; preds = %match.next75
  %match.cmp92 = icmp eq i64 %tag, 4, !dbg !187
  br i1 %match.cmp92, label %match.arm91, label %match.next93, !dbg !187

while.cond:                                       ; preds = %while.body, %match.arm78
  %i84 = load i64, ptr %i, align 8, !dbg !186, !tbaa !10
  %lt = icmp slt i64 %i84, %call83, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond85 = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond85, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %i86 = load i64, ptr %i, align 8, !dbg !188, !tbaa !10
  %idx = call i64 @List.__index(i64 %call82, i64 %i86), !dbg !188
  %e2 = alloca i64, align 8, !dbg !188
  store i64 %idx, ptr %e2, align 8, !dbg !188
    #dbg_declare(ptr %e2, !119, !DIExpression(), !189)
  %self87 = load i64, ptr %self, align 8, !dbg !188, !tbaa !10
  %call88 = call i64 @Checker.check_expr(i64 %self87, i64 %idx), !dbg !188
  %i89 = load i64, ptr %i, align 8, !dbg !190, !tbaa !10
  %add = add i64 %i89, 1, !dbg !190
  store i64 %add, ptr %i, align 8, !dbg !190, !tbaa !10
  br label %while.cond, !dbg !190

while.end:                                        ; preds = %while.cond
  %call90 = call i64 @mk_string(), !dbg !187
  ret i64 %call90, !dbg !187

match.arm91:                                      ; preds = %match.next80
  %payload94 = ashr i64 %e1, 8, !dbg !187
  %call95 = call i64 @mk_bool(), !dbg !191
  ret i64 %call95, !dbg !191

match.next93:                                     ; preds = %match.next80
  %match.cmp97 = icmp eq i64 %tag, 5, !dbg !191
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !191

match.arm96:                                      ; preds = %match.next93
  %payload99 = ashr i64 %e1, 8, !dbg !191
  %self100 = load i64, ptr %self, align 8, !dbg !192, !tbaa !10
  %s.ptr101 = inttoptr i64 %payload99 to ptr, !dbg !192
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 0, !dbg !192
  %left = load i64, ptr %field102, align 8, !dbg !192
  %call103 = call i64 @Checker.check_expr(i64 %self100, i64 %left), !dbg !192
  %lt104 = alloca i64, align 8, !dbg !192
  store i64 %call103, ptr %lt104, align 8, !dbg !192
    #dbg_declare(ptr %lt104, !120, !DIExpression(), !193)
  %self105 = load i64, ptr %self, align 8, !dbg !194, !tbaa !10
  %s.ptr106 = inttoptr i64 %payload99 to ptr, !dbg !194
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 3, !dbg !194
  %right = load i64, ptr %field107, align 8, !dbg !194
  %call108 = call i64 @Checker.check_expr(i64 %self105, i64 %right), !dbg !194
  %rt = alloca i64, align 8, !dbg !194
  store i64 %call108, ptr %rt, align 8, !dbg !194
    #dbg_declare(ptr %rt, !121, !DIExpression(), !195)
  %self109 = load i64, ptr %self, align 8, !dbg !194, !tbaa !10
  %call110 = call i64 @Checker.check_mixed_precedence(i64 %self109, i64 %payload99), !dbg !194
  %s.ptr111 = inttoptr i64 %payload99 to ptr, !dbg !194
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 1, !dbg !194
  %op = load i64, ptr %field112, align 8, !dbg !194
  %match.res113 = alloca i64, align 8, !dbg !194
  store i64 0, ptr %match.res113, align 8, !dbg !194
  %tag114 = and i64 %op, 255, !dbg !194
  %match.cmp117 = icmp eq i64 %tag114, 30, !dbg !194
  br i1 %match.cmp117, label %match.arm116, label %match.next118, !dbg !194

match.next98:                                     ; preds = %match.next93
  %match.cmp237 = icmp eq i64 %tag, 6, !dbg !196
  br i1 %match.cmp237, label %match.arm236, label %match.next238, !dbg !196

match.end115:                                     ; preds = %match.arm219
  %match.val222 = load i64, ptr %match.res113, align 8, !dbg !197
  %call223 = call i64 @compatible(i64 %call103, i64 %call108), !dbg !197
  %not.cmp224 = icmp eq i64 %call223, 0, !dbg !197
  %not225 = zext i1 %not.cmp224 to i64, !dbg !197
  %cond226 = trunc i64 %not225 to i1, !dbg !197
  br i1 %cond226, label %then227, label %else228, !dbg !197

match.arm116:                                     ; preds = %match.arm96
  %call119 = call i64 @mk_bool(), !dbg !198
  %bool_t = alloca i64, align 8, !dbg !198
  store i64 %call119, ptr %bool_t, align 8, !dbg !198
    #dbg_declare(ptr %bool_t, !122, !DIExpression(), !199)
  %call120 = call i64 @types_equal(i64 %call103, i64 %call119), !dbg !198
  %not.cmp = icmp eq i64 %call120, 0, !dbg !198
  %not = zext i1 %not.cmp to i64, !dbg !198
  %cond121 = trunc i64 %not to i1, !dbg !198
  br i1 %cond121, label %then122, label %else123, !dbg !198

match.next118:                                    ; preds = %match.arm96
  %match.cmp144 = icmp eq i64 %tag114, 31, !dbg !200
  br i1 %match.cmp144, label %match.arm143, label %match.next145, !dbg !200

then122:                                          ; preds = %match.arm116
  %self125 = load i64, ptr %self, align 8, !dbg !198, !tbaa !10
  %s.ptr126 = inttoptr i64 %payload99 to ptr, !dbg !198
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 2, !dbg !198
  %op_pos = load i64, ptr %field127, align 8, !dbg !198
  %call128 = call i64 @Checker.error(i64 %self125, i64 %op_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !198
  br label %merge124, !dbg !198

else123:                                          ; preds = %match.arm116
  br label %merge124, !dbg !198

merge124:                                         ; preds = %else123, %then122
  %ifval = phi i64 [ %call128, %then122 ], [ 0, %else123 ], !dbg !198
  %call129 = call i64 @types_equal(i64 %call108, i64 %call119), !dbg !198
  %not.cmp130 = icmp eq i64 %call129, 0, !dbg !198
  %not131 = zext i1 %not.cmp130 to i64, !dbg !198
  %cond132 = trunc i64 %not131 to i1, !dbg !198
  br i1 %cond132, label %then133, label %else134, !dbg !198

then133:                                          ; preds = %merge124
  %self136 = load i64, ptr %self, align 8, !dbg !198, !tbaa !10
  %s.ptr137 = inttoptr i64 %payload99 to ptr, !dbg !198
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 2, !dbg !198
  %op_pos139 = load i64, ptr %field138, align 8, !dbg !198
  %call140 = call i64 @Checker.error(i64 %self136, i64 %op_pos139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !198
  br label %merge135, !dbg !198

else134:                                          ; preds = %merge124
  br label %merge135, !dbg !198

merge135:                                         ; preds = %else134, %then133
  %ifval141 = phi i64 [ %call140, %then133 ], [ 0, %else134 ], !dbg !198
  %call142 = call i64 @mk_bool(), !dbg !200
  ret i64 %call142, !dbg !200

match.arm143:                                     ; preds = %match.next118
  %call146 = call i64 @mk_bool(), !dbg !201
  %bool_t147 = alloca i64, align 8, !dbg !201
  store i64 %call146, ptr %bool_t147, align 8, !dbg !201
    #dbg_declare(ptr %bool_t147, !123, !DIExpression(), !202)
  %call148 = call i64 @types_equal(i64 %call103, i64 %call146), !dbg !201
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !201
  %not150 = zext i1 %not.cmp149 to i64, !dbg !201
  %cond151 = trunc i64 %not150 to i1, !dbg !201
  br i1 %cond151, label %then152, label %else153, !dbg !201

match.next145:                                    ; preds = %match.next118
  %match.cmp176 = icmp eq i64 %tag114, 67, !dbg !203
  br i1 %match.cmp176, label %match.arm175, label %match.next177, !dbg !203

then152:                                          ; preds = %match.arm143
  %self155 = load i64, ptr %self, align 8, !dbg !201, !tbaa !10
  %s.ptr156 = inttoptr i64 %payload99 to ptr, !dbg !201
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 2, !dbg !201
  %op_pos158 = load i64, ptr %field157, align 8, !dbg !201
  %call159 = call i64 @Checker.error(i64 %self155, i64 %op_pos158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !201
  br label %merge154, !dbg !201

else153:                                          ; preds = %match.arm143
  br label %merge154, !dbg !201

merge154:                                         ; preds = %else153, %then152
  %ifval160 = phi i64 [ %call159, %then152 ], [ 0, %else153 ], !dbg !201
  %call161 = call i64 @types_equal(i64 %call108, i64 %call146), !dbg !201
  %not.cmp162 = icmp eq i64 %call161, 0, !dbg !201
  %not163 = zext i1 %not.cmp162 to i64, !dbg !201
  %cond164 = trunc i64 %not163 to i1, !dbg !201
  br i1 %cond164, label %then165, label %else166, !dbg !201

then165:                                          ; preds = %merge154
  %self168 = load i64, ptr %self, align 8, !dbg !201, !tbaa !10
  %s.ptr169 = inttoptr i64 %payload99 to ptr, !dbg !201
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 2, !dbg !201
  %op_pos171 = load i64, ptr %field170, align 8, !dbg !201
  %call172 = call i64 @Checker.error(i64 %self168, i64 %op_pos171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !201
  br label %merge167, !dbg !201

else166:                                          ; preds = %merge154
  br label %merge167, !dbg !201

merge167:                                         ; preds = %else166, %then165
  %ifval173 = phi i64 [ %call172, %then165 ], [ 0, %else166 ], !dbg !201
  %call174 = call i64 @mk_bool(), !dbg !203
  ret i64 %call174, !dbg !203

match.arm175:                                     ; preds = %match.next145
  %self178 = load i64, ptr %self, align 8, !dbg !203, !tbaa !10
  %s.ptr179 = inttoptr i64 %payload99 to ptr, !dbg !203
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 2, !dbg !203
  %op_pos181 = load i64, ptr %field180, align 8, !dbg !203
  %call182 = call i64 @Checker.check_secret_forbidden_ops(i64 %self178, i64 %op_pos181, i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !203
  %self183 = load i64, ptr %self, align 8, !dbg !203, !tbaa !10
  %s.ptr184 = inttoptr i64 %payload99 to ptr, !dbg !203
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 2, !dbg !203
  %op_pos186 = load i64, ptr %field185, align 8, !dbg !203
  %call187 = call i64 @Checker.check_secret_forbidden_ops(i64 %self183, i64 %op_pos186, i64 %call108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !203
  %call188 = call i64 @mk_bool(), !dbg !204
  ret i64 %call188, !dbg !204

match.next177:                                    ; preds = %match.next145
  %match.cmp190 = icmp eq i64 %tag114, 68, !dbg !204
  br i1 %match.cmp190, label %match.arm189, label %match.next191, !dbg !204

match.arm189:                                     ; preds = %match.next177
  %self192 = load i64, ptr %self, align 8, !dbg !204, !tbaa !10
  %s.ptr193 = inttoptr i64 %payload99 to ptr, !dbg !204
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 2, !dbg !204
  %op_pos195 = load i64, ptr %field194, align 8, !dbg !204
  %call196 = call i64 @Checker.check_secret_forbidden_ops(i64 %self192, i64 %op_pos195, i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !204
  %self197 = load i64, ptr %self, align 8, !dbg !204, !tbaa !10
  %s.ptr198 = inttoptr i64 %payload99 to ptr, !dbg !204
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 2, !dbg !204
  %op_pos200 = load i64, ptr %field199, align 8, !dbg !204
  %call201 = call i64 @Checker.check_secret_forbidden_ops(i64 %self197, i64 %op_pos200, i64 %call108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !204
  %call202 = call i64 @mk_bool(), !dbg !205
  ret i64 %call202, !dbg !205

match.next191:                                    ; preds = %match.next177
  %match.cmp204 = icmp eq i64 %tag114, 69, !dbg !205
  br i1 %match.cmp204, label %match.arm203, label %match.next205, !dbg !205

match.arm203:                                     ; preds = %match.next191
  %call206 = call i64 @mk_bool(), !dbg !206
  ret i64 %call206, !dbg !206

match.next205:                                    ; preds = %match.next191
  %match.cmp208 = icmp eq i64 %tag114, 70, !dbg !206
  br i1 %match.cmp208, label %match.arm207, label %match.next209, !dbg !206

match.arm207:                                     ; preds = %match.next205
  %call210 = call i64 @mk_bool(), !dbg !207
  ret i64 %call210, !dbg !207

match.next209:                                    ; preds = %match.next205
  %match.cmp212 = icmp eq i64 %tag114, 71, !dbg !207
  br i1 %match.cmp212, label %match.arm211, label %match.next213, !dbg !207

match.arm211:                                     ; preds = %match.next209
  %call214 = call i64 @mk_bool(), !dbg !208
  ret i64 %call214, !dbg !208

match.next213:                                    ; preds = %match.next209
  %match.cmp216 = icmp eq i64 %tag114, 72, !dbg !208
  br i1 %match.cmp216, label %match.arm215, label %match.next217, !dbg !208

match.arm215:                                     ; preds = %match.next213
  %call218 = call i64 @mk_bool(), !dbg !197
  ret i64 %call218, !dbg !197

match.next217:                                    ; preds = %match.next213
  br label %match.arm219, !dbg !197

match.arm219:                                     ; preds = %match.next217
  %self220 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call221 = call i64 @Checker.check_overflow(i64 %self220, i64 %payload99, i64 %call103, i64 %call108), !dbg !197
  store i64 %call221, ptr %match.res113, align 8, !dbg !197
  br label %match.end115, !dbg !197

then227:                                          ; preds = %match.end115
  %self230 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %s.ptr231 = inttoptr i64 %payload99 to ptr, !dbg !197
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr231, i32 0, i32 2, !dbg !197
  %op_pos233 = load i64, ptr %field232, align 8, !dbg !197
  %call234 = call i64 @Checker.error(i64 %self230, i64 %op_pos233, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !197
  br label %merge229, !dbg !197

else228:                                          ; preds = %match.end115
  br label %merge229, !dbg !197

merge229:                                         ; preds = %else228, %then227
  %ifval235 = phi i64 [ %call234, %then227 ], [ 0, %else228 ], !dbg !197
  ret i64 %call103, !dbg !196

match.arm236:                                     ; preds = %match.next98
  %payload239 = ashr i64 %e1, 8, !dbg !196
  %self240 = load i64, ptr %self, align 8, !dbg !209, !tbaa !10
  %s.ptr241 = inttoptr i64 %payload239 to ptr, !dbg !209
  %field242 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr241, i32 0, i32 2, !dbg !209
  %x = load i64, ptr %field242, align 8, !dbg !209
  %call243 = call i64 @Checker.check_expr(i64 %self240, i64 %x), !dbg !209
  %xt = alloca i64, align 8, !dbg !209
  store i64 %call243, ptr %xt, align 8, !dbg !209
    #dbg_declare(ptr %xt, !124, !DIExpression(), !210)
  %s.ptr244 = inttoptr i64 %payload239 to ptr, !dbg !209
  %field245 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr244, i32 0, i32 0, !dbg !209
  %op246 = load i64, ptr %field245, align 8, !dbg !209
  %match.res247 = alloca i64, align 8, !dbg !209
  store i64 0, ptr %match.res247, align 8, !dbg !209
  %tag248 = and i64 %op246, 255, !dbg !209
  %match.cmp251 = icmp eq i64 %tag248, 32, !dbg !209
  br i1 %match.cmp251, label %match.arm250, label %match.next252, !dbg !209

match.next238:                                    ; preds = %match.next98
  %match.cmp282 = icmp eq i64 %tag, 7, !dbg !211
  br i1 %match.cmp282, label %match.arm281, label %match.next283, !dbg !211

match.end249:                                     ; No predecessors!
  %match.val280 = load i64, ptr %match.res247, align 8, !dbg !211
  store i64 %match.val280, ptr %match.res, align 8, !dbg !211
  br label %match.end, !dbg !211

match.arm250:                                     ; preds = %match.arm236
  %call253 = call i64 @mk_bool(), !dbg !212
  %bool_t254 = alloca i64, align 8, !dbg !212
  store i64 %call253, ptr %bool_t254, align 8, !dbg !212
    #dbg_declare(ptr %bool_t254, !125, !DIExpression(), !213)
  %call255 = call i64 @compatible(i64 %call243, i64 %call253), !dbg !212
  %not.cmp256 = icmp eq i64 %call255, 0, !dbg !212
  %not257 = zext i1 %not.cmp256 to i64, !dbg !212
  %cond258 = trunc i64 %not257 to i1, !dbg !212
  br i1 %cond258, label %then259, label %else260, !dbg !212

match.next252:                                    ; preds = %match.arm236
  %match.cmp270 = icmp eq i64 %tag248, 74, !dbg !214
  br i1 %match.cmp270, label %match.arm269, label %match.next271, !dbg !214

then259:                                          ; preds = %match.arm250
  %self262 = load i64, ptr %self, align 8, !dbg !212, !tbaa !10
  %s.ptr263 = inttoptr i64 %payload239 to ptr, !dbg !212
  %field264 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr263, i32 0, i32 1, !dbg !212
  %op_pos265 = load i64, ptr %field264, align 8, !dbg !212
  %call266 = call i64 @Checker.error(i64 %self262, i64 %op_pos265, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !212
  br label %merge261, !dbg !212

else260:                                          ; preds = %match.arm250
  br label %merge261, !dbg !212

merge261:                                         ; preds = %else260, %then259
  %ifval267 = phi i64 [ %call266, %then259 ], [ 0, %else260 ], !dbg !212
  %call268 = call i64 @mk_bool(), !dbg !214
  ret i64 %call268, !dbg !214

match.arm269:                                     ; preds = %match.next252
  ret i64 %call243, !dbg !215

match.next271:                                    ; preds = %match.next252
  %match.cmp273 = icmp eq i64 %tag248, 78, !dbg !215
  br i1 %match.cmp273, label %match.arm272, label %match.next274, !dbg !215

match.arm272:                                     ; preds = %match.next271
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %s.ptr275 = inttoptr i64 %payload239 to ptr, !dbg !216
  %field276 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr275, i32 0, i32 3, !dbg !216
  %is_mut = load i64, ptr %field276, align 8, !dbg !216
  %field277 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !216
  store i64 %is_mut, ptr %field277, align 8, !dbg !216
  %field278 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !216
  store i64 %call243, ptr %field278, align 8, !dbg !216
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !216
  %shl = shl i64 %struct.i64, 8, !dbg !216
  %enum = or i64 %shl, 2, !dbg !216
  ret i64 %enum, !dbg !216

match.next274:                                    ; preds = %match.next271
  br label %match.arm279, !dbg !216

match.arm279:                                     ; preds = %match.next274
  ret i64 %call243, !dbg !211

match.arm281:                                     ; preds = %match.next238
  %payload284 = ashr i64 %e1, 8, !dbg !211
  %self285 = load i64, ptr %self, align 8, !dbg !211, !tbaa !10
  %s.ptr286 = inttoptr i64 %self285 to ptr, !dbg !211
  %field287 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr286, i32 0, i32 18, !dbg !211
  %current_fn_is_stackless = load i64, ptr %field287, align 8, !dbg !211
  %and.l = trunc i64 %current_fn_is_stackless to i1, !dbg !211
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !211

match.next283:                                    ; preds = %match.next238
  %match.cmp597 = icmp eq i64 %tag, 8, !dbg !217
  br i1 %match.cmp597, label %match.arm596, label %match.next598, !dbg !217

and.rhs:                                          ; preds = %match.arm281
  %self288 = load i64, ptr %self, align 8, !dbg !211, !tbaa !10
  %s.ptr289 = inttoptr i64 %self288 to ptr, !dbg !211
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr289, i32 0, i32 19, !dbg !211
  %stackless_stack_enabled = load i64, ptr %field290, align 8, !dbg !211
  %eq = icmp eq i64 %stackless_stack_enabled, 0, !dbg !211
  %eq.i64 = zext i1 %eq to i64, !dbg !211
  %and.r = trunc i64 %eq.i64 to i1, !dbg !211
  br label %and.merge, !dbg !211

and.merge:                                        ; preds = %and.rhs, %match.arm281
  %and = phi i64 [ 0, %match.arm281 ], [ %eq.i64, %and.rhs ], !dbg !211
  %cond291 = trunc i64 %and to i1, !dbg !211
  br i1 %cond291, label %then292, label %else293, !dbg !211

then292:                                          ; preds = %and.merge
  %s.ptr295 = inttoptr i64 %payload284 to ptr, !dbg !211
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr295, i32 0, i32 0, !dbg !211
  %func = load i64, ptr %field296, align 8, !dbg !211
  %match.res297 = alloca i64, align 8, !dbg !211
  store i64 0, ptr %match.res297, align 8, !dbg !211
  %tag298 = and i64 %func, 255, !dbg !211
  %match.cmp301 = icmp eq i64 %tag298, 0, !dbg !211
  br i1 %match.cmp301, label %match.arm300, label %match.next302, !dbg !211

else293:                                          ; preds = %and.merge
  br label %merge294, !dbg !218

merge294:                                         ; preds = %else293, %match.end299
  %ifval363 = phi i64 [ %match.val362, %match.end299 ], [ 0, %else293 ], !dbg !218
  %s.ptr364 = inttoptr i64 %payload284 to ptr, !dbg !218
  %field365 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr364, i32 0, i32 0, !dbg !218
  %func366 = load i64, ptr %field365, align 8, !dbg !218
  %match.res367 = alloca i64, align 8, !dbg !218
  store i64 0, ptr %match.res367, align 8, !dbg !218
  %tag368 = and i64 %func366, 255, !dbg !218
  %match.cmp371 = icmp eq i64 %tag368, 8, !dbg !218
  br i1 %match.cmp371, label %match.arm370, label %match.next372, !dbg !218

match.end299:                                     ; preds = %match.arm356, %merge311
  %match.val362 = load i64, ptr %match.res297, align 8, !dbg !218
  br label %merge294, !dbg !218

match.arm300:                                     ; preds = %then292
  %payload303 = ashr i64 %func, 8, !dbg !211
  %s.ptr304 = inttoptr i64 %payload303 to ptr, !dbg !211
  %field305 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr304, i32 0, i32 0, !dbg !211
  %name306 = load i64, ptr %field305, align 8, !dbg !211
  %call307 = call i64 @str_eq(i64 %name306, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !211
  %cond308 = trunc i64 %call307 to i1, !dbg !211
  br i1 %cond308, label %then309, label %else310, !dbg !211

match.next302:                                    ; preds = %then292
  br label %match.arm356, !dbg !218

then309:                                          ; preds = %match.arm300
  %self312 = load i64, ptr %self, align 8, !dbg !219, !tbaa !10
  %s.ptr313 = inttoptr i64 %self312 to ptr, !dbg !219
  %field314 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr313, i32 0, i32 19, !dbg !219
  store i64 1, ptr %field314, align 8, !dbg !219
  %call315 = call i64 @Map.new(), !dbg !220
  %self316 = load i64, ptr %self, align 8, !dbg !220, !tbaa !10
  %s.ptr317 = inttoptr i64 %self316 to ptr, !dbg !220
  %field318 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr317, i32 0, i32 12, !dbg !220
  store i64 %call315, ptr %field318, align 8, !dbg !220
  br label %merge311, !dbg !220

else310:                                          ; preds = %match.arm300
  %s.ptr319 = inttoptr i64 %payload303 to ptr, !dbg !220
  %field320 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr319, i32 0, i32 0, !dbg !220
  %name321 = load i64, ptr %field320, align 8, !dbg !220
  %call322 = call i64 @str_eq(i64 %name321, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !220
  %or.l = trunc i64 %call322 to i1, !dbg !220
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !220

merge311:                                         ; preds = %merge330, %then309
  %ifval355 = phi i64 [ %call315, %then309 ], [ %ifval354, %merge330 ], !dbg !218
  store i64 %ifval355, ptr %match.res297, align 8, !dbg !218
  br label %match.end299, !dbg !218

or.rhs:                                           ; preds = %else310
  %s.ptr323 = inttoptr i64 %payload303 to ptr, !dbg !220
  %field324 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr323, i32 0, i32 0, !dbg !220
  %name325 = load i64, ptr %field324, align 8, !dbg !220
  %call326 = call i64 @str_eq(i64 %name325, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !220
  br label %or.merge, !dbg !220

or.merge:                                         ; preds = %or.rhs, %else310
  %or = phi i64 [ 1, %else310 ], [ %call326, %or.rhs ], !dbg !220
  %cond327 = trunc i64 %or to i1, !dbg !220
  br i1 %cond327, label %then328, label %else329, !dbg !220

then328:                                          ; preds = %or.merge
  br label %merge330, !dbg !220

else329:                                          ; preds = %or.merge
  %self331 = load i64, ptr %self, align 8, !dbg !218, !tbaa !10
  %s.ptr332 = inttoptr i64 %self331 to ptr, !dbg !218
  %field333 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr332, i32 0, i32 20, !dbg !218
  %stackless_fns = load i64, ptr %field333, align 8, !dbg !218
  %s.ptr334 = inttoptr i64 %payload303 to ptr, !dbg !218
  %field335 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr334, i32 0, i32 0, !dbg !218
  %name336 = load i64, ptr %field335, align 8, !dbg !218
  %call337 = call i64 @Map.get(i64 %stackless_fns, i64 %name336), !dbg !218
  %callee_stackless = alloca i64, align 8, !dbg !218
  store i64 %call337, ptr %callee_stackless, align 8, !dbg !218
    #dbg_declare(ptr %callee_stackless, !126, !DIExpression(), !221)
  %match.res338 = alloca i64, align 8, !dbg !218
  store i64 0, ptr %match.res338, align 8, !dbg !218
  %tag339 = and i64 %call337, 255, !dbg !218
  %tag.val342 = call i64 @Option.Some(), !dbg !218
  %match.cmp343 = icmp eq i64 %tag339, %tag.val342, !dbg !218
  br i1 %match.cmp343, label %match.arm341, label %match.next344, !dbg !218

merge330:                                         ; preds = %match.end340, %then328
  %ifval354 = phi i64 [ 0, %then328 ], [ %match.val353, %match.end340 ], !dbg !218
  br label %merge311, !dbg !218

match.end340:                                     ; preds = %match.arm346, %match.next344, %match.arm341
  %match.val353 = load i64, ptr %match.res338, align 8, !dbg !218
  br label %merge330, !dbg !218

match.arm341:                                     ; preds = %else329
  %payload345 = ashr i64 %call337, 8, !dbg !218
  br label %match.end340, !dbg !218

match.next344:                                    ; preds = %else329
  %tag.val347 = call i64 @Option.None(), !dbg !218
  %match.cmp348 = icmp eq i64 %tag339, %tag.val347, !dbg !218
  br i1 %match.cmp348, label %match.arm346, label %match.end340, !dbg !218

match.arm346:                                     ; preds = %match.next344
  %self349 = load i64, ptr %self, align 8, !dbg !218, !tbaa !10
  %s.ptr350 = inttoptr i64 %payload284 to ptr, !dbg !218
  %field351 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr350, i32 0, i32 1, !dbg !218
  %lp_pos = load i64, ptr %field351, align 8, !dbg !218
  %call352 = call i64 @Checker.error(i64 %self349, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !218
  store i64 %call352, ptr %match.res338, align 8, !dbg !218
  br label %match.end340, !dbg !218

match.arm356:                                     ; preds = %match.next302
  %self357 = load i64, ptr %self, align 8, !dbg !218, !tbaa !10
  %s.ptr358 = inttoptr i64 %payload284 to ptr, !dbg !218
  %field359 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr358, i32 0, i32 1, !dbg !218
  %lp_pos360 = load i64, ptr %field359, align 8, !dbg !218
  %call361 = call i64 @Checker.error(i64 %self357, i64 %lp_pos360, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !218
  store i64 %call361, ptr %match.res297, align 8, !dbg !218
  br label %match.end299, !dbg !218

match.end369:                                     ; preds = %match.end465
  %match.val595 = load i64, ptr %match.res367, align 8, !dbg !217
  store i64 %match.val595, ptr %match.res, align 8, !dbg !217
  br label %match.end, !dbg !217

match.arm370:                                     ; preds = %merge294
  %payload373 = ashr i64 %func366, 8, !dbg !218
  %s.ptr374 = inttoptr i64 %payload373 to ptr, !dbg !218
  %field375 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr374, i32 0, i32 0, !dbg !218
  %x376 = load i64, ptr %field375, align 8, !dbg !218
  %match.res377 = alloca i64, align 8, !dbg !218
  store i64 0, ptr %match.res377, align 8, !dbg !218
  %tag378 = and i64 %x376, 255, !dbg !218
  %match.cmp381 = icmp eq i64 %tag378, 0, !dbg !218
  br i1 %match.cmp381, label %match.arm380, label %match.next382, !dbg !218

match.next372:                                    ; preds = %merge294
  %match.cmp452 = icmp eq i64 %tag368, 0, !dbg !222
  br i1 %match.cmp452, label %match.arm451, label %match.next453, !dbg !222

match.end379:                                     ; preds = %match.arm448, %match.end394
  %match.val449 = load i64, ptr %match.res377, align 8, !dbg !223
  %call450 = call i64 @mk_void(), !dbg !222
  ret i64 %call450, !dbg !222

match.arm380:                                     ; preds = %match.arm370
  %payload383 = ashr i64 %x376, 8, !dbg !218
  %self384 = load i64, ptr %self, align 8, !dbg !224, !tbaa !10
  %s.ptr385 = inttoptr i64 %self384 to ptr, !dbg !224
  %field386 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr385, i32 0, i32 11, !dbg !224
  %locals387 = load i64, ptr %field386, align 8, !dbg !224
  %s.ptr388 = inttoptr i64 %payload383 to ptr, !dbg !224
  %field389 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr388, i32 0, i32 0, !dbg !224
  %name390 = load i64, ptr %field389, align 8, !dbg !224
  %call391 = call i64 @Map.get(i64 %locals387, i64 %name390), !dbg !224
  %recv_type = alloca i64, align 8, !dbg !224
  store i64 %call391, ptr %recv_type, align 8, !dbg !224
    #dbg_declare(ptr %recv_type, !127, !DIExpression(), !225)
  %match.res392 = alloca i64, align 8, !dbg !224
  store i64 0, ptr %match.res392, align 8, !dbg !224
  %tag393 = and i64 %call391, 255, !dbg !224
  %tag.val396 = call i64 @Option.Some(), !dbg !224
  %match.cmp397 = icmp eq i64 %tag393, %tag.val396, !dbg !224
  br i1 %match.cmp397, label %match.arm395, label %match.next398, !dbg !224

match.next382:                                    ; preds = %match.arm370
  br label %match.arm448, !dbg !223

match.end394:                                     ; preds = %match.end423, %match.next398, %merge404
  %match.val447 = load i64, ptr %match.res392, align 8, !dbg !223
  store i64 %match.val447, ptr %match.res377, align 8, !dbg !223
  br label %match.end379, !dbg !223

match.arm395:                                     ; preds = %match.arm380
  %payload399 = ashr i64 %call391, 8, !dbg !224
  %call400 = call i64 @is_secret_type(i64 %payload399), !dbg !224
  %cond401 = trunc i64 %call400 to i1, !dbg !224
  br i1 %cond401, label %then402, label %else403, !dbg !224

match.next398:                                    ; preds = %match.arm380
  %tag.val411 = call i64 @Option.None(), !dbg !226
  %match.cmp412 = icmp eq i64 %tag393, %tag.val411, !dbg !226
  br i1 %match.cmp412, label %match.arm410, label %match.end394, !dbg !226

then402:                                          ; preds = %match.arm395
  %self405 = load i64, ptr %self, align 8, !dbg !226, !tbaa !10
  %s.ptr406 = inttoptr i64 %payload373 to ptr, !dbg !226
  %field407 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr406, i32 0, i32 1, !dbg !226
  %field408 = load i64, ptr %field407, align 8, !dbg !226
  %call409 = call i64 @Checker.check_secret_method_call(i64 %self405, i64 %field408, i64 %payload284, i64 %payload399), !dbg !226
  ret i64 %call409, !dbg !226

else403:                                          ; preds = %match.arm395
  br label %merge404, !dbg !226

merge404:                                         ; preds = %else403
  store i64 0, ptr %match.res392, align 8, !dbg !226
  br label %match.end394, !dbg !226

match.arm410:                                     ; preds = %match.next398
  %self413 = load i64, ptr %self, align 8, !dbg !227, !tbaa !10
  %s.ptr414 = inttoptr i64 %self413 to ptr, !dbg !227
  %field415 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr414, i32 0, i32 3, !dbg !227
  %types416 = load i64, ptr %field415, align 8, !dbg !227
  %s.ptr417 = inttoptr i64 %payload383 to ptr, !dbg !227
  %field418 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr417, i32 0, i32 0, !dbg !227
  %name419 = load i64, ptr %field418, align 8, !dbg !227
  %call420 = call i64 @Map.get(i64 %types416, i64 %name419), !dbg !227
  %type_lookup = alloca i64, align 8, !dbg !227
  store i64 %call420, ptr %type_lookup, align 8, !dbg !227
    #dbg_declare(ptr %type_lookup, !128, !DIExpression(), !228)
  %match.res421 = alloca i64, align 8, !dbg !227
  store i64 0, ptr %match.res421, align 8, !dbg !227
  %tag422 = and i64 %call420, 255, !dbg !227
  %tag.val425 = call i64 @Option.Some(), !dbg !227
  %match.cmp426 = icmp eq i64 %tag422, %tag.val425, !dbg !227
  br i1 %match.cmp426, label %match.arm424, label %match.next427, !dbg !227

match.end423:                                     ; preds = %match.arm443, %match.next427, %merge437
  %match.val446 = load i64, ptr %match.res421, align 8, !dbg !223
  store i64 %match.val446, ptr %match.res392, align 8, !dbg !223
  br label %match.end394, !dbg !223

match.arm424:                                     ; preds = %match.arm410
  %payload428 = ashr i64 %call420, 8, !dbg !227
  %self429 = load i64, ptr %self, align 8, !dbg !227, !tbaa !10
  %s.ptr430 = inttoptr i64 %payload383 to ptr, !dbg !227
  %field431 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr430, i32 0, i32 0, !dbg !227
  %name432 = load i64, ptr %field431, align 8, !dbg !227
  %call433 = call i64 @Checker.is_secret_type_name(i64 %self429, i64 %name432), !dbg !227
  %cond434 = trunc i64 %call433 to i1, !dbg !227
  br i1 %cond434, label %then435, label %else436, !dbg !227

match.next427:                                    ; preds = %match.arm410
  %tag.val444 = call i64 @Option.None(), !dbg !223
  %match.cmp445 = icmp eq i64 %tag422, %tag.val444, !dbg !223
  br i1 %match.cmp445, label %match.arm443, label %match.end423, !dbg !223

then435:                                          ; preds = %match.arm424
  %self438 = load i64, ptr %self, align 8, !dbg !223, !tbaa !10
  %s.ptr439 = inttoptr i64 %payload373 to ptr, !dbg !223
  %field440 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr439, i32 0, i32 1, !dbg !223
  %field441 = load i64, ptr %field440, align 8, !dbg !223
  %call442 = call i64 @Checker.check_secret_method_call(i64 %self438, i64 %field441, i64 %payload284, i64 %payload428), !dbg !223
  ret i64 %call442, !dbg !223

else436:                                          ; preds = %match.arm424
  br label %merge437, !dbg !223

merge437:                                         ; preds = %else436
  store i64 0, ptr %match.res421, align 8, !dbg !223
  br label %match.end423, !dbg !223

match.arm443:                                     ; preds = %match.next427
  br label %match.end423, !dbg !223

match.arm448:                                     ; preds = %match.next382
  br label %match.end379, !dbg !223

match.arm451:                                     ; preds = %match.next372
  %payload454 = ashr i64 %func366, 8, !dbg !222
  %self455 = load i64, ptr %self, align 8, !dbg !229, !tbaa !10
  %s.ptr456 = inttoptr i64 %self455 to ptr, !dbg !229
  %field457 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr456, i32 0, i32 4, !dbg !229
  %funcs458 = load i64, ptr %field457, align 8, !dbg !229
  %s.ptr459 = inttoptr i64 %payload454 to ptr, !dbg !229
  %field460 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr459, i32 0, i32 0, !dbg !229
  %name461 = load i64, ptr %field460, align 8, !dbg !229
  %call462 = call i64 @Map.get(i64 %funcs458, i64 %name461), !dbg !229
  %found = alloca i64, align 8, !dbg !229
  store i64 %call462, ptr %found, align 8, !dbg !229
    #dbg_declare(ptr %found, !129, !DIExpression(), !230)
  %match.res463 = alloca i64, align 8, !dbg !229
  store i64 0, ptr %match.res463, align 8, !dbg !229
  %tag464 = and i64 %call462, 255, !dbg !229
  %tag.val467 = call i64 @Option.Some(), !dbg !229
  %match.cmp468 = icmp eq i64 %tag464, %tag.val467, !dbg !229
  br i1 %match.cmp468, label %match.arm466, label %match.next469, !dbg !229

match.next453:                                    ; preds = %match.next372
  br label %match.arm593, !dbg !231

match.end465:                                     ; preds = %match.next469
  %match.val592 = load i64, ptr %match.res463, align 8, !dbg !231
  store i64 %match.val592, ptr %match.res367, align 8, !dbg !231
  br label %match.end369, !dbg !231

match.arm466:                                     ; preds = %match.arm451
  %payload470 = ashr i64 %call462, 8, !dbg !229
  %call471 = call i64 @CallExpr.__field_get_type_args(i64 %payload284), !dbg !232
  %ta_list = alloca i64, align 8, !dbg !232
  store i64 %call471, ptr %ta_list, align 8, !dbg !232
    #dbg_declare(ptr %ta_list, !130, !DIExpression(), !233)
  %call472 = call i64 @List.len(i64 %call471), !dbg !234
  %ta_count = alloca i64, align 8, !dbg !234
  store i64 %call472, ptr %ta_count, align 8, !dbg !234
    #dbg_declare(ptr %ta_count, !131, !DIExpression(), !235)
  %tai = alloca i64, align 8, !dbg !236
  store i64 0, ptr %tai, align 8, !dbg !236, !tbaa !10
    #dbg_declare(ptr %tai, !132, !DIExpression(), !237)
  br label %while.cond473, !dbg !238

match.next469:                                    ; preds = %match.arm451
  %tag.val589 = call i64 @Option.None(), !dbg !239
  %match.cmp590 = icmp eq i64 %tag464, %tag.val589, !dbg !239
  br i1 %match.cmp590, label %match.arm588, label %match.end465, !dbg !239

while.cond473:                                    ; preds = %merge488, %match.arm466
  %tai476 = load i64, ptr %tai, align 8, !dbg !238, !tbaa !10
  %lt477 = icmp slt i64 %tai476, %call472, !dbg !238
  %lt.i64478 = zext i1 %lt477 to i64, !dbg !238
  %cond479 = trunc i64 %lt.i64478 to i1, !dbg !238
  br i1 %cond479, label %while.body474, label %while.end475, !dbg !238

while.body474:                                    ; preds = %while.cond473
  %tai480 = load i64, ptr %tai, align 8, !dbg !240, !tbaa !10
  %idx481 = call i64 @List.__index(i64 %call471, i64 %tai480), !dbg !240
  %ta = alloca i64, align 8, !dbg !240
  store i64 %idx481, ptr %ta, align 8, !dbg !240
    #dbg_declare(ptr %ta, !133, !DIExpression(), !241)
  %self482 = load i64, ptr %self, align 8, !dbg !242, !tbaa !10
  %call483 = call i64 @Checker.resolve_type_arg_name(i64 %self482, i64 %idx481), !dbg !242
  %concrete = alloca i64, align 8, !dbg !242
  store i64 %call483, ptr %concrete, align 8, !dbg !242
    #dbg_declare(ptr %concrete, !134, !DIExpression(), !243)
  %streq484 = call i64 @str_eq(i64 %call483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !242
  %strne.cmp = icmp eq i64 %streq484, 0, !dbg !242
  %strne = zext i1 %strne.cmp to i64, !dbg !242
  %cond485 = trunc i64 %strne to i1, !dbg !242
  br i1 %cond485, label %then486, label %else487, !dbg !242

while.end475:                                     ; preds = %while.cond473
  %call501 = call i64 @FuncTypeInfo.__field_get_effects(i64 %payload470), !dbg !244
  %callee_effects = alloca i64, align 8, !dbg !244
  store i64 %call501, ptr %callee_effects, align 8, !dbg !244
    #dbg_declare(ptr %callee_effects, !135, !DIExpression(), !245)
  %call502 = call i64 @List.len(i64 %call501), !dbg !246
  %callee_eff_count = alloca i64, align 8, !dbg !246
  store i64 %call502, ptr %callee_eff_count, align 8, !dbg !246
    #dbg_declare(ptr %callee_eff_count, !136, !DIExpression(), !247)
  %ei = alloca i64, align 8, !dbg !248
  store i64 0, ptr %ei, align 8, !dbg !248, !tbaa !10
    #dbg_declare(ptr %ei, !137, !DIExpression(), !249)
  br label %while.cond503, !dbg !250

then486:                                          ; preds = %while.body474
  %self489 = load i64, ptr %self, align 8, !dbg !242, !tbaa !10
  %s.ptr490 = inttoptr i64 %payload454 to ptr, !dbg !242
  %field491 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr490, i32 0, i32 0, !dbg !242
  %name492 = load i64, ptr %field491, align 8, !dbg !242
  %tai493 = load i64, ptr %tai, align 8, !dbg !242, !tbaa !10
  %s.ptr494 = inttoptr i64 %payload284 to ptr, !dbg !242
  %field495 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr494, i32 0, i32 1, !dbg !242
  %lp_pos496 = load i64, ptr %field495, align 8, !dbg !242
  %call497 = call i64 @Checker.check_call_bounds(i64 %self489, i64 %name492, i64 %tai493, i64 %call483, i64 %lp_pos496), !dbg !242
  br label %merge488, !dbg !242

else487:                                          ; preds = %while.body474
  br label %merge488, !dbg !242

merge488:                                         ; preds = %else487, %then486
  %ifval498 = phi i64 [ %call497, %then486 ], [ 0, %else487 ], !dbg !242
  %tai499 = load i64, ptr %tai, align 8, !dbg !251, !tbaa !10
  %add500 = add i64 %tai499, 1, !dbg !251
  store i64 %add500, ptr %tai, align 8, !dbg !251, !tbaa !10
  br label %while.cond473, !dbg !251

while.cond503:                                    ; preds = %merge519, %while.end475
  %ei506 = load i64, ptr %ei, align 8, !dbg !250, !tbaa !10
  %lt507 = icmp slt i64 %ei506, %call502, !dbg !250
  %lt.i64508 = zext i1 %lt507 to i64, !dbg !250
  %cond509 = trunc i64 %lt.i64508 to i1, !dbg !250
  br i1 %cond509, label %while.body504, label %while.end505, !dbg !250

while.body504:                                    ; preds = %while.cond503
  %ei510 = load i64, ptr %ei, align 8, !dbg !252, !tbaa !10
  %idx511 = call i64 @List.__index(i64 %call501, i64 %ei510), !dbg !252
  %eff = alloca i64, align 8, !dbg !252
  store i64 %idx511, ptr %eff, align 8, !dbg !252
    #dbg_declare(ptr %eff, !138, !DIExpression(), !253)
  %self512 = load i64, ptr %self, align 8, !dbg !252, !tbaa !10
  %call513 = call i64 @Checker.current_fn_has_effect(i64 %self512, i64 %idx511), !dbg !252
  %eq514 = icmp eq i64 %call513, 0, !dbg !252
  %eq.i64515 = zext i1 %eq514 to i64, !dbg !252
  %cond516 = trunc i64 %eq.i64515 to i1, !dbg !252
  br i1 %cond516, label %then517, label %else518, !dbg !252

while.end505:                                     ; preds = %while.cond503
  %self531 = load i64, ptr %self, align 8, !dbg !254, !tbaa !10
  %s.ptr532 = inttoptr i64 %payload454 to ptr, !dbg !254
  %field533 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr532, i32 0, i32 0, !dbg !254
  %name534 = load i64, ptr %field533, align 8, !dbg !254
  %call535 = call i64 @Checker.is_deprecated(i64 %self531, i64 %name534), !dbg !254
  %cond536 = trunc i64 %call535 to i1, !dbg !254
  br i1 %cond536, label %then537, label %else538, !dbg !254

then517:                                          ; preds = %while.body504
  %self520 = load i64, ptr %self, align 8, !dbg !252, !tbaa !10
  %s.ptr521 = inttoptr i64 %payload284 to ptr, !dbg !252
  %field522 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr521, i32 0, i32 1, !dbg !252
  %lp_pos523 = load i64, ptr %field522, align 8, !dbg !252
  %s.ptr524 = inttoptr i64 %payload454 to ptr, !dbg !252
  %field525 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr524, i32 0, i32 0, !dbg !252
  %name526 = load i64, ptr %field525, align 8, !dbg !252
  %call527 = call i64 @Checker.emit_effect_error(i64 %self520, i64 %lp_pos523, i64 %name526, i64 %idx511), !dbg !252
  br label %merge519, !dbg !252

else518:                                          ; preds = %while.body504
  br label %merge519, !dbg !252

merge519:                                         ; preds = %else518, %then517
  %ifval528 = phi i64 [ %call527, %then517 ], [ 0, %else518 ], !dbg !252
  %ei529 = load i64, ptr %ei, align 8, !dbg !254, !tbaa !10
  %add530 = add i64 %ei529, 1, !dbg !254
  store i64 %add530, ptr %ei, align 8, !dbg !254, !tbaa !10
  br label %while.cond503, !dbg !254

then537:                                          ; preds = %while.end505
  %self540 = load i64, ptr %self, align 8, !dbg !254, !tbaa !10
  %s.ptr541 = inttoptr i64 %payload284 to ptr, !dbg !254
  %field542 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr541, i32 0, i32 1, !dbg !254
  %lp_pos543 = load i64, ptr %field542, align 8, !dbg !254
  %s.ptr544 = inttoptr i64 %payload454 to ptr, !dbg !254
  %field545 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr544, i32 0, i32 0, !dbg !254
  %name546 = load i64, ptr %field545, align 8, !dbg !254
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %name546), !dbg !254
  %concat547 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !254
  %call548 = call i64 @Checker.warning(i64 %self540, i64 %lp_pos543, i64 %concat547), !dbg !254
  br label %merge539, !dbg !254

else538:                                          ; preds = %while.end505
  br label %merge539, !dbg !254

merge539:                                         ; preds = %else538, %then537
  %ifval549 = phi i64 [ %call548, %then537 ], [ 0, %else538 ], !dbg !254
  %self550 = load i64, ptr %self, align 8, !dbg !255, !tbaa !10
  %s.ptr551 = inttoptr i64 %self550 to ptr, !dbg !255
  %field552 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr551, i32 0, i32 23, !dbg !255
  %foreign_fns = load i64, ptr %field552, align 8, !dbg !255
  %s.ptr553 = inttoptr i64 %payload454 to ptr, !dbg !255
  %field554 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr553, i32 0, i32 0, !dbg !255
  %name555 = load i64, ptr %field554, align 8, !dbg !255
  %call556 = call i64 @Map.get(i64 %foreign_fns, i64 %name555), !dbg !255
  %is_foreign = alloca i64, align 8, !dbg !255
  store i64 %call556, ptr %is_foreign, align 8, !dbg !255
    #dbg_declare(ptr %is_foreign, !139, !DIExpression(), !256)
  %match.res557 = alloca i64, align 8, !dbg !255
  store i64 0, ptr %match.res557, align 8, !dbg !255
  %tag558 = and i64 %call556, 255, !dbg !255
  %tag.val561 = call i64 @Option.Some(), !dbg !255
  %match.cmp562 = icmp eq i64 %tag558, %tag.val561, !dbg !255
  br i1 %match.cmp562, label %match.arm560, label %match.next563, !dbg !255

match.end559:                                     ; preds = %match.arm583, %match.next563, %merge573
  %match.val586 = load i64, ptr %match.res557, align 8, !dbg !255
  %call587 = call i64 @FuncTypeInfo.__field_get_ret(i64 %payload470), !dbg !239
  ret i64 %call587, !dbg !239

match.arm560:                                     ; preds = %merge539
  %payload564 = ashr i64 %call556, 8, !dbg !255
  %self565 = load i64, ptr %self, align 8, !dbg !255, !tbaa !10
  %s.ptr566 = inttoptr i64 %self565 to ptr, !dbg !255
  %field567 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr566, i32 0, i32 26, !dbg !255
  %in_unsafe_depth = load i64, ptr %field567, align 8, !dbg !255
  %eq568 = icmp eq i64 %in_unsafe_depth, 0, !dbg !255
  %eq.i64569 = zext i1 %eq568 to i64, !dbg !255
  %cond570 = trunc i64 %eq.i64569 to i1, !dbg !255
  br i1 %cond570, label %then571, label %else572, !dbg !255

match.next563:                                    ; preds = %merge539
  %tag.val584 = call i64 @Option.None(), !dbg !255
  %match.cmp585 = icmp eq i64 %tag558, %tag.val584, !dbg !255
  br i1 %match.cmp585, label %match.arm583, label %match.end559, !dbg !255

then571:                                          ; preds = %match.arm560
  %self574 = load i64, ptr %self, align 8, !dbg !255, !tbaa !10
  %s.ptr575 = inttoptr i64 %payload284 to ptr, !dbg !255
  %field576 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr575, i32 0, i32 1, !dbg !255
  %lp_pos577 = load i64, ptr %field576, align 8, !dbg !255
  %s.ptr578 = inttoptr i64 %payload454 to ptr, !dbg !255
  %field579 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr578, i32 0, i32 0, !dbg !255
  %name580 = load i64, ptr %field579, align 8, !dbg !255
  %call581 = call i64 @Checker.emit_ffi_unsafe_error(i64 %self574, i64 %lp_pos577, i64 %name580), !dbg !255
  br label %merge573, !dbg !255

else572:                                          ; preds = %match.arm560
  br label %merge573, !dbg !255

merge573:                                         ; preds = %else572, %then571
  %ifval582 = phi i64 [ %call581, %then571 ], [ 0, %else572 ], !dbg !255
  store i64 %ifval582, ptr %match.res557, align 8, !dbg !255
  br label %match.end559, !dbg !255

match.arm583:                                     ; preds = %match.next563
  br label %match.end559, !dbg !255

match.arm588:                                     ; preds = %match.next469
  %call591 = call i64 @mk_void(), !dbg !231
  ret i64 %call591, !dbg !231

match.arm593:                                     ; preds = %match.next453
  %call594 = call i64 @mk_void(), !dbg !217
  ret i64 %call594, !dbg !217

match.arm596:                                     ; preds = %match.next283
  %payload599 = ashr i64 %e1, 8, !dbg !217
  %self600 = load i64, ptr %self, align 8, !dbg !257, !tbaa !10
  %s.ptr601 = inttoptr i64 %payload599 to ptr, !dbg !257
  %field602 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr601, i32 0, i32 0, !dbg !257
  %x603 = load i64, ptr %field602, align 8, !dbg !257
  %call604 = call i64 @Checker.check_expr(i64 %self600, i64 %x603), !dbg !257
  %xt605 = alloca i64, align 8, !dbg !257
  store i64 %call604, ptr %xt605, align 8, !dbg !257
    #dbg_declare(ptr %xt605, !140, !DIExpression(), !258)
  %call606 = call i64 @mk_void(), !dbg !259
  ret i64 %call606, !dbg !259

match.next598:                                    ; preds = %match.next283
  %match.cmp608 = icmp eq i64 %tag, 9, !dbg !259
  br i1 %match.cmp608, label %match.arm607, label %match.next609, !dbg !259

match.arm607:                                     ; preds = %match.next598
  %payload610 = ashr i64 %e1, 8, !dbg !259
  %self611 = load i64, ptr %self, align 8, !dbg !260, !tbaa !10
  %s.ptr612 = inttoptr i64 %payload610 to ptr, !dbg !260
  %field613 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr612, i32 0, i32 0, !dbg !260
  %x614 = load i64, ptr %field613, align 8, !dbg !260
  %call615 = call i64 @Checker.check_expr(i64 %self611, i64 %x614), !dbg !260
  %base_type = alloca i64, align 8, !dbg !260
  store i64 %call615, ptr %base_type, align 8, !dbg !260
    #dbg_declare(ptr %base_type, !141, !DIExpression(), !261)
  %self616 = load i64, ptr %self, align 8, !dbg !262, !tbaa !10
  %s.ptr617 = inttoptr i64 %payload610 to ptr, !dbg !262
  %field618 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr617, i32 0, i32 2, !dbg !262
  %index = load i64, ptr %field618, align 8, !dbg !262
  %call619 = call i64 @Checker.check_expr(i64 %self616, i64 %index), !dbg !262
  %index_type = alloca i64, align 8, !dbg !262
  store i64 %call619, ptr %index_type, align 8, !dbg !262
    #dbg_declare(ptr %index_type, !142, !DIExpression(), !263)
  %self620 = load i64, ptr %self, align 8, !dbg !262, !tbaa !10
  %call621 = call i64 @Checker.check_index_bounds(i64 %self620, i64 %payload610, i64 %call615, i64 %call619), !dbg !262
  %self622 = load i64, ptr %self, align 8, !dbg !264, !tbaa !10
  %call623 = call i64 @Checker.element_type(i64 %self622, i64 %call615), !dbg !264
  ret i64 %call623, !dbg !264

match.next609:                                    ; preds = %match.next598
  %match.cmp625 = icmp eq i64 %tag, 10, !dbg !264
  br i1 %match.cmp625, label %match.arm624, label %match.next626, !dbg !264

match.arm624:                                     ; preds = %match.next609
  %payload627 = ashr i64 %e1, 8, !dbg !264
  %self628 = load i64, ptr %self, align 8, !dbg !265, !tbaa !10
  %s.ptr629 = inttoptr i64 %payload627 to ptr, !dbg !265
  %field630 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr629, i32 0, i32 0, !dbg !265
  %x631 = load i64, ptr %field630, align 8, !dbg !265
  %call632 = call i64 @Checker.check_expr(i64 %self628, i64 %x631), !dbg !265
  %base_type633 = alloca i64, align 8, !dbg !265
  store i64 %call632, ptr %base_type633, align 8, !dbg !265
    #dbg_declare(ptr %base_type633, !143, !DIExpression(), !266)
  %low_type = alloca i64, align 8, !dbg !267
  %call634 = call i64 @mk_void(), !dbg !267
  store i64 %call634, ptr %low_type, align 8, !dbg !267, !tbaa !10
    #dbg_declare(ptr %low_type, !144, !DIExpression(), !268)
  %high_type = alloca i64, align 8, !dbg !269
  %call635 = call i64 @mk_void(), !dbg !269
  store i64 %call635, ptr %high_type, align 8, !dbg !269, !tbaa !10
    #dbg_declare(ptr %high_type, !145, !DIExpression(), !270)
  %s.ptr636 = inttoptr i64 %payload627 to ptr, !dbg !269
  %field637 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr636, i32 0, i32 2, !dbg !269
  %low = load i64, ptr %field637, align 8, !dbg !269
  %match.res638 = alloca i64, align 8, !dbg !269
  store i64 0, ptr %match.res638, align 8, !dbg !269
  %tag639 = and i64 %low, 255, !dbg !269
  %tag.val642 = call i64 @Option.Some(), !dbg !269
  %match.cmp643 = icmp eq i64 %tag639, %tag.val642, !dbg !269
  br i1 %match.cmp643, label %match.arm641, label %match.next644, !dbg !269

match.next626:                                    ; preds = %match.next609
  %match.cmp674 = icmp eq i64 %tag, 12, !dbg !271
  br i1 %match.cmp674, label %match.arm673, label %match.next675, !dbg !271

match.end640:                                     ; preds = %match.arm648, %match.next644, %match.arm641
  %match.val651 = load i64, ptr %match.res638, align 8, !dbg !272
  %s.ptr652 = inttoptr i64 %payload627 to ptr, !dbg !272
  %field653 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr652, i32 0, i32 3, !dbg !272
  %high = load i64, ptr %field653, align 8, !dbg !272
  %match.res654 = alloca i64, align 8, !dbg !272
  store i64 0, ptr %match.res654, align 8, !dbg !272
  %tag655 = and i64 %high, 255, !dbg !272
  %tag.val658 = call i64 @Option.Some(), !dbg !272
  %match.cmp659 = icmp eq i64 %tag655, %tag.val658, !dbg !272
  br i1 %match.cmp659, label %match.arm657, label %match.next660, !dbg !272

match.arm641:                                     ; preds = %match.arm624
  %payload645 = ashr i64 %low, 8, !dbg !269
  %self646 = load i64, ptr %self, align 8, !dbg !272, !tbaa !10
  %call647 = call i64 @Checker.check_expr(i64 %self646, i64 %payload645), !dbg !272
  store i64 %call647, ptr %low_type, align 8, !dbg !272, !tbaa !10
  store i64 %call647, ptr %match.res638, align 8, !dbg !272
  br label %match.end640, !dbg !272

match.next644:                                    ; preds = %match.arm624
  %tag.val649 = call i64 @Option.None(), !dbg !272
  %match.cmp650 = icmp eq i64 %tag639, %tag.val649, !dbg !272
  br i1 %match.cmp650, label %match.arm648, label %match.end640, !dbg !272

match.arm648:                                     ; preds = %match.next644
  br label %match.end640, !dbg !272

match.end656:                                     ; preds = %match.arm664, %match.next660, %match.arm657
  %match.val667 = load i64, ptr %match.res654, align 8, !dbg !273
  %self668 = load i64, ptr %self, align 8, !dbg !273, !tbaa !10
  %low_type669 = load i64, ptr %low_type, align 8, !dbg !273, !tbaa !10
  %ref = load ptr, ptr %low_type, align 8, !dbg !273, !tbaa !86
  %high_type670 = load i64, ptr %high_type, align 8, !dbg !273, !tbaa !10
  %ref671 = load ptr, ptr %high_type, align 8, !dbg !273, !tbaa !86
  %call672 = call i64 @Checker.check_slice_bounds(i64 %self668, i64 %payload627, i64 %call632, ptr %ref, ptr %ref671), !dbg !273
  ret i64 %call632, !dbg !271

match.arm657:                                     ; preds = %match.end640
  %payload661 = ashr i64 %high, 8, !dbg !272
  %self662 = load i64, ptr %self, align 8, !dbg !273, !tbaa !10
  %call663 = call i64 @Checker.check_expr(i64 %self662, i64 %payload661), !dbg !273
  store i64 %call663, ptr %high_type, align 8, !dbg !273, !tbaa !10
  store i64 %call663, ptr %match.res654, align 8, !dbg !273
  br label %match.end656, !dbg !273

match.next660:                                    ; preds = %match.end640
  %tag.val665 = call i64 @Option.None(), !dbg !273
  %match.cmp666 = icmp eq i64 %tag655, %tag.val665, !dbg !273
  br i1 %match.cmp666, label %match.arm664, label %match.end656, !dbg !273

match.arm664:                                     ; preds = %match.next660
  br label %match.end656, !dbg !273

match.arm673:                                     ; preds = %match.next626
  %payload676 = ashr i64 %e1, 8, !dbg !271
  %self677 = load i64, ptr %self, align 8, !dbg !271, !tbaa !10
  %s.ptr678 = inttoptr i64 %payload676 to ptr, !dbg !271
  %field679 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr678, i32 0, i32 0, !dbg !271
  %x680 = load i64, ptr %field679, align 8, !dbg !271
  %call681 = call i64 @Checker.check_expr(i64 %self677, i64 %x680), !dbg !271
  %call682 = call i64 @mk_void(), !dbg !274
  ret i64 %call682, !dbg !274

match.next675:                                    ; preds = %match.next626
  %match.cmp684 = icmp eq i64 %tag, 13, !dbg !274
  br i1 %match.cmp684, label %match.arm683, label %match.next685, !dbg !274

match.arm683:                                     ; preds = %match.next675
  %payload686 = ashr i64 %e1, 8, !dbg !274
  %self687 = load i64, ptr %self, align 8, !dbg !275, !tbaa !10
  %s.ptr688 = inttoptr i64 %payload686 to ptr, !dbg !275
  %field689 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr688, i32 0, i32 0, !dbg !275
  %x690 = load i64, ptr %field689, align 8, !dbg !275
  %call691 = call i64 @Checker.check_expr(i64 %self687, i64 %x690), !dbg !275
  %left692 = alloca i64, align 8, !dbg !275
  store i64 %call691, ptr %left692, align 8, !dbg !275
    #dbg_declare(ptr %left692, !146, !DIExpression(), !276)
  %self693 = load i64, ptr %self, align 8, !dbg !275, !tbaa !10
  %s.ptr694 = inttoptr i64 %payload686 to ptr, !dbg !275
  %field695 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr694, i32 0, i32 3, !dbg !275
  %default = load i64, ptr %field695, align 8, !dbg !275
  %call696 = call i64 @Checker.check_expr(i64 %self693, i64 %default), !dbg !275
  ret i64 %call691, !dbg !277

match.next685:                                    ; preds = %match.next675
  %match.cmp698 = icmp eq i64 %tag, 14, !dbg !277
  br i1 %match.cmp698, label %match.arm697, label %match.next699, !dbg !277

match.arm697:                                     ; preds = %match.next685
  %payload700 = ashr i64 %e1, 8, !dbg !277
  %self701 = load i64, ptr %self, align 8, !dbg !278, !tbaa !10
  %s.ptr702 = inttoptr i64 %self701 to ptr, !dbg !278
  %field703 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr702, i32 0, i32 3, !dbg !278
  %types704 = load i64, ptr %field703, align 8, !dbg !278
  %s.ptr705 = inttoptr i64 %payload700 to ptr, !dbg !278
  %field706 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr705, i32 0, i32 0, !dbg !278
  %type_name = load i64, ptr %field706, align 8, !dbg !278
  %call707 = call i64 @Map.get(i64 %types704, i64 %type_name), !dbg !278
  %found708 = alloca i64, align 8, !dbg !278
  store i64 %call707, ptr %found708, align 8, !dbg !278
    #dbg_declare(ptr %found708, !147, !DIExpression(), !279)
  %match.res709 = alloca i64, align 8, !dbg !278
  store i64 0, ptr %match.res709, align 8, !dbg !278
  %tag710 = and i64 %call707, 255, !dbg !278
  %tag.val713 = call i64 @Option.Some(), !dbg !278
  %match.cmp714 = icmp eq i64 %tag710, %tag.val713, !dbg !278
  br i1 %match.cmp714, label %match.arm712, label %match.next715, !dbg !278

match.next699:                                    ; preds = %match.next685
  %match.cmp723 = icmp eq i64 %tag, 15, !dbg !280
  br i1 %match.cmp723, label %match.arm722, label %match.next724, !dbg !280

match.end711:                                     ; preds = %match.next715
  %match.val721 = load i64, ptr %match.res709, align 8, !dbg !280
  store i64 %match.val721, ptr %match.res, align 8, !dbg !280
  br label %match.end, !dbg !280

match.arm712:                                     ; preds = %match.arm697
  %payload716 = ashr i64 %call707, 8, !dbg !278
  ret i64 %payload716, !dbg !281

match.next715:                                    ; preds = %match.arm697
  %tag.val718 = call i64 @Option.None(), !dbg !281
  %match.cmp719 = icmp eq i64 %tag710, %tag.val718, !dbg !281
  br i1 %match.cmp719, label %match.arm717, label %match.end711, !dbg !281

match.arm717:                                     ; preds = %match.next715
  %call720 = call i64 @mk_error(), !dbg !280
  ret i64 %call720, !dbg !280

match.arm722:                                     ; preds = %match.next699
  %payload725 = ashr i64 %e1, 8, !dbg !280
  %call726 = call i64 @mk_void(), !dbg !282
  ret i64 %call726, !dbg !282

match.next724:                                    ; preds = %match.next699
  %match.cmp728 = icmp eq i64 %tag, 16, !dbg !282
  br i1 %match.cmp728, label %match.arm727, label %match.next729, !dbg !282

match.arm727:                                     ; preds = %match.next724
  %payload730 = ashr i64 %e1, 8, !dbg !282
  %self731 = load i64, ptr %self, align 8, !dbg !282, !tbaa !10
  %s.ptr732 = inttoptr i64 %self731 to ptr, !dbg !282
  %field733 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr732, i32 0, i32 18, !dbg !282
  %current_fn_is_stackless734 = load i64, ptr %field733, align 8, !dbg !282
  %and.l735 = trunc i64 %current_fn_is_stackless734 to i1, !dbg !282
  br i1 %and.l735, label %and.rhs736, label %and.merge737, !dbg !282

match.next729:                                    ; preds = %match.next724
  %match.cmp798 = icmp eq i64 %tag, 17, !dbg !283
  br i1 %match.cmp798, label %match.arm797, label %match.next799, !dbg !283

and.rhs736:                                       ; preds = %match.arm727
  %self738 = load i64, ptr %self, align 8, !dbg !282, !tbaa !10
  %s.ptr739 = inttoptr i64 %self738 to ptr, !dbg !282
  %field740 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr739, i32 0, i32 19, !dbg !282
  %stackless_stack_enabled741 = load i64, ptr %field740, align 8, !dbg !282
  %eq742 = icmp eq i64 %stackless_stack_enabled741, 0, !dbg !282
  %eq.i64743 = zext i1 %eq742 to i64, !dbg !282
  %and.r744 = trunc i64 %eq.i64743 to i1, !dbg !282
  br label %and.merge737, !dbg !282

and.merge737:                                     ; preds = %and.rhs736, %match.arm727
  %and745 = phi i64 [ 0, %match.arm727 ], [ %eq.i64743, %and.rhs736 ], !dbg !282
  %cond746 = trunc i64 %and745 to i1, !dbg !282
  br i1 %cond746, label %then747, label %else748, !dbg !282

then747:                                          ; preds = %and.merge737
  %self750 = load i64, ptr %self, align 8, !dbg !282, !tbaa !10
  %s.ptr751 = inttoptr i64 %payload730 to ptr, !dbg !282
  %field752 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr751, i32 0, i32 0, !dbg !282
  %pos753 = load i64, ptr %field752, align 8, !dbg !282
  %call754 = call i64 @Checker.error(i64 %self750, i64 %pos753, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !282
  br label %merge749, !dbg !282

else748:                                          ; preds = %and.merge737
  br label %merge749, !dbg !282

merge749:                                         ; preds = %else748, %then747
  %ifval755 = phi i64 [ %call754, %then747 ], [ 0, %else748 ], !dbg !282
  %self756 = load i64, ptr %self, align 8, !dbg !284, !tbaa !10
  %s.ptr757 = inttoptr i64 %payload730 to ptr, !dbg !284
  %field758 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr757, i32 0, i32 1, !dbg !284
  %cond759 = load i64, ptr %field758, align 8, !dbg !284
  %call760 = call i64 @Checker.check_expr(i64 %self756, i64 %cond759), !dbg !284
  %cond_type = alloca i64, align 8, !dbg !284
  store i64 %call760, ptr %cond_type, align 8, !dbg !284
    #dbg_declare(ptr %cond_type, !148, !DIExpression(), !285)
  %call761 = call i64 @mk_bool(), !dbg !286
  %bool_t762 = alloca i64, align 8, !dbg !286
  store i64 %call761, ptr %bool_t762, align 8, !dbg !286
    #dbg_declare(ptr %bool_t762, !149, !DIExpression(), !287)
  %call763 = call i64 @compatible(i64 %call760, i64 %call761), !dbg !286
  %not.cmp764 = icmp eq i64 %call763, 0, !dbg !286
  %not765 = zext i1 %not.cmp764 to i64, !dbg !286
  %cond766 = trunc i64 %not765 to i1, !dbg !286
  br i1 %cond766, label %then767, label %else768, !dbg !286

then767:                                          ; preds = %merge749
  %self770 = load i64, ptr %self, align 8, !dbg !286, !tbaa !10
  %s.ptr771 = inttoptr i64 %payload730 to ptr, !dbg !286
  %field772 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr771, i32 0, i32 0, !dbg !286
  %pos773 = load i64, ptr %field772, align 8, !dbg !286
  %call774 = call i64 @Checker.error(i64 %self770, i64 %pos773, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !286
  br label %merge769, !dbg !286

else768:                                          ; preds = %merge749
  br label %merge769, !dbg !286

merge769:                                         ; preds = %else768, %then767
  %ifval775 = phi i64 [ %call774, %then767 ], [ 0, %else768 ], !dbg !286
  %self776 = load i64, ptr %self, align 8, !dbg !286, !tbaa !10
  %s.ptr777 = inttoptr i64 %payload730 to ptr, !dbg !286
  %field778 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr777, i32 0, i32 2, !dbg !286
  %then_block = load i64, ptr %field778, align 8, !dbg !286
  %call779 = call i64 @Checker.check_expr_block(i64 %self776, i64 %then_block), !dbg !286
  %s.ptr780 = inttoptr i64 %payload730 to ptr, !dbg !286
  %field781 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr780, i32 0, i32 3, !dbg !286
  %else_branch = load i64, ptr %field781, align 8, !dbg !286
  %match.res782 = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res782, align 8, !dbg !286
  %tag783 = and i64 %else_branch, 255, !dbg !286
  %tag.val786 = call i64 @Option.Some(), !dbg !286
  %match.cmp787 = icmp eq i64 %tag783, %tag.val786, !dbg !286
  br i1 %match.cmp787, label %match.arm785, label %match.next788, !dbg !286

match.end784:                                     ; preds = %match.arm792, %match.next788, %match.arm785
  %match.val795 = load i64, ptr %match.res782, align 8, !dbg !286
  %call796 = call i64 @mk_void(), !dbg !283
  ret i64 %call796, !dbg !283

match.arm785:                                     ; preds = %merge769
  %payload789 = ashr i64 %else_branch, 8, !dbg !286
  %self790 = load i64, ptr %self, align 8, !dbg !286, !tbaa !10
  %call791 = call i64 @Checker.check_expr(i64 %self790, i64 %payload789), !dbg !286
  store i64 %call791, ptr %match.res782, align 8, !dbg !286
  br label %match.end784, !dbg !286

match.next788:                                    ; preds = %merge769
  %tag.val793 = call i64 @Option.None(), !dbg !286
  %match.cmp794 = icmp eq i64 %tag783, %tag.val793, !dbg !286
  br i1 %match.cmp794, label %match.arm792, label %match.end784, !dbg !286

match.arm792:                                     ; preds = %match.next788
  br label %match.end784, !dbg !286

match.arm797:                                     ; preds = %match.next729
  %payload800 = ashr i64 %e1, 8, !dbg !283
  %self801 = load i64, ptr %self, align 8, !dbg !283, !tbaa !10
  %s.ptr802 = inttoptr i64 %self801 to ptr, !dbg !283
  %field803 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr802, i32 0, i32 18, !dbg !283
  %current_fn_is_stackless804 = load i64, ptr %field803, align 8, !dbg !283
  %and.l805 = trunc i64 %current_fn_is_stackless804 to i1, !dbg !283
  br i1 %and.l805, label %and.rhs806, label %and.merge807, !dbg !283

match.next799:                                    ; preds = %match.next729
  %match.cmp943 = icmp eq i64 %tag, 18, !dbg !288
  br i1 %match.cmp943, label %match.arm942, label %match.next944, !dbg !288

and.rhs806:                                       ; preds = %match.arm797
  %self808 = load i64, ptr %self, align 8, !dbg !283, !tbaa !10
  %s.ptr809 = inttoptr i64 %self808 to ptr, !dbg !283
  %field810 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr809, i32 0, i32 19, !dbg !283
  %stackless_stack_enabled811 = load i64, ptr %field810, align 8, !dbg !283
  %eq812 = icmp eq i64 %stackless_stack_enabled811, 0, !dbg !283
  %eq.i64813 = zext i1 %eq812 to i64, !dbg !283
  %and.r814 = trunc i64 %eq.i64813 to i1, !dbg !283
  br label %and.merge807, !dbg !283

and.merge807:                                     ; preds = %and.rhs806, %match.arm797
  %and815 = phi i64 [ 0, %match.arm797 ], [ %eq.i64813, %and.rhs806 ], !dbg !283
  %cond816 = trunc i64 %and815 to i1, !dbg !283
  br i1 %cond816, label %then817, label %else818, !dbg !283

then817:                                          ; preds = %and.merge807
  %self820 = load i64, ptr %self, align 8, !dbg !283, !tbaa !10
  %s.ptr821 = inttoptr i64 %payload800 to ptr, !dbg !283
  %field822 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr821, i32 0, i32 0, !dbg !283
  %pos823 = load i64, ptr %field822, align 8, !dbg !283
  %call824 = call i64 @Checker.error(i64 %self820, i64 %pos823, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !283
  br label %merge819, !dbg !283

else818:                                          ; preds = %and.merge807
  br label %merge819, !dbg !283

merge819:                                         ; preds = %else818, %then817
  %ifval825 = phi i64 [ %call824, %then817 ], [ 0, %else818 ], !dbg !283
  %self826 = load i64, ptr %self, align 8, !dbg !289, !tbaa !10
  %s.ptr827 = inttoptr i64 %payload800 to ptr, !dbg !289
  %field828 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr827, i32 0, i32 1, !dbg !289
  %subject = load i64, ptr %field828, align 8, !dbg !289
  %call829 = call i64 @Checker.check_expr(i64 %self826, i64 %subject), !dbg !289
  %subject_type = alloca i64, align 8, !dbg !289
  store i64 %call829, ptr %subject_type, align 8, !dbg !289
    #dbg_declare(ptr %subject_type, !150, !DIExpression(), !290)
  %has_wildcard = alloca i64, align 8, !dbg !291
  store i64 0, ptr %has_wildcard, align 8, !dbg !291, !tbaa !10
    #dbg_declare(ptr %has_wildcard, !151, !DIExpression(), !292)
  %has_true = alloca i64, align 8, !dbg !293
  store i64 0, ptr %has_true, align 8, !dbg !293, !tbaa !10
    #dbg_declare(ptr %has_true, !152, !DIExpression(), !294)
  %has_false = alloca i64, align 8, !dbg !295
  store i64 0, ptr %has_false, align 8, !dbg !295, !tbaa !10
    #dbg_declare(ptr %has_false, !153, !DIExpression(), !296)
  %covered = alloca i64, align 8, !dbg !297
  %call830 = call i64 @List.new(), !dbg !297
  store i64 %call830, ptr %covered, align 8, !dbg !297, !tbaa !10
    #dbg_declare(ptr %covered, !154, !DIExpression(), !298)
  %s.ptr831 = inttoptr i64 %payload800 to ptr, !dbg !299
  %field832 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr831, i32 0, i32 2, !dbg !299
  %arms = load i64, ptr %field832, align 8, !dbg !299
  %len = call i64 @List.len(i64 %arms), !dbg !299
  %__iter_i = alloca i64, align 8, !dbg !299
  %arm = alloca i64, align 8, !dbg !299
  store i64 0, ptr %__iter_i, align 8, !dbg !299
  br label %iter.cond, !dbg !299

iter.cond:                                        ; preds = %iter.inc, %merge819
  %i833 = load i64, ptr %__iter_i, align 8, !dbg !299
  %cmp = icmp slt i64 %i833, %len, !dbg !299
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !299

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !299
  %elem = call i64 @List.__index(i64 %arms, i64 %i.cur), !dbg !299
  store i64 %elem, ptr %arm, align 8, !dbg !299
  %arm834 = load i64, ptr %arm, align 8, !dbg !300, !tbaa !10
  %call835 = call i64 @MatchArm.__field_get_pattern(i64 %arm834), !dbg !300
  %pat = alloca i64, align 8, !dbg !300
  store i64 %call835, ptr %pat, align 8, !dbg !300
    #dbg_declare(ptr %pat, !155, !DIExpression(), !301)
  %has_binding = alloca i64, align 8, !dbg !302
  store i64 0, ptr %has_binding, align 8, !dbg !302, !tbaa !10
    #dbg_declare(ptr %has_binding, !156, !DIExpression(), !303)
  %match.res836 = alloca i64, align 8, !dbg !302
  store i64 0, ptr %match.res836, align 8, !dbg !302
  %tag837 = and i64 %call835, 255, !dbg !302
  %match.cmp840 = icmp eq i64 %tag837, 0, !dbg !302
  br i1 %match.cmp840, label %match.arm839, label %match.next841, !dbg !302

iter.inc:                                         ; preds = %merge918
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !304
  %i.next = add i64 %i.inc, 1, !dbg !304
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !304
  br label %iter.cond, !dbg !304

iter.end:                                         ; preds = %iter.cond
  %has_wildcard924 = load i64, ptr %has_wildcard, align 8, !dbg !304, !tbaa !10
  %eq925 = icmp eq i64 %has_wildcard924, 0, !dbg !304
  %eq.i64926 = zext i1 %eq925 to i64, !dbg !304
  %cond927 = trunc i64 %eq.i64926 to i1, !dbg !304
  br i1 %cond927, label %then928, label %else929, !dbg !304

match.end838:                                     ; preds = %match.arm910, %match.end889, %match.arm871, %merge869, %merge850
  %match.val911 = load i64, ptr %match.res836, align 8, !dbg !305
  %has_binding912 = load i64, ptr %has_binding, align 8, !dbg !305, !tbaa !10
  %eq913 = icmp eq i64 %has_binding912, 0, !dbg !305
  %eq.i64914 = zext i1 %eq913 to i64, !dbg !305
  %cond915 = trunc i64 %eq.i64914 to i1, !dbg !305
  br i1 %cond915, label %then916, label %else917, !dbg !305

match.arm839:                                     ; preds = %iter.body
  %payload842 = ashr i64 %call835, 8, !dbg !302
  %s.ptr843 = inttoptr i64 %payload842 to ptr, !dbg !302
  %field844 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr843, i32 0, i32 0, !dbg !302
  %name845 = load i64, ptr %field844, align 8, !dbg !302
  %call846 = call i64 @str_eq(i64 %name845, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !302
  %cond847 = trunc i64 %call846 to i1, !dbg !302
  br i1 %cond847, label %then848, label %else849, !dbg !302

match.next841:                                    ; preds = %iter.body
  %match.cmp853 = icmp eq i64 %tag837, 4, !dbg !306
  br i1 %match.cmp853, label %match.arm852, label %match.next854, !dbg !306

then848:                                          ; preds = %match.arm839
  store i64 1, ptr %has_wildcard, align 8, !dbg !306, !tbaa !10
  br label %merge850, !dbg !306

else849:                                          ; preds = %match.arm839
  br label %merge850, !dbg !306

merge850:                                         ; preds = %else849, %then848
  %ifval851 = phi i64 [ 1, %then848 ], [ 0, %else849 ], !dbg !306
  store i64 %ifval851, ptr %match.res836, align 8, !dbg !306
  br label %match.end838, !dbg !306

match.arm852:                                     ; preds = %match.next841
  %payload855 = ashr i64 %call835, 8, !dbg !306
  %call856 = call i64 @BoolLitExpr.__field_get_value(i64 %payload855), !dbg !307
  %bval = alloca i64, align 8, !dbg !307
  store i64 %call856, ptr %bval, align 8, !dbg !307
    #dbg_declare(ptr %bval, !157, !DIExpression(), !308)
  %eq857 = icmp eq i64 %call856, 1, !dbg !307
  %eq.i64858 = zext i1 %eq857 to i64, !dbg !307
  %cond859 = trunc i64 %eq.i64858 to i1, !dbg !307
  br i1 %cond859, label %then860, label %else861, !dbg !307

match.next854:                                    ; preds = %match.next841
  %match.cmp872 = icmp eq i64 %tag837, 8, !dbg !309
  br i1 %match.cmp872, label %match.arm871, label %match.next873, !dbg !309

then860:                                          ; preds = %match.arm852
  store i64 1, ptr %has_true, align 8, !dbg !310, !tbaa !10
  br label %merge862, !dbg !310

else861:                                          ; preds = %match.arm852
  br label %merge862, !dbg !310

merge862:                                         ; preds = %else861, %then860
  %ifval863 = phi i64 [ 1, %then860 ], [ 0, %else861 ], !dbg !310
  %eq864 = icmp eq i64 %call856, 0, !dbg !310
  %eq.i64865 = zext i1 %eq864 to i64, !dbg !310
  %cond866 = trunc i64 %eq.i64865 to i1, !dbg !310
  br i1 %cond866, label %then867, label %else868, !dbg !310

then867:                                          ; preds = %merge862
  store i64 1, ptr %has_false, align 8, !dbg !309, !tbaa !10
  br label %merge869, !dbg !309

else868:                                          ; preds = %merge862
  br label %merge869, !dbg !309

merge869:                                         ; preds = %else868, %then867
  %ifval870 = phi i64 [ 1, %then867 ], [ 0, %else868 ], !dbg !309
  store i64 %ifval870, ptr %match.res836, align 8, !dbg !309
  br label %match.end838, !dbg !309

match.arm871:                                     ; preds = %match.next854
  %payload874 = ashr i64 %call835, 8, !dbg !309
  %covered875 = load i64, ptr %covered, align 8, !dbg !309, !tbaa !10
  %s.ptr876 = inttoptr i64 %payload874 to ptr, !dbg !309
  %field877 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr876, i32 0, i32 1, !dbg !309
  %field878 = load i64, ptr %field877, align 8, !dbg !309
  %call879 = call i64 @List.push(i64 %covered875, i64 %field878), !dbg !309
  store i64 %call879, ptr %match.res836, align 8, !dbg !309
  br label %match.end838, !dbg !309

match.next873:                                    ; preds = %match.next854
  %match.cmp881 = icmp eq i64 %tag837, 7, !dbg !309
  br i1 %match.cmp881, label %match.arm880, label %match.next882, !dbg !309

match.arm880:                                     ; preds = %match.next873
  %payload883 = ashr i64 %call835, 8, !dbg !309
  store i64 1, ptr %has_binding, align 8, !dbg !305, !tbaa !10
  %s.ptr884 = inttoptr i64 %payload883 to ptr, !dbg !305
  %field885 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr884, i32 0, i32 0, !dbg !305
  %func886 = load i64, ptr %field885, align 8, !dbg !305
  %match.res887 = alloca i64, align 8, !dbg !305
  store i64 0, ptr %match.res887, align 8, !dbg !305
  %tag888 = and i64 %func886, 255, !dbg !305
  %match.cmp891 = icmp eq i64 %tag888, 8, !dbg !305
  br i1 %match.cmp891, label %match.arm890, label %match.next892, !dbg !305

match.next882:                                    ; preds = %match.next873
  br label %match.arm910, !dbg !305

match.end889:                                     ; preds = %match.arm908, %match.arm899, %match.arm890
  %match.val909 = load i64, ptr %match.res887, align 8, !dbg !305
  store i64 %match.val909, ptr %match.res836, align 8, !dbg !305
  br label %match.end838, !dbg !305

match.arm890:                                     ; preds = %match.arm880
  %payload893 = ashr i64 %func886, 8, !dbg !305
  %covered894 = load i64, ptr %covered, align 8, !dbg !305, !tbaa !10
  %s.ptr895 = inttoptr i64 %payload893 to ptr, !dbg !305
  %field896 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr895, i32 0, i32 1, !dbg !305
  %field897 = load i64, ptr %field896, align 8, !dbg !305
  %call898 = call i64 @List.push(i64 %covered894, i64 %field897), !dbg !305
  store i64 %call898, ptr %match.res887, align 8, !dbg !305
  br label %match.end889, !dbg !305

match.next892:                                    ; preds = %match.arm880
  %match.cmp900 = icmp eq i64 %tag888, 0, !dbg !305
  br i1 %match.cmp900, label %match.arm899, label %match.next901, !dbg !305

match.arm899:                                     ; preds = %match.next892
  %payload902 = ashr i64 %func886, 8, !dbg !305
  %covered903 = load i64, ptr %covered, align 8, !dbg !305, !tbaa !10
  %s.ptr904 = inttoptr i64 %payload902 to ptr, !dbg !305
  %field905 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr904, i32 0, i32 0, !dbg !305
  %name906 = load i64, ptr %field905, align 8, !dbg !305
  %call907 = call i64 @List.push(i64 %covered903, i64 %name906), !dbg !305
  store i64 %call907, ptr %match.res887, align 8, !dbg !305
  br label %match.end889, !dbg !305

match.next901:                                    ; preds = %match.next892
  br label %match.arm908, !dbg !305

match.arm908:                                     ; preds = %match.next901
  br label %match.end889, !dbg !305

match.arm910:                                     ; preds = %match.next882
  br label %match.end838, !dbg !305

then916:                                          ; preds = %match.end838
  %arm919 = load i64, ptr %arm, align 8, !dbg !304, !tbaa !10
  %call920 = call i64 @MatchArm.__field_get_body(i64 %arm919), !dbg !304
  %body = alloca i64, align 8, !dbg !304
  store i64 %call920, ptr %body, align 8, !dbg !304
    #dbg_declare(ptr %body, !158, !DIExpression(), !311)
  %self921 = load i64, ptr %self, align 8, !dbg !304, !tbaa !10
  %call922 = call i64 @Checker.check_expr(i64 %self921, i64 %call920), !dbg !304
  br label %merge918, !dbg !304

else917:                                          ; preds = %match.end838
  br label %merge918, !dbg !304

merge918:                                         ; preds = %else917, %then916
  %ifval923 = phi i64 [ %call922, %then916 ], [ 0, %else917 ], !dbg !304
  br label %iter.inc, !dbg !304

then928:                                          ; preds = %iter.end
  %self931 = load i64, ptr %self, align 8, !dbg !304, !tbaa !10
  %s.ptr932 = inttoptr i64 %payload800 to ptr, !dbg !304
  %field933 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr932, i32 0, i32 0, !dbg !304
  %pos934 = load i64, ptr %field933, align 8, !dbg !304
  %has_true935 = load i64, ptr %has_true, align 8, !dbg !304, !tbaa !10
  %has_false936 = load i64, ptr %has_false, align 8, !dbg !304, !tbaa !10
  %covered937 = load i64, ptr %covered, align 8, !dbg !304, !tbaa !10
  %ref938 = load ptr, ptr %covered, align 8, !dbg !304, !tbaa !86
  %call939 = call i64 @Checker.check_exhaustive_coverage(i64 %self931, i64 %pos934, i64 %call829, i64 %has_true935, i64 %has_false936, ptr %ref938), !dbg !304
  br label %merge930, !dbg !304

else929:                                          ; preds = %iter.end
  br label %merge930, !dbg !304

merge930:                                         ; preds = %else929, %then928
  %ifval940 = phi i64 [ %call939, %then928 ], [ 0, %else929 ], !dbg !304
  %call941 = call i64 @mk_void(), !dbg !288
  ret i64 %call941, !dbg !288

match.arm942:                                     ; preds = %match.next799
  %payload945 = ashr i64 %e1, 8, !dbg !288
  %self946 = load i64, ptr %self, align 8, !dbg !288, !tbaa !10
  %call947 = call i64 @Checker.check_expr_block(i64 %self946, i64 %payload945), !dbg !288
  %call948 = call i64 @mk_void(), !dbg !312
  ret i64 %call948, !dbg !312

match.next944:                                    ; preds = %match.next799
  %match.cmp950 = icmp eq i64 %tag, 22, !dbg !312
  br i1 %match.cmp950, label %match.arm949, label %match.next951, !dbg !312

match.arm949:                                     ; preds = %match.next944
  %payload952 = ashr i64 %e1, 8, !dbg !312
  %call953 = call i64 @UnsafeExpr.__field_get_body(i64 %payload952), !dbg !313
  %body954 = alloca i64, align 8, !dbg !313
  store i64 %call953, ptr %body954, align 8, !dbg !313
    #dbg_declare(ptr %body954, !159, !DIExpression(), !314)
  %self955 = load i64, ptr %self, align 8, !dbg !315, !tbaa !10
  %s.ptr956 = inttoptr i64 %self955 to ptr, !dbg !315
  %field957 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr956, i32 0, i32 26, !dbg !315
  %in_unsafe_depth958 = load i64, ptr %field957, align 8, !dbg !315
  %add959 = add i64 %in_unsafe_depth958, 1, !dbg !315
  %self960 = load i64, ptr %self, align 8, !dbg !315, !tbaa !10
  %s.ptr961 = inttoptr i64 %self960 to ptr, !dbg !315
  %field962 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr961, i32 0, i32 26, !dbg !315
  store i64 %add959, ptr %field962, align 8, !dbg !315
  %self963 = load i64, ptr %self, align 8, !dbg !315, !tbaa !10
  %call964 = call i64 @Checker.check_expr_block(i64 %self963, i64 %call953), !dbg !315
  %self965 = load i64, ptr %self, align 8, !dbg !316, !tbaa !10
  %s.ptr966 = inttoptr i64 %self965 to ptr, !dbg !316
  %field967 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr966, i32 0, i32 26, !dbg !316
  %in_unsafe_depth968 = load i64, ptr %field967, align 8, !dbg !316
  %sub = sub i64 %in_unsafe_depth968, 1, !dbg !316
  %self969 = load i64, ptr %self, align 8, !dbg !316, !tbaa !10
  %s.ptr970 = inttoptr i64 %self969 to ptr, !dbg !316
  %field971 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr970, i32 0, i32 26, !dbg !316
  store i64 %sub, ptr %field971, align 8, !dbg !316
  %call972 = call i64 @mk_void(), !dbg !317
  ret i64 %call972, !dbg !317

match.next951:                                    ; preds = %match.next944
  %match.cmp974 = icmp eq i64 %tag, 19, !dbg !317
  br i1 %match.cmp974, label %match.arm973, label %match.next975, !dbg !317

match.arm973:                                     ; preds = %match.next951
  %payload976 = ashr i64 %e1, 8, !dbg !317
  %self977 = load i64, ptr %self, align 8, !dbg !317, !tbaa !10
  %s.ptr978 = inttoptr i64 %payload976 to ptr, !dbg !317
  %field979 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr978, i32 0, i32 0, !dbg !317
  %start = load i64, ptr %field979, align 8, !dbg !317
  %call980 = call i64 @Checker.check_expr(i64 %self977, i64 %start), !dbg !317
  %self981 = load i64, ptr %self, align 8, !dbg !317, !tbaa !10
  %s.ptr982 = inttoptr i64 %payload976 to ptr, !dbg !317
  %field983 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr982, i32 0, i32 3, !dbg !317
  %end = load i64, ptr %field983, align 8, !dbg !317
  %call984 = call i64 @Checker.check_expr(i64 %self981, i64 %end), !dbg !317
  %call985 = call i64 @mk_void(), !dbg !318
  ret i64 %call985, !dbg !318

match.next975:                                    ; preds = %match.next951
  %match.cmp987 = icmp eq i64 %tag, 20, !dbg !318
  br i1 %match.cmp987, label %match.arm986, label %match.next988, !dbg !318

match.arm986:                                     ; preds = %match.next975
  %payload989 = ashr i64 %e1, 8, !dbg !318
  %call990 = call i64 @mk_void(), !dbg !319
  ret i64 %call990, !dbg !319

match.next988:                                    ; preds = %match.next975
  %match.cmp992 = icmp eq i64 %tag, 21, !dbg !319
  br i1 %match.cmp992, label %match.arm991, label %match.next993, !dbg !319

match.arm991:                                     ; preds = %match.next988
  %payload994 = ashr i64 %e1, 8, !dbg !319
  %self995 = load i64, ptr %self, align 8, !dbg !320, !tbaa !10
  %s.ptr996 = inttoptr i64 %payload994 to ptr, !dbg !320
  %field997 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr996, i32 0, i32 1, !dbg !320
  %x998 = load i64, ptr %field997, align 8, !dbg !320
  %call999 = call i64 @Checker.check_expr(i64 %self995, i64 %x998), !dbg !320
  ret i64 %call999, !dbg !320

match.next993:                                    ; preds = %match.next988
  %match.cmp1001 = icmp eq i64 %tag, 23, !dbg !320
  br i1 %match.cmp1001, label %match.arm1000, label %match.next1002, !dbg !320

match.arm1000:                                    ; preds = %match.next993
  %payload1003 = ashr i64 %e1, 8, !dbg !320
  %call1004 = call i64 @AwaitExpr.__field_get_inner(i64 %payload1003), !dbg !321
  %inner = alloca i64, align 8, !dbg !321
  store i64 %call1004, ptr %inner, align 8, !dbg !321
    #dbg_declare(ptr %inner, !160, !DIExpression(), !322)
  %self1005 = load i64, ptr %self, align 8, !dbg !323, !tbaa !10
  %call1006 = call i64 @Checker.check_expr(i64 %self1005, i64 %call1004), !dbg !323
  ret i64 %call1006, !dbg !323

match.next1002:                                   ; preds = %match.next993
  %match.cmp1008 = icmp eq i64 %tag, 11, !dbg !323
  br i1 %match.cmp1008, label %match.arm1007, label %match.end, !dbg !323

match.arm1007:                                    ; preds = %match.next1002
  %payload1009 = ashr i64 %e1, 8, !dbg !323
  %self1010 = load i64, ptr %self, align 8, !dbg !324, !tbaa !10
  %s.ptr1011 = inttoptr i64 %payload1009 to ptr, !dbg !324
  %field1012 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr1011, i32 0, i32 0, !dbg !324
  %x1013 = load i64, ptr %field1012, align 8, !dbg !324
  %call1014 = call i64 @Checker.check_expr(i64 %self1010, i64 %x1013), !dbg !324
  %x_ty = alloca i64, align 8, !dbg !324
  store i64 %call1014, ptr %x_ty, align 8, !dbg !324
    #dbg_declare(ptr %x_ty, !161, !DIExpression(), !325)
  %self1015 = load i64, ptr %self, align 8, !dbg !326, !tbaa !10
  %s.ptr1016 = inttoptr i64 %payload1009 to ptr, !dbg !326
  %field1017 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr1016, i32 0, i32 2, !dbg !326
  %hi = load i64, ptr %field1017, align 8, !dbg !326
  %call1018 = call i64 @Checker.check_expr(i64 %self1015, i64 %hi), !dbg !326
  %hi_ty = alloca i64, align 8, !dbg !326
  store i64 %call1018, ptr %hi_ty, align 8, !dbg !326
    #dbg_declare(ptr %hi_ty, !162, !DIExpression(), !327)
  %self1019 = load i64, ptr %self, align 8, !dbg !328, !tbaa !10
  %s.ptr1020 = inttoptr i64 %payload1009 to ptr, !dbg !328
  %field1021 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr1020, i32 0, i32 3, !dbg !328
  %lo = load i64, ptr %field1021, align 8, !dbg !328
  %call1022 = call i64 @Checker.check_expr(i64 %self1019, i64 %lo), !dbg !328
  %lo_ty = alloca i64, align 8, !dbg !328
  store i64 %call1022, ptr %lo_ty, align 8, !dbg !328
    #dbg_declare(ptr %lo_ty, !163, !DIExpression(), !329)
  %call1023 = call i64 @type_name(i64 %call1014), !dbg !330
  %xtn = alloca i64, align 8, !dbg !330
  store i64 %call1023, ptr %xtn, align 8, !dbg !330
    #dbg_declare(ptr %xtn, !164, !DIExpression(), !331)
  %streq1024 = call i64 @str_eq(i64 %call1023, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !330
  %cond1025 = trunc i64 %streq1024 to i1, !dbg !330
  br i1 %cond1025, label %then1026, label %else1027, !dbg !330

then1026:                                         ; preds = %match.arm1007
  %self1029 = load i64, ptr %self, align 8, !dbg !330, !tbaa !10
  %s.ptr1030 = inttoptr i64 %payload1009 to ptr, !dbg !330
  %field1031 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr1030, i32 0, i32 1, !dbg !330
  %dot_pos = load i64, ptr %field1031, align 8, !dbg !330
  %call1032 = call i64 @Checker.error(i64 %self1029, i64 %dot_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !330
  br label %merge1028, !dbg !330

else1027:                                         ; preds = %match.arm1007
  br label %merge1028, !dbg !330

merge1028:                                        ; preds = %else1027, %then1026
  %ifval1033 = phi i64 [ %call1032, %then1026 ], [ 0, %else1027 ], !dbg !330
  %streq1034 = call i64 @str_eq(i64 %call1023, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !330
  %cond1035 = trunc i64 %streq1034 to i1, !dbg !330
  br i1 %cond1035, label %then1036, label %else1037, !dbg !330

then1036:                                         ; preds = %merge1028
  %self1039 = load i64, ptr %self, align 8, !dbg !330, !tbaa !10
  %s.ptr1040 = inttoptr i64 %payload1009 to ptr, !dbg !330
  %field1041 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr1040, i32 0, i32 1, !dbg !330
  %dot_pos1042 = load i64, ptr %field1041, align 8, !dbg !330
  %call1043 = call i64 @Checker.error(i64 %self1039, i64 %dot_pos1042, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !330
  br label %merge1038, !dbg !330

else1037:                                         ; preds = %merge1028
  br label %merge1038, !dbg !330

merge1038:                                        ; preds = %else1037, %then1036
  %ifval1044 = phi i64 [ %call1043, %then1036 ], [ 0, %else1037 ], !dbg !330
  %call1045 = call i64 @mk_i64(), !dbg !165
  ret i64 %call1045, !dbg !165
}

define i64 @Checker.check_unused_result(i64 %0, i64 %1) !dbg !332 {
entry:
  %self = alloca i64, align 8, !dbg !335
  store i64 %0, ptr %self, align 8, !dbg !335
  %e = alloca i64, align 8, !dbg !335
  store i64 %1, ptr %e, align 8, !dbg !335
  %e1 = load i64, ptr %e, align 8, !dbg !335, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !335
  store i64 0, ptr %match.res, align 8, !dbg !335
  %tag = and i64 %e1, 255, !dbg !335
  %match.cmp = icmp eq i64 %tag, 7, !dbg !335
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !335

match.end:                                        ; preds = %match.arm67, %match.end4
  %match.val68 = load i64, ptr %match.res, align 8, !dbg !341
  ret i64 %match.val68, !dbg !341

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !335
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !335
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !335
  %func = load i64, ptr %field, align 8, !dbg !335
  %match.res2 = alloca i64, align 8, !dbg !335
  store i64 0, ptr %match.res2, align 8, !dbg !335
  %tag3 = and i64 %func, 255, !dbg !335
  %match.cmp6 = icmp eq i64 %tag3, 0, !dbg !335
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !335

match.next:                                       ; preds = %entry
  br label %match.arm67, !dbg !341

match.end4:                                       ; preds = %match.arm66, %merge45
  %match.val = load i64, ptr %match.res2, align 8, !dbg !341
  store i64 %match.val, ptr %match.res, align 8, !dbg !341
  br label %match.end, !dbg !341

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %func, 8, !dbg !335
  %self9 = load i64, ptr %self, align 8, !dbg !342, !tbaa !10
  %s.ptr10 = inttoptr i64 %payload8 to ptr, !dbg !342
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !342
  %name = load i64, ptr %field11, align 8, !dbg !342
  %call = call i64 @Checker.get_ret_kind(i64 %self9, i64 %name), !dbg !342
  %kind = alloca i64, align 8, !dbg !342
  store i64 %call, ptr %kind, align 8, !dbg !342
    #dbg_declare(ptr %kind, !334, !DIExpression(), !343)
  %call12 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !342
  %cond = trunc i64 %call12 to i1, !dbg !342
  br i1 %cond, label %then, label %else, !dbg !342

match.next7:                                      ; preds = %match.arm
  br label %match.arm66, !dbg !341

then:                                             ; preds = %match.arm5
  ret i64 0, !dbg !344

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !344

merge:                                            ; preds = %else
  %call13 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !344
  %cond14 = trunc i64 %call13 to i1, !dbg !344
  br i1 %cond14, label %then15, label %else16, !dbg !344

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !344, !tbaa !10
  %s.ptr19 = inttoptr i64 %payload to ptr, !dbg !344
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !344
  %lp_pos = load i64, ptr %field20, align 8, !dbg !344
  %s.ptr21 = inttoptr i64 %payload8 to ptr, !dbg !344
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !344
  %name23 = load i64, ptr %field22, align 8, !dbg !344
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %name23), !dbg !344
  %concat24 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !344
  %call25 = call i64 @Checker.error(i64 %self18, i64 %lp_pos, i64 %concat24), !dbg !344
  ret i64 0, !dbg !345

else16:                                           ; preds = %merge
  br label %merge17, !dbg !345

merge17:                                          ; preds = %else16
  %call26 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !345
  %cond27 = trunc i64 %call26 to i1, !dbg !345
  br i1 %cond27, label %then28, label %else29, !dbg !345

then28:                                           ; preds = %merge17
  %self31 = load i64, ptr %self, align 8, !dbg !345, !tbaa !10
  %s.ptr32 = inttoptr i64 %payload to ptr, !dbg !345
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !345
  %lp_pos34 = load i64, ptr %field33, align 8, !dbg !345
  %s.ptr35 = inttoptr i64 %payload8 to ptr, !dbg !345
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !345
  %name37 = load i64, ptr %field36, align 8, !dbg !345
  %concat38 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 %name37), !dbg !345
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !345
  %call40 = call i64 @Checker.error(i64 %self31, i64 %lp_pos34, i64 %concat39), !dbg !345
  ret i64 0, !dbg !346

else29:                                           ; preds = %merge17
  br label %merge30, !dbg !346

merge30:                                          ; preds = %else29
  %call41 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !346
  %cond42 = trunc i64 %call41 to i1, !dbg !346
  br i1 %cond42, label %then43, label %else44, !dbg !346

then43:                                           ; preds = %merge30
  %self46 = load i64, ptr %self, align 8, !dbg !346, !tbaa !10
  %s.ptr47 = inttoptr i64 %payload to ptr, !dbg !346
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !346
  %lp_pos49 = load i64, ptr %field48, align 8, !dbg !346
  %s.ptr50 = inttoptr i64 %payload8 to ptr, !dbg !346
  %field51 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !346
  %name52 = load i64, ptr %field51, align 8, !dbg !346
  %concat53 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 %name52), !dbg !346
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !346
  %call55 = call i64 @Checker.error(i64 %self46, i64 %lp_pos49, i64 %concat54), !dbg !346
  ret i64 0, !dbg !341

else44:                                           ; preds = %merge30
  br label %merge45, !dbg !341

merge45:                                          ; preds = %else44
  %self56 = load i64, ptr %self, align 8, !dbg !341, !tbaa !10
  %s.ptr57 = inttoptr i64 %payload to ptr, !dbg !341
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !341
  %lp_pos59 = load i64, ptr %field58, align 8, !dbg !341
  %s.ptr60 = inttoptr i64 %payload8 to ptr, !dbg !341
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !341
  %name62 = load i64, ptr %field61, align 8, !dbg !341
  %concat63 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 %name62), !dbg !341
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !341
  %call65 = call i64 @Checker.warning(i64 %self56, i64 %lp_pos59, i64 %concat64), !dbg !341
  store i64 %call65, ptr %match.res2, align 8, !dbg !341
  br label %match.end4, !dbg !341

match.arm66:                                      ; preds = %match.next7
  br label %match.end4, !dbg !341

match.arm67:                                      ; preds = %match.next
  br label %match.end, !dbg !341
}

declare i64 @Option.Some()

declare i64 @compatible(i64, i64)

declare i64 @Checker.check_narrowing_conversion(i64, i64, i64, i64)

declare i64 @Option.None()

declare i64 @Map.get(i64, i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @mk_void()

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForIter.__field_get_name(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @ForRange.__field_get_name(i64)

declare i64 @mk_i64()

declare i64 @mk_bool()

declare i64 @FuncTypeInfo.__field_get_ret(i64)

declare i64 @mk_f64()

declare i64 @mk_string()

declare i64 @InterpStrExpr.__field_get_exprs(i64)

declare i64 @Checker.check_mixed_precedence(i64, i64)

declare i64 @types_equal(i64, i64)

declare i64 @Checker.check_secret_forbidden_ops(i64, i64, i64, i64)

declare i64 @Checker.check_overflow(i64, i64, i64, i64)

declare noalias ptr @malloc(i32)

declare i64 @Map.new()

declare i64 @is_secret_type(i64)

declare i64 @Checker.check_secret_method_call(i64, i64, i64, i64)

declare i64 @Checker.is_secret_type_name(i64, i64)

declare i64 @CallExpr.__field_get_type_args(i64)

declare i64 @Checker.resolve_type_arg_name(i64, i64)

declare i64 @Checker.check_call_bounds(i64, i64, i64, i64, i64)

declare i64 @FuncTypeInfo.__field_get_effects(i64)

declare i64 @Checker.current_fn_has_effect(i64, i64)

define i64 @Checker.emit_effect_error(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !347 {
entry:
  %self = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %self, align 8, !dbg !165
  %pos = alloca i64, align 8, !dbg !165
  store i64 %1, ptr %pos, align 8, !dbg !165
  %callee = alloca i64, align 8, !dbg !165
  store i64 %2, ptr %callee, align 8, !dbg !165
  %eff = alloca i64, align 8, !dbg !165
  store i64 %3, ptr %eff, align 8, !dbg !165
  %self1 = load i64, ptr %self, align 8, !dbg !165, !tbaa !10
  %pos2 = load i64, ptr %pos, align 8, !dbg !165, !tbaa !10
  %callee3 = load i64, ptr %callee, align 8, !dbg !165, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %callee3), !dbg !165
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !165
  %eff5 = load i64, ptr %eff, align 8, !dbg !165, !tbaa !10
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %eff5), !dbg !165
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !165
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat7), !dbg !165
  ret i64 %call, !dbg !165
}

declare i64 @Checker.is_deprecated(i64, i64)

declare i64 @Checker.warning(i64, i64, i64)

define i64 @Checker.emit_ffi_unsafe_error(i64 %0, i64 %1, i64 %2) !dbg !348 {
entry:
  %self = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %self, align 8, !dbg !165
  %pos = alloca i64, align 8, !dbg !165
  store i64 %1, ptr %pos, align 8, !dbg !165
  %callee = alloca i64, align 8, !dbg !165
  store i64 %2, ptr %callee, align 8, !dbg !165
  %callee1 = load i64, ptr %callee, align 8, !dbg !351, !tbaa !10
  %call = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %callee1), !dbg !351
  %call2 = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !351
  %msg = alloca i64, align 8, !dbg !351
  store i64 %call2, ptr %msg, align 8, !dbg !351
    #dbg_declare(ptr %msg, !350, !DIExpression(), !352)
  %self3 = load i64, ptr %self, align 8, !dbg !351, !tbaa !10
  %pos4 = load i64, ptr %pos, align 8, !dbg !351, !tbaa !10
  %call5 = call i64 @Checker.error(i64 %self3, i64 %pos4, i64 %call2), !dbg !351
  ret i64 %call5, !dbg !351
}

declare i64 @Checker.check_index_bounds(i64, i64, i64, i64)

declare i64 @Checker.element_type(i64, i64)

declare i64 @Checker.check_slice_bounds(i64, i64, i64, i64, i64)

declare i64 @mk_error()

declare i64 @List.new()

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @BoolLitExpr.__field_get_value(i64)

declare i64 @List.push(i64, i64)

declare i64 @MatchArm.__field_get_body(i64)

define i64 @Checker.check_exhaustive_coverage(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !353 {
entry:
  %self = alloca i64, align 8, !dbg !351
  store i64 %0, ptr %self, align 8, !dbg !351
  %pos = alloca i64, align 8, !dbg !351
  store i64 %1, ptr %pos, align 8, !dbg !351
  %subject_type = alloca i64, align 8, !dbg !351
  store i64 %2, ptr %subject_type, align 8, !dbg !351
  %has_true = alloca i64, align 8, !dbg !351
  store i64 %3, ptr %has_true, align 8, !dbg !351
  %has_false = alloca i64, align 8, !dbg !351
  store i64 %4, ptr %has_false, align 8, !dbg !351
  %covered = alloca i64, align 8, !dbg !351
  store i64 %5, ptr %covered, align 8, !dbg !351
  %subject_type1 = load i64, ptr %subject_type, align 8, !dbg !351, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !351
  store i64 0, ptr %match.res, align 8, !dbg !351
  %tag = and i64 %subject_type1, 255, !dbg !351
  %match.cmp = icmp eq i64 %tag, 6, !dbg !351
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !351

match.end:                                        ; preds = %match.arm59, %match.arm56, %match.arm53, %merge40, %merge19
  %match.val = load i64, ptr %match.res, align 8, !dbg !363
  ret i64 %match.val, !dbg !363

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %subject_type1, 8, !dbg !351
  %missing = alloca i64, align 8, !dbg !364
  %call = call i64 @List.new(), !dbg !364
  store i64 %call, ptr %missing, align 8, !dbg !364, !tbaa !10
    #dbg_declare(ptr %missing, !355, !DIExpression(), !365)
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !366
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !366
  %variants = load i64, ptr %field, align 8, !dbg !366
  %variants2 = alloca i64, align 8, !dbg !366
  store i64 %variants, ptr %variants2, align 8, !dbg !366
    #dbg_declare(ptr %variants2, !356, !DIExpression(), !367)
  %call3 = call i64 @List.len(i64 %variants), !dbg !368
  %vcount = alloca i64, align 8, !dbg !368
  store i64 %call3, ptr %vcount, align 8, !dbg !368
    #dbg_declare(ptr %vcount, !357, !DIExpression(), !369)
  %vi = alloca i64, align 8, !dbg !370
  store i64 0, ptr %vi, align 8, !dbg !370, !tbaa !10
    #dbg_declare(ptr %vi, !358, !DIExpression(), !371)
  br label %while.cond, !dbg !372

match.next:                                       ; preds = %entry
  %match.cmp30 = icmp eq i64 %tag, 0, !dbg !373
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !373

while.cond:                                       ; preds = %merge, %match.arm
  %vi4 = load i64, ptr %vi, align 8, !dbg !372, !tbaa !10
  %lt = icmp slt i64 %vi4, %call3, !dbg !372
  %lt.i64 = zext i1 %lt to i64, !dbg !372
  %cond = trunc i64 %lt.i64 to i1, !dbg !372
  br i1 %cond, label %while.body, label %while.end, !dbg !372

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !374, !tbaa !10
  %idx = call i64 @List.__index(i64 %variants, i64 %vi5), !dbg !374
  %v = alloca i64, align 8, !dbg !374
  store i64 %idx, ptr %v, align 8, !dbg !374
    #dbg_declare(ptr %v, !359, !DIExpression(), !375)
  %call6 = call i64 @VariantInfo.__field_get_name(i64 %idx), !dbg !376
  %vname = alloca i64, align 8, !dbg !376
  store i64 %call6, ptr %vname, align 8, !dbg !376
    #dbg_declare(ptr %vname, !360, !DIExpression(), !377)
  %self7 = load i64, ptr %self, align 8, !dbg !376, !tbaa !10
  %covered8 = load i64, ptr %covered, align 8, !dbg !376, !tbaa !10
  %call9 = call i64 @Checker.is_variant_covered(i64 %self7, i64 %covered8, i64 %call6), !dbg !376
  %eq = icmp eq i64 %call9, 0, !dbg !376
  %eq.i64 = zext i1 %eq to i64, !dbg !376
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !376
  br i1 %cond10, label %then, label %else, !dbg !376

while.end:                                        ; preds = %while.cond
  %missing14 = load i64, ptr %missing, align 8, !dbg !378, !tbaa !10
  %call15 = call i64 @List.len(i64 %missing14), !dbg !378
  %gt = icmp sgt i64 %call15, 0, !dbg !378
  %gt.i64 = zext i1 %gt to i64, !dbg !378
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !378
  br i1 %cond16, label %then17, label %else18, !dbg !378

then:                                             ; preds = %while.body
  %missing11 = load i64, ptr %missing, align 8, !dbg !376, !tbaa !10
  %call12 = call i64 @List.push(i64 %missing11, i64 %call6), !dbg !376
  br label %merge, !dbg !376

else:                                             ; preds = %while.body
  br label %merge, !dbg !376

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !376
  %vi13 = load i64, ptr %vi, align 8, !dbg !378, !tbaa !10
  %add = add i64 %vi13, 1, !dbg !378
  store i64 %add, ptr %vi, align 8, !dbg !378, !tbaa !10
  br label %while.cond, !dbg !378

then17:                                           ; preds = %while.end
  %self20 = load i64, ptr %self, align 8, !dbg !373, !tbaa !10
  %missing21 = load i64, ptr %missing, align 8, !dbg !373, !tbaa !10
  %ref = load ptr, ptr %missing, align 8, !dbg !373, !tbaa !86
  %call22 = call i64 @Checker.join_names(i64 %self20, ptr %ref), !dbg !373
  %missing_str = alloca i64, align 8, !dbg !373
  store i64 %call22, ptr %missing_str, align 8, !dbg !373
    #dbg_declare(ptr %missing_str, !361, !DIExpression(), !379)
  %self23 = load i64, ptr %self, align 8, !dbg !373, !tbaa !10
  %pos24 = load i64, ptr %pos, align 8, !dbg !373, !tbaa !10
  %s.ptr25 = inttoptr i64 %payload to ptr, !dbg !373
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !373
  %name = load i64, ptr %field26, align 8, !dbg !373
  %call27 = call i64 @Checker.emit_non_exhaustive_enum(i64 %self23, i64 %pos24, i64 %name, i64 %call22), !dbg !373
  br label %merge19, !dbg !373

else18:                                           ; preds = %while.end
  br label %merge19, !dbg !373

merge19:                                          ; preds = %else18, %then17
  %ifval28 = phi i64 [ %call27, %then17 ], [ 0, %else18 ], !dbg !373
  store i64 %ifval28, ptr %match.res, align 8, !dbg !373
  br label %match.end, !dbg !373

match.arm29:                                      ; preds = %match.next
  %payload32 = ashr i64 %subject_type1, 8, !dbg !373
  %s.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !373
  %field34 = getelementptr inbounds nuw { i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !373
  %name35 = load i64, ptr %field34, align 8, !dbg !373
  %call36 = call i64 @str_eq(i64 %name35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !373
  %cond37 = trunc i64 %call36 to i1, !dbg !373
  br i1 %cond37, label %then38, label %else39, !dbg !373

match.next31:                                     ; preds = %match.next
  %match.cmp54 = icmp eq i64 %tag, 1, !dbg !373
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !373

then38:                                           ; preds = %match.arm29
  %self41 = load i64, ptr %self, align 8, !dbg !373, !tbaa !10
  %pos42 = load i64, ptr %pos, align 8, !dbg !373, !tbaa !10
  %has_true43 = load i64, ptr %has_true, align 8, !dbg !373, !tbaa !10
  %has_false44 = load i64, ptr %has_false, align 8, !dbg !373, !tbaa !10
  %call45 = call i64 @Checker.check_bool_exhaustive(i64 %self41, i64 %pos42, i64 %has_true43, i64 %has_false44), !dbg !373
  br label %merge40, !dbg !373

else39:                                           ; preds = %match.arm29
  %self46 = load i64, ptr %self, align 8, !dbg !373, !tbaa !10
  %pos47 = load i64, ptr %pos, align 8, !dbg !373, !tbaa !10
  %s.ptr48 = inttoptr i64 %payload32 to ptr, !dbg !373
  %field49 = getelementptr inbounds nuw { i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !373
  %name50 = load i64, ptr %field49, align 8, !dbg !373
  %call51 = call i64 @Checker.emit_wildcard_required(i64 %self46, i64 %pos47, i64 %name50), !dbg !373
  br label %merge40, !dbg !373

merge40:                                          ; preds = %else39, %then38
  %ifval52 = phi i64 [ %call45, %then38 ], [ %call51, %else39 ], !dbg !373
  store i64 %ifval52, ptr %match.res, align 8, !dbg !373
  br label %match.end, !dbg !373

match.arm53:                                      ; preds = %match.next31
  br label %match.end, !dbg !373

match.next55:                                     ; preds = %match.next31
  %match.cmp57 = icmp eq i64 %tag, 11, !dbg !373
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !373

match.arm56:                                      ; preds = %match.next55
  br label %match.end, !dbg !373

match.next58:                                     ; preds = %match.next55
  br label %match.arm59, !dbg !373

match.arm59:                                      ; preds = %match.next58
  %subject_type60 = load i64, ptr %subject_type, align 8, !dbg !363, !tbaa !10
  %call61 = call i64 @type_name(i64 %subject_type60), !dbg !363
  %tname = alloca i64, align 8, !dbg !363
  store i64 %call61, ptr %tname, align 8, !dbg !363
    #dbg_declare(ptr %tname, !362, !DIExpression(), !380)
  %self62 = load i64, ptr %self, align 8, !dbg !363, !tbaa !10
  %pos63 = load i64, ptr %pos, align 8, !dbg !363, !tbaa !10
  %call64 = call i64 @Checker.emit_wildcard_required(i64 %self62, i64 %pos63, i64 %call61), !dbg !363
  store i64 %call64, ptr %match.res, align 8, !dbg !363
  br label %match.end, !dbg !363
}

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @AwaitExpr.__field_get_inner(i64)

declare i64 @type_name(i64)

declare i64 @VariantInfo.__field_get_name(i64)

define i64 @Checker.is_variant_covered(i64 %0, i64 %1, i64 %2) !dbg !381 {
entry:
  %self = alloca i64, align 8, !dbg !363
  store i64 %0, ptr %self, align 8, !dbg !363
  %covered = alloca i64, align 8, !dbg !363
  store i64 %1, ptr %covered, align 8, !dbg !363
  %name = alloca i64, align 8, !dbg !363
  store i64 %2, ptr %name, align 8, !dbg !363
  %covered1 = load i64, ptr %covered, align 8, !dbg !386, !tbaa !10
  %tlen = call i64 @__typed_list_len(i64 %covered1), !dbg !386
  %count = alloca i64, align 8, !dbg !386
  store i64 %tlen, ptr %count, align 8, !dbg !386
    #dbg_declare(ptr %count, !383, !DIExpression(), !387)
  %i = alloca i64, align 8, !dbg !388
  store i64 0, ptr %i, align 8, !dbg !388, !tbaa !10
    #dbg_declare(ptr %i, !384, !DIExpression(), !389)
  br label %while.cond, !dbg !390

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !390, !tbaa !10
  %lt = icmp slt i64 %i2, %tlen, !dbg !390
  %lt.i64 = zext i1 %lt to i64, !dbg !390
  %cond = trunc i64 %lt.i64 to i1, !dbg !390
  br i1 %cond, label %while.body, label %while.end, !dbg !390

while.body:                                       ; preds = %while.cond
  %covered3 = load i64, ptr %covered, align 8, !dbg !391, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !391, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %covered3, i64 %i4), !dbg !391
  %c = alloca i64, align 8, !dbg !391
  store i64 %tget, ptr %c, align 8, !dbg !391
    #dbg_declare(ptr %c, !385, !DIExpression(), !392)
  %name5 = load i64, ptr %name, align 8, !dbg !391, !tbaa !10
  %call = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !391
  %cond6 = trunc i64 %call to i1, !dbg !391
  br i1 %cond6, label %then, label %else, !dbg !391

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !393

then:                                             ; preds = %while.body
  ret i64 1, !dbg !394

else:                                             ; preds = %while.body
  br label %merge, !dbg !394

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !395, !tbaa !10
  %add = add i64 %i7, 1, !dbg !395
  store i64 %add, ptr %i, align 8, !dbg !395, !tbaa !10
  br label %while.cond, !dbg !395
}

define i64 @Checker.join_names(i64 %0, i64 %1) !dbg !336 {
entry:
  %self = alloca i64, align 8, !dbg !393
  store i64 %0, ptr %self, align 8, !dbg !393
  %names = alloca i64, align 8, !dbg !393
  store i64 %1, ptr %names, align 8, !dbg !393
  %result = alloca i64, align 8, !dbg !396
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !396, !tbaa !10
    #dbg_declare(ptr %result, !338, !DIExpression(), !397)
  %names1 = load i64, ptr %names, align 8, !dbg !398, !tbaa !10
  %tlen = call i64 @__typed_list_len(i64 %names1), !dbg !398
  %count = alloca i64, align 8, !dbg !398
  store i64 %tlen, ptr %count, align 8, !dbg !398
    #dbg_declare(ptr %count, !339, !DIExpression(), !399)
  %i = alloca i64, align 8, !dbg !400
  store i64 0, ptr %i, align 8, !dbg !400, !tbaa !10
    #dbg_declare(ptr %i, !340, !DIExpression(), !401)
  br label %while.cond, !dbg !402

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !402, !tbaa !10
  %lt = icmp slt i64 %i2, %tlen, !dbg !402
  %lt.i64 = zext i1 %lt to i64, !dbg !402
  %cond = trunc i64 %lt.i64 to i1, !dbg !402
  br i1 %cond, label %while.body, label %while.end, !dbg !402

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !402, !tbaa !10
  %gt = icmp sgt i64 %i3, 0, !dbg !402
  %gt.i64 = zext i1 %gt to i64, !dbg !402
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !402
  br i1 %cond4, label %then, label %else, !dbg !402

while.end:                                        ; preds = %while.cond
  %result11 = load i64, ptr %result, align 8, !dbg !335, !tbaa !10
  ret i64 %result11, !dbg !335

then:                                             ; preds = %while.body
  %result5 = load i64, ptr %result, align 8, !dbg !403, !tbaa !10
  %call = call i64 @__vela_string_concat(i64 %result5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !403
  store i64 %call, ptr %result, align 8, !dbg !403, !tbaa !10
  br label %merge, !dbg !403

else:                                             ; preds = %while.body
  br label %merge, !dbg !403

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !403
  %result6 = load i64, ptr %result, align 8, !dbg !404, !tbaa !10
  %names7 = load i64, ptr %names, align 8, !dbg !404, !tbaa !10
  %i8 = load i64, ptr %i, align 8, !dbg !404, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %names7, i64 %i8), !dbg !404
  %call9 = call i64 @__vela_string_concat(i64 %result6, i64 %tget), !dbg !404
  store i64 %call9, ptr %result, align 8, !dbg !404, !tbaa !10
  %i10 = load i64, ptr %i, align 8, !dbg !405, !tbaa !10
  %add = add i64 %i10, 1, !dbg !405
  store i64 %add, ptr %i, align 8, !dbg !405, !tbaa !10
  br label %while.cond, !dbg !405
}

define i64 @Checker.emit_non_exhaustive_enum(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !406 {
entry:
  %self = alloca i64, align 8, !dbg !335
  store i64 %0, ptr %self, align 8, !dbg !335
  %pos = alloca i64, align 8, !dbg !335
  store i64 %1, ptr %pos, align 8, !dbg !335
  %enum_name = alloca i64, align 8, !dbg !335
  store i64 %2, ptr %enum_name, align 8, !dbg !335
  %missing = alloca i64, align 8, !dbg !335
  store i64 %3, ptr %missing, align 8, !dbg !335
  %self1 = load i64, ptr %self, align 8, !dbg !335, !tbaa !10
  %pos2 = load i64, ptr %pos, align 8, !dbg !335, !tbaa !10
  %enum_name3 = load i64, ptr %enum_name, align 8, !dbg !335, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %enum_name3), !dbg !335
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !335
  %missing5 = load i64, ptr %missing, align 8, !dbg !335, !tbaa !10
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %missing5), !dbg !335
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat6), !dbg !335
  ret i64 %call, !dbg !335
}

define i64 @Checker.check_bool_exhaustive(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !407 {
entry:
  %self = alloca i64, align 8, !dbg !335
  store i64 %0, ptr %self, align 8, !dbg !335
  %pos = alloca i64, align 8, !dbg !335
  store i64 %1, ptr %pos, align 8, !dbg !335
  %has_true = alloca i64, align 8, !dbg !335
  store i64 %2, ptr %has_true, align 8, !dbg !335
  %has_false = alloca i64, align 8, !dbg !335
  store i64 %3, ptr %has_false, align 8, !dbg !335
  %has_true1 = load i64, ptr %has_true, align 8, !dbg !335, !tbaa !10
  %eq = icmp eq i64 %has_true1, 0, !dbg !335
  %eq.i64 = zext i1 %eq to i64, !dbg !335
  %cond = trunc i64 %eq.i64 to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !335, !tbaa !10
  %pos3 = load i64, ptr %pos, align 8, !dbg !335, !tbaa !10
  %call = call i64 @Checker.error(i64 %self2, i64 %pos3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !335
  br label %merge, !dbg !335

else:                                             ; preds = %entry
  br label %merge, !dbg !335

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !335
  %has_false4 = load i64, ptr %has_false, align 8, !dbg !335, !tbaa !10
  %eq5 = icmp eq i64 %has_false4, 0, !dbg !335
  %eq.i646 = zext i1 %eq5 to i64, !dbg !335
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !335
  br i1 %cond7, label %then8, label %else9, !dbg !335

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !335, !tbaa !10
  %pos12 = load i64, ptr %pos, align 8, !dbg !335, !tbaa !10
  %call13 = call i64 @Checker.error(i64 %self11, i64 %pos12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !335
  br label %merge10, !dbg !335

else9:                                            ; preds = %merge
  br label %merge10, !dbg !335

merge10:                                          ; preds = %else9, %then8
  %ifval14 = phi i64 [ %call13, %then8 ], [ 0, %else9 ], !dbg !335
  ret i64 %ifval14, !dbg !335
}

define i64 @Checker.emit_wildcard_required(i64 %0, i64 %1, i64 %2) !dbg !408 {
entry:
  %self = alloca i64, align 8, !dbg !335
  store i64 %0, ptr %self, align 8, !dbg !335
  %pos = alloca i64, align 8, !dbg !335
  store i64 %1, ptr %pos, align 8, !dbg !335
  %tname = alloca i64, align 8, !dbg !335
  store i64 %2, ptr %tname, align 8, !dbg !335
  %self1 = load i64, ptr %self, align 8, !dbg !335, !tbaa !10
  %pos2 = load i64, ptr %pos, align 8, !dbg !335, !tbaa !10
  %tname3 = load i64, ptr %tname, align 8, !dbg !335, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %tname3), !dbg !335
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !335
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat4), !dbg !335
  ret i64 %call, !dbg !335
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @Checker.get_ret_kind(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.is_integer_narrow", linkageName: "Checker.is_integer_narrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "from_rank", scope: !2, file: !1, line: 24, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "to_rank", scope: !2, file: !1, line: 25, type: !7)
!9 = !DILocation(line: 24, column: 9, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 24, scope: !2)
!15 = !DILocation(line: 25, column: 9, scope: !2)
!16 = !DILocation(line: 25, scope: !2)
!17 = !DILocation(line: 27, column: 29, scope: !2)
!18 = !DILocation(line: 28, column: 27, scope: !2)
!19 = !DILocation(line: 30, column: 25, scope: !2)
!20 = !DILocation(line: 32, column: 34, scope: !2)
!21 = !DILocation(line: 34, column: 35, scope: !2)
!22 = !DILocation(line: 35, column: 9, scope: !2)
!23 = distinct !DISubprogram(name: "Checker.int_rank", linkageName: "Checker.int_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 39, column: 27, scope: !23)
!25 = !DILocation(line: 40, column: 27, scope: !23)
!26 = !DILocation(line: 41, column: 28, scope: !23)
!27 = !DILocation(line: 42, column: 28, scope: !23)
!28 = !DILocation(line: 43, column: 28, scope: !23)
!29 = !DILocation(line: 44, column: 28, scope: !23)
!30 = !DILocation(line: 45, column: 28, scope: !23)
!31 = !DILocation(line: 46, column: 28, scope: !23)
!32 = !DILocation(line: 47, column: 28, scope: !23)
!33 = !DILocation(line: 48, column: 28, scope: !23)
!34 = !DILocation(line: 49, column: 9, scope: !23)
!35 = distinct !DISubprogram(name: "Checker.check_block", linkageName: "Checker.check_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = distinct !DISubprogram(name: "Checker.check_expr_block", linkageName: "Checker.check_expr_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41}
!38 = !DILocalVariable(name: "slist", scope: !36, file: !1, line: 61, type: !7)
!39 = !DILocalVariable(name: "scount", scope: !36, file: !1, line: 62, type: !7)
!40 = !DILocalVariable(name: "si", scope: !36, file: !1, line: 63, type: !7)
!41 = !DILocalVariable(name: "s", scope: !36, file: !1, line: 65, type: !7)
!42 = !DILocation(line: 61, column: 9, scope: !36)
!43 = !DILocation(line: 61, scope: !36)
!44 = !DILocation(line: 62, column: 9, scope: !36)
!45 = !DILocation(line: 62, scope: !36)
!46 = !DILocation(line: 63, column: 9, scope: !36)
!47 = !DILocation(line: 63, scope: !36)
!48 = !DILocation(line: 64, column: 9, scope: !36)
!49 = !DILocation(line: 65, column: 13, scope: !36)
!50 = !DILocation(line: 65, scope: !36)
!51 = !DILocation(line: 67, column: 16, scope: !36)
!52 = distinct !DISubprogram(name: "Checker.check_stmt", linkageName: "Checker.check_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = distinct !DISubprogram(name: "Checker.check_expr_stmt", linkageName: "Checker.check_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70}
!55 = !DILocalVariable(name: "vt", scope: !53, file: !1, line: 81, type: !7)
!56 = !DILocalVariable(name: "ret_copy", scope: !53, file: !1, line: 82, type: !7)
!57 = !DILocalVariable(name: "is_mut", scope: !53, file: !1, line: 97, type: !7)
!58 = !DILocalVariable(name: "exists", scope: !53, file: !1, line: 104, type: !7)
!59 = !DILocalVariable(name: "decl_type", scope: !53, file: !1, line: 119, type: !7)
!60 = !DILocalVariable(name: "val_type", scope: !53, file: !1, line: 128, type: !7)
!61 = !DILocalVariable(name: "decl_type", scope: !53, file: !1, line: 146, type: !7)
!62 = !DILocalVariable(name: "val_type", scope: !53, file: !1, line: 153, type: !7)
!63 = !DILocalVariable(name: "saved_loop", scope: !53, file: !1, line: 172, type: !7)
!64 = !DILocalVariable(name: "iter_expr", scope: !53, file: !1, line: 178, type: !7)
!65 = !DILocalVariable(name: "iter_name", scope: !53, file: !1, line: 179, type: !7)
!66 = !DILocalVariable(name: "r_start", scope: !53, file: !1, line: 187, type: !7)
!67 = !DILocalVariable(name: "r_end", scope: !53, file: !1, line: 188, type: !7)
!68 = !DILocalVariable(name: "r_name", scope: !53, file: !1, line: 189, type: !7)
!69 = !DILocalVariable(name: "cond_type", scope: !53, file: !1, line: 198, type: !7)
!70 = !DILocalVariable(name: "bool_t", scope: !53, file: !1, line: 199, type: !7)
!71 = !DILocation(line: 208, column: 30, scope: !53)
!72 = !DILocation(line: 82, column: 25, scope: !53)
!73 = !DILocation(line: 81, column: 25, scope: !53)
!74 = !DILocation(line: 81, scope: !53)
!75 = !DILocation(line: 82, scope: !53)
!76 = !DILocation(line: 104, column: 33, scope: !53)
!77 = !DILocation(line: 97, column: 25, scope: !53)
!78 = !DILocation(line: 97, scope: !53)
!79 = !DILocation(line: 104, scope: !53)
!80 = !DILocation(line: 119, column: 17, scope: !53)
!81 = !DILocation(line: 119, scope: !53)
!82 = !DILocation(line: 136, column: 43, scope: !53)
!83 = !DILocation(line: 122, column: 35, scope: !53)
!84 = !DILocation(line: 128, column: 25, scope: !53)
!85 = !DILocation(line: 128, scope: !53)
!86 = !{!87, !87, i64 0}
!87 = !{!"vela_ptr", !12, i64 0}
!88 = !DILocation(line: 146, column: 17, scope: !53)
!89 = !DILocation(line: 146, scope: !53)
!90 = !DILocation(line: 161, column: 35, scope: !53)
!91 = !DILocation(line: 149, column: 35, scope: !53)
!92 = !DILocation(line: 153, column: 17, scope: !53)
!93 = !DILocation(line: 153, scope: !53)
!94 = !DILocation(line: 172, column: 17, scope: !53)
!95 = !DILocation(line: 172, scope: !53)
!96 = !DILocation(line: 173, column: 30, scope: !53)
!97 = !DILocation(line: 179, column: 25, scope: !53)
!98 = !DILocation(line: 178, column: 25, scope: !53)
!99 = !DILocation(line: 178, scope: !53)
!100 = !DILocation(line: 179, scope: !53)
!101 = !DILocation(line: 189, column: 25, scope: !53)
!102 = !DILocation(line: 187, column: 25, scope: !53)
!103 = !DILocation(line: 187, scope: !53)
!104 = !DILocation(line: 188, column: 25, scope: !53)
!105 = !DILocation(line: 188, scope: !53)
!106 = !DILocation(line: 189, scope: !53)
!107 = !DILocation(line: 199, column: 25, scope: !53)
!108 = !DILocation(line: 198, column: 25, scope: !53)
!109 = !DILocation(line: 198, scope: !53)
!110 = !DILocation(line: 199, scope: !53)
!111 = distinct !DISubprogram(name: "Checker.check_expr", linkageName: "Checker.check_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164}
!113 = !DILocalVariable(name: "local", scope: !111, file: !1, line: 244, type: !7)
!114 = !DILocalVariable(name: "ty", scope: !111, file: !1, line: 252, type: !7)
!115 = !DILocalVariable(name: "fi", scope: !111, file: !1, line: 260, type: !7)
!116 = !DILocalVariable(name: "exprs", scope: !111, file: !1, line: 283, type: !7)
!117 = !DILocalVariable(name: "n", scope: !111, file: !1, line: 284, type: !7)
!118 = !DILocalVariable(name: "i", scope: !111, file: !1, line: 285, type: !7)
!119 = !DILocalVariable(name: "e2", scope: !111, file: !1, line: 287, type: !7)
!120 = !DILocalVariable(name: "lt", scope: !111, file: !1, line: 297, type: !7)
!121 = !DILocalVariable(name: "rt", scope: !111, file: !1, line: 298, type: !7)
!122 = !DILocalVariable(name: "bool_t", scope: !111, file: !1, line: 305, type: !7)
!123 = !DILocalVariable(name: "bool_t", scope: !111, file: !1, line: 315, type: !7)
!124 = !DILocalVariable(name: "xt", scope: !111, file: !1, line: 348, type: !7)
!125 = !DILocalVariable(name: "bool_t", scope: !111, file: !1, line: 351, type: !7)
!126 = !DILocalVariable(name: "callee_stackless", scope: !111, file: !1, line: 382, type: !7)
!127 = !DILocalVariable(name: "recv_type", scope: !111, file: !1, line: 406, type: !7)
!128 = !DILocalVariable(name: "type_lookup", scope: !111, file: !1, line: 415, type: !7)
!129 = !DILocalVariable(name: "found", scope: !111, file: !1, line: 433, type: !7)
!130 = !DILocalVariable(name: "ta_list", scope: !111, file: !1, line: 437, type: !7)
!131 = !DILocalVariable(name: "ta_count", scope: !111, file: !1, line: 438, type: !7)
!132 = !DILocalVariable(name: "tai", scope: !111, file: !1, line: 439, type: !7)
!133 = !DILocalVariable(name: "ta", scope: !111, file: !1, line: 441, type: !7)
!134 = !DILocalVariable(name: "concrete", scope: !111, file: !1, line: 442, type: !7)
!135 = !DILocalVariable(name: "callee_effects", scope: !111, file: !1, line: 449, type: !7)
!136 = !DILocalVariable(name: "callee_eff_count", scope: !111, file: !1, line: 450, type: !7)
!137 = !DILocalVariable(name: "ei", scope: !111, file: !1, line: 451, type: !7)
!138 = !DILocalVariable(name: "eff", scope: !111, file: !1, line: 453, type: !7)
!139 = !DILocalVariable(name: "is_foreign", scope: !111, file: !1, line: 464, type: !7)
!140 = !DILocalVariable(name: "xt", scope: !111, file: !1, line: 486, type: !7)
!141 = !DILocalVariable(name: "base_type", scope: !111, file: !1, line: 492, type: !7)
!142 = !DILocalVariable(name: "index_type", scope: !111, file: !1, line: 493, type: !7)
!143 = !DILocalVariable(name: "base_type", scope: !111, file: !1, line: 498, type: !7)
!144 = !DILocalVariable(name: "low_type", scope: !111, file: !1, line: 499, type: !7)
!145 = !DILocalVariable(name: "high_type", scope: !111, file: !1, line: 500, type: !7)
!146 = !DILocalVariable(name: "left", scope: !111, file: !1, line: 521, type: !7)
!147 = !DILocalVariable(name: "found", scope: !111, file: !1, line: 528, type: !7)
!148 = !DILocalVariable(name: "cond_type", scope: !111, file: !1, line: 547, type: !7)
!149 = !DILocalVariable(name: "bool_t", scope: !111, file: !1, line: 548, type: !7)
!150 = !DILocalVariable(name: "subject_type", scope: !111, file: !1, line: 566, type: !7)
!151 = !DILocalVariable(name: "has_wildcard", scope: !111, file: !1, line: 569, type: !7)
!152 = !DILocalVariable(name: "has_true", scope: !111, file: !1, line: 570, type: !7)
!153 = !DILocalVariable(name: "has_false", scope: !111, file: !1, line: 571, type: !7)
!154 = !DILocalVariable(name: "covered", scope: !111, file: !1, line: 572, type: !7)
!155 = !DILocalVariable(name: "pat", scope: !111, file: !1, line: 575, type: !7)
!156 = !DILocalVariable(name: "has_binding", scope: !111, file: !1, line: 576, type: !7)
!157 = !DILocalVariable(name: "bval", scope: !111, file: !1, line: 583, type: !7)
!158 = !DILocalVariable(name: "body", scope: !111, file: !1, line: 607, type: !7)
!159 = !DILocalVariable(name: "body", scope: !111, file: !1, line: 622, type: !7)
!160 = !DILocalVariable(name: "inner", scope: !111, file: !1, line: 643, type: !7)
!161 = !DILocalVariable(name: "x_ty", scope: !111, file: !1, line: 649, type: !7)
!162 = !DILocalVariable(name: "hi_ty", scope: !111, file: !1, line: 650, type: !7)
!163 = !DILocalVariable(name: "lo_ty", scope: !111, file: !1, line: 651, type: !7)
!164 = !DILocalVariable(name: "xtn", scope: !111, file: !1, line: 653, type: !7)
!165 = !DILocation(line: 660, column: 17, scope: !111)
!166 = !DILocation(line: 268, column: 25, scope: !111)
!167 = !DILocation(line: 241, column: 21, scope: !111)
!168 = !DILocation(line: 244, column: 17, scope: !111)
!169 = !DILocation(line: 244, scope: !111)
!170 = !DILocation(line: 247, column: 25, scope: !111)
!171 = !DILocation(line: 252, column: 17, scope: !111)
!172 = !DILocation(line: 252, scope: !111)
!173 = !DILocation(line: 255, column: 25, scope: !111)
!174 = !DILocation(line: 260, column: 17, scope: !111)
!175 = !DILocation(line: 260, scope: !111)
!176 = !DILocation(line: 264, column: 25, scope: !111)
!177 = !DILocation(line: 273, column: 17, scope: !111)
!178 = !DILocation(line: 276, column: 17, scope: !111)
!179 = !DILocation(line: 279, column: 17, scope: !111)
!180 = !DILocation(line: 283, column: 17, scope: !111)
!181 = !DILocation(line: 283, scope: !111)
!182 = !DILocation(line: 284, column: 17, scope: !111)
!183 = !DILocation(line: 284, scope: !111)
!184 = !DILocation(line: 285, column: 17, scope: !111)
!185 = !DILocation(line: 285, scope: !111)
!186 = !DILocation(line: 286, column: 17, scope: !111)
!187 = !DILocation(line: 291, column: 17, scope: !111)
!188 = !DILocation(line: 287, column: 21, scope: !111)
!189 = !DILocation(line: 287, scope: !111)
!190 = !DILocation(line: 289, column: 23, scope: !111)
!191 = !DILocation(line: 294, column: 17, scope: !111)
!192 = !DILocation(line: 297, column: 17, scope: !111)
!193 = !DILocation(line: 297, scope: !111)
!194 = !DILocation(line: 298, column: 17, scope: !111)
!195 = !DILocation(line: 298, scope: !111)
!196 = !DILocation(line: 345, column: 17, scope: !111)
!197 = !DILocation(line: 337, column: 41, scope: !111)
!198 = !DILocation(line: 305, column: 25, scope: !111)
!199 = !DILocation(line: 305, scope: !111)
!200 = !DILocation(line: 312, column: 25, scope: !111)
!201 = !DILocation(line: 315, column: 25, scope: !111)
!202 = !DILocation(line: 315, scope: !111)
!203 = !DILocation(line: 322, column: 25, scope: !111)
!204 = !DILocation(line: 327, column: 25, scope: !111)
!205 = !DILocation(line: 332, column: 25, scope: !111)
!206 = !DILocation(line: 334, column: 39, scope: !111)
!207 = !DILocation(line: 335, column: 39, scope: !111)
!208 = !DILocation(line: 336, column: 41, scope: !111)
!209 = !DILocation(line: 348, column: 17, scope: !111)
!210 = !DILocation(line: 348, scope: !111)
!211 = !DILocation(line: 364, column: 25, scope: !111)
!212 = !DILocation(line: 351, column: 25, scope: !111)
!213 = !DILocation(line: 351, scope: !111)
!214 = !DILocation(line: 355, column: 25, scope: !111)
!215 = !DILocation(line: 358, column: 25, scope: !111)
!216 = !DILocation(line: 361, column: 25, scope: !111)
!217 = !DILocation(line: 481, column: 25, scope: !111)
!218 = !DILocation(line: 382, column: 33, scope: !111)
!219 = !DILocation(line: 374, column: 62, scope: !111)
!220 = !DILocation(line: 377, column: 47, scope: !111)
!221 = !DILocation(line: 382, scope: !111)
!222 = !DILocation(line: 430, column: 25, scope: !111)
!223 = !DILocation(line: 419, column: 53, scope: !111)
!224 = !DILocation(line: 406, column: 33, scope: !111)
!225 = !DILocation(line: 406, scope: !111)
!226 = !DILocation(line: 410, column: 45, scope: !111)
!227 = !DILocation(line: 415, column: 41, scope: !111)
!228 = !DILocation(line: 415, scope: !111)
!229 = !DILocation(line: 433, column: 25, scope: !111)
!230 = !DILocation(line: 433, scope: !111)
!231 = !DILocation(line: 476, column: 33, scope: !111)
!232 = !DILocation(line: 437, column: 33, scope: !111)
!233 = !DILocation(line: 437, scope: !111)
!234 = !DILocation(line: 438, column: 33, scope: !111)
!235 = !DILocation(line: 438, scope: !111)
!236 = !DILocation(line: 439, column: 33, scope: !111)
!237 = !DILocation(line: 439, scope: !111)
!238 = !DILocation(line: 440, column: 33, scope: !111)
!239 = !DILocation(line: 473, column: 33, scope: !111)
!240 = !DILocation(line: 441, column: 37, scope: !111)
!241 = !DILocation(line: 441, scope: !111)
!242 = !DILocation(line: 442, column: 37, scope: !111)
!243 = !DILocation(line: 442, scope: !111)
!244 = !DILocation(line: 449, column: 33, scope: !111)
!245 = !DILocation(line: 449, scope: !111)
!246 = !DILocation(line: 450, column: 33, scope: !111)
!247 = !DILocation(line: 450, scope: !111)
!248 = !DILocation(line: 451, column: 33, scope: !111)
!249 = !DILocation(line: 451, scope: !111)
!250 = !DILocation(line: 452, column: 33, scope: !111)
!251 = !DILocation(line: 446, column: 41, scope: !111)
!252 = !DILocation(line: 453, column: 37, scope: !111)
!253 = !DILocation(line: 453, scope: !111)
!254 = !DILocation(line: 457, column: 40, scope: !111)
!255 = !DILocation(line: 464, column: 33, scope: !111)
!256 = !DILocation(line: 464, scope: !111)
!257 = !DILocation(line: 486, column: 17, scope: !111)
!258 = !DILocation(line: 486, scope: !111)
!259 = !DILocation(line: 489, column: 17, scope: !111)
!260 = !DILocation(line: 492, column: 17, scope: !111)
!261 = !DILocation(line: 492, scope: !111)
!262 = !DILocation(line: 493, column: 17, scope: !111)
!263 = !DILocation(line: 493, scope: !111)
!264 = !DILocation(line: 495, column: 17, scope: !111)
!265 = !DILocation(line: 498, column: 17, scope: !111)
!266 = !DILocation(line: 498, scope: !111)
!267 = !DILocation(line: 499, column: 17, scope: !111)
!268 = !DILocation(line: 499, scope: !111)
!269 = !DILocation(line: 500, column: 17, scope: !111)
!270 = !DILocation(line: 500, scope: !111)
!271 = !DILocation(line: 514, column: 17, scope: !111)
!272 = !DILocation(line: 503, column: 34, scope: !111)
!273 = !DILocation(line: 509, column: 35, scope: !111)
!274 = !DILocation(line: 518, column: 17, scope: !111)
!275 = !DILocation(line: 521, column: 17, scope: !111)
!276 = !DILocation(line: 521, scope: !111)
!277 = !DILocation(line: 523, column: 17, scope: !111)
!278 = !DILocation(line: 528, column: 17, scope: !111)
!279 = !DILocation(line: 528, scope: !111)
!280 = !DILocation(line: 534, column: 25, scope: !111)
!281 = !DILocation(line: 531, column: 25, scope: !111)
!282 = !DILocation(line: 540, column: 17, scope: !111)
!283 = !DILocation(line: 559, column: 17, scope: !111)
!284 = !DILocation(line: 547, column: 17, scope: !111)
!285 = !DILocation(line: 547, scope: !111)
!286 = !DILocation(line: 548, column: 17, scope: !111)
!287 = !DILocation(line: 548, scope: !111)
!288 = !DILocation(line: 615, column: 17, scope: !111)
!289 = !DILocation(line: 566, column: 17, scope: !111)
!290 = !DILocation(line: 566, scope: !111)
!291 = !DILocation(line: 569, column: 17, scope: !111)
!292 = !DILocation(line: 569, scope: !111)
!293 = !DILocation(line: 570, column: 17, scope: !111)
!294 = !DILocation(line: 570, scope: !111)
!295 = !DILocation(line: 571, column: 17, scope: !111)
!296 = !DILocation(line: 571, scope: !111)
!297 = !DILocation(line: 572, column: 17, scope: !111)
!298 = !DILocation(line: 572, scope: !111)
!299 = !DILocation(line: 574, column: 17, scope: !111)
!300 = !DILocation(line: 575, column: 21, scope: !111)
!301 = !DILocation(line: 575, scope: !111)
!302 = !DILocation(line: 576, column: 21, scope: !111)
!303 = !DILocation(line: 576, scope: !111)
!304 = !DILocation(line: 607, column: 25, scope: !111)
!305 = !DILocation(line: 591, column: 41, scope: !111)
!306 = !DILocation(line: 580, column: 68, scope: !111)
!307 = !DILocation(line: 583, column: 29, scope: !111)
!308 = !DILocation(line: 583, scope: !111)
!309 = !DILocation(line: 585, column: 58, scope: !111)
!310 = !DILocation(line: 584, column: 56, scope: !111)
!311 = !DILocation(line: 607, scope: !111)
!312 = !DILocation(line: 619, column: 17, scope: !111)
!313 = !DILocation(line: 622, column: 17, scope: !111)
!314 = !DILocation(line: 622, scope: !111)
!315 = !DILocation(line: 623, column: 38, scope: !111)
!316 = !DILocation(line: 625, column: 38, scope: !111)
!317 = !DILocation(line: 626, column: 17, scope: !111)
!318 = !DILocation(line: 631, column: 17, scope: !111)
!319 = !DILocation(line: 635, column: 17, scope: !111)
!320 = !DILocation(line: 638, column: 17, scope: !111)
!321 = !DILocation(line: 643, column: 17, scope: !111)
!322 = !DILocation(line: 643, scope: !111)
!323 = !DILocation(line: 644, column: 17, scope: !111)
!324 = !DILocation(line: 649, column: 17, scope: !111)
!325 = !DILocation(line: 649, scope: !111)
!326 = !DILocation(line: 650, column: 17, scope: !111)
!327 = !DILocation(line: 650, scope: !111)
!328 = !DILocation(line: 651, column: 17, scope: !111)
!329 = !DILocation(line: 651, scope: !111)
!330 = !DILocation(line: 653, column: 17, scope: !111)
!331 = !DILocation(line: 653, scope: !111)
!332 = distinct !DISubprogram(name: "Checker.check_unused_result", linkageName: "Checker.check_unused_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334}
!334 = !DILocalVariable(name: "kind", scope: !332, file: !1, line: 765, type: !7)
!335 = !DILocation(line: 738, column: 9, scope: !336)
!336 = distinct !DISubprogram(name: "Checker.join_names", linkageName: "Checker.join_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !337)
!337 = !{!338, !339, !340}
!338 = !DILocalVariable(name: "result", scope: !336, file: !1, line: 728, type: !7)
!339 = !DILocalVariable(name: "count", scope: !336, file: !1, line: 729, type: !7)
!340 = !DILocalVariable(name: "i", scope: !336, file: !1, line: 730, type: !7)
!341 = !DILocation(line: 777, column: 29, scope: !332)
!342 = !DILocation(line: 765, column: 25, scope: !332)
!343 = !DILocation(line: 765, scope: !332)
!344 = !DILocation(line: 766, column: 51, scope: !332)
!345 = !DILocation(line: 769, column: 29, scope: !332)
!346 = !DILocation(line: 773, column: 29, scope: !332)
!347 = distinct !DISubprogram(name: "Checker.emit_effect_error", linkageName: "Checker.emit_effect_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!348 = distinct !DISubprogram(name: "Checker.emit_ffi_unsafe_error", linkageName: "Checker.emit_ffi_unsafe_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !349)
!349 = !{!350}
!350 = !DILocalVariable(name: "msg", scope: !348, file: !1, line: 672, type: !7)
!351 = !DILocation(line: 672, column: 9, scope: !348)
!352 = !DILocation(line: 672, scope: !348)
!353 = distinct !DISubprogram(name: "Checker.check_exhaustive_coverage", linkageName: "Checker.check_exhaustive_coverage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !354)
!354 = !{!355, !356, !357, !358, !359, !360, !361, !362}
!355 = !DILocalVariable(name: "missing", scope: !353, file: !1, line: 683, type: !7)
!356 = !DILocalVariable(name: "variants", scope: !353, file: !1, line: 684, type: !7)
!357 = !DILocalVariable(name: "vcount", scope: !353, file: !1, line: 685, type: !7)
!358 = !DILocalVariable(name: "vi", scope: !353, file: !1, line: 686, type: !7)
!359 = !DILocalVariable(name: "v", scope: !353, file: !1, line: 688, type: !7)
!360 = !DILocalVariable(name: "vname", scope: !353, file: !1, line: 689, type: !7)
!361 = !DILocalVariable(name: "missing_str", scope: !353, file: !1, line: 696, type: !7)
!362 = !DILocalVariable(name: "tname", scope: !353, file: !1, line: 710, type: !7)
!363 = !DILocation(line: 710, column: 17, scope: !353)
!364 = !DILocation(line: 683, column: 17, scope: !353)
!365 = !DILocation(line: 683, scope: !353)
!366 = !DILocation(line: 684, column: 17, scope: !353)
!367 = !DILocation(line: 684, scope: !353)
!368 = !DILocation(line: 685, column: 17, scope: !353)
!369 = !DILocation(line: 685, scope: !353)
!370 = !DILocation(line: 686, column: 17, scope: !353)
!371 = !DILocation(line: 686, scope: !353)
!372 = !DILocation(line: 687, column: 17, scope: !353)
!373 = !DILocation(line: 696, column: 21, scope: !353)
!374 = !DILocation(line: 688, column: 21, scope: !353)
!375 = !DILocation(line: 688, scope: !353)
!376 = !DILocation(line: 689, column: 21, scope: !353)
!377 = !DILocation(line: 689, scope: !353)
!378 = !DILocation(line: 693, column: 24, scope: !353)
!379 = !DILocation(line: 696, scope: !353)
!380 = !DILocation(line: 710, scope: !353)
!381 = distinct !DISubprogram(name: "Checker.is_variant_covered", linkageName: "Checker.is_variant_covered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !382)
!382 = !{!383, !384, !385}
!383 = !DILocalVariable(name: "count", scope: !381, file: !1, line: 717, type: !7)
!384 = !DILocalVariable(name: "i", scope: !381, file: !1, line: 718, type: !7)
!385 = !DILocalVariable(name: "c", scope: !381, file: !1, line: 720, type: !7)
!386 = !DILocation(line: 717, column: 9, scope: !381)
!387 = !DILocation(line: 717, scope: !381)
!388 = !DILocation(line: 718, column: 9, scope: !381)
!389 = !DILocation(line: 718, scope: !381)
!390 = !DILocation(line: 719, column: 9, scope: !381)
!391 = !DILocation(line: 720, column: 13, scope: !381)
!392 = !DILocation(line: 720, scope: !381)
!393 = !DILocation(line: 724, column: 9, scope: !381)
!394 = !DILocation(line: 721, column: 34, scope: !381)
!395 = !DILocation(line: 722, column: 15, scope: !381)
!396 = !DILocation(line: 728, column: 9, scope: !336)
!397 = !DILocation(line: 728, scope: !336)
!398 = !DILocation(line: 729, column: 9, scope: !336)
!399 = !DILocation(line: 729, scope: !336)
!400 = !DILocation(line: 730, column: 9, scope: !336)
!401 = !DILocation(line: 730, scope: !336)
!402 = !DILocation(line: 731, column: 9, scope: !336)
!403 = !DILocation(line: 733, column: 24, scope: !336)
!404 = !DILocation(line: 735, column: 20, scope: !336)
!405 = !DILocation(line: 736, column: 15, scope: !336)
!406 = distinct !DISubprogram(name: "Checker.emit_non_exhaustive_enum", linkageName: "Checker.emit_non_exhaustive_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!407 = distinct !DISubprogram(name: "Checker.check_bool_exhaustive", linkageName: "Checker.check_bool_exhaustive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!408 = distinct !DISubprogram(name: "Checker.emit_wildcard_required", linkageName: "Checker.emit_wildcard_required", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
