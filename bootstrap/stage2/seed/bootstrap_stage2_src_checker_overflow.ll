; ModuleID = 'bootstrap/stage2/src/checker/overflow.vl'
source_filename = "bootstrap/stage2/src/checker/overflow.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"arithmetic operator requires numeric operands, got \00" }>
@.vstr.1 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"arithmetic operator requires numeric operands, got \00" }>
@.vstr.2 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"wrapping operator requires integer operands, got \00" }>
@.vstr.3 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"wrapping operator requires integer operands, got \00" }>
@.vstr.4 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"saturating operator requires integer operands, got \00" }>
@.vstr.5 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"saturating operator requires integer operands, got \00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.7 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"division by zero is always undefined\00" }>
@.vstr.8 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"division by zero is always undefined\00" }>
@.vstr.9 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"shift operator requires integer operands, got \00" }>
@.vstr.10 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"shift amount must be integer, got \00" }>
@.vstr.11 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"shift amount must be non-negative\00" }>
@.vstr.12 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"shift amount \00" }>
@.vstr.13 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" exceeds bit width \00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>

define i64 @Checker.check_overflow(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %lt = alloca i64, align 8
  store i64 %2, ptr %lt, align 8
  %rt = alloca i64, align 8
  store i64 %3, ptr %rt, align 8
  %b1 = load i64, ptr %b, align 8, !dbg !8, !tbaa !9
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !8
  %op = load i64, ptr %field, align 8, !dbg !8
  %op2 = alloca i64, align 8, !dbg !8
  store i64 %op, ptr %op2, align 8, !dbg !8
    #dbg_declare(ptr %op2, !6, !DIExpression(), !13)
  %call = call i64 @is_arithmetic_op(i64 %op), !dbg !8
  %not.cmp = icmp eq i64 %call, 0, !dbg !8
  %not = zext i1 %not.cmp to i64, !dbg !8
  %cond = trunc i64 %not to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  %call3 = call i64 @is_shift_op(i64 %op), !dbg !8
  %cond4 = trunc i64 %call3 to i1, !dbg !8
  br i1 %cond4, label %then5, label %else6, !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %lt13 = load i64, ptr %lt, align 8, !dbg !14, !tbaa !9
  %call14 = call i64 @is_numeric(i64 %lt13), !dbg !14
  %not.cmp15 = icmp eq i64 %call14, 0, !dbg !14
  %not16 = zext i1 %not.cmp15 to i64, !dbg !14
  %cond17 = trunc i64 %not16 to i1, !dbg !14
  br i1 %cond17, label %then18, label %else19, !dbg !14

then5:                                            ; preds = %then
  %self8 = load i64, ptr %self, align 8, !dbg !8, !tbaa !9
  %b9 = load i64, ptr %b, align 8, !dbg !8, !tbaa !9
  %lt10 = load i64, ptr %lt, align 8, !dbg !8, !tbaa !9
  %rt11 = load i64, ptr %rt, align 8, !dbg !8, !tbaa !9
  %call12 = call i64 @Checker.check_shift_bounds(i64 %self8, i64 %b9, i64 %lt10, i64 %rt11), !dbg !8
  br label %merge7, !dbg !8

else6:                                            ; preds = %then
  br label %merge7, !dbg !8

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %call12, %then5 ], [ 0, %else6 ], !dbg !8
  ret i64 0, !dbg !14

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !14, !tbaa !9
  %b22 = load i64, ptr %b, align 8, !dbg !14, !tbaa !9
  %s.ptr23 = inttoptr i64 %b22 to ptr, !dbg !14
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !14
  %op_pos = load i64, ptr %field24, align 8, !dbg !14
  %lt25 = load i64, ptr %lt, align 8, !dbg !14, !tbaa !9
  %call26 = call i64 @type_name(i64 %lt25), !dbg !14
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call26), !dbg !14
  %call27 = call i64 @Checker.error(i64 %self21, i64 %op_pos, i64 %concat), !dbg !14
  ret i64 0, !dbg !15

else19:                                           ; preds = %merge
  br label %merge20, !dbg !15

merge20:                                          ; preds = %else19
  %rt28 = load i64, ptr %rt, align 8, !dbg !15, !tbaa !9
  %call29 = call i64 @is_numeric(i64 %rt28), !dbg !15
  %not.cmp30 = icmp eq i64 %call29, 0, !dbg !15
  %not31 = zext i1 %not.cmp30 to i64, !dbg !15
  %cond32 = trunc i64 %not31 to i1, !dbg !15
  br i1 %cond32, label %then33, label %else34, !dbg !15

then33:                                           ; preds = %merge20
  %self36 = load i64, ptr %self, align 8, !dbg !15, !tbaa !9
  %b37 = load i64, ptr %b, align 8, !dbg !15, !tbaa !9
  %s.ptr38 = inttoptr i64 %b37 to ptr, !dbg !15
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !15
  %op_pos40 = load i64, ptr %field39, align 8, !dbg !15
  %rt41 = load i64, ptr %rt, align 8, !dbg !15, !tbaa !9
  %call42 = call i64 @type_name(i64 %rt41), !dbg !15
  %concat43 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call42), !dbg !15
  %call44 = call i64 @Checker.error(i64 %self36, i64 %op_pos40, i64 %concat43), !dbg !15
  ret i64 0, !dbg !16

else34:                                           ; preds = %merge20
  br label %merge35, !dbg !16

merge35:                                          ; preds = %else34
  %call45 = call i64 @is_wrapping_op(i64 %op), !dbg !16
  %cond46 = trunc i64 %call45 to i1, !dbg !16
  br i1 %cond46, label %then47, label %else48, !dbg !16

then47:                                           ; preds = %merge35
  %lt50 = load i64, ptr %lt, align 8, !dbg !16, !tbaa !9
  %call51 = call i64 @is_integer(i64 %lt50), !dbg !16
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !16
  %not53 = zext i1 %not.cmp52 to i64, !dbg !16
  %cond54 = trunc i64 %not53 to i1, !dbg !16
  br i1 %cond54, label %then55, label %else56, !dbg !16

else48:                                           ; preds = %merge35
  br label %merge49, !dbg !17

merge49:                                          ; preds = %else48
  %call84 = call i64 @is_saturating_op(i64 %op), !dbg !17
  %cond85 = trunc i64 %call84 to i1, !dbg !17
  br i1 %cond85, label %then86, label %else87, !dbg !17

then55:                                           ; preds = %then47
  %self58 = load i64, ptr %self, align 8, !dbg !16, !tbaa !9
  %b59 = load i64, ptr %b, align 8, !dbg !16, !tbaa !9
  %s.ptr60 = inttoptr i64 %b59 to ptr, !dbg !16
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !16
  %op_pos62 = load i64, ptr %field61, align 8, !dbg !16
  %lt63 = load i64, ptr %lt, align 8, !dbg !16, !tbaa !9
  %call64 = call i64 @type_name(i64 %lt63), !dbg !16
  %concat65 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call64), !dbg !16
  %call66 = call i64 @Checker.error(i64 %self58, i64 %op_pos62, i64 %concat65), !dbg !16
  ret i64 0, !dbg !18

else56:                                           ; preds = %then47
  br label %merge57, !dbg !18

merge57:                                          ; preds = %else56
  %rt67 = load i64, ptr %rt, align 8, !dbg !18, !tbaa !9
  %call68 = call i64 @is_integer(i64 %rt67), !dbg !18
  %not.cmp69 = icmp eq i64 %call68, 0, !dbg !18
  %not70 = zext i1 %not.cmp69 to i64, !dbg !18
  %cond71 = trunc i64 %not70 to i1, !dbg !18
  br i1 %cond71, label %then72, label %else73, !dbg !18

then72:                                           ; preds = %merge57
  %self75 = load i64, ptr %self, align 8, !dbg !18, !tbaa !9
  %b76 = load i64, ptr %b, align 8, !dbg !18, !tbaa !9
  %s.ptr77 = inttoptr i64 %b76 to ptr, !dbg !18
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 2, !dbg !18
  %op_pos79 = load i64, ptr %field78, align 8, !dbg !18
  %rt80 = load i64, ptr %rt, align 8, !dbg !18, !tbaa !9
  %call81 = call i64 @type_name(i64 %rt80), !dbg !18
  %concat82 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call81), !dbg !18
  %call83 = call i64 @Checker.error(i64 %self75, i64 %op_pos79, i64 %concat82), !dbg !18
  ret i64 0, !dbg !19

else73:                                           ; preds = %merge57
  br label %merge74, !dbg !19

merge74:                                          ; preds = %else73
  ret i64 0, !dbg !17

then86:                                           ; preds = %merge49
  %lt89 = load i64, ptr %lt, align 8, !dbg !17, !tbaa !9
  %call90 = call i64 @is_integer(i64 %lt89), !dbg !17
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !17
  %not92 = zext i1 %not.cmp91 to i64, !dbg !17
  %cond93 = trunc i64 %not92 to i1, !dbg !17
  br i1 %cond93, label %then94, label %else95, !dbg !17

else87:                                           ; preds = %merge49
  br label %merge88, !dbg !20

merge88:                                          ; preds = %else87
  %call123 = call i64 @is_division_op(i64 %op), !dbg !20
  %cond124 = trunc i64 %call123 to i1, !dbg !20
  br i1 %cond124, label %then125, label %else126, !dbg !20

then94:                                           ; preds = %then86
  %self97 = load i64, ptr %self, align 8, !dbg !17, !tbaa !9
  %b98 = load i64, ptr %b, align 8, !dbg !17, !tbaa !9
  %s.ptr99 = inttoptr i64 %b98 to ptr, !dbg !17
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 2, !dbg !17
  %op_pos101 = load i64, ptr %field100, align 8, !dbg !17
  %lt102 = load i64, ptr %lt, align 8, !dbg !17, !tbaa !9
  %call103 = call i64 @type_name(i64 %lt102), !dbg !17
  %concat104 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call103), !dbg !17
  %call105 = call i64 @Checker.error(i64 %self97, i64 %op_pos101, i64 %concat104), !dbg !17
  ret i64 0, !dbg !21

else95:                                           ; preds = %then86
  br label %merge96, !dbg !21

merge96:                                          ; preds = %else95
  %rt106 = load i64, ptr %rt, align 8, !dbg !21, !tbaa !9
  %call107 = call i64 @is_integer(i64 %rt106), !dbg !21
  %not.cmp108 = icmp eq i64 %call107, 0, !dbg !21
  %not109 = zext i1 %not.cmp108 to i64, !dbg !21
  %cond110 = trunc i64 %not109 to i1, !dbg !21
  br i1 %cond110, label %then111, label %else112, !dbg !21

then111:                                          ; preds = %merge96
  %self114 = load i64, ptr %self, align 8, !dbg !21, !tbaa !9
  %b115 = load i64, ptr %b, align 8, !dbg !21, !tbaa !9
  %s.ptr116 = inttoptr i64 %b115 to ptr, !dbg !21
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 2, !dbg !21
  %op_pos118 = load i64, ptr %field117, align 8, !dbg !21
  %rt119 = load i64, ptr %rt, align 8, !dbg !21, !tbaa !9
  %call120 = call i64 @type_name(i64 %rt119), !dbg !21
  %concat121 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call120), !dbg !21
  %call122 = call i64 @Checker.error(i64 %self114, i64 %op_pos118, i64 %concat121), !dbg !21
  ret i64 0, !dbg !22

else112:                                          ; preds = %merge96
  br label %merge113, !dbg !22

merge113:                                         ; preds = %else112
  ret i64 0, !dbg !20

then125:                                          ; preds = %merge88
  %self128 = load i64, ptr %self, align 8, !dbg !20, !tbaa !9
  %b129 = load i64, ptr %b, align 8, !dbg !20, !tbaa !9
  %rt130 = load i64, ptr %rt, align 8, !dbg !20, !tbaa !9
  %call131 = call i64 @Checker.check_division_by_zero(i64 %self128, i64 %b129, i64 %rt130), !dbg !20
  ret i64 0, !dbg !23

else126:                                          ; preds = %merge88
  br label %merge127, !dbg !23

merge127:                                         ; preds = %else126
  ret i64 0, !dbg !23
}

define internal i64 @is_arithmetic_op(i64 %0) !dbg !24 {
entry:
  %op = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %op, align 8, !dbg !25
  %op1 = load i64, ptr %op, align 8, !dbg !25, !tbaa !9
  %eq = icmp eq i64 %op1, 73, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 1, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !30, !tbaa !9
  %eq3 = icmp eq i64 %op2, 74, !dbg !30
  %eq.i644 = zext i1 %eq3 to i64, !dbg !30
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !30
  br i1 %cond5, label %then6, label %else7, !dbg !30

then6:                                            ; preds = %merge
  ret i64 1, !dbg !31

else7:                                            ; preds = %merge
  br label %merge8, !dbg !31

merge8:                                           ; preds = %else7
  %op9 = load i64, ptr %op, align 8, !dbg !31, !tbaa !9
  %eq10 = icmp eq i64 %op9, 75, !dbg !31
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !31
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !31
  br i1 %cond12, label %then13, label %else14, !dbg !31

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !32

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !32

merge15:                                          ; preds = %else14
  %op16 = load i64, ptr %op, align 8, !dbg !32, !tbaa !9
  %eq17 = icmp eq i64 %op16, 76, !dbg !32
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !32
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !32
  br i1 %cond19, label %then20, label %else21, !dbg !32

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !33

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !33

merge22:                                          ; preds = %else21
  %op23 = load i64, ptr %op, align 8, !dbg !33, !tbaa !9
  %eq24 = icmp eq i64 %op23, 77, !dbg !33
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !33
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !33
  br i1 %cond26, label %then27, label %else28, !dbg !33

then27:                                           ; preds = %merge22
  ret i64 1, !dbg !34

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !34

merge29:                                          ; preds = %else28
  %op30 = load i64, ptr %op, align 8, !dbg !34, !tbaa !9
  %eq31 = icmp eq i64 %op30, 98, !dbg !34
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !34
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !34
  br i1 %cond33, label %then34, label %else35, !dbg !34

then34:                                           ; preds = %merge29
  ret i64 1, !dbg !35

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !35

merge36:                                          ; preds = %else35
  %op37 = load i64, ptr %op, align 8, !dbg !35, !tbaa !9
  %eq38 = icmp eq i64 %op37, 99, !dbg !35
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !35
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !35
  br i1 %cond40, label %then41, label %else42, !dbg !35

then41:                                           ; preds = %merge36
  ret i64 1, !dbg !36

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !36

merge43:                                          ; preds = %else42
  %op44 = load i64, ptr %op, align 8, !dbg !36, !tbaa !9
  %eq45 = icmp eq i64 %op44, 100, !dbg !36
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !36
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !36
  br i1 %cond47, label %then48, label %else49, !dbg !36

then48:                                           ; preds = %merge43
  ret i64 1, !dbg !37

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !37

merge50:                                          ; preds = %else49
  %op51 = load i64, ptr %op, align 8, !dbg !37, !tbaa !9
  %eq52 = icmp eq i64 %op51, 101, !dbg !37
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !37
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !37
  br i1 %cond54, label %then55, label %else56, !dbg !37

then55:                                           ; preds = %merge50
  ret i64 1, !dbg !38

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !38

merge57:                                          ; preds = %else56
  %op58 = load i64, ptr %op, align 8, !dbg !38, !tbaa !9
  %eq59 = icmp eq i64 %op58, 102, !dbg !38
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !38
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !38
  br i1 %cond61, label %then62, label %else63, !dbg !38

then62:                                           ; preds = %merge57
  ret i64 1, !dbg !39

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !39

merge64:                                          ; preds = %else63
  %op65 = load i64, ptr %op, align 8, !dbg !39, !tbaa !9
  %eq66 = icmp eq i64 %op65, 103, !dbg !39
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !39
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !39
  br i1 %cond68, label %then69, label %else70, !dbg !39

then69:                                           ; preds = %merge64
  ret i64 1, !dbg !40

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !40

merge71:                                          ; preds = %else70
  ret i64 0, !dbg !41
}

define internal i64 @is_shift_op(i64 %0) !dbg !42 {
entry:
  %op = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %op, align 8, !dbg !43
  %op1 = load i64, ptr %op, align 8, !dbg !43, !tbaa !9
  %eq = icmp eq i64 %op1, 82, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 1, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !45, !tbaa !9
  %eq3 = icmp eq i64 %op2, 83, !dbg !45
  %eq.i644 = zext i1 %eq3 to i64, !dbg !45
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !45
  br i1 %cond5, label %then6, label %else7, !dbg !45

then6:                                            ; preds = %merge
  ret i64 1, !dbg !46

else7:                                            ; preds = %merge
  br label %merge8, !dbg !46

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !47
}

define i64 @Checker.check_shift_bounds(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !48 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %b = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %b, align 8, !dbg !23
  %lt = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %lt, align 8, !dbg !23
  %rt = alloca i64, align 8, !dbg !23
  store i64 %3, ptr %rt, align 8, !dbg !23
  %lt1 = load i64, ptr %lt, align 8, !dbg !23, !tbaa !9
  %call = call i64 @is_integer(i64 %lt1), !dbg !23
  %not.cmp = icmp eq i64 %call, 0, !dbg !23
  %not = zext i1 %not.cmp to i64, !dbg !23
  %cond = trunc i64 %not to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !23, !tbaa !9
  %b3 = load i64, ptr %b, align 8, !dbg !23, !tbaa !9
  %s.ptr = inttoptr i64 %b3 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !23
  %op_pos = load i64, ptr %field, align 8, !dbg !23
  %lt4 = load i64, ptr %lt, align 8, !dbg !23, !tbaa !9
  %call5 = call i64 @type_name(i64 %lt4), !dbg !23
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call5), !dbg !23
  %call6 = call i64 @Checker.error(i64 %self2, i64 %op_pos, i64 %concat), !dbg !23
  ret i64 0, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %rt7 = load i64, ptr %rt, align 8, !dbg !52, !tbaa !9
  %call8 = call i64 @is_integer(i64 %rt7), !dbg !52
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !52
  %not10 = zext i1 %not.cmp9 to i64, !dbg !52
  %cond11 = trunc i64 %not10 to i1, !dbg !52
  br i1 %cond11, label %then12, label %else13, !dbg !52

then12:                                           ; preds = %merge
  %self15 = load i64, ptr %self, align 8, !dbg !52, !tbaa !9
  %b16 = load i64, ptr %b, align 8, !dbg !52, !tbaa !9
  %s.ptr17 = inttoptr i64 %b16 to ptr, !dbg !52
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !52
  %op_pos19 = load i64, ptr %field18, align 8, !dbg !52
  %rt20 = load i64, ptr %rt, align 8, !dbg !52, !tbaa !9
  %call21 = call i64 @type_name(i64 %rt20), !dbg !52
  %concat22 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call21), !dbg !52
  %call23 = call i64 @Checker.error(i64 %self15, i64 %op_pos19, i64 %concat22), !dbg !52
  ret i64 0, !dbg !53

else13:                                           ; preds = %merge
  br label %merge14, !dbg !53

merge14:                                          ; preds = %else13
  %b24 = load i64, ptr %b, align 8, !dbg !53, !tbaa !9
  %s.ptr25 = inttoptr i64 %b24 to ptr, !dbg !53
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !53
  %right = load i64, ptr %field26, align 8, !dbg !53
  %match.res = alloca i64, align 8, !dbg !53
  store i64 0, ptr %match.res, align 8, !dbg !53
  %tag = and i64 %right, 255, !dbg !53
  %match.cmp = icmp eq i64 %tag, 1, !dbg !53
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !53

match.end:                                        ; preds = %match.arm65, %merge32
  %match.val = load i64, ptr %match.res, align 8, !dbg !54
  ret i64 %match.val, !dbg !54

match.arm:                                        ; preds = %merge14
  %payload = ashr i64 %right, 8, !dbg !53
  %lt27 = load i64, ptr %lt, align 8, !dbg !55, !tbaa !9
  %call28 = call i64 @bit_width_of(i64 %lt27), !dbg !55
  %bits = alloca i64, align 8, !dbg !55
  store i64 %call28, ptr %bits, align 8, !dbg !55
    #dbg_declare(ptr %bits, !50, !DIExpression(), !56)
  %gt = icmp sgt i64 %call28, 0, !dbg !55
  %gt.i64 = zext i1 %gt to i64, !dbg !55
  %cond29 = trunc i64 %gt.i64 to i1, !dbg !55
  br i1 %cond29, label %then30, label %else31, !dbg !55

match.next:                                       ; preds = %merge14
  br label %match.arm65, !dbg !54

then30:                                           ; preds = %match.arm
  %s.ptr33 = inttoptr i64 %payload to ptr, !dbg !54
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !54
  %value = load i64, ptr %field34, align 8, !dbg !54
  %call35 = call i64 @parse_int_lit(i64 %value), !dbg !54
  %shift_val = alloca i64, align 8, !dbg !54
  store i64 %call35, ptr %shift_val, align 8, !dbg !54
    #dbg_declare(ptr %shift_val, !51, !DIExpression(), !57)
  %lt36 = icmp slt i64 %call35, 0, !dbg !54
  %lt.i64 = zext i1 %lt36 to i64, !dbg !54
  %cond37 = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond37, label %then38, label %else39, !dbg !54

else31:                                           ; preds = %match.arm
  br label %merge32, !dbg !54

merge32:                                          ; preds = %else31, %merge50
  %ifval64 = phi i64 [ %ifval63, %merge50 ], [ 0, %else31 ], !dbg !54
  store i64 %ifval64, ptr %match.res, align 8, !dbg !54
  br label %match.end, !dbg !54

then38:                                           ; preds = %then30
  %self41 = load i64, ptr %self, align 8, !dbg !54, !tbaa !9
  %b42 = load i64, ptr %b, align 8, !dbg !54, !tbaa !9
  %s.ptr43 = inttoptr i64 %b42 to ptr, !dbg !54
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !54
  %op_pos45 = load i64, ptr %field44, align 8, !dbg !54
  %call46 = call i64 @Checker.error(i64 %self41, i64 %op_pos45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !54
  br label %merge40, !dbg !54

else39:                                           ; preds = %then30
  br label %merge40, !dbg !54

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %call46, %then38 ], [ 0, %else39 ], !dbg !54
  %ge = icmp sge i64 %call35, %call28, !dbg !54
  %ge.i64 = zext i1 %ge to i64, !dbg !54
  %cond47 = trunc i64 %ge.i64 to i1, !dbg !54
  br i1 %cond47, label %then48, label %else49, !dbg !54

then48:                                           ; preds = %merge40
  %self51 = load i64, ptr %self, align 8, !dbg !54, !tbaa !9
  %b52 = load i64, ptr %b, align 8, !dbg !54, !tbaa !9
  %s.ptr53 = inttoptr i64 %b52 to ptr, !dbg !54
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !54
  %op_pos55 = load i64, ptr %field54, align 8, !dbg !54
  %s.ptr56 = inttoptr i64 %payload to ptr, !dbg !54
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !54
  %value58 = load i64, ptr %field57, align 8, !dbg !54
  %concat59 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %value58), !dbg !54
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !54
  %istr = call i64 @__vela_i64_to_string(i64 %call28), !dbg !54
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 %istr), !dbg !54
  %call62 = call i64 @Checker.error(i64 %self51, i64 %op_pos55, i64 %concat61), !dbg !54
  br label %merge50, !dbg !54

else49:                                           ; preds = %merge40
  br label %merge50, !dbg !54

merge50:                                          ; preds = %else49, %then48
  %ifval63 = phi i64 [ %call62, %then48 ], [ 0, %else49 ], !dbg !54
  br label %merge32, !dbg !54

match.arm65:                                      ; preds = %match.next
  br label %match.end, !dbg !54
}

declare i64 @is_numeric(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @type_name(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @is_wrapping_op(i64 %0) !dbg !58 {
entry:
  %op = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %op, align 8, !dbg !41
  %op1 = load i64, ptr %op, align 8, !dbg !41, !tbaa !9
  %eq = icmp eq i64 %op1, 98, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 1, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !59, !tbaa !9
  %eq3 = icmp eq i64 %op2, 99, !dbg !59
  %eq.i644 = zext i1 %eq3 to i64, !dbg !59
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !59
  br i1 %cond5, label %then6, label %else7, !dbg !59

then6:                                            ; preds = %merge
  ret i64 1, !dbg !60

else7:                                            ; preds = %merge
  br label %merge8, !dbg !60

merge8:                                           ; preds = %else7
  %op9 = load i64, ptr %op, align 8, !dbg !60, !tbaa !9
  %eq10 = icmp eq i64 %op9, 100, !dbg !60
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !60
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !60
  br i1 %cond12, label %then13, label %else14, !dbg !60

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !61

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !61

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !62
}

declare i64 @is_integer(i64)

define internal i64 @is_saturating_op(i64 %0) !dbg !63 {
entry:
  %op = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %op, align 8, !dbg !62
  %op1 = load i64, ptr %op, align 8, !dbg !62, !tbaa !9
  %eq = icmp eq i64 %op1, 101, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 1, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !64, !tbaa !9
  %eq3 = icmp eq i64 %op2, 102, !dbg !64
  %eq.i644 = zext i1 %eq3 to i64, !dbg !64
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !64
  br i1 %cond5, label %then6, label %else7, !dbg !64

then6:                                            ; preds = %merge
  ret i64 1, !dbg !65

else7:                                            ; preds = %merge
  br label %merge8, !dbg !65

merge8:                                           ; preds = %else7
  %op9 = load i64, ptr %op, align 8, !dbg !65, !tbaa !9
  %eq10 = icmp eq i64 %op9, 103, !dbg !65
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !65
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !65
  br i1 %cond12, label %then13, label %else14, !dbg !65

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !66

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !66

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !67
}

define internal i64 @is_division_op(i64 %0) !dbg !44 {
entry:
  %op = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %op, align 8, !dbg !67
  %op1 = load i64, ptr %op, align 8, !dbg !67, !tbaa !9
  %eq = icmp eq i64 %op1, 76, !dbg !67
  %eq.i64 = zext i1 %eq to i64, !dbg !67
  %cond = trunc i64 %eq.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret i64 1, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !68, !tbaa !9
  %eq3 = icmp eq i64 %op2, 77, !dbg !68
  %eq.i644 = zext i1 %eq3 to i64, !dbg !68
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !68
  br i1 %cond5, label %then6, label %else7, !dbg !68

then6:                                            ; preds = %merge
  ret i64 1, !dbg !69

else7:                                            ; preds = %merge
  br label %merge8, !dbg !69

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !43
}

define i64 @Checker.check_division_by_zero(i64 %0, i64 %1, i64 %2) !dbg !70 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %b = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %b, align 8, !dbg !23
  %rt = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %rt, align 8, !dbg !23
  %b1 = load i64, ptr %b, align 8, !dbg !23, !tbaa !9
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !23
  %right = load i64, ptr %field, align 8, !dbg !23
  %match.res = alloca i64, align 8, !dbg !23
  store i64 0, ptr %match.res, align 8, !dbg !23
  %tag = and i64 %right, 255, !dbg !23
  %match.cmp = icmp eq i64 %tag, 1, !dbg !23
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !23

match.end:                                        ; preds = %match.arm27, %merge19, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 %match.val, !dbg !23

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %right, 8, !dbg !23
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !23
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !23
  %value = load i64, ptr %field3, align 8, !dbg !23
  %streq = call i64 @str_eq(i64 %value, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !23
  %cond = trunc i64 %streq to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

match.next:                                       ; preds = %entry
  %match.cmp9 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !23

then:                                             ; preds = %match.arm
  %self4 = load i64, ptr %self, align 8, !dbg !23, !tbaa !9
  %b5 = load i64, ptr %b, align 8, !dbg !23, !tbaa !9
  %s.ptr6 = inttoptr i64 %b5 to ptr, !dbg !23
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !23
  %op_pos = load i64, ptr %field7, align 8, !dbg !23
  %call = call i64 @Checker.error(i64 %self4, i64 %op_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !23
  br label %merge, !dbg !23

else:                                             ; preds = %match.arm
  br label %merge, !dbg !23

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !23
  store i64 %ifval, ptr %match.res, align 8, !dbg !23
  br label %match.end, !dbg !23

match.arm8:                                       ; preds = %match.next
  %payload11 = ashr i64 %right, 8, !dbg !23
  %s.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !23
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !23
  %value14 = load i64, ptr %field13, align 8, !dbg !23
  %call15 = call i64 @is_float_zero(i64 %value14), !dbg !23
  %cond16 = trunc i64 %call15 to i1, !dbg !23
  br i1 %cond16, label %then17, label %else18, !dbg !23

match.next10:                                     ; preds = %match.next
  br label %match.arm27, !dbg !23

then17:                                           ; preds = %match.arm8
  %self20 = load i64, ptr %self, align 8, !dbg !23, !tbaa !9
  %b21 = load i64, ptr %b, align 8, !dbg !23, !tbaa !9
  %s.ptr22 = inttoptr i64 %b21 to ptr, !dbg !23
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !23
  %op_pos24 = load i64, ptr %field23, align 8, !dbg !23
  %call25 = call i64 @Checker.error(i64 %self20, i64 %op_pos24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !23
  br label %merge19, !dbg !23

else18:                                           ; preds = %match.arm8
  br label %merge19, !dbg !23

merge19:                                          ; preds = %else18, %then17
  %ifval26 = phi i64 [ %call25, %then17 ], [ 0, %else18 ], !dbg !23
  store i64 %ifval26, ptr %match.res, align 8, !dbg !23
  br label %match.end, !dbg !23

match.arm27:                                      ; preds = %match.next10
  br label %match.end, !dbg !23
}

declare i64 @str_eq(i64, i64)

define internal i64 @is_float_zero(i64 %0) !dbg !26 {
entry:
  %s = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %s, align 8, !dbg !54
  %s1 = load i64, ptr %s, align 8, !dbg !71, !tbaa !9
  %call = call i64 @len(i64 %s1), !dbg !71
  %len = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %len, align 8, !dbg !71
    #dbg_declare(ptr %len, !28, !DIExpression(), !72)
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73
  br label %for.cond, !dbg !73

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !73
  %cmp = icmp slt i64 %i2, %call, !dbg !73
  br i1 %cmp, label %for.body, label %for.end, !dbg !73

for.body:                                         ; preds = %for.cond
  %s3 = load i64, ptr %s, align 8, !dbg !74, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !74, !tbaa !9
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !74
  %c = alloca i64, align 8, !dbg !74
  store i64 %chr, ptr %c, align 8, !dbg !74
    #dbg_declare(ptr %c, !29, !DIExpression(), !75)
  %eq = icmp eq i64 %chr, 46, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %or.l = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !74

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %i, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !25

or.rhs:                                           ; preds = %for.body
  %eq5 = icmp eq i64 %chr, 101, !dbg !74
  %eq.i646 = zext i1 %eq5 to i64, !dbg !74
  br label %or.merge, !dbg !74

or.merge:                                         ; preds = %or.rhs, %for.body
  %or = phi i64 [ 1, %for.body ], [ %eq.i646, %or.rhs ], !dbg !74
  %or.l7 = trunc i64 %or to i1, !dbg !74
  br i1 %or.l7, label %or.merge9, label %or.rhs8, !dbg !74

or.rhs8:                                          ; preds = %or.merge
  %eq10 = icmp eq i64 %chr, 69, !dbg !74
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !74
  br label %or.merge9, !dbg !74

or.merge9:                                        ; preds = %or.rhs8, %or.merge
  %or12 = phi i64 [ 1, %or.merge ], [ %eq.i6411, %or.rhs8 ], !dbg !74
  %or.l13 = trunc i64 %or12 to i1, !dbg !74
  br i1 %or.l13, label %or.merge15, label %or.rhs14, !dbg !74

or.rhs14:                                         ; preds = %or.merge9
  %eq16 = icmp eq i64 %chr, 43, !dbg !74
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !74
  br label %or.merge15, !dbg !74

or.merge15:                                       ; preds = %or.rhs14, %or.merge9
  %or18 = phi i64 [ 1, %or.merge9 ], [ %eq.i6417, %or.rhs14 ], !dbg !74
  %or.l19 = trunc i64 %or18 to i1, !dbg !74
  br i1 %or.l19, label %or.merge21, label %or.rhs20, !dbg !74

or.rhs20:                                         ; preds = %or.merge15
  %eq22 = icmp eq i64 %chr, 45, !dbg !74
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !74
  br label %or.merge21, !dbg !74

or.merge21:                                       ; preds = %or.rhs20, %or.merge15
  %or24 = phi i64 [ 1, %or.merge15 ], [ %eq.i6423, %or.rhs20 ], !dbg !74
  %cond = trunc i64 %or24 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %or.merge21
  br label %merge, !dbg !74

else:                                             ; preds = %or.merge21
  %ne = icmp ne i64 %chr, 48, !dbg !74
  %ne.i64 = zext i1 %ne to i64, !dbg !74
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !74
  br i1 %cond25, label %then26, label %else27, !dbg !74

merge:                                            ; preds = %merge28, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %merge28 ], !dbg !76
  br label %for.inc, !dbg !76

then26:                                           ; preds = %else
  ret i64 0, !dbg !76

else27:                                           ; preds = %else
  br label %merge28, !dbg !76

merge28:                                          ; preds = %else27
  br label %merge, !dbg !76
}

define internal i64 @bit_width_of(i64 %0) !dbg !77 {
entry:
  %t = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %t, align 8, !dbg !47
  %t1 = load i64, ptr %t, align 8, !dbg !47, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %t1, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 0, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  ret i64 %match.val, !dbg !78

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !47
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %name = load i64, ptr %field, align 8, !dbg !47
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !47
  %cond = trunc i64 %streq to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

match.next:                                       ; preds = %entry
  br label %match.arm58, !dbg !79

then:                                             ; preds = %match.arm
  ret i64 8, !dbg !80

else:                                             ; preds = %match.arm
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !80
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !80
  %name4 = load i64, ptr %field3, align 8, !dbg !80
  %streq5 = call i64 @str_eq(i64 %name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !80
  %cond6 = trunc i64 %streq5 to i1, !dbg !80
  br i1 %cond6, label %then7, label %else8, !dbg !80

then7:                                            ; preds = %merge
  ret i64 8, !dbg !81

else8:                                            ; preds = %merge
  br label %merge9, !dbg !81

merge9:                                           ; preds = %else8
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !81
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !81
  %name12 = load i64, ptr %field11, align 8, !dbg !81
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !81
  %cond14 = trunc i64 %streq13 to i1, !dbg !81
  br i1 %cond14, label %then15, label %else16, !dbg !81

then15:                                           ; preds = %merge9
  ret i64 16, !dbg !82

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !82

merge17:                                          ; preds = %else16
  %s.ptr18 = inttoptr i64 %payload to ptr, !dbg !82
  %field19 = getelementptr inbounds nuw { i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !82
  %name20 = load i64, ptr %field19, align 8, !dbg !82
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !82
  %cond22 = trunc i64 %streq21 to i1, !dbg !82
  br i1 %cond22, label %then23, label %else24, !dbg !82

then23:                                           ; preds = %merge17
  ret i64 16, !dbg !83

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !83

merge25:                                          ; preds = %else24
  %s.ptr26 = inttoptr i64 %payload to ptr, !dbg !83
  %field27 = getelementptr inbounds nuw { i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !83
  %name28 = load i64, ptr %field27, align 8, !dbg !83
  %streq29 = call i64 @str_eq(i64 %name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !83
  %cond30 = trunc i64 %streq29 to i1, !dbg !83
  br i1 %cond30, label %then31, label %else32, !dbg !83

then31:                                           ; preds = %merge25
  ret i64 32, !dbg !84

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !84

merge33:                                          ; preds = %else32
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !84
  %field35 = getelementptr inbounds nuw { i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !84
  %name36 = load i64, ptr %field35, align 8, !dbg !84
  %streq37 = call i64 @str_eq(i64 %name36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !84
  %cond38 = trunc i64 %streq37 to i1, !dbg !84
  br i1 %cond38, label %then39, label %else40, !dbg !84

then39:                                           ; preds = %merge33
  ret i64 32, !dbg !85

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !85

merge41:                                          ; preds = %else40
  %s.ptr42 = inttoptr i64 %payload to ptr, !dbg !85
  %field43 = getelementptr inbounds nuw { i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !85
  %name44 = load i64, ptr %field43, align 8, !dbg !85
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !85
  %cond46 = trunc i64 %streq45 to i1, !dbg !85
  br i1 %cond46, label %then47, label %else48, !dbg !85

then47:                                           ; preds = %merge41
  ret i64 64, !dbg !86

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !86

merge49:                                          ; preds = %else48
  %s.ptr50 = inttoptr i64 %payload to ptr, !dbg !86
  %field51 = getelementptr inbounds nuw { i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !86
  %name52 = load i64, ptr %field51, align 8, !dbg !86
  %streq53 = call i64 @str_eq(i64 %name52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !86
  %cond54 = trunc i64 %streq53 to i1, !dbg !86
  br i1 %cond54, label %then55, label %else56, !dbg !86

then55:                                           ; preds = %merge49
  ret i64 64, !dbg !87

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !87

merge57:                                          ; preds = %else56
  ret i64 0, !dbg !79

match.arm58:                                      ; preds = %match.next
  ret i64 0, !dbg !78
}

define internal i64 @parse_int_lit(i64 %0) !dbg !88 {
entry:
  %s = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %s, align 8, !dbg !78
  %s1 = load i64, ptr %s, align 8, !dbg !99, !tbaa !9
  %call = call i64 @len(i64 %s1), !dbg !99
  %len = alloca i64, align 8, !dbg !99
  store i64 %call, ptr %len, align 8, !dbg !99
    #dbg_declare(ptr %len, !90, !DIExpression(), !100)
  %eq = icmp eq i64 %call, 0, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  ret i64 -1, !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !102
  store i64 0, ptr %start, align 8, !dbg !102, !tbaa !9
    #dbg_declare(ptr %start, !91, !DIExpression(), !103)
  %negative = alloca i64, align 8, !dbg !104
  store i64 0, ptr %negative, align 8, !dbg !104, !tbaa !9
    #dbg_declare(ptr %negative, !92, !DIExpression(), !105)
  %s2 = load i64, ptr %s, align 8, !dbg !104, !tbaa !9
  %chr = call i64 @byte_at(i64 %s2, i64 0), !dbg !104
  %eq3 = icmp eq i64 %chr, 45, !dbg !104
  %eq.i644 = zext i1 %eq3 to i64, !dbg !104
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !104
  br i1 %cond5, label %then6, label %else7, !dbg !104

then6:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !106, !tbaa !9
  store i64 1, ptr %start, align 8, !dbg !107, !tbaa !9
  br label %merge8, !dbg !107

else7:                                            ; preds = %merge
  br label %merge8, !dbg !107

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !107
  %start9 = load i64, ptr %start, align 8, !dbg !107, !tbaa !9
  %sub = sub i64 %call, %start9, !dbg !107
  %ge = icmp sge i64 %sub, 2, !dbg !107
  %ge.i64 = zext i1 %ge to i64, !dbg !107
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !107
  br i1 %cond10, label %then11, label %else12, !dbg !107

then11:                                           ; preds = %merge8
  %s14 = load i64, ptr %s, align 8, !dbg !107, !tbaa !9
  %start15 = load i64, ptr %start, align 8, !dbg !107, !tbaa !9
  %chr16 = call i64 @byte_at(i64 %s14, i64 %start15), !dbg !107
  %eq17 = icmp eq i64 %chr16, 48, !dbg !107
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !107
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !107
  br i1 %cond19, label %then20, label %else21, !dbg !107

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !108

merge13:                                          ; preds = %else12, %merge22
  %ifval68 = phi i64 [ %ifval67, %merge22 ], [ 0, %else12 ], !dbg !108
  %result = alloca i64, align 8, !dbg !109
  store i64 0, ptr %result, align 8, !dbg !109, !tbaa !9
    #dbg_declare(ptr %result, !96, !DIExpression(), !110)
  %i = alloca i64, align 8, !dbg !111
  %start69 = load i64, ptr %start, align 8, !dbg !111, !tbaa !9
  store i64 %start69, ptr %i, align 8, !dbg !111, !tbaa !9
    #dbg_declare(ptr %i, !97, !DIExpression(), !112)
  br label %while.cond, !dbg !113

then20:                                           ; preds = %then11
  %s23 = load i64, ptr %s, align 8, !dbg !114, !tbaa !9
  %start24 = load i64, ptr %start, align 8, !dbg !114, !tbaa !9
  %add = add i64 %start24, 1, !dbg !114
  %chr25 = call i64 @byte_at(i64 %s23, i64 %add), !dbg !114
  %second = alloca i64, align 8, !dbg !114
  store i64 %chr25, ptr %second, align 8, !dbg !114
    #dbg_declare(ptr %second, !93, !DIExpression(), !115)
  %eq26 = icmp eq i64 %chr25, 120, !dbg !114
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !114
  %or.l = trunc i64 %eq.i6427 to i1, !dbg !114
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !114

else21:                                           ; preds = %then11
  br label %merge22, !dbg !108

merge22:                                          ; preds = %else21, %merge55
  %ifval67 = phi i64 [ 0, %merge55 ], [ 0, %else21 ], !dbg !108
  br label %merge13, !dbg !108

or.rhs:                                           ; preds = %then20
  %eq28 = icmp eq i64 %chr25, 88, !dbg !114
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !114
  br label %or.merge, !dbg !114

or.merge:                                         ; preds = %or.rhs, %then20
  %or = phi i64 [ 1, %then20 ], [ %eq.i6429, %or.rhs ], !dbg !114
  %cond30 = trunc i64 %or to i1, !dbg !114
  br i1 %cond30, label %then31, label %else32, !dbg !114

then31:                                           ; preds = %or.merge
  %s34 = load i64, ptr %s, align 8, !dbg !116, !tbaa !9
  %start35 = load i64, ptr %start, align 8, !dbg !116, !tbaa !9
  %add36 = add i64 %start35, 2, !dbg !116
  %call37 = call i64 @parse_hex_lit(i64 %s34, i64 %add36), !dbg !116
  %val = alloca i64, align 8, !dbg !116
  store i64 %call37, ptr %val, align 8, !dbg !116
    #dbg_declare(ptr %val, !94, !DIExpression(), !117)
  %negative38 = load i64, ptr %negative, align 8, !dbg !116, !tbaa !9
  %cond39 = trunc i64 %negative38 to i1, !dbg !116
  br i1 %cond39, label %then40, label %else41, !dbg !116

else32:                                           ; preds = %or.merge
  br label %merge33, !dbg !118

merge33:                                          ; preds = %else32
  %eq44 = icmp eq i64 %chr25, 98, !dbg !118
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !118
  %or.l46 = trunc i64 %eq.i6445 to i1, !dbg !118
  br i1 %or.l46, label %or.merge48, label %or.rhs47, !dbg !118

then40:                                           ; preds = %then31
  %sub43 = sub i64 0, %call37, !dbg !119
  ret i64 %sub43, !dbg !119

else41:                                           ; preds = %then31
  br label %merge42, !dbg !119

merge42:                                          ; preds = %else41
  ret i64 %call37, !dbg !118

or.rhs47:                                         ; preds = %merge33
  %eq49 = icmp eq i64 %chr25, 66, !dbg !118
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !118
  br label %or.merge48, !dbg !118

or.merge48:                                       ; preds = %or.rhs47, %merge33
  %or51 = phi i64 [ 1, %merge33 ], [ %eq.i6450, %or.rhs47 ], !dbg !118
  %cond52 = trunc i64 %or51 to i1, !dbg !118
  br i1 %cond52, label %then53, label %else54, !dbg !118

then53:                                           ; preds = %or.merge48
  %s56 = load i64, ptr %s, align 8, !dbg !120, !tbaa !9
  %start57 = load i64, ptr %start, align 8, !dbg !120, !tbaa !9
  %add58 = add i64 %start57, 2, !dbg !120
  %call59 = call i64 @parse_binary_lit(i64 %s56, i64 %add58), !dbg !120
  %val60 = alloca i64, align 8, !dbg !120
  store i64 %call59, ptr %val60, align 8, !dbg !120
    #dbg_declare(ptr %val60, !95, !DIExpression(), !121)
  %negative61 = load i64, ptr %negative, align 8, !dbg !120, !tbaa !9
  %cond62 = trunc i64 %negative61 to i1, !dbg !120
  br i1 %cond62, label %then63, label %else64, !dbg !120

else54:                                           ; preds = %or.merge48
  br label %merge55, !dbg !108

merge55:                                          ; preds = %else54
  br label %merge22, !dbg !108

then63:                                           ; preds = %then53
  %sub66 = sub i64 0, %call59, !dbg !122
  ret i64 %sub66, !dbg !122

else64:                                           ; preds = %then53
  br label %merge65, !dbg !122

merge65:                                          ; preds = %else64
  ret i64 %call59, !dbg !108

while.cond:                                       ; preds = %merge80, %merge13
  %i70 = load i64, ptr %i, align 8, !dbg !113, !tbaa !9
  %lt = icmp slt i64 %i70, %call, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond71 = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond71, label %while.body, label %while.end, !dbg !113

while.body:                                       ; preds = %while.cond
  %s72 = load i64, ptr %s, align 8, !dbg !123, !tbaa !9
  %i73 = load i64, ptr %i, align 8, !dbg !123, !tbaa !9
  %chr74 = call i64 @byte_at(i64 %s72, i64 %i73), !dbg !123
  %ch = alloca i64, align 8, !dbg !123
  store i64 %chr74, ptr %ch, align 8, !dbg !123
    #dbg_declare(ptr %ch, !98, !DIExpression(), !124)
  %eq75 = icmp eq i64 %chr74, 95, !dbg !123
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !123
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !123
  br i1 %cond77, label %then78, label %else79, !dbg !123

while.end:                                        ; preds = %while.cond
  %negative97 = load i64, ptr %negative, align 8, !dbg !125, !tbaa !9
  %cond98 = trunc i64 %negative97 to i1, !dbg !125
  br i1 %cond98, label %then99, label %else100, !dbg !125

then78:                                           ; preds = %while.body
  br label %merge80, !dbg !123

else79:                                           ; preds = %while.body
  %lt81 = icmp slt i64 %chr74, 48, !dbg !123
  %lt.i6482 = zext i1 %lt81 to i64, !dbg !123
  %or.l83 = trunc i64 %lt.i6482 to i1, !dbg !123
  br i1 %or.l83, label %or.merge85, label %or.rhs84, !dbg !123

merge80:                                          ; preds = %merge90, %then78
  %ifval94 = phi i64 [ 0, %then78 ], [ %add93, %merge90 ], !dbg !126
  %i95 = load i64, ptr %i, align 8, !dbg !125, !tbaa !9
  %add96 = add i64 %i95, 1, !dbg !125
  store i64 %add96, ptr %i, align 8, !dbg !125, !tbaa !9
  br label %while.cond, !dbg !125

or.rhs84:                                         ; preds = %else79
  %gt = icmp sgt i64 %chr74, 57, !dbg !123
  %gt.i64 = zext i1 %gt to i64, !dbg !123
  br label %or.merge85, !dbg !123

or.merge85:                                       ; preds = %or.rhs84, %else79
  %or86 = phi i64 [ 1, %else79 ], [ %gt.i64, %or.rhs84 ], !dbg !123
  %cond87 = trunc i64 %or86 to i1, !dbg !123
  br i1 %cond87, label %then88, label %else89, !dbg !123

then88:                                           ; preds = %or.merge85
  ret i64 -1, !dbg !127

else89:                                           ; preds = %or.merge85
  br label %merge90, !dbg !127

merge90:                                          ; preds = %else89
  %result91 = load i64, ptr %result, align 8, !dbg !126, !tbaa !9
  %mul = mul i64 %result91, 10, !dbg !126
  %sub92 = sub i64 %chr74, 48, !dbg !126
  %add93 = add i64 %mul, %sub92, !dbg !126
  store i64 %add93, ptr %result, align 8, !dbg !126, !tbaa !9
  br label %merge80, !dbg !126

then99:                                           ; preds = %while.end
  %result102 = load i64, ptr %result, align 8, !dbg !128, !tbaa !9
  %sub103 = sub i64 0, %result102, !dbg !128
  ret i64 %sub103, !dbg !128

else100:                                          ; preds = %while.end
  br label %merge101, !dbg !128

merge101:                                         ; preds = %else100
  %result104 = load i64, ptr %result, align 8, !dbg !129, !tbaa !9
  ret i64 %result104, !dbg !129
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @parse_hex_lit(i64 %0, i64 %1) !dbg !130 {
entry:
  %s = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %s, align 8, !dbg !129
  %start = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %start, align 8, !dbg !129
  %result = alloca i64, align 8, !dbg !135
  store i64 0, ptr %result, align 8, !dbg !135, !tbaa !9
    #dbg_declare(ptr %result, !132, !DIExpression(), !136)
  %i = alloca i64, align 8, !dbg !137
  %start1 = load i64, ptr %start, align 8, !dbg !137, !tbaa !9
  store i64 %start1, ptr %i, align 8, !dbg !137, !tbaa !9
    #dbg_declare(ptr %i, !133, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !139, !tbaa !9
  %s3 = load i64, ptr %s, align 8, !dbg !139, !tbaa !9
  %call = call i64 @len(i64 %s3), !dbg !139
  %lt = icmp slt i64 %i2, %call, !dbg !139
  %lt.i64 = zext i1 %lt to i64, !dbg !139
  %cond = trunc i64 %lt.i64 to i1, !dbg !139
  br i1 %cond, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !140, !tbaa !9
  %i5 = load i64, ptr %i, align 8, !dbg !140, !tbaa !9
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !140
  %c = alloca i64, align 8, !dbg !140
  store i64 %chr, ptr %c, align 8, !dbg !140
    #dbg_declare(ptr %c, !134, !DIExpression(), !141)
  %eq = icmp eq i64 %chr, 95, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond6, label %then, label %else, !dbg !140

while.end:                                        ; preds = %while.cond
  %result51 = load i64, ptr %result, align 8, !dbg !142, !tbaa !9
  ret i64 %result51, !dbg !142

then:                                             ; preds = %while.body
  br label %merge, !dbg !140

else:                                             ; preds = %while.body
  %ge = icmp sge i64 %chr, 48, !dbg !140
  %ge.i64 = zext i1 %ge to i64, !dbg !140
  %and.l = trunc i64 %ge.i64 to i1, !dbg !140
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !140

merge:                                            ; preds = %merge42, %then
  %ifval48 = phi i64 [ 0, %then ], [ %ifval47, %merge42 ], !dbg !143
  %i49 = load i64, ptr %i, align 8, !dbg !144, !tbaa !9
  %add50 = add i64 %i49, 1, !dbg !144
  store i64 %add50, ptr %i, align 8, !dbg !144, !tbaa !9
  br label %while.cond, !dbg !144

and.rhs:                                          ; preds = %else
  %le = icmp sle i64 %chr, 57, !dbg !140
  %le.i64 = zext i1 %le to i64, !dbg !140
  %and.r = trunc i64 %le.i64 to i1, !dbg !140
  br label %and.merge, !dbg !140

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %le.i64, %and.rhs ], !dbg !140
  %cond7 = trunc i64 %and to i1, !dbg !140
  br i1 %cond7, label %then8, label %else9, !dbg !140

then8:                                            ; preds = %and.merge
  %result11 = load i64, ptr %result, align 8, !dbg !145, !tbaa !9
  %mul = mul i64 %result11, 16, !dbg !145
  %sub = sub i64 %chr, 48, !dbg !145
  %add = add i64 %mul, %sub, !dbg !145
  store i64 %add, ptr %result, align 8, !dbg !145, !tbaa !9
  br label %merge10, !dbg !145

else9:                                            ; preds = %and.merge
  br label %merge10, !dbg !145

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %add, %then8 ], [ 0, %else9 ], !dbg !145
  %ge12 = icmp sge i64 %chr, 97, !dbg !145
  %ge.i6413 = zext i1 %ge12 to i64, !dbg !145
  %and.l14 = trunc i64 %ge.i6413 to i1, !dbg !145
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !145

and.rhs15:                                        ; preds = %merge10
  %le17 = icmp sle i64 %chr, 102, !dbg !145
  %le.i6418 = zext i1 %le17 to i64, !dbg !145
  %and.r19 = trunc i64 %le.i6418 to i1, !dbg !145
  br label %and.merge16, !dbg !145

and.merge16:                                      ; preds = %and.rhs15, %merge10
  %and20 = phi i64 [ 0, %merge10 ], [ %le.i6418, %and.rhs15 ], !dbg !145
  %cond21 = trunc i64 %and20 to i1, !dbg !145
  br i1 %cond21, label %then22, label %else23, !dbg !145

then22:                                           ; preds = %and.merge16
  %result25 = load i64, ptr %result, align 8, !dbg !146, !tbaa !9
  %mul26 = mul i64 %result25, 16, !dbg !146
  %sub27 = sub i64 %chr, 87, !dbg !146
  %add28 = add i64 %mul26, %sub27, !dbg !146
  store i64 %add28, ptr %result, align 8, !dbg !146, !tbaa !9
  br label %merge24, !dbg !146

else23:                                           ; preds = %and.merge16
  br label %merge24, !dbg !146

merge24:                                          ; preds = %else23, %then22
  %ifval29 = phi i64 [ %add28, %then22 ], [ 0, %else23 ], !dbg !146
  %ge30 = icmp sge i64 %chr, 65, !dbg !146
  %ge.i6431 = zext i1 %ge30 to i64, !dbg !146
  %and.l32 = trunc i64 %ge.i6431 to i1, !dbg !146
  br i1 %and.l32, label %and.rhs33, label %and.merge34, !dbg !146

and.rhs33:                                        ; preds = %merge24
  %le35 = icmp sle i64 %chr, 70, !dbg !146
  %le.i6436 = zext i1 %le35 to i64, !dbg !146
  %and.r37 = trunc i64 %le.i6436 to i1, !dbg !146
  br label %and.merge34, !dbg !146

and.merge34:                                      ; preds = %and.rhs33, %merge24
  %and38 = phi i64 [ 0, %merge24 ], [ %le.i6436, %and.rhs33 ], !dbg !146
  %cond39 = trunc i64 %and38 to i1, !dbg !146
  br i1 %cond39, label %then40, label %else41, !dbg !146

then40:                                           ; preds = %and.merge34
  %result43 = load i64, ptr %result, align 8, !dbg !143, !tbaa !9
  %mul44 = mul i64 %result43, 16, !dbg !143
  %sub45 = sub i64 %chr, 55, !dbg !143
  %add46 = add i64 %mul44, %sub45, !dbg !143
  store i64 %add46, ptr %result, align 8, !dbg !143, !tbaa !9
  br label %merge42, !dbg !143

else41:                                           ; preds = %and.merge34
  br label %merge42, !dbg !143

merge42:                                          ; preds = %else41, %then40
  %ifval47 = phi i64 [ %add46, %then40 ], [ 0, %else41 ], !dbg !143
  br label %merge, !dbg !143
}

define internal i64 @parse_binary_lit(i64 %0, i64 %1) !dbg !147 {
entry:
  %s = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %s, align 8, !dbg !142
  %start = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %start, align 8, !dbg !142
  %result = alloca i64, align 8, !dbg !152
  store i64 0, ptr %result, align 8, !dbg !152, !tbaa !9
    #dbg_declare(ptr %result, !149, !DIExpression(), !153)
  %i = alloca i64, align 8, !dbg !154
  %start1 = load i64, ptr %start, align 8, !dbg !154, !tbaa !9
  store i64 %start1, ptr %i, align 8, !dbg !154, !tbaa !9
    #dbg_declare(ptr %i, !150, !DIExpression(), !155)
  br label %while.cond, !dbg !156

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !156, !tbaa !9
  %s3 = load i64, ptr %s, align 8, !dbg !156, !tbaa !9
  %call = call i64 @len(i64 %s3), !dbg !156
  %lt = icmp slt i64 %i2, %call, !dbg !156
  %lt.i64 = zext i1 %lt to i64, !dbg !156
  %cond = trunc i64 %lt.i64 to i1, !dbg !156
  br i1 %cond, label %while.body, label %while.end, !dbg !156

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !157, !tbaa !9
  %i5 = load i64, ptr %i, align 8, !dbg !157, !tbaa !9
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !157
  %c = alloca i64, align 8, !dbg !157
  store i64 %chr, ptr %c, align 8, !dbg !157
    #dbg_declare(ptr %c, !151, !DIExpression(), !158)
  %eq = icmp eq i64 %chr, 95, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond6, label %then, label %else, !dbg !157

while.end:                                        ; preds = %while.cond
  %result26 = load i64, ptr %result, align 8, !dbg !159, !tbaa !9
  ret i64 %result26, !dbg !159

then:                                             ; preds = %while.body
  br label %merge, !dbg !157

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 48, !dbg !157
  %eq.i648 = zext i1 %eq7 to i64, !dbg !157
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !157
  br i1 %cond9, label %then10, label %else11, !dbg !157

merge:                                            ; preds = %merge19, %then
  %ifval23 = phi i64 [ 0, %then ], [ %ifval22, %merge19 ], !dbg !160
  %i24 = load i64, ptr %i, align 8, !dbg !161, !tbaa !9
  %add25 = add i64 %i24, 1, !dbg !161
  store i64 %add25, ptr %i, align 8, !dbg !161, !tbaa !9
  br label %while.cond, !dbg !161

then10:                                           ; preds = %else
  %result13 = load i64, ptr %result, align 8, !dbg !162, !tbaa !9
  %mul = mul i64 %result13, 2, !dbg !162
  store i64 %mul, ptr %result, align 8, !dbg !162, !tbaa !9
  br label %merge12, !dbg !162

else11:                                           ; preds = %else
  br label %merge12, !dbg !162

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %mul, %then10 ], [ 0, %else11 ], !dbg !162
  %eq14 = icmp eq i64 %chr, 49, !dbg !162
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !162
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !162
  br i1 %cond16, label %then17, label %else18, !dbg !162

then17:                                           ; preds = %merge12
  %result20 = load i64, ptr %result, align 8, !dbg !160, !tbaa !9
  %mul21 = mul i64 %result20, 2, !dbg !160
  %add = add i64 %mul21, 1, !dbg !160
  store i64 %add, ptr %result, align 8, !dbg !160, !tbaa !9
  br label %merge19, !dbg !160

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !160

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %add, %then17 ], [ 0, %else18 ], !dbg !160
  br label %merge, !dbg !160
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/overflow.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.check_overflow", linkageName: "Checker.check_overflow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "op", scope: !2, file: !1, line: 21, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 21, column: 9, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 21, scope: !2)
!14 = !DILocation(line: 28, column: 13, scope: !2)
!15 = !DILocation(line: 34, column: 13, scope: !2)
!16 = !DILocation(line: 38, column: 13, scope: !2)
!17 = !DILocation(line: 51, column: 13, scope: !2)
!18 = !DILocation(line: 45, column: 17, scope: !2)
!19 = !DILocation(line: 49, column: 17, scope: !2)
!20 = !DILocation(line: 64, column: 13, scope: !2)
!21 = !DILocation(line: 58, column: 17, scope: !2)
!22 = !DILocation(line: 62, column: 17, scope: !2)
!23 = !DILocation(line: 70, column: 13, scope: !2)
!24 = distinct !DISubprogram(name: "is_arithmetic_op", linkageName: "is_arithmetic_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 143, column: 5, scope: !26)
!26 = distinct !DISubprogram(name: "is_float_zero", linkageName: "is_float_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29}
!28 = !DILocalVariable(name: "len", scope: !26, file: !1, line: 130, type: !7)
!29 = !DILocalVariable(name: "c", scope: !26, file: !1, line: 132, type: !7)
!30 = !DILocation(line: 148, column: 31, scope: !24)
!31 = !DILocation(line: 149, column: 32, scope: !24)
!32 = !DILocation(line: 150, column: 31, scope: !24)
!33 = !DILocation(line: 151, column: 32, scope: !24)
!34 = !DILocation(line: 152, column: 34, scope: !24)
!35 = !DILocation(line: 153, column: 38, scope: !24)
!36 = !DILocation(line: 154, column: 39, scope: !24)
!37 = !DILocation(line: 155, column: 38, scope: !24)
!38 = !DILocation(line: 156, column: 35, scope: !24)
!39 = !DILocation(line: 157, column: 36, scope: !24)
!40 = !DILocation(line: 158, column: 35, scope: !24)
!41 = !DILocation(line: 159, column: 5, scope: !24)
!42 = distinct !DISubprogram(name: "is_shift_op", linkageName: "is_shift_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 182, column: 5, scope: !44)
!44 = distinct !DISubprogram(name: "is_division_op", linkageName: "is_division_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 187, column: 30, scope: !42)
!46 = !DILocation(line: 188, column: 30, scope: !42)
!47 = !DILocation(line: 189, column: 5, scope: !42)
!48 = distinct !DISubprogram(name: "Checker.check_shift_bounds", linkageName: "Checker.check_shift_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51}
!50 = !DILocalVariable(name: "bits", scope: !48, file: !1, line: 107, type: !7)
!51 = !DILocalVariable(name: "shift_val", scope: !48, file: !1, line: 109, type: !7)
!52 = !DILocation(line: 97, column: 13, scope: !48)
!53 = !DILocation(line: 101, column: 13, scope: !48)
!54 = !DILocation(line: 109, column: 21, scope: !48)
!55 = !DILocation(line: 107, column: 17, scope: !48)
!56 = !DILocation(line: 107, scope: !48)
!57 = !DILocation(line: 109, scope: !48)
!58 = distinct !DISubprogram(name: "is_wrapping_op", linkageName: "is_wrapping_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 164, column: 38, scope: !58)
!60 = !DILocation(line: 165, column: 39, scope: !58)
!61 = !DILocation(line: 166, column: 38, scope: !58)
!62 = !DILocation(line: 167, column: 5, scope: !58)
!63 = distinct !DISubprogram(name: "is_saturating_op", linkageName: "is_saturating_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 172, column: 35, scope: !63)
!65 = !DILocation(line: 173, column: 36, scope: !63)
!66 = !DILocation(line: 174, column: 35, scope: !63)
!67 = !DILocation(line: 175, column: 5, scope: !63)
!68 = !DILocation(line: 180, column: 32, scope: !44)
!69 = !DILocation(line: 181, column: 34, scope: !44)
!70 = distinct !DISubprogram(name: "Checker.check_division_by_zero", linkageName: "Checker.check_division_by_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 130, column: 5, scope: !26)
!72 = !DILocation(line: 130, scope: !26)
!73 = !DILocation(line: 131, column: 5, scope: !26)
!74 = !DILocation(line: 132, column: 9, scope: !26)
!75 = !DILocation(line: 132, scope: !26)
!76 = !DILocation(line: 139, column: 17, scope: !26)
!77 = distinct !DISubprogram(name: "bit_width_of", linkageName: "bit_width_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 211, column: 13, scope: !77)
!79 = !DILocation(line: 208, column: 13, scope: !77)
!80 = !DILocation(line: 200, column: 33, scope: !77)
!81 = !DILocation(line: 201, column: 33, scope: !77)
!82 = !DILocation(line: 202, column: 34, scope: !77)
!83 = !DILocation(line: 203, column: 34, scope: !77)
!84 = !DILocation(line: 204, column: 34, scope: !77)
!85 = !DILocation(line: 205, column: 34, scope: !77)
!86 = !DILocation(line: 206, column: 34, scope: !77)
!87 = !DILocation(line: 207, column: 34, scope: !77)
!88 = distinct !DISubprogram(name: "parse_int_lit", linkageName: "parse_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96, !97, !98}
!90 = !DILocalVariable(name: "len", scope: !88, file: !1, line: 219, type: !7)
!91 = !DILocalVariable(name: "start", scope: !88, file: !1, line: 224, type: !7)
!92 = !DILocalVariable(name: "negative", scope: !88, file: !1, line: 225, type: !7)
!93 = !DILocalVariable(name: "second", scope: !88, file: !1, line: 234, type: !7)
!94 = !DILocalVariable(name: "val", scope: !88, file: !1, line: 236, type: !7)
!95 = !DILocalVariable(name: "val", scope: !88, file: !1, line: 241, type: !7)
!96 = !DILocalVariable(name: "result", scope: !88, file: !1, line: 249, type: !7)
!97 = !DILocalVariable(name: "i", scope: !88, file: !1, line: 250, type: !7)
!98 = !DILocalVariable(name: "ch", scope: !88, file: !1, line: 252, type: !7)
!99 = !DILocation(line: 219, column: 5, scope: !88)
!100 = !DILocation(line: 219, scope: !88)
!101 = !DILocation(line: 221, column: 9, scope: !88)
!102 = !DILocation(line: 224, column: 5, scope: !88)
!103 = !DILocation(line: 224, scope: !88)
!104 = !DILocation(line: 225, column: 5, scope: !88)
!105 = !DILocation(line: 225, scope: !88)
!106 = !DILocation(line: 227, column: 18, scope: !88)
!107 = !DILocation(line: 228, column: 15, scope: !88)
!108 = !DILocation(line: 243, column: 17, scope: !88)
!109 = !DILocation(line: 249, column: 5, scope: !88)
!110 = !DILocation(line: 249, scope: !88)
!111 = !DILocation(line: 250, column: 5, scope: !88)
!112 = !DILocation(line: 250, scope: !88)
!113 = !DILocation(line: 251, column: 5, scope: !88)
!114 = !DILocation(line: 234, column: 13, scope: !88)
!115 = !DILocation(line: 234, scope: !88)
!116 = !DILocation(line: 236, column: 17, scope: !88)
!117 = !DILocation(line: 236, scope: !88)
!118 = !DILocation(line: 238, column: 17, scope: !88)
!119 = !DILocation(line: 237, column: 31, scope: !88)
!120 = !DILocation(line: 241, column: 17, scope: !88)
!121 = !DILocation(line: 241, scope: !88)
!122 = !DILocation(line: 242, column: 31, scope: !88)
!123 = !DILocation(line: 252, column: 9, scope: !88)
!124 = !DILocation(line: 252, scope: !88)
!125 = !DILocation(line: 261, column: 11, scope: !88)
!126 = !DILocation(line: 259, column: 20, scope: !88)
!127 = !DILocation(line: 257, column: 17, scope: !88)
!128 = !DILocation(line: 265, column: 9, scope: !88)
!129 = !DILocation(line: 267, column: 5, scope: !88)
!130 = distinct !DISubprogram(name: "parse_hex_lit", linkageName: "parse_hex_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134}
!132 = !DILocalVariable(name: "result", scope: !130, file: !1, line: 271, type: !7)
!133 = !DILocalVariable(name: "i", scope: !130, file: !1, line: 272, type: !7)
!134 = !DILocalVariable(name: "c", scope: !130, file: !1, line: 274, type: !7)
!135 = !DILocation(line: 271, column: 5, scope: !130)
!136 = !DILocation(line: 271, scope: !130)
!137 = !DILocation(line: 272, column: 5, scope: !130)
!138 = !DILocation(line: 272, scope: !130)
!139 = !DILocation(line: 273, column: 5, scope: !130)
!140 = !DILocation(line: 274, column: 9, scope: !130)
!141 = !DILocation(line: 274, scope: !130)
!142 = !DILocation(line: 290, column: 5, scope: !130)
!143 = !DILocation(line: 285, column: 24, scope: !130)
!144 = !DILocation(line: 288, column: 11, scope: !130)
!145 = !DILocation(line: 279, column: 24, scope: !130)
!146 = !DILocation(line: 282, column: 24, scope: !130)
!147 = distinct !DISubprogram(name: "parse_binary_lit", linkageName: "parse_binary_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151}
!149 = !DILocalVariable(name: "result", scope: !147, file: !1, line: 294, type: !7)
!150 = !DILocalVariable(name: "i", scope: !147, file: !1, line: 295, type: !7)
!151 = !DILocalVariable(name: "c", scope: !147, file: !1, line: 297, type: !7)
!152 = !DILocation(line: 294, column: 5, scope: !147)
!153 = !DILocation(line: 294, scope: !147)
!154 = !DILocation(line: 295, column: 5, scope: !147)
!155 = !DILocation(line: 295, scope: !147)
!156 = !DILocation(line: 296, column: 5, scope: !147)
!157 = !DILocation(line: 297, column: 9, scope: !147)
!158 = !DILocation(line: 297, scope: !147)
!159 = !DILocation(line: 310, column: 5, scope: !147)
!160 = !DILocation(line: 305, column: 24, scope: !147)
!161 = !DILocation(line: 308, column: 11, scope: !147)
!162 = !DILocation(line: 302, column: 24, scope: !147)
