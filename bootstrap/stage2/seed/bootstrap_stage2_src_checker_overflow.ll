; ModuleID = 'bootstrap/stage2/src/checker/overflow.vl'
source_filename = "bootstrap/stage2/src/checker/overflow.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }
%Type = type { i8, i64 }

@.vstr = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"arithmetic operator requires numeric operands, got \00" }>
@.vstr.1 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(lt)}\00" }>
@.vstr.2 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"arithmetic operator requires numeric operands, got \00" }>
@.vstr.3 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(rt)}\00" }>
@.vstr.4 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"wrapping operator requires integer operands, got \00" }>
@.vstr.5 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(lt)}\00" }>
@.vstr.6 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"wrapping operator requires integer operands, got \00" }>
@.vstr.7 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(rt)}\00" }>
@.vstr.8 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"saturating operator requires integer operands, got \00" }>
@.vstr.9 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(lt)}\00" }>
@.vstr.10 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"saturating operator requires integer operands, got \00" }>
@.vstr.11 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(rt)}\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.13 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"division by zero is always undefined\00" }>
@.vstr.14 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"division by zero is always undefined\00" }>
@.vstr.15 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"shift operator requires integer operands, got \00" }>
@.vstr.16 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(lt)}\00" }>
@.vstr.17 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"shift amount must be integer, got \00" }>
@.vstr.18 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type_name(rt)}\00" }>
@.vstr.19 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"shift amount must be non-negative\00" }>
@.vstr.20 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"shift amount \00" }>
@.vstr.21 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" exceeds bit width \00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>

define void @Checker.check_overflow(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %lt = alloca ptr, align 8
  store ptr %2, ptr %lt, align 8
  %rt = alloca ptr, align 8
  store ptr %3, ptr %rt, align 8
  %b1 = load i64, ptr %b, align 8, !dbg !8
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !8
  %fget = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr), !dbg !8
  %op = alloca i64, align 8, !dbg !8
  store i64 %fget, ptr %op, align 8, !dbg !8
    #dbg_declare(ptr %op, !6, !DIExpression(), !9)
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !8
  %call = call i1 @is_arithmetic_op(ptr %a.ptr), !dbg !8
  %p.nat = zext i1 %call to i64, !dbg !8
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !8
  %not = zext i1 %not.cmp to i64, !dbg !8
  %cond = trunc i64 %not to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  %a.ptr2 = inttoptr i64 %fget to ptr, !dbg !8
  %call3 = call i1 @is_shift_op(ptr %a.ptr2), !dbg !8
  %p.nat4 = zext i1 %call3 to i64, !dbg !8
  %cond5 = trunc i64 %p.nat4 to i1, !dbg !8
  br i1 %cond5, label %then6, label %else7, !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  %lt18 = load ptr, ptr %lt, align 8, !dbg !10
  %v.i6419 = ptrtoint ptr %lt18 to i64, !dbg !10
  %call20 = call i64 @is_numeric(i64 %v.i6419), !dbg !10
  %not.cmp21 = icmp eq i64 %call20, 0, !dbg !10
  %not22 = zext i1 %not.cmp21 to i64, !dbg !10
  %cond23 = trunc i64 %not22 to i1, !dbg !10
  br i1 %cond23, label %then24, label %else25, !dbg !10

then6:                                            ; preds = %then
  %self9 = load i64, ptr %self, align 8, !dbg !8
  %b10 = load i64, ptr %b, align 8, !dbg !8
  %lt11 = load ptr, ptr %lt, align 8, !dbg !8
  %v.i64 = ptrtoint ptr %lt11 to i64, !dbg !8
  %rt12 = load ptr, ptr %rt, align 8, !dbg !8
  %v.i6413 = ptrtoint ptr %rt12 to i64, !dbg !8
  %a.ptr14 = inttoptr i64 %self9 to ptr, !dbg !8
  %a.ptr15 = inttoptr i64 %b10 to ptr, !dbg !8
  %a.ptr16 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %a.ptr17 = inttoptr i64 %v.i6413 to ptr, !dbg !8
  call void @Checker.check_shift_bounds(ptr %a.ptr14, ptr %a.ptr15, ptr %a.ptr16, ptr %a.ptr17), !dbg !8
  br label %merge8, !dbg !8

else7:                                            ; preds = %then
  br label %merge8, !dbg !8

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ 0, %then6 ], [ 0, %else7 ], !dbg !8
  ret void, !dbg !10

then24:                                           ; preds = %merge
  %self27 = load i64, ptr %self, align 8, !dbg !10
  %b28 = load i64, ptr %b, align 8, !dbg !10
  %xm.ptr29 = inttoptr i64 %b28 to ptr, !dbg !10
  %fget30 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr29), !dbg !10
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !10
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !10
  %call31 = call i64 @Checker.error(i64 %self27, i64 %fget30, i64 %concat.i64), !dbg !10
  ret void, !dbg !11

else25:                                           ; preds = %merge
  br label %merge26, !dbg !11

merge26:                                          ; preds = %else25
  %rt32 = load ptr, ptr %rt, align 8, !dbg !11
  %v.i6433 = ptrtoint ptr %rt32 to i64, !dbg !11
  %call34 = call i64 @is_numeric(i64 %v.i6433), !dbg !11
  %not.cmp35 = icmp eq i64 %call34, 0, !dbg !11
  %not36 = zext i1 %not.cmp35 to i64, !dbg !11
  %cond37 = trunc i64 %not36 to i1, !dbg !11
  br i1 %cond37, label %then38, label %else39, !dbg !11

then38:                                           ; preds = %merge26
  %self41 = load i64, ptr %self, align 8, !dbg !11
  %b42 = load i64, ptr %b, align 8, !dbg !11
  %xm.ptr43 = inttoptr i64 %b42 to ptr, !dbg !11
  %fget44 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr43), !dbg !11
  %concat45 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !11
  %call47 = call i64 @Checker.error(i64 %self41, i64 %fget44, i64 %concat.i6446), !dbg !11
  ret void, !dbg !12

else39:                                           ; preds = %merge26
  br label %merge40, !dbg !12

merge40:                                          ; preds = %else39
  %a.ptr48 = inttoptr i64 %fget to ptr, !dbg !12
  %call49 = call i1 @is_wrapping_op(ptr %a.ptr48), !dbg !12
  %p.nat50 = zext i1 %call49 to i64, !dbg !12
  %cond51 = trunc i64 %p.nat50 to i1, !dbg !12
  br i1 %cond51, label %then52, label %else53, !dbg !12

then52:                                           ; preds = %merge40
  %lt55 = load ptr, ptr %lt, align 8, !dbg !12
  %v.i6456 = ptrtoint ptr %lt55 to i64, !dbg !12
  %call57 = call i64 @is_integer(i64 %v.i6456), !dbg !12
  %not.cmp58 = icmp eq i64 %call57, 0, !dbg !12
  %not59 = zext i1 %not.cmp58 to i64, !dbg !12
  %cond60 = trunc i64 %not59 to i1, !dbg !12
  br i1 %cond60, label %then61, label %else62, !dbg !12

else53:                                           ; preds = %merge40
  br label %merge54, !dbg !13

merge54:                                          ; preds = %else53
  %a.ptr87 = inttoptr i64 %fget to ptr, !dbg !13
  %call88 = call i1 @is_saturating_op(ptr %a.ptr87), !dbg !13
  %p.nat89 = zext i1 %call88 to i64, !dbg !13
  %cond90 = trunc i64 %p.nat89 to i1, !dbg !13
  br i1 %cond90, label %then91, label %else92, !dbg !13

then61:                                           ; preds = %then52
  %self64 = load i64, ptr %self, align 8, !dbg !12
  %b65 = load i64, ptr %b, align 8, !dbg !12
  %xm.ptr66 = inttoptr i64 %b65 to ptr, !dbg !12
  %fget67 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr66), !dbg !12
  %concat68 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !12
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !12
  %call70 = call i64 @Checker.error(i64 %self64, i64 %fget67, i64 %concat.i6469), !dbg !12
  ret void, !dbg !14

else62:                                           ; preds = %then52
  br label %merge63, !dbg !14

merge63:                                          ; preds = %else62
  %rt71 = load ptr, ptr %rt, align 8, !dbg !14
  %v.i6472 = ptrtoint ptr %rt71 to i64, !dbg !14
  %call73 = call i64 @is_integer(i64 %v.i6472), !dbg !14
  %not.cmp74 = icmp eq i64 %call73, 0, !dbg !14
  %not75 = zext i1 %not.cmp74 to i64, !dbg !14
  %cond76 = trunc i64 %not75 to i1, !dbg !14
  br i1 %cond76, label %then77, label %else78, !dbg !14

then77:                                           ; preds = %merge63
  %self80 = load i64, ptr %self, align 8, !dbg !14
  %b81 = load i64, ptr %b, align 8, !dbg !14
  %xm.ptr82 = inttoptr i64 %b81 to ptr, !dbg !14
  %fget83 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr82), !dbg !14
  %concat84 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !14
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !14
  %call86 = call i64 @Checker.error(i64 %self80, i64 %fget83, i64 %concat.i6485), !dbg !14
  ret void, !dbg !15

else78:                                           ; preds = %merge63
  br label %merge79, !dbg !15

merge79:                                          ; preds = %else78
  ret void, !dbg !13

then91:                                           ; preds = %merge54
  %lt94 = load ptr, ptr %lt, align 8, !dbg !13
  %v.i6495 = ptrtoint ptr %lt94 to i64, !dbg !13
  %call96 = call i64 @is_integer(i64 %v.i6495), !dbg !13
  %not.cmp97 = icmp eq i64 %call96, 0, !dbg !13
  %not98 = zext i1 %not.cmp97 to i64, !dbg !13
  %cond99 = trunc i64 %not98 to i1, !dbg !13
  br i1 %cond99, label %then100, label %else101, !dbg !13

else92:                                           ; preds = %merge54
  br label %merge93, !dbg !16

merge93:                                          ; preds = %else92
  %a.ptr126 = inttoptr i64 %fget to ptr, !dbg !16
  %call127 = call i1 @is_division_op(ptr %a.ptr126), !dbg !16
  %p.nat128 = zext i1 %call127 to i64, !dbg !16
  %cond129 = trunc i64 %p.nat128 to i1, !dbg !16
  br i1 %cond129, label %then130, label %else131, !dbg !16

then100:                                          ; preds = %then91
  %self103 = load i64, ptr %self, align 8, !dbg !13
  %b104 = load i64, ptr %b, align 8, !dbg !13
  %xm.ptr105 = inttoptr i64 %b104 to ptr, !dbg !13
  %fget106 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr105), !dbg !13
  %concat107 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !13
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !13
  %call109 = call i64 @Checker.error(i64 %self103, i64 %fget106, i64 %concat.i64108), !dbg !13
  ret void, !dbg !17

else101:                                          ; preds = %then91
  br label %merge102, !dbg !17

merge102:                                         ; preds = %else101
  %rt110 = load ptr, ptr %rt, align 8, !dbg !17
  %v.i64111 = ptrtoint ptr %rt110 to i64, !dbg !17
  %call112 = call i64 @is_integer(i64 %v.i64111), !dbg !17
  %not.cmp113 = icmp eq i64 %call112, 0, !dbg !17
  %not114 = zext i1 %not.cmp113 to i64, !dbg !17
  %cond115 = trunc i64 %not114 to i1, !dbg !17
  br i1 %cond115, label %then116, label %else117, !dbg !17

then116:                                          ; preds = %merge102
  %self119 = load i64, ptr %self, align 8, !dbg !17
  %b120 = load i64, ptr %b, align 8, !dbg !17
  %xm.ptr121 = inttoptr i64 %b120 to ptr, !dbg !17
  %fget122 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr121), !dbg !17
  %concat123 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !17
  %concat.i64124 = ptrtoint ptr %concat123 to i64, !dbg !17
  %call125 = call i64 @Checker.error(i64 %self119, i64 %fget122, i64 %concat.i64124), !dbg !17
  ret void, !dbg !18

else117:                                          ; preds = %merge102
  br label %merge118, !dbg !18

merge118:                                         ; preds = %else117
  ret void, !dbg !16

then130:                                          ; preds = %merge93
  %self133 = load i64, ptr %self, align 8, !dbg !16
  %b134 = load i64, ptr %b, align 8, !dbg !16
  %rt135 = load ptr, ptr %rt, align 8, !dbg !16
  %v.i64136 = ptrtoint ptr %rt135 to i64, !dbg !16
  %a.ptr137 = inttoptr i64 %self133 to ptr, !dbg !16
  %a.ptr138 = inttoptr i64 %b134 to ptr, !dbg !16
  %a.ptr139 = inttoptr i64 %v.i64136 to ptr, !dbg !16
  call void @Checker.check_division_by_zero(ptr %a.ptr137, ptr %a.ptr138, ptr %a.ptr139), !dbg !16
  ret void, !dbg !19

else131:                                          ; preds = %merge93
  br label %merge132, !dbg !19

merge132:                                         ; preds = %else131
  ret void, !dbg !19
}

declare i64 @BinaryExpr.__field_get_op(i64)

define internal i1 @is_arithmetic_op(i64 %0) !dbg !20 {
entry:
  %op = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %op, align 8, !dbg !21
  %op1 = load i64, ptr %op, align 8, !dbg !21
  %etag = call i64 @TokenKind.Plus(), !dbg !21
  %eq = icmp eq i64 %op1, %etag, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i1 true, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !26
  %etag3 = call i64 @TokenKind.Minus(), !dbg !26
  %eq4 = icmp eq i64 %op2, %etag3, !dbg !26
  %eq.i645 = zext i1 %eq4 to i64, !dbg !26
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !26
  br i1 %cond6, label %then7, label %else8, !dbg !26

then7:                                            ; preds = %merge
  ret i1 true, !dbg !27

else8:                                            ; preds = %merge
  br label %merge9, !dbg !27

merge9:                                           ; preds = %else8
  %op10 = load i64, ptr %op, align 8, !dbg !27
  %etag11 = call i64 @TokenKind.Star(), !dbg !27
  %eq12 = icmp eq i64 %op10, %etag11, !dbg !27
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !27
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !27
  br i1 %cond14, label %then15, label %else16, !dbg !27

then15:                                           ; preds = %merge9
  ret i1 true, !dbg !28

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !28

merge17:                                          ; preds = %else16
  %op18 = load i64, ptr %op, align 8, !dbg !28
  %etag19 = call i64 @TokenKind.Slash(), !dbg !28
  %eq20 = icmp eq i64 %op18, %etag19, !dbg !28
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !28
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !28
  br i1 %cond22, label %then23, label %else24, !dbg !28

then23:                                           ; preds = %merge17
  ret i1 true, !dbg !29

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !29

merge25:                                          ; preds = %else24
  %op26 = load i64, ptr %op, align 8, !dbg !29
  %etag27 = call i64 @TokenKind.Percent(), !dbg !29
  %eq28 = icmp eq i64 %op26, %etag27, !dbg !29
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !29
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !29
  br i1 %cond30, label %then31, label %else32, !dbg !29

then31:                                           ; preds = %merge25
  ret i1 true, !dbg !30

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !30

merge33:                                          ; preds = %else32
  %op34 = load i64, ptr %op, align 8, !dbg !30
  %etag35 = call i64 @TokenKind.PlusPercent(), !dbg !30
  %eq36 = icmp eq i64 %op34, %etag35, !dbg !30
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !30
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !30
  br i1 %cond38, label %then39, label %else40, !dbg !30

then39:                                           ; preds = %merge33
  ret i1 true, !dbg !31

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !31

merge41:                                          ; preds = %else40
  %op42 = load i64, ptr %op, align 8, !dbg !31
  %etag43 = call i64 @TokenKind.MinusPercent(), !dbg !31
  %eq44 = icmp eq i64 %op42, %etag43, !dbg !31
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !31
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !31
  br i1 %cond46, label %then47, label %else48, !dbg !31

then47:                                           ; preds = %merge41
  ret i1 true, !dbg !32

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !32

merge49:                                          ; preds = %else48
  %op50 = load i64, ptr %op, align 8, !dbg !32
  %etag51 = call i64 @TokenKind.StarPercent(), !dbg !32
  %eq52 = icmp eq i64 %op50, %etag51, !dbg !32
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !32
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !32
  br i1 %cond54, label %then55, label %else56, !dbg !32

then55:                                           ; preds = %merge49
  ret i1 true, !dbg !33

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !33

merge57:                                          ; preds = %else56
  %op58 = load i64, ptr %op, align 8, !dbg !33
  %etag59 = call i64 @TokenKind.PlusPipe(), !dbg !33
  %eq60 = icmp eq i64 %op58, %etag59, !dbg !33
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !33
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !33
  br i1 %cond62, label %then63, label %else64, !dbg !33

then63:                                           ; preds = %merge57
  ret i1 true, !dbg !34

else64:                                           ; preds = %merge57
  br label %merge65, !dbg !34

merge65:                                          ; preds = %else64
  %op66 = load i64, ptr %op, align 8, !dbg !34
  %etag67 = call i64 @TokenKind.MinusPipe(), !dbg !34
  %eq68 = icmp eq i64 %op66, %etag67, !dbg !34
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !34
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !34
  br i1 %cond70, label %then71, label %else72, !dbg !34

then71:                                           ; preds = %merge65
  ret i1 true, !dbg !35

else72:                                           ; preds = %merge65
  br label %merge73, !dbg !35

merge73:                                          ; preds = %else72
  %op74 = load i64, ptr %op, align 8, !dbg !35
  %etag75 = call i64 @TokenKind.StarPipe(), !dbg !35
  %eq76 = icmp eq i64 %op74, %etag75, !dbg !35
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !35
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !35
  br i1 %cond78, label %then79, label %else80, !dbg !35

then79:                                           ; preds = %merge73
  ret i1 true, !dbg !36

else80:                                           ; preds = %merge73
  br label %merge81, !dbg !36

merge81:                                          ; preds = %else80
  ret i1 false, !dbg !37
}

define internal i1 @is_shift_op(i64 %0) !dbg !38 {
entry:
  %op = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %op, align 8, !dbg !39
  %op1 = load i64, ptr %op, align 8, !dbg !39
  %etag = call i64 @TokenKind.Shl(), !dbg !39
  %eq = icmp eq i64 %op1, %etag, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i1 true, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !41
  %etag3 = call i64 @TokenKind.Shr(), !dbg !41
  %eq4 = icmp eq i64 %op2, %etag3, !dbg !41
  %eq.i645 = zext i1 %eq4 to i64, !dbg !41
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !41
  br i1 %cond6, label %then7, label %else8, !dbg !41

then7:                                            ; preds = %merge
  ret i1 true, !dbg !42

else8:                                            ; preds = %merge
  br label %merge9, !dbg !42

merge9:                                           ; preds = %else8
  ret i1 false, !dbg !43
}

define void @Checker.check_shift_bounds(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %self, align 8, !dbg !19
  %b = alloca ptr, align 8, !dbg !19
  store ptr %1, ptr %b, align 8, !dbg !19
  %lt = alloca ptr, align 8, !dbg !19
  store ptr %2, ptr %lt, align 8, !dbg !19
  %rt = alloca ptr, align 8, !dbg !19
  store ptr %3, ptr %rt, align 8, !dbg !19
  %lt1 = load ptr, ptr %lt, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %lt1 to i64, !dbg !19
  %call = call i64 @is_integer(i64 %v.i64), !dbg !19
  %not.cmp = icmp eq i64 %call, 0, !dbg !19
  %not = zext i1 %not.cmp to i64, !dbg !19
  %cond = trunc i64 %not to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !19
  %b3 = load i64, ptr %b, align 8, !dbg !19
  %xm.ptr = inttoptr i64 %b3 to ptr, !dbg !19
  %fget = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr), !dbg !19
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !19
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !19
  %call4 = call i64 @Checker.error(i64 %self2, i64 %fget, i64 %concat.i64), !dbg !19
  ret void, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %rt5 = load ptr, ptr %rt, align 8, !dbg !48
  %v.i646 = ptrtoint ptr %rt5 to i64, !dbg !48
  %call7 = call i64 @is_integer(i64 %v.i646), !dbg !48
  %not.cmp8 = icmp eq i64 %call7, 0, !dbg !48
  %not9 = zext i1 %not.cmp8 to i64, !dbg !48
  %cond10 = trunc i64 %not9 to i1, !dbg !48
  br i1 %cond10, label %then11, label %else12, !dbg !48

then11:                                           ; preds = %merge
  %self14 = load i64, ptr %self, align 8, !dbg !48
  %b15 = load i64, ptr %b, align 8, !dbg !48
  %xm.ptr16 = inttoptr i64 %b15 to ptr, !dbg !48
  %fget17 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr16), !dbg !48
  %concat18 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !48
  %call20 = call i64 @Checker.error(i64 %self14, i64 %fget17, i64 %concat.i6419), !dbg !48
  ret void, !dbg !49

else12:                                           ; preds = %merge
  br label %merge13, !dbg !49

merge13:                                          ; preds = %else12
  %b21 = load i64, ptr %b, align 8, !dbg !49
  %xm.ptr22 = inttoptr i64 %b21 to ptr, !dbg !49
  %fget23 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr22), !dbg !49
  %match.res = alloca i64, align 8, !dbg !49
  store i64 0, ptr %match.res, align 8, !dbg !49
  %is.null = icmp eq i64 %fget23, 0, !dbg !49
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !49

tag.gep:                                          ; preds = %merge13
  %subj.ptr = inttoptr i64 %fget23 to ptr, !dbg !49
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !49
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !49
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !49
  br label %tag.done, !dbg !49

tag.null:                                         ; preds = %merge13
  %tag.mask = and i64 %fget23, 255, !dbg !49
  br label %tag.done, !dbg !49

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !49
  %ctor.ptr = call ptr @Expr.IntLit(), !dbg !49
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !49
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !49
  %ctag = zext i8 %ctag.i8 to i64, !dbg !49
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !49
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !49

match.end:                                        ; preds = %match.arm62, %merge30
  %match.val = load i64, ptr %match.res, align 8, !dbg !50
  ret void, !dbg !50

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget23 to ptr, !dbg !49
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !49
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !49
  %lt24 = load ptr, ptr %lt, align 8, !dbg !51
  %v.i6425 = ptrtoint ptr %lt24 to i64, !dbg !51
  %a.ptr = inttoptr i64 %v.i6425 to ptr, !dbg !51
  %call26 = call i64 @bit_width_of(ptr %a.ptr), !dbg !51
  %bits = alloca i64, align 8, !dbg !51
  store i64 %call26, ptr %bits, align 8, !dbg !51
    #dbg_declare(ptr %bits, !46, !DIExpression(), !52)
  %gt = icmp sgt i64 %call26, 0, !dbg !51
  %gt.i64 = zext i1 %gt to i64, !dbg !51
  %cond27 = trunc i64 %gt.i64 to i1, !dbg !51
  br i1 %cond27, label %then28, label %else29, !dbg !51

match.next:                                       ; preds = %tag.done
  br label %match.arm62, !dbg !50

then28:                                           ; preds = %match.arm
  %xm.ptr31 = inttoptr i64 %payload to ptr, !dbg !50
  %fget32 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr31), !dbg !50
  %a.ptr33 = inttoptr i64 %fget32 to ptr, !dbg !50
  %call34 = call i64 @parse_int_lit(ptr %a.ptr33), !dbg !50
  %shift_val = alloca i64, align 8, !dbg !50
  store i64 %call34, ptr %shift_val, align 8, !dbg !50
    #dbg_declare(ptr %shift_val, !47, !DIExpression(), !53)
  %lt35 = icmp slt i64 %call34, 0, !dbg !50
  %lt.i64 = zext i1 %lt35 to i64, !dbg !50
  %cond36 = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond36, label %then37, label %else38, !dbg !50

else29:                                           ; preds = %match.arm
  br label %merge30, !dbg !50

merge30:                                          ; preds = %else29, %merge48
  %ifval61 = phi i64 [ %ifval60, %merge48 ], [ 0, %else29 ], !dbg !50
  store i64 %ifval61, ptr %match.res, align 8, !dbg !50
  br label %match.end, !dbg !50

then37:                                           ; preds = %then28
  %self40 = load i64, ptr %self, align 8, !dbg !50
  %b41 = load i64, ptr %b, align 8, !dbg !50
  %xm.ptr42 = inttoptr i64 %b41 to ptr, !dbg !50
  %fget43 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr42), !dbg !50
  %call44 = call i64 @Checker.error(i64 %self40, i64 %fget43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !50
  br label %merge39, !dbg !50

else38:                                           ; preds = %then28
  br label %merge39, !dbg !50

merge39:                                          ; preds = %else38, %then37
  %ifval = phi i64 [ %call44, %then37 ], [ 0, %else38 ], !dbg !50
  %ge = icmp sge i64 %call34, %call26, !dbg !50
  %ge.i64 = zext i1 %ge to i64, !dbg !50
  %cond45 = trunc i64 %ge.i64 to i1, !dbg !50
  br i1 %cond45, label %then46, label %else47, !dbg !50

then46:                                           ; preds = %merge39
  %self49 = load i64, ptr %self, align 8, !dbg !50
  %b50 = load i64, ptr %b, align 8, !dbg !50
  %xm.ptr51 = inttoptr i64 %b50 to ptr, !dbg !50
  %fget52 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr51), !dbg !50
  %field = call i64 @IntLitExpr.__field_get_value(i64 %payload), !dbg !50
  %concat53 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %field), !dbg !50
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !50
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !50
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !50
  %istr = call ptr @__vela_i64_to_string(i64 %call26), !dbg !50
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !50
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 %istr.i64), !dbg !50
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !50
  %call59 = call i64 @Checker.error(i64 %self49, i64 %fget52, i64 %concat.i6458), !dbg !50
  br label %merge48, !dbg !50

else47:                                           ; preds = %merge39
  br label %merge48, !dbg !50

merge48:                                          ; preds = %else47, %then46
  %ifval60 = phi i64 [ %call59, %then46 ], [ 0, %else47 ], !dbg !50
  br label %merge30, !dbg !50

match.arm62:                                      ; preds = %match.next
  br label %match.end, !dbg !50
}

declare i64 @is_numeric(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @BinaryExpr.__field_get_op_pos(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define internal i1 @is_wrapping_op(i64 %0) !dbg !54 {
entry:
  %op = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %op, align 8, !dbg !37
  %op1 = load i64, ptr %op, align 8, !dbg !37
  %etag = call i64 @TokenKind.PlusPercent(), !dbg !37
  %eq = icmp eq i64 %op1, %etag, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i1 true, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !55
  %etag3 = call i64 @TokenKind.MinusPercent(), !dbg !55
  %eq4 = icmp eq i64 %op2, %etag3, !dbg !55
  %eq.i645 = zext i1 %eq4 to i64, !dbg !55
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !55
  br i1 %cond6, label %then7, label %else8, !dbg !55

then7:                                            ; preds = %merge
  ret i1 true, !dbg !56

else8:                                            ; preds = %merge
  br label %merge9, !dbg !56

merge9:                                           ; preds = %else8
  %op10 = load i64, ptr %op, align 8, !dbg !56
  %etag11 = call i64 @TokenKind.StarPercent(), !dbg !56
  %eq12 = icmp eq i64 %op10, %etag11, !dbg !56
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !56
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !56
  br i1 %cond14, label %then15, label %else16, !dbg !56

then15:                                           ; preds = %merge9
  ret i1 true, !dbg !57

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !57

merge17:                                          ; preds = %else16
  ret i1 false, !dbg !58
}

declare i64 @is_integer(i64)

define internal i1 @is_saturating_op(i64 %0) !dbg !59 {
entry:
  %op = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %op, align 8, !dbg !58
  %op1 = load i64, ptr %op, align 8, !dbg !58
  %etag = call i64 @TokenKind.PlusPipe(), !dbg !58
  %eq = icmp eq i64 %op1, %etag, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret i1 true, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !60
  %etag3 = call i64 @TokenKind.MinusPipe(), !dbg !60
  %eq4 = icmp eq i64 %op2, %etag3, !dbg !60
  %eq.i645 = zext i1 %eq4 to i64, !dbg !60
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !60
  br i1 %cond6, label %then7, label %else8, !dbg !60

then7:                                            ; preds = %merge
  ret i1 true, !dbg !61

else8:                                            ; preds = %merge
  br label %merge9, !dbg !61

merge9:                                           ; preds = %else8
  %op10 = load i64, ptr %op, align 8, !dbg !61
  %etag11 = call i64 @TokenKind.StarPipe(), !dbg !61
  %eq12 = icmp eq i64 %op10, %etag11, !dbg !61
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !61
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !61
  br i1 %cond14, label %then15, label %else16, !dbg !61

then15:                                           ; preds = %merge9
  ret i1 true, !dbg !62

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !62

merge17:                                          ; preds = %else16
  ret i1 false, !dbg !63
}

define internal i1 @is_division_op(i64 %0) !dbg !40 {
entry:
  %op = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %op, align 8, !dbg !63
  %op1 = load i64, ptr %op, align 8, !dbg !63
  %etag = call i64 @TokenKind.Slash(), !dbg !63
  %eq = icmp eq i64 %op1, %etag, !dbg !63
  %eq.i64 = zext i1 %eq to i64, !dbg !63
  %cond = trunc i64 %eq.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i1 true, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !64
  %etag3 = call i64 @TokenKind.Percent(), !dbg !64
  %eq4 = icmp eq i64 %op2, %etag3, !dbg !64
  %eq.i645 = zext i1 %eq4 to i64, !dbg !64
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !64
  br i1 %cond6, label %then7, label %else8, !dbg !64

then7:                                            ; preds = %merge
  ret i1 true, !dbg !65

else8:                                            ; preds = %merge
  br label %merge9, !dbg !65

merge9:                                           ; preds = %else8
  ret i1 false, !dbg !39
}

define void @Checker.check_division_by_zero(ptr %0, ptr %1, ptr %2) !dbg !66 {
entry:
  %self = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %self, align 8, !dbg !19
  %b = alloca ptr, align 8, !dbg !19
  store ptr %1, ptr %b, align 8, !dbg !19
  %rt = alloca ptr, align 8, !dbg !19
  store ptr %2, ptr %rt, align 8, !dbg !19
  %b1 = load i64, ptr %b, align 8, !dbg !19
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !19
  %fget = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr), !dbg !19
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %is.null = icmp eq i64 %fget, 0, !dbg !19
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !19

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !19
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !19
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !19
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !19
  br label %tag.done, !dbg !19

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !19
  br label %tag.done, !dbg !19

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !19
  %ctor.ptr = call ptr @Expr.IntLit(), !dbg !19
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !19
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !19
  %ctag = zext i8 %ctag.i8 to i64, !dbg !19
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.arm31, %merge24, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  ret void, !dbg !19

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !19
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !19
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !19
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !19
  %fget3 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr2), !dbg !19
  %streq = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !19
  %cond = trunc i64 %streq to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

match.next:                                       ; preds = %tag.done
  %ctor.ptr9 = call ptr @Expr.FloatLit(), !dbg !19
  %ctag.ptr10 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr9, i32 0, i32 0, !dbg !19
  %ctag.i811 = load i8, ptr %ctag.ptr10, align 1, !dbg !19
  %ctag12 = zext i8 %ctag.i811 to i64, !dbg !19
  %match.cmp13 = icmp eq i64 %tag, %ctag12, !dbg !19
  br i1 %match.cmp13, label %match.arm8, label %match.next14, !dbg !19

then:                                             ; preds = %match.arm
  %self4 = load i64, ptr %self, align 8, !dbg !19
  %b5 = load i64, ptr %b, align 8, !dbg !19
  %xm.ptr6 = inttoptr i64 %b5 to ptr, !dbg !19
  %fget7 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr6), !dbg !19
  %call = call i64 @Checker.error(i64 %self4, i64 %fget7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !19
  br label %merge, !dbg !19

else:                                             ; preds = %match.arm
  br label %merge, !dbg !19

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !19
  store i64 %ifval, ptr %match.res, align 8, !dbg !19
  br label %match.end, !dbg !19

match.arm8:                                       ; preds = %match.next
  %subj.ptr215 = inttoptr i64 %fget to ptr, !dbg !19
  %pay.ptr16 = getelementptr inbounds nuw %Expr, ptr %subj.ptr215, i32 0, i32 1, !dbg !19
  %payload17 = load i64, ptr %pay.ptr16, align 8, !dbg !19
  %xm.ptr18 = inttoptr i64 %payload17 to ptr, !dbg !19
  %fget19 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr18), !dbg !19
  %a.ptr = inttoptr i64 %fget19 to ptr, !dbg !19
  %call20 = call i1 @is_float_zero(ptr %a.ptr), !dbg !19
  %p.nat = zext i1 %call20 to i64, !dbg !19
  %cond21 = trunc i64 %p.nat to i1, !dbg !19
  br i1 %cond21, label %then22, label %else23, !dbg !19

match.next14:                                     ; preds = %match.next
  br label %match.arm31, !dbg !19

then22:                                           ; preds = %match.arm8
  %self25 = load i64, ptr %self, align 8, !dbg !19
  %b26 = load i64, ptr %b, align 8, !dbg !19
  %xm.ptr27 = inttoptr i64 %b26 to ptr, !dbg !19
  %fget28 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr27), !dbg !19
  %call29 = call i64 @Checker.error(i64 %self25, i64 %fget28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !19
  br label %merge24, !dbg !19

else23:                                           ; preds = %match.arm8
  br label %merge24, !dbg !19

merge24:                                          ; preds = %else23, %then22
  %ifval30 = phi i64 [ %call29, %then22 ], [ 0, %else23 ], !dbg !19
  store i64 %ifval30, ptr %match.res, align 8, !dbg !19
  br label %match.end, !dbg !19

match.arm31:                                      ; preds = %match.next14
  br label %match.end, !dbg !19
}

declare i64 @BinaryExpr.__field_get_right(i64)

declare ptr @Expr.IntLit(i64)

declare i64 @IntLitExpr.__field_get_value(i64)

declare i64 @str_eq(ptr, ptr)

declare ptr @Expr.FloatLit(i64)

define internal i1 @is_float_zero(ptr %0) !dbg !22 {
entry:
  %s = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %s, align 8, !dbg !50
  %s1 = load ptr, ptr %s, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !67
  %call = call i64 @len(i64 %v.i64), !dbg !67
  %len = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %len, align 8, !dbg !67
    #dbg_declare(ptr %len, !24, !DIExpression(), !68)
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69
  br label %for.cond, !dbg !69

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !69
  %cmp = icmp slt i64 %i2, %call, !dbg !69
  br i1 %cmp, label %for.body, label %for.end, !dbg !69

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !70
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !70
  %i5 = load i64, ptr %i, align 8, !dbg !70
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !70
  %c = alloca i64, align 8, !dbg !70
  store i64 %chr, ptr %c, align 8, !dbg !70
    #dbg_declare(ptr %c, !25, !DIExpression(), !71)
  %eq = icmp eq i64 %chr, 46, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %or.l = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !70

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !72
  %i.next = add i64 %i.cur, 1, !dbg !72
  store i64 %i.next, ptr %i, align 8, !dbg !72
  br label %for.cond, !dbg !72

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !21

or.rhs:                                           ; preds = %for.body
  %eq6 = icmp eq i64 %chr, 101, !dbg !70
  %eq.i647 = zext i1 %eq6 to i64, !dbg !70
  br label %or.merge, !dbg !70

or.merge:                                         ; preds = %or.rhs, %for.body
  %or = phi i64 [ 1, %for.body ], [ %eq.i647, %or.rhs ], !dbg !70
  %or.l8 = trunc i64 %or to i1, !dbg !70
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !70

or.rhs9:                                          ; preds = %or.merge
  %eq11 = icmp eq i64 %chr, 69, !dbg !70
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !70
  br label %or.merge10, !dbg !70

or.merge10:                                       ; preds = %or.rhs9, %or.merge
  %or13 = phi i64 [ 1, %or.merge ], [ %eq.i6412, %or.rhs9 ], !dbg !70
  %or.l14 = trunc i64 %or13 to i1, !dbg !70
  br i1 %or.l14, label %or.merge16, label %or.rhs15, !dbg !70

or.rhs15:                                         ; preds = %or.merge10
  %eq17 = icmp eq i64 %chr, 43, !dbg !70
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !70
  br label %or.merge16, !dbg !70

or.merge16:                                       ; preds = %or.rhs15, %or.merge10
  %or19 = phi i64 [ 1, %or.merge10 ], [ %eq.i6418, %or.rhs15 ], !dbg !70
  %or.l20 = trunc i64 %or19 to i1, !dbg !70
  br i1 %or.l20, label %or.merge22, label %or.rhs21, !dbg !70

or.rhs21:                                         ; preds = %or.merge16
  %eq23 = icmp eq i64 %chr, 45, !dbg !70
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !70
  br label %or.merge22, !dbg !70

or.merge22:                                       ; preds = %or.rhs21, %or.merge16
  %or25 = phi i64 [ 1, %or.merge16 ], [ %eq.i6424, %or.rhs21 ], !dbg !70
  %cond = trunc i64 %or25 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %or.merge22
  br label %merge, !dbg !70

else:                                             ; preds = %or.merge22
  %ne = icmp ne i64 %chr, 48, !dbg !70
  %ne.i64 = zext i1 %ne to i64, !dbg !70
  %cond26 = trunc i64 %ne.i64 to i1, !dbg !70
  br i1 %cond26, label %then27, label %else28, !dbg !70

merge:                                            ; preds = %merge29, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %merge29 ], !dbg !72
  br label %for.inc, !dbg !72

then27:                                           ; preds = %else
  ret i1 false, !dbg !72

else28:                                           ; preds = %else
  br label %merge29, !dbg !72

merge29:                                          ; preds = %else28
  br label %merge, !dbg !72
}

declare i64 @FloatLitExpr.__field_get_value(i64)

define internal i64 @bit_width_of(ptr %0) !dbg !73 {
entry:
  %t = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %t, align 8, !dbg !43
  %t1 = load ptr, ptr %t, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !43
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %is.null = icmp eq i64 %v.i64, 0, !dbg !43
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !43

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !43
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !43
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !43
  br label %tag.done, !dbg !43

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !43
  br label %tag.done, !dbg !43

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !43
  %ctor.ptr = call ptr @Type.Prim(), !dbg !43
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !43
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !43
  %ctag = zext i8 %ctag.i8 to i64, !dbg !43
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  ret i64 %match.val, !dbg !74

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !43
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !43
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !43
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !43
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !43
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !43
  %cond = trunc i64 %streq to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

match.next:                                       ; preds = %tag.done
  br label %match.arm51, !dbg !75

then:                                             ; preds = %match.arm
  ret i64 8, !dbg !76

else:                                             ; preds = %match.arm
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !76
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !76
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !76
  %cond5 = trunc i64 %streq4 to i1, !dbg !76
  br i1 %cond5, label %then6, label %else7, !dbg !76

then6:                                            ; preds = %merge
  ret i64 8, !dbg !77

else7:                                            ; preds = %merge
  br label %merge8, !dbg !77

merge8:                                           ; preds = %else7
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !77
  %fget10 = call i64 @PrimType.__field_get_name(ptr %xm.ptr9), !dbg !77
  %streq11 = call i64 @str_eq(i64 %fget10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !77
  %cond12 = trunc i64 %streq11 to i1, !dbg !77
  br i1 %cond12, label %then13, label %else14, !dbg !77

then13:                                           ; preds = %merge8
  ret i64 16, !dbg !78

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !78

merge15:                                          ; preds = %else14
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !78
  %fget17 = call i64 @PrimType.__field_get_name(ptr %xm.ptr16), !dbg !78
  %streq18 = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !78
  %cond19 = trunc i64 %streq18 to i1, !dbg !78
  br i1 %cond19, label %then20, label %else21, !dbg !78

then20:                                           ; preds = %merge15
  ret i64 16, !dbg !79

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !79

merge22:                                          ; preds = %else21
  %xm.ptr23 = inttoptr i64 %payload to ptr, !dbg !79
  %fget24 = call i64 @PrimType.__field_get_name(ptr %xm.ptr23), !dbg !79
  %streq25 = call i64 @str_eq(i64 %fget24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !79
  %cond26 = trunc i64 %streq25 to i1, !dbg !79
  br i1 %cond26, label %then27, label %else28, !dbg !79

then27:                                           ; preds = %merge22
  ret i64 32, !dbg !80

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !80

merge29:                                          ; preds = %else28
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !80
  %fget31 = call i64 @PrimType.__field_get_name(ptr %xm.ptr30), !dbg !80
  %streq32 = call i64 @str_eq(i64 %fget31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !80
  %cond33 = trunc i64 %streq32 to i1, !dbg !80
  br i1 %cond33, label %then34, label %else35, !dbg !80

then34:                                           ; preds = %merge29
  ret i64 32, !dbg !81

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !81

merge36:                                          ; preds = %else35
  %xm.ptr37 = inttoptr i64 %payload to ptr, !dbg !81
  %fget38 = call i64 @PrimType.__field_get_name(ptr %xm.ptr37), !dbg !81
  %streq39 = call i64 @str_eq(i64 %fget38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !81
  %cond40 = trunc i64 %streq39 to i1, !dbg !81
  br i1 %cond40, label %then41, label %else42, !dbg !81

then41:                                           ; preds = %merge36
  ret i64 64, !dbg !82

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !82

merge43:                                          ; preds = %else42
  %xm.ptr44 = inttoptr i64 %payload to ptr, !dbg !82
  %fget45 = call i64 @PrimType.__field_get_name(ptr %xm.ptr44), !dbg !82
  %streq46 = call i64 @str_eq(i64 %fget45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !82
  %cond47 = trunc i64 %streq46 to i1, !dbg !82
  br i1 %cond47, label %then48, label %else49, !dbg !82

then48:                                           ; preds = %merge43
  ret i64 64, !dbg !83

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !83

merge50:                                          ; preds = %else49
  ret i64 0, !dbg !75

match.arm51:                                      ; preds = %match.next
  ret i64 0, !dbg !74
}

define internal i64 @parse_int_lit(ptr %0) !dbg !84 {
entry:
  %s = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %s, align 8, !dbg !74
  %s1 = load ptr, ptr %s, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !95
  %call = call i64 @len(i64 %v.i64), !dbg !95
  %len = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %len, align 8, !dbg !95
    #dbg_declare(ptr %len, !86, !DIExpression(), !96)
  %eq = icmp eq i64 %call, 0, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i64 -1, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !98
  store i64 0, ptr %start, align 8, !dbg !98
    #dbg_declare(ptr %start, !87, !DIExpression(), !99)
  %negative = alloca i64, align 8, !dbg !100
  store i64 0, ptr %negative, align 8, !dbg !100
    #dbg_declare(ptr %negative, !88, !DIExpression(), !101)
  %s2 = load ptr, ptr %s, align 8, !dbg !100
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !100
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !100
  %eq4 = icmp eq i64 %chr, 45, !dbg !100
  %eq.i645 = zext i1 %eq4 to i64, !dbg !100
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !100
  br i1 %cond6, label %then7, label %else8, !dbg !100

then7:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !102
  store i64 1, ptr %start, align 8, !dbg !103
  br label %merge9, !dbg !103

else8:                                            ; preds = %merge
  br label %merge9, !dbg !103

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !103
  %start10 = load i64, ptr %start, align 8, !dbg !103
  %sub = sub i64 %call, %start10, !dbg !103
  %ge = icmp sge i64 %sub, 2, !dbg !103
  %ge.i64 = zext i1 %ge to i64, !dbg !103
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !103
  br i1 %cond11, label %then12, label %else13, !dbg !103

then12:                                           ; preds = %merge9
  %s15 = load ptr, ptr %s, align 8, !dbg !103
  %v.i6416 = ptrtoint ptr %s15 to i64, !dbg !103
  %start17 = load i64, ptr %start, align 8, !dbg !103
  %chr18 = call i64 @byte_at(i64 %v.i6416, i64 %start17), !dbg !103
  %eq19 = icmp eq i64 %chr18, 48, !dbg !103
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !103
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !103
  br i1 %cond21, label %then22, label %else23, !dbg !103

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !104

merge14:                                          ; preds = %else13, %merge24
  %ifval74 = phi i64 [ %ifval73, %merge24 ], [ 0, %else13 ], !dbg !104
  %result = alloca i64, align 8, !dbg !105
  store i64 0, ptr %result, align 8, !dbg !105
    #dbg_declare(ptr %result, !92, !DIExpression(), !106)
  %i = alloca i64, align 8, !dbg !107
  %start75 = load i64, ptr %start, align 8, !dbg !107
  store i64 %start75, ptr %i, align 8, !dbg !107
    #dbg_declare(ptr %i, !93, !DIExpression(), !108)
  br label %while.cond, !dbg !109

then22:                                           ; preds = %then12
  %s25 = load ptr, ptr %s, align 8, !dbg !110
  %v.i6426 = ptrtoint ptr %s25 to i64, !dbg !110
  %start27 = load i64, ptr %start, align 8, !dbg !110
  %add = add i64 %start27, 1, !dbg !110
  %chr28 = call i64 @byte_at(i64 %v.i6426, i64 %add), !dbg !110
  %second = alloca i64, align 8, !dbg !110
  store i64 %chr28, ptr %second, align 8, !dbg !110
    #dbg_declare(ptr %second, !89, !DIExpression(), !111)
  %eq29 = icmp eq i64 %chr28, 120, !dbg !110
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !110
  %or.l = trunc i64 %eq.i6430 to i1, !dbg !110
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !110

else23:                                           ; preds = %then12
  br label %merge24, !dbg !104

merge24:                                          ; preds = %else23, %merge59
  %ifval73 = phi i64 [ 0, %merge59 ], [ 0, %else23 ], !dbg !104
  br label %merge14, !dbg !104

or.rhs:                                           ; preds = %then22
  %eq31 = icmp eq i64 %chr28, 88, !dbg !110
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !110
  br label %or.merge, !dbg !110

or.merge:                                         ; preds = %or.rhs, %then22
  %or = phi i64 [ 1, %then22 ], [ %eq.i6432, %or.rhs ], !dbg !110
  %cond33 = trunc i64 %or to i1, !dbg !110
  br i1 %cond33, label %then34, label %else35, !dbg !110

then34:                                           ; preds = %or.merge
  %s37 = load ptr, ptr %s, align 8, !dbg !112
  %v.i6438 = ptrtoint ptr %s37 to i64, !dbg !112
  %start39 = load i64, ptr %start, align 8, !dbg !112
  %add40 = add i64 %start39, 2, !dbg !112
  %a.ptr = inttoptr i64 %v.i6438 to ptr, !dbg !112
  %call41 = call i64 @parse_hex_lit(ptr %a.ptr, i64 %add40), !dbg !112
  %val = alloca i64, align 8, !dbg !112
  store i64 %call41, ptr %val, align 8, !dbg !112
    #dbg_declare(ptr %val, !90, !DIExpression(), !113)
  %negative42 = load i64, ptr %negative, align 8, !dbg !112
  %cond43 = trunc i64 %negative42 to i1, !dbg !112
  br i1 %cond43, label %then44, label %else45, !dbg !112

else35:                                           ; preds = %or.merge
  br label %merge36, !dbg !114

merge36:                                          ; preds = %else35
  %eq48 = icmp eq i64 %chr28, 98, !dbg !114
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !114
  %or.l50 = trunc i64 %eq.i6449 to i1, !dbg !114
  br i1 %or.l50, label %or.merge52, label %or.rhs51, !dbg !114

then44:                                           ; preds = %then34
  %sub47 = sub i64 0, %call41, !dbg !115
  ret i64 %sub47, !dbg !115

else45:                                           ; preds = %then34
  br label %merge46, !dbg !115

merge46:                                          ; preds = %else45
  ret i64 %call41, !dbg !114

or.rhs51:                                         ; preds = %merge36
  %eq53 = icmp eq i64 %chr28, 66, !dbg !114
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !114
  br label %or.merge52, !dbg !114

or.merge52:                                       ; preds = %or.rhs51, %merge36
  %or55 = phi i64 [ 1, %merge36 ], [ %eq.i6454, %or.rhs51 ], !dbg !114
  %cond56 = trunc i64 %or55 to i1, !dbg !114
  br i1 %cond56, label %then57, label %else58, !dbg !114

then57:                                           ; preds = %or.merge52
  %s60 = load ptr, ptr %s, align 8, !dbg !116
  %v.i6461 = ptrtoint ptr %s60 to i64, !dbg !116
  %start62 = load i64, ptr %start, align 8, !dbg !116
  %add63 = add i64 %start62, 2, !dbg !116
  %a.ptr64 = inttoptr i64 %v.i6461 to ptr, !dbg !116
  %call65 = call i64 @parse_binary_lit(ptr %a.ptr64, i64 %add63), !dbg !116
  %val66 = alloca i64, align 8, !dbg !116
  store i64 %call65, ptr %val66, align 8, !dbg !116
    #dbg_declare(ptr %val66, !91, !DIExpression(), !117)
  %negative67 = load i64, ptr %negative, align 8, !dbg !116
  %cond68 = trunc i64 %negative67 to i1, !dbg !116
  br i1 %cond68, label %then69, label %else70, !dbg !116

else58:                                           ; preds = %or.merge52
  br label %merge59, !dbg !104

merge59:                                          ; preds = %else58
  br label %merge24, !dbg !104

then69:                                           ; preds = %then57
  %sub72 = sub i64 0, %call65, !dbg !118
  ret i64 %sub72, !dbg !118

else70:                                           ; preds = %then57
  br label %merge71, !dbg !118

merge71:                                          ; preds = %else70
  ret i64 %call65, !dbg !104

while.cond:                                       ; preds = %merge87, %merge14
  %i76 = load i64, ptr %i, align 8, !dbg !109
  %lt = icmp slt i64 %i76, %call, !dbg !109
  %lt.i64 = zext i1 %lt to i64, !dbg !109
  %cond77 = trunc i64 %lt.i64 to i1, !dbg !109
  br i1 %cond77, label %while.body, label %while.end, !dbg !109

while.body:                                       ; preds = %while.cond
  %s78 = load ptr, ptr %s, align 8, !dbg !119
  %v.i6479 = ptrtoint ptr %s78 to i64, !dbg !119
  %i80 = load i64, ptr %i, align 8, !dbg !119
  %chr81 = call i64 @byte_at(i64 %v.i6479, i64 %i80), !dbg !119
  %ch = alloca i64, align 8, !dbg !119
  store i64 %chr81, ptr %ch, align 8, !dbg !119
    #dbg_declare(ptr %ch, !94, !DIExpression(), !120)
  %eq82 = icmp eq i64 %chr81, 95, !dbg !119
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !119
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !119
  br i1 %cond84, label %then85, label %else86, !dbg !119

while.end:                                        ; preds = %while.cond
  %negative104 = load i64, ptr %negative, align 8, !dbg !121
  %cond105 = trunc i64 %negative104 to i1, !dbg !121
  br i1 %cond105, label %then106, label %else107, !dbg !121

then85:                                           ; preds = %while.body
  br label %merge87, !dbg !119

else86:                                           ; preds = %while.body
  %lt88 = icmp slt i64 %chr81, 48, !dbg !119
  %lt.i6489 = zext i1 %lt88 to i64, !dbg !119
  %or.l90 = trunc i64 %lt.i6489 to i1, !dbg !119
  br i1 %or.l90, label %or.merge92, label %or.rhs91, !dbg !119

merge87:                                          ; preds = %merge97, %then85
  %ifval101 = phi i64 [ 0, %then85 ], [ %add100, %merge97 ], !dbg !122
  %i102 = load i64, ptr %i, align 8, !dbg !121
  %add103 = add i64 %i102, 1, !dbg !121
  store i64 %add103, ptr %i, align 8, !dbg !121
  br label %while.cond, !dbg !121

or.rhs91:                                         ; preds = %else86
  %gt = icmp sgt i64 %chr81, 57, !dbg !119
  %gt.i64 = zext i1 %gt to i64, !dbg !119
  br label %or.merge92, !dbg !119

or.merge92:                                       ; preds = %or.rhs91, %else86
  %or93 = phi i64 [ 1, %else86 ], [ %gt.i64, %or.rhs91 ], !dbg !119
  %cond94 = trunc i64 %or93 to i1, !dbg !119
  br i1 %cond94, label %then95, label %else96, !dbg !119

then95:                                           ; preds = %or.merge92
  ret i64 -1, !dbg !123

else96:                                           ; preds = %or.merge92
  br label %merge97, !dbg !123

merge97:                                          ; preds = %else96
  %result98 = load i64, ptr %result, align 8, !dbg !122
  %mul = mul i64 %result98, 10, !dbg !122
  %sub99 = sub i64 %chr81, 48, !dbg !122
  %add100 = add i64 %mul, %sub99, !dbg !122
  store i64 %add100, ptr %result, align 8, !dbg !122
  br label %merge87, !dbg !122

then106:                                          ; preds = %while.end
  %result109 = load i64, ptr %result, align 8, !dbg !124
  %sub110 = sub i64 0, %result109, !dbg !124
  ret i64 %sub110, !dbg !124

else107:                                          ; preds = %while.end
  br label %merge108, !dbg !124

merge108:                                         ; preds = %else107
  %result111 = load i64, ptr %result, align 8, !dbg !125
  ret i64 %result111, !dbg !125
}

declare ptr @__vela_i64_to_string(i64)

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @TokenKind.Plus()

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.Star()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.Percent()

declare i64 @TokenKind.PlusPercent()

declare i64 @TokenKind.MinusPercent()

declare i64 @TokenKind.StarPercent()

declare i64 @TokenKind.PlusPipe()

declare i64 @TokenKind.MinusPipe()

declare i64 @TokenKind.StarPipe()

declare i64 @TokenKind.Shl()

declare i64 @TokenKind.Shr()

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

define internal i64 @parse_hex_lit(ptr %0, i64 %1) !dbg !126 {
entry:
  %s = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %s, align 8, !dbg !125
  %start = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %start, align 8, !dbg !125
  %result = alloca i64, align 8, !dbg !131
  store i64 0, ptr %result, align 8, !dbg !131
    #dbg_declare(ptr %result, !128, !DIExpression(), !132)
  %i = alloca i64, align 8, !dbg !133
  %start1 = load i64, ptr %start, align 8, !dbg !133
  store i64 %start1, ptr %i, align 8, !dbg !133
    #dbg_declare(ptr %i, !129, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !135
  %s3 = load ptr, ptr %s, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %s3 to i64, !dbg !135
  %call = call i64 @len(i64 %v.i64), !dbg !135
  %lt = icmp slt i64 %i2, %call, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !136
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !136
  %i6 = load i64, ptr %i, align 8, !dbg !136
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !136
  %c = alloca i64, align 8, !dbg !136
  store i64 %chr, ptr %c, align 8, !dbg !136
    #dbg_declare(ptr %c, !130, !DIExpression(), !137)
  %eq = icmp eq i64 %chr, 95, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond7, label %then, label %else, !dbg !136

while.end:                                        ; preds = %while.cond
  %result52 = load i64, ptr %result, align 8, !dbg !138
  ret i64 %result52, !dbg !138

then:                                             ; preds = %while.body
  br label %merge, !dbg !136

else:                                             ; preds = %while.body
  %ge = icmp sge i64 %chr, 48, !dbg !136
  %ge.i64 = zext i1 %ge to i64, !dbg !136
  %and.l = trunc i64 %ge.i64 to i1, !dbg !136
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !136

merge:                                            ; preds = %merge43, %then
  %ifval49 = phi i64 [ 0, %then ], [ %ifval48, %merge43 ], !dbg !139
  %i50 = load i64, ptr %i, align 8, !dbg !140
  %add51 = add i64 %i50, 1, !dbg !140
  store i64 %add51, ptr %i, align 8, !dbg !140
  br label %while.cond, !dbg !140

and.rhs:                                          ; preds = %else
  %le = icmp sle i64 %chr, 57, !dbg !136
  %le.i64 = zext i1 %le to i64, !dbg !136
  %and.r = trunc i64 %le.i64 to i1, !dbg !136
  br label %and.merge, !dbg !136

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %le.i64, %and.rhs ], !dbg !136
  %cond8 = trunc i64 %and to i1, !dbg !136
  br i1 %cond8, label %then9, label %else10, !dbg !136

then9:                                            ; preds = %and.merge
  %result12 = load i64, ptr %result, align 8, !dbg !141
  %mul = mul i64 %result12, 16, !dbg !141
  %sub = sub i64 %chr, 48, !dbg !141
  %add = add i64 %mul, %sub, !dbg !141
  store i64 %add, ptr %result, align 8, !dbg !141
  br label %merge11, !dbg !141

else10:                                           ; preds = %and.merge
  br label %merge11, !dbg !141

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %add, %then9 ], [ 0, %else10 ], !dbg !141
  %ge13 = icmp sge i64 %chr, 97, !dbg !141
  %ge.i6414 = zext i1 %ge13 to i64, !dbg !141
  %and.l15 = trunc i64 %ge.i6414 to i1, !dbg !141
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !141

and.rhs16:                                        ; preds = %merge11
  %le18 = icmp sle i64 %chr, 102, !dbg !141
  %le.i6419 = zext i1 %le18 to i64, !dbg !141
  %and.r20 = trunc i64 %le.i6419 to i1, !dbg !141
  br label %and.merge17, !dbg !141

and.merge17:                                      ; preds = %and.rhs16, %merge11
  %and21 = phi i64 [ 0, %merge11 ], [ %le.i6419, %and.rhs16 ], !dbg !141
  %cond22 = trunc i64 %and21 to i1, !dbg !141
  br i1 %cond22, label %then23, label %else24, !dbg !141

then23:                                           ; preds = %and.merge17
  %result26 = load i64, ptr %result, align 8, !dbg !142
  %mul27 = mul i64 %result26, 16, !dbg !142
  %sub28 = sub i64 %chr, 87, !dbg !142
  %add29 = add i64 %mul27, %sub28, !dbg !142
  store i64 %add29, ptr %result, align 8, !dbg !142
  br label %merge25, !dbg !142

else24:                                           ; preds = %and.merge17
  br label %merge25, !dbg !142

merge25:                                          ; preds = %else24, %then23
  %ifval30 = phi i64 [ %add29, %then23 ], [ 0, %else24 ], !dbg !142
  %ge31 = icmp sge i64 %chr, 65, !dbg !142
  %ge.i6432 = zext i1 %ge31 to i64, !dbg !142
  %and.l33 = trunc i64 %ge.i6432 to i1, !dbg !142
  br i1 %and.l33, label %and.rhs34, label %and.merge35, !dbg !142

and.rhs34:                                        ; preds = %merge25
  %le36 = icmp sle i64 %chr, 70, !dbg !142
  %le.i6437 = zext i1 %le36 to i64, !dbg !142
  %and.r38 = trunc i64 %le.i6437 to i1, !dbg !142
  br label %and.merge35, !dbg !142

and.merge35:                                      ; preds = %and.rhs34, %merge25
  %and39 = phi i64 [ 0, %merge25 ], [ %le.i6437, %and.rhs34 ], !dbg !142
  %cond40 = trunc i64 %and39 to i1, !dbg !142
  br i1 %cond40, label %then41, label %else42, !dbg !142

then41:                                           ; preds = %and.merge35
  %result44 = load i64, ptr %result, align 8, !dbg !139
  %mul45 = mul i64 %result44, 16, !dbg !139
  %sub46 = sub i64 %chr, 55, !dbg !139
  %add47 = add i64 %mul45, %sub46, !dbg !139
  store i64 %add47, ptr %result, align 8, !dbg !139
  br label %merge43, !dbg !139

else42:                                           ; preds = %and.merge35
  br label %merge43, !dbg !139

merge43:                                          ; preds = %else42, %then41
  %ifval48 = phi i64 [ %add47, %then41 ], [ 0, %else42 ], !dbg !139
  br label %merge, !dbg !139
}

define internal i64 @parse_binary_lit(ptr %0, i64 %1) !dbg !143 {
entry:
  %s = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %s, align 8, !dbg !138
  %start = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %start, align 8, !dbg !138
  %result = alloca i64, align 8, !dbg !148
  store i64 0, ptr %result, align 8, !dbg !148
    #dbg_declare(ptr %result, !145, !DIExpression(), !149)
  %i = alloca i64, align 8, !dbg !150
  %start1 = load i64, ptr %start, align 8, !dbg !150
  store i64 %start1, ptr %i, align 8, !dbg !150
    #dbg_declare(ptr %i, !146, !DIExpression(), !151)
  br label %while.cond, !dbg !152

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !152
  %s3 = load ptr, ptr %s, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %s3 to i64, !dbg !152
  %call = call i64 @len(i64 %v.i64), !dbg !152
  %lt = icmp slt i64 %i2, %call, !dbg !152
  %lt.i64 = zext i1 %lt to i64, !dbg !152
  %cond = trunc i64 %lt.i64 to i1, !dbg !152
  br i1 %cond, label %while.body, label %while.end, !dbg !152

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !153
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !153
  %i6 = load i64, ptr %i, align 8, !dbg !153
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !153
  %c = alloca i64, align 8, !dbg !153
  store i64 %chr, ptr %c, align 8, !dbg !153
    #dbg_declare(ptr %c, !147, !DIExpression(), !154)
  %eq = icmp eq i64 %chr, 95, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond7, label %then, label %else, !dbg !153

while.end:                                        ; preds = %while.cond
  %result27 = load i64, ptr %result, align 8, !dbg !155
  ret i64 %result27, !dbg !155

then:                                             ; preds = %while.body
  br label %merge, !dbg !153

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 48, !dbg !153
  %eq.i649 = zext i1 %eq8 to i64, !dbg !153
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !153
  br i1 %cond10, label %then11, label %else12, !dbg !153

merge:                                            ; preds = %merge20, %then
  %ifval24 = phi i64 [ 0, %then ], [ %ifval23, %merge20 ], !dbg !156
  %i25 = load i64, ptr %i, align 8, !dbg !157
  %add26 = add i64 %i25, 1, !dbg !157
  store i64 %add26, ptr %i, align 8, !dbg !157
  br label %while.cond, !dbg !157

then11:                                           ; preds = %else
  %result14 = load i64, ptr %result, align 8, !dbg !158
  %mul = mul i64 %result14, 2, !dbg !158
  store i64 %mul, ptr %result, align 8, !dbg !158
  br label %merge13, !dbg !158

else12:                                           ; preds = %else
  br label %merge13, !dbg !158

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %mul, %then11 ], [ 0, %else12 ], !dbg !158
  %eq15 = icmp eq i64 %chr, 49, !dbg !158
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !158
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !158
  br i1 %cond17, label %then18, label %else19, !dbg !158

then18:                                           ; preds = %merge13
  %result21 = load i64, ptr %result, align 8, !dbg !156
  %mul22 = mul i64 %result21, 2, !dbg !156
  %add = add i64 %mul22, 1, !dbg !156
  store i64 %add, ptr %result, align 8, !dbg !156
  br label %merge20, !dbg !156

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !156

merge20:                                          ; preds = %else19, %then18
  %ifval23 = phi i64 [ %add, %then18 ], [ 0, %else19 ], !dbg !156
  br label %merge, !dbg !156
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
!9 = !DILocation(line: 21, scope: !2)
!10 = !DILocation(line: 28, column: 13, scope: !2)
!11 = !DILocation(line: 34, column: 13, scope: !2)
!12 = !DILocation(line: 38, column: 13, scope: !2)
!13 = !DILocation(line: 51, column: 13, scope: !2)
!14 = !DILocation(line: 45, column: 17, scope: !2)
!15 = !DILocation(line: 49, column: 17, scope: !2)
!16 = !DILocation(line: 64, column: 13, scope: !2)
!17 = !DILocation(line: 58, column: 17, scope: !2)
!18 = !DILocation(line: 62, column: 17, scope: !2)
!19 = !DILocation(line: 70, column: 13, scope: !2)
!20 = distinct !DISubprogram(name: "is_arithmetic_op", linkageName: "is_arithmetic_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 143, column: 5, scope: !22)
!22 = distinct !DISubprogram(name: "is_float_zero", linkageName: "is_float_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "len", scope: !22, file: !1, line: 130, type: !7)
!25 = !DILocalVariable(name: "c", scope: !22, file: !1, line: 132, type: !7)
!26 = !DILocation(line: 148, column: 31, scope: !20)
!27 = !DILocation(line: 149, column: 32, scope: !20)
!28 = !DILocation(line: 150, column: 31, scope: !20)
!29 = !DILocation(line: 151, column: 32, scope: !20)
!30 = !DILocation(line: 152, column: 34, scope: !20)
!31 = !DILocation(line: 153, column: 38, scope: !20)
!32 = !DILocation(line: 154, column: 39, scope: !20)
!33 = !DILocation(line: 155, column: 38, scope: !20)
!34 = !DILocation(line: 156, column: 35, scope: !20)
!35 = !DILocation(line: 157, column: 36, scope: !20)
!36 = !DILocation(line: 158, column: 35, scope: !20)
!37 = !DILocation(line: 159, column: 5, scope: !20)
!38 = distinct !DISubprogram(name: "is_shift_op", linkageName: "is_shift_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 182, column: 5, scope: !40)
!40 = distinct !DISubprogram(name: "is_division_op", linkageName: "is_division_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 187, column: 30, scope: !38)
!42 = !DILocation(line: 188, column: 30, scope: !38)
!43 = !DILocation(line: 189, column: 5, scope: !38)
!44 = distinct !DISubprogram(name: "Checker.check_shift_bounds", linkageName: "Checker.check_shift_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47}
!46 = !DILocalVariable(name: "bits", scope: !44, file: !1, line: 107, type: !7)
!47 = !DILocalVariable(name: "shift_val", scope: !44, file: !1, line: 109, type: !7)
!48 = !DILocation(line: 97, column: 13, scope: !44)
!49 = !DILocation(line: 101, column: 13, scope: !44)
!50 = !DILocation(line: 109, column: 21, scope: !44)
!51 = !DILocation(line: 107, column: 17, scope: !44)
!52 = !DILocation(line: 107, scope: !44)
!53 = !DILocation(line: 109, scope: !44)
!54 = distinct !DISubprogram(name: "is_wrapping_op", linkageName: "is_wrapping_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 164, column: 38, scope: !54)
!56 = !DILocation(line: 165, column: 39, scope: !54)
!57 = !DILocation(line: 166, column: 38, scope: !54)
!58 = !DILocation(line: 167, column: 5, scope: !54)
!59 = distinct !DISubprogram(name: "is_saturating_op", linkageName: "is_saturating_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 172, column: 35, scope: !59)
!61 = !DILocation(line: 173, column: 36, scope: !59)
!62 = !DILocation(line: 174, column: 35, scope: !59)
!63 = !DILocation(line: 175, column: 5, scope: !59)
!64 = !DILocation(line: 180, column: 32, scope: !40)
!65 = !DILocation(line: 181, column: 34, scope: !40)
!66 = distinct !DISubprogram(name: "Checker.check_division_by_zero", linkageName: "Checker.check_division_by_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 130, column: 5, scope: !22)
!68 = !DILocation(line: 130, scope: !22)
!69 = !DILocation(line: 131, column: 5, scope: !22)
!70 = !DILocation(line: 132, column: 9, scope: !22)
!71 = !DILocation(line: 132, scope: !22)
!72 = !DILocation(line: 139, column: 17, scope: !22)
!73 = distinct !DISubprogram(name: "bit_width_of", linkageName: "bit_width_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 211, column: 13, scope: !73)
!75 = !DILocation(line: 208, column: 13, scope: !73)
!76 = !DILocation(line: 200, column: 33, scope: !73)
!77 = !DILocation(line: 201, column: 33, scope: !73)
!78 = !DILocation(line: 202, column: 34, scope: !73)
!79 = !DILocation(line: 203, column: 34, scope: !73)
!80 = !DILocation(line: 204, column: 34, scope: !73)
!81 = !DILocation(line: 205, column: 34, scope: !73)
!82 = !DILocation(line: 206, column: 34, scope: !73)
!83 = !DILocation(line: 207, column: 34, scope: !73)
!84 = distinct !DISubprogram(name: "parse_int_lit", linkageName: "parse_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89, !90, !91, !92, !93, !94}
!86 = !DILocalVariable(name: "len", scope: !84, file: !1, line: 219, type: !7)
!87 = !DILocalVariable(name: "start", scope: !84, file: !1, line: 224, type: !7)
!88 = !DILocalVariable(name: "negative", scope: !84, file: !1, line: 225, type: !7)
!89 = !DILocalVariable(name: "second", scope: !84, file: !1, line: 234, type: !7)
!90 = !DILocalVariable(name: "val", scope: !84, file: !1, line: 236, type: !7)
!91 = !DILocalVariable(name: "val", scope: !84, file: !1, line: 241, type: !7)
!92 = !DILocalVariable(name: "result", scope: !84, file: !1, line: 249, type: !7)
!93 = !DILocalVariable(name: "i", scope: !84, file: !1, line: 250, type: !7)
!94 = !DILocalVariable(name: "ch", scope: !84, file: !1, line: 252, type: !7)
!95 = !DILocation(line: 219, column: 5, scope: !84)
!96 = !DILocation(line: 219, scope: !84)
!97 = !DILocation(line: 221, column: 9, scope: !84)
!98 = !DILocation(line: 224, column: 5, scope: !84)
!99 = !DILocation(line: 224, scope: !84)
!100 = !DILocation(line: 225, column: 5, scope: !84)
!101 = !DILocation(line: 225, scope: !84)
!102 = !DILocation(line: 227, column: 18, scope: !84)
!103 = !DILocation(line: 228, column: 15, scope: !84)
!104 = !DILocation(line: 243, column: 17, scope: !84)
!105 = !DILocation(line: 249, column: 5, scope: !84)
!106 = !DILocation(line: 249, scope: !84)
!107 = !DILocation(line: 250, column: 5, scope: !84)
!108 = !DILocation(line: 250, scope: !84)
!109 = !DILocation(line: 251, column: 5, scope: !84)
!110 = !DILocation(line: 234, column: 13, scope: !84)
!111 = !DILocation(line: 234, scope: !84)
!112 = !DILocation(line: 236, column: 17, scope: !84)
!113 = !DILocation(line: 236, scope: !84)
!114 = !DILocation(line: 238, column: 17, scope: !84)
!115 = !DILocation(line: 237, column: 31, scope: !84)
!116 = !DILocation(line: 241, column: 17, scope: !84)
!117 = !DILocation(line: 241, scope: !84)
!118 = !DILocation(line: 242, column: 31, scope: !84)
!119 = !DILocation(line: 252, column: 9, scope: !84)
!120 = !DILocation(line: 252, scope: !84)
!121 = !DILocation(line: 261, column: 11, scope: !84)
!122 = !DILocation(line: 259, column: 20, scope: !84)
!123 = !DILocation(line: 257, column: 17, scope: !84)
!124 = !DILocation(line: 265, column: 9, scope: !84)
!125 = !DILocation(line: 267, column: 5, scope: !84)
!126 = distinct !DISubprogram(name: "parse_hex_lit", linkageName: "parse_hex_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130}
!128 = !DILocalVariable(name: "result", scope: !126, file: !1, line: 271, type: !7)
!129 = !DILocalVariable(name: "i", scope: !126, file: !1, line: 272, type: !7)
!130 = !DILocalVariable(name: "c", scope: !126, file: !1, line: 274, type: !7)
!131 = !DILocation(line: 271, column: 5, scope: !126)
!132 = !DILocation(line: 271, scope: !126)
!133 = !DILocation(line: 272, column: 5, scope: !126)
!134 = !DILocation(line: 272, scope: !126)
!135 = !DILocation(line: 273, column: 5, scope: !126)
!136 = !DILocation(line: 274, column: 9, scope: !126)
!137 = !DILocation(line: 274, scope: !126)
!138 = !DILocation(line: 290, column: 5, scope: !126)
!139 = !DILocation(line: 285, column: 24, scope: !126)
!140 = !DILocation(line: 288, column: 11, scope: !126)
!141 = !DILocation(line: 279, column: 24, scope: !126)
!142 = !DILocation(line: 282, column: 24, scope: !126)
!143 = distinct !DISubprogram(name: "parse_binary_lit", linkageName: "parse_binary_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147}
!145 = !DILocalVariable(name: "result", scope: !143, file: !1, line: 294, type: !7)
!146 = !DILocalVariable(name: "i", scope: !143, file: !1, line: 295, type: !7)
!147 = !DILocalVariable(name: "c", scope: !143, file: !1, line: 297, type: !7)
!148 = !DILocation(line: 294, column: 5, scope: !143)
!149 = !DILocation(line: 294, scope: !143)
!150 = !DILocation(line: 295, column: 5, scope: !143)
!151 = !DILocation(line: 295, scope: !143)
!152 = !DILocation(line: 296, column: 5, scope: !143)
!153 = !DILocation(line: 297, column: 9, scope: !143)
!154 = !DILocation(line: 297, scope: !143)
!155 = !DILocation(line: 310, column: 5, scope: !143)
!156 = !DILocation(line: 305, column: 24, scope: !143)
!157 = !DILocation(line: 308, column: 11, scope: !143)
!158 = !DILocation(line: 302, column: 24, scope: !143)
