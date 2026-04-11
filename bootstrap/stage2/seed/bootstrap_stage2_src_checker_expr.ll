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
@.vstr.11 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"for condition must be bool\00" }>
@.vstr.12 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"break outside of loop\00" }>
@.vstr.13 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"continue outside of loop\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"undefined\00" }>
@.vstr.15 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"undefined variable\00" }>
@.vstr.16 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"left operand must be bool\00" }>
@.vstr.17 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"right operand must be bool\00" }>
@.vstr.18 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"left operand must be bool\00" }>
@.vstr.19 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"right operand must be bool\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.24 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"type mismatch in binary op\00" }>
@.vstr.25 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"operand must be bool\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.28 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' is deprecated\00" }>
@.vstr.29 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"if condition must be bool\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"calling '\00" }>
@.vstr.32 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"' requires '\00" }>
@.vstr.33 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"' effect annotation on caller\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.37 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"non-exhaustive match on 'bool': missing 'true'\00" }>
@.vstr.38 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"non-exhaustive match on 'bool': missing 'false'\00" }>
@.vstr.39 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"non-exhaustive match on '\00" }>
@.vstr.40 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"': missing variants: \00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"match on '\00" }>
@.vstr.42 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"' requires a wildcard '_' pattern\00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.44 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.45 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unused Result from '\00" }>
@.vstr.46 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' must be handled\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.48 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unused Option from '\00" }>
@.vstr.49 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' must be handled\00" }>
@.vstr.50 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.51 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unused return value from '\00" }>
@.vstr.52 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"' must be used (@must_use)\00" }>
@.vstr.53 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unused return value from '\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>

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

match.end:                                        ; preds = %match.arm453, %match.next443, %match.arm437, %merge431, %merge407, %match.end355, %match.end256, %match.end162, %match.end78, %match.end23, %match.arm
  %match.val468 = load i64, ptr %match.res, align 8, !dbg !62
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
  %self297 = load i64, ptr %self, align 8, !dbg !83
  %xm.ptr298 = inttoptr i64 %self297 to ptr, !dbg !83
  %fget299 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr298), !dbg !83
  %saved_loop = alloca i64, align 8, !dbg !83
  store i64 %fget299, ptr %saved_loop, align 8, !dbg !83
    #dbg_declare(ptr %saved_loop, !59, !DIExpression(), !84)
  %self300 = load i64, ptr %self, align 8, !dbg !85
  %fset = call i64 @Checker.__field_set_in_loop(i64 %self300, i64 1), !dbg !85
  %xm.ptr301 = inttoptr i64 %payload296 to ptr, !dbg !85
  %fget302 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr301), !dbg !85
  %match.res303 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res303, align 8, !dbg !85
  %tag304 = and i64 %fget302, 255, !dbg !85
  %tag.val307 = call i64 @Option.Some(), !dbg !85
  %match.cmp308 = icmp eq i64 %tag304, %tag.val307, !dbg !85
  br i1 %match.cmp308, label %match.arm306, label %match.next309, !dbg !85

match.next293:                                    ; preds = %match.next223
  %ctor.ptr390 = call ptr @Stmt.Break(), !dbg !62
  %ctag.ptr391 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr390, i32 0, i32 0, !dbg !62
  %ctag.i8392 = load i8, ptr %ctag.ptr391, align 1, !dbg !62
  %ctag393 = zext i8 %ctag.i8392 to i64, !dbg !62
  %match.cmp394 = icmp eq i64 %tag, %ctag393, !dbg !62
  br i1 %match.cmp394, label %match.arm389, label %match.next395, !dbg !62

match.end305:                                     ; preds = %match.arm320, %match.next309, %match.arm306
  %match.val323 = load i64, ptr %match.res303, align 8, !dbg !85
  %xm.ptr324 = inttoptr i64 %payload296 to ptr, !dbg !85
  %fget325 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr324), !dbg !85
  %match.res326 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res326, align 8, !dbg !85
  %tag327 = and i64 %fget325, 255, !dbg !85
  %tag.val330 = call i64 @Option.Some(), !dbg !85
  %match.cmp331 = icmp eq i64 %tag327, %tag.val330, !dbg !85
  br i1 %match.cmp331, label %match.arm329, label %match.next332, !dbg !85

match.arm306:                                     ; preds = %match.arm287
  %payload310 = ashr i64 %fget302, 8, !dbg !85
  %self311 = load i64, ptr %self, align 8, !dbg !85
  %a.ptr312 = inttoptr i64 %self311 to ptr, !dbg !85
  %a.ptr313 = inttoptr i64 %payload310 to ptr, !dbg !85
  %call314 = call i64 @Checker.check_expr(ptr %a.ptr312, ptr %a.ptr313), !dbg !85
  %self315 = load i64, ptr %self, align 8, !dbg !85
  %xm.ptr316 = inttoptr i64 %self315 to ptr, !dbg !85
  %fget317 = call i64 @Checker.__field_get_locals(ptr %xm.ptr316), !dbg !85
  %call318 = call i64 @mk_void(), !dbg !85
  %call319 = call i64 @Map.set(i64 %fget317, i64 %payload310, i64 %call318), !dbg !85
  store i64 %call319, ptr %match.res303, align 8, !dbg !85
  br label %match.end305, !dbg !85

match.next309:                                    ; preds = %match.arm287
  %tag.val321 = call i64 @Option.None(), !dbg !85
  %match.cmp322 = icmp eq i64 %tag304, %tag.val321, !dbg !85
  br i1 %match.cmp322, label %match.arm320, label %match.end305, !dbg !85

match.arm320:                                     ; preds = %match.next309
  br label %match.end305, !dbg !85

match.end328:                                     ; preds = %match.arm347, %match.next332, %match.arm329
  %match.val350 = load i64, ptr %match.res326, align 8, !dbg !85
  %xm.ptr351 = inttoptr i64 %payload296 to ptr, !dbg !85
  %fget352 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr351), !dbg !85
  %match.res353 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res353, align 8, !dbg !85
  %tag354 = and i64 %fget352, 255, !dbg !85
  %tag.val357 = call i64 @Option.Some(), !dbg !85
  %match.cmp358 = icmp eq i64 %tag354, %tag.val357, !dbg !85
  br i1 %match.cmp358, label %match.arm356, label %match.next359, !dbg !85

match.arm329:                                     ; preds = %match.end305
  %payload333 = ashr i64 %fget325, 8, !dbg !85
  %self334 = load i64, ptr %self, align 8, !dbg !85
  %a.ptr335 = inttoptr i64 %self334 to ptr, !dbg !85
  %a.ptr336 = inttoptr i64 %payload333 to ptr, !dbg !85
  %call337 = call i64 @Checker.check_expr(ptr %a.ptr335, ptr %a.ptr336), !dbg !85
  %self338 = load i64, ptr %self, align 8, !dbg !85
  %a.ptr339 = inttoptr i64 %self338 to ptr, !dbg !85
  %a.ptr340 = inttoptr i64 %payload333 to ptr, !dbg !85
  %call341 = call i64 @Checker.check_expr(ptr %a.ptr339, ptr %a.ptr340), !dbg !85
  %self342 = load i64, ptr %self, align 8, !dbg !85
  %xm.ptr343 = inttoptr i64 %self342 to ptr, !dbg !85
  %fget344 = call i64 @Checker.__field_get_locals(ptr %xm.ptr343), !dbg !85
  %call345 = call i64 @mk_i64(), !dbg !85
  %call346 = call i64 @Map.set(i64 %fget344, i64 %payload333, i64 %call345), !dbg !85
  store i64 %call346, ptr %match.res326, align 8, !dbg !85
  br label %match.end328, !dbg !85

match.next332:                                    ; preds = %match.end305
  %tag.val348 = call i64 @Option.None(), !dbg !85
  %match.cmp349 = icmp eq i64 %tag327, %tag.val348, !dbg !85
  br i1 %match.cmp349, label %match.arm347, label %match.end328, !dbg !85

match.arm347:                                     ; preds = %match.next332
  br label %match.end328, !dbg !85

match.end355:                                     ; preds = %match.arm378, %match.next359, %merge372
  %match.val381 = load i64, ptr %match.res353, align 8, !dbg !86
  %self382 = load i64, ptr %self, align 8, !dbg !86
  %xm.ptr383 = inttoptr i64 %payload296 to ptr, !dbg !86
  %fget384 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr383), !dbg !86
  %a.ptr385 = inttoptr i64 %self382 to ptr, !dbg !86
  %a.ptr386 = inttoptr i64 %fget384 to ptr, !dbg !86
  call void @Checker.check_expr_block(ptr %a.ptr385, ptr %a.ptr386), !dbg !86
  %self387 = load i64, ptr %self, align 8, !dbg !62
  %fset388 = call i64 @Checker.__field_set_in_loop(i64 %self387, i64 %fget299), !dbg !62
  store i64 %fget299, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm356:                                     ; preds = %match.end328
  %payload360 = ashr i64 %fget352, 8, !dbg !85
  %self361 = load i64, ptr %self, align 8, !dbg !87
  %a.ptr362 = inttoptr i64 %self361 to ptr, !dbg !87
  %a.ptr363 = inttoptr i64 %payload360 to ptr, !dbg !87
  %call364 = call i64 @Checker.check_expr(ptr %a.ptr362, ptr %a.ptr363), !dbg !87
  %cond_type = alloca i64, align 8, !dbg !87
  store i64 %call364, ptr %cond_type, align 8, !dbg !87
    #dbg_declare(ptr %cond_type, !60, !DIExpression(), !88)
  %call365 = call i64 @mk_bool(), !dbg !86
  %bool_t = alloca i64, align 8, !dbg !86
  store i64 %call365, ptr %bool_t, align 8, !dbg !86
    #dbg_declare(ptr %bool_t, !61, !DIExpression(), !89)
  %call366 = call i64 @compatible(i64 %call364, i64 %call365), !dbg !86
  %not.cmp367 = icmp eq i64 %call366, 0, !dbg !86
  %not368 = zext i1 %not.cmp367 to i64, !dbg !86
  %cond369 = trunc i64 %not368 to i1, !dbg !86
  br i1 %cond369, label %then370, label %else371, !dbg !86

match.next359:                                    ; preds = %match.end328
  %tag.val379 = call i64 @Option.None(), !dbg !86
  %match.cmp380 = icmp eq i64 %tag354, %tag.val379, !dbg !86
  br i1 %match.cmp380, label %match.arm378, label %match.end355, !dbg !86

then370:                                          ; preds = %match.arm356
  %self373 = load i64, ptr %self, align 8, !dbg !86
  %xm.ptr374 = inttoptr i64 %payload296 to ptr, !dbg !86
  %fget375 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr374), !dbg !86
  %call376 = call i64 @Checker.error(i64 %self373, i64 %fget375, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !86
  br label %merge372, !dbg !86

else371:                                          ; preds = %match.arm356
  br label %merge372, !dbg !86

merge372:                                         ; preds = %else371, %then370
  %ifval377 = phi i64 [ %call376, %then370 ], [ 0, %else371 ], !dbg !86
  store i64 %ifval377, ptr %match.res353, align 8, !dbg !86
  br label %match.end355, !dbg !86

match.arm378:                                     ; preds = %match.next359
  br label %match.end355, !dbg !86

match.arm389:                                     ; preds = %match.next293
  %subj.ptr2396 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr397 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2396, i32 0, i32 1, !dbg !62
  %payload398 = load i64, ptr %pay.ptr397, align 8, !dbg !62
  %self399 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr400 = inttoptr i64 %self399 to ptr, !dbg !62
  %fget401 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr400), !dbg !62
  %not.cmp402 = icmp eq i64 %fget401, 0, !dbg !62
  %not403 = zext i1 %not.cmp402 to i64, !dbg !62
  %cond404 = trunc i64 %not403 to i1, !dbg !62
  br i1 %cond404, label %then405, label %else406, !dbg !62

match.next395:                                    ; preds = %match.next293
  %ctor.ptr414 = call ptr @Stmt.Continue(), !dbg !62
  %ctag.ptr415 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr414, i32 0, i32 0, !dbg !62
  %ctag.i8416 = load i8, ptr %ctag.ptr415, align 1, !dbg !62
  %ctag417 = zext i8 %ctag.i8416 to i64, !dbg !62
  %match.cmp418 = icmp eq i64 %tag, %ctag417, !dbg !62
  br i1 %match.cmp418, label %match.arm413, label %match.next419, !dbg !62

then405:                                          ; preds = %match.arm389
  %self408 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr409 = inttoptr i64 %payload398 to ptr, !dbg !62
  %fget410 = call i64 @BreakStmt.__field_get_pos(ptr %xm.ptr409), !dbg !62
  %call411 = call i64 @Checker.error(i64 %self408, i64 %fget410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !62
  br label %merge407, !dbg !62

else406:                                          ; preds = %match.arm389
  br label %merge407, !dbg !62

merge407:                                         ; preds = %else406, %then405
  %ifval412 = phi i64 [ %call411, %then405 ], [ 0, %else406 ], !dbg !62
  store i64 %ifval412, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm413:                                     ; preds = %match.next395
  %subj.ptr2420 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr421 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2420, i32 0, i32 1, !dbg !62
  %payload422 = load i64, ptr %pay.ptr421, align 8, !dbg !62
  %self423 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr424 = inttoptr i64 %self423 to ptr, !dbg !62
  %fget425 = call i64 @Checker.__field_get_in_loop(ptr %xm.ptr424), !dbg !62
  %not.cmp426 = icmp eq i64 %fget425, 0, !dbg !62
  %not427 = zext i1 %not.cmp426 to i64, !dbg !62
  %cond428 = trunc i64 %not427 to i1, !dbg !62
  br i1 %cond428, label %then429, label %else430, !dbg !62

match.next419:                                    ; preds = %match.next395
  %ctor.ptr438 = call ptr @Stmt.Defer(), !dbg !62
  %ctag.ptr439 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr438, i32 0, i32 0, !dbg !62
  %ctag.i8440 = load i8, ptr %ctag.ptr439, align 1, !dbg !62
  %ctag441 = zext i8 %ctag.i8440 to i64, !dbg !62
  %match.cmp442 = icmp eq i64 %tag, %ctag441, !dbg !62
  br i1 %match.cmp442, label %match.arm437, label %match.next443, !dbg !62

then429:                                          ; preds = %match.arm413
  %self432 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr433 = inttoptr i64 %payload422 to ptr, !dbg !62
  %fget434 = call i64 @ContinueStmt.__field_get_pos(ptr %xm.ptr433), !dbg !62
  %call435 = call i64 @Checker.error(i64 %self432, i64 %fget434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !62
  br label %merge431, !dbg !62

else430:                                          ; preds = %match.arm413
  br label %merge431, !dbg !62

merge431:                                         ; preds = %else430, %then429
  %ifval436 = phi i64 [ %call435, %then429 ], [ 0, %else430 ], !dbg !62
  store i64 %ifval436, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm437:                                     ; preds = %match.next419
  %subj.ptr2444 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr445 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2444, i32 0, i32 1, !dbg !62
  %payload446 = load i64, ptr %pay.ptr445, align 8, !dbg !62
  %self447 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr448 = inttoptr i64 %payload446 to ptr, !dbg !62
  %fget449 = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr448), !dbg !62
  %a.ptr450 = inttoptr i64 %self447 to ptr, !dbg !62
  %a.ptr451 = inttoptr i64 %fget449 to ptr, !dbg !62
  %call452 = call i64 @Checker.check_expr(ptr %a.ptr450, ptr %a.ptr451), !dbg !62
  store i64 %call452, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.next443:                                    ; preds = %match.next419
  %ctor.ptr454 = call ptr @Stmt.Errdefer(), !dbg !62
  %ctag.ptr455 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr454, i32 0, i32 0, !dbg !62
  %ctag.i8456 = load i8, ptr %ctag.ptr455, align 1, !dbg !62
  %ctag457 = zext i8 %ctag.i8456 to i64, !dbg !62
  %match.cmp458 = icmp eq i64 %tag, %ctag457, !dbg !62
  br i1 %match.cmp458, label %match.arm453, label %match.end, !dbg !62

match.arm453:                                     ; preds = %match.next443
  %subj.ptr2459 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr460 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2459, i32 0, i32 1, !dbg !62
  %payload461 = load i64, ptr %pay.ptr460, align 8, !dbg !62
  %self462 = load i64, ptr %self, align 8, !dbg !62
  %xm.ptr463 = inttoptr i64 %payload461 to ptr, !dbg !62
  %fget464 = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr463), !dbg !62
  %a.ptr465 = inttoptr i64 %self462 to ptr, !dbg !62
  %a.ptr466 = inttoptr i64 %fget464 to ptr, !dbg !62
  %call467 = call i64 @Checker.check_expr(ptr %a.ptr465, ptr %a.ptr466), !dbg !62
  store i64 %call467, ptr %match.res, align 8, !dbg !62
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

match.end:                                        ; preds = %match.next998, %match.end693, %match.end329, %match.end273, %match.end44
  %match.val1019 = load i64, ptr %match.res, align 8, !dbg !132
  ret i64 %match.val1019, !dbg !132

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !62
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !62
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !62
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !62
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !62
  %cond = trunc i64 %streq to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

match.next:                                       ; preds = %tag.done
  %ctor.ptr60 = call ptr @Expr.IntLit(), !dbg !133
  %ctag.ptr61 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr60, i32 0, i32 0, !dbg !133
  %ctag.i862 = load i8, ptr %ctag.ptr61, align 1, !dbg !133
  %ctag63 = zext i8 %ctag.i862 to i64, !dbg !133
  %match.cmp64 = icmp eq i64 %tag, %ctag63, !dbg !133
  br i1 %match.cmp64, label %match.arm59, label %match.next65, !dbg !133

then:                                             ; preds = %match.arm
  %call = call i64 @mk_void(), !dbg !134
  ret i64 %call, !dbg !134

else:                                             ; preds = %match.arm
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !135
  %fget4 = call i64 @Checker.__field_get_locals(ptr %xm.ptr3), !dbg !135
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !135
  %fget6 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr5), !dbg !135
  %call7 = call i64 @Map.get(i64 %fget4, i64 %fget6), !dbg !135
  %local = alloca i64, align 8, !dbg !135
  store i64 %call7, ptr %local, align 8, !dbg !135
    #dbg_declare(ptr %local, !92, !DIExpression(), !136)
  %match.res8 = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res8, align 8, !dbg !135
  %tag9 = and i64 %call7, 255, !dbg !135
  %tag.val = call i64 @Option.Some(), !dbg !135
  %match.cmp12 = icmp eq i64 %tag9, %tag.val, !dbg !135
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !135

match.end10:                                      ; preds = %match.arm15, %match.next13
  %match.val = load i64, ptr %match.res8, align 8, !dbg !137
  %self18 = load i64, ptr %self, align 8, !dbg !138
  %xm.ptr19 = inttoptr i64 %self18 to ptr, !dbg !138
  %fget20 = call i64 @Checker.__field_get_types(ptr %xm.ptr19), !dbg !138
  %xm.ptr21 = inttoptr i64 %payload to ptr, !dbg !138
  %fget22 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr21), !dbg !138
  %call23 = call i64 @Map.get(i64 %fget20, i64 %fget22), !dbg !138
  %ty = alloca i64, align 8, !dbg !138
  store i64 %call23, ptr %ty, align 8, !dbg !138
    #dbg_declare(ptr %ty, !93, !DIExpression(), !139)
  %match.res24 = alloca i64, align 8, !dbg !138
  store i64 0, ptr %match.res24, align 8, !dbg !138
  %tag25 = and i64 %call23, 255, !dbg !138
  %tag.val28 = call i64 @Option.Some(), !dbg !138
  %match.cmp29 = icmp eq i64 %tag25, %tag.val28, !dbg !138
  br i1 %match.cmp29, label %match.arm27, label %match.next30, !dbg !138

match.arm11:                                      ; preds = %merge
  %payload14 = ashr i64 %call7, 8, !dbg !135
  ret i64 %payload14, !dbg !137

match.next13:                                     ; preds = %merge
  %tag.val16 = call i64 @Option.None(), !dbg !137
  %match.cmp17 = icmp eq i64 %tag9, %tag.val16, !dbg !137
  br i1 %match.cmp17, label %match.arm15, label %match.end10, !dbg !137

match.arm15:                                      ; preds = %match.next13
  br label %match.end10, !dbg !137

match.end26:                                      ; preds = %match.arm32, %match.next30
  %match.val35 = load i64, ptr %match.res24, align 8, !dbg !140
  %self36 = load i64, ptr %self, align 8, !dbg !141
  %xm.ptr37 = inttoptr i64 %self36 to ptr, !dbg !141
  %fget38 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr37), !dbg !141
  %xm.ptr39 = inttoptr i64 %payload to ptr, !dbg !141
  %fget40 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr39), !dbg !141
  %call41 = call i64 @Map.get(i64 %fget38, i64 %fget40), !dbg !141
  %fi = alloca i64, align 8, !dbg !141
  store i64 %call41, ptr %fi, align 8, !dbg !141
    #dbg_declare(ptr %fi, !94, !DIExpression(), !142)
  %match.res42 = alloca i64, align 8, !dbg !141
  store i64 0, ptr %match.res42, align 8, !dbg !141
  %tag43 = and i64 %call41, 255, !dbg !141
  %tag.val46 = call i64 @Option.Some(), !dbg !141
  %match.cmp47 = icmp eq i64 %tag43, %tag.val46, !dbg !141
  br i1 %match.cmp47, label %match.arm45, label %match.next48, !dbg !141

match.arm27:                                      ; preds = %match.end10
  %payload31 = ashr i64 %call23, 8, !dbg !138
  ret i64 %payload31, !dbg !140

match.next30:                                     ; preds = %match.end10
  %tag.val33 = call i64 @Option.None(), !dbg !140
  %match.cmp34 = icmp eq i64 %tag25, %tag.val33, !dbg !140
  br i1 %match.cmp34, label %match.arm32, label %match.end26, !dbg !140

match.arm32:                                      ; preds = %match.next30
  br label %match.end26, !dbg !140

match.end44:                                      ; preds = %match.next48
  %match.val58 = load i64, ptr %match.res42, align 8, !dbg !133
  store i64 %match.val58, ptr %match.res, align 8, !dbg !133
  br label %match.end, !dbg !133

match.arm45:                                      ; preds = %match.end26
  %payload49 = ashr i64 %call41, 8, !dbg !141
  ret i64 %payload49, !dbg !143

match.next48:                                     ; preds = %match.end26
  %tag.val51 = call i64 @Option.None(), !dbg !143
  %match.cmp52 = icmp eq i64 %tag43, %tag.val51, !dbg !143
  br i1 %match.cmp52, label %match.arm50, label %match.end44, !dbg !143

match.arm50:                                      ; preds = %match.next48
  %self53 = load i64, ptr %self, align 8, !dbg !143
  %xm.ptr54 = inttoptr i64 %payload to ptr, !dbg !143
  %fget55 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr54), !dbg !143
  %call56 = call i64 @Checker.error(i64 %self53, i64 %fget55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !143
  %call57 = call i64 @mk_void(), !dbg !133
  ret i64 %call57, !dbg !133

match.arm59:                                      ; preds = %match.next
  %subj.ptr266 = inttoptr i64 %v.i64 to ptr, !dbg !133
  %pay.ptr67 = getelementptr inbounds nuw %Expr, ptr %subj.ptr266, i32 0, i32 1, !dbg !133
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !133
  %call69 = call i64 @mk_i64(), !dbg !144
  ret i64 %call69, !dbg !144

match.next65:                                     ; preds = %match.next
  %ctor.ptr71 = call ptr @Expr.FloatLit(), !dbg !144
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !144
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !144
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !144
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !144
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !144

match.arm70:                                      ; preds = %match.next65
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !144
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !144
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !144
  %call80 = call i64 @mk_f64(), !dbg !145
  ret i64 %call80, !dbg !145

match.next76:                                     ; preds = %match.next65
  %ctor.ptr82 = call ptr @Expr.StringLit(), !dbg !145
  %ctag.ptr83 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr82, i32 0, i32 0, !dbg !145
  %ctag.i884 = load i8, ptr %ctag.ptr83, align 1, !dbg !145
  %ctag85 = zext i8 %ctag.i884 to i64, !dbg !145
  %match.cmp86 = icmp eq i64 %tag, %ctag85, !dbg !145
  br i1 %match.cmp86, label %match.arm81, label %match.next87, !dbg !145

match.arm81:                                      ; preds = %match.next76
  %subj.ptr288 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr89 = getelementptr inbounds nuw %Expr, ptr %subj.ptr288, i32 0, i32 1, !dbg !145
  %payload90 = load i64, ptr %pay.ptr89, align 8, !dbg !145
  %call91 = call i64 @mk_string(), !dbg !146
  ret i64 %call91, !dbg !146

match.next87:                                     ; preds = %match.next76
  %ctor.ptr93 = call ptr @Expr.BoolLit(), !dbg !146
  %ctag.ptr94 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr93, i32 0, i32 0, !dbg !146
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !146
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !146
  %match.cmp97 = icmp eq i64 %tag, %ctag96, !dbg !146
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !146

match.arm92:                                      ; preds = %match.next87
  %subj.ptr299 = inttoptr i64 %v.i64 to ptr, !dbg !146
  %pay.ptr100 = getelementptr inbounds nuw %Expr, ptr %subj.ptr299, i32 0, i32 1, !dbg !146
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !146
  %call102 = call i64 @mk_bool(), !dbg !147
  ret i64 %call102, !dbg !147

match.next98:                                     ; preds = %match.next87
  %ctor.ptr104 = call ptr @Expr.Binary(), !dbg !147
  %ctag.ptr105 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr104, i32 0, i32 0, !dbg !147
  %ctag.i8106 = load i8, ptr %ctag.ptr105, align 1, !dbg !147
  %ctag107 = zext i8 %ctag.i8106 to i64, !dbg !147
  %match.cmp108 = icmp eq i64 %tag, %ctag107, !dbg !147
  br i1 %match.cmp108, label %match.arm103, label %match.next109, !dbg !147

match.arm103:                                     ; preds = %match.next98
  %subj.ptr2110 = inttoptr i64 %v.i64 to ptr, !dbg !147
  %pay.ptr111 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2110, i32 0, i32 1, !dbg !147
  %payload112 = load i64, ptr %pay.ptr111, align 8, !dbg !147
  %self113 = load i64, ptr %self, align 8, !dbg !148
  %xm.ptr114 = inttoptr i64 %payload112 to ptr, !dbg !148
  %fget115 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr114), !dbg !148
  %a.ptr = inttoptr i64 %self113 to ptr, !dbg !148
  %a.ptr116 = inttoptr i64 %fget115 to ptr, !dbg !148
  %call117 = call ptr @Checker.check_expr(ptr %a.ptr, ptr %a.ptr116), !dbg !148
  %r.i64 = ptrtoint ptr %call117 to i64, !dbg !148
  %lt = alloca i64, align 8, !dbg !148
  store i64 %r.i64, ptr %lt, align 8, !dbg !148
    #dbg_declare(ptr %lt, !95, !DIExpression(), !149)
  %self118 = load i64, ptr %self, align 8, !dbg !150
  %xm.ptr119 = inttoptr i64 %payload112 to ptr, !dbg !150
  %fget120 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr119), !dbg !150
  %a.ptr121 = inttoptr i64 %self118 to ptr, !dbg !150
  %a.ptr122 = inttoptr i64 %fget120 to ptr, !dbg !150
  %call123 = call ptr @Checker.check_expr(ptr %a.ptr121, ptr %a.ptr122), !dbg !150
  %r.i64124 = ptrtoint ptr %call123 to i64, !dbg !150
  %rt = alloca i64, align 8, !dbg !150
  store i64 %r.i64124, ptr %rt, align 8, !dbg !150
    #dbg_declare(ptr %rt, !96, !DIExpression(), !151)
  %self125 = load i64, ptr %self, align 8, !dbg !150
  %call126 = call i64 @Checker.check_mixed_precedence(i64 %self125, i64 %payload112), !dbg !150
  %xm.ptr127 = inttoptr i64 %payload112 to ptr, !dbg !150
  %fget128 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr127), !dbg !150
  %match.res129 = alloca i64, align 8, !dbg !150
  store i64 0, ptr %match.res129, align 8, !dbg !150
  %tag130 = and i64 %fget128, 255, !dbg !150
  %tag.val133 = call i64 @TokenKind.KwAnd(), !dbg !150
  %match.cmp134 = icmp eq i64 %tag130, %tag.val133, !dbg !150
  br i1 %match.cmp134, label %match.arm132, label %match.next135, !dbg !150

match.next109:                                    ; preds = %match.next98
  %ctor.ptr253 = call ptr @Expr.Unary(), !dbg !152
  %ctag.ptr254 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr253, i32 0, i32 0, !dbg !152
  %ctag.i8255 = load i8, ptr %ctag.ptr254, align 1, !dbg !152
  %ctag256 = zext i8 %ctag.i8255 to i64, !dbg !152
  %match.cmp257 = icmp eq i64 %tag, %ctag256, !dbg !152
  br i1 %match.cmp257, label %match.arm252, label %match.next258, !dbg !152

match.end131:                                     ; preds = %match.arm236
  %match.val239 = load i64, ptr %match.res129, align 8, !dbg !153
  %call240 = call i64 @compatible(i64 %r.i64, i64 %r.i64124), !dbg !153
  %not.cmp241 = icmp eq i64 %call240, 0, !dbg !153
  %not242 = zext i1 %not.cmp241 to i64, !dbg !153
  %cond243 = trunc i64 %not242 to i1, !dbg !153
  br i1 %cond243, label %then244, label %else245, !dbg !153

match.arm132:                                     ; preds = %match.arm103
  %call136 = call i64 @mk_bool(), !dbg !154
  %bool_t = alloca i64, align 8, !dbg !154
  store i64 %call136, ptr %bool_t, align 8, !dbg !154
    #dbg_declare(ptr %bool_t, !97, !DIExpression(), !155)
  %call137 = call i64 @types_equal(i64 %r.i64, i64 %call136), !dbg !154
  %not.cmp = icmp eq i64 %call137, 0, !dbg !154
  %not = zext i1 %not.cmp to i64, !dbg !154
  %cond138 = trunc i64 %not to i1, !dbg !154
  br i1 %cond138, label %then139, label %else140, !dbg !154

match.next135:                                    ; preds = %match.arm103
  %tag.val160 = call i64 @TokenKind.KwOr(), !dbg !156
  %match.cmp161 = icmp eq i64 %tag130, %tag.val160, !dbg !156
  br i1 %match.cmp161, label %match.arm159, label %match.next162, !dbg !156

then139:                                          ; preds = %match.arm132
  %self142 = load i64, ptr %self, align 8, !dbg !154
  %xm.ptr143 = inttoptr i64 %payload112 to ptr, !dbg !154
  %fget144 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr143), !dbg !154
  %call145 = call i64 @Checker.error(i64 %self142, i64 %fget144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !154
  br label %merge141, !dbg !154

else140:                                          ; preds = %match.arm132
  br label %merge141, !dbg !154

merge141:                                         ; preds = %else140, %then139
  %ifval = phi i64 [ %call145, %then139 ], [ 0, %else140 ], !dbg !154
  %call146 = call i64 @types_equal(i64 %r.i64124, i64 %call136), !dbg !154
  %not.cmp147 = icmp eq i64 %call146, 0, !dbg !154
  %not148 = zext i1 %not.cmp147 to i64, !dbg !154
  %cond149 = trunc i64 %not148 to i1, !dbg !154
  br i1 %cond149, label %then150, label %else151, !dbg !154

then150:                                          ; preds = %merge141
  %self153 = load i64, ptr %self, align 8, !dbg !154
  %xm.ptr154 = inttoptr i64 %payload112 to ptr, !dbg !154
  %fget155 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr154), !dbg !154
  %call156 = call i64 @Checker.error(i64 %self153, i64 %fget155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !154
  br label %merge152, !dbg !154

else151:                                          ; preds = %merge141
  br label %merge152, !dbg !154

merge152:                                         ; preds = %else151, %then150
  %ifval157 = phi i64 [ %call156, %then150 ], [ 0, %else151 ], !dbg !154
  %call158 = call i64 @mk_bool(), !dbg !156
  ret i64 %call158, !dbg !156

match.arm159:                                     ; preds = %match.next135
  %call163 = call i64 @mk_bool(), !dbg !157
  %bool_t164 = alloca i64, align 8, !dbg !157
  store i64 %call163, ptr %bool_t164, align 8, !dbg !157
    #dbg_declare(ptr %bool_t164, !98, !DIExpression(), !158)
  %call165 = call i64 @types_equal(i64 %r.i64, i64 %call163), !dbg !157
  %not.cmp166 = icmp eq i64 %call165, 0, !dbg !157
  %not167 = zext i1 %not.cmp166 to i64, !dbg !157
  %cond168 = trunc i64 %not167 to i1, !dbg !157
  br i1 %cond168, label %then169, label %else170, !dbg !157

match.next162:                                    ; preds = %match.next135
  %tag.val191 = call i64 @TokenKind.Eq(), !dbg !159
  %match.cmp192 = icmp eq i64 %tag130, %tag.val191, !dbg !159
  br i1 %match.cmp192, label %match.arm190, label %match.next193, !dbg !159

then169:                                          ; preds = %match.arm159
  %self172 = load i64, ptr %self, align 8, !dbg !157
  %xm.ptr173 = inttoptr i64 %payload112 to ptr, !dbg !157
  %fget174 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr173), !dbg !157
  %call175 = call i64 @Checker.error(i64 %self172, i64 %fget174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !157
  br label %merge171, !dbg !157

else170:                                          ; preds = %match.arm159
  br label %merge171, !dbg !157

merge171:                                         ; preds = %else170, %then169
  %ifval176 = phi i64 [ %call175, %then169 ], [ 0, %else170 ], !dbg !157
  %call177 = call i64 @types_equal(i64 %r.i64124, i64 %call163), !dbg !157
  %not.cmp178 = icmp eq i64 %call177, 0, !dbg !157
  %not179 = zext i1 %not.cmp178 to i64, !dbg !157
  %cond180 = trunc i64 %not179 to i1, !dbg !157
  br i1 %cond180, label %then181, label %else182, !dbg !157

then181:                                          ; preds = %merge171
  %self184 = load i64, ptr %self, align 8, !dbg !157
  %xm.ptr185 = inttoptr i64 %payload112 to ptr, !dbg !157
  %fget186 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr185), !dbg !157
  %call187 = call i64 @Checker.error(i64 %self184, i64 %fget186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !157
  br label %merge183, !dbg !157

else182:                                          ; preds = %merge171
  br label %merge183, !dbg !157

merge183:                                         ; preds = %else182, %then181
  %ifval188 = phi i64 [ %call187, %then181 ], [ 0, %else182 ], !dbg !157
  %call189 = call i64 @mk_bool(), !dbg !159
  ret i64 %call189, !dbg !159

match.arm190:                                     ; preds = %match.next162
  %self194 = load i64, ptr %self, align 8, !dbg !159
  %xm.ptr195 = inttoptr i64 %payload112 to ptr, !dbg !159
  %fget196 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr195), !dbg !159
  %call197 = call i64 @Checker.check_secret_forbidden_ops(i64 %self194, i64 %fget196, i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !159
  %self198 = load i64, ptr %self, align 8, !dbg !159
  %xm.ptr199 = inttoptr i64 %payload112 to ptr, !dbg !159
  %fget200 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr199), !dbg !159
  %call201 = call i64 @Checker.check_secret_forbidden_ops(i64 %self198, i64 %fget200, i64 %r.i64124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !159
  %call202 = call i64 @mk_bool(), !dbg !160
  ret i64 %call202, !dbg !160

match.next193:                                    ; preds = %match.next162
  %tag.val204 = call i64 @TokenKind.NotEq(), !dbg !160
  %match.cmp205 = icmp eq i64 %tag130, %tag.val204, !dbg !160
  br i1 %match.cmp205, label %match.arm203, label %match.next206, !dbg !160

match.arm203:                                     ; preds = %match.next193
  %self207 = load i64, ptr %self, align 8, !dbg !160
  %xm.ptr208 = inttoptr i64 %payload112 to ptr, !dbg !160
  %fget209 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr208), !dbg !160
  %call210 = call i64 @Checker.check_secret_forbidden_ops(i64 %self207, i64 %fget209, i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !160
  %self211 = load i64, ptr %self, align 8, !dbg !160
  %xm.ptr212 = inttoptr i64 %payload112 to ptr, !dbg !160
  %fget213 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr212), !dbg !160
  %call214 = call i64 @Checker.check_secret_forbidden_ops(i64 %self211, i64 %fget213, i64 %r.i64124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !160
  %call215 = call i64 @mk_bool(), !dbg !161
  ret i64 %call215, !dbg !161

match.next206:                                    ; preds = %match.next193
  %tag.val217 = call i64 @TokenKind.Lt(), !dbg !161
  %match.cmp218 = icmp eq i64 %tag130, %tag.val217, !dbg !161
  br i1 %match.cmp218, label %match.arm216, label %match.next219, !dbg !161

match.arm216:                                     ; preds = %match.next206
  %call220 = call i64 @mk_bool(), !dbg !162
  ret i64 %call220, !dbg !162

match.next219:                                    ; preds = %match.next206
  %tag.val222 = call i64 @TokenKind.Gt(), !dbg !162
  %match.cmp223 = icmp eq i64 %tag130, %tag.val222, !dbg !162
  br i1 %match.cmp223, label %match.arm221, label %match.next224, !dbg !162

match.arm221:                                     ; preds = %match.next219
  %call225 = call i64 @mk_bool(), !dbg !163
  ret i64 %call225, !dbg !163

match.next224:                                    ; preds = %match.next219
  %tag.val227 = call i64 @TokenKind.LtEq(), !dbg !163
  %match.cmp228 = icmp eq i64 %tag130, %tag.val227, !dbg !163
  br i1 %match.cmp228, label %match.arm226, label %match.next229, !dbg !163

match.arm226:                                     ; preds = %match.next224
  %call230 = call i64 @mk_bool(), !dbg !164
  ret i64 %call230, !dbg !164

match.next229:                                    ; preds = %match.next224
  %tag.val232 = call i64 @TokenKind.GtEq(), !dbg !164
  %match.cmp233 = icmp eq i64 %tag130, %tag.val232, !dbg !164
  br i1 %match.cmp233, label %match.arm231, label %match.next234, !dbg !164

match.arm231:                                     ; preds = %match.next229
  %call235 = call i64 @mk_bool(), !dbg !153
  ret i64 %call235, !dbg !153

match.next234:                                    ; preds = %match.next229
  br label %match.arm236, !dbg !153

match.arm236:                                     ; preds = %match.next234
  %self237 = load i64, ptr %self, align 8, !dbg !153
  %call238 = call i64 @Checker.check_overflow(i64 %self237, i64 %payload112, i64 %r.i64, i64 %r.i64124), !dbg !153
  store i64 %call238, ptr %match.res129, align 8, !dbg !153
  br label %match.end131, !dbg !153

then244:                                          ; preds = %match.end131
  %self247 = load i64, ptr %self, align 8, !dbg !153
  %xm.ptr248 = inttoptr i64 %payload112 to ptr, !dbg !153
  %fget249 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr248), !dbg !153
  %call250 = call i64 @Checker.error(i64 %self247, i64 %fget249, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !153
  br label %merge246, !dbg !153

else245:                                          ; preds = %match.end131
  br label %merge246, !dbg !153

merge246:                                         ; preds = %else245, %then244
  %ifval251 = phi i64 [ %call250, %then244 ], [ 0, %else245 ], !dbg !153
  ret i64 %r.i64, !dbg !152

match.arm252:                                     ; preds = %match.next109
  %subj.ptr2259 = inttoptr i64 %v.i64 to ptr, !dbg !152
  %pay.ptr260 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2259, i32 0, i32 1, !dbg !152
  %payload261 = load i64, ptr %pay.ptr260, align 8, !dbg !152
  %self262 = load i64, ptr %self, align 8, !dbg !165
  %xm.ptr263 = inttoptr i64 %payload261 to ptr, !dbg !165
  %fget264 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr263), !dbg !165
  %a.ptr265 = inttoptr i64 %self262 to ptr, !dbg !165
  %a.ptr266 = inttoptr i64 %fget264 to ptr, !dbg !165
  %call267 = call ptr @Checker.check_expr(ptr %a.ptr265, ptr %a.ptr266), !dbg !165
  %r.i64268 = ptrtoint ptr %call267 to i64, !dbg !165
  %xt = alloca i64, align 8, !dbg !165
  store i64 %r.i64268, ptr %xt, align 8, !dbg !165
    #dbg_declare(ptr %xt, !99, !DIExpression(), !166)
  %xm.ptr269 = inttoptr i64 %payload261 to ptr, !dbg !165
  %fget270 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr269), !dbg !165
  %match.res271 = alloca i64, align 8, !dbg !165
  store i64 0, ptr %match.res271, align 8, !dbg !165
  %tag272 = and i64 %fget270, 255, !dbg !165
  %tag.val275 = call i64 @TokenKind.KwNot(), !dbg !165
  %match.cmp276 = icmp eq i64 %tag272, %tag.val275, !dbg !165
  br i1 %match.cmp276, label %match.arm274, label %match.next277, !dbg !165

match.next258:                                    ; preds = %match.next109
  %ctor.ptr307 = call ptr @Expr.Call(), !dbg !167
  %ctag.ptr308 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr307, i32 0, i32 0, !dbg !167
  %ctag.i8309 = load i8, ptr %ctag.ptr308, align 1, !dbg !167
  %ctag310 = zext i8 %ctag.i8309 to i64, !dbg !167
  %match.cmp311 = icmp eq i64 %tag, %ctag310, !dbg !167
  br i1 %match.cmp311, label %match.arm306, label %match.next312, !dbg !167

match.end273:                                     ; No predecessors!
  %match.val305 = load i64, ptr %match.res271, align 8, !dbg !167
  store i64 %match.val305, ptr %match.res, align 8, !dbg !167
  br label %match.end, !dbg !167

match.arm274:                                     ; preds = %match.arm252
  %call278 = call i64 @mk_bool(), !dbg !168
  %bool_t279 = alloca i64, align 8, !dbg !168
  store i64 %call278, ptr %bool_t279, align 8, !dbg !168
    #dbg_declare(ptr %bool_t279, !100, !DIExpression(), !169)
  %call280 = call i64 @compatible(i64 %r.i64268, i64 %call278), !dbg !168
  %not.cmp281 = icmp eq i64 %call280, 0, !dbg !168
  %not282 = zext i1 %not.cmp281 to i64, !dbg !168
  %cond283 = trunc i64 %not282 to i1, !dbg !168
  br i1 %cond283, label %then284, label %else285, !dbg !168

match.next277:                                    ; preds = %match.arm252
  %tag.val294 = call i64 @TokenKind.Minus(), !dbg !170
  %match.cmp295 = icmp eq i64 %tag272, %tag.val294, !dbg !170
  br i1 %match.cmp295, label %match.arm293, label %match.next296, !dbg !170

then284:                                          ; preds = %match.arm274
  %self287 = load i64, ptr %self, align 8, !dbg !168
  %xm.ptr288 = inttoptr i64 %payload261 to ptr, !dbg !168
  %fget289 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr288), !dbg !168
  %call290 = call i64 @Checker.error(i64 %self287, i64 %fget289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !168
  br label %merge286, !dbg !168

else285:                                          ; preds = %match.arm274
  br label %merge286, !dbg !168

merge286:                                         ; preds = %else285, %then284
  %ifval291 = phi i64 [ %call290, %then284 ], [ 0, %else285 ], !dbg !168
  %call292 = call i64 @mk_bool(), !dbg !170
  ret i64 %call292, !dbg !170

match.arm293:                                     ; preds = %match.next277
  ret i64 %r.i64268, !dbg !171

match.next296:                                    ; preds = %match.next277
  %tag.val298 = call i64 @TokenKind.Amp(), !dbg !171
  %match.cmp299 = icmp eq i64 %tag272, %tag.val298, !dbg !171
  br i1 %match.cmp299, label %match.arm297, label %match.next300, !dbg !171

match.arm297:                                     ; preds = %match.next296
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !172
  %xm.ptr301 = inttoptr i64 %payload261 to ptr, !dbg !172
  %fget302 = call i64 @UnaryExpr.__field_get_is_mut(ptr %xm.ptr301), !dbg !172
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !172
  store i64 %fget302, ptr %field, align 8, !dbg !172
  %field303 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !172
  store i64 %r.i64268, ptr %field303, align 8, !dbg !172
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !172
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i64), !dbg !172
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !172
  ret i64 %enum.i64, !dbg !172

match.next300:                                    ; preds = %match.next296
  br label %match.arm304, !dbg !172

match.arm304:                                     ; preds = %match.next300
  ret i64 %r.i64268, !dbg !167

match.arm306:                                     ; preds = %match.next258
  %subj.ptr2313 = inttoptr i64 %v.i64 to ptr, !dbg !167
  %pay.ptr314 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2313, i32 0, i32 1, !dbg !167
  %payload315 = load i64, ptr %pay.ptr314, align 8, !dbg !167
  %xm.ptr316 = inttoptr i64 %payload315 to ptr, !dbg !167
  %fget317 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr316), !dbg !167
  %match.res318 = alloca i64, align 8, !dbg !167
  store i64 0, ptr %match.res318, align 8, !dbg !167
  %is.null319 = icmp eq i64 %fget317, 0, !dbg !167
  br i1 %is.null319, label %tag.null321, label %tag.gep320, !dbg !167

match.next312:                                    ; preds = %match.next258
  %ctor.ptr524 = call ptr @Expr.Field(), !dbg !173
  %ctag.ptr525 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr524, i32 0, i32 0, !dbg !173
  %ctag.i8526 = load i8, ptr %ctag.ptr525, align 1, !dbg !173
  %ctag527 = zext i8 %ctag.i8526 to i64, !dbg !173
  %match.cmp528 = icmp eq i64 %tag, %ctag527, !dbg !173
  br i1 %match.cmp528, label %match.arm523, label %match.next529, !dbg !173

tag.gep320:                                       ; preds = %match.arm306
  %subj.ptr323 = inttoptr i64 %fget317 to ptr, !dbg !167
  %tag.ptr324 = getelementptr inbounds nuw %Expr, ptr %subj.ptr323, i32 0, i32 0, !dbg !167
  %tag.i8325 = load i8, ptr %tag.ptr324, align 1, !dbg !167
  %tag.ext326 = zext i8 %tag.i8325 to i64, !dbg !167
  br label %tag.done322, !dbg !167

tag.null321:                                      ; preds = %match.arm306
  %tag.mask327 = and i64 %fget317, 255, !dbg !167
  br label %tag.done322, !dbg !167

tag.done322:                                      ; preds = %tag.null321, %tag.gep320
  %tag328 = phi i64 [ %tag.ext326, %tag.gep320 ], [ %tag.mask327, %tag.null321 ], !dbg !167
  %ctor.ptr331 = call ptr @Expr.Field(), !dbg !167
  %ctag.ptr332 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr331, i32 0, i32 0, !dbg !167
  %ctag.i8333 = load i8, ptr %ctag.ptr332, align 1, !dbg !167
  %ctag334 = zext i8 %ctag.i8333 to i64, !dbg !167
  %match.cmp335 = icmp eq i64 %tag328, %ctag334, !dbg !167
  br i1 %match.cmp335, label %match.arm330, label %match.next336, !dbg !167

match.end329:                                     ; preds = %match.end442
  %match.val522 = load i64, ptr %match.res318, align 8, !dbg !173
  store i64 %match.val522, ptr %match.res, align 8, !dbg !173
  br label %match.end, !dbg !173

match.arm330:                                     ; preds = %tag.done322
  %subj.ptr2337 = inttoptr i64 %fget317 to ptr, !dbg !167
  %pay.ptr338 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2337, i32 0, i32 1, !dbg !167
  %payload339 = load i64, ptr %pay.ptr338, align 8, !dbg !167
  %xm.ptr340 = inttoptr i64 %payload339 to ptr, !dbg !167
  %fget341 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr340), !dbg !167
  %match.res342 = alloca i64, align 8, !dbg !167
  store i64 0, ptr %match.res342, align 8, !dbg !167
  %is.null343 = icmp eq i64 %fget341, 0, !dbg !167
  br i1 %is.null343, label %tag.null345, label %tag.gep344, !dbg !167

match.next336:                                    ; preds = %tag.done322
  %ctor.ptr425 = call ptr @Expr.Ident(), !dbg !174
  %ctag.ptr426 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr425, i32 0, i32 0, !dbg !174
  %ctag.i8427 = load i8, ptr %ctag.ptr426, align 1, !dbg !174
  %ctag428 = zext i8 %ctag.i8427 to i64, !dbg !174
  %match.cmp429 = icmp eq i64 %tag328, %ctag428, !dbg !174
  br i1 %match.cmp429, label %match.arm424, label %match.next430, !dbg !174

tag.gep344:                                       ; preds = %match.arm330
  %subj.ptr347 = inttoptr i64 %fget341 to ptr, !dbg !167
  %tag.ptr348 = getelementptr inbounds nuw %Expr, ptr %subj.ptr347, i32 0, i32 0, !dbg !167
  %tag.i8349 = load i8, ptr %tag.ptr348, align 1, !dbg !167
  %tag.ext350 = zext i8 %tag.i8349 to i64, !dbg !167
  br label %tag.done346, !dbg !167

tag.null345:                                      ; preds = %match.arm330
  %tag.mask351 = and i64 %fget341, 255, !dbg !167
  br label %tag.done346, !dbg !167

tag.done346:                                      ; preds = %tag.null345, %tag.gep344
  %tag352 = phi i64 [ %tag.ext350, %tag.gep344 ], [ %tag.mask351, %tag.null345 ], !dbg !167
  %ctor.ptr355 = call ptr @Expr.Ident(), !dbg !167
  %ctag.ptr356 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr355, i32 0, i32 0, !dbg !167
  %ctag.i8357 = load i8, ptr %ctag.ptr356, align 1, !dbg !167
  %ctag358 = zext i8 %ctag.i8357 to i64, !dbg !167
  %match.cmp359 = icmp eq i64 %tag352, %ctag358, !dbg !167
  br i1 %match.cmp359, label %match.arm354, label %match.next360, !dbg !167

match.end353:                                     ; preds = %match.arm421, %match.end372
  %match.val422 = load i64, ptr %match.res342, align 8, !dbg !175
  %call423 = call i64 @mk_void(), !dbg !174
  ret i64 %call423, !dbg !174

match.arm354:                                     ; preds = %tag.done346
  %subj.ptr2361 = inttoptr i64 %fget341 to ptr, !dbg !167
  %pay.ptr362 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2361, i32 0, i32 1, !dbg !167
  %payload363 = load i64, ptr %pay.ptr362, align 8, !dbg !167
  %self364 = load i64, ptr %self, align 8, !dbg !176
  %xm.ptr365 = inttoptr i64 %self364 to ptr, !dbg !176
  %fget366 = call i64 @Checker.__field_get_locals(ptr %xm.ptr365), !dbg !176
  %xm.ptr367 = inttoptr i64 %payload363 to ptr, !dbg !176
  %fget368 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr367), !dbg !176
  %call369 = call i64 @Map.get(i64 %fget366, i64 %fget368), !dbg !176
  %recv_type = alloca i64, align 8, !dbg !176
  store i64 %call369, ptr %recv_type, align 8, !dbg !176
    #dbg_declare(ptr %recv_type, !101, !DIExpression(), !177)
  %match.res370 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res370, align 8, !dbg !176
  %tag371 = and i64 %call369, 255, !dbg !176
  %tag.val374 = call i64 @Option.Some(), !dbg !176
  %match.cmp375 = icmp eq i64 %tag371, %tag.val374, !dbg !176
  br i1 %match.cmp375, label %match.arm373, label %match.next376, !dbg !176

match.next360:                                    ; preds = %tag.done346
  br label %match.arm421, !dbg !175

match.end372:                                     ; preds = %match.end398, %match.next376, %merge382
  %match.val420 = load i64, ptr %match.res370, align 8, !dbg !175
  store i64 %match.val420, ptr %match.res342, align 8, !dbg !175
  br label %match.end353, !dbg !175

match.arm373:                                     ; preds = %match.arm354
  %payload377 = ashr i64 %call369, 8, !dbg !176
  %call378 = call i64 @is_secret_type(i64 %payload377), !dbg !176
  %cond379 = trunc i64 %call378 to i1, !dbg !176
  br i1 %cond379, label %then380, label %else381, !dbg !176

match.next376:                                    ; preds = %match.arm354
  %tag.val388 = call i64 @Option.None(), !dbg !178
  %match.cmp389 = icmp eq i64 %tag371, %tag.val388, !dbg !178
  br i1 %match.cmp389, label %match.arm387, label %match.end372, !dbg !178

then380:                                          ; preds = %match.arm373
  %self383 = load i64, ptr %self, align 8, !dbg !178
  %xm.ptr384 = inttoptr i64 %payload339 to ptr, !dbg !178
  %fget385 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr384), !dbg !178
  %call386 = call i64 @Checker.check_secret_method_call(i64 %self383, i64 %fget385, i64 %payload315, i64 %payload377), !dbg !178
  ret i64 %call386, !dbg !178

else381:                                          ; preds = %match.arm373
  br label %merge382, !dbg !178

merge382:                                         ; preds = %else381
  store i64 0, ptr %match.res370, align 8, !dbg !178
  br label %match.end372, !dbg !178

match.arm387:                                     ; preds = %match.next376
  %self390 = load i64, ptr %self, align 8, !dbg !179
  %xm.ptr391 = inttoptr i64 %self390 to ptr, !dbg !179
  %fget392 = call i64 @Checker.__field_get_types(ptr %xm.ptr391), !dbg !179
  %xm.ptr393 = inttoptr i64 %payload363 to ptr, !dbg !179
  %fget394 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr393), !dbg !179
  %call395 = call i64 @Map.get(i64 %fget392, i64 %fget394), !dbg !179
  %type_lookup = alloca i64, align 8, !dbg !179
  store i64 %call395, ptr %type_lookup, align 8, !dbg !179
    #dbg_declare(ptr %type_lookup, !102, !DIExpression(), !180)
  %match.res396 = alloca i64, align 8, !dbg !179
  store i64 0, ptr %match.res396, align 8, !dbg !179
  %tag397 = and i64 %call395, 255, !dbg !179
  %tag.val400 = call i64 @Option.Some(), !dbg !179
  %match.cmp401 = icmp eq i64 %tag397, %tag.val400, !dbg !179
  br i1 %match.cmp401, label %match.arm399, label %match.next402, !dbg !179

match.end398:                                     ; preds = %match.arm416, %match.next402, %merge411
  %match.val419 = load i64, ptr %match.res396, align 8, !dbg !175
  store i64 %match.val419, ptr %match.res370, align 8, !dbg !175
  br label %match.end372, !dbg !175

match.arm399:                                     ; preds = %match.arm387
  %payload403 = ashr i64 %call395, 8, !dbg !179
  %self404 = load i64, ptr %self, align 8, !dbg !179
  %xm.ptr405 = inttoptr i64 %payload363 to ptr, !dbg !179
  %fget406 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr405), !dbg !179
  %call407 = call i64 @Checker.is_secret_type_name(i64 %self404, i64 %fget406), !dbg !179
  %cond408 = trunc i64 %call407 to i1, !dbg !179
  br i1 %cond408, label %then409, label %else410, !dbg !179

match.next402:                                    ; preds = %match.arm387
  %tag.val417 = call i64 @Option.None(), !dbg !175
  %match.cmp418 = icmp eq i64 %tag397, %tag.val417, !dbg !175
  br i1 %match.cmp418, label %match.arm416, label %match.end398, !dbg !175

then409:                                          ; preds = %match.arm399
  %self412 = load i64, ptr %self, align 8, !dbg !175
  %xm.ptr413 = inttoptr i64 %payload339 to ptr, !dbg !175
  %fget414 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr413), !dbg !175
  %call415 = call i64 @Checker.check_secret_method_call(i64 %self412, i64 %fget414, i64 %payload315, i64 %payload403), !dbg !175
  ret i64 %call415, !dbg !175

else410:                                          ; preds = %match.arm399
  br label %merge411, !dbg !175

merge411:                                         ; preds = %else410
  store i64 0, ptr %match.res396, align 8, !dbg !175
  br label %match.end398, !dbg !175

match.arm416:                                     ; preds = %match.next402
  br label %match.end398, !dbg !175

match.arm421:                                     ; preds = %match.next360
  br label %match.end353, !dbg !175

match.arm424:                                     ; preds = %match.next336
  %subj.ptr2431 = inttoptr i64 %fget317 to ptr, !dbg !174
  %pay.ptr432 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2431, i32 0, i32 1, !dbg !174
  %payload433 = load i64, ptr %pay.ptr432, align 8, !dbg !174
  %self434 = load i64, ptr %self, align 8, !dbg !181
  %xm.ptr435 = inttoptr i64 %self434 to ptr, !dbg !181
  %fget436 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr435), !dbg !181
  %xm.ptr437 = inttoptr i64 %payload433 to ptr, !dbg !181
  %fget438 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr437), !dbg !181
  %call439 = call i64 @Map.get(i64 %fget436, i64 %fget438), !dbg !181
  %found = alloca i64, align 8, !dbg !181
  store i64 %call439, ptr %found, align 8, !dbg !181
    #dbg_declare(ptr %found, !103, !DIExpression(), !182)
  %match.res440 = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res440, align 8, !dbg !181
  %tag441 = and i64 %call439, 255, !dbg !181
  %tag.val444 = call i64 @Option.Some(), !dbg !181
  %match.cmp445 = icmp eq i64 %tag441, %tag.val444, !dbg !181
  br i1 %match.cmp445, label %match.arm443, label %match.next446, !dbg !181

match.next430:                                    ; preds = %match.next336
  br label %match.arm520, !dbg !183

match.end442:                                     ; preds = %match.next446
  %match.val519 = load i64, ptr %match.res440, align 8, !dbg !183
  store i64 %match.val519, ptr %match.res318, align 8, !dbg !183
  br label %match.end329, !dbg !183

match.arm443:                                     ; preds = %match.arm424
  %payload447 = ashr i64 %call439, 8, !dbg !181
  %call448 = call i64 @CallExpr.__field_get_type_args(i64 %payload315), !dbg !184
  %ta_list = alloca i64, align 8, !dbg !184
  store i64 %call448, ptr %ta_list, align 8, !dbg !184
    #dbg_declare(ptr %ta_list, !104, !DIExpression(), !185)
  %call449 = call i64 @List.len(i64 %call448), !dbg !186
  %ta_count = alloca i64, align 8, !dbg !186
  store i64 %call449, ptr %ta_count, align 8, !dbg !186
    #dbg_declare(ptr %ta_count, !105, !DIExpression(), !187)
  %tai = alloca i64, align 8, !dbg !188
  store i64 0, ptr %tai, align 8, !dbg !188
    #dbg_declare(ptr %tai, !106, !DIExpression(), !189)
  br label %while.cond, !dbg !190

match.next446:                                    ; preds = %match.arm424
  %tag.val516 = call i64 @Option.None(), !dbg !191
  %match.cmp517 = icmp eq i64 %tag441, %tag.val516, !dbg !191
  br i1 %match.cmp517, label %match.arm515, label %match.end442, !dbg !191

while.cond:                                       ; preds = %merge460, %match.arm443
  %tai450 = load i64, ptr %tai, align 8, !dbg !190
  %lt451 = icmp slt i64 %tai450, %call449, !dbg !190
  %lt.i64 = zext i1 %lt451 to i64, !dbg !190
  %cond452 = trunc i64 %lt.i64 to i1, !dbg !190
  br i1 %cond452, label %while.body, label %while.end, !dbg !190

while.body:                                       ; preds = %while.cond
  %tai453 = load i64, ptr %tai, align 8, !dbg !192
  %idx = call i64 @List.__index(i64 %call448, i64 %tai453), !dbg !192
  %ta = alloca i64, align 8, !dbg !192
  store i64 %idx, ptr %ta, align 8, !dbg !192
    #dbg_declare(ptr %ta, !107, !DIExpression(), !193)
  %self454 = load i64, ptr %self, align 8, !dbg !194
  %call455 = call i64 @Checker.resolve_type_arg_name(i64 %self454, i64 %idx), !dbg !194
  %concrete = alloca i64, align 8, !dbg !194
  store i64 %call455, ptr %concrete, align 8, !dbg !194
    #dbg_declare(ptr %concrete, !108, !DIExpression(), !195)
  %streq456 = call i64 @str_eq(i64 %call455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !194
  %strne.cmp = icmp eq i64 %streq456, 0, !dbg !194
  %strne = zext i1 %strne.cmp to i64, !dbg !194
  %cond457 = trunc i64 %strne to i1, !dbg !194
  br i1 %cond457, label %then458, label %else459, !dbg !194

while.end:                                        ; preds = %while.cond
  %call470 = call i64 @FuncTypeInfo.__field_get_effects(i64 %payload447), !dbg !196
  %callee_effects = alloca i64, align 8, !dbg !196
  store i64 %call470, ptr %callee_effects, align 8, !dbg !196
    #dbg_declare(ptr %callee_effects, !109, !DIExpression(), !197)
  %call471 = call i64 @List.len(i64 %call470), !dbg !198
  %callee_eff_count = alloca i64, align 8, !dbg !198
  store i64 %call471, ptr %callee_eff_count, align 8, !dbg !198
    #dbg_declare(ptr %callee_eff_count, !110, !DIExpression(), !199)
  %ei = alloca i64, align 8, !dbg !200
  store i64 0, ptr %ei, align 8, !dbg !200
    #dbg_declare(ptr %ei, !111, !DIExpression(), !201)
  br label %while.cond472, !dbg !202

then458:                                          ; preds = %while.body
  %self461 = load i64, ptr %self, align 8, !dbg !194
  %xm.ptr462 = inttoptr i64 %payload433 to ptr, !dbg !194
  %fget463 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr462), !dbg !194
  %tai464 = load i64, ptr %tai, align 8, !dbg !194
  %xm.ptr465 = inttoptr i64 %payload315 to ptr, !dbg !194
  %fget466 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr465), !dbg !194
  %call467 = call i64 @Checker.check_call_bounds(i64 %self461, i64 %fget463, i64 %tai464, i64 %call455, i64 %fget466), !dbg !194
  br label %merge460, !dbg !194

else459:                                          ; preds = %while.body
  br label %merge460, !dbg !194

merge460:                                         ; preds = %else459, %then458
  %ifval468 = phi i64 [ %call467, %then458 ], [ 0, %else459 ], !dbg !194
  %tai469 = load i64, ptr %tai, align 8, !dbg !203
  %add = add i64 %tai469, 1, !dbg !203
  store i64 %add, ptr %tai, align 8, !dbg !203
  br label %while.cond, !dbg !203

while.cond472:                                    ; preds = %merge486, %while.end
  %ei475 = load i64, ptr %ei, align 8, !dbg !202
  %lt476 = icmp slt i64 %ei475, %call471, !dbg !202
  %lt.i64477 = zext i1 %lt476 to i64, !dbg !202
  %cond478 = trunc i64 %lt.i64477 to i1, !dbg !202
  br i1 %cond478, label %while.body473, label %while.end474, !dbg !202

while.body473:                                    ; preds = %while.cond472
  %ei479 = load i64, ptr %ei, align 8, !dbg !204
  %idx480 = call i64 @List.__index(i64 %call470, i64 %ei479), !dbg !204
  %eff = alloca i64, align 8, !dbg !204
  store i64 %idx480, ptr %eff, align 8, !dbg !204
    #dbg_declare(ptr %eff, !112, !DIExpression(), !205)
  %self481 = load i64, ptr %self, align 8, !dbg !204
  %call482 = call i64 @Checker.current_fn_has_effect(i64 %self481, i64 %idx480), !dbg !204
  %eq = icmp eq i64 %call482, 0, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %cond483 = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %cond483, label %then484, label %else485, !dbg !204

while.end474:                                     ; preds = %while.cond472
  %self499 = load i64, ptr %self, align 8, !dbg !206
  %xm.ptr500 = inttoptr i64 %payload433 to ptr, !dbg !206
  %fget501 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr500), !dbg !206
  %call502 = call i64 @Checker.is_deprecated(i64 %self499, i64 %fget501), !dbg !206
  %cond503 = trunc i64 %call502 to i1, !dbg !206
  br i1 %cond503, label %then504, label %else505, !dbg !206

then484:                                          ; preds = %while.body473
  %self487 = load i64, ptr %self, align 8, !dbg !204
  %xm.ptr488 = inttoptr i64 %payload315 to ptr, !dbg !204
  %fget489 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr488), !dbg !204
  %xm.ptr490 = inttoptr i64 %payload433 to ptr, !dbg !204
  %fget491 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr490), !dbg !204
  %a.ptr492 = inttoptr i64 %self487 to ptr, !dbg !204
  %a.ptr493 = inttoptr i64 %fget489 to ptr, !dbg !204
  %a.ptr494 = inttoptr i64 %fget491 to ptr, !dbg !204
  %a.ptr495 = inttoptr i64 %idx480 to ptr, !dbg !204
  call void @Checker.emit_effect_error(ptr %a.ptr492, ptr %a.ptr493, ptr %a.ptr494, ptr %a.ptr495), !dbg !204
  br label %merge486, !dbg !204

else485:                                          ; preds = %while.body473
  br label %merge486, !dbg !204

merge486:                                         ; preds = %else485, %then484
  %ifval496 = phi i64 [ 0, %then484 ], [ 0, %else485 ], !dbg !204
  %ei497 = load i64, ptr %ei, align 8, !dbg !206
  %add498 = add i64 %ei497, 1, !dbg !206
  store i64 %add498, ptr %ei, align 8, !dbg !206
  br label %while.cond472, !dbg !206

then504:                                          ; preds = %while.end474
  %self507 = load i64, ptr %self, align 8, !dbg !206
  %xm.ptr508 = inttoptr i64 %payload315 to ptr, !dbg !206
  %fget509 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr508), !dbg !206
  %field510 = call i64 @IdentExpr.__field_get_name(i64 %payload433), !dbg !206
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %field510), !dbg !206
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !206
  %concat511 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !206
  %concat.i64512 = ptrtoint ptr %concat511 to i64, !dbg !206
  %call513 = call i64 @Checker.warning(i64 %self507, i64 %fget509, i64 %concat.i64512), !dbg !206
  br label %merge506, !dbg !206

else505:                                          ; preds = %while.end474
  br label %merge506, !dbg !206

merge506:                                         ; preds = %else505, %then504
  %ifval514 = phi i64 [ %call513, %then504 ], [ 0, %else505 ], !dbg !206
  ret i64 %payload447, !dbg !191

match.arm515:                                     ; preds = %match.next446
  %call518 = call i64 @mk_void(), !dbg !183
  ret i64 %call518, !dbg !183

match.arm520:                                     ; preds = %match.next430
  %call521 = call i64 @mk_void(), !dbg !173
  ret i64 %call521, !dbg !173

match.arm523:                                     ; preds = %match.next312
  %subj.ptr2530 = inttoptr i64 %v.i64 to ptr, !dbg !173
  %pay.ptr531 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2530, i32 0, i32 1, !dbg !173
  %payload532 = load i64, ptr %pay.ptr531, align 8, !dbg !173
  %self533 = load i64, ptr %self, align 8, !dbg !207
  %xm.ptr534 = inttoptr i64 %payload532 to ptr, !dbg !207
  %fget535 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr534), !dbg !207
  %a.ptr536 = inttoptr i64 %self533 to ptr, !dbg !207
  %a.ptr537 = inttoptr i64 %fget535 to ptr, !dbg !207
  %call538 = call ptr @Checker.check_expr(ptr %a.ptr536, ptr %a.ptr537), !dbg !207
  %r.i64539 = ptrtoint ptr %call538 to i64, !dbg !207
  %xt540 = alloca i64, align 8, !dbg !207
  store i64 %r.i64539, ptr %xt540, align 8, !dbg !207
    #dbg_declare(ptr %xt540, !113, !DIExpression(), !208)
  %call541 = call i64 @mk_void(), !dbg !209
  ret i64 %call541, !dbg !209

match.next529:                                    ; preds = %match.next312
  %ctor.ptr543 = call ptr @Expr.Index(), !dbg !209
  %ctag.ptr544 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr543, i32 0, i32 0, !dbg !209
  %ctag.i8545 = load i8, ptr %ctag.ptr544, align 1, !dbg !209
  %ctag546 = zext i8 %ctag.i8545 to i64, !dbg !209
  %match.cmp547 = icmp eq i64 %tag, %ctag546, !dbg !209
  br i1 %match.cmp547, label %match.arm542, label %match.next548, !dbg !209

match.arm542:                                     ; preds = %match.next529
  %subj.ptr2549 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr550 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2549, i32 0, i32 1, !dbg !209
  %payload551 = load i64, ptr %pay.ptr550, align 8, !dbg !209
  %self552 = load i64, ptr %self, align 8, !dbg !210
  %xm.ptr553 = inttoptr i64 %payload551 to ptr, !dbg !210
  %fget554 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr553), !dbg !210
  %a.ptr555 = inttoptr i64 %self552 to ptr, !dbg !210
  %a.ptr556 = inttoptr i64 %fget554 to ptr, !dbg !210
  %call557 = call ptr @Checker.check_expr(ptr %a.ptr555, ptr %a.ptr556), !dbg !210
  %r.i64558 = ptrtoint ptr %call557 to i64, !dbg !210
  %base_type = alloca i64, align 8, !dbg !210
  store i64 %r.i64558, ptr %base_type, align 8, !dbg !210
    #dbg_declare(ptr %base_type, !114, !DIExpression(), !211)
  %self559 = load i64, ptr %self, align 8, !dbg !212
  %xm.ptr560 = inttoptr i64 %payload551 to ptr, !dbg !212
  %fget561 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr560), !dbg !212
  %a.ptr562 = inttoptr i64 %self559 to ptr, !dbg !212
  %a.ptr563 = inttoptr i64 %fget561 to ptr, !dbg !212
  %call564 = call ptr @Checker.check_expr(ptr %a.ptr562, ptr %a.ptr563), !dbg !212
  %r.i64565 = ptrtoint ptr %call564 to i64, !dbg !212
  %index_type = alloca i64, align 8, !dbg !212
  store i64 %r.i64565, ptr %index_type, align 8, !dbg !212
    #dbg_declare(ptr %index_type, !115, !DIExpression(), !213)
  %self566 = load i64, ptr %self, align 8, !dbg !212
  %call567 = call i64 @Checker.check_index_bounds(i64 %self566, i64 %payload551, i64 %r.i64558, i64 %r.i64565), !dbg !212
  %self568 = load i64, ptr %self, align 8, !dbg !214
  %call569 = call i64 @Checker.element_type(i64 %self568, i64 %r.i64558), !dbg !214
  ret i64 %call569, !dbg !214

match.next548:                                    ; preds = %match.next529
  %ctor.ptr571 = call ptr @Expr.Slice(), !dbg !214
  %ctag.ptr572 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr571, i32 0, i32 0, !dbg !214
  %ctag.i8573 = load i8, ptr %ctag.ptr572, align 1, !dbg !214
  %ctag574 = zext i8 %ctag.i8573 to i64, !dbg !214
  %match.cmp575 = icmp eq i64 %tag, %ctag574, !dbg !214
  br i1 %match.cmp575, label %match.arm570, label %match.next576, !dbg !214

match.arm570:                                     ; preds = %match.next548
  %subj.ptr2577 = inttoptr i64 %v.i64 to ptr, !dbg !214
  %pay.ptr578 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2577, i32 0, i32 1, !dbg !214
  %payload579 = load i64, ptr %pay.ptr578, align 8, !dbg !214
  %self580 = load i64, ptr %self, align 8, !dbg !215
  %xm.ptr581 = inttoptr i64 %payload579 to ptr, !dbg !215
  %fget582 = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr581), !dbg !215
  %a.ptr583 = inttoptr i64 %self580 to ptr, !dbg !215
  %a.ptr584 = inttoptr i64 %fget582 to ptr, !dbg !215
  %call585 = call ptr @Checker.check_expr(ptr %a.ptr583, ptr %a.ptr584), !dbg !215
  %r.i64586 = ptrtoint ptr %call585 to i64, !dbg !215
  %base_type587 = alloca i64, align 8, !dbg !215
  store i64 %r.i64586, ptr %base_type587, align 8, !dbg !215
    #dbg_declare(ptr %base_type587, !116, !DIExpression(), !216)
  %low_type = alloca i64, align 8, !dbg !217
  %call588 = call i64 @mk_void(), !dbg !217
  store i64 %call588, ptr %low_type, align 8, !dbg !217
    #dbg_declare(ptr %low_type, !117, !DIExpression(), !218)
  %high_type = alloca i64, align 8, !dbg !219
  %call589 = call i64 @mk_void(), !dbg !219
  store i64 %call589, ptr %high_type, align 8, !dbg !219
    #dbg_declare(ptr %high_type, !118, !DIExpression(), !220)
  %xm.ptr590 = inttoptr i64 %payload579 to ptr, !dbg !219
  %fget591 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr590), !dbg !219
  %match.res592 = alloca i64, align 8, !dbg !219
  store i64 0, ptr %match.res592, align 8, !dbg !219
  %tag593 = and i64 %fget591, 255, !dbg !219
  %tag.val596 = call i64 @Option.Some(), !dbg !219
  %match.cmp597 = icmp eq i64 %tag593, %tag.val596, !dbg !219
  br i1 %match.cmp597, label %match.arm595, label %match.next598, !dbg !219

match.next576:                                    ; preds = %match.next548
  %ctor.ptr633 = call ptr @Expr.Propagate(), !dbg !221
  %ctag.ptr634 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr633, i32 0, i32 0, !dbg !221
  %ctag.i8635 = load i8, ptr %ctag.ptr634, align 1, !dbg !221
  %ctag636 = zext i8 %ctag.i8635 to i64, !dbg !221
  %match.cmp637 = icmp eq i64 %tag, %ctag636, !dbg !221
  br i1 %match.cmp637, label %match.arm632, label %match.next638, !dbg !221

match.end594:                                     ; preds = %match.arm605, %match.next598, %match.arm595
  %match.val608 = load i64, ptr %match.res592, align 8, !dbg !222
  %xm.ptr609 = inttoptr i64 %payload579 to ptr, !dbg !222
  %fget610 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr609), !dbg !222
  %match.res611 = alloca i64, align 8, !dbg !222
  store i64 0, ptr %match.res611, align 8, !dbg !222
  %tag612 = and i64 %fget610, 255, !dbg !222
  %tag.val615 = call i64 @Option.Some(), !dbg !222
  %match.cmp616 = icmp eq i64 %tag612, %tag.val615, !dbg !222
  br i1 %match.cmp616, label %match.arm614, label %match.next617, !dbg !222

match.arm595:                                     ; preds = %match.arm570
  %payload599 = ashr i64 %fget591, 8, !dbg !219
  %self600 = load i64, ptr %self, align 8, !dbg !222
  %a.ptr601 = inttoptr i64 %self600 to ptr, !dbg !222
  %a.ptr602 = inttoptr i64 %payload599 to ptr, !dbg !222
  %call603 = call ptr @Checker.check_expr(ptr %a.ptr601, ptr %a.ptr602), !dbg !222
  %r.i64604 = ptrtoint ptr %call603 to i64, !dbg !222
  store i64 %r.i64604, ptr %low_type, align 8, !dbg !222
  store i64 %r.i64604, ptr %match.res592, align 8, !dbg !222
  br label %match.end594, !dbg !222

match.next598:                                    ; preds = %match.arm570
  %tag.val606 = call i64 @Option.None(), !dbg !222
  %match.cmp607 = icmp eq i64 %tag593, %tag.val606, !dbg !222
  br i1 %match.cmp607, label %match.arm605, label %match.end594, !dbg !222

match.arm605:                                     ; preds = %match.next598
  br label %match.end594, !dbg !222

match.end613:                                     ; preds = %match.arm624, %match.next617, %match.arm614
  %match.val627 = load i64, ptr %match.res611, align 8, !dbg !223
  %self628 = load i64, ptr %self, align 8, !dbg !223
  %low_type629 = load i64, ptr %low_type, align 8, !dbg !223
  %high_type630 = load i64, ptr %high_type, align 8, !dbg !223
  %call631 = call i64 @Checker.check_slice_bounds(i64 %self628, i64 %payload579, i64 %r.i64586, i64 %low_type629, i64 %high_type630), !dbg !223
  ret i64 %r.i64586, !dbg !221

match.arm614:                                     ; preds = %match.end594
  %payload618 = ashr i64 %fget610, 8, !dbg !222
  %self619 = load i64, ptr %self, align 8, !dbg !223
  %a.ptr620 = inttoptr i64 %self619 to ptr, !dbg !223
  %a.ptr621 = inttoptr i64 %payload618 to ptr, !dbg !223
  %call622 = call ptr @Checker.check_expr(ptr %a.ptr620, ptr %a.ptr621), !dbg !223
  %r.i64623 = ptrtoint ptr %call622 to i64, !dbg !223
  store i64 %r.i64623, ptr %high_type, align 8, !dbg !223
  store i64 %r.i64623, ptr %match.res611, align 8, !dbg !223
  br label %match.end613, !dbg !223

match.next617:                                    ; preds = %match.end594
  %tag.val625 = call i64 @Option.None(), !dbg !223
  %match.cmp626 = icmp eq i64 %tag612, %tag.val625, !dbg !223
  br i1 %match.cmp626, label %match.arm624, label %match.end613, !dbg !223

match.arm624:                                     ; preds = %match.next617
  br label %match.end613, !dbg !223

match.arm632:                                     ; preds = %match.next576
  %subj.ptr2639 = inttoptr i64 %v.i64 to ptr, !dbg !221
  %pay.ptr640 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2639, i32 0, i32 1, !dbg !221
  %payload641 = load i64, ptr %pay.ptr640, align 8, !dbg !221
  %self642 = load i64, ptr %self, align 8, !dbg !221
  %xm.ptr643 = inttoptr i64 %payload641 to ptr, !dbg !221
  %fget644 = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr643), !dbg !221
  %a.ptr645 = inttoptr i64 %self642 to ptr, !dbg !221
  %a.ptr646 = inttoptr i64 %fget644 to ptr, !dbg !221
  %call647 = call ptr @Checker.check_expr(ptr %a.ptr645, ptr %a.ptr646), !dbg !221
  %r.i64648 = ptrtoint ptr %call647 to i64, !dbg !221
  %call649 = call i64 @mk_void(), !dbg !224
  ret i64 %call649, !dbg !224

match.next638:                                    ; preds = %match.next576
  %ctor.ptr651 = call ptr @Expr.Fallback(), !dbg !224
  %ctag.ptr652 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr651, i32 0, i32 0, !dbg !224
  %ctag.i8653 = load i8, ptr %ctag.ptr652, align 1, !dbg !224
  %ctag654 = zext i8 %ctag.i8653 to i64, !dbg !224
  %match.cmp655 = icmp eq i64 %tag, %ctag654, !dbg !224
  br i1 %match.cmp655, label %match.arm650, label %match.next656, !dbg !224

match.arm650:                                     ; preds = %match.next638
  %subj.ptr2657 = inttoptr i64 %v.i64 to ptr, !dbg !224
  %pay.ptr658 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2657, i32 0, i32 1, !dbg !224
  %payload659 = load i64, ptr %pay.ptr658, align 8, !dbg !224
  %self660 = load i64, ptr %self, align 8, !dbg !225
  %xm.ptr661 = inttoptr i64 %payload659 to ptr, !dbg !225
  %fget662 = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr661), !dbg !225
  %a.ptr663 = inttoptr i64 %self660 to ptr, !dbg !225
  %a.ptr664 = inttoptr i64 %fget662 to ptr, !dbg !225
  %call665 = call ptr @Checker.check_expr(ptr %a.ptr663, ptr %a.ptr664), !dbg !225
  %r.i64666 = ptrtoint ptr %call665 to i64, !dbg !225
  %left = alloca i64, align 8, !dbg !225
  store i64 %r.i64666, ptr %left, align 8, !dbg !225
    #dbg_declare(ptr %left, !119, !DIExpression(), !226)
  %self667 = load i64, ptr %self, align 8, !dbg !225
  %xm.ptr668 = inttoptr i64 %payload659 to ptr, !dbg !225
  %fget669 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr668), !dbg !225
  %a.ptr670 = inttoptr i64 %self667 to ptr, !dbg !225
  %a.ptr671 = inttoptr i64 %fget669 to ptr, !dbg !225
  %call672 = call ptr @Checker.check_expr(ptr %a.ptr670, ptr %a.ptr671), !dbg !225
  %r.i64673 = ptrtoint ptr %call672 to i64, !dbg !225
  ret i64 %r.i64666, !dbg !227

match.next656:                                    ; preds = %match.next638
  %ctor.ptr675 = call ptr @Expr.StructLiteral(), !dbg !227
  %ctag.ptr676 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr675, i32 0, i32 0, !dbg !227
  %ctag.i8677 = load i8, ptr %ctag.ptr676, align 1, !dbg !227
  %ctag678 = zext i8 %ctag.i8677 to i64, !dbg !227
  %match.cmp679 = icmp eq i64 %tag, %ctag678, !dbg !227
  br i1 %match.cmp679, label %match.arm674, label %match.next680, !dbg !227

match.arm674:                                     ; preds = %match.next656
  %subj.ptr2681 = inttoptr i64 %v.i64 to ptr, !dbg !227
  %pay.ptr682 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2681, i32 0, i32 1, !dbg !227
  %payload683 = load i64, ptr %pay.ptr682, align 8, !dbg !227
  %self684 = load i64, ptr %self, align 8, !dbg !228
  %xm.ptr685 = inttoptr i64 %self684 to ptr, !dbg !228
  %fget686 = call i64 @Checker.__field_get_types(ptr %xm.ptr685), !dbg !228
  %xm.ptr687 = inttoptr i64 %payload683 to ptr, !dbg !228
  %fget688 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr687), !dbg !228
  %call689 = call i64 @Map.get(i64 %fget686, i64 %fget688), !dbg !228
  %found690 = alloca i64, align 8, !dbg !228
  store i64 %call689, ptr %found690, align 8, !dbg !228
    #dbg_declare(ptr %found690, !120, !DIExpression(), !229)
  %match.res691 = alloca i64, align 8, !dbg !228
  store i64 0, ptr %match.res691, align 8, !dbg !228
  %tag692 = and i64 %call689, 255, !dbg !228
  %tag.val695 = call i64 @Option.Some(), !dbg !228
  %match.cmp696 = icmp eq i64 %tag692, %tag.val695, !dbg !228
  br i1 %match.cmp696, label %match.arm694, label %match.next697, !dbg !228

match.next680:                                    ; preds = %match.next656
  %ctor.ptr705 = call ptr @Expr.ArrayLiteral(), !dbg !230
  %ctag.ptr706 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr705, i32 0, i32 0, !dbg !230
  %ctag.i8707 = load i8, ptr %ctag.ptr706, align 1, !dbg !230
  %ctag708 = zext i8 %ctag.i8707 to i64, !dbg !230
  %match.cmp709 = icmp eq i64 %tag, %ctag708, !dbg !230
  br i1 %match.cmp709, label %match.arm704, label %match.next710, !dbg !230

match.end693:                                     ; preds = %match.next697
  %match.val703 = load i64, ptr %match.res691, align 8, !dbg !230
  store i64 %match.val703, ptr %match.res, align 8, !dbg !230
  br label %match.end, !dbg !230

match.arm694:                                     ; preds = %match.arm674
  %payload698 = ashr i64 %call689, 8, !dbg !228
  ret i64 %payload698, !dbg !231

match.next697:                                    ; preds = %match.arm674
  %tag.val700 = call i64 @Option.None(), !dbg !231
  %match.cmp701 = icmp eq i64 %tag692, %tag.val700, !dbg !231
  br i1 %match.cmp701, label %match.arm699, label %match.end693, !dbg !231

match.arm699:                                     ; preds = %match.next697
  %call702 = call i64 @mk_error(), !dbg !230
  ret i64 %call702, !dbg !230

match.arm704:                                     ; preds = %match.next680
  %subj.ptr2711 = inttoptr i64 %v.i64 to ptr, !dbg !230
  %pay.ptr712 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2711, i32 0, i32 1, !dbg !230
  %payload713 = load i64, ptr %pay.ptr712, align 8, !dbg !230
  %call714 = call i64 @mk_void(), !dbg !232
  ret i64 %call714, !dbg !232

match.next710:                                    ; preds = %match.next680
  %ctor.ptr716 = call ptr @Expr.If(), !dbg !232
  %ctag.ptr717 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr716, i32 0, i32 0, !dbg !232
  %ctag.i8718 = load i8, ptr %ctag.ptr717, align 1, !dbg !232
  %ctag719 = zext i8 %ctag.i8718 to i64, !dbg !232
  %match.cmp720 = icmp eq i64 %tag, %ctag719, !dbg !232
  br i1 %match.cmp720, label %match.arm715, label %match.next721, !dbg !232

match.arm715:                                     ; preds = %match.next710
  %subj.ptr2722 = inttoptr i64 %v.i64 to ptr, !dbg !232
  %pay.ptr723 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2722, i32 0, i32 1, !dbg !232
  %payload724 = load i64, ptr %pay.ptr723, align 8, !dbg !232
  %self725 = load i64, ptr %self, align 8, !dbg !233
  %xm.ptr726 = inttoptr i64 %payload724 to ptr, !dbg !233
  %fget727 = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr726), !dbg !233
  %a.ptr728 = inttoptr i64 %self725 to ptr, !dbg !233
  %a.ptr729 = inttoptr i64 %fget727 to ptr, !dbg !233
  %call730 = call ptr @Checker.check_expr(ptr %a.ptr728, ptr %a.ptr729), !dbg !233
  %r.i64731 = ptrtoint ptr %call730 to i64, !dbg !233
  %cond_type = alloca i64, align 8, !dbg !233
  store i64 %r.i64731, ptr %cond_type, align 8, !dbg !233
    #dbg_declare(ptr %cond_type, !121, !DIExpression(), !234)
  %call732 = call i64 @mk_bool(), !dbg !235
  %bool_t733 = alloca i64, align 8, !dbg !235
  store i64 %call732, ptr %bool_t733, align 8, !dbg !235
    #dbg_declare(ptr %bool_t733, !122, !DIExpression(), !236)
  %call734 = call i64 @compatible(i64 %r.i64731, i64 %call732), !dbg !235
  %not.cmp735 = icmp eq i64 %call734, 0, !dbg !235
  %not736 = zext i1 %not.cmp735 to i64, !dbg !235
  %cond737 = trunc i64 %not736 to i1, !dbg !235
  br i1 %cond737, label %then738, label %else739, !dbg !235

match.next721:                                    ; preds = %match.next710
  %ctor.ptr772 = call ptr @Expr.Match(), !dbg !237
  %ctag.ptr773 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr772, i32 0, i32 0, !dbg !237
  %ctag.i8774 = load i8, ptr %ctag.ptr773, align 1, !dbg !237
  %ctag775 = zext i8 %ctag.i8774 to i64, !dbg !237
  %match.cmp776 = icmp eq i64 %tag, %ctag775, !dbg !237
  br i1 %match.cmp776, label %match.arm771, label %match.next777, !dbg !237

then738:                                          ; preds = %match.arm715
  %self741 = load i64, ptr %self, align 8, !dbg !235
  %xm.ptr742 = inttoptr i64 %payload724 to ptr, !dbg !235
  %fget743 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr742), !dbg !235
  %call744 = call i64 @Checker.error(i64 %self741, i64 %fget743, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !235
  br label %merge740, !dbg !235

else739:                                          ; preds = %match.arm715
  br label %merge740, !dbg !235

merge740:                                         ; preds = %else739, %then738
  %ifval745 = phi i64 [ %call744, %then738 ], [ 0, %else739 ], !dbg !235
  %self746 = load i64, ptr %self, align 8, !dbg !235
  %xm.ptr747 = inttoptr i64 %payload724 to ptr, !dbg !235
  %fget748 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr747), !dbg !235
  %a.ptr749 = inttoptr i64 %self746 to ptr, !dbg !235
  %a.ptr750 = inttoptr i64 %fget748 to ptr, !dbg !235
  call void @Checker.check_expr_block(ptr %a.ptr749, ptr %a.ptr750), !dbg !235
  %xm.ptr751 = inttoptr i64 %payload724 to ptr, !dbg !235
  %fget752 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr751), !dbg !235
  %match.res753 = alloca i64, align 8, !dbg !235
  store i64 0, ptr %match.res753, align 8, !dbg !235
  %tag754 = and i64 %fget752, 255, !dbg !235
  %tag.val757 = call i64 @Option.Some(), !dbg !235
  %match.cmp758 = icmp eq i64 %tag754, %tag.val757, !dbg !235
  br i1 %match.cmp758, label %match.arm756, label %match.next759, !dbg !235

match.end755:                                     ; preds = %match.arm766, %match.next759, %match.arm756
  %match.val769 = load i64, ptr %match.res753, align 8, !dbg !235
  %call770 = call i64 @mk_void(), !dbg !237
  ret i64 %call770, !dbg !237

match.arm756:                                     ; preds = %merge740
  %payload760 = ashr i64 %fget752, 8, !dbg !235
  %self761 = load i64, ptr %self, align 8, !dbg !235
  %a.ptr762 = inttoptr i64 %self761 to ptr, !dbg !235
  %a.ptr763 = inttoptr i64 %payload760 to ptr, !dbg !235
  %call764 = call ptr @Checker.check_expr(ptr %a.ptr762, ptr %a.ptr763), !dbg !235
  %r.i64765 = ptrtoint ptr %call764 to i64, !dbg !235
  store i64 %r.i64765, ptr %match.res753, align 8, !dbg !235
  br label %match.end755, !dbg !235

match.next759:                                    ; preds = %merge740
  %tag.val767 = call i64 @Option.None(), !dbg !235
  %match.cmp768 = icmp eq i64 %tag754, %tag.val767, !dbg !235
  br i1 %match.cmp768, label %match.arm766, label %match.end755, !dbg !235

match.arm766:                                     ; preds = %match.next759
  br label %match.end755, !dbg !235

match.arm771:                                     ; preds = %match.next721
  %subj.ptr2778 = inttoptr i64 %v.i64 to ptr, !dbg !237
  %pay.ptr779 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2778, i32 0, i32 1, !dbg !237
  %payload780 = load i64, ptr %pay.ptr779, align 8, !dbg !237
  %self781 = load i64, ptr %self, align 8, !dbg !238
  %xm.ptr782 = inttoptr i64 %payload780 to ptr, !dbg !238
  %fget783 = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr782), !dbg !238
  %a.ptr784 = inttoptr i64 %self781 to ptr, !dbg !238
  %a.ptr785 = inttoptr i64 %fget783 to ptr, !dbg !238
  %call786 = call ptr @Checker.check_expr(ptr %a.ptr784, ptr %a.ptr785), !dbg !238
  %r.i64787 = ptrtoint ptr %call786 to i64, !dbg !238
  %subject_type = alloca i64, align 8, !dbg !238
  store i64 %r.i64787, ptr %subject_type, align 8, !dbg !238
    #dbg_declare(ptr %subject_type, !123, !DIExpression(), !239)
  %has_wildcard = alloca i64, align 8, !dbg !240
  store i64 0, ptr %has_wildcard, align 8, !dbg !240
    #dbg_declare(ptr %has_wildcard, !124, !DIExpression(), !241)
  %has_true = alloca i64, align 8, !dbg !242
  store i64 0, ptr %has_true, align 8, !dbg !242
    #dbg_declare(ptr %has_true, !125, !DIExpression(), !243)
  %has_false = alloca i64, align 8, !dbg !244
  store i64 0, ptr %has_false, align 8, !dbg !244
    #dbg_declare(ptr %has_false, !126, !DIExpression(), !245)
  %covered = alloca i64, align 8, !dbg !246
  %call788 = call i64 @List.new(), !dbg !246
  store i64 %call788, ptr %covered, align 8, !dbg !246
    #dbg_declare(ptr %covered, !127, !DIExpression(), !247)
  %xm.ptr789 = inttoptr i64 %payload780 to ptr, !dbg !248
  %fget790 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr789), !dbg !248
  %len = call i64 @List.len(i64 %fget790), !dbg !248
  %__iter_i = alloca i64, align 8, !dbg !248
  %arm = alloca i64, align 8, !dbg !248
  store i64 0, ptr %__iter_i, align 8, !dbg !248
  br label %iter.cond, !dbg !248

match.next777:                                    ; preds = %match.next721
  %ctor.ptr954 = call ptr @Expr.Block(), !dbg !249
  %ctag.ptr955 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr954, i32 0, i32 0, !dbg !249
  %ctag.i8956 = load i8, ptr %ctag.ptr955, align 1, !dbg !249
  %ctag957 = zext i8 %ctag.i8956 to i64, !dbg !249
  %match.cmp958 = icmp eq i64 %tag, %ctag957, !dbg !249
  br i1 %match.cmp958, label %match.arm953, label %match.next959, !dbg !249

iter.cond:                                        ; preds = %iter.inc, %match.arm771
  %i = load i64, ptr %__iter_i, align 8, !dbg !248
  %cmp = icmp slt i64 %i, %len, !dbg !248
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !248

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !248
  %elem = call i64 @List.__index(i64 %fget790, i64 %i.cur), !dbg !248
  store i64 %elem, ptr %arm, align 8, !dbg !248
  %arm791 = load i64, ptr %arm, align 8, !dbg !250
  %call792 = call i64 @MatchArm.__field_get_pattern(i64 %arm791), !dbg !250
  %pat = alloca i64, align 8, !dbg !250
  store i64 %call792, ptr %pat, align 8, !dbg !250
    #dbg_declare(ptr %pat, !128, !DIExpression(), !251)
  %has_binding = alloca i64, align 8, !dbg !252
  store i64 0, ptr %has_binding, align 8, !dbg !252
    #dbg_declare(ptr %has_binding, !129, !DIExpression(), !253)
  %match.res793 = alloca i64, align 8, !dbg !252
  store i64 0, ptr %match.res793, align 8, !dbg !252
  %is.null794 = icmp eq i64 %call792, 0, !dbg !252
  br i1 %is.null794, label %tag.null796, label %tag.gep795, !dbg !252

iter.inc:                                         ; preds = %merge924
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !254
  %i.next = add i64 %i.inc, 1, !dbg !254
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !254
  br label %iter.cond, !dbg !254

iter.end:                                         ; preds = %iter.cond
  %has_wildcard933 = load i64, ptr %has_wildcard, align 8, !dbg !254
  %eq934 = icmp eq i64 %has_wildcard933, 0, !dbg !254
  %eq.i64935 = zext i1 %eq934 to i64, !dbg !254
  %cond936 = trunc i64 %eq.i64935 to i1, !dbg !254
  br i1 %cond936, label %then937, label %else938, !dbg !254

tag.gep795:                                       ; preds = %iter.body
  %subj.ptr798 = inttoptr i64 %call792 to ptr, !dbg !252
  %tag.ptr799 = getelementptr inbounds nuw %Expr, ptr %subj.ptr798, i32 0, i32 0, !dbg !252
  %tag.i8800 = load i8, ptr %tag.ptr799, align 1, !dbg !252
  %tag.ext801 = zext i8 %tag.i8800 to i64, !dbg !252
  br label %tag.done797, !dbg !252

tag.null796:                                      ; preds = %iter.body
  %tag.mask802 = and i64 %call792, 255, !dbg !252
  br label %tag.done797, !dbg !252

tag.done797:                                      ; preds = %tag.null796, %tag.gep795
  %tag803 = phi i64 [ %tag.ext801, %tag.gep795 ], [ %tag.mask802, %tag.null796 ], !dbg !252
  %ctor.ptr806 = call ptr @Expr.Ident(), !dbg !252
  %ctag.ptr807 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr806, i32 0, i32 0, !dbg !252
  %ctag.i8808 = load i8, ptr %ctag.ptr807, align 1, !dbg !252
  %ctag809 = zext i8 %ctag.i8808 to i64, !dbg !252
  %match.cmp810 = icmp eq i64 %tag803, %ctag809, !dbg !252
  br i1 %match.cmp810, label %match.arm805, label %match.next811, !dbg !252

match.end804:                                     ; preds = %match.arm916, %match.end885, %match.arm848, %merge846, %merge821
  %match.val917 = load i64, ptr %match.res793, align 8, !dbg !255
  %has_binding918 = load i64, ptr %has_binding, align 8, !dbg !255
  %eq919 = icmp eq i64 %has_binding918, 0, !dbg !255
  %eq.i64920 = zext i1 %eq919 to i64, !dbg !255
  %cond921 = trunc i64 %eq.i64920 to i1, !dbg !255
  br i1 %cond921, label %then922, label %else923, !dbg !255

match.arm805:                                     ; preds = %tag.done797
  %subj.ptr2812 = inttoptr i64 %call792 to ptr, !dbg !252
  %pay.ptr813 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2812, i32 0, i32 1, !dbg !252
  %payload814 = load i64, ptr %pay.ptr813, align 8, !dbg !252
  %xm.ptr815 = inttoptr i64 %payload814 to ptr, !dbg !252
  %fget816 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr815), !dbg !252
  %call817 = call i64 @str_eq(i64 %fget816, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !252
  %cond818 = trunc i64 %call817 to i1, !dbg !252
  br i1 %cond818, label %then819, label %else820, !dbg !252

match.next811:                                    ; preds = %tag.done797
  %ctor.ptr824 = call ptr @Expr.BoolLit(), !dbg !256
  %ctag.ptr825 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr824, i32 0, i32 0, !dbg !256
  %ctag.i8826 = load i8, ptr %ctag.ptr825, align 1, !dbg !256
  %ctag827 = zext i8 %ctag.i8826 to i64, !dbg !256
  %match.cmp828 = icmp eq i64 %tag803, %ctag827, !dbg !256
  br i1 %match.cmp828, label %match.arm823, label %match.next829, !dbg !256

then819:                                          ; preds = %match.arm805
  store i64 1, ptr %has_wildcard, align 8, !dbg !256
  br label %merge821, !dbg !256

else820:                                          ; preds = %match.arm805
  br label %merge821, !dbg !256

merge821:                                         ; preds = %else820, %then819
  %ifval822 = phi i64 [ 1, %then819 ], [ 0, %else820 ], !dbg !256
  store i64 %ifval822, ptr %match.res793, align 8, !dbg !256
  br label %match.end804, !dbg !256

match.arm823:                                     ; preds = %match.next811
  %subj.ptr2830 = inttoptr i64 %call792 to ptr, !dbg !256
  %pay.ptr831 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2830, i32 0, i32 1, !dbg !256
  %payload832 = load i64, ptr %pay.ptr831, align 8, !dbg !256
  %call833 = call i64 @BoolLitExpr.__field_get_value(i64 %payload832), !dbg !257
  %bval = alloca i64, align 8, !dbg !257
  store i64 %call833, ptr %bval, align 8, !dbg !257
    #dbg_declare(ptr %bval, !130, !DIExpression(), !258)
  %eq834 = icmp eq i64 %call833, 1, !dbg !257
  %eq.i64835 = zext i1 %eq834 to i64, !dbg !257
  %cond836 = trunc i64 %eq.i64835 to i1, !dbg !257
  br i1 %cond836, label %then837, label %else838, !dbg !257

match.next829:                                    ; preds = %match.next811
  %ctor.ptr849 = call ptr @Expr.Field(), !dbg !259
  %ctag.ptr850 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr849, i32 0, i32 0, !dbg !259
  %ctag.i8851 = load i8, ptr %ctag.ptr850, align 1, !dbg !259
  %ctag852 = zext i8 %ctag.i8851 to i64, !dbg !259
  %match.cmp853 = icmp eq i64 %tag803, %ctag852, !dbg !259
  br i1 %match.cmp853, label %match.arm848, label %match.next854, !dbg !259

then837:                                          ; preds = %match.arm823
  store i64 1, ptr %has_true, align 8, !dbg !260
  br label %merge839, !dbg !260

else838:                                          ; preds = %match.arm823
  br label %merge839, !dbg !260

merge839:                                         ; preds = %else838, %then837
  %ifval840 = phi i64 [ 1, %then837 ], [ 0, %else838 ], !dbg !260
  %eq841 = icmp eq i64 %call833, 0, !dbg !260
  %eq.i64842 = zext i1 %eq841 to i64, !dbg !260
  %cond843 = trunc i64 %eq.i64842 to i1, !dbg !260
  br i1 %cond843, label %then844, label %else845, !dbg !260

then844:                                          ; preds = %merge839
  store i64 1, ptr %has_false, align 8, !dbg !259
  br label %merge846, !dbg !259

else845:                                          ; preds = %merge839
  br label %merge846, !dbg !259

merge846:                                         ; preds = %else845, %then844
  %ifval847 = phi i64 [ 1, %then844 ], [ 0, %else845 ], !dbg !259
  store i64 %ifval847, ptr %match.res793, align 8, !dbg !259
  br label %match.end804, !dbg !259

match.arm848:                                     ; preds = %match.next829
  %subj.ptr2855 = inttoptr i64 %call792 to ptr, !dbg !259
  %pay.ptr856 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2855, i32 0, i32 1, !dbg !259
  %payload857 = load i64, ptr %pay.ptr856, align 8, !dbg !259
  %covered858 = load i64, ptr %covered, align 8, !dbg !259
  %xm.ptr859 = inttoptr i64 %payload857 to ptr, !dbg !259
  %fget860 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr859), !dbg !259
  %call861 = call i64 @List.push(i64 %covered858, i64 %fget860), !dbg !259
  store i64 %call861, ptr %match.res793, align 8, !dbg !259
  br label %match.end804, !dbg !259

match.next854:                                    ; preds = %match.next829
  %ctor.ptr863 = call ptr @Expr.Call(), !dbg !259
  %ctag.ptr864 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr863, i32 0, i32 0, !dbg !259
  %ctag.i8865 = load i8, ptr %ctag.ptr864, align 1, !dbg !259
  %ctag866 = zext i8 %ctag.i8865 to i64, !dbg !259
  %match.cmp867 = icmp eq i64 %tag803, %ctag866, !dbg !259
  br i1 %match.cmp867, label %match.arm862, label %match.next868, !dbg !259

match.arm862:                                     ; preds = %match.next854
  %subj.ptr2869 = inttoptr i64 %call792 to ptr, !dbg !259
  %pay.ptr870 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2869, i32 0, i32 1, !dbg !259
  %payload871 = load i64, ptr %pay.ptr870, align 8, !dbg !259
  store i64 1, ptr %has_binding, align 8, !dbg !255
  %xm.ptr872 = inttoptr i64 %payload871 to ptr, !dbg !255
  %fget873 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr872), !dbg !255
  %match.res874 = alloca i64, align 8, !dbg !255
  store i64 0, ptr %match.res874, align 8, !dbg !255
  %is.null875 = icmp eq i64 %fget873, 0, !dbg !255
  br i1 %is.null875, label %tag.null877, label %tag.gep876, !dbg !255

match.next868:                                    ; preds = %match.next854
  br label %match.arm916, !dbg !255

tag.gep876:                                       ; preds = %match.arm862
  %subj.ptr879 = inttoptr i64 %fget873 to ptr, !dbg !255
  %tag.ptr880 = getelementptr inbounds nuw %Expr, ptr %subj.ptr879, i32 0, i32 0, !dbg !255
  %tag.i8881 = load i8, ptr %tag.ptr880, align 1, !dbg !255
  %tag.ext882 = zext i8 %tag.i8881 to i64, !dbg !255
  br label %tag.done878, !dbg !255

tag.null877:                                      ; preds = %match.arm862
  %tag.mask883 = and i64 %fget873, 255, !dbg !255
  br label %tag.done878, !dbg !255

tag.done878:                                      ; preds = %tag.null877, %tag.gep876
  %tag884 = phi i64 [ %tag.ext882, %tag.gep876 ], [ %tag.mask883, %tag.null877 ], !dbg !255
  %ctor.ptr887 = call ptr @Expr.Field(), !dbg !255
  %ctag.ptr888 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr887, i32 0, i32 0, !dbg !255
  %ctag.i8889 = load i8, ptr %ctag.ptr888, align 1, !dbg !255
  %ctag890 = zext i8 %ctag.i8889 to i64, !dbg !255
  %match.cmp891 = icmp eq i64 %tag884, %ctag890, !dbg !255
  br i1 %match.cmp891, label %match.arm886, label %match.next892, !dbg !255

match.end885:                                     ; preds = %match.arm914, %match.arm900, %match.arm886
  %match.val915 = load i64, ptr %match.res874, align 8, !dbg !255
  store i64 %match.val915, ptr %match.res793, align 8, !dbg !255
  br label %match.end804, !dbg !255

match.arm886:                                     ; preds = %tag.done878
  %subj.ptr2893 = inttoptr i64 %fget873 to ptr, !dbg !255
  %pay.ptr894 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2893, i32 0, i32 1, !dbg !255
  %payload895 = load i64, ptr %pay.ptr894, align 8, !dbg !255
  %covered896 = load i64, ptr %covered, align 8, !dbg !255
  %xm.ptr897 = inttoptr i64 %payload895 to ptr, !dbg !255
  %fget898 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr897), !dbg !255
  %call899 = call i64 @List.push(i64 %covered896, i64 %fget898), !dbg !255
  store i64 %call899, ptr %match.res874, align 8, !dbg !255
  br label %match.end885, !dbg !255

match.next892:                                    ; preds = %tag.done878
  %ctor.ptr901 = call ptr @Expr.Ident(), !dbg !255
  %ctag.ptr902 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr901, i32 0, i32 0, !dbg !255
  %ctag.i8903 = load i8, ptr %ctag.ptr902, align 1, !dbg !255
  %ctag904 = zext i8 %ctag.i8903 to i64, !dbg !255
  %match.cmp905 = icmp eq i64 %tag884, %ctag904, !dbg !255
  br i1 %match.cmp905, label %match.arm900, label %match.next906, !dbg !255

match.arm900:                                     ; preds = %match.next892
  %subj.ptr2907 = inttoptr i64 %fget873 to ptr, !dbg !255
  %pay.ptr908 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2907, i32 0, i32 1, !dbg !255
  %payload909 = load i64, ptr %pay.ptr908, align 8, !dbg !255
  %covered910 = load i64, ptr %covered, align 8, !dbg !255
  %xm.ptr911 = inttoptr i64 %payload909 to ptr, !dbg !255
  %fget912 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr911), !dbg !255
  %call913 = call i64 @List.push(i64 %covered910, i64 %fget912), !dbg !255
  store i64 %call913, ptr %match.res874, align 8, !dbg !255
  br label %match.end885, !dbg !255

match.next906:                                    ; preds = %match.next892
  br label %match.arm914, !dbg !255

match.arm914:                                     ; preds = %match.next906
  br label %match.end885, !dbg !255

match.arm916:                                     ; preds = %match.next868
  br label %match.end804, !dbg !255

then922:                                          ; preds = %match.end804
  %arm925 = load i64, ptr %arm, align 8, !dbg !254
  %call926 = call i64 @MatchArm.__field_get_body(i64 %arm925), !dbg !254
  %body = alloca i64, align 8, !dbg !254
  store i64 %call926, ptr %body, align 8, !dbg !254
    #dbg_declare(ptr %body, !131, !DIExpression(), !261)
  %self927 = load i64, ptr %self, align 8, !dbg !254
  %a.ptr928 = inttoptr i64 %self927 to ptr, !dbg !254
  %a.ptr929 = inttoptr i64 %call926 to ptr, !dbg !254
  %call930 = call ptr @Checker.check_expr(ptr %a.ptr928, ptr %a.ptr929), !dbg !254
  %r.i64931 = ptrtoint ptr %call930 to i64, !dbg !254
  br label %merge924, !dbg !254

else923:                                          ; preds = %match.end804
  br label %merge924, !dbg !254

merge924:                                         ; preds = %else923, %then922
  %ifval932 = phi i64 [ %r.i64931, %then922 ], [ 0, %else923 ], !dbg !254
  br label %iter.inc, !dbg !254

then937:                                          ; preds = %iter.end
  %self940 = load i64, ptr %self, align 8, !dbg !254
  %xm.ptr941 = inttoptr i64 %payload780 to ptr, !dbg !254
  %fget942 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr941), !dbg !254
  %has_true943 = load i64, ptr %has_true, align 8, !dbg !254
  %has_false944 = load i64, ptr %has_false, align 8, !dbg !254
  %covered945 = load i64, ptr %covered, align 8, !dbg !254
  %a.ptr946 = inttoptr i64 %self940 to ptr, !dbg !254
  %a.ptr947 = inttoptr i64 %fget942 to ptr, !dbg !254
  %a.ptr948 = inttoptr i64 %r.i64787 to ptr, !dbg !254
  %a.i1 = trunc i64 %has_true943 to i1, !dbg !254
  %a.i1949 = trunc i64 %has_false944 to i1, !dbg !254
  %a.ptr950 = inttoptr i64 %covered945 to ptr, !dbg !254
  call void @Checker.check_exhaustive_coverage(ptr %a.ptr946, ptr %a.ptr947, ptr %a.ptr948, i1 %a.i1, i1 %a.i1949, ptr %a.ptr950), !dbg !254
  br label %merge939, !dbg !254

else938:                                          ; preds = %iter.end
  br label %merge939, !dbg !254

merge939:                                         ; preds = %else938, %then937
  %ifval951 = phi i64 [ 0, %then937 ], [ 0, %else938 ], !dbg !254
  %call952 = call i64 @mk_void(), !dbg !249
  ret i64 %call952, !dbg !249

match.arm953:                                     ; preds = %match.next777
  %subj.ptr2960 = inttoptr i64 %v.i64 to ptr, !dbg !249
  %pay.ptr961 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2960, i32 0, i32 1, !dbg !249
  %payload962 = load i64, ptr %pay.ptr961, align 8, !dbg !249
  %self963 = load i64, ptr %self, align 8, !dbg !249
  %a.ptr964 = inttoptr i64 %self963 to ptr, !dbg !249
  %a.ptr965 = inttoptr i64 %payload962 to ptr, !dbg !249
  call void @Checker.check_expr_block(ptr %a.ptr964, ptr %a.ptr965), !dbg !249
  %call966 = call i64 @mk_void(), !dbg !262
  ret i64 %call966, !dbg !262

match.next959:                                    ; preds = %match.next777
  %ctor.ptr968 = call ptr @Expr.Range(), !dbg !262
  %ctag.ptr969 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr968, i32 0, i32 0, !dbg !262
  %ctag.i8970 = load i8, ptr %ctag.ptr969, align 1, !dbg !262
  %ctag971 = zext i8 %ctag.i8970 to i64, !dbg !262
  %match.cmp972 = icmp eq i64 %tag, %ctag971, !dbg !262
  br i1 %match.cmp972, label %match.arm967, label %match.next973, !dbg !262

match.arm967:                                     ; preds = %match.next959
  %subj.ptr2974 = inttoptr i64 %v.i64 to ptr, !dbg !262
  %pay.ptr975 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2974, i32 0, i32 1, !dbg !262
  %payload976 = load i64, ptr %pay.ptr975, align 8, !dbg !262
  %self977 = load i64, ptr %self, align 8, !dbg !262
  %xm.ptr978 = inttoptr i64 %payload976 to ptr, !dbg !262
  %fget979 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr978), !dbg !262
  %a.ptr980 = inttoptr i64 %self977 to ptr, !dbg !262
  %a.ptr981 = inttoptr i64 %fget979 to ptr, !dbg !262
  %call982 = call ptr @Checker.check_expr(ptr %a.ptr980, ptr %a.ptr981), !dbg !262
  %r.i64983 = ptrtoint ptr %call982 to i64, !dbg !262
  %self984 = load i64, ptr %self, align 8, !dbg !262
  %xm.ptr985 = inttoptr i64 %payload976 to ptr, !dbg !262
  %fget986 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr985), !dbg !262
  %a.ptr987 = inttoptr i64 %self984 to ptr, !dbg !262
  %a.ptr988 = inttoptr i64 %fget986 to ptr, !dbg !262
  %call989 = call ptr @Checker.check_expr(ptr %a.ptr987, ptr %a.ptr988), !dbg !262
  %r.i64990 = ptrtoint ptr %call989 to i64, !dbg !262
  %call991 = call i64 @mk_void(), !dbg !263
  ret i64 %call991, !dbg !263

match.next973:                                    ; preds = %match.next959
  %ctor.ptr993 = call ptr @Expr.Closure(), !dbg !263
  %ctag.ptr994 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr993, i32 0, i32 0, !dbg !263
  %ctag.i8995 = load i8, ptr %ctag.ptr994, align 1, !dbg !263
  %ctag996 = zext i8 %ctag.i8995 to i64, !dbg !263
  %match.cmp997 = icmp eq i64 %tag, %ctag996, !dbg !263
  br i1 %match.cmp997, label %match.arm992, label %match.next998, !dbg !263

match.arm992:                                     ; preds = %match.next973
  %subj.ptr2999 = inttoptr i64 %v.i64 to ptr, !dbg !263
  %pay.ptr1000 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2999, i32 0, i32 1, !dbg !263
  %payload1001 = load i64, ptr %pay.ptr1000, align 8, !dbg !263
  %call1002 = call i64 @mk_void(), !dbg !264
  ret i64 %call1002, !dbg !264

match.next998:                                    ; preds = %match.next973
  %ctor.ptr1004 = call ptr @Expr.Spread(), !dbg !264
  %ctag.ptr1005 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1004, i32 0, i32 0, !dbg !264
  %ctag.i81006 = load i8, ptr %ctag.ptr1005, align 1, !dbg !264
  %ctag1007 = zext i8 %ctag.i81006 to i64, !dbg !264
  %match.cmp1008 = icmp eq i64 %tag, %ctag1007, !dbg !264
  br i1 %match.cmp1008, label %match.arm1003, label %match.end, !dbg !264

match.arm1003:                                    ; preds = %match.next998
  %subj.ptr21009 = inttoptr i64 %v.i64 to ptr, !dbg !264
  %pay.ptr1010 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21009, i32 0, i32 1, !dbg !264
  %payload1011 = load i64, ptr %pay.ptr1010, align 8, !dbg !264
  %self1012 = load i64, ptr %self, align 8, !dbg !132
  %xm.ptr1013 = inttoptr i64 %payload1011 to ptr, !dbg !132
  %fget1014 = call i64 @SpreadExpr.__field_get_x(ptr %xm.ptr1013), !dbg !132
  %a.ptr1015 = inttoptr i64 %self1012 to ptr, !dbg !132
  %a.ptr1016 = inttoptr i64 %fget1014 to ptr, !dbg !132
  %call1017 = call ptr @Checker.check_expr(ptr %a.ptr1015, ptr %a.ptr1016), !dbg !132
  %r.i641018 = ptrtoint ptr %call1017 to i64, !dbg !132
  ret i64 %r.i641018, !dbg !132
}

declare i64 @ExprStmt.__field_get_expr(i64)

define void @Checker.check_unused_result(ptr %0, ptr %1) !dbg !265 {
entry:
  %self = alloca ptr, align 8, !dbg !268
  store ptr %0, ptr %self, align 8, !dbg !268
  %e = alloca ptr, align 8, !dbg !268
  store ptr %1, ptr %e, align 8, !dbg !268
  %e1 = load ptr, ptr %e, align 8, !dbg !268
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !268
  %match.res = alloca i64, align 8, !dbg !268
  store i64 0, ptr %match.res, align 8, !dbg !268
  %is.null = icmp eq i64 %v.i64, 0, !dbg !268
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !268

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !268
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !268
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !268
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !268
  br label %tag.done, !dbg !268

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !268
  br label %tag.done, !dbg !268

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !268
  %ctor.ptr = call ptr @Expr.Call(), !dbg !268
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !268
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !268
  %ctag = zext i8 %ctag.i8 to i64, !dbg !268
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !268
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !268

match.end:                                        ; preds = %match.arm77, %match.end13
  %match.val78 = load i64, ptr %match.res, align 8, !dbg !274
  ret void, !dbg !274

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !268
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !268
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !268
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !268
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !268
  %match.res2 = alloca i64, align 8, !dbg !268
  store i64 0, ptr %match.res2, align 8, !dbg !268
  %is.null3 = icmp eq i64 %fget, 0, !dbg !268
  br i1 %is.null3, label %tag.null5, label %tag.gep4, !dbg !268

match.next:                                       ; preds = %tag.done
  br label %match.arm77, !dbg !274

tag.gep4:                                         ; preds = %match.arm
  %subj.ptr7 = inttoptr i64 %fget to ptr, !dbg !268
  %tag.ptr8 = getelementptr inbounds nuw %Expr, ptr %subj.ptr7, i32 0, i32 0, !dbg !268
  %tag.i89 = load i8, ptr %tag.ptr8, align 1, !dbg !268
  %tag.ext10 = zext i8 %tag.i89 to i64, !dbg !268
  br label %tag.done6, !dbg !268

tag.null5:                                        ; preds = %match.arm
  %tag.mask11 = and i64 %fget, 255, !dbg !268
  br label %tag.done6, !dbg !268

tag.done6:                                        ; preds = %tag.null5, %tag.gep4
  %tag12 = phi i64 [ %tag.ext10, %tag.gep4 ], [ %tag.mask11, %tag.null5 ], !dbg !268
  %ctor.ptr15 = call ptr @Expr.Ident(), !dbg !268
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !268
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !268
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !268
  %match.cmp19 = icmp eq i64 %tag12, %ctag18, !dbg !268
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !268

match.end13:                                      ; preds = %match.arm76, %merge57
  %match.val = load i64, ptr %match.res2, align 8, !dbg !274
  store i64 %match.val, ptr %match.res, align 8, !dbg !274
  br label %match.end, !dbg !274

match.arm14:                                      ; preds = %tag.done6
  %subj.ptr221 = inttoptr i64 %fget to ptr, !dbg !268
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !268
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !268
  %self24 = load i64, ptr %self, align 8, !dbg !275
  %xm.ptr25 = inttoptr i64 %payload23 to ptr, !dbg !275
  %fget26 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr25), !dbg !275
  %call = call i64 @Checker.get_ret_kind(i64 %self24, i64 %fget26), !dbg !275
  %kind = alloca i64, align 8, !dbg !275
  store i64 %call, ptr %kind, align 8, !dbg !275
    #dbg_declare(ptr %kind, !267, !DIExpression(), !276)
  %call27 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !275
  %cond = trunc i64 %call27 to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

match.next20:                                     ; preds = %tag.done6
  br label %match.arm76, !dbg !274

then:                                             ; preds = %match.arm14
  ret void, !dbg !277

else:                                             ; preds = %match.arm14
  br label %merge, !dbg !277

merge:                                            ; preds = %else
  %call28 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !277
  %cond29 = trunc i64 %call28 to i1, !dbg !277
  br i1 %cond29, label %then30, label %else31, !dbg !277

then30:                                           ; preds = %merge
  %self33 = load i64, ptr %self, align 8, !dbg !277
  %xm.ptr34 = inttoptr i64 %payload to ptr, !dbg !277
  %fget35 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr34), !dbg !277
  %field = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !277
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %field), !dbg !277
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !277
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !277
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !277
  %call38 = call i64 @Checker.error(i64 %self33, i64 %fget35, i64 %concat.i6437), !dbg !277
  ret void, !dbg !278

else31:                                           ; preds = %merge
  br label %merge32, !dbg !278

merge32:                                          ; preds = %else31
  %call39 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !278
  %cond40 = trunc i64 %call39 to i1, !dbg !278
  br i1 %cond40, label %then41, label %else42, !dbg !278

then41:                                           ; preds = %merge32
  %self44 = load i64, ptr %self, align 8, !dbg !278
  %xm.ptr45 = inttoptr i64 %payload to ptr, !dbg !278
  %fget46 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr45), !dbg !278
  %field47 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !278
  %concat48 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %field47), !dbg !278
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !278
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !278
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !278
  %call52 = call i64 @Checker.error(i64 %self44, i64 %fget46, i64 %concat.i6451), !dbg !278
  ret void, !dbg !279

else42:                                           ; preds = %merge32
  br label %merge43, !dbg !279

merge43:                                          ; preds = %else42
  %call53 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !279
  %cond54 = trunc i64 %call53 to i1, !dbg !279
  br i1 %cond54, label %then55, label %else56, !dbg !279

then55:                                           ; preds = %merge43
  %self58 = load i64, ptr %self, align 8, !dbg !279
  %xm.ptr59 = inttoptr i64 %payload to ptr, !dbg !279
  %fget60 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr59), !dbg !279
  %field61 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !279
  %concat62 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %field61), !dbg !279
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !279
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !279
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !279
  %call66 = call i64 @Checker.error(i64 %self58, i64 %fget60, i64 %concat.i6465), !dbg !279
  ret void, !dbg !274

else56:                                           ; preds = %merge43
  br label %merge57, !dbg !274

merge57:                                          ; preds = %else56
  %self67 = load i64, ptr %self, align 8, !dbg !274
  %xm.ptr68 = inttoptr i64 %payload to ptr, !dbg !274
  %fget69 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr68), !dbg !274
  %field70 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !274
  %concat71 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %field70), !dbg !274
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !274
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !274
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !274
  %call75 = call i64 @Checker.warning(i64 %self67, i64 %fget69, i64 %concat.i6474), !dbg !274
  store i64 %call75, ptr %match.res2, align 8, !dbg !274
  br label %match.end13, !dbg !274

match.arm76:                                      ; preds = %match.next20
  br label %match.end13, !dbg !274

match.arm77:                                      ; preds = %match.next
  br label %match.end, !dbg !274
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

declare i64 @Checker.__field_get_in_loop(i64)

declare i64 @Checker.__field_set_in_loop(i64, i64)

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @mk_i64()

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @mk_bool()

declare i64 @ForStmt.__field_get_pos(i64)

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @Stmt.Break()

declare i64 @BreakStmt.__field_get_pos(i64)

declare i64 @Stmt.Continue()

declare i64 @ContinueStmt.__field_get_pos(i64)

declare i64 @Stmt.Defer()

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @Stmt.Errdefer()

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

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @is_secret_type(i64)

declare i64 @Checker.check_secret_method_call(i64, i64, i64, i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @Checker.is_secret_type_name(i64, i64)

declare i64 @CallExpr.__field_get_type_args(i64)

declare i64 @Checker.resolve_type_arg_name(i64, i64)

declare i64 @Checker.check_call_bounds(i64, i64, i64, i64, i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare i64 @FuncTypeInfo.__field_get_effects(i64)

declare i64 @Checker.current_fn_has_effect(i64, i64)

define void @Checker.emit_effect_error(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !280 {
entry:
  %self = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %self, align 8, !dbg !132
  %pos = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %pos, align 8, !dbg !132
  %callee = alloca ptr, align 8, !dbg !132
  store ptr %2, ptr %callee, align 8, !dbg !132
  %eff = alloca ptr, align 8, !dbg !132
  store ptr %3, ptr %eff, align 8, !dbg !132
  %self1 = load i64, ptr %self, align 8, !dbg !132
  %pos2 = load i64, ptr %pos, align 8, !dbg !132
  %callee3 = load ptr, ptr %callee, align 8, !dbg !132
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %callee3), !dbg !132
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !132
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !132
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !132
  %eff6 = load ptr, ptr %eff, align 8, !dbg !132
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %eff6), !dbg !132
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !132
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !132
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !132
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6410), !dbg !132
  ret void, !dbg !132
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

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_pos(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare i64 @Expr.Match()

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @List.new()

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @BoolLitExpr.__field_get_value(i64)

declare i64 @List.push(i64, i64)

declare i64 @MatchArm.__field_get_body(i64)

define void @Checker.check_exhaustive_coverage(ptr %0, i64 %1, ptr %2, i1 %3, i1 %4, ptr %5) !dbg !281 {
entry:
  %self = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %self, align 8, !dbg !132
  %pos = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %pos, align 8, !dbg !132
  %subject_type = alloca ptr, align 8, !dbg !132
  store ptr %2, ptr %subject_type, align 8, !dbg !132
  %has_true = alloca i64, align 8, !dbg !132
  %p.i64 = zext i1 %3 to i64, !dbg !132
  store i64 %p.i64, ptr %has_true, align 8, !dbg !132
  %has_false = alloca i64, align 8, !dbg !132
  %p.i641 = zext i1 %4 to i64, !dbg !132
  store i64 %p.i641, ptr %has_false, align 8, !dbg !132
  %covered = alloca ptr, align 8, !dbg !132
  store ptr %5, ptr %covered, align 8, !dbg !132
  %subject_type2 = load ptr, ptr %subject_type, align 8, !dbg !132
  %v.i64 = ptrtoint ptr %subject_type2 to i64, !dbg !132
  %match.res = alloca i64, align 8, !dbg !132
  store i64 0, ptr %match.res, align 8, !dbg !132
  %is.null = icmp eq i64 %v.i64, 0, !dbg !132
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !132

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !132
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !132
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !132
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !132
  br label %tag.done, !dbg !132

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !132
  br label %tag.done, !dbg !132

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !132
  %ctor.ptr = call ptr @Type.Enum(), !dbg !132
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !132
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !132
  %ctag = zext i8 %ctag.i8 to i64, !dbg !132
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !132
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !132

match.end:                                        ; preds = %match.arm83, %match.arm76, %match.arm69, %merge53, %merge22
  %match.val = load i64, ptr %match.res, align 8, !dbg !291
  ret void, !dbg !291

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !132
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !132
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !132
  %missing = alloca i64, align 8, !dbg !292
  %call = call i64 @List.new(), !dbg !292
  store i64 %call, ptr %missing, align 8, !dbg !292
    #dbg_declare(ptr %missing, !283, !DIExpression(), !293)
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !294
  %fget = call i64 @EnumTypeInfo.__field_get_variants(ptr %xm.ptr), !dbg !294
  %variants = alloca i64, align 8, !dbg !294
  store i64 %fget, ptr %variants, align 8, !dbg !294
    #dbg_declare(ptr %variants, !284, !DIExpression(), !295)
  %call3 = call i64 @List.len(i64 %fget), !dbg !296
  %vcount = alloca i64, align 8, !dbg !296
  store i64 %call3, ptr %vcount, align 8, !dbg !296
    #dbg_declare(ptr %vcount, !285, !DIExpression(), !297)
  %vi = alloca i64, align 8, !dbg !298
  store i64 0, ptr %vi, align 8, !dbg !298
    #dbg_declare(ptr %vi, !286, !DIExpression(), !299)
  br label %while.cond, !dbg !300

match.next:                                       ; preds = %tag.done
  %ctor.ptr38 = call ptr @Type.Prim(), !dbg !301
  %ctag.ptr39 = getelementptr inbounds nuw %Type, ptr %ctor.ptr38, i32 0, i32 0, !dbg !301
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !301
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !301
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !301
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !301

while.cond:                                       ; preds = %merge, %match.arm
  %vi4 = load i64, ptr %vi, align 8, !dbg !300
  %lt = icmp slt i64 %vi4, %call3, !dbg !300
  %lt.i64 = zext i1 %lt to i64, !dbg !300
  %cond = trunc i64 %lt.i64 to i1, !dbg !300
  br i1 %cond, label %while.body, label %while.end, !dbg !300

while.body:                                       ; preds = %while.cond
  %vi5 = load i64, ptr %vi, align 8, !dbg !302
  %idx = call i64 @List.__index(i64 %fget, i64 %vi5), !dbg !302
  %v = alloca i64, align 8, !dbg !302
  store i64 %idx, ptr %v, align 8, !dbg !302
    #dbg_declare(ptr %v, !287, !DIExpression(), !303)
  %call6 = call i64 @VariantInfo.__field_get_name(i64 %idx), !dbg !304
  %vname = alloca i64, align 8, !dbg !304
  store i64 %call6, ptr %vname, align 8, !dbg !304
    #dbg_declare(ptr %vname, !288, !DIExpression(), !305)
  %self7 = load i64, ptr %self, align 8, !dbg !304
  %covered8 = load i64, ptr %covered, align 8, !dbg !304
  %a.ptr = inttoptr i64 %self7 to ptr, !dbg !304
  %a.ptr9 = inttoptr i64 %covered8 to ptr, !dbg !304
  %a.ptr10 = inttoptr i64 %call6 to ptr, !dbg !304
  %call11 = call i1 @Checker.is_variant_covered(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !304
  %p.i6412 = zext i1 %call11 to i64, !dbg !304
  %eq = icmp eq i64 %p.i6412, 0, !dbg !304
  %eq.i64 = zext i1 %eq to i64, !dbg !304
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !304
  br i1 %cond13, label %then, label %else, !dbg !304

while.end:                                        ; preds = %while.cond
  %missing17 = load i64, ptr %missing, align 8, !dbg !306
  %call18 = call i64 @List.len(i64 %missing17), !dbg !306
  %gt = icmp sgt i64 %call18, 0, !dbg !306
  %gt.i64 = zext i1 %gt to i64, !dbg !306
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !306
  br i1 %cond19, label %then20, label %else21, !dbg !306

then:                                             ; preds = %while.body
  %missing14 = load i64, ptr %missing, align 8, !dbg !304
  %call15 = call i64 @List.push(i64 %missing14, i64 %call6), !dbg !304
  br label %merge, !dbg !304

else:                                             ; preds = %while.body
  br label %merge, !dbg !304

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !304
  %vi16 = load i64, ptr %vi, align 8, !dbg !306
  %add = add i64 %vi16, 1, !dbg !306
  store i64 %add, ptr %vi, align 8, !dbg !306
  br label %while.cond, !dbg !306

then20:                                           ; preds = %while.end
  %self23 = load i64, ptr %self, align 8, !dbg !301
  %missing24 = load i64, ptr %missing, align 8, !dbg !301
  %a.ptr25 = inttoptr i64 %self23 to ptr, !dbg !301
  %a.ptr26 = inttoptr i64 %missing24 to ptr, !dbg !301
  %call27 = call ptr @Checker.join_names(ptr %a.ptr25, ptr %a.ptr26), !dbg !301
  %r.i64 = ptrtoint ptr %call27 to i64, !dbg !301
  %missing_str = alloca i64, align 8, !dbg !301
  store i64 %r.i64, ptr %missing_str, align 8, !dbg !301
    #dbg_declare(ptr %missing_str, !289, !DIExpression(), !307)
  %self28 = load i64, ptr %self, align 8, !dbg !301
  %pos29 = load i64, ptr %pos, align 8, !dbg !301
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !301
  %fget31 = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr30), !dbg !301
  %a.ptr32 = inttoptr i64 %self28 to ptr, !dbg !301
  %a.ptr33 = inttoptr i64 %pos29 to ptr, !dbg !301
  %a.ptr34 = inttoptr i64 %fget31 to ptr, !dbg !301
  %a.ptr35 = inttoptr i64 %r.i64 to ptr, !dbg !301
  call void @Checker.emit_non_exhaustive_enum(ptr %a.ptr32, ptr %a.ptr33, ptr %a.ptr34, ptr %a.ptr35), !dbg !301
  br label %merge22, !dbg !301

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !301

merge22:                                          ; preds = %else21, %then20
  %ifval36 = phi i64 [ 0, %then20 ], [ 0, %else21 ], !dbg !301
  store i64 %ifval36, ptr %match.res, align 8, !dbg !301
  br label %match.end, !dbg !301

match.arm37:                                      ; preds = %match.next
  %subj.ptr244 = inttoptr i64 %v.i64 to ptr, !dbg !301
  %pay.ptr45 = getelementptr inbounds nuw %Type, ptr %subj.ptr244, i32 0, i32 1, !dbg !301
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !301
  %xm.ptr47 = inttoptr i64 %payload46 to ptr, !dbg !301
  %fget48 = call i64 @PrimType.__field_get_name(ptr %xm.ptr47), !dbg !301
  %call49 = call i64 @str_eq(i64 %fget48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !301
  %cond50 = trunc i64 %call49 to i1, !dbg !301
  br i1 %cond50, label %then51, label %else52, !dbg !301

match.next43:                                     ; preds = %match.next
  %ctor.ptr70 = call ptr @Type.Void(), !dbg !301
  %ctag.ptr71 = getelementptr inbounds nuw %Type, ptr %ctor.ptr70, i32 0, i32 0, !dbg !301
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !301
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !301
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !301
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !301

then51:                                           ; preds = %match.arm37
  %self54 = load i64, ptr %self, align 8, !dbg !301
  %pos55 = load i64, ptr %pos, align 8, !dbg !301
  %has_true56 = load i64, ptr %has_true, align 8, !dbg !301
  %has_false57 = load i64, ptr %has_false, align 8, !dbg !301
  %a.ptr58 = inttoptr i64 %self54 to ptr, !dbg !301
  %a.ptr59 = inttoptr i64 %pos55 to ptr, !dbg !301
  %a.i1 = trunc i64 %has_true56 to i1, !dbg !301
  %a.i160 = trunc i64 %has_false57 to i1, !dbg !301
  call void @Checker.check_bool_exhaustive(ptr %a.ptr58, ptr %a.ptr59, i1 %a.i1, i1 %a.i160), !dbg !301
  br label %merge53, !dbg !301

else52:                                           ; preds = %match.arm37
  %self61 = load i64, ptr %self, align 8, !dbg !301
  %pos62 = load i64, ptr %pos, align 8, !dbg !301
  %xm.ptr63 = inttoptr i64 %payload46 to ptr, !dbg !301
  %fget64 = call i64 @PrimType.__field_get_name(ptr %xm.ptr63), !dbg !301
  %a.ptr65 = inttoptr i64 %self61 to ptr, !dbg !301
  %a.ptr66 = inttoptr i64 %pos62 to ptr, !dbg !301
  %a.ptr67 = inttoptr i64 %fget64 to ptr, !dbg !301
  call void @Checker.emit_wildcard_required(ptr %a.ptr65, ptr %a.ptr66, ptr %a.ptr67), !dbg !301
  br label %merge53, !dbg !301

merge53:                                          ; preds = %else52, %then51
  %ifval68 = phi i64 [ 0, %then51 ], [ 0, %else52 ], !dbg !301
  store i64 %ifval68, ptr %match.res, align 8, !dbg !301
  br label %match.end, !dbg !301

match.arm69:                                      ; preds = %match.next43
  br label %match.end, !dbg !301

match.next75:                                     ; preds = %match.next43
  %ctor.ptr77 = call ptr @Type.Error(), !dbg !301
  %ctag.ptr78 = getelementptr inbounds nuw %Type, ptr %ctor.ptr77, i32 0, i32 0, !dbg !301
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !301
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !301
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !301
  br i1 %match.cmp81, label %match.arm76, label %match.next82, !dbg !301

match.arm76:                                      ; preds = %match.next75
  br label %match.end, !dbg !301

match.next82:                                     ; preds = %match.next75
  br label %match.arm83, !dbg !301

match.arm83:                                      ; preds = %match.next82
  %subject_type84 = load ptr, ptr %subject_type, align 8, !dbg !291
  %v.i6485 = ptrtoint ptr %subject_type84 to i64, !dbg !291
  %call86 = call i64 @type_name(i64 %v.i6485), !dbg !291
  %tname = alloca i64, align 8, !dbg !291
  store i64 %call86, ptr %tname, align 8, !dbg !291
    #dbg_declare(ptr %tname, !290, !DIExpression(), !308)
  %self87 = load i64, ptr %self, align 8, !dbg !291
  %pos88 = load i64, ptr %pos, align 8, !dbg !291
  %a.ptr89 = inttoptr i64 %self87 to ptr, !dbg !291
  %a.ptr90 = inttoptr i64 %pos88 to ptr, !dbg !291
  %a.ptr91 = inttoptr i64 %call86 to ptr, !dbg !291
  call void @Checker.emit_wildcard_required(ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91), !dbg !291
  store i64 0, ptr %match.res, align 8, !dbg !291
  br label %match.end, !dbg !291
}

declare i64 @MatchExpr.__field_get_pos(i64)

declare i64 @Expr.Block()

declare i64 @Expr.Range()

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @Expr.Closure()

declare i64 @Expr.Spread()

declare i64 @SpreadExpr.__field_get_x(i64)

declare i64 @Type.Enum()

declare i64 @EnumTypeInfo.__field_get_variants(i64)

declare i64 @VariantInfo.__field_get_name(i64)

define i1 @Checker.is_variant_covered(ptr %0, ptr %1, ptr %2) !dbg !309 {
entry:
  %self = alloca ptr, align 8, !dbg !291
  store ptr %0, ptr %self, align 8, !dbg !291
  %covered = alloca ptr, align 8, !dbg !291
  store ptr %1, ptr %covered, align 8, !dbg !291
  %name = alloca ptr, align 8, !dbg !291
  store ptr %2, ptr %name, align 8, !dbg !291
  %covered1 = load i64, ptr %covered, align 8, !dbg !314
  %call = call i64 @List.len(i64 %covered1), !dbg !314
  %count = alloca i64, align 8, !dbg !314
  store i64 %call, ptr %count, align 8, !dbg !314
    #dbg_declare(ptr %count, !311, !DIExpression(), !315)
  %i = alloca i64, align 8, !dbg !316
  store i64 0, ptr %i, align 8, !dbg !316
    #dbg_declare(ptr %i, !312, !DIExpression(), !317)
  br label %while.cond, !dbg !318

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !318
  %lt = icmp slt i64 %i2, %call, !dbg !318
  %lt.i64 = zext i1 %lt to i64, !dbg !318
  %cond = trunc i64 %lt.i64 to i1, !dbg !318
  br i1 %cond, label %while.body, label %while.end, !dbg !318

while.body:                                       ; preds = %while.cond
  %covered3 = load i64, ptr %covered, align 8, !dbg !319
  %i4 = load i64, ptr %i, align 8, !dbg !319
  %idx = call i64 @List.__index(i64 %covered3, i64 %i4), !dbg !319
  %c = alloca i64, align 8, !dbg !319
  store i64 %idx, ptr %c, align 8, !dbg !319
    #dbg_declare(ptr %c, !313, !DIExpression(), !320)
  %name5 = load ptr, ptr %name, align 8, !dbg !319
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !319
  %call6 = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !319
  %cond7 = trunc i64 %call6 to i1, !dbg !319
  br i1 %cond7, label %then, label %else, !dbg !319

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !321

then:                                             ; preds = %while.body
  ret i1 true, !dbg !322

else:                                             ; preds = %while.body
  br label %merge, !dbg !322

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !323
  %add = add i64 %i8, 1, !dbg !323
  store i64 %add, ptr %i, align 8, !dbg !323
  br label %while.cond, !dbg !323
}

define ptr @Checker.join_names(ptr %0, ptr %1) !dbg !269 {
entry:
  %self = alloca ptr, align 8, !dbg !321
  store ptr %0, ptr %self, align 8, !dbg !321
  %names = alloca ptr, align 8, !dbg !321
  store ptr %1, ptr %names, align 8, !dbg !321
  %result = alloca ptr, align 8, !dbg !324
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !324
    #dbg_declare(ptr %result, !271, !DIExpression(), !325)
  %names1 = load i64, ptr %names, align 8, !dbg !326
  %call = call i64 @List.len(i64 %names1), !dbg !326
  %count = alloca i64, align 8, !dbg !326
  store i64 %call, ptr %count, align 8, !dbg !326
    #dbg_declare(ptr %count, !272, !DIExpression(), !327)
  %i = alloca i64, align 8, !dbg !328
  store i64 0, ptr %i, align 8, !dbg !328
    #dbg_declare(ptr %i, !273, !DIExpression(), !329)
  br label %while.cond, !dbg !330

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !330
  %lt = icmp slt i64 %i2, %call, !dbg !330
  %lt.i64 = zext i1 %lt to i64, !dbg !330
  %cond = trunc i64 %lt.i64 to i1, !dbg !330
  br i1 %cond, label %while.body, label %while.end, !dbg !330

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !330
  %gt = icmp sgt i64 %i3, 0, !dbg !330
  %gt.i64 = zext i1 %gt to i64, !dbg !330
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !330
  br i1 %cond4, label %then, label %else, !dbg !330

while.end:                                        ; preds = %while.cond
  %result16 = load ptr, ptr %result, align 8, !dbg !268
  %v.i6417 = ptrtoint ptr %result16 to i64, !dbg !268
  %ret.ptr = inttoptr i64 %v.i6417 to ptr, !dbg !268
  ret ptr %ret.ptr, !dbg !268

then:                                             ; preds = %while.body
  %result5 = load ptr, ptr %result, align 8, !dbg !331
  %v.i64 = ptrtoint ptr %result5 to i64, !dbg !331
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !331
  %call6 = call ptr @__vela_string_concat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !331
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !331
  store i64 %r.i64, ptr %result, align 8, !dbg !331
  br label %merge, !dbg !331

else:                                             ; preds = %while.body
  br label %merge, !dbg !331

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i64, %then ], [ 0, %else ], !dbg !331
  %result7 = load ptr, ptr %result, align 8, !dbg !332
  %v.i648 = ptrtoint ptr %result7 to i64, !dbg !332
  %names9 = load i64, ptr %names, align 8, !dbg !332
  %i10 = load i64, ptr %i, align 8, !dbg !332
  %idx = call i64 @List.__index(i64 %names9, i64 %i10), !dbg !332
  %a.ptr11 = inttoptr i64 %v.i648 to ptr, !dbg !332
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !332
  %call13 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr %a.ptr12), !dbg !332
  %r.i6414 = ptrtoint ptr %call13 to i64, !dbg !332
  store i64 %r.i6414, ptr %result, align 8, !dbg !332
  %i15 = load i64, ptr %i, align 8, !dbg !333
  %add = add i64 %i15, 1, !dbg !333
  store i64 %add, ptr %i, align 8, !dbg !333
  br label %while.cond, !dbg !333
}

define void @Checker.emit_non_exhaustive_enum(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !334 {
entry:
  %self = alloca ptr, align 8, !dbg !268
  store ptr %0, ptr %self, align 8, !dbg !268
  %pos = alloca i64, align 8, !dbg !268
  store i64 %1, ptr %pos, align 8, !dbg !268
  %enum_name = alloca ptr, align 8, !dbg !268
  store ptr %2, ptr %enum_name, align 8, !dbg !268
  %missing = alloca ptr, align 8, !dbg !268
  store ptr %3, ptr %missing, align 8, !dbg !268
  %self1 = load i64, ptr %self, align 8, !dbg !268
  %pos2 = load i64, ptr %pos, align 8, !dbg !268
  %enum_name3 = load ptr, ptr %enum_name, align 8, !dbg !268
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %enum_name3), !dbg !268
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !268
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !268
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !268
  %missing6 = load ptr, ptr %missing, align 8, !dbg !268
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %missing6), !dbg !268
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !268
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i648), !dbg !268
  ret void, !dbg !268
}

declare i64 @EnumTypeInfo.__field_get_name(i64)

declare i64 @Type.Prim()

declare i64 @PrimType.__field_get_name(i64)

define void @Checker.check_bool_exhaustive(ptr %0, i64 %1, i1 %2, i1 %3) !dbg !335 {
entry:
  %self = alloca ptr, align 8, !dbg !268
  store ptr %0, ptr %self, align 8, !dbg !268
  %pos = alloca i64, align 8, !dbg !268
  store i64 %1, ptr %pos, align 8, !dbg !268
  %has_true = alloca i64, align 8, !dbg !268
  %p.i64 = zext i1 %2 to i64, !dbg !268
  store i64 %p.i64, ptr %has_true, align 8, !dbg !268
  %has_false = alloca i64, align 8, !dbg !268
  %p.i641 = zext i1 %3 to i64, !dbg !268
  store i64 %p.i641, ptr %has_false, align 8, !dbg !268
  %has_true2 = load i64, ptr %has_true, align 8, !dbg !268
  %eq = icmp eq i64 %has_true2, 0, !dbg !268
  %eq.i64 = zext i1 %eq to i64, !dbg !268
  %cond = trunc i64 %eq.i64 to i1, !dbg !268
  br i1 %cond, label %then, label %else, !dbg !268

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !268
  %pos4 = load i64, ptr %pos, align 8, !dbg !268
  %call = call i64 @Checker.error(i64 %self3, i64 %pos4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !268
  br label %merge, !dbg !268

else:                                             ; preds = %entry
  br label %merge, !dbg !268

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !268
  %has_false5 = load i64, ptr %has_false, align 8, !dbg !268
  %eq6 = icmp eq i64 %has_false5, 0, !dbg !268
  %eq.i647 = zext i1 %eq6 to i64, !dbg !268
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !268
  br i1 %cond8, label %then9, label %else10, !dbg !268

then9:                                            ; preds = %merge
  %self12 = load i64, ptr %self, align 8, !dbg !268
  %pos13 = load i64, ptr %pos, align 8, !dbg !268
  %call14 = call i64 @Checker.error(i64 %self12, i64 %pos13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !268
  br label %merge11, !dbg !268

else10:                                           ; preds = %merge
  br label %merge11, !dbg !268

merge11:                                          ; preds = %else10, %then9
  %ifval15 = phi i64 [ %call14, %then9 ], [ 0, %else10 ], !dbg !268
  ret void, !dbg !268
}

define void @Checker.emit_wildcard_required(ptr %0, i64 %1, ptr %2) !dbg !336 {
entry:
  %self = alloca ptr, align 8, !dbg !268
  store ptr %0, ptr %self, align 8, !dbg !268
  %pos = alloca i64, align 8, !dbg !268
  store i64 %1, ptr %pos, align 8, !dbg !268
  %tname = alloca ptr, align 8, !dbg !268
  store ptr %2, ptr %tname, align 8, !dbg !268
  %self1 = load i64, ptr %self, align 8, !dbg !268
  %pos2 = load i64, ptr %pos, align 8, !dbg !268
  %tname3 = load ptr, ptr %tname, align 8, !dbg !268
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %tname3), !dbg !268
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !268
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !268
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !268
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i645), !dbg !268
  ret void, !dbg !268
}

declare i64 @Type.Void()

declare i64 @Type.Error()

declare i64 @type_name(i64)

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
!59 = !DILocalVariable(name: "saved_loop", scope: !49, file: !1, line: 166, type: !7)
!60 = !DILocalVariable(name: "cond_type", scope: !49, file: !1, line: 186, type: !7)
!61 = !DILocalVariable(name: "bool_t", scope: !49, file: !1, line: 187, type: !7)
!62 = !DILocation(line: 196, column: 30, scope: !49)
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
!83 = !DILocation(line: 166, column: 17, scope: !49)
!84 = !DILocation(line: 166, scope: !49)
!85 = !DILocation(line: 167, column: 30, scope: !49)
!86 = !DILocation(line: 187, column: 25, scope: !49)
!87 = !DILocation(line: 186, column: 25, scope: !49)
!88 = !DILocation(line: 186, scope: !49)
!89 = !DILocation(line: 187, scope: !49)
!90 = distinct !DISubprogram(name: "Checker.check_expr", linkageName: "Checker.check_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131}
!92 = !DILocalVariable(name: "local", scope: !90, file: !1, line: 224, type: !7)
!93 = !DILocalVariable(name: "ty", scope: !90, file: !1, line: 232, type: !7)
!94 = !DILocalVariable(name: "fi", scope: !90, file: !1, line: 240, type: !7)
!95 = !DILocalVariable(name: "lt", scope: !90, file: !1, line: 264, type: !7)
!96 = !DILocalVariable(name: "rt", scope: !90, file: !1, line: 265, type: !7)
!97 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 272, type: !7)
!98 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 282, type: !7)
!99 = !DILocalVariable(name: "xt", scope: !90, file: !1, line: 315, type: !7)
!100 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 318, type: !7)
!101 = !DILocalVariable(name: "recv_type", scope: !90, file: !1, line: 344, type: !7)
!102 = !DILocalVariable(name: "type_lookup", scope: !90, file: !1, line: 353, type: !7)
!103 = !DILocalVariable(name: "found", scope: !90, file: !1, line: 371, type: !7)
!104 = !DILocalVariable(name: "ta_list", scope: !90, file: !1, line: 375, type: !7)
!105 = !DILocalVariable(name: "ta_count", scope: !90, file: !1, line: 376, type: !7)
!106 = !DILocalVariable(name: "tai", scope: !90, file: !1, line: 377, type: !7)
!107 = !DILocalVariable(name: "ta", scope: !90, file: !1, line: 379, type: !7)
!108 = !DILocalVariable(name: "concrete", scope: !90, file: !1, line: 380, type: !7)
!109 = !DILocalVariable(name: "callee_effects", scope: !90, file: !1, line: 387, type: !7)
!110 = !DILocalVariable(name: "callee_eff_count", scope: !90, file: !1, line: 388, type: !7)
!111 = !DILocalVariable(name: "ei", scope: !90, file: !1, line: 389, type: !7)
!112 = !DILocalVariable(name: "eff", scope: !90, file: !1, line: 391, type: !7)
!113 = !DILocalVariable(name: "xt", scope: !90, file: !1, line: 414, type: !7)
!114 = !DILocalVariable(name: "base_type", scope: !90, file: !1, line: 420, type: !7)
!115 = !DILocalVariable(name: "index_type", scope: !90, file: !1, line: 421, type: !7)
!116 = !DILocalVariable(name: "base_type", scope: !90, file: !1, line: 426, type: !7)
!117 = !DILocalVariable(name: "low_type", scope: !90, file: !1, line: 427, type: !7)
!118 = !DILocalVariable(name: "high_type", scope: !90, file: !1, line: 428, type: !7)
!119 = !DILocalVariable(name: "left", scope: !90, file: !1, line: 449, type: !7)
!120 = !DILocalVariable(name: "found", scope: !90, file: !1, line: 456, type: !7)
!121 = !DILocalVariable(name: "cond_type", scope: !90, file: !1, line: 471, type: !7)
!122 = !DILocalVariable(name: "bool_t", scope: !90, file: !1, line: 472, type: !7)
!123 = !DILocalVariable(name: "subject_type", scope: !90, file: !1, line: 486, type: !7)
!124 = !DILocalVariable(name: "has_wildcard", scope: !90, file: !1, line: 489, type: !7)
!125 = !DILocalVariable(name: "has_true", scope: !90, file: !1, line: 490, type: !7)
!126 = !DILocalVariable(name: "has_false", scope: !90, file: !1, line: 491, type: !7)
!127 = !DILocalVariable(name: "covered", scope: !90, file: !1, line: 492, type: !7)
!128 = !DILocalVariable(name: "pat", scope: !90, file: !1, line: 495, type: !7)
!129 = !DILocalVariable(name: "has_binding", scope: !90, file: !1, line: 496, type: !7)
!130 = !DILocalVariable(name: "bval", scope: !90, file: !1, line: 503, type: !7)
!131 = !DILocalVariable(name: "body", scope: !90, file: !1, line: 527, type: !7)
!132 = !DILocation(line: 551, column: 17, scope: !90)
!133 = !DILocation(line: 247, column: 25, scope: !90)
!134 = !DILocation(line: 221, column: 21, scope: !90)
!135 = !DILocation(line: 224, column: 17, scope: !90)
!136 = !DILocation(line: 224, scope: !90)
!137 = !DILocation(line: 227, column: 25, scope: !90)
!138 = !DILocation(line: 232, column: 17, scope: !90)
!139 = !DILocation(line: 232, scope: !90)
!140 = !DILocation(line: 235, column: 25, scope: !90)
!141 = !DILocation(line: 240, column: 17, scope: !90)
!142 = !DILocation(line: 240, scope: !90)
!143 = !DILocation(line: 243, column: 25, scope: !90)
!144 = !DILocation(line: 252, column: 17, scope: !90)
!145 = !DILocation(line: 255, column: 17, scope: !90)
!146 = !DILocation(line: 258, column: 17, scope: !90)
!147 = !DILocation(line: 261, column: 17, scope: !90)
!148 = !DILocation(line: 264, column: 17, scope: !90)
!149 = !DILocation(line: 264, scope: !90)
!150 = !DILocation(line: 265, column: 17, scope: !90)
!151 = !DILocation(line: 265, scope: !90)
!152 = !DILocation(line: 312, column: 17, scope: !90)
!153 = !DILocation(line: 304, column: 41, scope: !90)
!154 = !DILocation(line: 272, column: 25, scope: !90)
!155 = !DILocation(line: 272, scope: !90)
!156 = !DILocation(line: 279, column: 25, scope: !90)
!157 = !DILocation(line: 282, column: 25, scope: !90)
!158 = !DILocation(line: 282, scope: !90)
!159 = !DILocation(line: 289, column: 25, scope: !90)
!160 = !DILocation(line: 294, column: 25, scope: !90)
!161 = !DILocation(line: 299, column: 25, scope: !90)
!162 = !DILocation(line: 301, column: 39, scope: !90)
!163 = !DILocation(line: 302, column: 39, scope: !90)
!164 = !DILocation(line: 303, column: 41, scope: !90)
!165 = !DILocation(line: 315, column: 17, scope: !90)
!166 = !DILocation(line: 315, scope: !90)
!167 = !DILocation(line: 331, column: 25, scope: !90)
!168 = !DILocation(line: 318, column: 25, scope: !90)
!169 = !DILocation(line: 318, scope: !90)
!170 = !DILocation(line: 322, column: 25, scope: !90)
!171 = !DILocation(line: 325, column: 25, scope: !90)
!172 = !DILocation(line: 328, column: 25, scope: !90)
!173 = !DILocation(line: 409, column: 25, scope: !90)
!174 = !DILocation(line: 368, column: 25, scope: !90)
!175 = !DILocation(line: 357, column: 53, scope: !90)
!176 = !DILocation(line: 344, column: 33, scope: !90)
!177 = !DILocation(line: 344, scope: !90)
!178 = !DILocation(line: 348, column: 45, scope: !90)
!179 = !DILocation(line: 353, column: 41, scope: !90)
!180 = !DILocation(line: 353, scope: !90)
!181 = !DILocation(line: 371, column: 25, scope: !90)
!182 = !DILocation(line: 371, scope: !90)
!183 = !DILocation(line: 404, column: 33, scope: !90)
!184 = !DILocation(line: 375, column: 33, scope: !90)
!185 = !DILocation(line: 375, scope: !90)
!186 = !DILocation(line: 376, column: 33, scope: !90)
!187 = !DILocation(line: 376, scope: !90)
!188 = !DILocation(line: 377, column: 33, scope: !90)
!189 = !DILocation(line: 377, scope: !90)
!190 = !DILocation(line: 378, column: 33, scope: !90)
!191 = !DILocation(line: 401, column: 33, scope: !90)
!192 = !DILocation(line: 379, column: 37, scope: !90)
!193 = !DILocation(line: 379, scope: !90)
!194 = !DILocation(line: 380, column: 37, scope: !90)
!195 = !DILocation(line: 380, scope: !90)
!196 = !DILocation(line: 387, column: 33, scope: !90)
!197 = !DILocation(line: 387, scope: !90)
!198 = !DILocation(line: 388, column: 33, scope: !90)
!199 = !DILocation(line: 388, scope: !90)
!200 = !DILocation(line: 389, column: 33, scope: !90)
!201 = !DILocation(line: 389, scope: !90)
!202 = !DILocation(line: 390, column: 33, scope: !90)
!203 = !DILocation(line: 384, column: 41, scope: !90)
!204 = !DILocation(line: 391, column: 37, scope: !90)
!205 = !DILocation(line: 391, scope: !90)
!206 = !DILocation(line: 395, column: 40, scope: !90)
!207 = !DILocation(line: 414, column: 17, scope: !90)
!208 = !DILocation(line: 414, scope: !90)
!209 = !DILocation(line: 417, column: 17, scope: !90)
!210 = !DILocation(line: 420, column: 17, scope: !90)
!211 = !DILocation(line: 420, scope: !90)
!212 = !DILocation(line: 421, column: 17, scope: !90)
!213 = !DILocation(line: 421, scope: !90)
!214 = !DILocation(line: 423, column: 17, scope: !90)
!215 = !DILocation(line: 426, column: 17, scope: !90)
!216 = !DILocation(line: 426, scope: !90)
!217 = !DILocation(line: 427, column: 17, scope: !90)
!218 = !DILocation(line: 427, scope: !90)
!219 = !DILocation(line: 428, column: 17, scope: !90)
!220 = !DILocation(line: 428, scope: !90)
!221 = !DILocation(line: 442, column: 17, scope: !90)
!222 = !DILocation(line: 431, column: 34, scope: !90)
!223 = !DILocation(line: 437, column: 35, scope: !90)
!224 = !DILocation(line: 446, column: 17, scope: !90)
!225 = !DILocation(line: 449, column: 17, scope: !90)
!226 = !DILocation(line: 449, scope: !90)
!227 = !DILocation(line: 451, column: 17, scope: !90)
!228 = !DILocation(line: 456, column: 17, scope: !90)
!229 = !DILocation(line: 456, scope: !90)
!230 = !DILocation(line: 462, column: 25, scope: !90)
!231 = !DILocation(line: 459, column: 25, scope: !90)
!232 = !DILocation(line: 468, column: 17, scope: !90)
!233 = !DILocation(line: 471, column: 17, scope: !90)
!234 = !DILocation(line: 471, scope: !90)
!235 = !DILocation(line: 472, column: 17, scope: !90)
!236 = !DILocation(line: 472, scope: !90)
!237 = !DILocation(line: 483, column: 17, scope: !90)
!238 = !DILocation(line: 486, column: 17, scope: !90)
!239 = !DILocation(line: 486, scope: !90)
!240 = !DILocation(line: 489, column: 17, scope: !90)
!241 = !DILocation(line: 489, scope: !90)
!242 = !DILocation(line: 490, column: 17, scope: !90)
!243 = !DILocation(line: 490, scope: !90)
!244 = !DILocation(line: 491, column: 17, scope: !90)
!245 = !DILocation(line: 491, scope: !90)
!246 = !DILocation(line: 492, column: 17, scope: !90)
!247 = !DILocation(line: 492, scope: !90)
!248 = !DILocation(line: 494, column: 17, scope: !90)
!249 = !DILocation(line: 535, column: 17, scope: !90)
!250 = !DILocation(line: 495, column: 21, scope: !90)
!251 = !DILocation(line: 495, scope: !90)
!252 = !DILocation(line: 496, column: 21, scope: !90)
!253 = !DILocation(line: 496, scope: !90)
!254 = !DILocation(line: 527, column: 25, scope: !90)
!255 = !DILocation(line: 511, column: 41, scope: !90)
!256 = !DILocation(line: 500, column: 68, scope: !90)
!257 = !DILocation(line: 503, column: 29, scope: !90)
!258 = !DILocation(line: 503, scope: !90)
!259 = !DILocation(line: 505, column: 58, scope: !90)
!260 = !DILocation(line: 504, column: 56, scope: !90)
!261 = !DILocation(line: 527, scope: !90)
!262 = !DILocation(line: 539, column: 17, scope: !90)
!263 = !DILocation(line: 544, column: 17, scope: !90)
!264 = !DILocation(line: 548, column: 17, scope: !90)
!265 = distinct !DISubprogram(name: "Checker.check_unused_result", linkageName: "Checker.check_unused_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !266)
!266 = !{!267}
!267 = !DILocalVariable(name: "kind", scope: !265, file: !1, line: 648, type: !7)
!268 = !DILocation(line: 621, column: 9, scope: !269)
!269 = distinct !DISubprogram(name: "Checker.join_names", linkageName: "Checker.join_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271, !272, !273}
!271 = !DILocalVariable(name: "result", scope: !269, file: !1, line: 611, type: !7)
!272 = !DILocalVariable(name: "count", scope: !269, file: !1, line: 612, type: !7)
!273 = !DILocalVariable(name: "i", scope: !269, file: !1, line: 613, type: !7)
!274 = !DILocation(line: 660, column: 29, scope: !265)
!275 = !DILocation(line: 648, column: 25, scope: !265)
!276 = !DILocation(line: 648, scope: !265)
!277 = !DILocation(line: 649, column: 51, scope: !265)
!278 = !DILocation(line: 652, column: 29, scope: !265)
!279 = !DILocation(line: 656, column: 29, scope: !265)
!280 = distinct !DISubprogram(name: "Checker.emit_effect_error", linkageName: "Checker.emit_effect_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!281 = distinct !DISubprogram(name: "Checker.check_exhaustive_coverage", linkageName: "Checker.check_exhaustive_coverage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284, !285, !286, !287, !288, !289, !290}
!283 = !DILocalVariable(name: "missing", scope: !281, file: !1, line: 566, type: !7)
!284 = !DILocalVariable(name: "variants", scope: !281, file: !1, line: 567, type: !7)
!285 = !DILocalVariable(name: "vcount", scope: !281, file: !1, line: 568, type: !7)
!286 = !DILocalVariable(name: "vi", scope: !281, file: !1, line: 569, type: !7)
!287 = !DILocalVariable(name: "v", scope: !281, file: !1, line: 571, type: !7)
!288 = !DILocalVariable(name: "vname", scope: !281, file: !1, line: 572, type: !7)
!289 = !DILocalVariable(name: "missing_str", scope: !281, file: !1, line: 579, type: !7)
!290 = !DILocalVariable(name: "tname", scope: !281, file: !1, line: 593, type: !7)
!291 = !DILocation(line: 593, column: 17, scope: !281)
!292 = !DILocation(line: 566, column: 17, scope: !281)
!293 = !DILocation(line: 566, scope: !281)
!294 = !DILocation(line: 567, column: 17, scope: !281)
!295 = !DILocation(line: 567, scope: !281)
!296 = !DILocation(line: 568, column: 17, scope: !281)
!297 = !DILocation(line: 568, scope: !281)
!298 = !DILocation(line: 569, column: 17, scope: !281)
!299 = !DILocation(line: 569, scope: !281)
!300 = !DILocation(line: 570, column: 17, scope: !281)
!301 = !DILocation(line: 579, column: 21, scope: !281)
!302 = !DILocation(line: 571, column: 21, scope: !281)
!303 = !DILocation(line: 571, scope: !281)
!304 = !DILocation(line: 572, column: 21, scope: !281)
!305 = !DILocation(line: 572, scope: !281)
!306 = !DILocation(line: 576, column: 24, scope: !281)
!307 = !DILocation(line: 579, scope: !281)
!308 = !DILocation(line: 593, scope: !281)
!309 = distinct !DISubprogram(name: "Checker.is_variant_covered", linkageName: "Checker.is_variant_covered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311, !312, !313}
!311 = !DILocalVariable(name: "count", scope: !309, file: !1, line: 600, type: !7)
!312 = !DILocalVariable(name: "i", scope: !309, file: !1, line: 601, type: !7)
!313 = !DILocalVariable(name: "c", scope: !309, file: !1, line: 603, type: !7)
!314 = !DILocation(line: 600, column: 9, scope: !309)
!315 = !DILocation(line: 600, scope: !309)
!316 = !DILocation(line: 601, column: 9, scope: !309)
!317 = !DILocation(line: 601, scope: !309)
!318 = !DILocation(line: 602, column: 9, scope: !309)
!319 = !DILocation(line: 603, column: 13, scope: !309)
!320 = !DILocation(line: 603, scope: !309)
!321 = !DILocation(line: 607, column: 9, scope: !309)
!322 = !DILocation(line: 604, column: 34, scope: !309)
!323 = !DILocation(line: 605, column: 15, scope: !309)
!324 = !DILocation(line: 611, column: 9, scope: !269)
!325 = !DILocation(line: 611, scope: !269)
!326 = !DILocation(line: 612, column: 9, scope: !269)
!327 = !DILocation(line: 612, scope: !269)
!328 = !DILocation(line: 613, column: 9, scope: !269)
!329 = !DILocation(line: 613, scope: !269)
!330 = !DILocation(line: 614, column: 9, scope: !269)
!331 = !DILocation(line: 616, column: 24, scope: !269)
!332 = !DILocation(line: 618, column: 20, scope: !269)
!333 = !DILocation(line: 619, column: 15, scope: !269)
!334 = distinct !DISubprogram(name: "Checker.emit_non_exhaustive_enum", linkageName: "Checker.emit_non_exhaustive_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!335 = distinct !DISubprogram(name: "Checker.check_bool_exhaustive", linkageName: "Checker.check_bool_exhaustive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!336 = distinct !DISubprogram(name: "Checker.emit_wildcard_required", linkageName: "Checker.emit_wildcard_required", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
